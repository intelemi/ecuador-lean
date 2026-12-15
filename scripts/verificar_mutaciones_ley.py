#!/usr/bin/env python3
"""
Compuerta automática de pureza, cobertura 100 %, 0 definiciones muertas y
mutación de fronteras exactas (x-1, x, x+1) para módulos Lean 4.36.0 de Fase 7B.

Uso:
  python3 -O scripts/verificar_mutaciones_ley.py lean/LeyesEc/Fase7B/NivelB/PagosPlazosJustosMypes.lean
  python3 -O scripts/verificar_mutaciones_ley.py --dir lean/LeyesEc/Fase7B/NivelB --jobs 6
  python3 -O scripts/verificar_mutaciones_ley.py --archivo <path> --solo-estatico
  python3 -O scripts/verificar_mutaciones_ley.py --archivo <path> --json-out <out.json>

Cumple estrictamente 0 `ast.Assert` (seguro bajo `python3 -O`).
"""

from __future__ import annotations

import argparse
import concurrent.futures
import json
import os
import pathlib
import re
import shutil
import subprocess
import sys
import tempfile
from dataclasses import dataclass, field
from typing import Dict, List, Optional, Set, Tuple

ROOT = pathlib.Path(__file__).resolve().parent.parent
LEAN_DIR = ROOT / "lean"
CORPUS_ART_DIR = ROOT / "corpus" / "articulos"
sys.path.insert(0, str(ROOT / "scripts"))
import generar_registro_fuentes as grf  # noqa: E402

ALLOWED_AXIOMS = {"propext", "Quot.sound", "Classical.choice"}
COMMERCIAL_RE = grf.cargar_patron_comercial(ROOT)
FORBIDDEN_LEAN_TOKENS = [
    (re.compile(r"\bsorry\b"), "sorry"),
    (re.compile(r"\badmit\b"), "admit"),
    (re.compile(r"(?m)^\s*axiom\b"), "axiom"),
    (re.compile(r"\bnative_decide\b"), "native_decide"),
    (re.compile(r"(?m)^\s*unsafe\b"), "unsafe"),
    (re.compile(r"(?m)^\s*partial\b"), "partial"),
    (re.compile(r"@\[implemented_by\b"), "implemented_by"),
    (re.compile(r"@\[extern\b"), "extern"),
]

METADATA_DEFS = {
    "slugNorma",
    "jerarquiaNorma",
    "tierFormalizacion",
    "unidadesOficiales",
    "clasificacion",
    "metadatosLey",
    "codigoPadre",
    "bloqueId",
    "unidadesBloque",
    "clasificacionBloque",
    "unidadesArtesanalNeon",
    "bloquesGranularesHydrogen",
}


def strip_lean_comments(src: str) -> str:
    """Elimina comentarios de línea `--` y de bloque `/- ... -/` (anidados) preservando saltos de línea."""
    out: List[str] = []
    i = 0
    n = len(src)
    depth = 0
    in_str = False
    while i < n:
        ch = src[i]
        nxt = src[i + 1] if i + 1 < n else ""
        if depth > 0:
            if ch == "/" and nxt == "-":
                depth += 1
                out.append("  ")
                i += 2
            elif ch == "-" and nxt == "/":
                depth -= 1
                out.append("  ")
                i += 2
            elif ch == "\n":
                out.append("\n")
                i += 1
            else:
                out.append(" ")
                i += 1
            continue
        if in_str:
            out.append(ch)
            if ch == "\\" and i + 1 < n:
                out.append(nxt)
                i += 2
            elif ch == '"':
                in_str = False
                i += 1
            else:
                i += 1
            continue
        if ch == '"':
            in_str = True
            out.append(ch)
            i += 1
        elif ch == "/" and nxt == "-":
            depth = 1
            out.append("  ")
            i += 2
        elif ch == "-" and nxt == "-":
            while i < n and src[i] != "\n":
                out.append(" ")
                i += 1
        else:
            out.append(ch)
            i += 1
    return "".join(out)


@dataclass
class DeclBlock:
    kind: str  # def | theorem | example | structure | inductive | abbrev
    name: str
    start_line: int  # 1-based
    end_line: int    # 1-based inclusive
    header: str
    body: str
    has_params: bool


def parse_top_level_decls(clean_src: str) -> List[DeclBlock]:
    lines = clean_src.splitlines()
    decl_re = re.compile(
        r"^(?:private\s+|protected\s+)?(def|theorem|lemma|example|structure|inductive|abbrev)\b(?:\s+([A-Za-z_][A-Za-z0-9_']*))?"
    )
    end_marker_re = re.compile(r"^(?:end\s+|#print\b|#check\b|namespace\s+|section\s+|open\s+|set_option\s+)")
    starts: List[Tuple[int, str, str]] = []
    for idx, ln in enumerate(lines):
        m = decl_re.match(ln)
        if m:
            kind = m.group(1)
            name = m.group(2) or f"__anon_{idx + 1}"
            starts.append((idx, kind, name))
        elif end_marker_re.match(ln):
            starts.append((idx, "__boundary", ""))

    blocks: List[DeclBlock] = []
    for s_idx, (line_i, kind, name) in enumerate(starts):
        if kind == "__boundary":
            continue
        end_i = starts[s_idx + 1][0] - 1 if s_idx + 1 < len(starts) else len(lines) - 1
        chunk = "\n".join(lines[line_i : end_i + 1])
        # Extract header up to `:=` or `where`
        header = chunk.split(":=", 1)[0] if ":=" in chunk else lines[line_i]
        has_params = bool(re.search(r"[\(\{\[]", header)) or ("→" in header) or ("->" in header)
        blocks.append(
            DeclBlock(
                kind=kind,
                name=name,
                start_line=line_i + 1,
                end_line=end_i + 1,
                header=header,
                body=chunk,
                has_params=has_params,
            )
        )
    return blocks


def extract_string_def(clean_src: str, name: str) -> Optional[str]:
    m = re.search(rf'\bdef\s+{re.escape(name)}\s*:\s*String\s*:=\s*"([^"]+)"', clean_src)
    return m.group(1) if m else None


def extract_unidades_list(clean_src: str, def_name: str = "unidadesOficiales") -> List[str]:
    m = re.search(rf"\bdef\s+{re.escape(def_name)}\s*:\s*List\s+String\s*:=\s*\[(.*?)\]", clean_src, re.S)
    if not m:
        return []
    return re.findall(r'"([^"]+)"', m.group(1))


def extract_unidades_oficiales(clean_src: str) -> List[str]:
    return extract_unidades_list(clean_src, "unidadesOficiales")


def extract_tier_formalizacion(clean_src: str) -> Optional[str]:
    m = re.search(r"\bdef\s+tierFormalizacion\s*:\s*TierFormalizacion\s*:=\s*\.([A-Za-z0-9_]+)", clean_src)
    return m.group(1) if m else None


def extract_namespace(clean_src: str) -> Optional[str]:
    m = re.search(r"(?m)^\s*namespace\s+([A-Za-z0-9_.]+)", clean_src)
    return m.group(1) if m else None


def load_submodule_declared_names(lean_path: pathlib.Path) -> Dict[str, Set[str]]:
    """Carga símbolos públicos ejecutables/tipos declarados en submódulos `lean_path.parent / lean_path.stem / *.lean`,
    excluyendo metadatos, fixtures de prueba y declaraciones `private`."""
    sub_dir = lean_path.parent / lean_path.stem
    out: Dict[str, Set[str]] = {}
    if not sub_dir.is_dir():
        return out
    for sp in sorted(sub_dir.glob("*.lean")):
        sclean = strip_lean_comments(sp.read_text(encoding="utf-8"))
        sdecls = parse_top_level_decls(sclean)
        out[sp.stem] = {
            d.name
            for d in sdecls
            if d.kind in ("def", "structure", "inductive", "abbrev")
            and not d.header.lstrip().startswith("private ")
            and d.name not in METADATA_DEFS
            and not d.name.startswith(("caso", "ejemplo", "fixture"))
        }
    return out


def check_parent_submodule_imports_and_partition(
    lean_path: pathlib.Path, clean_src: str, unidades_padre: List[str]
) -> List[str]:
    """Verifica que todo submódulo `Bloque*.lean` esté importado en el padre y que sus
    `unidadesBloque` sean disjuntas entre sí y subconjunto exacto de `unidadesOficiales`."""
    sub_dir = lean_path.parent / lean_path.stem
    if not sub_dir.is_dir():
        return []
    sub_files = sorted(sub_dir.glob("Bloque*.lean"))
    if not sub_files:
        return []
    errs: List[str] = []
    ns_padre = extract_namespace(clean_src) or ""
    seen: Set[str] = set()
    padre_set = set(unidades_padre)
    for sp in sub_files:
        expected_imp = f"import {ns_padre}.{sp.stem}"
        if expected_imp not in clean_src:
            errs.append(f"Falta `{expected_imp}` en módulo padre")
        sclean = strip_lean_comments(sp.read_text(encoding="utf-8"))
        b_units = extract_unidades_list(sclean, "unidadesBloque")
        for u in b_units:
            if u not in padre_set:
                errs.append(f"{sp.name} contiene unidad fuera de unidadesOficiales del padre: `{u}`")
            if u in seen:
                errs.append(f"Unidad duplicada entre bloques de {lean_path.stem}: `{u}`")
            seen.add(u)
    return errs


def check_clasificacion_and_stubs(
    clean_src: str,
    decls: List[DeclBlock],
    clasif_name: str = "clasificacion",
    submod_names: Optional[Dict[str, Set[str]]] = None,
    prohibir_pendiente: bool = False,
) -> Tuple[List[str], Dict[str, int]]:
    errors: List[str] = []
    counts: Dict[str, int] = {
        "definicion": 0,
        "regla_determinista": 0,
        "regla_derrotable": 0,
        "regla_mixta": 0,
        "estandar_abierto": 0,
        "no_operativa": 0,
        "pendiente_granular": 0,
    }
    declared_names = {d.name for d in decls if d.kind in ("def", "structure", "inductive", "abbrev")}
    submods = submod_names or {}

    def symbol_exists(fn: str) -> bool:
        if fn in declared_names:
            return True
        if "." in fn:
            mod_part, sym_part = fn.split(".", 1)
            if mod_part in submods and sym_part in submods[mod_part]:
                return True
        return False

    clasif_block = next((d for d in decls if d.name == clasif_name), None)
    if not clasif_block:
        errors.append(f"Falta `def {clasif_name} : List EntradaClasificacion`")
        return errors, counts

    # Parse top-level `{ ... }` entries of the `clasificacion` list respecting nested braces
    body = clasif_block.body
    list_start = body.find("[")
    entries: List[str] = []
    if list_start != -1:
        i = list_start + 1
        n = len(body)
        while i < n:
            if body[i] == "{":
                depth = 1
                start_j = i
                i += 1
                in_s = False
                while i < n and depth > 0:
                    c = body[i]
                    if in_s:
                        if c == "\\" and i + 1 < n:
                            i += 2
                            continue
                        if c == '"':
                            in_s = False
                    else:
                        if c == '"':
                            in_s = True
                        elif c == "{":
                            depth += 1
                        elif c == "}":
                            depth -= 1
                    i += 1
                entries.append(body[start_j:i])
            else:
                i += 1
    parsed_entries = 0
    op_entries = 0
    fn_fanin: Dict[str, int] = {}
    for ent in entries:
        um = re.search(r'unidadId\s*:=\s*"([^"]+)"', ent)
        cm = re.search(r"categoria\s*:=\s*\.([a-z_]+)", ent)
        if not um or not cm:
            continue
        parsed_entries += 1
        uid = um.group(1)
        cat = cm.group(1)
        if cat in counts:
            counts[cat] += 1
        fm = re.search(r"funcionesAsociadas\s*:=\s*\[(.*?)\]", ent, re.S)
        funcs = re.findall(r'"([^"]+)"', fm.group(1)) if fm else []
        if cat in ("regla_determinista", "regla_derrotable", "regla_mixta"):
            op_entries += 1
            if not funcs:
                errors.append(f"Stub vacío en {clasif_name}: {uid} ({cat}) tiene funcionesAsociadas = []")
            for fn in funcs:
                if not symbol_exists(fn):
                    errors.append(f"{clasif_name}:{uid} referencia símbolo inexistente `{fn}`")
                fn_fanin[fn] = fn_fanin.get(fn, 0) + 1
        elif cat == "definicion":
            for fn in funcs:
                if not symbol_exists(fn):
                    errors.append(f"{clasif_name}:{uid} referencia símbolo inexistente `{fn}`")
        elif cat == "pendiente_granular":
            if prohibir_pendiente:
                errors.append(f"{clasif_name}:{uid} conserva categoria prohibida `.pendiente_granular`")
            if funcs:
                errors.append(f"{clasif_name}:{uid} pendiente_granular no debe enlazar funciones placeholder: {funcs}")
        elif cat == "estandar_abierto":
            if "motivoAbstencion" not in ent or "autoridadInterprete" not in ent:
                errors.append(f"{clasif_name}:{uid} estandar_abierto sin FormalisationBoundary completo")

    if op_entries >= 10:
        for fn, cnt in fn_fanin.items():
            if cnt * 2 > op_entries:
                errors.append(
                    f"Fan-in placeholder prohibido: `{fn}` mapeado a {cnt}/{op_entries} "
                    f"({cnt * 100.0 / op_entries:.1f}%) unidades operativas (> 50 %)"
                )

    if parsed_entries == 0:
        errors.append("No se pudo parsear ninguna entrada en `clasificacion`")
    return errors, counts


def check_dead_definitions(clean_src: str, decls: List[DeclBlock]) -> List[str]:
    """Verifica 0 constantes y 0 definiciones muertas en el módulo."""
    errors: List[str] = []
    exec_decls = [d for d in decls if d.kind in ("def", "abbrev")]
    test_decls = [d for d in decls if d.kind in ("theorem", "lemma", "example")]

    # Precompute full text of other decls
    all_test_text = "\n".join(d.body for d in test_decls)

    for d in exec_decls:
        if d.name in METADATA_DEFS:
            continue
        if d.name.startswith("caso") or d.name.startswith("ejemplo") or d.name.startswith("fixture"):
            # Test fixture must be referenced in at least one theorem/example or other def
            other_text = "\n".join(x.body for x in decls if x is not d)
            if not re.search(rf"\b{re.escape(d.name)}\b", other_text):
                errors.append(f"Fixture de prueba muerto `{d.name}` (línea {d.start_line})")
            continue

        # Must be referenced outside its own body
        other_defs_text = "\n".join(x.body for x in exec_decls if x is not d and x.name not in METADATA_DEFS)
        in_other_defs = bool(re.search(rf"\b{re.escape(d.name)}\b", other_defs_text))
        in_tests = bool(re.search(rf"\b{re.escape(d.name)}\b", all_test_text))

        # Check if it's a FormalisationBoundary value (referenced in clasificacion/clasificacionBloque or tests)
        is_boundary_val = "FormalisationBoundary" in d.header
        if is_boundary_val:
            clasif_text = "\n".join(x.body for x in exec_decls if x.name in ("clasificacion", "clasificacionBloque"))
            if not (in_other_defs or in_tests or re.search(rf"\b{re.escape(d.name)}\b", clasif_text)):
                errors.append(f"Frontera muerta `{d.name}` (línea {d.start_line}): no referenciada")
            continue

        if not d.has_params:
            # Constant definition (e.g. `def plazoMaximo : Dias := ⟨30⟩` or list of thresholds)
            if not in_other_defs and not in_tests:
                errors.append(f"Constante muerta `{d.name}` (línea {d.start_line}): nunca usada en funciones ni pruebas")
            elif not in_other_defs:
                # Numeric/domain constant declared but NOT used by any executable function!
                if re.search(r"\b\d+\b", d.body):
                    errors.append(
                        f"Constante numérica desconectada `{d.name}` (línea {d.start_line}): "
                        f"no participa en ninguna función ejecutable (posible constante muerta)"
                    )
        else:
            # Executable function
            if not in_other_defs and not in_tests:
                errors.append(f"Función muerta `{d.name}` (línea {d.start_line}): no usada ni probada en teoremas/ejemplos")

    return errors


@dataclass
class MutationCandidate:
    decl_name: str
    line_no: int
    original_val: int
    mutated_val: int
    char_start: int
    char_end: int
    desc: str


def extract_boundary_mutations(raw_src: str, clean_src: str, decls: List[DeclBlock]) -> List[MutationCandidate]:
    """
    Extrae toda frontera numérica significativa dentro de `def`s ejecutables y constantes de dominio
    para generar mutaciones `x-1` y `x+1`.
    """
    # Map line number -> starting char offset in raw_src
    raw_lines = raw_src.splitlines(keepends=True)
    clean_lines = clean_src.splitlines(keepends=True)
    line_offsets: List[int] = []
    acc = 0
    for ln in raw_lines:
        line_offsets.append(acc)
        acc += len(ln)

    candidates: List[MutationCandidate] = []
    seen_sites: Set[Tuple[int, int, int]] = set()

    # Numeric patterns that represent legal thresholds/plazos/tasas/porcentajes/umbrales
    # Skip: 0, 100, 10000 when used purely as unit scaling (`* 100`, `/ 10000`)
    # Skip: test fixtures (`caso*`, `fixture*`, `ejemplo*`), `METADATA_DEFS`, `FechaCalendario` year literals in helper defs
    threshold_re = re.compile(
        r"(?:(<=|>=|<|>|≤|≥|==|=)\s*(\d+))|"
        r"(?:⟨(\d+)⟩)|"
        r"(?:\bmin\s+[A-Za-z0-9_.]+\s+(\d+))|"
        r"(?:\bmax\s+[A-Za-z0-9_.]+\s+(\d+))"
    )
    list_num_re = re.compile(r"\[\s*(\d+(?:\s*,\s*\d+)+)\s*\]")

    for d in decls:
        if d.kind not in ("def", "abbrev"):
            continue
        if d.name in METADATA_DEFS:
            continue
        if d.name.startswith(("caso", "ejemplo", "fixture", "frontera")):
            continue

        for ln_no in range(d.start_line, d.end_line + 1):
            if ln_no - 1 >= len(clean_lines):
                continue
            cln = clean_lines[ln_no - 1]
            rln = raw_lines[ln_no - 1]
            if len(cln) != len(rln):
                # Safety guard: only mutate when clean_src preserves exact character positions
                continue
            # Skip type signature / doc-only lines
            if re.match(r"^\s*--", rln):
                continue
            # Find list thresholds like [1000, 2000, ...]
            for lm in list_num_re.finditer(cln):
                for nm in re.finditer(r"\d+", lm.group(1)):
                    val = int(nm.group(0))
                    if val <= 0:
                        continue
                    c_start = line_offsets[ln_no - 1] + lm.start(1) + nm.start()
                    c_end = line_offsets[ln_no - 1] + lm.start(1) + nm.end()
                    for mval in ([val - 1, val + 1] if val > 1 else [val + 1]):
                        key = (c_start, c_end, mval)
                        if key not in seen_sites:
                            seen_sites.add(key)
                            candidates.append(
                                MutationCandidate(
                                    decl_name=d.name,
                                    line_no=ln_no,
                                    original_val=val,
                                    mutated_val=mval,
                                    char_start=c_start,
                                    char_end=c_end,
                                    desc=f"{d.name}:L{ln_no} lista {val}→{mval}",
                                )
                            )

            for m in threshold_re.finditer(cln):
                # Identify which capturing group matched the number
                grp_idx = None
                for gi in (2, 3, 4, 5):
                    if m.group(gi) is not None:
                        grp_idx = gi
                        break
                if grp_idx is None:
                    continue
                val_str = m.group(grp_idx)
                val = int(val_str)
                # Skip fallback zero `⟨0⟩` or `== 0` or scaling `100`/`10000` when clearly structural
                if val == 0:
                    continue
                # Skip if inside a `FechaCalendario` constructor like `⟨2016, 4, 16⟩` (comma after number)
                after_pos = m.end(grp_idx)
                if after_pos < len(cln) and cln[after_pos] == ",":
                    continue
                c_start = line_offsets[ln_no - 1] + m.start(grp_idx)
                c_end = line_offsets[ln_no - 1] + m.end(grp_idx)
                if raw_src[c_start:c_end] != val_str:
                    continue
                muts = [val - 1, val + 1] if val > 1 else [val + 1]
                for mval in muts:
                    key = (c_start, c_end, mval)
                    if key not in seen_sites:
                        seen_sites.add(key)
                        candidates.append(
                            MutationCandidate(
                                decl_name=d.name,
                                line_no=ln_no,
                                original_val=val,
                                mutated_val=mval,
                                char_start=c_start,
                                char_end=c_end,
                                desc=f"{d.name}:L{ln_no} {val}→{mval}",
                            )
                        )
    return candidates


def lean_env_path() -> Dict[str, str]:
    env = os.environ.copy()
    elan_bin = str(pathlib.Path.home() / ".elan" / "bin")
    if elan_bin not in env.get("PATH", ""):
        env["PATH"] = f"{elan_bin}:{env.get('PATH', '')}"
    return env


def run_lean_check_file(path: pathlib.Path, timeout: int = 120) -> Tuple[bool, str]:
    proc = subprocess.run(
        ["lake", "env", "lean", str(path.resolve())],
        cwd=str(LEAN_DIR),
        env=lean_env_path(),
        capture_output=True,
        text=True,
        timeout=timeout,
    )
    out = (proc.stdout or "") + ("\n" + proc.stderr if proc.stderr else "")
    return proc.returncode == 0, out.strip()


def run_axioms_check(module_path: pathlib.Path, ns: str, theorems: List[str]) -> Tuple[bool, List[str]]:
    """Verifica `#print axioms` sobre `cobertura_100` y los teoremas del módulo."""
    rel = module_path.resolve().relative_to(LEAN_DIR.resolve())
    mod_name = ".".join(rel.with_suffix("").parts)
    check_names = [t for t in theorems if t in ("cobertura_100", "cobertura_bloque_100") or t.startswith("thm_")]
    if not check_names:
        check_names = theorems[:10]
    if not check_names:
        return False, ["El módulo no declara ningún theorem verificable"]

    lines = [f"import {mod_name}", ""]
    for tn in check_names:
        lines.append(f"#print axioms {ns}.{tn}")
    code = "\n".join(lines) + "\n"

    # Ensure module .olean is built or check via temp file importing it; if not built, compile inline
    with tempfile.NamedTemporaryFile("w", suffix=".lean", dir="/tmp", delete=False, encoding="utf-8") as tf:
        tf.write(module_path.read_text(encoding="utf-8"))
        tf.write("\n-- Verificación automática de axiomas\n")
        for tn in check_names:
            tf.write(f"#print axioms {ns}.{tn}\n")
        tmp_p = pathlib.Path(tf.name)
    try:
        ok, out = run_lean_check_file(tmp_p, timeout=180)
    finally:
        tmp_p.unlink(missing_ok=True)

    if not ok:
        return False, [f"Fallo compilación al verificar axiomas: {out[:400]}"]

    bad: List[str] = []
    for ln in out.splitlines():
        m = re.match(r"^'([^']+)' depends on axioms: \[(.*)\]$", ln.strip())
        if m:
            thm = m.group(1)
            axs = {a.strip() for a in m.group(2).split(",") if a.strip()}
            disallowed = axs - ALLOWED_AXIOMS
            if disallowed:
                bad.append(f"{thm} usa axiomas no permitidos: {sorted(disallowed)}")
        elif "sorryAx" in ln:
            bad.append(f"Detectado sorryAx: {ln.strip()}")
    return len(bad) == 0, bad


def run_one_mutation(raw_src: str, cand: MutationCandidate) -> Tuple[MutationCandidate, bool]:
    """Devuelve `(cand, killed)` donde `killed = True` significa que el mutante FALLÓ compilación."""
    mutated = raw_src[: cand.char_start] + str(cand.mutated_val) + raw_src[cand.char_end :]
    with tempfile.NamedTemporaryFile("w", suffix=".lean", dir="/tmp", delete=False, encoding="utf-8") as tf:
        tf.write(mutated)
        tmp_p = pathlib.Path(tf.name)
    try:
        ok, _ = run_lean_check_file(tmp_p, timeout=120)
        return cand, (not ok)
    except subprocess.TimeoutExpired:
        return cand, True
    finally:
        tmp_p.unlink(missing_ok=True)


def verify_law_file(
    lean_path: pathlib.Path,
    solo_estatico: bool = False,
    jobs: int = 4,
    max_mutantes: int = 0,
) -> Dict[str, object]:
    raw_src = lean_path.read_text(encoding="utf-8")
    clean_src = strip_lean_comments(raw_src)
    errors: List[str] = []
    warnings: List[str] = []

    # 1. Pureza y cero marcas comerciales
    for pat, label in FORBIDDEN_LEAN_TOKENS:
        if pat.search(clean_src):
            errors.append(f"Token prohibido detectado en código Lean: `{label}`")
    if COMMERCIAL_RE.search(raw_src):
        errors.append("Rastro de fuente comercial no oficial detectado en el archivo")

    # 2. Metadatos y cobertura 100 % contra corpus/articulos/<slug>.jsonl
    slug = extract_string_def(clean_src, "slugNorma")
    ns = extract_namespace(clean_src)
    tier_val = extract_tier_formalizacion(clean_src)
    if not slug:
        errors.append("Falta `def slugNorma : String := \"...\"`")
    if not ns:
        errors.append("Falta declaración `namespace ...`")

    decls = parse_top_level_decls(clean_src)
    is_bloque = any(d.name == "unidadesBloque" for d in decls)
    unidades_lean = extract_unidades_list(clean_src, "unidadesBloque" if is_bloque else "unidadesOficiales")
    corpus_units: List[str] = []
    if slug:
        art_p = CORPUS_ART_DIR / f"{slug}.jsonl"
        if not art_p.exists():
            errors.append(f"Slug `{slug}` no existe en {CORPUS_ART_DIR}")
        else:
            for ln in art_p.read_text(encoding="utf-8").splitlines():
                if ln.strip():
                    corpus_units.append(json.loads(ln)["id"])
            if is_bloque:
                corpus_set = set(corpus_units)
                if not unidades_lean:
                    errors.append("unidadesBloque está vacía")
                if len(unidades_lean) != len(set(unidades_lean)):
                    errors.append("unidadesBloque contiene IDs duplicados")
                unknown_u = [u for u in unidades_lean if u not in corpus_set]
                if unknown_u:
                    errors.append(f"unidadesBloque contiene IDs inexistentes en corpus: {unknown_u[:5]}")
                if tier_val != "autoformalizadoHydrogenAuditado":
                    errors.append(
                        f"Bloque granular debe declarar `tierFormalizacion := .autoformalizadoHydrogenAuditado` (actual: {tier_val})"
                    )
            else:
                if unidades_lean != corpus_units:
                    missing = [u for u in corpus_units if u not in set(unidades_lean)]
                    extra = [u for u in unidades_lean if u not in set(corpus_units)]
                    if missing or extra or len(unidades_lean) != len(corpus_units):
                        errors.append(
                            f"unidadesOficiales no coincide con corpus ({len(unidades_lean)} vs {len(corpus_units)}): "
                            f"missing={missing[:5]} extra={extra[:5]}"
                        )
                    else:
                        warnings.append("unidadesOficiales coincide en conjunto pero en distinto orden al JSONL")

    theorems = [d.name for d in decls if d.kind in ("theorem", "lemma")]
    req_cov = "cobertura_bloque_100" if is_bloque else "cobertura_100"
    if req_cov not in theorems:
        errors.append(f"Falta `theorem {req_cov}`")

    submod_names = {} if is_bloque else load_submodule_declared_names(lean_path)
    if not is_bloque and submod_names:
        errors.extend(check_parent_submodule_imports_and_partition(lean_path, clean_src, unidades_lean))
    # 3. Clasificación y 0 stubs vacíos
    stub_errs, cat_counts = check_clasificacion_and_stubs(
        clean_src,
        decls,
        clasif_name="clasificacionBloque" if is_bloque else "clasificacion",
        submod_names=submod_names,
        prohibir_pendiente=is_bloque or bool(submod_names),
    )
    errors.extend(stub_errs)
    if is_bloque and sum(cat_counts.values()) != len(unidades_lean):
        errors.append(
            f"clasificacionBloque ({sum(cat_counts.values())}) no coincide con unidadesBloque ({len(unidades_lean)})"
        )

    # 4. 0 constantes y definiciones muertas
    dead_errs = check_dead_definitions(clean_src, decls)
    errors.extend(dead_errs)

    # 5. Compilación Lean 4.36.0 + #print axioms
    lean_ok = True
    axioms_ok = True
    mut_total = 0
    mut_killed = 0
    survivors: List[str] = []

    if not solo_estatico:
        lean_ok, lean_out = run_lean_check_file(lean_path, timeout=180)
        if not lean_ok:
            errors.append(f"Fallo compilación Lean 4: {lean_out[:600]}")
        elif ns:
            axioms_ok, ax_errs = run_axioms_check(lean_path, ns, theorems)
            if not axioms_ok:
                errors.extend(ax_errs)

        # 6. Mutación de fronteras (x-1, x+1)
        if lean_ok and not errors:
            cands = extract_boundary_mutations(raw_src, clean_src, decls)
            if max_mutantes > 0 and len(cands) > max_mutantes:
                cands = cands[:max_mutantes]
            mut_total = len(cands)
            if mut_total > 0:
                with concurrent.futures.ThreadPoolExecutor(max_workers=max(1, jobs)) as ex:
                    futs = [ex.submit(run_one_mutation, raw_src, c) for c in cands]
                    for fut in concurrent.futures.as_completed(futs):
                        cand, killed = fut.result()
                        if killed:
                            mut_killed += 1
                        else:
                            survivors.append(cand.desc)
                if survivors:
                    errors.append(
                        f"Mutantes de frontera sobrevivientes ({len(survivors)}/{mut_total}): "
                        + "; ".join(sorted(survivors)[:15])
                    )

    return {
        "archivo": str(lean_path.resolve().relative_to(ROOT.resolve())) if lean_path.resolve().is_relative_to(ROOT.resolve()) else str(lean_path),
        "slug": slug,
        "namespace": ns,
        "unidades_corpus": len(corpus_units),
        "unidades_lean": len(unidades_lean),
        "categorias": cat_counts,
        "teoremas": len(theorems),
        "lean_ok": lean_ok,
        "axioms_ok": axioms_ok,
        "mutantes_totales": mut_total,
        "mutantes_matados": mut_killed,
        "sobrevivientes": sorted(survivors),
        "warnings": warnings,
        "errores": errors,
        "estado": "VERDE" if not errors else "FALLO",
    }


def main() -> int:
    ap = argparse.ArgumentParser(description="Gate automático de pureza, 0 muertos y mutación de fronteras Lean 4")
    ap.add_argument("archivos", nargs="*", help="Rutas a archivos .lean a verificar")
    ap.add_argument("--dir", dest="directorio", help="Verificar todos los .lean dentro de un directorio")
    ap.add_argument("--recursivo", action="store_true", help="Con --dir, buscar archivos .lean recursivamente")
    ap.add_argument("--solo-estatico", action="store_true", help="Solo checks estáticos (sin ejecutar Lean ni mutantes)")
    ap.add_argument("--jobs", type=int, default=6, help="Paralelismo para compilación de mutantes")
    ap.add_argument("--max-mutantes", type=int, default=0, help="Límite opcional de mutantes por archivo (0 = todos)")
    ap.add_argument("--json-out", help="Guardar reporte JSON completo en la ruta indicada")
    args = ap.parse_args()

    targets: List[pathlib.Path] = [pathlib.Path(p) for p in args.archivos]
    if args.directorio:
        d = pathlib.Path(args.directorio)
        targets.extend(sorted(d.rglob("*.lean") if args.recursivo else d.glob("*.lean")))

    if not targets:
        print("ERROR: indica al menos un archivo .lean o --dir", file=sys.stderr)
        return 2

    reports = []
    failed = 0
    for tp in targets:
        rep = verify_law_file(
            tp,
            solo_estatico=args.solo_estatico,
            jobs=args.jobs,
            max_mutantes=args.max_mutantes,
        )
        reports.append(rep)
        status = rep["estado"]
        print(
            f"[{status}] {rep['archivo']} | slug={rep['slug']} | u={rep['unidades_lean']}/{rep['unidades_corpus']} "
            f"| thms={rep['teoremas']} | mut={rep['mutantes_matados']}/{rep['mutantes_totales']}"
        )
        for e in rep["errores"]:
            print(f"   ERROR: {e}")
        if status != "VERDE":
            failed += 1

    if args.json_out:
        out_p = pathlib.Path(args.json_out)
        out_p.parent.mkdir(parents=True, exist_ok=True)
        out_p.write_text(json.dumps({"total": len(reports), "fallidos": failed, "resultados": reports}, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")

    return 0 if failed == 0 else 1


if __name__ == "__main__":
    raise SystemExit(main())
