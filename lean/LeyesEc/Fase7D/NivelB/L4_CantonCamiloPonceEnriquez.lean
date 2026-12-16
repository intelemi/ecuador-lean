import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonCamiloPonceEnriquez

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Camilo Ponce Enríquez**
(R.O. S. 544, 28 de marzo de 2002; 7/7 unidades).

- `slug`: `ley-de-creacion-del-canton-camilo-ponce-enriquez`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
- Contenido formalizado:
  - Art. 1: Creación del cantón Camilo Ponce Enríquez en la provincia del Azuay con cabecera cantonal en la parroquia Camilo Ponce Enríquez.
  - Art. 2: Jurisdicción político-administrativa integrada por la cabecera cantonal y las parroquias que se crearen.
  - Art. 3: Límites territoriales cardinales basados en el informe del CELIR y adopción automática de eventuales modificaciones convenidas entre Guayas y Azuay con participación del CELIR.
  - Art. 4: Preservación de reclamos pendientes y derechos territoriales de cantones de Azuay, Guayas, Cañar y El Oro.
  - Art. 5: Percepción de asignaciones y retenciones permanentes y especiales propias de administraciones locales con régimen autónomo.
  - Disposición Transitoria Única: Atención provisional por autoridades de la provincia del Azuay hasta la convocatoria y elección de dignidades por el Tribunal Supremo Electoral.
  - Disposición Final Única: Vigencia desde su publicación en el Registro Oficial (28 de marzo de 2002).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonCamiloPonceEnriquez

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-camilo-ponce-enriquez"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 20020328
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ProvinciaCreacionArt1 where
  | azuay
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaJurisdiccionArt2 where
  | camiloPonceEnriquezCabecera
  | nuevaParroquiaCreadaEnCanton
  | parroquiaAjena
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive FuenteDemarcacionArt3 where
  | informeCELIRInicial
  | nuevaDemarcacionGuayasAzuayCELIR
  deriving DecidableEq, Repr, BEq

inductive ProvinciaReclamoArt4 where
  | azuay
  | guayas
  | canar
  | elOro
  | otraProvincia
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

def fechaPublicacionRODFU : Nat := 20020328

/-- Art. 1: creación del cantón en Azuay con cabecera en Camilo Ponce Enríquez. -/
def esCreacionCantonalValidaArt1
    (provincia : ProvinciaCreacionArt1) (cabeceraEsCamiloPonceEnriquez : Bool) : Bool :=
  match provincia with
  | .azuay => cabeceraEsCamiloPonceEnriquez
  | .otraProvincia => false

/-- Art. 2: pertenencia a la jurisdicción político-administrativa del cantón. -/
def perteneceJurisdiccionCantonalArt2 (p : ParroquiaJurisdiccionArt2) : Bool :=
  match p with
  | .camiloPonceEnriquezCabecera => true
  | .nuevaParroquiaCreadaEnCanton => true
  | .parroquiaAjena => false

/-- Art. 3: determinación de la demarcación territorial aplicable según participación del CELIR. -/
def demarcacionVigenteArt3
    (_punto : PuntoCardinalArt3) (modificacionGuayasAzuayConCELIR : Bool) : FuenteDemarcacionArt3 :=
  if modificacionGuayasAzuayConCELIR then .nuevaDemarcacionGuayasAzuayCELIR
  else .informeCELIRInicial

/-- Art. 4: preservación de reclamos pendientes y derechos territoriales de Azuay, Guayas, Cañar y El Oro. -/
def reclamoTerritorialPreservadoArt4
    (provinciaCantonReclamante : ProvinciaReclamoArt4) (enInstanciaCompetente : Bool) : Bool :=
  match provinciaCantonReclamante with
  | .azuay | .guayas | .canar | .elOro => enInstanciaCompetente
  | .otraProvincia => false

/-- Art. 5: derecho a percibir asignaciones y retenciones permanentes y especiales de régimen autónomo. -/
def procedeAsignacionAutonomaArt5
    (esCantonAutonomo : Bool) (esAsignacionPermanenteOEspecialLegal : Bool) : Bool :=
  esCantonAutonomo && esAsignacionPermanenteOEspecialLegal

/-- Disposición Transitoria Única: competencia provisional de autoridades del Azuay antes de elecciones TSE. -/
def autoridadAtencionProvisionalDTU (_autoridadesElectasPosesionadas : Bool) : ProvinciaCreacionArt1 :=
  .azuay

def atiendeProvinciaAzuayProvisionalDTU
    (eleccionesRealizadas : Bool) (esAutoridadAzuay : Bool) : Bool :=
  (!eleccionesRealizadas) && esAutoridadAzuay

/-- Disposición Final Única: vigencia desde publicación en el Registro Oficial (2002-03-28). -/
def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (fechaConsulta : Nat) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Camilo Ponce Enríquez en la provincia del Azuay con cabecera cantonal en la parroquia Camilo Ponce Enríquez."
    , funcionesAsociadas := ["esCreacionCantonalValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa comprensiva de la cabecera cantonal y las parroquias que se crearen."
    , funcionesAsociadas := ["perteneceJurisdiccionCantonalArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Límites territoriales cardinales según informe del CELIR y adopción de modificaciones convenidas entre Guayas y Azuay con participación del CELIR."
    , funcionesAsociadas := ["demarcacionVigenteArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_derrotable
    , resumen := "No afectación de reclamos pendientes ni derechos territoriales de cantones de Azuay, Guayas, Cañar y El Oro, resolubles en instancias correspondientes."
    , funcionesAsociadas := ["reclamoTerritorialPreservadoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Percepción de asignaciones y retenciones permanentes y especiales correspondientes a administraciones locales con régimen autónomo."
    , funcionesAsociadas := ["procedeAsignacionAutonomaArt5"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Atención de necesidades del cantón por autoridades de la provincia del Azuay hasta que el TSE convoque y se elijan dignidades."
    , funcionesAsociadas := ["autoridadAtencionProvisionalDTU", "atiendeProvinciaAzuayProvisionalDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de la publicación de la ley en el Registro Oficial (28 de marzo de 2002)."
    , funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_creacion_solo_en_azuay_art1 :
    ∀ (cabecera : Bool),
      esCreacionCantonalValidaArt1 .otraProvincia cabecera = false := by
  intro cabecera
  rfl

theorem thm_modificacion_celir_prevalece_art3 :
    ∀ (p : PuntoCardinalArt3),
      demarcacionVigenteArt3 p true = .nuevaDemarcacionGuayasAzuayCELIR := by
  intro p
  rfl

theorem thm_reclamo_preservado_en_instancia_art4 :
    ∀ (prov : ProvinciaReclamoArt4),
      prov ≠ .otraProvincia →
      reclamoTerritorialPreservadoArt4 prov true = true := by
  intro prov h
  cases prov with
  | azuay | guayas | canar | elOro => rfl
  | otraProvincia => exact False.elim (h rfl)

theorem thm_vigencia_requiere_publicacion_y_fecha_dfu :
    ∀ (f : Nat),
      f < fechaPublicacionRODFU →
      leyVigenteDesdeRODFU true f = false := by
  intro f hf
  unfold leyVigenteDesdeRODFU
  have hnot : ¬ (fechaPublicacionRODFU ≤ f) := by omega
  simp [hnot]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) y casos por unidad
-- ============================================================================

example :
    esCreacionCantonalValidaArt1 .azuay true = true ∧
    esCreacionCantonalValidaArt1 .azuay false = false ∧
    perteneceJurisdiccionCantonalArt2 .camiloPonceEnriquezCabecera = true ∧
    perteneceJurisdiccionCantonalArt2 .nuevaParroquiaCreadaEnCanton = true ∧
    perteneceJurisdiccionCantonalArt2 .parroquiaAjena = false ∧
    demarcacionVigenteArt3 .norte false = .informeCELIRInicial ∧
    demarcacionVigenteArt3 .oeste true = .nuevaDemarcacionGuayasAzuayCELIR ∧
    reclamoTerritorialPreservadoArt4 .guayas true = true ∧
    reclamoTerritorialPreservadoArt4 .otraProvincia true = false ∧
    procedeAsignacionAutonomaArt5 true true = true ∧
    procedeAsignacionAutonomaArt5 true false = false ∧
    autoridadAtencionProvisionalDTU false = .azuay ∧
    atiendeProvinciaAzuayProvisionalDTU false true = true ∧
    atiendeProvinciaAzuayProvisionalDTU true true = false ∧
    leyVigenteDesdeRODFU true 20020327 = false ∧
    leyVigenteDesdeRODFU true 20020328 = true ∧
    leyVigenteDesdeRODFU true 20020329 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonCamiloPonceEnriquez
