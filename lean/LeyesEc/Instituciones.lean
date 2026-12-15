import LeyesEc.Jerarquia

/-!
# LeyesEc.Instituciones — Grafo Tipado Bitemporal del Estado Ecuatoriano (Art. 225 CRE)

Generado deterministamente por `scripts/generar_instituciones_estado.py` a partir de la
arquitectura constitucional del Art. 225 CRE, COOTAD, LOEP y `lean/datos/instituciones_suprimidas.json`.
No editar a mano.

Formalización pura en Lean 4.36.0 (sin Mathlib, pruebas completas verificadas por el kernel sin axiomas personalizados):
- `197` instituciones tipadas con modelo bitemporal (`tiempo_validez` y `tiempo_conocimiento`):
  `98` activas + `99` extintas/subrogadas.
- `203` aristas en un **grafo tipado de 7 relaciones** (no un árbol jerárquico plano):
  `adscripcion`, `competencia`, `delegacion`, `control`, `coordinacion`, `jurisdiccion` y `sucesion`.
- Vínculo formal en kernel `Institucion → List Peldano425` con teoremas sobre:
  - Cobertura verificada de las 7 relaciones y validez bitemporal de 100 % de nodos y aristas.
  - Aciclicidad estricta de los subgrafos `adscripcion`, `delegacion` y `sucesion`, preservando
    relaciones horizontales y transversales (`coordinacion`, `control`, `competencia`, `jurisdiccion`).
  - Límites de Empresas Públicas y Agencias Adscritas (0 potestad de peldaños 1–7,
    0 potestad tributaria ni sancionatoria reservada a ley).
  - Separación de funciones y autonomía de GADs (incl. Santo Domingo cantonal y provincial,
    Quito, Guayaquil, Cuenca y Galápagos).
  - Consistencia de control de Contraloría y Superintendencias.
  - Invalidez normativa de entidades extintas sin subrogación.
-/

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Instituciones

open LeyesEc
open LeyesEc.Jerarquia

-- ============================================================================
-- 1. Taxonomía constitucional del Sector Público (Art. 225 CRE) y 7 Relaciones
-- ============================================================================

/-- Clasificación exacta del Sector Público según el Art. 225 de la Constitución del Ecuador. -/
inductive SectorPublicoArt225 where
  | num1_organismosDependenciasFunciones
  | num2_regimenAutonomoDescentralizado
  | num3_organismosEntidadesCreadosPorConstitucionOLey
  | num4_personasJuridicasCreadasPorActoNormativoGAD
  | extintaSubrogada
  deriving DecidableEq, Repr, BEq

/-- Función del Estado o esfera institucional autónoma a la que pertenece la entidad. -/
inductive FuncionEstado where
  | legislativa
  | ejecutiva
  | judicialYJusticiaIndigena
  | transparenciaYControlSocial
  | electoral
  | autonomoConstitucional
  | gobiernoAutonomoDescentralizado
  | regimenEspecialTerritorial
  | sistemaSeguridadSocial
  | bancaPublica
  | educacionSuperiorPublica
  | empresaPublica
  | extinta
  deriving DecidableEq, Repr, BEq

/-- Categoría orgánica fina de cada institución del Estado ecuatoriano. -/
inductive TipoInstitucion where
  | organoLegislativo
  | organoInternoLegislativo
  | presidenciaRepublica
  | vicepresidenciaRepublica
  | ministerioRector
  | secretariaNacional
  | entidadAdscritaAgencia
  | fuerzaPublica
  | corteTribunalJudicial
  | consejoJudicatura
  | organoAutonomoJudicial
  | organoAuxiliarJudicial
  | justiciaIndigena
  | organoTransparenciaControl
  | superintendencia
  | organoElectoral
  | corteConstitucional
  | procuraduriaGeneral
  | autoridadMonetariaFinanciera
  | gadRegional
  | gadProvincial
  | gadDistritoMetropolitano
  | gadMunicipalCantonal
  | gadParroquialRural
  | regimenEspecial
  | empresaPublicaEjecutiva
  | empresaPublicaGAD
  | empresaPublicaUniversitaria
  | institucionSeguridadSocial
  | bancaPublica
  | universidadPublica
  | organismoEducacionSuperior
  | consejoIgualdad
  | entidadExtinta
  deriving DecidableEq, Repr, BEq

/-- Estado de vigencia o subrogación legal de la institución. -/
inductive EstadoSubrogacion where
  | vigenteActiva
  | subrogacionExpresa
  | subrogacionParcial
  | vacioSubrogacion
  deriving DecidableEq, Repr, BEq

/-- Las 7 relaciones tipadas canónicas del grafo estatal ecuatoriano (Pilar `Estado/`). -/
inductive TipoRelacionEstatal where
  | adscripcion
  | competencia
  | delegacion
  | control
  | coordinacion
  | jurisdiccion
  | sucesion
  deriving DecidableEq, Repr, BEq

/-- Lista canónica exhaustiva de los 7 tipos de relación estatal. -/
def todosLosTiposRelacionEstatal : List TipoRelacionEstatal := [
  .adscripcion,
  .competencia,
  .delegacion,
  .control,
  .coordinacion,
  .jurisdiccion,
  .sucesion
]

/-- Registro formal bitemporal de una institución del Estado ecuatoriano. -/
structure Institucion where
  id : String
  art225 : SectorPublicoArt225
  funcion : FuncionEstado
  tipo : TipoInstitucion
  nivelCompetencia : NivelCompetencia
  estadoSubrogacion : EstadoSubrogacion
  sucesora : Option String
  bitemporal : IntervaloBitemporal
  deriving DecidableEq, Repr, BEq

/-- Arista dirigida bitemporal del grafo estatal de 7 relaciones. -/
structure RelacionEstatal where
  origen : String
  destino : String
  relacion : TipoRelacionEstatal
  bitemporal : IntervaloBitemporal
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Potestad normativa por tipo de institución (`TipoInstitucion → List Peldano425`)
-- ============================================================================

/-- Peldaños del Art. 425 CRE que cada tipo de institución está constitucionalmente
    habilitado para emitir.
    - Empresas Públicas y Agencias Adscritas: únicamente actos/resoluciones internas o
      técnicas (peldaños 8–9), jamás leyes, reglamentos generales ni ordenanzas (peldaños 1–7).
    - Entidades Extintas: lista vacía (0 potestad normativa activa). -/
def peldanosEmitibles : TipoInstitucion → List Peldano425
  | .organoLegislativo =>
    [.tratadoConvenioInternacional, .leyOrganica, .leyOrdinaria, .acuerdoResolucion, .actoDecisionPoderPublico]
  | .organoInternoLegislativo =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .presidenciaRepublica =>
    [.decretoReglamento, .acuerdoResolucion, .actoDecisionPoderPublico]
  | .vicepresidenciaRepublica =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .ministerioRector =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .secretariaNacional =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .entidadAdscritaAgencia =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .fuerzaPublica =>
    [.actoDecisionPoderPublico]
  | .corteTribunalJudicial =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .consejoJudicatura =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .organoAutonomoJudicial =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .organoAuxiliarJudicial =>
    [.actoDecisionPoderPublico]
  | .justiciaIndigena =>
    [.actoDecisionPoderPublico]
  | .organoTransparenciaControl =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .superintendencia =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .organoElectoral =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .corteConstitucional =>
    [.constitucion, .acuerdoResolucion, .actoDecisionPoderPublico]
  | .procuraduriaGeneral =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .autoridadMonetariaFinanciera =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .gadRegional =>
    [.normaRegionalOrdenanzaDistrital, .acuerdoResolucion, .actoDecisionPoderPublico]
  | .gadProvincial =>
    [.ordenanza, .acuerdoResolucion, .actoDecisionPoderPublico]
  | .gadDistritoMetropolitano =>
    [.normaRegionalOrdenanzaDistrital, .ordenanza, .acuerdoResolucion, .actoDecisionPoderPublico]
  | .gadMunicipalCantonal =>
    [.ordenanza, .acuerdoResolucion, .actoDecisionPoderPublico]
  | .gadParroquialRural =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .regimenEspecial =>
    [.ordenanza, .acuerdoResolucion, .actoDecisionPoderPublico]
  | .empresaPublicaEjecutiva =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .empresaPublicaGAD =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .empresaPublicaUniversitaria =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .institucionSeguridadSocial =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .bancaPublica =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .universidadPublica =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .organismoEducacionSuperior =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .consejoIgualdad =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .entidadExtinta =>
    []

/-- Verdadero si una institución de tipo `t` puede emitir el peldaño `p` del Art. 425 CRE. -/
def puedeEmitirPeldano (t : TipoInstitucion) (p : Peldano425) : Bool :=
  (peldanosEmitibles t).contains p

/-- Verdadero si el tipo de institución tiene potestad para crear impuestos nacionales (Art. 301 CRE). -/
def puedeCrearImpuestosNacionales (t : TipoInstitucion) : Bool :=
  t == .organoLegislativo

/-- Verdadero si el tipo de institución puede tipificar infracciones y sanciones legales (Art. 132 num. 2 CRE). -/
def puedeTipificarInfraccionesLegales (t : TipoInstitucion) : Bool :=
  t == .organoLegislativo

/-- Verdadero si una institución `inst` puede emitir válidamente una norma de tipo `tc`
    en la materia `m` y con reserva `r` (Arts. 132, 225, 226, 238, 301, 315, 425 y 436 CRE).
    La Corte Constitucional emite `.sentenciaCC` vinculante (Art. 436), jamás reforma el texto
    constitucional (`.constitucion`) por sí sola. -/
def emisionInstitucionalValida (inst : Institucion) (tc : TipoCuerpoNormativo)
    (m : MateriaCompetencial) (r : MateriaReservaLey) (iniciativaEjecutiva : Bool) : Bool :=
  inst.estadoSubrogacion == .vigenteActiva &&
  tc != .constitucion &&
  (tc != .sentenciaCC || inst.tipo == .corteConstitucional) &&
  puedeEmitirPeldano inst.tipo (peldanoDeTipo tc) &&
  cumpleReservaLey tc r iniciativaEjecutiva &&
  (tc == .sentenciaCC || esCompetentePara inst.nivelCompetencia m)

/-- Verdadero si una institución está sujeta al control de la Contraloría General del Estado (Art. 211 CRE). -/
def sujetaAControlCGE (inst : Institucion) : Bool :=
  inst.estadoSubrogacion == .vigenteActiva && inst.art225 != .extintaSubrogada

-- ============================================================================
-- 3. Catálogo completo del Estado Ecuatoriano y Grafo Tipado de 7 Relaciones
-- ============================================================================

/-- Catálogo canónico bitemporal de `197` instituciones (`98` activas + `99` extintas/subrogadas). -/
def catalogoInstituciones : List Institucion := [
  { id := "agrocalidad", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "ant", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "arcernnr", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "arcotel", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "arcsa", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "asamblea-nacional", art225 := .num1_organismosDependenciasFunciones, funcion := .legislativa, tipo := .organoLegislativo, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "banco-central-ecuador", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .autonomoConstitucional, tipo := .autoridadMonetariaFinanciera, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "banecuador", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .bancaPublica, tipo := .bancaPublica, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "bde", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .bancaPublica, tipo := .bancaPublica, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "biess", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .sistemaSeguridadSocial, tipo := .institucionSeguridadSocial, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "caces", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .educacionSuperiorPublica, tipo := .organismoEducacionSuperior, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "cal-asamblea", art225 := .num1_organismosDependenciasFunciones, funcion := .legislativa, tipo := .organoInternoLegislativo, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "ces", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .educacionSuperiorPublica, tipo := .organismoEducacionSuperior, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "cfn", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .bancaPublica, tipo := .bancaPublica, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "cge", art225 := .num1_organismosDependenciasFunciones, funcion := .transparenciaYControlSocial, tipo := .organoTransparenciaControl, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "cgreg-galapagos", art225 := .num2_regimenAutonomoDescentralizado, funcion := .regimenEspecialTerritorial, tipo := .regimenEspecial, nivelCompetencia := .provincialExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "cne", art225 := .num1_organismosDependenciasFunciones, funcion := .electoral, tipo := .organoElectoral, nivelCompetencia := .autonomiaConstitucional, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "comisiones-especializadas-asamblea", art225 := .num1_organismosDependenciasFunciones, funcion := .legislativa, tipo := .organoInternoLegislativo, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "conafips", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .bancaPublica, tipo := .bancaPublica, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "consejo-comunicacion", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "consejo-judicatura", art225 := .num1_organismosDependenciasFunciones, funcion := .judicialYJusticiaIndigena, tipo := .consejoJudicatura, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "consejos-nacionales-igualdad", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .autonomoConstitucional, tipo := .consejoIgualdad, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "corte-constitucional", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .autonomoConstitucional, tipo := .corteConstitucional, nivelCompetencia := .autonomiaConstitucional, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "corte-nacional-justicia", art225 := .num1_organismosDependenciasFunciones, funcion := .judicialYJusticiaIndigena, tipo := .corteTribunalJudicial, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "cortes-provinciales-justicia", art225 := .num1_organismosDependenciasFunciones, funcion := .judicialYJusticiaIndigena, tipo := .corteTribunalJudicial, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "cosede", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "cpccs", art225 := .num1_organismosDependenciasFunciones, funcion := .transparenciaYControlSocial, tipo := .organoTransparenciaControl, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "cte", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "defensoria-del-pueblo", art225 := .num1_organismosDependenciasFunciones, funcion := .transparenciaYControlSocial, tipo := .organoTransparenciaControl, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "defensoria-publica", art225 := .num1_organismosDependenciasFunciones, funcion := .judicialYJusticiaIndigena, tipo := .organoAutonomoJudicial, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "dinardap", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "ep-celec", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .empresaPublica, tipo := .empresaPublicaEjecutiva, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "ep-cnel", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .empresaPublica, tipo := .empresaPublicaEjecutiva, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "ep-cnt", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .empresaPublica, tipo := .empresaPublicaEjecutiva, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "ep-emapa-sd", art225 := .num4_personasJuridicasCreadasPorActoNormativoGAD, funcion := .empresaPublica, tipo := .empresaPublicaGAD, nivelCompetencia := .cantonalExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "ep-enami", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .empresaPublica, tipo := .empresaPublicaEjecutiva, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "ep-epmaps", art225 := .num4_personasJuridicasCreadasPorActoNormativoGAD, funcion := .empresaPublica, tipo := .empresaPublicaGAD, nivelCompetencia := .cantonalExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "ep-epmmop", art225 := .num4_personasJuridicasCreadasPorActoNormativoGAD, funcion := .empresaPublica, tipo := .empresaPublicaGAD, nivelCompetencia := .cantonalExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "ep-epmt-sd", art225 := .num4_personasJuridicasCreadasPorActoNormativoGAD, funcion := .empresaPublica, tipo := .empresaPublicaGAD, nivelCompetencia := .cantonalExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "ep-etapa-cuenca", art225 := .num4_personasJuridicasCreadasPorActoNormativoGAD, funcion := .empresaPublica, tipo := .empresaPublicaGAD, nivelCompetencia := .cantonalExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "ep-flopec", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .empresaPublica, tipo := .empresaPublicaEjecutiva, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "ep-petroecuador", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .empresaPublica, tipo := .empresaPublicaEjecutiva, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "ep-segura-gye", art225 := .num4_personasJuridicasCreadasPorActoNormativoGAD, funcion := .empresaPublica, tipo := .empresaPublicaGAD, nivelCompetencia := .cantonalExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "ep-universitarias", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .empresaPublica, tipo := .empresaPublicaUniversitaria, nivelCompetencia := .concurrente, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "extinta-agencia-de-garantia-de-depositos", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionParcial, sucesora := some "cosede", bitemporal := { validezDesde := 19790810, validezHasta := some 20081231, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-arch", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "arcernnr", bitemporal := { validezDesde := 19790810, validezHasta := some 20200522, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-arconel", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "arcernnr", bitemporal := { validezDesde := 19790810, validezHasta := some 20200522, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-banco-ecuatoriano-de-la-vivienda", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionParcial, sucesora := some "bde", bitemporal := { validezDesde := 19790810, validezHasta := some 20140912, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-banco-nacional-de-fomento", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "banecuador", bitemporal := { validezDesde := 19790810, validezHasta := some 20150601, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-ceaaces", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "caces", bitemporal := { validezDesde := 19790810, validezHasta := some 20180802, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-cedege", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-ambiente-energia", bitemporal := { validezDesde := 19790810, validezHasta := some 20091005, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-cnrh", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-ambiente-energia", bitemporal := { validezDesde := 19790810, validezHasta := some 20080527, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-codenpe-codae-codepmoc", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "consejos-nacionales-igualdad", bitemporal := { validezDesde := 19790810, validezHasta := some 20140701, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-comexi", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-desarrollo-economico-productivo", bitemporal := { validezDesde := 19790810, validezHasta := some 20101229, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-comision-de-control-civico", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "cpccs", bitemporal := { validezDesde := 19790810, validezHasta := some 20081020, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-comision-de-transito-del-guayas", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "cte", bitemporal := { validezDesde := 19790810, validezHasta := some 20110329, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-conade", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "secretaria-general-administracion-publica", bitemporal := { validezDesde := 19790810, validezHasta := some 19980811, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-conam", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "secretaria-general-administracion-publica", bitemporal := { validezDesde := 19790810, validezHasta := some 20070222, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-conamu", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "consejos-nacionales-igualdad", bitemporal := { validezDesde := 19790810, validezHasta := some 20081020, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-conartel", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "arcotel", bitemporal := { validezDesde := 19790810, validezHasta := some 20090813, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-conatel", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "arcotel", bitemporal := { validezDesde := 19790810, validezHasta := some 20150218, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-conazofra", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-desarrollo-economico-productivo", bitemporal := { validezDesde := 19790810, validezHasta := some 20101229, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-conea", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "caces", bitemporal := { validezDesde := 19790810, validezHasta := some 20101012, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-conelec", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "arcernnr", bitemporal := { validezDesde := 19790810, validezHasta := some 20150116, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-conesup", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ces", bitemporal := { validezDesde := 19790810, validezHasta := some 20101012, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-congreso-nacional", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "asamblea-nacional", bitemporal := { validezDesde := 19790810, validezHasta := some 20081020, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-consejo-de-seguridad-nacional", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionParcial, sucesora := some "ministerio-defensa-nacional", bitemporal := { validezDesde := 19790810, validezHasta := some 20090928, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-consejo-nacional-de-discapacidades", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "consejos-nacionales-igualdad", bitemporal := { validezDesde := 19790810, validezHasta := some 20140701, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-consejo-nacional-de-la-judicatura", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "consejo-judicatura", bitemporal := { validezDesde := 19790810, validezHasta := some 20081020, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-consejo-nacional-de-la-ninez-y-adolescencia", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "consejos-nacionales-igualdad", bitemporal := { validezDesde := 19790810, validezHasta := some 20140701, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-consejo-nacional-de-transito", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ant", bitemporal := { validezDesde := 19790810, validezHasta := some 20080807, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-consejo-nacional-de-valores", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "jprf", bitemporal := { validezDesde := 19790810, validezHasta := some 20140520, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-consejo-provincial-de-galapagos-ingala", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "cgreg-galapagos", bitemporal := { validezDesde := 19790810, validezHasta := some 20081020, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-consep", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionParcial, sucesora := some "ministerio-salud-publica", bitemporal := { validezDesde := 19790810, validezHasta := some 20151026, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-cordicom", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "consejo-comunicacion", bitemporal := { validezDesde := 19790810, validezHasta := some 20190220, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-corporacion-aduanera-ecuatoriana", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "senae", bitemporal := { validezDesde := 19790810, validezHasta := some 20101229, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-corte-suprema-de-justicia", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "corte-nacional-justicia", bitemporal := { validezDesde := 19790810, validezHasta := some 20081020, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-cortes-superiores", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "cortes-provinciales-justicia", bitemporal := { validezDesde := 19790810, validezHasta := some 20081020, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-crea", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "secretaria-general-administracion-publica", bitemporal := { validezDesde := 19790810, validezHasta := some 20090508, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-diputados", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "asamblea-nacional", bitemporal := { validezDesde := 19790810, validezHasta := some 20081020, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-direccion-general-de-rentas", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "sri", bitemporal := { validezDesde := 19790810, validezHasta := some 19971202, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-direccion-nacional-de-hidrocarburos", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "arcernnr", bitemporal := { validezDesde := 19790810, validezHasta := some 20100727, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-direccion-nacional-de-rehabilitacion-social", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "snai", bitemporal := { validezDesde := 19790810, validezHasta := some 20181114, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-fondo-de-solidaridad", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vacioSubrogacion, sucesora := none, bitemporal := { validezDesde := 19790810, validezHasta := some 20081020, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-iece-ifth", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-educacion-deporte-cultura", bitemporal := { validezDesde := 19790810, validezHasta := some 20200508, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-iepi", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "senadi", bitemporal := { validezDesde := 19790810, validezHasta := some 20180418, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-ierac", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-desarrollo-economico-productivo", bitemporal := { validezDesde := 19790810, validezHasta := some 19940614, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-incop", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "sercop", bitemporal := { validezDesde := 19790810, validezHasta := some 20131014, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-inda", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-desarrollo-economico-productivo", bitemporal := { validezDesde := 19790810, validezHasta := some 20100528, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-inecel", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vacioSubrogacion, sucesora := none, bitemporal := { validezDesde := 19790810, validezHasta := some 19990331, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-inefan", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-ambiente-energia", bitemporal := { validezDesde := 19790810, validezHasta := some 20000818, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-inerhi", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-ambiente-energia", bitemporal := { validezDesde := 19790810, validezHasta := some 20140806, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-innfa-infa", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-trabajo-desarrollo-humano", bitemporal := { validezDesde := 19790810, validezHasta := some 20121101, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-junta-bancaria", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "jprf", bitemporal := { validezDesde := 19790810, validezHasta := some 20140912, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-junta-de-defensa-nacional", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-defensa-nacional", bitemporal := { validezDesde := 19790810, validezHasta := some 20090101, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-junta-monetaria", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "jprm", bitemporal := { validezDesde := 19790810, validezHasta := some 19920507, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-junta-nacional-de-planificacion", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "secretaria-general-administracion-publica", bitemporal := { validezDesde := 19790810, validezHasta := some 19790810, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-juntas-de-politica-2014-2021", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "jprf", bitemporal := { validezDesde := 19790810, validezHasta := some 20251013, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-juntas-de-regulacion-2008-2014", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "jprf", bitemporal := { validezDesde := 19790810, validezHasta := some 20140912, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-miduvi", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-infraestructura-tecnologia", bitemporal := { validezDesde := 19790810, validezHasta := some 20250815, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-mies", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-trabajo-desarrollo-humano", bitemporal := { validezDesde := 19790810, validezHasta := some 20260624, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-ministerio-de-agricultura", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-desarrollo-economico-productivo", bitemporal := { validezDesde := 19790810, validezHasta := some 20260624, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-ministerio-de-bienestar-social", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-trabajo-desarrollo-humano", bitemporal := { validezDesde := 19790810, validezHasta := some 20070829, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-ministerio-de-cultura-y-deporte", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-educacion-deporte-cultura", bitemporal := { validezDesde := 19790810, validezHasta := some 20250815, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-ministerio-de-economia-y-finanzas", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-desarrollo-economico-productivo", bitemporal := { validezDesde := 19790810, validezHasta := some 20260624, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-ministerio-de-educacion", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-educacion-deporte-cultura", bitemporal := { validezDesde := 19790810, validezHasta := some 20250815, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-ministerio-de-educacion-y-cultura", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-educacion-deporte-cultura", bitemporal := { validezDesde := 19790810, validezHasta := some 20070214, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-ministerio-de-electricidad", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-ambiente-energia", bitemporal := { validezDesde := 19790810, validezHasta := some 20240111, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-ministerio-de-energia-y-minas", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-ambiente-energia", bitemporal := { validezDesde := 19790810, validezHasta := some 20250814, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-ministerio-de-finanzas", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-desarrollo-economico-productivo", bitemporal := { validezDesde := 19790810, validezHasta := some 20170524, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-ministerio-de-gobierno-y-policia", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionParcial, sucesora := some "ministerio-gobierno", bitemporal := { validezDesde := 19790810, validezHasta := some 20100714, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-ministerio-de-industrias-y-comercio-exterior", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-desarrollo-economico-productivo", bitemporal := { validezDesde := 19790810, validezHasta := some 20181114, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-ministerio-de-justicia", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionParcial, sucesora := some "ministerio-gobierno", bitemporal := { validezDesde := 19790810, validezHasta := some 20250815, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-ministerio-de-relaciones-laborales", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-trabajo-desarrollo-humano", bitemporal := { validezDesde := 19790810, validezHasta := some 20141126, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-ministerio-de-trabajo-y-empleo", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-trabajo-desarrollo-humano", bitemporal := { validezDesde := 19790810, validezHasta := some 20090824, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-ministerio-de-transporte-y-obras-publicas", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-infraestructura-tecnologia", bitemporal := { validezDesde := 19790810, validezHasta := some 20260624, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-ministerio-de-turismo", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-desarrollo-economico-productivo", bitemporal := { validezDesde := 19790810, validezHasta := some 20250814, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-ministerio-del-ambiente", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-ambiente-energia", bitemporal := { validezDesde := 19790810, validezHasta := some 20250814, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-ministerio-del-trabajo", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-trabajo-desarrollo-humano", bitemporal := { validezDesde := 19790810, validezHasta := some 20260624, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-ministerio-produccion-comercio-exterior", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-desarrollo-economico-productivo", bitemporal := { validezDesde := 19790810, validezHasta := some 20260624, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-ministerio-publico", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "fiscalia-general-estado", bitemporal := { validezDesde := 19790810, validezHasta := some 20081020, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-ministerio-recursos-naturales-no-renovables", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-ambiente-energia", bitemporal := { validezDesde := 19790810, validezHasta := some 20250814, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-ministerios-coordinadores", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionParcial, sucesora := some "ministerio-desarrollo-economico-productivo", bitemporal := { validezDesde := 19790810, validezHasta := some 20170524, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-mintel", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-infraestructura-tecnologia", bitemporal := { validezDesde := 19790810, validezHasta := some 20260624, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-odeplan", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "secretaria-general-administracion-publica", bitemporal := { validezDesde := 19790810, validezHasta := some 20040220, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-secretaria-nacional-de-planificacion", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "secretaria-general-administracion-publica", bitemporal := { validezDesde := 19790810, validezHasta := some 20250815, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-secretaria-pueblos-y-nacionalidades", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-trabajo-desarrollo-humano", bitemporal := { validezDesde := 19790810, validezHasta := some 20260624, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-secretaria-tecnica-de-drogas", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionParcial, sucesora := some "ministerio-salud-publica", bitemporal := { validezDesde := 19790810, validezHasta := some 20180504, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-senagua", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-ambiente-energia", bitemporal := { validezDesde := 19790810, validezHasta := some 20200304, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-senatel", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "arcotel", bitemporal := { validezDesde := 19790810, validezHasta := some 20150218, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-senescyt", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-educacion-deporte-cultura", bitemporal := { validezDesde := 19790810, validezHasta := some 20250815, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-senplades", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "secretaria-general-administracion-publica", bitemporal := { validezDesde := 19790810, validezHasta := some 20190513, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-senres-senda-oscidi-conarem", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-trabajo-desarrollo-humano", bitemporal := { validezDesde := 19790810, validezHasta := some 20101006, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-sesa", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "agrocalidad", bitemporal := { validezDesde := 19790810, validezHasta := some 20081202, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-supercom", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionParcial, sucesora := some "consejo-comunicacion", bitemporal := { validezDesde := 19790810, validezHasta := some 20190220, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-superintendencia-de-bancos-y-seguros", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionParcial, sucesora := some "superintendencia-bancos", bitemporal := { validezDesde := 19790810, validezHasta := some 20140912, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-superintendencia-de-companias-y-valores", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "superintendencia-companias-valores-seguros", bitemporal := { validezDesde := 19790810, validezHasta := some 20140912, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-superintendencia-de-control-del-poder-de-mercado", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "superintendencia-competencia-economica", bitemporal := { validezDesde := 19790810, validezHasta := some 20230516, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-supertel", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "arcotel", bitemporal := { validezDesde := 19790810, validezHasta := some 20150218, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-tribunal-constitucional", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "corte-constitucional", bitemporal := { validezDesde := 19790810, validezHasta := some 20081020, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-tribunal-distrital-fiscal", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "tribunales-juzgados", bitemporal := { validezDesde := 19790810, validezHasta := some 20090309, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-tribunal-supremo-electoral", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionParcial, sucesora := some "cne", bitemporal := { validezDesde := 19790810, validezHasta := some 20081020, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "extinta-vigilancia-aduanera", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "senae", bitemporal := { validezDesde := 19790810, validezHasta := some 20170621, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { id := "fiscalia-general-estado", art225 := .num1_organismosDependenciasFunciones, funcion := .judicialYJusticiaIndigena, tipo := .organoAutonomoJudicial, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "fuerzas-armadas", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .fuerzaPublica, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "gad-dmq-quito", art225 := .num2_regimenAutonomoDescentralizado, funcion := .gobiernoAutonomoDescentralizado, tipo := .gadDistritoMetropolitano, nivelCompetencia := .cantonalExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "gad-municipal-cuenca", art225 := .num2_regimenAutonomoDescentralizado, funcion := .gobiernoAutonomoDescentralizado, tipo := .gadMunicipalCantonal, nivelCompetencia := .cantonalExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "gad-municipal-guayaquil", art225 := .num2_regimenAutonomoDescentralizado, funcion := .gobiernoAutonomoDescentralizado, tipo := .gadMunicipalCantonal, nivelCompetencia := .cantonalExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "gad-municipal-regimen-general", art225 := .num2_regimenAutonomoDescentralizado, funcion := .gobiernoAutonomoDescentralizado, tipo := .gadMunicipalCantonal, nivelCompetencia := .cantonalExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "gad-municipal-santo-domingo", art225 := .num2_regimenAutonomoDescentralizado, funcion := .gobiernoAutonomoDescentralizado, tipo := .gadMunicipalCantonal, nivelCompetencia := .cantonalExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "gad-parroquial-rural", art225 := .num2_regimenAutonomoDescentralizado, funcion := .gobiernoAutonomoDescentralizado, tipo := .gadParroquialRural, nivelCompetencia := .parroquialExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "gad-provincial-regimen-general", art225 := .num2_regimenAutonomoDescentralizado, funcion := .gobiernoAutonomoDescentralizado, tipo := .gadProvincial, nivelCompetencia := .provincialExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "gad-provincial-santo-domingo-tsachilas", art225 := .num2_regimenAutonomoDescentralizado, funcion := .gobiernoAutonomoDescentralizado, tipo := .gadProvincial, nivelCompetencia := .provincialExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "gad-regional-autonomo", art225 := .num2_regimenAutonomoDescentralizado, funcion := .gobiernoAutonomoDescentralizado, tipo := .gadRegional, nivelCompetencia := .regionalExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "iess", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .sistemaSeguridadSocial, tipo := .institucionSeguridadSocial, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "inec", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "inen", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "issfa", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .sistemaSeguridadSocial, tipo := .institucionSeguridadSocial, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "isspol", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .sistemaSeguridadSocial, tipo := .institucionSeguridadSocial, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "jprf", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .autonomoConstitucional, tipo := .autoridadMonetariaFinanciera, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "jprm", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .autonomoConstitucional, tipo := .autoridadMonetariaFinanciera, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "justicia-indigena", art225 := .num1_organismosDependenciasFunciones, funcion := .judicialYJusticiaIndigena, tipo := .justiciaIndigena, nivelCompetencia := .autonomiaConstitucional, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "ministerio-ambiente-energia", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .ministerioRector, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "ministerio-defensa-nacional", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .ministerioRector, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "ministerio-desarrollo-economico-productivo", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .ministerioRector, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "ministerio-educacion-deporte-cultura", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .ministerioRector, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "ministerio-gobierno", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .ministerioRector, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "ministerio-infraestructura-tecnologia", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .ministerioRector, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "ministerio-interior", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .ministerioRector, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "ministerio-relaciones-exteriores", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .ministerioRector, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "ministerio-salud-publica", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .ministerioRector, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "ministerio-trabajo-desarrollo-humano", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .ministerioRector, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "organos-auxiliares-judiciales", art225 := .num1_organismosDependenciasFunciones, funcion := .judicialYJusticiaIndigena, tipo := .organoAuxiliarJudicial, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "policia-nacional", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .fuerzaPublica, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "presidencia-republica", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .presidenciaRepublica, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "procuraduria-general-estado", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .autonomoConstitucional, tipo := .procuraduriaGeneral, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "regimen-especial-cti", art225 := .num2_regimenAutonomoDescentralizado, funcion := .regimenEspecialTerritorial, tipo := .regimenEspecial, nivelCompetencia := .concurrente, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "registro-oficial", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .autonomoConstitucional, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "secretaria-general-administracion-publica", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .secretariaNacional, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "secretaria-gestion-riesgos", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .secretariaNacional, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "secretaria-juridica-presidencia", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .secretariaNacional, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "senadi", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "senae", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "seps", art225 := .num1_organismosDependenciasFunciones, funcion := .transparenciaYControlSocial, tipo := .superintendencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "sercop", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "snai", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "sot", art225 := .num1_organismosDependenciasFunciones, funcion := .transparenciaYControlSocial, tipo := .superintendencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "spdp", art225 := .num1_organismosDependenciasFunciones, funcion := .transparenciaYControlSocial, tipo := .superintendencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "sri", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "superintendencia-bancos", art225 := .num1_organismosDependenciasFunciones, funcion := .transparenciaYControlSocial, tipo := .superintendencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "superintendencia-companias-valores-seguros", art225 := .num1_organismosDependenciasFunciones, funcion := .transparenciaYControlSocial, tipo := .superintendencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "superintendencia-competencia-economica", art225 := .num1_organismosDependenciasFunciones, funcion := .transparenciaYControlSocial, tipo := .superintendencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "tce", art225 := .num1_organismosDependenciasFunciones, funcion := .electoral, tipo := .organoElectoral, nivelCompetencia := .autonomiaConstitucional, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "tribunales-juzgados", art225 := .num1_organismosDependenciasFunciones, funcion := .judicialYJusticiaIndigena, tipo := .corteTribunalJudicial, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "uafe", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "universidades-publicas", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .educacionSuperiorPublica, tipo := .universidadPublica, nivelCompetencia := .autonomiaConstitucional, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { id := "vicepresidencia-republica", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .vicepresidenciaRepublica, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } }
]

/-- Grafo canónico bitemporal de `203` relaciones estatales tipadas (7 relaciones). -/
def relacionesEstatales : List RelacionEstatal := [
  { origen := "agrocalidad", destino := "ministerio-desarrollo-economico-productivo", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "ant", destino := "ministerio-infraestructura-tecnologia", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "arcernnr", destino := "ministerio-ambiente-energia", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "arcotel", destino := "ministerio-infraestructura-tecnologia", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "arcsa", destino := "ministerio-salud-publica", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "biess", destino := "iess", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "caces", destino := "universidades-publicas", relacion := .control, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "cal-asamblea", destino := "asamblea-nacional", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "ces", destino := "universidades-publicas", relacion := .competencia, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "cge", destino := "asamblea-nacional", relacion := .control, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "cge", destino := "cne", relacion := .control, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "cge", destino := "consejo-judicatura", relacion := .control, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "cge", destino := "ep-emapa-sd", relacion := .control, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "cge", destino := "ep-epmt-sd", relacion := .control, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "cge", destino := "ep-petroecuador", relacion := .control, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "cge", destino := "gad-dmq-quito", relacion := .control, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "cge", destino := "gad-municipal-santo-domingo", relacion := .control, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "cge", destino := "gad-provincial-santo-domingo-tsachilas", relacion := .control, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "cge", destino := "iess", relacion := .control, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "cge", destino := "presidencia-republica", relacion := .control, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "cgreg-galapagos", destino := "presidencia-republica", relacion := .jurisdiccion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "cne", destino := "tce", relacion := .coordinacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "cne", destino := "tce", relacion := .jurisdiccion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "comisiones-especializadas-asamblea", destino := "asamblea-nacional", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "consejo-comunicacion", destino := "presidencia-republica", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "consejo-judicatura", destino := "corte-nacional-justicia", relacion := .coordinacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "consejo-judicatura", destino := "organos-auxiliares-judiciales", relacion := .control, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "consejos-nacionales-igualdad", destino := "ministerio-trabajo-desarrollo-humano", relacion := .coordinacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "corte-constitucional", destino := "asamblea-nacional", relacion := .control, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "corte-constitucional", destino := "presidencia-republica", relacion := .control, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "corte-nacional-justicia", destino := "corte-constitucional", relacion := .jurisdiccion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "cortes-provinciales-justicia", destino := "corte-nacional-justicia", relacion := .jurisdiccion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "cpccs", destino := "cge", relacion := .coordinacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "cpccs", destino := "defensoria-del-pueblo", relacion := .coordinacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "cte", destino := "ministerio-infraestructura-tecnologia", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "dinardap", destino := "ministerio-infraestructura-tecnologia", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "extinta-agencia-de-garantia-de-depositos", destino := "cosede", relacion := .sucesion, bitemporal := { validezDesde := 20081231, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-arch", destino := "arcernnr", relacion := .sucesion, bitemporal := { validezDesde := 20200522, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-arconel", destino := "arcernnr", relacion := .sucesion, bitemporal := { validezDesde := 20200522, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-banco-ecuatoriano-de-la-vivienda", destino := "bde", relacion := .sucesion, bitemporal := { validezDesde := 20140912, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-banco-nacional-de-fomento", destino := "banecuador", relacion := .sucesion, bitemporal := { validezDesde := 20150601, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-ceaaces", destino := "caces", relacion := .sucesion, bitemporal := { validezDesde := 20180802, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-cedege", destino := "ministerio-ambiente-energia", relacion := .sucesion, bitemporal := { validezDesde := 20091005, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-cnrh", destino := "ministerio-ambiente-energia", relacion := .sucesion, bitemporal := { validezDesde := 20080527, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-codenpe-codae-codepmoc", destino := "consejos-nacionales-igualdad", relacion := .sucesion, bitemporal := { validezDesde := 20140701, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-comexi", destino := "ministerio-desarrollo-economico-productivo", relacion := .sucesion, bitemporal := { validezDesde := 20101229, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-comision-de-control-civico", destino := "cpccs", relacion := .sucesion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-comision-de-transito-del-guayas", destino := "cte", relacion := .sucesion, bitemporal := { validezDesde := 20110329, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-conade", destino := "secretaria-general-administracion-publica", relacion := .sucesion, bitemporal := { validezDesde := 19980811, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-conam", destino := "secretaria-general-administracion-publica", relacion := .sucesion, bitemporal := { validezDesde := 20070222, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-conamu", destino := "consejos-nacionales-igualdad", relacion := .sucesion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-conartel", destino := "arcotel", relacion := .sucesion, bitemporal := { validezDesde := 20090813, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-conatel", destino := "arcotel", relacion := .sucesion, bitemporal := { validezDesde := 20150218, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-conazofra", destino := "ministerio-desarrollo-economico-productivo", relacion := .sucesion, bitemporal := { validezDesde := 20101229, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-conea", destino := "caces", relacion := .sucesion, bitemporal := { validezDesde := 20101012, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-conelec", destino := "arcernnr", relacion := .sucesion, bitemporal := { validezDesde := 20150116, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-conesup", destino := "ces", relacion := .sucesion, bitemporal := { validezDesde := 20101012, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-congreso-nacional", destino := "asamblea-nacional", relacion := .sucesion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-consejo-de-seguridad-nacional", destino := "ministerio-defensa-nacional", relacion := .sucesion, bitemporal := { validezDesde := 20090928, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-consejo-nacional-de-discapacidades", destino := "consejos-nacionales-igualdad", relacion := .sucesion, bitemporal := { validezDesde := 20140701, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-consejo-nacional-de-la-judicatura", destino := "consejo-judicatura", relacion := .sucesion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-consejo-nacional-de-la-ninez-y-adolescencia", destino := "consejos-nacionales-igualdad", relacion := .sucesion, bitemporal := { validezDesde := 20140701, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-consejo-nacional-de-transito", destino := "ant", relacion := .sucesion, bitemporal := { validezDesde := 20080807, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-consejo-nacional-de-valores", destino := "jprf", relacion := .sucesion, bitemporal := { validezDesde := 20140520, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-consejo-provincial-de-galapagos-ingala", destino := "cgreg-galapagos", relacion := .sucesion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-consep", destino := "ministerio-salud-publica", relacion := .sucesion, bitemporal := { validezDesde := 20151026, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-cordicom", destino := "consejo-comunicacion", relacion := .sucesion, bitemporal := { validezDesde := 20190220, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-corporacion-aduanera-ecuatoriana", destino := "senae", relacion := .sucesion, bitemporal := { validezDesde := 20101229, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-corte-suprema-de-justicia", destino := "corte-nacional-justicia", relacion := .sucesion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-cortes-superiores", destino := "cortes-provinciales-justicia", relacion := .sucesion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-crea", destino := "secretaria-general-administracion-publica", relacion := .sucesion, bitemporal := { validezDesde := 20090508, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-diputados", destino := "asamblea-nacional", relacion := .sucesion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-direccion-general-de-rentas", destino := "sri", relacion := .sucesion, bitemporal := { validezDesde := 19971202, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-direccion-nacional-de-hidrocarburos", destino := "arcernnr", relacion := .sucesion, bitemporal := { validezDesde := 20100727, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-direccion-nacional-de-rehabilitacion-social", destino := "snai", relacion := .sucesion, bitemporal := { validezDesde := 20181114, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-iece-ifth", destino := "ministerio-educacion-deporte-cultura", relacion := .sucesion, bitemporal := { validezDesde := 20200508, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-iepi", destino := "senadi", relacion := .sucesion, bitemporal := { validezDesde := 20180418, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-ierac", destino := "ministerio-desarrollo-economico-productivo", relacion := .sucesion, bitemporal := { validezDesde := 19940614, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-incop", destino := "sercop", relacion := .sucesion, bitemporal := { validezDesde := 20131014, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-inda", destino := "ministerio-desarrollo-economico-productivo", relacion := .sucesion, bitemporal := { validezDesde := 20100528, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-inefan", destino := "ministerio-ambiente-energia", relacion := .sucesion, bitemporal := { validezDesde := 20000818, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-inerhi", destino := "ministerio-ambiente-energia", relacion := .sucesion, bitemporal := { validezDesde := 20140806, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-innfa-infa", destino := "ministerio-trabajo-desarrollo-humano", relacion := .sucesion, bitemporal := { validezDesde := 20121101, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-junta-bancaria", destino := "jprf", relacion := .sucesion, bitemporal := { validezDesde := 20140912, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-junta-de-defensa-nacional", destino := "ministerio-defensa-nacional", relacion := .sucesion, bitemporal := { validezDesde := 20090101, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-junta-monetaria", destino := "jprm", relacion := .sucesion, bitemporal := { validezDesde := 19920507, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-junta-nacional-de-planificacion", destino := "secretaria-general-administracion-publica", relacion := .sucesion, bitemporal := { validezDesde := 19790810, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-juntas-de-politica-2014-2021", destino := "jprf", relacion := .sucesion, bitemporal := { validezDesde := 20251013, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-juntas-de-regulacion-2008-2014", destino := "jprf", relacion := .sucesion, bitemporal := { validezDesde := 20140912, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-miduvi", destino := "ministerio-infraestructura-tecnologia", relacion := .sucesion, bitemporal := { validezDesde := 20250815, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-mies", destino := "ministerio-trabajo-desarrollo-humano", relacion := .sucesion, bitemporal := { validezDesde := 20260624, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-ministerio-de-agricultura", destino := "ministerio-desarrollo-economico-productivo", relacion := .sucesion, bitemporal := { validezDesde := 20260624, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-ministerio-de-bienestar-social", destino := "ministerio-trabajo-desarrollo-humano", relacion := .sucesion, bitemporal := { validezDesde := 20070829, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-ministerio-de-cultura-y-deporte", destino := "ministerio-educacion-deporte-cultura", relacion := .sucesion, bitemporal := { validezDesde := 20250815, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-ministerio-de-economia-y-finanzas", destino := "ministerio-desarrollo-economico-productivo", relacion := .sucesion, bitemporal := { validezDesde := 20260624, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-ministerio-de-educacion", destino := "ministerio-educacion-deporte-cultura", relacion := .sucesion, bitemporal := { validezDesde := 20250815, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-ministerio-de-educacion-y-cultura", destino := "ministerio-educacion-deporte-cultura", relacion := .sucesion, bitemporal := { validezDesde := 20070214, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-ministerio-de-electricidad", destino := "ministerio-ambiente-energia", relacion := .sucesion, bitemporal := { validezDesde := 20240111, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-ministerio-de-energia-y-minas", destino := "ministerio-ambiente-energia", relacion := .sucesion, bitemporal := { validezDesde := 20250814, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-ministerio-de-finanzas", destino := "ministerio-desarrollo-economico-productivo", relacion := .sucesion, bitemporal := { validezDesde := 20170524, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-ministerio-de-gobierno-y-policia", destino := "ministerio-gobierno", relacion := .sucesion, bitemporal := { validezDesde := 20100714, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-ministerio-de-industrias-y-comercio-exterior", destino := "ministerio-desarrollo-economico-productivo", relacion := .sucesion, bitemporal := { validezDesde := 20181114, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-ministerio-de-justicia", destino := "ministerio-gobierno", relacion := .sucesion, bitemporal := { validezDesde := 20250815, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-ministerio-de-relaciones-laborales", destino := "ministerio-trabajo-desarrollo-humano", relacion := .sucesion, bitemporal := { validezDesde := 20141126, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-ministerio-de-trabajo-y-empleo", destino := "ministerio-trabajo-desarrollo-humano", relacion := .sucesion, bitemporal := { validezDesde := 20090824, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-ministerio-de-transporte-y-obras-publicas", destino := "ministerio-infraestructura-tecnologia", relacion := .sucesion, bitemporal := { validezDesde := 20260624, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-ministerio-de-turismo", destino := "ministerio-desarrollo-economico-productivo", relacion := .sucesion, bitemporal := { validezDesde := 20250814, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-ministerio-del-ambiente", destino := "ministerio-ambiente-energia", relacion := .sucesion, bitemporal := { validezDesde := 20250814, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-ministerio-del-trabajo", destino := "ministerio-trabajo-desarrollo-humano", relacion := .sucesion, bitemporal := { validezDesde := 20260624, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-ministerio-produccion-comercio-exterior", destino := "ministerio-desarrollo-economico-productivo", relacion := .sucesion, bitemporal := { validezDesde := 20260624, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-ministerio-publico", destino := "fiscalia-general-estado", relacion := .sucesion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-ministerio-recursos-naturales-no-renovables", destino := "ministerio-ambiente-energia", relacion := .sucesion, bitemporal := { validezDesde := 20250814, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-ministerios-coordinadores", destino := "ministerio-desarrollo-economico-productivo", relacion := .sucesion, bitemporal := { validezDesde := 20170524, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-mintel", destino := "ministerio-infraestructura-tecnologia", relacion := .sucesion, bitemporal := { validezDesde := 20260624, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-odeplan", destino := "secretaria-general-administracion-publica", relacion := .sucesion, bitemporal := { validezDesde := 20040220, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-secretaria-nacional-de-planificacion", destino := "secretaria-general-administracion-publica", relacion := .sucesion, bitemporal := { validezDesde := 20250815, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-secretaria-pueblos-y-nacionalidades", destino := "ministerio-trabajo-desarrollo-humano", relacion := .sucesion, bitemporal := { validezDesde := 20260624, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-secretaria-tecnica-de-drogas", destino := "ministerio-salud-publica", relacion := .sucesion, bitemporal := { validezDesde := 20180504, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-senagua", destino := "ministerio-ambiente-energia", relacion := .sucesion, bitemporal := { validezDesde := 20200304, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-senatel", destino := "arcotel", relacion := .sucesion, bitemporal := { validezDesde := 20150218, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-senescyt", destino := "ministerio-educacion-deporte-cultura", relacion := .sucesion, bitemporal := { validezDesde := 20250815, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-senplades", destino := "secretaria-general-administracion-publica", relacion := .sucesion, bitemporal := { validezDesde := 20190513, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-senres-senda-oscidi-conarem", destino := "ministerio-trabajo-desarrollo-humano", relacion := .sucesion, bitemporal := { validezDesde := 20101006, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-sesa", destino := "agrocalidad", relacion := .sucesion, bitemporal := { validezDesde := 20081202, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-supercom", destino := "consejo-comunicacion", relacion := .sucesion, bitemporal := { validezDesde := 20190220, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-superintendencia-de-bancos-y-seguros", destino := "superintendencia-bancos", relacion := .sucesion, bitemporal := { validezDesde := 20140912, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-superintendencia-de-companias-y-valores", destino := "superintendencia-companias-valores-seguros", relacion := .sucesion, bitemporal := { validezDesde := 20140912, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-superintendencia-de-control-del-poder-de-mercado", destino := "superintendencia-competencia-economica", relacion := .sucesion, bitemporal := { validezDesde := 20230516, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-supertel", destino := "arcotel", relacion := .sucesion, bitemporal := { validezDesde := 20150218, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-tribunal-constitucional", destino := "corte-constitucional", relacion := .sucesion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-tribunal-distrital-fiscal", destino := "tribunales-juzgados", relacion := .sucesion, bitemporal := { validezDesde := 20090309, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-tribunal-supremo-electoral", destino := "cne", relacion := .sucesion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "extinta-vigilancia-aduanera", destino := "senae", relacion := .sucesion, bitemporal := { validezDesde := 20170621, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "instituciones-suprimidas-ro" } },
  { origen := "fiscalia-general-estado", destino := "defensoria-publica", relacion := .coordinacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "fuerzas-armadas", destino := "ministerio-defensa-nacional", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "gad-dmq-quito", destino := "ep-epmaps", relacion := .delegacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "gad-dmq-quito", destino := "ep-epmmop", relacion := .delegacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "gad-dmq-quito", destino := "presidencia-republica", relacion := .coordinacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "gad-municipal-cuenca", destino := "ep-etapa-cuenca", relacion := .delegacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "gad-municipal-cuenca", destino := "presidencia-republica", relacion := .coordinacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "gad-municipal-guayaquil", destino := "ep-segura-gye", relacion := .delegacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "gad-municipal-guayaquil", destino := "presidencia-republica", relacion := .coordinacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "gad-municipal-regimen-general", destino := "gad-provincial-regimen-general", relacion := .jurisdiccion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "gad-municipal-santo-domingo", destino := "ep-emapa-sd", relacion := .delegacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "gad-municipal-santo-domingo", destino := "ep-epmt-sd", relacion := .delegacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "gad-municipal-santo-domingo", destino := "gad-provincial-santo-domingo-tsachilas", relacion := .jurisdiccion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "gad-municipal-santo-domingo", destino := "presidencia-republica", relacion := .coordinacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "gad-parroquial-rural", destino := "gad-municipal-regimen-general", relacion := .jurisdiccion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "gad-provincial-santo-domingo-tsachilas", destino := "gad-municipal-santo-domingo", relacion := .coordinacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "gad-provincial-santo-domingo-tsachilas", destino := "presidencia-republica", relacion := .coordinacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "inec", destino := "secretaria-general-administracion-publica", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "inen", destino := "ministerio-desarrollo-economico-productivo", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "jprf", destino := "superintendencia-bancos", relacion := .competencia, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "jprm", destino := "banco-central-ecuador", relacion := .competencia, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "justicia-indigena", destino := "corte-constitucional", relacion := .jurisdiccion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "ministerio-ambiente-energia", destino := "ep-celec", relacion := .competencia, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "ministerio-ambiente-energia", destino := "ep-cnel", relacion := .competencia, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "ministerio-ambiente-energia", destino := "ep-enami", relacion := .competencia, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "ministerio-ambiente-energia", destino := "ep-petroecuador", relacion := .competencia, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "ministerio-ambiente-energia", destino := "presidencia-republica", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "ministerio-defensa-nacional", destino := "presidencia-republica", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "ministerio-desarrollo-economico-productivo", destino := "cosede", relacion := .competencia, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "ministerio-desarrollo-economico-productivo", destino := "presidencia-republica", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "ministerio-desarrollo-economico-productivo", destino := "sri", relacion := .competencia, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "ministerio-educacion-deporte-cultura", destino := "presidencia-republica", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "ministerio-gobierno", destino := "presidencia-republica", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "ministerio-infraestructura-tecnologia", destino := "ep-cnt", relacion := .competencia, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "ministerio-infraestructura-tecnologia", destino := "presidencia-republica", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "ministerio-interior", destino := "presidencia-republica", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "ministerio-relaciones-exteriores", destino := "presidencia-republica", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "ministerio-salud-publica", destino := "presidencia-republica", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "ministerio-trabajo-desarrollo-humano", destino := "presidencia-republica", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "policia-nacional", destino := "ministerio-interior", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "presidencia-republica", destino := "ep-celec", relacion := .delegacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "presidencia-republica", destino := "ep-cnel", relacion := .delegacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "presidencia-republica", destino := "ep-cnt", relacion := .delegacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "presidencia-republica", destino := "ep-enami", relacion := .delegacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "presidencia-republica", destino := "ep-flopec", relacion := .delegacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "presidencia-republica", destino := "ep-petroecuador", relacion := .delegacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "presidencia-republica", destino := "vicepresidencia-republica", relacion := .delegacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "regimen-especial-cti", destino := "gad-provincial-regimen-general", relacion := .jurisdiccion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "registro-oficial", destino := "corte-constitucional", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "secretaria-general-administracion-publica", destino := "presidencia-republica", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "secretaria-gestion-riesgos", destino := "presidencia-republica", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "secretaria-juridica-presidencia", destino := "presidencia-republica", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "senadi", destino := "ministerio-educacion-deporte-cultura", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "senae", destino := "ministerio-desarrollo-economico-productivo", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "seps", destino := "conafips", relacion := .control, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "sercop", destino := "presidencia-republica", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "snai", destino := "ministerio-interior", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "sot", destino := "gad-dmq-quito", relacion := .control, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "sot", destino := "gad-municipal-cuenca", relacion := .control, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "sot", destino := "gad-municipal-guayaquil", relacion := .control, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "sot", destino := "gad-municipal-santo-domingo", relacion := .control, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "superintendencia-bancos", destino := "banecuador", relacion := .control, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "superintendencia-bancos", destino := "bde", relacion := .control, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "superintendencia-bancos", destino := "biess", relacion := .control, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "superintendencia-bancos", destino := "cfn", relacion := .control, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "superintendencia-bancos", destino := "iess", relacion := .control, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "tribunales-juzgados", destino := "cortes-provinciales-justicia", relacion := .jurisdiccion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "uafe", destino := "presidencia-republica", relacion := .adscripcion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "universidades-publicas", destino := "ep-universitarias", relacion := .delegacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } },
  { origen := "universidades-publicas", destino := "ministerio-educacion-deporte-cultura", relacion := .coordinacion, bitemporal := { validezDesde := 20081020, validezHasta := none, conocidoDesde := 20261215, conocidoHasta := none, fuenteConocimiento := "constitucion-2008-y-ro" } }
]

/-- Busca una institución por su identificador canónico. -/
def buscarInstitucion (id : String) : Option Institucion :=
  catalogoInstituciones.find? (fun i => i.id == id)

/-- Lista de IDs de instituciones ordenados estrictamente en UTF-8. -/
def idsInstituciones : List String :=
  catalogoInstituciones.map (·.id)

/-- Cuenta cuántas aristas tiene el grafo para un tipo de relación dado. -/
def contarRelacionesTipo (rels : List RelacionEstatal) (t : TipoRelacionEstatal) : Nat :=
  (rels.filter (fun r => r.relacion == t)).length

/-- Verifica que las 7 relaciones tipadas canónicas tienen al menos una arista real en el grafo. -/
def todasLas7RelacionesPresentes (rels : List RelacionEstatal) : Bool :=
  todosLosTiposRelacionEstatal.all (fun t => Nat.blt 0 (contarRelacionesTipo rels t))

/-- Verifica que todas las aristas de `relacionesEstatales` referencian IDs existentes,
    sin auto-bucles, con intervalos bitemporales válidos y con sucesiones apuntando a activas. -/
def relacionesIntegras (insts : List Institucion) (rels : List RelacionEstatal) : Bool :=
  let ids := insts.map (·.id)
  let activas := (insts.filter (fun i => i.estadoSubrogacion == .vigenteActiva)).map (·.id)
  rels.all fun r =>
    r.origen != r.destino &&
    ids.contains r.origen &&
    ids.contains r.destino &&
    intervaloBitemporalValido r.bitemporal &&
    (r.relacion != .sucesion || activas.contains r.destino)

/-- Verifica que el 100 % de las instituciones tienen intervalo bitemporal válido. -/
def catalogoBitemporalValido (insts : List Institucion) : Bool :=
  insts.all (fun i => intervaloBitemporalValido i.bitemporal)

/-- Recorre un subgrafo dirigido con combustible acotado; devuelve `true` si termina sin ciclos. -/
def cadenaSubgrafoAciclica (edges : List (String × String)) : Nat → List String → String → Bool
  | 0, _, _ => false
  | fuel + 1, visitados, actual =>
    if visitados.contains actual then false
    else
      let siguientes := (edges.filter (fun e => e.1 == actual)).map (·.2)
      siguientes.all (fun p => cadenaSubgrafoAciclica edges fuel (actual :: visitados) p)

/-- Verifica aciclicidad global de un subgrafo filtrado por predicado de relación. -/
def subgrafoAciclicoPor (insts : List Institucion) (rels : List RelacionEstatal)
    (pred : RelacionEstatal → Bool) : Bool :=
  let edges := (rels.filter pred).map (fun r => (r.origen, r.destino))
  insts.all (fun i => cadenaSubgrafoAciclica edges 16 [] i.id)

/-- Verifica aciclicidad estricta de los subgrafos jerárquicos/DAG (`adscripcion`, `delegacion` y `sucesion`). -/
def subgrafosDirigidosAciclicos (insts : List Institucion) (rels : List RelacionEstatal) : Bool :=
  subgrafoAciclicoPor insts rels (fun r => r.relacion == .adscripcion) &&
  subgrafoAciclicoPor insts rels (fun r => r.relacion == .delegacion) &&
  subgrafoAciclicoPor insts rels (fun r => r.relacion == .sucesion)

/-- Verdadero si todas las Empresas Públicas y Agencias Adscritas del catálogo
    cumplen prohibición de emitir peldaños 1–7, impuestos e infracciones legales. -/
def limitesEmpresasYAgenciasCumplidos (insts : List Institucion) : Bool :=
  let peldanosProhibidos : List Peldano425 := [
    .constitucion, .tratadoConvenioInternacional, .leyOrganica, .leyOrdinaria,
    .normaRegionalOrdenanzaDistrital, .decretoReglamento, .ordenanza
  ]
  insts.all fun i =>
    match i.tipo with
    | .empresaPublicaEjecutiva | .empresaPublicaGAD | .empresaPublicaUniversitaria | .entidadAdscritaAgencia =>
      peldanosProhibidos.all (fun p => !puedeEmitirPeldano i.tipo p) &&
      !puedeCrearImpuestosNacionales i.tipo &&
      !puedeTipificarInfraccionesLegales i.tipo
    | _ => true

/-- Verdadero si ninguna entidad extinta del catálogo posee potestad normativa activa. -/
def extintasSinPotestadActiva (insts : List Institucion) : Bool :=
  insts.all fun i =>
    if i.tipo == .entidadExtinta then
      i.estadoSubrogacion != .vigenteActiva && (peldanosEmitibles i.tipo).isEmpty
    else true

/-- Verdadero si toda entidad con `sucesora = some s` apunta a una institución activa existente. -/
def subrogacionesCoherentes (insts : List Institucion) : Bool :=
  insts.all fun i =>
    match i.sucesora with
    | none => true
    | some s =>
      match insts.find? (fun j => j.id == s) with
      | some tgt => tgt.estadoSubrogacion == .vigenteActiva
      | none => false

-- ============================================================================
-- 4. Teoremas certificados en el kernel de Lean 4
-- ============================================================================

theorem tipos_relacion_estatal_son_siete :
    todosLosTiposRelacionEstatal.length = 7 := by
  decide +kernel

theorem grafo_estatal_cubre_las_7_relaciones :
    todasLas7RelacionesPresentes relacionesEstatales = true := by
  decide +kernel

theorem catalogo_instituciones_conteo_exacto :
    catalogoInstituciones.length = 197 := by
  decide +kernel

theorem catalogo_instituciones_activas_y_extintas :
    (catalogoInstituciones.filter (fun i => i.estadoSubrogacion == .vigenteActiva)).length = 98 ∧
    (catalogoInstituciones.filter (fun i => i.tipo == .entidadExtinta)).length = 99 := by
  decide +kernel

theorem catalogo_instituciones_ids_ordenados_y_unicos :
    estrictamenteOrdenadaStr idsInstituciones = true := by
  decide +kernel

theorem catalogo_bitemporal_100pct_valido :
    catalogoBitemporalValido catalogoInstituciones = true := by
  decide +kernel

theorem relaciones_estatales_conteo_e_integridad :
    relacionesEstatales.length = 203 ∧
    relacionesIntegras catalogoInstituciones relacionesEstatales = true := by
  decide +kernel

theorem subgrafos_adscripcion_delegacion_sucesion_aciclicos :
    subgrafosDirigidosAciclicos catalogoInstituciones relacionesEstatales = true := by
  decide +kernel

theorem empresas_publicas_y_agencias_sin_potestad_peldanos_1_a_7 :
    limitesEmpresasYAgenciasCumplidos catalogoInstituciones = true := by
  decide +kernel

theorem extintas_sin_potestad_normativa_activa :
    extintasSinPotestadActiva catalogoInstituciones = true := by
  decide +kernel

theorem subrogaciones_apuntan_a_activas :
    subrogacionesCoherentes catalogoInstituciones = true := by
  decide +kernel

theorem empresa_publica_no_puede_crear_impuestos_ni_ordenanzas :
    puedeEmitirPeldano .empresaPublicaGAD .ordenanza = false ∧
    puedeEmitirPeldano .empresaPublicaEjecutiva .decretoReglamento = false ∧
    puedeCrearImpuestosNacionales .empresaPublicaEjecutiva = false ∧
    puedeCrearImpuestosNacionales .empresaPublicaGAD = false ∧
    puedeTipificarInfraccionesLegales .empresaPublicaEjecutiva = false := by
  decide +kernel

theorem agencia_adscrita_no_puede_emitir_ley_ni_reglamento :
    puedeEmitirPeldano .entidadAdscritaAgencia .leyOrganica = false ∧
    puedeEmitirPeldano .entidadAdscritaAgencia .leyOrdinaria = false ∧
    puedeEmitirPeldano .entidadAdscritaAgencia .decretoReglamento = false ∧
    puedeCrearImpuestosNacionales .entidadAdscritaAgencia = false := by
  decide +kernel

theorem ministerio_no_invade_competencia_exclusiva_gad_cantonal :
    (match buscarInstitucion "ministerio-infraestructura-tecnologia" with
    | some min =>
      !emisionInstitucionalValida min .acuerdoMinisterial .usoSueloTransitoAguaCantonal .ninguna true &&
      !puedeEmitirPeldano min.tipo .leyOrdinaria &&
      !puedeEmitirPeldano min.tipo .ordenanza
    | none => false) = true := by
  decide +kernel

theorem santo_domingo_gads_y_empresas_presentes_y_tipados :
    ((match buscarInstitucion "gad-provincial-santo-domingo-tsachilas" with
      | some g => g.tipo == .gadProvincial && puedeEmitirPeldano g.tipo .ordenanza
      | none => false) &&
    (match buscarInstitucion "gad-municipal-santo-domingo" with
      | some g => g.tipo == .gadMunicipalCantonal &&
                  emisionInstitucionalValida g .ordenanzaCantonal .usoSueloTransitoAguaCantonal .tasasContribucionesEspecialesGAD true
      | none => false) &&
    (match buscarInstitucion "ep-emapa-sd" with
      | some e => e.tipo == .empresaPublicaGAD && !puedeEmitirPeldano e.tipo .ordenanza
      | none => false) &&
    (match buscarInstitucion "ep-epmt-sd" with
      | some e => e.tipo == .empresaPublicaGAD && !puedeCrearImpuestosNacionales e.tipo
      | none => false)) = true := by
  decide +kernel

theorem contraloria_controla_todas_instituciones_activas_art225 :
    catalogoInstituciones.all (fun i =>
      if i.estadoSubrogacion == .vigenteActiva then sujetaAControlCGE i else !sujetaAControlCGE i) = true := by
  decide +kernel

theorem superintendencias_sin_potestad_legislativa :
    puedeEmitirPeldano .superintendencia .leyOrganica = false ∧
    puedeEmitirPeldano .superintendencia .leyOrdinaria = false ∧
    puedeEmitirPeldano .superintendencia .decretoReglamento = false ∧
    puedeTipificarInfraccionesLegales .superintendencia = false := by
  decide +kernel

theorem entidad_extinta_emision_siempre_invalida :
    (match buscarInstitucion "extinta-congreso-nacional" with
    | some ext =>
      !emisionInstitucionalValida ext .leyOrdinaria .planificacionNacional .ninguna true
    | none => false) = true := by
  decide +kernel

theorem pge_y_vicepresidencia_sin_potestad_constitucional_ni_reglamentaria :
    ((match buscarInstitucion "procuraduria-general-estado" with
      | some pge =>
        !puedeEmitirPeldano pge.tipo .constitucion &&
        !emisionInstitucionalValida pge .sentenciaCC .controlConstitucional .ninguna true
      | none => false) &&
    (match buscarInstitucion "vicepresidencia-republica" with
      | some vp => !puedeEmitirPeldano vp.tipo .decretoReglamento
      | none => false) &&
    (match buscarInstitucion "corte-constitucional" with
      | some cc =>
        emisionInstitucionalValida cc .sentenciaCC .controlConstitucional .ninguna true &&
        !emisionInstitucionalValida cc .constitucion .controlConstitucional .ninguna true
      | none => false)) = true := by
  decide +kernel

end LeyesEc.Instituciones
