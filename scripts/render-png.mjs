#!/usr/bin/env node

import { readFile, writeFile, mkdir } from 'node:fs/promises';
import path from 'node:path';
import process from 'node:process';
import { Resvg } from '@resvg/resvg-js';

function usage() {
  console.error('Usage: render-png.mjs <input.svg> <output.png> [width]');
  process.exit(1);
}

const [, , inputPath, outputPath, widthArg] = process.argv;

if (!inputPath || !outputPath) {
  usage();
}

const width = widthArg ? Number(widthArg) : 1920;
if (!Number.isFinite(width) || width <= 0) {
  console.error(`Invalid width: ${widthArg}`);
  process.exit(1);
}

const svg = await readFile(inputPath, 'utf8');
const resvg = new Resvg(svg, {
  fitTo: {
    mode: 'width',
    value: width,
  },
});

const pngData = resvg.render().asPng();
await mkdir(path.dirname(outputPath), { recursive: true });
await writeFile(outputPath, pngData);
