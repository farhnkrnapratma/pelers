// SPDX-FileCopyrightText: 2026 Farhan Kurnia Pratama
//
// SPDX-License-Identifier: MIT OR Apache-2.0

import tailwindcss from '@tailwindcss/vite';
import adapter from '@sveltejs/adapter-static';
import { sveltekit } from '@sveltejs/kit/vite';
import { vitePreprocess } from '@sveltejs/vite-plugin-svelte';
import { defineConfig } from 'vite';

export default defineConfig({
    optimizeDeps: { exclude: ['@farhnkrnapratma/docs-ui', '@mdrs/dom', '@mdrs/editor'] },
    plugins: [
        tailwindcss(),
        sveltekit({
            preprocess: vitePreprocess(),
            adapter: adapter({ pages: 'dist', assets: 'dist', fallback: '404.html', strict: true }),
            prerender: { handleHttpError: 'fail' },
            csp: {
                mode: 'hash',
                directives: {
                    'default-src': ['self'],
                    'script-src': ['self', 'wasm-unsafe-eval'],
                    'style-src': ['self', 'unsafe-inline'],
                    'img-src': ['self', 'data:', 'blob:', 'https:'],
                    'font-src': ['self'],
                    'connect-src': ['self'],
                    'object-src': ['none'],
                    'base-uri': ['self'],
                    'form-action': ['self']
                }
            }
        })
    ]
});
