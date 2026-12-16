import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_FomentoApoyoYProteccionALaLactanciaMaterna

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa)
de la **Ley de Fomento, Apoyo y Protección a la Lactancia Materna**
(R.O. No. 814, 1 de noviembre de 1995; 15/15 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 2 lit. a) dispone fomentar la lactancia materna exclusiva durante el primer año de vida (`12` meses).
  - Art. 4 establece que la lactancia materna debe proveerse hasta que el niño cumpla `2` años (`24` meses).
  - Art. 9 prohíbe marcas o logotipos comerciales en materiales públicos y propaganda de sucedáneos, con
    excepción educativa o científica dirigida a profesionales de la salud.
  - Disposición Transitoria Primera fija `30` días para acreditar delegados ante CONALMA y `15` días
    subsiguientes para convocar la sesión inaugural.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_FomentoApoyoYProteccionALaLactanciaMaterna

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (15/15 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-fomento-apoyo-y-proteccion-a-la-lactancia-materna"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 15
  , fechaVigenciaDesde := 19951101
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "art-6"
  , "art-7"
  , "art-8"
  , "art-9"
  , "art-10"
  , "art-11"
  , "art-12"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive MiembroConalmaArt5 where
  | ministroSaludOSubsecretario
  | delegadoComercioExteriorIndustriaPesca
  | delegadoEducacionYCultura
  | delegadoBienestarSocial
  | presidentaInnfaODelegado
  deriving DecidableEq, Repr, BEq

inductive DestinatarioMaterialArt9 where
  | publicoGeneral
  | profesionalesSalud
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def mesesLactanciaExclusivaArt2 : Meses := ⟨12⟩

def medidaMspLactanciaValidaArt2
    (edadMeses : Meses) (contactoInmediato sinPropagandaFormulas : Bool) : Bool :=
  contactoInmediato && sinPropagandaFormulas && decide (edadMeses.valor ≤ mesesLactanciaExclusivaArt2.valor)

def edadMaxLactanciaMesesArt4 : Meses := ⟨24⟩

def enPeriodoLactanciaProtegidaArt4 (edadMeses : Meses) : Bool :=
  decide (edadMeses.valor ≤ edadMaxLactanciaMesesArt4.valor)

def presideConalmaArt5 (m : MiembroConalmaArt5) : Bool :=
  match m with
  | .ministroSaludOSubsecretario => true
  | _ => false

def participacionObligatoriaConalmaArt6 (requeridaPorConalma : Bool) : Bool :=
  requeridaPorConalma

def funcionConalmaValidaArt7
    (apruebaProgramas coordinaComites vigilaComercializacion : Bool) : Bool :=
  apruebaProgramas || coordinaComites || vigilaComercializacion

def materialInformativoPermitidoArt9
    (dest : DestinatarioMaterialArt9)
    (contieneLogoFabricante soloFinEducativoOCientifico promocionSubstitutosEnSalud : Bool) : Bool :=
  if promocionSubstitutosEnSalud then false
  else match dest with
  | .publicoGeneral => !contieneLogoFabricante
  | .profesionalesSalud => !contieneLogoFabricante || soloFinEducativoOCientifico

def cumpleDeberDirectorUnidadArt10 (aplicaMedidasFomentoYProteccion : Bool) : Bool :=
  aplicaMedidasFomentoYProteccion

def cumpleDeberAgenteSaludArt11
    (fomentaLactancia retrasaODificultaIniciacion : Bool) : Bool :=
  fomentaLactancia && !retrasaODificultaIniciacion

def conductaConformeLeyArt12 (contravieneLeyOReglamento : Bool) : Bool :=
  !contravieneLeyOReglamento

def diasAcreditacionConalmaDT1 : Dias := ⟨30⟩
def diasConvocatoriaInauguralDT1 : Dias := ⟨15⟩

def instalacionConalmaEnPlazoDT1 (diasAcreditacion diasConvocatoria : Dias) : Bool :=
  decide (diasAcreditacion.valor ≤ diasAcreditacionConalmaDT1.valor) &&
  decide (diasConvocatoria.valor ≤ diasConvocatoriaInauguralDT1.valor)

def reglamentoEnPlazoConstitucionalDT2 (dictadoEnPlazoConstitucional : Bool) : Bool :=
  dictadoEnPlazoConstitucional

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaRO fechaActual

-- ============================================================================
-- 4. Clasificación exhaustiva 15/15
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Principio declarativo que reconoce la lactancia materna como derecho natural del niño."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Obligaciones del MSP: lactancia exclusiva hasta 12 meses, contacto inmediato y eliminación de propaganda."
    , funcionesAsociadas := ["medidaMspLactanciaValidaArt2"] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Finalidad programática de nutrición segura y control de sucedáneos de leche materna."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Provisión de la lactancia materna hasta que el niño cumpla dos años (24 meses) de edad."
    , funcionesAsociadas := ["enPeriodoLactanciaProtegidaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Constitución e integración quinquepartita del CONALMA presidido por el Ministro de Salud."
    , funcionesAsociadas := ["presideConalmaArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Carácter obligatorio de la participación de entidades públicas y privadas requerida por CONALMA."
    , funcionesAsociadas := ["participacionObligatoriaConalmaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Atribuciones operativas y de vigilancia del CONALMA sobre programas y comercialización."
    , funcionesAsociadas := ["funcionConalmaValidaArt7"] }
  , { unidadId := "art-8"
    , categoria := .no_operativa
    , resumen := "Remisión al Reglamento sobre temática de materiales educativos e informativos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-9"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de logos/marcas en materiales públicos y de promoción de sucedáneos, salvo fin científico a profesionales."
    , funcionesAsociadas := ["materialInformativoPermitidoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Deber de los directores de unidades de salud de aplicar medidas de fomento y protección."
    , funcionesAsociadas := ["cumpleDeberDirectorUnidadArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Deber de todo agente de salud de fomentar la lactancia y eliminar prácticas que la retrasen o dificulten."
    , funcionesAsociadas := ["cumpleDeberAgenteSaludArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Prohibición general a personas naturales o jurídicas de contravenir la Ley y Reglamento."
    , funcionesAsociadas := ["conductaConformeLeyArt12"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazos de 30 días para acreditar delegados ante CONALMA y 15 días subsiguientes para sesión inaugural."
    , funcionesAsociadas := ["instalacionConalmaEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Mandato presidencial de dictar el Reglamento dentro del plazo constitucional."
    , funcionesAsociadas := ["reglamentoEnPlazoConstitucionalDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_lactancia_exclusiva_implica_en_periodo_2_anios :
    ∀ (m : Meses),
      medidaMspLactanciaValidaArt2 m true true = true →
      enPeriodoLactanciaProtegidaArt4 m = true := by
  intro m hm
  unfold medidaMspLactanciaValidaArt2 mesesLactanciaExclusivaArt2 at hm
  unfold enPeriodoLactanciaProtegidaArt4 edadMaxLactanciaMesesArt4
  simp only [Bool.true_and, decide_eq_true_eq] at hm ⊢
  omega

theorem thm_prohibida_promocion_substitutos_en_establecimientos_art9 :
    ∀ (d : DestinatarioMaterialArt9) (logo cie : Bool),
      materialInformativoPermitidoArt9 d logo cie true = false := by
  intro d logo cie
  rfl

theorem thm_instalacion_conalma_fuera_30_dias_invalida_dt1 :
    ∀ (da dc : Dias), da.valor > 30 → instalacionConalmaEnPlazoDT1 da dc = false := by
  intro da dc hda
  unfold instalacionConalmaEnPlazoDT1 diasAcreditacionConalmaDT1
  have hFalse : decide (da.valor ≤ 30) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  rw [hFalse, Bool.false_and]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    medidaMspLactanciaValidaArt2 ⟨11⟩ true true = true ∧
    medidaMspLactanciaValidaArt2 ⟨12⟩ true true = true ∧
    medidaMspLactanciaValidaArt2 ⟨13⟩ true true = false ∧
    enPeriodoLactanciaProtegidaArt4 ⟨23⟩ = true ∧
    enPeriodoLactanciaProtegidaArt4 ⟨24⟩ = true ∧
    enPeriodoLactanciaProtegidaArt4 ⟨25⟩ = false ∧
    presideConalmaArt5 .ministroSaludOSubsecretario = true ∧
    presideConalmaArt5 .delegadoEducacionYCultura = false ∧
    participacionObligatoriaConalmaArt6 true = true ∧
    funcionConalmaValidaArt7 true false false = true ∧
    materialInformativoPermitidoArt9 .publicoGeneral false false false = true ∧
    materialInformativoPermitidoArt9 .publicoGeneral true true false = false ∧
    materialInformativoPermitidoArt9 .profesionalesSalud true true false = true ∧
    materialInformativoPermitidoArt9 .profesionalesSalud false true true = false ∧
    cumpleDeberDirectorUnidadArt10 true = true ∧
    cumpleDeberAgenteSaludArt11 true false = true ∧
    cumpleDeberAgenteSaludArt11 true true = false ∧
    conductaConformeLeyArt12 false = true ∧
    instalacionConalmaEnPlazoDT1 ⟨29⟩ ⟨15⟩ = true ∧
    instalacionConalmaEnPlazoDT1 ⟨30⟩ ⟨15⟩ = true ∧
    instalacionConalmaEnPlazoDT1 ⟨31⟩ ⟨15⟩ = false ∧
    instalacionConalmaEnPlazoDT1 ⟨30⟩ ⟨14⟩ = true ∧
    instalacionConalmaEnPlazoDT1 ⟨30⟩ ⟨16⟩ = false ∧
    reglamentoEnPlazoConstitucionalDT2 true = true ∧
    leyVigenteDesdeRO true ⟨1995, 11, 1⟩ ⟨1995, 11, 1⟩ = true ∧
    leyVigenteDesdeRO true ⟨1995, 10, 31⟩ ⟨1995, 11, 1⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_FomentoApoyoYProteccionALaLactanciaMaterna
