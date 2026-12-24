// SPDX-FileCopyrightText: 2026 Farhan Kurnia Pratama
//
// SPDX-License-Identifier: MIT OR Apache-2.0

import { error } from '@sveltejs/kit';
import { docPage, site } from '#lib/pages.ts';
import type { EntryGenerator, PageLoad } from './$types';

export const entries: EntryGenerator = () => site.docs.map(page => ({ slug: page.slug }));

export const load: PageLoad = ({ params }) => {
    const page = docPage(params.slug);
    if (!page) error(404, 'Not found');
    return { page };
};
