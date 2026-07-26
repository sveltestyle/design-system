# Svelte Style — Design System

The documentation site and living style guide for
[Svelte Style](https://github.com/sveltestyle), the themeable
Svelte 5 component library.

- **Live site:** https://sveltestyle.dev

It documents every component with copy-paste examples, a color and token
reference, a visual **Theme Builder**, and a set of ready-made page templates
and application layouts.

> **Svelte 5 only.** Both this site and the library it documents are built with
> Svelte 5 / SvelteKit. There is no React, Vue, or web-components version.

## Using Svelte Style in your app

Set up the library
([`@sveltestyle/library`](https://www.npmjs.com/package/@sveltestyle/library))
with the [`@sveltestyle/sv`](https://www.npmjs.com/package/@sveltestyle/sv)
add-on for the official [`sv` CLI](https://svelte.dev/docs/cli/overview).

Create a new SvelteKit app with Svelte Style already wired up:

```bash
npx sv create my-app --add @sveltestyle/sv
```

Or add it to an existing SvelteKit project, from the project root:

```bash
npx sv add @sveltestyle/sv
```

The add-on installs the library, imports its CSS in your root layout, and can
also generate an app shell (`floating`, `bar` or `rail`), an editable
`theme.css`, a demo page, and `AGENTS.md` / `CLAUDE.md` for AI assistants.
To skip the prompts, pass the options up front:

```bash
npx sv add @sveltestyle/sv="layout:floating+theme:starter+demo:yes+aiDocs:yes"
```

Then see the [Getting Started](https://sveltestyle.dev/getting-started) guide.

## What it's for

- **Documentation** — a browsable reference for every component, prop, color,
  and design token in the library.
- **A playground** — experiment interactively: build and preview a palette in
  the **Theme Builder**, and try the full-page **templates** and app-shell
  **layouts** before dropping them into a real app.
- **A component workbench** — the site builds the
  [Svelte Style library](https://github.com/sveltestyle/library) **from
  source**, not from npm. Vite resolves `@sveltestyle/library` to a sibling
  checkout (`../library/src/lib`), so editing a component hot-reloads
  straight into the docs. You can develop, document, and test components against
  live examples **without publishing to npm** — publish only once you're happy.
  See [`vite.config.js`](./vite.config.js).

## Develop

Clone the library repo alongside this one, then run the dev server:

```bash
git clone git@github.com:sveltestyle/library.git ../library
npm install
npm run dev
```

The site runs on **http://localhost:8000**. Editing files in
`../library/src/lib/` hot-reloads instantly.

If your library checkout lives elsewhere, point `STYLEBAKERY_LIB` at it:

```bash
STYLEBAKERY_LIB=/path/to/sveltestyle npm run dev
```

## Build

```bash
npm run build      # static site → build/
npm run preview    # serve the production build locally
```

## Project structure

```
src/
  routes/
    (authenticated)/     ← pages that use the app shell
      components/         ← one documented page per component
      colors/             ← color & token reference
      theme-builder/      ← visual theme editor
      templates/          ← full-page templates
      layouts-demo/       ← app-shell layout gallery
      dashboard, forms, settings/ … ← example screens
    (anonymous)/          ← login / logout demos (no shell)
  lib/
    docs/                 ← DocsPage, DocExample, PropsTable, Playground …
    templates/            ← reusable page templates
    theme-*.js            ← Theme Builder model, presets, store
```

## License

MIT
