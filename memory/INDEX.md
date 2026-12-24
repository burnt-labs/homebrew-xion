# Team memory index

_Generated; do not edit by hand. Read full notes with memory_read._

## convention
- **Historical rebuilds advance major casks without moving the latest channel** (`cask-backfill-release-channels`) ["Casks/*.rb"] — Historical rebuilds are backfills, not releases of the unver

## gotcha
- **CODEOWNERS team references must use organization and team slug only** (`codeowners-team-reference-syntax`) [".github/CODEOWNERS"] — GitHub team owners use `@organization/team-slug`, not an org

## module
- **Release validation discovers casks automatically but separates checksum and runtime coverage** (`cask-release-validation-coverage`) ["{Casks/*.rb,.github/workflows/install.yml,scripts/check-cask-checksums.py}"] — New release casks enter CI automatically; adding a version d
