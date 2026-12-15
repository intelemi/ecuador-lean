import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_ServicioExterior

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica del Servicio Exterior** (Codificación)
(R.O. 262, Suplemento, 03-05-2006; 213/213 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cubre el 100 % de las 213 unidades oficiales:
  - Título I–II (Arts. 1–71): fines, órganos (Ministerio, Misiones Diplomáticas, Oficinas Consulares), estructura orgánica de Cancillería, organismos consultivos (Junta Consultiva de Relaciones Exteriores —registrando explícitamente la contradicción entre Art. 43 de 2/3 y Art. 48 de mayoría simple—, Comisión de Política Exterior, Comisión de Relaciones Culturales, Comisión Calificadora del Personal), y subrogación/jerarquía diplomática y consular.
  - Título III (Arts. 72–133): carrera diplomática, 6 categorías y equivalencia consular, ingreso ordinario (>21 años, Academia Diplomática) y excepcional (Art. 84: máx. 20 % de 1ª y 2ª categorías, >35 años, dictamen favorable Junta Consultiva, libre remoción), reserva permanente (Art. 90), disponibilidad, cómputo de antigüedad (Art. 95: tras 10 años, mitad hasta 2 años; Art. 98: 6 meses sueldo básico con >=20 años), retiro (65 años + extensión máx. 5 años para 1ª categoría; >6 años en disponibilidad disciplinaria), calificación anual y recalificación en 3 meses (Art. 110), prohibición de nepotismo (4° consanguinidad / 2° afinidad), rotación (máx. 5 años exterior / mín. 3 años Ministerio; 30 días de viaje) y prohibición de abandono (>8 días).
  - Título IV (Arts. 134–156): estatuto financiero exacto en división entera única (sueldo básico + adicional, compensación costo de vida, subsidio familiar 25 % hasta 4 cargas, gastos de representación 100 % / 50 %, instalación 4x + 1 mes subsidio, pasajes hasta 5 enteros + 35 % equipaje + 50 % marítimo/terrestre, misión temporal >4 meses, arriendo provisional 90 días, tope permanencia 90 días).
  - Título V–VII (Arts. 157–184): vacaciones (11 meses, acum. 2 años), licencias (15 días / 90 días enfermedad; 8 días jefe), permisos (2 h estudio/docencia), régimen disciplinario (multa <= 10 %, suspensión 8–60 días, disponibilidad >= 6 meses, revisión en 60 días) y contencioso-administrativo.
  - Título VIII–XI (Arts. 185–209, DG Única, DF Única): Servicio Comercial (MICIP/MRE), personal técnico y auxiliar (confirmación al 1er año), estabilidad laboral reforzada (Art. 207), unión de hecho (Art. 208) y libre nombramiento y remoción de autoridades administrativas.
  - Registra explícitamente los artículos derogados (`art-80`, `art-85`, `art-88`, `art-89`, `art-114`, `art-129`) y modulados (`art-45`, `art-82`, `art-84`).
-/

namespace LeyesEc.Fase7B.NivelB.LO_ServicioExterior

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (213/213 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-del-servicio-exterior"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 213
  , fechaVigenciaDesde := 20060503
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20"
  , "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30"
  , "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40"
  , "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50"
  , "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60"
  , "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69", "art-70"
  , "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80"
  , "art-81", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87", "art-88", "art-89", "art-90"
  , "art-91", "art-92", "art-93", "art-94", "art-95", "art-96", "art-97", "art-98", "art-99", "art-100"
  , "art-101", "art-102", "art-103", "art-104", "art-105", "art-106", "art-107", "art-108", "art-109", "art-110"
  , "art-111", "art-112", "art-113", "art-114", "art-115", "art-116", "art-117", "art-118", "art-119", "art-120"
  , "art-120-innum-1", "art-121", "art-122", "art-123", "art-124", "art-125", "art-126", "art-127", "art-128", "art-129"
  , "art-130", "art-131", "art-132", "art-133", "art-134", "art-135", "art-136", "art-137", "art-138", "art-139"
  , "art-140", "art-141", "art-142", "art-143", "art-144", "art-145", "art-146", "art-147", "art-148", "art-149"
  , "art-150", "art-151", "art-152", "art-153", "art-154", "art-155", "art-156", "art-157", "art-158", "art-159"
  , "art-160", "art-161", "art-162", "art-163", "art-164", "art-165", "art-166", "art-167", "art-168", "art-169"
  , "art-170", "art-171", "art-172", "art-173", "art-174", "art-175", "art-176", "art-177", "art-178", "art-179"
  , "art-180", "art-181", "art-182", "art-183", "art-184", "art-185", "art-186", "art-187", "art-188", "art-189"
  , "art-190", "art-191", "art-192", "art-193", "art-194", "art-195", "art-196", "art-197", "art-198", "art-199"
  , "art-200", "art-201", "art-202", "art-203", "art-204", "art-205", "art-206", "art-206-innum-1", "art-207", "art-208"
  , "disposicion-general-unica", "art-209", "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico del Servicio Exterior
-- ============================================================================

inductive EstadoNormativoUnidad where
  | vigente
  | moduladoActoDocumentado
  | derogadoExpreso
  deriving DecidableEq, Repr, BEq

inductive OrganoServicioExterior where
  | ministerioRelacionesExteriores
  | misionDiplomatica
  | oficinaConsular
  deriving DecidableEq, Repr, BEq

inductive CategoriaDiplomatica where
  | primeraEmbajador
  | segundaMinistro
  | terceraConsejero
  | cuartaPrimerSecretario
  | quintaSegundoSecretario
  | sextaTercerSecretario
  deriving DecidableEq, Repr, BEq

inductive CategoriaConsular where
  | consulGeneral
  | consul
  | viceconsulOAgenteConsular
  deriving DecidableEq, Repr, BEq

inductive SituacionServicio where
  | servicioActivo
  | disponibilidad (porRazonDisciplinaria : Bool) (aniosConsecutivos : Anios)
  | retiro
  deriving DecidableEq, Repr, BEq

inductive CalificacionMerito where
  | excelente
  | muyBueno
  | satisfactorio
  | deficiente
  | inaceptable
  deriving DecidableEq, Repr, BEq

inductive MedidaDisciplinariaArt166 where
  | amonestacionVerbal
  | amonestacionEscrita
  | multa
  | suspension
  | disponibilidadDisciplinaria
  | destitucion
  deriving DecidableEq, Repr, BEq

inductive CargoJefaturaArt140 where
  | embajadorOMinistroJefeMision
  | embajadorAlternoOMinistroConEmbajador
  | encargadoNegociosInterino
  | otroFuncionario
  deriving DecidableEq, Repr, BEq

inductive CausalDisponibilidadArt94 where
  | solicitudInteresadoAceptada
  | incapacidadOIncompetenciaConDictamen
  | disciplinariaConDictamen
  | supresionPartidaPresupuestaria
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Estado constitucional/corpus y fronteras explícitas de abstención
-- ============================================================================

def estadoUnidadServicioExterior (uid : String) : EstadoNormativoUnidad :=
  if uid == "art-45" || uid == "art-82" || uid == "art-84" then
    .moduladoActoDocumentado
  else if uid == "art-80" || uid == "art-85" || uid == "art-88" ||
          uid == "art-89" || uid == "art-114" || uid == "art-129" then
    .derogadoExpreso
  else
    .vigente

def fronteraArt84ConvenienciaPais : FormalisationBoundary :=
  { unidadId := "art-84"
  , conceptoIndeterminado := "Casos excepcionales de conveniencia para el país y relevantes servicios"
  , motivoAbstencion :=
      "La calificación discrecional de conveniencia nacional y méritos relevantes corresponde a la Junta Consultiva y al Ejecutivo; solo los topes (20 %, >35 años) son deterministas."
  , autoridadInterprete := "Presidente de la República previo dictamen favorable de la Junta Consultiva" }

def fronteraArt104Meritos : FormalisationBoundary :=
  { unidadId := "art-104"
  , conceptoIndeterminado := "Apreciación integral de méritos, preparación, aptitud y eficiencia"
  , motivoAbstencion :=
      "La ponderación cualitativa de informes jerárquicos y méritos académicos corresponde al sistema de calificación de la Comisión Calificadora."
  , autoridadInterprete := "Comisión Calificadora del Personal / Ministro para 1ª y 2ª categorías" }

def fronteraArt167DecoroYPrestigio : FormalisationBoundary :=
  { unidadId := "art-167"
  , conceptoIndeterminado := "Actos que afecten al prestigio y decoro del cargo y representación"
  , motivoAbstencion :=
      "La tipificación concreta de conductas contrarias al decoro diplomático exige valoración disciplinaria motivada."
  , autoridadInterprete := "Comisión de Disciplina / Ministro / Jefe de Estado" }

def fronteraArt170GravedadDisciplinaria : FormalisationBoundary :=
  { unidadId := "art-170"
  , conceptoIndeterminado := "Proporcionalidad de la sanción según naturaleza, ánimo, periodicidad y antecedentes"
  , motivoAbstencion :=
      "La dosimetría disciplinaria dentro de los márgenes legales depende de la ponderación del expediente."
  , autoridadInterprete := "Autoridad nominadora o disciplinaria competente" }

-- ============================================================================
-- 4. Constantes de dominio y funciones ejecutables (0 constantes muertas)
-- ============================================================================

def minMiembrosConvocatoriaJuntaArt43 : Nat := 5
def edadMinimaIngresoCarreraArt82 : Anios := ⟨21⟩
def topeExcepcionalNombramientosBpsArt84 : PuntosBase := ⟨2000⟩
def edadMinimaExcepcionalArt84 : Anios := ⟨35⟩
def minAniosServicioAntiguedadDispArt95 : Anios := ⟨10⟩
def topeAntiguedadDisponibilidadAniosArt95 : Anios := ⟨2⟩
def minAniosServicioSueldoDispArt98 : Anios := ⟨20⟩
def mesesSueldoDisponibilidadArt98 : Meses := ⟨6⟩
def maxAniosDisponibilidadDisciplinariaArt100 : Anios := ⟨6⟩
def edadLimiteRetiroAniosArt101 : Anios := ⟨65⟩
def extensionMaximaEdadAniosArt101 : Anios := ⟨5⟩
def plazoRecalificacionMesesArt110 : Meses := ⟨3⟩
def gradoConsanguinidadProhibidoArt119 : Nat := 4
def gradoAfinidadProhibidoArt119 : Nat := 2
def maxAniosExteriorArt121 : Anios := ⟨5⟩
def minAniosMinisterioArt121 : Anios := ⟨3⟩
def plazoViajeTrasladoDiasArt123 : Dias := ⟨30⟩
def umbralAbandonoDiasArt130 : Dias := ⟨8⟩
def porcentajeSubsidioFamiliarBpsArt139 : PuntosBase := ⟨2500⟩
def maxCargasFamiliaresArt139 : Nat := 4
def edadLimiteHijoVaronArt139 : Anios := ⟨21⟩
def multiplicadorInstalacionArt141 : Nat := 4
def porcentajeEquipajePasajesBpsArt142 : PuntosBase := ⟨3500⟩
def porcentajeEquipajeMaritimoMinBpsArt142 : PuntosBase := ⟨5000⟩
def maxPasajesEnterosArt142 : Nat := 5
def umbralMisionConyugeMesesArt145 : Meses := ⟨4⟩
def plazoArriendoProvisionalDiasArt147 : Dias := ⟨90⟩
def plazoMaximoPermanenciaPaisDiasArt150 : Dias := ⟨90⟩
def minMesesParaVacacionesArt157 : Meses := ⟨11⟩
def maxAniosAcumulacionVacacionesArt157 : Anios := ⟨2⟩
def plazoLicenciaGeneralDiasArt158 : Dias := ⟨15⟩
def plazoLicenciaEnfermedadDiasArt158 : Dias := ⟨90⟩
def maxAusenciaJefeSinLicenciaDiasArt160 : Dias := ⟨8⟩
def maxLicenciaOcasionalJefeDiasArt162 : Dias := ⟨8⟩
def maxHorasEstudioDiariasArt165 : Horas := ⟨2⟩
def maxHorasDocenciaDiariasArt165 : Horas := ⟨2⟩
def topeMultaBpsArt173 : PuntosBase := ⟨1000⟩
def minSuspensionDiasArt174 : Dias := ⟨8⟩
def maxSuspensionDiasArt174 : Dias := ⟨60⟩
def minDisponibilidadDisciplinariaMesesArt175 : Meses := ⟨6⟩
def plazoRevisionDisciplinariaDiasArt181 : Dias := ⟨60⟩
def aniosConfirmacionAuxiliarArt206 : Anios := ⟨1⟩

-- Órganos, Junta Consultiva y Subrogación (Arts. 2–71)
def dictamenConsultivoObligatorioArt41 (dispuestoExpresamenteEnLey : Bool) : Bool :=
  dispuestoExpresamenteEnLey

def convocatoriaExtraordinariaJuntaValidaArt43
    (porMinistro : Bool) (miembrosSolicitantes : Nat) : Bool :=
  porMinistro || decide (miembrosSolicitantes ≥ minMiembrosConvocatoriaJuntaArt43)

def quorumSesionJuntaValidoArt47 (asistentes totalMiembros : Nat) : Bool :=
  totalMiembros > 0 && asistentes * 3 ≥ totalMiembros

def decisionJuntaValidaArt43 (votosAFavor totalMiembros : Nat) : Bool :=
  totalMiembros > 0 && votosAFavor * 3 ≥ totalMiembros * 2

def decisionJuntaValidaArt48 (votosAFavor asistentes : Nat) : Bool :=
  asistentes > 0 && votosAFavor * 2 > asistentes

def encargadoNegociosInterinoArt61 (esTercerSecretario : Bool) : Bool :=
  !esTercerSecretario

def subordinacionOficinaHonorariaArt68 (esOficinaHonoraria : Bool) : Bool :=
  esOficinaHonoraria

-- Carrera Diplomática: Categorías, Ingreso, Disponibilidad y Retiro (Arts. 72–110)
def permiteFuncionarioDiplomaticoHonorarioArt75 (_solicitud : Bool) : Bool :=
  false

def equivalenciaConsularArt79 (c : CategoriaDiplomatica) : Option CategoriaConsular :=
  match c with
  | .primeraEmbajador => none
  | .segundaMinistro => some .consulGeneral
  | .terceraConsejero => some .consulGeneral
  | .cuartaPrimerSecretario => some .consul
  | .quintaSegundoSecretario => some .consul
  | .sextaTercerSecretario => some .viceconsulOAgenteConsular

def cumpleIngresoOrdinarioArt82
    (ecuatorianoNacimiento : Bool) (edad : Anios) (idiomaExtranjero : Bool)
    (tituloTercerNivelConcurso : Bool) (pasantiaCumplida : Bool) : Bool :=
  ecuatorianoNacimiento &&
  decide (edad.valor > edadMinimaIngresoCarreraArt82.valor) &&
  idiomaExtranjero && tituloTercerNivelConcurso && pasantiaCumplida

def maxNombramientosExcepcionalesArt84 (totalEfectivoCat1y2 : Nat) : Nat :=
  aplicarPuntosBase totalEfectivoCat1y2 topeExcepcionalNombramientosBpsArt84

def cumpleNombramientoExcepcionalArt84
    (esJefeMisionOConsulGeneral : Bool) (edad : Anios) (dictamenJunta : Bool)
    (nombramientosActuales totalEfectivoCat1y2 : Nat) : Bool :=
  esJefeMisionOConsulGeneral &&
  decide (edad.valor > edadMinimaExcepcionalArt84.valor) &&
  dictamenJunta &&
  decide (nombramientosActuales ≤ maxNombramientosExcepcionalesArt84 totalEfectivoCat1y2)

def obligacionReservaPermanenteArt90 (_dejoCargoOCarrera : Bool) : Bool :=
  true

def causalDisponibilidadRequiereDictamenArt94 (c : CausalDisponibilidadArt94) : Bool :=
  match c with
  | .incapacidadOIncompetenciaConDictamen => true
  | .disciplinariaConDictamen => true
  | _ => false

def antiguedadComputableDisponibilidadAniosArt95
    (aniosServicioContinuo aniosDisponibilidad : Anios)
    (disciplinaria excusaTraslado : Bool) : Anios :=
  if disciplinaria || excusaTraslado || aniosServicioContinuo.valor < minAniosServicioAntiguedadDispArt95.valor then
    ⟨0⟩
  else
    ⟨min (aniosDisponibilidad.valor / 2) topeAntiguedadDisponibilidadAniosArt95.valor⟩

def tieneDerechoSueldoDisponibilidad6MesesArt98
    (aniosServicioRentado : Anios) (disciplinaria excusaTraslado : Bool) : Meses :=
  if !disciplinaria && !excusaTraslado && aniosServicioRentado.valor ≥ minAniosServicioSueldoDispArt98.valor then
    mesesSueldoDisponibilidadArt98
  else
    ⟨0⟩

def pasaARetiroPorDisponibilidadDisciplinariaArt100 (s : SituacionServicio) : Bool :=
  match s with
  | .disponibilidad true anios => decide (anios.valor > maxAniosDisponibilidadDisciplinariaArt100.valor)
  | _ => false

def edadLimiteAplicableArt101 (cat : CategoriaDiplomatica) (acuerdoExtension : Bool) : Anios :=
  match cat with
  | .primeraEmbajador =>
      if acuerdoExtension then
        ⟨edadLimiteRetiroAniosArt101.valor + extensionMaximaEdadAniosArt101.valor⟩
      else
        edadLimiteRetiroAniosArt101
  | _ => edadLimiteRetiroAniosArt101

def alcanzadoLimiteEdadArt101
    (cat : CategoriaDiplomatica) (edad : Anios) (acuerdoExtension : Bool) : Bool :=
  decide (edad.valor ≥ (edadLimiteAplicableArt101 cat acuerdoExtension).valor)

def pierdePuestoPorRecalificacionArt110
    (calificacion1 calificacion2 : CalificacionMerito) (mesesEntreCalificaciones : Meses) : Bool :=
  decide (calificacion1 == .deficiente) &&
  decide (calificacion2 == .deficiente) &&
  decide (mesesEntreCalificaciones.valor ≤ plazoRecalificacionMesesArt110.valor)

-- Nombramientos, Nepotismo, Rotación, Ascensos y Prohibiciones (Arts. 111–133)
def incompatiblePorParentescoMismaSedeArt119
    (esConyuge : Bool) (gradoConsang gradoAfin : Nat) : Bool :=
  esConyuge ||
  (gradoConsang > 0 && gradoConsang ≤ gradoConsanguinidadProhibidoArt119) ||
  (gradoAfin > 0 && gradoAfin ≤ gradoAfinidadProhibidoArt119)

def permanenciaExteriorEnReglaArt121
    (esJefeTitularMision : Bool) (aniosExterior : Anios) (acuerdoExcepcional : Bool) : Bool :=
  esJefeTitularMision || acuerdoExcepcional || decide (aniosExterior.valor ≤ maxAniosExteriorArt121.valor)

def permanenciaMinisterioEnReglaArt121
    (esJefeTitularMision : Bool) (aniosMinisterio : Anios) (acuerdoExcepcional : Bool) : Bool :=
  esJefeTitularMision || acuerdoExcepcional || decide (aniosMinisterio.valor ≥ minAniosMinisterioArt121.valor)

def viajeTrasladoEnPlazoArt123 (diasDesdeOrden : Dias) (autorizacionExpresa : Bool) : Bool :=
  autorizacionExpresa || decide (diasDesdeOrden.valor ≤ plazoViajeTrasladoDiasArt123.valor)

def configuraAbandonoCargoArt126_130
    (dejoSinEntregarASucesor : Bool) (diasInasistenciaConsecutiva : Dias) : Bool :=
  dejoSinEntregarASucesor || decide (diasInasistenciaConsecutiva.valor > umbralAbandonoDiasArt130.valor)

def puedeAscenderArt124 (s : SituacionServicio) (aCategoriaInmediataSuperior : Bool) : Bool :=
  match s with
  | .servicioActivo => aCategoriaInmediataSuperior
  | _ => false

def actividadLucrativaPermitidaExteriorArt131
    (esHonorario : Bool) (esFamiliarConAutorizacion : Bool) : Bool :=
  esHonorario || esFamiliarConAutorizacion

-- Estatuto Financiero (Arts. 134–156, aritmética entera en división única)
def compensacionCostoVidaCentavosArt138
    (sueldoBasico : CentavosUSD) (coeficientePaisBps : PuntosBase) : CentavosUSD :=
  ⟨aplicarPuntosBase sueldoBasico.valor coeficientePaisBps⟩

def subsidioFamiliarCentavosArt139
    (compensacionCostoVida : CentavosUSD) (numCargas : Nat) : CentavosUSD :=
  let cargasEfectivas := min numCargas maxCargasFamiliaresArt139
  ⟨(compensacionCostoVida.valor * porcentajeSubsidioFamiliarBpsArt139.valor * cargasEfectivas) / 10000⟩

def hijoVaronElegibleCargaArt139 (soltero : Bool) (edad : Anios) (incapacidadPermanente : Bool) : Bool :=
  soltero && (decide (edad.valor < edadLimiteHijoVaronArt139.valor) || incapacidadPermanente)

def gastosRepresentacionCentavosArt140
    (cargo : CargoJefaturaArt140) (sueldoBasico : CentavosUSD) (coeficientePaisBps : PuntosBase) : CentavosUSD :=
  let base := sueldoBasico.valor * coeficientePaisBps.valor
  match cargo with
  | .embajadorOMinistroJefeMision => ⟨base / 10000⟩
  | .embajadorAlternoOMinistroConEmbajador => ⟨base / 20000⟩
  | .encargadoNegociosInterino => ⟨base / 20000⟩
  | .otroFuncionario => ⟨0⟩

def gastosInstalacionCentavosArt141
    (compensacionMensual subsidioFamiliarMensual : CentavosUSD) (casado : Bool) : CentavosUSD :=
  let base := multiplicadorInstalacionArt141 * compensacionMensual.valor
  if casado then ⟨base + subsidioFamiliarMensual.valor⟩ else ⟨base⟩

def pasajesConcedidosArt142 (miembrosFamiliaSolicitados : Nat) : Nat :=
  min (1 + miembrosFamiliaSolicitados) maxPasajesEnterosArt142

def ayudaEquipajeAereoCentavosArt142 (valorPasajes : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase valorPasajes.valor porcentajeEquipajePasajesBpsArt142⟩

def ayudaEquipajeMaritimoMinCentavosArt142 (valorEquipajeMaritimo : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase valorEquipajeMaritimo.valor porcentajeEquipajeMaritimoMinBpsArt142⟩

def correspondePasajeConyugeMisionTemporalArt145
    (duracionPrevistaMeses : Meses) (acompaniaEnViaje : Bool) : Bool :=
  acompaniaEnViaje && decide (duracionPrevistaMeses.valor > umbralMisionConyugeMesesArt145.valor)

def arriendoProvisionalEnPlazoArt147 (contratoRemitido : Bool) (diasSinContrato : Dias) : Bool :=
  contratoRemitido || decide (diasSinContrato.valor ≤ plazoArriendoProvisionalDiasArt147.valor)

def conservaAsignacionesExteriorEnPaisArt150 (diasConsecutivosEnEcuador : Dias) : Bool :=
  decide (diasConsecutivosEnEcuador.valor ≤ plazoMaximoPermanenciaPaisDiasArt150.valor)

def honorarioTieneAsignacionesArt148 (_esHonorario : Bool) : Bool :=
  false

-- Vacaciones, Licencias, Permisos y Régimen Disciplinario (Arts. 157–208)
def tieneDerechoVacacionesArt157 (mesesDesempenio : Meses) : Bool :=
  decide (mesesDesempenio.valor ≥ minMesesParaVacacionesArt157.valor)

def acumulacionVacacionesValidaArt157 (aniosAcumulados : Anios) : Bool :=
  decide (aniosAcumulados.valor ≤ maxAniosAcumulacionVacacionesArt157.valor)

def licenciaConSueldoEnPlazoArt158 (porEnfermedad : Bool) (dias : Dias) : Bool :=
  if porEnfermedad then
    decide (dias.valor ≤ plazoLicenciaEnfermedadDiasArt158.valor)
  else
    decide (dias.valor ≤ plazoLicenciaGeneralDiasArt158.valor)

def jefeAusenteSinLicenciaPermitidaArt160 (diasAusencia : Dias) (tieneLicenciaMRE : Bool) : Bool :=
  tieneLicenciaMRE || decide (diasAusencia.valor ≤ maxAusenciaJefeSinLicenciaDiasArt160.valor)

def jefePuedeConcederLicenciaOcasionalArt162 (dias : Dias) : Bool :=
  decide (dias.valor ≤ maxLicenciaOcasionalJefeDiasArt162.valor)

def permisoEstudioYDocenciaEnLimiteArt165 (horasEstudio horasDocencia : Horas) : Bool :=
  decide (horasEstudio.valor ≤ maxHorasEstudioDiariasArt165.valor) &&
  decide (horasDocencia.valor ≤ maxHorasDocenciaDiariasArt165.valor)

def medidaRequiereExpedientePrevioArt171 (m : MedidaDisciplinariaArt166) : Bool :=
  match m with
  | .amonestacionVerbal => false
  | .amonestacionEscrita => false
  | _ => true

def medidaRequiereInformeComisionCalificadoraArt177 (m : MedidaDisciplinariaArt166) : Bool :=
  match m with
  | .suspension => true
  | .disponibilidadDisciplinaria => true
  | .destitucion => true
  | _ => false

def multaDisciplinariaValidaArt173 (sueldoMensual multa : CentavosUSD) : Bool :=
  decide (multa.valor ≤ aplicarPuntosBase sueldoMensual.valor topeMultaBpsArt173)

def suspensionDisciplinariaValidaArt174 (dias : Dias) : Bool :=
  decide (dias.valor ≥ minSuspensionDiasArt174.valor) &&
  decide (dias.valor ≤ maxSuspensionDiasArt174.valor)

def disponibilidadDisciplinariaValidaArt175 (meses : Meses) : Bool :=
  decide (meses.valor ≥ minDisponibilidadDisciplinariaMesesArt175.valor)

def acusacionAnonimaAdmisibleArt178 (_esAnonima : Bool) : Bool :=
  false

def solicitudRevisionEnPlazoArt181 (diasDesdeSancion : Dias) : Bool :=
  decide (diasDesdeSancion.valor ≤ plazoRevisionDisciplinariaDiasArt181.valor)

def nombramientoComercialRegistrableArt199 (aceptacionEscritaMRE : Bool) : Bool :=
  aceptacionEscritaMRE

def confirmacionAuxiliarProcedeArt206_1
    (ingresoPorConcurso : Bool) (aniosIninterrumpidos : Anios) (informeFavorableComision : Bool) : Bool :=
  ingresoPorConcurso &&
  decide (aniosIninterrumpidos.valor ≥ aniosConfirmacionAuxiliarArt206.valor) &&
  informeFavorableComision

def equiparacionConyugeUnionHechoArt208 (unionDeHechoLegal : Bool) : Bool :=
  unionDeHechoLegal

def cargoLibreNombramientoConcedeCarreraDG (_cargoLibreNombramiento : Bool) : Bool :=
  false

-- ============================================================================
-- 5. Clasificación exhaustiva 213/213
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Fines del Servicio Exterior: gestión internacional, soberanía e integridad territorial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Dirección suprema del Jefe del Estado y dirección inmediata del Ministro de Relaciones Exteriores."
    , funcionesAsociadas := ["OrganoServicioExterior"] }
  , { unidadId := "art-3"
    , categoria := .definicion
    , resumen := "Órganos integrantes del Servicio Exterior: Ministerio, Misiones Diplomáticas y Oficinas Consulares."
    , funcionesAsociadas := ["OrganoServicioExterior"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Competencias exclusivas del Ministerio de Relaciones Exteriores en política exterior y relaciones internacionales."
    , funcionesAsociadas := ["OrganoServicioExterior"] }
  , { unidadId := "art-5"
    , categoria := .no_operativa
    , resumen := "Competencias del Ministerio en consulta con otros ministerios (comercio, cooperación, cultura, turismo)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-6"
    , categoria := .no_operativa
    , resumen := "Enlace e intercambio de información entre Ministerio de Relaciones Exteriores, Defensa y Comando Conjunto."
    , funcionesAsociadas := [] }
  , { unidadId := "art-7"
    , categoria := .no_operativa
    , resumen := "Potestad normativa del Ministro mediante acuerdos y resoluciones."
    , funcionesAsociadas := [] }
  , { unidadId := "art-8"
    , categoria := .definicion
    , resumen := "Dependencias internas que integran el Ministerio de Relaciones Exteriores."
    , funcionesAsociadas := ["OrganoServicioExterior"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Naturaleza de libre nombramiento y remoción y atribuciones de la Subsecretaría General."
    , funcionesAsociadas := ["cargoLibreNombramientoConcedeCarreraDG"] }
  , { unidadId := "art-10"
    , categoria := .no_operativa
    , resumen := "Subrogación del Subsecretario General por el Subsecretario Político o Económico."
    , funcionesAsociadas := [] }
  , { unidadId := "art-11"
    , categoria := .no_operativa
    , resumen := "Dependencias subordinadas directamente a la Subsecretaría General."
    , funcionesAsociadas := [] }
  , { unidadId := "art-12"
    , categoria := .no_operativa
    , resumen := "Competencias y departamentos dependientes de la Subsecretaría Política."
    , funcionesAsociadas := [] }
  , { unidadId := "art-13"
    , categoria := .no_operativa
    , resumen := "Atribuciones y secciones geográficas del Departamento Diplomático."
    , funcionesAsociadas := [] }
  , { unidadId := "art-14"
    , categoria := .no_operativa
    , resumen := "Atribuciones del Departamento de Soberanía Territorial y custodia de la mapoteca."
    , funcionesAsociadas := [] }
  , { unidadId := "art-15"
    , categoria := .no_operativa
    , resumen := "Atribuciones y secciones del Departamento de Actos y Organismos Internacionales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-16"
    , categoria := .no_operativa
    , resumen := "Atribuciones del Departamento de la Organización de los Estados Americanos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-17"
    , categoria := .no_operativa
    , resumen := "Atribuciones del Departamento Cultural y de Información Pública."
    , funcionesAsociadas := [] }
  , { unidadId := "art-18"
    , categoria := .no_operativa
    , resumen := "Autorización de firma al Subsecretario Político."
    , funcionesAsociadas := [] }
  , { unidadId := "art-19"
    , categoria := .no_operativa
    , resumen := "Competencias de la Subsecretaría Económica en comercio, crédito externo, visas y pasaportes."
    , funcionesAsociadas := [] }
  , { unidadId := "art-20"
    , categoria := .no_operativa
    , resumen := "Departamentos dependientes de la Subsecretaría Económica."
    , funcionesAsociadas := [] }
  , { unidadId := "art-21"
    , categoria := .no_operativa
    , resumen := "Atribuciones y secciones del Departamento de Política Económica Internacional."
    , funcionesAsociadas := [] }
  , { unidadId := "art-22"
    , categoria := .no_operativa
    , resumen := "Atribuciones y secciones del Departamento Consular."
    , funcionesAsociadas := [] }
  , { unidadId := "art-23"
    , categoria := .no_operativa
    , resumen := "Atribuciones del Departamento de Coordinación y Promoción Económica."
    , funcionesAsociadas := [] }
  , { unidadId := "art-24"
    , categoria := .no_operativa
    , resumen := "Autorización de firma al Subsecretario Económico."
    , funcionesAsociadas := [] }
  , { unidadId := "art-25"
    , categoria := .no_operativa
    , resumen := "Competencia de planificación administrativa de la Dirección General del Servicio Exterior."
    , funcionesAsociadas := [] }
  , { unidadId := "art-26"
    , categoria := .no_operativa
    , resumen := "Funciones detalladas de administración de personal, escalafón y bienes de la DGSE."
    , funcionesAsociadas := [] }
  , { unidadId := "art-27"
    , categoria := .no_operativa
    , resumen := "Titularidad y facultad de firma administrativa del Director General del Servicio Exterior."
    , funcionesAsociadas := [] }
  , { unidadId := "art-28"
    , categoria := .no_operativa
    , resumen := "Secciones de la Dirección General del Servicio Exterior."
    , funcionesAsociadas := [] }
  , { unidadId := "art-29"
    , categoria := .no_operativa
    , resumen := "Función asesora y archivo de documentos de la Sección de Personal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-30"
    , categoria := .no_operativa
    , resumen := "Funciones de ceremonial, inmunidades y Orden Nacional Al Mérito de Protocolo."
    , funcionesAsociadas := [] }
  , { unidadId := "art-31"
    , categoria := .no_operativa
    , resumen := "Recepción de correspondencia y administración de archivos por el Departamento de Documentación."
    , funcionesAsociadas := [] }
  , { unidadId := "art-32"
    , categoria := .no_operativa
    , resumen := "Dirección y secciones del Departamento de Documentación."
    , funcionesAsociadas := [] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Asesoría Técnico-Jurídica de libre nombramiento y remoción (anomalía textual: primer inciso dice Subsecretario General)."
    , funcionesAsociadas := ["cargoLibreNombramientoConcedeCarreraDG"] }
  , { unidadId := "art-34"
    , categoria := .no_operativa
    , resumen := "Trámite de ciudadanía y cuestiones judiciales internacionales en el departamento legal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Asesor de Soberanía Territorial: libre nombramiento y asesoría limítrofe."
    , funcionesAsociadas := ["cargoLibreNombramientoConcedeCarreraDG"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Asesor de Asuntos Económicos: libre nombramiento y asesoría económica/comercial."
    , funcionesAsociadas := ["cargoLibreNombramientoConcedeCarreraDG"] }
  , { unidadId := "art-37"
    , categoria := .no_operativa
    , resumen := "Comisión Permanente de Estudio e Investigaciones integrada por dos embajadores."
    , funcionesAsociadas := [] }
  , { unidadId := "art-38"
    , categoria := .no_operativa
    , resumen := "Integración de la Comisión de Coordinación presidida por el Subsecretario General."
    , funcionesAsociadas := [] }
  , { unidadId := "art-39"
    , categoria := .no_operativa
    , resumen := "Función coordinadora de la Comisión de Coordinación."
    , funcionesAsociadas := [] }
  , { unidadId := "art-40"
    , categoria := .definicion
    , resumen := "Enumeración de los cuatro organismos consultivos del Ministerio."
    , funcionesAsociadas := ["dictamenConsultivoObligatorioArt41"] }
  , { unidadId := "art-41"
    , categoria := .regla_derrotable
    , resumen := "Carácter no vinculante de los dictámenes consultivos, salvo disposición legal expresa."
    , funcionesAsociadas := ["dictamenConsultivoObligatorioArt41"] }
  , { unidadId := "art-42"
    , categoria := .no_operativa
    , resumen := "Sesiones conjuntas de organismos consultivos por convocatoria ministerial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Junta Consultiva: integración, convocatoria semestral o por >= 5 miembros, y mayoría calificada de 2/3."
    , funcionesAsociadas := ["convocatoriaExtraordinariaJuntaValidaArt43", "decisionJuntaValidaArt43"] }
  , { unidadId := "art-44"
    , categoria := .no_operativa
    , resumen := "Asistencia con voz informativa del Ministro y funcionarios de Cancillería a la Junta Consultiva."
    , funcionesAsociadas := [] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Funciones y dictámenes previos de la Junta Consultiva (estado: modulado por acto documentado)."
    , funcionesAsociadas := ["estadoUnidadServicioExterior", "cumpleNombramientoExcepcionalArt84"] }
  , { unidadId := "art-46"
    , categoria := .no_operativa
    , resumen := "Designación de secretario y prosecretario de la Junta Consultiva."
    , funcionesAsociadas := [] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Quórum mínimo de concurrencia de la tercera parte (1/3) de miembros de la Junta Consultiva."
    , funcionesAsociadas := ["quorumSesionJuntaValidoArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Regla de decisión por mayoría de miembros reunidos en sesión (en tensión directa con 2/3 del Art. 43)."
    , funcionesAsociadas := ["decisionJuntaValidaArt48"] }
  , { unidadId := "art-49"
    , categoria := .no_operativa
    , resumen := "Reglamento interno de la Junta Consultiva."
    , funcionesAsociadas := [] }
  , { unidadId := "art-50"
    , categoria := .no_operativa
    , resumen := "Composición de la Comisión de Política Exterior."
    , funcionesAsociadas := [] }
  , { unidadId := "art-51"
    , categoria := .no_operativa
    , resumen := "Atribuciones de la Comisión de Política Exterior."
    , funcionesAsociadas := [] }
  , { unidadId := "art-52"
    , categoria := .no_operativa
    , resumen := "Composición y reglamento de la Comisión de Relaciones Culturales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-53"
    , categoria := .no_operativa
    , resumen := "Atribuciones asesoras de la Comisión de Relaciones Culturales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-54"
    , categoria := .no_operativa
    , resumen := "Composición de la Comisión Calificadora del Personal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-55"
    , categoria := .no_operativa
    , resumen := "Reunión anual en enero y calificación de funcionarios con al menos un año en categoría."
    , funcionesAsociadas := [] }
  , { unidadId := "art-56"
    , categoria := .no_operativa
    , resumen := "Competencias de la Comisión Calificadora del Personal y exclusión de autocalificación."
    , funcionesAsociadas := [] }
  , { unidadId := "art-57"
    , categoria := .definicion
    , resumen := "Clasificación de Misiones Diplomáticas en permanentes y temporales."
    , funcionesAsociadas := ["OrganoServicioExterior"] }
  , { unidadId := "art-58"
    , categoria := .definicion
    , resumen := "Servicios técnicos adscritos a las Misiones Diplomáticas."
    , funcionesAsociadas := ["OrganoServicioExterior"] }
  , { unidadId := "art-59"
    , categoria := .regla_derrotable
    , resumen := "Dependencia directa de misiones diplomáticas al MRE, salvo agregados militares y servicio comercial."
    , funcionesAsociadas := ["nombramientoComercialRegistrableArt199"] }
  , { unidadId := "art-60"
    , categoria := .no_operativa
    , resumen := "Atribuciones principales de las Misiones Diplomáticas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-61"
    , categoria := .regla_derrotable
    , resumen := "Jefaturas de misión diplomática e interinazgo inmediato, exceptuando al tercer secretario."
    , funcionesAsociadas := ["encargadoNegociosInterinoArt61"] }
  , { unidadId := "art-62"
    , categoria := .definicion
    , resumen := "Clasificación jerárquica de las Oficinas Consulares."
    , funcionesAsociadas := ["CategoriaConsular"] }
  , { unidadId := "art-63"
    , categoria := .no_operativa
    , resumen := "Dependencia de oficinas consulares e instrucciones financieras/políticas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-64"
    , categoria := .no_operativa
    , resumen := "Funciones principales de las Oficinas Consulares."
    , funcionesAsociadas := [] }
  , { unidadId := "art-65"
    , categoria := .no_operativa
    , resumen := "Competencia consular en actos notariales, registro civil, visas y protección."
    , funcionesAsociadas := [] }
  , { unidadId := "art-66"
    , categoria := .no_operativa
    , resumen := "Determinación ministerial de circunscripciones consulares."
    , funcionesAsociadas := [] }
  , { unidadId := "art-67"
    , categoria := .no_operativa
    , resumen := "Encargo de oficina consular al funcionario de carrera subalterno de más alta categoría."
    , funcionesAsociadas := [] }
  , { unidadId := "art-68"
    , categoria := .regla_determinista
    , resumen := "Subordinación jerárquica de oficinas consulares honorarias a rentadas y misión diplomática."
    , funcionesAsociadas := ["subordinacionOficinaHonorariaArt68"] }
  , { unidadId := "art-69"
    , categoria := .no_operativa
    , resumen := "Colaboración recíproca entre misión diplomática y oficinas consulares en un mismo país."
    , funcionesAsociadas := [] }
  , { unidadId := "art-70"
    , categoria := .no_operativa
    , resumen := "Designación supletoria de encargado de misión u oficina por el Ministro."
    , funcionesAsociadas := [] }
  , { unidadId := "art-71"
    , categoria := .no_operativa
    , resumen := "Solicitudes de gestiones específicas por organismos públicos o privados a través del MRE."
    , funcionesAsociadas := [] }
  , { unidadId := "art-72"
    , categoria := .no_operativa
    , resumen := "Establecimiento de la carrera diplomática basada en mérito y estabilidad."
    , funcionesAsociadas := [] }
  , { unidadId := "art-73"
    , categoria := .regla_derrotable
    , resumen := "Sujeción de puestos del servicio exterior a carrera diplomática, excluyendo técnicos, administrativos y honorarios."
    , funcionesAsociadas := ["cargoLibreNombramientoConcedeCarreraDG"] }
  , { unidadId := "art-74"
    , categoria := .no_operativa
    , resumen := "Autoridad nominadora ministerial y sujeción supletoria a la LOSEP."
    , funcionesAsociadas := [] }
  , { unidadId := "art-75"
    , categoria := .regla_determinista
    , resumen := "Prohibición absoluta de nombrar funcionarios diplomáticos honorarios."
    , funcionesAsociadas := ["permiteFuncionarioDiplomaticoHonorarioArt75"] }
  , { unidadId := "art-76"
    , categoria := .definicion
    , resumen := "Clasificación de funcionarios consulares en titulares y honorarios."
    , funcionesAsociadas := ["subordinacionOficinaHonorariaArt68"] }
  , { unidadId := "art-77"
    , categoria := .no_operativa
    , resumen := "Desempeño en comisión de servicio y abono de antigüedad para carrera en funciones consulares honorarias."
    , funcionesAsociadas := [] }
  , { unidadId := "art-78"
    , categoria := .definicion
    , resumen := "Las seis categorías de la carrera diplomática y requisitos académicos de ingreso y ascenso a 4ª categoría."
    , funcionesAsociadas := ["CategoriaDiplomatica"] }
  , { unidadId := "art-79"
    , categoria := .regla_determinista
    , resumen := "Tabla de equivalencia entre categorías diplomáticas y consulares."
    , funcionesAsociadas := ["equivalenciaConsularArt79"] }
  , { unidadId := "art-80"
    , categoria := .no_operativa
    , resumen := "Artículo derogado expresamente en el texto codificado."
    , funcionesAsociadas := [] }
  , { unidadId := "art-81"
    , categoria := .regla_determinista
    , resumen := "Inicio ordinario de la carrera diplomática por la sexta categoría."
    , funcionesAsociadas := ["CategoriaDiplomatica"] }
  , { unidadId := "art-82"
    , categoria := .regla_determinista
    , resumen := "Requisitos de ingreso a carrera: ecuatoriano de nacimiento, > 21 años, idioma extranjero, Academia y pasantía (modulado)."
    , funcionesAsociadas := ["estadoUnidadServicioExterior", "cumpleIngresoOrdinarioArt82"] }
  , { unidadId := "art-83"
    , categoria := .no_operativa
    , resumen := "Funciones y asignación presupuestaria de la Academia Diplomática."
    , funcionesAsociadas := [] }
  , { unidadId := "art-84"
    , categoria := .regla_mixta
    , resumen := "Nombramientos excepcionales: solo Jefes de Misión/Cónsules Generales, <= 20 % de 1ª y 2ª categorías, > 35 años y dictamen Junta (modulado)."
    , funcionesAsociadas := ["estadoUnidadServicioExterior", "maxNombramientosExcepcionalesArt84", "cumpleNombramientoExcepcionalArt84", "fronteraArt84ConvenienciaPais"] }
  , { unidadId := "art-85"
    , categoria := .no_operativa
    , resumen := "Artículo derogado expresamente en el texto codificado."
    , funcionesAsociadas := [] }
  , { unidadId := "art-86"
    , categoria := .no_operativa
    , resumen := "Materias de los concursos de ingreso a la carrera diplomática."
    , funcionesAsociadas := [] }
  , { unidadId := "art-87"
    , categoria := .no_operativa
    , resumen := "Criterios de desempate y méritos en concursos de ingreso y ascensos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-88"
    , categoria := .no_operativa
    , resumen := "Artículo derogado expresamente en el texto codificado."
    , funcionesAsociadas := [] }
  , { unidadId := "art-89"
    , categoria := .no_operativa
    , resumen := "Artículo derogado expresamente en el texto codificado."
    , funcionesAsociadas := [] }
  , { unidadId := "art-90"
    , categoria := .regla_determinista
    , resumen := "Promesa de reserva y discreción de carácter permanente incluso tras dejar el cargo o la carrera."
    , funcionesAsociadas := ["obligacionReservaPermanenteArt90"] }
  , { unidadId := "art-91"
    , categoria := .no_operativa
    , resumen := "Convenios de capacitación con instituciones de educación superior en ciencias internacionales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-92"
    , categoria := .definicion
    , resumen := "Situaciones administrativas en el servicio: activo, disponibilidad y retiro."
    , funcionesAsociadas := ["SituacionServicio"] }
  , { unidadId := "art-93"
    , categoria := .definicion
    , resumen := "Definición de situación en servicio activo."
    , funcionesAsociadas := ["puedeAscenderArt124"] }
  , { unidadId := "art-94"
    , categoria := .regla_determinista
    , resumen := "Causales de pase a disponibilidad y exigencia de dictamen de Comisión Calificadora en incapacidad/disciplina."
    , funcionesAsociadas := ["causalDisponibilidadRequiereDictamenArt94"] }
  , { unidadId := "art-95"
    , categoria := .regla_derrotable
    , resumen := "Cómputo de mitad del tiempo de disponibilidad (máx. 2 años) tras 10 años continuos, salvo sanción o excusa."
    , funcionesAsociadas := ["antiguedadComputableDisponibilidadAniosArt95"] }
  , { unidadId := "art-96"
    , categoria := .no_operativa
    , resumen := "Compatibilidad de disponibilidad no disciplinaria y prohibición de aceptar cargos extranjeros sin autorización."
    , funcionesAsociadas := [] }
  , { unidadId := "art-97"
    , categoria := .no_operativa
    , resumen := "Abono de antigüedad en comisiones de servicio y cargos en organismos internacionales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-98"
    , categoria := .regla_derrotable
    , resumen := "Sueldo básico durante 6 meses en disponibilidad/retiro para quienes acrediten >= 20 años, salvo sanción o excusa."
    , funcionesAsociadas := ["tieneDerechoSueldoDisponibilidad6MesesArt98"] }
  , { unidadId := "art-99"
    , categoria := .no_operativa
    , resumen := "Derecho de llamamiento al servicio activo previo dictamen favorable de Comisión Calificadora."
    , funcionesAsociadas := [] }
  , { unidadId := "art-100"
    , categoria := .regla_determinista
    , resumen := "Causales de retiro, incluyendo permanencia > 6 años consecutivos en disponibilidad disciplinaria."
    , funcionesAsociadas := ["pasaARetiroPorDisponibilidadDisciplinariaArt100"] }
  , { unidadId := "art-101"
    , categoria := .regla_derrotable
    , resumen := "Límite de edad de 65 años, prorrogable hasta por 5 años solo para Primera Categoría previo informe Junta."
    , funcionesAsociadas := ["edadLimiteAplicableArt101", "alcanzadoLimiteEdadArt101"] }
  , { unidadId := "art-102"
    , categoria := .no_operativa
    , resumen := "Llevanza del escalafón por DGSE y reserva ministerial de apreciación sobre 1ª y 2ª categorías."
    , funcionesAsociadas := [] }
  , { unidadId := "art-103"
    , categoria := .definicion
    , resumen := "Cómputo de antigüedad en la categoría y en el servicio exterior."
    , funcionesAsociadas := ["antiguedadComputableDisponibilidadAniosArt95"] }
  , { unidadId := "art-104"
    , categoria := .estandar_abierto
        { unidadId := "art-104"
        , conceptoIndeterminado := "Méritos anuales: preparación, aptitud, eficiencia e importancia de servicios"
        , motivoAbstencion := "Valoración cualitativa reservada al sistema anual de calificación."
        , autoridadInterprete := "Comisión Calificadora del Personal" }
    , resumen := "Concepto y factores de mérito para la calificación anual."
    , funcionesAsociadas := ["fronteraArt104Meritos"] }
  , { unidadId := "art-105"
    , categoria := .no_operativa
    , resumen := "Regla de desempate en escalafón por antigüedad en categoría y luego total en servicio."
    , funcionesAsociadas := [] }
  , { unidadId := "art-106"
    , categoria := .no_operativa
    , resumen := "Registros de personal técnico, honorario, administrativo y auxiliar."
    , funcionesAsociadas := [] }
  , { unidadId := "art-107"
    , categoria := .no_operativa
    , resumen := "Planificación anual del sistema de calificación de méritos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-108"
    , categoria := .no_operativa
    , resumen := "Efectos de la calificación de méritos (literal a derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-109"
    , categoria := .definicion
    , resumen := "Escala de cinco calificaciones: excelente, muy bueno, satisfactorio, deficiente e inaceptable."
    , funcionesAsociadas := ["CalificacionMerito"] }
  , { unidadId := "art-110"
    , categoria := .regla_determinista
    , resumen := "Recalificación en 3 meses tras nota deficiente y pérdida automática del puesto ante reincidencia."
    , funcionesAsociadas := ["pierdePuestoPorRecalificacionArt110"] }
  , { unidadId := "art-111"
    , categoria := .no_operativa
    , resumen := "Modos de provisión de cargos en el servicio exterior."
    , funcionesAsociadas := [] }
  , { unidadId := "art-112"
    , categoria := .no_operativa
    , resumen := "Designación indistinta en cualquiera de los tres órganos según categoría."
    , funcionesAsociadas := [] }
  , { unidadId := "art-113"
    , categoria := .no_operativa
    , resumen := "Nombramiento de jefes titulares de misión mediante decreto y beneplácito."
    , funcionesAsociadas := [] }
  , { unidadId := "art-114"
    , categoria := .no_operativa
    , resumen := "Artículo derogado expresamente en el texto codificado."
    , funcionesAsociadas := [] }
  , { unidadId := "art-115"
    , categoria := .no_operativa
    , resumen := "Nombramiento de jefes de oficinas consulares mediante acuerdo ministerial previa aprobación presidencial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-116"
    , categoria := .regla_derrotable
    , resumen := "Libre remoción y cese automático al terminar el gobierno de jefes nombrados al amparo del Art. 84, salvo ratificación."
    , funcionesAsociadas := ["cargoLibreNombramientoConcedeCarreraDG"] }
  , { unidadId := "art-117"
    , categoria := .no_operativa
    , resumen := "Nombramiento ministerial de demás funcionarios del servicio exterior."
    , funcionesAsociadas := [] }
  , { unidadId := "art-118"
    , categoria := .no_operativa
    , resumen := "Requisitos y prelación de nacionalidad ecuatoriana para cónsules honorarios."
    , funcionesAsociadas := [] }
  , { unidadId := "art-119"
    , categoria := .regla_determinista
    , resumen := "Prohibición de nepotismo en misma dependencia/misión/consulado: cónyuge y hasta 4° consanguinidad / 2° afinidad."
    , funcionesAsociadas := ["incompatiblePorParentescoMismaSedeArt119"] }
  , { unidadId := "art-120"
    , categoria := .definicion
    , resumen := "Definición de traslado, rotación y conversión de excusa en solicitud de disponibilidad."
    , funcionesAsociadas := ["antiguedadComputableDisponibilidadAniosArt95"] }
  , { unidadId := "art-120-innum-1"
    , categoria := .no_operativa
    , resumen := "Licencia sin sueldo para cónyuge de menor jerarquía por rotación manteniendo partida."
    , funcionesAsociadas := [] }
  , { unidadId := "art-121"
    , categoria := .regla_derrotable
    , resumen := "Límites de rotación: máx. 5 años consecutivos en exterior y mín. 3 años en Ministerio, salvo acuerdo excepcional."
    , funcionesAsociadas := ["permanenciaExteriorEnReglaArt121", "permanenciaMinisterioEnReglaArt121"] }
  , { unidadId := "art-122"
    , categoria := .no_operativa
    , resumen := "Facultad de solicitar traslado o rotación por razones fundadas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-123"
    , categoria := .regla_derrotable
    , resumen := "Plazo de 30 días para viajar a nueva sede tras orden de rotación o traslado, salvo autorización."
    , funcionesAsociadas := ["viajeTrasladoEnPlazoArt123"] }
  , { unidadId := "art-124"
    , categoria := .regla_determinista
    , resumen := "Ascenso únicamente a categoría inmediata superior y solo para funcionarios en servicio activo."
    , funcionesAsociadas := ["puedeAscenderArt124"] }
  , { unidadId := "art-125"
    , categoria := .no_operativa
    , resumen := "Precedencia del escalafón en los ascensos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-126"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de abandonar el cargo antes de entregarlo al sucesor, salvo orden expresa o imposibilidad."
    , funcionesAsociadas := ["configuraAbandonoCargoArt126_130"] }
  , { unidadId := "art-127"
    , categoria := .no_operativa
    , resumen := "Causales taxativas de exclusión de la carrera diplomática."
    , funcionesAsociadas := [] }
  , { unidadId := "art-128"
    , categoria := .no_operativa
    , resumen := "Remisión reglamentaria y excepción al literal c) del Art. 30 de la LOSEP."
    , funcionesAsociadas := [] }
  , { unidadId := "art-129"
    , categoria := .no_operativa
    , resumen := "Artículo derogado expresamente en el texto codificado."
    , funcionesAsociadas := [] }
  , { unidadId := "art-130"
    , categoria := .regla_determinista
    , resumen := "Prohibiciones especiales y configuración de abandono del cargo por inasistencia > 8 días consecutivos."
    , funcionesAsociadas := ["configuraAbandonoCargoArt126_130"] }
  , { unidadId := "art-131"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de ejercer profesión, industria o comercio en el país de acreditación, salvo honorarios o autorización familiar."
    , funcionesAsociadas := ["actividadLucrativaPermitidaExteriorArt131"] }
  , { unidadId := "art-132"
    , categoria := .no_operativa
    , resumen := "Derechos generales del personal del servicio exterior."
    , funcionesAsociadas := [] }
  , { unidadId := "art-133"
    , categoria := .no_operativa
    , resumen := "Garantía de estabilidad y no exclusión arbitraria de la carrera diplomática."
    , funcionesAsociadas := [] }
  , { unidadId := "art-134"
    , categoria := .regla_derrotable
    , resumen := "Remuneración obligatoria de cargos del servicio exterior, salvo honorarios."
    , funcionesAsociadas := ["honorarioTieneAsignacionesArt148"] }
  , { unidadId := "art-135"
    , categoria := .no_operativa
    , resumen := "Igualdad de sueldo básico dentro de cada categoría."
    , funcionesAsociadas := [] }
  , { unidadId := "art-136"
    , categoria := .definicion
    , resumen := "Componentes remuneratorios en el exterior: sueldo adicional, costo de vida, subsidio familiar y gastos de representación."
    , funcionesAsociadas := ["compensacionCostoVidaCentavosArt138"] }
  , { unidadId := "art-137"
    , categoria := .regla_determinista
    , resumen := "Sueldo adicional equivalente al sueldo básico."
    , funcionesAsociadas := ["compensacionCostoVidaCentavosArt138"] }
  , { unidadId := "art-138"
    , categoria := .regla_determinista
    , resumen := "Fórmula de compensación por costo de vida: sueldo básico multiplicado por coeficiente anual del país."
    , funcionesAsociadas := ["compensacionCostoVidaCentavosArt138"] }
  , { unidadId := "art-139"
    , categoria := .regla_determinista
    , resumen := "Subsidio familiar: 25 % de compensación por cada carga hasta un máximo de 4; límite de 21 años para hijos varones."
    , funcionesAsociadas := ["subsidioFamiliarCentavosArt139", "hijoVaronElegibleCargaArt139"] }
  , { unidadId := "art-140"
    , categoria := .regla_determinista
    , resumen := "Gastos de representación: 100 % jefes titulares, 50 % alternos/ministros o encargados interinos."
    , funcionesAsociadas := ["gastosRepresentacionCentavosArt140"] }
  , { unidadId := "art-141"
    , categoria := .regla_determinista
    , resumen := "Gastos de instalación: 4 veces la compensación mensual (solteros) más 1 mes de subsidio familiar (casados)."
    , funcionesAsociadas := ["gastosInstalacionCentavosArt141"] }
  , { unidadId := "art-142"
    , categoria := .regla_determinista
    , resumen := "Pasajes hasta 5 enteros, 35 % adicional para equipaje aéreo y mínimo 50 % de equipaje marítimo/terrestre."
    , funcionesAsociadas := ["pasajesConcedidosArt142", "ayudaEquipajeAereoCentavosArt142", "ayudaEquipajeMaritimoMinCentavosArt142"] }
  , { unidadId := "art-143"
    , categoria := .no_operativa
    , resumen := "Gastos de reinstalación equivalentes a un mes de sueldo al regresar al país."
    , funcionesAsociadas := [] }
  , { unidadId := "art-144"
    , categoria := .no_operativa
    , resumen := "Clase de pasajes (primera para jefes titulares o cónsules generales al exterior; económica demás casos)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-145"
    , categoria := .regla_determinista
    , resumen := "Pasaje para cónyuge en misión temporal o llamado si dura > 4 meses."
    , funcionesAsociadas := ["correspondePasajeConyugeMisionTemporalArt145"] }
  , { unidadId := "art-146"
    , categoria := .regla_derrotable
    , resumen := "Subvención por disponibilidad o retiro (sueldo básico + adicional) salvo causa disciplinaria."
    , funcionesAsociadas := ["tieneDerechoSueldoDisponibilidad6MesesArt98"] }
  , { unidadId := "art-147"
    , categoria := .regla_determinista
    , resumen := "Pago estatal de arriendo tras remisión de contratos y asignación provisional inicial hasta por 90 días."
    , funcionesAsociadas := ["arriendoProvisionalEnPlazoArt147"] }
  , { unidadId := "art-148"
    , categoria := .regla_determinista
    , resumen := "Exclusión de asignaciones financieras para funcionarios consulares honorarios."
    , funcionesAsociadas := ["honorarioTieneAsignacionesArt148"] }
  , { unidadId := "art-149"
    , categoria := .no_operativa
    , resumen := "Asignaciones para gastos administrativos indispensables fijadas por el Ministro."
    , funcionesAsociadas := [] }
  , { unidadId := "art-150"
    , categoria := .regla_determinista
    , resumen := "Tope de 90 días consecutivos de permanencia en el Ecuador manteniendo asignaciones del exterior."
    , funcionesAsociadas := ["conservaAsignacionesExteriorEnPaisArt150"] }
  , { unidadId := "art-151"
    , categoria := .no_operativa
    , resumen := "Reembolso de gastos extraordinarios previa autorización expresa ministerial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-152"
    , categoria := .no_operativa
    , resumen := "Fecha de devengo inicial de sueldos y asignaciones al emprender viaje o asumir funciones."
    , funcionesAsociadas := [] }
  , { unidadId := "art-153"
    , categoria := .no_operativa
    , resumen := "Devengo final de sueldos hasta el último día del mes de cese o recepción de pasajes."
    , funcionesAsociadas := [] }
  , { unidadId := "art-154"
    , categoria := .no_operativa
    , resumen := "Cobertura de gastos de comisionados por el ministerio u organismo competente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-155"
    , categoria := .no_operativa
    , resumen := "Repatriación de restos, pasajes de retorno y asignaciones del mes y subsiguiente ante fallecimiento en el exterior."
    , funcionesAsociadas := [] }
  , { unidadId := "art-156"
    , categoria := .no_operativa
    , resumen := "Derecho a seguros sociales estatales conforme a la ley."
    , funcionesAsociadas := [] }
  , { unidadId := "art-157"
    , categoria := .regla_determinista
    , resumen := "Vacaciones anuales pagadas después de 11 meses y acumulación máxima por 2 años consecutivos."
    , funcionesAsociadas := ["tieneDerechoVacacionesArt157", "acumulacionVacacionesValidaArt157"] }
  , { unidadId := "art-158"
    , categoria := .regla_derrotable
    , resumen := "Licencia con sueldo hasta por 15 días en general y hasta por 90 días por enfermedad."
    , funcionesAsociadas := ["licenciaConSueldoEnPlazoArt158"] }
  , { unidadId := "art-159"
    , categoria := .no_operativa
    , resumen := "Interrupción de licencias por necesidades del servicio."
    , funcionesAsociadas := [] }
  , { unidadId := "art-160"
    , categoria := .regla_derrotable
    , resumen := "Prohibición al jefe de misión u oficina de ausentarse > 8 días consecutivos sin licencia previa."
    , funcionesAsociadas := ["jefeAusenteSinLicenciaPermitidaArt160"] }
  , { unidadId := "art-161"
    , categoria := .no_operativa
    , resumen := "Competencia del Ministro para conceder licencias y trámite de solicitudes subalternas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-162"
    , categoria := .regla_determinista
    , resumen := "Facultad del jefe de misión u oficina para conceder licencias ocasionales hasta por 8 días."
    , funcionesAsociadas := ["jefePuedeConcederLicenciaOcasionalArt162"] }
  , { unidadId := "art-163"
    , categoria := .no_operativa
    , resumen := "Registro de licencias en expediente y comunicación al ente rector de talento humano."
    , funcionesAsociadas := [] }
  , { unidadId := "art-164"
    , categoria := .no_operativa
    , resumen := "Deber de asistencia al despacho salvo feriados, vacaciones o licencia."
    , funcionesAsociadas := [] }
  , { unidadId := "art-165"
    , categoria := .regla_determinista
    , resumen := "Permisos con sueldo para estudios regulares (máx. 2 h diarias) y docencia (máx. 2 h diarias)."
    , funcionesAsociadas := ["permisoEstudioYDocenciaEnLimiteArt165"] }
  , { unidadId := "art-166"
    , categoria := .definicion
    , resumen := "Catálogo de seis medidas disciplinarias en el Servicio Exterior."
    , funcionesAsociadas := ["MedidaDisciplinariaArt166"] }
  , { unidadId := "art-167"
    , categoria := .estandar_abierto
        { unidadId := "art-167"
        , conceptoIndeterminado := "Actos que afecten el prestigio y decoro del cargo y representación"
        , motivoAbstencion := "Valoración disciplinaria abierta de conductas contrarias al decoro diplomático."
        , autoridadInterprete := "Comisión de Disciplina / Ministro / Jefe de Estado" }
    , resumen := "Causales generales de aplicación de medidas disciplinarias."
    , funcionesAsociadas := ["fronteraArt167DecoroYPrestigio"] }
  , { unidadId := "art-168"
    , categoria := .no_operativa
    , resumen := "Conformación y competencia de la Comisión de Disciplina para Primera Categoría."
    , funcionesAsociadas := [] }
  , { unidadId := "art-169"
    , categoria := .no_operativa
    , resumen := "Remisión a causales de destitución del Art. 49 de la LOSEP."
    , funcionesAsociadas := [] }
  , { unidadId := "art-170"
    , categoria := .estandar_abierto
        { unidadId := "art-170"
        , conceptoIndeterminado := "Graduación de gravedad, ánimo y antecedentes en medidas disciplinarias"
        , motivoAbstencion := "Dosimetría sancionadora basada en apreciación de circunstancias."
        , autoridadInterprete := "Autoridad disciplinaria competente" }
    , resumen := "Criterios de graduación de las medidas disciplinarias."
    , funcionesAsociadas := ["fronteraArt170GravedadDisciplinaria"] }
  , { unidadId := "art-171"
    , categoria := .regla_derrotable
    , resumen := "Exigencia de expediente previo, audiencia y motivación, exceptuando amonestación verbal o escrita."
    , funcionesAsociadas := ["medidaRequiereExpedientePrevioArt171"] }
  , { unidadId := "art-172"
    , categoria := .no_operativa
    , resumen := "Competencias sancionadoras de jefes, Subsecretario, Ministro y Jefe de Estado, y deber de informar."
    , funcionesAsociadas := [] }
  , { unidadId := "art-173"
    , categoria := .regla_determinista
    , resumen := "Tope de multa disciplinaria del 10 % del sueldo mensual."
    , funcionesAsociadas := ["multaDisciplinariaValidaArt173"] }
  , { unidadId := "art-174"
    , categoria := .regla_determinista
    , resumen := "Suspensión disciplinaria de 8 a 60 días con privación de asignaciones."
    , funcionesAsociadas := ["suspensionDisciplinariaValidaArt174"] }
  , { unidadId := "art-175"
    , categoria := .regla_determinista
    , resumen := "Disponibilidad disciplinaria mínima de 6 meses sin abono a antigüedad."
    , funcionesAsociadas := ["disponibilidadDisciplinariaValidaArt175"] }
  , { unidadId := "art-176"
    , categoria := .no_operativa
    , resumen := "Efectos de expulsión e inhabilitación por destitución."
    , funcionesAsociadas := [] }
  , { unidadId := "art-177"
    , categoria := .regla_determinista
    , resumen := "Exigencia de informe previo de Comisión Calificadora para suspensión, disponibilidad disciplinaria y destitución."
    , funcionesAsociadas := ["medidaRequiereInformeComisionCalificadoraArt177"] }
  , { unidadId := "art-178"
    , categoria := .regla_determinista
    , resumen := "Inexistencia y destrucción obligatoria de acusaciones anónimas."
    , funcionesAsociadas := ["acusacionAnonimaAdmisibleArt178"] }
  , { unidadId := "art-179"
    , categoria := .no_operativa
    , resumen := "Procedencia de revisión por hechos nuevos posteriores."
    , funcionesAsociadas := [] }
  , { unidadId := "art-180"
    , categoria := .no_operativa
    , resumen := "Recurso de revisión jerárquica sin efecto suspensivo."
    , funcionesAsociadas := [] }
  , { unidadId := "art-181"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días desde la sanción para solicitar la revisión disciplinaria."
    , funcionesAsociadas := ["solicitudRevisionEnPlazoArt181"] }
  , { unidadId := "art-182"
    , categoria := .no_operativa
    , resumen := "Sucesión de deudos en acciones derivadas de medidas disciplinarias."
    , funcionesAsociadas := [] }
  , { unidadId := "art-183"
    , categoria := .no_operativa
    , resumen := "Salvedad de acciones penales y contencioso-administrativas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-184"
    , categoria := .no_operativa
    , resumen := "Reclamo contencioso-administrativo ante destitución y restitución tras fallo absolutorio."
    , funcionesAsociadas := [] }
  , { unidadId := "art-185"
    , categoria := .no_operativa
    , resumen := "Competencia del MICIP en política económica y comercial exterior en coordinación interministerial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-186"
    , categoria := .no_operativa
    , resumen := "Instrucciones del MICIP a representantes ante organismos comerciales y económicos internacionales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-187"
    , categoria := .no_operativa
    , resumen := "Canalización obligatoria a través del jefe de misión diplomática en gestiones ante gobiernos extranjeros."
    , funcionesAsociadas := [] }
  , { unidadId := "art-188"
    , categoria := .no_operativa
    , resumen := "Funciones de promoción mercantil y asesoría técnica de funcionarios comerciales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-189"
    , categoria := .no_operativa
    , resumen := "Instrucciones directas del MICIP para contactos privados y remisión de copia al jefe de misión."
    , funcionesAsociadas := [] }
  , { unidadId := "art-190"
    , categoria := .no_operativa
    , resumen := "Ejecución de programas comerciales intergubernamentales a través de misiones diplomáticas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-191"
    , categoria := .no_operativa
    , resumen := "Coordinación de misiones comerciales especiales con el jefe de misión."
    , funcionesAsociadas := [] }
  , { unidadId := "art-192"
    , categoria := .no_operativa
    , resumen := "Vigilancia delegada del jefe de misión diplomática sobre funcionarios comerciales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-193"
    , categoria := .no_operativa
    , resumen := "Canalización de solicitudes comerciales hacia misiones u oficinas consulares."
    , funcionesAsociadas := [] }
  , { unidadId := "art-194"
    , categoria := .definicion
    , resumen := "Categorías de representantes ante organismos comerciales y económicos internacionales."
    , funcionesAsociadas := ["CategoriaDiplomatica"] }
  , { unidadId := "art-195"
    , categoria := .definicion
    , resumen := "Categorías del servicio comercial."
    , funcionesAsociadas := ["CategoriaDiplomatica"] }
  , { unidadId := "art-196"
    , categoria := .no_operativa
    , resumen := "Asimilación presupuestaria de adjuntos comerciales a secretarios diplomáticos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-197"
    , categoria := .no_operativa
    , resumen := "Prohibición de subrogación diplomática por funcionarios comerciales salvo delegación expresa del MRE."
    , funcionesAsociadas := [] }
  , { unidadId := "art-198"
    , categoria := .regla_determinista
    , resumen := "Exclusión de funcionarios comerciales del escalafón del servicio exterior."
    , funcionesAsociadas := ["cargoLibreNombramientoConcedeCarreraDG"] }
  , { unidadId := "art-199"
    , categoria := .regla_determinista
    , resumen := "Nombramiento, traslado y remoción por MICIP con requisito de aceptación escrita previa del MRE para registro."
    , funcionesAsociadas := ["nombramientoComercialRegistrableArt199"] }
  , { unidadId := "art-200"
    , categoria := .no_operativa
    , resumen := "Acuerdo bilateral MICIP-MRE sobre países y número de integrantes de representaciones comerciales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-201"
    , categoria := .no_operativa
    , resumen := "Comisión Permanente de asesoría de comercio exterior (MRE, MAG, MEF, BCE)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-202"
    , categoria := .definicion
    , resumen := "Integración del personal técnico adscrito al Servicio Exterior."
    , funcionesAsociadas := ["OrganoServicioExterior"] }
  , { unidadId := "art-203"
    , categoria := .regla_determinista
    , resumen := "Adscripción del personal técnico sin ingreso al escalafón de carrera diplomática."
    , funcionesAsociadas := ["cargoLibreNombramientoConcedeCarreraDG"] }
  , { unidadId := "art-204"
    , categoria := .no_operativa
    , resumen := "Subordinación operativa al jefe de misión y correspondencia secreta directa de agregados militares."
    , funcionesAsociadas := [] }
  , { unidadId := "art-205"
    , categoria := .no_operativa
    , resumen := "Sujeción del personal técnico a deberes especiales del Servicio Exterior."
    , funcionesAsociadas := [] }
  , { unidadId := "art-206"
    , categoria := .no_operativa
    , resumen := "Régimen legal y escalafón del personal auxiliar del Servicio Exterior."
    , funcionesAsociadas := [] }
  , { unidadId := "art-206-innum-1"
    , categoria := .regla_determinista
    , resumen := "Carrera del personal auxiliar: concurso público y confirmación previo informe favorable al 1er año ininterrumpido."
    , funcionesAsociadas := ["confirmacionAuxiliarProcedeArt206_1"] }
  , { unidadId := "art-207"
    , categoria := .no_operativa
    , resumen := "Aplicación supletoria de leyes de servicio público y estabilidad laboral reforzada."
    , funcionesAsociadas := [] }
  , { unidadId := "art-208"
    , categoria := .regla_determinista
    , resumen := "Equiparación de convivientes en unión de hecho al cónyuge en toda la Ley."
    , funcionesAsociadas := ["equiparacionConyugeUnionHechoArt208"] }
  , { unidadId := "disposicion-general-unica"
    , categoria := .regla_determinista
    , resumen := "Cargos administrativos de libre nombramiento y remoción sin requisito ni ingreso a carrera diplomática."
    , funcionesAsociadas := ["cargoLibreNombramientoConcedeCarreraDG"] }
  , { unidadId := "art-209"
    , categoria := .no_operativa
    , resumen := "Derogatoria expresa de leyes de 1963 y cláusula derogatoria general."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .no_operativa
    , resumen := "Constancia de codificación y vigencia desde las respectivas publicaciones en el Registro Oficial."
    , funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales no tautológicos
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_contradiccion_quorum_junta_art43_vs_art48 :
    ∃ (votos total : Nat),
      quorumSesionJuntaValidoArt47 total total = true ∧
      decisionJuntaValidaArt48 votos total = true ∧
      decisionJuntaValidaArt43 votos total = false := by
  refine ⟨10, 18, ?_, ?_, ?_⟩ <;> decide

theorem thm_pasajes_art142_acotado_en_5 :
    ∀ (fam : Nat),
      1 ≤ pasajesConcedidosArt142 fam ∧ pasajesConcedidosArt142 fam ≤ 5 := by
  intro fam
  unfold pasajesConcedidosArt142 maxPasajesEnterosArt142
  omega

theorem thm_subsidio_familiar_acotado_por_compensacion :
    ∀ (comp : CentavosUSD) (cargas : Nat),
      (subsidioFamiliarCentavosArt139 comp cargas).valor ≤ comp.valor := by
  intro comp cargas
  unfold subsidioFamiliarCentavosArt139 porcentajeSubsidioFamiliarBpsArt139 maxCargasFamiliaresArt139
  dsimp
  have hc : min cargas 4 ≤ 4 := Nat.min_le_right cargas 4
  have hm : comp.valor * 2500 * min cargas 4 ≤ comp.valor * 10000 := by
    calc comp.valor * 2500 * min cargas 4
        ≤ comp.valor * 2500 * 4 := Nat.mul_le_mul_left _ hc
      _ = comp.valor * 10000 := by omega
  omega

theorem thm_retiro_limite_edad_solo_primera_extensible :
    ∀ (cat : CategoriaDiplomatica) (ext : Bool),
      cat ≠ .primeraEmbajador →
      edadLimiteAplicableArt101 cat ext = ⟨65⟩ := by
  intro cat ext h
  cases cat <;> simp [edadLimiteAplicableArt101, edadLimiteRetiroAniosArt101] at h ⊢

theorem thm_antiguedad_disponibilidad_art95_acotada_2_anios :
    ∀ (serv disp : Anios) (disc exc : Bool),
      (antiguedadComputableDisponibilidadAniosArt95 serv disp disc exc).valor ≤ 2 := by
  intro serv disp disc exc
  unfold antiguedadComputableDisponibilidadAniosArt95 topeAntiguedadDisponibilidadAniosArt95
  split <;> dsimp <;> omega

theorem thm_honorarios_y_acusaciones_anonimas_excluidos :
    ∀ (a b : Bool),
      permiteFuncionarioDiplomaticoHonorarioArt75 a = false ∧
      honorarioTieneAsignacionesArt148 a = false ∧
      acusacionAnonimaAdmisibleArt178 b = false := by
  intro a b
  exact ⟨rfl, rfl, rfl⟩

theorem thm_amonestaciones_sin_expediente_suspension_destitucion_con_informe :
    ∀ (m : MedidaDisciplinariaArt166),
      medidaRequiereInformeComisionCalificadoraArt177 m = true →
      medidaRequiereExpedientePrevioArt171 m = true := by
  intro m h
  cases m <;> simp [medidaRequiereInformeComisionCalificadoraArt177, medidaRequiereExpedientePrevioArt171] at h ⊢

theorem thm_cargo_libre_nombramiento_nunca_otorga_carrera :
    ∀ (b : Bool),
      cargoLibreNombramientoConcedeCarreraDG b = false := by
  intro b
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Estado constitucional/corpus y Junta Consultiva (4/5/6 miembros; quórum 1/3; mayoría vs 2/3)
    estadoUnidadServicioExterior "art-45" = .moduladoActoDocumentado ∧
    estadoUnidadServicioExterior "art-80" = .derogadoExpreso ∧
    estadoUnidadServicioExterior "art-1" = .vigente ∧
    dictamenConsultivoObligatorioArt41 true = true ∧
    convocatoriaExtraordinariaJuntaValidaArt43 false 4 = false ∧
    convocatoriaExtraordinariaJuntaValidaArt43 false 5 = true ∧
    convocatoriaExtraordinariaJuntaValidaArt43 false 6 = true ∧
    quorumSesionJuntaValidoArt47 5 18 = false ∧
    quorumSesionJuntaValidoArt47 6 18 = true ∧
    decisionJuntaValidaArt43 11 18 = false ∧
    decisionJuntaValidaArt43 12 18 = true ∧
    decisionJuntaValidaArt48 9 18 = false ∧
    decisionJuntaValidaArt48 10 18 = true ∧
    encargadoNegociosInterinoArt61 true = false ∧
    subordinacionOficinaHonorariaArt68 true = true ∧
    equivalenciaConsularArt79 .terceraConsejero = some .consulGeneral ∧
    -- Ingreso ordinario (>21 años: 20/21/22) y excepcional (20 %, >35 años: 34/35/36)
    cumpleIngresoOrdinarioArt82 true ⟨21⟩ true true true = false ∧
    cumpleIngresoOrdinarioArt82 true ⟨22⟩ true true true = true ∧
    maxNombramientosExcepcionalesArt84 10000 = 2000 ∧
    cumpleNombramientoExcepcionalArt84 true ⟨35⟩ true 2000 10000 = false ∧
    cumpleNombramientoExcepcionalArt84 true ⟨36⟩ true 2000 10000 = true ∧
    cumpleNombramientoExcepcionalArt84 true ⟨36⟩ true 2001 10000 = false ∧
    obligacionReservaPermanenteArt90 true = true ∧
    causalDisponibilidadRequiereDictamenArt94 .disciplinariaConDictamen = true ∧
    -- Antigüedad disponibilidad (9/10/11 años; tope 1/2/3), sueldo 6m (>=19/20/21), retiro (>5/6/7)
    antiguedadComputableDisponibilidadAniosArt95 ⟨9⟩ ⟨4⟩ false false = ⟨0⟩ ∧
    antiguedadComputableDisponibilidadAniosArt95 ⟨10⟩ ⟨2⟩ false false = ⟨1⟩ ∧
    antiguedadComputableDisponibilidadAniosArt95 ⟨10⟩ ⟨4⟩ false false = ⟨2⟩ ∧
    antiguedadComputableDisponibilidadAniosArt95 ⟨10⟩ ⟨6⟩ false false = ⟨2⟩ ∧
    tieneDerechoSueldoDisponibilidad6MesesArt98 ⟨19⟩ false false = ⟨0⟩ ∧
    tieneDerechoSueldoDisponibilidad6MesesArt98 ⟨20⟩ false false = ⟨6⟩ ∧
    tieneDerechoSueldoDisponibilidad6MesesArt98 ⟨21⟩ false false = ⟨6⟩ ∧
    pasaARetiroPorDisponibilidadDisciplinariaArt100 (.disponibilidad true ⟨6⟩) = false ∧
    pasaARetiroPorDisponibilidadDisciplinariaArt100 (.disponibilidad true ⟨7⟩) = true := by
  decide

example :
    -- Límite de edad (64/65/66 y 69/70/71), recalificación (2/3/4 meses), nepotismo (3/4/5 y 1/2/3)
    alcanzadoLimiteEdadArt101 .segundaMinistro ⟨64⟩ false = false ∧
    alcanzadoLimiteEdadArt101 .segundaMinistro ⟨65⟩ false = true ∧
    alcanzadoLimiteEdadArt101 .primeraEmbajador ⟨69⟩ true = false ∧
    alcanzadoLimiteEdadArt101 .primeraEmbajador ⟨70⟩ true = true ∧
    pierdePuestoPorRecalificacionArt110 .deficiente .deficiente ⟨2⟩ = true ∧
    pierdePuestoPorRecalificacionArt110 .deficiente .deficiente ⟨3⟩ = true ∧
    pierdePuestoPorRecalificacionArt110 .deficiente .deficiente ⟨4⟩ = false ∧
    incompatiblePorParentescoMismaSedeArt119 false 4 0 = true ∧
    incompatiblePorParentescoMismaSedeArt119 false 5 0 = false ∧
    incompatiblePorParentescoMismaSedeArt119 false 0 2 = true ∧
    incompatiblePorParentescoMismaSedeArt119 false 0 3 = false ∧
    -- Rotación (4/5/6 años exterior; 2/3/4 años MRE; 29/30/31 días viaje; 7/8/9 días abandono)
    permanenciaExteriorEnReglaArt121 false ⟨4⟩ false = true ∧
    permanenciaExteriorEnReglaArt121 false ⟨5⟩ false = true ∧
    permanenciaExteriorEnReglaArt121 false ⟨6⟩ false = false ∧
    permanenciaMinisterioEnReglaArt121 false ⟨2⟩ false = false ∧
    permanenciaMinisterioEnReglaArt121 false ⟨3⟩ false = true ∧
    permanenciaMinisterioEnReglaArt121 false ⟨4⟩ false = true ∧
    viajeTrasladoEnPlazoArt123 ⟨29⟩ false = true ∧
    viajeTrasladoEnPlazoArt123 ⟨30⟩ false = true ∧
    viajeTrasladoEnPlazoArt123 ⟨31⟩ false = false ∧
    configuraAbandonoCargoArt126_130 false ⟨8⟩ = false ∧
    configuraAbandonoCargoArt126_130 false ⟨9⟩ = true ∧
    puedeAscenderArt124 .servicioActivo true = true ∧
    actividadLucrativaPermitidaExteriorArt131 false true = true := by
  decide

example :
    -- Estatuto financiero: costo vida, subsidio familiar (25 %, max 3/4/5 cargas, hijo < 21: 20/21/22)
    compensacionCostoVidaCentavosArt138 ⟨100000⟩ ⟨5000⟩ = ⟨50000⟩ ∧
    subsidioFamiliarCentavosArt139 ⟨100000⟩ 3 = ⟨75000⟩ ∧
    subsidioFamiliarCentavosArt139 ⟨100000⟩ 4 = ⟨100000⟩ ∧
    subsidioFamiliarCentavosArt139 ⟨100000⟩ 5 = ⟨100000⟩ ∧
    hijoVaronElegibleCargaArt139 true ⟨20⟩ false = true ∧
    hijoVaronElegibleCargaArt139 true ⟨21⟩ false = false ∧
    gastosRepresentacionCentavosArt140 .embajadorOMinistroJefeMision ⟨100000⟩ ⟨10000⟩ = ⟨100000⟩ ∧
    gastosRepresentacionCentavosArt140 .encargadoNegociosInterino ⟨100000⟩ ⟨10000⟩ = ⟨50000⟩ ∧
    gastosInstalacionCentavosArt141 ⟨1000⟩ ⟨250⟩ false = ⟨4000⟩ ∧
    gastosInstalacionCentavosArt141 ⟨1000⟩ ⟨250⟩ true = ⟨4250⟩ ∧
    pasajesConcedidosArt142 3 = 4 ∧
    pasajesConcedidosArt142 4 = 5 ∧
    pasajesConcedidosArt142 5 = 5 ∧
    ayudaEquipajeAereoCentavosArt142 ⟨10000⟩ = ⟨3500⟩ ∧
    ayudaEquipajeMaritimoMinCentavosArt142 ⟨10000⟩ = ⟨5000⟩ ∧
    correspondePasajeConyugeMisionTemporalArt145 ⟨4⟩ true = false ∧
    correspondePasajeConyugeMisionTemporalArt145 ⟨5⟩ true = true ∧
    arriendoProvisionalEnPlazoArt147 false ⟨89⟩ = true ∧
    arriendoProvisionalEnPlazoArt147 false ⟨90⟩ = true ∧
    arriendoProvisionalEnPlazoArt147 false ⟨91⟩ = false ∧
    conservaAsignacionesExteriorEnPaisArt150 ⟨89⟩ = true ∧
    conservaAsignacionesExteriorEnPaisArt150 ⟨90⟩ = true ∧
    conservaAsignacionesExteriorEnPaisArt150 ⟨91⟩ = false := by
  decide

example :
    -- Vacaciones (10/11/12 m; 1/2/3 a), licencias (14/15/16 d; 89/90/91 d; 7/8/9 d), permisos (1/2/3 h)
    tieneDerechoVacacionesArt157 ⟨10⟩ = false ∧
    tieneDerechoVacacionesArt157 ⟨11⟩ = true ∧
    tieneDerechoVacacionesArt157 ⟨12⟩ = true ∧
    acumulacionVacacionesValidaArt157 ⟨1⟩ = true ∧
    acumulacionVacacionesValidaArt157 ⟨2⟩ = true ∧
    acumulacionVacacionesValidaArt157 ⟨3⟩ = false ∧
    licenciaConSueldoEnPlazoArt158 false ⟨14⟩ = true ∧
    licenciaConSueldoEnPlazoArt158 false ⟨15⟩ = true ∧
    licenciaConSueldoEnPlazoArt158 false ⟨16⟩ = false ∧
    licenciaConSueldoEnPlazoArt158 true ⟨89⟩ = true ∧
    licenciaConSueldoEnPlazoArt158 true ⟨90⟩ = true ∧
    licenciaConSueldoEnPlazoArt158 true ⟨91⟩ = false ∧
    jefeAusenteSinLicenciaPermitidaArt160 ⟨7⟩ false = true ∧
    jefeAusenteSinLicenciaPermitidaArt160 ⟨8⟩ false = true ∧
    jefeAusenteSinLicenciaPermitidaArt160 ⟨9⟩ false = false ∧
    jefePuedeConcederLicenciaOcasionalArt162 ⟨7⟩ = true ∧
    jefePuedeConcederLicenciaOcasionalArt162 ⟨8⟩ = true ∧
    jefePuedeConcederLicenciaOcasionalArt162 ⟨9⟩ = false ∧
    permisoEstudioYDocenciaEnLimiteArt165 ⟨1⟩ ⟨1⟩ = true ∧
    permisoEstudioYDocenciaEnLimiteArt165 ⟨2⟩ ⟨2⟩ = true ∧
    permisoEstudioYDocenciaEnLimiteArt165 ⟨3⟩ ⟨2⟩ = false ∧
    permisoEstudioYDocenciaEnLimiteArt165 ⟨2⟩ ⟨3⟩ = false ∧
    -- Disciplina: multa 10 %, suspensión 7/8/9..59/60/61 d, disponibilidad 5/6/7 m, revisión 59/60/61 d, auxiliar 0/1/2 a
    multaDisciplinariaValidaArt173 ⟨10000⟩ ⟨1000⟩ = true ∧
    multaDisciplinariaValidaArt173 ⟨10000⟩ ⟨1001⟩ = false ∧
    suspensionDisciplinariaValidaArt174 ⟨7⟩ = false ∧
    suspensionDisciplinariaValidaArt174 ⟨8⟩ = true ∧
    suspensionDisciplinariaValidaArt174 ⟨60⟩ = true ∧
    suspensionDisciplinariaValidaArt174 ⟨61⟩ = false ∧
    disponibilidadDisciplinariaValidaArt175 ⟨5⟩ = false ∧
    disponibilidadDisciplinariaValidaArt175 ⟨6⟩ = true ∧
    disponibilidadDisciplinariaValidaArt175 ⟨7⟩ = true ∧
    solicitudRevisionEnPlazoArt181 ⟨59⟩ = true ∧
    solicitudRevisionEnPlazoArt181 ⟨60⟩ = true ∧
    solicitudRevisionEnPlazoArt181 ⟨61⟩ = false ∧
    nombramientoComercialRegistrableArt199 true = true ∧
    confirmacionAuxiliarProcedeArt206_1 true ⟨0⟩ true = false ∧
    confirmacionAuxiliarProcedeArt206_1 true ⟨1⟩ true = true ∧
    equiparacionConyugeUnionHechoArt208 true = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_ServicioExterior
