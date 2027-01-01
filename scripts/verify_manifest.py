#!/usr/bin/env python3
"""Verify UGS-Open-Proof manifest paths, SHA-256 values, and dependency IDs.

This is an archive-integrity checker. It does not validate mathematical proofs.
Run from any working directory: python scripts/verify_manifest.py
"""
from __future__ import annotations

import hashlib
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
MANIFEST = ROOT / "index" / "manifest.jsonl"
CHECKSUMS = ROOT / "index" / "checksums.sha256"


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def main() -> int:
    errors: list[str] = []
    records: list[dict] = []
    ids: set[str] = set()

    if not MANIFEST.is_file():
        print(f"ERROR: missing manifest: {MANIFEST.relative_to(ROOT)}")
        return 2

    for line_number, raw in enumerate(MANIFEST.read_text(encoding="utf-8").splitlines(), 1):
        if not raw.strip():
            continue
        try:
            item = json.loads(raw)
        except json.JSONDecodeError as exc:
            errors.append(f"manifest line {line_number}: invalid JSON: {exc}")
            continue
        if not isinstance(item, dict):
            errors.append(f"manifest line {line_number}: each record must be a JSON object")
            continue
        required = ("record_id", "path", "kind", "target_claim", "status", "original_status")
        missing = [key for key in required if not item.get(key)]
        if missing:
            errors.append(f"manifest line {line_number}: missing required fields: {', '.join(missing)}")
        record_id = item.get("record_id")
        if isinstance(record_id, str):
            if record_id in ids:
                errors.append(f"manifest line {line_number}: duplicate record_id {record_id!r}")
            ids.add(record_id)
        rel = item.get("path")
        if isinstance(rel, str) and rel:
            candidate = (ROOT / rel).resolve()
            if ROOT.resolve() not in candidate.parents:
                errors.append(f"manifest line {line_number}: path escapes repository: {rel}")
            elif not candidate.is_file():
                errors.append(f"manifest line {line_number}: archived file not found: {rel}")
            elif item.get("sha256") and sha256(candidate).lower() != str(item["sha256"]).lower():
                errors.append(f"manifest line {line_number}: SHA-256 mismatch: {rel}")
        records.append(item)

    for item in records:
        for dependency in item.get("deps", []) if isinstance(item.get("deps", []), list) else []:
            if dependency not in ids:
                errors.append(f"record {item.get('record_id')!r}: unknown dependency {dependency!r}")

    if CHECKSUMS.is_file():
        for line_number, raw in enumerate(CHECKSUMS.read_text(encoding="utf-8").splitlines(), 1):
            line = raw.strip()
            if not line or line.startswith("#"):
                continue
            parts = line.split(None, 1)
            if len(parts) != 2 or len(parts[0]) != 64:
                errors.append(f"checksums line {line_number}: expected '<64-hex-sha256>  <path>'")
                continue
            expected, rel = parts[0], parts[1].lstrip("*")
            candidate = (ROOT / rel).resolve()
            if ROOT.resolve() not in candidate.parents or not candidate.is_file():
                errors.append(f"checksums line {line_number}: file missing or path escapes repository: {rel}")
            elif sha256(candidate).lower() != expected.lower():
                errors.append(f"checksums line {line_number}: SHA-256 mismatch: {rel}")

    if errors:
        print("Archive integrity: FAIL")
        for error in errors:
            print(f"- {error}")
        return 1

    print(f"Archive integrity: PASS ({len(records)} manifest record(s))")
    print("Note: this check does not establish mathematical correctness or proof completeness.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
