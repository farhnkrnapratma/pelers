<!--
SPDX-FileCopyrightText: 2026 Farhan Kurnia Pratama

SPDX-License-Identifier: MIT OR Apache-2.0
-->

<script lang="ts">
    import Article from '#lib/Article.svelte';
    import { site } from '#lib/pages.ts';
    import { siteUrl } from '#lib/site.ts';
</script>

<svelte:head>
    <title>{site.home.title}</title>
    <meta
        name="description"
        content={site.home.description} />
    <link
        rel="canonical"
        href={siteUrl} />
</svelte:head>

<main
    id="main"
    class="mx-auto w-full max-w-4xl px-4 py-10">
    <Article html={site.home.html} />
</main>
