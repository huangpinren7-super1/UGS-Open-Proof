# Proof archive index

`manifest.jsonl` contains one JSON object per imported record. It is intentionally empty in the initial framework release.

For each imported item, record at least its stable identifier, archive path, kind, target claim, original status, and source provenance. Add dependencies and SHA-256 values whenever available.

Schema: [manifest.schema.json](manifest.schema.json)

Integrity list: [checksums.sha256](checksums.sha256)

Run the checker from the repository root:

```bash
python scripts/verify_manifest.py
```
