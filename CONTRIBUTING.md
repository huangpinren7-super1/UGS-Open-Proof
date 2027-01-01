# Contributing

Thank you for helping improve the inspectability and reproducibility of UGS proof materials.

## Before proposing a change

1. Identify the exact source record and its source repository/path.
2. State the paper, theorem, proposition, or claim to which the change relates.
3. Preserve the original record. Prefer an additional correction note, patch, or successor record over silently replacing historical proof text.
4. Include the source version or commit when available.
5. State assumptions, dependencies, computational environment, commands, and expected outputs needed for reproduction.
6. Preserve original proof-status wording and distinguish local, scoped, and global claims.
7. Identify third-party text, figures, code, data, or dependencies and their licenses.

## Provenance and mathematical integrity

Do not silently remove or normalize residual terms, boundary contributions, source/owner/history information, kernels, measures, denominators, Radon–Nikodym provenance, or dependency relations. If a mathematical correction changes any of these, explain the change and its consequences explicitly.

Do not infer that a theorem is globally closed merely because a local computation or a restricted interface passes. Do not add closure conditions that are absent from the original definition without clearly labeling them as proposed extensions.

## External contributions

Clearly identify the author of each contribution. Do not attribute external work to the original author. Contributions must not remove the required original-work attribution or source URL from redistributed Covered Material.

## Reproducibility

Scripts should document language/runtime versions, dependencies, invocation commands, input provenance, and expected outputs. A checksum or successful script run is an integrity/reproducibility receipt, not by itself a mathematical proof.

## Scope of this initial archive

The initial release contains repository infrastructure only. Proof records will be imported only after they have been selected for a specific paper and the repository owner has explicitly requested the import.
