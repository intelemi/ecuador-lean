import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonValencia

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Valencia**
(R.O. S. 852, 29 de diciembre de 1995; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonValencia

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-valencia"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19951229
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ProvinciaArt1 where
  | losRios
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive AmbitoTerritorialArt2 where
  | parroquiaValencia
  | nuevaParroquiaCreadaPorMunicipalidad
  | otroTerritorio
  deriving DecidableEq, Repr, BEq

inductive SectorCardinalArt3 where
  | norte
  | sur
  | este
  | oeste
  deriving DecidableEq, Repr, BEq

inductive EnteServiciosDT2 where
  | autoridadesQuevedoYLosRios
  | autoridadesValencia
  deriving DecidableEq, Repr, BEq

inductive FuenteNormativaDFU where
  | leyCantonValencia
  | normaOpuesta
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

def cabeceraCantonalArt1 : String := "Valencia"

def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabecera : String) : Bool :=
  prov == .losRios && cabecera == cabeceraCantonalArt1

def ejerceAutoridadTerritorialArt2 (ambito : AmbitoTerritorialArt2) (acuerdoMunicipal : Bool) : Bool :=
  match ambito with
  | .parroquiaValencia => true
  | .nuevaParroquiaCreadaPorMunicipalidad => acuerdoMunicipal
  | .otroTerritorio => false

def delimitacionCantonalRespetaLaManaArt3 (sector : SectorCardinalArt3) (afectaLimitesLaMana1986 : Bool) : Bool :=
  match sector with
  | .norte | .sur | .este | .oeste => !afectaLimitesLaMana1986

def fechaEleccionesDT1 : Nat := 19950519

def convocatoriaEleccionesValidaDT1 (esTSE : Bool) (fechaConvocada : Nat) : Bool :=
  esTSE && fechaConvocada == fechaEleccionesDT1

def gestorServiciosTransitorioDT2 (autoridadesEnFunciones : Bool) : EnteServiciosDT2 :=
  if autoridadesEnFunciones then .autoridadesValencia else .autoridadesQuevedoYLosRios

def fechaPublicacionRODFU : Nat := 19951229

def prevalenciaYVigenciaDFU (fechaConsulta : Nat) (fuente : FuenteNormativaDFU) : Bool :=
  decide (fechaPublicacionRODFU ≤ fechaConsulta) && fuente == .leyCantonValencia

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Crea el cantón Valencia en la provincia de Los Ríos con cabecera cantonal en la parroquia Valencia."
    , funcionesAsociadas := ["cabeceraCantonalArt1", "creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ejerce autoridad político-administrativa en el ámbito de la parroquia Valencia y faculta a la Municipalidad para crear nuevas parroquias."
    , funcionesAsociadas := ["ejerceAutoridadTerritorialArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Fija los límites cardinales del cantón Valencia sin afectar los límites del cantón La Maná publicados en R.O. 438 de 19-05-1986."
    , funcionesAsociadas := ["delimitacionCantonalRespetaLaManaArt3"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Dispone que el Tribunal Supremo Electoral convoque a elecciones de Presidente de Concejo y concejales para el 19 de mayo de 1995."
    , funcionesAsociadas := ["fechaEleccionesDT1", "convocatoriaEleccionesValidaDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_derrotable
    , resumen := "Asigna la atención de servicios básicos y administrativos a las autoridades de Quevedo y Los Ríos hasta que las nuevas autoridades entren en funciones."
    , funcionesAsociadas := ["gestorServiciosTransitorioDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Establece la prevalencia de la Ley sobre las que se le opongan y su vigencia desde la publicación en el Registro Oficial (29-12-1995)."
    , funcionesAsociadas := ["fechaPublicacionRODFU", "prevalenciaYVigenciaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_limites_no_afectan_la_mana_art3 :
    ∀ (s : SectorCardinalArt3), delimitacionCantonalRespetaLaManaArt3 s true = false := by
  intro s
  unfold delimitacionCantonalRespetaLaManaArt3
  cases s <;> rfl

theorem thm_servicios_quevedo_hasta_funciones_dt2 :
    gestorServiciosTransitorioDT2 false = .autoridadesQuevedoYLosRios ∧
    gestorServiciosTransitorioDT2 true = .autoridadesValencia := by
  exact ⟨rfl, rfl⟩

theorem thm_vigencia_desde_publicacion_dfu :
    ∀ (f : Nat) (s : FuenteNormativaDFU),
      f < fechaPublicacionRODFU → prevalenciaYVigenciaDFU f s = false := by
  intro f s hf
  unfold prevalenciaYVigenciaDFU
  simp [Nat.not_le_of_gt hf]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    creacionCantonValidaArt1 .losRios "Valencia" = true ∧
    ejerceAutoridadTerritorialArt2 .parroquiaValencia false = true ∧
    ejerceAutoridadTerritorialArt2 .nuevaParroquiaCreadaPorMunicipalidad true = true ∧
    ejerceAutoridadTerritorialArt2 .nuevaParroquiaCreadaPorMunicipalidad false = false ∧
    delimitacionCantonalRespetaLaManaArt3 .norte false = true ∧
    -- DT1 fronteras exactas: 19950518 / 19950519 / 19950520
    convocatoriaEleccionesValidaDT1 true 19950518 = false ∧
    convocatoriaEleccionesValidaDT1 true 19950519 = true ∧
    convocatoriaEleccionesValidaDT1 true 19950520 = false ∧
    gestorServiciosTransitorioDT2 false = .autoridadesQuevedoYLosRios ∧
    -- DFU fronteras exactas: 19951228 / 19951229 / 19951230
    prevalenciaYVigenciaDFU 19951228 .leyCantonValencia = false ∧
    prevalenciaYVigenciaDFU 19951229 .leyCantonValencia = true ∧
    prevalenciaYVigenciaDFU 19951230 .leyCantonValencia = true ∧
    prevalenciaYVigenciaDFU 19951229 .normaOpuesta = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonValencia
