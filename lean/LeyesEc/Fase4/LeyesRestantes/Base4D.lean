-- Generado por scripts/generar_lean_fase4_leyes_restantes.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase4.CodigosProfundo

/-!
# LeyesEc.Fase4.LeyesRestantes.Base4D — Tipos exactos, abstención L4 y guardas de solape (Fase 4D)

Extiende la capa ejecutable de Fase 4 a 55 leyes sustantivas adicionales (0 % de solape con las
91 leyes que ya tenían motor profundo en A1–A6), preservando aritmética racional exacta (`Q4D`),
abstención explícita (`.indeterminadoL4`) y verificación en kernel de la no duplicación contra
los 124 errores previos certificados (`97 + 23 + 2 + 2 = 124`).
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Resultado de evaluación normativa ejecutable en Fase 4D. -/
inductive Eval4D (α : Type) where
  | determinado (valor : α)
  | entradaInvalida (motivo : String)
  | indeterminadoL4 (motivo : String)
  deriving DecidableEq, Repr

/-- Racional exacto no negativo `num / den` (`den > 0`) sin truncamiento silencioso. -/
structure Q4D where
  num : Nat
  den : Nat
  deriving DecidableEq, Repr

/-- Comparación exacta `a ≤ b` entre racionales positivos (`a.num * b.den ≤ b.num * a.den`). -/
def Q4D.le (a b : Q4D) : Bool :=
  a.num * b.den ≤ b.num * a.den

/-- Áreas temáticas cubiertas por los 6 módulos de Fase 4D. -/
inductive Area4D where
  | a1 | a2 | a3 | a4 | a5 | a6
  deriving DecidableEq, Repr

/-- Familias cerradas de defectos internos certificados en Fase 4D (`PL01`–`PL02`). -/
inductive FamiliaDefecto4D where
  | lagunaPunitivaIntraley
  | inversionPolaridadDeontica
  deriving DecidableEq, Repr

/-- Registro estructurado de cada hallazgo certificado en Fase 4D (`PL01`–`PL02`). -/
structure RegistroPL where
  id        : String
  area      : Area4D
  familia   : FamiliaDefecto4D
  norma     : String
  articulos : List String
  deriving DecidableEq, Repr

/-- Desglose auditable de los 124 errores certificados previos a Fase 4D (`97 + 23 + 2 + 2`). -/
def erroresPreviosDesglosePre4D : List (String × Nat) :=
  erroresPreviosDesglosePre4C ++ [("PC01-PC02", 2)]

/-- Suma derivada en kernel de los 124 errores previos certificados. -/
def erroresCertificadosPreviosPre4D : Nat :=
  (erroresPreviosDesglosePre4D.map (fun p => p.2)).foldl (· + ·) 0

/-- Certifica que el desglose histórico acumulado pre-Fase 4D suma exactamente 124. -/
theorem f4d_previos_pre4d_suma_124 : erroresCertificadosPreviosPre4D = 124 := by
  decide

/-- Verifica que ningún slug de `nuevos` pertenece a `previos`. -/
def sinSolapeSlugs (nuevos previos : List String) : Bool :=
  nuevos.all (fun s => !(previos.contains s))

/-- Corrección estructural de `sinSolapeSlugs`: si devuelve `true`, ningún slug nuevo solapa con `previos`. -/
theorem f4d_sinSolapeSlugs_sound (nuevos previos : List String)
    (h : sinSolapeSlugs nuevos previos = true) :
    ∀ s, s ∈ nuevos → previos.contains s = false := by
  intro s hs
  unfold sinSolapeSlugs at h
  have hmem := List.all_eq_true.mp h s hs
  simpa using hmem

/-- Resumen cuantitativo consolidado de Fase 4D derivado de los catálogos formales. -/
structure ResumenFase4D where
  leyesProfundizadas4D  : Nat
  leyesPreviasA1A6      : Nat
  leyesProfundasTotal   : Nat
  totalAnclasNuevas4D   : Nat
  totalPrevios          : Nat
  totalNuevosPL         : Nat
  totalAcumulado        : Nat
  deriving DecidableEq, Repr

end LeyesEc.Fase4
