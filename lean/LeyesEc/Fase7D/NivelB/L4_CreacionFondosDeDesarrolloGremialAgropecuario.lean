import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionFondosDeDesarrolloGremialAgropecuario

Formalización pura en Lean 4.36.0 (sin Mathlib, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación de Fondos de Desarrollo Gremial Agropecuario**
(R.O. Suplemento 315, 16-04-2004; 11/11 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 2: contribución obligatoria fijada en rango de `0.5%` (`50` bps) a `5%` (`500` bps) del precio
    de venta del producto primario agrícola o pecuario.
  - Art. 3: resolución de Asamblea General requiere voto favorable de al menos `2/3` de los asistentes.
  - Art. 5: sanción penal de `1` año de prisión por omisión/falsedad/no entrega de retenciones.
  - Art. 9: representatividad mínima exigida del `5%` (`500` bps) del área nacional de cultivo y
    obligación de aportar solamente a una Federación o Asociación.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionFondosDeDesarrolloGremialAgropecuario

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (11/11 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-de-fondos-de-desarrollo-gremial-agropecuario"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 11
  , fechaVigenciaDesde := 20040416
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
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive OrganismoGremialArt1 where
  | asociacionProductores
  | federacionSinAsociacionNacional
  | federacionConAsociacionNacionalPrevia
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def organismoAprobadoArt1 (o : OrganismoGremialArt1) (asambleaLegalmenteIntegrada : Bool) : Bool :=
  asambleaLegalmenteIntegrada &&
  (match o with
   | .asociacionProductores => true
   | .federacionSinAsociacionNacional => true
   | .federacionConAsociacionNacionalPrevia => false)

def tasaContribucionMinBpsArt2 : PuntosBase := ⟨50⟩
def tasaContribucionMaxBpsArt2 : PuntosBase := ⟨500⟩

def contribucionEnRangoLegalArt2 (afiliadoVoluntariamente : Bool) (tasaBps : PuntosBase) : Bool :=
  afiliadoVoluntariamente &&
  decide (tasaContribucionMinBpsArt2.valor ≤ tasaBps.valor &&
          tasaBps.valor ≤ tasaContribucionMaxBpsArt2.valor)

def numeradorQuorumArt3 : Nat := 2
def denominadorQuorumArt3 : Nat := 3

def asambleaApruebaContribucionArt3 (convocadaEspecialmente : Bool)
    (votosAFavor totalAsistentes : Nat) : Bool :=
  convocadaEspecialmente && totalAsistentes > 0 &&
  decide (denominadorQuorumArt3 * votosAFavor ≥ numeradorQuorumArt3 * totalAsistentes)

def destinoFondoValidoArt4 (mercadeoOTecnologiaOCreditoOCompensacion : Bool) : Bool :=
  mercadeoOTecnologiaOCreditoOCompensacion

def penaPrisionAniosRetencionArt5 : Anios := ⟨1⟩

def sancionaIncumplimientoRetencionArt5 (omisionFalsedadONoEntrega : Bool) : Anios :=
  if omisionFalsedadONoEntrega then penaPrisionAniosRetencionArt5 else ⟨0⟩

def retencionExportacionBCERequeridaArt6 (esProductoPrimario generaEntregaDivisas : Bool) : Bool :=
  esProductoPrimario && generaEntregaDivisas

def ejecutivoEstableceSistemaSubsidiarioArt7 (peticionGremial noAplicaArts5y6 : Bool) : Bool :=
  peticionGremial && noAplicaArts5y6

def apoyoEstatalPorConvenioArt8 (existeConvenioSuscrito : Bool) : Bool :=
  existeConvenioSuscrito

def representatividadMinimaBpsArt9 : PuntosBase := ⟨500⟩
def maxEntidadesAportePorProductorArt9 : Nat := 1

def administracionYAporteUnicoValidoArt9 (areaRepresentadaBps : PuntosBase)
    (entidadesALasQueAporta : Nat) : Bool :=
  decide (areaRepresentadaBps.valor ≥ representatividadMinimaBpsArt9.valor) &&
  decide (entidadesALasQueAporta == maxEntidadesAportePorProductorArt9)

def contribucionEsObligatoriaArt10 (acuerdoPublicadoEnRO : Bool) : Bool :=
  acuerdoPublicadoEnRO

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaPublicacion : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacion.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 11/11
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Definición de gremio, asociación, federación (solo a falta de asociación nacional) y asamblea general."
    , funcionesAsociadas := ["organismoAprobadoArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Creación de los fondos con contribución entre 0.5 % (50 bps) y 5 % (500 bps) del precio de venta del producto primario."
    , funcionesAsociadas := ["contribucionEnRangoLegalArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Aprobación en Asamblea General especialmente convocada con mayoría calificada de al menos dos terceras partes."
    , funcionesAsociadas := ["asambleaApruebaContribucionArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Administración gremial de los fondos para mercadeo, mejoramiento tecnológico, crédito y fondos de compensación."
    , funcionesAsociadas := ["destinoFondoValidoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Retención y declaración mensual por mayoristas o procesadores y pena de 1 año de prisión por incumplimiento o falsedad."
    , funcionesAsociadas := ["sancionaIncumplimientoRetencionArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Retención, declaración mensual y entrega por el Banco Central en exportaciones que generen divisas."
    , funcionesAsociadas := ["retencionExportacionBCERequeridaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Facultad del Ejecutivo para definir sistemas alternativos de recaudación a petición gremial."
    , funcionesAsociadas := ["ejecutivoEstableceSistemaSubsidiarioArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Intervención estatal o seccional de apoyo mediante convenio con las federaciones o asociaciones."
    , funcionesAsociadas := ["apoyoEstatalPorConvenioArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Personería indelegable ante MAG, umbral mínimo de 5 % del área nacional de cultivo y aporte único a una entidad."
    , funcionesAsociadas := ["administracionYAporteUnicoValidoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Condición suspensiva de obligatoriedad hasta la publicación del acuerdo ministerial en el Registro Oficial."
    , funcionesAsociadas := ["contribucionEsObligatoriaArt10"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia desde la publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_tasa_fuera_rango_invalida_art2 :
    ∀ (bps : PuntosBase),
      (bps.valor < 50 ∨ bps.valor > 500) →
      contribucionEnRangoLegalArt2 true bps = false := by
  intro bps h
  unfold contribucionEnRangoLegalArt2 tasaContribucionMinBpsArt2 tasaContribucionMaxBpsArt2
  rcases h with h1 | h2
  · have : ¬ (50 ≤ bps.valor) := by omega
    simp [this]
  · have : ¬ (bps.valor ≤ 500) := by omega
    simp [this]

theorem thm_sin_publicacion_ro_no_obligatoria_art10 :
    contribucionEsObligatoriaArt10 false = false := by
  rfl

theorem thm_doble_aporte_prohibido_art9 :
    ∀ (area : PuntosBase) (n : Nat),
      n ≠ 1 → administracionYAporteUnicoValidoArt9 area n = false := by
  intro area n hn
  unfold administracionYAporteUnicoValidoArt9 maxEntidadesAportePorProductorArt9
  simp [hn]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    organismoAprobadoArt1 .federacionSinAsociacionNacional true = true ∧
    organismoAprobadoArt1 .federacionConAsociacionNacionalPrevia true = false ∧
    -- Art. 2: 0.5% (49/50/51 bps) .. 5% (499/500/501 bps)
    contribucionEnRangoLegalArt2 true ⟨49⟩ = false ∧
    contribucionEnRangoLegalArt2 true ⟨50⟩ = true ∧
    contribucionEnRangoLegalArt2 true ⟨51⟩ = true ∧
    contribucionEnRangoLegalArt2 true ⟨499⟩ = true ∧
    contribucionEnRangoLegalArt2 true ⟨500⟩ = true ∧
    contribucionEnRangoLegalArt2 true ⟨501⟩ = false ∧
    -- Art. 3: quórum 2/3 sobre 3 asistentes (1/2/3 votos) y sobre 6 (3/4/5)
    asambleaApruebaContribucionArt3 true 1 3 = false ∧
    asambleaApruebaContribucionArt3 true 2 3 = true ∧
    asambleaApruebaContribucionArt3 true 3 3 = true ∧
    asambleaApruebaContribucionArt3 true 3 6 = false ∧
    asambleaApruebaContribucionArt3 true 4 6 = true ∧
    -- Art. 4 - 8: pena 1 año
    destinoFondoValidoArt4 true = true ∧
    sancionaIncumplimientoRetencionArt5 true = ⟨1⟩ ∧
    sancionaIncumplimientoRetencionArt5 false = ⟨0⟩ ∧
    retencionExportacionBCERequeridaArt6 true true = true ∧
    ejecutivoEstableceSistemaSubsidiarioArt7 true true = true ∧
    apoyoEstatalPorConvenioArt8 true = true ∧
    -- Art. 9: 5% área (499/500/501 bps) y 1 entidad (0/1/2)
    administracionYAporteUnicoValidoArt9 ⟨499⟩ 1 = false ∧
    administracionYAporteUnicoValidoArt9 ⟨500⟩ 1 = true ∧
    administracionYAporteUnicoValidoArt9 ⟨501⟩ 1 = true ∧
    administracionYAporteUnicoValidoArt9 ⟨500⟩ 0 = false ∧
    administracionYAporteUnicoValidoArt9 ⟨500⟩ 2 = false ∧
    -- Art. 10 y DFU
    contribucionEsObligatoriaArt10 true = true ∧
    leyVigenteDesdeRO true ⟨10⟩ ⟨10⟩ = true ∧
    leyVigenteDesdeRO true ⟨9⟩ ⟨10⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionFondosDeDesarrolloGremialAgropecuario
