---
title: Release validation discovers casks automatically but separates checksum and runtime coverage
type: module
scope: "{Casks/*.rb,.github/workflows/install.yml,scripts/check-cask-checksums.py}"
confidence: 0.99
sources: [87]
updated: 2026-12-17
---
New release casks enter CI automatically; adding a version does not require a workflow matrix edit.
`.github/workflows/install.yml` discovers every `Casks/*.rb` and installs each on its macOS arm64 runner and Ubicloud Linux runner.
Separately, `scripts/check-cask-checksums.py` defaults to every cask and requires macOS/Linux × arm/intel URL/checksum entries matching the release's checksum manifest.
Thus all four artifact checksums are checked, but the install matrix is not a four-architecture runtime test.
When reviewing generated releases, distinguish manifest validation from executable coverage; preserve discovery rather than adding explicit version entries.
