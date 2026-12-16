import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionUniversidadInterculturalDeLasNacionalid

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa)
de la **Ley de Creación de la Universidad Intercultural de las Nacionalidades y Pueblos Indígenas,
Amawtay Wasi**
(R.O. No. 393, 5 de agosto de 2004; última reforma 23-08-2021; 15/15 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - `art-6` y `disposicion-transitoria-segunda` figuran con `estado = "derogado"` en el corpus oficial
    y se clasifican como `.no_operativa` con `funcionesAsociadas := []`.
  - Disposición Transitoria Primera y Disposición Transitoria Única 2021 fijan plazo de la
    Comisión Gestora hasta el `2023-12-31`.
  - Disposición Transitoria Tercera prohíbe ofertar postgrados durante los primeros `5` años.
  - Disposición Transitoria Cuarta fija `90` días para transferencia gratuita de bienes patrimoniales.
  - Disposiciones Transitorias Quinta y Sexta fijan plazos de `180` días; la Séptima fija un máximo
    de `3` años de financiamiento con PGE antes del tránsito a FOPEDEUPO.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionUniversidadInterculturalDeLasNacionalid

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (15/15 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-de-la-universidad-intercultural-de-las-nacionalid"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 15
  , fechaVigenciaDesde := 20040805
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "art-6"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima"
  , "disposicion-transitoria-unica-2021"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive FuentePatrimonioArt5 where
  | bienesPatrocinadoresEscrituraPublica
  | recursosLoesInversionAutogestion
  | legadosYDonaciones
  | conveniosEstadoCooperacionPrivado
  deriving DecidableEq, Repr, BEq

inductive FuenteFinanciamientoTransitorioDT7 where
  | presupuestoGeneralEstado
  | fopedeupo
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def caracterInstitucionalArt1 (publica comunitaria autonoma : Bool) : Bool :=
  publica && comunitaria && autonoma

def promotorDesignadoArt2 (esFuncionEjecutivaViaSenescyt : Bool) : Bool :=
  esFuncionEjecutivaViaSenescyt

def sedeAutorizadaArt3 (enQuitoPichincha aprobadaPorCESFueraPichincha : Bool) : Bool :=
  enQuitoPichincha || aprobadaPorCESFueraPichincha

def centroSaberAutorizadoArt4 (definidoEnEstatuto : Bool) : Bool :=
  definidoEnEstatuto

def integraPatrimonioArt5 (f : FuentePatrimonioArt5) : Bool :=
  match f with
  | .bienesPatrocinadoresEscrituraPublica => true
  | .recursosLoesInversionAutogestion => true
  | .legadosYDonaciones => true
  | .conveniosEstadoCooperacionPrivado => true

def fechaLimiteComisionGestoraDT1 : FechaCalendario := ⟨2023, 12, 31⟩

def comisionGestoraVigenteDT1
    (designadaPorSenescytIncluyeConaie : Bool) (fechaActual : FechaCalendario) : Bool :=
  designadaPorSenescytIncluyeConaie && fechaLe fechaActual fechaLimiteComisionGestoraDT1

def aniosRestriccionPostgradoDT3 : Anios := ⟨5⟩

def puedeOfertarPostgradoDT3 (aniosDesdeCreacion : Anios) : Bool :=
  decide (aniosDesdeCreacion.valor ≥ aniosRestriccionPostgradoDT3.valor)

def plazoTransferenciaBienesDT4 : Dias := ⟨90⟩

def estadoObligadoFinanciarDT4 (diasDesdeVigencia : Dias) (bienesTransferidosGratuitamente : Bool) : Bool :=
  bienesTransferidosGratuitamente && decide (diasDesdeVigencia.valor ≤ plazoTransferenciaBienesDT4.valor)

def plazoAprobacionOrganosDT5 : Dias := ⟨180⟩

def aprobacionOrganosEnPlazoDT5 (diasDesdePresentacionExpedientes : Dias) : Bool :=
  decide (diasDesdePresentacionExpedientes.valor ≤ plazoAprobacionOrganosDT5.valor)

def plazoCriteriosInterculturalidadDT6 : Dias := ⟨180⟩

def criteriosInterculturalidadEnPlazoDT6 (diasDesdeReforma : Dias) : Bool :=
  decide (diasDesdeReforma.valor ≤ plazoCriteriosInterculturalidadDT6.valor)

def aniosMaxFinanciamientoPGEDT7 : Anios := ⟨3⟩

def fuenteFinanciamientoTransitorioDT7
    (institucionalizada : Bool) (aniosTranscurridos : Anios) : FuenteFinanciamientoTransitorioDT7 :=
  if !institucionalizada && aniosTranscurridos.valor < aniosMaxFinanciamientoPGEDT7.valor then
    .presupuestoGeneralEstado
  else
    .fopedeupo

def intervencionQuedaSinEfectoDTUnica2021
    (estabaIntervenidaALaReforma : Bool) (fechaActual : FechaCalendario) : Bool :=
  estabaIntervenidaALaReforma && fechaLe fechaActual fechaLimiteComisionGestoraDT1

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaRO fechaActual

-- ============================================================================
-- 4. Clasificación exhaustiva 15/15
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación de Amawtay Wasi como institución pública comunitaria con autonomía."
    , funcionesAsociadas := ["caracterInstitucionalArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Designación de la Función Ejecutiva (SENESCYT) como promotora de la universidad."
    , funcionesAsociadas := ["promotorDesignadoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Domicilio principal en Quito (Pichincha) y creación de sedes fuera de la provincia previa aprobación del CES."
    , funcionesAsociadas := ["sedeAutorizadaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Organización mediante centros del saber definidos en el Estatuto universitario."
    , funcionesAsociadas := ["centroSaberAutorizadoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Fuentes constitutivas del patrimonio y financiamiento de la universidad."
    , funcionesAsociadas := ["integraPatrimonioArt5"] }
  , { unidadId := "art-6"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Conformación (Promotor + CONAIE), representación jurídica y plazo de la Comisión Gestora hasta el 31-12-2023."
    , funcionesAsociadas := ["comisionGestoraVigenteDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .no_operativa
    , resumen := "Disposición transitoria derogada sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Restricción de oferta de cursos de postgrado durante cinco años."
    , funcionesAsociadas := ["puedeOfertarPostgradoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Transferencia gratuita de bienes en 90 días para habilitar el financiamiento estatal."
    , funcionesAsociadas := ["estadoObligadoFinanciarDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 180 días para que órganos rectores aprueben estatutos, carreras y evaluación."
    , funcionesAsociadas := ["aprobacionOrganosEnPlazoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 180 días para que CES y CACES incorporen criterios de interculturalidad."
    , funcionesAsociadas := ["criteriosInterculturalidadEnPlazoDT6"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_determinista
    , resumen := "Financiamiento transitorio con PGE hasta institucionalización y máximo 3 años, luego FOPEDEUPO."
    , funcionesAsociadas := ["fuenteFinanciamientoTransitorioDT7"] }
  , { unidadId := "disposicion-transitoria-unica-2021"
    , categoria := .regla_determinista
    , resumen := "Cese automático de intervención y continuidad de la Comisión Gestora hasta el 31-12-2023."
    , funcionesAsociadas := ["intervencionQuedaSinEfectoDTUnica2021"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia desde la publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_postgrado_prohibido_primeros_5_anios_dt3 :
    ∀ (a : Anios), a.valor < 5 → puedeOfertarPostgradoDT3 a = false := by
  intro a ha
  unfold puedeOfertarPostgradoDT3 aniosRestriccionPostgradoDT3
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_transito_fopedeupo_tras_3_anios_dt7 :
    ∀ (inst : Bool) (a : Anios),
      a.valor ≥ 3 → fuenteFinanciamientoTransitorioDT7 inst a = .fopedeupo := by
  intro inst a ha
  unfold fuenteFinanciamientoTransitorioDT7 aniosMaxFinanciamientoPGEDT7
  dsimp only
  have hFalse : decide (a.valor < 3) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hFalse]

theorem thm_aprobacion_mayor_180_dias_fuera_plazo_dt5 :
    ∀ (d : Dias), d.valor > 180 → aprobacionOrganosEnPlazoDT5 d = false := by
  intro d hd
  unfold aprobacionOrganosEnPlazoDT5 plazoAprobacionOrganosDT5
  simp only [decide_eq_false_iff_not]
  omega

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    caracterInstitucionalArt1 true true true = true ∧
    promotorDesignadoArt2 true = true ∧
    sedeAutorizadaArt3 true false = true ∧
    sedeAutorizadaArt3 false true = true ∧
    centroSaberAutorizadoArt4 true = true ∧
    integraPatrimonioArt5 .recursosLoesInversionAutogestion = true ∧
    comisionGestoraVigenteDT1 true ⟨2023, 12, 31⟩ = true ∧
    comisionGestoraVigenteDT1 true ⟨2024, 1, 1⟩ = false ∧
    puedeOfertarPostgradoDT3 ⟨4⟩ = false ∧
    puedeOfertarPostgradoDT3 ⟨5⟩ = true ∧
    puedeOfertarPostgradoDT3 ⟨6⟩ = true ∧
    estadoObligadoFinanciarDT4 ⟨89⟩ true = true ∧
    estadoObligadoFinanciarDT4 ⟨90⟩ true = true ∧
    estadoObligadoFinanciarDT4 ⟨91⟩ true = false ∧
    aprobacionOrganosEnPlazoDT5 ⟨179⟩ = true ∧
    aprobacionOrganosEnPlazoDT5 ⟨180⟩ = true ∧
    aprobacionOrganosEnPlazoDT5 ⟨181⟩ = false ∧
    criteriosInterculturalidadEnPlazoDT6 ⟨179⟩ = true ∧
    criteriosInterculturalidadEnPlazoDT6 ⟨180⟩ = true ∧
    criteriosInterculturalidadEnPlazoDT6 ⟨181⟩ = false ∧
    fuenteFinanciamientoTransitorioDT7 false ⟨2⟩ = .presupuestoGeneralEstado ∧
    fuenteFinanciamientoTransitorioDT7 false ⟨3⟩ = .fopedeupo ∧
    fuenteFinanciamientoTransitorioDT7 false ⟨4⟩ = .fopedeupo ∧
    fuenteFinanciamientoTransitorioDT7 true ⟨1⟩ = .fopedeupo ∧
    intervencionQuedaSinEfectoDTUnica2021 true ⟨2023, 12, 31⟩ = true ∧
    leyVigenteDesdeRO true ⟨2004, 8, 5⟩ ⟨2004, 8, 5⟩ = true ∧
    leyVigenteDesdeRO true ⟨2004, 8, 4⟩ ⟨2004, 8, 5⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionUniversidadInterculturalDeLasNacionalid
