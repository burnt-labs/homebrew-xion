---
title: CODEOWNERS team references must use organization and team slug only
type: gotcha
scope: ".github/CODEOWNERS"
confidence: 0.99
sources: [91]
updated: 2026-12-24
---
GitHub team owners use `@organization/team-slug`, not an organization/team hierarchy.
The checked-out `.github/CODEOWNERS` uses `@burnt-labs/burnt-engineering/burnt-devops` on all four ownership lines, including the catch-all; these are invalid team references, not a fallback ownership chain.
PR #91 proposes replacing each with `@burnt-labs/burnt-devops` without changing the path patterns.
Review ownership changes for resolvable two-component team references; a matching path alone does not establish effective ownership.
The PR's reported API validation and organization approval rules are external claims, not settings established by this repository file.
