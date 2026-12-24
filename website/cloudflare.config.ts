// SPDX-FileCopyrightText: 2026 Farhan Kurnia Pratama
//
// SPDX-License-Identifier: MIT OR Apache-2.0

import { defineConfig } from 'cf/config';

export default defineConfig({
    accountId: '3985be7f09c2a20f84cfe6179f8a84d5',
    worker: {
        name: 'pelers-website',
        compatibilityDate: '2026-11-20',
        domains: ['pelers.fkp.my.id']
    }
});
