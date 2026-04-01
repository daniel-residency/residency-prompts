#!/usr/bin/env node
/**
 * Convert an HTML file to PDF using Playwright's Chromium.
 *
 * Usage: node html-to-pdf.mjs <input.html> <output.pdf>
 *
 * Renders the HTML with print media, then saves as a single-page
 * or multi-page PDF with background graphics enabled.
 */

import { chromium } from 'playwright';
import { resolve } from 'path';

const [inputPath, outputPath] = process.argv.slice(2);

if (!inputPath || !outputPath) {
  console.error('Usage: node html-to-pdf.mjs <input.html> <output.pdf>');
  process.exit(1);
}

const absInput = resolve(inputPath);
const absOutput = resolve(outputPath);

const browser = await chromium.launch();
const page = await browser.newPage();
await page.goto(`file://${absInput}`, { waitUntil: 'networkidle' });
await page.pdf({
  path: absOutput,
  format: 'Letter',
  printBackground: true,
  margin: { top: '0', right: '0', bottom: '0', left: '0' },
});
await browser.close();
console.log(`PDF saved to ${absOutput}`);
