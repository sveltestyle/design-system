<script>
  import { Button } from '@sveltestyle/library';
  import CodeBlock from '$lib/docs/CodeBlock.svelte';

  const svCreate = `npx sv create my-app --add @sveltestyle/sv`;

  const svAdd = `npx sv add @sveltestyle/sv`;

  const svAddCi = `npx sv add @sveltestyle/sv="layout:floating+theme:starter+demo:yes+aiDocs:yes"`;

  const useComponent = `<script>
  import { Button, Card } from '@sveltestyle/library';
<\/script>

<Card title="Welcome">
  <Button variant="primary">Get started</Button>
</Card>`;

  const themeUsage = `<script>
  import { theme } from '@sveltestyle/library/theme';

  // toggle light / dark
  theme.toggle();
<\/script>`;

  const customTheme = `<!-- src/routes/+layout.svelte — the add-on sets this up for you -->
<script>
  import '@sveltestyle/library/css';
  import '$lib/theme.css'; // your tokens, loaded AFTER the library CSS
<\/script>`;
</script>

<div class="shell-content-inner docs-page">

  <div class="page-header">
    <div>
      <h1 class="page-title">Getting Started</h1>
      <p class="page-subtitle">Set up a project with the <code>sv</code> CLI and drop in your first component.</p>
    </div>
  </div>

  <section class="docs-section">
    <h2 class="docs-h2">1 · Set up with <code>sv</code></h2>
    <p>
      The <code>@sveltestyle/sv</code> add-on for the official
      <a href="https://svelte.dev/docs/cli/overview" rel="external">Svelte CLI</a> wires everything
      up for you. Create a new SvelteKit app with Sveltestyle already set up:
    </p>
    <CodeBlock code={svCreate} lang="bash" />
    <p class="docs-or">or add it to an existing SvelteKit project, from the project root:</p>
    <CodeBlock code={svAdd} lang="bash" />
    <p class="docs-or">
      It installs <code>@sveltestyle/library</code>, imports its CSS in your root layout, and asks
      whether you also want an app shell (<code>floating</code>, <code>bar</code> or
      <code>rail</code>), an editable <code>theme.css</code>, a demo page, and
      <code>AGENTS.md</code> / <code>CLAUDE.md</code> for AI assistants. It only adds to your project and
      is safe to run twice. To skip the prompts, pass every option up front:
    </p>
    <CodeBlock code={svAddCi} lang="bash" />
  </section>

  <section class="docs-section">
    <h2 class="docs-h2">2 · Use a component</h2>
    <p>Import any component by name and use it with Svelte 5 syntax.</p>
    <CodeBlock code={useComponent} lang="svelte" />
  </section>

  <section class="docs-section">
    <h2 class="docs-h2">3 · Light & dark mode</h2>
    <p>
      The <code>theme</code> store toggles a <code>data-theme</code> attribute on the document.
      All tokens have light and dark values, so components adapt automatically.
    </p>
    <CodeBlock code={themeUsage} lang="svelte" />
  </section>

  <section class="docs-section">
    <h2 class="docs-h2">4 · Custom themes</h2>
    <p>
      Build a palette visually in the <a href="/theme-builder">Theme Builder</a>, export a
      drop-in <code>theme.css</code>, and replace <code>src/lib/theme.css</code> with it. It loads after
      the library CSS, so its tokens win.
    </p>
    <CodeBlock code={customTheme} lang="html" />
    <div style="margin-top:var(--space-4)">
      <Button variant="primary" onclick={() => (location.href = '/theme-builder')}>
        <span class="material-symbols-outlined">tune</span> Open Theme Builder
      </Button>
    </div>
  </section>

  <section class="docs-section">
    <h2 class="docs-h2">Next steps</h2>
    <p>
      Browse the <a href="/components">Components</a> for live examples and copy-paste code, explore
      <a href="/templates">Templates</a> for full-page layouts, or check
      <a href="/colors">Colors &amp; Type</a> for the token reference.
    </p>
  </section>

</div>

<style>
  .docs-page { max-width: 56rem; }
  .docs-section { margin-top: var(--space-8); }
  .docs-h2 { font-size: var(--text-xl); font-weight: var(--font-semibold); margin-bottom: var(--space-3); }
  .docs-section > p { color: var(--color-text-muted); margin-bottom: var(--space-3); line-height: var(--leading-relaxed); }
  .docs-or { margin-top: var(--space-3) !important; }
</style>
