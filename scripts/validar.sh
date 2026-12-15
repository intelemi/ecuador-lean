#!/usr/bin/env bash
# Validación global autocontenida del monorepo `intelemi/leyes-ec`.
# Verifica integridad SHA-256 del corpus (420 leyes + 16 reglamentos), higiene estricta,
# manifiesto oficial, reglas, auditoría Z3 187/187 en vivo, pruebas Python (-O) y Lean 4.36.0.
#
# Uso:
#   bash scripts/validar.sh              # validación completa estándar (CI)
#   bash scripts/validar.sh --sin-build  # omite compilación Lean 4
#   bash scripts/validar.sh --completo   # compila todo LeyesEc y ejecuta las 401 sembradas
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export PATH="$HOME/.elan/bin:$PATH"
cd "$ROOT"

SIN_BUILD=0
MODO_COMPLETO=0
for arg in "$@"; do
  case "$arg" in
    --sin-build) SIN_BUILD=1 ;;
    --completo) MODO_COMPLETO=1 ;;
    *) echo "Uso: $0 [--sin-build|--completo]" >&2; exit 2 ;;
  esac
done

if [ -x "$HOME/.venvs/leyes-ec/bin/python" ]; then
  Z3_PY="$HOME/.venvs/leyes-ec/bin/python"
else
  Z3_PY="python3"
fi

PAT_B64='KGZpZWx3ZWJ8ZmlkZWx3ZWJ8bGV4aXN8ZWN1YXBlZGlhfHZsZXh8ZGVyZWNob2VjdWFkb3J8bGV5ZXMtcmFnfHNjcmliZHxlc2lsZWN8d2lraXNvdXJjZXxtYWMtbGV4cGVyfGxleGlmaW5hfGVkaWNpb25lc2xlZ2FsZXN8bGV4cGVyfGJhbHRhKQ=='
PAT="$(python3 -c 'import base64, sys; print(base64.b64decode(sys.argv[1]).decode())' "$PAT_B64")"

echo "[1/5] Verificando integridad estructural y SHA-256 (420 leyes + 16 reglamentos + manifiesto oficial)..."
python3 -O scripts/verificar_corpus.py
python3 -O scripts/generar_manifiesto_oficial.py --verificar
python3 -O scripts/generar_instituciones_estado.py --verificar
python3 -O scripts/generar_lean_fase7_constitucion100.py --verificar
python3 -O scripts/generar_registro_fuentes.py --verificar
python3 -O scripts/generar_pruebas_fase7a.py --verificar

echo "[2/5] Verificando higiene estricta (0 rastros comerciales, 0 sorry/axiom/native_decide, 0 HTML)..."
if grep -rnEi --exclude-dir='.git' --exclude-dir='.lake' "$PAT" corpus/ leyes/ reglamentos/ reglas/ fuentes/ informes/ lean/ ; then
  echo "ERROR: se detectaron rastros comerciales o de terceros no oficiales" >&2
  exit 1
fi
python3 -O - << 'PYEOF'
import pathlib, re, sys

bad_lean = []
for p in sorted(pathlib.Path("lean/LeyesEc").rglob("*.lean")):
    txt = re.sub(r"/-.*?-/", "", p.read_text(encoding="utf-8"), flags=re.S)
    txt = re.sub(r"--[^\n]*", "", txt)
    if re.search(r"\b(sorry|axiom|native_decide)\b", txt):
        bad_lean.append(str(p))
if bad_lean:
    sys.exit(f"ERROR: sorry/axiom/native_decide en {bad_lean}")

html_re = re.compile(r"</?(?:div|span|table|tr|td|th|br|p|h[1-6]|script|style|iframe)\b", re.I)
bad_html = []
for p in sorted(pathlib.Path("informes").glob("*.md")):
    if html_re.search(p.read_text(encoding="utf-8")):
        bad_html.append(str(p))
if bad_html:
    sys.exit(f"ERROR: HTML prohibido en informes: {bad_html}")

print("  OK: 0 sorry, 0 axiom, 0 native_decide en todo lean/LeyesEc/ y 0 HTML en informes/")
PYEOF

echo "[3/5] Verificando reglamentos, reglas, clasificación P0-P3 y auditoría Z3 187/187 en vivo..."
python3 -O scripts/construir_reglamentos.py --verificar
python3 -O scripts/generar_reglas.py --verificar
"$Z3_PY" -O - << 'PYEOF'
import json, pathlib, sys
sys.path.insert(0, "scripts")
import auditar_fase6_contraste_ro as af6d
import clasificar_hallazgos as ch

vivo = af6d.construir_auditoria_ro_187(pathlib.Path("."))
ref = json.loads(pathlib.Path("lean/resultados/auditoria-ro-187.json").read_text(encoding="utf-8"))
if vivo["resumen"] != ref["resumen"] or vivo["z3"] != ref["z3"] or vivo["hallazgos"] != ref["hallazgos"]:
    sys.exit("ERROR: auditoria-ro-187 en vivo difiere del snapshot certificado")
clasif = ch.clasificar_todos_187(pathlib.Path("."))
if len(clasif) != 187 or len({x["id"] for x in clasif}) != 187:
    sys.exit(f"ERROR: clasificación incompleta ({len(clasif)})")
print(
    f"  OK Z3 6D en vivo: 187/187 (primario={vivo['resumen']['verificado_primario_ro']}, "
    f"estatal={vivo['resumen']['verificado_estatal']}, req_rev={vivo['resumen']['requiere_revision_primaria']}, "
    f"neto={vivo['resumen']['total_neto_blindado']}, 6/6 mutaciones OK)"
)
PYEOF

echo "[4/5] Ejecutando pruebas unitarias Python (-O)..."
"$Z3_PY" -O scripts/auditar_fase7a_z3.py --verificar
python3 -O -m unittest -v scripts/test_verificador_fuentes.py
"$Z3_PY" -O -m unittest -v scripts/test_fase7a.py

echo "[5/5] Verificando Lean 4.36.0 (lake build, axiomas y pruebas sembradas negativas)..."
if [ "$SIN_BUILD" -eq 0 ]; then
  (
    cd "$ROOT/lean"
    if [ "$MODO_COMPLETO" -eq 1 ]; then
      lake build
      for ax in pruebas/*axiomas.lean; do
        AX_OUT="$(lake env lean "$ax" 2>&1)"
        if printf '%s\n' "$AX_OUT" | grep -iE 'sorryAx|error:' ; then
          echo "ERROR en $ax" >&2
          exit 1
        fi
      done
      for ctrl in pruebas/*control.lean; do
        lake env lean "$ctrl"
      done
      SEM_COUNT=0
      for f in pruebas/sembrada-*.lean; do
        if lake env lean "$f" >/dev/null 2>&1; then
          echo "ERROR: sembrada negativa $f compiló" >&2
          exit 1
        fi
        SEM_COUNT=$((SEM_COUNT + 1))
      done
      echo "  OK: árbol completo LeyesEc + todos los axiomas/control + $SEM_COUNT sembradas negativas rechazadas"
    else
      lake build LeyesEc.Fase6 LeyesEc.Fase7
      for ax in pruebas/fase6-axiomas.lean pruebas/fase7a-axiomas.lean; do
        AX_OUT="$(lake env lean "$ax" 2>&1)"
        if printf '%s\n' "$AX_OUT" | grep -iE 'sorryAx|Lean\.ofReduceBool|Lean\.trustCompiler|error:' ; then
          echo "ERROR en $ax" >&2
          exit 1
        fi
      done
      lake env lean pruebas/fase6-control.lean
      lake env lean pruebas/fase7a-control.lean
      SEM_COUNT=0
      for f in pruebas/sembrada-fase6*.lean pruebas/sembrada-fase7a*.lean; do
        if lake env lean "$f" >/dev/null 2>&1; then
          echo "ERROR: sembrada negativa $f compiló" >&2
          exit 1
        fi
        SEM_COUNT=$((SEM_COUNT + 1))
      done
      echo "  OK: LeyesEc.Fase6 + LeyesEc.Fase7, axiomas (98+69 teoremas), control y $SEM_COUNT/$SEM_COUNT sembradas Fase 6/7A rechazadas en kernel"
    fi
  )
else
  echo "  Lean 4 omitido (--sin-build)."
fi

echo "VALIDACION MONOREPO LEYES-ECUADOR: VERDE"
