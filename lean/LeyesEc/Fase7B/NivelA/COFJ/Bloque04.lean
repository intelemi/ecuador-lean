import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COFJ.Bloque04

Formalización granular integral de las 73 unidades del Bloque04 del
**Código Orgánico de la Función Judicial (COFJ)**
(`codigo-organico-de-la-funcion-judicial`):
- Órganos auxiliares: Notarías (exención de adultos mayores y Archivo Nacional Notarial,
  Arts. 306–307), depositarías judiciales, síndicos y liquidadores de costas (Arts. 308–317)
- Justicia Abierta y Registro Único de Violencia (Arts. 318–321)
- Abogadas y abogados en el patrocinio de las causas, régimen disciplinario y práctica
  preprofesional (Arts. 323, 325–328, 330–331, 333–342)
- Relaciones de la jurisdicción indígena con la jurisdicción ordinaria (Arts. 343–346)
- Disposiciones transitorias, generales y reformatorias/derogatorias del COFJ y sus reformas.

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COFJ.Bloque04

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-de-la-funcion-judicial"
def codigoPadre : String := "COFJ"
def bloqueId : String := "Bloque04"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-306", "art-307", "art-308", "art-309", "art-310", "art-311", "art-312"
  , "art-313", "art-314", "art-315", "art-316", "art-317", "art-318", "art-319"
  , "art-320", "art-321", "art-323", "art-325", "art-326", "art-327", "art-328"
  , "art-330", "art-331", "art-333", "art-334", "art-335", "art-336", "art-337"
  , "art-338", "art-339", "art-340", "art-341", "art-342", "art-343", "art-344"
  , "art-345", "art-346", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima", "disposicion-transitoria-duodecima"
  , "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta"
  , "disposicion-transitoria-decima-quinta", "disposicion-transitoria-unica"
  , "disposicion-transitoria-unica-2", "disposicion-transitoria-unica-3"
  , "disposicion-general-unica", "disposicion-general-primera", "disposicion-general-segunda"
  , "disposicion-transitoria-unica-4", "disposicion-transitoria-primera-2"
  , "disposicion-transitoria-segunda-2", "disposicion-transitoria-tercera-2"
  , "disposicion-transitoria-cuarta-2", "disposicion-transitoria-quinta-2"
  , "disposicion-transitoria-sexta-2", "disposicion-transitoria-septima-2"
  , "disposicion-transitoria-octava-2", "disposicion-transitoria-novena-2"
  , "disposicion-transitoria-decima-2", "disposicion-transitoria-undecima-2"
  , "disposicion-transitoria-duodecima-2", "disposicion-transitoria-decimotercera"
  , "disposicion-transitoria-decimocuarta", "disposicion-transitoria-decimoquinta"
  , "disposicion-transitoria-decimosexta"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Art. 328 COFJ: categoría funcional para determinar prohibición de patrocinio. -/
inductive CargoPublicoPatrocinioArt328 where
  | altoDignatarioOElectoral
  | gerenteFinanciero
  | asambleistaPrincipalOSuplenteEnFunciones
  | servidorJudicialOJuez
  | autoridadEleccionPopular
  | concejoSuplenteOJuntaParroquial
  | policiaEnServicioActivo
  | servidorPublicoGeneral
  | abogadoParticular
  deriving DecidableEq, Repr, BEq

/-- Art. 337 COFJ: causales de suspensión en el ejercicio profesional de la abogacía. -/
inductive CausalSuspensionAbogadoArt337 where
  | sentenciaCondenatoriaDelito
  | negativaInjustificadaRendirCuentas
  | apropiacionODefraudacionFondosCliente
  | litigioPersonasNoAutorizadas
  | injuriaReiterada
  | inasistenciaAudienciaNecesaria
  deriving DecidableEq, Repr, BEq

/-- Art. 344 COFJ: principios obligatorios en relaciones entre jurisdicción ordinaria e indígena. -/
inductive PrincipioInterculturalArt344 where
  | diversidad
  | igualdadTraductoresYPeritos
  | nonBisInIdem
  | proJurisdiccionIndigena
  | interpretacionIntercultural
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales (Arts. 306–346 y Disposiciones)
-- ============================================================================

/-- Art. 306 COFJ: exención total para personas adultas mayores en actos con su única
    declaración de voluntad; en bilaterales no pagan su cuota pero no pueden asumir la de otros. -/
def pagoNotarialAdultoMayorValidoArt306
    (esAdultoMayor esActoUnilateral cobraAlAdultoMayor asumeCuotaOtros : Bool) : Bool :=
  if !esAdultoMayor then true
  else if esActoUnilateral then !cobraAlAdultoMayor
  else !cobraAlAdultoMayor && !asumeCuotaOtros

/-- Art. 307 COFJ: conservación de protocolos por `5` años, remisión anual en enero (`1`),
    remisión por cese en `30` días, índice mensual en primeros `15` días y envío provincial
    al Archivo Nacional Notarial en el primer trimestre (`3` meses). -/
def conservacionProtocoloNotarioAniosArt307 : Anios := ⟨5⟩
def mesLimiteRemisionProtocoloArt307 : Nat := 1
def plazoRemisionCeseProtocoloDiasArt307 : Dias := ⟨30⟩
def plazoIndiceMensualProtocoloDiasArt307 : Dias := ⟨15⟩
def mesesPrimerTrimestreArchivoArt307 : Meses := ⟨3⟩

def cumplimientoArchivoNotarialArt307
    (aniosConservadosEnNotaria : Anios)
    (mesRemisionAnual : Nat)
    (ceseFunciones : Bool)
    (diasRemisionCese : Dias)
    (diasIndiceMensual : Dias)
    (mesRemisionArchivoNacional : Meses) : Bool :=
  decide (aniosConservadosEnNotaria.valor ≤ conservacionProtocoloNotarioAniosArt307.valor) &&
  decide (mesRemisionAnual == mesLimiteRemisionProtocoloArt307) &&
  (!ceseFunciones || decide (diasRemisionCese.valor ≤ plazoRemisionCeseProtocoloDiasArt307.valor)) &&
  decide (diasIndiceMensual.valor > 0 &&
          diasIndiceMensual.valor ≤ plazoIndiceMensualProtocoloDiasArt307.valor) &&
  decide (mesRemisionArchivoNacional.valor > 0 &&
          mesRemisionArchivoNacional.valor ≤ mesesPrimerTrimestreArchivoArt307.valor)

/-- Art. 309 COFJ: prohibición de actuar para depositarios, síndicos y liquidadores de costas
    cuando exista interés propio, de cónyuge/conviviente o parientes dentro de `4`to grado de
    consanguinidad o `2`do de afinidad. -/
def maxConsanguinidadAuxiliarArt309 : Nat := 4
def maxAfinidadAuxiliarArt309 : Nat := 2

def auxiliarJudicialImpedidoArt309
    (interesPropioOConyuge : Bool) (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  interesPropioOConyuge ||
  decide (gradoConsanguinidad > 0 && gradoConsanguinidad ≤ maxConsanguinidadAuxiliarArt309) ||
  decide (gradoAfinidad > 0 && gradoAfinidad ≤ maxAfinidadAuxiliarArt309)

/-- Art. 310 COFJ: designación del depositario propuesto por solicitante; si se designa al
    poseedor por circunstancias especiales y el acreedor se opone justificadamente, el
    propietario debe caucionar el valor total de los bienes. -/
def designacionDepositarioValidaArt310
    (esPropuestoPorSolicitante esPoseedorDelBien oposicionJustificadaAcreedor caucionoValorTotal : Bool) : Bool :=
  esPropuestoPorSolicitante ||
  (esPoseedorDelBien && (!oposicionJustificadaAcreedor || caucionoValorTotal))

/-- Art. 311 COFJ: intervención del depositario judicial en embargos, secuestros y otras medidas
    legales conforme conste en el acta respectiva. -/
def intervencionDepositarioValidaArt311 (medidaLegalDecretada constaEnActa : Bool) : Bool :=
  medidaLegalDecretada && constaEnActa

/-- Art. 312 COFJ: responsabilidad del depositario y fianza reglamentaria; si la cosa depositada
    produjo más de lo recaudado, pierde sus derechos y debe pagar la diferencia. -/
def diferenciaDeudaDepositarioCentavosArt312 (producido recaudado : CentavosUSD) : CentavosUSD :=
  if producido.valor > recaudado.valor then ⟨producido.valor - recaudado.valor⟩
  else ⟨0⟩

def pierdeDerechosDepositarioArt312
    (producido recaudado : CentavosUSD) (rindioFianza : Bool) : Bool :=
  !rindioFianza || decide (producido.valor > recaudado.valor)

/-- Art. 313 COFJ: prohibición de usar o aprovecharse de la cosa depositada y deber de
    procurar que rinda frutos. -/
def gestionDepositarioLicitaArt313 (usoOAprovechamientoPropio procuroFrutos deterioroCulposo : Bool) : Bool :=
  !usoOAprovechamientoPropio && procuroFrutos && !deterioroCulposo

/-- Art. 314 COFJ: remate en línea de bienes muebles o papeles fiduciarios por conservación
    onerosa o deterioro/desvalorización grave; exige audiencia, avalúo y apelación en efecto
    no suspensivo en proceso separado. -/
def remateAnticipadoDepositarioValidoArt314
    (conservacionOnerosaODeterioro escuchoPartes practicoAvaluo apelacionEfectoNoSuspensivo : Bool) : Bool :=
  conservacionOnerosaODeterioro && escuchoPartes && practicoAvaluo && apelacionEfectoNoSuspensivo

/-- Art. 315 COFJ: personal bajo dependencia de depositarios judiciales se rige por el Código del Trabajo. -/
def personalDepositarioBajoCodigoTrabajoArt315 (regidoPorCodigoTrabajo : Bool) : Bool :=
  regidoPorCodigoTrabajo

/-- Art. 316 COFJ: obligaciones del síndico: depósito diario en banco y remisión de informe
    contable cada `6` meses al juzgador y dirección regional del CJ bajo pena de destitución. -/
def periodoInformeSindicoMesesArt316 : Meses := ⟨6⟩

def gestionSindicoValidaArt316
    (depositoDiarioEnBanco : Bool) (mesesDesdeUltimoInforme : Meses) (librosDocumentados : Bool) : Bool :=
  depositoDiarioEnBanco && librosDocumentados &&
  decide (mesesDesdeUltimoInforme.valor ≤ periodoInformeSindicoMesesArt316.valor)

/-- Art. 317 COFJ: liquidadores de costas liquidan costas, intereses e indemnización; prohibido
    que actúe como tal una servidora o servidor judicial. -/
def liquidadorCostasHabilitadoArt317 (esServidorJudicial : Bool) : Bool :=
  !esServidorJudicial

/-- Art. 319 COFJ: transparencia y entrega semestral (`6` meses) de información de víctimas de
    violencia por FGE, Defensoría Pública y Unidades Judiciales al Consejo de la Judicatura. -/
def periodicidadReporteViolenciaMesesArt319 : Meses := ⟨6⟩

def reporteViolenciaOportunoArt319
    (mesesTranscurridos : Meses) (formatoAbiertoConformeVariables : Bool) : Bool :=
  formatoAbiertoConformeVariables &&
  decide (mesesTranscurridos.valor > 0 &&
          mesesTranscurridos.valor ≤ periodicidadReporteViolenciaMesesArt319.valor)

/-- Art. 325 COFJ: remisión de nómina de graduados por facultades de derecho dentro de `8` días
    e inscripción en el Foro para autorizar acceso a expedientes y patrocinio. -/
def plazoRemisionGraduadosDiasArt325 : Dias := ⟨8⟩

def registroForoYRemisionEnPlazoArt325 (diasDesdeGraduacion : Dias) (inscritoEnForo : Bool) : Bool :=
  inscritoEnForo && decide (diasDesdeGraduacion.valor ≤ plazoRemisionGraduadosDiasArt325.valor)

/-- Art. 326 COFJ: prohibición absoluta de entregar carné de matrícula profesional sin acreditar
    la conclusión del año de práctica preprofesional. -/
def entregaCarneAbogadoValidaArt326 (acreditoPracticaPreprofesional : Bool) : Bool :=
  acreditoPracticaPreprofesional

/-- Art. 327 COFJ: patrocinio obligatorio de abogado incorporado al Foro y firma en escritos,
    excepto garantías jurisdiccionales, justicia de paz y autodefensa penal. -/
def comparecenciaYEscritoValidosArt327
    (esGarantiaJurisdiccional esJusticiaDePaz esAutodefensaPenal tieneFirmaYCarneAbogado : Bool) : Bool :=
  esGarantiaJurisdiccional || esJusticiaDePaz || esAutodefensaPenal || tieneFirmaYCarneAbogado

/-- Art. 328 COFJ: prohibición de patrocinar por razones de función, con excepciones para
    concejales suplentes, juntas parroquiales, ausencia de conflicto financiero y defensa propia
    o en razón del cargo. -/
def puedePatrocinarPorFuncionArt328
    (cargo : CargoPublicoPatrocinioArt328)
    (conflictoIntereses intervieneEstado defensaPropiaORazonCargo : Bool) : Bool :=
  match cargo with
  | .altoDignatarioOElectoral => false
  | .asambleistaPrincipalOSuplenteEnFunciones => false
  | .servidorJudicialOJuez => false
  | .autoridadEleccionPopular => false
  | .policiaEnServicioActivo => false
  | .gerenteFinanciero => !conflictoIntereses
  | .servidorPublicoGeneral => !intervieneEstado || defensaPropiaORazonCargo
  | .concejoSuplenteOJuntaParroquial => true
  | .abogadoParticular => true

/-- Art. 330 COFJ: aceptación de escrito exige nombre legible, número de matrícula en el Foro
    y firma en original (numeral 7). -/
def escritoAbogadoAdmisibleArt330
    (nombreLegible numeroMatriculaForo firmaOriginal : Bool) : Bool :=
  nombreLegible && numeroMatriculaForo && firmaOriginal

/-- Art. 331 COFJ: derecho del abogado a exigir pago íntegro de honorarios al ser relevado sin
    justo motivo (numeral 4). -/
def procedePagoIntegroRelevoArt331 (relevadoDeCausa huboJustoMotivo : Bool) : Bool :=
  relevadoDeCausa && !huboJustoMotivo

/-- Art. 333 COFJ: no se requiere poder especial para interponer medios impugnatorios; prohibido
    actuar como gestor de negocios ajenos; suficiencia de poder general salvo mandato expreso legal. -/
def comparecenciaProcuracionValidaArt333
    (esGestorNegociosAjenos soloInterponeImpugnacion tieneProcuracionGeneral mandatoExpresoDetallado : Bool) : Bool :=
  if esGestorNegociosAjenos then false
  else if soloInterponeImpugnacion then true
  else tieneProcuracionGeneral && !mandatoExpresoDetallado || mandatoExpresoDetallado

/-- Art. 334 COFJ: ejercicio bajo modalidad de estudio jurídico colectivo exige comunicación
    previa al Consejo de la Judicatura y conlleva responsabilidad solidaria en costas. -/
def estudioJuridicoColectivoHabilitadoArt334
    (comunicadoAlCJ asumeSolidaridadCostas : Bool) : Bool :=
  comunicadoAlCJ && asumeSolidaridadCostas

/-- Art. 335 COFJ: prohibiciones al abogado en el patrocinio; justificación excepcional en
    abandono con justa razón, reunión con notificación previa a contraparte, o ausencia por
    caso fortuito/fuerza mayor. -/
def incurreEnProhibicionPatrocinioArt335
    (abandonoInjustificado dobleDefensaReunionesSinNotificar temeridadOFalsedad ausenciaSinFuerzaMayor : Bool) : Bool :=
  abandonoInjustificado || dobleDefensaReunionesSinNotificar || temeridadOFalsedad || ausenciaSinFuerzaMayor

/-- Art. 336 COFJ: multa a abogados de hasta `3` SBU y suspensión automática en el Foro ante
    mora de `3` meses en el pago hasta su cancelación. -/
def topeMultaAbogadoSBUArt336 : SBU := ⟨3⟩
def plazoMoraSuspensionForoMesesArt336 : Meses := ⟨3⟩

def multaAbogadoValidaArt336 (multa : SBU) : Bool :=
  decide (multa.cantidad > 0 && multa.cantidad ≤ topeMultaAbogadoSBUArt336.cantidad)

def suspendidoPorMoraMultaArt336 (mesesMora : Meses) (pagoEfectuado : Bool) : Bool :=
  !pagoEfectuado && decide (mesesMora.valor ≥ plazoMoraSuspensionForoMesesArt336.valor)

/-- Art. 337 COFJ: causales de suspensión profesional y duración específica de `2` meses por
    inasistencia injustificada a audiencia necesaria (numeral 6). -/
def duracionSuspensionInasistenciaMesesArt337 : Meses := ⟨2⟩

def suspensionProfesionalProcedeArt337
    (causal : CausalSuspensionAbogadoArt337)
    (justificadoOCasoFortuito : Bool) (mesesSuspension : Meses) : Bool :=
  match causal with
  | .negativaInjustificadaRendirCuentas => !justificadoOCasoFortuito
  | .inasistenciaAudienciaNecesaria =>
      !justificadoOCasoFortuito &&
      decide (mesesSuspension.valor == duracionSuspensionInasistenciaMesesArt337.valor)
  | _ => true

/-- Art. 338 COFJ: procedimiento de suspensión por dirección regional CJ: mayoría absoluta,
    derecho a defensa y duración entre `1` y `6` meses. -/
def minSuspensionAbogadoMesesArt338 : Meses := ⟨1⟩
def maxSuspensionAbogadoMesesArt338 : Meses := ⟨6⟩

def resolucionSuspensionAbogadoValidaArt338
    (garantizoDefensa mayoriaAbsolutaPresentes : Bool) (duracion : Meses) : Bool :=
  garantizoDefensa && mayoriaAbsolutaPresentes &&
  decide (duracion.valor ≥ minSuspensionAbogadoMesesArt338.valor &&
          duracion.valor ≤ maxSuspensionAbogadoMesesArt338.valor)

/-- Art. 339 COFJ: práctica preprofesional obligatoria de `1` año lectivo en sector público o
    comunidades/pueblos/nacionalidades indígenas con función jurisdiccional. -/
def duracionPracticaPreprofAniosArt339 : Anios := ⟨1⟩

def cumplePracticaObligatoriaArt339 (aniosCumplidos : Anios) (entidadHabilitada : Bool) : Bool :=
  entidadHabilitada && decide (aniosCumplidos.valor ≥ duracionPracticaPreprofAniosArt339.valor)

/-- Art. 340 COFJ: suspensión máxima del practicante de `1` año la primera vez y `2` años en
    caso de reincidencia. -/
def suspensionPrimeraPracticaAniosArt340 : Anios := ⟨1⟩
def suspensionReincidenciaPracticaAniosArt340 : Anios := ⟨2⟩

def sancionSuspensionPracticaValidaArt340 (esReincidente : Bool) (aniosSuspension : Anios) : Bool :=
  if esReincidente then
    decide (aniosSuspension.valor ≤ suspensionReincidenciaPracticaAniosArt340.valor &&
            aniosSuspension.valor > 0)
  else
    decide (aniosSuspension.valor ≤ suspensionPrimeraPracticaAniosArt340.valor &&
            aniosSuspension.valor > 0)

/-- Art. 341 COFJ: emisión del Certificado de Aptitud Profesional tras evaluación satisfactoria
    del jefe inmediato para habilitar obtención del título profesional. -/
def procedeCertificadoAptitudArt341 (evaluacionSatisfactoriaRemitida : Bool) : Bool :=
  evaluacionSatisfactoriaRemitida

/-- Art. 342 COFJ: exoneración del año de asistencia legal gratuita acreditando al menos `2` años
    en consultorio jurídico gratuito universitario o pasantía en unidad judicial. -/
def minExoneracionPracticaAniosArt342 : Anios := ⟨2⟩

def exoneradoPracticaPreprofArt342
    (enConsultorioUnivOUnidadJudicial : Bool) (aniosServicio : Anios) : Bool :=
  enConsultorioUnivOUnidadJudicial &&
  decide (aniosServicio.valor ≥ minExoneracionPracticaAniosArt342.valor)

/-- Art. 343 COFJ: límites constitucionales y de género a la jurisdicción indígena: ámbito
    territorial, participación de mujeres y prohibición absoluta de justificar violencia contra mujeres. -/
def decisionJusticiaIndigenaValidaArt343
    (dentroAmbitoTerritorial garantizaParticipacionMujeres respetaConstitucionYDDHH vulneraDerechosMujeres : Bool) : Bool :=
  dentroAmbitoTerritorial && garantizaParticipacionMujeres && respetaConstitucionYDDHH && !vulneraDerechosMujeres

/-- Art. 344 COFJ: observancia de los cinco principios interculturales (incluido non bis in idem
    salvo control constitucional y preferencia pro jurisdicción indígena en caso de duda). -/
def actuacionInterculturalValidaArt344
    (principio : PrincipioInterculturalArt344) (esControlConstitucional prefiereIndigena : Bool) : Bool :=
  match principio with
  | .nonBisInIdem => esControlConstitucional || prefiereIndigena
  | .proJurisdiccionIndigena => prefiereIndigena
  | _ => true

/-- Art. 345 COFJ: declinación de competencia a favor de justicia indígena con petición de
    autoridad indígena, juramento y término probatorio de `3` días. -/
def terminoProbatorioDeclinacionDiasArt345 : Dias := ⟨3⟩

def declinacionCompetenciaIndigenaProcedeArt345
    (peticionAutoridadIndigena bajoJuramento : Bool) (diasPrueba : Dias) : Bool :=
  peticionAutoridadIndigena && bajoJuramento &&
  decide (diasPrueba.valor ≤ terminoProbatorioDeclinacionDiasArt345.valor && diasPrueba.valor > 0)

/-- Art. 346 COFJ: el Consejo de la Judicatura capacita y asigna recursos de coordinación, pero
    tiene prohibido ejercer gobierno o administración sobre la jurisdicción indígena. -/
def coordinacionCJ_ConIndigenaLicitaArt346 (ejerceGobiernoOAdministracion : Bool) : Bool :=
  !ejerceGobiernoOAdministracion

/-- Disposición Transitoria Segunda COFJ: convocatoria a concurso de CNJ en máximo `30` días
    desde posesión del nuevo Consejo de la Judicatura. -/
def plazoConvocatoriaCNJ_DiasDT2 : Dias := ⟨30⟩

def convocatoriaCNJ_EnPlazoDT2 (diasDesdePosesionCJ : Dias) : Bool :=
  decide (diasDesdePosesionCJ.valor ≤ plazoConvocatoriaCNJ_DiasDT2.valor)

/-- Disposición Transitoria Tercera COFJ: implementación de juzgados de familia, mujer, niñez y
    adolescencia y contravenciones en plazo máximo de `180` días desde posesión del CJ. -/
def plazoJuzgadosFamiliaDiasDT3 : Dias := ⟨180⟩

def implementacionJuzgadosEnPlazoDT3 (diasDesdePosesionCJ : Dias) : Bool :=
  decide (diasDesdePosesionCJ.valor ≤ plazoJuzgadosFamiliaDiasDT3.valor)

/-- Disposición Transitoria Cuarta COFJ: continuidad competencial transitoria de tribunales
    distritales contencioso administrativos y fiscales hasta integración de salas provinciales. -/
def tribunalesDistritalesVigentesDT4 (salasProvincialesIntegradas : Bool) : Bool :=
  !salasProvincialesIntegradas

/-- Disposición Transitoria Quinta COFJ: evaluación en `180` días para estabilidad sin concurso
    (salvo jueces CNJ transición) y exigencia de título en derecho para judicaturas especializadas. -/
def plazoEvaluacionEstabilidadDiasDT5 : Dias := ⟨180⟩

def mantieneEstabilidadTransitoriaDT5
    (diasEvaluacion : Dias) (evaluacionPositiva esJuezCNJTransicion tieneTituloDerecho : Bool) : Bool :=
  decide (diasEvaluacion.valor ≤ plazoEvaluacionEstabilidadDiasDT5.valor) &&
  evaluacionPositiva && !esJuezCNJTransicion && tieneTituloDerecho

/-- Disposición Transitoria Sexta COFJ: antelación mínima de `3` meses al vencimiento del plazo
    transitorio (20-oct-2010) para iniciar proceso de selección del DPG por el CPCCS. -/
def antelacionConcursoDPG_MesesDT6 : Meses := ⟨3⟩

def inicioSeleccionDPG_OportunoDT6 (mesesAntesVencimiento : Meses) (facultadCumpleConsultorio : Bool) : Bool :=
  facultadCumpleConsultorio &&
  decide (mesesAntesVencimiento.valor ≥ antelacionConcursoDPG_MesesDT6.valor)

/-- Disposición Transitoria Séptima COFJ: `360` días para nuevo sistema notarial, `30` días
    para declaración juramentada notarial, `90` días para fijar tasas y `1` año para Archivo Notarial. -/
def plazoSistemaNotarialDiasDT7 : Dias := ⟨360⟩
def plazoDeclaracionNotarialDiasDT7 : Dias := ⟨30⟩
def plazoFijacionTasasNotarialesDiasDT7 : Dias := ⟨90⟩
def plazoArchivoNotarialAniosDT7 : Anios := ⟨1⟩

def transicionNotarialEnPlazoDT7
    (diasSistema diasDeclaracion diasTasas : Dias) (aniosArchivo : Anios) : Bool :=
  decide (diasSistema.valor ≤ plazoSistemaNotarialDiasDT7.valor) &&
  decide (diasDeclaracion.valor ≤ plazoDeclaracionNotarialDiasDT7.valor) &&
  decide (diasTasas.valor ≤ plazoFijacionTasasNotarialesDiasDT7.valor) &&
  decide (aniosArchivo.valor ≤ plazoArchivoNotarialAniosDT7.valor)

/-- Disposición Transitoria Octava COFJ: `180` días para inscripción en el Foro, `1` año para
    exigir credencial (salvo inscritos en CNJ/Cortes) y `30` días para estudios colectivos. -/
def plazoInscripcionForoDiasDT8 : Dias := ⟨180⟩
def plazoCredencialObligatoriaAniosDT8 : Anios := ⟨1⟩
def plazoRegistroEstudioDiasDT8 : Dias := ⟨30⟩

def cumplimientoTransitorioAbogadosDT8
    (diasInscripcion : Dias) (aniosDesdePromulgacion : Anios)
    (tieneCredencialOExento : Bool) (diasEstudio : Dias) : Bool :=
  decide (diasInscripcion.valor ≤ plazoInscripcionForoDiasDT8.valor) &&
  (aniosDesdePromulgacion.valor < plazoCredencialObligatoriaAniosDT8.valor || tieneCredencialOExento) &&
  decide (diasEstudio.valor ≤ plazoRegistroEstudioDiasDT8.valor)

/-- Disposición Transitoria Novena COFJ: plazo máximo de `1` año desde posesión del CJ para
    dictar reglamentos (salvo plazo especial en el Código). -/
def plazoReglamentosCJ_AniosDT9 : Anios := ⟨1⟩

def reglamentosCJ_EnPlazoDT9 (aniosDesdePosesionCJ : Anios) (tienePlazoEspecial : Bool) : Bool :=
  tienePlazoEspecial || decide (aniosDesdePosesionCJ.valor ≤ plazoReglamentosCJ_AniosDT9.valor)

/-- Disposición Transitoria Décima COFJ: continuidad de procesos en curso sin nulidad;
    reglamento de prácticas en `90` días y exigibilidad posterior al `9` de marzo de `2009`. -/
def plazoReglamentoPracticasDiasDT10 : Dias := ⟨90⟩
def anioCortePracticasDT10 : Nat := 2009

def practicaExigibleAEstudianteDT10 (diasReglamento : Dias) (anioInicioEstudios : Nat) : Bool :=
  decide (diasReglamento.valor ≤ plazoReglamentoPracticasDiasDT10.valor) &&
  decide (anioInicioEstudios > anioCortePracticasDT10)

/-- Disposición Transitoria Duodécima COFJ: asunción de facultades del CJ sobre la Fiscalía
    General del Estado a los `30` días de la posesión del nuevo CJ. -/
def plazoAsuncionFGEDiasDT12 : Dias := ⟨30⟩

def cjAsumeFacultadesFGE_DT12 (diasDesdePosesionCJ : Dias) : Bool :=
  decide (diasDesdePosesionCJ.valor ≥ plazoAsuncionFGEDiasDT12.valor)

/-- Disposición Transitoria Décima Tercera COFJ: régimen procesal penal militar/policial según
    inicio de causa anterior o posterior a la vigencia del COFJ. -/
def usaCodigoProcedimientoPenalComunDT13 (iniciadoLuegoVigenciaCOFJ : Bool) : Bool :=
  iniciadoLuegoVigenciaCOFJ

/-- Disposición Transitoria Décima Cuarta COFJ: traspaso por sorteo a Jueces Nacionales titulares
    de causas de Conjueces Permanentes de la ex Corte Suprema de Justicia. -/
def traspasoConjuecesPermanentesValidoDT14 (asignadoPorSorteoAJuezTitular : Bool) : Bool :=
  asignadoPorSorteoAJuezTitular

/-- Disposición Transitoria Décima Quinta COFJ: número de jueces de violencia no inferior al de
    comisarios existentes y requisito indispensable de conocimiento o experiencia especializada. -/
def designacionJuecesViolenciaValidaDT15
    (juecesDesignados comisariosExistentes : Nat) (acreditaEspecializacion : Bool) : Bool :=
  acreditaEspecializacion && decide (juecesDesignados ≥ comisariosExistentes)

/-- Disposición Transitoria Única (Tribunales Fiscales / Penales, 2013): remisión de causas por
    ilícitos tributarios y aduaneros de Tribunales Fiscales a Tribunales Penales. -/
def remiteIlicitoTributarioATribunalPenalDTU3 (esDelitoAccionPublica : Bool) : Bool :=
  esDelitoAccionPublica

/-- Disposición General Primera COFJ: cese de jueces de la CNJ en renovación parcial al cumplir
    `9` años o completar el período respectivo. -/
def periodoMaximoJuezCNJ_AniosDG1 : Anios := ⟨9⟩

def cesaPorRenovacionCNJ_DG1 (aniosEnPeriodoOCompletados : Anios) : Bool :=
  decide (aniosEnPeriodoOCompletados.valor ≥ periodoMaximoJuezCNJ_AniosDG1.valor)

/-- Disposición General Segunda COFJ: competencia obligatoria de jueces de violencia sobre delitos
    contra la integridad sexual y reproductiva sin facultad de excusarse. -/
def competenciaDelitosSexualesViolenciaDG2 (delitoIntegridadSexual : Bool) : Bool :=
  delitoIntegridadSexual

/-- Disposición Transitoria Primera (reforma 2020): `3` meses para reglamento/Consejo Directivo
    de Escuela Judicial, `2` meses para delegado CNJ y `1` mes para Plan Anual tras instalación. -/
def plazoReglamentoEscuelaMesesDT1_2 : Meses := ⟨3⟩
def plazoDelegadoEscuelaMesesDT1_2 : Meses := ⟨2⟩
def plazoPlanAnualEscuelaMesesDT1_2 : Meses := ⟨1⟩

def cronogramaEscuelaJudicialEnPlazoDT1_2
    (mesesReglamento mesesDelegado mesesPlanTrasInstalacion : Meses) : Bool :=
  decide (mesesReglamento.valor ≤ plazoReglamentoEscuelaMesesDT1_2.valor) &&
  decide (mesesDelegado.valor ≤ plazoDelegadoEscuelaMesesDT1_2.valor) &&
  decide (mesesPlanTrasInstalacion.valor ≤ plazoPlanAnualEscuelaMesesDT1_2.valor)

/-- Disposición Transitoria Segunda (reforma 2020): `4` meses para normativa interna. -/
def plazoNormativaReformaMesesDT2_2 : Meses := ⟨4⟩

def normativaReformaEnPlazoDT2_2 (meses : Meses) : Bool :=
  decide (meses.valor ≤ plazoNormativaReformaMesesDT2_2.valor)

/-- Disposición Transitoria Tercera (reforma 2020): `3` meses para Primer Plan de Justicia Abierta. -/
def plazoPlanJusticiaAbiertaMesesDT3_2 : Meses := ⟨3⟩

def planJusticiaAbiertaEnPlazoDT3_2 (meses : Meses) : Bool :=
  decide (meses.valor ≤ plazoPlanJusticiaAbiertaMesesDT3_2.valor)

/-- Disposición Transitoria Cuarta (reforma 2020): `6` meses para parámetros estadísticos de
    violencia y entrega semestral (`6` meses) de información por Policía Nacional y SNAI. -/
def plazoParametrosEstadisticosMesesDT4_2 : Meses := ⟨6⟩

def interoperabilidadViolenciaEnPlazoDT4_2 (mesesParametros mesesReporte : Meses) : Bool :=
  decide (mesesParametros.valor ≤ plazoParametrosEstadisticosMesesDT4_2.valor) &&
  decide (mesesReporte.valor ≤ plazoParametrosEstadisticosMesesDT4_2.valor)

/-- Disposición Transitoria Quinta (reforma 2020): `2` meses para reglamento de firmas electrónicas. -/
def plazoReglamentoFirmasMesesDT5_2 : Meses := ⟨2⟩

def reglamentoFirmasEnPlazoDT5_2 (meses : Meses) : Bool :=
  decide (meses.valor ≤ plazoReglamentoFirmasMesesDT5_2.valor)

/-- Disposición Transitoria Sexta (reforma 2020): `6` meses para inicio de interoperabilidad. -/
def plazoInteroperabilidadMesesDT6_2 : Meses := ⟨6⟩

def inicioInteroperabilidadEnPlazoDT6_2 (meses : Meses) : Bool :=
  decide (meses.valor ≤ plazoInteroperabilidadMesesDT6_2.valor)

/-- Disposición Transitoria Séptima (reforma 2020): `4` meses para planes integrales de formación. -/
def plazoPlanesFormacionMesesDT7_2 : Meses := ⟨4⟩

def planesFormacionEnPlazoDT7_2 (meses : Meses) : Bool :=
  decide (meses.valor ≤ plazoPlanesFormacionMesesDT7_2.valor)

/-- Disposición Transitoria Octava (reforma 2020): `3` meses para instructivo de mediación intraprocesal. -/
def plazoInstructivoMediacionMesesDT8_2 : Meses := ⟨3⟩

def instructivoMediacionEnPlazoDT8_2 (meses : Meses) : Bool :=
  decide (meses.valor ≤ plazoInstructivoMediacionMesesDT8_2.valor)

/-- Disposición Transitoria Novena (reforma 2020): `2` meses para entrega de recursos por Finanzas. -/
def plazoRecursosTelematicosMesesDT9_2 : Meses := ⟨2⟩

def entregaRecursosTelematicosEnPlazoDT9_2 (meses : Meses) : Bool :=
  decide (meses.valor ≤ plazoRecursosTelematicosMesesDT9_2.valor)

/-- Disposición Transitoria Décima (reforma 2020): `3` meses tras recursos para plataforma notarial
    segura y `1` mes desde vigencia para protocolo de herramientas electrónicas. -/
def plazoPlataformaNotarialMesesDT10_2 : Meses := ⟨3⟩
def plazoProtocoloNotarialMesesDT10_2 : Meses := ⟨1⟩

def plataformaNotarialEnPlazoDT10_2 (mesesPlataforma mesesProtocolo : Meses) : Bool :=
  decide (mesesPlataforma.valor ≤ plazoPlataformaNotarialMesesDT10_2.valor) &&
  decide (mesesProtocolo.valor ≤ plazoProtocoloNotarialMesesDT10_2.valor)

/-- Disposición Transitoria Undécima (reforma 2020): `12` meses para Sistema Único de Notificación. -/
def plazoSistemaUnicoNotifMesesDT11_2 : Meses := ⟨12⟩

def sistemaUnicoNotifEnPlazoDT11_2 (meses : Meses) : Bool :=
  decide (meses.valor ≤ plazoSistemaUnicoNotifMesesDT11_2.valor)

/-- Disposición Transitoria Duodécima (reforma 2020): obligatoriedad de buzón electrónico
    ciudadano desde `2024` para mayores de edad (`≥ 18` años) y menores de `65` años. -/
def anioInicioBuzonObligatorioDT12_2 : Nat := 2024
def edadMinimaBuzonDT12_2 : Anios := ⟨18⟩
def edadLimiteExclusivaBuzonDT12_2 : Anios := ⟨65⟩

def obligadoBuzonElectronicoDT12_2 (anioActual : Nat) (edad : Anios) : Bool :=
  decide (anioActual ≥ anioInicioBuzonObligatorioDT12_2) &&
  decide (edad.valor ≥ edadMinimaBuzonDT12_2.valor &&
          edad.valor < edadLimiteExclusivaBuzonDT12_2.valor)

/-- Disposición Transitoria Décimo Tercera (reforma 2020): registro en SINE en máximo `1` mes. -/
def plazoRegistroSINE_MesesDT13_2 : Meses := ⟨1⟩

def registroSINE_EnPlazoDT13_2 (meses : Meses) : Bool :=
  decide (meses.valor ≤ plazoRegistroSINE_MesesDT13_2.valor)

/-- Disposición Transitoria Décimo Cuarta (reforma 2020): reelección única de notarios ingresados
    por concurso desde `2013` prorrogados si cumplieron estándares de rendimiento. -/
def anioMinConcursoNotarioDT14_2 : Nat := 2013

def notarioElegibleReeleccionDT14_2
    (anioIngresoConcurso : Nat) (prorrogado cumplioEstandares : Bool) : Bool :=
  prorrogado && cumplioEstandares &&
  decide (anioIngresoConcurso ≥ anioMinConcursoNotarioDT14_2)

/-- Disposición Transitoria Décimo Quinta (reforma 2020): vigencia de reforma al Art. 109 num. 7
    desde publicación en RO, sin perjuicio de retroactividad declarada en Sentencia CC 3-19-CN/20. -/
def aplicaReformaArt109Num7_DT15_2 (publicadaEnRO cubiertaPorRetroactividadCC : Bool) : Bool :=
  publicadaEnRO || cubiertaPorRetroactividadCC

/-- Disposición Transitoria Décimo Sexta (reforma 2020): continuidad de jueces de garantías penales
    en causas de corrupción y crimen organizado hasta implementación de órganos especializados. -/
def juezPenalMantieneCompetenciaDT16_2 (organosEspecializadosImplementados : Bool) : Bool :=
  !organosEspecializadosImplementados

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque04 (73/73 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-306", categoria := .regla_determinista, resumen := "Exención notarial para adultos mayores en actos unilaterales y prohibición de asumir cuota ajena en bilaterales.", funcionesAsociadas := ["pagoNotarialAdultoMayorValidoArt306"] }
  , { unidadId := "art-307", categoria := .regla_determinista, resumen := "Archivo Nacional Notarial, conservación 5 años, remisión anual en enero, cese en 30d, índice en 15d y trimestre.", funcionesAsociadas := ["conservacionProtocoloNotarioAniosArt307", "mesLimiteRemisionProtocoloArt307", "plazoRemisionCeseProtocoloDiasArt307", "plazoIndiceMensualProtocoloDiasArt307", "mesesPrimerTrimestreArchivoArt307", "cumplimientoArchivoNotarialArt307"] }
  , { unidadId := "art-308", categoria := .no_operativa, resumen := "Norma remisoria introductoria al capítulo de depositarios judiciales, síndicos y liquidadores de costas.", funcionesAsociadas := [] }
  , { unidadId := "art-309", categoria := .regla_determinista, resumen := "Impedimento de depositarios, síndicos y liquidadores por interés propio, cónyuge o parentesco (4to/2do grado).", funcionesAsociadas := ["maxConsanguinidadAuxiliarArt309", "maxAfinidadAuxiliarArt309", "auxiliarJudicialImpedidoArt309"] }
  , { unidadId := "art-310", categoria := .regla_derrotable, resumen := "Designación de depositario propuesto por solicitante o poseedor con caución total ante oposición justificada.", funcionesAsociadas := ["designacionDepositarioValidaArt310"] }
  , { unidadId := "art-311", categoria := .regla_determinista, resumen := "Intervención de depositarios judiciales en embargos y secuestros según conste en acta.", funcionesAsociadas := ["intervencionDepositarioValidaArt311"] }
  , { unidadId := "art-312", categoria := .regla_determinista, resumen := "Fianza reglamentaria, pérdida de derechos y pago de diferencia si la cosa produjo más de lo recaudado.", funcionesAsociadas := ["diferenciaDeudaDepositarioCentavosArt312", "pierdeDerechosDepositarioArt312"] }
  , { unidadId := "art-313", categoria := .regla_determinista, resumen := "Prohibición de uso o aprovechamiento de cosa depositada y deber de procurar frutos.", funcionesAsociadas := ["gestionDepositarioLicitaArt313"] }
  , { unidadId := "art-314", categoria := .regla_mixta, resumen := "Remate en línea anticipado por conservación onerosa o grave desvalorización, previo avalúo y audiencia.", funcionesAsociadas := ["remateAnticipadoDepositarioValidoArt314"] }
  , { unidadId := "art-315", categoria := .regla_determinista, resumen := "Sujeción de empleados dependientes de depositarios judiciales al Código del Trabajo.", funcionesAsociadas := ["personalDepositarioBajoCodigoTrabajoArt315"] }
  , { unidadId := "art-316", categoria := .regla_determinista, resumen := "Deberes del síndico: depósito diario e informe contable cada 6 meses bajo pena de destitución.", funcionesAsociadas := ["periodoInformeSindicoMesesArt316", "gestionSindicoValidaArt316"] }
  , { unidadId := "art-317", categoria := .regla_determinista, resumen := "Liquidación de costas procesales y prohibición de actuación como liquidador a servidores judiciales.", funcionesAsociadas := ["liquidadorCostasHabilitadoArt317"] }
  , { unidadId := "art-318", categoria := .no_operativa, resumen := "Mandato programático de adopción de políticas, planes y proyectos de Justicia Abierta.", funcionesAsociadas := [] }
  , { unidadId := "art-319", categoria := .regla_determinista, resumen := "Transparencia, acceso a datos abiertos y entrega semestral (6 meses) al Registro Único de Violencia.", funcionesAsociadas := ["periodicidadReporteViolenciaMesesArt319", "reporteViolenciaOportunoArt319"] }
  , { unidadId := "art-320", categoria := .no_operativa, resumen := "Ejes programáticos de participación ciudadana en las políticas de la Función Judicial.", funcionesAsociadas := [] }
  , { unidadId := "art-321", categoria := .no_operativa, resumen := "Directriz programática de involucramiento de organizaciones sociales para servicio de calidad y calidez.", funcionesAsociadas := [] }
  , { unidadId := "art-323", categoria := .no_operativa, resumen := "Principio declarativo de la abogacía como función social y garantía de defensa de libre elección.", funcionesAsociadas := [] }
  , { unidadId := "art-325", categoria := .regla_determinista, resumen := "Libro del Foro de Abogados y envío de nómina de graduados en 8 días por facultades de derecho.", funcionesAsociadas := ["plazoRemisionGraduadosDiasArt325", "registroForoYRemisionEnPlazoArt325"] }
  , { unidadId := "art-326", categoria := .regla_determinista, resumen := "Carné de matrícula profesional y prohibición absoluta de entrega sin práctica preprofesional.", funcionesAsociadas := ["entregaCarneAbogadoValidaArt326"] }
  , { unidadId := "art-327", categoria := .regla_derrotable, resumen := "Patrocinio obligatorio de abogado y firma de escritos, salvo garantías jurisdiccionales y jueces de paz.", funcionesAsociadas := ["comparecenciaYEscritoValidosArt327"] }
  , { unidadId := "art-328", categoria := .regla_derrotable, resumen := "Incompatibilidades funcionales de patrocinio y excepciones (concejales suplentes, juntas parroquiales, defensa propia).", funcionesAsociadas := ["CargoPublicoPatrocinioArt328", "puedePatrocinarPorFuncionArt328"] }
  , { unidadId := "art-330", categoria := .regla_determinista, resumen := "Deberes del abogado y exigencia de nombre legible, número de matrícula y firma original en escritos.", funcionesAsociadas := ["escritoAbogadoAdmisibleArt330"] }
  , { unidadId := "art-331", categoria := .regla_derrotable, resumen := "Derechos del abogado en el patrocinio y pago íntegro de honorarios ante relevo sin justo motivo.", funcionesAsociadas := ["procedePagoIntegroRelevoArt331"] }
  , { unidadId := "art-333", categoria := .regla_derrotable, resumen := "Exención de poder especial para impugnar, prohibición de gestor de negocios y suficiencia de procuración.", funcionesAsociadas := ["comparecenciaProcuracionValidaArt333"] }
  , { unidadId := "art-334", categoria := .regla_determinista, resumen := "Estudios jurídicos colectivos: aviso obligatorio al CJ, sustitución indistinta y solidaridad en costas.", funcionesAsociadas := ["estudioJuridicoColectivoHabilitadoArt334"] }
  , { unidadId := "art-335", categoria := .regla_derrotable, resumen := "Prohibiciones al abogado en el patrocinio, salvo justa razón, notificación previa o fuerza mayor.", funcionesAsociadas := ["incurreEnProhibicionPatrocinioArt335"] }
  , { unidadId := "art-336", categoria := .regla_determinista, resumen := "Multas a abogados hasta 3 SBU y suspensión en el Foro por mora de 3 meses hasta el pago.", funcionesAsociadas := ["topeMultaAbogadoSBUArt336", "plazoMoraSuspensionForoMesesArt336", "multaAbogadoValidaArt336", "suspendidoPorMoraMultaArt336"] }
  , { unidadId := "art-337", categoria := .regla_derrotable, resumen := "Causales de suspensión del abogado y suspensión fija de 2 meses por inasistencia injustificada a audiencia.", funcionesAsociadas := ["CausalSuspensionAbogadoArt337", "duracionSuspensionInasistenciaMesesArt337", "suspensionProfesionalProcedeArt337"] }
  , { unidadId := "art-338", categoria := .regla_determinista, resumen := "Sumario de suspensión por dirección regional (mayoría absoluta), duración de 1 a 6 meses y recurso al Pleno.", funcionesAsociadas := ["minSuspensionAbogadoMesesArt338", "maxSuspensionAbogadoMesesArt338", "resolucionSuspensionAbogadoValidaArt338"] }
  , { unidadId := "art-339", categoria := .regla_determinista, resumen := "Práctica preprofesional obligatoria de 1 año lectivo de asistencia legal gratuita para egresados de derecho.", funcionesAsociadas := ["duracionPracticaPreprofAniosArt339", "cumplePracticaObligatoriaArt339"] }
  , { unidadId := "art-340", categoria := .regla_determinista, resumen := "Naturaleza no laboral de la práctica y suspensión disciplinaria máxima de 1 año (2 años en reincidencia).", funcionesAsociadas := ["suspensionPrimeraPracticaAniosArt340", "suspensionReincidenciaPracticaAniosArt340", "sancionSuspensionPracticaValidaArt340"] }
  , { unidadId := "art-341", categoria := .regla_determinista, resumen := "Evaluación satisfactoria del jefe inmediato y expedición de Certificado de Aptitud Profesional por el CJ.", funcionesAsociadas := ["procedeCertificadoAptitudArt341"] }
  , { unidadId := "art-342", categoria := .regla_determinista, resumen := "Exoneración de la práctica por 2 años de servicio en consultorio gratuito universitario o pasantía judicial.", funcionesAsociadas := ["minExoneracionPracticaAniosArt342", "exoneradoPracticaPreprofArt342"] }
  , { unidadId := "art-343", categoria := .regla_determinista, resumen := "Límites constitucionales y de derechos de las mujeres en el ejercicio de la jurisdicción indígena.", funcionesAsociadas := ["decisionJusticiaIndigenaValidaArt343"] }
  , { unidadId := "art-344", categoria := .regla_derrotable, resumen := "Principios de diversidad, igualdad, non bis in idem (salvo control CC), pro jurisdicción indígena e interculturalidad.", funcionesAsociadas := ["PrincipioInterculturalArt344", "actuacionInterculturalValidaArt344"] }
  , { unidadId := "art-345", categoria := .regla_determinista, resumen := "Declinación de competencia a favor de justicia indígena previo término probatorio de 3 días y juramento.", funcionesAsociadas := ["terminoProbatorioDeclinacionDiasArt345", "declinacionCompetenciaIndigenaProcedeArt345"] }
  , { unidadId := "art-346", categoria := .regla_determinista, resumen := "Coordinación y capacitación del CJ sin facultad de gobierno o administración sobre la justicia indígena.", funcionesAsociadas := ["coordinacionCJ_ConIndigenaLicitaArt346"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Plazo máximo de 30 días desde posesión del nuevo CJ para convocar concurso de la Corte Nacional de Justicia.", funcionesAsociadas := ["plazoConvocatoriaCNJ_DiasDT2", "convocatoriaCNJ_EnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Plazo de 180 días para implementar juzgados de familia, mujer, niñez y adolescencia y contravenciones.", funcionesAsociadas := ["plazoJuzgadosFamiliaDiasDT3", "implementacionJuzgadosEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Funcionamiento transitorio de tribunales distritales contencioso administrativo y fiscal hasta integración de salas.", funcionesAsociadas := ["tribunalesDistritalesVigentesDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_derrotable, resumen := "Estabilidad de servidores previa evaluación en 180 días y requisito de título jurídico en judicaturas.", funcionesAsociadas := ["plazoEvaluacionEstabilidadDiasDT5", "mantieneEstabilidadTransitoriaDT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "Transición de Defensoría Pública, convocatoria CPCCS con 3 meses de antelación y consultorios universitarios.", funcionesAsociadas := ["antelacionConcursoDPG_MesesDT6", "inicioSeleccionDPG_OportunoDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista, resumen := "Plazos transitorios notariales: 360d nuevo sistema, 30d declaración juramentada, 90d tasas y 1 año Archivo.", funcionesAsociadas := ["plazoSistemaNotarialDiasDT7", "plazoDeclaracionNotarialDiasDT7", "plazoFijacionTasasNotarialesDiasDT7", "plazoArchivoNotarialAniosDT7", "transicionNotarialEnPlazoDT7"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_derrotable, resumen := "Plazos del Foro de Abogados: 180d inscripción, 1 año obligatoriedad de credencial y 30d estudios colectivos.", funcionesAsociadas := ["plazoInscripcionForoDiasDT8", "plazoCredencialObligatoriaAniosDT8", "plazoRegistroEstudioDiasDT8", "cumplimientoTransitorioAbogadosDT8"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_derrotable, resumen := "Plazo máximo de 1 año para que el CJ dicte reglamentos de funcionamiento salvo plazo distinto.", funcionesAsociadas := ["plazoReglamentosCJ_AniosDT9", "reglamentosCJ_EnPlazoDT9"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_derrotable, resumen := "Traspaso de procesos en curso sin nulidad y reglamento de prácticas en 90d para cohortes posteriores a 2009.", funcionesAsociadas := ["plazoReglamentoPracticasDiasDT10", "anioCortePracticasDT10", "practicaExigibleAEstudianteDT10"] }
  , { unidadId := "disposicion-transitoria-duodecima", categoria := .regla_determinista, resumen := "Asunción de facultades del CJ sobre la Fiscalía General del Estado 30 días después de su posesión.", funcionesAsociadas := ["plazoAsuncionFGEDiasDT12", "cjAsumeFacultadesFGE_DT12"] }
  , { unidadId := "disposicion-transitoria-decima-tercera", categoria := .regla_determinista, resumen := "Traspaso de causas de Presidencia CSJ y aplicación del CPP común a nuevos procesos militares y policiales.", funcionesAsociadas := ["usaCodigoProcedimientoPenalComunDT13"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta", categoria := .regla_determinista, resumen := "Traspaso por sorteo a Jueces Nacionales titulares de causas de conjueces permanentes de ex CSJ.", funcionesAsociadas := ["traspasoConjuecesPermanentesValidoDT14"] }
  , { unidadId := "disposicion-transitoria-decima-quinta", categoria := .regla_determinista, resumen := "Piso mínimo de jueces de violencia contra la mujer igual al de comisarios y requisito de especialización.", funcionesAsociadas := ["designacionJuecesViolenciaValidaDT15"] }
  , { unidadId := "disposicion-transitoria-unica", categoria := .no_operativa, resumen := "Disposiciones reformatorias y derogatorias expresas a otros cuerpos normativos externos al COFJ.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-unica-2", categoria := .no_operativa, resumen := "Epígrafe de inserción de ley reformatoria R.O. 038-S sin contenido dispositivo.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-unica-3", categoria := .regla_determinista, resumen := "Remisión de procesos penales por ilícitos tributarios y aduaneros de acción pública a Tribunales Penales.", funcionesAsociadas := ["remiteIlicitoTributarioATribunalPenalDTU3"] }
  , { unidadId := "disposicion-general-unica", categoria := .no_operativa, resumen := "Epígrafe introductorio de disposiciones generales agregadas por R.O. 345-S.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Cese en renovación parcial de la CNJ al cumplir 9 años o completar el período del reemplazado.", funcionesAsociadas := ["periodoMaximoJuezCNJ_AniosDG1", "cesaPorRenovacionCNJ_DG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista, resumen := "Competencia inexcusable de jueces de violencia sobre delitos contra la integridad sexual y reproductiva.", funcionesAsociadas := ["competenciaDelitosSexualesViolenciaDG2"] }
  , { unidadId := "disposicion-transitoria-unica-4", categoria := .no_operativa, resumen := "Epígrafe introductorio de disposiciones transitorias agregadas por R.O. 345-S.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera-2", categoria := .regla_determinista, resumen := "Plazos Escuela de la Función Judicial: 3 meses reglamento, 2 meses delegado CNJ y 1 mes Plan Anual.", funcionesAsociadas := ["plazoReglamentoEscuelaMesesDT1_2", "plazoDelegadoEscuelaMesesDT1_2", "plazoPlanAnualEscuelaMesesDT1_2", "cronogramaEscuelaJudicialEnPlazoDT1_2"] }
  , { unidadId := "disposicion-transitoria-segunda-2", categoria := .regla_determinista, resumen := "Plazo máximo de 4 meses para expedición de reglamentos y normativa interna de reforma 2020.", funcionesAsociadas := ["plazoNormativaReformaMesesDT2_2", "normativaReformaEnPlazoDT2_2"] }
  , { unidadId := "disposicion-transitoria-tercera-2", categoria := .regla_determinista, resumen := "Plazo máximo de 3 meses para construir el Primer Plan de Justicia Abierta (2021-2023).", funcionesAsociadas := ["plazoPlanJusticiaAbiertaMesesDT3_2", "planJusticiaAbiertaEnPlazoDT3_2"] }
  , { unidadId := "disposicion-transitoria-cuarta-2", categoria := .regla_determinista, resumen := "Plazo de 6 meses para parámetros estadísticos de violencia y entrega semestral por Policía y SNAI.", funcionesAsociadas := ["plazoParametrosEstadisticosMesesDT4_2", "interoperabilidadViolenciaEnPlazoDT4_2"] }
  , { unidadId := "disposicion-transitoria-quinta-2", categoria := .regla_determinista, resumen := "Plazo de 2 meses para dictar reglamento de entrega y seguridades de firmas electrónicas judiciales.", funcionesAsociadas := ["plazoReglamentoFirmasMesesDT5_2", "reglamentoFirmasEnPlazoDT5_2"] }
  , { unidadId := "disposicion-transitoria-sexta-2", categoria := .regla_determinista, resumen := "Plazo de 6 meses para iniciar procesos de interoperabilidad entre CJ, FGE, DP y Policía Nacional.", funcionesAsociadas := ["plazoInteroperabilidadMesesDT6_2", "inicioInteroperabilidadEnPlazoDT6_2"] }
  , { unidadId := "disposicion-transitoria-septima-2", categoria := .regla_determinista, resumen := "Plazo de 4 meses para aprobar planes integrales de formación para especialización en violencia y niñez.", funcionesAsociadas := ["plazoPlanesFormacionMesesDT7_2", "planesFormacionEnPlazoDT7_2"] }
  , { unidadId := "disposicion-transitoria-octava-2", categoria := .regla_determinista, resumen := "Plazo de 3 meses para diseñar instructivo operativo de sorteo de causas de mediación intraprocesal.", funcionesAsociadas := ["plazoInstructivoMediacionMesesDT8_2", "instructivoMediacionEnPlazoDT8_2"] }
  , { unidadId := "disposicion-transitoria-novena-2", categoria := .regla_determinista, resumen := "Plazo máximo de 2 meses para entrega de recursos de plataforma telemática notarial por Finanzas.", funcionesAsociadas := ["plazoRecursosTelematicosMesesDT9_2", "entregaRecursosTelematicosEnPlazoDT9_2"] }
  , { unidadId := "disposicion-transitoria-decima-2", categoria := .regla_determinista, resumen := "Plazo de 3 meses tras transferencia para plataforma telemática notarial y 1 mes para protocolo.", funcionesAsociadas := ["plazoPlataformaNotarialMesesDT10_2", "plazoProtocoloNotarialMesesDT10_2", "plataformaNotarialEnPlazoDT10_2"] }
  , { unidadId := "disposicion-transitoria-undecima-2", categoria := .regla_determinista, resumen := "Plazo máximo de 12 meses para creación y funcionamiento del Sistema Único de Notificación y buzón.", funcionesAsociadas := ["plazoSistemaUnicoNotifMesesDT11_2", "sistemaUnicoNotifEnPlazoDT11_2"] }
  , { unidadId := "disposicion-transitoria-duodecima-2", categoria := .regla_determinista, resumen := "Uso obligatorio de buzón electrónico ciudadano desde 2024 para mayores de 18 y menores de 65 años.", funcionesAsociadas := ["anioInicioBuzonObligatorioDT12_2", "edadMinimaBuzonDT12_2", "edadLimiteExclusivaBuzonDT12_2", "obligadoBuzonElectronicoDT12_2"] }
  , { unidadId := "disposicion-transitoria-decimotercera", categoria := .regla_determinista, resumen := "Plazo máximo de 1 mes para registro de entidades públicas y órganos judiciales en el SINE.", funcionesAsociadas := ["plazoRegistroSINE_MesesDT13_2", "registroSINE_EnPlazoDT13_2"] }
  , { unidadId := "disposicion-transitoria-decimocuarta", categoria := .regla_determinista, resumen := "Reelección excepcional por única vez de notarios ingresados desde 2013 que cumplan estándares.", funcionesAsociadas := ["anioMinConcursoNotarioDT14_2", "notarioElegibleReeleccionDT14_2"] }
  , { unidadId := "disposicion-transitoria-decimoquinta", categoria := .regla_derrotable, resumen := "Vigencia de reforma al Art. 109 num. 7 desde publicación en RO sin perjuicio de Sentencia CC 3-19-CN/20.", funcionesAsociadas := ["aplicaReformaArt109Num7_DT15_2"] }
  , { unidadId := "disposicion-transitoria-decimosexta", categoria := .regla_determinista, resumen := "Competencia transitoria de jueces de garantías penales en corrupción y crimen organizado.", funcionesAsociadas := ["juezPenalMantieneCompetenciaDT16_2"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cofj_b4_adulto_mayor_no_asume_cuota_ajena_art306 :
    ∀ (cobra : Bool),
      pagoNotarialAdultoMayorValidoArt306 true false cobra true = false := by
  intro cobra
  cases cobra <;> rfl

theorem thm_cofj_b4_carne_prohibido_sin_practica_art326 :
    entregaCarneAbogadoValidaArt326 false = false := by
  rfl

theorem thm_cofj_b4_servidor_judicial_prohibido_liquidador_art317 :
    liquidadorCostasHabilitadoArt317 true = false := by
  rfl

theorem thm_cofj_b4_multa_abogado_tope_3_sbu_art336 :
    ∀ (m : SBU), m.cantidad > 3 → multaAbogadoValidaArt336 m = false := by
  intro m hm
  unfold multaAbogadoValidaArt336 topeMultaAbogadoSBUArt336
  simp only [decide_eq_false_iff_not, Bool.and_eq_true, decide_eq_true_eq]
  omega

theorem thm_cofj_b4_suspension_abogado_fuera_rango_invalida_art338 :
    ∀ (defensa mayoria : Bool) (d : Meses),
      (d.valor = 0 ∨ d.valor > 6) →
      resolucionSuspensionAbogadoValidaArt338 defensa mayoria d = false := by
  intro defensa mayoria d hd
  unfold resolucionSuspensionAbogadoValidaArt338 minSuspensionAbogadoMesesArt338 maxSuspensionAbogadoMesesArt338
  simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not, Bool.and_eq_true, decide_eq_true_eq]
  right
  omega

theorem thm_cofj_b4_justicia_indigena_nunca_valida_violacion_mujeres_art343 :
    ∀ (amb part ddhh : Bool),
      decisionJusticiaIndigenaValidaArt343 amb part ddhh true = false := by
  intro amb part ddhh
  cases amb <;> cases part <;> cases ddhh <;> rfl

theorem thm_cofj_b4_cj_sin_gobierno_sobre_justicia_indigena_art346 :
    coordinacionCJ_ConIndigenaLicitaArt346 true = false := by
  rfl

theorem thm_cofj_b4_buzon_excluye_menores_18_y_adultos_mayores_dt12_2 :
    ∀ (anio : Nat) (edad : Anios),
      (edad.valor < 18 ∨ edad.valor ≥ 65) →
      obligadoBuzonElectronicoDT12_2 anio edad = false := by
  intro anio edad he
  unfold obligadoBuzonElectronicoDT12_2 edadMinimaBuzonDT12_2 edadLimiteExclusivaBuzonDT12_2
  simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not, Bool.and_eq_true, decide_eq_true_eq]
  right
  omega

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    pagoNotarialAdultoMayorValidoArt306 true true false false = true ∧
    pagoNotarialAdultoMayorValidoArt306 true true true false = false ∧
    pagoNotarialAdultoMayorValidoArt306 true false false true = false ∧
    cumplimientoArchivoNotarialArt307 ⟨4⟩ 1 false ⟨30⟩ ⟨15⟩ ⟨3⟩ = true ∧
    cumplimientoArchivoNotarialArt307 ⟨5⟩ 1 false ⟨30⟩ ⟨15⟩ ⟨3⟩ = true ∧
    cumplimientoArchivoNotarialArt307 ⟨6⟩ 1 false ⟨30⟩ ⟨15⟩ ⟨3⟩ = false ∧
    cumplimientoArchivoNotarialArt307 ⟨5⟩ 0 false ⟨30⟩ ⟨15⟩ ⟨3⟩ = false ∧
    cumplimientoArchivoNotarialArt307 ⟨5⟩ 2 false ⟨30⟩ ⟨15⟩ ⟨3⟩ = false ∧
    cumplimientoArchivoNotarialArt307 ⟨5⟩ 1 true ⟨29⟩ ⟨15⟩ ⟨3⟩ = true ∧
    cumplimientoArchivoNotarialArt307 ⟨5⟩ 1 true ⟨30⟩ ⟨15⟩ ⟨3⟩ = true ∧
    cumplimientoArchivoNotarialArt307 ⟨5⟩ 1 true ⟨31⟩ ⟨15⟩ ⟨3⟩ = false ∧
    cumplimientoArchivoNotarialArt307 ⟨5⟩ 1 false ⟨30⟩ ⟨14⟩ ⟨3⟩ = true ∧
    cumplimientoArchivoNotarialArt307 ⟨5⟩ 1 false ⟨30⟩ ⟨16⟩ ⟨3⟩ = false ∧
    cumplimientoArchivoNotarialArt307 ⟨5⟩ 1 false ⟨30⟩ ⟨15⟩ ⟨2⟩ = true ∧
    cumplimientoArchivoNotarialArt307 ⟨5⟩ 1 false ⟨30⟩ ⟨15⟩ ⟨4⟩ = false ∧
    auxiliarJudicialImpedidoArt309 false 3 0 = true ∧
    auxiliarJudicialImpedidoArt309 false 4 0 = true ∧
    auxiliarJudicialImpedidoArt309 false 5 0 = false ∧
    auxiliarJudicialImpedidoArt309 false 0 1 = true ∧
    auxiliarJudicialImpedidoArt309 false 0 2 = true ∧
    auxiliarJudicialImpedidoArt309 false 0 3 = false := by
  decide

example :
    designacionDepositarioValidaArt310 true false false false = true ∧
    designacionDepositarioValidaArt310 false true true false = false ∧
    designacionDepositarioValidaArt310 false true true true = true ∧
    intervencionDepositarioValidaArt311 true true = true ∧
    intervencionDepositarioValidaArt311 true false = false ∧
    diferenciaDeudaDepositarioCentavosArt312 ⟨500⟩ ⟨300⟩ = ⟨200⟩ ∧
    diferenciaDeudaDepositarioCentavosArt312 ⟨300⟩ ⟨300⟩ = ⟨0⟩ ∧
    pierdeDerechosDepositarioArt312 ⟨500⟩ ⟨300⟩ true = true ∧
    pierdeDerechosDepositarioArt312 ⟨300⟩ ⟨300⟩ true = false ∧
    gestionDepositarioLicitaArt313 false true false = true ∧
    gestionDepositarioLicitaArt313 true true false = false ∧
    remateAnticipadoDepositarioValidoArt314 true true true true = true ∧
    remateAnticipadoDepositarioValidoArt314 true true false true = false ∧
    personalDepositarioBajoCodigoTrabajoArt315 true = true ∧
    gestionSindicoValidaArt316 true ⟨5⟩ true = true ∧
    gestionSindicoValidaArt316 true ⟨6⟩ true = true ∧
    gestionSindicoValidaArt316 true ⟨7⟩ true = false ∧
    liquidadorCostasHabilitadoArt317 false = true ∧
    reporteViolenciaOportunoArt319 ⟨5⟩ true = true ∧
    reporteViolenciaOportunoArt319 ⟨6⟩ true = true ∧
    reporteViolenciaOportunoArt319 ⟨7⟩ true = false := by
  decide

example :
    registroForoYRemisionEnPlazoArt325 ⟨7⟩ true = true ∧
    registroForoYRemisionEnPlazoArt325 ⟨8⟩ true = true ∧
    registroForoYRemisionEnPlazoArt325 ⟨9⟩ true = false ∧
    entregaCarneAbogadoValidaArt326 true = true ∧
    comparecenciaYEscritoValidosArt327 false true false false = true ∧
    comparecenciaYEscritoValidosArt327 false false false false = false ∧
    puedePatrocinarPorFuncionArt328 .concejoSuplenteOJuntaParroquial true true false = true ∧
    puedePatrocinarPorFuncionArt328 .gerenteFinanciero true false false = false ∧
    puedePatrocinarPorFuncionArt328 .servidorPublicoGeneral false true true = true ∧
    puedePatrocinarPorFuncionArt328 .servidorPublicoGeneral false true false = false ∧
    escritoAbogadoAdmisibleArt330 true true true = true ∧
    escritoAbogadoAdmisibleArt330 true false true = false ∧
    procedePagoIntegroRelevoArt331 true false = true ∧
    procedePagoIntegroRelevoArt331 true true = false ∧
    comparecenciaProcuracionValidaArt333 true false false false = false ∧
    comparecenciaProcuracionValidaArt333 false true false false = true ∧
    estudioJuridicoColectivoHabilitadoArt334 true true = true ∧
    incurreEnProhibicionPatrocinioArt335 false false false true = true ∧
    incurreEnProhibicionPatrocinioArt335 false false false false = false := by
  decide

example :
    multaAbogadoValidaArt336 ⟨2⟩ = true ∧
    multaAbogadoValidaArt336 ⟨3⟩ = true ∧
    multaAbogadoValidaArt336 ⟨4⟩ = false ∧
    suspendidoPorMoraMultaArt336 ⟨2⟩ false = false ∧
    suspendidoPorMoraMultaArt336 ⟨3⟩ false = true ∧
    suspendidoPorMoraMultaArt336 ⟨4⟩ false = true ∧
    suspensionProfesionalProcedeArt337 .inasistenciaAudienciaNecesaria false ⟨1⟩ = false ∧
    suspensionProfesionalProcedeArt337 .inasistenciaAudienciaNecesaria false ⟨2⟩ = true ∧
    suspensionProfesionalProcedeArt337 .inasistenciaAudienciaNecesaria false ⟨3⟩ = false ∧
    resolucionSuspensionAbogadoValidaArt338 true true ⟨0⟩ = false ∧
    resolucionSuspensionAbogadoValidaArt338 true true ⟨1⟩ = true ∧
    resolucionSuspensionAbogadoValidaArt338 true true ⟨2⟩ = true ∧
    resolucionSuspensionAbogadoValidaArt338 true true ⟨5⟩ = true ∧
    resolucionSuspensionAbogadoValidaArt338 true true ⟨6⟩ = true ∧
    resolucionSuspensionAbogadoValidaArt338 true true ⟨7⟩ = false ∧
    cumplePracticaObligatoriaArt339 ⟨0⟩ true = false ∧
    cumplePracticaObligatoriaArt339 ⟨1⟩ true = true ∧
    cumplePracticaObligatoriaArt339 ⟨2⟩ true = true ∧
    sancionSuspensionPracticaValidaArt340 false ⟨1⟩ = true ∧
    sancionSuspensionPracticaValidaArt340 false ⟨2⟩ = false ∧
    sancionSuspensionPracticaValidaArt340 true ⟨1⟩ = true ∧
    sancionSuspensionPracticaValidaArt340 true ⟨2⟩ = true ∧
    sancionSuspensionPracticaValidaArt340 true ⟨3⟩ = false := by
  decide

example :
    procedeCertificadoAptitudArt341 true = true ∧
    exoneradoPracticaPreprofArt342 true ⟨1⟩ = false ∧
    exoneradoPracticaPreprofArt342 true ⟨2⟩ = true ∧
    exoneradoPracticaPreprofArt342 true ⟨3⟩ = true ∧
    decisionJusticiaIndigenaValidaArt343 true true true false = true ∧
    actuacionInterculturalValidaArt344 .nonBisInIdem false false = false ∧
    actuacionInterculturalValidaArt344 .proJurisdiccionIndigena false true = true ∧
    declinacionCompetenciaIndigenaProcedeArt345 true true ⟨2⟩ = true ∧
    declinacionCompetenciaIndigenaProcedeArt345 true true ⟨3⟩ = true ∧
    declinacionCompetenciaIndigenaProcedeArt345 true true ⟨4⟩ = false ∧
    coordinacionCJ_ConIndigenaLicitaArt346 false = true ∧
    convocatoriaCNJ_EnPlazoDT2 ⟨29⟩ = true ∧
    convocatoriaCNJ_EnPlazoDT2 ⟨30⟩ = true ∧
    convocatoriaCNJ_EnPlazoDT2 ⟨31⟩ = false ∧
    implementacionJuzgadosEnPlazoDT3 ⟨179⟩ = true ∧
    implementacionJuzgadosEnPlazoDT3 ⟨180⟩ = true ∧
    implementacionJuzgadosEnPlazoDT3 ⟨181⟩ = false ∧
    tribunalesDistritalesVigentesDT4 false = true ∧
    mantieneEstabilidadTransitoriaDT5 ⟨179⟩ true false true = true ∧
    mantieneEstabilidadTransitoriaDT5 ⟨180⟩ true false true = true ∧
    mantieneEstabilidadTransitoriaDT5 ⟨181⟩ true false true = false := by
  decide

example :
    inicioSeleccionDPG_OportunoDT6 ⟨2⟩ true = false ∧
    inicioSeleccionDPG_OportunoDT6 ⟨3⟩ true = true ∧
    inicioSeleccionDPG_OportunoDT6 ⟨4⟩ true = true ∧
    transicionNotarialEnPlazoDT7 ⟨359⟩ ⟨30⟩ ⟨90⟩ ⟨1⟩ = true ∧
    transicionNotarialEnPlazoDT7 ⟨360⟩ ⟨30⟩ ⟨90⟩ ⟨1⟩ = true ∧
    transicionNotarialEnPlazoDT7 ⟨361⟩ ⟨30⟩ ⟨90⟩ ⟨1⟩ = false ∧
    transicionNotarialEnPlazoDT7 ⟨360⟩ ⟨29⟩ ⟨90⟩ ⟨1⟩ = true ∧
    transicionNotarialEnPlazoDT7 ⟨360⟩ ⟨31⟩ ⟨90⟩ ⟨1⟩ = false ∧
    transicionNotarialEnPlazoDT7 ⟨360⟩ ⟨30⟩ ⟨89⟩ ⟨1⟩ = true ∧
    transicionNotarialEnPlazoDT7 ⟨360⟩ ⟨30⟩ ⟨91⟩ ⟨1⟩ = false ∧
    transicionNotarialEnPlazoDT7 ⟨360⟩ ⟨30⟩ ⟨90⟩ ⟨2⟩ = false ∧
    cumplimientoTransitorioAbogadosDT8 ⟨179⟩ ⟨1⟩ true ⟨30⟩ = true ∧
    cumplimientoTransitorioAbogadosDT8 ⟨180⟩ ⟨1⟩ true ⟨30⟩ = true ∧
    cumplimientoTransitorioAbogadosDT8 ⟨181⟩ ⟨1⟩ true ⟨30⟩ = false ∧
    cumplimientoTransitorioAbogadosDT8 ⟨180⟩ ⟨0⟩ false ⟨30⟩ = true ∧
    cumplimientoTransitorioAbogadosDT8 ⟨180⟩ ⟨1⟩ false ⟨30⟩ = false ∧
    cumplimientoTransitorioAbogadosDT8 ⟨180⟩ ⟨2⟩ false ⟨30⟩ = false ∧
    cumplimientoTransitorioAbogadosDT8 ⟨180⟩ ⟨1⟩ true ⟨29⟩ = true ∧
    cumplimientoTransitorioAbogadosDT8 ⟨180⟩ ⟨1⟩ true ⟨31⟩ = false := by
  decide

example :
    reglamentosCJ_EnPlazoDT9 ⟨1⟩ false = true ∧
    reglamentosCJ_EnPlazoDT9 ⟨2⟩ false = false ∧
    practicaExigibleAEstudianteDT10 ⟨89⟩ 2010 = true ∧
    practicaExigibleAEstudianteDT10 ⟨90⟩ 2010 = true ∧
    practicaExigibleAEstudianteDT10 ⟨91⟩ 2010 = false ∧
    practicaExigibleAEstudianteDT10 ⟨90⟩ 2008 = false ∧
    practicaExigibleAEstudianteDT10 ⟨90⟩ 2009 = false ∧
    practicaExigibleAEstudianteDT10 ⟨90⟩ 2010 = true ∧
    cjAsumeFacultadesFGE_DT12 ⟨29⟩ = false ∧
    cjAsumeFacultadesFGE_DT12 ⟨30⟩ = true ∧
    cjAsumeFacultadesFGE_DT12 ⟨31⟩ = true ∧
    usaCodigoProcedimientoPenalComunDT13 true = true ∧
    traspasoConjuecesPermanentesValidoDT14 true = true ∧
    designacionJuecesViolenciaValidaDT15 10 10 true = true ∧
    designacionJuecesViolenciaValidaDT15 9 10 true = false ∧
    remiteIlicitoTributarioATribunalPenalDTU3 true = true ∧
    cesaPorRenovacionCNJ_DG1 ⟨8⟩ = false ∧
    cesaPorRenovacionCNJ_DG1 ⟨9⟩ = true ∧
    cesaPorRenovacionCNJ_DG1 ⟨10⟩ = true ∧
    competenciaDelitosSexualesViolenciaDG2 true = true := by
  decide

example :
    cronogramaEscuelaJudicialEnPlazoDT1_2 ⟨2⟩ ⟨2⟩ ⟨1⟩ = true ∧
    cronogramaEscuelaJudicialEnPlazoDT1_2 ⟨3⟩ ⟨2⟩ ⟨1⟩ = true ∧
    cronogramaEscuelaJudicialEnPlazoDT1_2 ⟨4⟩ ⟨2⟩ ⟨1⟩ = false ∧
    cronogramaEscuelaJudicialEnPlazoDT1_2 ⟨3⟩ ⟨1⟩ ⟨1⟩ = true ∧
    cronogramaEscuelaJudicialEnPlazoDT1_2 ⟨3⟩ ⟨3⟩ ⟨1⟩ = false ∧
    cronogramaEscuelaJudicialEnPlazoDT1_2 ⟨3⟩ ⟨2⟩ ⟨2⟩ = false ∧
    normativaReformaEnPlazoDT2_2 ⟨3⟩ = true ∧
    normativaReformaEnPlazoDT2_2 ⟨4⟩ = true ∧
    normativaReformaEnPlazoDT2_2 ⟨5⟩ = false ∧
    planJusticiaAbiertaEnPlazoDT3_2 ⟨2⟩ = true ∧
    planJusticiaAbiertaEnPlazoDT3_2 ⟨3⟩ = true ∧
    planJusticiaAbiertaEnPlazoDT3_2 ⟨4⟩ = false ∧
    interoperabilidadViolenciaEnPlazoDT4_2 ⟨5⟩ ⟨6⟩ = true ∧
    interoperabilidadViolenciaEnPlazoDT4_2 ⟨6⟩ ⟨6⟩ = true ∧
    interoperabilidadViolenciaEnPlazoDT4_2 ⟨7⟩ ⟨6⟩ = false ∧
    reglamentoFirmasEnPlazoDT5_2 ⟨1⟩ = true ∧
    reglamentoFirmasEnPlazoDT5_2 ⟨2⟩ = true ∧
    reglamentoFirmasEnPlazoDT5_2 ⟨3⟩ = false ∧
    inicioInteroperabilidadEnPlazoDT6_2 ⟨5⟩ = true ∧
    inicioInteroperabilidadEnPlazoDT6_2 ⟨6⟩ = true ∧
    inicioInteroperabilidadEnPlazoDT6_2 ⟨7⟩ = false := by
  decide

example :
    planesFormacionEnPlazoDT7_2 ⟨3⟩ = true ∧
    planesFormacionEnPlazoDT7_2 ⟨4⟩ = true ∧
    planesFormacionEnPlazoDT7_2 ⟨5⟩ = false ∧
    instructivoMediacionEnPlazoDT8_2 ⟨2⟩ = true ∧
    instructivoMediacionEnPlazoDT8_2 ⟨3⟩ = true ∧
    instructivoMediacionEnPlazoDT8_2 ⟨4⟩ = false ∧
    entregaRecursosTelematicosEnPlazoDT9_2 ⟨1⟩ = true ∧
    entregaRecursosTelematicosEnPlazoDT9_2 ⟨2⟩ = true ∧
    entregaRecursosTelematicosEnPlazoDT9_2 ⟨3⟩ = false ∧
    plataformaNotarialEnPlazoDT10_2 ⟨2⟩ ⟨1⟩ = true ∧
    plataformaNotarialEnPlazoDT10_2 ⟨3⟩ ⟨1⟩ = true ∧
    plataformaNotarialEnPlazoDT10_2 ⟨4⟩ ⟨1⟩ = false ∧
    plataformaNotarialEnPlazoDT10_2 ⟨3⟩ ⟨2⟩ = false ∧
    sistemaUnicoNotifEnPlazoDT11_2 ⟨11⟩ = true ∧
    sistemaUnicoNotifEnPlazoDT11_2 ⟨12⟩ = true ∧
    sistemaUnicoNotifEnPlazoDT11_2 ⟨13⟩ = false ∧
    obligadoBuzonElectronicoDT12_2 2023 ⟨18⟩ = false ∧
    obligadoBuzonElectronicoDT12_2 2024 ⟨18⟩ = true ∧
    obligadoBuzonElectronicoDT12_2 2025 ⟨18⟩ = true ∧
    obligadoBuzonElectronicoDT12_2 2024 ⟨17⟩ = false ∧
    obligadoBuzonElectronicoDT12_2 2024 ⟨19⟩ = true ∧
    obligadoBuzonElectronicoDT12_2 2024 ⟨64⟩ = true ∧
    obligadoBuzonElectronicoDT12_2 2024 ⟨65⟩ = false ∧
    obligadoBuzonElectronicoDT12_2 2024 ⟨66⟩ = false ∧
    registroSINE_EnPlazoDT13_2 ⟨1⟩ = true ∧
    registroSINE_EnPlazoDT13_2 ⟨2⟩ = false ∧
    notarioElegibleReeleccionDT14_2 2012 true true = false ∧
    notarioElegibleReeleccionDT14_2 2013 true true = true ∧
    notarioElegibleReeleccionDT14_2 2014 true true = true ∧
    aplicaReformaArt109Num7_DT15_2 false true = true ∧
    juezPenalMantieneCompetenciaDT16_2 false = true := by
  decide

end LeyesEc.Fase7B.NivelA.COFJ.Bloque04
