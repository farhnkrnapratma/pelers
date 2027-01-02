<!--
SPDX-FileCopyrightText: 2026 Farhan Kurnia Pratama

SPDX-License-Identifier: MIT OR Apache-2.0
-->

<script lang="ts">
    import DocsLayout from '@farhnkrnapratma/docs-ui/layout/DocsLayout.svelte';
    import Article from '#lib/Article.svelte';
    import { docsNav } from '#lib/pages.ts';
    import { pageTitle, siteUrl } from '#lib/site.ts';

    let { data } = $props();
</script>

<svelte:head>
    <title>{pageTitle(data.page.title)}</title>
    <meta
        name="description"
        content={data.page.description} />
    <link
        rel="canonical"
        href="{siteUrl}/docs/{data.page.slug}" />
</svelte:head>

<DocsLayout
    nav={docsNav}
    current="/docs/{data.page.slug}"
    headings={data.page.headings}>
    <Article html={data.page.html} />
</DocsLayout>
