<!--
SPDX-FileCopyrightText: 2026 Farhan Kurnia Pratama

SPDX-License-Identifier: MIT OR Apache-2.0
-->

<script lang="ts">
    import Checkbox from '@farhnkrnapratma/docs-ui/components/Checkbox.svelte';
    import Dropdown from '@farhnkrnapratma/docs-ui/components/Dropdown.svelte';
    import IconButton from '@farhnkrnapratma/docs-ui/components/IconButton.svelte';
    import Input from '@farhnkrnapratma/docs-ui/components/Input.svelte';
    import PlaygroundShell from '@farhnkrnapratma/docs-ui/layout/PlaygroundShell.svelte';
    import { Copy, Download, Link } from '@lucide/svelte';
    import { replaceState } from '$app/navigation';
    import CodeEditor from '@mdrs/editor/CodeEditor.svelte';
    import { onMount } from 'svelte';
    import Brand from '#lib/Brand.svelte';
    import { encodeSource, type Failure, type Rendered, runRender, sharedSource } from '#lib/playground.ts';
    import { pageTitle, siteName, siteUrl } from '#lib/site.ts';
    import example from '../../../content/playground.mmd?raw';
    import samples from '../../../content/samples.json';

    type Engine = { render: (source: string, options: object) => Rendered };

    const sampleOptions = Object.keys(samples).map(type => ({ value: type, label: type }));

    let engine = $state<Engine>();
    let loadError = $state('');
    let code = $state(example.trimEnd());
    let sample = $state('');
    let fontSize = $state(16);
    let maxWidth = $state(0);
    let padding = $state(8);
    let autoDirection = $state(false);
    let svg = $state('');
    let summary = $state('');
    let failure = $state<Failure | null>(null);
    let notice = $state('');

    onMount(() => {
        try {
            code = sharedSource(location.hash) ?? code;
        } catch {
            notice = 'The shared link could not be read.';
        }
        import('@farhnkrnapratma/pelers/lazy')
            .then(async lib => {
                await lib.load();
                engine = lib as unknown as Engine;
            })
            .catch((error: unknown) => {
                loadError = error instanceof Error ? error.message : String(error);
            });
    });

    $effect(() => {
        const lib = engine;
        if (!lib) return;
        const text = code;
        const options = { fontSize, padding, maxWidth, autoDirection };
        const timer = setTimeout(() => {
            const outcome = runRender(lib.render, text, options);
            if (outcome.ok) {
                svg = outcome.svg;
                summary = outcome.summary;
                failure = null;
            } else {
                failure = outcome.failure;
            }
            replaceState(`#code=${encodeSource(text)}`, {});
        }, 120);
        return () => clearTimeout(timer);
    });

    function pickSample() {
        if (sample) code = samples[sample as keyof typeof samples];
    }

    function flash(text: string) {
        notice = text;
        setTimeout(() => (notice = ''), 1500);
    }

    async function copy(text: string, done: string) {
        try {
            await navigator.clipboard.writeText(text);
            flash(done);
        } catch {
            flash('Copying is not allowed here.');
        }
    }

    function download() {
        const url = URL.createObjectURL(new Blob([svg], { type: 'image/svg+xml' }));
        const link = document.createElement('a');
        link.href = url;
        link.download = 'diagram.svg';
        link.click();
        URL.revokeObjectURL(url);
    }

</script>

<svelte:head>
    <title>{pageTitle('Playground')}</title>
    <meta
        name="description"
        content="Render Mermaid diagrams to SVG in the browser with Pelers." />
    <link
        rel="canonical"
        href="{siteUrl}/playground" />
</svelte:head>

<PlaygroundShell
    homeLabel="{siteName} home"
    title="{siteName} playground"
    sourceLabel="Mermaid"
    outputLabel="SVG"
    storageKey="pelers-playground-split">
    {#snippet brand()}<Brand size="1.6em" />{/snippet}
    {#snippet options()}
        <Dropdown
            label="Example"
            placeholder="Choose a type"
            size="sm"
            fullWidth
            options={sampleOptions}
            bind:value={sample}
            onChange={pickSample} />
        <div class="grid grid-cols-3 gap-2">
            <Input
                variant="floating"
                type="number"
                label="Font size"
                min="8"
                max="40"
                bind:value={fontSize} />
            <Input
                variant="floating"
                type="number"
                label="Max width"
                min="0"
                step="40"
                title="0 means no limit"
                bind:value={maxWidth} />
            <Input
                variant="floating"
                type="number"
                label="Padding"
                min="0"
                max="64"
                bind:value={padding} />
        </div>
        <Checkbox
            label="Auto direction"
            bind:checked={autoDirection} />
    {/snippet}
    {#snippet actions()}
        <IconButton
            ariaLabel="Copy link"
            tooltip="Copy link"
            tooltipPlacement="bottom"
            onclick={() => copy(location.href, 'Link copied')}>
            <Link class="size-4" />
        </IconButton>
    {/snippet}
    {#snippet outputActions()}
        <IconButton
            ariaLabel="Copy SVG"
            tooltip="Copy SVG"
            tooltipPlacement="bottom"
            variant="ghost"
            size="xs"
            disabled={!svg}
            onclick={() => copy(svg, 'SVG copied')}>
            <Copy class="size-3.5" />
        </IconButton>
        <IconButton
            ariaLabel="Download SVG"
            tooltip="Download SVG"
            tooltipPlacement="bottom"
            tooltipAlign="right"
            variant="ghost"
            size="xs"
            disabled={!svg}
            onclick={download}>
            <Download class="size-3.5" />
        </IconButton>
    {/snippet}
    {#snippet source()}
        <CodeEditor
            bind:value={code}
            language="mermaid"
            label="Mermaid source" />
    {/snippet}
    {#snippet output()}
        <!-- svelte-ignore a11y_no_noninteractive_tabindex -->
        <div
            role="region"
            aria-label="Rendered diagram"
            tabindex="0"
            class="preview flex min-h-0 flex-1 items-start justify-center overflow-auto p-4">
            {@html svg}
        </div>
    {/snippet}
    {#snippet status()}
        <p class="truncate">
            {notice || (engine ? summary : loadError || 'Loading the renderer…')}
        </p>
        {#if failure}
            <div class="text-fg-danger">
                {failure.message}{#if failure.line}
                    (line {failure.line}, column {failure.column}){/if}
                {#if failure.snippet}<pre class="mt-1 overflow-x-auto font-mono text-code">{failure.snippet}</pre>{/if}
            </div>
        {/if}
    {/snippet}
</PlaygroundShell>

<style>
    .preview {
        background: var(--base00);
        --pelers-bg: var(--base00);
        --pelers-fg: var(--scheme-fg);
        --pelers-muted: var(--scheme-fg-muted);
        --pelers-line: var(--scheme-fg-secondary);
        --pelers-surface: var(--scheme-surface-subtle);
        --pelers-surface-alt: color-mix(in oklab, var(--scheme-fg) 10%, var(--base00));
        --pelers-border: var(--base02);
        --pelers-accent: var(--scheme-fg-accent);
    }
</style>
