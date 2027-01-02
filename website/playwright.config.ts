// SPDX-FileCopyrightText: 2026 Farhan Kurnia Pratama
//
// SPDX-License-Identifier: MIT OR Apache-2.0

import { defineConfig, devices } from '@playwright/test';

export default defineConfig({
    testDir: 'e2e',
    fullyParallel: true,
    workers: process.env.CI ? 4 : undefined,
    expect: { timeout: 15_000 },
    forbidOnly: !!process.env.CI,
    reporter: process.env.CI ? [['junit', { outputFile: 'test-results/e2e.xml' }]] : 'list',
    use: { baseURL: 'http://localhost:4173' },
    webServer: {
        command: 'bunx vite preview --port 4173 --strictPort',
        url: 'http://localhost:4173',
        reuseExistingServer: !process.env.CI
    },
    projects: [
        { name: 'desktop', use: { ...devices['Desktop Chrome'] } },
        { name: 'mobile', use: { ...devices['Pixel 7'] } }
    ]
});
