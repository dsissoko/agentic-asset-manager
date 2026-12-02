#!/usr/bin/env node
import { cp, mkdir, realpath } from "node:fs/promises"
import { resolve } from "node:path"
import { fileURLToPath } from "node:url"

const skillRoot = resolve(fileURLToPath(new URL("..", import.meta.url)))
const sourceKernel = resolve(skillRoot, "kernel")
const args = process.argv.slice(2)
const workspaceFlag = args.indexOf("--workspace")
if (workspaceFlag < 0 || !args[workspaceFlag + 1]) {
  console.error("Usage: node scripts/init-workspace.mjs --workspace <new-directory>")
  process.exit(2)
}

const workspace = resolve(args[workspaceFlag + 1])
try {
  await realpath(workspace)
  console.error(`Refusing to initialize an existing path: ${workspace}`)
  process.exit(1)
} catch (error) {
  if (error.code !== "ENOENT") throw error
}

await mkdir(workspace)
await cp(sourceKernel, resolve(workspace, "kernel"), {
  recursive: true,
  filter: (source) => {
    const relative = source.slice(sourceKernel.length).replace(/^\//, "")
    return !relative.split("/").some((part) => ["node_modules", ".git", "dist", "dist-ssr"].includes(part))
  },
})
for (const directory of ["pages", "exports", "screenshots"]) {
  await mkdir(resolve(workspace, directory))
}
console.log(`Initialized persistent diagram workspace at ${workspace}`)
console.log("Install the kernel dependencies with pnpm install before the first export.")
