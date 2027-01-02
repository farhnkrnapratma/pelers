// SPDX-FileCopyrightText: 2026 Farhan Kurnia Pratama
//
// SPDX-License-Identifier: MIT OR Apache-2.0

import type { NavLink } from '@farhnkrnapratma/docs-ui';
import type { Page, Site } from '../../scripts/content.ts';
import generated from './generated/pages.json';

export const site = generated as Site;

export const docsNav: NavLink[] = site.docs.map(page => ({
    href: `/docs/${page.slug}`,
    label: page.title,
    section: page.section || undefined
}));

export function docPage(slug: string): Page | undefined {
    return site.docs.find(page => page.slug === slug);
}
