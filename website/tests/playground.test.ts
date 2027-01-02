// SPDX-FileCopyrightText: 2026 Farhan Kurnia Pratama
//
// SPDX-License-Identifier: MIT OR Apache-2.0

import { describe, expect, test } from 'bun:test';
import {
    decodeSource,
    encodeSource,
    renderOptions,
    runRender,
    sharedSource
} from '../src/lib/playground.ts';

const options = { fontSize: 16, padding: 8, maxWidth: 0, autoDirection: false };
const clock = () => {
    let tick = 0;
    return () => (tick += 2.5);
};

describe('shared links', () => {
    test('round-trip Unicode source text through URL-safe base64', () => {
        const text = 'flowchart LR\n  A["héllo ✓"] --> B?';
        const encoded = encodeSource(text);
        expect(encoded).not.toMatch(/[+/=]/);
        expect(decodeSource(encoded)).toBe(text);
        expect(sharedSource(`#code=${encoded}`)).toBe(text);
        expect(sharedSource('#other=1')).toBeNull();
        expect(sharedSource('')).toBeNull();
    });

    test('reject text that is not base64 or not UTF-8', () => {
        expect(() => sharedSource('#code=%%%')).toThrow();
        expect(() => decodeSource(btoa('\xff\xfe'))).toThrow();
    });
});

describe('runRender', () => {
    test('passes maxWidth only when it is set', () => {
        expect(renderOptions(options)).toEqual({ fontSize: 16, padding: 8, autoDirection: false });
        expect(renderOptions({ ...options, maxWidth: 320 })).toMatchObject({ maxWidth: 320 });
    });

    test('summarizes a safe render', () => {
        const svg =
            '<svg xmlns="http://www.w3.org/2000/svg" class="pelers"><g><rect width="1" height="1"/></g></svg>';
        const outcome = runRender(
            () => ({ svg, type: 'flowchart', width: 99.6, height: 40.2 }),
            'x',
            options,
            clock()
        );
        expect(outcome).toEqual({ ok: true, svg, summary: 'flowchart · 100 × 40 · 2,500 µs' });
    });

    test('refuses SVG that fails the safety check', () => {
        const svg = '<svg xmlns="http://www.w3.org/2000/svg"><script>alert(1)</script></svg>';
        const outcome = runRender(
            () => ({ svg, type: 'flowchart', width: 1, height: 1 }),
            'x',
            options
        );
        expect(outcome.ok).toBe(false);
        expect(outcome.ok || outcome.failure.message).toContain('safety check');
    });

    test('reports parse errors with their position and plain throws', () => {
        const error = Object.assign(new Error('Unexpected token'), {
            line: 2,
            column: 5,
            snippet: 'A -->'
        });
        expect(
            runRender(
                () => {
                    throw error;
                },
                'x',
                options
            )
        ).toEqual({
            ok: false,
            failure: { message: 'Unexpected token', line: 2, column: 5, snippet: 'A -->' }
        });
        expect(
            runRender(
                () => {
                    throw 'boom';
                },
                'x',
                options
            )
        ).toMatchObject({ ok: false, failure: { message: 'boom' } });
    });
});
