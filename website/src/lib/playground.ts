// SPDX-FileCopyrightText: 2026 Farhan Kurnia Pratama
//
// SPDX-License-Identifier: MIT OR Apache-2.0

import { isSafeSvg } from '@docvelte/docvelte/dom/svgSafety.ts';

export interface RenderOptions {
    fontSize: number;
    padding: number;
    maxWidth: number;
    autoDirection: boolean;
}

export interface Rendered {
    svg: string;
    type: string;
    width: number;
    height: number;
}

export interface Failure {
    message: string;
    line?: number;
    column?: number;
    snippet?: string;
}

export type Outcome = { ok: true; svg: string; summary: string } | { ok: false; failure: Failure };

export function encodeSource(text: string): string {
    let binary = '';
    for (const byte of new TextEncoder().encode(text)) binary += String.fromCharCode(byte);
    return btoa(binary).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, '');
}

export function decodeSource(value: string): string {
    const bytes = Uint8Array.from(atob(value.replace(/-/g, '+').replace(/_/g, '/')), c =>
        c.charCodeAt(0)
    );
    return new TextDecoder('utf-8', { fatal: true }).decode(bytes);
}

export function sharedSource(hash: string): string | null {
    const code = new URLSearchParams(hash.replace(/^#/, '')).get('code');
    return code === null ? null : decodeSource(code);
}

export function renderOptions(options: RenderOptions) {
    const { maxWidth, ...rest } = options;
    return maxWidth > 0 ? { ...rest, maxWidth } : rest;
}

export function runRender(
    render: (source: string, options: ReturnType<typeof renderOptions>) => Rendered,
    source: string,
    options: RenderOptions,
    now: () => number = () => performance.now()
): Outcome {
    const started = now();
    try {
        const result = render(source, renderOptions(options));
        if (!isSafeSvg(result.svg)) {
            return {
                ok: false,
                failure: { message: 'The rendered SVG failed the safety check and was not shown.' }
            };
        }
        const elapsed = now() - started;
        return {
            ok: true,
            svg: result.svg,
            summary: `${result.type} · ${Math.round(result.width)} × ${Math.round(result.height)} · ${Math.round(elapsed * 1000).toLocaleString('en-US')} µs`
        };
    } catch (error) {
        const { message, line, column, snippet } = error as Failure;
        return { ok: false, failure: { message: String(message ?? error), line, column, snippet } };
    }
}
