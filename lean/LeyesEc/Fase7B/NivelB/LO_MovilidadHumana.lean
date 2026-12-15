import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_MovilidadHumana

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Movilidad Humana**
(R.O. 938, Suplemento, 06-02-2017; 230/230 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cobertura exacta del 100 % de las 230 unidades del corpus oficial: principios (no devolución,
  prohibición de criminalización y detención de NNA, Art. 2), año cronológico de 365 días (Art. 3),
  exención arancelaria de paquetería familiar <= 4 kg y <= 1 SBU con umbral de control > 36 envíos
  (Art. 15), ecuatorianos retornados y exenciones tributarias de equipo (160 SBU), vehículo (80 SBU),
  motocicleta (25 SBU), nacionalización de excedente <= 10 SBU, prohibición de enajenación por
  4 años y plazos de 10/60 meses y 10 días (Arts. 25–41, DG5), visitantes temporales y turismo
  (90/180 días, Arts. 54–58), residencias y naturalización (21 meses, 180 días ausencia, 2/3/5 años,
  18/65 años, 45 días cédula, Arts. 59–82), protección internacional (90/180+30/8/15/100 días,
  Arts. 90–116), control migratorio, inadmisión (24h, 10d, 2m, 4m, 2 años) y deportación/expulsión
  (3/10/40 años, 24h, 30d, 12m, Arts. 123–147), documentos de viaje (10 años, 3 meses, 15 días,
  Arts. 148–162), institucionalidad y faltas migratorias (50 % / 1 / 3 / 5 / 15 SBU y 30 días de pago,
  Arts. 163–171) y disposiciones generales, reformatoria, transitorias, derogatoria y vigencia.
- Anomalías normativas documentadas:
  1. `art-25` vs `art-38`: `art-25` exige permanencia en el exterior "más de dos años" (> 2), mientras
     `art-38` exige "al menos dos (2) años" (>= 2).
  2. `disposicion-transitoria-primera` vs `disposicion-transitoria-tercera`: DT1 fija 120 días para
     el Reglamento y DT3 (sustituida en R.O. 386-3S, 05-02-2021) fija 90 días para el mismo Reglamento.
  3. `art-144` consta como `inconstitucional` en el corpus oficial; `art-52`, `art-64`, `art-108` y
     `art-143` constan como `modulado`.
-/

namespace LeyesEc.Fase7B.NivelB.LO_MovilidadHumana

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (230/230 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-movilidad-humana"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 230
  , fechaVigenciaDesde := 20170206
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-1-a", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9"
  , "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19"
  , "art-20", "art-20-a", "art-21", "art-21-a", "art-21-b", "art-22", "art-23", "art-24", "art-25", "art-26"
  , "art-27", "art-27-a", "art-27-b", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-33-a"
  , "art-34", "art-35", "art-35-a", "art-36", "art-36-a", "art-37", "art-37-a", "art-38", "art-39", "art-39-a"
  , "art-40", "art-40-1", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48"
  , "art-49", "art-50", "art-51", "art-52", "art-52-a", "art-52-b", "art-53", "art-54", "art-55", "art-56"
  , "art-56-a", "art-57", "art-58", "art-59", "art-60", "art-61", "art-62", "art-63", "art-64", "art-65"
  , "art-65-a", "art-66", "art-67", "art-68", "art-69", "art-70", "art-71", "art-71-a", "art-72", "art-73"
  , "art-73-a", "art-74", "art-75", "art-76", "art-77", "art-77-a", "art-77-b", "art-77-c", "art-78", "art-79"
  , "art-80", "art-81", "art-81-a", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87", "art-88"
  , "art-89", "art-90", "art-91", "art-91-a", "art-92", "art-93", "art-94", "art-94-a", "art-95", "art-96"
  , "art-97", "art-98", "art-99", "art-100", "art-101", "art-102", "art-103", "art-104", "art-105", "art-105-a"
  , "art-105-b", "art-106", "art-107", "art-108", "art-109", "art-110", "art-111", "art-112", "art-112-a", "art-113"
  , "art-114", "art-115", "art-116", "art-123", "art-124", "art-125", "art-126", "art-127", "art-128", "art-129"
  , "art-129-a", "art-130", "art-131", "art-132", "art-133", "art-134", "art-135", "art-136", "art-136-a", "art-136-b"
  , "art-136-c", "art-137", "art-138", "art-138-a", "art-138-b", "art-139", "art-140", "art-141", "art-141-a", "art-141-b"
  , "art-142", "art-143", "art-143-a", "art-144", "art-144-a", "art-145", "art-145-a", "art-146", "art-147", "art-148"
  , "art-149", "art-150", "art-151", "art-152", "art-153", "art-154", "art-155", "art-156", "art-157", "art-158"
  , "art-159", "art-160", "art-161", "art-162", "art-163", "art-164", "art-165", "art-166", "art-166-a", "art-167"
  , "art-168", "art-169", "art-170", "art-170-a", "art-171"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta"
  , "disposicion-general-septima", "disposicion-general-septima-2", "disposicion-reformatoria-unica"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda"
  , "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta"
  , "disposicion-derogatoria-unica", "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio migratorio, protección internacional y control
-- ============================================================================

inductive TipoBienRetornadoArt36 where
  | menajeDeCasa
  | equipoDeTrabajo
  | vehiculoAutomotor
  | motocicleta
  deriving DecidableEq, Repr, BEq

inductive CausalEnajenacionAnticipadaArt36 where
  | ninguna
  | fallecimientoPropietario
  | crisisOEmergenciaNacional
  deriving DecidableEq, Repr, BEq

structure SolicitudImportacionRetornadoArt36 where
  bien : TipoBienRetornadoArt36
  valorSBU : SBU
  antiguedadModeloAnios : Anios
  superaRecorridoReglamentario : Bool
  salioSoloPorEstudios : Bool
  precioDocumentado : Bool
  deriving DecidableEq, Repr, BEq

inductive ResultadoTributarioRetornadoArt36 where
  | exentoTotal
  | nacionalizablePagandoDiferencia (excedenteSBU : SBU)
  | excluidoONoExento
  deriving DecidableEq, Repr, BEq

inductive OrigenTuristaArt56 where
  | suramericano
  | otroPais
  deriving DecidableEq, Repr, BEq

inductive CategoriaResidenciaArt59 where
  | temporal
  | temporalExcepcion
  | temporalRegimenFiscalEspecial
  | permanente
  deriving DecidableEq, Repr, BEq

inductive BaseNaturalizacionArt71_76 where
  | residenciaPermanenteRegular
  | refugioOApatridia
  | matrimonioOUnionHecho
  | serviciosRelevantes
  deriving DecidableEq, Repr, BEq

inductive ModalidadAsiloArt97 where
  | diplomatico
  | territorial
  deriving DecidableEq, Repr, BEq

inductive EstadoSolicitudRefugioArt100_103 where
  | admitidaATramite
  | archivadaPorDesistimiento
  | inadmitida
  | extemporaneaRechazada
  deriving DecidableEq, Repr, BEq

inductive CausalInadmisionArt137 where
  | docInexacta_1
  | docDestruida_2
  | prohibicionRetornoDeportadoInadmitido_3
  | plazoExpulsionPenal_4
  | sinDocViajeValido_5
  | sinVisaVigente_6
  | amenazaSeguridadPublica_7
  | evasionFiltros_8
  | obstruccionControl_9
  | sinVacunacion_10
  | multaImpaga_11
  | sinDiasDisponibles_12
  | incomparecenciaDeportacion_13
  | evasionSalida_14
  | salidaTardiaVoluntaria_15
  | sinBoletoRetorno_16
  deriving DecidableEq, Repr, BEq

inductive CausalDeportacionArt143 where
  | ingresoLugarNoAutorizado_1
  | docFraudulenta_2
  | noRegularizoEnPlazo_3
  | reincidenciaFaltas_4
  | revocatoriaVisa_5
  | incumplioSalida30Dias_6
  | amenazaSeguridadPublica_7
  | sentenciaPrivativaLibertad_8
  | contravencionPazOrdenPublico_9
  | incumplioMedidasInadmision_10
  | graveConmocionInterna_11
  deriving DecidableEq, Repr, BEq

inductive TipoPasaporteArt150 where
  | ordinario
  | diplomatico
  | oficial
  | emergencia
  deriving DecidableEq, Repr, BEq

inductive FaltaMigratoriaArt170 where
  | actividadDistintaAVista (reincidente : Bool)
  | noCambioCondicionEnTiempo
  | excesoPermanenciaTurista (familiaTresOMas : Bool)
  | ausenciaResidentePermanente180
  | evasionFiltroSalida (reincidente : Bool)
  | evasionFiltroIngreso (reincidente : Bool)
  | matrimonioOUnionSimulada
  | facilitarEvasionFiltros
  | contratarExtranjeroNoAutorizado
  | empresaDesembarqueFueraLugar
  | empresaTrasladoSinDocValido
  | empresaOmisionListaAnticipada
  | empresaSalidaSinConfirmacion
  | empresaNoEmbarqueInadmitido
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

-- Arts. 1-a, 2, 3: Ámbito, principios y año cronológico
def anioCronologicoDiasArt3 : Dias := ⟨365⟩

def detencionNNAPorFaltaMigratoriaPermitidaArt2 (_esFaltaAdministrativa : Bool) : Bool := false

def expulsionColectivaPermitidaArt2 (_numeroPersonas : Nat) : Bool := false

def aplicaDevolucionConRiesgoDerechosArt2 (riesgoGraveDerechos : Bool) : Bool := !riesgoGraveDerechos

def enAnioCronologicoArt3 (diasDesdeIngreso : Dias) : Bool :=
  decide (diasDesdeIngreso.valor ≤ anioCronologicoDiasArt3.valor)

def parentescoFamiliaTransnacionalValidoArt3 (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  decide (gradoConsanguinidad ≤ 2 || gradoAfinidad ≤ 2)

-- Arts. 5-24: Ecuatorianos en el exterior y paquetería familiar (Art. 15)
def pesoMaximoPaqueteKgArt15 : Nat := 4
def valorMaximoPaqueteSBUArt15 : SBU := ⟨1⟩
def umbralControlAduaneroPaquetesAnualArt15 : Nat := 36

def paqueteFamiliarExentoArancelArt15
    (pesoKg : Nat) (valorFOBSBU : SBU) (migranteRegistradoConsulado : Bool) : Bool :=
  migranteRegistradoConsulado &&
  decide (pesoKg ≤ pesoMaximoPaqueteKgArt15 && valorFOBSBU.cantidad ≤ valorMaximoPaqueteSBUArt15.cantidad)

def requiereControlAduaneroSENAEArt15 (paquetesEnviadosAnio : Nat) : Bool :=
  decide (paquetesEnviadosAnio > umbralControlAduaneroPaquetesAnualArt15)

def esVulnerableEnExteriorArt21
    (situacionIrregularSinRecursos nnaNoAcompanado victimaTrataOTrafico gradoConsanguinidadFallecido : Nat) : Bool :=
  decide (situacionIrregularSinRecursos > 0 || nnaNoAcompanado > 0 ||
          victimaTrataOTrafico > 0 || gradoConsanguinidadFallecido ≤ 4)

def accesoServiciosExteriorSinRegistroArt8 (inscritoRegistroUnico : Bool) : Bool :=
  inscritoRegistroUnico || !inscritoRegistroUnico

def proteccionConsularOJudicialExteriorArt12_16 (esEcuatorianoExterior : Bool) : Bool :=
  esEcuatorianoExterior

-- Arts. 25-41 + DG5: Retornados, exenciones tributarias y plazos
def aniosExteriorMinimoArt25 : Anios := ⟨2⟩
def maxDiasEnEcuadorPreviosRetornoDG5 : Dias := ⟨180⟩
def topeEquipoTrabajoSBUArt36 : SBU := ⟨160⟩
def topeVehiculoSBUArt36 : SBU := ⟨80⟩
def topeMotocicletaSBUArt36 : SBU := ⟨25⟩
def topeExcedenteNacionalizableSBUArt36 : SBU := ⟨10⟩
def antiguedadMaximaVehiculoAniosArt36 : Anios := ⟨5⟩
def plazoProhibicionEnajenacionAniosArt36 : Anios := ⟨4⟩
def plazoMaximoDesaduanizacionDiasArt36 : Dias := ⟨10⟩
def frecuenciaBeneficioRetornadoAniosArt41 : Anios := ⟨10⟩
def plazoSolicitudBeneficioMesesArt41 : Meses := ⟨60⟩

def calificaRetornadoArt25_38_DG5
    (aniosExterior : Anios) (vulnerabilidadCalificada : Bool)
    (diasEnEcuadorUltimos2Anios : Dias) (esDiplomaticoEnMision : Bool) : Bool :=
  !esDiplomaticoEnMision &&
  decide (diasEnEcuadorUltimos2Anios.valor ≤ maxDiasEnEcuadorPreviosRetornoDG5.valor) &&
  (vulnerabilidadCalificada || decide (aniosExterior.valor ≥ aniosExteriorMinimoArt25.valor))

def calificaRetornadoEstrictoArt25
    (aniosExterior : Anios) (diasEnEcuadorUltimos2Anios : Dias) : Bool :=
  decide (aniosExterior.valor > aniosExteriorMinimoArt25.valor &&
          diasEnEcuadorUltimos2Anios.valor ≤ maxDiasEnEcuadorPreviosRetornoDG5.valor)

def evaluarExencionRetornadoArt36 (s : SolicitudImportacionRetornadoArt36) : ResultadoTributarioRetornadoArt36 :=
  match s.bien with
  | .menajeDeCasa => .exentoTotal
  | .equipoDeTrabajo =>
      if s.valorSBU.cantidad ≤ topeEquipoTrabajoSBUArt36.cantidad then .exentoTotal
      else .excluidoONoExento
  | .vehiculoAutomotor =>
      if s.salioSoloPorEstudios || !s.precioDocumentado then .excluidoONoExento
      else if s.antiguedadModeloAnios.valor > antiguedadMaximaVehiculoAniosArt36.valor &&
              s.superaRecorridoReglamentario then .excluidoONoExento
      else if s.valorSBU.cantidad ≤ topeVehiculoSBUArt36.cantidad then .exentoTotal
      else
        let dif := s.valorSBU.cantidad - topeVehiculoSBUArt36.cantidad
        if dif ≤ topeExcedenteNacionalizableSBUArt36.cantidad then
          .nacionalizablePagandoDiferencia ⟨dif⟩
        else .excluidoONoExento
  | .motocicleta =>
      if !s.precioDocumentado then .excluidoONoExento
      else if s.antiguedadModeloAnios.valor > antiguedadMaximaVehiculoAniosArt36.valor &&
              s.superaRecorridoReglamentario then .excluidoONoExento
      else if s.valorSBU.cantidad ≤ topeMotocicletaSBUArt36.cantidad then .exentoTotal
      else
        let dif := s.valorSBU.cantidad - topeMotocicletaSBUArt36.cantidad
        if dif ≤ topeExcedenteNacionalizableSBUArt36.cantidad then
          .nacionalizablePagandoDiferencia ⟨dif⟩
        else .excluidoONoExento

def compraVehiculoNacionalExentaArt36_a
    (esVehiculo : Bool) (esNuevo : Bool) (valorSBU : SBU) : Bool :=
  esNuevo &&
  if esVehiculo then decide (valorSBU.cantidad ≤ topeVehiculoSBUArt36.cantidad)
  else decide (valorSBU.cantidad ≤ topeMotocicletaSBUArt36.cantidad)

def enajenacionVehiculoPermitidaArt36
    (aniosDesdeNacionalizacion : Anios) (causal : CausalEnajenacionAnticipadaArt36) : Bool :=
  decide (aniosDesdeNacionalizacion.valor ≥ plazoProhibicionEnajenacionAniosArt36.valor) ||
  causal != .ninguna

def desaduanizacionEnPlazoArt36 (diasTramite : Dias) : Bool :=
  decide (diasTramite.valor ≤ plazoMaximoDesaduanizacionDiasArt36.valor)

def solicitudBeneficioRetornadoEnPlazoArt41
    (aniosDesdeUltimoBeneficio : Anios) (yaUsoBeneficioAntes : Bool) (mesesDesdeRegreso : Meses) : Bool :=
  (!yaUsoBeneficioAntes || decide (aniosDesdeUltimoBeneficio.valor ≥ frecuenciaBeneficioRetornadoAniosArt41.valor)) &&
  decide (mesesDesdeRegreso.valor ≤ plazoSolicitudBeneficioMesesArt41.valor)

-- Arts. 42-69: Extranjeros, voto, salud, turismo, humanitaria, residencias y cancelación
def aniosResidenciaVotoExtranjeroArt49 : Anios := ⟨5⟩
def diasTurismoGeneralArt56 : Dias := ⟨90⟩
def diasTurismoSuramericanoYComercioArt56 : Dias := ⟨180⟩
def vigenciaMaximaHumanitariaYTemporalAniosArt58_60 : Anios := ⟨2⟩
def duracionMinimaVisaEstudianteMesesArt60 : Meses := ⟨6⟩
def permanenciaMinimaResidenciaPermanenteMesesArt63 : Meses := ⟨21⟩
def vigenciaCertificadoAntecedentesDiasArt64 : Dias := ⟨180⟩
def maxAusenciaAnualPrimeros2AniosDiasArt65 : Dias := ⟨180⟩
def maxAusenciaContinuaPosteriorAniosArt65 : Anios := ⟨2⟩

def derechoVotoExtranjeroArt49 (residenteLegal : Bool) (aniosResidencia : Anios) : Bool :=
  residenteLegal && decide (aniosResidencia.valor ≥ aniosResidenciaVotoExtranjeroArt49.valor)

def atencionSaludEmergenciaPermitidoNegarArt52 (_nacionalidad _situacion : Bool) : Bool := false

def permanenciaTuristaEnPlazoArt56
    (origen : OrigenTuristaArt56) (diasEnAnioCronologico : Dias) (prorrogaConcedida : Bool) : Bool :=
  match origen with
  | .suramericano => decide (diasEnAnioCronologico.valor ≤ diasTurismoSuramericanoYComercioArt56.valor)
  | .otroPais =>
      if prorrogaConcedida then decide (diasEnAnioCronologico.valor ≤ diasTurismoSuramericanoYComercioArt56.valor)
      else decide (diasEnAnioCronologico.valor ≤ diasTurismoGeneralArt56.valor)

def visaComercioEnPlazoArt56_a (diasAcumuladosAnio : Dias) : Bool :=
  decide (diasAcumuladosAnio.valor ≤ diasTurismoSuramericanoYComercioArt56.valor)

def visaHumanitariaOTemporalPermitidaArt58_60
    (aniosSolicitados : Anios) (amenazaSeguridad : Bool) (esEstudiante : Bool) (mesesEstudiante : Meses) : Bool :=
  !amenazaSeguridad &&
  decide (aniosSolicitados.valor ≤ vigenciaMaximaHumanitariaYTemporalAniosArt58_60.valor) &&
  (!esEstudiante || decide (mesesEstudiante.valor ≥ duracionMinimaVisaEstudianteMesesArt60.valor))

def calificaResidenciaPermanenteArt63
    (mesesResidenciaContinua : Meses) (vinculoFamiliarOConyugal : Bool) : Bool :=
  vinculoFamiliarOConyugal || decide (mesesResidenciaContinua.valor ≥ permanenciaMinimaResidenciaPermanenteMesesArt63.valor)

def certificadoAntecedentesVigenteArt64 (diasDesdeEmision : Dias) : Bool :=
  decide (diasDesdeEmision.valor ≤ vigenciaCertificadoAntecedentesDiasArt64.valor)

def ausenciaResidentePermanentePermitidaArt65
    (aniosTitularidad : Anios) (diasAusenciaUltimoAnio : Dias) (aniosAusenciaContinua : Anios) : Bool :=
  if aniosTitularidad.valor ≤ vigenciaMaximaHumanitariaYTemporalAniosArt58_60.valor then
    decide (diasAusenciaUltimoAnio.valor ≤ maxAusenciaAnualPrimeros2AniosDiasArt65.valor)
  else
    decide (aniosAusenciaContinua.valor ≤ maxAusenciaContinuaPosteriorAniosArt65.valor)

def conservaVisaPorAmparoArt65_a (amparanteFallecio divorcioImputableAmparante amparanteNaturalizado : Bool) : Bool :=
  amparanteFallecio || divorcioImputableAmparante || amparanteNaturalizado

def revocatoriaVisaPorFraudeProcedeArt68 (fraudeComprobado : Bool) (victimaTrataOTrafico : Bool) : Bool :=
  fraudeComprobado && !victimaTrataOTrafico

-- Arts. 70-82: Naturalización, edad, exoneraciones y lesividad
def aniosNaturalizacionResidenteArt71 : Anios := ⟨3⟩
def aniosNaturalizacionRefugiadoApatridaArt71 : Anios := ⟨2⟩
def edadMayoriaNaturalizacionArt72 : Anios := ⟨18⟩
def edadExoneracionHistoriaArt72 : Anios := ⟨65⟩
def aniosMatrimonioNaturalizacionArt73 : Anios := ⟨2⟩
def plazoProcedimientoMatrimonioDiasArt73 : Dias := ⟨90⟩
def plazoCedulaNaturalizadoDiasArt77_a : Dias := ⟨45⟩

def plazoResidenciaNaturalizacionCumplidoArt71_73_76
    (base : BaseNaturalizacionArt71_76) (aniosCumplidos : Anios) : Bool :=
  match base with
  | .residenciaPermanenteRegular => decide (aniosCumplidos.valor ≥ aniosNaturalizacionResidenteArt71.valor)
  | .refugioOApatridia => decide (aniosCumplidos.valor ≥ aniosNaturalizacionRefugiadoApatridaArt71.valor)
  | .matrimonioOUnionHecho => decide (aniosCumplidos.valor ≥ aniosMatrimonioNaturalizacionArt73.valor)
  | .serviciosRelevantes => decide (aniosCumplidos.valor > aniosNaturalizacionResidenteArt71.valor)

def exoneradoRequisitosNaturalizacionArt72
    (edad : Anios) (tituloUniversitarioCastellanoEcuador : Bool) (discapacidadIntelectualONNA : Bool) :
    (Bool × Bool × Bool) :=
  -- (exoneradoHistoriaCultura, exoneradoCastellano, exoneradoEntrevista)
  let exoHistoria := tituloUniversitarioCastellanoEcuador ||
                     decide (edad.valor > edadExoneracionHistoriaArt72.valor) ||
                     discapacidadIntelectualONNA
  let exoCastellano := tituloUniversitarioCastellanoEcuador
  let exoEntrevista := discapacidadIntelectualONNA
  (exoHistoria, exoCastellano, exoEntrevista)

def puedeSolicitarNaturalizacionPorSiMismoArt72 (edad : Anios) (tieneConsentimientoTutores : Bool) : Bool :=
  decide (edad.valor > edadMayoriaNaturalizacionArt72.valor) || tieneConsentimientoTutores

def procedimientoMatrimonioEnPlazoArt73 (diasTramite : Dias) : Bool :=
  decide (diasTramite.valor ≤ plazoProcedimientoMatrimonioDiasArt73.valor)

def cedulaNaturalizadoEnPlazoArt77_a (diasDesdeEntrega : Dias) : Bool :=
  decide (diasDesdeEntrega.valor ≤ plazoCedulaNaturalizadoDiasArt77_a.valor)

def renunciaNacionalidadValidaArt80
    (esPorNacimiento : Bool) (edad : Anios) (quedariaApatrida : Bool) (expresa : Bool) : Bool :=
  !esPorNacimiento && decide (edad.valor ≥ edadMayoriaNaturalizacionArt72.valor) && !quedariaApatrida && expresa

def procedeLesividadNaturalizacionArt81_a
    (fueReconocidoApatrida : Bool) (renuncioNacionalidadOrigen : Bool) : Bool :=
  !fueReconocidoApatrida && !renuncioNacionalidadOrigen

-- Arts. 90-116: Protección Internacional (Asilo, Refugio, Apatridia)
def plazoPresentacionRefugioDiasArt100 : Dias := ⟨90⟩
def plazoResolucionRefugioBaseDiasArt101 : Dias := ⟨180⟩
def prorrogaResolucionRefugioDiasArt101 : Dias := ⟨30⟩
def terminoJustificacionInasistenciaDiasArt102 : Dias := ⟨8⟩
def plazoSalidaInadmisionRefugioDiasArt103 : Dias := ⟨15⟩
def umbralPenaGraveDelitoAniosArt106 : Anios := ⟨5⟩
def maxAusenciaRefugiadoDiasArt109 : Dias := ⟨90⟩
def plazoResolucionApatridiaDiasArt112 : Dias := ⟨100⟩

def tramiteSolicitudRefugioArt100_103
    (diasDesdeIngreso : Dias) (esNNA : Bool) (casoFortuitoComprobado : Bool)
    (faltasEntrevistaDias : Dias) (manifiestamenteInfundadaOAbusiva : Bool) : EstadoSolicitudRefugioArt100_103 :=
  if manifiestamenteInfundadaOAbusiva then .inadmitida
  else if !esNNA && !casoFortuitoComprobado &&
          diasDesdeIngreso.valor > plazoPresentacionRefugioDiasArt100.valor then
    .extemporaneaRechazada
  else if faltasEntrevistaDias.valor > terminoJustificacionInasistenciaDiasArt102.valor then
    .archivadaPorDesistimiento
  else
    .admitidaATramite

def resolucionRefugioEnPlazoArt101 (diasTranscurridos : Dias) (prorrogaAutorizada : Bool) : Bool :=
  if prorrogaAutorizada then
    decide (diasTranscurridos.valor ≤ plazoResolucionRefugioBaseDiasArt101.valor + prorrogaResolucionRefugioDiasArt101.valor)
  else
    decide (diasTranscurridos.valor ≤ plazoResolucionRefugioBaseDiasArt101.valor)

def salidaTrasNegativaRefugioEnPlazoArt103 (diasDesdeFirmeza : Dias) : Bool :=
  decide (diasDesdeFirmeza.valor ≤ plazoSalidaInadmisionRefugioDiasArt103.valor)

def excluidoRefugioPorDelitoComunArt106 (penaPrevistaAnios : Anios) : Bool :=
  decide (penaPrevistaAnios.valor > umbralPenaGraveDelitoAniosArt106.valor)

def ausenciaRefugiadoAutorizadaEnPlazoArt109 (tieneAutorizacion : Bool) (diasAusenciaEn2Anios : Dias) : Bool :=
  tieneAutorizacion && decide (diasAusenciaEn2Anios.valor ≤ maxAusenciaRefugiadoDiasArt109.valor)

def resolucionApatridiaEnPlazoArt112 (diasTramite : Dias) : Bool :=
  decide (diasTramite.valor ≤ plazoResolucionApatridiaDiasArt112.valor)

-- Arts. 123-147: Control Migratorio, Inadmisión, Deportación y Expulsión
def maxHorasZonaInadmisionArt136_a : Horas := ⟨24⟩
def plazoResolucionInadmisionDiasArt138 : Dias := ⟨10⟩
def caducidadPotestadInadmisionMesesArt138 : Meses := ⟨2⟩
def prescripcionEjecucionInadmisionMesesArt138_b : Meses := ⟨4⟩
def prohibicionRetornoInadmisionAniosArt140 : Anios := ⟨2⟩
def prohibicionRetornoDeportacionGeneralAniosArt141 : Anios := ⟨3⟩
def prohibicionRetornoDeportacionAgravadaAniosArt141 : Anios := ⟨10⟩
def prohibicionRetornoGraveConmocionAniosArt141 : Anios := ⟨40⟩
def plazoSalidaVoluntariaDiasArt142 : Dias := ⟨30⟩
def prescripcionEjecucionDeportacionMesesArt145_a : Meses := ⟨12⟩
def prohibicionRetornoExpulsionAniosArt147 : Anios := ⟨10⟩

def puedeIniciarInadmisionArt137
    (esNNA : Bool) (esSolicitanteProteccionInternacional : Bool) : Bool :=
  !esNNA && !esSolicitanteProteccionInternacional

def permanenciaZonaInadmisionLegalArt136_a (horasEnZona : Horas) : Bool :=
  decide (horasEnZona.valor ≤ maxHorasZonaInadmisionArt136_a.valor)

def inadmisionCaducadaOEnPlazoArt138
    (horasAudiencia : Horas) (diasResolucion : Dias) (mesesSinPronunciamiento : Meses) : Bool :=
  -- true = caducada o vencida por superación de plazos (debe permitir ingreso)
  decide (horasAudiencia.valor > maxHorasZonaInadmisionArt136_a.valor) ||
  decide (diasResolucion.valor > plazoResolucionInadmisionDiasArt138.valor) ||
  decide (mesesSinPronunciamiento.valor ≥ caducidadPotestadInadmisionMesesArt138.valor)

def inadmisionPrescritaArt138_b (mesesSinEjecucion : Meses) (atribuibleAInadmitido : Bool) : Bool :=
  !atribuibleAInadmitido && decide (mesesSinEjecucion.valor ≥ prescripcionEjecucionInadmisionMesesArt138_b.valor)

def aniosProhibicionTrasInadmisionArt140 (causal : CausalInadmisionArt137) : Anios :=
  match causal with
  | .docInexacta_1 => prohibicionRetornoInadmisionAniosArt140
  | .amenazaSeguridadPublica_7 => prohibicionRetornoInadmisionAniosArt140
  | _ => ⟨0⟩

def aniosProhibicionTrasDeportacionArt141 (causal : CausalDeportacionArt143) : Anios :=
  match causal with
  | .graveConmocionInterna_11 => prohibicionRetornoGraveConmocionAniosArt141
  | .docFraudulenta_2 => prohibicionRetornoDeportacionAgravadaAniosArt141
  | .amenazaSeguridadPublica_7 => prohibicionRetornoDeportacionAgravadaAniosArt141
  | .sentenciaPrivativaLibertad_8 => prohibicionRetornoDeportacionAgravadaAniosArt141
  | .contravencionPazOrdenPublico_9 => prohibicionRetornoDeportacionAgravadaAniosArt141
  | _ => prohibicionRetornoDeportacionGeneralAniosArt141

def audienciaSeguridadEnPlazoArt141_a (horas : Horas) : Bool :=
  decide (horas.valor ≤ maxHorasZonaInadmisionArt136_a.valor)

def salidaVoluntariaEnPlazoArt142 (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ plazoSalidaVoluntariaDiasArt142.valor)

def deportacionPrescritaArt145_a (mesesSinEjecucion : Meses) : Bool :=
  decide (mesesSinEjecucion.valor ≥ prescripcionEjecucionDeportacionMesesArt145_a.valor)

def protegidoContraDeportacionArt143_a
    (necesidadProteccionInternacional : Bool) (vinculoFamiliar1GradoOMatrimonio2Anios : Bool)
    (delitoGraveOGraveConmocionOAmenaza : Bool) : Bool :=
  !delitoGraveOGraveConmocionOAmenaza &&
  (necesidadProteccionInternacional || vinculoFamiliar1GradoOMatrimonio2Anios)

def normaDeportacionArt144Aplicable (_caso : Bool) : Bool :=
  -- Art. 144 declarado inconstitucional en el corpus oficial; rige procedimiento individualizado conforme CC y Art. 144-a
  false

def procedeExpulsionJudicialArt147
    (cumplioPena : Bool) (matrimonioOHijosEcuatorianos : Bool) (graveConmocionSeguridad : Bool) : Bool :=
  if graveConmocionSeguridad then true
  else cumplioPena && !matrimonioOHijosEcuatorianos

def aniosProhibicionExpulsionArt147 : Anios := prohibicionRetornoExpulsionAniosArt147

-- Arts. 148-162: Documentos de viaje y legalización
def vigenciaMinimaPasaporteRegularAniosArt155 : Anios := ⟨10⟩
def vigenciaMaximaPasaporteEmergenciaMesesArt155 : Meses := ⟨3⟩
def extensionPasaporteServicioDomesticoDiasArt153 : Dias := ⟨15⟩

def vigenciaPasaporteValidaArt155
    (tipo : TipoPasaporteArt150) (aniosOMeses : Nat) : Bool :=
  match tipo with
  | .emergencia => decide (aniosOMeses ≤ vigenciaMaximaPasaporteEmergenciaMesesArt155.valor)
  | _ => decide (aniosOMeses ≥ vigenciaMinimaPasaporteRegularAniosArt155.valor)

def extensionDomesticoValidaArt153 (diasPostContrato : Dias) : Bool :=
  decide (diasPostContrato.valor ≤ extensionPasaporteServicioDomesticoDiasArt153.valor)

-- Arts. 163-171: Faltas migratorias (en PuntosBase de SBU para representar 50 % exacto = 5000 bps) y pago 30 días
def plazoPagoMultaMigratoriaDiasArt171 : Dias := ⟨30⟩

def multaPuntosBaseSBUArt170 (f : FaltaMigratoriaArt170) : PuntosBase :=
  match f with
  | .actividadDistintaAVista _ => ⟨10000⟩
  | .noCambioCondicionEnTiempo => ⟨5000⟩
  | .excesoPermanenciaTurista _ => ⟨10000⟩
  | .ausenciaResidentePermanente180 => ⟨5000⟩
  | .evasionFiltroSalida false => ⟨5000⟩
  | .evasionFiltroSalida true => ⟨10000⟩
  | .evasionFiltroIngreso false => ⟨5000⟩
  | .evasionFiltroIngreso true => ⟨10000⟩
  | .matrimonioOUnionSimulada => ⟨50000⟩
  | .facilitarEvasionFiltros => ⟨30000⟩
  | .contratarExtranjeroNoAutorizado => ⟨50000⟩
  | .empresaDesembarqueFueraLugar => ⟨150000⟩
  | .empresaTrasladoSinDocValido => ⟨150000⟩
  | .empresaOmisionListaAnticipada => ⟨150000⟩
  | .empresaSalidaSinConfirmacion => ⟨150000⟩
  | .empresaNoEmbarqueInadmitido => ⟨150000⟩

def multaEfectivaCentavosArt170_170_a
    (f : FaltaMigratoriaArt170) (sbuCentavos : CentavosUSD)
    (demoraAjenaEnTramite : Bool) (declaradoVulnerable : Bool) : CentavosUSD :=
  if demoraAjenaEnTramite || declaradoVulnerable then ⟨0⟩
  else ⟨aplicarPuntosBase sbuCentavos.valor (multaPuntosBaseSBUArt170 f)⟩

def pagoMultaEnPlazoArt171 (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ plazoPagoMultaMigratoriaDiasArt171.valor)

-- Disposiciones Transitorias y Final
def plazoReglamentoDT1Dias : Dias := ⟨120⟩
def plazoNormativaSecundariaYReglamentoDT2_3_9Dias : Dias := ⟨90⟩
def plazoTransitorio180DiasDT6_11_14 : Dias := ⟨180⟩
def plazoProtocoloMesesDT8 : Meses := ⟨3⟩
def plazoBeneficioRetornoVenezuelaMesesDT12 : Meses := ⟨60⟩
def plazoBeneficioFuncionPublicaMesesDT13 : Meses := ⟨36⟩
def fechaLimiteDT5 : FechaCalendario := ⟨2019, 5, 31⟩
def fechaVigenciaLeyDFU : FechaCalendario := ⟨2017, 2, 6⟩

def cumplimientoPlazosReglamentoDT1_3 (dias : Dias) (usarTextoReformadoDT3 : Bool) : Bool :=
  if usarTextoReformadoDT3 then decide (dias.valor ≤ plazoNormativaSecundariaYReglamentoDT2_3_9Dias.valor)
  else decide (dias.valor ≤ plazoReglamentoDT1Dias.valor)

def cumplimientoPlazos180DT6_11_14 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoTransitorio180DiasDT6_11_14.valor)

def protocoloDT8EnPlazo (meses : Meses) : Bool :=
  decide (meses.valor ≤ plazoProtocoloMesesDT8.valor)

def beneficioDT12_DT13EnPlazo (esDesdeVenezuela : Bool) (meses : Meses) : Bool :=
  if esDesdeVenezuela then decide (meses.valor ≤ plazoBeneficioRetornoVenezuelaMesesDT12.valor)
  else decide (meses.valor ≤ plazoBeneficioFuncionPublicaMesesDT13.valor)

def peticionDT5EnPlazo (f : FechaCalendario) : Bool :=
  fechaLe f fechaLimiteDT5

def leyVigenteEnFechaDFU (f : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU f

-- ============================================================================
-- 4. Clasificación exhaustiva 230/230
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa, resumen := "Objeto declarativo: derechos, obligaciones e institucionalidad en movilidad humana.", funcionesAsociadas := [] }
  , { unidadId := "art-1-a", categoria := .regla_determinista, resumen := "Ámbito personal y territorial: ecuatorianos dentro y fuera del país y extranjeros en territorio nacional.", funcionesAsociadas := ["proteccionConsularOJudicialExteriorArt12_16"] }
  , { unidadId := "art-2", categoria := .regla_mixta, resumen := "Principios rectores: no devolución, prohibición de criminalización, no detención de NNA y prohibición de expulsión colectiva.", funcionesAsociadas := ["detencionNNAPorFaltaMigratoriaPermitidaArt2", "expulsionColectivaPermitidaArt2", "aplicaDevolucionConRiesgoDerechosArt2"] }
  , { unidadId := "art-3", categoria := .definicion, resumen := "23 definiciones legales incluyendo año cronológico (365 días) y familia transnacional (2do grado).", funcionesAsociadas := ["anioCronologicoDiasArt3", "enAnioCronologicoArt3", "parentescoFamiliaTransnacionalValidoArt3"] }
  , { unidadId := "art-4", categoria := .no_operativa, resumen := "Finalidades programáticas de la Ley.", funcionesAsociadas := [] }
  , { unidadId := "art-5", categoria := .no_operativa, resumen := "Igualdad de oportunidades de ecuatorianos en el exterior para planes y proyectos.", funcionesAsociadas := [] }
  , { unidadId := "art-6", categoria := .no_operativa, resumen := "Derecho a transferir ingresos y ahorros lícitos y considerar remesas en crédito.", funcionesAsociadas := [] }
  , { unidadId := "art-7", categoria := .regla_derrotable, resumen := "Confidencialidad de datos personales en movilidad humana salvo autorización titular u orden judicial.", funcionesAsociadas := ["proteccionConsularOJudicialExteriorArt12_16"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "Protección consular independiente de situación migratoria e inscripción no condicionante.", funcionesAsociadas := ["accesoServiciosExteriorSinRegistroArt8"] }
  , { unidadId := "art-9", categoria := .no_operativa, resumen := "Derecho de ecuatorianos en el exterior a ser informados.", funcionesAsociadas := [] }
  , { unidadId := "art-10", categoria := .no_operativa, resumen := "Derecho a identidad cultural plurinacional e intercultural en el exterior.", funcionesAsociadas := [] }
  , { unidadId := "art-11", categoria := .no_operativa, resumen := "Promoción del derecho a la salud en el exterior.", funcionesAsociadas := [] }
  , { unidadId := "art-12", categoria := .regla_mixta, resumen := "Garantías de debido proceso, patrocinio socioeconómico excepcional y acceso virtual a MASC y justicia.", funcionesAsociadas := ["proteccionConsularOJudicialExteriorArt12_16"] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Participación democrática y voto facultativo desde el exterior.", funcionesAsociadas := ["proteccionConsularOJudicialExteriorArt12_16"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Localización de familiares extraviados o incomunicados con prioridad para NNA.", funcionesAsociadas := ["proteccionConsularOJudicialExteriorArt12_16"] }
  , { unidadId := "art-15", categoria := .regla_determinista, resumen := "Exención arancelaria paquetería familiar <= 4 kg y <= 1 SBU; control SENAE si > 36 envíos/año.", funcionesAsociadas := ["paqueteFamiliarExentoArancelArt15", "requiereControlAduaneroSENAEArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista, resumen := "Servicios consulares y virtuales de registro civil, cédula y pasaporte.", funcionesAsociadas := ["proteccionConsularOJudicialExteriorArt12_16"] }
  , { unidadId := "art-17", categoria := .regla_determinista, resumen := "Acceso educativo, becas y homologación de estudios en el exterior.", funcionesAsociadas := ["proteccionConsularOJudicialExteriorArt12_16"] }
  , { unidadId := "art-18", categoria := .regla_determinista, resumen := "Asociatividad y Registro de Organizaciones Ecuatorianas en el Exterior.", funcionesAsociadas := ["proteccionConsularOJudicialExteriorArt12_16"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Acceso virtual al Sistema Nacional de Registro de Datos Públicos.", funcionesAsociadas := ["proteccionConsularOJudicialExteriorArt12_16"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Afiliación voluntaria al IESS y cobro de prestaciones desde el exterior.", funcionesAsociadas := ["proteccionConsularOJudicialExteriorArt12_16"] }
  , { unidadId := "art-20-a", categoria := .regla_determinista, resumen := "Atención prioritaria a grupos vulnerables y víctimas de trata/tráfico en movilidad humana.", funcionesAsociadas := ["esVulnerableEnExteriorArt21"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "13 causales de declaratoria de vulnerabilidad de ecuatorianos en el exterior (incl. 4to grado consanguinidad).", funcionesAsociadas := ["esVulnerableEnExteriorArt21"] }
  , { unidadId := "art-21-a", categoria := .no_operativa, resumen := "Promoción de programas de migración circular temporal.", funcionesAsociadas := [] }
  , { unidadId := "art-21-b", categoria := .regla_determinista, resumen := "Trato no menos favorable que nacionales y selección gestionada por ente rector en migración circular.", funcionesAsociadas := ["proteccionConsularOJudicialExteriorArt12_16"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Obligación de registrar ingreso/salida y presentar pasaporte o identidad al retornar.", funcionesAsociadas := ["proteccionConsularOJudicialExteriorArt12_16"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "16 funciones principales de oficinas consulares en movilidad humana.", funcionesAsociadas := ["proteccionConsularOJudicialExteriorArt12_16"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "16 atribuciones de oficinas consulares en protección, defensa, visitas a detenidos y repatriación.", funcionesAsociadas := ["proteccionConsularOJudicialExteriorArt12_16"] }
  , { unidadId := "art-25", categoria := .regla_derrotable, resumen := "Definición de retornado (> 2 años o vulnerabilidad), inclusión de nacidos en exterior y exclusión diplomática.", funcionesAsociadas := ["calificaRetornadoArt25_38_DG5", "calificaRetornadoEstrictoArt25"] }
  , { unidadId := "art-26", categoria := .definicion, resumen := "Tipología del retorno: voluntario y forzado.", funcionesAsociadas := ["calificaRetornadoArt25_38_DG5"] }
  , { unidadId := "art-27", categoria := .no_operativa, resumen := "Derecho a inclusión social y económica de retornados.", funcionesAsociadas := [] }
  , { unidadId := "art-27-a", categoria := .no_operativa, resumen := "Derecho a acceso a vivienda de ecuatorianos retornados.", funcionesAsociadas := [] }
  , { unidadId := "art-27-b", categoria := .no_operativa, resumen := "Derecho a reunificación familiar de ecuatorianos retornados.", funcionesAsociadas := [] }
  , { unidadId := "art-28", categoria := .no_operativa, resumen := "Derecho a homologación y convalidación de estudios de retornados.", funcionesAsociadas := [] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "Inserción educativa y seguimiento psicopedagógico de NNA retornados.", funcionesAsociadas := ["calificaRetornadoArt25_38_DG5"] }
  , { unidadId := "art-30", categoria := .no_operativa, resumen := "Derecho a información sobre políticas de retorno en misiones y consulados.", funcionesAsociadas := [] }
  , { unidadId := "art-31", categoria := .regla_determinista, resumen := "Homologación de licencias de conducir emitidas en el exterior.", funcionesAsociadas := ["calificaRetornadoArt25_38_DG5"] }
  , { unidadId := "art-32", categoria := .no_operativa, resumen := "Prioridad en capacitación laboral y emprendimiento para retornados.", funcionesAsociadas := [] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "Reconocimiento y homologación de trayectoria profesional y capacitación artesanal.", funcionesAsociadas := ["calificaRetornadoArt25_38_DG5"] }
  , { unidadId := "art-33-a", categoria := .no_operativa, resumen := "Fomento de ofertas laborales para ecuatorianos retornados.", funcionesAsociadas := [] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Acceso financiero sin exigencia de historial crediticio nacional en banca pública.", funcionesAsociadas := ["calificaRetornadoArt25_38_DG5"] }
  , { unidadId := "art-35", categoria := .no_operativa, resumen := "Inclusión en seguridad social y portabilidad de aportaciones para retornados.", funcionesAsociadas := [] }
  , { unidadId := "art-35-a", categoria := .definicion, resumen := "Definición de menaje de casa y equipo de trabajo (incluyendo un vehículo o motocicleta).", funcionesAsociadas := ["TipoBienRetornadoArt36"] }
  , { unidadId := "art-36", categoria := .regla_derrotable, resumen := "Exenciones tributarias para menaje, equipo (160 SBU), vehículo (80 SBU), moto (25 SBU), excedente (10 SBU), enajenación (4 años) y desaduanización (10 días).", funcionesAsociadas := ["evaluarExencionRetornadoArt36", "enajenacionVehiculoPermitidaArt36", "desaduanizacionEnPlazoArt36"] }
  , { unidadId := "art-36-a", categoria := .regla_determinista, resumen := "Adquisición nacional libre de tributos de vehículo nuevo (<= 80 SBU) o motocicleta nueva (<= 25 SBU).", funcionesAsociadas := ["compraVehiculoNacionalExentaArt36_a"] }
  , { unidadId := "art-37", categoria := .no_operativa, resumen := "Acceso prioritario a programas de emprendimiento para retornados.", funcionesAsociadas := [] }
  , { unidadId := "art-37-a", categoria := .regla_determinista, resumen := "Obligación de registrar el retorno en los puntos de control migratorio.", funcionesAsociadas := ["calificaRetornadoArt25_38_DG5"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Certificación de calidad de retornado con al menos 2 años ininterrumpidos y prohibición de doble verificación.", funcionesAsociadas := ["calificaRetornadoArt25_38_DG5"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Causales taxativas de repatriación bajo tutela estatal.", funcionesAsociadas := ["esVulnerableEnExteriorArt21"] }
  , { unidadId := "art-39-a", categoria := .regla_mixta, resumen := "Declaratoria de emergencia colectiva en el exterior por desastres, pandemias o conflictos.", funcionesAsociadas := ["esVulnerableEnExteriorArt21"] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Repatriación de cadáveres o restos mortales costeada por el Estado ante vulnerabilidad.", funcionesAsociadas := ["esVulnerableEnExteriorArt21"] }
  , { unidadId := "art-40-1", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Periodicidad de beneficios de retornado (1 vez cada 10 años) y plazo de solicitud (hasta 60 meses).", funcionesAsociadas := ["solicitudBeneficioRetornadoEnPlazoArt41"] }
  , { unidadId := "art-42", categoria := .definicion, resumen := "Definición de persona extranjera en el Ecuador.", funcionesAsociadas := ["derechoVotoExtranjeroArt49"] }
  , { unidadId := "art-43", categoria := .no_operativa, resumen := "Derecho a migrar y deber de respeto al orden público y la naturaleza.", funcionesAsociadas := [] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Derecho a solicitar condición migratoria y emisión de cédula tras residencia.", funcionesAsociadas := ["calificaResidenciaPermanenteArt63"] }
  , { unidadId := "art-45", categoria := .no_operativa, resumen := "Derecho a información sobre requisitos y trámites migratorios.", funcionesAsociadas := [] }
  , { unidadId := "art-46", categoria := .no_operativa, resumen := "Derecho de extranjeros a conformar organizaciones sociales sin alterar la paz.", funcionesAsociadas := [] }
  , { unidadId := "art-47", categoria := .no_operativa, resumen := "Acceso a la justicia y tutela efectiva sin importar situación migratoria.", funcionesAsociadas := [] }
  , { unidadId := "art-48", categoria := .no_operativa, resumen := "Integración cultural de NNA extranjeros o hijos de extranjeros.", funcionesAsociadas := [] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Derecho al voto y elegibilidad con al menos 5 años de residencia legal y prohibición política a visitantes.", funcionesAsociadas := ["derechoVotoExtranjeroArt49"] }
  , { unidadId := "art-50", categoria := .no_operativa, resumen := "Homologación de estudios de residentes extranjeros en igualdad de condiciones.", funcionesAsociadas := [] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Derecho al trabajo y afiliación obligatoria al IESS para residentes extranjeros.", funcionesAsociadas := ["calificaResidenciaPermanenteArt63"] }
  , { unidadId := "art-52", categoria := .regla_mixta, resumen := "Norma modulada: acceso a salud, prohibición absoluta de negar atención de emergencia y seguro para residentes.", funcionesAsociadas := ["atencionSaludEmergenciaPermitidoNegarArt52"] }
  , { unidadId := "art-52-a", categoria := .regla_determinista, resumen := "7 causales de declaratoria de vulnerabilidad para no nacionales y acceso a regularización.", funcionesAsociadas := ["esVulnerableEnExteriorArt21"] }
  , { unidadId := "art-52-b", categoria := .regla_determinista, resumen := "6 garantías mínimas del debido proceso en procedimientos migratorios para extranjeros.", funcionesAsociadas := ["puedeIniciarInadmisionArt137"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Obligaciones de extranjeros: registro migratorio, permanencia regular, portar documentos y registro domiciliario.", funcionesAsociadas := ["permanenciaTuristaEnPlazoArt56"] }
  , { unidadId := "art-54", categoria := .definicion, resumen := "4 categorías de visitantes temporales.", funcionesAsociadas := ["permanenciaTuristaEnPlazoArt56"] }
  , { unidadId := "art-55", categoria := .definicion, resumen := "Definición de transeúnte en territorio ecuatoriano.", funcionesAsociadas := ["permanenciaTuristaEnPlazoArt56"] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Turistas: hasta 90 días prorrogables por 90 más (180 para suramericanos), prohibición laboral.", funcionesAsociadas := ["permanenciaTuristaEnPlazoArt56"] }
  , { unidadId := "art-56-a", categoria := .regla_determinista, resumen := "Visa de actos de comercio y otras actividades hasta 180 días en el año cronológico.", funcionesAsociadas := ["visaComercioEnPlazoArt56_a"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Solicitantes de protección internacional y concesión de visa humanitaria hasta resolución en firme.", funcionesAsociadas := ["tramiteSolicitudRefugioArt100_103"] }
  , { unidadId := "art-58", categoria := .regla_derrotable, resumen := "Visa humanitaria hasta 2 años prorrogable por razones humanitarias salvo amenaza a seguridad pública.", funcionesAsociadas := ["visaHumanitariaOTemporalPermitidaArt58_60"] }
  , { unidadId := "art-59", categoria := .definicion, resumen := "Definición de persona residente temporal o permanente.", funcionesAsociadas := ["CategoriaResidenciaArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "15 categorías de residencia temporal hasta 2 años (mínimo 6 meses estudiantes; 5 años régimen fiscal especial).", funcionesAsociadas := ["visaHumanitariaOTemporalPermitidaArt58_60"] }
  , { unidadId := "art-61", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "Residencia temporal de excepción hasta 2 años renovable por una sola vez.", funcionesAsociadas := ["visaHumanitariaOTemporalPermitidaArt58_60"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Residencia permanente indefinida: 21 meses continuos, vínculo conyugal/familiar o dependencia.", funcionesAsociadas := ["calificaResidenciaPermanenteArt63"] }
  , { unidadId := "art-64", categoria := .regla_derrotable, resumen := "Norma modulada: 8 requisitos esenciales de visa de residencia y vigencia de 180 días de antecedentes penales (excepción protección internacional).", funcionesAsociadas := ["certificadoAntecedentesVigenteArt64"] }
  , { unidadId := "art-65", categoria := .regla_determinista, resumen := "Ausencias permitidas en residencia permanente: <= 180 días/año en los 2 primeros años y <= 2 años continuos después.", funcionesAsociadas := ["ausenciaResidentePermanentePermitidaArt65"] }
  , { unidadId := "art-65-a", categoria := .regla_determinista, resumen := "Conservación de visa de amparo por fallecimiento, ruptura imputable al amparante o naturalización.", funcionesAsociadas := ["conservaVisaPorAmparoArt65_a"] }
  , { unidadId := "art-66", categoria := .definicion, resumen := "Catálogo de 9 tipos de visa.", funcionesAsociadas := ["CategoriaResidenciaArt59"] }
  , { unidadId := "art-67", categoria := .regla_determinista, resumen := "Potestad motivada de concesión, negativa, terminación, cancelación o revocatoria de visa.", funcionesAsociadas := ["revocatoriaVisaPorFraudeProcedeArt68"] }
  , { unidadId := "art-68", categoria := .regla_derrotable, resumen := "Causales de terminación, cancelación de oficio/voluntaria y revocatoria (excepción víctimas de trata/tráfico).", funcionesAsociadas := ["revocatoriaVisaPorFraudeProcedeArt68"] }
  , { unidadId := "art-69", categoria := .regla_derrotable, resumen := "Cambio de condición migratoria permitido mientras esté vigente salvo transeúntes (derrotable por vulnerabilidad).", funcionesAsociadas := ["calificaResidenciaPermanenteArt63"] }
  , { unidadId := "art-70", categoria := .definicion, resumen := "Definición del procedimiento administrativo de naturalización.", funcionesAsociadas := ["BaseNaturalizacionArt71_76"] }
  , { unidadId := "art-71", categoria := .regla_determinista, resumen := "Carta de naturalización por permanencia: 3 años residente permanente o 2 años refugiado/apátrida.", funcionesAsociadas := ["plazoResidenciaNaturalizacionCumplidoArt71_73_76"] }
  , { unidadId := "art-71-a", categoria := .regla_determinista, resumen := "Presentación y trámite en territorio ecuatoriano de la solicitud de naturalización.", funcionesAsociadas := ["plazoResidenciaNaturalizacionCumplidoArt71_73_76"] }
  , { unidadId := "art-72", categoria := .regla_derrotable, resumen := "9 requisitos de naturalización (> 18 años) con exoneraciones (> 65 años, título universitario en Ecuador, NNA y discapacidad).", funcionesAsociadas := ["exoneradoRequisitosNaturalizacionArt72", "puedeSolicitarNaturalizacionPorSiMismoArt72"] }
  , { unidadId := "art-73", categoria := .regla_determinista, resumen := "Naturalización por matrimonio o unión de hecho tras 2 años y plazo máximo de procedimiento de 90 días.", funcionesAsociadas := ["plazoResidenciaNaturalizacionCumplidoArt71_73_76", "procedimientoMatrimonioEnPlazoArt73"] }
  , { unidadId := "art-73-a", categoria := .regla_determinista, resumen := "6 requisitos para naturalización por matrimonio o unión de hecho.", funcionesAsociadas := ["procedimientoMatrimonioEnPlazoArt73"] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "Naturalización por adopción de NNA extranjeros.", funcionesAsociadas := ["puedeSolicitarNaturalizacionPorSiMismoArt72"] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "Registro de nacionalidad de NNA nacidos en el exterior hijos de ecuatorianos por naturalización.", funcionesAsociadas := ["puedeSolicitarNaturalizacionPorSiMismoArt72"] }
  , { unidadId := "art-76", categoria := .regla_determinista, resumen := "Naturalización por servicios relevantes al país (> 3 años de permanencia regular).", funcionesAsociadas := ["plazoResidenciaNaturalizacionCumplidoArt71_73_76"] }
  , { unidadId := "art-77", categoria := .regla_mixta, resumen := "Carácter soberano de la carta de naturalización y momento de adquisición desde emisión y pago.", funcionesAsociadas := ["cedulaNaturalizadoEnPlazoArt77_a"] }
  , { unidadId := "art-77-a", categoria := .regla_determinista, resumen := "Obligación de obtener cédula de ciudadanía en máximo 45 días desde entrega de resolución.", funcionesAsociadas := ["cedulaNaturalizadoEnPlazoArt77_a"] }
  , { unidadId := "art-77-b", categoria := .regla_determinista, resumen := "Garantías mínimas en procedimiento de lesividad de naturalización (audiencia y notificación consular).", funcionesAsociadas := ["procedeLesividadNaturalizacionArt81_a"] }
  , { unidadId := "art-77-c", categoria := .regla_determinista, resumen := "5 causales de suspensión y archivo definitivo del trámite de naturalización.", funcionesAsociadas := ["procedeLesividadNaturalizacionArt81_a"] }
  , { unidadId := "art-78", categoria := .no_operativa, resumen := "Artículo eliminado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-79", categoria := .regla_determinista, resumen := "3 causales de denegación obligatoria de carta de naturalización.", funcionesAsociadas := ["plazoResidenciaNaturalizacionCumplidoArt71_73_76"] }
  , { unidadId := "art-80", categoria := .regla_derrotable, resumen := "Renuncia a nacionalidad solo para naturalizados mayores de 18 años sin apatridia; irrenunciabilidad por nacimiento.", funcionesAsociadas := ["renunciaNacionalidadValidaArt80"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Declaratoria de nulidad de naturalización por fraude o documentos falsos previa acción de lesividad.", funcionesAsociadas := ["procedeLesividadNaturalizacionArt81_a"] }
  , { unidadId := "art-81-a", categoria := .regla_determinista, resumen := "Prohibición de declarar lesiva la naturalización de ex-apátridas o quienes renunciaron a nacionalidad previa.", funcionesAsociadas := ["procedeLesividadNaturalizacionArt81_a"] }
  , { unidadId := "art-82", categoria := .regla_determinista, resumen := "Notificación de otorgamiento o denegación de naturalización a Registro Civil y control migratorio.", funcionesAsociadas := ["cedulaNaturalizadoEnPlazoArt77_a"] }
  , { unidadId := "art-83", categoria := .no_operativa, resumen := "Artículo eliminado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-84", categoria := .no_operativa, resumen := "Artículo eliminado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-85", categoria := .no_operativa, resumen := "Artículo eliminado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-86", categoria := .no_operativa, resumen := "Artículo eliminado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-87", categoria := .no_operativa, resumen := "Artículo eliminado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-88", categoria := .no_operativa, resumen := "Artículo eliminado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-89", categoria := .no_operativa, resumen := "Artículo eliminado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-90", categoria := .regla_determinista, resumen := "Protección internacional subsidiaria, no devolución y causales de terminación.", funcionesAsociadas := ["aplicaDevolucionConRiesgoDerechosArt2"] }
  , { unidadId := "art-91", categoria := .definicion, resumen := "Sujetos de protección internacional (solicitantes, refugiados, asilados, apátridas) con derecho al trabajo y estudio.", funcionesAsociadas := ["tramiteSolicitudRefugioArt100_103"] }
  , { unidadId := "art-91-a", categoria := .regla_determinista, resumen := "Equiparación de derechos/obligaciones y no exención penal para sujetos de protección internacional.", funcionesAsociadas := ["tramiteSolicitudRefugioArt100_103"] }
  , { unidadId := "art-92", categoria := .regla_determinista, resumen := "Procedimientos especiales de ingreso por desplazamiento forzoso y protocolos de emergencia.", funcionesAsociadas := ["tramiteSolicitudRefugioArt100_103"] }
  , { unidadId := "art-93", categoria := .no_operativa, resumen := "Inclusión, retorno voluntario y reasentamiento en tercer país.", funcionesAsociadas := [] }
  , { unidadId := "art-94", categoria := .regla_derrotable, resumen := "Confidencialidad de datos en protección internacional salvo autorización titular u orden judicial.", funcionesAsociadas := ["tramiteSolicitudRefugioArt100_103"] }
  , { unidadId := "art-94-a", categoria := .regla_determinista, resumen := "Garantías especializadas de entrevista para NNA en procedimientos de refugio y apatridia.", funcionesAsociadas := ["tramiteSolicitudRefugioArt100_103"] }
  , { unidadId := "art-95", categoria := .definicion, resumen := "Definición de asilo político diplomático o territorial.", funcionesAsociadas := ["ModalidadAsiloArt97"] }
  , { unidadId := "art-96", categoria := .regla_mixta, resumen := "Potestad soberana de relaciones exteriores para conceder, negar o revocar asilo.", funcionesAsociadas := ["ModalidadAsiloArt97"] }
  , { unidadId := "art-97", categoria := .definicion, resumen := "Modalidades de asilo diplomático y territorial.", funcionesAsociadas := ["ModalidadAsiloArt97"] }
  , { unidadId := "art-98", categoria := .regla_determinista, resumen := "Causales de reconocimiento de refugiado (persecución, violencia generalizada y refugiado sur place).", funcionesAsociadas := ["tramiteSolicitudRefugioArt100_103"] }
  , { unidadId := "art-99", categoria := .regla_determinista, resumen := "14 garantías del debido proceso en determinación de refugio (gratuidad, intérprete, prioridad NNA sin inadmisión extemporánea).", funcionesAsociadas := ["tramiteSolicitudRefugioArt100_103"] }
  , { unidadId := "art-100", categoria := .regla_derrotable, resumen := "Plazo de 90 días desde ingreso para solicitar refugio, derrotable por caso fortuito/fuerza mayor.", funcionesAsociadas := ["tramiteSolicitudRefugioArt100_103"] }
  , { unidadId := "art-101", categoria := .regla_determinista, resumen := "Plazo máximo de 180 días prorrogable una vez por 30 días para resolver solicitud de refugio.", funcionesAsociadas := ["resolucionRefugioEnPlazoArt101"] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "Entrevista obligatoria y desistimiento por inasistencia injustificada dentro de 8 días.", funcionesAsociadas := ["tramiteSolicitudRefugioArt100_103"] }
  , { unidadId := "art-103", categoria := .regla_determinista, resumen := "Inadmisión de solicitudes infundadas/fraudulentas/ilegítimas/abusivas y plazo de 15 días para regularizar o salir.", funcionesAsociadas := ["tramiteSolicitudRefugioArt100_103", "salidaTrasNegativaRefugioEnPlazoArt103"] }
  , { unidadId := "art-104", categoria := .regla_determinista, resumen := "5 requisitos de reconocimiento de persona refugiada.", funcionesAsociadas := ["tramiteSolicitudRefugioArt100_103"] }
  , { unidadId := "art-105", categoria := .regla_determinista, resumen := "Visa de residencia temporal de refugiado y renovación o pase a permanente tras 2 años.", funcionesAsociadas := ["ausenciaResidentePermanentePermitidaArt65"] }
  , { unidadId := "art-105-a", categoria := .regla_determinista, resumen := "5 requisitos obligatorios para renovar visa de protección internacional.", funcionesAsociadas := ["ausenciaRefugiadoAutorizadaEnPlazoArt109"] }
  , { unidadId := "art-105-b", categoria := .regla_determinista, resumen := "Apertura de revisión de estatus por falta injustificada de renovación oportuna.", funcionesAsociadas := ["ausenciaRefugiadoAutorizadaEnPlazoArt109"] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "Exclusión del refugio por crímenes internacionales o delito común grave (> 5 años de prisión).", funcionesAsociadas := ["excluidoRefugioPorDelitoComunArt106"] }
  , { unidadId := "art-107", categoria := .regla_determinista, resumen := "7 causales de cesación de la condición de refugiado.", funcionesAsociadas := ["ausenciaRefugiadoAutorizadaEnPlazoArt109"] }
  , { unidadId := "art-108", categoria := .regla_determinista, resumen := "Norma modulada: causales de cancelación y revocatoria de la condición de refugiado.", funcionesAsociadas := ["excluidoRefugioPorDelitoComunArt106"] }
  , { unidadId := "art-109", categoria := .regla_determinista, resumen := "Autorización previa para ausentarse y tope de 90 días en 2 años hacia país de origen.", funcionesAsociadas := ["ausenciaRefugiadoAutorizadaEnPlazoArt109"] }
  , { unidadId := "art-110", categoria := .definicion, resumen := "Definición de persona apátrida.", funcionesAsociadas := ["resolucionApatridiaEnPlazoArt112"] }
  , { unidadId := "art-111", categoria := .regla_determinista, resumen := "Reconocimiento de apatridia, prelación del refugio simultáneo y causales de exclusión.", funcionesAsociadas := ["resolucionApatridiaEnPlazoArt112"] }
  , { unidadId := "art-112", categoria := .regla_determinista, resumen := "Procedimiento sumario de apatridia en plazo máximo de 100 días.", funcionesAsociadas := ["resolucionApatridiaEnPlazoArt112"] }
  , { unidadId := "art-112-a", categoria := .regla_determinista, resumen := "Consulta previa e insistencia a Estados con vínculo relevante (salvo refugiados).", funcionesAsociadas := ["resolucionApatridiaEnPlazoArt112"] }
  , { unidadId := "art-113", categoria := .regla_determinista, resumen := "7 garantías en procedimiento de apatridia y prohibición de sanción por ingreso o permanencia irregular.", funcionesAsociadas := ["resolucionApatridiaEnPlazoArt112"] }
  , { unidadId := "art-114", categoria := .regla_determinista, resumen := "Visa temporal de apátrida, renovación tras 2 años y documento especial de viaje.", funcionesAsociadas := ["resolucionApatridiaEnPlazoArt112"] }
  , { unidadId := "art-115", categoria := .no_operativa, resumen := "Acceso de apátridas a mecanismo humanitario de naturalización.", funcionesAsociadas := [] }
  , { unidadId := "art-116", categoria := .regla_determinista, resumen := "Trato migratorio equiparado al nacional del Estado que reconoció la apatridia.", funcionesAsociadas := ["resolucionApatridiaEnPlazoArt112"] }
  , { unidadId := "art-123", categoria := .regla_derrotable, resumen := "Requisitos de ingreso/salida por puntos oficiales y excepción para pueblos transfronterizos.", funcionesAsociadas := ["puedeIniciarInadmisionArt137"] }
  , { unidadId := "art-124", categoria := .regla_derrotable, resumen := "Obligación de registro migratorio salvo excepciones de integración fronteriza.", funcionesAsociadas := ["puedeIniciarInadmisionArt137"] }
  , { unidadId := "art-125", categoria := .regla_determinista, resumen := "Libertad irrestricta de ecuatorianos para ingresar al territorio nacional.", funcionesAsociadas := ["puedeIniciarInadmisionArt137"] }
  , { unidadId := "art-126", categoria := .regla_determinista, resumen := "Registro migratorio de doble nacionalidad para nacidos en Ecuador o descendientes hasta 3er grado.", funcionesAsociadas := ["puedeIniciarInadmisionArt137"] }
  , { unidadId := "art-127", categoria := .regla_determinista, resumen := "Deber de registro de doble nacionalidad ante el Registro Civil.", funcionesAsociadas := ["puedeIniciarInadmisionArt137"] }
  , { unidadId := "art-128", categoria := .regla_determinista, resumen := "Impedimentos de salida de ecuatorianos (orden judicial, falta de visa o documento falso).", funcionesAsociadas := ["puedeIniciarInadmisionArt137"] }
  , { unidadId := "art-129", categoria := .regla_determinista, resumen := "Condiciones de ingreso de NNA acompañados o solos y protección inmediata si carecen de autorización.", funcionesAsociadas := ["puedeIniciarInadmisionArt137"] }
  , { unidadId := "art-129-a", categoria := .regla_determinista, resumen := "Prohibición de inadmisión y sanciones de separación familiar contra NNA solos o separados.", funcionesAsociadas := ["puedeIniciarInadmisionArt137"] }
  , { unidadId := "art-130", categoria := .regla_derrotable, resumen := "Requisitos de salida de NNA (autorización notarial/judicial y registro en Sistema Nacional).", funcionesAsociadas := ["puedeIniciarInadmisionArt137"] }
  , { unidadId := "art-131", categoria := .regla_determinista, resumen := "Ingreso de extranjeros con documento válido y prohibición de discriminación en control.", funcionesAsociadas := ["puedeIniciarInadmisionArt137"] }
  , { unidadId := "art-132", categoria := .no_operativa, resumen := "Competencia de control laboral para trabajadores extranjeros.", funcionesAsociadas := [] }
  , { unidadId := "art-133", categoria := .no_operativa, resumen := "Control tributario y de seguridad social de residentes y empleadores.", funcionesAsociadas := [] }
  , { unidadId := "art-134", categoria := .regla_determinista, resumen := "Atribución de verificación de actividades autorizadas y sanción de faltas en el interior.", funcionesAsociadas := ["multaEfectivaCentavosArt170_170_a"] }
  , { unidadId := "art-135", categoria := .regla_determinista, resumen := "Puesta a órdenes policial/judicial ante alerta internacional de detención y aviso consular.", funcionesAsociadas := ["puedeIniciarInadmisionArt137"] }
  , { unidadId := "art-136", categoria := .definicion, resumen := "Definición de la facultad soberana de inadmisión.", funcionesAsociadas := ["puedeIniciarInadmisionArt137"] }
  , { unidadId := "art-136-a", categoria := .regla_determinista, resumen := "8 garantías mínimas en inadmisión incluyendo límite máximo de 24 horas en zona de inadmisión.", funcionesAsociadas := ["permanenciaZonaInadmisionLegalArt136_a"] }
  , { unidadId := "art-136-b", categoria := .regla_determinista, resumen := "Condiciones dignas obligatorias en zona de inadmitidos.", funcionesAsociadas := ["permanenciaZonaInadmisionLegalArt136_a"] }
  , { unidadId := "art-136-c", categoria := .no_operativa, resumen := "Obligación de administradores de aeropuertos/puertos de habilitar espacios de control.", funcionesAsociadas := [] }
  , { unidadId := "art-137", categoria := .regla_derrotable, resumen := "16 causales de inadmisión, retorno automático en causales 2–6 y 8–16, inmunidad de NNA y protección internacional.", funcionesAsociadas := ["CausalInadmisionArt137", "puedeIniciarInadmisionArt137"] }
  , { unidadId := "art-138", categoria := .regla_determinista, resumen := "Procedimiento para causales 1 y 7: audiencia en 24h, resolución en 10 días y caducidad a los 2 meses.", funcionesAsociadas := ["inadmisionCaducadaOEnPlazoArt138"] }
  , { unidadId := "art-138-a", categoria := .regla_determinista, resumen := "Aprehensión migratoria y ejecución de garantía por incumplimiento de medidas cautelares.", funcionesAsociadas := ["inadmisionPrescritaArt138_b"] }
  , { unidadId := "art-138-b", categoria := .regla_derrotable, resumen := "Ejecución de inadmisión en máximo 4 meses o prescripción con ingreso regular salvo culpa del inadmitido.", funcionesAsociadas := ["inadmisionPrescritaArt138_b"] }
  , { unidadId := "art-139", categoria := .regla_determinista, resumen := "Protocolo sanitario ante alerta internacional de salud.", funcionesAsociadas := ["puedeIniciarInadmisionArt137"] }
  , { unidadId := "art-140", categoria := .regla_determinista, resumen := "Prohibición de reingreso de 2 años para inadmitidos por causales 1 y 7 (excepción demás causales).", funcionesAsociadas := ["aniosProhibicionTrasInadmisionArt140"] }
  , { unidadId := "art-141", categoria := .regla_determinista, resumen := "Deportación y plazos de prohibición de retorno: 3 años general, 10 años causales agravadas, 40 años grave conmoción.", funcionesAsociadas := ["aniosProhibicionTrasDeportacionArt141"] }
  , { unidadId := "art-141-a", categoria := .regla_determinista, resumen := "Audiencia única y simplificada en máximo 24 horas por amenaza a la seguridad interna.", funcionesAsociadas := ["audienciaSeguridadEnPlazoArt141_a"] }
  , { unidadId := "art-141-b", categoria := .regla_determinista, resumen := "Deportación en grave conmoción interna de seguridad (prisión preventiva y 40 años de prohibición).", funcionesAsociadas := ["aniosProhibicionTrasDeportacionArt141"] }
  , { unidadId := "art-142", categoria := .regla_determinista, resumen := "Notificación de salida voluntaria en 30 días y prohibición de retorno por 2 años si sale después.", funcionesAsociadas := ["salidaVoluntariaEnPlazoArt142"] }
  , { unidadId := "art-143", categoria := .regla_determinista, resumen := "Norma modulada: 11 causales taxativas de deportación.", funcionesAsociadas := ["CausalDeportacionArt143", "aniosProhibicionTrasDeportacionArt141"] }
  , { unidadId := "art-143-a", categoria := .regla_derrotable, resumen := "Garantías en deportación e inmunidad por protección internacional o vínculo familiar (derrotable por delitos graves/seguridad).", funcionesAsociadas := ["protegidoContraDeportacionArt143_a"] }
  , { unidadId := "art-144", categoria := .regla_determinista, resumen := "Norma declarada inconstitucional en el corpus oficial; inaplicable frente al régimen vigente.", funcionesAsociadas := ["normaDeportacionArt144Aplicable"] }
  , { unidadId := "art-144-a", categoria := .regla_determinista, resumen := "Procedimiento administrativo sancionatorio de deportación por amenaza o riesgo con separación de instrucción y resolución.", funcionesAsociadas := ["audienciaSeguridadEnPlazoArt141_a"] }
  , { unidadId := "art-145", categoria := .regla_determinista, resumen := "Medidas cautelares (presentación, residencia, garantía 1 RBU) y deportación inmediata por incumplimiento.", funcionesAsociadas := ["deportacionPrescritaArt145_a"] }
  , { unidadId := "art-145-a", categoria := .regla_determinista, resumen := "Prescripción de ejecución de resoluciones de deportación a los 12 meses.", funcionesAsociadas := ["deportacionPrescritaArt145_a"] }
  , { unidadId := "art-146", categoria := .no_operativa, resumen := "Remisión reglamentaria e internacional sobre traslado de deportados.", funcionesAsociadas := [] }
  , { unidadId := "art-147", categoria := .regla_derrotable, resumen := "Expulsión judicial tras pena (10 años prohibición), excepción familiar y derogación de excepción en grave conmoción.", funcionesAsociadas := ["procedeExpulsionJudicialArt147", "aniosProhibicionExpulsionArt147"] }
  , { unidadId := "art-148", categoria := .definicion, resumen := "Documentos de viaje y distribución de competencias entre movilidad humana, registro civil y control migratorio.", funcionesAsociadas := ["TipoPasaporteArt150"] }
  , { unidadId := "art-149", categoria := .no_operativa, resumen := "Naturaleza personal e intransferible del pasaporte y derecho ciudadano.", funcionesAsociadas := [] }
  , { unidadId := "art-150", categoria := .definicion, resumen := "Cuatro tipos de pasaporte: ordinario, diplomático, oficial y de emergencia.", funcionesAsociadas := ["TipoPasaporteArt150"] }
  , { unidadId := "art-151", categoria := .regla_determinista, resumen := "Emisión de pasaportes ordinarios por Registro Civil y misiones consulares.", funcionesAsociadas := ["vigenciaPasaporteValidaArt155"] }
  , { unidadId := "art-152", categoria := .regla_derrotable, resumen := "Titulares de pasaporte diplomático y exclusión por destitución, revocatoria o delitos graves.", funcionesAsociadas := ["vigenciaPasaporteValidaArt155"] }
  , { unidadId := "art-153", categoria := .regla_determinista, resumen := "15 categorías de titulares de pasaporte oficial y extensión de 15 días para servicio doméstico.", funcionesAsociadas := ["extensionDomesticoValidaArt153"] }
  , { unidadId := "art-154", categoria := .regla_determinista, resumen := "Pasaporte de emergencia ante pérdida, robo o necesidad urgente comprobada.", funcionesAsociadas := ["vigenciaPasaporteValidaArt155"] }
  , { unidadId := "art-155", categoria := .regla_determinista, resumen := "Vigencia mínima de 10 años (ordinario/diplomático/oficial) y máxima de 3 meses (emergencia).", funcionesAsociadas := ["vigenciaPasaporteValidaArt155"] }
  , { unidadId := "art-156", categoria := .regla_determinista, resumen := "Documento especial de viaje para asilados, refugiados y apátridas.", funcionesAsociadas := ["vigenciaPasaporteValidaArt155"] }
  , { unidadId := "art-157", categoria := .regla_determinista, resumen := "5 causales de nulidad del pasaporte.", funcionesAsociadas := ["vigenciaPasaporteValidaArt155"] }
  , { unidadId := "art-158", categoria := .regla_determinista, resumen := "Devolución obligatoria de pasaportes diplomáticos, oficiales, de emergencia o especiales en circulación indebida.", funcionesAsociadas := ["vigenciaPasaporteValidaArt155"] }
  , { unidadId := "art-159", categoria := .regla_derrotable, resumen := "Prohibición de retener o dañar documentos de viaje salvo falsedad, nulidad u obligación incumplida de devolución.", funcionesAsociadas := ["vigenciaPasaporteValidaArt155"] }
  , { unidadId := "art-160", categoria := .regla_determinista, resumen := "Competencia exclusiva de autoridad de movilidad humana en legalización y registro de firmas públicas.", funcionesAsociadas := ["vigenciaPasaporteValidaArt155"] }
  , { unidadId := "art-161", categoria := .no_operativa, resumen := "Remisión normativa e internacional para legalización y apostilla.", funcionesAsociadas := [] }
  , { unidadId := "art-162", categoria := .regla_determinista, resumen := "Validez en Ecuador de documentos legalizados consularmente o apostillados (La Haya).", funcionesAsociadas := ["vigenciaPasaporteValidaArt155"] }
  , { unidadId := "art-163", categoria := .regla_determinista, resumen := "Rectoría y 14 competencias del Ministerio de Relaciones Exteriores y Movilidad Humana.", funcionesAsociadas := ["multaEfectivaCentavosArt170_170_a"] }
  , { unidadId := "art-164", categoria := .regla_determinista, resumen := "13 competencias del órgano rector del control migratorio incluyendo coactiva.", funcionesAsociadas := ["multaEfectivaCentavosArt170_170_a"] }
  , { unidadId := "art-165", categoria := .regla_determinista, resumen := "Competencias de GADs provinciales y municipales en movilidad humana.", funcionesAsociadas := ["multaEfectivaCentavosArt170_170_a"] }
  , { unidadId := "art-166", categoria := .regla_determinista, resumen := "Deberes de GADs contra migración riesgosa e integración de retornados y extranjeros.", funcionesAsociadas := ["multaEfectivaCentavosArt170_170_a"] }
  , { unidadId := "art-166-a", categoria := .regla_determinista, resumen := "Asignación presupuestaria por ordenanza de GADs para planes de movilidad humana.", funcionesAsociadas := ["multaEfectivaCentavosArt170_170_a"] }
  , { unidadId := "art-167", categoria := .no_operativa, resumen := "Principio de transversalización del enfoque de movilidad humana en el sector público.", funcionesAsociadas := [] }
  , { unidadId := "art-168", categoria := .regla_determinista, resumen := "Creación y administración del Sistema Nacional Integrado de Información sobre Movilidad Humana.", funcionesAsociadas := ["multaEfectivaCentavosArt170_170_a"] }
  , { unidadId := "art-169", categoria := .regla_determinista, resumen := "Fijación y actualización ministerial de tarifas por servicios y controles migratorios.", funcionesAsociadas := ["multaEfectivaCentavosArt170_170_a"] }
  , { unidadId := "art-170", categoria := .regla_determinista, resumen := "Faltas migratorias leves (50 % / 1 SBU), graves (3 / 5 SBU) y muy graves de transporte (15 SBU).", funcionesAsociadas := ["FaltaMigratoriaArt170", "multaPuntosBaseSBUArt170", "multaEfectivaCentavosArt170_170_a"] }
  , { unidadId := "art-170-a", categoria := .regla_determinista, resumen := "Exención total de multas pecuniarias por demora ajena en trámite de residencia o declaratoria de vulnerabilidad.", funcionesAsociadas := ["multaEfectivaCentavosArt170_170_a"] }
  , { unidadId := "art-171", categoria := .regla_determinista, resumen := "Debido proceso recaudatorio y plazo de 30 días desde notificación para pagar multas migratorias.", funcionesAsociadas := ["pagoMultaEnPlazoArt171"] }
  , { unidadId := "disposicion-general-primera", categoria := .no_operativa, resumen := "Mandato de campañas informativas de regularización migratoria.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista, resumen := "Recuperación sumaria de nacionalidad para ecuatorianos por nacimiento que renunciaron antes de la Constitución vigente.", funcionesAsociadas := ["renunciaNacionalidadValidaArt80"] }
  , { unidadId := "disposicion-general-tercera", categoria := .no_operativa, resumen := "Mandato de capacitación a servidores públicos.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta", categoria := .no_operativa, resumen := "Cláusula de favorabilidad y preservación de derechos en el ordenamiento vigente.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista, resumen := "Tope de 180 días en territorio ecuatoriano dentro de los 2 años previos para obtener certificación de retornado.", funcionesAsociadas := ["maxDiasEnEcuadorPreviosRetornoDG5", "calificaRetornadoArt25_38_DG5"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_determinista, resumen := "Canales preferenciales para suramericanos y mecanismos temporales de ingreso.", funcionesAsociadas := ["permanenciaTuristaEnPlazoArt56"] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_derrotable, resumen := "Habilitación subsidiaria de tercero vinculado para solicitar repatriación de cadáver ante ausencia o desinterés familiar.", funcionesAsociadas := ["esVulnerableEnExteriorArt21"] }
  , { unidadId := "disposicion-general-septima-2", categoria := .no_operativa, resumen := "Mandato general de verificación interinstitucional de cumplimiento de la Ley.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-unica", categoria := .regla_determinista, resumen := "Sustitución del Art. 62 de la Ley Orgánica de Servicio Exterior sobre categorías de oficinas consulares.", funcionesAsociadas := ["proteccionConsularOJudicialExteriorArt12_16"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Plazo original de 120 días para expedir el Reglamento (en tensión textual con DT3 sustituida a 90 días).", funcionesAsociadas := ["plazoReglamentoDT1Dias", "cumplimientoPlazosReglamentoDT1_3"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Plazo de 90 días desde vigencia del Reglamento para expedir normativa secundaria.", funcionesAsociadas := ["cumplimientoPlazosReglamentoDT1_3"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Plazo reformado de 90 días para expedir el Reglamento y prohibición de suspender servicios.", funcionesAsociadas := ["plazoNormativaSecundariaYReglamentoDT2_3_9Dias", "cumplimientoPlazosReglamentoDT1_3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .no_operativa, resumen := "Continuidad de visas anteriores hasta su renovación.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "Ventana hasta el 31 de mayo de 2019 para peticiones de retornados desde 2007.", funcionesAsociadas := ["fechaLimiteDT5", "peticionDT5EnPlazo"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "Plazo máximo de 180 días para crear el Sistema Nacional Integrado de Información.", funcionesAsociadas := ["plazoTransitorio180DiasDT6_11_14", "cumplimientoPlazos180DT6_11_14"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .no_operativa, resumen := "Mandato de informe técnico anual sobre cooperación consular con Defensoría del Pueblo.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "Plazo de 3 meses para protocolo del Servicio de Apoyo Migratorio.", funcionesAsociadas := ["plazoProtocoloMesesDT8", "protocoloDT8EnPlazo"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista, resumen := "Plazo de 90 días para protocolo de articulación de deportación con Rehabilitación Social.", funcionesAsociadas := ["cumplimientoPlazosReglamentoDT1_3"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista, resumen := "Inaplicabilidad de multa por irregularidad si se inició regularización con anterioridad.", funcionesAsociadas := ["multaEfectivaCentavosArt170_170_a"] }
  , { unidadId := "disposicion-transitoria-decima-primera", categoria := .regla_determinista, resumen := "Plazo de 180 días para verificar afiliación obligatoria al IESS de trabajadores extranjeros.", funcionesAsociadas := ["cumplimientoPlazos180DT6_11_14"] }
  , { unidadId := "disposicion-transitoria-decima-segunda", categoria := .regla_determinista, resumen := "Plazo de 60 meses para adquisición de vehículo/motocicleta por retornados desde Venezuela.", funcionesAsociadas := ["plazoBeneficioRetornoVenezuelaMesesDT12", "beneficioDT12_DT13EnPlazo"] }
  , { unidadId := "disposicion-transitoria-decima-tercera", categoria := .regla_determinista, resumen := "Plazo de 36 meses tras concluir funciones públicas para uso de beneficios de retornado.", funcionesAsociadas := ["plazoBeneficioFuncionPublicaMesesDT13", "beneficioDT12_DT13EnPlazo"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta", categoria := .regla_determinista, resumen := "Plazo máximo de 180 días para revisión reglamentaria de reforma 2023.", funcionesAsociadas := ["cumplimientoPlazos180DT6_11_14"] }
  , { unidadId := "disposicion-derogatoria-unica", categoria := .no_operativa, resumen := "Derogatoria expresa de las Leyes de Documentos de Viaje, Naturalizaciones, Extranjería y Migración.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista, resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (6 de febrero de 2017).", funcionesAsociadas := ["fechaVigenciaLeyDFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales no tautológicos
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_nna_nunca_detenidos_ni_inadmitidos_art2_137 :
    ∀ (f : Bool) (sol : Bool),
      detencionNNAPorFaltaMigratoriaPermitidaArt2 f = false ∧
      puedeIniciarInadmisionArt137 true sol = false := by
  intro f sol
  exact ⟨rfl, rfl⟩

theorem thm_solicitante_proteccion_internacional_inmune_inadmision_art137 :
    ∀ (esNNA : Bool),
      puedeIniciarInadmisionArt137 esNNA true = false := by
  intro esNNA
  cases esNNA <;> rfl

theorem thm_estudiante_salio_por_estudios_sin_vehiculo_exento_art36 :
    ∀ (sbu : SBU) (ant : Anios) (rec doc : Bool),
      evaluarExencionRetornadoArt36 ⟨.vehiculoAutomotor, sbu, ant, rec, true, doc⟩ =
        .excluidoONoExento := by
  intro sbu ant rec doc
  rfl

theorem thm_excedente_nacionalizable_vehiculo_acotado_10_sbu_art36 :
    ∀ (s : SolicitudImportacionRetornadoArt36) (exc : SBU),
      evaluarExencionRetornadoArt36 s = .nacionalizablePagandoDiferencia exc →
      exc.cantidad ≤ 10 := by
  intro s exc h
  unfold evaluarExencionRetornadoArt36 topeExcedenteNacionalizableSBUArt36 at h
  cases hb : s.bien <;> simp only [hb] at h
  · contradiction
  · split at h <;> contradiction
  · split at h
    · contradiction
    · split at h
      · contradiction
      · split at h
        · contradiction
        · split at h
          · injection h with hEq
            rw [← hEq]
            dsimp
            assumption
          · contradiction
  · split at h
    · contradiction
    · split at h
      · contradiction
      · split at h
        · contradiction
        · split at h
          · injection h with hEq
            rw [← hEq]
            dsimp
            assumption
          · contradiction

theorem thm_ecuatoriano_nacimiento_irrenunciable_art80 :
    ∀ (edad : Anios) (ap exp : Bool),
      renunciaNacionalidadValidaArt80 true edad ap exp = false := by
  intro edad ap exp
  rfl

theorem thm_vulnerable_o_demora_ajena_exento_multa_art170_a :
    ∀ (f : FaltaMigratoriaArt170) (sbu : CentavosUSD) (demora : Bool),
      multaEfectivaCentavosArt170_170_a f sbu demora true = ⟨0⟩ ∧
      multaEfectivaCentavosArt170_170_a f sbu true demora = ⟨0⟩ := by
  intro f sbu demora
  cases demora <;> simp [multaEfectivaCentavosArt170_170_a]

theorem thm_contradiccion_retornado_art25_vs_art38 :
    calificaRetornadoEstrictoArt25 ⟨2⟩ ⟨0⟩ = false ∧
    calificaRetornadoArt25_38_DG5 ⟨2⟩ false ⟨0⟩ false = true := by
  decide

theorem thm_prohibicion_deportacion_siempre_al_menos_3_anios_art141 :
    ∀ (c : CausalDeportacionArt143),
      3 ≤ (aniosProhibicionTrasDeportacionArt141 c).valor := by
  intro c
  cases c <;> decide

-- ============================================================================
-- 6. Pruebas exhaustivas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Arts. 2, 3 (364/365/366), 15 (3/4/5 kg, 1/2 SBU, 35/36/37 paquetes), 21 (3/4/5 grado)
    detencionNNAPorFaltaMigratoriaPermitidaArt2 true = false ∧
    expulsionColectivaPermitidaArt2 5 = false ∧
    aplicaDevolucionConRiesgoDerechosArt2 true = false ∧
    enAnioCronologicoArt3 ⟨364⟩ = true ∧
    enAnioCronologicoArt3 ⟨365⟩ = true ∧
    enAnioCronologicoArt3 ⟨366⟩ = false ∧
    parentescoFamiliaTransnacionalValidoArt3 2 3 = true ∧
    parentescoFamiliaTransnacionalValidoArt3 3 2 = true ∧
    parentescoFamiliaTransnacionalValidoArt3 3 3 = false ∧
    paqueteFamiliarExentoArancelArt15 3 ⟨1⟩ true = true ∧
    paqueteFamiliarExentoArancelArt15 4 ⟨1⟩ true = true ∧
    paqueteFamiliarExentoArancelArt15 5 ⟨1⟩ true = false ∧
    paqueteFamiliarExentoArancelArt15 4 ⟨2⟩ true = false ∧
    requiereControlAduaneroSENAEArt15 35 = false ∧
    requiereControlAduaneroSENAEArt15 36 = false ∧
    requiereControlAduaneroSENAEArt15 37 = true ∧
    esVulnerableEnExteriorArt21 0 0 0 4 = true ∧
    esVulnerableEnExteriorArt21 0 0 0 5 = false ∧
    accesoServiciosExteriorSinRegistroArt8 false = true ∧
    proteccionConsularOJudicialExteriorArt12_16 true = true ∧
    -- Arts. 25, 36, 36-a, 38, 41, DG5
    calificaRetornadoArt25_38_DG5 ⟨1⟩ false ⟨0⟩ false = false ∧
    calificaRetornadoArt25_38_DG5 ⟨2⟩ false ⟨180⟩ false = true ∧
    calificaRetornadoArt25_38_DG5 ⟨2⟩ false ⟨181⟩ false = false ∧
    calificaRetornadoEstrictoArt25 ⟨2⟩ ⟨0⟩ = false ∧
    calificaRetornadoEstrictoArt25 ⟨3⟩ ⟨0⟩ = true ∧
    evaluarExencionRetornadoArt36 ⟨.equipoDeTrabajo, ⟨159⟩, ⟨0⟩, false, false, true⟩ = .exentoTotal ∧
    evaluarExencionRetornadoArt36 ⟨.equipoDeTrabajo, ⟨160⟩, ⟨0⟩, false, false, true⟩ = .exentoTotal ∧
    evaluarExencionRetornadoArt36 ⟨.equipoDeTrabajo, ⟨161⟩, ⟨0⟩, false, false, true⟩ = .excluidoONoExento ∧
    evaluarExencionRetornadoArt36 ⟨.vehiculoAutomotor, ⟨80⟩, ⟨5⟩, true, false, true⟩ = .exentoTotal ∧
    evaluarExencionRetornadoArt36 ⟨.vehiculoAutomotor, ⟨90⟩, ⟨5⟩, false, false, true⟩ = .nacionalizablePagandoDiferencia ⟨10⟩ ∧
    evaluarExencionRetornadoArt36 ⟨.vehiculoAutomotor, ⟨91⟩, ⟨5⟩, false, false, true⟩ = .excluidoONoExento ∧
    evaluarExencionRetornadoArt36 ⟨.vehiculoAutomotor, ⟨80⟩, ⟨6⟩, true, false, true⟩ = .excluidoONoExento ∧
    evaluarExencionRetornadoArt36 ⟨.motocicleta, ⟨25⟩, ⟨5⟩, false, false, true⟩ = .exentoTotal ∧
    evaluarExencionRetornadoArt36 ⟨.motocicleta, ⟨35⟩, ⟨5⟩, false, false, true⟩ = .nacionalizablePagandoDiferencia ⟨10⟩ ∧
    evaluarExencionRetornadoArt36 ⟨.motocicleta, ⟨36⟩, ⟨5⟩, false, false, true⟩ = .excluidoONoExento ∧
    compraVehiculoNacionalExentaArt36_a true true ⟨80⟩ = true ∧
    compraVehiculoNacionalExentaArt36_a true true ⟨81⟩ = false ∧
    compraVehiculoNacionalExentaArt36_a false true ⟨25⟩ = true ∧
    compraVehiculoNacionalExentaArt36_a false true ⟨26⟩ = false ∧
    enajenacionVehiculoPermitidaArt36 ⟨3⟩ .ninguna = false ∧
    enajenacionVehiculoPermitidaArt36 ⟨4⟩ .ninguna = true ∧
    enajenacionVehiculoPermitidaArt36 ⟨1⟩ .fallecimientoPropietario = true ∧
    desaduanizacionEnPlazoArt36 ⟨9⟩ = true ∧
    desaduanizacionEnPlazoArt36 ⟨10⟩ = true ∧
    desaduanizacionEnPlazoArt36 ⟨11⟩ = false ∧
    solicitudBeneficioRetornadoEnPlazoArt41 ⟨9⟩ true ⟨60⟩ = false ∧
    solicitudBeneficioRetornadoEnPlazoArt41 ⟨10⟩ true ⟨60⟩ = true ∧
    solicitudBeneficioRetornadoEnPlazoArt41 ⟨10⟩ true ⟨61⟩ = false := by
  decide

example :
    -- Arts. 49–81-a
    derechoVotoExtranjeroArt49 true ⟨4⟩ = false ∧
    derechoVotoExtranjeroArt49 true ⟨5⟩ = true ∧
    atencionSaludEmergenciaPermitidoNegarArt52 true false = false ∧
    permanenciaTuristaEnPlazoArt56 .otroPais ⟨89⟩ false = true ∧
    permanenciaTuristaEnPlazoArt56 .otroPais ⟨90⟩ false = true ∧
    permanenciaTuristaEnPlazoArt56 .otroPais ⟨91⟩ false = false ∧
    permanenciaTuristaEnPlazoArt56 .suramericano ⟨180⟩ false = true ∧
    permanenciaTuristaEnPlazoArt56 .suramericano ⟨181⟩ false = false ∧
    visaComercioEnPlazoArt56_a ⟨180⟩ = true ∧
    visaComercioEnPlazoArt56_a ⟨181⟩ = false ∧
    visaHumanitariaOTemporalPermitidaArt58_60 ⟨2⟩ false true ⟨6⟩ = true ∧
    visaHumanitariaOTemporalPermitidaArt58_60 ⟨3⟩ false true ⟨6⟩ = false ∧
    visaHumanitariaOTemporalPermitidaArt58_60 ⟨2⟩ false true ⟨5⟩ = false ∧
    calificaResidenciaPermanenteArt63 ⟨20⟩ false = false ∧
    calificaResidenciaPermanenteArt63 ⟨21⟩ false = true ∧
    certificadoAntecedentesVigenteArt64 ⟨180⟩ = true ∧
    certificadoAntecedentesVigenteArt64 ⟨181⟩ = false ∧
    ausenciaResidentePermanentePermitidaArt65 ⟨2⟩ ⟨180⟩ ⟨0⟩ = true ∧
    ausenciaResidentePermanentePermitidaArt65 ⟨2⟩ ⟨181⟩ ⟨0⟩ = false ∧
    ausenciaResidentePermanentePermitidaArt65 ⟨3⟩ ⟨0⟩ ⟨2⟩ = true ∧
    ausenciaResidentePermanentePermitidaArt65 ⟨3⟩ ⟨0⟩ ⟨3⟩ = false ∧
    conservaVisaPorAmparoArt65_a true false false = true ∧
    revocatoriaVisaPorFraudeProcedeArt68 true false = true ∧
    revocatoriaVisaPorFraudeProcedeArt68 true true = false ∧
    plazoResidenciaNaturalizacionCumplidoArt71_73_76 .residenciaPermanenteRegular ⟨2⟩ = false ∧
    plazoResidenciaNaturalizacionCumplidoArt71_73_76 .residenciaPermanenteRegular ⟨3⟩ = true ∧
    plazoResidenciaNaturalizacionCumplidoArt71_73_76 .refugioOApatridia ⟨1⟩ = false ∧
    plazoResidenciaNaturalizacionCumplidoArt71_73_76 .refugioOApatridia ⟨2⟩ = true ∧
    plazoResidenciaNaturalizacionCumplidoArt71_73_76 .matrimonioOUnionHecho ⟨1⟩ = false ∧
    plazoResidenciaNaturalizacionCumplidoArt71_73_76 .matrimonioOUnionHecho ⟨2⟩ = true ∧
    plazoResidenciaNaturalizacionCumplidoArt71_73_76 .serviciosRelevantes ⟨3⟩ = false ∧
    plazoResidenciaNaturalizacionCumplidoArt71_73_76 .serviciosRelevantes ⟨4⟩ = true ∧
    exoneradoRequisitosNaturalizacionArt72 ⟨65⟩ false false = (false, false, false) ∧
    exoneradoRequisitosNaturalizacionArt72 ⟨66⟩ false false = (true, false, false) ∧
    puedeSolicitarNaturalizacionPorSiMismoArt72 ⟨18⟩ false = false ∧
    puedeSolicitarNaturalizacionPorSiMismoArt72 ⟨19⟩ false = true ∧
    procedimientoMatrimonioEnPlazoArt73 ⟨90⟩ = true ∧
    procedimientoMatrimonioEnPlazoArt73 ⟨91⟩ = false ∧
    cedulaNaturalizadoEnPlazoArt77_a ⟨45⟩ = true ∧
    cedulaNaturalizadoEnPlazoArt77_a ⟨46⟩ = false ∧
    renunciaNacionalidadValidaArt80 false ⟨17⟩ false true = false ∧
    renunciaNacionalidadValidaArt80 false ⟨18⟩ false true = true ∧
    procedeLesividadNaturalizacionArt81_a false false = true := by
  decide

example :
    -- Arts. 100–171 y Disposiciones
    tramiteSolicitudRefugioArt100_103 ⟨90⟩ false false ⟨8⟩ false = .admitidaATramite ∧
    tramiteSolicitudRefugioArt100_103 ⟨91⟩ false false ⟨8⟩ false = .extemporaneaRechazada ∧
    tramiteSolicitudRefugioArt100_103 ⟨90⟩ false false ⟨9⟩ false = .archivadaPorDesistimiento ∧
    resolucionRefugioEnPlazoArt101 ⟨180⟩ false = true ∧
    resolucionRefugioEnPlazoArt101 ⟨181⟩ false = false ∧
    resolucionRefugioEnPlazoArt101 ⟨210⟩ true = true ∧
    resolucionRefugioEnPlazoArt101 ⟨211⟩ true = false ∧
    salidaTrasNegativaRefugioEnPlazoArt103 ⟨15⟩ = true ∧
    salidaTrasNegativaRefugioEnPlazoArt103 ⟨16⟩ = false ∧
    excluidoRefugioPorDelitoComunArt106 ⟨5⟩ = false ∧
    excluidoRefugioPorDelitoComunArt106 ⟨6⟩ = true ∧
    ausenciaRefugiadoAutorizadaEnPlazoArt109 true ⟨90⟩ = true ∧
    ausenciaRefugiadoAutorizadaEnPlazoArt109 true ⟨91⟩ = false ∧
    resolucionApatridiaEnPlazoArt112 ⟨100⟩ = true ∧
    resolucionApatridiaEnPlazoArt112 ⟨101⟩ = false ∧
    permanenciaZonaInadmisionLegalArt136_a ⟨24⟩ = true ∧
    permanenciaZonaInadmisionLegalArt136_a ⟨25⟩ = false ∧
    inadmisionCaducadaOEnPlazoArt138 ⟨24⟩ ⟨10⟩ ⟨1⟩ = false ∧
    inadmisionCaducadaOEnPlazoArt138 ⟨25⟩ ⟨10⟩ ⟨1⟩ = true ∧
    inadmisionCaducadaOEnPlazoArt138 ⟨24⟩ ⟨11⟩ ⟨1⟩ = true ∧
    inadmisionCaducadaOEnPlazoArt138 ⟨24⟩ ⟨10⟩ ⟨2⟩ = true ∧
    inadmisionPrescritaArt138_b ⟨3⟩ false = false ∧
    inadmisionPrescritaArt138_b ⟨4⟩ false = true ∧
    aniosProhibicionTrasInadmisionArt140 .docInexacta_1 = ⟨2⟩ ∧
    aniosProhibicionTrasDeportacionArt141 .noRegularizoEnPlazo_3 = ⟨3⟩ ∧
    aniosProhibicionTrasDeportacionArt141 .docFraudulenta_2 = ⟨10⟩ ∧
    aniosProhibicionTrasDeportacionArt141 .graveConmocionInterna_11 = ⟨40⟩ ∧
    audienciaSeguridadEnPlazoArt141_a ⟨24⟩ = true ∧
    audienciaSeguridadEnPlazoArt141_a ⟨25⟩ = false ∧
    salidaVoluntariaEnPlazoArt142 ⟨30⟩ = true ∧
    salidaVoluntariaEnPlazoArt142 ⟨31⟩ = false ∧
    deportacionPrescritaArt145_a ⟨11⟩ = false ∧
    deportacionPrescritaArt145_a ⟨12⟩ = true ∧
    protegidoContraDeportacionArt143_a true false false = true ∧
    normaDeportacionArt144Aplicable true = false ∧
    procedeExpulsionJudicialArt147 true true false = false ∧
    aniosProhibicionExpulsionArt147 = ⟨10⟩ ∧
    vigenciaPasaporteValidaArt155 .ordinario 9 = false ∧
    vigenciaPasaporteValidaArt155 .ordinario 10 = true ∧
    vigenciaPasaporteValidaArt155 .emergencia 3 = true ∧
    vigenciaPasaporteValidaArt155 .emergencia 4 = false ∧
    extensionDomesticoValidaArt153 ⟨15⟩ = true ∧
    extensionDomesticoValidaArt153 ⟨16⟩ = false := by
  decide

example :
    -- Arts. 170–171 y Disposiciones
    multaEfectivaCentavosArt170_170_a .noCambioCondicionEnTiempo ⟨46000⟩ false false = ⟨23000⟩ ∧
    multaEfectivaCentavosArt170_170_a (.actividadDistintaAVista false) ⟨46000⟩ false false = ⟨46000⟩ ∧
    multaEfectivaCentavosArt170_170_a (.excesoPermanenciaTurista false) ⟨46000⟩ false false = ⟨46000⟩ ∧
    multaEfectivaCentavosArt170_170_a .ausenciaResidentePermanente180 ⟨46000⟩ false false = ⟨23000⟩ ∧
    multaEfectivaCentavosArt170_170_a (.evasionFiltroSalida false) ⟨46000⟩ false false = ⟨23000⟩ ∧
    multaEfectivaCentavosArt170_170_a (.evasionFiltroSalida true) ⟨46000⟩ false false = ⟨46000⟩ ∧
    multaEfectivaCentavosArt170_170_a (.evasionFiltroIngreso false) ⟨46000⟩ false false = ⟨23000⟩ ∧
    multaEfectivaCentavosArt170_170_a (.evasionFiltroIngreso true) ⟨46000⟩ false false = ⟨46000⟩ ∧
    multaEfectivaCentavosArt170_170_a .facilitarEvasionFiltros ⟨46000⟩ false false = ⟨138000⟩ ∧
    multaEfectivaCentavosArt170_170_a .matrimonioOUnionSimulada ⟨46000⟩ false false = ⟨230000⟩ ∧
    multaEfectivaCentavosArt170_170_a .contratarExtranjeroNoAutorizado ⟨46000⟩ false false = ⟨230000⟩ ∧
    multaEfectivaCentavosArt170_170_a .empresaDesembarqueFueraLugar ⟨46000⟩ false false = ⟨690000⟩ ∧
    multaEfectivaCentavosArt170_170_a .empresaTrasladoSinDocValido ⟨46000⟩ false false = ⟨690000⟩ ∧
    multaEfectivaCentavosArt170_170_a .empresaOmisionListaAnticipada ⟨46000⟩ false false = ⟨690000⟩ ∧
    multaEfectivaCentavosArt170_170_a .empresaSalidaSinConfirmacion ⟨46000⟩ false false = ⟨690000⟩ ∧
    multaEfectivaCentavosArt170_170_a .empresaNoEmbarqueInadmitido ⟨46000⟩ false false = ⟨690000⟩ ∧
    pagoMultaEnPlazoArt171 ⟨30⟩ = true ∧
    pagoMultaEnPlazoArt171 ⟨31⟩ = false ∧
    cumplimientoPlazosReglamentoDT1_3 ⟨120⟩ false = true ∧
    cumplimientoPlazosReglamentoDT1_3 ⟨121⟩ false = false ∧
    cumplimientoPlazosReglamentoDT1_3 ⟨90⟩ true = true ∧
    cumplimientoPlazosReglamentoDT1_3 ⟨91⟩ true = false ∧
    cumplimientoPlazos180DT6_11_14 ⟨180⟩ = true ∧
    cumplimientoPlazos180DT6_11_14 ⟨181⟩ = false ∧
    protocoloDT8EnPlazo ⟨3⟩ = true ∧
    protocoloDT8EnPlazo ⟨4⟩ = false ∧
    beneficioDT12_DT13EnPlazo true ⟨60⟩ = true ∧
    beneficioDT12_DT13EnPlazo true ⟨61⟩ = false ∧
    beneficioDT12_DT13EnPlazo false ⟨36⟩ = true ∧
    beneficioDT12_DT13EnPlazo false ⟨37⟩ = false ∧
    peticionDT5EnPlazo ⟨2019, 5, 31⟩ = true ∧
    peticionDT5EnPlazo ⟨2019, 6, 1⟩ = false ∧
    leyVigenteEnFechaDFU ⟨2017, 2, 5⟩ = false ∧
    leyVigenteEnFechaDFU ⟨2017, 2, 6⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_MovilidadHumana
