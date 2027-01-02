<!--
SPDX-FileCopyrightText: 2026 Farhan Kurnia Pratama

SPDX-License-Identifier: MIT OR Apache-2.0
-->

<script lang="ts">
    import MdrsHtml from '@docvelte/docvelte/dom/MdrsHtml.svelte';
    import { enhanceHeadingAnchors, enhanceMarkdownContent } from '@docvelte/docvelte/dom';

    let { html }: { html: string } = $props();

    let article = $state<HTMLElement | null>(null);

    $effect(() => {
        void html;
        if (!article) return;
        void enhanceMarkdownContent({ container: article });
        enhanceHeadingAnchors(article);
    });
</script>

<article
    bind:this={article}
    class="mdrs min-w-0">
    <MdrsHtml {html} />
</article>
