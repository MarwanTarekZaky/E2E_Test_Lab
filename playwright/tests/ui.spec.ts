
import { test, expect } from '@playwright/test';

const SAAS_WEB = process.env.SAAS_WEB || 'http://localhost:3000';
const TELEMETRY_WEB = process.env.TELEMETRY_WEB || 'http://localhost:5173';
const RAG_WEB = process.env.RAG_WEB || 'http://localhost:5175';

// Each test is independent; failures won't block others

test('SaaS Starter home renders', async ({ page }) => {
  await page.goto(SAAS_WEB);
  await expect(page.getByRole('heading', { name: 'SaaS Starter' })).toBeVisible();
});

test('Telemetry Dashboard title is visible', async ({ page }) => {
  await page.goto(TELEMETRY_WEB);
  await expect(page.getByText('Telemetry Dashboard')).toBeVisible();
});

test('RAG Knowledge Base header is visible', async ({ page }) => {
  await page.goto(RAG_WEB);
  await expect(page.getByText('RAG Knowledge Base')).toBeVisible();
});
