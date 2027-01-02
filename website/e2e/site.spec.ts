// SPDX-FileCopyrightText: 2026 Farhan Kurnia Pratama
//
// SPDX-License-Identifier: MIT OR Apache-2.0

import AxeBuilder from '@axe-core/playwright';
import { expect, test } from '@playwright/test';
import pages from '../src/lib/generated/pages.json' with { type: 'json' };

const paths = ['/', '/playground', ...pages.docs.map(page => `/docs/${page.slug}`)];

for (const path of paths) {
    test(`${path} has no accessibility violations or console errors`, async ({ page }) => {
        const errors: string[] = [];
        page.on('console', message => {
            if (message.type() === 'error') errors.push(message.text());
        });
        page.on('pageerror', error => errors.push(error.message));
        await page.goto(path);
        await page.waitForLoadState('networkidle');
        await expect(page.locator('#main, main').first()).toBeVisible();
        const { violations } = await new AxeBuilder({ page })
            .withTags(['wcag2a', 'wcag2aa', 'wcag21a', 'wcag21aa', 'wcag22aa'])
            .analyze();
        expect(
            violations.map(({ id, nodes }) => `${id}: ${nodes.map(node => node.target).join(', ')}`)
        ).toEqual([]);
        expect(errors).toEqual([]);
    });
}

test('docs pages render diagrams and link between each other', async ({ page }) => {
    await page.goto('/docs/api');
    await expect(page.getByRole('navigation', { name: 'Documentation' })).toBeVisible();
    await expect(page.getByRole('link', { name: 'API', exact: true }).first()).toHaveAttribute(
        'aria-current',
        'page'
    );
    await page.goto('/');
    await expect(page.locator('svg.pelers').first()).toBeVisible();
});

test('the playground renders as you type, shares links and refuses unsafe SVG', async ({
    page
}) => {
    await page.goto('/playground');
    const editor = page.getByRole('textbox', { name: 'Mermaid source' });
    const status = page.getByRole('status');
    await expect(status).toContainText('flowchart');
    await editor.fill('sequenceDiagram\n  Alice->>Bob: Hi');
    await expect(status).toContainText('sequence');
    await expect(page).toHaveURL(/#code=/);
    const shared = page.url();
    await page.goto('about:blank');
    await page.goto(shared);
    await expect(page.getByRole('textbox', { name: 'Mermaid source' })).toHaveValue(/Alice->>Bob/);
    await editor.fill('flowchart LR\n  A[<img src=x onerror=alert(1)>] --> B');
    await expect(page.locator('img[src="x"]')).toHaveCount(0);
    await editor.fill('flowchart LR\n  A -->');
    await expect(status).toContainText(/line|Expecting|error/i);
});
