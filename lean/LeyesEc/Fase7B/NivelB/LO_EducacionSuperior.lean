import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_EducacionSuperior

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Educación Superior**
(R.O. 298, Suplemento, 12-10-2010; última reforma: 02-10-2026; 326/326 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre:
  - Título I (Arts. 1–16): ámbito, objeto, gratuidad hasta tercer nivel, derechos/deberes de
    estudiantes y docentes, accesibilidad para personas con discapacidad, fines, funciones e
    instituciones/organismos del Sistema de Educación Superior.
  - Título II (Arts. 17–44): autonomía responsable, inviolabilidad de recintos, patrimonio,
    Cuenta Única del Tesoro vs. cuentas en el BCE (15 días), fórmula de distribución, rendición
    anual de cuentas, cofinanciamiento particular (becas y reintegro), 6 % mínimo para
    investigación, exenciones tributarias/aduaneras, extinción, transparencia (`art-42`, `art-43`
    modulados) y coactiva.
  - Título III (Arts. 45–70): cogobierno, Consejo de Regentes (5–7 miembros, máx. 2 promotores),
    Rector y Vicerrectores (5 años, 1 reelección, PhD, 5 años gestión, 6 obras / 2 en últimos
    5 años, 5 años docencia / 3 titular TC), votación estudiantil (10–50 % elección, 25–50 %
    cogobierno; `art-57`, `art-60` modulados), servidores (1–5 %), quórum > 50 %, remoción
    por 2/3 del OCS, régimen laboral y prohibición de jubilación forzosa por edad.
  - Título IV (Arts. 71–92): igualdad de oportunidades, becas (>= 10 % estudiantes; >= 25 %
    en universidades de convenio internacional), gratuidad (60 % matrícula mínima, pérdida con
    30 % reprobación acumulada), tercera matrícula excepcional y destino de excedentes.
  - Títulos V–XI (Arts. 93–211): calidad CACES (vigencia 3 años, plan mejoramiento 3 años,
    > 40 % reprobación en 2 ocasiones), creación de universidades/institutos/conservatorios
    (100 días planificación/CACES/CES, 90 días transferencia de bienes, 50 % docentes TC),
    dedicación horaria (40 h / 20 h / < 20 h), año sabático (6 años / 12 meses), prohibición de
    lucro (multa 10 %, inhabilitación 10 años), CES (5 años, 2 años enfriamiento, 90 días plan,
    45 días silencio positivo), Asamblea SES (2 años, 11 miembros Directorio), intervención
    (30 días suspensión autoridades), sanciones (180 días suspensión, 60 días resolución) y
    anomalías normativas documentadas (`art-196` literales `w/x`, `art-209` remisión Código
    Penal derogado, `DG12-2` remisión a numerales inexistentes del `art-24`, `DT14-2` remisión
    errónea al `art-70` en lugar del `art-95`).
  - Artículos derogados sin texto vigente en el corpus oficial: `art-66`, `art-98`, `art-99`,
    `art-100`, `art-139`, `art-154`, `art-155`, `art-162`, `art-163`, `art-164`, `art-180`, `art-181`.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7B.NivelB.LO_EducacionSuperior

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (326/326 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-educacion-superior"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 326
  , fechaVigenciaDesde := 20101012
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-6-1", "art-7"
  , "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15"
  , "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23"
  , "art-23-1", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30"
  , "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38"
  , "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46"
  , "art-47", "art-47-1", "art-47-2", "art-48", "art-49", "art-50", "art-51", "art-52"
  , "art-53", "art-53-1", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59"
  , "art-60", "art-61", "art-62", "art-63", "art-64", "art-64-1", "art-65", "art-66"
  , "art-67", "art-68", "art-69", "art-70", "art-71", "art-72", "art-73", "art-74"
  , "art-75", "art-76", "art-77", "art-78", "art-79", "art-80", "art-81", "art-82"
  , "art-83", "art-84", "art-85", "art-86", "art-87", "art-88", "art-89", "art-90"
  , "art-91", "art-92", "art-93", "art-94", "art-95", "art-96", "art-96-1", "art-97"
  , "art-98", "art-99", "art-100", "art-101", "art-102", "art-103", "art-104", "art-105"
  , "art-106", "art-107", "art-108", "art-108-1", "art-108-2", "art-109", "art-110", "art-111"
  , "art-112", "art-113", "art-114", "art-115", "art-115-1", "art-115-2", "art-115-3", "art-115-4"
  , "art-115-5", "art-115-6", "art-115-7", "art-115-8", "art-115-9", "art-115-10", "art-115-11", "art-116"
  , "art-117", "art-118", "art-119", "art-120", "art-121", "art-122", "art-123", "art-124"
  , "art-124-1", "art-125", "art-126", "art-127", "art-128", "art-129", "art-130", "art-131"
  , "art-132", "art-133", "art-134", "art-135", "art-136", "art-137", "art-138", "art-139"
  , "art-140", "art-141", "art-142", "art-143", "art-144", "art-145", "art-146", "art-147"
  , "art-148", "art-149", "art-150", "art-150-1", "art-151", "art-152", "art-153", "art-154"
  , "art-155", "art-156", "art-157", "art-158", "art-159", "art-160", "art-161", "art-162"
  , "art-163", "art-164", "art-165", "art-166", "art-167", "art-168", "art-169", "art-170"
  , "art-171", "art-172", "art-173", "art-174", "art-175", "art-176", "art-177", "art-178"
  , "art-179", "art-180", "art-181", "art-182", "art-183", "art-184", "art-185", "art-186"
  , "art-187", "art-188", "art-189", "art-190", "art-191", "art-192", "art-193", "art-194"
  , "art-195", "art-196", "art-197", "art-198", "art-199", "art-200", "art-201", "art-202"
  , "art-203", "art-204", "art-205", "art-206", "art-207", "art-207-1", "art-207-2", "art-208"
  , "art-209", "art-210", "art-211"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta"
  , "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena"
  , "disposicion-general-decima", "disposicion-general-decima-primera", "disposicion-general-decima-segunda"
  , "disposicion-general-decima-segunda-2", "disposicion-general-decima-tercera", "disposicion-general-decima-cuarta"
  , "disposicion-general-decima-quinta", "disposicion-general-decima-sexta", "disposicion-general-decima-septima"
  , "disposicion-general-decima-octava", "disposicion-general-decima-novena", "disposicion-general-vigesima"
  , "disposicion-general-vigesima-primera", "disposicion-general-vigesima-segunda", "disposicion-general-vigesima-tercera"
  , "disposicion-general-primera-2", "disposicion-general-segunda-2", "disposicion-general-tercera-2"
  , "disposicion-general-cuarta-2", "disposicion-general-quinta-2", "disposicion-general-sexta-2"
  , "disposicion-general-septima-2"
  , "disposicion-transitoria-regimen-primera", "disposicion-transitoria-regimen-segunda"
  , "disposicion-transitoria-regimen-tercera", "disposicion-transitoria-regimen-cuarta"
  , "disposicion-transitoria-regimen-quinta"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda"
  , "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta", "disposicion-transitoria-decima-quinta"
  , "disposicion-transitoria-decima-sexta", "disposicion-transitoria-decima-septima", "disposicion-transitoria-decima-octava"
  , "disposicion-transitoria-decima-novena", "disposicion-transitoria-vigesima", "disposicion-transitoria-vigesima-primera"
  , "disposicion-transitoria-vigesima-segunda", "disposicion-transitoria-vigesima-tercera", "disposicion-transitoria-vigesima-cuarta"
  , "disposicion-transitoria-vigesima-quinta", "disposicion-transitoria-vigesima-sexta", "disposicion-transitoria-vigesima-septima"
  , "disposicion-transitoria-vigesima-octava", "disposicion-transitoria-vigesima-octava-2", "disposicion-transitoria-vigesima-novena"
  , "disposicion-transitoria-trigesima"
  , "disposicion-transitoria-primera-2", "disposicion-transitoria-segunda-2", "disposicion-transitoria-tercera-2"
  , "disposicion-transitoria-cuarta-2", "disposicion-transitoria-quinta-2", "disposicion-transitoria-sexta-2"
  , "disposicion-transitoria-septima-2", "disposicion-transitoria-octava-2", "disposicion-transitoria-novena-2"
  , "disposicion-transitoria-decima-2", "disposicion-transitoria-decima-primera-2", "disposicion-transitoria-decima-segunda-2"
  , "disposicion-transitoria-decima-tercera-2", "disposicion-transitoria-decima-cuarta-2", "disposicion-transitoria-decima-quinta-2"
  , "disposicion-transitoria-decima-sexta-2", "disposicion-transitoria-decima-septima-2"
  , "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-tercera"
  , "disposicion-derogatoria-cuarta", "disposicion-derogatoria-quinta", "disposicion-derogatoria-sexta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico y estado constitucional en corpus
-- ============================================================================

inductive EstadoUnidadCorpusLOES where
  | vigente
  | derogadoSinTexto
  | moduladoActoDocumentado
  deriving DecidableEq, Repr, BEq

inductive TipoIES where
  | universidadOPolitecnicaPublica
  | universidadOPolitecnicaParticularCofinanciada
  | universidadOPolitecnicaParticularAutofinanciada
  | universidadConvenioInternacionalPosgrado
  | institutoSuperiorPublico
  | institutoSuperiorParticular
  | conservatorioSuperiorPublico
  | conservatorioSuperiorParticular
  deriving DecidableEq, Repr, BEq

inductive OrganismoPublicoSES where
  | ces
  | caces
  | organoRectorPoliticaPublica
  deriving DecidableEq, Repr, BEq

inductive RubroIngresoIESArt20 where
  | fopedeupoOAsignacionPGEGratuidadOSaldo
  | arancelMatriculaAutogestionCooperacionDonacion
  deriving DecidableEq, Repr, BEq

inductive CuentaDestinoArt21 where
  | cuentaUnicaTesoroNacional
  | cuentaRecolectoraOCorrienteBCE
  deriving DecidableEq, Repr, BEq

inductive NivelFormacionLOESArt118 where
  | tercerNivelTecnicoTecnologico
  | tercerNivelGrado
  | cuartoNivelPosgradoTecnologico
  | cuartoNivelPosgradoAcademico
  | tituloIntermedioAcumulativo
  deriving DecidableEq, Repr, BEq

inductive DedicacionDocenteArt149 where
  | tiempoCompleto
  | medioTiempo
  | tiempoParcial
  deriving DecidableEq, Repr, BEq

inductive GravedadFaltaArt207 where
  | leve
  | grave
  | muyGraveCompetenciaOCS
  | muyGraveOtraInstancia
  deriving DecidableEq, Repr, BEq

inductive SancionDisciplinariaArt207 where
  | amonestacionEscrita
  | perdidaAsignatura
  | suspensionTemporal
  | separacionDefinitiva
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt49TrayectoriaArtistica : FormalisationBoundary :=
  { unidadId := "art-49"
  , conceptoIndeterminado :=
      "Obras de relevancia y trayectoria o méritos artísticos equivalentes para Rector en artes"
  , motivoAbstencion :=
      "La calificación cualitativa de relevancia académica o trayectoria artística en artes corresponde al Consejo de Educación Superior."
  , autoridadInterprete :=
      "Consejo de Educación Superior (CES) conforme al Reglamento"
  }

def fronteraArt95CalidadEducativa : FormalisationBoundary :=
  { unidadId := "art-95"
  , conceptoIndeterminado :=
      "Criterios y estándares cualitativos y cuantitativos de aseguramiento de calidad"
  , motivoAbstencion :=
      "La ponderación técnica de indicadores por campo y modalidad se fija en modelos periódicos del CACES."
  , autoridadInterprete :=
      "Consejo de Aseguramiento de la Calidad de la Educación Superior (CACES)"
  }

def fronteraArt199GravedadIntervencion : FormalisationBoundary :=
  { unidadId := "art-199"
  , conceptoIndeterminado :=
      "Irregularidades o situaciones de violencia que atenten contra el normal funcionamiento institucional"
  , motivoAbstencion :=
      "La apreciación de afectación grave al normal funcionamiento que supera mecanismos internos exige valoración circunstanciada del CES."
  , autoridadInterprete :=
      "Pleno del Consejo de Educación Superior (CES) con base en informes del CACES"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Estado normativo en el corpus consolidado (derogados y modulados)
def estadoUnidadCorpusLOES (uid : String) : EstadoUnidadCorpusLOES :=
  if uid == "art-66" || uid == "art-98" || uid == "art-99" || uid == "art-100" ||
     uid == "art-139" || uid == "art-154" || uid == "art-155" || uid == "art-162" ||
     uid == "art-163" || uid == "art-164" || uid == "art-180" || uid == "art-181" then
    .derogadoSinTexto
  else if uid == "art-42" || uid == "art-43" || uid == "art-57" || uid == "art-60" ||
          uid == "disposicion-transitoria-decima-primera" then
    .moduladoActoDocumentado
  else
    .vigente

def unidadOperativaLOES (uid : String) : Bool :=
  match estadoUnidadCorpusLOES uid with
  | .vigente => true
  | .moduladoActoDocumentado => true
  | .derogadoSinTexto => false

-- Título I (Arts. 2–16)
def gratuidadAplicaNivelArt2_11 (esPublica : Bool) (nivel : NivelFormacionLOESArt118) : Bool :=
  esPublica &&
  match nivel with
  | .tercerNivelTecnicoTecnologico => true
  | .tercerNivelGrado => true
  | _ => false

def derechosEstudiantilesYDocentesGarantizadosArt5_7
    (sinDiscriminacion accesibilidadDiscapacidad libreDeViolencia : Bool) : Bool :=
  sinDiscriminacion && accesibilidadDiscapacidad && libreDeViolencia

def institucionEsDelSistemaArt14 (t : TipoIES) (evaluadaYAcreditada : Bool) : Bool :=
  evaluadaYAcreditada &&
  match t with
  | _ => true

def organismoPublicoSESValidoArt15 (o : OrganismoPublicoSES) : Bool :=
  match o with
  | .ces => true
  | .caces => true
  | .organoRectorPoliticaPublica => true

def esOrganismoConsultaArt16_184 (esAsambleaSESOComiteRegional : Bool) : Bool :=
  esAsambleaSESOComiteRegional

-- Título II: Autonomía y Financiamiento (Arts. 17–44)
def autonomiaResponsableAplicaArt17_18 (esUniversidadOPolitecnica : Bool) : Bool :=
  esUniversidadOPolitecnica

def ingresoFuerzaPublicaRecintoValidoArt19
    (ordenJudicialODomicilio solicitudRepresentanteLegal informaOCS : Bool) : Bool :=
  ordenJudicialODomicilio || (solicitudRepresentanteLegal && informaOCS)

def plazoAutorizacionCuentaBCEArt21 : Dias := ⟨15⟩

def cuentaDestinoRecursoArt21 (rubro : RubroIngresoIESArt20) : CuentaDestinoArt21 :=
  match rubro with
  | .fopedeupoOAsignacionPGEGratuidadOSaldo => .cuentaUnicaTesoroNacional
  | .arancelMatriculaAutogestionCooperacionDonacion => .cuentaRecolectoraOCorrienteBCE

def autorizacionCuentaBCEEnPlazoArt21 (diasFinanzas : Dias) : Bool :=
  decide (diasFinanzas.valor ≤ plazoAutorizacionCuentaBCEArt21.valor)

def puedeAbrirCuentaDirectoBCEArt21 (diasSinRespuestaFinanzas : Dias) : Bool :=
  !(autorizacionCuentaBCEEnPlazoArt21 diasSinRespuestaFinanzas)

def retardoORetencionRentasProhibidoArt22_23 (casoPrevistoEnLey : Bool) : Bool :=
  !casoPrevistoEnLey

def formulaDistribucionValidaArt24
    (elaboradaPorOrganoRector aprobadaPorCES incluyeCuatroFuncionesSustantivas : Bool) : Bool :=
  elaboradaPorOrganoRector && aprobadaPorCES && incluyeCuatroFuncionesSustantivas

def minRendicionesAnualesArt27 : Nat := 1

def cumpleRendicionCuentasIESArt25_27 (rendicionesAnuales reporteSNIESE : Bool) (veces : Nat) : Bool :=
  rendicionesAnuales && reporteSNIESE && decide (veces ≥ minRendicionesAnualesArt27)

def exoneracionIngresosComplementariosArt28
    (esPublica destinoExclusivoAcademicoInvestigacion : Bool) : Bool :=
  esPublica && destinoExclusivoAcademicoInvestigacion

def particularCofinanciadaElegibleArt30
    (acreditada controlCGE destinoExclusivoBecas topeRemuneracionPublica : Bool) : Bool :=
  acreditada && controlCGE && destinoExclusivoBecas && topeRemuneracionPublica

def saldoAPagarBecaParcialArt30 (valorBecaTotal valorBecaParcial : CentavosUSD) : CentavosUSD :=
  ⟨valorBecaTotal.valor - valorBecaParcial.valor⟩

def softwareConLicenciaPermitidoArt32 (t : TipoIES) (justificadoYAprobadoOCS : Bool) : Bool :=
  match t with
  | .universidadOPolitecnicaParticularAutofinanciada => true
  | .universidadOPolitecnicaParticularCofinanciada => true
  | .institutoSuperiorParticular => true
  | .conservatorioSuperiorParticular => true
  | _ => justificadoYAprobadoOCS

def endeudamientoPublicoValidoArt34 (esInversionInfraestructuraOEquipamiento : Bool) : Bool :=
  esInversionInfraestructuraOEquipamiento

def minBpsInvestigacionArt36 : PuntosBase := ⟨600⟩ -- 6%

def cumpleAsignacionInvestigacionArt36 (presupuestoTotal asignacionInvestigacion : CentavosUSD) : Bool :=
  presupuestoTotal.valor > 0 &&
  decide (asignacionInvestigacion.valor * 10000 ≥ presupuestoTotal.valor * minBpsInvestigacionArt36.valor)

def exencionTributariaIESArt37_39
    (actividadAjenaAlProcesoAcademico beneficioExclusivoIES : Bool) : Bool :=
  !actividadAjenaAlProcesoAcademico && beneficioExclusivoIES

def donacionIESValidaArt40 (recibeRentasEstado donatarioSectorPublico : Bool) : Bool :=
  !recibeRentasEstado || donatarioSectorPublico

def destinoPatrimonioExtincionValidoArt41
    (cumplioObligacionesLaboralesYAcademicas destinoLegalSegunRegimen : Bool) : Bool :=
  cumplioObligacionesLaboralesYAcademicas && destinoLegalSegunRegimen

def transparenciaPresupuestoYRemuneracionesArt42_43 (publicadoPortal integradoSNIESE : Bool) : Bool :=
  publicadoPortal && integradoSNIESE

def procedeJurisdiccionCoactivaArt44 (t : TipoIES) : Bool :=
  match t with
  | .universidadOPolitecnicaPublica => true
  | .institutoSuperiorPublico => true
  | .conservatorioSuperiorPublico => true
  | _ => false

-- Título III: Cogobierno (Arts. 45–70)
def minRepresentanteEstamentoMenorArt47 : Nat := 1
def minMiembrosRegentesArt47_1 : Nat := 5
def maxMiembrosRegentesArt47_1 : Nat := 7
def maxPromotoresRegentesArt47_1 : Nat := 2

def ocsValidoArt47 (repEstamentoMenor : Nat) (incluyeServidoresEnAsuntosAdmin : Bool) : Bool :=
  incluyeServidoresEnAsuntosAdmin && decide (repEstamentoMenor ≥ minRepresentanteEstamentoMenorArt47)

def consejoRegentesValidoArt47_1 (miembrosTotal promotores : Nat) : Bool :=
  decide (minMiembrosRegentesArt47_1 ≤ miembrosTotal) &&
  decide (miembrosTotal ≤ maxMiembrosRegentesArt47_1) &&
  decide (promotores ≤ maxPromotoresRegentesArt47_1)

def duracionCargoRectorArt48_51 : Anios := ⟨5⟩
def maxReeleccionesAutoridadArt48_51_53 : Nat := 1
def minAniosGestionRectorArt49 : Anios := ⟨5⟩
def minObrasRectorArt49 : Nat := 6
def minObrasRecientesRectorArt49 : Nat := 2
def ventanaObrasRecientesArt49 : Anios := ⟨5⟩
def minAniosDocenciaRectorArt49 : Anios := ⟨5⟩
def minAniosTitularTCArt49 : Anios := ⟨3⟩

def mandatoRectorOVicerrectorValidoArt48_51 (aniosPeriodo : Anios) (reelecciones : Nat) : Bool :=
  decide (aniosPeriodo.valor ≤ duracionCargoRectorArt48_51.valor) &&
  decide (reelecciones ≤ maxReeleccionesAutoridadArt48_51_53)

def cumpleRequisitosRectorArt49
    (goceDerechos phdOArteReg : Bool)
    (aniosGestion totalObras obrasRecientes aniosVentanaObras aniosDocencia aniosTitularTC : Nat)
    (concursoPublico enReeleccion : Bool) : Bool :=
  goceDerechos && phdOArteReg && concursoPublico &&
  decide (aniosGestion ≥ minAniosGestionRectorArt49.valor) &&
  decide (aniosDocencia ≥ minAniosDocenciaRectorArt49.valor) &&
  decide (aniosTitularTC ≥ minAniosTitularTCArt49.valor) &&
  (enReeleccion ||
   (decide (totalObras ≥ minObrasRectorArt49) &&
    decide (obrasRecientes ≥ minObrasRecientesRectorArt49) &&
    decide (aniosVentanaObras ≤ ventanaObrasRecientesArt49.valor)))

def cumpleRequisitosVicerrectorAdminArt51
    (goceDerechos maestria : Bool) (aniosGestion aniosDocencia : Nat) : Bool :=
  goceDerechos && maestria &&
  decide (aniosGestion ≥ minAniosGestionRectorArt49.valor) &&
  decide (aniosDocencia ≥ minAniosDocenciaRectorArt49.valor)

def puedeSubrogarRectorArt51_52 (esVicerrectorAdmin : Bool) : Bool :=
  !esVicerrectorAdmin

def participacionAutoridadesCogobiernoValidaArt53_1
    (votosAutoridades votosDocentes : Nat) : Bool :=
  decide (votosAutoridades < votosDocentes)

def cumpleRequisitosAutoridadAcademicaArt54
    (goceDerechos maestriaOPhdOArte obrasRecientes5Anios : Bool) (aniosDocenciaTitular : Nat) : Bool :=
  goceDerechos && maestriaOPhdOArte && obrasRecientes5Anios &&
  decide (aniosDocenciaTitular ≥ minAniosDocenciaRectorArt49.valor)

def minAnioCarreraVotoEstudiantilArt55 : Anios := ⟨2⟩

def estudianteHabilitadoVotarRectorArt55 (matriculaRegular : Bool) (anioCarrera : Anios) : Bool :=
  matriculaRegular && decide (anioCarrera.valor ≥ minAnioCarreraVotoEstudiantilArt55.valor)

def rectorPuedeIntegrarConsejoRegentesArt55 (conVoto : Bool) : Bool :=
  !conVoto

def listaEleccionValidaArt56 (alternancia paridadGenero : Bool) : Bool :=
  alternancia && paridadGenero

def minBpsVotoEstudiantilEleccionArt57 : PuntosBase := ⟨1000⟩ -- 10%
def maxBpsVotoEstudiantilEleccionArt57 : PuntosBase := ⟨5000⟩ -- 50%
def minBpsServidoresArt58_62 : PuntosBase := ⟨100⟩           -- 1%
def maxBpsServidoresArt58_62 : PuntosBase := ⟨500⟩           -- 5%
def minBpsCogobiernoEstudiantilArt60 : PuntosBase := ⟨2500⟩  -- 25%
def maxBpsCogobiernoEstudiantilArt60 : PuntosBase := ⟨5000⟩  -- 50%
def minBpsMallaEstudiantilArt61 : PuntosBase := ⟨5000⟩       -- 50%

def porcentajeVotoEstudiantilEleccionValidoArt57 (votosEstudiantes totalAcademicos : Nat) : Bool :=
  totalAcademicos > 0 &&
  decide (votosEstudiantes * 10000 ≥ totalAcademicos * minBpsVotoEstudiantilEleccionArt57.valor) &&
  decide (votosEstudiantes * 10000 ≤ totalAcademicos * maxBpsVotoEstudiantilEleccionArt57.valor)

def porcentajeServidoresValidoArt58 (votosServidores totalAcademicos : Nat) : Bool :=
  totalAcademicos > 0 &&
  decide (votosServidores * 10000 ≥ totalAcademicos * minBpsServidoresArt58_62.valor) &&
  decide (votosServidores * 10000 ≤ totalAcademicos * maxBpsServidoresArt58_62.valor)

def porcentajeCogobiernoEstudiantilValidoArt60 (repEstudiantes totalAcademicos : Nat) : Bool :=
  totalAcademicos > 0 &&
  decide (repEstudiantes * 10000 ≥ totalAcademicos * minBpsCogobiernoEstudiantilArt60.valor) &&
  decide (repEstudiantes * 10000 ≤ totalAcademicos * maxBpsCogobiernoEstudiantilArt60.valor)

def cumpleRequisitosRepEstudiantilArt61
    (promedioMuyBueno planTrabajo : Bool) (creditosAprobados creditosTotales : Nat) : Bool :=
  promedioMuyBueno && planTrabajo && creditosTotales > 0 &&
  decide (creditosAprobados * 10000 ≥ creditosTotales * minBpsMallaEstudiantilArt61.valor)

def participacionServidoresCogobiernoValidaArt62
    (repServidores totalAcademicos : Nat) (esDecisionAcademica : Bool) : Bool :=
  !esDecisionAcademica && porcentajeServidoresValidoArt58 repServidores totalAcademicos

def quorumCogobiernoValidoArt63 (presentes totalMiembros : Nat) (integracionLegal : Bool) : Bool :=
  integracionLegal && totalMiembros > 0 && decide (2 * presentes > totalMiembros)

def solicitudRemocionAutoridadValidaArt64_1
    (votosOCS totalOCS : Nat) (reincidenciaMuyGraveOIncumplimientoIntervencion : Bool) : Bool :=
  reincidenciaMuyGraveOIncumplimientoIntervencion && totalOCS > 0 &&
  decide (3 * votosOCS ≥ 2 * totalOCS)

def regimenLaboralYProhibicionJubilacionForzosaArt70
    (obligadoAJubilarsePorEdad financiadoFondoPrivadoConEstado : Bool) : Bool :=
  !obligadoAJubilarsePorEdad && !financiadoFondoPrivadoConEstado

-- Título IV: Igualdad de Oportunidades (Arts. 71–92)
def minBpsBecasRegularesArt77 : PuntosBase := ⟨1000⟩ -- 10%
def minBpsBecasConvenioArt77 : PuntosBase := ⟨2500⟩  -- 25%
def minBpsMatriculaGratuidadArt80 : PuntosBase := ⟨6000⟩ -- 60%
def umbralBpsPerdidaGratuidadArt80 : PuntosBase := ⟨3000⟩ -- 30%
def maxMatriculasMateriaArt84 : Nat := 3

def cobroDerechosGradoPermitidoArt73 : Bool := false

def cumpleCuotaBecasArt77 (becarios estudiantesRegulares : Nat) : Bool :=
  estudiantesRegulares > 0 &&
  decide (becarios * 10000 ≥ estudiantesRegulares * minBpsBecasRegularesArt77.valor)

def cumpleCuotaBecasConvenioArt77 (transferenciasEstudiantes asignacionEstatal : CentavosUSD) : Bool :=
  asignacionEstatal.valor > 0 &&
  decide (transferenciasEstudiantes.valor * 10000 ≥ asignacionEstatal.valor * minBpsBecasConvenioArt77.valor)

def mantieneGratuidadArt80
    (esPublicaHasta3erNivel primeraMatricula primeraCarreraOHomologada : Bool)
    (creditosMatriculados creditosPermitidosPeriodo creditosReprobadosAcum creditosCursadosAcum : Nat) : Bool :=
  esPublicaHasta3erNivel && primeraMatricula && primeraCarreraOHomologada &&
  creditosPermitidosPeriodo > 0 &&
  decide (creditosMatriculados * 10000 ≥ creditosPermitidosPeriodo * minBpsMatriculaGratuidadArt80.valor) &&
  (creditosCursadosAcum == 0 ||
   decide (creditosReprobadosAcum * 10000 < creditosCursadosAcum * umbralBpsPerdidaGratuidadArt80.valor))

def ingresoIESPublicaValidoArt81_82 (tituloBachiller cumplioNivelacionYAdmision : Bool) : Bool :=
  tituloBachiller && cumplioNivelacionYAdmision

def matriculaMateriaPermitidaArt84 (numeroMatricula : Nat) (casoExcepcionalNormativa : Bool) : Bool :=
  numeroMatricula > 0 &&
  (decide (numeroMatricula < maxMatriculasMateriaArt84) ||
   (decide (numeroMatricula == maxMatriculasMateriaArt84) && casoExcepcionalNormativa))

def excedentesParticularDestinoValidoArt89 (destinadoAPatrimonioInstitucional : Bool) : Bool :=
  destinadoAPatrimonioInstitucional

-- Título V: Calidad (Arts. 93–106)
def minVigenciaCriteriosCACESArt95 : Anios := ⟨3⟩
def maxPlanMejoramientoArt96_1 : Anios := ⟨3⟩
def umbralBpsReprobacionIntervencionArt103 : PuntosBase := ⟨4000⟩ -- 40%
def ocasionesConsecutivasIntervencionArt103 : Nat := 2

def criteriosEvaluacionVigentesArt95 (aniosVigenciaPrevia : Anios) : Bool :=
  decide (aniosVigenciaPrevia.valor ≥ minVigenciaCriteriosCACESArt95.valor)

def planMejoramientoEnPlazoArt96_1 (aniosPlan : Anios) : Bool :=
  decide (aniosPlan.valor ≤ maxPlanMejoramientoArt96_1.valor)

def procedeIntervencionPorExamenArt103
    (reprobados1 total1 reprobados2 total2 ocasionesConsecutivas : Nat) : Bool :=
  decide (ocasionesConsecutivas ≥ ocasionesConsecutivasIntervencionArt103) &&
  total1 > 0 && total2 > 0 &&
  decide (reprobados1 * 10000 > total1 * umbralBpsReprobacionIntervencionArt103.valor) &&
  decide (reprobados2 * 10000 > total2 * umbralBpsReprobacionIntervencionArt103.valor)

-- Título VI: Pertinencia y Creación de IES (Arts. 107–115-11)
def plazoInformeCreacionArt108_112 : Dias := ⟨100⟩
def minAniosGestionConservatorioOInstitutoArt108_2_115_7 : Anios := ⟨5⟩
def minAniosDocenciaInstitutoUnivArt115_7 : Anios := ⟨3⟩
def minAniosGestionAutoridadUnivArt115_10 : Anios := ⟨3⟩
def minAniosDocenciaAutoridadUnivArt115_10 : Anios := ⟨2⟩
def minBpsDocentesTiempoCompletoArt109 : PuntosBase := ⟨5000⟩ -- 50%
def aniosProyeccionFinancieraArt109 : Anios := ⟨5⟩
def terminoTransferenciaBienesArt113 : Dias := ⟨90⟩

def tramiteCreacionUniversidadValidoArt108_112
    (informePlanificacion informeCACES informeFavorableCES : Bool)
    (diasPlanificacion diasCACES diasCES : Dias) : Bool :=
  informePlanificacion && informeCACES && informeFavorableCES &&
  decide (diasPlanificacion.valor ≤ plazoInformeCreacionArt108_112.valor) &&
  decide (diasCACES.valor ≤ plazoInformeCreacionArt108_112.valor) &&
  decide (diasCES.valor ≤ plazoInformeCreacionArt108_112.valor)

def propuestaCreacionIESCumpleArt109_110
    (docentesTC totalDocentes aniosProyeccion : Nat)
    (particularRequiereRentasEstado : Bool) : Bool :=
  !particularRequiereRentasEstado && totalDocentes > 0 &&
  decide (docentesTC * 10000 ≥ totalDocentes * minBpsDocentesTiempoCompletoArt109.valor) &&
  decide (aniosProyeccion ≥ aniosProyeccionFinancieraArt109.valor)

def transferenciaBienesCreacionEnTerminoArt113 (diasDesdeCreacion : Dias) : Bool :=
  decide (diasDesdeCreacion.valor ≤ terminoTransferenciaBienesArt113.valor)

def cumpleRequisitosRectorInstitutoUnivArt115_7
    (goceDerechos maestriaOSuperior concursoPublico : Bool) (aniosGestion aniosDocencia : Nat) : Bool :=
  goceDerechos && maestriaOSuperior && concursoPublico &&
  decide (aniosGestion ≥ minAniosGestionConservatorioOInstitutoArt108_2_115_7.valor) &&
  decide (aniosDocencia ≥ minAniosDocenciaInstitutoUnivArt115_7.valor)

def cumpleRequisitosAutoridadInstitutoUnivArt115_10
    (goceDerechos tercerNivel : Bool) (aniosGestion aniosDocencia : Nat) : Bool :=
  goceDerechos && tercerNivel &&
  decide (aniosGestion ≥ minAniosGestionAutoridadUnivArt115_10.valor) &&
  decide (aniosDocencia ≥ minAniosDocenciaAutoridadUnivArt115_10.valor)

-- Título VII: Integralidad y Títulos (Arts. 116–144)
def tituloOfertablePorIESArt118_122 (nivel : NivelFormacionLOESArt118) (acreditadaDoctoradoCACES : Bool) : Bool :=
  match nivel with
  | .tituloIntermedioAcumulativo => false
  | .cuartoNivelPosgradoAcademico => acreditadaDoctoradoCACES
  | _ => true

def reconocimientoTituloExtranjeroValidoArt126
    (institucionAcreditadaOrigen comparableConNivelLOES : Bool) : Bool :=
  institucionAcreditadaOrigen && comparableConNivelLOES

def funcionamientoSinAutorizacionProhibidoArt134 (autorizadaLegalmente : Bool) : Bool :=
  autorizadaLegalmente

-- Título VIII: Personal Académico (Arts. 145–158)
def horasTiempoCompletoArt149 : Horas := ⟨40⟩
def horasMedioTiempoArt149 : Horas := ⟨20⟩
def minAniosDocenciaTitularPrincipalArt150 : Anios := ⟨4⟩
def minBpsJuradoExternoArt152 : PuntosBase := ⟨4000⟩ -- 40%
def minAniosSabaticoArt158 : Anios := ⟨6⟩
def maxMesesSabaticoArt158 : Meses := ⟨12⟩

def dedicacionHorariaValidaArt149 (d : DedicacionDocenteArt149) (horasSemanales : Horas) : Bool :=
  match d with
  | .tiempoCompleto => decide (horasSemanales.valor == horasTiempoCompletoArt149.valor)
  | .medioTiempo => decide (horasSemanales.valor == horasMedioTiempoArt149.valor)
  | .tiempoParcial => decide (horasSemanales.valor < horasMedioTiempoArt149.valor)

def cumpleRequisitosTitularPrincipalArt150
    (phdOTrayectoria publicaciones concursoPublico : Bool) (aniosDocencia : Nat) : Bool :=
  phdOTrayectoria && publicaciones && concursoPublico &&
  decide (aniosDocencia ≥ minAniosDocenciaTitularPrincipalArt150.valor)

def restriccionCargaDocentePorEdadProhibidaArt150_1 (limitadoPorEdad : Bool) : Bool :=
  !limitadoPorEdad

def juradoConcursoPublicoValidoArt152 (juradosExternos totalJurados : Nat) : Bool :=
  totalJurados > 0 &&
  decide (juradosExternos * 10000 ≥ totalJurados * minBpsJuradoExternoArt152.valor)

def permisoSabaticoValidoArt158
    (titularPrincipalTC : Bool) (aniosIninterrumpidos : Anios) (mesesSolicitados : Meses) : Bool :=
  titularPrincipalTC &&
  decide (aniosIninterrumpidos.valor ≥ minAniosSabaticoArt158.valor) &&
  decide (mesesSolicitados.valor ≤ maxMesesSabaticoArt158.valor)

-- Título IX: Organismos del SES (Arts. 159–196)
def maxBpsMultaLucroArt161 : PuntosBase := ⟨1000⟩ -- 10%
def maxAniosInhabilitacionLucroArt161 : Anios := ⟨10⟩
def aniosEnfriamientoConsejeroArt166_171 : Anios := ⟨2⟩
def minBpsMallaEstudianteCESArt167 : PuntosBase := ⟨8000⟩ -- 80%
def duracionConsejeroArt168_175 : Anios := ⟨5⟩
def plazoPlanDesarrolloCESArt169 : Dias := ⟨90⟩
def terminoAprobacionCarrerasArt169 : Dias := ⟨45⟩
def minVigenciaCertificadoCACESArt174 : Anios := ⟨3⟩
def duracionAsambleaSESArt188_189 : Anios := ⟨2⟩
def miembrosDirectorioAsambleaArt192 : Nat := 11

def sancionLucroValidaArt161
    (montoContrato : CentavosUSD) (multaAplicada : CentavosUSD) (aniosInhabilitacion : Anios) : Bool :=
  decide (multaAplicada.valor * 10000 ≤ montoContrato.valor * maxBpsMultaLucroArt161.valor) &&
  decide (aniosInhabilitacion.valor ≤ maxAniosInhabilitacionLucroArt161.valor)

def exConsejeroPuedePostularAutoridadIESArt166_171 (aniosDesdeSalida : Anios) : Bool :=
  decide (aniosDesdeSalida.valor ≥ aniosEnfriamientoConsejeroArt166_171.valor)

def estudianteCESValidoArt167 (promedioMuyBueno : Bool) (creditosAprobados creditosTotales : Nat) : Bool :=
  promedioMuyBueno && creditosTotales > 0 &&
  decide (creditosAprobados * 10000 ≥ creditosTotales * minBpsMallaEstudianteCESArt167.valor)

def mandatoConsejeroValidoArt168_175 (aniosEnCargo : Anios) (reelecciones : Nat) : Bool :=
  decide (aniosEnCargo.valor ≤ duracionConsejeroArt168_175.valor) &&
  decide (reelecciones ≤ maxReeleccionesAutoridadArt48_51_53)

def planDesarrolloCESEnPlazoArt169 (diasGestion : Dias) : Bool :=
  decide (diasGestion.valor ≤ plazoPlanDesarrolloCESArt169.valor)

def aprobacionCarreraPorSilencioPositivoArt169 (diasSinRespuestaCES : Dias) : Bool :=
  decide (diasSinRespuestaCES.valor > terminoAprobacionCarrerasArt169.valor)

def certificadoAcreditacionCACESVigenteArt174 (aniosVigencia : Anios) : Bool :=
  decide (aniosVigencia.valor ≥ minVigenciaCertificadoCACESArt174.valor)

def asambleaSESYDirectorioValidosArt188_192 (aniosPeriodo : Anios) (miembrosDirectorio : Nat) : Bool :=
  decide (aniosPeriodo.valor ≤ duracionAsambleaSESArt188_189.valor) &&
  decide (miembrosDirectorio == miembrosDirectorioAsambleaArt192)

-- Títulos X–XI: Intervención, Suspensión, Extinción y Sanciones (Arts. 197–211)
def plazoSuspensionAutoridadesIntervencionArt197 : Dias := ⟨30⟩
def maxDiasSuspensionAutoridadArt204 : Dias := ⟨180⟩
def plazoResolucionDisciplinariaArt207 : Dias := ⟨60⟩

def suspensionAutoridadesEnPlazoIntervencionArt197 (diasDesdeInicio : Dias) (autorizacionCES : Bool) : Bool :=
  autorizacionCES && decide (diasDesdeInicio.valor ≤ plazoSuspensionAutoridadesIntervencionArt197.valor)

def extincionIESValidaArt202 (esInstitutoOConservatorio intervencionYSuspensionPrevias suspensionCACES : Bool) : Bool :=
  esInstitutoOConservatorio || intervencionYSuspensionPrevias || suspensionCACES

def sancionAutoridadCESValidaArt204 (diasSuspensionSinRemuneracion : Dias) : Bool :=
  decide (diasSuspensionSinRemuneracion.valor ≤ maxDiasSuspensionAutoridadArt204.valor)

def competenciaDisciplinariaArt207
    (gravedad : GravedadFaltaArt207) (sancion : SancionDisciplinariaArt207)
    (resuelveOCS : Bool) (diasResolucion : Dias) : Bool :=
  decide (diasResolucion.valor ≤ plazoResolucionDisciplinariaArt207.valor) &&
  (match sancion with
   | .separacionDefinitiva => resuelveOCS
   | _ =>
       match gravedad with
       | .muyGraveCompetenciaOCS => resuelveOCS
       | _ => true)

def clausuraInmediataSinAutorizacionArt209 (sinAutorizacionLegal : Bool) : Bool :=
  sinAutorizacionLegal

def suspensionInjustificadaCursosSancionableArt210 (planContingenciaCES : Bool) : Bool :=
  planContingenciaCES

-- Disposiciones Generales, Transitorias y Final
def maxBpsAutogestionJubilacionDT19 : PuntosBase := ⟨3000⟩ -- 30%
def plazoDenunciaDelitosSexualesDT11_2 : Dias := ⟨60⟩
def plazoImprorrogableIntervencionDT7_2 : Dias := ⟨180⟩
def minMesesEvaluacionDT14_2 : Meses := ⟨18⟩

def jubilacionComplementariaAutogestionValidaDT19
    (recursosAutogestion porcentajeAutogestion : Nat) (autorizacionFinanzas : Bool) : Bool :=
  autorizacionFinanzas &&
  (recursosAutogestion == 0 ||
   decide (porcentajeAutogestion * 10000 ≤ recursosAutogestion * maxBpsAutogestionJubilacionDT19.valor))

def denunciaDelitosSexualesNormadaEnPlazoDT11_2 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoDenunciaDelitosSexualesDT11_2.valor)

def intervencionTransitoriaEnPlazoDT7_2 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoImprorrogableIntervencionDT7_2.valor)

def evaluacionTransitoriaExcepcion3AniosDT14_2 (mesesTranscurridos : Meses) : Bool :=
  decide (mesesTranscurridos.valor ≤ minMesesEvaluacionDT14_2.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 326/326
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa, resumen := "Ámbito y objeto general regulatorio del sistema de educación superior.", funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .regla_determinista, resumen := "Objeto de garantizar acceso, permanencia, movilidad, egreso y gratuidad pública hasta el tercer nivel.", funcionesAsociadas := ["gratuidadAplicaNivelArt2_11"] }
  , { unidadId := "art-3", categoria := .no_operativa, resumen := "Definición teleológica de la educación superior como derecho y bien público social.", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .no_operativa, resumen := "Principio declarativo del derecho a la educación superior basado en méritos.", funcionesAsociadas := [] }
  , { unidadId := "art-5", categoria := .regla_determinista, resumen := "Catálogo de derechos de las y los estudiantes (literales a–j).", funcionesAsociadas := ["derechosEstudiantilesYDocentesGarantizadosArt5_7"] }
  , { unidadId := "art-6", categoria := .regla_determinista, resumen := "Catálogo de derechos de profesores e investigadores (literales a–i).", funcionesAsociadas := ["derechosEstudiantilesYDocentesGarantizadosArt5_7"] }
  , { unidadId := "art-6-1", categoria := .regla_determinista, resumen := "Deberes de profesores e investigadores (literales a–f).", funcionesAsociadas := ["derechosEstudiantilesYDocentesGarantizadosArt5_7"] }
  , { unidadId := "art-7", categoria := .regla_determinista, resumen := "Garantía de accesibilidad técnica y servicios de interpretación para personas con discapacidad.", funcionesAsociadas := ["derechosEstudiantilesYDocentesGarantizadosArt5_7"] }
  , { unidadId := "art-8", categoria := .no_operativa, resumen := "Fines programáticos de la educación superior (literales a–m).", funcionesAsociadas := [] }
  , { unidadId := "art-9", categoria := .no_operativa, resumen := "Principio declarativo de articulación con el buen vivir.", funcionesAsociadas := [] }
  , { unidadId := "art-10", categoria := .no_operativa, resumen := "Principio de educación a lo largo de la vida y articulación internivel.", funcionesAsociadas := [] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Deberes estatales de provisión de recursos y garantía de gratuidad hasta tercer nivel.", funcionesAsociadas := ["gratuidadAplicaNivelArt2_11"] }
  , { unidadId := "art-12", categoria := .no_operativa, resumen := "Principios rectores del Sistema de Educación Superior.", funcionesAsociadas := [] }
  , { unidadId := "art-13", categoria := .no_operativa, resumen := "Funciones generales del Sistema de Educación Superior (literales a–s).", funcionesAsociadas := [] }
  , { unidadId := "art-14", categoria := .definicion, resumen := "Tipología de instituciones del Sistema: universidades/politécnicas, institutos y conservatorios.", funcionesAsociadas := ["institucionEsDelSistemaArt14"] }
  , { unidadId := "art-15", categoria := .definicion, resumen := "Organismos públicos del Sistema: CES, CACES y órgano rector de política pública.", funcionesAsociadas := ["organismoPublicoSESValidoArt15"] }
  , { unidadId := "art-16", categoria := .definicion, resumen := "Organismos de consulta: Asamblea del SES y Comités Regionales Consultivos.", funcionesAsociadas := ["esOrganismoConsultaArt16_184"] }
  , { unidadId := "art-17", categoria := .definicion, resumen := "Reconocimiento de autonomía académica, administrativa, financiera y orgánica.", funcionesAsociadas := ["autonomiaResponsableAplicaArt17_18"] }
  , { unidadId := "art-18", categoria := .definicion, resumen := "Contenido específico de la autonomía responsable (literales a–i).", funcionesAsociadas := ["autonomiaResponsableAplicaArt17_18"] }
  , { unidadId := "art-19", categoria := .regla_derrotable, resumen := "Inviolabilidad de recintos universitarios, salvo casos de domicilio o auxilio solicitado por representante legal.", funcionesAsociadas := ["ingresoFuerzaPublicaRecintoValidoArt19"] }
  , { unidadId := "art-20", categoria := .definicion, resumen := "Fuentes constitutivas del patrimonio y financiamiento de las IES (literales a–n).", funcionesAsociadas := ["cuentaDestinoRecursoArt21"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Acreditación en Cuenta Única del Tesoro vs. cuentas en BCE con plazo de 15 días para autorización.", funcionesAsociadas := ["cuentaDestinoRecursoArt21", "autorizacionCuentaBCEEnPlazoArt21", "puedeAbrirCuentaDirectoBCEArt21"] }
  , { unidadId := "art-22", categoria := .regla_derrotable, resumen := "Prohibición al Ejecutivo de privar rentas o retardar transferencias salvo casos previstos en la Ley.", funcionesAsociadas := ["retardoORetencionRentasProhibidoArt22_23"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Garantía de financiamiento anual obligatorio en el Presupuesto General del Estado.", funcionesAsociadas := ["retardoORetencionRentasProhibidoArt22_23"] }
  , { unidadId := "art-23-1", categoria := .regla_determinista, resumen := "Régimen especial de contratación pública para IES públicas.", funcionesAsociadas := ["autonomiaResponsableAplicaArt17_18"] }
  , { unidadId := "art-24", categoria := .regla_mixta, resumen := "Fórmula de distribución de recursos estatales y régimen de universidades de convenio internacional.", funcionesAsociadas := ["formulaDistribucionValidaArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista, resumen := "Rendición de cuentas de fondos públicos conforme a Contraloría y LOTAIP.", funcionesAsociadas := ["cumpleRendicionCuentasIESArt25_27"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Control de fondos no estatales (OCS/CES/SRI) y auditoría estatal por CGE en públicas.", funcionesAsociadas := ["cumpleRendicionCuentasIESArt25_27"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Obligación anual de rendir cuentas a la sociedad y al CES.", funcionesAsociadas := ["cumpleRendicionCuentasIESArt25_27"] }
  , { unidadId := "art-28", categoria := .regla_derrotable, resumen := "Fuentes complementarias de ingresos y exoneraciones tributarias sujetas a destino exclusivo.", funcionesAsociadas := ["exoneracionIngresosComplementariosArt28"] }
  , { unidadId := "art-29", categoria := .regla_mixta, resumen := "Distribución de incrementos FOPEDEUPO por CES sobre informes SENESCYT.", funcionesAsociadas := ["formulaDistribucionValidaArt24"] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Seis obligaciones de universidades particulares cofinanciadas, becas y reintegro de saldos.", funcionesAsociadas := ["particularCofinanciadaElegibleArt30", "saldoAPagarBecaParcialArt30"] }
  , { unidadId := "art-31", categoria := .regla_derrotable, resumen := "Exoneración tributaria de legados y donaciones a IES, CES y CACES y destino legal.", funcionesAsociadas := ["exencionTributariaIESArt37_39"] }
  , { unidadId := "art-32", categoria := .regla_derrotable, resumen := "Tarifas preferenciales de software; exención de software libre para particulares y justificación OCS en públicas.", funcionesAsociadas := ["softwareConLicenciaPermitidoArt32"] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "Acreditación automática de rentas por el Ministerio de Finanzas.", funcionesAsociadas := ["retardoORetencionRentasProhibidoArt22_23"] }
  , { unidadId := "art-34", categoria := .regla_derrotable, resumen := "Endeudamiento público limitado a inversión, infraestructura y equipamiento en IES públicas.", funcionesAsociadas := ["endeudamientoPublicoValidoArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "Acceso preferente y simplificado a recursos concursables de investigación e innovación.", funcionesAsociadas := ["cumpleAsignacionInvestigacionArt36"] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "Asignación presupuestaria mínima obligatoria del 6% (600 bps) para investigación y becas doctorales.", funcionesAsociadas := ["minBpsInvestigacionArt36", "cumpleAsignacionInvestigacionArt36"] }
  , { unidadId := "art-37", categoria := .regla_derrotable, resumen := "Exoneraciones tributarias fiscales, municipales y CGE, salvo obligación proporcional de contraparte.", funcionesAsociadas := ["exencionTributariaIESArt37_39"] }
  , { unidadId := "art-38", categoria := .regla_derrotable, resumen := "Exoneración de derechos aduaneros sujeta a utilidad directa académica o investigativa.", funcionesAsociadas := ["exencionTributariaIESArt37_39"] }
  , { unidadId := "art-39", categoria := .regla_derrotable, resumen := "Exclusión de exoneraciones para actividades comerciales ajenas al proceso académico.", funcionesAsociadas := ["exencionTributariaIESArt37_39"] }
  , { unidadId := "art-40", categoria := .regla_derrotable, resumen := "Enajenación de bienes y restricción de donaciones exclusivamente al sector público para IES con rentas estatales.", funcionesAsociadas := ["donacionIESValidaArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Destino del patrimonio institucional en caso de extinción según régimen público o particular.", funcionesAsociadas := ["destinoPatrimonioExtincionValidoArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Entrega anual obligatoria de presupuestos y liquidaciones al SNIESE (estado modulado documentado).", funcionesAsociadas := ["transparenciaPresupuestoYRemuneracionesArt42_43", "estadoUnidadCorpusLOES"] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Publicación obligatoria de remuneraciones en portal e integración al SNIESE (estado modulado documentado).", funcionesAsociadas := ["transparenciaPresupuestoYRemuneracionesArt42_43", "estadoUnidadCorpusLOES"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Jurisdicción coactiva de IES públicas y organismos públicos del Sistema.", funcionesAsociadas := ["procedeJurisdiccionCoactivaArt44"] }
  , { unidadId := "art-45", categoria := .definicion, resumen := "Definición del principio de cogobierno como dirección compartida de estamentos.", funcionesAsociadas := ["ocsValidoArt47"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Órganos colegiados y medidas de acción afirmativa para participación paritaria.", funcionesAsociadas := ["ocsValidoArt47"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Órgano Colegiado Superior obligatorio garantizando al menos 1 representante al estamento de menor proporción.", funcionesAsociadas := ["ocsValidoArt47"] }
  , { unidadId := "art-47-1", categoria := .regla_determinista, resumen := "Consejo de Regentes en IES particulares: entre 5 y 7 miembros, con máximo 2 promotores o fundadores.", funcionesAsociadas := ["consejoRegentesValidoArt47_1"] }
  , { unidadId := "art-47-2", categoria := .regla_determinista, resumen := "Deberes y atribuciones del Consejo de Regentes en IES particulares.", funcionesAsociadas := ["consejoRegentesValidoArt47_1"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Rector como primera autoridad ejecutiva, dedicación a tiempo completo, período de 5 años y 1 reelección.", funcionesAsociadas := ["mandatoRectorOVicerrectorValidoArt48_51"] }
  , { unidadId := "art-49", categoria := .regla_derrotable, resumen := "Requisitos para Rector: PhD, 5 años gestión, 6 obras (2 últimos 5 años, salvo reelección), 5 años docencia (3 titular TC).", funcionesAsociadas := ["cumpleRequisitosRectorArt49", "fronteraArt49TrayectoriaArtistica"] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Deberes del Rector e informe anual de rendición de cuentas.", funcionesAsociadas := ["cumpleRendicionCuentasIESArt25_27"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Vicerrectores: requisitos, prohibición de subrogación por Vicerrector Administrativo, 5 años y 1 reelección.", funcionesAsociadas := ["cumpleRequisitosVicerrectorAdminArt51", "puedeSubrogarRectorArt51_52", "mandatoRectorOVicerrectorValidoArt48_51"] }
  , { unidadId := "art-52", categoria := .regla_determinista, resumen := "Subrogación de autoridades y derecho de reintegro a actividad académica previa.", funcionesAsociadas := ["puedeSubrogarRectorArt51_52"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Designación de autoridades académicas (decano/subdecano) con 1 reelección.", funcionesAsociadas := ["mandatoRectorOVicerrectorValidoArt48_51"] }
  , { unidadId := "art-53-1", categoria := .regla_determinista, resumen := "Participación de autoridades académicas en cogobierno en porcentaje inferior al de docentes.", funcionesAsociadas := ["participacionAutoridadesCogobiernoValidaArt53_1"] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Requisitos de autoridad académica: maestría/PhD, obras en últimos 5 años y 5 años como docente titular.", funcionesAsociadas := ["cumpleRequisitosAutoridadAcademicaArt54"] }
  , { unidadId := "art-55", categoria := .regla_derrotable, resumen := "Elección universal en públicas (estudiantes desde 2.º año), ternas en particulares y exclusión del Rector del Consejo de Regentes.", funcionesAsociadas := ["estudianteHabilitadoVotarRectorArt55", "rectorPuedeIntegrarConsejoRegentesArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Integración de listas electorales con alternancia y paridad de género.", funcionesAsociadas := ["listaEleccionValidaArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Ponderación del voto estudiantil del 10% al 50% en elección de Rector/Vicerrectores (estado modulado documentado).", funcionesAsociadas := ["porcentajeVotoEstudiantilEleccionValidoArt57", "estadoUnidadCorpusLOES"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Ponderación del voto de servidores y trabajadores del 1% al 5% en elección de Rector/Vicerrectores.", funcionesAsociadas := ["porcentajeServidoresValidoArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "Elección por votación universal de representantes docentes ante órganos de cogobierno.", funcionesAsociadas := ["listaEleccionValidaArt56"] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "Participación estudiantil del 25% al 50% en cogobierno y 1 reelección (estado modulado documentado).", funcionesAsociadas := ["porcentajeCogobiernoEstudiantilValidoArt60", "estadoUnidadCorpusLOES"] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "Requisitos estudiantiles para cogobierno: promedio muy bueno, >= 50% de malla aprobada y plan de trabajo.", funcionesAsociadas := ["cumpleRequisitosRepEstudiantilArt61"] }
  , { unidadId := "art-62", categoria := .regla_derrotable, resumen := "Participación de servidores y trabajadores del 1% al 5% en cogobierno, excluida en decisiones académicas.", funcionesAsociadas := ["participacionServidoresCogobiernoValidaArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Quórum de cogobierno superior a la mitad y nulidad de decisiones de órganos mal integrados.", funcionesAsociadas := ["quorumCogobiernoValidoArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Mecanismo de referendo universitario vinculante convocado por el Rector o máximo órgano.", funcionesAsociadas := ["quorumCogobiernoValidoArt63"] }
  , { unidadId := "art-64-1", categoria := .regla_determinista, resumen := "Remoción de máximas autoridades por el CES previa solicitud de al menos 2/3 del OCS.", funcionesAsociadas := ["solicitudRemocionAutoridadValidaArt64_1"] }
  , { unidadId := "art-65", categoria := .regla_determinista, resumen := "Designación de autoridades de institutos superiores y conservatorios por órgano rector o universidad promotora.", funcionesAsociadas := ["cumpleRequisitosRectorInstitutoUnivArt115_7"] }
  , { unidadId := "art-66", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-67", categoria := .regla_determinista, resumen := "Responsabilidad personal y pecuniaria de miembros de órganos de gobierno.", funcionesAsociadas := ["quorumCogobiernoValidoArt63"] }
  , { unidadId := "art-68", categoria := .regla_determinista, resumen := "Garantía de organizaciones gremiales y renovación periódica de directivas.", funcionesAsociadas := ["listaEleccionValidaArt56"] }
  , { unidadId := "art-69", categoria := .regla_determinista, resumen := "Denominación exclusiva de Rector para la máxima autoridad ejecutiva.", funcionesAsociadas := ["mandatoRectorOVicerrectorValidoArt48_51"] }
  , { unidadId := "art-70", categoria := .regla_derrotable, resumen := "Régimen laboral (LOSEP/Código Trabajo/Escalafón), prohibición de fondos privados con recursos públicos y prohibición de jubilación forzosa por edad.", funcionesAsociadas := ["regimenLaboralYProhibicionJubilacionForzosaArt70"] }
  , { unidadId := "art-71", categoria := .no_operativa, resumen := "Definición del principio de igualdad de oportunidades en acceso, permanencia, movilidad y egreso.", funcionesAsociadas := [] }
  , { unidadId := "art-72", categoria := .regla_determinista, resumen := "Garantía de acceso para ecuatorianos residentes en el exterior.", funcionesAsociadas := ["ingresoIESPublicaValidoArt81_82"] }
  , { unidadId := "art-73", categoria := .regla_determinista, resumen := "Regulación de aranceles en particulares y prohibición absoluta de cobro por derechos de grado o título.", funcionesAsociadas := ["cobroDerechosGradoPermitidoArt73"] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "Instrumentación obligatoria de políticas de cuotas para grupos históricamente excluidos.", funcionesAsociadas := ["cumpleCuotaBecasArt77"] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "Políticas de participación equitativa de mujeres y grupos excluidos en cogobierno.", funcionesAsociadas := ["listaEleccionValidaArt56"] }
  , { unidadId := "art-76", categoria := .regla_determinista, resumen := "Mecanismos institucionales para hacer efectivas las políticas de cuotas.", funcionesAsociadas := ["cumpleCuotaBecasArt77"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "Becas completas >= 10% de estudiantes regulares y >= 25% de asignación estatal en universidades de convenio internacional.", funcionesAsociadas := ["cumpleCuotaBecasArt77", "cumpleCuotaBecasConvenioArt77"] }
  , { unidadId := "art-78", categoria := .definicion, resumen := "Definición de beca, crédito educativo y ayuda económica y prohibición de garantías como barrera.", funcionesAsociadas := ["cumpleCuotaBecasArt77"] }
  , { unidadId := "art-79", categoria := .no_operativa, resumen := "Fomento estatal de crédito educativo y becas en condiciones favorables.", funcionesAsociadas := [] }
  , { unidadId := "art-80", categoria := .regla_derrotable, resumen := "Gratuidad pública hasta tercer nivel: matrícula >= 60% de créditos, una carrera (salvo homologación) y pérdida por reprobar >= 30% acumulado.", funcionesAsociadas := ["mantieneGratuidadArt80"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Sistema de Nivelación y Admisión para ingreso a IES públicas basado en méritos y nivelación general.", funcionesAsociadas := ["ingresoIESPublicaValidoArt81_82"] }
  , { unidadId := "art-82", categoria := .regla_derrotable, resumen := "Requisitos de ingreso: título de bachiller (o en artes / examen suficiencia en artes) y nivelación en públicas.", funcionesAsociadas := ["ingresoIESPublicaValidoArt81_82"] }
  , { unidadId := "art-83", categoria := .definicion, resumen := "Definición de estudiante regular legalmente matriculado.", funcionesAsociadas := ["estudianteHabilitadoVotarRectorArt55"] }
  , { unidadId := "art-84", categoria := .regla_derrotable, resumen := "Tope ordinario de 2 matrículas por materia, permitiendo tercera matrícula únicamente en casos excepcionales.", funcionesAsociadas := ["matriculaMateriaPermitidaArt84"] }
  , { unidadId := "art-85", categoria := .regla_mixta, resumen := "Políticas generales del CES sobre evaluación estudiantil e incentivos al mérito.", funcionesAsociadas := ["cumpleRequisitosRepEstudiantilArt61"] }
  , { unidadId := "art-86", categoria := .regla_determinista, resumen := "Unidad de bienestar estudiantil y atribuciones obligatorias (violencia, salud mental, discapacidad, lactarios, reclutamiento).", funcionesAsociadas := ["derechosEstudiantilesYDocentesGarantizadosArt5_7"] }
  , { unidadId := "art-87", categoria := .regla_derrotable, resumen := "Requisito previo al grado de prácticas/servicios a la comunidad, con remisión al COFJ en Derecho.", funcionesAsociadas := ["tituloOfertablePorIESArt118_122"] }
  , { unidadId := "art-88", categoria := .no_operativa, resumen := "Orientación preferente de servicios a la comunidad hacia sectores rurales y marginados.", funcionesAsociadas := [] }
  , { unidadId := "art-89", categoria := .regla_determinista, resumen := "Fijación de aranceles en IES particulares y destino obligatorio de excedentes al patrimonio bajo sanción Art. 161.", funcionesAsociadas := ["excedentesParticularDestinoValidoArt89"] }
  , { unidadId := "art-90", categoria := .regla_mixta, resumen := "Criterio de aranceles diferenciados según condición socioeconómica en IES particulares.", funcionesAsociadas := ["excedentesParticularDestinoValidoArt89"] }
  , { unidadId := "art-91", categoria := .regla_determinista, resumen := "No discriminación y acción afirmativa en selección y permanencia del personal académico.", funcionesAsociadas := ["derechosEstudiantilesYDocentesGarantizadosArt5_7"] }
  , { unidadId := "art-92", categoria := .regla_determinista, resumen := "Garantía de no discriminación laboral para servidores públicos y trabajadores de IES.", funcionesAsociadas := ["derechosEstudiantilesYDocentesGarantizadosArt5_7"] }
  , { unidadId := "art-93", categoria := .no_operativa, resumen := "Definición del principio de calidad educativa superior.", funcionesAsociadas := [] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "Sistema de Aseguramiento de la Calidad liderado por CACES y reconocimiento de acreditaciones internacionales.", funcionesAsociadas := ["certificadoAcreditacionCACESVigenteArt174"] }
  , { unidadId := "art-95", categoria := .regla_mixta, resumen := "Modelos CACES con vigencia mínima obligatoria de 3 años previos a la evaluación externa.", funcionesAsociadas := ["criteriosEvaluacionVigentesArt95", "fronteraArt95CalidadEducativa"] }
  , { unidadId := "art-96", categoria := .definicion, resumen := "Concepto de aseguramiento interno de la calidad.", funcionesAsociadas := ["criteriosEvaluacionVigentesArt95"] }
  , { unidadId := "art-96-1", categoria := .regla_determinista, resumen := "Plan de mejoramiento de hasta 3 años ante no acreditación y cierre si persiste incumplimiento.", funcionesAsociadas := ["planMejoramientoEnPlazoArt96_1"] }
  , { unidadId := "art-97", categoria := .definicion, resumen := "Cualificación académica sin fines de acreditación con metodología medible y reproducible.", funcionesAsociadas := ["certificadoAcreditacionCACESVigenteArt174"] }
  , { unidadId := "art-98", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-99", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-100", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-101", categoria := .regla_determinista, resumen := "Código de ética, declaración juramentada y ausencia de conflicto de intereses de pares evaluadores.", funcionesAsociadas := ["criteriosEvaluacionVigentesArt95"] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "Banco de pares evaluadores con cuarto nivel y comisión de servicios obligatoria.", funcionesAsociadas := ["criteriosEvaluacionVigentesArt95"] }
  , { unidadId := "art-103", categoria := .regla_determinista, resumen := "Examen nacional de último año; reprobación > 40% en 2 ocasiones consecutivas activa intervención parcial.", funcionesAsociadas := ["procedeIntervencionPorExamenArt103"] }
  , { unidadId := "art-104", categoria := .regla_determinista, resumen := "Examen de habilitación profesional obligatorio en carreras de interés público (vida, salud, seguridad).", funcionesAsociadas := ["procedeIntervencionPorExamenArt103"] }
  , { unidadId := "art-105", categoria := .regla_determinista, resumen := "Inclusión obligatoria de criterios de creación en evaluaciones de calidad.", funcionesAsociadas := ["criteriosEvaluacionVigentesArt95"] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "Responsabilidad del CACES sobre costos de evaluaciones externas y acreditaciones.", funcionesAsociadas := ["certificadoAcreditacionCACESVigenteArt174"] }
  , { unidadId := "art-107", categoria := .no_operativa, resumen := "Definición del principio de pertinencia.", funcionesAsociadas := [] }
  , { unidadId := "art-108", categoria := .regla_determinista, resumen := "Creación de universidades por Ley previo informe CES basado en informes de planificación y CACES (máx. 100 días cada uno).", funcionesAsociadas := ["tramiteCreacionUniversidadValidoArt108_112"] }
  , { unidadId := "art-108-1", categoria := .regla_determinista, resumen := "Creación de conservatorios superiores por resolución CES con informes CACES y planificación.", funcionesAsociadas := ["tramiteCreacionUniversidadValidoArt108_112"] }
  , { unidadId := "art-108-2", categoria := .regla_determinista, resumen := "Requisitos para Rector de conservatorio superior (incl. 5 años experiencia en gestión).", funcionesAsociadas := ["cumpleRequisitosRectorInstitutoUnivArt115_7"] }
  , { unidadId := "art-109", categoria := .regla_determinista, resumen := "Doce requisitos de propuesta de creación (incl. >= 50% planta TC con posgrado y estudio financiero a 5 años).", funcionesAsociadas := ["propuestaCreacionIESCumpleArt109_110"] }
  , { unidadId := "art-110", categoria := .regla_determinista, resumen := "Prohibición de aprobar universidades particulares que requieran asignaciones y rentas del Estado.", funcionesAsociadas := ["propuestaCreacionIESCumpleArt109_110"] }
  , { unidadId := "art-111", categoria := .regla_mixta, resumen := "Supeditación de creación y financiamiento de IES públicas a requerimientos del desarrollo nacional.", funcionesAsociadas := ["propuestaCreacionIESCumpleArt109_110"] }
  , { unidadId := "art-112", categoria := .regla_determinista, resumen := "Plazo máximo de 100 días del CES para análisis técnico y prohibición de silencio administrativo.", funcionesAsociadas := ["tramiteCreacionUniversidadValidoArt108_112"] }
  , { unidadId := "art-113", categoria := .regla_determinista, resumen := "Término de 90 días para transferencia de dominio de bienes tras creación, bajo suspensión automática y derogatoria.", funcionesAsociadas := ["transferenciaBienesCreacionEnTerminoArt113"] }
  , { unidadId := "art-114", categoria := .no_operativa, resumen := "Objetivo de la formación técnica y tecnológica de tercer y cuarto nivel.", funcionesAsociadas := [] }
  , { unidadId := "art-115", categoria := .definicion, resumen := "Enumeración de instituciones técnicas y tecnológicas (institutos técnicos, tecnológicos, pedagógicos y de artes).", funcionesAsociadas := ["institucionEsDelSistemaArt14"] }
  , { unidadId := "art-115-1", categoria := .regla_determinista, resumen := "Creación de institutos superiores por resolución CES con informes CACES, planificación y coordinación sectorial.", funcionesAsociadas := ["tramiteCreacionUniversidadValidoArt108_112"] }
  , { unidadId := "art-115-2", categoria := .definicion, resumen := "Naturaleza desconcentrada de institutos públicos vs. personería propia de particulares y condición de superior universitario.", funcionesAsociadas := ["institucionEsDelSistemaArt14"] }
  , { unidadId := "art-115-3", categoria := .definicion, resumen := "Naturaleza de los institutos superiores de artes públicos y particulares.", funcionesAsociadas := ["institucionEsDelSistemaArt14"] }
  , { unidadId := "art-115-4", categoria := .regla_determinista, resumen := "Articulación académica de institutos superiores pedagógicos públicos a la UNAE.", funcionesAsociadas := ["institucionEsDelSistemaArt14"] }
  , { unidadId := "art-115-5", categoria := .regla_determinista, resumen := "Reconocimiento de instancias directivas y de gobierno en institutos superiores públicos.", funcionesAsociadas := ["cumpleRequisitosRectorInstitutoUnivArt115_7"] }
  , { unidadId := "art-115-6", categoria := .regla_determinista, resumen := "Órgano colegiado consultivo obligatorio de formación técnica y tecnológica en institutos públicos.", funcionesAsociadas := ["cumpleRequisitosRectorInstitutoUnivArt115_7"] }
  , { unidadId := "art-115-7", categoria := .regla_determinista, resumen := "Requisitos para Rector y Vicerrector de instituto superior universitario (maestría, 5 años gestión, 3 años docencia).", funcionesAsociadas := ["cumpleRequisitosRectorInstitutoUnivArt115_7"] }
  , { unidadId := "art-115-8", categoria := .regla_determinista, resumen := "Competencia de designación de autoridades de institutos públicos, particulares o universitarios.", funcionesAsociadas := ["cumpleRequisitosRectorInstitutoUnivArt115_7"] }
  , { unidadId := "art-115-9", categoria := .regla_determinista, resumen := "Requisitos de autoridad académica en institutos técnicos/tecnológicos/pedagógicos/artes (5 años gestión).", funcionesAsociadas := ["cumpleRequisitosRectorInstitutoUnivArt115_7"] }
  , { unidadId := "art-115-10", categoria := .regla_determinista, resumen := "Requisitos de autoridad académica en institutos superiores universitarios (tercer nivel, 3 años gestión, 2 años docencia).", funcionesAsociadas := ["cumpleRequisitosAutoridadInstitutoUnivArt115_10"] }
  , { unidadId := "art-115-11", categoria := .regla_determinista, resumen := "Sujeción de escalafón y dedicación docente de institutos a normativa CES.", funcionesAsociadas := ["dedicacionHorariaValidaArt149"] }
  , { unidadId := "art-116", categoria := .no_operativa, resumen := "Definición del principio de integralidad y articulación educativa.", funcionesAsociadas := [] }
  , { unidadId := "art-117", categoria := .regla_determinista, resumen := "Funciones sustantivas de universidades y politécnicas y acreditación CACES para ofertar doctorados.", funcionesAsociadas := ["tituloOfertablePorIESArt118_122"] }
  , { unidadId := "art-118", categoria := .regla_determinista, resumen := "Niveles de formación (tercer nivel técnico/grado y cuarto nivel tecnológico/académico) y prohibición de títulos intermedios acumulativos.", funcionesAsociadas := ["tituloOfertablePorIESArt118_122"] }
  , { unidadId := "art-119", categoria := .definicion, resumen := "Definición de programa de especialización de cuarto nivel.", funcionesAsociadas := ["tituloOfertablePorIESArt118_122"] }
  , { unidadId := "art-120", categoria := .definicion, resumen := "Definición y distinción entre maestría técnico-tecnológica y maestría académica.", funcionesAsociadas := ["tituloOfertablePorIESArt118_122"] }
  , { unidadId := "art-121", categoria := .regla_determinista, resumen := "Definición de doctorado (PhD) y exigencia de cualificación superior en investigación por CACES.", funcionesAsociadas := ["tituloOfertablePorIESArt118_122"] }
  , { unidadId := "art-122", categoria := .regla_determinista, resumen := "Emisión en idioma oficial y prohibición de títulos de doctor terminales de pregrado.", funcionesAsociadas := ["tituloOfertablePorIESArt118_122"] }
  , { unidadId := "art-123", categoria := .regla_determinista, resumen := "Competencia del CES para expedir el Reglamento de Régimen Académico.", funcionesAsociadas := ["tituloOfertablePorIESArt118_122"] }
  , { unidadId := "art-124", categoria := .regla_determinista, resumen := "Formación cívica, realidad nacional, segunda lengua y herramientas informáticas para egresados.", funcionesAsociadas := ["tituloOfertablePorIESArt118_122"] }
  , { unidadId := "art-124-1", categoria := .regla_determinista, resumen := "Incorporación transversal de la Educación para el Desarrollo Sostenible.", funcionesAsociadas := ["tituloOfertablePorIESArt118_122"] }
  , { unidadId := "art-125", categoria := .regla_determinista, resumen := "Programas de vinculación con la sociedad sin requisitos de estudiante regular.", funcionesAsociadas := ["tituloOfertablePorIESArt118_122"] }
  , { unidadId := "art-126", categoria := .regla_derrotable, resumen := "Reconocimiento e inscripción de títulos extranjeros de instituciones acreditadas y requisitos adicionales en doctorados/salud/vida/seguridad.", funcionesAsociadas := ["reconocimientoTituloExtranjeroValidoArt126"] }
  , { unidadId := "art-127", categoria := .regla_determinista, resumen := "Cursos de educación continua no acumulables para titulaciones oficiales de grado o posgrado.", funcionesAsociadas := ["tituloOfertablePorIESArt118_122"] }
  , { unidadId := "art-128", categoria := .regla_determinista, resumen := "Aprobación CES y auspicio de IES nacional para cursos extranjeros de certificación.", funcionesAsociadas := ["funcionamientoSinAutorizacionProhibidoArt134"] }
  , { unidadId := "art-129", categoria := .regla_determinista, resumen := "Notificación obligatoria de nómina de graduados y títulos al SNIESE.", funcionesAsociadas := ["transparenciaPresupuestoYRemuneracionesArt42_43"] }
  , { unidadId := "art-130", categoria := .regla_determinista, resumen := "Unificación y armonización de nomenclaturas de títulos por el CES.", funcionesAsociadas := ["tituloOfertablePorIESArt118_122"] }
  , { unidadId := "art-131", categoria := .regla_determinista, resumen := "Aceptación de títulos de bachillerato extranjeros reconocidos por el Ministerio de Educación.", funcionesAsociadas := ["ingresoIESPublicaValidoArt81_82"] }
  , { unidadId := "art-132", categoria := .regla_mixta, resumen := "Reconocimiento de créditos o materias entre IES conforme al Régimen Académico.", funcionesAsociadas := ["reconocimientoTituloExtranjeroValidoArt126"] }
  , { unidadId := "art-133", categoria := .regla_determinista, resumen := "Programas conjuntos con universidades extranjeras únicamente en sede matriz previa aprobación CES.", funcionesAsociadas := ["funcionamientoSinAutorizacionProhibidoArt134"] }
  , { unidadId := "art-134", categoria := .regla_determinista, resumen := "Exclusividad de oferta de programas autorizados y prohibición de funcionamiento sin aprobación legal.", funcionesAsociadas := ["funcionamientoSinAutorizacionProhibidoArt134"] }
  , { unidadId := "art-135", categoria := .regla_determinista, resumen := "Convenios de homologación de institutos y conservatorios reportados al órgano rector.", funcionesAsociadas := ["reconocimientoTituloExtranjeroValidoArt126"] }
  , { unidadId := "art-136", categoria := .regla_determinista, resumen := "Entrega electrónica obligatoria de reportes finales de investigación al SNIESE.", funcionesAsociadas := ["transparenciaPresupuestoYRemuneracionesArt42_43"] }
  , { unidadId := "art-137", categoria := .regla_determinista, resumen := "Suministro obligatorio de información solicitada por el órgano rector.", funcionesAsociadas := ["transparenciaPresupuestoYRemuneracionesArt42_43"] }
  , { unidadId := "art-138", categoria := .no_operativa, resumen := "Fomento de relaciones interinstitucionales y coordinación sobre áreas del bachillerato.", funcionesAsociadas := [] }
  , { unidadId := "art-139", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-140", categoria := .regla_determinista, resumen := "Articulación de centros públicos de investigación con una universidad o politécnica pública.", funcionesAsociadas := ["cumpleAsignacionInvestigacionArt36"] }
  , { unidadId := "art-141", categoria := .regla_determinista, resumen := "Veracidad y claridad en difusión de carreras bajo potestad sancionadora del CES.", funcionesAsociadas := ["funcionamientoSinAutorizacionProhibidoArt134"] }
  , { unidadId := "art-142", categoria := .regla_determinista, resumen := "Seguimiento obligatorio a graduados y remisión de resultados al CACES.", funcionesAsociadas := ["criteriosEvaluacionVigentesArt95"] }
  , { unidadId := "art-143", categoria := .regla_determinista, resumen := "Sistemas interconectados de bibliotecas físicas y digitales.", funcionesAsociadas := ["derechosEstudiantilesYDocentesGarantizadosArt5_7"] }
  , { unidadId := "art-144", categoria := .regla_determinista, resumen := "Entrega digital de trabajos de titulación para difusión pública en el SNIESE.", funcionesAsociadas := ["transparenciaPresupuestoYRemuneracionesArt42_43"] }
  , { unidadId := "art-145", categoria := .no_operativa, resumen := "Definición del principio de autodeterminación para la producción del conocimiento.", funcionesAsociadas := [] }
  , { unidadId := "art-146", categoria := .regla_derrotable, resumen := "Garantía de libertad de cátedra y libertad investigativa salvo límites constitucionales y legales.", funcionesAsociadas := ["derechosEstudiantilesYDocentesGarantizadosArt5_7"] }
  , { unidadId := "art-147", categoria := .definicion, resumen := "Composición del personal académico por profesores e investigadores.", funcionesAsociadas := ["dedicacionHorariaValidaArt149"] }
  , { unidadId := "art-148", categoria := .regla_mixta, resumen := "Participación docente en beneficios por explotación de invenciones y consultorías.", funcionesAsociadas := ["cumpleAsignacionInvestigacionArt36"] }
  , { unidadId := "art-149", categoria := .regla_determinista, resumen := "Categorías docentes y dedicación semanal: tiempo completo 40h, medio tiempo 20h, tiempo parcial < 20h.", funcionesAsociadas := ["dedicacionHorariaValidaArt149"] }
  , { unidadId := "art-150", categoria := .regla_derrotable, resumen := "Requisitos de profesor titular principal (PhD o trayectoria, obras, concurso, 4 años docencia) y agregado/auxiliar (maestría).", funcionesAsociadas := ["cumpleRequisitosTitularPrincipalArt150"] }
  , { unidadId := "art-150-1", categoria := .regla_determinista, resumen := "Acción afirmativa para docentes adultos mayores y prohibición de limitar carga o acceso por edad.", funcionesAsociadas := ["restriccionCargaDocentePorEdadProhibidaArt150_1"] }
  , { unidadId := "art-151", categoria := .regla_mixta, resumen := "Evaluación periódica integral docente y cesación con debido proceso por resultados.", funcionesAsociadas := ["regimenLaboralYProhibicionJubilacionForzosaArt70"] }
  , { unidadId := "art-152", categoria := .regla_determinista, resumen := "Convocatoria pública de concursos de titularidad y jurado integrado por al menos 40% de miembros externos.", funcionesAsociadas := ["juradoConcursoPublicoValidoArt152"] }
  , { unidadId := "art-153", categoria := .regla_determinista, resumen := "Régimen de profesores invitados, ocasionales, honorarios y docentes no militares de la ESPE.", funcionesAsociadas := ["cumpleRequisitosTitularPrincipalArt150"] }
  , { unidadId := "art-154", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-155", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-156", categoria := .regla_determinista, resumen := "Partidas presupuestarias obligatorias para capacitación, becas y año sabático.", funcionesAsociadas := ["permisoSabaticoValidoArt158"] }
  , { unidadId := "art-157", categoria := .regla_determinista, resumen := "Licencia doctoral para titulares agregados públicos y pérdida de titularidad si no se gradúan.", funcionesAsociadas := ["permisoSabaticoValidoArt158"] }
  , { unidadId := "art-158", categoria := .regla_determinista, resumen := "Año sabático tras 6 años ininterrumpidos de titular principal TC por hasta 12 meses remunerados con deber de reintegro.", funcionesAsociadas := ["permisoSabaticoValidoArt158"] }
  , { unidadId := "art-159", categoria := .regla_derrotable, resumen := "Personería y autonomía de IES, excepto institutos y conservatorios públicos desconcentrados.", funcionesAsociadas := ["institucionEsDelSistemaArt14"] }
  , { unidadId := "art-160", categoria := .no_operativa, resumen := "Misión social de las instituciones de educación superior.", funcionesAsociadas := [] }
  , { unidadId := "art-161", categoria := .regla_determinista, resumen := "Prohibición de lucro, auditoría anual calificada y sanciones CES: multa hasta 10%, destitución e inhabilitación hasta 10 años.", funcionesAsociadas := ["sancionLucroValidaArt161"] }
  , { unidadId := "art-162", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-163", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-164", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-165", categoria := .regla_determinista, resumen := "Obligación de articulación de las IES con el Plan Nacional de Desarrollo.", funcionesAsociadas := ["formulaDistribucionValidaArt24"] }
  , { unidadId := "art-166", categoria := .regla_determinista, resumen := "Naturaleza del CES, incompatibilidad de consejeros y enfriamiento de 2 años para postular a autoridad de IES.", funcionesAsociadas := ["exConsejeroPuedePostularAutoridadIESArt166_171"] }
  , { unidadId := "art-167", categoria := .regla_determinista, resumen := "Integración del CES (4 Ejecutivo, 6 académicos, 3 estudiantes con >= 80% de malla) y Presidente PhD con voto dirimente.", funcionesAsociadas := ["estudianteCESValidoArt167"] }
  , { unidadId := "art-168", categoria := .regla_determinista, resumen := "Concurso CNE para los 6 académicos del CES, período de 5 años y 1 reelección.", funcionesAsociadas := ["mandatoConsejeroValidoArt168_175"] }
  , { unidadId := "art-169", categoria := .regla_determinista, resumen := "Atribuciones del CES: Plan en 90 días, silencio positivo en 45 días para creación de carreras, intervención, sanciones y control de lucro.", funcionesAsociadas := ["planDesarrolloCESEnPlazoArt169", "aprobacionCarreraPorSilencioPositivoArt169"] }
  , { unidadId := "art-170", categoria := .regla_determinista, resumen := "Deberes y atribuciones del Presidente del CES y voto de calidad.", funcionesAsociadas := ["planDesarrolloCESEnPlazoArt169"] }
  , { unidadId := "art-171", categoria := .regla_determinista, resumen := "Naturaleza del CACES, incompatibilidades y enfriamiento de 2 años para postular a autoridad de IES.", funcionesAsociadas := ["exConsejeroPuedePostularAutoridadIESArt166_171"] }
  , { unidadId := "art-172", categoria := .regla_determinista, resumen := "Sujeción obligatoria de miembros y funcionarios del CACES al Código de Ética.", funcionesAsociadas := ["certificadoAcreditacionCACESVigenteArt174"] }
  , { unidadId := "art-173", categoria := .regla_determinista, resumen := "Obligatoriedad de evaluación externa/acreditación y carácter voluntario de la cualificación superior.", funcionesAsociadas := ["certificadoAcreditacionCACESVigenteArt174"] }
  , { unidadId := "art-174", categoria := .regla_determinista, resumen := "Funciones del CACES y vigencia mínima de 3 años del certificado de acreditación.", funcionesAsociadas := ["certificadoAcreditacionCACESVigenteArt174"] }
  , { unidadId := "art-175", categoria := .regla_determinista, resumen := "Integración del CACES (3 concurso CNE + 3 Ejecutivo), período de 5 años, 1 reelección y 2 años de enfriamiento.", funcionesAsociadas := ["mandatoConsejeroValidoArt168_175", "exConsejeroPuedePostularAutoridadIESArt166_171"] }
  , { unidadId := "art-176", categoria := .regla_determinista, resumen := "Elección y atribuciones del Presidente del CACES por 5 años con 1 reelección y voto dirimente.", funcionesAsociadas := ["mandatoConsejeroValidoArt168_175"] }
  , { unidadId := "art-177", categoria := .regla_determinista, resumen := "Requisitos de miembros del CACES: título PhD y >= 5 años de cátedra o experiencia en acreditación.", funcionesAsociadas := ["cumpleRequisitosVicerrectorAdminArt51"] }
  , { unidadId := "art-178", categoria := .regla_determinista, resumen := "Comité Asesor permanente del CACES con voz y sin voto.", funcionesAsociadas := ["certificadoAcreditacionCACESVigenteArt174"] }
  , { unidadId := "art-179", categoria := .no_operativa, resumen := "Remisión reglamentaria sobre integración y atribuciones del Comité Asesor del CACES.", funcionesAsociadas := [] }
  , { unidadId := "art-180", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-181", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-182", categoria := .definicion, resumen := "SENESCYT como órgano rector de la política pública de educación superior.", funcionesAsociadas := ["organismoPublicoSESValidoArt15"] }
  , { unidadId := "art-183", categoria := .regla_determinista, resumen := "Funciones del órgano rector (gratuidad, SNIESE, Nivelación y Admisión, becas, investigación).", funcionesAsociadas := ["organismoPublicoSESValidoArt15"] }
  , { unidadId := "art-184", categoria := .definicion, resumen := "Enumeración de órganos de consulta del SES: Asamblea del SES y Comités Regionales.", funcionesAsociadas := ["esOrganismoConsultaArt16_184"] }
  , { unidadId := "art-185", categoria := .definicion, resumen := "Naturaleza consultiva y representativa de la Asamblea del SES.", funcionesAsociadas := ["esOrganismoConsultaArt16_184"] }
  , { unidadId := "art-186", categoria := .regla_determinista, resumen := "Composición estamentaria de la Asamblea del SES con paridad y alternancia.", funcionesAsociadas := ["asambleaSESYDirectorioValidosArt188_192"] }
  , { unidadId := "art-187", categoria := .regla_determinista, resumen := "Incremento de miembros de la Asamblea ante creación de nuevas IES.", funcionesAsociadas := ["asambleaSESYDirectorioValidosArt188_192"] }
  , { unidadId := "art-188", categoria := .regla_determinista, resumen := "Elección por colegios electorales CNE, período de 2 años y 1 reelección en Asamblea del SES.", funcionesAsociadas := ["asambleaSESYDirectorioValidosArt188_192"] }
  , { unidadId := "art-189", categoria := .regla_determinista, resumen := "Presidente (rector pública) y Vicepresidente (rector particular) de la Asamblea por 2 años con 1 reelección.", funcionesAsociadas := ["asambleaSESYDirectorioValidosArt188_192"] }
  , { unidadId := "art-190", categoria := .regla_determinista, resumen := "Sesiones ordinarias semestrales y extraordinarias por convocatoria o más de la mitad.", funcionesAsociadas := ["quorumCogobiernoValidoArt63"] }
  , { unidadId := "art-191", categoria := .regla_determinista, resumen := "Atribuciones y deberes de la Asamblea del SES.", funcionesAsociadas := ["asambleaSESYDirectorioValidosArt188_192"] }
  , { unidadId := "art-192", categoria := .regla_determinista, resumen := "Directorio Ejecutivo permanente de la Asamblea del SES integrado por 11 miembros.", funcionesAsociadas := ["asambleaSESYDirectorioValidosArt188_192"] }
  , { unidadId := "art-193", categoria := .regla_determinista, resumen := "Deberes y atribuciones del Directorio Ejecutivo de la Asamblea del SES.", funcionesAsociadas := ["asambleaSESYDirectorioValidosArt188_192"] }
  , { unidadId := "art-194", categoria := .definicion, resumen := "Comités Regionales Consultivos de Planificación por cada región autónoma.", funcionesAsociadas := ["esOrganismoConsultaArt16_184"] }
  , { unidadId := "art-195", categoria := .no_operativa, resumen := "Remisión a instructivo del órgano rector para integración de Comités Regionales.", funcionesAsociadas := [] }
  , { unidadId := "art-196", categoria := .regla_mixta, resumen := "Funciones de Comités Regionales (literales a–e y literales w–x añadidos sobre enfoque de género en mallas).", funcionesAsociadas := ["esOrganismoConsultaArt16_184"] }
  , { unidadId := "art-197", categoria := .regla_determinista, resumen := "Intervención cautelar y temporal por el CES y suspensión de autoridades dentro de los 30 días de iniciada.", funcionesAsociadas := ["suspensionAutoridadesEnPlazoIntervencionArt197"] }
  , { unidadId := "art-198", categoria := .definicion, resumen := "Clasificación de la intervención en integral o parcial.", funcionesAsociadas := ["suspensionAutoridadesEnPlazoIntervencionArt197"] }
  , { unidadId := "art-199", categoria := .regla_mixta, resumen := "Tres causales de intervención (violación normativa, irregularidades o violencia no resuelta internamente).", funcionesAsociadas := ["suspensionAutoridadesEnPlazoIntervencionArt197", "fronteraArt199GravedadIntervencion"] }
  , { unidadId := "art-200", categoria := .regla_determinista, resumen := "Suspensión definitiva como cese total de actividades y trámite derogatorio tras intervención fallida.", funcionesAsociadas := ["extincionIESValidaArt202"] }
  , { unidadId := "art-201", categoria := .regla_determinista, resumen := "Potestad del CACES para suspender IES que incumplan aseguramiento de la calidad.", funcionesAsociadas := ["extincionIESValidaArt202"] }
  , { unidadId := "art-202", categoria := .regla_derrotable, resumen := "Extinción de universidades tras intervención y suspensión (salvo suspensión CACES), y directa por CES para institutos/conservatorios.", funcionesAsociadas := ["extincionIESValidaArt202"] }
  , { unidadId := "art-203", categoria := .regla_determinista, resumen := "Efectivización legal de extinción mediante ley derogatoria, decreto o denuncia de tratado.", funcionesAsociadas := ["extincionIESValidaArt202"] }
  , { unidadId := "art-204", categoria := .regla_derrotable, resumen := "Sanciones del CES cuando no proceda intervención, incl. suspensión sin remuneración de hasta 180 días a autoridades.", funcionesAsociadas := ["sancionAutoridadCESValidaArt204"] }
  , { unidadId := "art-205", categoria := .regla_determinista, resumen := "Suspensión proporcional de fondos por CES previo informe vinculante CACES y redistribución.", funcionesAsociadas := ["certificadoAcreditacionCACESVigenteArt174"] }
  , { unidadId := "art-206", categoria := .regla_determinista, resumen := "Destitución y denuncia penal obligatoria ante fiscalía por falsificación o expedición fraudulenta de títulos.", funcionesAsociadas := ["funcionamientoSinAutorizacionProhibidoArt134"] }
  , { unidadId := "art-207", categoria := .regla_derrotable, resumen := "Faltas y sanciones disciplinarias (resolución en <= 60 días), competencia privativa del OCS en separación y violencia sexual/género.", funcionesAsociadas := ["competenciaDisciplinariaArt207"] }
  , { unidadId := "art-207-1", categoria := .regla_determinista, resumen := "Equiparación de transgresión en Examen Nacional CACES a fraude o deshonestidad académica.", funcionesAsociadas := ["competenciaDisciplinariaArt207"] }
  , { unidadId := "art-207-2", categoria := .regla_determinista, resumen := "Definición y competencia obligatoria del OCS en casos de acoso, discriminación y violencia de género.", funcionesAsociadas := ["competenciaDisciplinariaArt207"] }
  , { unidadId := "art-208", categoria := .regla_determinista, resumen := "Verificación periódica de exenciones tributarias por organismos de control.", funcionesAsociadas := ["exencionTributariaIESArt37_39"] }
  , { unidadId := "art-209", categoria := .regla_mixta, resumen := "Clausura inmediata, nulidad de actos y sanción por operación sin autorización (con remisión histórica al Art. 563 del derogado Código Penal).", funcionesAsociadas := ["clausuraInmediataSinAutorizacionArt209"] }
  , { unidadId := "art-210", categoria := .regla_determinista, resumen := "Sanción, indemnización judicial y Plan de Contingencia del CES por suspensión injustificada de cursos.", funcionesAsociadas := ["suspensionInjustificadaCursosSancionableArt210"] }
  , { unidadId := "art-211", categoria := .regla_determinista, resumen := "Garantía transversal del debido proceso y derecho a la defensa en toda sanción.", funcionesAsociadas := ["competenciaDisciplinariaArt207"] }
  , { unidadId := "disposicion-general-primera", categoria := .no_operativa, resumen := "Mandato de adecuación estatutaria y orgánica de todas las IES a la Ley.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista, resumen := "Continuidad condicionada a evaluación y destino de becas para universidades particulares cofinanciadas.", funcionesAsociadas := ["particularCofinanciadaElegibleArt30"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista, resumen := "Exclusividad de oferta autorizada y regulación CES de modalidades presencial, semipresencial, a distancia y en línea.", funcionesAsociadas := ["funcionamientoSinAutorizacionProhibidoArt134"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista, resumen := "Prohibición de imposición religiosa, propaganda político-partidista y financiamiento partidario en recintos IES.", funcionesAsociadas := ["autonomiaResponsableAplicaArt17_18"] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista, resumen := "Planes operativos y estratégicos institucionales articulados a ciencia y desarrollo e informados a CES/CACES/SNIESE.", funcionesAsociadas := ["transparenciaPresupuestoYRemuneracionesArt42_43"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_derrotable, resumen := "Restricción de sedes y extensiones a provincias sin oferta pública o reguladas motivadamente por el CES.", funcionesAsociadas := ["funcionamientoSinAutorizacionProhibidoArt134"] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_derrotable, resumen := "Régimen de IES bajo convenios internacionales (Art. 24) y universidades bajo el Modus Vivendi con la Santa Sede.", funcionesAsociadas := ["formulaDistribucionValidaArt24"] }
  , { unidadId := "disposicion-general-octava", categoria := .regla_determinista, resumen := "Carácter público nacional de la UNAE y participación en rentas estatales.", funcionesAsociadas := ["institucionEsDelSistemaArt14"] }
  , { unidadId := "disposicion-general-novena", categoria := .regla_determinista, resumen := "Carácter autónomo del IAEN como universidad pública de posgrado y designación de su Rector por el Ejecutivo.", funcionesAsociadas := ["institucionEsDelSistemaArt14"] }
  , { unidadId := "disposicion-general-decima", categoria := .no_operativa, resumen := "Mandato de preparación académica de bachilleres para el ingreso superior.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-primera", categoria := .regla_determinista, resumen := "Proyecto de Excelencia con estímulos financieros a universidades de tiempo completo alineadas al PND.", funcionesAsociadas := ["cumpleAsignacionInvestigacionArt36"] }
  , { unidadId := "disposicion-general-decima-segunda", categoria := .regla_determinista, resumen := "Regulación CES de remuneración máxima en IES particulares y afiliación total a seguridad social.", funcionesAsociadas := ["regimenLaboralYProhibicionJubilacionForzosaArt70"] }
  , { unidadId := "disposicion-general-decima-segunda-2", categoria := .regla_mixta, resumen := "Suspensión proporcional de fondos por incumplimiento Arts. 24/30 y continuidad de becas (nota: remite a inexistentes numerales 1 del Art. 24).", funcionesAsociadas := ["particularCofinanciadaElegibleArt30"] }
  , { unidadId := "disposicion-general-decima-tercera", categoria := .no_operativa, resumen := "Mandato regulatorio de movilidad estudiantil al CES.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-cuarta", categoria := .no_operativa, resumen := "Competencia regulatoria del CES sobre transferencias a redes internacionales.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-quinta", categoria := .regla_determinista, resumen := "Equiparación salarial y de servicio público de tecnólogos graduados como profesionales de tercer nivel.", funcionesAsociadas := ["tituloOfertablePorIESArt118_122"] }
  , { unidadId := "disposicion-general-decima-sexta", categoria := .regla_determinista, resumen := "Adscripción del ITAE como institución desconcentrada de la Universidad de las Artes.", funcionesAsociadas := ["institucionEsDelSistemaArt14"] }
  , { unidadId := "disposicion-general-decima-septima", categoria := .definicion, resumen := "Carácter comunitario del modelo de gestión de las IES interculturales.", funcionesAsociadas := ["institucionEsDelSistemaArt14"] }
  , { unidadId := "disposicion-general-decima-octava", categoria := .regla_determinista, resumen := "Tramitación obligatoria de solicitudes de cambio de género en registros de postulación, matrícula y titulación.", funcionesAsociadas := ["derechosEstudiantilesYDocentesGarantizadosArt5_7"] }
  , { unidadId := "disposicion-general-decima-novena", categoria := .regla_determinista, resumen := "Cumplimiento obligatorio e inmediato de resoluciones sancionatorias de la Contraloría General del Estado.", funcionesAsociadas := ["cumpleRendicionCuentasIESArt25_27"] }
  , { unidadId := "disposicion-general-vigesima", categoria := .regla_determinista, resumen := "Convenios de institutos de investigación de Defensa con la ESPE para especialización.", funcionesAsociadas := ["tituloOfertablePorIESArt118_122"] }
  , { unidadId := "disposicion-general-vigesima-primera", categoria := .regla_derrotable, resumen := "Convenios temporales con IES particulares en zonas de frontera o emergencia hasta instalar oferta pública.", funcionesAsociadas := ["institucionEsDelSistemaArt14"] }
  , { unidadId := "disposicion-general-vigesima-segunda", categoria := .regla_derrotable, resumen := "Reinversión en fines propios de determinaciones tributarias SRI subsanadas, considerada subvención pública.", funcionesAsociadas := ["exencionTributariaIESArt37_39"] }
  , { unidadId := "disposicion-general-vigesima-tercera", categoria := .regla_determinista, resumen := "Verificación CACES de accesibilidad universal como parámetro de aseguramiento de calidad.", funcionesAsociadas := ["derechosEstudiantilesYDocentesGarantizadosArt5_7"] }
  , { unidadId := "disposicion-general-primera-2", categoria := .regla_determinista, resumen := "Prevalencia jerárquica de la LOES por su carácter especial y orgánico.", funcionesAsociadas := ["organismoPublicoSESValidoArt15"] }
  , { unidadId := "disposicion-general-segunda-2", categoria := .regla_determinista, resumen := "Articulación de institutos de artes y conservatorios públicos a la Universidad de las Artes o IES afín.", funcionesAsociadas := ["institucionEsDelSistemaArt14"] }
  , { unidadId := "disposicion-general-tercera-2", categoria := .regla_determinista, resumen := "Convalidación de estudios para estudiantes de institutos y conservatorios hacia tecnólogo superior universitario.", funcionesAsociadas := ["tituloOfertablePorIESArt118_122"] }
  , { unidadId := "disposicion-general-cuarta-2", categoria := .regla_determinista, resumen := "Convalidación de estudios o trayectoria para titulados previos hacia tecnólogo superior universitario.", funcionesAsociadas := ["tituloOfertablePorIESArt118_122"] }
  , { unidadId := "disposicion-general-quinta-2", categoria := .regla_determinista, resumen := "Reactivación pública comunitaria de la Universidad Amawtay Wasi y extinción de actos previos de suspensión.", funcionesAsociadas := ["institucionEsDelSistemaArt14"] }
  , { unidadId := "disposicion-general-sexta-2", categoria := .regla_determinista, resumen := "Consideración del régimen especial de Galápagos en la normativa del SES.", funcionesAsociadas := ["organismoPublicoSESValidoArt15"] }
  , { unidadId := "disposicion-general-septima-2", categoria := .no_operativa, resumen := "Mandato promocional de creación de universidades en Santo Domingo de los Tsáchilas y Amazonía.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-regimen-primera", categoria := .regla_determinista, resumen := "Transición institucional CONESUP/CONEA a CES/CACES con plazos de 60, 15 y 30 días.", funcionesAsociadas := ["organismoPublicoSESValidoArt15"] }
  , { unidadId := "disposicion-transitoria-regimen-segunda", categoria := .regla_determinista, resumen := "Subrogación de CES sobre CONESUP y transferencia patrimonial a SENESCYT.", funcionesAsociadas := ["organismoPublicoSESValidoArt15"] }
  , { unidadId := "disposicion-transitoria-regimen-tercera", categoria := .regla_determinista, resumen := "Subrogación de CACES sobre derechos, obligaciones y asignaciones del CONEA.", funcionesAsociadas := ["organismoPublicoSESValidoArt15"] }
  , { unidadId := "disposicion-transitoria-regimen-cuarta", categoria := .regla_derrotable, resumen := "Ultraactividad reglamentaria hasta aprobación de nuevos reglamentos en lo no opuesto a CRE y LOES.", funcionesAsociadas := ["organismoPublicoSESValidoArt15"] }
  , { unidadId := "disposicion-transitoria-regimen-quinta", categoria := .regla_derrotable, resumen := "Garantía de estabilidad laboral para servidores y trabajadores no de libre remoción de CONESUP y CONEA.", funcionesAsociadas := ["regimenLaboralYProhibicionJubilacionForzosaArt70"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Evaluación obligatoria CACES en 5 años desde vigencia constitucional.", funcionesAsociadas := ["certificadoAcreditacionCACESVigenteArt174"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Salida del SES y cierre por no aprobar evaluación dentro del plazo constitucional.", funcionesAsociadas := ["extincionIESValidaArt202"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Evaluación en 18 meses para IES categoría E CONEA, prohibición de nueva oferta y plan de contingencia.", funcionesAsociadas := ["evaluacionTransitoriaExcepcion3AniosDT14_2"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Depuración en 1 año de institutos técnicos y tecnológicos inactivos.", funcionesAsociadas := ["extincionIESValidaArt202"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "Depuración en 18 meses de sedes, extensiones y paralelos fuera de matriz.", funcionesAsociadas := ["evaluacionTransitoriaExcepcion3AniosDT14_2"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "Transferencia de bienes en 180 días para universidades creadas desde 15-05-2000 e informes SRI/CGE en 90 días.", funcionesAsociadas := ["transferenciaBienesCreacionEnTerminoArt113"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista, resumen := "Elección de representantes a Asamblea SES en 120 días.", funcionesAsociadas := ["asambleaSESYDirectorioValidosArt188_192"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "Financiamiento PGE para evaluaciones de DT1.", funcionesAsociadas := ["retardoORetencionRentasProhibidoArt22_23"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista, resumen := "Reconocimiento como posgrado de Diplomas Superiores previos.", funcionesAsociadas := ["tituloOfertablePorIESArt118_122"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista, resumen := "Vigencia inmediata del requisito de PhD para miembros del CACES y Comité Asesor.", funcionesAsociadas := ["cumpleRequisitosVicerrectorAdminArt51"] }
  , { unidadId := "disposicion-transitoria-decima-primera", categoria := .regla_determinista, resumen := "Exigencia de PhD de universidad distinta y límite de 2 períodos para rector/vicerrector (estado modulado documentado).", funcionesAsociadas := ["mandatoRectorOVicerrectorValidoArt48_51", "estadoUnidadCorpusLOES"] }
  , { unidadId := "disposicion-transitoria-decima-segunda", categoria := .regla_determinista, resumen := "Calificación de programas de origen para titulaciones de evaluadores externos tras 5 años.", funcionesAsociadas := ["criteriosEvaluacionVigentesArt95"] }
  , { unidadId := "disposicion-transitoria-decima-tercera", categoria := .regla_determinista, resumen := "Exigibilidad del PhD para profesor titular principal desde 01-01-2023 y regla de concurso previo desde 2010.", funcionesAsociadas := ["cumpleRequisitosTitularPrincipalArt150"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta", categoria := .regla_determinista, resumen := "Vigencia desde 01-01-2020 de la exigencia mínima del 50% de planta docente a tiempo completo.", funcionesAsociadas := ["propuestaCreacionIESCumpleArt109_110"] }
  , { unidadId := "disposicion-transitoria-decima-quinta", categoria := .regla_derrotable, resumen := "Moratoria de 5 años para nuevas IES, exceptuando UNAE, IKIAM, UArtes y Yachay (2 años trámite).", funcionesAsociadas := ["tramiteCreacionUniversidadValidoArt108_112"] }
  , { unidadId := "disposicion-transitoria-decima-sexta", categoria := .regla_determinista, resumen := "Prórroga de hasta 2 años para trámite de creación de las 4 universidades emblemáticas.", funcionesAsociadas := ["tramiteCreacionUniversidadValidoArt108_112"] }
  , { unidadId := "disposicion-transitoria-decima-septima", categoria := .regla_determinista, resumen := "Reforma de estatutos universitarios en 180 días con aprobación CES.", funcionesAsociadas := ["intervencionTransitoriaEnPlazoDT7_2"] }
  , { unidadId := "disposicion-transitoria-decima-octava", categoria := .regla_determinista, resumen := "Verificación CACES de accesibilidad física en plazo de 3 años.", funcionesAsociadas := ["derechosEstudiantilesYDocentesGarantizadosArt5_7"] }
  , { unidadId := "disposicion-transitoria-decima-novena", categoria := .regla_determinista, resumen := "Programas de jubilación complementaria con aportes individuales o hasta 30% de autogestión previa autorización Finanzas.", funcionesAsociadas := ["jubilacionComplementariaAutogestionValidaDT19"] }
  , { unidadId := "disposicion-transitoria-vigesima", categoria := .regla_determinista, resumen := "Expedición del Reglamento de Carrera y Escalafón en 180 días.", funcionesAsociadas := ["intervencionTransitoriaEnPlazoDT7_2"] }
  , { unidadId := "disposicion-transitoria-vigesima-primera", categoria := .regla_determinista, resumen := "Prórroga de hasta 180 días para expedir el Reglamento de Carrera y Escalafón.", funcionesAsociadas := ["intervencionTransitoriaEnPlazoDT7_2"] }
  , { unidadId := "disposicion-transitoria-vigesima-segunda", categoria := .regla_determinista, resumen := "Fusión de ESPE, UNINAV e ITSA en la Universidad de las Fuerzas Armadas ESPE en plazos de 180 días y 1 año.", funcionesAsociadas := ["intervencionTransitoriaEnPlazoDT7_2"] }
  , { unidadId := "disposicion-transitoria-vigesima-tercera", categoria := .regla_determinista, resumen := "Reglamento CES en 180 días sobre profesores e investigadores sin relación de dependencia.", funcionesAsociadas := ["intervencionTransitoriaEnPlazoDT7_2"] }
  , { unidadId := "disposicion-transitoria-vigesima-cuarta", categoria := .regla_determinista, resumen := "Plazo de 5 años para obtención de título de tercer nivel a docentes de conservatorios e institutos de artes.", funcionesAsociadas := ["cumpleRequisitosAutoridadInstitutoUnivArt115_10"] }
  , { unidadId := "disposicion-transitoria-vigesima-quinta", categoria := .regla_determinista, resumen := "Ajuste proporcional de remuneración al exigir dedicación de 20 o 40 horas semanales.", funcionesAsociadas := ["dedicacionHorariaValidaArt149"] }
  , { unidadId := "disposicion-transitoria-vigesima-sexta", categoria := .no_operativa, resumen := "Remisión al CES para mecanismos de entrega financiera de IES particulares (Art. 42).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima-septima", categoria := .regla_determinista, resumen := "Aplicación progresiva del examen de habilitación Art. 104 iniciando con Medicina.", funcionesAsociadas := ["procedeIntervencionPorExamenArt103"] }
  , { unidadId := "disposicion-transitoria-vigesima-octava", categoria := .regla_determinista, resumen := "Plazo de 1 año para adecuación de IES particulares a Arts. 39 y 161.", funcionesAsociadas := ["sancionLucroValidaArt161"] }
  , { unidadId := "disposicion-transitoria-vigesima-octava-2", categoria := .regla_determinista, resumen := "Transición progresiva de asignaciones Arts. 24 y 30 y uso de saldos en becas hasta por 5 años.", funcionesAsociadas := ["particularCofinanciadaElegibleArt30"] }
  , { unidadId := "disposicion-transitoria-vigesima-novena", categoria := .regla_determinista, resumen := "Plazo de 9 meses para tope remunerativo del numeral 6 del Art. 30.", funcionesAsociadas := ["particularCofinanciadaElegibleArt30"] }
  , { unidadId := "disposicion-transitoria-trigesima", categoria := .regla_determinista, resumen := "Suspensión de recursos fiscales a IES de convenio internacional por pagos indebidos según CES o CGE.", funcionesAsociadas := ["cumpleCuotaBecasConvenioArt77"] }
  , { unidadId := "disposicion-transitoria-primera-2", categoria := .regla_determinista, resumen := "Adecuación reglamentaria del CES en 180 días y priorización de modelos CACES/SENESCYT.", funcionesAsociadas := ["intervencionTransitoriaEnPlazoDT7_2"] }
  , { unidadId := "disposicion-transitoria-segunda-2", categoria := .regla_determinista, resumen := "Regulación CES en 180 días sobre validación de trayectoria profesional.", funcionesAsociadas := ["intervencionTransitoriaEnPlazoDT7_2"] }
  , { unidadId := "disposicion-transitoria-tercera-2", categoria := .regla_determinista, resumen := "Conformación inicial del Consejo de Regentes y reemplazo por sorteo del 50% al tercer año.", funcionesAsociadas := ["consejoRegentesValidoArt47_1"] }
  , { unidadId := "disposicion-transitoria-cuarta-2", categoria := .regla_determinista, resumen := "Actualización de registro de títulos técnicos y tecnológicos en 180 días por SENESCYT.", funcionesAsociadas := ["intervencionTransitoriaEnPlazoDT7_2"] }
  , { unidadId := "disposicion-transitoria-quinta-2", categoria := .regla_derrotable, resumen := "Irretroactividad de nuevos requisitos de integración sobre órganos ya conformados hasta su renovación.", funcionesAsociadas := ["ocsValidoArt47"] }
  , { unidadId := "disposicion-transitoria-sexta-2", categoria := .regla_determinista, resumen := "Elegibilidad transitoria de docentes no titulares en primera elección de IES en artes creadas en últimos 6 años.", funcionesAsociadas := ["listaEleccionValidaArt56"] }
  , { unidadId := "disposicion-transitoria-septima-2", categoria := .regla_determinista, resumen := "Suspensión de autoridades en 10 días y culminación improrrogable de intervenciones en curso en 180 días.", funcionesAsociadas := ["intervencionTransitoriaEnPlazoDT7_2"] }
  , { unidadId := "disposicion-transitoria-octava-2", categoria := .regla_determinista, resumen := "Equiparación en 1 año de títulos previos de institutos y conservatorios como tercer nivel técnico-tecnológico.", funcionesAsociadas := ["tituloOfertablePorIESArt118_122"] }
  , { unidadId := "disposicion-transitoria-novena-2", categoria := .regla_determinista, resumen := "Normativa de validación de conocimientos de bachillerato en 18 meses.", funcionesAsociadas := ["evaluacionTransitoriaExcepcion3AniosDT14_2"] }
  , { unidadId := "disposicion-transitoria-decima-2", categoria := .regla_determinista, resumen := "Aprobación de modelo de desconcentración de institutos públicos en término de 180 días.", funcionesAsociadas := ["intervencionTransitoriaEnPlazoDT7_2"] }
  , { unidadId := "disposicion-transitoria-decima-primera-2", categoria := .regla_determinista, resumen := "Normativa institucional en 60 días para denuncia administrativa y judicial de delitos sexuales en recintos.", funcionesAsociadas := ["denunciaDelitosSexualesNormadaEnPlazoDT11_2"] }
  , { unidadId := "disposicion-transitoria-decima-segunda-2", categoria := .regla_determinista, resumen := "Reconocimiento en 2 años de certificaciones duales del modelo alemán como Técnico Superior.", funcionesAsociadas := ["reconocimientoTituloExtranjeroValidoArt126"] }
  , { unidadId := "disposicion-transitoria-decima-tercera-2", categoria := .regla_determinista, resumen := "Aprobación de reformas estatutarias por OCS en 180 días y remisión al CES.", funcionesAsociadas := ["intervencionTransitoriaEnPlazoDT7_2"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta-2", categoria := .regla_mixta, resumen := "Evaluación institucional CACES en 18 meses sin regla de 3 años previos (anomalía: remite al Art. 70 en lugar del Art. 95).", funcionesAsociadas := ["evaluacionTransitoriaExcepcion3AniosDT14_2", "criteriosEvaluacionVigentesArt95"] }
  , { unidadId := "disposicion-transitoria-decima-quinta-2", categoria := .regla_determinista, resumen := "Ascenso directo de categorías en magisterio con títulos de cuarto nivel en educación intercultural.", funcionesAsociadas := ["tituloOfertablePorIESArt118_122"] }
  , { unidadId := "disposicion-transitoria-decima-sexta-2", categoria := .no_operativa, resumen := "Promoción estatal de rehabilitación y repotenciación de institutos acreditados.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-septima-2", categoria := .regla_derrotable, resumen := "Ultraactividad de la normativa del Sistema de Nivelación y Admisión hasta nuevos reglamentos.", funcionesAsociadas := ["ingresoIESPublicaValidoArt81_82"] }
  , { unidadId := "disposicion-derogatoria-primera", categoria := .no_operativa, resumen := "Derogatoria expresa de la LOES de 15 de mayo de 2000 (R.O. 77).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-segunda", categoria := .no_operativa, resumen := "Derogatoria expresa del Reglamento General (D.E. 883, R.O. 195 de 31-10-2000).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-tercera", categoria := .no_operativa, resumen := "Derogatoria expresa de Decretos Ejecutivos 1011 y 1369 de 2008.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-cuarta", categoria := .no_operativa, resumen := "Derogatoria expresa parcial del Decreto Supremo 375-A (R.O. 84 de 20-06-1972).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-quinta", categoria := .no_operativa, resumen := "Derogatoria tácita general y expresa del Decreto Legislativo de 1953 sobre pensión auxiliar.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-sexta", categoria := .no_operativa, resumen := "Derogatoria general de normativa reglamentaria y administrativa contraria.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista, resumen := "Vigencia de la Ley a partir de su publicación en el Registro Oficial (12-10-2010).", funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_gratuidad_solo_tercer_nivel_publico_art2_11 :
    ∀ (esPublica : Bool) (nivel : NivelFormacionLOESArt118),
      gratuidadAplicaNivelArt2_11 esPublica nivel = true →
      esPublica = true ∧
      (nivel = .tercerNivelTecnicoTecnologico ∨ nivel = .tercerNivelGrado) := by
  intro esPublica nivel h
  cases esPublica
  · simp [gratuidadAplicaNivelArt2_11] at h
  · cases nivel <;> simp [gratuidadAplicaNivelArt2_11] at h ⊢

theorem thm_vicerrector_admin_nunca_subroga_rector_art51 :
    puedeSubrogarRectorArt51_52 true = false ∧
    puedeSubrogarRectorArt51_52 false = true := by
  decide

theorem thm_titulo_intermedio_acumulativo_prohibido_art118 :
    ∀ (acreditadaDoc : Bool),
      tituloOfertablePorIESArt118_122 .tituloIntermedioAcumulativo acreditadaDoc = false := by
  intro acreditadaDoc
  cases acreditadaDoc <;> rfl

theorem thm_cogobierno_servidores_excluido_decision_academica_art62 :
    ∀ (rep total : Nat),
      participacionServidoresCogobiernoValidaArt62 rep total true = false := by
  intro rep total
  rfl

theorem thm_asignacion_investigacion_monotona_art36 :
    ∀ (p a1 a2 : CentavosUSD),
      a1.valor ≤ a2.valor →
      cumpleAsignacionInvestigacionArt36 p a1 = true →
      cumpleAsignacionInvestigacionArt36 p a2 = true := by
  intro p a1 a2 hle h1
  unfold cumpleAsignacionInvestigacionArt36 at h1 ⊢
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h1 ⊢
  rcases h1 with ⟨hp, ha⟩
  refine ⟨hp, ?_⟩
  exact Nat.le_trans ha (Nat.mul_le_mul_right 10000 hle)

theorem thm_perdida_gratuidad_reprobacion_30pct_art80 :
    ∀ (pub prim carr : Bool) (mat perm rep curs : Nat),
      curs > 0 →
      rep * 10000 ≥ curs * 3000 →
      mantieneGratuidadArt80 pub prim carr mat perm rep curs = false := by
  intro pub prim carr mat perm rep curs hPos hRep
  unfold mantieneGratuidadArt80 umbralBpsPerdidaGratuidadArt80
  have hne : (curs == 0) = false := by
    cases curs with
    | zero => omega
    | succ _ => rfl
  simp only [hne, Bool.false_or, Bool.and_eq_false_imp]
  intro _
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_tercera_matricula_excepcional_art84 :
    ∀ (n : Nat) (excep : Bool),
      n > 3 →
      matriculaMateriaPermitidaArt84 n excep = false := by
  intro n excep hn
  unfold matriculaMateriaPermitidaArt84 maxMatriculasMateriaArt84
  simp only [Bool.and_eq_false_imp, Bool.or_eq_false_iff, decide_eq_false_iff_not, beq_iff_eq]
  intro _
  refine ⟨by omega, fun h => ?_⟩
  simp only [decide_eq_true_eq] at h
  omega

theorem thm_silencio_positivo_ces_carreras_art169 :
    ∀ (d : Dias),
      d.valor ≤ 45 →
      aprobacionCarreraPorSilencioPositivoArt169 d = false := by
  intro d hd
  unfold aprobacionCarreraPorSilencioPositivoArt169 terminoAprobacionCarrerasArt169
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_derogados_no_operativos_corpus :
    ∀ (uid : String),
      estadoUnidadCorpusLOES uid = .derogadoSinTexto →
      unidadOperativaLOES uid = false := by
  intro uid h
  unfold unidadOperativaLOES
  rw [h]

theorem thm_consejo_regentes_acotado_art47_1 :
    ∀ (m p : Nat),
      consejoRegentesValidoArt47_1 m p = true →
      5 ≤ m ∧ m ≤ 7 ∧ p ≤ 2 := by
  intro m p h
  unfold consejoRegentesValidoArt47_1 minMiembrosRegentesArt47_1 maxMiembrosRegentesArt47_1
    maxPromotoresRegentesArt47_1 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Título I & II (14/15/16 días BCE; 1 rendición; 6% = 600 bps)
    gratuidadAplicaNivelArt2_11 true .tercerNivelGrado = true ∧
    gratuidadAplicaNivelArt2_11 true .cuartoNivelPosgradoAcademico = false ∧
    derechosEstudiantilesYDocentesGarantizadosArt5_7 true true true = true ∧
    institucionEsDelSistemaArt14 .universidadOPolitecnicaPublica true = true ∧
    organismoPublicoSESValidoArt15 .ces = true ∧
    esOrganismoConsultaArt16_184 true = true ∧
    autonomiaResponsableAplicaArt17_18 true = true ∧
    ingresoFuerzaPublicaRecintoValidoArt19 false true true = true ∧
    cuentaDestinoRecursoArt21 .fopedeupoOAsignacionPGEGratuidadOSaldo = .cuentaUnicaTesoroNacional ∧
    autorizacionCuentaBCEEnPlazoArt21 ⟨14⟩ = true ∧
    autorizacionCuentaBCEEnPlazoArt21 ⟨15⟩ = true ∧
    autorizacionCuentaBCEEnPlazoArt21 ⟨16⟩ = false ∧
    puedeAbrirCuentaDirectoBCEArt21 ⟨16⟩ = true ∧
    retardoORetencionRentasProhibidoArt22_23 false = true ∧
    formulaDistribucionValidaArt24 true true true = true ∧
    cumpleRendicionCuentasIESArt25_27 true true 0 = false ∧
    cumpleRendicionCuentasIESArt25_27 true true 1 = true ∧
    exoneracionIngresosComplementariosArt28 true true = true ∧
    particularCofinanciadaElegibleArt30 true true true true = true ∧
    saldoAPagarBecaParcialArt30 ⟨50000⟩ ⟨30000⟩ = ⟨20000⟩ ∧
    softwareConLicenciaPermitidoArt32 .universidadOPolitecnicaPublica false = false ∧
    endeudamientoPublicoValidoArt34 true = true ∧
    cumpleAsignacionInvestigacionArt36 ⟨10000⟩ ⟨599⟩ = false ∧
    cumpleAsignacionInvestigacionArt36 ⟨10000⟩ ⟨600⟩ = true ∧
    exencionTributariaIESArt37_39 false true = true ∧
    donacionIESValidaArt40 true false = false ∧
    destinoPatrimonioExtincionValidoArt41 true true = true ∧
    transparenciaPresupuestoYRemuneracionesArt42_43 true true = true ∧
    procedeJurisdiccionCoactivaArt44 .universidadOPolitecnicaPublica = true ∧
    estadoUnidadCorpusLOES "art-66" = .derogadoSinTexto ∧
    estadoUnidadCorpusLOES "art-42" = .moduladoActoDocumentado ∧
    unidadOperativaLOES "art-66" = false ∧
    unidadOperativaLOES "art-42" = true := by
  decide

example :
    -- Título III: Cogobierno (1 estamento; 4/5/6/7/8 regentes, 2/3 promotores; 5/6 años; 1/2 reelec; 5/6 obras; 2/3 años TC; 1/2 años est; 10-50%, 1-5%, 25-50%, 50%, 2/3)
    ocsValidoArt47 0 true = false ∧
    ocsValidoArt47 1 true = true ∧
    consejoRegentesValidoArt47_1 4 2 = false ∧
    consejoRegentesValidoArt47_1 5 2 = true ∧
    consejoRegentesValidoArt47_1 7 2 = true ∧
    consejoRegentesValidoArt47_1 8 2 = false ∧
    consejoRegentesValidoArt47_1 6 3 = false ∧
    mandatoRectorOVicerrectorValidoArt48_51 ⟨5⟩ 1 = true ∧
    mandatoRectorOVicerrectorValidoArt48_51 ⟨6⟩ 1 = false ∧
    mandatoRectorOVicerrectorValidoArt48_51 ⟨5⟩ 2 = false ∧
    cumpleRequisitosRectorArt49 true true 4 6 2 5 5 3 true false = false ∧
    cumpleRequisitosRectorArt49 true true 5 5 2 5 5 3 true false = false ∧
    cumpleRequisitosRectorArt49 true true 5 6 1 5 5 3 true false = false ∧
    cumpleRequisitosRectorArt49 true true 5 6 2 6 5 3 true false = false ∧
    cumpleRequisitosRectorArt49 true true 5 6 2 5 4 3 true false = false ∧
    cumpleRequisitosRectorArt49 true true 5 6 2 5 5 2 true false = false ∧
    cumpleRequisitosRectorArt49 true true 5 6 2 5 5 3 true false = true ∧
    cumpleRequisitosVicerrectorAdminArt51 true true 5 5 = true ∧
    cumpleRequisitosVicerrectorAdminArt51 true true 4 5 = false ∧
    participacionAutoridadesCogobiernoValidaArt53_1 9 10 = true ∧
    cumpleRequisitosAutoridadAcademicaArt54 true true true 5 = true ∧
    estudianteHabilitadoVotarRectorArt55 true ⟨1⟩ = false ∧
    estudianteHabilitadoVotarRectorArt55 true ⟨2⟩ = true ∧
    rectorPuedeIntegrarConsejoRegentesArt55 false = true ∧
    listaEleccionValidaArt56 true true = true ∧
    porcentajeVotoEstudiantilEleccionValidoArt57 999 10000 = false ∧
    porcentajeVotoEstudiantilEleccionValidoArt57 1000 10000 = true ∧
    porcentajeVotoEstudiantilEleccionValidoArt57 5000 10000 = true ∧
    porcentajeVotoEstudiantilEleccionValidoArt57 5001 10000 = false ∧
    porcentajeServidoresValidoArt58 99 10000 = false ∧
    porcentajeServidoresValidoArt58 100 10000 = true ∧
    porcentajeServidoresValidoArt58 500 10000 = true ∧
    porcentajeServidoresValidoArt58 501 10000 = false ∧
    porcentajeCogobiernoEstudiantilValidoArt60 2499 10000 = false ∧
    porcentajeCogobiernoEstudiantilValidoArt60 2500 10000 = true ∧
    porcentajeCogobiernoEstudiantilValidoArt60 5000 10000 = true ∧
    porcentajeCogobiernoEstudiantilValidoArt60 5001 10000 = false ∧
    cumpleRequisitosRepEstudiantilArt61 true true 4999 10000 = false ∧
    cumpleRequisitosRepEstudiantilArt61 true true 5000 10000 = true ∧
    participacionServidoresCogobiernoValidaArt62 3 100 false = true ∧
    quorumCogobiernoValidoArt63 6 10 true = true ∧
    quorumCogobiernoValidoArt63 5 10 true = false ∧
    solicitudRemocionAutoridadValidaArt64_1 1 3 true = false ∧
    solicitudRemocionAutoridadValidaArt64_1 2 3 true = true ∧
    regimenLaboralYProhibicionJubilacionForzosaArt70 false false = true := by
  decide

example :
    -- Títulos IV–VIII (10%, 25%, 60%, 30%, 3ª matrícula; 3 años CACES, 40% en 2 ocasiones; 100 días, 50% TC, 5 años, 90 días; 40/20h, 4 años, 40% jurado, 6 años/12 meses)
    cobroDerechosGradoPermitidoArt73 = false ∧
    cumpleCuotaBecasArt77 999 10000 = false ∧
    cumpleCuotaBecasArt77 1000 10000 = true ∧
    cumpleCuotaBecasConvenioArt77 ⟨2499⟩ ⟨10000⟩ = false ∧
    cumpleCuotaBecasConvenioArt77 ⟨2500⟩ ⟨10000⟩ = true ∧
    mantieneGratuidadArt80 true true true 5999 10000 0 10000 = false ∧
    mantieneGratuidadArt80 true true true 6000 10000 2999 10000 = true ∧
    mantieneGratuidadArt80 true true true 6000 10000 3000 10000 = false ∧
    ingresoIESPublicaValidoArt81_82 true true = true ∧
    matriculaMateriaPermitidaArt84 2 false = true ∧
    matriculaMateriaPermitidaArt84 3 false = false ∧
    matriculaMateriaPermitidaArt84 3 true = true ∧
    matriculaMateriaPermitidaArt84 4 true = false ∧
    excedentesParticularDestinoValidoArt89 true = true ∧
    criteriosEvaluacionVigentesArt95 ⟨2⟩ = false ∧
    criteriosEvaluacionVigentesArt95 ⟨3⟩ = true ∧
    planMejoramientoEnPlazoArt96_1 ⟨3⟩ = true ∧
    planMejoramientoEnPlazoArt96_1 ⟨4⟩ = false ∧
    procedeIntervencionPorExamenArt103 4000 10000 4001 10000 2 = false ∧
    procedeIntervencionPorExamenArt103 4001 10000 4001 10000 1 = false ∧
    procedeIntervencionPorExamenArt103 4001 10000 4001 10000 2 = true ∧
    tramiteCreacionUniversidadValidoArt108_112 true true true ⟨100⟩ ⟨100⟩ ⟨100⟩ = true ∧
    tramiteCreacionUniversidadValidoArt108_112 true true true ⟨101⟩ ⟨100⟩ ⟨100⟩ = false ∧
    propuestaCreacionIESCumpleArt109_110 4999 10000 5 false = false ∧
    propuestaCreacionIESCumpleArt109_110 5000 10000 4 false = false ∧
    propuestaCreacionIESCumpleArt109_110 5000 10000 5 false = true ∧
    transferenciaBienesCreacionEnTerminoArt113 ⟨89⟩ = true ∧
    transferenciaBienesCreacionEnTerminoArt113 ⟨90⟩ = true ∧
    transferenciaBienesCreacionEnTerminoArt113 ⟨91⟩ = false ∧
    cumpleRequisitosRectorInstitutoUnivArt115_7 true true true 4 3 = false ∧
    cumpleRequisitosRectorInstitutoUnivArt115_7 true true true 5 3 = true ∧
    cumpleRequisitosRectorInstitutoUnivArt115_7 true true true 5 2 = false ∧
    cumpleRequisitosAutoridadInstitutoUnivArt115_10 true true 3 2 = true ∧
    cumpleRequisitosAutoridadInstitutoUnivArt115_10 true true 2 2 = false ∧
    cumpleRequisitosAutoridadInstitutoUnivArt115_10 true true 3 1 = false ∧
    reconocimientoTituloExtranjeroValidoArt126 true true = true ∧
    funcionamientoSinAutorizacionProhibidoArt134 true = true ∧
    dedicacionHorariaValidaArt149 .tiempoCompleto ⟨40⟩ = true ∧
    dedicacionHorariaValidaArt149 .tiempoCompleto ⟨39⟩ = false ∧
    dedicacionHorariaValidaArt149 .tiempoCompleto ⟨41⟩ = false ∧
    dedicacionHorariaValidaArt149 .medioTiempo ⟨20⟩ = true ∧
    dedicacionHorariaValidaArt149 .tiempoParcial ⟨19⟩ = true ∧
    dedicacionHorariaValidaArt149 .tiempoParcial ⟨20⟩ = false ∧
    cumpleRequisitosTitularPrincipalArt150 true true true 3 = false ∧
    cumpleRequisitosTitularPrincipalArt150 true true true 4 = true ∧
    restriccionCargaDocentePorEdadProhibidaArt150_1 false = true ∧
    juradoConcursoPublicoValidoArt152 3999 10000 = false ∧
    juradoConcursoPublicoValidoArt152 4000 10000 = true ∧
    permisoSabaticoValidoArt158 true ⟨5⟩ ⟨12⟩ = false ∧
    permisoSabaticoValidoArt158 true ⟨6⟩ ⟨12⟩ = true ∧
    permisoSabaticoValidoArt158 true ⟨6⟩ ⟨13⟩ = false := by
  decide

example :
    -- Títulos IX–XI y Disposiciones (10%, 10 años; 2 años; 80%; 5 años; 90 días; 45 días; 3 años; 2 años, 11 miembros; 30 días; 180 días; 60 días; DT19 30%; DT11-2 60d; DT7-2 180d; DT14-2 18m)
    sancionLucroValidaArt161 ⟨10000⟩ ⟨1000⟩ ⟨10⟩ = true ∧
    sancionLucroValidaArt161 ⟨10000⟩ ⟨1001⟩ ⟨10⟩ = false ∧
    sancionLucroValidaArt161 ⟨10000⟩ ⟨1000⟩ ⟨11⟩ = false ∧
    exConsejeroPuedePostularAutoridadIESArt166_171 ⟨1⟩ = false ∧
    exConsejeroPuedePostularAutoridadIESArt166_171 ⟨2⟩ = true ∧
    estudianteCESValidoArt167 true 7999 10000 = false ∧
    estudianteCESValidoArt167 true 8000 10000 = true ∧
    mandatoConsejeroValidoArt168_175 ⟨5⟩ 1 = true ∧
    mandatoConsejeroValidoArt168_175 ⟨6⟩ 1 = false ∧
    planDesarrolloCESEnPlazoArt169 ⟨89⟩ = true ∧
    planDesarrolloCESEnPlazoArt169 ⟨90⟩ = true ∧
    planDesarrolloCESEnPlazoArt169 ⟨91⟩ = false ∧
    aprobacionCarreraPorSilencioPositivoArt169 ⟨45⟩ = false ∧
    aprobacionCarreraPorSilencioPositivoArt169 ⟨46⟩ = true ∧
    certificadoAcreditacionCACESVigenteArt174 ⟨2⟩ = false ∧
    certificadoAcreditacionCACESVigenteArt174 ⟨3⟩ = true ∧
    asambleaSESYDirectorioValidosArt188_192 ⟨2⟩ 11 = true ∧
    asambleaSESYDirectorioValidosArt188_192 ⟨3⟩ 11 = false ∧
    asambleaSESYDirectorioValidosArt188_192 ⟨2⟩ 10 = false ∧
    asambleaSESYDirectorioValidosArt188_192 ⟨2⟩ 12 = false ∧
    suspensionAutoridadesEnPlazoIntervencionArt197 ⟨29⟩ true = true ∧
    suspensionAutoridadesEnPlazoIntervencionArt197 ⟨30⟩ true = true ∧
    suspensionAutoridadesEnPlazoIntervencionArt197 ⟨31⟩ true = false ∧
    extincionIESValidaArt202 true false false = true ∧
    sancionAutoridadCESValidaArt204 ⟨179⟩ = true ∧
    sancionAutoridadCESValidaArt204 ⟨180⟩ = true ∧
    sancionAutoridadCESValidaArt204 ⟨181⟩ = false ∧
    competenciaDisciplinariaArt207 .muyGraveCompetenciaOCS .separacionDefinitiva true ⟨60⟩ = true ∧
    competenciaDisciplinariaArt207 .muyGraveCompetenciaOCS .separacionDefinitiva true ⟨61⟩ = false ∧
    clausuraInmediataSinAutorizacionArt209 true = true ∧
    suspensionInjustificadaCursosSancionableArt210 true = true ∧
    jubilacionComplementariaAutogestionValidaDT19 10000 3000 true = true ∧
    jubilacionComplementariaAutogestionValidaDT19 10000 3001 true = false ∧
    denunciaDelitosSexualesNormadaEnPlazoDT11_2 ⟨60⟩ = true ∧
    denunciaDelitosSexualesNormadaEnPlazoDT11_2 ⟨61⟩ = false ∧
    intervencionTransitoriaEnPlazoDT7_2 ⟨180⟩ = true ∧
    intervencionTransitoriaEnPlazoDT7_2 ⟨181⟩ = false ∧
    evaluacionTransitoriaExcepcion3AniosDT14_2 ⟨18⟩ = true ∧
    evaluacionTransitoriaExcepcion3AniosDT14_2 ⟨19⟩ = false ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_EducacionSuperior
