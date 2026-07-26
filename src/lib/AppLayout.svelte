<script>
  import { page } from '$app/stores';
  import { ThemeToggle,
           TopBarLayout, LeftBarLayout, RightBarLayout, BottomBarLayout, IconRailLayout,
           FloatingTopLayout, FloatingLeftLayout, FloatingDockLayout } from '@sveltestyle/library';
  import { APP_NAV } from '$lib/app-nav.js';
  import { appMode } from '$lib/app-mode.svelte.js';

  let { children, onbuilder } = $props();

  // Which layout component is active.
  let tpl = $derived(appMode.template);

  // Adapt the demo's APP_NAV (+ current route) into the library menu contract
  // ({ brand, sections:[{label,items:[{id,label,icon,href,children}]}], active }).
  // `id` = href so active-by-route works with the layout components.
  let libMenu = $derived.by(() => {
    const path = $page.url.pathname;
    return {
      brand: { label: APP_NAV.brand, icon: APP_NAV.brandIcon, href: '/' },
      active: path,
      sections: APP_NAV.sections.map((s) => ({
        label: s.label,
        items: s.items.map((it) => ({
          id: it.href, label: it.label, icon: it.icon, href: it.href,
          badge: it.badge,
          children: it.children?.map((c) => ({ id: c.href, label: c.label, icon: c.icon, href: c.href })),
        })),
      })),
    };
  });
</script>

<!-- Routed page content. Marked so the favicon brand override below
     skips any demo layouts rendered inside a page. -->
{#snippet routed()}
  <div class="app-page">{@render children?.()}</div>
{/snippet}

{#snippet builderActions()}
  <button class="btn btn-secondary btn-sm" onclick={() => onbuilder?.()}>
    <span class="material-symbols-outlined" style="font-size:1.05rem">tune</span> Theme Builder
  </button>
  <ThemeToggle />
{/snippet}

<div class="app-shell">
<!-- ─────────────── SIDEBAR ─────────────── -->
{#if tpl === 'sidebar'}
  <LeftBarLayout menu={libMenu}>
    {@render routed()}
  </LeftBarLayout>

<!-- ─────────────── TOP BAR ─────────────── -->
{:else if tpl === 'topbar'}
  <TopBarLayout menu={libMenu} actions={builderActions}>
    {@render routed()}
  </TopBarLayout>

<!-- ─────────────── HYBRID (top + side) ─────────────── -->
{:else if tpl === 'hybrid' || tpl === 'top-left'}
  <TopBarLayout menu={libMenu} actions={builderActions}>
    <LeftBarLayout menu={libMenu}>
      {@render routed()}
    </LeftBarLayout>
  </TopBarLayout>

<!-- ─────────────── RIGHT SIDEBAR ─────────────── -->
{:else if tpl === 'right'}
  <RightBarLayout menu={libMenu}>
    {@render routed()}
  </RightBarLayout>

<!-- ─────────────── FLOATING CARD ─────────────── -->
{:else if tpl === 'card'}
  <FloatingLeftLayout menu={libMenu}>
    {@render routed()}
  </FloatingLeftLayout>

<!-- ─────────────── FLOATING TOP ─────────────── -->
{:else if tpl === 'floattop'}
  <FloatingTopLayout menu={libMenu} actions={builderActions}>
    {@render routed()}
  </FloatingTopLayout>

<!-- ─────────────── FLOATING DOCK ─────────────── -->
{:else if tpl === 'dock'}
  <FloatingDockLayout menu={libMenu}>
    {@render routed()}
  </FloatingDockLayout>

<!-- ─────────────── ICON RAIL ─────────────── -->
{:else if tpl === 'rail'}
  <IconRailLayout menu={libMenu}>
    {@render routed()}
  </IconRailLayout>

<!-- ─────────────── BOTTOM BAR ─────────────── -->
{:else if tpl === 'bottom'}
  <BottomBarLayout menu={libMenu}>
    {@render routed()}
  </BottomBarLayout>

<!-- ─────────────── NESTED: icon rail + left ─────────────── -->
{:else if tpl === 'rail-left'}
  <IconRailLayout menu={libMenu}>
    <LeftBarLayout menu={libMenu}>
      {@render routed()}
    </LeftBarLayout>
  </IconRailLayout>

<!-- ─────────────── NESTED: rail + top + left ─────────────── -->
{:else if tpl === 'rail-top-left'}
  <IconRailLayout menu={libMenu}>
    <TopBarLayout menu={libMenu} actions={builderActions}>
      <LeftBarLayout menu={libMenu}>
        {@render routed()}
      </LeftBarLayout>
    </TopBarLayout>
  </IconRailLayout>

<!-- ─────────────── NESTED: stacked top bars ─────────────── -->
{:else if tpl === 'top-top'}
  <TopBarLayout menu={libMenu} actions={builderActions}>
    <TopBarLayout menu={libMenu}>
      {@render routed()}
    </TopBarLayout>
  </TopBarLayout>

<!-- ─────────────── NESTED: left + top ─────────────── -->
{:else if tpl === 'left-top'}
  <LeftBarLayout menu={libMenu}>
    <TopBarLayout menu={libMenu} actions={builderActions}>
      {@render routed()}
    </TopBarLayout>
  </LeftBarLayout>

<!-- ─────────────── NESTED: top + left floating ─────────────── -->
{:else if tpl === 'float-both'}
  <FloatingTopLayout menu={libMenu} actions={builderActions}>
    <FloatingLeftLayout menu={libMenu}>
      {@render routed()}
    </FloatingLeftLayout>
  </FloatingTopLayout>

<!-- ─────────────── FALLBACK (plain content) ─────────────── -->
{:else}
  <div class="nl nl-col" style="height:100vh">
    <div class="nl-fill nl-scroll">{@render routed()}</div>
  </div>
{/if}
</div>

<style>
  /* Both wrappers are layout-neutral so the shell keeps its flex/height rules. */
  .app-shell, .app-page { display: contents; }

  /* Site-only: the library brand only takes a Material Symbols name, so swap
     the site's own menu icon (brand.icon) for the favicon. Demo layouts inside
     pages (.app-page) keep their icons. Depends on the library's brand classes. */
  .app-shell :global(:is(.sb-brand-icon, .tb-brand-icon, .nlf-brand-icon, .ir-brand .material-symbols-outlined):not(.app-page *)) {
    display: inline-block;
    flex-shrink: 0;
    width: var(--space-6);
    height: var(--space-6);
    font-size: 0;
    color: transparent;
    background: url('/favicon.svg') center / contain no-repeat;
  }
</style>
