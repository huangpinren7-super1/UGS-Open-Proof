# UGS-Open-Proof

**Original work attribution: Ace Huang@Azure Stars 2026**

Canonical public archive: <https://github.com/huangpinren7-super1/UGS-Open-Proof>

## Purpose

UGS-Open-Proof is a curated, versioned public archive for proof materials selected for publication alongside specific UGS papers. It is intended to make the published supporting materials inspectable, citable, independently reviewable, reproducible where applicable, and suitable for later formalization (including Lean).

This repository is **not** a mirror of the private research repository. Only materials explicitly selected for the 1.35 publication release are imported. The earlier UGS-Mv0.1 archive and its crosswalk remain preserved as historical materials; the current 1.35 paper-to-proof map is separately versioned and does not silently rewrite that earlier archive.

## Current scope

- Establish archive structure, provenance rules, citation metadata, and integrity checks.
- Publish the complete 1.35 Chinese manuscript and seven detailed technical proof chapters covering M1–M12.
- Preserve and index the foundational UGS derivations and selected M1–M12 proof records, including the controlling UGS-native M12 Stage III proof.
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
| `proofs/paper-chapters/` | Full detailed proof chapters corresponding to paper Chapters 6–12 (M1–M12) |
| `proofs/receipts/` | Verification receipts and computational evidence |
| `proofs/scripts/` | Source scripts and reproducibility instructions |
| `proofs/crosswalks/` | Paper-to-proof and interface crosswalks |
| `proofs/audits/` | Manuscript-level claim/premise audits and equation errata |
| `proofs/formalizations/` | Lean and other formal proof-assistant developments |
| `index/manifest.jsonl` | Machine-readable inventory of imported records |
| `index/checksums.sha256` | SHA-256 checksums for archived files |
| `docs/` | Reader and verification guidance |

See the [UGS 1.35 Chinese paper-to-proof crosswalk](proofs/crosswalks/UGS-1.35-CN-Paper-Proof-Dependency-Crosswalk.md) for the current manuscript's theorem locations, detailed proof chapters, exact source records, dependencies, and scope/status boundaries. The [final mathematical claim–premise audit](proofs/audits/UGS-1.35-CN-Final-Mathematical-Claim-Premise-Consistency-Audit.md) and [equation-integrity errata](proofs/audits/UGS-1.35-CN-Equation-Integrity-Errata.md) record the completed editorial correction and remaining version-mapping boundaries without changing the original theorem status. The [UGS-Mv0.1 crosswalk](proofs/crosswalks/UGS-Mv0.1_Paper-Proof-Dependency-Crosswalk.md) is retained as a historical archive map.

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

The current archive baseline is the full Chinese 1.35 manuscript in `docs/`, accompanied by seven detailed source chapters for M1–M12 in `proofs/paper-chapters/`, selected foundational/interface derivations in `proofs/derivations/` and `proofs/receipts/`, and a final manuscript-level consistency audit. The public Chinese manuscript has now been editorially corrected against the same-branch English 1.35: 133 same-tag formula bodies were restored, 18 cap symbols, 10 star symbols, six damaged tag commands, and the M7/M12 section-number collisions were fixed. A post-repair check finds zero remaining same-tag equality omissions. Eighty-two Chinese-only equation labels have no same-number English counterpart; they are unique within the Chinese manuscript and were retained rather than guessed or renumbered. Consult `proofs/audits/` for the complete repair log and scope boundaries. The 2026-12-13 UGS-native M12 Stage III proof and provenance corrigendum control original LQ-5; Appendix E.2 remains only a preserved historical/alternative route. The 1.35 crosswalk, audit record, manifest, and SHA-256 index map the paper to the public proof package. These integrity records do not certify mathematical correctness, and the archive is not a Lean-verified formalization. Separate file-by-file rights/privacy review and external archival DOI assignment remain pending. No GitHub Actions or CI workflow is configured.

## Citation

See [CITATION.cff](CITATION.cff). A DOI will be added only after a versioned release has been successfully archived with the external repository service.

## Contributions

Please read [CONTRIBUTING.md](CONTRIBUTING.md) before proposing changes. Do not silently rewrite original mathematics, erase residual terms, alter source provenance, or promote a scoped result to a global result.
