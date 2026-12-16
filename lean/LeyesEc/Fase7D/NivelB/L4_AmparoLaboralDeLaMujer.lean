import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_AmparoLaboralDeLaMujer

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Amparo Laboral de la Mujer**
(R.O. 124, 6 de febrero de 1997; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 2 consta en el corpus oficial con `estado = "derogado"` y se clasifica como `.no_operativa`.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_AmparoLaboralDeLaMujer

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-amparo-laboral-de-la-mujer"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19970206
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive AutoridadReclamoArt4 where
  | inspectorDelTrabajo
  | subinspectorDelTrabajo
  | otraAutoridad
  deriving DecidableEq, Repr, BEq

inductive SancionEmpleadorArt5 where
  | ninguna
  | multaSMVG (smvg : Nat)
  | multaYClausuraHastaCumplir (smvg : Nat)
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Porcentaje mínimo de trabajadoras establecido por las Comisiones Sectoriales (Art. 125 CT)
def cumpleCuotaSectorialMujeresArt1 (trabajadorasContratadas totalTrabajadores : Nat)
    (porcentajeMinimoSectorialBps : PuntosBase) : Bool :=
  decide (trabajadorasContratadas * 10000 ≥ totalTrabajadores * porcentajeMinimoSectorialBps.valor)

-- Art. 3: Cortes Superiores y nómina judicial (jueces, notarios, registradores, curiales) con mínimo 20 % (2000 bps) de mujeres
def bpsMinimoMujeresFuncionJudicialArt3 : PuntosBase := ⟨2000⟩

def cumpleCuotaJudicialMujeresArt3 (mujeresIntegrantes totalIntegrantes : Nat) : Bool :=
  decide (mujeresIntegrantes * 10000 ≥ totalIntegrantes * bpsMinimoMujeresFuncionJudicialArt3.valor)

-- Art. 4: Reclamo de mujeres trabajadoras del sector privado (individual o vía organización legal) ante Inspector/Subinspector
def reclamoLaboralAdmisibleArt4 (esTrabajadoraSectorPrivado : Bool)
    (individualOOrganizacionLegal : Bool) (aut : AutoridadReclamoArt4) : Bool :=
  let competente := match aut with
    | .inspectorDelTrabajo => true
    | .subinspectorDelTrabajo => true
    | .otraAutoridad => false
  esTrabajadoraSectorPrivado && individualOOrganizacionLegal && competente

-- Art. 5: Multa de 20 a 100 SMVG por incumplimiento del Art. 1; en reincidencia, clausura hasta cumplir
def multaMinimaSMVGArt5 : Nat := 20
def multaMaximaSMVGArt5 : Nat := 100

def multaEnRangoSMVGArt5 (smvg : Nat) : Bool :=
  decide (multaMinimaSMVGArt5 ≤ smvg && smvg ≤ multaMaximaSMVGArt5)

def determinarSancionIncumplimientoArt5 (incumpleArt1 reincidente : Bool) (smvgPropuesto : Nat) : SancionEmpleadorArt5 :=
  if !incumpleArt1 then .ninguna
  else
    let acotada := max multaMinimaSMVGArt5 (min smvgPropuesto multaMaximaSMVGArt5)
    if reincidente then .multaYClausuraHastaCumplir acotada
    else .multaSMVG acotada

-- Disposición Final Única: vigencia desde R.O. (1997-02-06) y prevalencia sobre normas opuestas
def fechaVigenciaLeyDFU : FechaCalendario := ⟨1997, 2, 6⟩

def leyPrevaleceSobreOpuestaDFU (normaSeOpone : Bool) : Bool :=
  normaSeOpone

def leyVigenteEnFechaDFU (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 6/6
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Adición al Art. 41 del Código del Trabajo obligando a contratar un porcentaje mínimo de trabajadoras fijado por Comisiones Sectoriales."
    , funcionesAsociadas := ["cumpleCuotaSectorialMujeresArt1"] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Artículo derogado en el corpus oficial sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 23 num. 10 de la Ley Orgánica de la Función Judicial exigiendo un mínimo del 20 % de mujeres en Cortes Superiores y nómina judicial."
    , funcionesAsociadas := ["bpsMinimoMujeresFuncionJudicialArt3", "cumpleCuotaJudicialMujeresArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Legitimación de las trabajadoras del sector privado, individualmente o por organizaciones legales, para reclamar ante el Inspector o Subinspector del Trabajo."
    , funcionesAsociadas := ["reclamoLaboralAdmisibleArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Sanción de multa de 20 a 100 salarios mínimos vitales generales por incumplir el Art. 1, y clausura del local hasta cumplir en caso de reincidencia."
    , funcionesAsociadas := ["multaMinimaSMVGArt5", "multaMaximaSMVGArt5", "multaEnRangoSMVGArt5", "determinarSancionIncumplimientoArt5"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia desde publicación en el Registro Oficial (06-02-1997) y prevalencia sobre disposiciones que se le opongan."
    , funcionesAsociadas := ["fechaVigenciaLeyDFU", "leyPrevaleceSobreOpuestaDFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_cuota_judicial_20_por_ciento_art3 :
    ∀ (m tot : Nat),
      cumpleCuotaJudicialMujeresArt3 m tot = true →
      m * 5 ≥ tot := by
  intro m tot h
  unfold cumpleCuotaJudicialMujeresArt3 bpsMinimoMujeresFuncionJudicialArt3 at h
  simp only [decide_eq_true_eq] at h
  omega

theorem thm_multa_sancion_acotada_20_100_art5 :
    ∀ (reinc : Bool) (x s : Nat),
      (determinarSancionIncumplimientoArt5 true reinc x = .multaSMVG s ∨
       determinarSancionIncumplimientoArt5 true reinc x = .multaYClausuraHastaCumplir s) →
      20 ≤ s ∧ s ≤ 100 := by
  intro reinc x s h
  unfold determinarSancionIncumplimientoArt5 multaMinimaSMVGArt5 multaMaximaSMVGArt5 at h
  cases reinc <;> simp at h <;> cases h <;> omega

theorem thm_reincidencia_conlleva_clausura_art5 :
    ∀ (x : Nat),
      ∃ s, determinarSancionIncumplimientoArt5 true true x = .multaYClausuraHastaCumplir s := by
  intro x
  exact ⟨_, rfl⟩

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    cumpleCuotaSectorialMujeresArt1 20 100 ⟨2000⟩ = true ∧
    cumpleCuotaSectorialMujeresArt1 19 100 ⟨2000⟩ = false ∧
    -- Art. 3 frontera 20 % = 2000 bps (sobre 10000: 1999/2000/2001)
    cumpleCuotaJudicialMujeresArt3 1999 10000 = false ∧
    cumpleCuotaJudicialMujeresArt3 2000 10000 = true ∧
    cumpleCuotaJudicialMujeresArt3 2001 10000 = true ∧
    -- Art. 4
    reclamoLaboralAdmisibleArt4 true true .inspectorDelTrabajo = true ∧
    reclamoLaboralAdmisibleArt4 true true .otraAutoridad = false ∧
    -- Art. 5 fronteras 19/20/21 y 99/100/101 SMVG
    multaEnRangoSMVGArt5 19 = false ∧
    multaEnRangoSMVGArt5 20 = true ∧
    multaEnRangoSMVGArt5 21 = true ∧
    multaEnRangoSMVGArt5 99 = true ∧
    multaEnRangoSMVGArt5 100 = true ∧
    multaEnRangoSMVGArt5 101 = false ∧
    determinarSancionIncumplimientoArt5 true false 19 = .multaSMVG 20 ∧
    determinarSancionIncumplimientoArt5 true false 101 = .multaSMVG 100 ∧
    determinarSancionIncumplimientoArt5 true true 50 = .multaYClausuraHastaCumplir 50 ∧
    -- DFU
    leyPrevaleceSobreOpuestaDFU true = true ∧
    leyVigenteEnFechaDFU ⟨1997, 2, 5⟩ = false ∧
    leyVigenteEnFechaDFU ⟨1997, 2, 6⟩ = true ∧
    leyVigenteEnFechaDFU ⟨1997, 2, 7⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_AmparoLaboralDeLaMujer
