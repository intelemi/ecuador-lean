import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionProvinciaDeSucumbios

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos,
sin evaluación nativa externa) de la **Ley de Creación de la Provincia de Sucumbíos**
(R.O. 127, 13 de febrero de 1989; 13/13 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionProvinciaDeSucumbios

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (13/13 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-de-la-provincia-de-sucumbios"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 13
  , fechaVigenciaDesde := 19890213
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
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico y territorial
-- ============================================================================

inductive CantonTerritorialArt1 where
  | sucumbios
  | gonzaloPizarro
  | lagoAgrio
  | shushufindi
  | putumayo
  | aguarico
  | orellana
  deriving DecidableEq, Repr, BEq

inductive ProvinciaTerritorialArt1 where
  | provinciaSucumbios
  | provinciaNapo
  deriving DecidableEq, Repr, BEq

inductive CiudadSucumbiosArt2 where
  | nuevaLoja
  | otraCiudad
  deriving DecidableEq, Repr, BEq

inductive SectorAnexadoArt3 where
  | entreRiosAguaricoGuepiYLagartococha
  | entreAguaricoQuebradaJuanillasYLinderoOrientalShushufindi
  deriving DecidableEq, Repr, BEq

inductive ParroquiaTraspasadaArt4 where
  | sanRoque
  | panacocha
  deriving DecidableEq, Repr, BEq

inductive LinderoCardinArt5 where
  | norteLimitesInternacionales
  | oesteCarchiImbaburaPichincha
  | surSaladoReventadorCocaEnoJivinoNapoAguarico
  | esteLagartocochaGuepiPutumayo
  deriving DecidableEq, Repr, BEq

inductive ReglaPrevalenciaLimitesArt5 where
  | prevaleceAccidenteGeografico
  | prevaleceCoordenadaGeografica
  deriving DecidableEq, Repr, BEq

inductive TipoAsignacionProvincialArt7 where
  | asignacionGeneralProvincial
  | asignacionEspecialSucumbios
  deriving DecidableEq, Repr, BEq

inductive OrganoCompetenteTransitorioDT5 where
  | dependenciaProvincialSucumbios
  | dependenciaProvincialNapo
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación e integración cantonal de la Provincia de Sucumbíos
def provinciaDeCantonArt1 (c : CantonTerritorialArt1) : ProvinciaTerritorialArt1 :=
  match c with
  | .sucumbios => .provinciaSucumbios
  | .gonzaloPizarro => .provinciaSucumbios
  | .lagoAgrio => .provinciaSucumbios
  | .shushufindi => .provinciaSucumbios
  | .putumayo => .provinciaSucumbios
  | .aguarico => .provinciaNapo
  | .orellana => .provinciaNapo

def integraProvinciaSucumbiosArt1 (c : CantonTerritorialArt1) : Bool :=
  provinciaDeCantonArt1 c == .provinciaSucumbios

-- Art. 2: Capital provincial en la ciudad de Nueva Loja
def esCapitalSucumbiosArt2 (ciudad : CiudadSucumbiosArt2) : Bool :=
  match ciudad with
  | .nuevaLoja => true
  | .otraCiudad => false

-- Art. 3: Anexión de áreas territoriales al Cantón Lago Agrio
def cantonDestinoAnexionArt3 (_sector : SectorAnexadoArt3) (antesCantonAguarico : Bool) : Option CantonTerritorialArt1 :=
  if antesCantonAguarico then some .lagoAgrio else none

-- Art. 4: Traspaso de parroquias San Roque y Pañacocha al Cantón Orellana, Provincia del Napo
def destinoParroquiaTraspasadaArt4
    (_parroquia : ParroquiaTraspasadaArt4) (surYMargenDerechaNapo : Bool) : Option (CantonTerritorialArt1 × ProvinciaTerritorialArt1) :=
  if surYMargenDerechaNapo then some (.orellana, .provinciaNapo) else none

-- Art. 5: Linderación provincial y regla de prevalencia entre coordenadas y accidentes geográficos
def linderosProvinciaSucumbiosArt5 : List LinderoCardinArt5 :=
  [ .norteLimitesInternacionales
  , .oesteCarchiImbaburaPichincha
  , .surSaladoReventadorCocaEnoJivinoNapoAguarico
  , .esteLagartocochaGuepiPutumayo
  ]

def linderoValidoSucumbiosArt5 (l : LinderoCardinArt5) : Bool :=
  linderosProvinciaSucumbiosArt5.contains l

def resolverDivergenciaLimitesArt5
    (existeDivergencia unidadEsCoordenada : Bool) : ReglaPrevalenciaLimitesArt5 :=
  if existeDivergencia && unidadEsCoordenada then .prevaleceCoordenadaGeografica
  else .prevaleceAccidenteGeografico

-- Art. 6: Modificación de los límites de la Provincia del Napo en la parte colindante
def limitesNapoModificadosArt6 (colindaConSucumbios : Bool) : Bool :=
  colindaConSucumbios

-- Art. 7: Percepción de asignaciones generales y especiales
def percibeAsignacionProvincialArt7
    (esProvinciaSucumbios : Bool) (_tipo : TipoAsignacionProvincialArt7) : Bool :=
  esProvinciaSucumbios

-- Disposición Transitoria Primera: Continuidad del presidente y concejales de Lago Agrio en la cabecera provincial
def mantieneFuncionesCabeceraDT1 (esPresidenteOConcejalLagoAgrio legalmenteReemplazado : Bool) : Bool :=
  esPresidenteOConcejalLagoAgrio && !legalmenteReemplazado

-- Disposición Transitoria Segunda: Convocatoria electoral en 90 días y regularización de períodos
def plazoConvocatoriaEleccionesDT2 : Dias := ⟨90⟩

def convocatoriaEleccionesEnPlazoDT2 (diasDesdePromulgacion : Dias) : Bool :=
  decide (diasDesdePromulgacion.valor ≤ plazoConvocatoriaEleccionesDT2.valor)

def concluyePeriodoRegularizadoDT2 (fechaActual fechaConclusionNacional : FechaCalendario) : Bool :=
  fechaLe fechaConclusionNacional fechaActual

-- Disposición Transitoria Tercera: Representación transitoria de diputados de Napo elegidos el 31 de enero de 1988
def fechaEleccionDiputadosNapoDT3 : FechaCalendario := ⟨1988, 1, 31⟩

def diputadosRepresentanAmbasProvinciasDT3
    (fechaEleccion : FechaCalendario) (legalmenteReemplazados : Bool) : Bool :=
  decide (fechaEleccion == fechaEleccionDiputadosNapoDT3) && !legalmenteReemplazados

-- Disposición Transitoria Cuarta: Elección de diputado de Sucumbíos en 1990
def anioEleccionDiputadoDT4 : Nat := 1990

def correspondeEleccionDiputadoDT4 (anio : Nat) (convocadoPorTSE : Bool) : Bool :=
  convocadoPorTSE && decide (anio == anioEleccionDiputadoDT4)

-- Disposición Transitoria Quinta: Jurisdicción y competencia supletoria de dependencias del Napo
def organoCompetenteEnSucumbiosDT5 (dependenciaSucumbiosOrganizada : Bool) : OrganoCompetenteTransitorioDT5 :=
  if dependenciaSucumbiosOrganizada then .dependenciaProvincialSucumbios
  else .dependenciaProvincialNapo

-- Disposición Final Única: Vigencia desde publicación en el Registro Oficial
def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaPublicacionRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacionRO fechaActual

-- ============================================================================
-- 4. Clasificación exhaustiva 13/13
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Crea la Provincia de Sucumbíos integrada por los cantones Sucumbíos, Gonzalo Pizarro, Lago Agrio, Shushufindi y Putumayo."
    , funcionesAsociadas := ["provinciaDeCantonArt1", "integraProvinciaSucumbiosArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Designa a la ciudad de Nueva Loja como capital de la Provincia de Sucumbíos."
    , funcionesAsociadas := ["esCapitalSucumbiosArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Anexa al Cantón Lago Agrio áreas territoriales entre Aguarico, Guepí, Lagartococha, Quebrada Juanillas y lindero Oriental de Shushufindi."
    , funcionesAsociadas := ["cantonDestinoAnexionArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Transfiere las parroquias San Roque y Pañacocha al Cantón Orellana, Provincia del Napo."
    , funcionesAsociadas := ["destinoParroquiaTraspasadaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_mixta
    , resumen := "Fija los límites Norte, Oeste, Sur y Este de Sucumbíos y la prevalencia de accidentes geográficos salvo cuando la unidad de linderación sea la coordenada."
    , funcionesAsociadas := ["linderoValidoSucumbiosArt5", "resolverDivergenciaLimitesArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Modifica los límites de la Provincia del Napo en la parte colindante con Sucumbíos."
    , funcionesAsociadas := ["limitesNapoModificadosArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Reconoce a la nueva provincia las asignaciones generales provinciales y las especiales que le correspondan."
    , funcionesAsociadas := ["percibeAsignacionProvincialArt7"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Mantiene al presidente y concejales del Cantón Lago Agrio en la cabecera provincial hasta su reemplazo legal."
    , funcionesAsociadas := ["mantieneFuncionesCabeceraDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para convocar elecciones de prefecto y consejeros provinciales y regularización de fin de período."
    , funcionesAsociadas := ["convocatoriaEleccionesEnPlazoDT2", "concluyePeriodoRegularizadoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_derrotable
    , resumen := "Diputados del Napo elegidos el 31-01-1988 representan a Napo y Sucumbíos hasta ser legalmente reemplazados."
    , funcionesAsociadas := ["diputadosRepresentanAmbasProvinciasDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Elecciones de diputado en 1990 conforme convocatoria del Tribunal Supremo Electoral."
    , funcionesAsociadas := ["correspondeEleccionDiputadoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_derrotable
    , resumen := "Competencia y jurisdicción supletoria de las dependencias del Napo en Sucumbíos hasta que se organicen las propias."
    , funcionesAsociadas := ["organoCompetenteEnSucumbiosDT5"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_sucumbios_cinco_cantones_art1 :
    ∀ (c : CantonTerritorialArt1),
      integraProvinciaSucumbiosArt1 c = true ↔
      (c = .sucumbios ∨ c = .gonzaloPizarro ∨ c = .lagoAgrio ∨ c = .shushufindi ∨ c = .putumayo) := by
  intro c
  cases c <;> decide

theorem thm_prevalencia_accidente_salvo_coordenada_art5 :
    ∀ (div : Bool),
      resolverDivergenciaLimitesArt5 div false = .prevaleceAccidenteGeografico := by
  intro div
  cases div <;> rfl

theorem thm_convocatoria_fuera_90_dias_dt2 :
    ∀ (d : Nat),
      d > 90 → convocatoriaEleccionesEnPlazoDT2 ⟨d⟩ = false := by
  intro d hd
  unfold convocatoriaEleccionesEnPlazoDT2 plazoConvocatoriaEleccionesDT2
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_reemplazo_cesa_funciones_transitorias_dt1_dt3 :
    ∀ (e : Bool) (f : FechaCalendario),
      mantieneFuncionesCabeceraDT1 e true = false ∧
      diputadosRepresentanAmbasProvinciasDT3 f true = false := by
  intro e f
  constructor
  · cases e <;> rfl
  · simp [diputadosRepresentanAmbasProvinciasDT3]

theorem thm_organo_sucumbios_supletorio_dt5 :
    organoCompetenteEnSucumbiosDT5 false = .dependenciaProvincialNapo ∧
    organoCompetenteEnSucumbiosDT5 true = .dependenciaProvincialSucumbios := by
  constructor <;> rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 1 - 4
    integraProvinciaSucumbiosArt1 .sucumbios = true ∧
    integraProvinciaSucumbiosArt1 .lagoAgrio = true ∧
    integraProvinciaSucumbiosArt1 .aguarico = false ∧
    integraProvinciaSucumbiosArt1 .orellana = false ∧
    esCapitalSucumbiosArt2 .nuevaLoja = true ∧
    esCapitalSucumbiosArt2 .otraCiudad = false ∧
    cantonDestinoAnexionArt3 .entreRiosAguaricoGuepiYLagartococha true = some .lagoAgrio ∧
    cantonDestinoAnexionArt3 .entreAguaricoQuebradaJuanillasYLinderoOrientalShushufindi false = none ∧
    destinoParroquiaTraspasadaArt4 .sanRoque true = some (.orellana, .provinciaNapo) ∧
    destinoParroquiaTraspasadaArt4 .panacocha false = none ∧
    -- Art. 5 - 7
    linderoValidoSucumbiosArt5 .norteLimitesInternacionales = true ∧
    linderoValidoSucumbiosArt5 .esteLagartocochaGuepiPutumayo = true ∧
    resolverDivergenciaLimitesArt5 true false = .prevaleceAccidenteGeografico ∧
    resolverDivergenciaLimitesArt5 true true = .prevaleceCoordenadaGeografica ∧
    limitesNapoModificadosArt6 true = true ∧
    percibeAsignacionProvincialArt7 true .asignacionGeneralProvincial = true ∧
    percibeAsignacionProvincialArt7 true .asignacionEspecialSucumbios = true ∧
    percibeAsignacionProvincialArt7 false .asignacionGeneralProvincial = false ∧
    -- Disposiciones Transitorias y Final (fronteras 89/90/91 y 1989/1990/1991)
    mantieneFuncionesCabeceraDT1 true false = true ∧
    mantieneFuncionesCabeceraDT1 true true = false ∧
    convocatoriaEleccionesEnPlazoDT2 ⟨89⟩ = true ∧
    convocatoriaEleccionesEnPlazoDT2 ⟨90⟩ = true ∧
    convocatoriaEleccionesEnPlazoDT2 ⟨91⟩ = false ∧
    concluyePeriodoRegularizadoDT2 ⟨1992, 8, 10⟩ ⟨1992, 8, 10⟩ = true ∧
    diputadosRepresentanAmbasProvinciasDT3 ⟨1988, 1, 31⟩ false = true ∧
    diputadosRepresentanAmbasProvinciasDT3 ⟨1988, 1, 30⟩ false = false ∧
    correspondeEleccionDiputadoDT4 1989 true = false ∧
    correspondeEleccionDiputadoDT4 1990 true = true ∧
    correspondeEleccionDiputadoDT4 1991 true = false ∧
    organoCompetenteEnSucumbiosDT5 false = .dependenciaProvincialNapo ∧
    organoCompetenteEnSucumbiosDT5 true = .dependenciaProvincialSucumbios ∧
    leyVigenteDesdeRO true ⟨1989, 2, 13⟩ ⟨1989, 2, 13⟩ = true ∧
    leyVigenteDesdeRO true ⟨1989, 2, 12⟩ ⟨1989, 2, 13⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionProvinciaDeSucumbios
