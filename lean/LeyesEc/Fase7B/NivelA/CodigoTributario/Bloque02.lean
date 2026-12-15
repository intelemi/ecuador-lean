import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.CodigoTributario.Bloque02

Formalización granular en Lean 4.36.0 puro (sin Mathlib) del Bloque 02 del
**Código Orgánico Tributario** (`codigo-tributario`, `90` unidades:
`art-82` a `art-168`, excluyendo unidades ya formalizadas en el módulo base).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre:
  - Libro Segundo, Título I (Arts. 82–114.1.1): actos administrativos tributarios,
    firmeza y ejecutoria, notificación y plazos, fuerza mayor, determinación directa,
    presuntiva y mixta, rectificación (1 año), recargo 20 %, caducidad e interrupción
    (20 / 15 días, 1 año; 30 días solicitud Art. 94 innom.), deberes formales, reserva,
    deberes de la administración (multa 30–1500 USD), silencio administrativo positivo y
    medios de notificación (prensa 3 veces, 24 h).
  - Libro Segundo, Título II, Capítulos I–V hasta Sec. 2a. Par. 2o. (Arts. 116–168):
    reclamaciones (8/30 días personería, 3+ procurador común, 10 días aclaración),
    pago indebido y en exceso (120 / 20 días), sustanciación y prueba (5 días informes,
    30 días prueba, 20 días audiencia, 120/60/90/30 días resolución), consultas (30 días),
    nulidad y recursos (queja 3/5 días, multa 40–400 USD; revisión 10 días, sumario 5–20 días,
    1 año / 30 días / 5 años, 180 días y ratificación tácita), títulos de crédito (8 días),
    facilidades de pago (24 meses, 20 % inicial, 20+20 días mora), coactiva (10 días
    requerimientos, 20 días auto de pago), solemnidades y embargo (Arts. 165–168).
-/

namespace LeyesEc.Fase7B.NivelA.CodigoTributario.Bloque02

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo del Bloque 02 (90/90 unidades)
-- ============================================================================

def slugNorma : String := "codigo-tributario"
def codigoPadre : String := "CodigoTributario"
def bloqueId : String := "Bloque02"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-82", "art-83", "art-84", "art-85", "art-86", "art-86-innum-1", "art-86-innum-2"
  , "art-87", "art-88", "art-89", "art-90", "art-91", "art-91-1", "art-92", "art-93"
  , "art-94-innum-1", "art-95", "art-96", "art-97", "art-98", "art-99", "art-100"
  , "art-101", "art-103", "art-104", "art-105", "art-106", "art-107", "art-108", "art-109"
  , "art-110", "art-111", "art-112", "art-113", "art-114", "art-114-1", "art-114-1-innum-1"
  , "art-116", "art-117", "art-118", "art-119", "art-120", "art-121", "art-122", "art-123"
  , "art-124", "art-125", "art-126", "art-127", "art-128", "art-129", "art-130", "art-131"
  , "art-132", "art-133", "art-134", "art-135", "art-136", "art-137", "art-138", "art-139"
  , "art-140", "art-141", "art-142", "art-143", "art-143-innum-1", "art-144", "art-145"
  , "art-147", "art-147-innum-1", "art-148", "art-149", "art-150", "art-151", "art-152"
  , "art-153", "art-154", "art-155", "art-156", "art-157", "art-158", "art-159", "art-160"
  , "art-161", "art-162", "art-163", "art-165", "art-166", "art-167", "art-168"
  ]

-- ============================================================================
-- 2. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive SistemaDeterminacionArt88 where
  | porDeclaracionSujetoPasivo
  | porActuacionAdministracion
  | modoMixto
  deriving DecidableEq, Repr, BEq

inductive MedioNotificacionArt107 where
  | enPersona
  | porBoleta
  | porCorreoOMensajeria
  | porPrensaOGacetaDigital
  | porOficio
  | casillaJudicial
  | correspondenciaOElectronicoConfirmable
  | constanciaEscritaEnOficina
  | enEstablecimientoPersonaJuridica
  | medioElectronicoLCEArt56
  | notificacionTacita
  deriving DecidableEq, Repr, BEq

inductive EfectoResolucionSilencioArt134 where
  | terminaControversia
  | elementoDeJuicioSentencia
  | sinEfectoAlguno
  deriving DecidableEq, Repr, BEq

inductive TipoConsultaTributariaArt135 where
  | sujetoPasivoInteresPropioYDirecto
  | entidadGremialOPublica
  deriving DecidableEq, Repr, BEq

inductive CausalNulidadActoArt139 where
  | autoridadManifiestamenteIncompetente
  | prescindenciaProcedimientoConIndefensionOInfluencia
  deriving DecidableEq, Repr, BEq

inductive CausalRecursoRevisionArt143 where
  | evidenteErrorHechoODerecho
  | documentosTrascendentalesFuerzaMayor
  | documentosManifiestamenteNulos
  | documentosPresuntamenteFalsos
  | falsoTestimonioCondenado
  | delitoFuncionarioPublico
  deriving DecidableEq, Repr, BEq

inductive TipoObligacionFacilidadArt152 where
  | tributoOrdinarioDeterminadoOLiquidado
  | tributoPercibidoORetenido
  | pagoAnticipado
  | recuperacionOnerosa
  | aduaneraOrdinaria
  | aduaneraControlPosterior
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables puras y totales + constantes exactas
-- ============================================================================

/-- Art. 82 COT: validez condicionada a autorización/aprobación del director general o delegado,
    y ejecutividad desde que el acto se halla firme o ejecutoriado. -/
def actoTributarioValidoYEjecutivoArt82
    (autorizadoPorDirectorODelegado firme ejecutoriado : Bool) : Bool :=
  autorizadoPorDirectorODelegado && (firme || ejecutoriado)

/-- Art. 83 COT: acto administrativo firme cuando no se presentó reclamo en el plazo legal. -/
def esActoAdministrativoFirmeArt83 (reclamoPresentadoEnPlazo : Bool) : Bool :=
  !reclamoPresentadoEnPlazo

/-- Art. 84 COT: resolución en reclamo ejecutoriada sin recurso ulterior interpuesto o previsto. -/
def esActoAdministrativoEjecutoriadoArt84
    (esResolucionEnReclamo recursoUlteriorPrevisto recursoUlteriorInterpuesto : Bool) : Bool :=
  esResolucionEnReclamo && (!recursoUlteriorPrevisto || !recursoUlteriorInterpuesto)

/-- Art. 85 COT: ineficacia del acto respecto de quien no fue notificado legalmente. -/
def actoEficazPorNotificacionArt85 (notificacionLegalEfectuada : Bool) : Bool :=
  notificacionLegalEfectuada

/-- Art. 86 COT: cómputo desde el día hábil siguiente al de la notificación hasta la última hora
    hábil del vencimiento; obliga por igual a funcionarios e interesados. -/
def plazoEnTerminoDesdeNotificacionArt86
    (diaHabilDesdeNotif plazoLegal : Dias) : EstadoPlazoProcesal :=
  evaluarPlazoProcesal diaHabilDesdeNotif ⟨0⟩ plazoLegal false

/-- Art. 86 inn. 1 COT: corrección de errores de escritura, nombres, cálculo o numéricos
    dentro de los plazos de prescripción. -/
def procedeCorreccionErrorMaterialArt86_1
    (esErrorMaterialONumerico dentroPlazoPrescripcion : Bool) : Bool :=
  esErrorMaterialONumerico && dentroPlazoPrescripcion

/-- Art. 86 inn. 2 COT: suspensión de plazos y términos procesales y de prescripción de cobro
    mientras subsista fuerza mayor o caso fortuito debidamente publicado. -/
def estadoPlazoConFuerzaMayorArt86_2
    (diasTranscurridos diasSuspensionFuerzaMayor plazoMaximo : Dias)
    (fuerzaMayorVigente : Bool) : EstadoPlazoProcesal :=
  evaluarPlazoProcesal diasTranscurridos diasSuspensionFuerzaMayor plazoMaximo fuerzaMayorVigente

/-- Art. 87 COT: base de bienes inmuebles según valor comercial del catastro oficial a la fecha
    del hecho generador o, a falta de este, avalúo pericial con elementos valorativos de esa fecha. -/
def baseImponibleInmuebleArt87
    (constaEnCatastroOficial : Bool) (valorComercialCatastral avaluoPericial : CentavosUSD) : CentavosUSD :=
  if constaEnCatastroOficial then valorComercialCatastral else avaluoPericial

/-- Art. 88 COT: determinación válida cuando corresponde a alguno de los tres sistemas legales. -/
def esSistemaDeterminacionLegalArt88 (s : SistemaDeterminacionArt88) : Bool :=
  match s with
  | .porDeclaracionSujetoPasivo => true
  | .porActuacionAdministracion => true
  | .modoMixto => true

/-- Art. 89 COT: rectificación de errores de hecho o cálculo dentro de `1` año desde la
    declaración, siempre que la administración no hubiere establecido y notificado antes el error. -/
def plazoRectificacionDeclaracionAniosArt89 : Anios := ⟨1⟩

def rectificacionDeclaracionPermitidaArt89
    (aniosDesdeDeclaracion : Anios) (errorNotificadoPreviamentePorAdmin : Bool) : Bool :=
  !errorNotificadoPreviamentePorAdmin &&
  decide (aniosDesdeDeclaracion.valor ≤ plazoRectificacionDeclaracionAniosArt89.valor)

/-- Art. 90 COT: recargo del `20 %` (`2000` bps) sobre el principal de la obligación determinada
    por el sujeto activo, después de imputar pagos previos anteriores al acto de determinación. -/
def recargoDeterminacionBpsArt90 : PuntosBase := ⟨2000⟩

def calcularRecargoDeterminacionArt90
    (principalCentavos pagosPreviosCentavos : CentavosUSD) : CentavosUSD :=
  let saldo := principalCentavos.valor - pagosPreviosCentavos.valor
  ⟨aplicarPuntosBase saldo recargoDeterminacionBpsArt90⟩

/-- Art. 91 COT: validez de determinación directa fundada en declaración, contabilidad, sistemas
    informáticos, cruce de información o documentos de terceros vinculados al hecho generador. -/
def fuenteDeterminacionDirectaValidaArt91
    (usaDeclaracionOContabilidad usaCruceDatosOTerceros : Bool) : Bool :=
  usaDeclaracionOContabilidad || usaCruceDatosOTerceros

/-- Art. 91.1 COT: determinación posterior en catastros/registros por una sola vez (`1`) por cada
    elemento o rubro dentro del plazo de caducidad. -/
def maxDeterminacionesPosterioresPorRubroArt91_1 : Nat := 1

def determinacionCatastralPosteriorPermitidaArt91_1
    (dentroCaducidadArt94 modificacionesPreviasEnRubro : Nat) : Bool :=
  decide (dentroCaducidadArt94 == 1 && modificacionesPreviasEnRubro < maxDeterminacionesPosterioresPorRubroArt91_1)

/-- Art. 92 COT: procedencia de determinación presuntiva cuando no es posible la directa,
    en casos Arts. 24-25 LRTI, de forma motivada y respetando debido proceso. -/
def procedeDeterminacionPresuntivaArt92
    (posibleDeterminacionDirecta faltaDeclaracionTrasNotif docsInaceptables
     aplicaLRTI24o25 debidamenteMotivada : Bool) : Bool :=
  !posibleDeterminacionDirecta && (faltaDeclaracionTrasNotif || docsInaceptables) &&
  aplicaLRTI24o25 && debidamenteMotivada

/-- Art. 93 COT: determinación mixta vincula al contribuyente respecto de los datos requeridos. -/
def determinacionMixtaVinculanteArt93
    (datosRequeridosPorAdmin aportadosPorSujetoPasivo : Bool) : Bool :=
  datosRequeridosPorAdmin && aportadosPorSujetoPasivo

/-- Art. 94 inn. 1 COT: solicitud voluntaria de determinación por autoridades de Función Ejecutiva
    y familiares hasta `2do` grado de consanguinidad y `2do` de afinidad; inicio en `30` días hábiles. -/
def maxGradoConsanguinidadSolicitanteArt94_1 : Nat := 2
def maxGradoAfinidadSolicitanteArt94_1 : Nat := 2
def plazoInicioDeterminacionSolicitudDiasArt94_1 : Dias := ⟨30⟩

def solicitudDeterminacionAutoridadValidaArt94_1
    (esAutoridadEjecutiva gradoConsanguinidad gradoAfinidad : Nat)
    (dentroCaducidad : Bool) (diasParaInicio : Dias) : Bool :=
  let solicitanteHabilitado :=
    esAutoridadEjecutiva == 1 ||
    (gradoConsanguinidad ≥ 1 && gradoConsanguinidad ≤ maxGradoConsanguinidadSolicitanteArt94_1) ||
    (gradoAfinidad ≥ 1 && gradoAfinidad ≤ maxGradoAfinidadSolicitanteArt94_1)
  solicitanteHabilitado && dentroCaducidad &&
  decide (diasParaInicio.valor ≤ plazoInicioDeterminacionSolicitudDiasArt94_1.valor)

/-- Art. 95 COT: interrupción de caducidad sin efecto si no inicia en `20` días hábiles o se
    suspende más de `15` días consecutivos; si faltaba `< 1` año, extensión máxima de `1` año. -/
def plazoInicioFiscalizacionDiasArt95 : Dias := ⟨20⟩
def maxSuspensionFiscalizacionDiasArt95 : Dias := ⟨15⟩
def extensionMaximaCaducidadAniosArt95 : Anios := ⟨1⟩

def ordenDeterminacionMantieneInterrupcionArt95
    (diasParaInicio diasSuspensionConsecutiva : Dias)
    (faltabaMenosDeUnAnio : Bool) (aniosDesdeInterrupcion : Anios) : Bool :=
  let inicioOportuno := diasParaInicio.valor ≤ plazoInicioFiscalizacionDiasArt95.valor
  let sinSuspensionExcesiva := diasSuspensionConsecutiva.valor ≤ maxSuspensionFiscalizacionDiasArt95.valor
  let dentroTopeAnual :=
    if faltabaMenosDeUnAnio then
      aniosDesdeInterrupcion.valor ≤ extensionMaximaCaducidadAniosArt95.valor
    else true
  inicioOportuno && sinSuspensionExcesiva && dentroTopeAnual

/-- Art. 96 COT: cumplimiento de deberes formales (registros, idioma castellano, moneda de curso
    legal, declaraciones, inspecciones, exhibición y comparecencia). -/
def cumpleDeberesFormalesArt96
    (inscritoYActualizado contabilidadCastellanoMonedaLegal presentaDeclaraciones facilitaInspeccion : Bool) : Bool :=
  inscritoYActualizado && contabilidadCastellanoMonedaLegal && presentaDeclaraciones && facilitaInspeccion

/-- Art. 97 COT: el incumplimiento de deberes formales acarrea responsabilidad pecuniaria. -/
def acarreaResponsabilidadPecuniariaArt97 (incumplioDeberFormal : Bool) : Bool :=
  incumplioDeberFormal

/-- Art. 98 COT: deber de comparecer como testigo o exhibir documentos; prohibido requerir a
    ministros de culto, secreto profesional, cónyuge/conviviente o parientes hasta `4to` grado de
    consanguinidad y `2do` de afinidad. -/
def maxGradoConsanguinidadExentoTestigoArt98 : Nat := 4
def maxGradoAfinidadExentoTestigoArt98 : Nat := 2

def puedeRequerirseTestimonioTerceroArt98
    (ministroCultoAsuntoPropio secretoProfesional conyugeOConviviente : Bool)
    (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  let parentescoExento :=
    (gradoConsanguinidad ≥ 1 && gradoConsanguinidad ≤ maxGradoConsanguinidadExentoTestigoArt98) ||
    (gradoAfinidad ≥ 1 && gradoAfinidad ≤ maxGradoAfinidadExentoTestigoArt98)
  !(ministroCultoAsuntoPropio || secretoProfesional || conyugeOConviviente || parentescoExento)

/-- Art. 99 COT: reserva de información tributaria y planes de control; difusión anual de nombres
    y valores pagados o no pagados. -/
def usoInformacionTributariaPermitidoArt99
    (paraFinesPropiosAdmin esDifusionAnualNombresYValores : Bool) : Bool :=
  paraFinesPropiosAdmin || esDifusionAnualNombresYValores

/-- Art. 101 COT: deber de notarios, registradores y funcionarios públicos de exigir cumplimiento
    tributario y comunicar hechos imponibles oportunamente. -/
def controlNotarialYRegistralCumplidoArt101
    (exigioCumplimientoTributario comunicoHechoImponible : Bool) : Bool :=
  exigioCumplimientoTributario && comunicoHechoImponible

/-- Art. 103 COT: sanción por inobservancia de deberes sustanciales de `30` USD a `1500` USD. -/
def multaMinInobservanciaAdminUSDArt103 : DolaresUSD := ⟨30⟩
def multaMaxInobservanciaAdminUSDArt103 : DolaresUSD := ⟨1500⟩

def sancionInobservanciaAdminValidaArt103
    (inobservanciaComprobada reincidencia destitucion : Bool) (multaUSD : DolaresUSD) : Bool :=
  if !inobservanciaComprobada then decide (multaUSD.valor == 0 && !destitucion)
  else if reincidencia then destitucion
  else decide (multaUSD.valor ≥ multaMinInobservanciaAdminUSDArt103.valor &&
               multaUSD.valor ≤ multaMaxInobservanciaAdminUSDArt103.valor)

/-- Art. 104 COT: falta de resolución en el plazo del Art. 132 configura aceptación tácita. -/
def configuraAceptacionTacitaArt104 (vencioPlazoArt132SinResolucion : Bool) : Bool :=
  vencioPlazoArt132SinResolucion

/-- Art. 106 COT: validez de diligencia de notificación por funcionario designado con constancia
    de lugar, día, hora y forma. -/
def diligenciaNotificacionValidaArt106
    (funcionarioDesignado constaLugarDiaHoraYForma : Bool) : Bool :=
  funcionarioDesignado && constaLugarDiaHoraYForma

/-- Art. 107 COT: uso prioritario del domicilio específico señalado (correo o casillero), salvo
    imposibilidad técnica justificada. -/
def medioNotificacionValidoArt107
    (senaloDomicilioEspecifico usoMedioPrioritario imposibilidadTecnicaJustificada : Bool)
    (medio : MedioNotificacionArt107) : Bool :=
  let _ := medio
  !senaloDomicilioEspecifico || usoMedioPrioritario || imposibilidadTecnicaJustificada

/-- Art. 108 COT: notificación personal con entrega de copia/original y firma o testigo en negativa. -/
def notificacionPersonalValidaArt108
    (entregadaEnDomicilioOTrabajo firmoNotificado firmoTestigoAnteNegativa firmoEnConcurrencia : Bool) : Bool :=
  firmoEnConcurrencia || (entregadaEnDomicilioOTrabajo && (firmoNotificado || firmoTestigoAnteNegativa))

/-- Art. 109 COT: notificación por boleta ante imposibilidad de notificación personal, previa
    verificación del domicilio y con requisitos formales. -/
def notificacionPorBoletaValidaArt109
    (ausenteEnPersonal cercioradoDomicilio boletaCompleta constanciaOTestigo : Bool) : Bool :=
  ausenteEnPersonal && cercioradoDomicilio && boletaCompleta && constanciaOTestigo

/-- Art. 110 COT: notificación por correo certificado/paralelo o mensajería con acuse o fijación
    en puerta principal. -/
def notificacionCorreoOMensajeriaValidaArt110
    (constanciaRecepcionPersonal negativaFijadaEnPuertaPrincipal : Bool) : Bool :=
  constanciaRecepcionPersonal || negativaFijadaEnPuertaPrincipal

/-- Art. 111 COT: notificación por la prensa mediante `3` publicaciones en días distintos. -/
def numPublicacionesPrensaArt111 : Nat := 3

def notificacionPrensaValidaArt111
    (supuestoLegalPrensa publicacionesEnDiasDistintos contenidoCompleto : Bool)
    (numeroPublicaciones : Nat) : Bool :=
  supuestoLegalPrensa && publicacionesEnDiasDistintos && contenidoCompleto &&
  decide (numeroPublicaciones ≥ numPublicacionesPrensaArt111)

/-- Art. 112 COT: señalamiento de casilla/domicilio judicial obligatorio cuando requiere patrocinio
    de profesional del derecho. -/
def senalamientoCasillaValidoArt112
    (requierePatrocinioAbogado senaloCasillaODomicilioJudicial : Bool) : Bool :=
  !requierePatrocinioAbogado || senaloCasillaODomicilioJudicial

/-- Art. 113 COT: notificación postal practicada en forma personal o por boleta cumpliendo sus
    formalidades legales. -/
def notificacionPostalValidaArt113
    (empleadoPostalAutorizado cumplioFormaPersonalOBoleta : Bool) : Bool :=
  empleadoPostalAutorizado && cumplioFormaPersonalOBoleta

/-- Art. 114 COT: notificación dentro de las `24` horas de cada día; si se recibe en día u hora
    inhábil surte efectos el primer día hábil siguiente. -/
def horasDiaNotificacionArt114 : Horas := ⟨24⟩

def notificacionEnHorarioValidoYSurteEfectoMismoDiaArt114
    (horaRecepcion : Horas) (esDiaInhabil esHoraInhabil : Bool) : Bool :=
  decide (horaRecepcion.valor ≥ 1 && horaRecepcion.valor ≤ horasDiaNotificacionArt114.valor) &&
  !esDiaInhabil && !esHoraInhabil

/-- Art. 114.1 COT: notificación electrónica facultativa a través de buzón y correos señalados. -/
def notificacionElectronicaFacultativaValidaArt114_1
    (enBuzonElectronico senaladoCorreoElectronico : Bool) : Bool :=
  enBuzonElectronico && senaladoCorreoElectronico

/-- Art. 114.1 inn. 1 COT: deber de notificación electrónica por buzón y correos expresamente
    señalados por los sujetos pasivos. -/
def notificacionElectronicaObligatoriaValidaArt114_1_1
    (buzonElectronico correoExpresamenteSenalado : Bool) : Bool :=
  buzonElectronico && correoExpresamenteSenalado

/-- Art. 116 COT: término prudencial para legitimar personería no menor de `8` días en Ecuador ni
    menor de `30` días en el exterior. -/
def minTerminoLegitimacionEcuadorDiasArt116 : Dias := ⟨8⟩
def minTerminoLegitimacionExteriorDiasArt116 : Dias := ⟨30⟩

def terminoLegitimacionValidoArt116
    (enElExterior : Bool) (terminoConcedidoDias : Dias) : Bool :=
  let minimo := if enElExterior then minTerminoLegitimacionExteriorDiasArt116 else minTerminoLegitimacionEcuadorDiasArt116
  decide (terminoConcedidoDias.valor ≥ minimo.valor)

/-- Art. 117 COT: reclamo conjunto por mismo hecho generador; desde `3` reclamantes es obligatorio
    nombrar procurador común. -/
def umbralProcuradorComunArt117 : Nat := 3

def reclamoConjuntoValidoArt117
    (numReclamantes : Nat) (mismoHechoGenerador nombroProcuradorComun : Bool) : Bool :=
  numReclamantes ≥ 2 && mismoHechoGenerador &&
  (decide (numReclamantes < umbralProcuradorComunArt117) || nombroProcuradorComun)

/-- Art. 118 COT: acumulación obligatoria de expedientes por estrecha relación, mismo hecho
    generador o posible afectación mutua. -/
def procedeAcumulacionExpedientesArt118
    (estrechaRelacion mismoHechoGenerador resolucionAfectaOtro : Bool) : Bool :=
  estrechaRelacion || mismoHechoGenerador || resolucionAfectaOtro

/-- Art. 119 COT: requisitos formales (1–6) del escrito de reclamación. -/
def escritoReclamacionCompletoArt119
    (autoridad identificacionYRegistro domicilio actoYFundamentos peticionConcreta firmaComparecienteYAbogado : Bool) : Bool :=
  autoridad && identificacionYRegistro && domicilio && actoYFundamentos &&
  peticionConcreta && firmaComparecienteYAbogado

/-- Art. 120 COT: aclaración o completación del reclamo dentro de `10` días; de no hacerlo se
    tiene por no presentado. -/
def plazoAclaracionReclamoDiasArt120 : Dias := ⟨10⟩

def evaluarSubsanacionReclamoArt120
    (requeriaAclaracion aclaroCompleto : Bool) (diasTranscurridos : Dias) : Bool :=
  if !requeriaAclaracion then true
  else aclaroCompleto && decide (diasTranscurridos.valor ≤ plazoAclaracionReclamoDiasArt120.valor)

/-- Art. 121 COT: anotación de fecha y número en petición inicial y solo fecha en posteriores,
    con firma de receptor y copia al interesado. -/
def registroPresentacionValidoArt121
    (esPeticionInicial anotoFecha anotoNumero firmoYEntregoCopia : Bool) : Bool :=
  anotoFecha && firmoYEntregoCopia && (!esPeticionInicial || anotoNumero)

/-- Art. 122 COT: supuestos legales de pago indebido. -/
def esPagoIndebidoArt122
    (tributoNoEstablecido exencionLegal sinHechoGenerador exigidoIlegalOFueraMedida : Bool) : Bool :=
  tributoNoEstablecido || exencionLegal || sinHechoGenerador || exigidoIlegalOFueraMedida

/-- Art. 123 COT: devolución de pago en exceso en plazo máximo de `120` días desde solicitud;
    derecho a reclamar dentro de `20` días hábiles desde notificación de negativa total o parcial. -/
def plazoDevolucionPagoExcesoDiasArt123 : Dias := ⟨120⟩
def plazoReclamoNegativaExcesoDiasArt123 : Dias := ⟨20⟩

def evaluarPagoEnExcesoArt123
    (pagado valorLegal : CentavosUSD) (solicitoCompensacion : Bool)
    (diasParaDevolucion diasReclamoDesdeNotif : Dias) : Bool :=
  pagado.valor > valorLegal.valor && !solicitoCompensacion &&
  decide (diasParaDevolucion.valor ≤ plazoDevolucionPagoExcesoDiasArt123.valor) &&
  decide (diasReclamoDesdeNotif.valor ≤ plazoReclamoNegativaExcesoDiasArt123.valor)

/-- Art. 124 COT: impulso de oficio simultáneo y delegación de sustanciación dentro de la
    misma administración. -/
def sustanciacionDelegadaValidaArt124
    (impulsoSimultaneo delegadoMismaAdmin : Bool) : Bool :=
  impulsoSimultaneo && delegadoMismaAdmin

/-- Art. 125 COT: examen restringido a reclamantes/abogados; prohibición de extraer expedientes
    salvo orden del Tribunal Distrital de lo Fiscal. -/
def accesoYCustodiaExpedienteValidoArt125
    (esReclamanteOAbogado intentaExtraer ordenTribunalFiscal : Bool) : Bool :=
  esReclamanteOAbogado && (!intentaExtraer || ordenTribunalFiscal)

/-- Art. 126 COT: envío de datos o informes por entidades públicas en `5` días, salvo prórroga
    por razones fundadas. -/
def plazoEnvioInformesDiasArt126 : Dias := ⟨5⟩

def envioInformesEnPlazoArt126
    (diasTranscurridos : Dias) (terminoMayorFundado : Bool) : Bool :=
  terminoMayorFundado || decide (diasTranscurridos.valor ≤ plazoEnvioInformesDiasArt126.valor)

/-- Art. 127 COT: falta de informes no interrumpe plazo de resolución salvo que fueran pedidos
    por reclamante o sea informe técnico aduanero del Art. 126 inc. 2. -/
def interrumpePlazoPorFaltaInformesArt127
    (solicitadoPorReclamante esInformeTecnicoAduanero : Bool) : Bool :=
  solicitadoPorReclamante || esInformeTecnicoAduanero

/-- Art. 128 COT: admisibilidad probatoria (prohibida confesión de funcionarios; testimonial solo
    cuando no pueda acreditarse de otro modo). -/
def medioPruebaAdmisibleArt128
    (esConfesionFuncionarioPublico esTestimonial otroMedioDisponible : Bool) : Bool :=
  if esConfesionFuncionarioPublico then false
  else if esTestimonial then !otroMedioDisponible
  else true

/-- Art. 129 COT: plazo probatorio no mayor de `30` días. -/
def plazoProbatorioMaxDiasArt129 : Dias := ⟨30⟩

def plazoProbatorioValidoArt129
    (solicitadoONecesario : Bool) (diasConcedidos : Dias) : Bool :=
  solicitadoONecesario && decide (diasConcedidos.valor ≥ 1 && diasConcedidos.valor ≤ plazoProbatorioMaxDiasArt129.valor)

/-- Art. 130 COT: señalamiento de audiencia hasta `20` días antes de vencer el plazo para resolver. -/
def antelacionMinAudienciaDiasArt130 : Dias := ⟨20⟩

def audienciaOportunaArt130 (diasRestantesParaResolver : Dias) : Bool :=
  decide (diasRestantesParaResolver.valor ≥ antelacionMinAudienciaDiasArt130.valor)

/-- Art. 131 COT: suspensión del trámite y plazo de reclamo por orden de determinación
    complementaria ante hechos no considerados, incompletos o inexactos. -/
def procedeSuspensionDeterminacionComplementariaArt131
    (hechosNoConsideradosOInexactos ordenComplementariaEmitida : Bool) : Bool :=
  hechosNoConsideradosOInexactos && ordenComplementariaEmitida

/-- Art. 132 COT: resolución de reclamo en máximo `120` días hábiles (`30` en reclamos aduaneros);
    requerimiento de aclaración hasta `60` días; suspensión máxima `90` días y una sola vez. -/
def plazoResolucionReclamoDiasArt132 : Dias := ⟨120⟩
def plazoMaxRequerimientoDiasArt132 : Dias := ⟨60⟩
def plazoMaxSuspensionRequerimientoDiasArt132 : Dias := ⟨90⟩
def plazoReclamoAduaneroDiasArt132 : Dias := ⟨30⟩

def resolucionReclamoEnPlazoArt132
    (esAduanero huboRequerimiento : Bool) (numSuspensiones : Nat)
    (diaRequerimiento diasSuspension diasEfectivosResolucion : Dias) : Bool :=
  let maxRes := if esAduanero then plazoReclamoAduaneroDiasArt132 else plazoResolucionReclamoDiasArt132
  let reqValido :=
    if !huboRequerimiento then numSuspensiones == 0 && diasSuspension.valor == 0
    else numSuspensiones == 1 &&
         diaRequerimiento.valor ≤ plazoMaxRequerimientoDiasArt132.valor &&
         diasSuspension.valor ≤ plazoMaxSuspensionRequerimientoDiasArt132.valor
  reqValido && decide (diasEfectivosResolucion.valor ≤ maxRes.valor)

/-- Art. 133 COT: resolución motivada conforme Art. 81 y congruente sobre todas las cuestiones. -/
def resolucionMotivadaYCongruenteArt133
    (citaDocumentacionYNomas decideTodasCuestiones : Bool) : Bool :=
  citaDocumentacionYNomas && decideTodasCuestiones

/-- Art. 134 COT: efecto jurídico de resolución expresa emitida luego de configurarse silencio
    administrativo y deducirse acción contenciosa. -/
def efectoResolucionPosteriorSilencioArt134
    (admiteTotalmente admiteParcialmente : Bool) : EfectoResolucionSilencioArt134 :=
  if admiteTotalmente then .terminaControversia
  else if admiteParcialmente then .elementoDeJuicioSentencia
  else .sinEfectoAlguno

/-- Art. 135 COT: validez y carácter vinculante o informativo de la absolución de consulta. -/
def efectoAbsolucionConsultaArt135
    (tipo : TipoConsultaTributariaArt135) (expedidaPorAdminCompetente : Bool) : Bool :=
  if !expedidaPorAdminCompetente then false
  else match tipo with
    | .sujetoPasivoInteresPropioYDirecto => true
    | .entidadGremialOPublica => false

/-- Art. 136 COT: requisitos del escrito de consulta (Art. 119 nums 1,2,3,6, antecedentes,
    opinión personal y documentación). -/
def escritoConsultaCompletoArt136
    (req119_1236 antecedentesClaros opinionPersonal documentosAdjuntos : Bool) : Bool :=
  req119_1236 && antecedentesClaros && opinionPersonal && documentosAdjuntos

/-- Art. 137 COT: absolución de consultas dentro de `30` días de formuladas (salvo necesidad de
    reglamento/disposición general en inciso 2). -/
def plazoAbsolucionConsultaDiasArt137 : Dias := ⟨30⟩

def absolucionConsultaEnPlazoArt137
    (esInciso2RequiereReglamento : Bool) (diasTranscurridos : Dias) : Bool :=
  esInciso2RequiereReglamento || decide (diasTranscurridos.valor ≤ plazoAbsolucionConsultaDiasArt137.valor)

/-- Art. 138 COT: vinculatoriedad de absolución si los datos son exactos y no contraviene ley
    expresa ni es falsedad notoria. -/
def absolucionConsultaVinculanteYValidaArt138
    (datosExactos elementosSuficientes contravieneLeyExpresa : Bool) : Bool :=
  datosExactos && elementosSuficientes && !contravieneLeyExpresa

/-- Art. 139 COT: causales taxativas de nulidad de actos administrativos tributarios. -/
def actoAdministrativoNuloArt139
    (causal : CausalNulidadActoArt139) (obstadoDefensaOInfluyoDecision : Bool) : Bool :=
  match causal with
  | .autoridadManifiestamenteIncompetente => true
  | .prescindenciaProcedimientoConIndefensionOInfluencia => obstadoDefensaOInfluyoDecision

/-- Art. 140 COT: determinación de recurso administrativo admisible (recurso de revisión ante
    máxima autoridad del órgano emisor; numeral 2 derogado/vacío en texto oficial). -/
def recursoAdministrativoDisponibleArt140 (esRecursoRevisionAnteMaximaAutoridad : Bool) : Bool :=
  esRecursoRevisionAnteMaximaAutoridad

/-- Art. 141 COT: queja por falta de atención en plazos legales: traslado por `3` días y resolución
    en `5` días subsiguientes. -/
def plazoTrasladoQuejaDiasArt141 : Dias := ⟨3⟩
def plazoResolucionQuejaDiasArt141 : Dias := ⟨5⟩

def tramiteQuejaEnPlazoArt141 (diasTraslado diasResolucionTrasTraslado : Dias) : Bool :=
  decide (diasTraslado.valor ≤ plazoTrasladoQuejaDiasArt141.valor &&
          diasResolucionTrasTraslado.valor ≤ plazoResolucionQuejaDiasArt141.valor)

/-- Art. 142 COT: queja no suspende competencia; multa al funcionario culpable de `40` a `400` USD
    o destitución en caso de reincidencia. -/
def multaMinQuejaUSDArt142 : DolaresUSD := ⟨40⟩
def multaMaxQuejaUSDArt142 : DolaresUSD := ⟨400⟩

def sancionQuejaAdminValidaArt142
    (culpableNegligenciaODolo reincidencia destitucion suspendeTramite : Bool)
    (multaUSD : DolaresUSD) : Bool :=
  !suspendeTramite &&
  (if !culpableNegligenciaODolo then decide (multaUSD.valor == 0 && !destitucion)
   else if reincidencia then destitucion
   else decide (multaUSD.valor ≥ multaMinQuejaUSDArt142.valor &&
                multaUSD.valor ≤ multaMaxQuejaUSDArt142.valor))

/-- Art. 143 COT: procedencia del recurso extraordinario de revisión bajo sus 6 causales. -/
def procedeCausalRevisionArt143
    (c : CausalRecursoRevisionArt143) (verificadoConInformeOSentencia : Bool) : Bool :=
  let _ := c
  verificadoConInformeOSentencia

/-- Art. 143 inn. 1 COT: aclaración del recurso de revisión en `10` días; insubsistencia si
    se inició acción contencioso tributaria previa sobre el mismo acto. -/
def plazoAclaracionRevisionDiasArt143_1 : Dias := ⟨10⟩

def recursoRevisionAdmisibleArt143_1
    (accionContenciosaPrevia requeriaAclaracion aclaro : Bool) (diasAclaracion : Dias) : Bool :=
  !accionContenciosaPrevia &&
  (!requeriaAclaracion || (aclaro && decide (diasAclaracion.valor ≤ plazoAclaracionRevisionDiasArt143_1.valor)))

/-- Art. 144 COT: sumario en recurso de revisión entre `5` y `20` días, o sin sumario si es de
    puro derecho. -/
def terminoMinSumarioRevisionDiasArt144 : Dias := ⟨5⟩
def terminoMaxSumarioRevisionDiasArt144 : Dias := ⟨20⟩

def sumarioRevisionValidoArt144
    (esPuroDerecho aperturaSumario : Bool) (terminoFijadoDias : Dias) : Bool :=
  if esPuroDerecho then !aperturaSumario
  else aperturaSumario &&
       decide (terminoFijadoDias.valor ≥ terminoMinSumarioRevisionDiasArt144.valor &&
               terminoFijadoDias.valor ≤ terminoMaxSumarioRevisionDiasArt144.valor)

/-- Art. 145 COT: improcedencia de revisión si resuelto judicialmente, por máxima autoridad, sin
    causal, si pasó `1` año en causales 1–4, o `30` días desde sentencia / `5` años desde notificación
    en causales 5–6. -/
def plazoMaxRevisionCausales1a4AniosArt145 : Anios := ⟨1⟩
def plazoRevisionDesdeSentenciaDiasArt145 : Dias := ⟨30⟩
def plazoMaxRevisionCausales5y6AniosArt145 : Anios := ⟨5⟩

def revisionProcedenteEnPlazoArt145
    (resueltoJudicialmente resueltoMaximaAutoridad configuraCausal : Bool)
    (esCausal5o6 : Bool)
    (aniosDesdeNotifActo : Anios) (diasDesdeEjecutoriaSentencia : Dias) : Bool :=
  !resueltoJudicialmente && !resueltoMaximaAutoridad && configuraCausal &&
  (if !esCausal5o6 then
     decide (aniosDesdeNotifActo.valor ≤ plazoMaxRevisionCausales1a4AniosArt145.valor)
   else
     decide (diasDesdeEjecutoriaSentencia.valor ≤ plazoRevisionDesdeSentenciaDiasArt145.valor &&
             aniosDesdeNotifActo.valor ≤ plazoMaxRevisionCausales5y6AniosArt145.valor))

/-- Art. 147 COT: plazo máximo de `180` días desde presentación para resolver recurso de revisión. -/
def plazoResolucionRevisionDiasArt147 : Dias := ⟨180⟩

def resolucionRevisionEnPlazoArt147 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoResolucionRevisionDiasArt147.valor)

/-- Art. 147 inn. 1 COT: vencido el plazo del Art. 147 sin emitir y notificar resolución motivada,
    se entiende ratificado el acto administrativo impugnado. -/
def configuraRatificacionTacitaRevisionArt147_1
    (plazoVencido emitioYNotificoResolucionMotivada : Bool) : Bool :=
  plazoVencido && !emitioYNotificoResolucionMotivada

/-- Art. 148 COT: resolución de revisión agota vía administrativa y admite acción contenciosa. -/
def impugnabilidadResolucionRevisionArt148 (enViaContenciosoTributaria : Bool) : Bool :=
  enViaContenciosoTributaria

/-- Art. 149 COT: procedencia de emisión de título de crédito por sentencia o incumplimiento de
    acuerdo de mediación con pagos previos imputables. -/
def procedeEmisionTituloCreditoArt149
    (sentenciaModificaONuevaLiquidacion acuerdoMediacionIncumplidoConPagos : Bool) : Bool :=
  sentenciaModificaONuevaLiquidacion || acuerdoMediacionIncumplidoConPagos

/-- Art. 150 COT: validez del título de crédito (exige requisitos 1–5 y 7; la omisión del num. 6
    sobre fecha de intereses no causa nulidad). -/
def tituloCreditoValidoArt150
    (req1Admin req2Deudor req3LugarFechaNum req4Concepto req5Valor req7Firma : Bool) : Bool :=
  req1Admin && req2Deudor && req3LugarFechaNum && req4Concepto && req5Valor && req7Firma

/-- Art. 151 COT: `8` días para pagar o reclamar observaciones sobre el título; el reclamo suspende
    la iniciación de la coactiva. -/
def plazoPagoOReclamoTituloDiasArt151 : Dias := ⟨8⟩

def evaluarPlazoTituloCreditoArt151
    (diasDesdeNotificacion : Dias) (presentoReclamoObservaciones : Bool) : EstadoPlazoProcesal :=
  evaluarPlazoProcesal diasDesdeNotificacion ⟨0⟩ plazoPagoOReclamoTituloDiasArt151 presentoReclamoObservaciones

/-- Art. 152 COT: exclusiones de facilidades de pago (tributos percibidos/retenidos, anticipos,
    recuperación onerosa y aduaneras salvo control posterior). -/
def facilidadesPagoAdmisiblesArt152
    (tipo : TipoObligacionFacilidadArt152) (peticionMotivadaYRequisitos : Bool) : Bool :=
  if !peticionMotivadaYRequisitos then false
  else match tipo with
    | .tributoOrdinarioDeterminadoOLiquidado => true
    | .aduaneraControlPosterior => true
    | _ => false

/-- Art. 153 COT: facilidades de pago hasta `24` meses; primera cuota igual al `20 %` (`2000` bps)
    de la obligación; segunda facilidad por una sola vez con garantía suficiente. -/
def plazoMaxFacilidadesMesesArt153 : Meses := ⟨24⟩
def porcentajePrimeraCuotaBpsArt153 : PuntosBase := ⟨2000⟩

def facilidadPagoValidaArt153
    (plazoMeses : Meses) (obligacionCentavos primeraCuotaCentavos : CentavosUSD)
    (esSegundaFacilidad tieneGarantiaSuficiente : Bool) : Bool :=
  let cuotaEsperada := aplicarPuntosBase obligacionCentavos.valor porcentajePrimeraCuotaBpsArt153
  decide (plazoMeses.valor ≥ 1 && plazoMeses.valor ≤ plazoMaxFacilidadesMesesArt153.valor) &&
  decide (primeraCuotaCentavos.valor == cuotaEsperada) &&
  (!esSegundaFacilidad || tieneGarantiaSuficiente)

/-- Art. 154 COT: concesión de facilidades suspende ejecución sobre obligaciones incluidas y permite
    continuar sobre obligaciones no incluidas. -/
def suspendeCoactivaPorFacilidadArt154
    (facilidadConcedida obligacionIncluidaEnFacilidad : Bool) : Bool :=
  facilidadConcedida && obligacionIncluidaEnFacilidad

/-- Art. 155 COT: impugnación contenciosa de negativa de facilidades exige consignar el `20 %`
    (`2000` bps) del saldo y rendir garantía. -/
def consignacionMinImpugnacionBpsArt155 : PuntosBase := ⟨2000⟩

def impugnacionNegativaFacilidadAdmisibleArt155
    (saldoObligacionCentavos consignadoCentavos : CentavosUSD) (presentoGarantia : Bool) : Bool :=
  let minConsignar := aplicarPuntosBase saldoObligacionCentavos.valor consignacionMinImpugnacionBpsArt155
  presentoGarantia && decide (consignadoCentavos.valor ≥ minConsignar)

/-- Art. 156 COT: terminación de facilidades por mora mayor a `20` días desde vencimiento de cuota,
    con ampliación discrecional de hasta `20` días adicionales. -/
def plazoGraciaMoraCuotaDiasArt156 : Dias := ⟨20⟩
def ampliacionMaxMoraCuotaDiasArt156 : Dias := ⟨20⟩

def facilidadPagoTerminadaPorMoraArt156
    (diasMoraDesdeVencimiento diasAmpliacionConcedida : Dias) : Bool :=
  let amp := Nat.min diasAmpliacionConcedida.valor ampliacionMaxMoraCuotaDiasArt156.valor
  decide (diasMoraDesdeVencimiento.valor > plazoGraciaMoraCuotaDiasArt156.valor + amp)

/-- Art. 157 COT: en ejecución coactiva son hábiles todos los días excepto feriados; requerimientos
    exentos de tributos/tasas y atendibles dentro del término de `10` días. -/
def plazoAtencionRequerimientoCoactivaDiasArt157 : Dias := ⟨10⟩

def requerimientoCoactivaValidoYEnPlazoArt157
    (esFeriado exentoDeTasas : Bool) (diasAtencion : Dias) : Bool :=
  !esFeriado && exentoDeTasas &&
  decide (diasAtencion.valor ≤ plazoAtencionRequerimientoCoactivaDiasArt157.valor)

/-- Art. 158 COT: ejercicio privativo de acción coactiva por recaudador o recaudador especial. -/
def ejecutorCoactivoCompetenteArt158
    (esRecaudadorAdministracion esRecaudadorEspecialDesignado : Bool) : Bool :=
  esRecaudadorAdministracion || esRecaudadorEspecialDesignado

/-- Art. 159 COT: subrogación automática por inmediato inferior jerárquico en la oficina. -/
def subrogacionEjecutorValidaArt159
    (faltaOImpedimento sigueEnJerarquiaMismaOficina : Bool) : Bool :=
  faltaOImpedimento && sigueEnJerarquiaMismaOficina

/-- Art. 160 COT: orden de cobro implícita en títulos de crédito, determinaciones ejecutoriadas,
    sentencias firmes y resoluciones administrativas de reclamos/sancionatorias/revisión. -/
def llevaOrdenCobroImplicitaArt160
    (esTituloCreditoODeterminacionEjecutoriada esSentenciaFirme esResolucionAdminEjecutoriada : Bool) : Bool :=
  esTituloCreditoODeterminacionEjecutoriada || esSentenciaFirme || esResolucionAdminEjecutoriada

/-- Art. 161 COT: auto de pago concede `20` días desde citación para pagar o dimitir bienes. -/
def plazoAutoPagoDimisionDiasArt161 : Dias := ⟨20⟩

def enPlazoAutoPagoArt161 (diasDesdeCitacionAutoPago : Dias) : Bool :=
  decide (diasDesdeCitacionAutoPago.valor ≤ plazoAutoPagoDimisionDiasArt161.valor)

/-- Art. 162 COT: acumulación de coactivas contra el mismo deudor antes del remate si venció el
    plazo de excepciones y no hay acción contenciosa ni de nulidad pendiente. -/
def procedeAcumulacionCoactivaArt162
    (mismoDeudor antesDelRemate vencioPlazoExcepciones sinAccionPendiente : Bool) : Bool :=
  mismoDeudor && antesDelRemate && vencioPlazoExcepciones && sinAccionPendiente

/-- Art. 163 COT: validez de citación del auto de pago; prensa solo si herederos o residencia
    imposible de determinar. -/
def citacionAutoPagoValidaArt163
    (formaOrdinariaCodigo herederosOResidenciaImposible citacionPrensa : Bool) : Bool :=
  formaOrdinariaCodigo || (herederosOResidenciaImposible && citacionPrensa)

/-- Art. 165 COT: cinco solemnidades sustanciales del procedimiento de ejecución coactiva. -/
def cumpleSolemnidadesCoactivaArt165
    (ejecutorLegal personeriaLegitima obligacionPlazoVencido ordenCobroArt160 citacionLegalAutoPago : Bool) : Bool :=
  ejecutorLegal && personeriaLegitima && obligacionPlazoVencido && ordenCobroArt160 && citacionLegalAutoPago

/-- Art. 166 COT: procedencia de embargo y requisitos de embargo inmobiliario (catastro,
    registrador de propiedad y notificación de gravámenes). -/
def embargoInmueblesYOrdenValidoArt166
    (noPagoNiDimitioSuficiente esInmueble obtuvoCatastroYRegistro notificoGravamenes : Bool) : Bool :=
  noPagoNiDimitioSuficiente && (!esInmueble || (obtuvoCatastroYRegistro && notificoGravamenes))

/-- Art. 167 COT: reglas de inembargabilidad (muebles indispensables no suntuarios; instrumentos
    profesionales sin límite; maquinaria de empresa solo junto con la empresa). -/
def bienEmbargableArt167
    (esMuebleIndispensableFamilia reputadoSuntuario esInstrumentoProfesion
     esMaquinariaEmpresa causaParalizacion embargoConEmpresa : Bool) : Bool :=
  if esInstrumentoProfesion then false
  else if esMuebleIndispensableFamilia then reputadoSuntuario
  else if esMaquinariaEmpresa && causaParalizacion then embargoConEmpresa
  else true

/-- Art. 168 COT: intervención de alguacil y depositario, y además interventor profesional/experto
    cuando se embarguen empresas o servicios públicos. -/
def intervencionEmbargoEmpresaValidaArt168
    (intervinoAlguacilYDepositario esEmpresaOServicioPublico designoInterventorCalificado : Bool) : Bool :=
  intervinoAlguacilYDepositario && (!esEmpresaOServicioPublico || designoInterventorCalificado)

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % del Bloque 02 (90/90 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-82", categoria := .regla_determinista, resumen := "Presunciones de legitimidad y ejecutoriedad; ejecutividad desde firmeza o ejecutoria y autorización.", funcionesAsociadas := ["actoTributarioValidoYEjecutivoArt82"] }
  , { unidadId := "art-83", categoria := .definicion, resumen := "Definición de acto administrativo firme por ausencia de reclamo en plazo legal.", funcionesAsociadas := ["esActoAdministrativoFirmeArt83"] }
  , { unidadId := "art-84", categoria := .definicion, resumen := "Definición de resolución administrativa ejecutoriada sin recurso ulterior en vía administrativa.", funcionesAsociadas := ["esActoAdministrativoEjecutoriadoArt84"] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Notificación obligatoria de actos determinativos/resoluciones e ineficacia sin notificación.", funcionesAsociadas := ["actoEficazPorNotificacionArt85"] }
  , { unidadId := "art-86", categoria := .regla_determinista, resumen := "Cómputo de plazos desde día hábil siguiente a notificación y obligatoriedad bilateral.", funcionesAsociadas := ["plazoEnTerminoDesdeNotificacionArt86"] }
  , { unidadId := "art-86-innum-1", categoria := .regla_determinista, resumen := "Corrección de errores materiales o de cálculo dentro de los plazos de prescripción.", funcionesAsociadas := ["procedeCorreccionErrorMaterialArt86_1"] }
  , { unidadId := "art-86-innum-2", categoria := .regla_derrotable, resumen := "Suspensión de plazos y prescripción de cobro por fuerza mayor o caso fortuito.", funcionesAsociadas := ["estadoPlazoConFuerzaMayorArt86_2"] }
  , { unidadId := "art-87", categoria := .regla_mixta, resumen := "Concepto de determinación y regla de valoración de inmuebles por catastro o peritaje.", funcionesAsociadas := ["baseImponibleInmuebleArt87"] }
  , { unidadId := "art-88", categoria := .definicion, resumen := "Tres sistemas de determinación: declaración del sujeto pasivo, actuación administrativa y mixto.", funcionesAsociadas := ["SistemaDeterminacionArt88", "esSistemaDeterminacionLegalArt88"] }
  , { unidadId := "art-89", categoria := .regla_derrotable, resumen := "Declaración vinculante y rectificación de errores dentro de 1 año si no fue notificado antes.", funcionesAsociadas := ["plazoRectificacionDeclaracionAniosArt89", "rectificacionDeclaracionPermitidaArt89"] }
  , { unidadId := "art-90", categoria := .regla_determinista, resumen := "Recargo del 20% sobre principal determinado tras imputar pagos previos.", funcionesAsociadas := ["recargoDeterminacionBpsArt90", "calcularRecargoDeterminacionArt90"] }
  , { unidadId := "art-91", categoria := .regla_determinista, resumen := "Fuentes válidas de determinación directa (declaración, contabilidad, sistemas, cruce terceros).", funcionesAsociadas := ["fuenteDeterminacionDirectaValidaArt91"] }
  , { unidadId := "art-91-1", categoria := .regla_derrotable, resumen := "Determinación catastral directa y una sola determinación posterior por rubro en caducidad.", funcionesAsociadas := ["maxDeterminacionesPosterioresPorRubroArt91_1", "determinacionCatastralPosteriorPermitidaArt91_1"] }
  , { unidadId := "art-92", categoria := .regla_derrotable, resumen := "Procedencia excepcional de determinación presuntiva en supuestos de Arts. 24-25 LRTI.", funcionesAsociadas := ["procedeDeterminacionPresuntivaArt92"] }
  , { unidadId := "art-93", categoria := .definicion, resumen := "Definición de determinación mixta y efecto vinculante de los datos aportados.", funcionesAsociadas := ["determinacionMixtaVinculanteArt93"] }
  , { unidadId := "art-94-innum-1", categoria := .regla_determinista, resumen := "Solicitud voluntaria de determinación (2° consanguinidad/afinidad) e inicio en 30 días hábiles.", funcionesAsociadas := ["solicitudDeterminacionAutoridadValidaArt94_1"] }
  , { unidadId := "art-95", categoria := .regla_determinista, resumen := "Interrupción de caducidad (inicio en 20 días, suspensión <=15 días, extensión máx. 1 año).", funcionesAsociadas := ["ordenDeterminacionMantieneInterrupcionArt95"] }
  , { unidadId := "art-96", categoria := .regla_determinista, resumen := "Deberes formales de contribuyentes y responsables.", funcionesAsociadas := ["cumpleDeberesFormalesArt96"] }
  , { unidadId := "art-97", categoria := .regla_determinista, resumen := "Responsabilidad pecuniaria por incumplimiento de deberes formales.", funcionesAsociadas := ["acarreaResponsabilidadPecuniariaArt97"] }
  , { unidadId := "art-98", categoria := .regla_derrotable, resumen := "Comparecencia de terceros y exención de culto, secreto profesional, cónyuge y 4°/2° grado.", funcionesAsociadas := ["puedeRequerirseTestimonioTerceroArt98"] }
  , { unidadId := "art-99", categoria := .regla_determinista, resumen := "Reserva de información tributaria y difusión anual de sujetos pasivos y pagos.", funcionesAsociadas := ["usoInformacionTributariaPermitidoArt99"] }
  , { unidadId := "art-100", categoria := .no_operativa, resumen := "Mandato informativo anual del Gobierno Nacional sobre ingresos tributarios y su destino.", funcionesAsociadas := [] }
  , { unidadId := "art-101", categoria := .regla_determinista, resumen := "Deber de notarios, registradores y funcionarios de exigir cumplimiento y comunicar hechos imponibles.", funcionesAsociadas := ["controlNotarialYRegistralCumplidoArt101"] }
  , { unidadId := "art-103", categoria := .regla_determinista, resumen := "Deberes sustanciales de administración tributaria y sanción de 30 a 1500 USD o destitución.", funcionesAsociadas := ["sancionInobservanciaAdminValidaArt103"] }
  , { unidadId := "art-104", categoria := .regla_determinista, resumen := "Aceptación tácita por falta de resolución dentro del plazo del Art. 132.", funcionesAsociadas := ["configuraAceptacionTacitaArt104"] }
  , { unidadId := "art-105", categoria := .definicion, resumen := "Definición conceptual de notificación tributaria.", funcionesAsociadas := [] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "Funcionario notificador y constancia de lugar, día, hora y forma bajo responsabilidad.", funcionesAsociadas := ["diligenciaNotificacionValidaArt106"] }
  , { unidadId := "art-107", categoria := .regla_derrotable, resumen := "Formas de notificación, notificación tácita y prelación de domicilio específico señalado.", funcionesAsociadas := ["medioNotificacionValidoArt107"] }
  , { unidadId := "art-108", categoria := .regla_determinista, resumen := "Requisitos de la notificación personal y firma por testigo ante negativa.", funcionesAsociadas := ["notificacionPersonalValidaArt108"] }
  , { unidadId := "art-109", categoria := .regla_determinista, resumen := "Requisitos de la notificación por boleta ante ausencia en notificación personal.", funcionesAsociadas := ["notificacionPorBoletaValidaArt109"] }
  , { unidadId := "art-110", categoria := .regla_determinista, resumen := "Notificación por correo certificado, correo paralelo o servicios de mensajería.", funcionesAsociadas := ["notificacionCorreoOMensajeriaValidaArt110"] }
  , { unidadId := "art-111", categoria := .regla_determinista, resumen := "Notificación por la prensa por 3 veces en días distintos y efecto al día hábil siguiente.", funcionesAsociadas := ["numPublicacionesPrensaArt111", "notificacionPrensaValidaArt111"] }
  , { unidadId := "art-112", categoria := .regla_determinista, resumen := "Obligación de señalar casilla judicial en trámites patrocinados por abogado.", funcionesAsociadas := ["senalamientoCasillaValidoArt112"] }
  , { unidadId := "art-113", categoria := .regla_determinista, resumen := "Notificación por correspondencia postal en forma personal o por boleta.", funcionesAsociadas := ["notificacionPostalValidaArt113"] }
  , { unidadId := "art-114", categoria := .regla_determinista, resumen := "Notificación durante 24 horas del día y diferimiento al día hábil si es en día/hora inhábil.", funcionesAsociadas := ["horasDiaNotificacionArt114", "notificacionEnHorarioValidoYSurteEfectoMismoDiaArt114"] }
  , { unidadId := "art-114-1", categoria := .regla_determinista, resumen := "Facultad de notificación electrónica por buzón electrónico y correos señalados.", funcionesAsociadas := ["notificacionElectronicaFacultativaValidaArt114_1"] }
  , { unidadId := "art-114-1-innum-1", categoria := .regla_determinista, resumen := "Deber de notificación electrónica por buzón electrónico y correos señalados.", funcionesAsociadas := ["notificacionElectronicaObligatoriaValidaArt114_1_1"] }
  , { unidadId := "art-116", categoria := .regla_determinista, resumen := "Legitimación de personería en reclamo (mínimo 8 días en Ecuador, 30 días en exterior).", funcionesAsociadas := ["terminoLegitimacionValidoArt116"] }
  , { unidadId := "art-117", categoria := .regla_determinista, resumen := "Reclamo conjunto por mismo hecho generador y procurador común obligatorio desde 3 reclamantes.", funcionesAsociadas := ["umbralProcuradorComunArt117", "reclamoConjuntoValidoArt117"] }
  , { unidadId := "art-118", categoria := .regla_determinista, resumen := "Acumulación de expedientes de reclamo por estrecha relación o mismo hecho generador.", funcionesAsociadas := ["procedeAcumulacionExpedientesArt118"] }
  , { unidadId := "art-119", categoria := .regla_determinista, resumen := "Requisitos esenciales del escrito de reclamación administrativa.", funcionesAsociadas := ["escritoReclamacionCompletoArt119"] }
  , { unidadId := "art-120", categoria := .regla_determinista, resumen := "Aclaración o completación de reclamo en el plazo de 10 días bajo apercibimiento.", funcionesAsociadas := ["plazoAclaracionReclamoDiasArt120", "evaluarSubsanacionReclamoArt120"] }
  , { unidadId := "art-121", categoria := .regla_determinista, resumen := "Fe de presentación en original y copia con fecha y número en petición inicial.", funcionesAsociadas := ["registroPresentacionValidoArt121"] }
  , { unidadId := "art-122", categoria := .definicion, resumen := "Definición legal de pago indebido tributario.", funcionesAsociadas := ["esPagoIndebidoArt122"] }
  , { unidadId := "art-123", categoria := .regla_mixta, resumen := "Pago en exceso, devolución en máximo 120 días y reclamo dentro de 20 días hábiles.", funcionesAsociadas := ["evaluarPagoEnExcesoArt123"] }
  , { unidadId := "art-124", categoria := .regla_determinista, resumen := "Impulso procesal de oficio simultáneo y delegación de sustanciación.", funcionesAsociadas := ["sustanciacionDelegadaValidaArt124"] }
  , { unidadId := "art-125", categoria := .regla_derrotable, resumen := "Examen de expedientes por reclamantes/abogados y prohibición de extracción salvo orden judicial.", funcionesAsociadas := ["accesoYCustodiaExpedienteValidoArt125"] }
  , { unidadId := "art-126", categoria := .regla_derrotable, resumen := "Plazo de 5 días para envío de datos o informes por entidades del sector público.", funcionesAsociadas := ["plazoEnvioInformesDiasArt126", "envioInformesEnPlazoArt126"] }
  , { unidadId := "art-127", categoria := .regla_derrotable, resumen := "No interrupción del plazo de resolución por falta de informes salvo excepción legal.", funcionesAsociadas := ["interrumpePlazoPorFaltaInformesArt127"] }
  , { unidadId := "art-128", categoria := .regla_derrotable, resumen := "Admisibilidad de medios de prueba y exclusión de confesión de funcionarios públicos.", funcionesAsociadas := ["medioPruebaAdmisibleArt128"] }
  , { unidadId := "art-129", categoria := .regla_determinista, resumen := "Concesión de plazo probatorio que en ningún caso excederá de 30 días.", funcionesAsociadas := ["plazoProbatorioMaxDiasArt129", "plazoProbatorioValidoArt129"] }
  , { unidadId := "art-130", categoria := .regla_determinista, resumen := "Audiencia señalada hasta 20 días antes de vencer el plazo para resolver.", funcionesAsociadas := ["antelacionMinAudienciaDiasArt130", "audienciaOportunaArt130"] }
  , { unidadId := "art-131", categoria := .regla_determinista, resumen := "Suspensión de trámite y plazo por Orden de Determinación Complementaria.", funcionesAsociadas := ["procedeSuspensionDeterminacionComplementariaArt131"] }
  , { unidadId := "art-132", categoria := .regla_mixta, resumen := "Plazo de resolución de reclamos (120 días hábiles, 60/90 suspensión; 30 días aduanero).", funcionesAsociadas := ["resolucionReclamoEnPlazoArt132"] }
  , { unidadId := "art-133", categoria := .regla_determinista, resumen := "Deber de motivación y congruencia de resoluciones tributarias.", funcionesAsociadas := ["resolucionMotivadaYCongruenteArt133"] }
  , { unidadId := "art-134", categoria := .regla_determinista, resumen := "Efectos de la resolución expresa dictada después de configurado el silencio administrativo.", funcionesAsociadas := ["efectoResolucionPosteriorSilencioArt134"] }
  , { unidadId := "art-135", categoria := .regla_determinista, resumen := "Consultas vinculantes para interés propio/directo e informativas para gremios/entidades.", funcionesAsociadas := ["efectoAbsolucionConsultaArt135"] }
  , { unidadId := "art-136", categoria := .regla_determinista, resumen := "Requisitos de forma y documentación del escrito de consulta tributaria.", funcionesAsociadas := ["escritoConsultaCompletoArt136"] }
  , { unidadId := "art-137", categoria := .regla_derrotable, resumen := "Plazo de 30 días para absolver consultas salvo necesidad de norma general.", funcionesAsociadas := ["plazoAbsolucionConsultaDiasArt137", "absolucionConsultaEnPlazoArt137"] }
  , { unidadId := "art-138", categoria := .regla_derrotable, resumen := "Efectos vinculantes y causales de ineficacia o alteración de absolución de consulta.", funcionesAsociadas := ["absolucionConsultaVinculanteYValidaArt138"] }
  , { unidadId := "art-139", categoria := .regla_determinista, resumen := "Causales taxativas de nulidad de actos administrativos tributarios.", funcionesAsociadas := ["actoAdministrativoNuloArt139"] }
  , { unidadId := "art-140", categoria := .definicion, resumen := "Catálogo de recursos administrativos en vía administrativa (recurso de revisión).", funcionesAsociadas := ["recursoAdministrativoDisponibleArt140"] }
  , { unidadId := "art-141", categoria := .regla_determinista, resumen := "Recurso de queja ante superior jerárquico (traslado 3 días, resolución 5 días).", funcionesAsociadas := ["tramiteQuejaEnPlazoArt141"] }
  , { unidadId := "art-142", categoria := .regla_determinista, resumen := "No suspensión por queja y sanción al funcionario de 40 a 400 USD o destitución.", funcionesAsociadas := ["sancionQuejaAdminValidaArt142"] }
  , { unidadId := "art-143", categoria := .regla_determinista, resumen := "Causales taxativas del recurso extraordinario de revisión.", funcionesAsociadas := ["procedeCausalRevisionArt143"] }
  , { unidadId := "art-143-innum-1", categoria := .regla_derrotable, resumen := "Requisitos del recurso de revisión (aclaración 10 días) e insubsistencia por demanda contenciosa.", funcionesAsociadas := ["plazoAclaracionRevisionDiasArt143_1", "recursoRevisionAdmisibleArt143_1"] }
  , { unidadId := "art-144", categoria := .regla_derrotable, resumen := "Apertura de sumario de revisión por término de 5 a 20 días salvo puro derecho.", funcionesAsociadas := ["sumarioRevisionValidoArt144"] }
  , { unidadId := "art-145", categoria := .regla_determinista, resumen := "Causales y plazos de improcedencia del recurso de revisión (1 año, 30 días, 5 años).", funcionesAsociadas := ["revisionProcedenteEnPlazoArt145"] }
  , { unidadId := "art-147", categoria := .regla_determinista, resumen := "Plazo de 180 días para resolver el recurso de revisión y deber de resolución expresa.", funcionesAsociadas := ["plazoResolucionRevisionDiasArt147", "resolucionRevisionEnPlazoArt147"] }
  , { unidadId := "art-147-innum-1", categoria := .regla_determinista, resumen := "Ratificación tácita del acto impugnado por vencimiento del plazo de revisión sin resolución.", funcionesAsociadas := ["configuraRatificacionTacitaRevisionArt147_1"] }
  , { unidadId := "art-148", categoria := .regla_determinista, resumen := "Agotamiento de vía administrativa en revisión e impugnabilidad contencioso-tributaria.", funcionesAsociadas := ["impugnabilidadResolucionRevisionArt148"] }
  , { unidadId := "art-149", categoria := .regla_determinista, resumen := "Emisión de títulos de crédito por sentencias o incumplimiento de acuerdo de mediación.", funcionesAsociadas := ["procedeEmisionTituloCreditoArt149"] }
  , { unidadId := "art-150", categoria := .regla_derrotable, resumen := "Requisitos esenciales del título de crédito cuya omisión causa nulidad (salvo num. 6).", funcionesAsociadas := ["tituloCreditoValidoArt150"] }
  , { unidadId := "art-151", categoria := .regla_derrotable, resumen := "Plazo de 8 días para pago o reclamo de observaciones que suspende la coactiva.", funcionesAsociadas := ["plazoPagoOReclamoTituloDiasArt151", "evaluarPlazoTituloCreditoArt151"] }
  , { unidadId := "art-152", categoria := .regla_derrotable, resumen := "Solicitud de compensación o facilidades de pago y tributos excluidos.", funcionesAsociadas := ["facilidadesPagoAdmisiblesArt152"] }
  , { unidadId := "art-153", categoria := .regla_determinista, resumen := "Facilidades de pago hasta 24 meses con primera cuota del 20% y segunda facilidad garantizada.", funcionesAsociadas := ["facilidadPagoValidaArt153"] }
  , { unidadId := "art-154", categoria := .regla_determinista, resumen := "Suspensión de ejecución coactiva sobre obligaciones comprendidas en facilidad concedida.", funcionesAsociadas := ["suspendeCoactivaPorFacilidadArt154"] }
  , { unidadId := "art-155", categoria := .regla_determinista, resumen := "Impugnación contenciosa de negativa de facilidades previa consignación del 20% y garantía.", funcionesAsociadas := ["consignacionMinImpugnacionBpsArt155", "impugnacionNegativaFacilidadAdmisibleArt155"] }
  , { unidadId := "art-156", categoria := .regla_derrotable, resumen := "Terminación de facilidades por mora mayor a 20 días y ampliación hasta 20 días adicionales.", funcionesAsociadas := ["facilidadPagoTerminadaPorMoraArt156"] }
  , { unidadId := "art-157", categoria := .regla_determinista, resumen := "Acción coactiva en días hábiles salvo feriados y atención de requerimientos en 10 días.", funcionesAsociadas := ["plazoAtencionRequerimientoCoactivaDiasArt157", "requerimientoCoactivaValidoYEnPlazoArt157"] }
  , { unidadId := "art-158", categoria := .regla_determinista, resumen := "Ejercicio privativo de la acción coactiva por funcionarios recaudadores.", funcionesAsociadas := ["ejecutorCoactivoCompetenteArt158"] }
  , { unidadId := "art-159", categoria := .regla_determinista, resumen := "Subrogación del ejecutor por el servidor inmediato inferior en jerarquía.", funcionesAsociadas := ["subrogacionEjecutorValidaArt159"] }
  , { unidadId := "art-160", categoria := .regla_determinista, resumen := "Orden de cobro implícita en títulos, determinaciones, sentencias y resoluciones ejecutoriadas.", funcionesAsociadas := ["llevaOrdenCobroImplicitaArt160"] }
  , { unidadId := "art-161", categoria := .regla_determinista, resumen := "Auto de pago ordenando pagar o dimitir bienes dentro de 20 días desde citación.", funcionesAsociadas := ["plazoAutoPagoDimisionDiasArt161", "enPlazoAutoPagoArt161"] }
  , { unidadId := "art-162", categoria := .regla_derrotable, resumen := "Acumulación de procesos coactivos antes del remate y reserva de prelación.", funcionesAsociadas := ["procedeAcumulacionCoactivaArt162"] }
  , { unidadId := "art-163", categoria := .regla_determinista, resumen := "Citación del auto de pago y supuestos de citación por la prensa.", funcionesAsociadas := ["citacionAutoPagoValidaArt163"] }
  , { unidadId := "art-165", categoria := .regla_determinista, resumen := "Cinco solemnidades sustanciales del procedimiento de ejecución coactiva.", funcionesAsociadas := ["cumpleSolemnidadesCoactivaArt165"] }
  , { unidadId := "art-166", categoria := .regla_determinista, resumen := "Orden de prelación del embargo y recaudos previos para inmuebles.", funcionesAsociadas := ["embargoInmueblesYOrdenValidoArt166"] }
  , { unidadId := "art-167", categoria := .regla_derrotable, resumen := "Bienes inembargables y excepción respecto de bienes suntuarios o empresa integral.", funcionesAsociadas := ["bienEmbargableArt167"] }
  , { unidadId := "art-168", categoria := .regla_determinista, resumen := "Intervención de alguacil, depositario e interventor en embargo de empresas.", funcionesAsociadas := ["intervencionEmbargoEmpresaValidaArt168"] }
  ]

-- ============================================================================
-- 5. Teoremas universales (cobertura 100 % y propiedades sustantivas)
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_ct_b2_acto_sin_notificacion_ineficaz :
    actoEficazPorNotificacionArt85 false = false := by
  rfl

theorem thm_ct_b2_recargo_art90_monotono :
    ∀ (p1 p2 : CentavosUSD),
      p1.valor ≤ p2.valor →
      (calcularRecargoDeterminacionArt90 p1 ⟨0⟩).valor ≤
      (calcularRecargoDeterminacionArt90 p2 ⟨0⟩).valor := by
  intro p1 p2 hp
  unfold calcularRecargoDeterminacionArt90
  simp only [Nat.sub_zero]
  exact aplicarPuntosBase_monotono p1.valor p2.valor recargoDeterminacionBpsArt90 hp

theorem thm_ct_b2_confesion_funcionario_prohibida_art128 :
    ∀ (t o : Bool), medioPruebaAdmisibleArt128 true t o = false := by
  intro t o
  rfl

theorem thm_ct_b2_tributos_retenidos_sin_facilidades_art152 :
    ∀ (r : Bool),
      facilidadesPagoAdmisiblesArt152 .tributoPercibidoORetenido r = false ∧
      facilidadesPagoAdmisiblesArt152 .pagoAnticipado r = false := by
  intro r
  constructor <;> cases r <;> rfl

theorem thm_ct_b2_revision_resuelta_judicialmente_improcedente_art145 :
    ∀ (m c e56 : Bool) (a : Anios) (d : Dias),
      revisionProcedenteEnPlazoArt145 true m c e56 a d = false := by
  intro m c e56 a d
  rfl

theorem thm_ct_b2_fuerza_mayor_suspende_plazo_art86_2 :
    ∀ (dt ds pm : Dias),
      estadoPlazoConFuerzaMayorArt86_2 dt ds pm true = .suspendido := by
  intro dt ds pm
  rfl

theorem thm_ct_b2_instrumentos_profesion_inembargables_art167 :
    ∀ (m s eq par emp : Bool),
      bienEmbargableArt167 m s true eq par emp = false := by
  intro m s eq par emp
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    actoTributarioValidoYEjecutivoArt82 true true false = true ∧
    actoTributarioValidoYEjecutivoArt82 false true true = false ∧
    esActoAdministrativoFirmeArt83 false = true ∧
    esActoAdministrativoFirmeArt83 true = false ∧
    esActoAdministrativoEjecutoriadoArt84 true false true = true ∧
    esActoAdministrativoEjecutoriadoArt84 true true true = false ∧
    actoEficazPorNotificacionArt85 true = true ∧
    plazoEnTerminoDesdeNotificacionArt86 ⟨5⟩ ⟨5⟩ = .enTermino ∧
    procedeCorreccionErrorMaterialArt86_1 true true = true ∧
    procedeCorreccionErrorMaterialArt86_1 true false = false ∧
    estadoPlazoConFuerzaMayorArt86_2 ⟨10⟩ ⟨3⟩ ⟨8⟩ false = .enTermino ∧
    baseImponibleInmuebleArt87 true ⟨50000⟩ ⟨45000⟩ = ⟨50000⟩ ∧
    baseImponibleInmuebleArt87 false ⟨50000⟩ ⟨45000⟩ = ⟨45000⟩ ∧
    esSistemaDeterminacionLegalArt88 .porDeclaracionSujetoPasivo = true ∧
    esSistemaDeterminacionLegalArt88 .porActuacionAdministracion = true ∧
    esSistemaDeterminacionLegalArt88 .modoMixto = true ∧
    rectificacionDeclaracionPermitidaArt89 ⟨0⟩ false = true ∧
    rectificacionDeclaracionPermitidaArt89 ⟨1⟩ false = true ∧
    rectificacionDeclaracionPermitidaArt89 ⟨2⟩ false = false ∧
    rectificacionDeclaracionPermitidaArt89 ⟨1⟩ true = false ∧
    calcularRecargoDeterminacionArt90 ⟨10000⟩ ⟨2000⟩ = ⟨1600⟩ ∧
    calcularRecargoDeterminacionArt90 ⟨10000⟩ ⟨0⟩ = ⟨2000⟩ ∧
    fuenteDeterminacionDirectaValidaArt91 true false = true ∧
    fuenteDeterminacionDirectaValidaArt91 false false = false ∧
    determinacionCatastralPosteriorPermitidaArt91_1 0 0 = false ∧
    determinacionCatastralPosteriorPermitidaArt91_1 1 0 = true ∧
    determinacionCatastralPosteriorPermitidaArt91_1 2 0 = false ∧
    determinacionCatastralPosteriorPermitidaArt91_1 1 1 = false ∧
    procedeDeterminacionPresuntivaArt92 false true false true true = true ∧
    procedeDeterminacionPresuntivaArt92 true true false true true = false ∧
    determinacionMixtaVinculanteArt93 true true = true ∧
    determinacionMixtaVinculanteArt93 true false = false ∧
    solicitudDeterminacionAutoridadValidaArt94_1 1 0 0 true ⟨30⟩ = true ∧
    solicitudDeterminacionAutoridadValidaArt94_1 0 0 0 true ⟨30⟩ = false ∧
    solicitudDeterminacionAutoridadValidaArt94_1 2 0 0 true ⟨30⟩ = false ∧
    solicitudDeterminacionAutoridadValidaArt94_1 0 1 0 true ⟨30⟩ = true ∧
    solicitudDeterminacionAutoridadValidaArt94_1 0 2 0 true ⟨30⟩ = true ∧
    solicitudDeterminacionAutoridadValidaArt94_1 0 3 0 true ⟨30⟩ = false ∧
    solicitudDeterminacionAutoridadValidaArt94_1 0 0 1 true ⟨30⟩ = true ∧
    solicitudDeterminacionAutoridadValidaArt94_1 0 0 2 true ⟨30⟩ = true ∧
    solicitudDeterminacionAutoridadValidaArt94_1 0 0 3 true ⟨30⟩ = false ∧
    solicitudDeterminacionAutoridadValidaArt94_1 1 0 0 true ⟨31⟩ = false ∧
    ordenDeterminacionMantieneInterrupcionArt95 ⟨20⟩ ⟨15⟩ true ⟨1⟩ = true ∧
    ordenDeterminacionMantieneInterrupcionArt95 ⟨21⟩ ⟨15⟩ true ⟨1⟩ = false ∧
    ordenDeterminacionMantieneInterrupcionArt95 ⟨20⟩ ⟨16⟩ true ⟨1⟩ = false ∧
    ordenDeterminacionMantieneInterrupcionArt95 ⟨20⟩ ⟨15⟩ true ⟨2⟩ = false ∧
    cumpleDeberesFormalesArt96 true true true true = true ∧
    cumpleDeberesFormalesArt96 true false true true = false ∧
    acarreaResponsabilidadPecuniariaArt97 true = true ∧
    acarreaResponsabilidadPecuniariaArt97 false = false := by
  decide

example :
    puedeRequerirseTestimonioTerceroArt98 false false false 0 0 = true ∧
    puedeRequerirseTestimonioTerceroArt98 false false false 1 0 = false ∧
    puedeRequerirseTestimonioTerceroArt98 false false false 4 0 = false ∧
    puedeRequerirseTestimonioTerceroArt98 false false false 5 0 = true ∧
    puedeRequerirseTestimonioTerceroArt98 false false false 0 1 = false ∧
    puedeRequerirseTestimonioTerceroArt98 false false false 0 2 = false ∧
    puedeRequerirseTestimonioTerceroArt98 false false false 0 3 = true ∧
    usoInformacionTributariaPermitidoArt99 true false = true ∧
    usoInformacionTributariaPermitidoArt99 false false = false ∧
    controlNotarialYRegistralCumplidoArt101 true true = true ∧
    controlNotarialYRegistralCumplidoArt101 true false = false ∧
    sancionInobservanciaAdminValidaArt103 false false false ⟨0⟩ = true ∧
    sancionInobservanciaAdminValidaArt103 true false false ⟨29⟩ = false ∧
    sancionInobservanciaAdminValidaArt103 true false false ⟨30⟩ = true ∧
    sancionInobservanciaAdminValidaArt103 true false false ⟨1500⟩ = true ∧
    sancionInobservanciaAdminValidaArt103 true false false ⟨1501⟩ = false ∧
    configuraAceptacionTacitaArt104 true = true ∧
    configuraAceptacionTacitaArt104 false = false ∧
    diligenciaNotificacionValidaArt106 true true = true ∧
    diligenciaNotificacionValidaArt106 true false = false ∧
    medioNotificacionValidoArt107 true true false .medioElectronicoLCEArt56 = true ∧
    medioNotificacionValidoArt107 true false false .enPersona = false ∧
    notificacionPersonalValidaArt108 true true false false = true ∧
    notificacionPersonalValidaArt108 true false false false = false ∧
    notificacionPorBoletaValidaArt109 true true true true = true ∧
    notificacionPorBoletaValidaArt109 true false true true = false ∧
    notificacionCorreoOMensajeriaValidaArt110 true false = true ∧
    notificacionCorreoOMensajeriaValidaArt110 false false = false ∧
    notificacionPrensaValidaArt111 true true true 2 = false ∧
    notificacionPrensaValidaArt111 true true true 3 = true ∧
    senalamientoCasillaValidoArt112 true true = true ∧
    senalamientoCasillaValidoArt112 true false = false ∧
    notificacionPostalValidaArt113 true true = true ∧
    notificacionPostalValidaArt113 false true = false ∧
    notificacionEnHorarioValidoYSurteEfectoMismoDiaArt114 ⟨0⟩ false false = false ∧
    notificacionEnHorarioValidoYSurteEfectoMismoDiaArt114 ⟨1⟩ false false = true ∧
    notificacionEnHorarioValidoYSurteEfectoMismoDiaArt114 ⟨24⟩ false false = true ∧
    notificacionEnHorarioValidoYSurteEfectoMismoDiaArt114 ⟨25⟩ false false = false ∧
    notificacionEnHorarioValidoYSurteEfectoMismoDiaArt114 ⟨12⟩ true false = false ∧
    notificacionElectronicaFacultativaValidaArt114_1 true true = true ∧
    notificacionElectronicaObligatoriaValidaArt114_1_1 true true = true ∧
    terminoLegitimacionValidoArt116 false ⟨7⟩ = false ∧
    terminoLegitimacionValidoArt116 false ⟨8⟩ = true ∧
    terminoLegitimacionValidoArt116 true ⟨29⟩ = false ∧
    terminoLegitimacionValidoArt116 true ⟨30⟩ = true ∧
    reclamoConjuntoValidoArt117 1 true false = false ∧
    reclamoConjuntoValidoArt117 2 true false = true ∧
    reclamoConjuntoValidoArt117 3 true false = false ∧
    reclamoConjuntoValidoArt117 3 true true = true := by
  decide

example :
    procedeAcumulacionExpedientesArt118 true false false = true ∧
    procedeAcumulacionExpedientesArt118 false false false = false ∧
    escritoReclamacionCompletoArt119 true true true true true true = true ∧
    escritoReclamacionCompletoArt119 true true true true true false = false ∧
    evaluarSubsanacionReclamoArt120 true true ⟨10⟩ = true ∧
    evaluarSubsanacionReclamoArt120 true true ⟨11⟩ = false ∧
    registroPresentacionValidoArt121 true true true true = true ∧
    registroPresentacionValidoArt121 true true false true = false ∧
    esPagoIndebidoArt122 true false false false = true ∧
    esPagoIndebidoArt122 false false false false = false ∧
    evaluarPagoEnExcesoArt123 ⟨1500⟩ ⟨1000⟩ false ⟨120⟩ ⟨20⟩ = true ∧
    evaluarPagoEnExcesoArt123 ⟨1500⟩ ⟨1000⟩ false ⟨121⟩ ⟨20⟩ = false ∧
    evaluarPagoEnExcesoArt123 ⟨1500⟩ ⟨1000⟩ false ⟨120⟩ ⟨21⟩ = false ∧
    sustanciacionDelegadaValidaArt124 true true = true ∧
    accesoYCustodiaExpedienteValidoArt125 true true true = true ∧
    accesoYCustodiaExpedienteValidoArt125 true true false = false ∧
    envioInformesEnPlazoArt126 ⟨5⟩ false = true ∧
    envioInformesEnPlazoArt126 ⟨6⟩ false = false ∧
    interrumpePlazoPorFaltaInformesArt127 false true = true ∧
    interrumpePlazoPorFaltaInformesArt127 false false = false ∧
    medioPruebaAdmisibleArt128 false true false = true ∧
    medioPruebaAdmisibleArt128 false true true = false ∧
    plazoProbatorioValidoArt129 true ⟨0⟩ = false ∧
    plazoProbatorioValidoArt129 true ⟨1⟩ = true ∧
    plazoProbatorioValidoArt129 true ⟨30⟩ = true ∧
    plazoProbatorioValidoArt129 true ⟨31⟩ = false ∧
    audienciaOportunaArt130 ⟨19⟩ = false ∧
    audienciaOportunaArt130 ⟨20⟩ = true ∧
    procedeSuspensionDeterminacionComplementariaArt131 true true = true ∧
    resolucionReclamoEnPlazoArt132 false false 0 ⟨0⟩ ⟨0⟩ ⟨120⟩ = true ∧
    resolucionReclamoEnPlazoArt132 false false 0 ⟨0⟩ ⟨0⟩ ⟨121⟩ = false ∧
    resolucionReclamoEnPlazoArt132 true false 0 ⟨0⟩ ⟨0⟩ ⟨30⟩ = true ∧
    resolucionReclamoEnPlazoArt132 true false 0 ⟨0⟩ ⟨0⟩ ⟨31⟩ = false ∧
    resolucionReclamoEnPlazoArt132 false true 1 ⟨60⟩ ⟨90⟩ ⟨120⟩ = true ∧
    resolucionReclamoEnPlazoArt132 false true 2 ⟨60⟩ ⟨90⟩ ⟨120⟩ = false ∧
    resolucionReclamoEnPlazoArt132 false true 1 ⟨61⟩ ⟨90⟩ ⟨120⟩ = false ∧
    resolucionReclamoEnPlazoArt132 false true 1 ⟨60⟩ ⟨91⟩ ⟨120⟩ = false ∧
    resolucionMotivadaYCongruenteArt133 true true = true ∧
    efectoResolucionPosteriorSilencioArt134 true false = .terminaControversia ∧
    efectoResolucionPosteriorSilencioArt134 false true = .elementoDeJuicioSentencia ∧
    efectoResolucionPosteriorSilencioArt134 false false = .sinEfectoAlguno ∧
    efectoAbsolucionConsultaArt135 .sujetoPasivoInteresPropioYDirecto true = true ∧
    efectoAbsolucionConsultaArt135 .entidadGremialOPublica true = false ∧
    escritoConsultaCompletoArt136 true true true true = true ∧
    absolucionConsultaEnPlazoArt137 false ⟨30⟩ = true ∧
    absolucionConsultaEnPlazoArt137 false ⟨31⟩ = false ∧
    absolucionConsultaVinculanteYValidaArt138 true true false = true ∧
    actoAdministrativoNuloArt139 .autoridadManifiestamenteIncompetente false = true ∧
    actoAdministrativoNuloArt139 .prescindenciaProcedimientoConIndefensionOInfluencia false = false ∧
    recursoAdministrativoDisponibleArt140 true = true ∧
    recursoAdministrativoDisponibleArt140 false = false := by
  decide

example :
    tramiteQuejaEnPlazoArt141 ⟨3⟩ ⟨5⟩ = true ∧
    tramiteQuejaEnPlazoArt141 ⟨4⟩ ⟨5⟩ = false ∧
    tramiteQuejaEnPlazoArt141 ⟨3⟩ ⟨6⟩ = false ∧
    sancionQuejaAdminValidaArt142 false false false false ⟨0⟩ = true ∧
    sancionQuejaAdminValidaArt142 true false false false ⟨39⟩ = false ∧
    sancionQuejaAdminValidaArt142 true false false false ⟨40⟩ = true ∧
    sancionQuejaAdminValidaArt142 true false false false ⟨400⟩ = true ∧
    sancionQuejaAdminValidaArt142 true false false false ⟨401⟩ = false ∧
    procedeCausalRevisionArt143 .evidenteErrorHechoODerecho true = true ∧
    recursoRevisionAdmisibleArt143_1 false true true ⟨10⟩ = true ∧
    recursoRevisionAdmisibleArt143_1 false true true ⟨11⟩ = false ∧
    sumarioRevisionValidoArt144 true false ⟨0⟩ = true ∧
    sumarioRevisionValidoArt144 false true ⟨4⟩ = false ∧
    sumarioRevisionValidoArt144 false true ⟨5⟩ = true ∧
    sumarioRevisionValidoArt144 false true ⟨20⟩ = true ∧
    sumarioRevisionValidoArt144 false true ⟨21⟩ = false ∧
    revisionProcedenteEnPlazoArt145 false false true false ⟨1⟩ ⟨0⟩ = true ∧
    revisionProcedenteEnPlazoArt145 false false true false ⟨2⟩ ⟨0⟩ = false ∧
    revisionProcedenteEnPlazoArt145 false false true true ⟨5⟩ ⟨30⟩ = true ∧
    revisionProcedenteEnPlazoArt145 false false true true ⟨6⟩ ⟨30⟩ = false ∧
    revisionProcedenteEnPlazoArt145 false false true true ⟨5⟩ ⟨31⟩ = false ∧
    resolucionRevisionEnPlazoArt147 ⟨180⟩ = true ∧
    resolucionRevisionEnPlazoArt147 ⟨181⟩ = false ∧
    configuraRatificacionTacitaRevisionArt147_1 true false = true ∧
    configuraRatificacionTacitaRevisionArt147_1 true true = false ∧
    impugnabilidadResolucionRevisionArt148 true = true ∧
    procedeEmisionTituloCreditoArt149 true false = true ∧
    tituloCreditoValidoArt150 true true true true true true = true ∧
    tituloCreditoValidoArt150 true true true true false true = false ∧
    evaluarPlazoTituloCreditoArt151 ⟨8⟩ false = .enTermino ∧
    evaluarPlazoTituloCreditoArt151 ⟨9⟩ false = .vencidoExtemporaneo ∧
    facilidadesPagoAdmisiblesArt152 .tributoOrdinarioDeterminadoOLiquidado true = true ∧
    facilidadPagoValidaArt153 ⟨0⟩ ⟨10000⟩ ⟨2000⟩ false false = false ∧
    facilidadPagoValidaArt153 ⟨1⟩ ⟨10000⟩ ⟨2000⟩ false false = true ∧
    facilidadPagoValidaArt153 ⟨24⟩ ⟨10000⟩ ⟨2000⟩ false false = true ∧
    facilidadPagoValidaArt153 ⟨25⟩ ⟨10000⟩ ⟨2000⟩ false false = false ∧
    facilidadPagoValidaArt153 ⟨24⟩ ⟨10000⟩ ⟨1999⟩ false false = false ∧
    suspendeCoactivaPorFacilidadArt154 true true = true ∧
    impugnacionNegativaFacilidadAdmisibleArt155 ⟨10000⟩ ⟨1999⟩ true = false ∧
    impugnacionNegativaFacilidadAdmisibleArt155 ⟨10000⟩ ⟨2000⟩ true = true ∧
    facilidadPagoTerminadaPorMoraArt156 ⟨20⟩ ⟨0⟩ = false ∧
    facilidadPagoTerminadaPorMoraArt156 ⟨21⟩ ⟨0⟩ = true ∧
    facilidadPagoTerminadaPorMoraArt156 ⟨40⟩ ⟨20⟩ = false ∧
    facilidadPagoTerminadaPorMoraArt156 ⟨40⟩ ⟨21⟩ = false ∧
    facilidadPagoTerminadaPorMoraArt156 ⟨41⟩ ⟨21⟩ = true ∧
    requerimientoCoactivaValidoYEnPlazoArt157 false true ⟨10⟩ = true ∧
    requerimientoCoactivaValidoYEnPlazoArt157 false true ⟨11⟩ = false ∧
    ejecutorCoactivoCompetenteArt158 true false = true ∧
    subrogacionEjecutorValidaArt159 true true = true ∧
    llevaOrdenCobroImplicitaArt160 true false false = true ∧
    enPlazoAutoPagoArt161 ⟨20⟩ = true ∧
    enPlazoAutoPagoArt161 ⟨21⟩ = false ∧
    procedeAcumulacionCoactivaArt162 true true true true = true ∧
    citacionAutoPagoValidaArt163 true false false = true ∧
    cumpleSolemnidadesCoactivaArt165 true true true true true = true ∧
    embargoInmueblesYOrdenValidoArt166 true true true true = true ∧
    bienEmbargableArt167 true false false false false false = false ∧
    bienEmbargableArt167 true true false false false false = true ∧
    intervencionEmbargoEmpresaValidaArt168 true true true = true := by
  decide

end LeyesEc.Fase7B.NivelA.CodigoTributario.Bloque02
