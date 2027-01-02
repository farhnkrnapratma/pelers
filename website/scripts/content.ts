// SPDX-FileCopyrightText: 2026 Farhan Kurnia Pratama
//
// SPDX-License-Identifier: MIT OR Apache-2.0

import { copyFileSync, mkdirSync, readdirSync, readFileSync, writeFileSync } from 'node:fs';
import { createRequire } from 'node:module';
import { dirname, join } from 'node:path';
import { prepareMarkdownPage } from '@mdrs/core';

export interface Page {
    slug: string;
    title: string;
    description: string;
    section: string;
    order: number;
    html: string;
    headings: { id: string; text: string; level: number }[];
}

export interface Site {
    home: Page;
    docs: Page[];
}

const FRONT_MATTER = /^---\n([\s\S]*?)\n---\n/;

export function splitFrontMatter(source: string): { meta: Record<string, string>; body: string } {
    const match = FRONT_MATTER.exec(source);
    if (!match) return { meta: {}, body: source };
    const meta: Record<string, string> = {};
    for (const line of match[1].split('\n')) {
        const colon = line.indexOf(':');
        if (colon > 0) meta[line.slice(0, colon).trim()] = line.slice(colon + 1).trim();
    }
    return { meta, body: source.slice(match[0].length) };
}

export function buildPage(slug: string, source: string, origin: string): Page {
    const { meta, body } = splitFrontMatter(source);
    if (!meta.title) throw new Error(`${slug} has no title in its front matter`);
    const page = prepareMarkdownPage(body, { internalOrigins: [origin] });
    return {
        slug,
        title: meta.title,
        description: meta.description ?? '',
        section: meta.section ?? '',
        order: Number(meta.order ?? 0),
        html: page.html,
        headings: page.headings
    };
}

export function buildSite(contentDir: string, origin: string): Site {
    const read = (path: string) => readFileSync(join(contentDir, path), 'utf8');
    const docs = readdirSync(join(contentDir, 'docs'))
        .filter(name => name.endsWith('.mdrs'))
        .map(name => buildPage(name.slice(0, -'.mdrs'.length), read(`docs/${name}`), origin))
        .sort((a, b) => a.order - b.order || a.slug.localeCompare(b.slug));
    return { home: buildPage('', read('home.mdrs'), origin), docs };
}

export function writeSite(root: string, origin: string): Site {
    const site = buildSite(join(root, 'content'), origin);
    const generated = join(root, 'src/lib/generated');
    mkdirSync(generated, { recursive: true });
    writeFileSync(join(generated, 'pages.json'), `${JSON.stringify(site)}\n`);
    const ui = dirname(
        createRequire(join(root, 'package.json')).resolve('@farhnkrnapratma/docs-ui/package.json')
    );
    mkdirSync(join(root, 'static'), { recursive: true });
    for (const script of ['theme-init.js', 'accessibility-init.js']) {
        copyFileSync(join(ui, 'src/static', script), join(root, 'static', script));
    }
    return site;
}
