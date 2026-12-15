-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase4.CrucesBase

/-!
# LeyesEc.Fase4.Codigos.Base4C — Tipos cerrados, aritmética exacta y abstención L4 (Fase 4C)

Distingue explícitamente tres resultados de evaluación normativa:
- `.determinado`: regla aplicable con resultado exacto dentro del corpus.
- `.entradaInvalida`: datos de entrada jurídicamente inválidos o fuera de dominio legal.
- `.indeterminadoL4`: abstención explícita cuando media discrecionalidad judicial, remisión
  reglamentaria o dato externo fuera del corpus.

Representa importes y proporciones exactas mediante el racional no negativo `Q4C` (`num / den`,
`den > 0`), evitando truncamientos silenciosos por división entera.
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Resultado de evaluación normativa ejecutable diferenciando determinación exacta, entrada
    inválida y abstención explícita L4. -/
inductive Eval4C (α : Type) where
  | determinado (valor : α)
  | entradaInvalida (motivo : String)
  | indeterminadoL4 (motivo : String)
  deriving DecidableEq, Repr

/-- Racional exacto no negativo `num / den` (`den > 0`) para preservar precisión sin truncar. -/
structure Q4C where
  num : Nat
  den : Nat
  deriving DecidableEq, Repr

/-- Comparación exacta `a ≤ b` entre racionales positivos (`a.num * b.den ≤ b.num * a.den`). -/
def Q4C.le (a b : Q4C) : Bool :=
  a.num * b.den ≤ b.num * a.den

/-- Mínimo exacto de dos racionales `Q4C`. -/
def Q4C.min (a b : Q4C) : Q4C :=
  if Q4C.le a b then a else b

/-- Los 8 grandes códigos troncales profundizados en Fase 4C. -/
inductive CodigoTroncal4C where
  | codigoCivil
  | coip
  | cogep
  | cootad
  | comf
  | lrti
  | codigoTrabajo
  | coa
  deriving DecidableEq, Repr

/-- Familias cerradas de defectos internos certificados en Fase 4C (`PC01`–`PC02`). -/
inductive FamiliaDefecto4C where
  | contradiccionPisoRemate
  | contradiccionDeonticaFacilidadPago
  deriving DecidableEq, Repr

/-- Registro estructurado de cada hallazgo interno certificado en Fase 4C. -/
structure RegistroPC where
  id        : String
  codigo    : CodigoTroncal4C
  familia   : FamiliaDefecto4C
  norma     : String
  articulos : List String
  deriving DecidableEq, Repr

/-- Desglose auditable de los 122 errores certificados previos a Fase 4C (`97 + 23 + 2`). -/
def erroresPreviosDesglosePre4C : List (String × Nat) :=
  erroresPreviosDesglosePre4B ++ [("IX01-IX02", 2)]

/-- Suma derivada en kernel de los 122 errores previos certificados (Bloques 1–3F + 4A + 4B). -/
def erroresCertificadosPreviosPre4C : Nat :=
  (erroresPreviosDesglosePre4C.map (fun p => p.2)).foldl (· + ·) 0

/-- Certifica que el desglose histórico acumulado pre-Fase 4C suma exactamente 122. -/
theorem f4c_previos_pre4c_suma_122 : erroresCertificadosPreviosPre4C = 122 := by
  decide

/-- Verifica que todas las anclas `(id, idx)` existen en `n` en su índice exacto y en estado `.vigente`. -/
def todasAnclasVigentesEn (n : Norma) (anclas : List (String × Nat)) : Bool :=
  anclas.all (fun p => unidadVigenteEn n p.2 p.1)

/-- Verifica que ningún identificador de `nuevas` pertenece a `previas`. -/
def sinSolapeAnclas (nuevas previas : List String) : Bool :=
  nuevas.all (fun x => !(previas.contains x))

/-- Corrección estructural de `sinSolapeAnclas`: si devuelve `true`, ningún elemento nuevo está en `previas`. -/
theorem f4c_sinSolapeAnclas_sound (nuevas previas : List String)
    (h : sinSolapeAnclas nuevas previas = true) :
    ∀ x, x ∈ nuevas → previas.contains x = false := by
  intro x hx
  unfold sinSolapeAnclas at h
  have hmem := List.all_eq_true.mp h x hx
  simpa using hmem

/-- Resumen cuantitativo consolidado derivado de `catalogoFase4C`. -/
structure ResumenFase4C where
  totalPrevios         : Nat
  totalNuevosPC        : Nat
  totalAcumulado       : Nat
  codigosProfundizados : Nat
  totalAnclasNuevas    : Nat
  deriving DecidableEq, Repr

end LeyesEc.Fase4
