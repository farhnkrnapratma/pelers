// SPDX-FileCopyrightText: 2026 Farhan Kurnia Pratama
//
// SPDX-License-Identifier: MIT OR Apache-2.0

import { siteUrl } from '../src/lib/site.ts';
import { writeSite } from './content.ts';

const site = writeSite(new URL('../', import.meta.url).pathname, siteUrl);
console.log(`generated ${site.docs.length + 1} pages`);
