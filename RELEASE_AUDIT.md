# Release audit

## Initial framework status — 2026-12-12

| Check | Status | Notes |
|---|---|---|
| Public repository and default branch | PASS | `huangpinren7-super1/UGS-Open-Proof`, `main` |
| Archive framework | PASS | Initial documentation and index structure |
| Correct attribution string | PASS | `Ace Huang@Azure Stars 2026` |
| Proof materials imported | NOT STARTED | Intentionally deferred until a paper-specific selection and explicit instruction |
| Private source repository mirrored | NO | This archive is not a full mirror |
| File-by-file third-party rights review | PENDING | Required before each import |
| Manifest populated | NO | Empty until proof records are selected |
| Integrity script | PRESENT | Checks manifest paths, hashes, and dependencies only |
| GitHub Actions / CI | NOT CONFIGURED | Deliberately not enabled |
| External archival DOI | NOT ASSIGNED | Consider after a reviewed, versioned release |

## Import gate for each paper

Before importing a paper's first proof batch:

1. Identify the exact paper version and the claims it makes.
2. Map each claim to the minimum necessary source records and dependencies.
3. Inspect each candidate file for rights, privacy, secrets, and third-party content.
4. Preserve source path, commit/version, record ID, status, and dependency links.
5. Copy only the explicitly selected materials.
6. Generate and verify SHA-256 checksums.
7. Review the public diff and release notes before publishing.

A successful repository audit does not certify mathematical correctness.
