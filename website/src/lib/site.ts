// SPDX-FileCopyrightText: 2026 Farhan Kurnia Pratama
//
// SPDX-License-Identifier: MIT OR Apache-2.0

import type { NavLink } from '@farhnkrnapratma/docs-ui';

export const siteName = 'Pelers';
export const siteUrl = 'https://pelers.fkp.my.id';
export const repositoryUrl = 'https://github.com/farhnkrnapratma/pelers';
export const packageName = '@farhnkrnapratma/pelers';

export const headerLinks: NavLink[] = [
    { href: '/docs/api', label: 'Docs' },
    { href: '/playground', label: 'Playground' },
    { href: repositoryUrl, label: 'GitHub', external: true }
];

export const footerLinks: NavLink[] = [
    { href: repositoryUrl, label: 'Source' },
    { href: `https://www.npmjs.com/package/${packageName}`, label: 'npm' },
    { href: 'https://crates.io/crates/pelers', label: 'crates.io' }
];

export function pageTitle(title: string): string {
    return title.startsWith(siteName) ? title : `${title} · ${siteName}`;
}
