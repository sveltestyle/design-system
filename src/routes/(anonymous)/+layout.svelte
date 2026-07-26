<script>
  import '@sveltestyle/library/css';
  import { onMount } from 'svelte';
  import { theme } from '@sveltestyle/library/theme';
  let { children } = $props();
  onMount(() => theme.init());
</script>

{@render children?.()}
