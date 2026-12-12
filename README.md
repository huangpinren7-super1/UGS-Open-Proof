# UGS-Open-Proof

**Original work attribution: Ace Huang@Azure Stars 2026**

Canonical public archive: <https://github.com/huangpinren7-super1/UGS-Open-Proof>

## Purpose

UGS-Open-Proof is a curated, versioned public archive for proof materials selected for publication alongside specific UGS papers. It is intended to make the published supporting materials inspectable, citable, independently reviewable, reproducible where applicable, and suitable for later formalization (including Lean).

This repository is **not** a mirror of the private research repository. Only materials explicitly selected for a publication release will be imported. No proof materials have been imported in this initial framework release.

## Current scope

- Establish archive structure, provenance rules, citation metadata, and integrity checks.
- Preserve source identity, record identifiers, dependency relations, version/commit provenance, and original status labels.
- Keep original proof records distinct from editorial guides, crosswalks, and formalizations.
- Record the precise scope and limitations of every published claim.

The private working repository remains separate. The presence of a paper in preparation does not itself authorize copying all related working files; each first-batch import will be selected against the paper and the user's explicit instruction.

## Attribution

Any reuse of materials covered by the repository's custom terms must retain this attribution:

> Original work attribution: Ace Huang@Azure Stars 2026

It must also retain or provide the canonical repository URL, identify the source record/version/commit where available, and describe modifications. See [LICENSE](LICENSE).

## Repository map

| Path | Purpose |
|---|---|
| `proofs/derivations/` | Selected original derivations and proof records |
| `proofs/receipts/` | Verification receipts and computational evidence |
| `proofs/scripts/` | Source scripts and reproducibility instructions |
| `proofs/crosswalks/` | Paper-to-proof and interface crosswalks |
| `proofs/formalizations/` | Lean and other formal proof-assistant developments |
| `index/manifest.jsonl` | Machine-readable inventory of imported records |
| `index/checksums.sha256` | SHA-256 checksums for archived files |
| `docs/` | Reader and verification guidance |

Directories may contain only a README until selected materials are imported.

## Reading proof status

Original status labels are preserved verbatim. In particular, `PASS_LOCAL`, `PASS_SCOPED`, `PASS_GLOBAL`, `GLOBAL_PASS`, `OPEN`, and `PARTIAL` are not interchangeable. A normalized index status, when supplied, is supplementary and does not overwrite the source label.

A repository integrity check establishes file and manifest consistency only. It does **not** establish the truth of a mathematical theorem or upgrade a proof's stated status.

## Verification

From the repository root, run:

```bash
python scripts/verify_manifest.py
```

See [the verification walkthrough](docs/verification-walkthrough.md) and [provenance boundaries](PROVENANCE_AND_BOUNDARIES.md).

## Release state

This is the initial archive framework. The proof inventory is intentionally empty; paper-specific proof import, per-file rights review, and external archival DOI assignment are pending. No GitHub Actions or CI workflow is configured.

## Citation

See [CITATION.cff](CITATION.cff). A DOI will be added only after a versioned release has been successfully archived with the external repository service.

## Contributions

Please read [CONTRIBUTING.md](CONTRIBUTING.md) before proposing changes. Do not silently rewrite original mathematics, erase residual terms, alter source provenance, or promote a scoped result to a global result.
