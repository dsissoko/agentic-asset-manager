# Visual diagram themes

The theme library is separate from diagram content, layout and editorial emphasis. Themes provide the overall visual atmosphere (surfaces, typography, neutral foregrounds and shared UI details). The diagram itself owns editorial emphasis such as which blocks or titles receive color; choosing a different theme must not remove or redefine those emphasis decisions.

## Presets

- `diagram-theme-agentikos` (`agentikos.css`): the soft pastel palette first used for the Agentikos architecture diagram.
- `diagram-theme-shadcn-default` (`shadcn-default.css`): light, neutral colors based on the shadcn/ui Neutral theme tokens.

The theme stylesheets are imported through `index.css` by the kernel. Both presets use locally bundled IBM Plex Sans for text/headings and IBM Plex Mono for technical annotations, matching the supplied reference's font families while keeping exports offline-capable. shadcn/ui supports configurable typography and does not mandate one font family. Put one preset class on the page root, for example:

```tsx
<main className="page-shell diagram-theme-shadcn-default">…</main>
```

Use theme tokens for shared page surfaces, typography, neutral borders, icon/chip surfaces and layer fills. Keep intentional, content-specific editorial emphasis in the diagram's own semantic styles (for example, a named layer's heading and border color), separate from theme tokens. When comparing themes, preserve those styles unchanged. Avoid duplicating a theme just to change which content is emphasized.

## Adding a theme

Add a new CSS file with a `.diagram-theme-<slug>` class and definitions for the complete `--diagram-*` token contract. Add it to `index.css` and document its intended appearance here. Do not overwrite an existing preset. Keep one-off generated themes in a diagram page unless the user asks to add them to this shared library.
