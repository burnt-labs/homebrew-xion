---
title: Historical rebuilds advance major casks without moving the latest channel
type: convention
scope: "Casks/*.rb"
confidence: 0.98
sources: [90]
updated: 2026-12-23
---
Historical rebuilds are backfills, not releases of the unversioned latest channel.
`AGENTS.md:22-27` documents that v4–v34 rebuilds skip the Homebrew generation step; their casks are supplied manually so they cannot move `Casks/xiond.rb` backward.
The checked-in v34 major cask points to rebuild 34.0.1 with the same four artifact checksums as its exact-version cask, while the 34.0.0 exact-version cask retains the original artifacts and the unversioned cask stays on 35.0.1.
Review a backfill for a new exact-version cask and a matching major-channel update; preserve existing exact-version artifacts and the latest channel rather than applying the ordinary three-cask release update mechanically.
Manual rebuild casks still participate in [[cask-release-validation-coverage]].
