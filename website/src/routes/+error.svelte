<!--
SPDX-FileCopyrightText: 2026 Farhan Kurnia Pratama

SPDX-License-Identifier: MIT OR Apache-2.0
-->

<script lang="ts">
    import { page } from '$app/state';
</script>

<svelte:head>
    <title>{page.status} · Pelers</title>
</svelte:head>

<main
    id="main"
    class="mx-auto w-full max-w-2xl px-4 py-16">
    <h1 class="text-2xl font-semibold">{page.status}</h1>
    <p class="mt-2 text-fg-muted">{page.error?.message}</p>
    <p class="mt-6"><a href="/" class="text-fg-accent underline">Go to the home page</a></p>
</main>
