// SPDX-FileCopyrightText: 2026 Farhan Kurnia Pratama
//
// SPDX-License-Identifier: MIT OR Apache-2.0

import { afterEach, describe, expect, test } from 'bun:test';
import { flushSync, mount, unmount } from 'svelte';
import { docPage, docsNav, site } from '../src/lib/pages.ts';
import { pageTitle } from '../src/lib/site.ts';

const component = async (path: string) => ((await import(path)) as { default: never }).default;
const mounted: object[] = [];

afterEach(() => {
    for (const instance of mounted.splice(0)) void unmount(instance);
    document.body.innerHTML = '';
});

function render(Component: never, props: Record<string, unknown>) {
    const target = document.createElement('div');
    document.body.append(target);
    mounted.push(mount(Component, { target, props: props as never }));
    flushSync();
    return target;
}

describe('site data', () => {
    test('titles pages and finds docs by slug', () => {
        expect(pageTitle('API')).toBe('API · Pelers');
        expect(pageTitle('Pelers playground')).toBe('Pelers playground');
        expect(docPage('api')?.title).toBe('API');
        expect(docPage('missing')).toBeUndefined();
        expect(docsNav).toHaveLength(site.docs.length);
        expect(docsNav[0]).toEqual({ href: '/docs/api', label: 'API', section: 'Guide' });
    });
});

describe('components', () => {
    test('Article renders page HTML with heading anchors', async () => {
        const target = render(await component('../src/lib/Article.svelte'), {
            html: '<h2 id="intro">Intro</h2><p>Text</p>'
        });
        expect(target.querySelector('article.mdrs h2')?.textContent).toContain('Intro');
        expect(target.querySelector('article p')?.textContent).toBe('Text');
    }, 30_000);

    test('Brand draws the logo at the requested size', async () => {
        const target = render(await component('../src/lib/Brand.svelte'), { size: '2em' });
        expect(target.querySelector('img')?.getAttribute('style')).toContain('height: 2em');
        expect(target.textContent).toBe('Pelers');
    });
});
