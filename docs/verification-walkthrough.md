# Verification walkthrough

## What this checker verifies

The repository checker validates archive bookkeeping:

- each non-empty manifest line is a JSON object;
- required manifest fields are present;
- record identifiers are unique;
- each declared archive path exists inside the repository;
- a record's optional SHA-256 matches its file;
- declared dependency identifiers exist;
- entries in `index/checksums.sha256` point to existing files with matching hashes.

Run:

```bash
python scripts/verify_manifest.py
```

## What it does not verify

It does not parse or prove mathematical statements, validate assumptions, establish theorem correctness, reproduce every computation, or upgrade a proof's status. Those tasks require record-specific instructions, tools, and mathematical review.

## Adding a record

1. Place the selected material in the appropriate `proofs/` subdirectory.
2. Add one JSON object to `index/manifest.jsonl`.
3. Preserve the source's exact status in `original_status`; use `status` only as a supplementary normalized index.
4. Record source repository, path, commit, version, and dependencies when available.
5. Compute SHA-256 for the archived file and add it to the manifest and checksum list.
6. Run the checker and independently review the public diff.

Do not import materials until they have been selected for a named paper and explicitly approved for publication.
