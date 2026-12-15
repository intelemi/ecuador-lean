import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COA.Bloque03

Formalización granular integral de las 102 unidades del Bloque03 del
**Código Orgánico Administrativo (COA)**
(`codigo-organico-administrativo`):
- Libro III, Título I, Cap. III: Procedimiento sancionador — dictamen, modificación de cargos,
  non bis in idem administrativo y remisión penal, resolución (Arts. 257–260)
- Libro III, Título II: Procedimiento de ejecución coactiva — reglas generales, títulos de crédito,
  pago voluntario 10d, orden de cobro, facilidades de pago (umbral 100 SBU, cuota ≤ 50 %, 24m,
  gracia 12m, segunda oportunidad 10 %), apremio, embargos (3d/10 % SBU, 30d valores, 10d cuentas),
  allanamiento 3d/2 testigos, avalúo (5d/1 prórroga/3d), remate (20d, 10 %/15 %, 100 %/75 %/50 %,
  5 años inmueble, 4°/2°, 48h, nulidad 6m, adjudicación 10d, calificación 3d/3d), venta directa
  (5d, 100 %, dación 75 %), tercerías (10d–30d) y excepciones (8 causales, 20d) (Arts. 261–329)
- Libro IV: Responsabilidad extracontractual del Estado — daño calificado, riesgos del desarrollo,
  eximentes, carga de prueba, reclamo 90d y repetición 4 años (Arts. 330–344)
- Disposiciones Generales (1ª–4ª, 6ª–7ª) y Disposiciones Transitorias (1ª–11ª).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COA.Bloque03

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-administrativo"
def codigoPadre : String := "COA"
def bloqueId : String := "Bloque03"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-257", "art-258", "art-259", "art-260", "art-261", "art-262", "art-263", "art-264"
  , "art-265", "art-266", "art-267", "art-268", "art-269", "art-270", "art-271", "art-272"
  , "art-273", "art-274", "art-275", "art-276", "art-277", "art-278", "art-279", "art-280"
  , "art-282", "art-283", "art-284", "art-285", "art-286", "art-287", "art-288", "art-289"
  , "art-290", "art-291", "art-292", "art-293", "art-294", "art-295", "art-296", "art-297"
  , "art-298", "art-299", "art-300", "art-301", "art-302", "art-303", "art-304", "art-305"
  , "art-306", "art-307", "art-308", "art-309", "art-310", "art-311", "art-312", "art-313"
  , "art-314", "art-315", "art-316", "art-317", "art-318", "art-319", "art-320", "art-321"
  , "art-322", "art-323", "art-324", "art-325", "art-326", "art-327", "art-328", "art-329"
  , "art-330", "art-331", "art-332", "art-333", "art-334", "art-335", "art-337", "art-338"
  , "art-340", "art-341", "art-342", "art-343", "art-344"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-sexta", "disposicion-general-septima"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena", "disposicion-transitoria-decima"
  , "disposicion-transitoria-decima-primera"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive FuenteObligacionEjecutableArt266 where
  | actoAdministrativoNoSuspendido
  | tituloEjecutivo
  | determinacionOLiquidacion
  | catastroOAsientoContable
  | instrumentoPublicoDinerario
  deriving DecidableEq, Repr, BEq

inductive SenalamientoRemateArt302 where
  | primero
  | segundo
  | tercero
  deriving DecidableEq, Repr, BEq

inductive CausalNulidadRemateArt310 where
  | diaDistintoAlSenalado
  | faltaPublicidadOrdenada
  | adjudicatarioProhibido
  | colusionOBeneficioDeudor
  deriving DecidableEq, Repr, BEq

inductive ExcepcionCoactivaArt328 where
  | incompetenciaOrganoEjecutor
  | ilegitimidadPersoneria
  | inexistenciaOExtincionObligacion
  | noSerDeudorNiResponsable
  | reclamoORecursoPendienteTituloCredito
  | facilidadPagoEnTramiteONoVencida
  | eficaciaActoSuspendida
  | duplicacionTitulosMismaObligacion
  | otraCausalNoTaxativa
  deriving DecidableEq, Repr, BEq

inductive CausalEximenteResponsabilidadArt337 where
  | casoFortuito
  | fuerzaMayor
  | culpaDeLaVictima
  | hechoDeUnTercero
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 257 COA: dictamen del órgano instructor requiere los 6 elementos si hay convicción
    o declara inexistencia de responsabilidad, con remisión inmediata al resolutor. -/
def dictamenSancionadorValidoArt257
    (elementosSuficientes determinoInfraccion nombresInculpado elementosInstruccion
     disposicionSancionadora sancionPropuesta medidasCautelares
     remitidoAlResolutor : Bool) : Bool :=
  remitidoAlResolutor &&
  (if elementosSuficientes then
     determinoInfraccion && nombresInculpado && elementosInstruccion &&
     disposicionSancionadora && sancionPropuesta && medidasCautelares
   else true)

/-- Art. 258 COA: si la instrucción modifica hechos, calificación, sanciones o responsabilidad,
    debe notificarse en dictamen, expedir nuevo inicio, reproducir actuaciones y archivar el previo. -/
def modificacionCargosValidaArt258
    (huboModificacion notificadoEnDictamen nuevoActoInicio reprodujoActuaciones archivoPrevio : Bool) : Bool :=
  !huboModificacion ||
  (notificadoEnDictamen && nuevoActoInicio && reprodujoActuaciones && archivoPrevio)

/-- Art. 259 COA: prohibición de doble sanción administrativa (identidad de sujeto, objeto y causa),
    independencia de responsabilidad civil/penal y remisión con denuncia si hay infracción penal. -/
def sancionCompatibleNonBisInIdemArt259
    (yaSancionadoAdminMismoSujetoObjetoCausa : Bool) : Bool :=
  !yaSancionadoAdminMismoSujetoObjetoCausa

def requiereRemisionPenalArt259 (constituyeInfraccionPenal : Bool) : Bool :=
  constituyeInfraccionPenal

/-- Art. 260 COA: resolución sancionadora exige los 5 requisitos, congruencia fáctica
    (prohibido aceptar hechos distintos) y ejecutividad al causar estado. -/
def resolucionSancionadoraValidaArt260
    (determinaResponsable singularizaInfraccion valoraPrueba fijaSancionOInexistencia
     medidasCautelares incorporaHechosDistintos causoEstadoParaEjecutar : Bool) : Bool :=
  determinaResponsable && singularizaInfraccion && valoraPrueba &&
  fijaSancionOInexistencia && medidasCautelares && !incorporoHechosDistintos &&
  causoEstadoParaEjecutar
  where incorporoHechosDistintos := incorporaHechosDistintos

/-- Art. 261 COA: titularidad legal de potestad coactiva y baja del título por prescripción o caducidad. -/
def procedeBajaTituloCoactivoArt261 (prescripcionDeclarada procedimientoCaducado : Bool) : Bool :=
  prescripcionDeclarada || procedimientoCaducado

def potestadCoactivaHabilitadaArt261 (previstaEnLey : Bool) : Bool :=
  previstaEnLey

/-- Art. 262 COA: ejercicio privativo por empleado recaudador con orden de cobro y título de crédito;
    en rentas cedidas por contrato solo cabe excusa por parentesco hasta 4.° de consanguinidad o 2.° de afinidad. -/
def gradoConsanguinidadMaxExcusaArt262 : Nat := 4
def gradoAfinidadMaxExcusaArt262 : Nat := 2

def inicioCoactivoPorRecaudadorValidoArt262
    (tieneTituloCredito tieneOrdenCobroLegal esRecaudadorOSuperiorSubrogante : Bool) : Bool :=
  tieneTituloCredito && tieneOrdenCobroLegal && esRecaudadorOSuperiorSubrogante

def excusaRecaudadorCesionAdmisibleArt262
    (gradoConsanguinidad gradoAfinidad : Nat) (tieneParentescoConsang tieneParentescoAfin : Bool) : Bool :=
  (tieneParentescoConsang && decide (gradoConsanguinidad ≤ gradoConsanguinidadMaxExcusaArt262)) ||
  (tieneParentescoAfin && decide (gradoAfinidad ≤ gradoAfinidadMaxExcusaArt262))

/-- Art. 263 COA: improcedencia de impugnación en vía administrativa tras requerimiento de pago voluntario,
    salvo supuestos taxativos del título; vía contenciosa ante tribunales competentes. -/
def impugnacionCoactivaAdmisibleArt263
    (enViaAdmin trasRequerimientoPagoVoluntario supuestoTaxativoTitulo : Bool) : Bool :=
  if enViaAdmin then !trasRequerimientoPagoVoluntario || supuestoTaxativoTitulo
  else true

/-- Art. 264 COA: regla supletoria de órgano ejecutor (tesorería) y emisor de orden de cobro (admin financiera). -/
def organoEjecutorSupletorioEsTesoreriaArt264 (previstoOrganoEspecifico : Bool) : Bool :=
  !previstoOrganoEspecifico

def organoEmisorSupletorioEsFinancieraArt264 (previstoOrganoEmisor : Bool) : Bool :=
  !previstoOrganoEmisor

/-- Art. 265 COA: competencia de liquidación de intereses antes (emisor) vs después (ejecutor) de orden de cobro. -/
def competenciaLiquidacionInteresesArt265 (ordenCobroEmitida actuandoComoEjecutor actuandoComoEmisor : Bool) : Bool :=
  if ordenCobroEmitida then actuandoComoEjecutor else actuandoComoEmisor

/-- Art. 267 COA: obligación determinada (deudor identificado y medida fijada al menos `15` días antes
    de la orden de cobro) y actualmente exigible. -/
def minDiasDeterminacionPreviaOrdenArt267 : Dias := ⟨15⟩

def obligacionEjecutableCoactivamenteArt267
    (deudorIdentificado : Bool) (diasPreviosFijacionMedida : Dias)
    (notificadaOVencidaOCumplidaCondicion : Bool) : Bool :=
  deudorIdentificado &&
  decide (diasPreviosFijacionMedida.valor ≥ minDiasDeterminacionPreviaOrdenArt267.valor) &&
  notificadaOVencidaOCumplidaCondicion

/-- Art. 268 COA: los 8 requisitos obligatorios del título de crédito; la omisión de cualquiera causa nulidad y baja. -/
def tituloCreditoValidoArt268
    (designaAdminYOrgano identificaDeudor lugarYFecha conceptoYAntecedente
     valorObligacion fechaInicioIntereses liquidacionIntereses firmaOAutorizacionElectronica : Bool) : Bool :=
  designaAdminYOrgano && identificaDeudor && lugarYFecha && conceptoYAntecedente &&
  valorObligacion && fechaInicioIntereses && liquidacionIntereses && firmaOAutorizacionElectronica

/-- Art. 269 COA: reclamo administrativo sobre título de crédito limitado a requisitos del título o derecho a emitirlo
    dentro del término de pago voluntario. -/
def reclamoTituloCreditoAdmisibleArt269
    (sobreRequisitosODerechoEmision dentroTerminoPagoVoluntario : Bool) : Bool :=
  sobreRequisitosODerechoEmision && dentroTerminoPagoVoluntario

/-- Art. 271 COA: término de `10` días para el pago voluntario de la obligación ejecutable. -/
def terminoPagoVoluntarioDiasArt271 : Dias := ⟨10⟩

def pagoVoluntarioEnTerminoArt271 (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ terminoPagoVoluntarioDiasArt271.valor)

/-- Art. 272 COA: suspensión tras orden de cobro únicamente por facilidades de pago o disposición judicial. -/
def suspensionCoactivaPermitidaArt272
    (ordenCobroNotificada facilidadesConcedidas disposicionJudicial : Bool) : Bool :=
  !ordenCobroNotificada || facilidadesConcedidas || disposicionJudicial

/-- Art. 273 COA: remisión de solicitud de facilidades al órgano competente en término de `3` días. -/
def terminoRemisionFacilidadesDiasArt273 : Dias := ⟨3⟩

def remisionFacilidadesEnTerminoArt273 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ terminoRemisionFacilidadesDiasArt273.valor)

/-- Art. 274 COA: oportunidad para solicitar facilidades desde notificación de pago voluntario hasta antes del remate. -/
def solicitudFacilidadesOportunaArt274 (notificadoPagoVoluntario etapaRemateEnCurso : Bool) : Bool :=
  notificadoPagoVoluntario && !etapaRemateEnCurso

/-- Art. 275 COA: contenido de la solicitud y exigibilidad de garante únicamente si garantía es insuficiente. -/
def solicitudFacilidadesCompletaArt275
    (indicaObligaciones indicaFormaPago indicaGarantia garantiaSuficiente indicaGarante : Bool) : Bool :=
  indicaObligaciones && indicaFormaPago && indicaGarantia && (garantiaSuficiente || indicaGarante)

/-- Art. 276 COA: umbral de `100` SBU y límite de cuota automatizada del `50 %` (`5000` bps) de ingresos;
    prohibición de doble facilidad salvo excepción única de entidades financieras públicas o en liquidación. -/
def umbralCapitalFacilidadesSBUArt276 : SBU := ⟨100⟩
def maxCuotaDebitoIngresosBpsArt276 : PuntosBase := ⟨5000⟩

def facilidadesPagoAdmisiblesArt276
    (capitalSBU : SBU) (garantiaSuficiente garanteIdoneo soloDebitoAutomatizado : Bool)
    (cuotaCentavos ingresosPeriodoCentavos : CentavosUSD)
    (yaTuvoFacilidades esEntidadFinancieraPublicaExcepcion alteraPrelacion riesgoOstensible : Bool) : Bool :=
  let reglaGarantia :=
    if capitalSBU.cantidad > umbralCapitalFacilidadesSBUArt276.cantidad then
      garantiaSuficiente
    else
      garanteIdoneo &&
      (!soloDebitoAutomatizado ||
        decide (cuotaCentavos.valor ≤ aplicarPuntosBase ingresosPeriodoCentavos.valor maxCuotaDebitoIngresosBpsArt276))
  let reglaPrevias := !yaTuvoFacilidades || esEntidadFinancieraPublicaExcepcion
  reglaGarantia && reglaPrevias && !alteraPrelacion && !riesgoOstensible

/-- Art. 277 COA: pago al contado en `10` días; cuotas hasta `24` meses (salvo entidades financieras públicas);
    gracia mínima de `12` meses en créditos productivos agrícola/pecuario/silvícola/pesquero/acuícola. -/
def terminoPagoContadoFacilidadesDiasArt277 : Dias := ⟨10⟩
def plazoMaxCuotasFacilidadesMesesArt277 : Meses := ⟨24⟩
def minGraciaDesarrolloProductivoMesesArt277 : Meses := ⟨12⟩

def plazosFacilidadPagoValidosArt277
    (diasPagoContado : Dias) (mesesDiferencia : Meses) (esEntidadFinancieraPublica : Bool) : Bool :=
  decide (diasPagoContado.valor ≤ terminoPagoContadoFacilidadesDiasArt277.valor) &&
  (esEntidadFinancieraPublica || decide (mesesDiferencia.valor ≤ plazoMaxCuotasFacilidadesMesesArt277.valor))

def periodoGraciaProductivoValidoArt277 (mesesGracia : Meses) : Bool :=
  decide (mesesGracia.valor ≥ minGraciaDesarrolloProductivoMesesArt277.valor)

/-- Art. 278 COA: última facilidad tras incumplimiento exige abonar al menos `10 %` (`1000` bps) del capital adeudado. -/
def minAbonoSegundaFacilidadBpsArt278 : PuntosBase := ⟨1000⟩

def segundaFacilidadTrasIncumplimientoValidaArt278
    (capitalAdeudadoCentavos abonoCentavos : CentavosUSD) (esSegundaVez : Bool) : Bool :=
  !esSegundaVez &&
  decide (abonoCentavos.valor ≥ aplicarPuntosBase capitalAdeudadoCentavos.valor minAbonoSegundaFacilidadBpsArt278)

/-- Art. 279 COA: orden de pago inmediato con término de `3` días para pagar o dimitir bienes. -/
def terminoOrdenPagoInmediatoDiasArt279 : Dias := ⟨3⟩

def pagoODimisionEnTerminoArt279 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ terminoOrdenPagoInmediatoDiasArt279.valor)

/-- Art. 280 COA: notificación de orden de pago inmediato y actuaciones posteriores en domicilio especial. -/
def notificacionActuacionPosteriorValidaArt280
    (notificacionInicialGeneral senaloDomicilioEspecial notificadoEnDomicilioEspecial : Bool) : Bool :=
  notificacionInicialGeneral && (!senaloDomicilioEspecial || notificadoEnDomicilioEspecial)

/-- Art. 282 COA: procedencia de orden de embargo ante falta de pago/dimisión, dimisión maliciosa/inútil,
    bienes en el extranjero/difícil acceso o insuficientes. -/
def procedeOrdenEmbargoArt282
    (noPagoNiDimitioEnTermino dimisionMaliciosaOBienesInutiles bienesFueraODificilAcceso bienesInsuficientes : Bool) : Bool :=
  noPagoNiDimitioEnTermino || dimisionMaliciosaOBienesInutiles || bienesFueraODificilAcceso || bienesInsuficientes

/-- Art. 283 COA: prohibición de medidas cautelares o embargo sobre bienes que manifiestamente excedan la deuda total. -/
def embargoProporcionalValidoArt283 (excedeManifiestamenteDeudaTotal sigueOrdenPrelacion : Bool) : Bool :=
  !excedeManifiestamenteDeudaTotal && sigueOrdenPrelacion

/-- Art. 284 COA: embargo de bienes muebles exige aprehensión, entrega a depositario, inventario e inscripción si es registrable. -/
def embargoMueblesValidoArt284
    (aprehendido entregadoADepositario inventarioCompleto esRegistrable inscritoEnRegistro : Bool) : Bool :=
  aprehendido && entregadoADepositario && inventarioCompleto && (!esRegistrable || inscritoEnRegistro)

/-- Art. 285 COA: certificado del registrador en `3` días; multa diaria de `10 %` (`1000` bps) de 1 SBU por retraso. -/
def terminoCertificadoRegistradorDiasArt285 : Dias := ⟨3⟩
def multaDiariaRegistradorBpsSBUArt285 : PuntosBase := ⟨1000⟩

def multaRetrasoRegistradorCentavosArt285 (diasTranscurridos : Dias) (sbuCentavos : CentavosUSD) : CentavosUSD :=
  if diasTranscurridos.valor ≤ terminoCertificadoRegistradorDiasArt285.valor then ⟨0⟩
  else
    let diasRetraso := diasTranscurridos.valor - terminoCertificadoRegistradorDiasArt285.valor
    ⟨diasRetraso * aplicarPuntosBase sbuCentavos.valor multaDiariaRegistradorBpsSBUArt285⟩

/-- Art. 286 COA: embargo de participaciones/acciones surte efecto desde notificación al representante y registro en libros. -/
def embargoParticipacionesEficazArt286 (notificadoRepresentanteEntidad : Bool) : Bool :=
  notificadoRepresentanteEntidad

/-- Art. 287 COA: deudor del coactivado es responsable solidario si no objeta en `3` días o paga al acreedor tras notificarse. -/
def terminoObjecionCreditoEmbargadoDiasArt287 : Dias := ⟨3⟩

def deudorCreditoEmbargadoSolidarioArt287
    (notificadoEmbargo pagoAAcreedorPosterior : Bool) (diasSinObjecionAdmisible : Dias) (opusoObjecionAdmisible : Bool) : Bool :=
  notificadoEmbargo &&
  (pagoAAcreedorPosterior ||
    (!opusoObjecionAdmisible && decide (diasSinObjecionAdmisible.valor > terminoObjecionCreditoEmbargadoDiasArt287.valor)))

/-- Art. 288 COA: embargo de dinero concluye coactiva si cubre capital, intereses y costas; valores no vendidos
    en bolsa en `30` días pasan a remate común. -/
def plazoVentaBolsaValoresDiasArt288 : Dias := ⟨30⟩

def pasaARemateComunValoresArt288 (vendidosEnBolsa : Bool) (diasTranscurridos : Dias) : Bool :=
  !vendidosEnBolsa && decide (diasTranscurridos.valor > plazoVentaBolsaValoresDiasArt288.valor)

/-- Art. 289 COA: impugnación de cuentas del depositario de unidad productiva dentro de `10` días desde notificación. -/
def terminoImpugnacionCuentasDepositarioDiasArt289 : Dias := ⟨10⟩

def impugnacionCuentasEnTerminoArt289 (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ terminoImpugnacionCuentasDepositarioDiasArt289.valor)

/-- Art. 290 COA: deber de auxilio de autoridades civiles y fuerza pública al órgano ejecutor. -/
def auxilioFuerzaPublicaObligatorioArt290 (solicitadoPorOrganoEjecutor : Bool) : Bool :=
  solicitadoPorOrganoEjecutor

/-- Art. 291 COA: descerrajamiento/allanamiento previa autorización judicial; apertura de sellados en `3` días
    y con `2` testigos si no acude el deudor. -/
def terminoAperturaBienesSelladosDiasArt291 : Dias := ⟨3⟩
def minTestigosAperturaArt291 : Nat := 2

def allanamientoYAperturaValidosArt291
    (autorizacionJudicialPrevia : Bool) (diasHastaApertura : Dias)
    (acudioDeudorORepresentante expertoYFuncionariosPresentes : Bool) (numTestigos : Nat) : Bool :=
  autorizacionJudicialPrevia &&
  decide (diasHastaApertura.valor ≤ terminoAperturaBienesSelladosDiasArt291.valor) &&
  (acudioDeudorORepresentante || (expertoYFuncionariosPresentes && decide (numTestigos ≥ minTestigosAperturaArt291)))

/-- Art. 292 COA: embargo judicial no impide coactiva salvo que el crédito judicial sea preferente al de la administración. -/
def coactivaPrevaleceSobreEmbargoJudicialArt292 (creditoJudicialPreferenteSobreAdmin : Bool) : Bool :=
  !creditoJudicialPreferenteSobreAdmin

/-- Art. 293 COA: medidas cautelares judiciales subsisten durante la coactiva y se cancelan por ministerio de ley tras remate. -/
def medidasJudicialesCanceladasPorMinisterioLeyArt293 (remateRealizado : Bool) : Bool :=
  remateRealizado

/-- Art. 294 COA: embargo de administración con crédito preferente no puede cancelarse por embargos coactivos posteriores. -/
def embargoPosteriorPuedeCancelarPreferenteArt294 (primerCreditoPreferente : Bool) : Bool :=
  !primerCreditoPreferente

/-- Art. 295 COA: procedencia de venta directa (semovientes onerosos, fungibles/descomposición/expiración o remate fallido)
    frente a remate ordinario. -/
def procedeVentaDirectaArt295
    (semovienteOneroso fungibleODescomponibleOExpiracion remateNoRealizado : Bool) : Bool :=
  semovienteOneroso || fungibleODescomponibleOExpiracion || remateNoRealizado

/-- Art. 296 COA: avalúo de bienes embargados con peritos y comparecencia del depositario si existe. -/
def avaluoEmbargoValidoArt296 (embargoPracticado participoPerito tieneDepositario comparecioDepositario : Bool) : Bool :=
  embargoPracticado && participoPerito && (!tieneDepositario || comparecioDepositario)

/-- Art. 297 COA: informe pericial en plazo máximo de `5` días, prorrogable por `1` sola vez salvo caso especial motivado. -/
def plazoMaxInformePericialDiasArt297 : Dias := ⟨5⟩
def maxProrrogasPeritoArt297 : Nat := 1

def informePericialEnPlazoArt297
    (diasPresentacion : Dias) (numProrrogas : Nat) (casoEspecialMotivado : Bool) : Bool :=
  decide (diasPresentacion.valor ≤ plazoMaxInformePericialDiasArt297.valor) &&
  (casoEspecialMotivado || decide (numProrrogas ≤ maxProrrogasPeritoArt297))

/-- Art. 298 COA: observaciones del deudor al avalúo en `3` días; criterio pericial no vinculante para el ejecutor. -/
def terminoObservacionesAvaluoDiasArt298 : Dias := ⟨3⟩

def observacionesAvaluoEnTerminoArt298 (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ terminoObservacionesAvaluoDiasArt298.valor)

/-- Art. 299 COA: títulos valores transables en bolsa se venden por casa de valores autorizada sorteada. -/
def ventaTituloEnBolsaValidaArt299 (transableEnBolsa casaValoresAutorizadaYSorteada : Bool) : Bool :=
  !transableEnBolsa || casaValoresAutorizadaYSorteada

/-- Art. 300 COA: remate de muebles e inmuebles mediante plataforma informática o entidades autorizadas. -/
def remateEnPlataformaValidoArt300 (plataformaInformaticaOEntidadAutorizada constaModalidadEnAviso : Bool) : Bool :=
  plataformaInformaticaOEntidadAutorizada && constaModalidadEnAviso

/-- Art. 301 COA: aviso con mínimo `20` días de anticipación; recepción de `0` a `24` horas; consignación `10 %` (`1000` bps)
    contado o `15 %` (`1500` bps) a plazo; ejecutor exento salvo tercerías coadyuvantes admitidas. -/
def minAnticipacionAvisoRemateDiasArt301 : Dias := ⟨20⟩
def horaCierreOfertasRemateArt301 : Horas := ⟨24⟩
def porcentajeConsignacionContadoBpsArt301 : PuntosBase := ⟨1000⟩
def porcentajeConsignacionPlazoBpsArt301 : PuntosBase := ⟨1500⟩

def posturaRemateEnLineaValidaArt301
    (diasAnticipacionAviso : Dias) (horaOferta : Horas)
    (montoPosturaCentavos montoConsignadoCentavos : CentavosUSD)
    (aPlazo esOrganoEjecutor terceriasCoadyuvantesAdmitidas : Bool) : Bool :=
  let pct := if aPlazo then porcentajeConsignacionPlazoBpsArt301 else porcentajeConsignacionContadoBpsArt301
  let exento := esOrganoEjecutor && !terceriasCoadyuvantesAdmitidas
  decide (diasAnticipacionAviso.valor ≥ minAnticipacionAvisoRemateDiasArt301.valor) &&
  decide (horaOferta.valor ≤ horaCierreOfertasRemateArt301.valor) &&
  (exento || decide (montoConsignadoCentavos.valor ≥ aplicarPuntosBase montoPosturaCentavos.valor pct))

/-- Art. 302 COA: base mínima de postura según señalamiento: 1° `100 %` (`10000` bps), 2° `75 %` (`7500` bps), 3° `50 %` (`5000` bps). -/
def porcentajeBasePrimerSenalamientoBpsArt302 : PuntosBase := ⟨10000⟩
def porcentajeBaseSegundoSenalamientoBpsArt302 : PuntosBase := ⟨7500⟩
def porcentajeBaseTercerSenalamientoBpsArt302 : PuntosBase := ⟨5000⟩

def baseMinimaSenalamientoBpsArt302 (s : SenalamientoRemateArt302) : PuntosBase :=
  match s with
  | .primero => porcentajeBasePrimerSenalamientoBpsArt302
  | .segundo => porcentajeBaseSegundoSenalamientoBpsArt302
  | .tercero => porcentajeBaseTercerSenalamientoBpsArt302

def posturaCumpleBaseSenalamientoArt302
    (s : SenalamientoRemateArt302) (avaluoCentavos posturaCentavos : CentavosUSD) : Bool :=
  decide (posturaCentavos.valor ≥ aplicarPuntosBase avaluoCentavos.valor (baseMinimaSenalamientoBpsArt302 s))

/-- Art. 303 COA: inmuebles a plazo máx. `5` años con interés legal y anualidades adelantadas; muebles al contado salvo convenio. -/
def plazoMaxRemateInmuebleAniosArt303 : Anios := ⟨5⟩

def formaPagoPosturaValidaArt303
    (esInmueble alContado : Bool) (plazoAnios : Anios)
    (ofreceInteresLegalAnualAdelantado convenioEjecutorYEjecutado : Bool) : Bool :=
  if alContado then true
  else if esInmueble then
    decide (plazoAnios.valor ≤ plazoMaxRemateInmuebleAniosArt303.valor) && ofreceInteresLegalAnualAdelantado
  else convenioEjecutorYEjecutado

/-- Art. 304 COA: prohibición de adquirir en remate a intervinientes, servidores, abogados/procuradores,
    cónyuges, convivientes y parientes hasta `4.°` consanguinidad y `2.°` afinidad, salvo terceros coadyuvantes. -/
def gradoConsanguinidadProhibidoRemateArt304 : Nat := 4
def gradoAfinidadProhibidoRemateArt304 : Nat := 2

def personaHabilitadaAdquirirRemateArt304
    (esTerceroCoadyuvante esIntervinienteOServidorOAbogadoOConyuge : Bool)
    (gradoConsanguinidad gradoAfinidad : Nat) (parienteConsang parienteAfin : Bool) : Bool :=
  if esTerceroCoadyuvante then true
  else
    !esIntervinienteOServidorOAbogadoOConyuge &&
    !(parienteConsang && decide (gradoConsanguinidad ≤ gradoConsanguinidadProhibidoRemateArt304)) &&
    !(parienteAfin && decide (gradoAfinidad ≤ gradoAfinidadProhibidoRemateArt304))

/-- Art. 305 COA: derecho preferente de administraciones acreedoras antes de la adjudicación:
    `100 %` (`10000` bps) del bien si faltan posturas, o valor de mejor postura presentada. -/
def porcentajeAdjudicacionSinPosturasBpsArt305 : PuntosBase := ⟨10000⟩

def valorAdjudicacionPreferenteAcreedorArt305
    (hayPosturas : Bool) (avaluoBienCentavos mejorPosturaCentavos : CentavosUSD) : CentavosUSD :=
  if hayPosturas then mejorPosturaCentavos
  else ⟨aplicarPuntosBase avaluoBienCentavos.valor porcentajeAdjudicacionSinPosturasBpsArt305⟩

/-- Art. 306 COA: calificación de posturas notificada por escrito dentro de las `48` horas siguientes a la audiencia. -/
def terminoNotificacionCalificacionHorasArt306 : Horas := ⟨48⟩

def calificacionPosturasValidaArt306 (porEscrito examinaTodas : Bool) (horasHastaNotificacion : Horas) : Bool :=
  porEscrito && examinaTodas &&
  decide (horasHastaNotificacion.valor ≤ terminoNotificacionCalificacionHorasArt306.valor)

/-- Art. 307 COA: adjudicación en misma audiencia entre posturas iguales sin admitir otros postores y acta firmada. -/
def adjudicacionPosturasIgualesValidaArt307 (soloPostoresIguales actaFirmada : Bool) : Bool :=
  soloPostoresIguales && actaFirmada

/-- Art. 308 COA: acreedor sin tercería y trabajadores siempre pueden imputar crédito sin consignar `10 %`;
    si avalúo supera crédito, consignan `10 %` (`1000` bps) de lo que la oferta exceda al crédito. -/
def porcentajeExcedentePosturaBpsArt308 : PuntosBase := ⟨1000⟩

def consignacionRequeridaAcreedorOTrabajadorArt308
    (esTrabajador hayTerceriaCoadyuvante : Bool)
    (avaluoCentavos creditoCentavos ofertaCentavos : CentavosUSD) : CentavosUSD :=
  let debeTotal := !esTrabajador && hayTerceriaCoadyuvante
  if debeTotal then
    ⟨aplicarPuntosBase ofertaCentavos.valor porcentajeExcedentePosturaBpsArt308⟩
  else if avaluoCentavos.valor > creditoCentavos.valor && ofertaCentavos.valor > creditoCentavos.valor then
    let excedente := ofertaCentavos.valor - creditoCentavos.valor
    ⟨aplicarPuntosBase excedente porcentajeExcedentePosturaBpsArt308⟩
  else ⟨0⟩

/-- Art. 309 COA: ante falta de postores procede retasa o embargo de otros bienes; si contado no cubre crédito, venta directa. -/
def procedeRetasaOVentaDirectaArt309 (sinPostores contadoInsuficienteParaCredito : Bool) : Bool :=
  sinPostores || contadoInsuficienteParaCredito

/-- Art. 310 COA: nulidad del remate (4 causales); causales 1 y 2 solo en impugnación de calificación;
    causales 3 y 4 por acción directa dentro de `6` meses de efectuado el remate. -/
def plazoAccionNulidadRemateMesesArt310 : Meses := ⟨6⟩

def accionDirectaNulidadRemateProcedenteArt310 (c : CausalNulidadRemateArt310) (mesesDesdeRemate : Meses) : Bool :=
  match c with
  | .diaDistintoAlSenalado => false
  | .faltaPublicidadOrdenada => false
  | .adjudicatarioProhibido => decide (mesesDesdeRemate.valor ≤ plazoAccionNulidadRemateMesesArt310.valor)
  | .colusionOBeneficioDeudor => decide (mesesDesdeRemate.valor ≤ plazoAccionNulidadRemateMesesArt310.valor)

/-- Art. 311 COA: consignación de contado en término de `10` días y 5 elementos obligatorios del acto de adjudicación. -/
def terminoConsignacionAdjudicacionDiasArt311 : Dias := ⟨10⟩

def adjudicacionRemateValidaArt311
    (diasConsignacion : Dias)
    (datosDeudorYPostor individualizacionBien precioRemate cancelacionGravamenes : Bool) : Bool :=
  decide (diasConsignacion.valor ≤ terminoConsignacionAdjudicacionDiasArt311.valor) &&
  datosDeudorYPostor && individualizacionBien && precioRemate && cancelacionGravamenes

/-- Art. 312 COA: ante no consignación, se notifica al siguiente postor por `10` días; anterior responde por costas y quiebra. -/
def terminoConsignacionSiguientePostorDiasArt312 : Dias := ⟨10⟩

def consignacionSiguientePostorEnTerminoArt312 (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ terminoConsignacionSiguientePostorDiasArt312.valor)

/-- Art. 313 COA: quiebra del remate como diferencia entre precio preferente aceptado y precio adjudicado. -/
def quiebraDelRemateCentavosArt313 (precioPreferenteCentavos precioAdjudicadoCentavos : CentavosUSD) : CentavosUSD :=
  ⟨precioPreferenteCentavos.valor - precioAdjudicadoCentavos.valor⟩

/-- Art. 314 COA: protocolización e inscripción obligatoria del acto administrativo de adjudicación. -/
def adjudicacionConTituloInscritoArt314 (protocolizado inscritoEnRegistro : Bool) : Bool :=
  protocolizado && inscritoEnRegistro

/-- Art. 315 COA: tradición material por el depositario conforme al inventario de embargo. -/
def tradicionMaterialValidaArt315 (efectuadaPorDepositario conformeInventario : Bool) : Bool :=
  efectuadaPorDepositario && conformeInventario

/-- Art. 316 COA: calificación definitiva dentro de `3` días de postura única o subasta; impugnación judicial en `3` días. -/
def terminoCalificacionDefinitivaDiasArt316 : Dias := ⟨3⟩
def terminoImpugnacionJudicialRemateDiasArt316 : Dias := ⟨3⟩

def calificacionDefinitivaEImpugnacionEnTerminoArt316
    (diasCalificacion diasImpugnacion : Dias) : Bool :=
  decide (diasCalificacion.valor ≤ terminoCalificacionDefinitivaDiasArt316.valor) &&
  decide (diasImpugnacion.valor ≤ terminoImpugnacionJudicialRemateDiasArt316.valor)

/-- Art. 317 COA: pago inmediato al acreedor y entrega del sobrante al deudor salvo retención ordenada. -/
def sobranteEntregableADeudorArt317
    (precioConsignado deudaTotal : CentavosUSD) (ordenRetencion : Bool) : CentavosUSD :=
  let pago := precioConsignado.valor
  let deuda := deudaTotal.valor
  if ordenRetencion || pago ≤ deuda then ⟨0⟩ else ⟨pago - deuda⟩

/-- Art. 318 COA: apelables exclusivamente admisión/calificación de postura y adjudicación. -/
def actoRemateApelableArt318 (esAdmisionCalificacionPostura esAdjudicacion : Bool) : Bool :=
  esAdmisionCalificacionPostura || esAdjudicacion

/-- Art. 319 COA: venta directa preferente por `100 %` (`10000` bps) de base y término de `5` días para manifestar interés. -/
def porcentajeBaseVentaDirectaBpsArt319 : PuntosBase := ⟨10000⟩
def terminoManifestarInteresVentaDirectaDiasArt319 : Dias := ⟨5⟩

def ventaDirectaPreferenteValidaArt319
    (esOtraAdminOEntidadFinalidadSocial : Bool) (diasRespuesta : Dias)
    (baseRemateCentavos precioOfertaCentavos : CentavosUSD) : Bool :=
  esOtraAdminOEntidadFinalidadSocial &&
  decide (diasRespuesta.valor ≤ terminoManifestarInteresVentaDirectaDiasArt319.valor) &&
  decide (precioOfertaCentavos.valor ≥ aplicarPuntosBase baseRemateCentavos.valor porcentajeBaseVentaDirectaBpsArt319)

/-- Art. 320 COA: venta directa a terceros no puede ser inferior al `100 %` (`10000` bps) del avalúo de base. -/
def minPorcentajeVentaTercerosBpsArt320 : PuntosBase := ⟨10000⟩

def ventaDirectaTercerosValidaArt320
    (sinInteresadosPreferentes publicacionPrevia : Bool)
    (avaluoBaseCentavos precioVentaCentavos : CentavosUSD) : Bool :=
  sinInteresadosPreferentes && publicacionPrevia &&
  decide (precioVentaCentavos.valor ≥ aplicarPuntosBase avaluoBaseCentavos.valor minPorcentajeVentaTercerosBpsArt320)

/-- Art. 321 COA: dación en pago imputando `75 %` (`7500` bps) del valor del bien y transferencia gratuita al interés general. -/
def porcentajeImputacionDacionPagoBpsArt321 : PuntosBase := ⟨7500⟩

def valorImputadoDacionPagoCentavosArt321 (valorBienCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase valorBienCentavos.valor porcentajeImputacionDacionPagoBpsArt321⟩

/-- Art. 322 COA: administración promueve insolvencia o quiebra si embargo o remate no cubre íntegramente la deuda. -/
def procedePromoverInsolvenciaArt322 (productoCubrioDeudaIntegra : Bool) : Bool :=
  !productoCubrioDeudaIntegra

/-- Art. 323 COA: tercería coadyuvante admisible desde orden de embargo hasta antes del remate con título de acreencia. -/
def terceriaCoadyuvanteAdmisibleArt323 (ordenEmbargoEmitida antesDelRemate acompanaTituloAcreencia : Bool) : Bool :=
  ordenEmbargoEmitida && antesDelRemate && acompanaTituloAcreencia

/-- Art. 324 COA: tercería excluyente con título de propiedad o protesta juramentada en término de `10` a `30` días. -/
def minTerminoProtestaTerceriaDiasArt324 : Dias := ⟨10⟩
def maxTerminoProtestaTerceriaDiasArt324 : Dias := ⟨30⟩

def terceriaExcluyenteAdmisibleArt324
    (presentaTituloPropiedad protestaConJuramento : Bool) (terminoFijado : Dias) : Bool :=
  presentaTituloPropiedad ||
  (protestaConJuramento &&
    decide (terminoFijado.valor ≥ minTerminoProtestaTerceriaDiasArt324.valor) &&
    decide (terminoFijado.valor ≤ maxTerminoProtestaTerceriaDiasArt324.valor))

/-- Art. 325 COA: con título suspende coactiva salvo embargo de otros bienes; con protesta no suspende pero impide adjudicación. -/
def estadoCoactivaTrasTerceriaExcluyenteArt325
    (conTituloPropiedad embargaOtrosYLiberaPrimero : Bool) : Bool × Bool :=
  if conTituloPropiedad then (!embargaOtrosYLiberaPrimero, false)
  else (false, true)

/-- Art. 326 COA: rechazo de tercería condena a costas e intereses al máximo convencional; aceptación cancela embargo y restituye. -/
def efectoResolucionTerceriaExcluyenteArt326 (aceptada : Bool) : Bool × Bool :=
  if aceptada then (true, false) else (false, true)

/-- Art. 327 COA: interrupción de coactiva por demanda de excepciones requiere justificar interposición, causal legal y garantías. -/
def interrumpeCoactivaDemandaExcepcionesArt327
    (demandaInterpuesta causalPrevistaEnCOA garantiasRendidas : Bool) : Bool :=
  demandaInterpuesta && causalPrevistaEnCOA && garantiasRendidas

/-- Art. 328 COA: únicamente las ocho causales taxativas de excepciones son oponibles al procedimiento coactivo. -/
def excepcionCoactivaAdmisibleArt328 : ExcepcionCoactivaArt328 → Bool
  | .otraCausalNoTaxativa => false
  | _ => true

/-- Art. 329 COA: demanda de excepciones a la coactiva dentro de `20` días ante juzgador competente. -/
def terminoDemandaExcepcionesDiasArt329 : Dias := ⟨20⟩

def demandaExcepcionesEnTerminoArt329 (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ terminoDemandaExcepcionesDiasArt329.valor)

/-- Art. 330 COA: responsabilidad extracontractual del sector público (excepto función judicial) por daño calificado
    incluso de actos lícitos; delegatario directo y Estado subsidiario; derecho de repetición. -/
def existeResponsabilidadExtracontractualArt330
    (esFuncionJudicial danoCalificado obligacionJuridicaSoportar : Bool) : Bool :=
  !esFuncionJudicial && danoCalificado && !obligacionJuridicaSoportar

/-- Art. 331 COA: concurrencia de 3 requisitos: falta/deficiencia de servicio o prestación, daño calificado y nexo causal. -/
def concurrenRequisitosResponsabilidadArt331
    (faltaODeficienciaServicio danoCalificado nexoCausal : Bool) : Bool :=
  faltaODeficienciaServicio && danoCalificado && nexoCausal

/-- Art. 332 COA: prestación directa responde Estado; gestión delegada responde delegatario directamente y Estado subsidiariamente. -/
def responsabilidadServicioDelegadoArt332 (gestionDelegada : Bool) : Bool × Bool :=
  if gestionDelegada then (true, true) else (false, true)

/-- Art. 333 COA: obligación de repetición contra servidores por dolo o culpa grave. -/
def obligadoRepetirContraServidorArt333 (estadoIndemnizo doloOCulpaGrave : Bool) : Bool :=
  estadoIndemnizo && doloOCulpaGrave

/-- Art. 334 COA: daño calificado excluye riesgos del desarrollo imprevisibles según estado de la ciencia y técnica. -/
def danoCalificadoImputableArt334
    (obligacionJuridicaSoportar violoIgualdadCargas derivableCienciaOTecnicaAlProducirse : Bool) : Bool :=
  (!obligacionJuridicaSoportar || violoIgualdadCargas) && derivableCienciaOTecnicaAlProducirse

/-- Art. 335 COA: el nexo causal debe fundamentarse en hechos probados. -/
def nexoCausalAcreditadoArt335 (fundamentadoEnHechosProbados : Bool) : Bool :=
  fundamentadoEnHechosProbados

/-- Art. 337 COA: eximentes de responsabilidad extracontractual (caso fortuito, fuerza mayor, culpa víctima, hecho tercero). -/
def eximeResponsabilidadArt337 (c : CausalEximenteResponsabilidadArt337) : Bool :=
  match c with
  | .casoFortuito => true
  | .fuerzaMayor => true
  | .culpaDeLaVictima => true
  | .hechoDeUnTercero => true

/-- Art. 338 COA: distribución de carga probatoria entre reclamante y administración/delegatario. -/
def cargaProbatoriaCumplidaArt338
    (reclamanteProboDanoYNexo invocaEximenteODiligencia adminProboEximenteODiligencia : Bool) : Bool :=
  reclamanteProboDanoYNexo && (!invocaEximenteODiligencia || adminProboEximenteODiligencia)

/-- Art. 340 COA: reclamación administrativa por responsabilidad extracontractual en término de `90` días. -/
def terminoReclamoResponsabilidadDiasArt340 : Dias := ⟨90⟩

def reclamoResponsabilidadEnTerminoArt340 (diasDesdeActuacionUOmision : Dias) : Bool :=
  decide (diasDesdeActuacionUOmision.valor ≤ terminoReclamoResponsabilidadDiasArt340.valor)

/-- Art. 341 COA: trámite administrativo ordinario salvo elección directa de vía judicial por el interesado. -/
def tramiteReclamoResponsabilidadValidoArt341 (acudeViaJudicialDirecta sigueProcedimientoOrdinario : Bool) : Bool :=
  acudeViaJudicialDirecta || sigueProcedimientoOrdinario

/-- Art. 342 COA: requisitos mínimos del reclamo administrativo de responsabilidad extracontractual. -/
def reclamoResponsabilidadCompletoArt342
    (determinaAccionUOmision determinaDanosAlegados determinaNexoCausal : Bool) : Bool :=
  determinaAccionUOmision && determinaDanosAlegados && determinaNexoCausal

/-- Art. 343 COA: los 4 requisitos de la resolución de responsabilidad extracontractual. -/
def resolucionResponsabilidadCompletaArt343
    (determinaDanoCalificado determinaNexoCausal valoracionYCriterios fijaReparacion : Bool) : Bool :=
  determinaDanoCalificado && determinaNexoCausal && valoracionYCriterios && fijaReparacion

/-- Art. 344 COA: acción de repetición tras pago completo, por dolo o culpa grave, prescribe en `4` años desde pago único o final. -/
def plazoPrescripcionRepeticionAniosArt344 : Anios := ⟨4⟩

def accionRepeticionProcedenteArt344
    (pagoCompletoEfectuado doloOCulpaGraveDeclarado : Bool) (aniosDesdePagoFinal : Anios) : Bool :=
  pagoCompletoEfectuado && doloOCulpaGraveDeclarado &&
  decide (aniosDesdePagoFinal.valor < plazoPrescripcionRepeticionAniosArt344.valor)

/-- Disposición General Primera COA: uso obligatorio del RUOE obtenido del RUC y prohibición de crear nuevos registros. -/
def registroOperadoresEconomicosValidoDG1 (usaRUOE creaNuevoRegistro : Bool) : Bool :=
  usaRUOE && !creaNuevoRegistro

/-- Disposición General Segunda COA: mecanismo único de identificación electrónica mediante datos del Registro Civil. -/
def identificacionElectronicaValidaDG2 (usaDatosRegistroCivil : Bool) : Bool :=
  usaDatosRegistroCivil

/-- Disposición General Tercera COA: aplicación preferente del Código Orgánico Tributario y supletoria del COA. -/
def normaAplicableTributarioDG3 (reguladoEnCodigoTributario : Bool) : Bool :=
  reguladoEnCodigoTributario

/-- Disposición General Cuarta COA: aplicación preferente del COESC y normas CAN en propiedad intelectual y supletoria del COA. -/
def normaAplicablePropiedadIntelectualDG4 (reguladoEnCOESCoCAN : Bool) : Bool :=
  reguladoEnCOESCoCAN

/-- Disposición General Sexta COA: prevalencia del régimen especial del COESC en facilidades de pago coactivas
    de créditos educativos, ayudas económicas y becas. -/
def facilidadesCreditosEducativosPorCOESCDG6 (esCreditoEducativoOAydaOBeca : Bool) : Bool :=
  esCreditoEducativoOAydaOBeca

/-- Disposición General Séptima COA: BIESS considera únicamente el saldo insoluto original sin intereses por mora. -/
def baseAnalisisGarantiaBIESSCentavosDG7
    (saldoInsolutoOriginalCentavos _interesesMoraCentavos : CentavosUSD) : CentavosUSD :=
  saldoInsolutoOriginalCentavos

/-- Disposición Transitoria Primera COA: términos/plazos previos se rigen por norma de inicio; meses/años se interpretan según COA. -/
def regimenTransitorioPlazoDT1 (iniciadoAntesVigenciaCOA : Bool) : Bool :=
  iniciadoAntesVigenciaCOA

/-- Disposición Transitoria Segunda COA: procedimientos previos sin acto tras `6` meses:
    a solicitud → silencio positivo; de oficio → caducidad. -/
def plazoTransitorioResolucionMesesDT2 : Meses := ⟨6⟩

def efectoTransitorioFaltaActoDT2
    (mesesDesdePublicacion : Meses) (iniciadoPorSolicitud : Bool) : Bool × Bool :=
  if decide (mesesDesdePublicacion.valor ≥ plazoTransitorioResolucionMesesDT2.valor) then
    if iniciadoPorSolicitud then (true, false) else (false, true)
  else (false, false)

/-- Disposición Transitoria Tercera COA: sancionadores previos caducan en `6` meses desde publicación. -/
def plazoCaducidadSancionadoresDT3 : Meses := ⟨6⟩

def sancionadorPrevioCaducadoDT3 (mesesDesdePublicacion : Meses) : Bool :=
  decide (mesesDesdePublicacion.valor ≥ plazoCaducidadSancionadoresDT3.valor)

/-- Disposición Transitoria Cuarta COA: estudio de reorganización en `2` años; multa del `10 %` (`1000` bps) de SBU por semana de retraso. -/
def plazoEstudioReorganizacionAniosDT4 : Anios := ⟨2⟩
def multaSemanalReorganizacionBpsSBUDT4 : PuntosBase := ⟨1000⟩

def multaSemanalReorganizacionCentavosDT4
    (semanasRetraso : Nat) (sbuCentavos : CentavosUSD) : CentavosUSD :=
  ⟨semanasRetraso * aplicarPuntosBase sbuCentavos.valor multaSemanalReorganizacionBpsSBUDT4⟩

def estudioReorganizacionEnPlazoDT4 (aniosDesdePublicacion : Anios) : Bool :=
  decide (aniosDesdePublicacion.valor ≤ plazoEstudioReorganizacionAniosDT4.valor)

/-- Disposición Transitoria Quinta COA: estudio de reingeniería en `2` años desde publicación. -/
def plazoEstudioReingenieriaAniosDT5 : Anios := ⟨2⟩

def estudioReingenieriaEnPlazoDT5 (aniosDesdePublicacion : Anios) : Bool :=
  decide (aniosDesdePublicacion.valor ≤ plazoEstudioReingenieriaAniosDT5.valor)

/-- Disposición Transitoria Sexta COA: `6` meses para regla técnica nacional de archivos + `6` meses para organizar archivos. -/
def plazoReglaTecnicaArchivoMesesDT6 : Meses := ⟨6⟩
def plazoOrganizarArchivosMesesDT6 : Meses := ⟨6⟩

def archivoPublicoEnPlazoDT6 (mesesReglaTecnica mesesOrganizacion : Meses) : Bool :=
  decide (mesesReglaTecnica.valor ≤ plazoReglaTecnicaArchivoMesesDT6.valor) &&
  decide (mesesOrganizacion.valor ≤ plazoOrganizarArchivosMesesDT6.valor)

/-- Disposición Transitoria Séptima COA: `12` meses para implementar servicios electrónicos (presencial, electrónico, telefónico). -/
def plazoServiciosElectronicosMesesDT7 : Meses := ⟨12⟩

def serviciosElectronicosEnPlazoDT7 (mesesDesdePublicacion : Meses) : Bool :=
  decide (mesesDesdePublicacion.valor ≤ plazoServiciosElectronicosMesesDT7.valor)

/-- Disposición Transitoria Octava COA: `3` meses para regulaciones de especies valoradas; derogatoria a partir del tercer mes. -/
def plazoRegulacionEspeciesMesesDT8 : Meses := ⟨3⟩

def normasEspeciesValoradasDerogadasDT8 (mesesDesdePublicacion : Meses) : Bool :=
  decide (mesesDesdePublicacion.valor ≥ plazoRegulacionEspeciesMesesDT8.valor)

/-- Disposición Transitoria Décima COA: `6` meses para desarrollar aplicativos informáticos de remates. -/
def plazoAplicativosRematesMesesDT10 : Meses := ⟨6⟩

def aplicativosRematesEnPlazoDT10 (mesesDesdePublicacion : Meses) : Bool :=
  decide (mesesDesdePublicacion.valor ≤ plazoAplicativosRematesMesesDT10.valor)

/-- Disposición Transitoria Décima Primera COA: `2` meses Finanzas para abrir cuenta recaudadora y `60` días CGE para transferir. -/
def plazoAperturaCuentaFinanzasMesesDT11 : Meses := ⟨2⟩
def plazoTransferenciaCgeDiasDT11 : Dias := ⟨60⟩

def transitoriaCuentaCoactivaEnPlazoDT11 (mesesApertura : Meses) (diasTransferenciaCge : Dias) : Bool :=
  decide (mesesApertura.valor ≤ plazoAperturaCuentaFinanzasMesesDT11.valor) &&
  decide (diasTransferenciaCge.valor ≤ plazoTransferenciaCgeDiasDT11.valor)

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % (0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-257", categoria := .regla_determinista, resumen := "Contenido de 6 requisitos del dictamen sancionador o declaración de inexistencia y remisión.", funcionesAsociadas := ["dictamenSancionadorValidoArt257"] }
  , { unidadId := "art-258", categoria := .regla_determinista, resumen := "Modificación de hechos, calificación o sanción exige nuevo acto de inicio y archivo del previo.", funcionesAsociadas := ["modificacionCargosValidaArt258"] }
  , { unidadId := "art-259", categoria := .regla_determinista, resumen := "Prohibición de doble sanción administrativa (non bis in idem) y remisión penal obligatoria.", funcionesAsociadas := ["sancionCompatibleNonBisInIdemArt259", "requiereRemisionPenalArt259"] }
  , { unidadId := "art-260", categoria := .regla_determinista, resumen := "Requisitos de la resolución sancionadora, congruencia fáctica y ejecutividad al causar estado.", funcionesAsociadas := ["resolucionSancionadoraValidaArt260"] }
  , { unidadId := "art-261", categoria := .regla_derrotable, resumen := "Titularidad legal de potestad coactiva y baja del título por prescripción o caducidad.", funcionesAsociadas := ["potestadCoactivaHabilitadaArt261", "procedeBajaTituloCoactivoArt261"] }
  , { unidadId := "art-262", categoria := .regla_derrotable, resumen := "Ejercicio privativo por empleado recaudador y excusa en rentas cedidas (4° consang., 2° afinidad).", funcionesAsociadas := ["gradoConsanguinidadMaxExcusaArt262", "gradoAfinidadMaxExcusaArt262", "inicioCoactivoPorRecaudadorValidoArt262", "excusaRecaudadorCesionAdmisibleArt262"] }
  , { unidadId := "art-263", categoria := .regla_derrotable, resumen := "Improcedencia de impugnación en vía administrativa tras requerimiento salvo supuestos taxativos.", funcionesAsociadas := ["impugnacionCoactivaAdmisibleArt263"] }
  , { unidadId := "art-264", categoria := .regla_derrotable, resumen := "Competencia supletoria del órgano ejecutor (tesorería) y emisor de orden de cobro (financiera).", funcionesAsociadas := ["organoEjecutorSupletorioEsTesoreriaArt264", "organoEmisorSupletorioEsFinancieraArt264"] }
  , { unidadId := "art-265", categoria := .regla_determinista, resumen := "Competencia de liquidación de intereses antes y después de la orden de cobro.", funcionesAsociadas := ["competenciaLiquidacionInteresesArt265"] }
  , { unidadId := "art-266", categoria := .definicion, resumen := "Enumera las cinco fuentes y títulos de las obligaciones ejecutables a favor de la administración.", funcionesAsociadas := ["FuenteObligacionEjecutableArt266"] }
  , { unidadId := "art-267", categoria := .regla_determinista, resumen := "Obligación determinada (medida fijada al menos 15 días antes) y actualmente exigible.", funcionesAsociadas := ["minDiasDeterminacionPreviaOrdenArt267", "obligacionEjecutableCoactivamenteArt267"] }
  , { unidadId := "art-268", categoria := .regla_determinista, resumen := "Ocho requisitos esenciales de los títulos de crédito cuya omisión causa nulidad y baja.", funcionesAsociadas := ["tituloCreditoValidoArt268"] }
  , { unidadId := "art-269", categoria := .regla_determinista, resumen := "Reclamación administrativa exclusiva sobre requisitos o derecho de emisión del título de crédito.", funcionesAsociadas := ["reclamoTituloCreditoAdmisibleArt269"] }
  , { unidadId := "art-270", categoria := .no_operativa, resumen := "Cláusula de remisión subsidiaria a las reglas de apremio del proceso de ejecución del COA.", funcionesAsociadas := [] }
  , { unidadId := "art-271", categoria := .regla_determinista, resumen := "Requerimiento de pago voluntario en término de 10 días previo a la ejecución coactiva.", funcionesAsociadas := ["terminoPagoVoluntarioDiasArt271", "pagoVoluntarioEnTerminoArt271"] }
  , { unidadId := "art-272", categoria := .regla_derrotable, resumen := "Orden de cobro notificada; suspensión coactiva solo por facilidades de pago o orden judicial.", funcionesAsociadas := ["suspensionCoactivaPermitidaArt272"] }
  , { unidadId := "art-273", categoria := .regla_determinista, resumen := "Competencia para facilidades de pago y remisión obligatoria en término de 3 días.", funcionesAsociadas := ["terminoRemisionFacilidadesDiasArt273", "remisionFacilidadesEnTerminoArt273"] }
  , { unidadId := "art-274", categoria := .regla_determinista, resumen := "Oportunidad para solicitar facilidades desde pago voluntario hasta antes de etapa de remate.", funcionesAsociadas := ["solicitudFacilidadesOportunaArt274"] }
  , { unidadId := "art-275", categoria := .regla_derrotable, resumen := "Requisitos de solicitud de facilidades y garante únicamente ante garantía insuficiente.", funcionesAsociadas := ["solicitudFacilidadesCompletaArt275"] }
  , { unidadId := "art-276", categoria := .regla_derrotable, resumen := "Restricciones de facilidades: umbral 100 SBU, tope cuota 50 % ingresos y excepción financiera pública.", funcionesAsociadas := ["umbralCapitalFacilidadesSBUArt276", "maxCuotaDebitoIngresosBpsArt276", "facilidadesPagoAdmisiblesArt276"] }
  , { unidadId := "art-277", categoria := .regla_derrotable, resumen := "Plazos de facilidades: 10 días contado, máx. 24 meses cuotas y gracia mín. 12 meses productivos.", funcionesAsociadas := ["terminoPagoContadoFacilidadesDiasArt277", "plazoMaxCuotasFacilidadesMesesArt277", "minGraciaDesarrolloProductivoMesesArt277", "plazosFacilidadPagoValidosArt277", "periodoGraciaProductivoValidoArt277"] }
  , { unidadId := "art-278", categoria := .regla_derrotable, resumen := "Suspensión por solicitud, incumplimiento y segunda facilidad única pagando al menos 10 %.", funcionesAsociadas := ["minAbonoSegundaFacilidadBpsArt278", "segundaFacilidadTrasIncumplimientoValidaArt278"] }
  , { unidadId := "art-279", categoria := .regla_determinista, resumen := "Orden de pago inmediato para pagar o dimitir bienes dentro de 3 días.", funcionesAsociadas := ["terminoOrdenPagoInmediatoDiasArt279", "pagoODimisionEnTerminoArt279"] }
  , { unidadId := "art-280", categoria := .regla_determinista, resumen := "Notificación de orden de pago inmediato y actuaciones posteriores en domicilio especial.", funcionesAsociadas := ["notificacionActuacionPosteriorValidaArt280"] }
  , { unidadId := "art-282", categoria := .regla_determinista, resumen := "Cuatro causales para ordenar embargo tras orden de pago inmediato o dimisión defectuosa.", funcionesAsociadas := ["procedeOrdenEmbargoArt282"] }
  , { unidadId := "art-283", categoria := .regla_determinista, resumen := "Prelación de bienes embargables y prohibición de embargo manifiestamente excesivo.", funcionesAsociadas := ["embargoProporcionalValidoArt283"] }
  , { unidadId := "art-284", categoria := .regla_determinista, resumen := "Embargo de muebles mediante aprehensión, depositario, inventario e inscripción si registrable.", funcionesAsociadas := ["embargoMueblesValidoArt284"] }
  , { unidadId := "art-285", categoria := .regla_determinista, resumen := "Certificado del registrador en 3 días bajo multa de 10 % de SBU por cada día de retraso.", funcionesAsociadas := ["terminoCertificadoRegistradorDiasArt285", "multaDiariaRegistradorBpsSBUArt285", "multaRetrasoRegistradorCentavosArt285"] }
  , { unidadId := "art-286", categoria := .regla_determinista, resumen := "Embargo de participaciones, acciones y derechos con notificación al representante.", funcionesAsociadas := ["embargoParticipacionesEficazArt286"] }
  , { unidadId := "art-287", categoria := .regla_determinista, resumen := "Embargo de créditos y responsabilidad solidaria si no se objeta en 3 días.", funcionesAsociadas := ["terminoObjecionCreditoEmbargadoDiasArt287", "deudorCreditoEmbargadoSolidarioArt287"] }
  , { unidadId := "art-288", categoria := .regla_determinista, resumen := "Embargo de dinero y negociación bursátil de valores con paso a remate a los 30 días.", funcionesAsociadas := ["plazoVentaBolsaValoresDiasArt288", "pasaARemateComunValoresArt288"] }
  , { unidadId := "art-289", categoria := .regla_determinista, resumen := "Embargo de activos de unidad productiva e impugnación de cuentas en término de 10 días.", funcionesAsociadas := ["terminoImpugnacionCuentasDepositarioDiasArt289", "impugnacionCuentasEnTerminoArt289"] }
  , { unidadId := "art-290", categoria := .regla_determinista, resumen := "Deber de auxilio obligatorio de autoridades civiles y fuerza pública al ejecutor.", funcionesAsociadas := ["auxilioFuerzaPublicaObligatorioArt290"] }
  , { unidadId := "art-291", categoria := .regla_determinista, resumen := "Descerrajamiento previa orden judicial y apertura de bienes sellados en 3 días con 2 testigos.", funcionesAsociadas := ["terminoAperturaBienesSelladosDiasArt291", "minTestigosAperturaArt291", "allanamientoYAperturaValidosArt291"] }
  , { unidadId := "art-292", categoria := .regla_derrotable, resumen := "Prevalencia del embargo coactivo salvo crédito judicial con derecho preferente.", funcionesAsociadas := ["coactivaPrevaleceSobreEmbargoJudicialArt292"] }
  , { unidadId := "art-293", categoria := .regla_determinista, resumen := "Subsistencia de medidas judiciales y cancelación por ministerio de ley tras el remate.", funcionesAsociadas := ["medidasJudicialesCanceladasPorMinisterioLeyArt293"] }
  , { unidadId := "art-294", categoria := .regla_determinista, resumen := "Intangibilidad del embargo preferente entre administraciones públicas.", funcionesAsociadas := ["embargoPosteriorPuedeCancelarPreferenteArt294"] }
  , { unidadId := "art-295", categoria := .regla_determinista, resumen := "Procedencia de remate ordinario versus venta directa según naturaleza o fracaso del remate.", funcionesAsociadas := ["procedeVentaDirectaArt295"] }
  , { unidadId := "art-296", categoria := .regla_determinista, resumen := "Avalúo de bienes embargados con peritos y comparecencia del depositario.", funcionesAsociadas := ["avaluoEmbargoValidoArt296"] }
  , { unidadId := "art-297", categoria := .regla_derrotable, resumen := "Informe pericial en plazo máximo de 5 días prorrogable por una sola vez salvo caso motivado.", funcionesAsociadas := ["plazoMaxInformePericialDiasArt297", "maxProrrogasPeritoArt297", "informePericialEnPlazoArt297"] }
  , { unidadId := "art-298", categoria := .regla_determinista, resumen := "Traslado de avalúo pericial por 3 días al deudor sin carácter vinculante.", funcionesAsociadas := ["terminoObservacionesAvaluoDiasArt298", "observacionesAvaluoEnTerminoArt298"] }
  , { unidadId := "art-299", categoria := .regla_determinista, resumen := "Venta de títulos valores transables en bolsa mediante casa de valores autorizada sorteada.", funcionesAsociadas := ["ventaTituloEnBolsaValidaArt299"] }
  , { unidadId := "art-300", categoria := .regla_determinista, resumen := "Ejecución del remate mediante plataforma informática o entidades autorizadas.", funcionesAsociadas := ["remateEnPlataformaValidoArt300"] }
  , { unidadId := "art-301", categoria := .regla_derrotable, resumen := "Aviso con 20 días de anticipación, ofertas 0h–24h, consignación 10 % contado o 15 % a plazo.", funcionesAsociadas := ["minAnticipacionAvisoRemateDiasArt301", "horaCierreOfertasRemateArt301", "porcentajeConsignacionContadoBpsArt301", "porcentajeConsignacionPlazoBpsArt301", "posturaRemateEnLineaValidaArt301"] }
  , { unidadId := "art-302", categoria := .regla_determinista, resumen := "Bases mínimas de postura: 100 % primer señalamiento, 75 % segundo y 50 % tercero.", funcionesAsociadas := ["SenalamientoRemateArt302", "porcentajeBasePrimerSenalamientoBpsArt302", "porcentajeBaseSegundoSenalamientoBpsArt302", "porcentajeBaseTercerSenalamientoBpsArt302", "baseMinimaSenalamientoBpsArt302", "posturaCumpleBaseSenalamientoArt302"] }
  , { unidadId := "art-303", categoria := .regla_derrotable, resumen := "Formas de pago: plazo máx. 5 años en inmuebles con interés legal; muebles solo contado salvo convenio.", funcionesAsociadas := ["plazoMaxRemateInmuebleAniosArt303", "formaPagoPosturaValidaArt303"] }
  , { unidadId := "art-304", categoria := .regla_derrotable, resumen := "Prohibición de adquirir en remate (4° consanguinidad, 2° afinidad) salvo terceros coadyuvantes.", funcionesAsociadas := ["gradoConsanguinidadProhibidoRemateArt304", "gradoAfinidadProhibidoRemateArt304", "personaHabilitadaAdquirirRemateArt304"] }
  , { unidadId := "art-305", categoria := .regla_determinista, resumen := "Derecho preferente de administraciones acreedoras al 100 % sin posturas o por mejor postura.", funcionesAsociadas := ["porcentajeAdjudicacionSinPosturasBpsArt305", "valorAdjudicacionPreferenteAcreedorArt305"] }
  , { unidadId := "art-306", categoria := .regla_determinista, resumen := "Calificación escrita de posturas notificada dentro de las 48 horas siguientes a la audiencia.", funcionesAsociadas := ["terminoNotificacionCalificacionHorasArt306", "calificacionPosturasValidaArt306"] }
  , { unidadId := "art-307", categoria := .regla_determinista, resumen := "Adjudicación en la misma audiencia ante posturas iguales con acta firmada.", funcionesAsociadas := ["adjudicacionPosturasIgualesValidaArt307"] }
  , { unidadId := "art-308", categoria := .regla_determinista, resumen := "Postura del acreedor y trabajadores con imputación de crédito y consignación 10 % del excedente.", funcionesAsociadas := ["porcentajeExcedentePosturaBpsArt308", "consignacionRequeridaAcreedorOTrabajadorArt308"] }
  , { unidadId := "art-309", categoria := .regla_determinista, resumen := "Retasa o embargo de otros bienes sin postores, y venta directa si contado no cubre crédito.", funcionesAsociadas := ["procedeRetasaOVentaDirectaArt309"] }
  , { unidadId := "art-310", categoria := .regla_determinista, resumen := "Cuatro causales de nulidad del remate y acción directa en 6 meses para causales 3 y 4.", funcionesAsociadas := ["CausalNulidadRemateArt310", "plazoAccionNulidadRemateMesesArt310", "accionDirectaNulidadRemateProcedenteArt310"] }
  , { unidadId := "art-311", categoria := .regla_determinista, resumen := "Consignación del valor de contado en término de 10 días y requisitos del acto de adjudicación.", funcionesAsociadas := ["terminoConsignacionAdjudicacionDiasArt311", "adjudicacionRemateValidaArt311"] }
  , { unidadId := "art-312", categoria := .regla_determinista, resumen := "Notificación al postor siguiente por 10 días y responsabilidad del anterior por costas y quiebra.", funcionesAsociadas := ["terminoConsignacionSiguientePostorDiasArt312", "consignacionSiguientePostorEnTerminoArt312"] }
  , { unidadId := "art-313", categoria := .definicion, resumen := "Define la quiebra del remate como diferencia entre precio preferente y precio adjudicado.", funcionesAsociadas := ["quiebraDelRemateCentavosArt313"] }
  , { unidadId := "art-314", categoria := .regla_determinista, resumen := "Protocolización e inscripción obligatoria del acto administrativo de adjudicación.", funcionesAsociadas := ["adjudicacionConTituloInscritoArt314"] }
  , { unidadId := "art-315", categoria := .regla_determinista, resumen := "Tradición material de bienes rematados por el depositario según inventario de embargo.", funcionesAsociadas := ["tradicionMaterialValidaArt315"] }
  , { unidadId := "art-316", categoria := .regla_determinista, resumen := "Calificación definitiva en 3 días e impugnación judicial en 3 días desde notificación.", funcionesAsociadas := ["terminoCalificacionDefinitivaDiasArt316", "terminoImpugnacionJudicialRemateDiasArt316", "calificacionDefinitivaEImpugnacionEnTerminoArt316"] }
  , { unidadId := "art-317", categoria := .regla_determinista, resumen := "Pago inmediato al acreedor y devolución del sobrante al deudor salvo retención.", funcionesAsociadas := ["sobranteEntregableADeudorArt317"] }
  , { unidadId := "art-318", categoria := .regla_determinista, resumen := "Apelabilidad exclusiva de admisión/calificación de postura y adjudicación.", funcionesAsociadas := ["actoRemateApelableArt318"] }
  , { unidadId := "art-319", categoria := .regla_determinista, resumen := "Preferencia de venta directa al 100 % para entidades públicas o sociales con término de 5 días.", funcionesAsociadas := ["porcentajeBaseVentaDirectaBpsArt319", "terminoManifestarInteresVentaDirectaDiasArt319", "ventaDirectaPreferenteValidaArt319"] }
  , { unidadId := "art-320", categoria := .regla_determinista, resumen := "Venta directa a terceros por valor nunca inferior al 100 % del avalúo de base.", funcionesAsociadas := ["minPorcentajeVentaTercerosBpsArt320", "ventaDirectaTercerosValidaArt320"] }
  , { unidadId := "art-321", categoria := .regla_determinista, resumen := "Dación en pago imputando el 75 % del valor del bien y transferencia gratuita de interés general.", funcionesAsociadas := ["porcentajeImputacionDacionPagoBpsArt321", "valorImputadoDacionPagoCentavosArt321"] }
  , { unidadId := "art-322", categoria := .regla_determinista, resumen := "Promoción de insolvencia o quiebra si bienes embargados o remate no cubren la deuda.", funcionesAsociadas := ["procedePromoverInsolvenciaArt322"] }
  , { unidadId := "art-323", categoria := .regla_determinista, resumen := "Intervención de terceristas coadyuvantes desde embargo hasta antes del remate.", funcionesAsociadas := ["terceriaCoadyuvanteAdmisibleArt323"] }
  , { unidadId := "art-324", categoria := .regla_determinista, resumen := "Tercería excluyente con título de propiedad o protesta juramentada en término de 10 a 30 días.", funcionesAsociadas := ["minTerminoProtestaTerceriaDiasArt324", "maxTerminoProtestaTerceriaDiasArt324", "terceriaExcluyenteAdmisibleArt324"] }
  , { unidadId := "art-325", categoria := .regla_derrotable, resumen := "Efectos suspensivos de la tercería excluyente con título frente a la deducida con protesta.", funcionesAsociadas := ["estadoCoactivaTrasTerceriaExcluyenteArt325"] }
  , { unidadId := "art-326", categoria := .regla_determinista, resumen := "Condena en costas e intereses por rechazo o restitución y cancelación de embargo por aceptación.", funcionesAsociadas := ["efectoResolucionTerceriaExcluyenteArt326"] }
  , { unidadId := "art-327", categoria := .regla_determinista, resumen := "Oposición únicamente por demanda de excepciones y tres requisitos de interrupción coactiva.", funcionesAsociadas := ["interrumpeCoactivaDemandaExcepcionesArt327"] }
  , { unidadId := "art-328", categoria := .definicion, resumen := "Lista taxativa de ocho excepciones oponibles al procedimiento de ejecución coactiva.", funcionesAsociadas := ["ExcepcionCoactivaArt328", "excepcionCoactivaAdmisibleArt328"] }
  , { unidadId := "art-329", categoria := .regla_determinista, resumen := "Oportunidad de demanda de excepciones dentro de 20 días ante juzgador competente.", funcionesAsociadas := ["terminoDemandaExcepcionesDiasArt329", "demandaExcepcionesEnTerminoArt329"] }
  , { unidadId := "art-330", categoria := .regla_derrotable, resumen := "Responsabilidad extracontractual del sector público excepto función judicial; repetición estatal.", funcionesAsociadas := ["existeResponsabilidadExtracontractualArt330"] }
  , { unidadId := "art-331", categoria := .regla_determinista, resumen := "Tres requisitos concurrentes: falta/deficiencia de servicio, daño calificado y nexo causal.", funcionesAsociadas := ["concurrenRequisitosResponsabilidadArt331"] }
  , { unidadId := "art-332", categoria := .regla_determinista, resumen := "Responsabilidad directa estatal o del delegatario/concesionario y subsidiaria del Estado.", funcionesAsociadas := ["responsabilidadServicioDelegadoArt332"] }
  , { unidadId := "art-333", categoria := .regla_determinista, resumen := "Responsabilidad estatal por servidores y obligación de repetición por dolo o culpa grave.", funcionesAsociadas := ["obligadoRepetirContraServidorArt333"] }
  , { unidadId := "art-334", categoria := .regla_derrotable, resumen := "Daño calificado y exclusión por riesgos imprevisibles según el estado de la ciencia y técnica.", funcionesAsociadas := ["danoCalificadoImputableArt334"] }
  , { unidadId := "art-335", categoria := .regla_determinista, resumen := "Exigencia de fundamentar el nexo causal en hechos probados.", funcionesAsociadas := ["nexoCausalAcreditadoArt335"] }
  , { unidadId := "art-337", categoria := .regla_determinista, resumen := "Cuatro eximentes de responsabilidad: caso fortuito, fuerza mayor, culpa víctima, hecho tercero.", funcionesAsociadas := ["CausalEximenteResponsabilidadArt337", "eximeResponsabilidadArt337"] }
  , { unidadId := "art-338", categoria := .regla_determinista, resumen := "Distribución de la carga de prueba del daño, nexo causal, eximentes y diligencia exigible.", funcionesAsociadas := ["cargaProbatoriaCumplidaArt338"] }
  , { unidadId := "art-340", categoria := .regla_determinista, resumen := "Término de 90 días para proponer reclamo administrativo de responsabilidad extracontractual.", funcionesAsociadas := ["terminoReclamoResponsabilidadDiasArt340", "reclamoResponsabilidadEnTerminoArt340"] }
  , { unidadId := "art-341", categoria := .regla_derrotable, resumen := "Trámite administrativo ordinario del reclamo salvo elección directa de la vía judicial.", funcionesAsociadas := ["tramiteReclamoResponsabilidadValidoArt341"] }
  , { unidadId := "art-342", categoria := .regla_determinista, resumen := "Requisitos del reclamo de responsabilidad extracontractual.", funcionesAsociadas := ["reclamoResponsabilidadCompletoArt342"] }
  , { unidadId := "art-343", categoria := .regla_determinista, resumen := "Cuatro contenidos obligatorios de la resolución de responsabilidad extracontractual.", funcionesAsociadas := ["resolucionResponsabilidadCompletaArt343"] }
  , { unidadId := "art-344", categoria := .regla_determinista, resumen := "Acción judicial de repetición tras pago completo por dolo/culpa grave; prescribe en 4 años.", funcionesAsociadas := ["plazoPrescripcionRepeticionAniosArt344", "accionRepeticionProcedenteArt344"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Uso obligatorio del RUOE obtenido del RUC y prohibición de crear nuevos registros.", funcionesAsociadas := ["registroOperadoresEconomicosValidoDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista, resumen := "Identificación electrónica única en sedes mediante datos del Registro Civil.", funcionesAsociadas := ["identificacionElectronicaValidaDG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_derrotable, resumen := "Aplicación preferente del Código Orgánico Tributario y supletoria del COA.", funcionesAsociadas := ["normaAplicableTributarioDG3"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_derrotable, resumen := "Aplicación preferente del COESC y normas CAN en propiedad intelectual y supletoria del COA.", funcionesAsociadas := ["normaAplicablePropiedadIntelectualDG4"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_derrotable, resumen := "Prevalencia del régimen especial del COESC en facilidades coactivas de créditos educativos.", funcionesAsociadas := ["facilidadesCreditosEducativosPorCOESCDG6"] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_determinista, resumen := "BIESS considera únicamente saldo insoluto original sin intereses de mora en hipotecarios.", funcionesAsociadas := ["baseAnalisisGarantiaBIESSCentavosDG7"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Cómputo de términos/plazos previos bajo norma de inicio e interpretación COA para meses/años.", funcionesAsociadas := ["regimenTransitorioPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_derrotable, resumen := "Régimen de procedimientos previos y silencio positivo o caducidad a los 6 meses.", funcionesAsociadas := ["plazoTransitorioResolucionMesesDT2", "efectoTransitorioFaltaActoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_derrotable, resumen := "Caducidad de procedimientos sancionadores anteriores a los 6 meses de publicación.", funcionesAsociadas := ["plazoCaducidadSancionadoresDT3", "sancionadorPrevioCaducadoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Estudio de reorganización en 2 años con multa del 10 % de SBU por semana de retraso.", funcionesAsociadas := ["plazoEstudioReorganizacionAniosDT4", "multaSemanalReorganizacionBpsSBUDT4", "multaSemanalReorganizacionCentavosDT4", "estudioReorganizacionEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "Estudio de reingeniería de procedimientos administrativos en plazo de 2 años.", funcionesAsociadas := ["plazoEstudioReingenieriaAniosDT5", "estudioReingenieriaEnPlazoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "Regla técnica nacional de archivos en 6 meses y organización institucional en 6 meses.", funcionesAsociadas := ["plazoReglaTecnicaArchivoMesesDT6", "plazoOrganizarArchivosMesesDT6", "archivoPublicoEnPlazoDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista, resumen := "Implementación de canales de servicios electrónicos en plazo de 12 meses.", funcionesAsociadas := ["plazoServiciosElectronicosMesesDT7", "serviciosElectronicosEnPlazoDT7"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "Regulación de especies valoradas en 3 meses y derogatoria a partir del tercer mes.", funcionesAsociadas := ["plazoRegulacionEspeciesMesesDT8", "normasEspeciesValoradasDerogadasDT8"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .no_operativa, resumen := "Mandato programático a la Asamblea Nacional para armonizar el ordenamiento jurídico al COA.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista, resumen := "Desarrollo de aplicativos informáticos para remates en plazo de 6 meses.", funcionesAsociadas := ["plazoAplicativosRematesMesesDT10", "aplicativosRematesEnPlazoDT10"] }
  , { unidadId := "disposicion-transitoria-decima-primera", categoria := .regla_determinista, resumen := "Apertura de cuenta recaudadora por Finanzas en 2 meses y transferencia CGE en 60 días.", funcionesAsociadas := ["plazoAperturaCuentaFinanzasMesesDT11", "plazoTransferenciaCgeDiasDT11", "transitoriaCuentaCoactivaEnPlazoDT11"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_coa_b3_non_bis_in_idem_absoluto_art259 :
    ∀ (s : Bool),
      sancionCompatibleNonBisInIdemArt259 true = false ∧
      sancionCompatibleNonBisInIdemArt259 false = true ∧
      requiereRemisionPenalArt259 s = s := by
  intro s
  cases s <;> decide

theorem thm_coa_b3_bases_remate_decrecientes_art302 :
    ∀ (avaluo : CentavosUSD),
      aplicarPuntosBase avaluo.valor (baseMinimaSenalamientoBpsArt302 .tercero) ≤
      aplicarPuntosBase avaluo.valor (baseMinimaSenalamientoBpsArt302 .segundo) ∧
      aplicarPuntosBase avaluo.valor (baseMinimaSenalamientoBpsArt302 .segundo) ≤
      aplicarPuntosBase avaluo.valor (baseMinimaSenalamientoBpsArt302 .primero) := by
  intro avaluo
  unfold baseMinimaSenalamientoBpsArt302
  unfold porcentajeBaseTercerSenalamientoBpsArt302 porcentajeBaseSegundoSenalamientoBpsArt302 porcentajeBasePrimerSenalamientoBpsArt302
  unfold aplicarPuntosBase
  exact ⟨Nat.div_le_div_right (Nat.mul_le_mul_left avaluo.valor (by decide)),
         Nat.div_le_div_right (Nat.mul_le_mul_left avaluo.valor (by decide))⟩

theorem thm_coa_b3_consignacion_plazo_mayor_contado_art301 :
    ∀ (m : Nat),
      aplicarPuntosBase m porcentajeConsignacionContadoBpsArt301 ≤
      aplicarPuntosBase m porcentajeConsignacionPlazoBpsArt301 := by
  intro m
  unfold aplicarPuntosBase porcentajeConsignacionContadoBpsArt301 porcentajeConsignacionPlazoBpsArt301
  exact Nat.div_le_div_right (Nat.mul_le_mul_left m (by decide))

theorem thm_coa_b3_dacion_pago_monotona_art321 :
    ∀ (v1 v2 : CentavosUSD),
      v1.valor ≤ v2.valor →
      (valorImputadoDacionPagoCentavosArt321 v1).valor ≤ (valorImputadoDacionPagoCentavosArt321 v2).valor := by
  intro v1 v2 h
  unfold valorImputadoDacionPagoCentavosArt321
  exact aplicarPuntosBase_monotono v1.valor v2.valor porcentajeImputacionDacionPagoBpsArt321 h

theorem thm_coa_b3_nulidad_remate_1_2_no_accion_directa_art310 :
    ∀ (m : Meses),
      accionDirectaNulidadRemateProcedenteArt310 .diaDistintoAlSenalado m = false ∧
      accionDirectaNulidadRemateProcedenteArt310 .faltaPublicidadOrdenada m = false := by
  intro m
  exact ⟨rfl, rfl⟩

theorem thm_coa_b3_funcion_judicial_excluida_art330 :
    ∀ (d o : Bool),
      existeResponsabilidadExtracontractualArt330 true d o = false := by
  intro d o
  rfl

theorem thm_coa_b3_multa_registrador_cero_en_termino_art285 :
    ∀ (d : Dias) (sbu : CentavosUSD),
      d.valor ≤ terminoCertificadoRegistradorDiasArt285.valor →
      multaRetrasoRegistradorCentavosArt285 d sbu = ⟨0⟩ := by
  intro d sbu hd
  unfold multaRetrasoRegistradorCentavosArt285
  simp [hd]

theorem thm_coa_b3_repeticion_prescribe_desde_4_anios_art344 :
    ∀ (p d : Bool) (a : Anios),
      a.valor ≥ plazoPrescripcionRepeticionAniosArt344.valor →
      accionRepeticionProcedenteArt344 p d a = false := by
  intro p d a ha
  unfold accionRepeticionProcedenteArt344
  have hf : decide (a.valor < plazoPrescripcionRepeticionAniosArt344.valor) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hf]

theorem thm_coa_b3_biess_ignora_intereses_mora_dg7 :
    ∀ (s m1 m2 : CentavosUSD),
      baseAnalisisGarantiaBIESSCentavosDG7 s m1 = baseAnalisisGarantiaBIESSCentavosDG7 s m2 := by
  intro s m1 m2
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    dictamenSancionadorValidoArt257 true true true true true true true true = true ∧
    dictamenSancionadorValidoArt257 true true false true true true true true = false ∧
    dictamenSancionadorValidoArt257 false false false false false false false true = true ∧
    modificacionCargosValidaArt258 true true true true true = true ∧
    modificacionCargosValidaArt258 true true true false true = false ∧
    sancionCompatibleNonBisInIdemArt259 false = true ∧
    sancionCompatibleNonBisInIdemArt259 true = false ∧
    requiereRemisionPenalArt259 true = true ∧
    resolucionSancionadoraValidaArt260 true true true true true false true = true ∧
    resolucionSancionadoraValidaArt260 true true true true true true true = false ∧
    potestadCoactivaHabilitadaArt261 true = true ∧
    potestadCoactivaHabilitadaArt261 false = false ∧
    procedeBajaTituloCoactivoArt261 true false = true ∧
    procedeBajaTituloCoactivoArt261 false false = false ∧
    inicioCoactivoPorRecaudadorValidoArt262 true true true = true ∧
    inicioCoactivoPorRecaudadorValidoArt262 false true true = false ∧
    excusaRecaudadorCesionAdmisibleArt262 3 0 true false = true ∧
    excusaRecaudadorCesionAdmisibleArt262 4 0 true false = true ∧
    excusaRecaudadorCesionAdmisibleArt262 5 0 true false = false ∧
    excusaRecaudadorCesionAdmisibleArt262 0 1 false true = true ∧
    excusaRecaudadorCesionAdmisibleArt262 0 2 false true = true ∧
    excusaRecaudadorCesionAdmisibleArt262 0 3 false true = false ∧
    impugnacionCoactivaAdmisibleArt263 true true false = false ∧
    impugnacionCoactivaAdmisibleArt263 true true true = true ∧
    organoEjecutorSupletorioEsTesoreriaArt264 false = true ∧
    organoEjecutorSupletorioEsTesoreriaArt264 true = false ∧
    organoEmisorSupletorioEsFinancieraArt264 false = true ∧
    organoEmisorSupletorioEsFinancieraArt264 true = false ∧
    competenciaLiquidacionInteresesArt265 true true false = true ∧
    competenciaLiquidacionInteresesArt265 true false true = false ∧
    obligacionEjecutableCoactivamenteArt267 true ⟨14⟩ true = false ∧
    obligacionEjecutableCoactivamenteArt267 true ⟨15⟩ true = true ∧
    obligacionEjecutableCoactivamenteArt267 true ⟨16⟩ true = true ∧
    tituloCreditoValidoArt268 true true true true true true true true = true ∧
    tituloCreditoValidoArt268 true true true true true true true false = false ∧
    reclamoTituloCreditoAdmisibleArt269 true true = true ∧
    reclamoTituloCreditoAdmisibleArt269 false true = false ∧
    pagoVoluntarioEnTerminoArt271 ⟨9⟩ = true ∧
    pagoVoluntarioEnTerminoArt271 ⟨10⟩ = true ∧
    pagoVoluntarioEnTerminoArt271 ⟨11⟩ = false ∧
    suspensionCoactivaPermitidaArt272 true true false = true ∧
    suspensionCoactivaPermitidaArt272 true false false = false ∧
    remisionFacilidadesEnTerminoArt273 ⟨2⟩ = true ∧
    remisionFacilidadesEnTerminoArt273 ⟨3⟩ = true ∧
    remisionFacilidadesEnTerminoArt273 ⟨4⟩ = false ∧
    solicitudFacilidadesOportunaArt274 true false = true ∧
    solicitudFacilidadesOportunaArt274 true true = false ∧
    solicitudFacilidadesCompletaArt275 true true true false true = true ∧
    solicitudFacilidadesCompletaArt275 true true true false false = false := by
  decide

example :
    facilidadesPagoAdmisiblesArt276 ⟨99⟩ false true false ⟨5000⟩ ⟨10000⟩ false false false false = true ∧
    facilidadesPagoAdmisiblesArt276 ⟨100⟩ false true false ⟨5000⟩ ⟨10000⟩ false false false false = true ∧
    facilidadesPagoAdmisiblesArt276 ⟨101⟩ false true false ⟨5000⟩ ⟨10000⟩ false false false false = false ∧
    facilidadesPagoAdmisiblesArt276 ⟨100⟩ false true true ⟨4999⟩ ⟨10000⟩ false false false false = true ∧
    facilidadesPagoAdmisiblesArt276 ⟨100⟩ false true true ⟨5000⟩ ⟨10000⟩ false false false false = true ∧
    facilidadesPagoAdmisiblesArt276 ⟨100⟩ false true true ⟨5001⟩ ⟨10000⟩ false false false false = false ∧
    plazosFacilidadPagoValidosArt277 ⟨9⟩ ⟨24⟩ false = true ∧
    plazosFacilidadPagoValidosArt277 ⟨10⟩ ⟨24⟩ false = true ∧
    plazosFacilidadPagoValidosArt277 ⟨11⟩ ⟨24⟩ false = false ∧
    plazosFacilidadPagoValidosArt277 ⟨10⟩ ⟨23⟩ false = true ∧
    plazosFacilidadPagoValidosArt277 ⟨10⟩ ⟨25⟩ false = false ∧
    periodoGraciaProductivoValidoArt277 ⟨11⟩ = false ∧
    periodoGraciaProductivoValidoArt277 ⟨12⟩ = true ∧
    periodoGraciaProductivoValidoArt277 ⟨13⟩ = true ∧
    segundaFacilidadTrasIncumplimientoValidaArt278 ⟨10000⟩ ⟨999⟩ false = false ∧
    segundaFacilidadTrasIncumplimientoValidaArt278 ⟨10000⟩ ⟨1000⟩ false = true ∧
    segundaFacilidadTrasIncumplimientoValidaArt278 ⟨10000⟩ ⟨1001⟩ false = true ∧
    pagoODimisionEnTerminoArt279 ⟨2⟩ = true ∧
    pagoODimisionEnTerminoArt279 ⟨3⟩ = true ∧
    pagoODimisionEnTerminoArt279 ⟨4⟩ = false ∧
    notificacionActuacionPosteriorValidaArt280 true true true = true ∧
    notificacionActuacionPosteriorValidaArt280 true true false = false ∧
    procedeOrdenEmbargoArt282 false false false true = true ∧
    procedeOrdenEmbargoArt282 false false false false = false ∧
    embargoProporcionalValidoArt283 false true = true ∧
    embargoProporcionalValidoArt283 true true = false ∧
    embargoMueblesValidoArt284 true true true true true = true ∧
    embargoMueblesValidoArt284 true true true true false = false ∧
    multaRetrasoRegistradorCentavosArt285 ⟨2⟩ ⟨10000⟩ = ⟨0⟩ ∧
    multaRetrasoRegistradorCentavosArt285 ⟨3⟩ ⟨10000⟩ = ⟨0⟩ ∧
    multaRetrasoRegistradorCentavosArt285 ⟨4⟩ ⟨10000⟩ = ⟨1000⟩ ∧
    embargoParticipacionesEficazArt286 true = true ∧
    embargoParticipacionesEficazArt286 false = false ∧
    deudorCreditoEmbargadoSolidarioArt287 true false ⟨2⟩ false = false ∧
    deudorCreditoEmbargadoSolidarioArt287 true false ⟨3⟩ false = false ∧
    deudorCreditoEmbargadoSolidarioArt287 true false ⟨4⟩ false = true ∧
    pasaARemateComunValoresArt288 false ⟨29⟩ = false ∧
    pasaARemateComunValoresArt288 false ⟨30⟩ = false ∧
    pasaARemateComunValoresArt288 false ⟨31⟩ = true ∧
    impugnacionCuentasEnTerminoArt289 ⟨9⟩ = true ∧
    impugnacionCuentasEnTerminoArt289 ⟨10⟩ = true ∧
    impugnacionCuentasEnTerminoArt289 ⟨11⟩ = false ∧
    auxilioFuerzaPublicaObligatorioArt290 true = true ∧
    auxilioFuerzaPublicaObligatorioArt290 false = false := by
  decide

example :
    allanamientoYAperturaValidosArt291 true ⟨2⟩ false true 2 = true ∧
    allanamientoYAperturaValidosArt291 true ⟨3⟩ false true 2 = true ∧
    allanamientoYAperturaValidosArt291 true ⟨4⟩ false true 2 = false ∧
    allanamientoYAperturaValidosArt291 true ⟨3⟩ false true 1 = false ∧
    allanamientoYAperturaValidosArt291 true ⟨3⟩ false true 3 = true ∧
    coactivaPrevaleceSobreEmbargoJudicialArt292 false = true ∧
    coactivaPrevaleceSobreEmbargoJudicialArt292 true = false ∧
    medidasJudicialesCanceladasPorMinisterioLeyArt293 true = true ∧
    medidasJudicialesCanceladasPorMinisterioLeyArt293 false = false ∧
    embargoPosteriorPuedeCancelarPreferenteArt294 true = false ∧
    embargoPosteriorPuedeCancelarPreferenteArt294 false = true ∧
    procedeVentaDirectaArt295 false true false = true ∧
    procedeVentaDirectaArt295 false false false = false ∧
    avaluoEmbargoValidoArt296 true true true true = true ∧
    avaluoEmbargoValidoArt296 true true true false = false ∧
    informePericialEnPlazoArt297 ⟨4⟩ 1 false = true ∧
    informePericialEnPlazoArt297 ⟨5⟩ 1 false = true ∧
    informePericialEnPlazoArt297 ⟨6⟩ 1 false = false ∧
    informePericialEnPlazoArt297 ⟨5⟩ 0 false = true ∧
    informePericialEnPlazoArt297 ⟨5⟩ 2 false = false ∧
    observacionesAvaluoEnTerminoArt298 ⟨2⟩ = true ∧
    observacionesAvaluoEnTerminoArt298 ⟨3⟩ = true ∧
    observacionesAvaluoEnTerminoArt298 ⟨4⟩ = false ∧
    ventaTituloEnBolsaValidaArt299 true true = true ∧
    ventaTituloEnBolsaValidaArt299 true false = false ∧
    remateEnPlataformaValidoArt300 true true = true ∧
    remateEnPlataformaValidoArt300 false true = false ∧
    posturaRemateEnLineaValidaArt301 ⟨19⟩ ⟨24⟩ ⟨10000⟩ ⟨1000⟩ false false false = false ∧
    posturaRemateEnLineaValidaArt301 ⟨20⟩ ⟨24⟩ ⟨10000⟩ ⟨1000⟩ false false false = true ∧
    posturaRemateEnLineaValidaArt301 ⟨21⟩ ⟨24⟩ ⟨10000⟩ ⟨1000⟩ false false false = true ∧
    posturaRemateEnLineaValidaArt301 ⟨20⟩ ⟨23⟩ ⟨10000⟩ ⟨1000⟩ false false false = true ∧
    posturaRemateEnLineaValidaArt301 ⟨20⟩ ⟨25⟩ ⟨10000⟩ ⟨1000⟩ false false false = false ∧
    posturaRemateEnLineaValidaArt301 ⟨20⟩ ⟨24⟩ ⟨10000⟩ ⟨999⟩ false false false = false ∧
    posturaRemateEnLineaValidaArt301 ⟨20⟩ ⟨24⟩ ⟨10000⟩ ⟨1499⟩ true false false = false ∧
    posturaRemateEnLineaValidaArt301 ⟨20⟩ ⟨24⟩ ⟨10000⟩ ⟨1500⟩ true false false = true ∧
    posturaCumpleBaseSenalamientoArt302 .primero ⟨10000⟩ ⟨9999⟩ = false ∧
    posturaCumpleBaseSenalamientoArt302 .primero ⟨10000⟩ ⟨10000⟩ = true ∧
    posturaCumpleBaseSenalamientoArt302 .segundo ⟨10000⟩ ⟨7499⟩ = false ∧
    posturaCumpleBaseSenalamientoArt302 .segundo ⟨10000⟩ ⟨7500⟩ = true ∧
    posturaCumpleBaseSenalamientoArt302 .tercero ⟨10000⟩ ⟨4999⟩ = false ∧
    posturaCumpleBaseSenalamientoArt302 .tercero ⟨10000⟩ ⟨5000⟩ = true ∧
    formaPagoPosturaValidaArt303 true false ⟨4⟩ true false = true ∧
    formaPagoPosturaValidaArt303 true false ⟨5⟩ true false = true ∧
    formaPagoPosturaValidaArt303 true false ⟨6⟩ true false = false ∧
    personaHabilitadaAdquirirRemateArt304 false false 3 0 true false = false ∧
    personaHabilitadaAdquirirRemateArt304 false false 4 0 true false = false ∧
    personaHabilitadaAdquirirRemateArt304 false false 5 0 true false = true ∧
    personaHabilitadaAdquirirRemateArt304 false false 0 1 false true = false ∧
    personaHabilitadaAdquirirRemateArt304 false false 0 2 false true = false ∧
    personaHabilitadaAdquirirRemateArt304 false false 0 3 false true = true := by
  decide

example :
    valorAdjudicacionPreferenteAcreedorArt305 false ⟨10000⟩ ⟨8000⟩ = ⟨10000⟩ ∧
    valorAdjudicacionPreferenteAcreedorArt305 true ⟨10000⟩ ⟨8000⟩ = ⟨8000⟩ ∧
    calificacionPosturasValidaArt306 true true ⟨47⟩ = true ∧
    calificacionPosturasValidaArt306 true true ⟨48⟩ = true ∧
    calificacionPosturasValidaArt306 true true ⟨49⟩ = false ∧
    adjudicacionPosturasIgualesValidaArt307 true true = true ∧
    adjudicacionPosturasIgualesValidaArt307 true false = false ∧
    consignacionRequeridaAcreedorOTrabajadorArt308 false false ⟨15000⟩ ⟨10000⟩ ⟨12000⟩ = ⟨200⟩ ∧
    consignacionRequeridaAcreedorOTrabajadorArt308 true true ⟨15000⟩ ⟨10000⟩ ⟨12000⟩ = ⟨200⟩ ∧
    consignacionRequeridaAcreedorOTrabajadorArt308 false true ⟨15000⟩ ⟨10000⟩ ⟨12000⟩ = ⟨1200⟩ ∧
    procedeRetasaOVentaDirectaArt309 true false = true ∧
    procedeRetasaOVentaDirectaArt309 false false = false ∧
    accionDirectaNulidadRemateProcedenteArt310 .adjudicatarioProhibido ⟨5⟩ = true ∧
    accionDirectaNulidadRemateProcedenteArt310 .adjudicatarioProhibido ⟨6⟩ = true ∧
    accionDirectaNulidadRemateProcedenteArt310 .adjudicatarioProhibido ⟨7⟩ = false ∧
    adjudicacionRemateValidaArt311 ⟨9⟩ true true true true = true ∧
    adjudicacionRemateValidaArt311 ⟨10⟩ true true true true = true ∧
    adjudicacionRemateValidaArt311 ⟨11⟩ true true true true = false ∧
    consignacionSiguientePostorEnTerminoArt312 ⟨9⟩ = true ∧
    consignacionSiguientePostorEnTerminoArt312 ⟨10⟩ = true ∧
    consignacionSiguientePostorEnTerminoArt312 ⟨11⟩ = false ∧
    quiebraDelRemateCentavosArt313 ⟨10000⟩ ⟨8000⟩ = ⟨2000⟩ ∧
    adjudicacionConTituloInscritoArt314 true true = true ∧
    adjudicacionConTituloInscritoArt314 true false = false ∧
    tradicionMaterialValidaArt315 true true = true ∧
    tradicionMaterialValidaArt315 false true = false ∧
    calificacionDefinitivaEImpugnacionEnTerminoArt316 ⟨2⟩ ⟨3⟩ = true ∧
    calificacionDefinitivaEImpugnacionEnTerminoArt316 ⟨3⟩ ⟨3⟩ = true ∧
    calificacionDefinitivaEImpugnacionEnTerminoArt316 ⟨4⟩ ⟨3⟩ = false ∧
    calificacionDefinitivaEImpugnacionEnTerminoArt316 ⟨3⟩ ⟨2⟩ = true ∧
    calificacionDefinitivaEImpugnacionEnTerminoArt316 ⟨3⟩ ⟨4⟩ = false ∧
    sobranteEntregableADeudorArt317 ⟨12000⟩ ⟨10000⟩ false = ⟨2000⟩ ∧
    sobranteEntregableADeudorArt317 ⟨12000⟩ ⟨10000⟩ true = ⟨0⟩ ∧
    actoRemateApelableArt318 true false = true ∧
    actoRemateApelableArt318 false false = false ∧
    ventaDirectaPreferenteValidaArt319 true ⟨4⟩ ⟨10000⟩ ⟨10000⟩ = true ∧
    ventaDirectaPreferenteValidaArt319 true ⟨5⟩ ⟨10000⟩ ⟨10000⟩ = true ∧
    ventaDirectaPreferenteValidaArt319 true ⟨6⟩ ⟨10000⟩ ⟨10000⟩ = false ∧
    ventaDirectaPreferenteValidaArt319 true ⟨5⟩ ⟨10000⟩ ⟨9999⟩ = false ∧
    ventaDirectaTercerosValidaArt320 true true ⟨10000⟩ ⟨9999⟩ = false ∧
    ventaDirectaTercerosValidaArt320 true true ⟨10000⟩ ⟨10000⟩ = true ∧
    valorImputadoDacionPagoCentavosArt321 ⟨10000⟩ = ⟨7500⟩ ∧
    valorImputadoDacionPagoCentavosArt321 ⟨1000⟩ = ⟨750⟩ := by
  decide

example :
    procedePromoverInsolvenciaArt322 false = true ∧
    procedePromoverInsolvenciaArt322 true = false ∧
    terceriaCoadyuvanteAdmisibleArt323 true true true = true ∧
    terceriaCoadyuvanteAdmisibleArt323 true false true = false ∧
    terceriaExcluyenteAdmisibleArt324 false true ⟨9⟩ = false ∧
    terceriaExcluyenteAdmisibleArt324 false true ⟨10⟩ = true ∧
    terceriaExcluyenteAdmisibleArt324 false true ⟨11⟩ = true ∧
    terceriaExcluyenteAdmisibleArt324 false true ⟨29⟩ = true ∧
    terceriaExcluyenteAdmisibleArt324 false true ⟨30⟩ = true ∧
    terceriaExcluyenteAdmisibleArt324 false true ⟨31⟩ = false ∧
    estadoCoactivaTrasTerceriaExcluyenteArt325 true false = (true, false) ∧
    estadoCoactivaTrasTerceriaExcluyenteArt325 false false = (false, true) ∧
    efectoResolucionTerceriaExcluyenteArt326 true = (true, false) ∧
    efectoResolucionTerceriaExcluyenteArt326 false = (false, true) ∧
    interrumpeCoactivaDemandaExcepcionesArt327 true true true = true ∧
    interrumpeCoactivaDemandaExcepcionesArt327 true true false = false ∧
    excepcionCoactivaAdmisibleArt328 .inexistenciaOExtincionObligacion = true ∧
    excepcionCoactivaAdmisibleArt328 .otraCausalNoTaxativa = false ∧
    demandaExcepcionesEnTerminoArt329 ⟨19⟩ = true ∧
    demandaExcepcionesEnTerminoArt329 ⟨20⟩ = true ∧
    demandaExcepcionesEnTerminoArt329 ⟨21⟩ = false ∧
    existeResponsabilidadExtracontractualArt330 false true false = true ∧
    existeResponsabilidadExtracontractualArt330 true true false = false ∧
    concurrenRequisitosResponsabilidadArt331 true true true = true ∧
    concurrenRequisitosResponsabilidadArt331 true false true = false ∧
    responsabilidadServicioDelegadoArt332 true = (true, true) ∧
    responsabilidadServicioDelegadoArt332 false = (false, true) ∧
    obligadoRepetirContraServidorArt333 true true = true ∧
    obligadoRepetirContraServidorArt333 true false = false ∧
    danoCalificadoImputableArt334 false true true = true ∧
    danoCalificadoImputableArt334 false true false = false ∧
    nexoCausalAcreditadoArt335 true = true ∧
    nexoCausalAcreditadoArt335 false = false ∧
    eximeResponsabilidadArt337 .fuerzaMayor = true ∧
    cargaProbatoriaCumplidaArt338 true true true = true ∧
    cargaProbatoriaCumplidaArt338 true true false = false ∧
    reclamoResponsabilidadEnTerminoArt340 ⟨89⟩ = true ∧
    reclamoResponsabilidadEnTerminoArt340 ⟨90⟩ = true ∧
    reclamoResponsabilidadEnTerminoArt340 ⟨91⟩ = false ∧
    tramiteReclamoResponsabilidadValidoArt341 true false = true ∧
    tramiteReclamoResponsabilidadValidoArt341 false false = false ∧
    reclamoResponsabilidadCompletoArt342 true true true = true ∧
    reclamoResponsabilidadCompletoArt342 true false true = false ∧
    resolucionResponsabilidadCompletaArt343 true true true true = true ∧
    resolucionResponsabilidadCompletaArt343 true true true false = false ∧
    accionRepeticionProcedenteArt344 true true ⟨3⟩ = true ∧
    accionRepeticionProcedenteArt344 true true ⟨4⟩ = false ∧
    accionRepeticionProcedenteArt344 true true ⟨5⟩ = false := by
  decide

example :
    registroOperadoresEconomicosValidoDG1 true false = true ∧
    registroOperadoresEconomicosValidoDG1 true true = false ∧
    identificacionElectronicaValidaDG2 true = true ∧
    identificacionElectronicaValidaDG2 false = false ∧
    normaAplicableTributarioDG3 true = true ∧
    normaAplicablePropiedadIntelectualDG4 true = true ∧
    facilidadesCreditosEducativosPorCOESCDG6 true = true ∧
    baseAnalisisGarantiaBIESSCentavosDG7 ⟨50000⟩ ⟨3000⟩ = ⟨50000⟩ ∧
    regimenTransitorioPlazoDT1 true = true ∧
    efectoTransitorioFaltaActoDT2 ⟨5⟩ true = (false, false) ∧
    efectoTransitorioFaltaActoDT2 ⟨6⟩ true = (true, false) ∧
    efectoTransitorioFaltaActoDT2 ⟨7⟩ false = (false, true) ∧
    sancionadorPrevioCaducadoDT3 ⟨5⟩ = false ∧
    sancionadorPrevioCaducadoDT3 ⟨6⟩ = true ∧
    sancionadorPrevioCaducadoDT3 ⟨7⟩ = true ∧
    multaSemanalReorganizacionCentavosDT4 2 ⟨10000⟩ = ⟨2000⟩ ∧
    estudioReorganizacionEnPlazoDT4 ⟨1⟩ = true ∧
    estudioReorganizacionEnPlazoDT4 ⟨2⟩ = true ∧
    estudioReorganizacionEnPlazoDT4 ⟨3⟩ = false ∧
    estudioReingenieriaEnPlazoDT5 ⟨1⟩ = true ∧
    estudioReingenieriaEnPlazoDT5 ⟨2⟩ = true ∧
    estudioReingenieriaEnPlazoDT5 ⟨3⟩ = false ∧
    archivoPublicoEnPlazoDT6 ⟨5⟩ ⟨6⟩ = true ∧
    archivoPublicoEnPlazoDT6 ⟨6⟩ ⟨6⟩ = true ∧
    archivoPublicoEnPlazoDT6 ⟨7⟩ ⟨6⟩ = false ∧
    archivoPublicoEnPlazoDT6 ⟨6⟩ ⟨5⟩ = true ∧
    archivoPublicoEnPlazoDT6 ⟨6⟩ ⟨7⟩ = false ∧
    serviciosElectronicosEnPlazoDT7 ⟨11⟩ = true ∧
    serviciosElectronicosEnPlazoDT7 ⟨12⟩ = true ∧
    serviciosElectronicosEnPlazoDT7 ⟨13⟩ = false ∧
    normasEspeciesValoradasDerogadasDT8 ⟨2⟩ = false ∧
    normasEspeciesValoradasDerogadasDT8 ⟨3⟩ = true ∧
    normasEspeciesValoradasDerogadasDT8 ⟨4⟩ = true ∧
    aplicativosRematesEnPlazoDT10 ⟨5⟩ = true ∧
    aplicativosRematesEnPlazoDT10 ⟨6⟩ = true ∧
    aplicativosRematesEnPlazoDT10 ⟨7⟩ = false ∧
    transitoriaCuentaCoactivaEnPlazoDT11 ⟨1⟩ ⟨60⟩ = true ∧
    transitoriaCuentaCoactivaEnPlazoDT11 ⟨2⟩ ⟨60⟩ = true ∧
    transitoriaCuentaCoactivaEnPlazoDT11 ⟨3⟩ ⟨60⟩ = false ∧
    transitoriaCuentaCoactivaEnPlazoDT11 ⟨2⟩ ⟨59⟩ = true ∧
    transitoriaCuentaCoactivaEnPlazoDT11 ⟨2⟩ ⟨61⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelA.COA.Bloque03
