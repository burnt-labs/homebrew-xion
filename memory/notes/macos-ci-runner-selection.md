---
title: macOS Homebrew CI selects the organization arm64 runner explicitly
type: convention
scope: .github/workflows/*.yml
confidence: 0.98
sources: [81, 82]
updated: 2026-12-01
---
macOS matrix legs use `runs-on: {group: macos-latest, labels: macos-latest-arm64}` (rendered via `fromJSON`); Linux legs retain `matrix.os`.
This selection is shared by `install` and `migrate-formula-to-cask` in `install.yml` and `test-bot` in `tests.yml`.
The group contains both architectures: PR #81 traced Homebrew setup failures to Intel assignments, so specifying the group alone is insufficient for this repository's setup.
When changing runner routing or adding a macOS job, preserve the explicit group-plus-arm64-label selection rather than treating the matrix's `macos-latest` string as the complete runner selector.
