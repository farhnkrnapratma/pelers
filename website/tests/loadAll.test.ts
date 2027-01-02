// SPDX-FileCopyrightText: 2026 Farhan Kurnia Pratama
//
// SPDX-License-Identifier: MIT OR Apache-2.0

import { expect, test } from 'bun:test';

const root = new URL('../', import.meta.url).pathname;
const sources = ['src/lib', 'scripts']
    .flatMap(dir => [...new Bun.Glob(`${dir}/**/*.{ts,svelte}`).scanSync({ cwd: root })])
    .filter(path => !path.startsWith('src/lib/generated/'))
    .sort();

test('every source file loads, so coverage reports the ones no test reaches', async () => {
    expect(sources.length).toBeGreaterThan(0);
    for (const source of sources) {
        expect(await import(`../${source}`)).toBeDefined();
    }
}, 120_000);
