import LeyesEc.Jerarquia

/-!
# LeyesEc.Instituciones — Taxonomía y Jerarquía del Estado Ecuatoriano (Art. 225 CRE)

Generado deterministamente por `scripts/generar_instituciones_estado.py` a partir de la
arquitectura constitucional del Art. 225 CRE, COOTAD, LOEP y `lean/datos/instituciones_suprimidas.json`.
No editar a mano.

Formalización pura en Lean 4.36.0 (sin Mathlib, pruebas completas verificadas por el kernel sin axiomas personalizados):
- `197` instituciones tipadas (`98` activas + `99` extintas/subrogadas).
- `188` relaciones orgánicas verificadas (dependencia jerárquica, adscripción,
  rectoría sectorial, control/supervisión, autonomía constitucional/GAD, creación de
  empresas públicas y subrogación legal).
- Vínculo formal en kernel `Institucion → List Peldano425` con teoremas sobre:
  - Límites de Empresas Públicas y Agencias Adscritas (0 potestad de peldaños 1–7,
    0 potestad tributaria ni sancionatoria reservada a ley).
  - Separación de funciones y autonomía de GADs (incl. Santo Domingo cantonal y provincial,
    Quito, Guayaquil, Cuenca y Galápagos).
  - Aciclicidad estricta del grafo de dependencia jerárquica y adscripción.
  - Consistencia de control de Contraloría y Superintendencias.
  - Invalidez normativa de entidades extintas sin subrogación.
-/

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Instituciones

open LeyesEc
open LeyesEc.Jerarquia

-- ============================================================================
-- 1. Taxonomía constitucional del Sector Público (Art. 225 CRE)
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

/-- Tipo de relación orgánica en el grafo del Estado ecuatoriano. -/
inductive TipoRelacionOrganica where
  | dependenciaJerarquica
  | adscripcion
  | rectoriaSectorial
  | controlYSupervision
  | autonomiaConstitucional
  | autonomiaGAD
  | creacionEmpresaPublica
  | subrogacionLegal
  deriving DecidableEq, Repr, BEq

/-- Registro formal de una institución del Estado ecuatoriano. -/
structure Institucion where
  id : String
  art225 : SectorPublicoArt225
  funcion : FuncionEstado
  tipo : TipoInstitucion
  nivelCompetencia : NivelCompetencia
  estadoSubrogacion : EstadoSubrogacion
  sucesora : Option String
  deriving DecidableEq, Repr, BEq

/-- Arista dirigida del grafo orgánico del Estado ecuatoriano. -/
structure RelacionOrganica where
  origen : String
  destino : String
  relacion : TipoRelacionOrganica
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
-- 3. Catálogo completo del Estado Ecuatoriano y Grafo de Relaciones Orgánicas
-- ============================================================================

/-- Catálogo canónico de `197` instituciones (`98` activas + `99` extintas/subrogadas). -/
def catalogoInstituciones : List Institucion := [
  { id := "agrocalidad", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "ant", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "arcernnr", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "arcotel", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "arcsa", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "asamblea-nacional", art225 := .num1_organismosDependenciasFunciones, funcion := .legislativa, tipo := .organoLegislativo, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "banco-central-ecuador", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .autonomoConstitucional, tipo := .autoridadMonetariaFinanciera, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "banecuador", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .bancaPublica, tipo := .bancaPublica, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "bde", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .bancaPublica, tipo := .bancaPublica, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "biess", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .sistemaSeguridadSocial, tipo := .institucionSeguridadSocial, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "caces", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .educacionSuperiorPublica, tipo := .organismoEducacionSuperior, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "cal-asamblea", art225 := .num1_organismosDependenciasFunciones, funcion := .legislativa, tipo := .organoInternoLegislativo, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "ces", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .educacionSuperiorPublica, tipo := .organismoEducacionSuperior, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "cfn", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .bancaPublica, tipo := .bancaPublica, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "cge", art225 := .num1_organismosDependenciasFunciones, funcion := .transparenciaYControlSocial, tipo := .organoTransparenciaControl, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "cgreg-galapagos", art225 := .num2_regimenAutonomoDescentralizado, funcion := .regimenEspecialTerritorial, tipo := .regimenEspecial, nivelCompetencia := .provincialExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "cne", art225 := .num1_organismosDependenciasFunciones, funcion := .electoral, tipo := .organoElectoral, nivelCompetencia := .autonomiaConstitucional, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "comisiones-especializadas-asamblea", art225 := .num1_organismosDependenciasFunciones, funcion := .legislativa, tipo := .organoInternoLegislativo, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "conafips", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .bancaPublica, tipo := .bancaPublica, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "consejo-comunicacion", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "consejo-judicatura", art225 := .num1_organismosDependenciasFunciones, funcion := .judicialYJusticiaIndigena, tipo := .consejoJudicatura, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "consejos-nacionales-igualdad", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .autonomoConstitucional, tipo := .consejoIgualdad, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "corte-constitucional", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .autonomoConstitucional, tipo := .corteConstitucional, nivelCompetencia := .autonomiaConstitucional, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "corte-nacional-justicia", art225 := .num1_organismosDependenciasFunciones, funcion := .judicialYJusticiaIndigena, tipo := .corteTribunalJudicial, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "cortes-provinciales-justicia", art225 := .num1_organismosDependenciasFunciones, funcion := .judicialYJusticiaIndigena, tipo := .corteTribunalJudicial, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "cosede", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "cpccs", art225 := .num1_organismosDependenciasFunciones, funcion := .transparenciaYControlSocial, tipo := .organoTransparenciaControl, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "cte", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "defensoria-del-pueblo", art225 := .num1_organismosDependenciasFunciones, funcion := .transparenciaYControlSocial, tipo := .organoTransparenciaControl, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "defensoria-publica", art225 := .num1_organismosDependenciasFunciones, funcion := .judicialYJusticiaIndigena, tipo := .organoAutonomoJudicial, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "dinardap", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "ep-celec", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .empresaPublica, tipo := .empresaPublicaEjecutiva, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "ep-cnel", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .empresaPublica, tipo := .empresaPublicaEjecutiva, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "ep-cnt", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .empresaPublica, tipo := .empresaPublicaEjecutiva, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "ep-emapa-sd", art225 := .num4_personasJuridicasCreadasPorActoNormativoGAD, funcion := .empresaPublica, tipo := .empresaPublicaGAD, nivelCompetencia := .cantonalExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "ep-enami", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .empresaPublica, tipo := .empresaPublicaEjecutiva, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "ep-epmaps", art225 := .num4_personasJuridicasCreadasPorActoNormativoGAD, funcion := .empresaPublica, tipo := .empresaPublicaGAD, nivelCompetencia := .cantonalExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "ep-epmmop", art225 := .num4_personasJuridicasCreadasPorActoNormativoGAD, funcion := .empresaPublica, tipo := .empresaPublicaGAD, nivelCompetencia := .cantonalExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "ep-epmt-sd", art225 := .num4_personasJuridicasCreadasPorActoNormativoGAD, funcion := .empresaPublica, tipo := .empresaPublicaGAD, nivelCompetencia := .cantonalExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "ep-etapa-cuenca", art225 := .num4_personasJuridicasCreadasPorActoNormativoGAD, funcion := .empresaPublica, tipo := .empresaPublicaGAD, nivelCompetencia := .cantonalExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "ep-flopec", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .empresaPublica, tipo := .empresaPublicaEjecutiva, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "ep-petroecuador", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .empresaPublica, tipo := .empresaPublicaEjecutiva, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "ep-segura-gye", art225 := .num4_personasJuridicasCreadasPorActoNormativoGAD, funcion := .empresaPublica, tipo := .empresaPublicaGAD, nivelCompetencia := .cantonalExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "ep-universitarias", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .empresaPublica, tipo := .empresaPublicaUniversitaria, nivelCompetencia := .concurrente, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "extinta-agencia-de-garantia-de-depositos", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionParcial, sucesora := some "cosede" },
  { id := "extinta-arch", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "arcernnr" },
  { id := "extinta-arconel", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "arcernnr" },
  { id := "extinta-banco-ecuatoriano-de-la-vivienda", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionParcial, sucesora := some "bde" },
  { id := "extinta-banco-nacional-de-fomento", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "banecuador" },
  { id := "extinta-ceaaces", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "caces" },
  { id := "extinta-cedege", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-ambiente-energia" },
  { id := "extinta-cnrh", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-ambiente-energia" },
  { id := "extinta-codenpe-codae-codepmoc", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "consejos-nacionales-igualdad" },
  { id := "extinta-comexi", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-desarrollo-economico-productivo" },
  { id := "extinta-comision-de-control-civico", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "cpccs" },
  { id := "extinta-comision-de-transito-del-guayas", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "cte" },
  { id := "extinta-conade", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "secretaria-general-administracion-publica" },
  { id := "extinta-conam", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "secretaria-general-administracion-publica" },
  { id := "extinta-conamu", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "consejos-nacionales-igualdad" },
  { id := "extinta-conartel", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "arcotel" },
  { id := "extinta-conatel", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "arcotel" },
  { id := "extinta-conazofra", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-desarrollo-economico-productivo" },
  { id := "extinta-conea", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "caces" },
  { id := "extinta-conelec", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "arcernnr" },
  { id := "extinta-conesup", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ces" },
  { id := "extinta-congreso-nacional", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "asamblea-nacional" },
  { id := "extinta-consejo-de-seguridad-nacional", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionParcial, sucesora := some "ministerio-defensa-nacional" },
  { id := "extinta-consejo-nacional-de-discapacidades", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "consejos-nacionales-igualdad" },
  { id := "extinta-consejo-nacional-de-la-judicatura", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "consejo-judicatura" },
  { id := "extinta-consejo-nacional-de-la-ninez-y-adolescencia", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "consejos-nacionales-igualdad" },
  { id := "extinta-consejo-nacional-de-transito", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ant" },
  { id := "extinta-consejo-nacional-de-valores", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "jprf" },
  { id := "extinta-consejo-provincial-de-galapagos-ingala", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "cgreg-galapagos" },
  { id := "extinta-consep", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionParcial, sucesora := some "ministerio-salud-publica" },
  { id := "extinta-cordicom", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "consejo-comunicacion" },
  { id := "extinta-corporacion-aduanera-ecuatoriana", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "senae" },
  { id := "extinta-corte-suprema-de-justicia", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "corte-nacional-justicia" },
  { id := "extinta-cortes-superiores", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "cortes-provinciales-justicia" },
  { id := "extinta-crea", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "secretaria-general-administracion-publica" },
  { id := "extinta-diputados", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "asamblea-nacional" },
  { id := "extinta-direccion-general-de-rentas", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "sri" },
  { id := "extinta-direccion-nacional-de-hidrocarburos", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "arcernnr" },
  { id := "extinta-direccion-nacional-de-rehabilitacion-social", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "snai" },
  { id := "extinta-fondo-de-solidaridad", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vacioSubrogacion, sucesora := none },
  { id := "extinta-iece-ifth", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-educacion-deporte-cultura" },
  { id := "extinta-iepi", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "senadi" },
  { id := "extinta-ierac", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-desarrollo-economico-productivo" },
  { id := "extinta-incop", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "sercop" },
  { id := "extinta-inda", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-desarrollo-economico-productivo" },
  { id := "extinta-inecel", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vacioSubrogacion, sucesora := none },
  { id := "extinta-inefan", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-ambiente-energia" },
  { id := "extinta-inerhi", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-ambiente-energia" },
  { id := "extinta-innfa-infa", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-trabajo-desarrollo-humano" },
  { id := "extinta-junta-bancaria", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "jprf" },
  { id := "extinta-junta-de-defensa-nacional", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-defensa-nacional" },
  { id := "extinta-junta-monetaria", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "jprm" },
  { id := "extinta-junta-nacional-de-planificacion", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "secretaria-general-administracion-publica" },
  { id := "extinta-juntas-de-politica-2014-2021", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "jprf" },
  { id := "extinta-juntas-de-regulacion-2008-2014", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "jprf" },
  { id := "extinta-miduvi", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-infraestructura-tecnologia" },
  { id := "extinta-mies", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-trabajo-desarrollo-humano" },
  { id := "extinta-ministerio-de-agricultura", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-desarrollo-economico-productivo" },
  { id := "extinta-ministerio-de-bienestar-social", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-trabajo-desarrollo-humano" },
  { id := "extinta-ministerio-de-cultura-y-deporte", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-educacion-deporte-cultura" },
  { id := "extinta-ministerio-de-economia-y-finanzas", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-desarrollo-economico-productivo" },
  { id := "extinta-ministerio-de-educacion", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-educacion-deporte-cultura" },
  { id := "extinta-ministerio-de-educacion-y-cultura", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-educacion-deporte-cultura" },
  { id := "extinta-ministerio-de-electricidad", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-ambiente-energia" },
  { id := "extinta-ministerio-de-energia-y-minas", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-ambiente-energia" },
  { id := "extinta-ministerio-de-finanzas", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-desarrollo-economico-productivo" },
  { id := "extinta-ministerio-de-gobierno-y-policia", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionParcial, sucesora := some "ministerio-gobierno" },
  { id := "extinta-ministerio-de-industrias-y-comercio-exterior", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-desarrollo-economico-productivo" },
  { id := "extinta-ministerio-de-justicia", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionParcial, sucesora := some "ministerio-gobierno" },
  { id := "extinta-ministerio-de-relaciones-laborales", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-trabajo-desarrollo-humano" },
  { id := "extinta-ministerio-de-trabajo-y-empleo", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-trabajo-desarrollo-humano" },
  { id := "extinta-ministerio-de-transporte-y-obras-publicas", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-infraestructura-tecnologia" },
  { id := "extinta-ministerio-de-turismo", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-desarrollo-economico-productivo" },
  { id := "extinta-ministerio-del-ambiente", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-ambiente-energia" },
  { id := "extinta-ministerio-del-trabajo", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-trabajo-desarrollo-humano" },
  { id := "extinta-ministerio-produccion-comercio-exterior", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-desarrollo-economico-productivo" },
  { id := "extinta-ministerio-publico", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "fiscalia-general-estado" },
  { id := "extinta-ministerio-recursos-naturales-no-renovables", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-ambiente-energia" },
  { id := "extinta-ministerios-coordinadores", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionParcial, sucesora := some "ministerio-desarrollo-economico-productivo" },
  { id := "extinta-mintel", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-infraestructura-tecnologia" },
  { id := "extinta-odeplan", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "secretaria-general-administracion-publica" },
  { id := "extinta-secretaria-nacional-de-planificacion", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "secretaria-general-administracion-publica" },
  { id := "extinta-secretaria-pueblos-y-nacionalidades", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-trabajo-desarrollo-humano" },
  { id := "extinta-secretaria-tecnica-de-drogas", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionParcial, sucesora := some "ministerio-salud-publica" },
  { id := "extinta-senagua", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-ambiente-energia" },
  { id := "extinta-senatel", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "arcotel" },
  { id := "extinta-senescyt", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-educacion-deporte-cultura" },
  { id := "extinta-senplades", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "secretaria-general-administracion-publica" },
  { id := "extinta-senres-senda-oscidi-conarem", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "ministerio-trabajo-desarrollo-humano" },
  { id := "extinta-sesa", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "agrocalidad" },
  { id := "extinta-supercom", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionParcial, sucesora := some "consejo-comunicacion" },
  { id := "extinta-superintendencia-de-bancos-y-seguros", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionParcial, sucesora := some "superintendencia-bancos" },
  { id := "extinta-superintendencia-de-companias-y-valores", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "superintendencia-companias-valores-seguros" },
  { id := "extinta-superintendencia-de-control-del-poder-de-mercado", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "superintendencia-competencia-economica" },
  { id := "extinta-supertel", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "arcotel" },
  { id := "extinta-tribunal-constitucional", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "corte-constitucional" },
  { id := "extinta-tribunal-distrital-fiscal", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "tribunales-juzgados" },
  { id := "extinta-tribunal-supremo-electoral", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionParcial, sucesora := some "cne" },
  { id := "extinta-vigilancia-aduanera", art225 := .extintaSubrogada, funcion := .extinta, tipo := .entidadExtinta, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .subrogacionExpresa, sucesora := some "senae" },
  { id := "fiscalia-general-estado", art225 := .num1_organismosDependenciasFunciones, funcion := .judicialYJusticiaIndigena, tipo := .organoAutonomoJudicial, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "fuerzas-armadas", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .fuerzaPublica, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "gad-dmq-quito", art225 := .num2_regimenAutonomoDescentralizado, funcion := .gobiernoAutonomoDescentralizado, tipo := .gadDistritoMetropolitano, nivelCompetencia := .cantonalExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "gad-municipal-cuenca", art225 := .num2_regimenAutonomoDescentralizado, funcion := .gobiernoAutonomoDescentralizado, tipo := .gadMunicipalCantonal, nivelCompetencia := .cantonalExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "gad-municipal-guayaquil", art225 := .num2_regimenAutonomoDescentralizado, funcion := .gobiernoAutonomoDescentralizado, tipo := .gadMunicipalCantonal, nivelCompetencia := .cantonalExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "gad-municipal-regimen-general", art225 := .num2_regimenAutonomoDescentralizado, funcion := .gobiernoAutonomoDescentralizado, tipo := .gadMunicipalCantonal, nivelCompetencia := .cantonalExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "gad-municipal-santo-domingo", art225 := .num2_regimenAutonomoDescentralizado, funcion := .gobiernoAutonomoDescentralizado, tipo := .gadMunicipalCantonal, nivelCompetencia := .cantonalExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "gad-parroquial-rural", art225 := .num2_regimenAutonomoDescentralizado, funcion := .gobiernoAutonomoDescentralizado, tipo := .gadParroquialRural, nivelCompetencia := .parroquialExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "gad-provincial-regimen-general", art225 := .num2_regimenAutonomoDescentralizado, funcion := .gobiernoAutonomoDescentralizado, tipo := .gadProvincial, nivelCompetencia := .provincialExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "gad-provincial-santo-domingo-tsachilas", art225 := .num2_regimenAutonomoDescentralizado, funcion := .gobiernoAutonomoDescentralizado, tipo := .gadProvincial, nivelCompetencia := .provincialExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "gad-regional-autonomo", art225 := .num2_regimenAutonomoDescentralizado, funcion := .gobiernoAutonomoDescentralizado, tipo := .gadRegional, nivelCompetencia := .regionalExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "iess", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .sistemaSeguridadSocial, tipo := .institucionSeguridadSocial, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "inec", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "inen", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "issfa", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .sistemaSeguridadSocial, tipo := .institucionSeguridadSocial, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "isspol", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .sistemaSeguridadSocial, tipo := .institucionSeguridadSocial, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "jprf", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .autonomoConstitucional, tipo := .autoridadMonetariaFinanciera, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "jprm", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .autonomoConstitucional, tipo := .autoridadMonetariaFinanciera, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "justicia-indigena", art225 := .num1_organismosDependenciasFunciones, funcion := .judicialYJusticiaIndigena, tipo := .justiciaIndigena, nivelCompetencia := .autonomiaConstitucional, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "ministerio-ambiente-energia", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .ministerioRector, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "ministerio-defensa-nacional", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .ministerioRector, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "ministerio-desarrollo-economico-productivo", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .ministerioRector, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "ministerio-educacion-deporte-cultura", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .ministerioRector, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "ministerio-gobierno", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .ministerioRector, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "ministerio-infraestructura-tecnologia", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .ministerioRector, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "ministerio-interior", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .ministerioRector, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "ministerio-relaciones-exteriores", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .ministerioRector, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "ministerio-salud-publica", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .ministerioRector, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "ministerio-trabajo-desarrollo-humano", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .ministerioRector, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "organos-auxiliares-judiciales", art225 := .num1_organismosDependenciasFunciones, funcion := .judicialYJusticiaIndigena, tipo := .organoAuxiliarJudicial, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "policia-nacional", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .fuerzaPublica, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "presidencia-republica", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .presidenciaRepublica, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "procuraduria-general-estado", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .autonomoConstitucional, tipo := .procuraduriaGeneral, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "regimen-especial-cti", art225 := .num2_regimenAutonomoDescentralizado, funcion := .regimenEspecialTerritorial, tipo := .regimenEspecial, nivelCompetencia := .concurrente, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "registro-oficial", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .autonomoConstitucional, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "secretaria-general-administracion-publica", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .secretariaNacional, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "secretaria-gestion-riesgos", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .secretariaNacional, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "secretaria-juridica-presidencia", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .secretariaNacional, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "senadi", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "senae", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "seps", art225 := .num1_organismosDependenciasFunciones, funcion := .transparenciaYControlSocial, tipo := .superintendencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "sercop", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "snai", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "sot", art225 := .num1_organismosDependenciasFunciones, funcion := .transparenciaYControlSocial, tipo := .superintendencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "spdp", art225 := .num1_organismosDependenciasFunciones, funcion := .transparenciaYControlSocial, tipo := .superintendencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "sri", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "superintendencia-bancos", art225 := .num1_organismosDependenciasFunciones, funcion := .transparenciaYControlSocial, tipo := .superintendencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "superintendencia-companias-valores-seguros", art225 := .num1_organismosDependenciasFunciones, funcion := .transparenciaYControlSocial, tipo := .superintendencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "superintendencia-competencia-economica", art225 := .num1_organismosDependenciasFunciones, funcion := .transparenciaYControlSocial, tipo := .superintendencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "tce", art225 := .num1_organismosDependenciasFunciones, funcion := .electoral, tipo := .organoElectoral, nivelCompetencia := .autonomiaConstitucional, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "tribunales-juzgados", art225 := .num1_organismosDependenciasFunciones, funcion := .judicialYJusticiaIndigena, tipo := .corteTribunalJudicial, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "uafe", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .ejecutiva, tipo := .entidadAdscritaAgencia, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "universidades-publicas", art225 := .num3_organismosEntidadesCreadosPorConstitucionOLey, funcion := .educacionSuperiorPublica, tipo := .universidadPublica, nivelCompetencia := .autonomiaConstitucional, estadoSubrogacion := .vigenteActiva, sucesora := none },
  { id := "vicepresidencia-republica", art225 := .num1_organismosDependenciasFunciones, funcion := .ejecutiva, tipo := .vicepresidenciaRepublica, nivelCompetencia := .centralExclusiva, estadoSubrogacion := .vigenteActiva, sucesora := none }
]

/-- Grafo canónico de `188` relaciones orgánicas del Estado ecuatoriano. -/
def relacionesOrganicas : List RelacionOrganica := [
  { origen := "agrocalidad", destino := "ministerio-desarrollo-economico-productivo", relacion := .adscripcion },
  { origen := "ant", destino := "ministerio-infraestructura-tecnologia", relacion := .adscripcion },
  { origen := "arcernnr", destino := "ministerio-ambiente-energia", relacion := .adscripcion },
  { origen := "arcotel", destino := "ministerio-infraestructura-tecnologia", relacion := .adscripcion },
  { origen := "arcsa", destino := "ministerio-salud-publica", relacion := .adscripcion },
  { origen := "biess", destino := "iess", relacion := .adscripcion },
  { origen := "caces", destino := "universidades-publicas", relacion := .controlYSupervision },
  { origen := "cal-asamblea", destino := "asamblea-nacional", relacion := .dependenciaJerarquica },
  { origen := "ces", destino := "universidades-publicas", relacion := .rectoriaSectorial },
  { origen := "cge", destino := "asamblea-nacional", relacion := .controlYSupervision },
  { origen := "cge", destino := "cne", relacion := .controlYSupervision },
  { origen := "cge", destino := "consejo-judicatura", relacion := .controlYSupervision },
  { origen := "cge", destino := "ep-emapa-sd", relacion := .controlYSupervision },
  { origen := "cge", destino := "ep-epmt-sd", relacion := .controlYSupervision },
  { origen := "cge", destino := "ep-petroecuador", relacion := .controlYSupervision },
  { origen := "cge", destino := "gad-dmq-quito", relacion := .controlYSupervision },
  { origen := "cge", destino := "gad-municipal-santo-domingo", relacion := .controlYSupervision },
  { origen := "cge", destino := "gad-provincial-santo-domingo-tsachilas", relacion := .controlYSupervision },
  { origen := "cge", destino := "iess", relacion := .controlYSupervision },
  { origen := "cge", destino := "presidencia-republica", relacion := .controlYSupervision },
  { origen := "comisiones-especializadas-asamblea", destino := "asamblea-nacional", relacion := .dependenciaJerarquica },
  { origen := "consejo-comunicacion", destino := "presidencia-republica", relacion := .adscripcion },
  { origen := "corte-constitucional", destino := "asamblea-nacional", relacion := .autonomiaConstitucional },
  { origen := "corte-constitucional", destino := "presidencia-republica", relacion := .autonomiaConstitucional },
  { origen := "cortes-provinciales-justicia", destino := "corte-nacional-justicia", relacion := .dependenciaJerarquica },
  { origen := "cosede", destino := "ministerio-desarrollo-economico-productivo", relacion := .rectoriaSectorial },
  { origen := "cte", destino := "ministerio-infraestructura-tecnologia", relacion := .adscripcion },
  { origen := "dinardap", destino := "ministerio-infraestructura-tecnologia", relacion := .adscripcion },
  { origen := "ep-celec", destino := "presidencia-republica", relacion := .creacionEmpresaPublica },
  { origen := "ep-cnel", destino := "presidencia-republica", relacion := .creacionEmpresaPublica },
  { origen := "ep-cnt", destino := "presidencia-republica", relacion := .creacionEmpresaPublica },
  { origen := "ep-emapa-sd", destino := "gad-municipal-santo-domingo", relacion := .creacionEmpresaPublica },
  { origen := "ep-enami", destino := "presidencia-republica", relacion := .creacionEmpresaPublica },
  { origen := "ep-epmaps", destino := "gad-dmq-quito", relacion := .creacionEmpresaPublica },
  { origen := "ep-epmmop", destino := "gad-dmq-quito", relacion := .creacionEmpresaPublica },
  { origen := "ep-epmt-sd", destino := "gad-municipal-santo-domingo", relacion := .creacionEmpresaPublica },
  { origen := "ep-etapa-cuenca", destino := "gad-municipal-cuenca", relacion := .creacionEmpresaPublica },
  { origen := "ep-flopec", destino := "presidencia-republica", relacion := .creacionEmpresaPublica },
  { origen := "ep-petroecuador", destino := "presidencia-republica", relacion := .creacionEmpresaPublica },
  { origen := "ep-segura-gye", destino := "gad-municipal-guayaquil", relacion := .creacionEmpresaPublica },
  { origen := "ep-universitarias", destino := "universidades-publicas", relacion := .creacionEmpresaPublica },
  { origen := "extinta-agencia-de-garantia-de-depositos", destino := "cosede", relacion := .subrogacionLegal },
  { origen := "extinta-arch", destino := "arcernnr", relacion := .subrogacionLegal },
  { origen := "extinta-arconel", destino := "arcernnr", relacion := .subrogacionLegal },
  { origen := "extinta-banco-ecuatoriano-de-la-vivienda", destino := "bde", relacion := .subrogacionLegal },
  { origen := "extinta-banco-nacional-de-fomento", destino := "banecuador", relacion := .subrogacionLegal },
  { origen := "extinta-ceaaces", destino := "caces", relacion := .subrogacionLegal },
  { origen := "extinta-cedege", destino := "ministerio-ambiente-energia", relacion := .subrogacionLegal },
  { origen := "extinta-cnrh", destino := "ministerio-ambiente-energia", relacion := .subrogacionLegal },
  { origen := "extinta-codenpe-codae-codepmoc", destino := "consejos-nacionales-igualdad", relacion := .subrogacionLegal },
  { origen := "extinta-comexi", destino := "ministerio-desarrollo-economico-productivo", relacion := .subrogacionLegal },
  { origen := "extinta-comision-de-control-civico", destino := "cpccs", relacion := .subrogacionLegal },
  { origen := "extinta-comision-de-transito-del-guayas", destino := "cte", relacion := .subrogacionLegal },
  { origen := "extinta-conade", destino := "secretaria-general-administracion-publica", relacion := .subrogacionLegal },
  { origen := "extinta-conam", destino := "secretaria-general-administracion-publica", relacion := .subrogacionLegal },
  { origen := "extinta-conamu", destino := "consejos-nacionales-igualdad", relacion := .subrogacionLegal },
  { origen := "extinta-conartel", destino := "arcotel", relacion := .subrogacionLegal },
  { origen := "extinta-conatel", destino := "arcotel", relacion := .subrogacionLegal },
  { origen := "extinta-conazofra", destino := "ministerio-desarrollo-economico-productivo", relacion := .subrogacionLegal },
  { origen := "extinta-conea", destino := "caces", relacion := .subrogacionLegal },
  { origen := "extinta-conelec", destino := "arcernnr", relacion := .subrogacionLegal },
  { origen := "extinta-conesup", destino := "ces", relacion := .subrogacionLegal },
  { origen := "extinta-congreso-nacional", destino := "asamblea-nacional", relacion := .subrogacionLegal },
  { origen := "extinta-consejo-de-seguridad-nacional", destino := "ministerio-defensa-nacional", relacion := .subrogacionLegal },
  { origen := "extinta-consejo-nacional-de-discapacidades", destino := "consejos-nacionales-igualdad", relacion := .subrogacionLegal },
  { origen := "extinta-consejo-nacional-de-la-judicatura", destino := "consejo-judicatura", relacion := .subrogacionLegal },
  { origen := "extinta-consejo-nacional-de-la-ninez-y-adolescencia", destino := "consejos-nacionales-igualdad", relacion := .subrogacionLegal },
  { origen := "extinta-consejo-nacional-de-transito", destino := "ant", relacion := .subrogacionLegal },
  { origen := "extinta-consejo-nacional-de-valores", destino := "jprf", relacion := .subrogacionLegal },
  { origen := "extinta-consejo-provincial-de-galapagos-ingala", destino := "cgreg-galapagos", relacion := .subrogacionLegal },
  { origen := "extinta-consep", destino := "ministerio-salud-publica", relacion := .subrogacionLegal },
  { origen := "extinta-cordicom", destino := "consejo-comunicacion", relacion := .subrogacionLegal },
  { origen := "extinta-corporacion-aduanera-ecuatoriana", destino := "senae", relacion := .subrogacionLegal },
  { origen := "extinta-corte-suprema-de-justicia", destino := "corte-nacional-justicia", relacion := .subrogacionLegal },
  { origen := "extinta-cortes-superiores", destino := "cortes-provinciales-justicia", relacion := .subrogacionLegal },
  { origen := "extinta-crea", destino := "secretaria-general-administracion-publica", relacion := .subrogacionLegal },
  { origen := "extinta-diputados", destino := "asamblea-nacional", relacion := .subrogacionLegal },
  { origen := "extinta-direccion-general-de-rentas", destino := "sri", relacion := .subrogacionLegal },
  { origen := "extinta-direccion-nacional-de-hidrocarburos", destino := "arcernnr", relacion := .subrogacionLegal },
  { origen := "extinta-direccion-nacional-de-rehabilitacion-social", destino := "snai", relacion := .subrogacionLegal },
  { origen := "extinta-iece-ifth", destino := "ministerio-educacion-deporte-cultura", relacion := .subrogacionLegal },
  { origen := "extinta-iepi", destino := "senadi", relacion := .subrogacionLegal },
  { origen := "extinta-ierac", destino := "ministerio-desarrollo-economico-productivo", relacion := .subrogacionLegal },
  { origen := "extinta-incop", destino := "sercop", relacion := .subrogacionLegal },
  { origen := "extinta-inda", destino := "ministerio-desarrollo-economico-productivo", relacion := .subrogacionLegal },
  { origen := "extinta-inefan", destino := "ministerio-ambiente-energia", relacion := .subrogacionLegal },
  { origen := "extinta-inerhi", destino := "ministerio-ambiente-energia", relacion := .subrogacionLegal },
  { origen := "extinta-innfa-infa", destino := "ministerio-trabajo-desarrollo-humano", relacion := .subrogacionLegal },
  { origen := "extinta-junta-bancaria", destino := "jprf", relacion := .subrogacionLegal },
  { origen := "extinta-junta-de-defensa-nacional", destino := "ministerio-defensa-nacional", relacion := .subrogacionLegal },
  { origen := "extinta-junta-monetaria", destino := "jprm", relacion := .subrogacionLegal },
  { origen := "extinta-junta-nacional-de-planificacion", destino := "secretaria-general-administracion-publica", relacion := .subrogacionLegal },
  { origen := "extinta-juntas-de-politica-2014-2021", destino := "jprf", relacion := .subrogacionLegal },
  { origen := "extinta-juntas-de-regulacion-2008-2014", destino := "jprf", relacion := .subrogacionLegal },
  { origen := "extinta-miduvi", destino := "ministerio-infraestructura-tecnologia", relacion := .subrogacionLegal },
  { origen := "extinta-mies", destino := "ministerio-trabajo-desarrollo-humano", relacion := .subrogacionLegal },
  { origen := "extinta-ministerio-de-agricultura", destino := "ministerio-desarrollo-economico-productivo", relacion := .subrogacionLegal },
  { origen := "extinta-ministerio-de-bienestar-social", destino := "ministerio-trabajo-desarrollo-humano", relacion := .subrogacionLegal },
  { origen := "extinta-ministerio-de-cultura-y-deporte", destino := "ministerio-educacion-deporte-cultura", relacion := .subrogacionLegal },
  { origen := "extinta-ministerio-de-economia-y-finanzas", destino := "ministerio-desarrollo-economico-productivo", relacion := .subrogacionLegal },
  { origen := "extinta-ministerio-de-educacion", destino := "ministerio-educacion-deporte-cultura", relacion := .subrogacionLegal },
  { origen := "extinta-ministerio-de-educacion-y-cultura", destino := "ministerio-educacion-deporte-cultura", relacion := .subrogacionLegal },
  { origen := "extinta-ministerio-de-electricidad", destino := "ministerio-ambiente-energia", relacion := .subrogacionLegal },
  { origen := "extinta-ministerio-de-energia-y-minas", destino := "ministerio-ambiente-energia", relacion := .subrogacionLegal },
  { origen := "extinta-ministerio-de-finanzas", destino := "ministerio-desarrollo-economico-productivo", relacion := .subrogacionLegal },
  { origen := "extinta-ministerio-de-gobierno-y-policia", destino := "ministerio-gobierno", relacion := .subrogacionLegal },
  { origen := "extinta-ministerio-de-industrias-y-comercio-exterior", destino := "ministerio-desarrollo-economico-productivo", relacion := .subrogacionLegal },
  { origen := "extinta-ministerio-de-justicia", destino := "ministerio-gobierno", relacion := .subrogacionLegal },
  { origen := "extinta-ministerio-de-relaciones-laborales", destino := "ministerio-trabajo-desarrollo-humano", relacion := .subrogacionLegal },
  { origen := "extinta-ministerio-de-trabajo-y-empleo", destino := "ministerio-trabajo-desarrollo-humano", relacion := .subrogacionLegal },
  { origen := "extinta-ministerio-de-transporte-y-obras-publicas", destino := "ministerio-infraestructura-tecnologia", relacion := .subrogacionLegal },
  { origen := "extinta-ministerio-de-turismo", destino := "ministerio-desarrollo-economico-productivo", relacion := .subrogacionLegal },
  { origen := "extinta-ministerio-del-ambiente", destino := "ministerio-ambiente-energia", relacion := .subrogacionLegal },
  { origen := "extinta-ministerio-del-trabajo", destino := "ministerio-trabajo-desarrollo-humano", relacion := .subrogacionLegal },
  { origen := "extinta-ministerio-produccion-comercio-exterior", destino := "ministerio-desarrollo-economico-productivo", relacion := .subrogacionLegal },
  { origen := "extinta-ministerio-publico", destino := "fiscalia-general-estado", relacion := .subrogacionLegal },
  { origen := "extinta-ministerio-recursos-naturales-no-renovables", destino := "ministerio-ambiente-energia", relacion := .subrogacionLegal },
  { origen := "extinta-ministerios-coordinadores", destino := "ministerio-desarrollo-economico-productivo", relacion := .subrogacionLegal },
  { origen := "extinta-mintel", destino := "ministerio-infraestructura-tecnologia", relacion := .subrogacionLegal },
  { origen := "extinta-odeplan", destino := "secretaria-general-administracion-publica", relacion := .subrogacionLegal },
  { origen := "extinta-secretaria-nacional-de-planificacion", destino := "secretaria-general-administracion-publica", relacion := .subrogacionLegal },
  { origen := "extinta-secretaria-pueblos-y-nacionalidades", destino := "ministerio-trabajo-desarrollo-humano", relacion := .subrogacionLegal },
  { origen := "extinta-secretaria-tecnica-de-drogas", destino := "ministerio-salud-publica", relacion := .subrogacionLegal },
  { origen := "extinta-senagua", destino := "ministerio-ambiente-energia", relacion := .subrogacionLegal },
  { origen := "extinta-senatel", destino := "arcotel", relacion := .subrogacionLegal },
  { origen := "extinta-senescyt", destino := "ministerio-educacion-deporte-cultura", relacion := .subrogacionLegal },
  { origen := "extinta-senplades", destino := "secretaria-general-administracion-publica", relacion := .subrogacionLegal },
  { origen := "extinta-senres-senda-oscidi-conarem", destino := "ministerio-trabajo-desarrollo-humano", relacion := .subrogacionLegal },
  { origen := "extinta-sesa", destino := "agrocalidad", relacion := .subrogacionLegal },
  { origen := "extinta-supercom", destino := "consejo-comunicacion", relacion := .subrogacionLegal },
  { origen := "extinta-superintendencia-de-bancos-y-seguros", destino := "superintendencia-bancos", relacion := .subrogacionLegal },
  { origen := "extinta-superintendencia-de-companias-y-valores", destino := "superintendencia-companias-valores-seguros", relacion := .subrogacionLegal },
  { origen := "extinta-superintendencia-de-control-del-poder-de-mercado", destino := "superintendencia-competencia-economica", relacion := .subrogacionLegal },
  { origen := "extinta-supertel", destino := "arcotel", relacion := .subrogacionLegal },
  { origen := "extinta-tribunal-constitucional", destino := "corte-constitucional", relacion := .subrogacionLegal },
  { origen := "extinta-tribunal-distrital-fiscal", destino := "tribunales-juzgados", relacion := .subrogacionLegal },
  { origen := "extinta-tribunal-supremo-electoral", destino := "cne", relacion := .subrogacionLegal },
  { origen := "extinta-vigilancia-aduanera", destino := "senae", relacion := .subrogacionLegal },
  { origen := "fuerzas-armadas", destino := "ministerio-defensa-nacional", relacion := .dependenciaJerarquica },
  { origen := "gad-dmq-quito", destino := "presidencia-republica", relacion := .autonomiaGAD },
  { origen := "gad-municipal-cuenca", destino := "presidencia-republica", relacion := .autonomiaGAD },
  { origen := "gad-municipal-guayaquil", destino := "presidencia-republica", relacion := .autonomiaGAD },
  { origen := "gad-municipal-santo-domingo", destino := "presidencia-republica", relacion := .autonomiaGAD },
  { origen := "gad-provincial-santo-domingo-tsachilas", destino := "presidencia-republica", relacion := .autonomiaGAD },
  { origen := "inec", destino := "secretaria-general-administracion-publica", relacion := .adscripcion },
  { origen := "inen", destino := "ministerio-desarrollo-economico-productivo", relacion := .adscripcion },
  { origen := "jprf", destino := "superintendencia-bancos", relacion := .rectoriaSectorial },
  { origen := "jprm", destino := "banco-central-ecuador", relacion := .rectoriaSectorial },
  { origen := "ministerio-ambiente-energia", destino := "ep-celec", relacion := .rectoriaSectorial },
  { origen := "ministerio-ambiente-energia", destino := "ep-cnel", relacion := .rectoriaSectorial },
  { origen := "ministerio-ambiente-energia", destino := "ep-enami", relacion := .rectoriaSectorial },
  { origen := "ministerio-ambiente-energia", destino := "ep-petroecuador", relacion := .rectoriaSectorial },
  { origen := "ministerio-ambiente-energia", destino := "presidencia-republica", relacion := .dependenciaJerarquica },
  { origen := "ministerio-defensa-nacional", destino := "presidencia-republica", relacion := .dependenciaJerarquica },
  { origen := "ministerio-desarrollo-economico-productivo", destino := "presidencia-republica", relacion := .dependenciaJerarquica },
  { origen := "ministerio-educacion-deporte-cultura", destino := "presidencia-republica", relacion := .dependenciaJerarquica },
  { origen := "ministerio-gobierno", destino := "presidencia-republica", relacion := .dependenciaJerarquica },
  { origen := "ministerio-infraestructura-tecnologia", destino := "ep-cnt", relacion := .rectoriaSectorial },
  { origen := "ministerio-infraestructura-tecnologia", destino := "presidencia-republica", relacion := .dependenciaJerarquica },
  { origen := "ministerio-interior", destino := "presidencia-republica", relacion := .dependenciaJerarquica },
  { origen := "ministerio-relaciones-exteriores", destino := "presidencia-republica", relacion := .dependenciaJerarquica },
  { origen := "ministerio-salud-publica", destino := "presidencia-republica", relacion := .dependenciaJerarquica },
  { origen := "ministerio-trabajo-desarrollo-humano", destino := "presidencia-republica", relacion := .dependenciaJerarquica },
  { origen := "organos-auxiliares-judiciales", destino := "consejo-judicatura", relacion := .controlYSupervision },
  { origen := "policia-nacional", destino := "ministerio-interior", relacion := .dependenciaJerarquica },
  { origen := "registro-oficial", destino := "corte-constitucional", relacion := .adscripcion },
  { origen := "secretaria-general-administracion-publica", destino := "presidencia-republica", relacion := .dependenciaJerarquica },
  { origen := "secretaria-gestion-riesgos", destino := "presidencia-republica", relacion := .dependenciaJerarquica },
  { origen := "secretaria-juridica-presidencia", destino := "presidencia-republica", relacion := .dependenciaJerarquica },
  { origen := "senadi", destino := "ministerio-educacion-deporte-cultura", relacion := .adscripcion },
  { origen := "senae", destino := "ministerio-desarrollo-economico-productivo", relacion := .adscripcion },
  { origen := "seps", destino := "conafips", relacion := .controlYSupervision },
  { origen := "sercop", destino := "presidencia-republica", relacion := .adscripcion },
  { origen := "snai", destino := "ministerio-interior", relacion := .adscripcion },
  { origen := "sot", destino := "gad-dmq-quito", relacion := .controlYSupervision },
  { origen := "sot", destino := "gad-municipal-cuenca", relacion := .controlYSupervision },
  { origen := "sot", destino := "gad-municipal-guayaquil", relacion := .controlYSupervision },
  { origen := "sot", destino := "gad-municipal-santo-domingo", relacion := .controlYSupervision },
  { origen := "sri", destino := "ministerio-desarrollo-economico-productivo", relacion := .rectoriaSectorial },
  { origen := "superintendencia-bancos", destino := "banecuador", relacion := .controlYSupervision },
  { origen := "superintendencia-bancos", destino := "bde", relacion := .controlYSupervision },
  { origen := "superintendencia-bancos", destino := "biess", relacion := .controlYSupervision },
  { origen := "superintendencia-bancos", destino := "cfn", relacion := .controlYSupervision },
  { origen := "superintendencia-bancos", destino := "iess", relacion := .controlYSupervision },
  { origen := "tribunales-juzgados", destino := "cortes-provinciales-justicia", relacion := .dependenciaJerarquica },
  { origen := "uafe", destino := "presidencia-republica", relacion := .adscripcion },
  { origen := "universidades-publicas", destino := "ministerio-educacion-deporte-cultura", relacion := .autonomiaConstitucional },
  { origen := "vicepresidencia-republica", destino := "presidencia-republica", relacion := .dependenciaJerarquica }
]

/-- Busca una institución por su identificador canónico. -/
def buscarInstitucion (id : String) : Option Institucion :=
  catalogoInstituciones.find? (fun i => i.id == id)

/-- Lista de IDs de instituciones ordenados estrictamente en UTF-8. -/
def idsInstituciones : List String :=
  catalogoInstituciones.map (·.id)

/-- Verifica que todas las aristas de `relacionesOrganicas` referencian IDs existentes,
    sin auto-bucles y con subrogaciones apuntando siempre a entidades activas. -/
def relacionesIntegras (insts : List Institucion) (rels : List RelacionOrganica) : Bool :=
  let ids := insts.map (·.id)
  let activas := (insts.filter (fun i => i.estadoSubrogacion == .vigenteActiva)).map (·.id)
  rels.all fun r =>
    r.origen != r.destino &&
    ids.contains r.origen &&
    ids.contains r.destino &&
    (r.relacion != .subrogacionLegal || activas.contains r.destino)

/-- Aristas estrictas de subordinación (`dependenciaJerarquica` y `adscripcion`). -/
def esAristaSubordinacion (r : RelacionOrganica) : Bool :=
  r.relacion == .dependenciaJerarquica || r.relacion == .adscripcion

/-- Recorre padres de subordinación con combustible acotado; devuelve `true` si llega a una raíz
    en menos de `fuel` pasos sin repetir nodos (certifica aciclicidad). -/
def cadenaSubordinacionAciclica (edges : List (String × String)) : Nat → List String → String → Bool
  | 0, _, _ => false
  | fuel + 1, visitados, actual =>
    if visitados.contains actual then false
    else
      let padres := (edges.filter (fun e => e.1 == actual)).map (·.2)
      padres.all (fun p => cadenaSubordinacionAciclica edges fuel (actual :: visitados) p)

/-- Verifica aciclicidad global del subgrafo de dependencia jerárquica y adscripción. -/
def grafoSubordinacionAciclico (insts : List Institucion) (rels : List RelacionOrganica) : Bool :=
  let edges := (rels.filter esAristaSubordinacion).map (fun r => (r.origen, r.destino))
  insts.all (fun i => cadenaSubordinacionAciclica edges 16 [] i.id)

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

theorem relaciones_organicas_conteo_e_integridad :
    relacionesOrganicas.length = 188 ∧
    relacionesIntegras catalogoInstituciones relacionesOrganicas = true := by
  decide +kernel

theorem grafo_subordinacion_aciclico_certificado :
    grafoSubordinacionAciclico catalogoInstituciones relacionesOrganicas = true := by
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
