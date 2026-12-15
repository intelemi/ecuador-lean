#!/usr/bin/env python3
"""Consulta rápida en línea de comandos sobre las 420 leyes y 16 reglamentos vigentes."""
from __future__ import annotations

import argparse
import json
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent


def main() -> int:
    ap = argparse.ArgumentParser(description="Busca normas y artículos en intelemi/ecuador-lean.")
    ap.add_argument("termino", help="Texto o slug a buscar (p. ej. codigo-tributario o art-185)")
    ap.add_argument("--norma", default="", help="Filtra por slug exacto de ley o reglamento")
    ap.add_argument("--limite", type=int, default=15, help="Máximo de coincidencias a mostrar")
    args = ap.parse_args()

    q = args.termino.lower()
    dirs = [ROOT / "corpus" / "articulos", ROOT / "reglamentos" / "articulos"]
    hits = 0
    for d in dirs:
        for fp in sorted(d.glob("*.jsonl")):
            if args.norma and fp.stem != args.norma:
                continue
            for line in fp.read_text(encoding="utf-8").splitlines():
                if not line.strip():
                    continue
                u = json.loads(line)
                if q in u["id"].lower() or q in u["texto"].lower() or q in fp.stem.lower():
                    print(f"[{fp.stem}:{u['id']}] ({u['estado']}) {u['texto'][:220].replace(chr(10), ' ')}")
                    hits += 1
                    if hits >= args.limite:
                        return 0
    if hits == 0:
        print("Sin coincidencias.", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
