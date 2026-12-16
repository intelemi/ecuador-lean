import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonSevillaDonBoscoEnLaProvincia

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos)
de la **Ley para la Creación del Cantón Sevilla Don Bosco en la Provincia de Morona Santiago**
(R.O. 676, Quinto Suplemento, 05-11-2024; 17/17 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 3 y Art. 4 regulan los linderos cardinales (Norte, Oeste, Sur y Este) y la regla de
    prevalencia de las unidades de linderación sobre las coordenadas geográficas, salvo que
    la propia unidad de linderación sea la coordenada.
  - Disposiciones Transitorias fijan plazos exactos: `45` días (elecciones CNE), `30` días
    (actualización de registro electoral CNE), `45` días tras posesión de nuevas autoridades
    (traspaso administrativo desde el GAD de Morona), `45` días (diagnóstico CONALI) y
    `6` meses (fijación de límites parroquiales Sinaí–Cuchaentza).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonSevillaDonBoscoEnLaProvincia

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (17/17 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-para-la-creacion-del-canton-sevilla-don-bosco-en-la-provincia"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 17
  , fechaVigenciaDesde := 20241105
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-cuarta"
  , "disposicion-reformatoria-quinta"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive LinderoCardinalArt3 where
  | norte
  | oeste
  | sur
  | este
  deriving DecidableEq, Repr, BEq

inductive ElementoPrevalenteArt4 where
  | unidadLinderacion
  | coordenadaGeografica
  deriving DecidableEq, Repr, BEq

inductive CantonColindanteReformado where
  | taisha
  | tiwintza
  | moronaYSucua
  | logrono
  | huamboya
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1, Art. 2, Art. 3 y Art. 4
def creacionCantonValidaArt1 (provinciaMoronaSantiago subordinadoEstado : Bool) : Bool :=
  provinciaMoronaSantiago && subordinadoEstado

def sedeYCabeceraValidasArt2 (sedeCiudadSevillaDonBosco dentroLimitesArt3 : Bool) : Bool :=
  sedeCiudadSevillaDonBosco && dentroLimitesArt3

def integraLimitesCantonArt3 (_lindero : LinderoCardinalArt3) (enCartografiaIGM : Bool) : Bool :=
  enCartografiaIGM

def criterioPrevalenciaLinderoArt4 (hayDivergencia unidadEsCoordenada : Bool) : ElementoPrevalenteArt4 :=
  if hayDivergencia && unidadEsCoordenada then .coordenadaGeografica
  else .unidadLinderacion

-- Disposiciones Transitorias (45 días elecciones, 30 días registro, 45 días traspaso, 45 días diagnóstico, 6 meses límites)
def plazoConvocatoriaEleccionesDiasDT1 : Dias := ⟨45⟩
def plazoRegistroElectoralDiasDT2 : Dias := ⟨30⟩
def plazoTraspasoGADMoronaDiasDT3 : Dias := ⟨45⟩
def plazoDiagnosticoLimitesDiasDT4 : Dias := ⟨45⟩
def plazoFijacionParroquiasMesesDT5 : Meses := ⟨6⟩

def convocatoriaEleccionesEnPlazoDT1 (diasDesdeRO : Dias) (conformeArt91LOE : Bool) : Bool :=
  conformeArt91LOE && decide (diasDesdeRO.valor ≤ plazoConvocatoriaEleccionesDiasDT1.valor)

def registroElectoralEnPlazoDT2 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ plazoRegistroElectoralDiasDT2.valor)

def administracionYTraspasoValidoDT3
    (autoridadesPosesionadas : Bool) (diasDesdePosesion : Dias) (administraMoronaMientrasTanto : Bool) : Bool :=
  if !autoridadesPosesionadas then administraMoronaMientrasTanto
  else decide (diasDesdePosesion.valor ≤ plazoTraspasoGADMoronaDiasDT3.valor)

def notificacionDiagnosticoEnPlazoDT4 (diasDesdePublicacion : Dias) (emitidoPorCONALI : Bool) : Bool :=
  emitidoPorCONALI && decide (diasDesdePublicacion.valor ≤ plazoDiagnosticoLimitesDiasDT4.valor)

def fijacionLimitesParroquialesEnPlazoDT5 (mesesDesdeVigencia : Meses) (conDiagnosticoCONALI : Bool) : Bool :=
  conDiagnosticoCONALI && decide (mesesDesdeVigencia.valor ≤ plazoFijacionParroquiasMesesDT5.valor)

def asignacionPresupuestariaDT6 (conCargoPGE porMinFinanzas : Bool) : Bool :=
  conCargoPGE && porMinFinanzas

-- Disposiciones Reformatorias, Derogatoria y Final
def reformaLinderosTaishaDR1 (actualizaArt3LeyTaisha : Bool) : Bool :=
  actualizaArt3LeyTaisha

def reformaLinderosTiwintzaDR2 (actualizaArt3LeyTiwintza : Bool) : Bool :=
  actualizaArt3LeyTiwintza

def reformaLinderosMoronaSucuaDR3 (actualizaArt2LeyOriente : Bool) : Bool :=
  actualizaArt2LeyOriente

def reformaLinderosLogronoDR4 (actualizaArt3LeyLogrono : Bool) : Bool :=
  actualizaArt3LeyLogrono

def reformaLinderosHuamboyaDR5 (actualizaArt3LeyHuamboya : Bool) : Bool :=
  actualizaArt3LeyHuamboya

def armonizaColindante (c : CantonColindanteReformado) : Bool :=
  match c with
  | .taisha => reformaLinderosTaishaDR1 true
  | .tiwintza => reformaLinderosTiwintzaDR2 true
  | .moronaYSucua => reformaLinderosMoronaSucuaDR3 true
  | .logrono => reformaLinderosLogronoDR4 true
  | .huamboya => reformaLinderosHuamboyaDR5 true

def normaOpuestaDerogadaDDU (igualOMenorJerarquia opuestaALey : Bool) : Bool :=
  !(igualOMenorJerarquia && opuestaALey)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaConsulta fechaRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaRO fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 17/17
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Sevilla Don Bosco en la provincia de Morona Santiago subordinado al Estado ecuatoriano."
    , funcionesAsociadas := ["creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Definición de la cabecera cantonal conforme a los límites del Art. 3 y sede municipal en Sevilla Don Bosco."
    , funcionesAsociadas := ["sedeYCabeceraValidasArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Delimitación político-administrativa cardinal (Norte, Oeste, Sur y Este) conforme a cartografía IGM."
    , funcionesAsociadas := ["integraLimitesCantonArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_derrotable
    , resumen := "Prevalencia de unidades de linderación sobre coordenadas geográficas, derrotada cuando la unidad sea la coordenada."
    , funcionesAsociadas := ["criterioPrevalenciaLinderoArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 45 días desde la publicación para que el CNE convoque a elecciones de Alcalde y Concejales."
    , funcionesAsociadas := ["plazoConvocatoriaEleccionesDiasDT1", "convocatoriaEleccionesEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 30 días desde la publicación para que el CNE convoque a registro y cambio de domicilio electoral."
    , funcionesAsociadas := ["plazoRegistroElectoralDiasDT2", "registroElectoralEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Administración interina por el GAD de Morona y traspaso de bienes, personal y contratos en máximo 45 días desde posesión."
    , funcionesAsociadas := ["plazoTraspasoGADMoronaDiasDT3", "administracionYTraspasoValidoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Término de 45 días para notificación del diagnóstico técnico de límites por CONALI para parroquias Sinaí y Cuchaentza."
    , funcionesAsociadas := ["plazoDiagnosticoLimitesDiasDT4", "notificacionDiagnosticoEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 6 meses para que el GAD de Morona fije los límites entre parroquias rurales Sinaí y Cuchaentza."
    , funcionesAsociadas := ["plazoFijacionParroquiasMesesDT5", "fijacionLimitesParroquialesEnPlazoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Asignación presupuestaria del Ministerio de Economía y Finanzas con cargo al PGE al nuevo GAD Municipal."
    , funcionesAsociadas := ["asignacionPresupuestariaDT6"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Reforma de linderos del Art. 3 de la Ley de Creación del Cantón Taisha."
    , funcionesAsociadas := ["reformaLinderosTaishaDR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Reforma de linderos del Art. 3 de la Ley de Creación del Cantón Tiwintza."
    , funcionesAsociadas := ["reformaLinderosTiwintzaDR2"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Reforma de linderos del Art. 2 de la Ley Especial de Oriente respecto de Morona y Sucúa."
    , funcionesAsociadas := ["reformaLinderosMoronaSucuaDR3"] }
  , { unidadId := "disposicion-reformatoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Reforma de linderos del Art. 3 de la Ley de Creación del Cantón Logroño."
    , funcionesAsociadas := ["reformaLinderosLogronoDR4"] }
  , { unidadId := "disposicion-reformatoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Reforma de linderos del Art. 3 de la Ley de Creación del Cantón Huamboya."
    , funcionesAsociadas := ["reformaLinderosHuamboyaDR5", "armonizaColindante"] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .regla_determinista
    , resumen := "Derogatoria expresa de normas de igual o menor jerarquía que se opongan a la ley."
    , funcionesAsociadas := ["normaOpuestaDerogadaDDU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la ley a partir de su promulgación y publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_prevalece_unidad_salvo_coordenada_art4 :
    ∀ (div : Bool),
      criterioPrevalenciaLinderoArt4 div false = .unidadLinderacion := by
  intro div
  unfold criterioPrevalenciaLinderoArt4
  simp

theorem thm_todos_cantones_colindantes_armonizados :
    ∀ (c : CantonColindanteReformado),
      armonizaColindante c = true := by
  intro c
  cases c <;> rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    creacionCantonValidaArt1 true true = true ∧
    sedeYCabeceraValidasArt2 true true = true ∧
    integraLimitesCantonArt3 .norte true = true ∧
    criterioPrevalenciaLinderoArt4 true true = .coordenadaGeografica ∧
    criterioPrevalenciaLinderoArt4 true false = .unidadLinderacion ∧
    -- DT1 frontera 44/45/46 días
    convocatoriaEleccionesEnPlazoDT1 ⟨44⟩ true = true ∧
    convocatoriaEleccionesEnPlazoDT1 ⟨45⟩ true = true ∧
    convocatoriaEleccionesEnPlazoDT1 ⟨46⟩ true = false ∧
    -- DT2 frontera 29/30/31 días
    registroElectoralEnPlazoDT2 ⟨29⟩ = true ∧
    registroElectoralEnPlazoDT2 ⟨30⟩ = true ∧
    registroElectoralEnPlazoDT2 ⟨31⟩ = false ∧
    -- DT3 frontera 44/45/46 días
    administracionYTraspasoValidoDT3 false ⟨100⟩ true = true ∧
    administracionYTraspasoValidoDT3 true ⟨44⟩ true = true ∧
    administracionYTraspasoValidoDT3 true ⟨45⟩ true = true ∧
    administracionYTraspasoValidoDT3 true ⟨46⟩ true = false ∧
    -- DT4 frontera 44/45/46 días
    notificacionDiagnosticoEnPlazoDT4 ⟨44⟩ true = true ∧
    notificacionDiagnosticoEnPlazoDT4 ⟨45⟩ true = true ∧
    notificacionDiagnosticoEnPlazoDT4 ⟨46⟩ true = false ∧
    -- DT5 frontera 5/6/7 meses
    fijacionLimitesParroquialesEnPlazoDT5 ⟨5⟩ true = true ∧
    fijacionLimitesParroquialesEnPlazoDT5 ⟨6⟩ true = true ∧
    fijacionLimitesParroquialesEnPlazoDT5 ⟨7⟩ true = false ∧
    -- DT6, Reformatorias, Derogatoria y Final
    asignacionPresupuestariaDT6 true true = true ∧
    armonizaColindante .taisha = true ∧
    normaOpuestaDerogadaDDU true true = false ∧
    leyVigenteDesdeRO true ⟨2024, 11, 5⟩ ⟨2024, 11, 5⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonSevillaDonBoscoEnLaProvincia
