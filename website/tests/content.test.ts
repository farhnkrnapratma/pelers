// SPDX-FileCopyrightText: 2026 Farhan Kurnia Pratama
//
// SPDX-License-Identifier: MIT OR Apache-2.0

import { afterAll, describe, expect, test } from 'bun:test';
import { cpSync, mkdirSync, mkdtempSync, readFileSync, rmSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { buildPage, buildSite, splitFrontMatter, writeSite } from '../scripts/content.ts';

const root = new URL('../', import.meta.url).pathname;
const origin = 'https://pelers.fkp.my.id';
const scratch = mkdtempSync(join(tmpdir(), 'pelers-website-'));

afterAll(() => rmSync(scratch, { recursive: true, force: true }));

describe('front matter', () => {
    test('splits key/value front matter from the body', () => {
        expect(splitFrontMatter('---\ntitle: A: B\nnot a pair\n---\n# Hi\n')).toEqual({
            meta: { title: 'A: B' },
            body: '# Hi\n'
        });
        expect(splitFrontMatter('# No front matter')).toEqual({
            meta: {},
            body: '# No front matter'
        });
    });

    test('requires a title and fills defaults', () => {
        expect(() => buildPage('x', '# Untitled', origin)).toThrow('x has no title');
        const page = buildPage('x', '---\ntitle: X\n---\n## Part\n', origin);
        expect(page).toMatchObject({
            slug: 'x',
            title: 'X',
            description: '',
            section: '',
            order: 0
        });
        expect(page.headings.map(heading => heading.text)).toEqual(['Part']);
    });
});

describe('site', () => {
    test('builds every doc in order with diagrams rendered by Pelers', () => {
        const site = buildSite(join(root, 'content'), origin);
        expect(site.docs.map(page => page.slug)).toEqual([
            'api',
            'theming',
            'compatibility',
            'security'
        ]);
        expect(site.docs.every(page => page.section === 'Guide')).toBe(true);
        expect(site.home.title).toStartWith('Pelers');
        const html = [site.home, ...site.docs].map(page => page.html).join('');
        expect(html).toContain('class="pelers pelers-flowchart"');
        expect(html).not.toContain('<script');
    });

    test('sorts by slug when the order ties and writes the generated files', () => {
        const project = join(scratch, 'project');
        mkdirSync(join(project, 'content/docs'), { recursive: true });
        writeFileSync(join(project, 'content/home.mdrs'), '---\ntitle: Home\n---\nHi\n');
        writeFileSync(join(project, 'content/docs/b.mdrs'), '---\ntitle: B\n---\nB\n');
        writeFileSync(join(project, 'content/docs/a.mdrs'), '---\ntitle: A\n---\nA\n');
        writeFileSync(join(project, 'content/docs/notes.txt'), 'skip');
        writeFileSync(join(project, 'package.json'), '{}');
        cpSync(
            join(root, 'node_modules/@farhnkrnapratma'),
            join(project, 'node_modules/@farhnkrnapratma'),
            { recursive: true, dereference: true }
        );
        const site = writeSite(project, origin);
        expect(site.docs.map(page => page.slug)).toEqual(['a', 'b']);
        const written = JSON.parse(
            readFileSync(join(project, 'src/lib/generated/pages.json'), 'utf8')
        );
        expect(written.home.title).toBe('Home');
        expect(readFileSync(join(project, 'static/theme-init.js'), 'utf8').length).toBeGreaterThan(
            0
        );
    });
});
