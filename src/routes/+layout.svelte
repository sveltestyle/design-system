<script lang="ts">
  import '@sveltestyle/library/css';
  let { children } = $props();
</script>

{@render children?.()}
