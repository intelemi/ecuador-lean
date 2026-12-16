#!/usr/bin/env bash
# Validación global autocontenida del monorepo `intelemi/ecuador-lean` (0.1.0).
# Verifica integridad SHA-256 del corpus (420 leyes + 16 reglamentos), higiene estricta,
# manifiesto oficial, registros bitemporales, grafo estatal de 7 relaciones, reglas,
# auditorías Z3 en vivo, pruebas Python (-O) y TODOS los motores profundos en Lean 4.36.0.
#
# Uso:
#   bash scripts/validar.sh              # validación completa estándar (CI: todos los motores profundos Lean 4)
#   bash scripts/validar.sh --sin-build  # omite compilación Lean 4
#   bash scripts/validar.sh --completo   # compila todo LeyesEc y ejecuta las 437 sembradas negativas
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

echo "[1/5] Verificando integridad estructural, SHA-256 y registros bitemporales (420 leyes + 16 reglamentos + 4 pilares)..."
python3 -O scripts/verificar_corpus.py
python3 -O scripts/generar_manifiesto_oficial.py --verificar
python3 -O scripts/generar_instituciones_estado.py --verificar
python3 -O scripts/generar_lean_fase7_constitucion100.py --verificar
python3 -O scripts/generar_registro_fuentes.py --verificar
python3 -O scripts/generar_pruebas_fase7a.py --verificar
python3 -O scripts/auditar_2148_l4.py --verificar
python3 -O scripts/generar_benchmark_semantica.py --verificar
python3 -O scripts/generar_pruebas_fase7b.py --verificar
python3 -O scripts/verificar_datos_gobierno.py --verificar
python3 -O scripts/generar_pruebas_fase7c.py --verificar
python3 -O scripts/generar_pruebas_fase7d.py --verificar

echo "[2/5] Verificando higiene estricta (0 rastros comerciales, 0 sorry/axiom/native_decide, 0 HTML)..."
if grep -rnEi --exclude-dir='.git' --exclude-dir='.lake' "$PAT" corpus/ leyes/ reglamentos/ reglas/ fuentes/ informes/ lean/ evaluacion/ Normativa/ Estado/ Finanzas/ Operacion/ datos/ ; then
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

echo "[4/5] Ejecutando pruebas unitarias Python (-O) y auditorías Z3 Fases 7A, 7B, 7C y 7D..."
"$Z3_PY" -O scripts/auditar_fase7a_z3.py --verificar
"$Z3_PY" -O scripts/auditar_fase7b_z3.py --verificar
"$Z3_PY" -O scripts/auditar_fase7bbis_z3.py --verificar
"$Z3_PY" -O scripts/auditar_fase7c_z3.py --verificar
"$Z3_PY" -O scripts/auditar_fase7d_z3.py --verificar
python3 -O -m unittest -v scripts/test_verificador_fuentes.py
"$Z3_PY" -O -m unittest -v scripts/test_fase7a.py
"$Z3_PY" -O -m unittest -v scripts/test_fase7b.py
"$Z3_PY" -O -m unittest -v scripts/test_fase7c.py
"$Z3_PY" -O -m unittest -v scripts/test_fase7d.py

echo "[5/5] Verificando Lean 4.36.0 (TODOS los motores profundos, 100 % axiomas/control y sembradas negativas)..."
if [ "$SIN_BUILD" -eq 0 ]; then
  (
    cd "$ROOT/lean"
    LAKE_PAR=(lake)
    LAKE_SEQ=(lake)
    if [ "${GITHUB_ACTIONS:-}" = "true" ]; then
      if command -v taskset >/dev/null 2>&1; then
        LAKE_PAR=(taskset -c 0,1 lake)
        LAKE_SEQ=(taskset -c 0 lake)
      fi
      # Garantizar >= 16 GB de swap en runners CI para módulos Lean pesados (Ejecutable ~9.5 GB, HibridoA5 ~12.5 GB)
      SWAP_MB="$(free -m | awk '/^Swap:/{print $2}')"
      if [ "${SWAP_MB:-0}" -lt 12000 ] && command -v sudo >/dev/null 2>&1; then
        SWAP_TARGET=""
        for d in /mnt /; do
          AVAIL_GB="$(df -BG "$d" | awk 'NR==2{gsub(/G/,"",$4); print $4}')"
          if [ "${AVAIL_GB:-0}" -ge 18 ]; then
            SWAP_TARGET="${d%/}/ci-lean-swapfile"
            break
          fi
        done
        if [ -n "$SWAP_TARGET" ] && [ ! -f "$SWAP_TARGET" ]; then
          sudo fallocate -l 16G "$SWAP_TARGET" && sudo chmod 600 "$SWAP_TARGET" && sudo mkswap "$SWAP_TARGET" >/dev/null && sudo swapon "$SWAP_TARGET"
        fi
      fi
      free -h || true
    fi
    if [ "$MODO_COMPLETO" -eq 1 ]; then
      "${LAKE_PAR[@]}" build
    else
      # Compilación por etapas (:olean, verificación completa en kernel sin codegen C innecesario)
      # para compilar TODOS los motores profundos + raíz LeyesEc sin picos OOM en runners CI.
      for mod in         LeyesEc.Basic         LeyesEc.Corpus         LeyesEc.Citas         LeyesEc.Integridad         LeyesEc.Reglas         LeyesEc.Tecnica         LeyesEc.Contradicciones         LeyesEc.Ejecutable.A1         LeyesEc.Ejecutable.A2         LeyesEc.Ejecutable.A3         LeyesEc.Ejecutable.A4         LeyesEc.Ejecutable.A5         LeyesEc.Ejecutable.A6; do
        echo "  [Lean] +${mod}:olean"
        "${LAKE_PAR[@]}" build "+${mod}:olean"
      done
      for mod in         LeyesEc.Ejecutable         LeyesEc.Fase4         LeyesEc.Fase5.CaceriaAltoRetorno         LeyesEc.Fase5.MotorHibrido.HibridoA1         LeyesEc.Fase5.MotorHibrido.HibridoA2         LeyesEc.Fase5.MotorHibrido.HibridoA3         LeyesEc.Fase5.MotorHibrido.HibridoA4         LeyesEc.Fase5.MotorHibrido.HibridoA5         LeyesEc.Fase5.MotorHibrido.HibridoA6         LeyesEc.Fase5.MotorHibrido.MotorHibrido; do
        echo "  [Lean] +${mod}:olean (secuencial)"
        "${LAKE_SEQ[@]}" build "+${mod}:olean"
      done
      for mod in         LeyesEc.Fase5.GrupoACierre.GrupoACierre         LeyesEc.Fase5.CodigosAmpliado.CodigosAmpliado         LeyesEc.Fase5         LeyesEc.Fase6         LeyesEc.Jerarquia         LeyesEc.Instituciones         LeyesEc.Fase7         LeyesEc.Fase7B.Comun         LeyesEc.Fase7B.Peldano2.Inventario2A         LeyesEc.Fase7B.Peldano2.DdhhBloque2B         LeyesEc.Fase7B.Peldano2.ComunidadAndina2C         LeyesEc.Fase7B.Peldano2.TratadosSectoriales2D         LeyesEc.Fase7B.Peldano2.CapaInterpretativa2E         LeyesEc.Fase7B.CcModuladas         LeyesEc.Fase7B.AuditoriaL4         LeyesEc.Fase7B.Hallazgos7B         LeyesEc.Fase7B.Hallazgos7BBis         LeyesEc.Fase7B         LeyesEc.Normativa         LeyesEc.Estado         LeyesEc.Finanzas         LeyesEc.Operacion         LeyesEc.Fase7C         LeyesEc.Fase7D.OrdenanzasGADs         LeyesEc.Fase7D.NormativaSecundaria         LeyesEc.Fase7D.Hallazgos7D         LeyesEc.Fase7D         LeyesEc; do
        echo "  [Lean] +${mod}:olean"
        "${LAKE_PAR[@]}" build "+${mod}:olean"
      done
    fi
    python3 -O "$ROOT/scripts/evaluar_benchmark_semantica.py" --verificar
    python3 -O "$ROOT/scripts/verificar_mutaciones_ley.py" --dir "$ROOT/lean/LeyesEc/Fase7B/NivelA" --recursivo --solo-estatico
    python3 -O "$ROOT/scripts/verificar_mutaciones_ley.py" --dir "$ROOT/lean/LeyesEc/Fase7B/NivelB" --solo-estatico
    python3 -O "$ROOT/scripts/verificar_mutaciones_ley.py" --dir "$ROOT/lean/LeyesEc/Fase7D/NivelA" --recursivo --solo-estatico
    python3 -O "$ROOT/scripts/verificar_mutaciones_ley.py" --dir "$ROOT/lean/LeyesEc/Fase7D/NivelB" --solo-estatico
    AX_COUNT=0
    AX_TMP="$(mktemp)"
    trap 'rm -f "$AX_TMP"' EXIT
    for ax in pruebas/*axiomas.lean; do
      lake env lean "$ax" >"$AX_TMP" 2>&1
      if grep -iE 'sorryAx|Lean\.ofReduceBool|Lean\.trustCompiler|error:' "$AX_TMP" ; then
        echo "ERROR en $ax" >&2
        exit 1
      fi
      AX_COUNT=$((AX_COUNT + 1))
    done
    CTRL_COUNT=0
    for ctrl in pruebas/*control.lean; do
      lake env lean "$ctrl" >/dev/null
      CTRL_COUNT=$((CTRL_COUNT + 1))
    done
    SEM_COUNT=0
    if [ "$MODO_COMPLETO" -eq 1 ]; then
      for f in pruebas/sembrada-*.lean; do
        if lake env lean "$f" >/dev/null 2>&1; then
          echo "ERROR: sembrada negativa $f compiló" >&2
          exit 1
        fi
        SEM_COUNT=$((SEM_COUNT + 1))
      done
    else
      for f in pruebas/sembrada-fase6*.lean pruebas/sembrada-fase7a*.lean pruebas/sembrada-fase7b*.lean pruebas/sembrada-fase7c*.lean pruebas/sembrada-fase7d*.lean; do
        if lake env lean "$f" >/dev/null 2>&1; then
          echo "ERROR: sembrada negativa $f compiló" >&2
          exit 1
        fi
        SEM_COUNT=$((SEM_COUNT + 1))
      done
    fi
    echo "  OK: todos los motores profundos Lean 4 + $AX_COUNT suites *axiomas.lean + $CTRL_COUNT suites *control.lean + $SEM_COUNT sembradas negativas rechazadas en kernel"
  )
else
  echo "  Lean 4 omitido (--sin-build)."
fi

echo "VALIDACION MONOREPO ECUADOR-LEAN: VERDE"
