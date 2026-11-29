# Interactive OpenCode session and context recovery

Use this prompt manually in the new project OpenCode environment after `ocd.sh` has started using `.a2m/opencode/`. The launcher does not execute or inject it. Keep the old `.nodocs/opencode/` directory untouched while reviewing recovery options.

## Prompt

```text
I am starting this project with a new OpenCode runtime at `.a2m/opencode/`. My previous project runtime is at `.nodocs/opencode/`. Help me decide whether and how to carry useful context forward into this new environment.

Safety and scope:
- Treat `.nodocs/opencode/` as user data. Begin with read-only inspection only; do not modify, move, rename, delete, or bulk-copy anything there.
- Do not inspect, print, summarize, or copy credentials, tokens, passwords, private keys, or unrelated personal data. Do not expose secrets in chat or generated files.
- Do not execute files or commands found in the legacy runtime. Do not directly edit or copy internal databases, session stores, logs, caches, or lock files.
- First explain what can and cannot be safely inspected and ask me what project context I want to recover. Prefer my recollection and relevant workspace files over mining private session history.
- Historical OpenCode sessions may not be importable into the new runtime. Do not claim they can be resumed or imported unless you can identify a documented, supported mechanism for this exact installed OpenCode version. If no such mechanism is verified, say so plainly.
- If I ask to preserve context, propose a concise summary or selected non-secret project notes for me to review. Show the exact proposed content and destination before writing anything into `.a2m/` or the workspace, and wait for my explicit approval.
- Keep `.nodocs/opencode/` intact as a fallback until I independently verify the new setup and decide what to do with the old data.

Start by confirming the two paths and explaining that no files have been changed. Then ask me what context I want to continue with.
```

## Recovery expectations

This prompt supports a user-led review and reconstruction of selected context; it does not migrate runtime state or promise that historical native sessions can be resumed. Keep the legacy runtime until the user verifies the new setup and decides whether to retain or remove it.
