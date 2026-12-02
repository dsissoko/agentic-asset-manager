import { ArrowRight, Database, ShieldCheck, Sparkles } from "lucide-react"
import { Badge } from "@/components/ui/badge"
import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from "@/components/ui/card"
import { Separator } from "@/components/ui/separator"

const stages = [
  {
    number: "01",
    title: "Collect",
    description: "Bring trusted business data into one place.",
    icon: Database,
    tag: "INPUT",
  },
  {
    number: "02",
    title: "Reason",
    description: "Agents apply the right skills and context.",
    icon: Sparkles,
    tag: "PROCESS",
  },
  {
    number: "03",
    title: "Deliver",
    description: "Useful outcomes, governed from end to end.",
    icon: ShieldCheck,
    tag: "OUTCOME",
  },
]

export default function App() {
  return (
    <main className="mx-auto flex min-h-svh w-full max-w-6xl flex-col justify-center gap-10 px-8 py-14">
      <header className="max-w-2xl space-y-4">
        <Badge variant="secondary">SYSTEM OVERVIEW</Badge>
        <h1 className="text-4xl font-semibold tracking-tight text-balance md:text-5xl">
          From trusted data to useful outcomes
        </h1>
        <p className="text-lg leading-relaxed text-muted-foreground">
          A simple, governed path turns organizational knowledge into action.
        </p>
      </header>
      <section aria-label="System flow" className="relative grid gap-5 md:grid-cols-3">
        {stages.map(({ number, title, description, icon: Icon, tag }, index) => (
          <div className="relative" key={number}>
            <Card className="h-full border-border/80 shadow-sm">
              <CardHeader>
                <div className="mb-3 flex items-center justify-between">
                  <span className="font-mono text-xs tracking-widest text-muted-foreground">
                    {number}
                  </span>
                  <Badge variant="outline">{tag}</Badge>
                </div>
                <Icon aria-hidden="true" className="mb-2 size-6 text-primary" />
                <CardTitle className="text-xl">{title}</CardTitle>
                <CardDescription className="text-sm leading-relaxed">
                  {description}
                </CardDescription>
              </CardHeader>
              <CardContent>
                <Separator />
                <p className="pt-3 text-xs text-muted-foreground">
                  {index === 0
                    ? "Curated sources"
                    : index === 1
                      ? "Skills + context"
                      : "Auditable delivery"}
                </p>
              </CardContent>
            </Card>
            {index < stages.length - 1 && (
              <ArrowRight
                aria-hidden="true"
                className="absolute -right-4 top-1/2 z-10 hidden size-7 -translate-y-1/2 rounded-full border bg-background p-1 text-muted-foreground md:block"
              />
            )}
          </div>
        ))}
      </section>
      <footer className="border-t pt-5 text-sm text-muted-foreground">
        Illustrative flow · relationships shown left to right
      </footer>
    </main>
  )
}
