# Provenance and proof-status boundaries

## 1. Archive principle

This repository is a curated publication archive, not a wholesale mirror of the private research workspace. Each imported record must have a traceable source and a stated publication purpose.

Preserve, where present:

- source identity and source-root identity;
- record identifier, owner/authorship genealogy, and history;
- dependency and kernel information;
- original measure and denominator / Radon–Nikodym provenance;
- boundary terms, residuals, and unresolved branches;
- the exact assumptions, domain, and scope of the result.

## 2. Status labels

The source's original status is authoritative for faithful reporting and must be retained verbatim. Common labels include:

- `GLOBAL_PASS`
- `PASS_GLOBAL`
- `PASS_SCOPED`
- `PASS_LOCAL`
- `OPEN`
- `PARTIAL`

These labels are not synonyms. Do not translate one into another merely to make the archive's index look uniform.

The manifest may additionally use one of these broad normalized labels:

- `verified`
- `scoped`
- `partial`
- `open`
- `superseded`
- `withdrawn`
- `not-assessed`

The normalized label is an index aid only. It never replaces or upgrades `original_status`.

## 3. Residuals and boundaries

A residual is not automatically an error, a failed branch, or disposable bookkeeping. Where the source theory treats residuals as legitimate state components, preserve them and their evolution. Do not delete, zero out, or classify them as eliminated unless the source proof explicitly establishes that conclusion.

Distinguish the predictive/information boundary from a geometrically certified boundary. Do not assume they coincide unless a cited argument proves the identification.

## 4. Scope discipline

A claim must be reported at the strength actually supported by its hypotheses and proof. In particular:

- local evidence is not global evidence;
- a scoped theorem is not automatically universal;
- a conditional implication is not an unconditional existence theorem;
- an audit or checksum is not a proof of the mathematical claim;
- a formalization covers only the definitions and propositions actually encoded and checked.

## 5. Historical corrections

When a record is corrected or superseded, retain a link to the earlier record and explain what changed, why, and which claims are affected. Do not erase the historical trail.

## 6. Rights and privacy

Before importing a file, check that it contains no credentials, private correspondence, personal data, confidential third-party material, or content whose publication is restricted by contract, funding terms, employment, or other obligations. The repository owner's statement about rights is not a substitute for file-by-file review.
