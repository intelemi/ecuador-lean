#!/usr/bin/env python3
"""Verifica la integridad estructural y SHA-256 de corpus/ (420 leyes), leyes/*.md y reglamentos/ (16)."""
from __future__ import annotations

import hashlib
import json
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent


def main() -> int:
    normas = [
        json.loads(l)
        for l in (ROOT / "corpus" / "normas.jsonl").read_text(encoding="utf-8").splitlines()
        if l.strip()
    ]
    if len(normas) != 420:
        sys.exit(f"ERROR: se esperaban 420 normas, halladas {len(normas)}")
    total_u = 0
    for n in normas:
        art_p = ROOT / "corpus" / "articulos" / f"{n['slug']}.jsonl"
        md_p = ROOT / "leyes" / f"{n['slug']}.md"
        if not art_p.exists() or not md_p.exists():
            sys.exit(f"ERROR: falta archivo para {n['slug']}")
        raw = art_p.read_bytes()
        if hashlib.sha256(raw).hexdigest() != n["sha256_articulos"]:
            sys.exit(f"ERROR: SHA-256 inválido en {n['slug']}")
        units = [l for l in raw.decode("utf-8").splitlines() if l.strip()]
        if len(units) != n["total_unidades"]:
            sys.exit(f"ERROR: total_unidades inválido en {n['slug']}")
        total_u += len(units)

    regs = [
        json.loads(l)
        for l in (ROOT / "reglamentos" / "catalogo.jsonl").read_text(encoding="utf-8").splitlines()
        if l.strip()
    ]
    if len(regs) != 16:
        sys.exit(f"ERROR: se esperaban 16 reglamentos, hallados {len(regs)}")
    total_r = 0
    for r in regs:
        rp = ROOT / "reglamentos" / "articulos" / f"{r['slug']}.jsonl"
        raw = rp.read_bytes()
        if hashlib.sha256(raw).hexdigest() != r["sha256_articulos"]:
            sys.exit(f"ERROR: SHA-256 inválido en reglamento {r['slug']}")
        total_r += sum(1 for l in raw.decode("utf-8").splitlines() if l.strip())

    print(f"OK: 420 leyes ({total_u} unidades, 420 Markdown) + 16 reglamentos ({total_r} unidades) verificados por SHA-256")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
