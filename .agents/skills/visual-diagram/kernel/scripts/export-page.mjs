#!/usr/bin/env node
import { spawn } from "node:child_process"
import { access, copyFile, mkdir, readFile, readdir, realpath, rename, stat, unlink } from "node:fs/promises"
import { constants } from "node:fs"
import { extname, join, resolve } from "node:path"
import { pathToFileURL } from "node:url"
import { chromium } from "playwright-core"

function parseArgs(args) {
  const values = {}
  for (let i = 0; i < args.length; i += 1) {
    const key = args[i]
    if (!key.startsWith("--") || !args[i + 1] || args[i + 1].startsWith("--")) {
      throw new Error(`Invalid argument: ${key}`)
    }
    values[key.slice(2)] = args[++i]
  }
  for (const key of ["page", "name", "workspace"]) {
    if (!values[key]) throw new Error(`Missing required --${key} option`)
  }
  if (!/^[a-z0-9]+(?:-[a-z0-9]+)*$/.test(values.name)) {
    throw new Error("--name must be a lowercase, hyphen-separated slug")
  }
  return values
}

function run(command, args, cwd) {
  return new Promise((resolvePromise, reject) => {
    const child = spawn(command, args, { cwd, stdio: "inherit" })
    child.once("error", reject)
    child.once("exit", (code) => {
      if (code === 0) resolvePromise()
      else reject(new Error(`${command} exited with code ${code}`))
    })
  })
}

async function findBrowser() {
  const playwrightBrowser = chromium.executablePath()
  const candidates = [
    process.env.CHROMIUM_PATH,
    process.env.CHROME_PATH,
    playwrightBrowser,
    "/usr/bin/chromium",
    "/usr/bin/chromium-browser",
    "/usr/bin/google-chrome",
    "/opt/google/chrome/chrome",
  ].filter(Boolean)
  for (const path of candidates) {
    try {
      await access(path, constants.X_OK)
      return path
    } catch {}
  }
  throw new Error("Chromium not found. Set CHROMIUM_PATH to an installed Chromium/Chrome executable.")
}

async function main() {
  const options = parseArgs(process.argv.slice(2))
  const workspace = resolve(options.workspace)
  const kernel = join(workspace, "kernel")
  const source = resolve(options.page)
  const expectedRoot = await realpath(workspace)
  const actualSource = await realpath(source)
  if (!actualSource.startsWith(`${expectedRoot}/`)) {
    throw new Error("The page source must be stored inside the specified workspace")
  }
  if (![".tsx", ".ts"].includes(extname(actualSource))) {
    throw new Error("The page source must be a .tsx or .ts React component")
  }
  if (!(await stat(actualSource)).isFile()) throw new Error("Page source is not a regular file")

  const exportDir = join(workspace, "exports")
  const screenshotDir = join(workspace, "screenshots")
  const htmlOutput = join(exportDir, `${options.name}.html`)
  const screenshotOutput = join(screenshotDir, `${options.name}.png`)
  const temporaryHtml = join(exportDir, `.${options.name}-${process.pid}.tmp.html`)
  const temporaryScreenshot = join(screenshotDir, `.${options.name}-${process.pid}.tmp.png`)
  for (const output of [htmlOutput, screenshotOutput]) {
    try {
      await access(output)
      throw new Error(`Refusing to overwrite existing output: ${output}`)
    } catch (error) {
      if (error.code !== "ENOENT") throw error
    }
  }
  await mkdir(exportDir, { recursive: true })
  await mkdir(screenshotDir, { recursive: true })
  const appSource = join(kernel, "src/App.tsx")
  try {
    const previous = await readFile(appSource, "utf8")
    const next = await readFile(actualSource, "utf8")
    if (previous !== next) {
      const pageFiles = await readdir(join(workspace, "pages"))
      const isAlreadySaved = await Promise.all(
        pageFiles
          .filter((file) => /\.tsx?$/.test(file))
          .map(async (file) => (await readFile(join(workspace, "pages", file), "utf8")) === previous)
      ).then((matches) => matches.some(Boolean))
      if (!isAlreadySaved) {
        await copyFile(appSource, join(workspace, "pages", `_kernel-entry-${Date.now()}.tsx`))
      }
    }
  } catch (error) {
    if (error.code !== "ENOENT") throw error
  }
  const stagedEntry = `${appSource}.visual-diagram-tmp`
  await copyFile(actualSource, stagedEntry)
  await rename(stagedEntry, appSource)

  await run("pnpm", ["exec", "tsc", "-b"], kernel)
  await run("pnpm", ["exec", "vite", "build", "--config", "vite.singlefile.config.ts"], kernel)
  const builtHtml = join(kernel, "dist/index.html")
  const html = await readFile(builtHtml, "utf8")
  if (!/<script\b[^>]*>/.test(html) || /<script\b[^>]+src\s*=/.test(html)) {
    throw new Error("Single-file check failed: JavaScript is not fully inline")
  }
  if (/<link\b[^>]+href\s*=\s*["']https?:/i.test(html) || /(?:src|href)=["']https?:/i.test(html)) {
    throw new Error("Single-file check failed: remote assets remain")
  }
  const browserPath = await findBrowser()
  const browser = await chromium.launch({ executablePath: browserPath, headless: true })
  const page = await browser.newPage({ viewport: { width: 1440, height: 1000 }, deviceScaleFactor: 1 })
  const errors = []
  const remoteRequests = []
  page.on("pageerror", (error) => errors.push(error.message))
  await page.route("**/*", async (route) => {
    if (/^https?:/i.test(route.request().url())) {
      remoteRequests.push(route.request().url())
      await route.abort()
      return
    }
    await route.continue()
  })
  try {
    await copyFile(builtHtml, temporaryHtml)
    await page.goto(pathToFileURL(temporaryHtml).href, { waitUntil: "networkidle", timeout: 30000 })
    await page.screenshot({ path: temporaryScreenshot, fullPage: true })
    const inspection = await page.evaluate(() => ({
      bodyText: document.body.innerText.trim(),
      horizontalOverflow: document.documentElement.scrollWidth > window.innerWidth,
      images: [...document.images].map((image) => image.complete && image.naturalWidth > 0),
    }))
    if (errors.length) throw new Error(`Browser runtime errors: ${errors.join("; ")}`)
    if (remoteRequests.length) throw new Error(`Export requested remote resources: ${remoteRequests.join(", ")}`)
    if (!inspection.bodyText) throw new Error("Browser rendered an empty page")
    if (inspection.horizontalOverflow) throw new Error("Horizontal overflow at the 1440px review viewport")
    if (inspection.images.some((loaded) => !loaded)) throw new Error("An image did not load in the exported HTML")
    await page.setViewportSize({ width: 390, height: 844 })
    const mobileOverflow = await page.evaluate(() => document.documentElement.scrollWidth > window.innerWidth)
    if (mobileOverflow) throw new Error("Horizontal overflow at the 390px narrow viewport")
    await rename(temporaryHtml, htmlOutput)
    await rename(temporaryScreenshot, screenshotOutput)
  } finally {
    for (const temporary of [temporaryHtml, temporaryScreenshot]) {
      try {
        await unlink(temporary)
      } catch (error) {
        if (error.code !== "ENOENT") throw error
      }
    }
    await browser.close()
  }

  console.log(`HTML: ${htmlOutput}`)
  console.log(`Screenshot: ${screenshotOutput}`)
}

main().catch((error) => {
  console.error(`Export failed: ${error.message}`)
  process.exitCode = 1
})
