#!/usr/bin/env python3
"""Consulta ligera del feed oficial del Registro Oficial del Ecuador para detectar nuevas ediciones."""
from __future__ import annotations

import sys
import urllib.request
import xml.etree.ElementTree as ET

FEED_URL = "https://www.registroficial.gob.ec/feed/"


def main() -> int:
    req = urllib.request.Request(
        FEED_URL,
        headers={"User-Agent": "intelemi-ecuador-lean/0.1.0-dev (+https://github.com/intelemi/ecuador-lean)"},
    )
    try:
        with urllib.request.urlopen(req, timeout=25) as resp:
            xml_bytes = resp.read()
    except Exception as exc:
        print(f"No se pudo consultar {FEED_URL}: {exc}", file=sys.stderr)
        return 1
    root = ET.fromstring(xml_bytes)
    items = root.findall(".//item")[:15]
    for it in items:
        title = (it.findtext("title") or "").strip()
        link = (it.findtext("link") or "").strip()
        pub = (it.findtext("pubDate") or "").strip()
        print(f"- {pub} | {title} | {link}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
