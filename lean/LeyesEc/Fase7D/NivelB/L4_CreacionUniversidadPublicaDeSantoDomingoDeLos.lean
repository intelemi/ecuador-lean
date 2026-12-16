import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionUniversidadPublicaDeSantoDomingoDeLos

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa)
de la **Ley de Creación de la Universidad Pública de Santo Domingo de los Tsáchilas**
(R.O. No. 692, Segundo Suplemento, 27 de noviembre de 2024; 15/15 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 5 fija cuatro carreras iniciales (Agronegocios, Emprendimiento e innovación social, Alimentos,
    Medicina Veterinaria).
  - Art. 7 condiciona la participación en FOPEDEUPO a la elección de primeras autoridades y representantes
    ante el órgano colegiado académico superior, previa aprobación de institucionalización por el CES.
  - Disposición Transitoria Segunda fija período de transición de `5` años para la Comisión Gestora,
    ampliable por única vez hasta `3` años con aprobación presidencial.
  - Disposiciones Transitorias Cuarta y Quinta fijan plazos de `90` días para iniciar trámites de estatuto
    y `180` días previos a la conclusión de la transición para convocar elecciones.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionUniversidadPublicaDeSantoDomingoDeLos

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (15/15 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-de-la-universidad-publica-de-santo-domingo-de-los"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 15
  , fechaVigenciaDesde := 20241127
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CarreraInicialArt5 where
  | agronegocios
  | emprendimientoInnovacionSocial
  | alimentos
  | medicinaVeterinaria
  | otraAmpliadaConformeLoes
  deriving DecidableEq, Repr, BEq

inductive OrigenPatrimonioArt3 where
  | bienesPropuestaTecnicoAcademica
  | bienesAdquiridosAFuturo
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def estatutoJuridicoArt1 (derechoPublico sinFinesLucro autonoma promotorEjecutivoSenescyt : Bool) : Bool :=
  derechoPublico && sinFinesLucro && autonoma && promotorEjecutivoSenescyt

def sedeAutorizadaArt2 (enCantonSantoDomingo aprobadaPorCESFueraProvincia : Bool) : Bool :=
  enCantonSantoDomingo || aprobadaPorCESFueraProvincia

def integraPatrimonioArt3 (_o : OrigenPatrimonioArt3) : Bool :=
  true

def fuenteFinanciamientoValidaArt4 (fuenteLoesInversionAutogestion rentaProporcionalEstado : Bool) : Bool :=
  fuenteLoesInversionAutogestion || rentaProporcionalEstado

def carreraAutorizadaArt5 (c : CarreraInicialArt5) (aprobadaConformeLoes : Bool) : Bool :=
  match c with
  | .otraAmpliadaConformeLoes => aprobadaConformeLoes
  | _ => true

def designacionComisionGestoraArt6 (designadaPorSenescyt cumpleRequisitosLegales : Bool) : Bool :=
  designadaPorSenescyt && cumpleRequisitosLegales

def habilitadaFopedeupoArt7
    (electasPrimerasAutoridades electosRepresentantesOCS aprobadoPorCES : Bool) : Bool :=
  electasPrimerasAutoridades && electosRepresentantesOCS && aprobadoPorCES

def normaSupletoriaAplicableDG1 (noPrevistoEnLey : Bool) : Bool :=
  noPrevistoEnLey

def promocionGadPermitidaDG2
    (conformeLineamientosCES aumentaPresupuesto autorizadoPorMEF : Bool) : Bool :=
  conformeLineamientosCES && (!aumentaPresupuesto || autorizadoPorMEF)

def representacionComisionGestoraDT1 (esPresidenteComision : Bool) : Bool :=
  esPresidenteComision

def aniosBaseTransicionDT2 : Anios := ⟨5⟩
def aniosMaxProrrogaDT2 : Anios := ⟨3⟩

def comisionEnPeriodoTransicionDT2
    (aniosTranscurridos : Anios) (aprobadaAmpliacionPresidencial : Bool) : Bool :=
  if aprobadaAmpliacionPresidencial then
    decide (aniosTranscurridos.valor ≤ aniosBaseTransicionDT2.valor + aniosMaxProrrogaDT2.valor)
  else
    decide (aniosTranscurridos.valor ≤ aniosBaseTransicionDT2.valor)

def integracionEstamentalDT3 (estamentoIntegrado porcentajesLoes : Bool) : Bool :=
  estamentoIntegrado && porcentajesLoes

def plazoInicioTramiteEstatutoDT4 : Dias := ⟨90⟩

def inicioTramiteEstatutoEnPlazoDT4 (diasDesdeConformacion : Dias) : Bool :=
  decide (diasDesdeConformacion.valor ≤ plazoInicioTramiteEstatutoDT4.valor)

def plazoMaxConvocatoriaEleccionesDT5 : Dias := ⟨180⟩

def convocatoriaEleccionesEnVentanaDT5
    (diasPreviosAConclusionTransicion transferenciaBienesSegunLoes : Bool) (diasPrevios : Dias) : Bool :=
  diasPreviosAConclusionTransicion &&
  transferenciaBienesSegunLoes &&
  decide (diasPrevios.valor ≤ plazoMaxConvocatoriaEleccionesDT5.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaRO fechaActual

-- ============================================================================
-- 4. Clasificación exhaustiva 15/15
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación de la UPSDT como institución pública sin fines de lucro con autonomía y promotor SENESCYT."
    , funcionesAsociadas := ["estatutoJuridicoArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Sede matriz en el cantón Santo Domingo y posibilidad de sedes externas aprobadas por el CES."
    , funcionesAsociadas := ["sedeAutorizadaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Patrimonio integrado por los bienes de la propuesta técnico-académica y adquisiciones futuras."
    , funcionesAsociadas := ["integraPatrimonioArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Fuentes de financiamiento conforme LOES, proyectos de inversión, autogestión y rentas estatales."
    , funcionesAsociadas := ["fuenteFinanciamientoValidaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Oferta inicial de cuatro carreras aprobadas y ampliación conforme a la LOES."
    , funcionesAsociadas := ["carreraAutorizadaArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad de SENESCYT en la designación de los miembros de la Comisión Gestora."
    , funcionesAsociadas := ["designacionComisionGestoraArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Acceso al FOPEDEUPO tras elección de autoridades, representantes y aprobación de institucionalización por CES."
    , funcionesAsociadas := ["habilitadaFopedeupoArt7"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Supletoriedad normativa de la LOES, Reglamento General y normativa del CES."
    , funcionesAsociadas := ["normaSupletoriaAplicableDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_derrotable
    , resumen := "Coordinación y promoción universitaria por GADs y entes autónomos sin incremento presupuestario salvo autorización MEF."
    , funcionesAsociadas := ["promocionGadPermitidaDG2"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Designación, representación jurídica presidencial y libre remoción de la Comisión Gestora."
    , funcionesAsociadas := ["representacionComisionGestoraDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Período de transición de 5 años para la Comisión Gestora, ampliable por única vez hasta 3 años."
    , funcionesAsociadas := ["comisionEnPeriodoTransicionDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Integración progresiva de representantes de estamentos a la Comisión Gestora según LOES."
    , funcionesAsociadas := ["integracionEstamentalDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días desde conformación para iniciar trámites de Estatuto y oferta inicial."
    , funcionesAsociadas := ["inicioTramiteEstatutoEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Convocatoria a elecciones dentro de los 180 días previos al fin de la transición y transferencia de bienes."
    , funcionesAsociadas := ["convocatoriaEleccionesEnVentanaDT5"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_fopedeupo_requiere_institucionalizacion_ces_art7 :
    ∀ (aut ocs : Bool), habilitadaFopedeupoArt7 aut ocs false = false := by
  intro aut ocs
  cases aut <;> cases ocs <;> rfl

theorem thm_transicion_no_excede_8_anios_dt2 :
    ∀ (a : Anios) (amp : Bool),
      a.valor > 8 → comisionEnPeriodoTransicionDT2 a amp = false := by
  intro a amp ha
  unfold comisionEnPeriodoTransicionDT2 aniosBaseTransicionDT2 aniosMaxProrrogaDT2
  cases amp <;> simp only [↓reduceIte, Bool.false_eq_true, decide_eq_false_iff_not] <;> omega

theorem thm_aumento_presupuesto_gad_requiere_mef_dg2 :
    ∀ (lin : Bool), promocionGadPermitidaDG2 lin true false = false := by
  intro lin
  cases lin <;> rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    estatutoJuridicoArt1 true true true true = true ∧
    sedeAutorizadaArt2 true false = true ∧
    sedeAutorizadaArt2 false true = true ∧
    integraPatrimonioArt3 .bienesPropuestaTecnicoAcademica = true ∧
    fuenteFinanciamientoValidaArt4 true false = true ∧
    carreraAutorizadaArt5 .agronegocios false = true ∧
    carreraAutorizadaArt5 .otraAmpliadaConformeLoes false = false ∧
    designacionComisionGestoraArt6 true true = true ∧
    habilitadaFopedeupoArt7 true true true = true ∧
    habilitadaFopedeupoArt7 true true false = false ∧
    normaSupletoriaAplicableDG1 true = true ∧
    promocionGadPermitidaDG2 true false false = true ∧
    promocionGadPermitidaDG2 true true false = false ∧
    promocionGadPermitidaDG2 true true true = true ∧
    representacionComisionGestoraDT1 true = true ∧
    comisionEnPeriodoTransicionDT2 ⟨4⟩ false = true ∧
    comisionEnPeriodoTransicionDT2 ⟨5⟩ false = true ∧
    comisionEnPeriodoTransicionDT2 ⟨6⟩ false = false ∧
    comisionEnPeriodoTransicionDT2 ⟨7⟩ true = true ∧
    comisionEnPeriodoTransicionDT2 ⟨8⟩ true = true ∧
    comisionEnPeriodoTransicionDT2 ⟨9⟩ true = false ∧
    integracionEstamentalDT3 true true = true ∧
    inicioTramiteEstatutoEnPlazoDT4 ⟨89⟩ = true ∧
    inicioTramiteEstatutoEnPlazoDT4 ⟨90⟩ = true ∧
    inicioTramiteEstatutoEnPlazoDT4 ⟨91⟩ = false ∧
    convocatoriaEleccionesEnVentanaDT5 true true ⟨179⟩ = true ∧
    convocatoriaEleccionesEnVentanaDT5 true true ⟨180⟩ = true ∧
    convocatoriaEleccionesEnVentanaDT5 true true ⟨181⟩ = false ∧
    leyVigenteDesdeRO true ⟨2024, 11, 27⟩ ⟨2024, 11, 27⟩ = true ∧
    leyVigenteDesdeRO true ⟨2024, 11, 26⟩ ⟨2024, 11, 27⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionUniversidadPublicaDeSantoDomingoDeLos
