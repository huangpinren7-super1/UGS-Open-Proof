# UGS-Open-Proof

**Original work attribution: Ace Huang@Azure Stars 2026**

Canonical public archive: <https://github.com/huangpinren7-super1/UGS-Open-Proof>

## Purpose

UGS-Open-Proof is a curated, versioned public archive for proof materials selected for publication alongside specific UGS papers. It is intended to make the published supporting materials inspectable, citable, independently reviewable, reproducible where applicable, and suitable for later formalization (including Lean).

This repository is **not** a mirror of the private research repository. Only materials explicitly selected for a publication release are imported. The first paper-specific batch is the curated UGS-Mv0.1 proof/dependency set; see the crosswalk below. Subsequent, explicitly versioned corrections are added as provenance-preserving supplements rather than silent rewrites.

## Current scope

- Establish archive structure, provenance rules, citation metadata, and integrity checks.
- Import the first paper-specific set: 91 original proof/receipt records supporting UGS-Mv0.1, plus its paper-to-proof crosswalk.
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

See the [UGS-Mv0.1 paper-to-proof crosswalk](proofs/crosswalks/UGS-Mv0.1_Paper-Proof-Dependency-Crosswalk.md) for theorem locations, exact source records, dependencies, and scope/status boundaries.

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

The first UGS-Mv0.1 paper-specific proof batch remains archived with its original source identities. A 2026-12-13 M12 addendum adds the controlling UGS-native Stage III proof and proof-provenance corrigendum as two separately indexed records; the historical Appendix-E.2 alternative and earlier intermediate receipts remain preserved and are explicitly classified in the crosswalk. The manifest and SHA-256 index include the addendum. The source DOCX remains the user-uploaded attachment and is identified by its SHA-256 in the crosswalk; it is not mirrored in this public repository. Separate file-by-file rights/privacy review and external archival DOI assignment remain pending. No GitHub Actions or CI workflow is configured.

## Citation

See [CITATION.cff](CITATION.cff). A DOI will be added only after a versioned release has been successfully archived with the external repository service.

## Contributions

Please read [CONTRIBUTING.md](CONTRIBUTING.md) before proposing changes. Do not silently rewrite original mathematics, erase residual terms, alter source provenance, or promote a scoped result to a global result.
