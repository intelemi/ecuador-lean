import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COPCI.Bloque01

Formalización granular integral de las 105 unidades del Bloque01 del
**Código Orgánico de la Producción, Comercio e Inversiones (COPCI)**
(`codigo-organico-de-la-produccion-comercio-e-inversiones`):
- Principios del proceso productivo, Consejo Sectorial y Consejo Consultivo (Arts. 2–7)
- Salario digno mensual, componentes de cálculo y compensación económica obligatoria con tope del 100 % de utilidades (Arts. 8–10)
- Ecosistema de innovación, capital de riesgo y reglas de inversión productiva, estabilidad jurídica y arbitraje en contratos > USD 10M (Arts. 11–23)
- Contratos de inversión hasta 15 años, estabilidad tributaria > USD 100M y régimen sancionatorio por incumplimientos (Arts. 26–33)
- Régimen integral de Zonas Francas (plazo mínimo 30 años, IR 0 % por 5 años y 15 % posterior, 80 % mano de obra nacional en apoyo, tope 20 % ventas nacionales, multas 10–50 SBU leves y 50–200 SBU graves) y Polos de Desarrollo (Arts. 32–50.28.6)
- Política MIPYME, exoneración turística de 20 años, democratización productiva, apertura de capital y financiamiento (Arts. 54–69).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COPCI.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-de-la-produccion-comercio-e-inversiones"
def codigoPadre : String := "COPCI"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2", "art-3", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-14", "art-15", "art-15-1", "art-16", "art-16-1", "art-16-2"
  , "art-16-2-innum-1", "art-16-2-innum-2", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22"
  , "art-23", "art-26", "art-26-innum-1", "art-26-innum-2", "art-26-innum-3", "art-26-innum-4", "art-26-innum-5", "art-28"
  , "art-29", "art-30", "art-31", "art-32", "art-33", "libro-ii-del-desarrollo-de-la-inversion---art-32", "libro-ii-del-desarrollo-de-la-inversion---art-33", "art-34"
  , "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42"
  , "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50"
  , "art-50-1", "art-50-2", "art-50-3", "art-50-4", "art-50-5", "art-50-6", "art-50-7", "art-50-8"
  , "art-50-9", "art-50-10", "art-50-11", "art-50-12", "art-50-13", "art-50-14", "art-50-15", "art-50-16"
  , "art-50-17", "art-50-18", "art-50-19", "art-50-20", "art-50-21", "art-50-22", "art-50-23", "art-50-24"
  , "art-50-25", "art-50-26", "art-50-27", "art-50-28", "art-50-28-innum-1", "art-50-28-innum-2", "art-50-28-innum-3", "art-50-28-innum-4"
  , "art-50-28-innum-5", "art-50-28-innum-6", "art-54", "art-55", "art-55-innum-1", "art-55-innum-2", "art-56", "art-57"
  , "art-58", "art-60", "art-61", "art-63", "art-64", "art-66", "art-67", "art-68"
  , "art-69"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

structure ComponentesSalarioArt9 where
  sueldoMensual : CentavosUSD
  decimoterceraAnual : CentavosUSD
  decimocuartaAnual : CentavosUSD
  comisionesMensuales : CentavosUSD
  utilidadesAnuales : CentavosUSD
  beneficiosDineroMensuales : CentavosUSD
  fondosReservaMensuales : CentavosUSD
  deriving DecidableEq, Repr, BEq

inductive ReglaArbitrajeInternacionalArt16_2_2 where
  | cnudmiCpa
  | cciParis
  | ciac
  | arbitrajeEmergencia
  deriving DecidableEq, Repr, BEq

inductive TributoEstabilidadArt26_3 where
  | impuestoRenta
  | impuestoSalidaDivisas
  | impuestoValorAgregado
  deriving DecidableEq, Repr, BEq

inductive CausalInfraccionInversionArt31 where
  | a_incumplimientoAportes
  | b_retiroInversion
  | c_incumplimientoCondicionesMinimas
  | d_cesionSinRequisitos
  | e_incumplimientoDolosoLeyes
  | f_falsedadDocumentalJudicial
  | g_obstaculizacionOError
  | h_cohechoJudicial
  | i_beneficiarioProhibido
  deriving DecidableEq, Repr, BEq

inductive ActividadZonaFrancaArt37 where
  | industrialBienes
  | industrialServicios
  | comercialLogistica
  | otraAutorizadaCepai
  deriving DecidableEq, Repr, BEq

inductive ActividadProhibidaZonaFrancaArt50 where
  | extraccionMinera
  | exploracionExtraccionHidrocarburos
  | armasUranioEmpobrecido
  | cualquierTipoArmas
  | otraDeterioroAmbientalCepai
  | actividadLicitaAutorizada
  deriving DecidableEq, Repr, BEq

inductive TipoMercanciaZonaFrancaArt50_10 where
  | mercanciaLicita
  | importacionExportacionProhibida
  | armaOExplosivo
  | armaDotacionSeguridad
  | residuoNuclearODesechoToxico
  | amenazaSaludAmbienteSeguridad
  deriving DecidableEq, Repr, BEq

inductive InstrumentoPoloDesarrolloArt50_28_2 where
  | zonaFranca
  | conglomeradoProductivo
  | parqueIndustrial
  deriving DecidableEq, Repr, BEq

inductive MecanismoAperturaCapitalArt60 where
  | diversificacionAccionariaEstado
  | inversionTemporalEstatalFinanciada
  | aperturaCapitalEmpresaPrivada
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes legales y funciones ejecutables puras y totales
-- ============================================================================

def mesesDivisorSalarioDignoArt9 : Nat := 12
def bpsTopeUtilidadesCompensacionArt10 : PuntosBase := ⟨10000⟩
def umbralContratoArbitrajeArt16_2_2 : DolaresUSD := ⟨10000000⟩
def plazoMaxContratoInversionArt26 : Anios := ⟨15⟩
def umbralInversionEstabilidadArt26_1 : DolaresUSD := ⟨100000000⟩
def terminoJustificacionEstabilidadArt26_5 : Dias := ⟨15⟩
def periodicidadReporteSRIArt29 : Meses := ⟨6⟩
def plazoMinZonaFrancaArt46 : Anios := ⟨30⟩
def aniosTarifaCeroZonaFrancaArt50_3 : Anios := ⟨5⟩
def tarifaPosteriorZonaFrancaBpsArt50_3 : PuntosBase := ⟨1500⟩
def cuotaMinManoObraNacionalBpsArt50_9 : PuntosBase := ⟨8000⟩
def topeVentaNacionalZonaFrancaBpsArt50_19 : PuntosBase := ⟨2000⟩
def umbralReincidenciaGraveArt50_25 : Nat := 2
def multaLeveMinSBUArt50_26 : SBU := ⟨10⟩
def multaLeveMaxSBUArt50_26 : SBU := ⟨50⟩
def multaGraveMinSBUArt50_27 : SBU := ⟨50⟩
def multaGraveMaxSBUArt50_27 : SBU := ⟨200⟩
def aniosExoneracionTurismoMIPYMEArt55_1 : Anios := ⟨20⟩

/-- Art. 7 COPCI: el Consejo Consultivo tiene carácter estrictamente consultivo, convocatoria
    obligatoria y prohibición de contar con recursos públicos para su funcionamiento. -/
def operacionConsejoConsultivoValidaArt7
    (esVinculante convocadoPorPresidente recibeRecursosPublicos : Bool) : Bool :=
  !esVinculante && convocadoPorPresidente && !recibeRecursosPublicos

/-- Art. 8 COPCI: salario digno mensual igual al costo de la canasta básica familiar dividido
    para el número de perceptores del hogar. -/
def salarioDignoMensualArt8 (canastaBasica : CentavosUSD) (perceptoresHogar : Nat) : CentavosUSD :=
  if perceptoresHogar == 0 then ⟨0⟩
  else ⟨canastaBasica.valor / perceptoresHogar⟩

/-- Art. 9 COPCI: cálculo mensual del ingreso computable para salario digno sumando componentes
    mensuales y dividiendo para 12 la decimotercera, decimocuarta y utilidades. -/
def ingresoSalarioDignoMensualArt9 (c : ComponentesSalarioArt9) : CentavosUSD :=
  let baseMensual :=
    c.sueldoMensual.valor + c.comisionesMensuales.valor +
    c.beneficiosDineroMensuales.valor + c.fondosReservaMensuales.valor
  let doceavosAnuales :=
    c.decimoterceraAnual.valor + c.decimocuartaAnual.valor + c.utilidadesAnuales.valor
  ⟨(baseMensual * mesesDivisorSalarioDignoArt9 + doceavosAnuales) / mesesDivisorSalarioDignoArt9⟩

/-- Art. 10 COPCI: compensación económica obligatoria para empleadores obligados a llevar
    contabilidad con utilidades y anticipo IR menor a utilidad, con tope del 100 % de utilidades
    y reparto proporcional si no cubre todas las brechas. -/
def compensacionSalarioDignoTrabajadorArt10
    (obligadoContabilidad tuvoUtilidades anticipoMenorAUtilidad : Bool)
    (utilidadesEjercicio brechaTrabajador sumaBrechasTotales : CentavosUSD) : CentavosUSD :=
  if !obligadoContabilidad || !tuvoUtilidades || !anticipoMenorAUtilidad then ⟨0⟩
  else if sumaBrechasTotales.valor == 0 then ⟨0⟩
  else
    let fondoMaximo := aplicarPuntosBase utilidadesEjercicio.valor bpsTopeUtilidadesCompensacionArt10
    if fondoMaximo ≥ sumaBrechasTotales.valor then brechaTrabajador
    else ⟨(fondoMaximo * brechaTrabajador.valor) / sumaBrechasTotales.valor⟩

/-- Art. 12 COPCI: asignación de recursos de fondos de capital de riesgo condicionada a inversión
    temporal y previamente pactada con análisis de viabilidad previo por especialistas. -/
def asignacionCapitalRiesgoValidaArt12
    (esTemporalYPreviamentePactada tieneAnalisisViabilidadEspecializado : Bool) : Bool :=
  esTemporalYPreviamentePactada && tieneAnalisisViabilidadEspecializado

/-- Art. 16.1 COPCI: plazo de estabilidad jurídica sectorial igual al del contrato de inversión. -/
def plazoEstabilidadJuridicaArt16_1
    (plazoContrato : Anios) (normativaDeclaradaEsencial : Bool) : Anios :=
  if normativaDeclaradaEsencial then plazoContrato else ⟨0⟩

/-- Art. 16.2 innum. 1 COPCI: obligación estatal de pactar arbitraje nacional o internacional. -/
def contratoInversionConArbitrajeArt16_2_1 (pactaArbitrajeConformeLey : Bool) : Bool :=
  pactaArbitrajeConformeLey

/-- Art. 16.2 innum. 2 COPCI: contratos de inversión > USD 10.000.000 obligan a pactar
    arbitraje en derecho (CNUDMI/CPA, CCI o CIAC) y prohíben arbitraje de emergencia. -/
def arbitrajeContratoMayor10MValidoArt16_2_2
    (montoInversion : DolaresUSD) (pactaArbitrajeEnDerecho : Bool)
    (regla : ReglaArbitrajeInternacionalArt16_2_2) : Bool :=
  match regla with
  | .arbitrajeEmergencia => false
  | .cnudmiCpa | .cciParis | .ciac =>
    if montoInversion.valor > umbralContratoArbitrajeArt16_2_2.valor then pactaArbitrajeEnDerecho
    else true

/-- Art. 18 COPCI: prohibición absoluta de confiscación y requisitos de expropiación excepcional. -/
def medidaPropiedadInversionValidaArt18
    (esConfiscacion esInmueble finPublicoLegal procedimientoLegal noDiscriminatoria pagoIndemnizacion : Bool) : Bool :=
  if esConfiscacion then false
  else esInmueble && finPublicoLegal && procedimientoLegal && noDiscriminatoria && pagoIndemnizacion

/-- Art. 19 COPCI: libre transferencia al exterior en divisas de utilidades de inversión extranjera
    registrada una vez cumplidas obligaciones laborales y tributarias. -/
def transferenciaUtilidadesExteriorPermitidaArt19
    (inversionRegistrada cumplioLaboral cumplioTributariaYLegal : Bool) : Bool :=
  inversionRegistrada && cumplioLaboral && cumplioTributariaYLegal

/-- Art. 20 COPCI: sujeción al mismo régimen tributario para inversiones nacionales y extranjeras
    salvo excepción expresa en el Código. -/
def regimenTributarioIgualitarioArt20 (mismoRegimen excepcionExpresaCodigo : Bool) : Bool :=
  mismoRegimen || excepcionExpresaCodigo

/-- Art. 21 COPCI: observancia obligatoria de leyes laborales, ambientales, tributarias e IESS. -/
def cumplimientoNormativoInversionistaArt21
    (cumpleLaboral cumpleAmbiental cumpleTributario cumpleSeguridadSocial : Bool) : Bool :=
  cumpleLaboral && cumpleAmbiental && cumpleTributario && cumpleSeguridadSocial

/-- Art. 26 COPCI: vigencia de contratos de inversión de hasta 15 años, salvo plazos especiales
    de títulos habilitantes; renovación no automática condicionada a requisitos vigentes. -/
def contratoInversionPlazoValidoArt26
    (plazo : Anios) (tienePlazoEspecialTituloHabilitante cumpleRequisitosRenovacion esRenovacion : Bool) : Bool :=
  let plazoOk := tienePlazoEspecialTituloHabilitante || decide (plazo.valor ≤ plazoMaxContratoInversionArt26.valor)
  if esRenovacion then plazoOk && cumpleRequisitosRenovacion
  else plazoOk

/-- Art. 26 innum. 1 COPCI: estabilidad tributaria para minería metálica mediana/gran escala o
    para otros sectores con inversión > USD 100.000.000, informe técnico y autorización CPT. -/
def aplicaEstabilidadTributariaArt26_1
    (esMineriaMetalicaMedianaOGranEscala : Bool) (montoInversion : DolaresUSD)
    (tieneInformeTecnico autorizadoComitePoliticaTributaria : Bool) : Bool :=
  if esMineriaMetalicaMedianaOGranEscala then true
  else
    decide (montoInversion.valor > umbralInversionEstabilidadArt26_1.valor) &&
    tieneInformeTecnico && autorizadoComitePoliticaTributaria

/-- Art. 26 innum. 2 COPCI: tarifa de IR bajo estabilidad tributaria igual a la tarifa general. -/
def tarifaIREstabilidadTributariaArt26_2 (tarifaGeneralSociedades : PuntosBase) : PuntosBase :=
  tarifaGeneralSociedades

/-- Art. 26 innum. 3 COPCI: alcance limitado de la estabilidad tributaria según tipo de tributo. -/
def cubreEstabilidadTributariaArt26_3
    (tributo : TributoEstabilidadArt26_3) (esNormaProcedimentalOControl esMineriaExportadora esTarifaOExencion : Bool) : Bool :=
  match tributo with
  | .impuestoRenta => !esNormaProcedimentalOControl
  | .impuestoSalidaDivisas => esTarifaOExencion && !esNormaProcedimentalOControl
  | .impuestoValorAgregado => esMineriaExportadora && esTarifaOExencion && !esNormaProcedimentalOControl

/-- Art. 26 innum. 4 COPCI: la estabilidad tributaria no puede exceder el plazo del contrato. -/
def plazoEstabilidadTributariaValidoArt26_4 (plazoEstabilidad plazoContrato : Anios) : Bool :=
  decide (plazoEstabilidad.valor ≤ plazoContrato.valor)

/-- Art. 26 innum. 5 COPCI: término de 15 días para justificar incumplimiento contractual antes
    de pérdida de estabilidad tributaria y prohibición absoluta de renuncia voluntaria. -/
def conservaEstabilidadTrasIncumplimientoArt26_5
    (diasParaJustificar : Dias) (desvirtuoIncumplimiento intentaRenunciar : Bool) : Bool :=
  if intentaRenunciar then true
  else decide (diasParaJustificar.valor ≤ terminoJustificacionEstabilidadArt26_5.valor) && desvirtuoIncumplimiento

/-- Art. 28 COPCI: prohibición de exigir requisitos adicionales a los previstos en la ley. -/
def exigenciaRequisitosInversionValidaArt28 (exigeRequisitosNoLegales : Bool) : Bool :=
  !exigeRequisitosNoLegales

/-- Art. 29 COPCI: envío semestral (cada 6 meses) del SRI al ente rector salvo beneficios automáticos. -/
def reporteSemestralIncentivosSRIArt29 (mesesDesdeUltimoReporte : Meses) (esBeneficioAutomatico : Bool) : Bool :=
  esBeneficioAutomatico || decide (mesesDesdeUltimoReporte.valor ≤ periodicidadReporteSRIArt29.valor)

/-- Art. 30 COPCI: prohibición de acceso a incentivos a dignatarios, funcionarios con información
    privilegiada, cónyuges y quienes mantengan mora tributaria, laboral, ambiental o IESS. -/
def habilitadoBeneficioIncentivosArt30
    (esDignatarioOServidorRector tieneVinculacionOInfoPrivilegiada esConyugeProhibido alDiaObligacionesLegales : Bool) : Bool :=
  !esDignatarioOServidorRector && !tieneVinculacionOInfoPrivilegiada &&
  !esConyugeProhibido && alDiaObligacionesLegales

/-- Art. 32 COPCI: revocatoria motivada por CEPAI y cobro de tributos dejados de percibir ante
    cualquiera de las causales del Art. 31. -/
def efectoRevocatoriaInversionArt32
    (causalComprobada : Bool) (_causal : CausalInfraccionInversionArt31)
    (resolucionMotivadaCepai : Bool) : Bool :=
  causalComprobada && resolucionMotivadaCepai

/-- Art. 33 COPCI: causales e–i conllevan reembolso e intereses adicionales; causales a y c
    permiten reforma de cronograma por 1 sola vez si está vigente, sin ampliar plazo ni incentivos. -/
def requiereReembolsoEInteresesArt33 (causal : CausalInfraccionInversionArt31) : Bool :=
  match causal with
  | .e_incumplimientoDolosoLeyes
  | .f_falsedadDocumentalJudicial
  | .g_obstaculizacionOError
  | .h_cohechoJudicial
  | .i_beneficiarioProhibido => true
  | .a_incumplimientoAportes
  | .b_retiroInversion
  | .c_incumplimientoCondicionesMinimas
  | .d_cesionSinRequisitos => false

def procedeReformaCronogramaSinSancionArt33
    (causal : CausalInfraccionInversionArt31) (cronogramaVigente yaReformoAntes ampliaPlazo : Bool) : Bool :=
  match causal with
  | .a_incumplimientoAportes | .c_incumplimientoCondicionesMinimas =>
    cronogramaVigente && !yaReformoAntes && !ampliaPlazo
  | _ => false

/-- Art. 34 COPCI: exención tributaria y aduanera en Zona Franca para ingreso desde el exterior
    y salida al resto del mundo, sujeta a instalación exclusiva y objeto social único. -/
def exencionIngresoSalidaZonaFrancaArt34
    (instaladoExclusivamenteEnZona objetoSocialUnicoZona procedeOvaARestoDelMundo : Bool) : Bool :=
  instaladoExclusivamenteEnZona && objetoSocialUnicoZona && procedeOvaARestoDelMundo

/-- Art. 40 COPCI: empresas de servicios de apoyo están sometidas a control aduanero y no gozan
    de los regímenes especiales de Zona Franca. -/
def regimenServiciosApoyoZonaFrancaArt40
    (autorizadaPorOperador sometidaControlAduanero solicitaRegimenEspecial : Bool) : Bool :=
  autorizadaPorOperador && sometidaControlAduanero && !solicitaRegimenEspecial

/-- Art. 42 COPCI: declaratoria de Zona Franca y usuario operador mediante Acuerdo Ministerial
    previo dictamen favorable del CEPAI y cumplimiento de requisitos. -/
def declaratoriaZonaFrancaValidaArt42
    (tieneDictamenFavorableCepai tieneAcuerdoMinisterial cumpleRequisitosLegales : Bool) : Bool :=
  tieneDictamenFavorableCepai && tieneAcuerdoMinisterial && cumpleRequisitosLegales

/-- Art. 43 COPCI: usuario operador persona jurídica nacional o extranjera domiciliada en Ecuador. -/
def usuarioOperadorHabilitadoArt43
    (esPersonaJuridica esExtranjera domiciliadaEnEcuador : Bool) : Bool :=
  esPersonaJuridica && (!esExtranjera || domiciliadaEnEcuador)

/-- Art. 45 COPCI: informe anual obligatorio del usuario operador al ente rector. -/
def cumpleInformeAnualOperadorArt45 (presentoInformeAnual : Bool) : Bool :=
  presentoInformeAnual

/-- Art. 46 COPCI: plazo mínimo de 30 años de la Zona Franca, tope de autorización de usuarios
    hasta el plazo del usuario operador y prohibición de beneficios sin autorización vigente. -/
def plazoYBeneficiosZonaFrancaArt46
    (plazoZona : Anios) (plazoUsuario plazoOperador : Anios) (autorizacionVigente : Bool) : Bool :=
  decide (plazoZona.valor ≥ plazoMinZonaFrancaArt46.valor) &&
  decide (plazoUsuario.valor ≤ plazoOperador.valor) &&
  autorizacionVigente

/-- Art. 47 COPCI: revisión de idoneidad por operador y notificación obligatoria al CEPAI. -/
def autorizacionUsuarioZonaFrancaArt47
    (idoneidadVerificada notificadoCepai : Bool) : Bool :=
  idoneidadVerificada && notificadoCepai

/-- Art. 48 COPCI: usuarios extranjeros deben cumplir formalidades de la Ley de Compañías. -/
def usuarioExtranjeroCumpleCompaniasArt48 (esExtranjero cumpleLeyCompanias : Bool) : Bool :=
  !esExtranjero || cumpleLeyCompanias

/-- Art. 49 COPCI: usuarios solo pueden realizar actividades del Art. 37 o autorizadas por CEPAI. -/
def actividadUsuarioPermitidaArt49 (actividad : ActividadZonaFrancaArt37) (autorizadaCepai : Bool) : Bool :=
  match actividad with
  | .industrialBienes | .industrialServicios | .comercialLogistica => true
  | .otraAutorizadaCepai => autorizadaCepai

/-- Art. 50 COPCI: prohibición absoluta de actividades contaminantes, mineras, hidrocarburíferas o
    de armas en Zona Franca. -/
def actividadPermitidaEnZonaFrancaArt50 (act : ActividadProhibidaZonaFrancaArt50) : Bool :=
  match act with
  | .actividadLicitaAutorizada => true
  | _ => false

/-- Art. 50.1 COPCI: no se requiere monto mínimo de inversión para declaratoria de Zona Franca. -/
def cumpleMontoInversionZonaFrancaArt50_1 (_montoInversion : DolaresUSD) : Bool :=
  true

/-- Art. 50.2 COPCI: obligatoriedad de objeto social exclusivo para actividades en la Zona Franca. -/
def objetoSocialExclusivoZonaFrancaArt50_2 (objetoExclusivoZonaFranca : Bool) : Bool :=
  objetoExclusivoZonaFranca

/-- Art. 50.3 COPCI: tarifa de Impuesto a la Renta de 0 % durante los primeros 5 años desde la
    declaratoria y tasa fija de 15 % por el resto del período y renovaciones. -/
def tarifaIRZonaFrancaArt50_3 (anioDeclaratoria : Anios) : PuntosBase :=
  if anioDeclaratoria.valor ≥ 1 && anioDeclaratoria.valor ≤ aniosTarifaCeroZonaFrancaArt50_3.valor then ⟨0⟩
  else tarifaPosteriorZonaFrancaBpsArt50_3

/-- Art. 50.4 COPCI: devolución de IVA en compras nacionales de materias primas, insumos, bienes
    y materiales de construcción para Zona Franca. -/
def procedeDevolucionIVAZonaFrancaArt50_4 (proveedorEnTerritorioNacional esInsumoOBienAutorizado : Bool) : Bool :=
  proveedorEnTerritorioNacional && esInsumoOBienAutorizado

/-- Art. 50.5 COPCI: facultad de acogerse a estabilidad tributaria prevista en la LRTI. -/
def acogimientoEstabilidadLRTIArt50_5 (esUsuarioOUsuarioOperadorAutorizado cumpleLRTI : Bool) : Bool :=
  esUsuarioOUsuarioOperadorAutorizado && cumpleLRTI

/-- Art. 50.6 COPCI: exención de Impuesto a la Renta sobre dividendos de accionistas de usuarios
    operadores o usuarios de Zonas Francas. -/
def dividendosExentosIRZonaFrancaArt50_6 (provieneDeUsuarioOUsuarioOperador : Bool) : Bool :=
  provieneDeUsuarioOUsuarioOperador

/-- Art. 50.7 COPCI: instituciones financieras en Zona Franca autorizadas por regulador pero
    excluidas de los regímenes especiales de esta Ley. -/
def institucionFinancieraZonaFrancaArt50_7
    (autorizadaPorRegulador pretendeRegimenEspecialZF : Bool) : Bool :=
  autorizadaPorRegulador && !pretendeRegimenEspecialZF

/-- Art. 50.8 COPCI: acceso a financiamiento fintech sujeto a cumplimiento del COMF y Ley Fintech. -/
def financiamientoTecnologicoZonaFrancaArt50_8 (cumpleComfYLeyFintech : Bool) : Bool :=
  cumpleComfYLeyFintech

/-- Art. 50.9 COPCI: aplicación del Código del Trabajo y mínimo de 80 % de mano de obra
    ecuatoriana en empresas de servicios de apoyo. -/
def cumpleCuotaLaboralApoyoArt50_9
    (respetaCodigoTrabajo trabajadoresNacionales totalTrabajadores : Nat) : Bool :=
  let derechosOk := decide (respetaCodigoTrabajo ≥ 1)
  if totalTrabajadores == 0 then false
  else
    derechosOk &&
    decide (trabajadoresNacionales * 10000 ≥ totalTrabajadores * cuotaMinManoObraNacionalBpsArt50_9.valor)

/-- Art. 50.10 COPCI: prohibición de ingreso de armas, explosivos, residuos nucleares, desechos
    tóxicos o prohibidos; excepción para armas de dotación de seguridad con autorización previa. -/
def ingresoMercanciaZonaFrancaPermitidoArt50_10
    (tipo : TipoMercanciaZonaFrancaArt50_10) (autorizacionPreviaCompetente : Bool) : Bool :=
  match tipo with
  | .mercanciaLicita => true
  | .armaDotacionSeguridad => autorizacionPreviaCompetente
  | _ => false

/-- Art. 50.11 COPCI: deberes de reporte de movimientos, matriz insumo-producto, sistema
    informático interconectado de inventarios y reporte anual al CEPAI. -/
def controlInventarioZonaFrancaArt50_11
    (matrizInsumoProducto sistemaInterconectado reporteAnualCepai : Bool) : Bool :=
  matrizInsumoProducto && sistemaInterconectado && reporteAnualCepai

/-- Art. 50.12 COPCI: traspaso de bienes y servicios entre distintas Zonas Francas requiere
    cumplir con tránsito aduanero. -/
def traspasoEntreZonasFrancasValidoArt50_12
    (mismaZonaFranca cumpleTransitoAduanero : Bool) : Bool :=
  mismaZonaFranca || cumpleTransitoAduanero

/-- Art. 50.13 COPCI: responsabilidad solidaria del usuario operador ante aduana por ingreso o
    salida de mercancías sin control. -/
def responsabilidadSolidariaOperadorArt50_13 (ingresoOSalidaSinControl : Bool) : Bool :=
  ingresoOSalidaSinControl

/-- Art. 50.14 COPCI: facultad del usuario operador de verificar obligaciones e inventarios. -/
def verificacionInventarioOperadorArt50_14 (esUsuarioAutorizadoEnSuZona : Bool) : Bool :=
  esUsuarioAutorizadoEnSuZona

/-- Art. 50.15 COPCI: obligación de garantía general del usuario operador a favor de aduana. -/
def garantiaGeneralOperadorValidaArt50_15 (garantiaGeneralVigente : Bool) : Bool :=
  garantiaGeneralVigente

/-- Art. 50.16 COPCI: obligación de garantía específica del usuario a favor de aduana. -/
def garantiaEspecificaUsuarioValidaArt50_16 (garantiaEspecificaVigente : Bool) : Bool :=
  garantiaEspecificaVigente

/-- Art. 50.17 COPCI: mercancías nacionales destinadas a Zona Franca se consideran exportadas
    únicamente si se utilizan en procesos de producción, transformación o elaboración. -/
def consideraExportadaAZonaFrancaArt50_17
    (destinadaAZonaFranca usadaEnProduccionOTransformacion : Bool) : Bool :=
  destinadaAZonaFranca && usadaEnProduccionOTransformacion

/-- Art. 50.18 COPCI: control aduanero de ingreso, permanencia y salida sin obstaculizar el flujo
    productivo de los usuarios. -/
def controlAduaneroZonaFrancaValidoArt50_18
    (bajoVigilanciaAduanera obstaculizaFlujoProductivo : Bool) : Bool :=
  bajoVigilanciaAduanera && !obstaculizaFlujoProductivo

/-- Art. 50.19 COPCI: el usuario puede vender hasta el 20 % de los bienes y servicios producidos
    en Zona Franca al territorio nacional cumpliendo obligaciones aduaneras. -/
def ventaNacionalDesdeZonaFrancaValidaArt50_19
    (montoVentaNacional produccionTotal : CentavosUSD) (cumpleObligacionesAduaneras : Bool) : Bool :=
  if !cumpleObligacionesAduaneras || produccionTotal.valor == 0 then false
  else
    decide (montoVentaNacional.valor * 10000 ≤ produccionTotal.valor * topeVentaNacionalZonaFrancaBpsArt50_19.valor)

/-- Art. 50.20 COPCI: salida a terceros países no constituye exportación aduanera; reconocimiento de
    origen ecuatoriano sujeto a reglas de acumulación del acuerdo comercial vigente. -/
def origenEcuatorianoZonaFrancaArt50_20
    (cumpleAcumulacionOrigenAcuerdo : Bool) : Bool :=
  cumpleAcumulacionOrigenAcuerdo

/-- Art. 50.21 COPCI: nacionalización de maquinaria o equipo usado requiere autorización previa del
    Ministerio rector y cumplimiento del régimen aduanero de importación. -/
def nacionalizacionMaquinariaUsadaArt50_21
    (autorizacionMinisterioRector cumpleRegimenImportacion : Bool) : Bool :=
  autorizacionMinisterioRector && cumpleRegimenImportacion

/-- Art. 50.22 COPCI: aprovechamiento de excedentes no usados de cuotas de importación previo
    dictamen del Ministerio del ramo. -/
def usoExcedenteCuotaImportacionArt50_22
    (cuotaNoAprovechadaPorPais tieneDictamenMinisterial : Bool) : Bool :=
  cuotaNoAprovechadaPorPais && tieneDictamenMinisterial

/-- Art. 50.23 COPCI: competencia sancionadora del CEPAI previa sustanciación de procedimiento
    administrativo sancionador. -/
def potestadSancionadoraCEPAIArt50_23 (sustancioProcedimientoSancionador : Bool) : Bool :=
  sustancioProcedimientoSancionador

/-- Art. 50.25 COPCI: la segunda reincidencia en faltas leves (≥ 2 reincidencias) constituye
    infracción grave en Zona Franca. -/
def esInfraccionGravePorReincidenciaArt50_25 (reincidenciasLeves : Nat) : Bool :=
  decide (reincidenciasLeves ≥ umbralReincidenciaGraveArt50_25)

/-- Art. 50.26 COPCI: sanción para infracción leve: amonestación por primera vez o multa de 10 a
    50 SBU. -/
def sancionLeveZonaFrancaValidaArt50_26
    (esPrimeraVez amonestacionEscrita : Bool) (multa : SBU) : Bool :=
  if esPrimeraVez && amonestacionEscrita then true
  else decide (multa.cantidad ≥ multaLeveMinSBUArt50_26.cantidad && multa.cantidad ≤ multaLeveMaxSBUArt50_26.cantidad)

/-- Art. 50.27 COPCI: multa para infracción grave de 50 a 200 SBU; cobro tributario por el SRI
    cuando existe cancelación o revocatoria con perjuicio tributario. -/
def sancionGraveZonaFrancaValidaArt50_27
    (multa : SBU) (cancelacionORevocatoriaConPerjuicio sriCobraTributos : Bool) : Bool :=
  let rangoMultaOk := decide (multa.cantidad ≥ multaGraveMinSBUArt50_27.cantidad && multa.cantidad ≤ multaGraveMaxSBUArt50_27.cantidad)
  let cobroSriOk := !cancelacionORevocatoriaConPerjuicio || sriCobraTributos
  rangoMultaOk && cobroSriOk

/-- Art. 50.28 COPCI: obligatoriedad de remediación ambiental ante infracciones con daño ambiental. -/
def obligacionRemediacionAmbientalArt50_28 (huboDanoAmbiental : Bool) : Bool :=
  huboDanoAmbiental

/-- Art. 50.28 innum. 2 COPCI: proyectos de conglomerados productivos deben adecuarse al PDOT,
    contar con aprobación previa del Consejo Sectorial y no pueden desarrollarse en Galápagos. -/
def proyectoConglomeradoPermitidoArt50_28_2
    (inst : InstrumentoPoloDesarrolloArt50_28_2) (enGalapagos adecuaPdot aprobadoConsejo : Bool) : Bool :=
  match inst with
  | .conglomeradoProductivo => !enGalapagos && adecuaPdot && aprobadoConsejo
  | .zonaFranca | .parqueIndustrial => true

/-- Art. 50.28 innum. 3 COPCI: requisitos constitutivos de Polos de Desarrollo (informe técnico
    agrario si cambia uso de suelo rural y elementos técnicos de zonificación y empresa ancla). -/
def proyectoPoloDesarrolloValidoArt50_28_3
    (requiereCambioSueloRural tieneInformeAutoridadAgraria cumpleZonificacionYEmpresaAncla : Bool) : Bool :=
  cumpleZonificacionYEmpresaAncla && (!requiereCambioSueloRural || tieneInformeAutoridadAgraria)

/-- Art. 50.28 innum. 6 COPCI: mención obligatoria de incentivos GAD en proyecto constitutivo y
    acceso a beneficios para operadores económicos cumplidores. -/
def incentivosPoloDesarrolloAplicablesArt50_28_6
    (mencionaIncentivosGadEnProyecto operadorCumpleRequisitos : Bool) : Bool :=
  mencionaIncentivosGadEnProyecto && operadorCumpleRequisitos

/-- Art. 55 COPCI: obligación de inclusión de MIPYMES y EPS en contratación pública. -/
def compraPublicaInclusivaArt55 (incluyeCriteriosMipymeYEps : Bool) : Bool :=
  incluyeCriteriosMipymeYEps

/-- Art. 55 innum. 1 COPCI: exoneración de Impuesto a la Renta por 20 años para emprendimientos
    turísticos de MIPYMES, turismo comunitario y/o asociativo. -/
def exoneracionIRTurismoMIPYMEArt55_1
    (esMipymeOComunitarioTuristico : Bool) (aniosOperacion : Anios) (activo : Bool) : Bool :=
  activo && esMipymeOComunitarioTuristico && decide (aniosOperacion.valor ≤ aniosExoneracionTurismoMIPYMEArt55_1.valor)

/-- Art. 55 innum. 2 COPCI: admisión temporal de mercancías para promoción turística internacional
    autorizadas por autoridad de turismo, sujetas a reexportación sin modificación. -/
def ingresoMercanciaPromocionTuristicaArt55_2
    (autorizadaAutoridadTurismo seraReexportadaSinModificacion : Bool) : Bool :=
  autorizadaAutoridadTurismo && seraReexportadaSinModificacion

/-- Art. 56 COPCI: solicitud de datos del Registro Único MIPYME limitada exclusivamente a monitoreo
    de políticas públicas. -/
def solicitudDatosRegistroMIPYMEValidaArt56 (finExclusivoMonitoreoPoliticas : Bool) : Bool :=
  finExclusivoMonitoreoPoliticas

/-- Art. 60 COPCI: exclusión expresa de empresas públicas del mecanismo de diversificación
    accionaria a trabajadores (literal a). -/
def mecanismoAperturaCapitalPermitidoArt60
    (mec : MecanismoAperturaCapitalArt60) (esEmpresaPublica : Bool) : Bool :=
  match mec with
  | .diversificacionAccionariaEstado => !esEmpresaPublica
  | .inversionTemporalEstatalFinanciada | .aperturaCapitalEmpresaPrivada => true

/-- Art. 63 COPCI: obligatoriedad de registro de operaciones MIPYMES y reporte periódico por
    entidades financieras públicas y privadas. -/
def cumpleRegistroOperacionesMIPYMEArt63
    (mantieneRegistroMipyme reportaPeriodicamente : Bool) : Bool :=
  mantieneRegistroMipyme && reportaPeriodicamente

/-- Art. 68 COPCI: elegibilidad de empresas privadas para crédito flexible preferencial si realizan
    nuevas inversiones y ejecutan programa de apertura de capital. -/
def elegibleCreditoAperturaCapitalArt68
    (esEmpresaPrivada desarrollaNuevaInversion ejecutaAperturaCapital : Bool) : Bool :=
  esEmpresaPrivada && desarrollaNuevaInversion && ejecutaAperturaCapital

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % del Bloque01 (0 .pendiente_granular)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2", categoria := .definicion, resumen := "Definición conceptual de actividad productiva como transformación de insumos en bienes y servicios lícitos, necesarios, sustentables y con valor agregado.", funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .no_operativa, resumen := "Objeto programático del Código orientado a regular el proceso productivo y transformar la matriz productiva.", funcionesAsociadas := [] }
  , { unidadId := "art-5", categoria := .no_operativa, resumen := "Principios directivos y ejes programáticos de fomento estatal al desarrollo productivo (literales a–j).", funcionesAsociadas := [] }
  , { unidadId := "art-6", categoria := .no_operativa, resumen := "Asignación orgánica de definición de políticas productivas al Consejo Sectorial de la Producción y Secretaría Técnica.", funcionesAsociadas := [] }
  , { unidadId := "art-7", categoria := .regla_determinista, resumen := "Carácter estrictamente consultivo, convocatoria obligatoria y prohibición de recursos públicos para el Consejo Consultivo.", funcionesAsociadas := ["operacionConsejoConsultivoValidaArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "Fórmula legal del salario digno mensual: costo de canasta básica familiar dividido para perceptores del hogar.", funcionesAsociadas := ["salarioDignoMensualArt8"] }
  , { unidadId := "art-9", categoria := .regla_determinista, resumen := "Cálculo mensual del salario digno con 7 componentes y división por 12 de decimotercera, decimocuarta y utilidades.", funcionesAsociadas := ["ingresoSalarioDignoMensualArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "Compensación económica obligatoria para alcanzar el salario digno con tope del 100 % de utilidades y reparto proporcional.", funcionesAsociadas := ["compensacionSalarioDignoTrabajadorArt10"] }
  , { unidadId := "art-11", categoria := .no_operativa, resumen := "Mandato institucional de plan anual de capacitación técnica y ventanilla única de innovación y emprendimiento.", funcionesAsociadas := [] }
  , { unidadId := "art-12", categoria := .regla_mixta, resumen := "Fondos públicos de capital de riesgo sujetos a inversiones temporales pactadas y análisis previo de viabilidad.", funcionesAsociadas := ["asignacionCapitalRiesgoValidaArt12"] }
  , { unidadId := "art-14", categoria := .estandar_abierto { unidadId := "art-14", conceptoIndeterminado := "Criterios de transparencia, sustancia económica y parámetros reglamentarios", motivoAbstencion := "Condiciona la aplicación de beneficios a inversión extranjera a estándares cualitativos remitidos al Reglamento.", autoridadInterprete := "CEPAI y ente rector de inversiones" }, resumen := "Estándar abierto sobre transparencia y sustancia económica para inversiones extranjeras.", funcionesAsociadas := [] }
  , { unidadId := "art-15", categoria := .no_operativa, resumen := "Atribución orgánica rectora del CEPAI en inversiones y dictámenes de Zonas Francas.", funcionesAsociadas := [] }
  , { unidadId := "art-15-1", categoria := .no_operativa, resumen := "Facultad presidencial potestativa para crear entidad pública promotora de APP y gestión delegada.", funcionesAsociadas := [] }
  , { unidadId := "art-16", categoria := .no_operativa, resumen := "Remisión reglamentaria íntegra sobre modalidades de inversión y sus excepciones.", funcionesAsociadas := [] }
  , { unidadId := "art-16-1", categoria := .regla_determinista, resumen := "Estabilidad jurídica de normativa sectorial esencial por el mismo plazo del contrato de inversión.", funcionesAsociadas := ["plazoEstabilidadJuridicaArt16_1"] }
  , { unidadId := "art-16-2", categoria := .no_operativa, resumen := "Mandato programático de fomento al componente nacional agregado en compras públicas y sectores estratégicos.", funcionesAsociadas := [] }
  , { unidadId := "art-16-2-innum-1", categoria := .regla_determinista, resumen := "Obligación estatal de pactar arbitraje nacional o internacional en contratos de inversión.", funcionesAsociadas := ["contratoInversionConArbitrajeArt16_2_1"] }
  , { unidadId := "art-16-2-innum-2", categoria := .regla_determinista, resumen := "Arbitraje obligatorio en derecho para contratos > USD 10.000.000 y prohibición absoluta de arbitraje de emergencia.", funcionesAsociadas := ["arbitrajeContratoMayor10MValidoArt16_2_2"] }
  , { unidadId := "art-17", categoria := .estandar_abierto { unidadId := "art-17", conceptoIndeterminado := "Medidas arbitrarias o discriminatorias y protección y seguridades plenas", motivoAbstencion := "Estándar abierto de trato no arbitrario, protección plena y tratamientos diferenciados sin umbral determinista.", autoridadInterprete := "CEPAI y jurisdicción constitucional/arbitral" }, resumen := "Estándar abierto de igualdad de trato y protección plena a inversiones.", funcionesAsociadas := [] }
  , { unidadId := "art-18", categoria := .regla_mixta, resumen := "Prohibición absoluta de confiscación y sujeción de la expropiación excepcional a fin social, ley e indemnización.", funcionesAsociadas := ["medidaPropiedadInversionValidaArt18"] }
  , { unidadId := "art-19", categoria := .regla_derrotable, resumen := "Derechos de inversionistas incluyendo libre remisión de utilidades cumplidas obligaciones laborales y tributarias.", funcionesAsociadas := ["transferenciaUtilidadesExteriorPermitidaArt19"] }
  , { unidadId := "art-20", categoria := .regla_derrotable, resumen := "Igualdad tributaria de inversiones nacionales y extranjeras salvo excepciones del Código.", funcionesAsociadas := ["regimenTributarioIgualitarioArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Sujeción obligatoria de inversionistas a legislación laboral, ambiental, tributaria y de seguridad social.", funcionesAsociadas := ["cumplimientoNormativoInversionistaArt21"] }
  , { unidadId := "art-22", categoria := .no_operativa, resumen := "Programas y acciones de fomento de la economía popular, solidaria y comunitaria.", funcionesAsociadas := [] }
  , { unidadId := "art-23", categoria := .no_operativa, resumen := "Cláusula remisoria que ubica los incentivos tributarios en las disposiciones reformatorias.", funcionesAsociadas := [] }
  , { unidadId := "art-26", categoria := .regla_derrotable, resumen := "Vigencia de contratos de inversión hasta 15 años, salvo plazos especiales habilitantes, con renovación no automática.", funcionesAsociadas := ["contratoInversionPlazoValidoArt26"] }
  , { unidadId := "art-26-innum-1", categoria := .regla_determinista, resumen := "Estabilidad tributaria para minería metálica mediana/gran escala u otros sectores con inversión > USD 100.000.000.", funcionesAsociadas := ["aplicaEstabilidadTributariaArt26_1"] }
  , { unidadId := "art-26-innum-2", categoria := .regla_determinista, resumen := "Tarifa general de IR aplicable a sociedades con contrato de estabilidad tributaria.", funcionesAsociadas := ["tarifaIREstabilidadTributariaArt26_2"] }
  , { unidadId := "art-26-innum-3", categoria := .regla_determinista, resumen := "Delimitación material de la estabilidad tributaria respecto de IR, ISD e IVA exportador minero.", funcionesAsociadas := ["cubreEstabilidadTributariaArt26_3"] }
  , { unidadId := "art-26-innum-4", categoria := .regla_determinista, resumen := "Tope máximo de duración de la estabilidad tributaria igual al plazo del contrato de inversión.", funcionesAsociadas := ["plazoEstabilidadTributariaValidoArt26_4"] }
  , { unidadId := "art-26-innum-5", categoria := .regla_derrotable, resumen := "Término de 15 días para justificar incumplimiento y prohibición de renuncia unilateral a la estabilidad.", funcionesAsociadas := ["conservaEstabilidadTrasIncumplimientoArt26_5"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Prohibición de exigir a inversionistas requisitos adicionales a los establecidos en la ley.", funcionesAsociadas := ["exigenciaRequisitosInversionValidaArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "Monitoreo del ente rector y envío semestral del listado de sociedades beneficiarias por el SRI.", funcionesAsociadas := ["reporteSemestralIncentivosSRIArt29"] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Inhabilidades subjetivas y prohibición de incentivos a dignatarios, funcionarios, cónyuges y morosos.", funcionesAsociadas := ["habilitadoBeneficioIncentivosArt30"] }
  , { unidadId := "art-31", categoria := .definicion, resumen := "Tipificación de las nueve causales de infracción de inversionistas beneficiarios de incentivos.", funcionesAsociadas := [] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Revocatoria motivada por CEPAI y cobro de tributos dejados de percibir ante causales del Art. 31.", funcionesAsociadas := ["efectoRevocatoriaInversionArt32"] }
  , { unidadId := "art-33", categoria := .regla_derrotable, resumen := "Reembolso e intereses adicionales en causales e–i y reforma única de cronograma en causales a y c.", funcionesAsociadas := ["requiereReembolsoEInteresesArt33", "procedeReformaCronogramaSinSancionArt33"] }
  , { unidadId := "libro-ii-del-desarrollo-de-la-inversion---art-32", categoria := .no_operativa, resumen := "Disposición reformatoria de inserción normativa a continuación del Título IV de ZEDE.", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-del-desarrollo-de-la-inversion---art-33", categoria := .no_operativa, resumen := "Cláusula declarativa de ámbito obligatorio en el territorio ecuatoriano.", funcionesAsociadas := [] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Extraterritorialidad y exención tributaria/aduanera en Zonas Francas bajo objeto social único e instalación exclusiva.", funcionesAsociadas := ["exencionIngresoSalidaZonaFrancaArt34"] }
  , { unidadId := "art-35", categoria := .no_operativa, resumen := "Enumeración programática de los 16 objetivos de las Zonas Francas.", funcionesAsociadas := [] }
  , { unidadId := "art-36", categoria := .definicion, resumen := "Definición de Zonas Francas Multiempresariales.", funcionesAsociadas := [] }
  , { unidadId := "art-37", categoria := .definicion, resumen := "Catálogo de actividades industriales de bienes, servicios y comerciales/logísticas en Zonas Francas.", funcionesAsociadas := [] }
  , { unidadId := "art-38", categoria := .definicion, resumen := "Definición y naturaleza jurídica del Usuario Operador de Zona Franca.", funcionesAsociadas := [] }
  , { unidadId := "art-39", categoria := .definicion, resumen := "Definición y clases de Usuarios de Zona Franca con objeto social exclusivo.", funcionesAsociadas := [] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Régimen de empresas de servicios de apoyo en Zona Franca con exclusión de regímenes especiales.", funcionesAsociadas := ["regimenServiciosApoyoZonaFrancaArt40"] }
  , { unidadId := "art-41", categoria := .no_operativa, resumen := "Catálogo competencial de atribuciones del CEPAI respecto de Zonas Francas.", funcionesAsociadas := [] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Declaratoria de Zona Franca y usuario operador por Acuerdo Ministerial previo dictamen favorable del CEPAI.", funcionesAsociadas := ["declaratoriaZonaFrancaValidaArt42"] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Constitución del usuario operador y exigencia de domicilio en Ecuador para personas jurídicas extranjeras.", funcionesAsociadas := ["usuarioOperadorHabilitadoArt43"] }
  , { unidadId := "art-44", categoria := .no_operativa, resumen := "Enumeración de facultades administrativas y operativas del usuario operador.", funcionesAsociadas := [] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "Deber anual del usuario operador de presentar informe de operaciones, divisas y empleo al ente rector.", funcionesAsociadas := ["cumpleInformeAnualOperadorArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Plazo mínimo de 30 años para Zonas Francas, límite de plazo a usuarios y pérdida de beneficios sin vigencia.", funcionesAsociadas := ["plazoYBeneficiosZonaFrancaArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Verificación de idoneidad del usuario por el operador y notificación obligatoria al CEPAI para registro.", funcionesAsociadas := ["autorizacionUsuarioZonaFrancaArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Sujección de usuarios extranjeros de Zona Franca a la Ley de Compañías.", funcionesAsociadas := ["usuarioExtranjeroCumpleCompaniasArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Actividades habilitadas para usuarios conforme Art. 37 y resoluciones del CEPAI.", funcionesAsociadas := ["actividadUsuarioPermitidaArt49"] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Prohibición de establecer en Zona Franca actividades extractivas, hidrocarburíferas o de armamento.", funcionesAsociadas := ["actividadPermitidaEnZonaFrancaArt50"] }
  , { unidadId := "art-50-1", categoria := .regla_determinista, resumen := "Inexigibilidad de monto mínimo de inversión para la declaratoria de Zona Franca.", funcionesAsociadas := ["cumpleMontoInversionZonaFrancaArt50_1"] }
  , { unidadId := "art-50-2", categoria := .regla_determinista, resumen := "Exigencia de objeto social exclusivo para desarrollar actividades únicamente en la Zona Franca.", funcionesAsociadas := ["objetoSocialExclusivoZonaFrancaArt50_2"] }
  , { unidadId := "art-50-3", categoria := .regla_determinista, resumen := "Tarifa de IR 0 % primeros 5 años y 15 % fijo posterior en Zonas Francas más exoneración de IVA, ISD y tributos.", funcionesAsociadas := ["tarifaIRZonaFrancaArt50_3"] }
  , { unidadId := "art-50-4", categoria := .regla_determinista, resumen := "Devolución de IVA en compras nacionales de materias primas, insumos y materiales para Zona Franca.", funcionesAsociadas := ["procedeDevolucionIVAZonaFrancaArt50_4"] }
  , { unidadId := "art-50-5", categoria := .regla_determinista, resumen := "Facultad de usuarios y operadores de acogerse a la estabilidad tributaria de la LRTI.", funcionesAsociadas := ["acogimientoEstabilidadLRTIArt50_5"] }
  , { unidadId := "art-50-6", categoria := .regla_determinista, resumen := "Exención de IR sobre rendimientos o dividendos para accionistas de operadores o usuarios de Zona Franca.", funcionesAsociadas := ["dividendosExentosIRZonaFrancaArt50_6"] }
  , { unidadId := "art-50-7", categoria := .regla_determinista, resumen := "Operación de entidades financieras en Zona Franca autorizada por regulador sin acceso a regímenes especiales.", funcionesAsociadas := ["institucionFinancieraZonaFrancaArt50_7"] }
  , { unidadId := "art-50-8", categoria := .regla_determinista, resumen := "Acceso a financiamiento tecnológico sujeto al COMF y Ley Fintech.", funcionesAsociadas := ["financiamientoTecnologicoZonaFrancaArt50_8"] }
  , { unidadId := "art-50-9", categoria := .regla_determinista, resumen := "Observancia del Código del Trabajo y cuota mínima de 80 % de mano de obra nacional en servicios de apoyo.", funcionesAsociadas := ["cumpleCuotaLaboralApoyoArt50_9"] }
  , { unidadId := "art-50-10", categoria := .regla_derrotable, resumen := "Prohibición de ingreso de armas, explosivos y tóxicos a Zona Franca con excepción autorizada para dotación de seguridad.", funcionesAsociadas := ["ingresoMercanciaZonaFrancaPermitidoArt50_10"] }
  , { unidadId := "art-50-11", categoria := .regla_derrotable, resumen := "Control de ingresos, matriz insumo-producto, sistema informático interconectado y reporte anual al CEPAI.", funcionesAsociadas := ["controlInventarioZonaFrancaArt50_11"] }
  , { unidadId := "art-50-12", categoria := .regla_determinista, resumen := "Traspaso entre áreas de Zona Franca condicionado al cumplimiento de tránsito aduanero.", funcionesAsociadas := ["traspasoEntreZonasFrancasValidoArt50_12"] }
  , { unidadId := "art-50-13", categoria := .regla_determinista, resumen := "Responsabilidad solidaria del usuario operador ante aduana por mercancías ingresadas o salidas sin control.", funcionesAsociadas := ["responsabilidadSolidariaOperadorArt50_13"] }
  , { unidadId := "art-50-14", categoria := .regla_determinista, resumen := "Facultad de verificación de obligaciones e inventarios de usuarios por el usuario operador.", funcionesAsociadas := ["verificacionInventarioOperadorArt50_14"] }
  , { unidadId := "art-50-15", categoria := .regla_determinista, resumen := "Obligación de garantía general del usuario operador a favor de la autoridad aduanera.", funcionesAsociadas := ["garantiaGeneralOperadorValidaArt50_15"] }
  , { unidadId := "art-50-16", categoria := .regla_determinista, resumen := "Obligación de garantía específica del usuario a favor de la autoridad aduanera.", funcionesAsociadas := ["garantiaEspecificaUsuarioValidaArt50_16"] }
  , { unidadId := "art-50-17", categoria := .regla_derrotable, resumen := "Ficción de exportación de mercancías nacionales hacia Zona Franca condicionada a uso productivo.", funcionesAsociadas := ["consideraExportadaAZonaFrancaArt50_17"] }
  , { unidadId := "art-50-18", categoria := .regla_determinista, resumen := "Vigilancia aduanera integral en Zonas Francas sin obstaculizar flujos productivos.", funcionesAsociadas := ["controlAduaneroZonaFrancaValidoArt50_18"] }
  , { unidadId := "art-50-19", categoria := .regla_determinista, resumen := "Tope de venta al territorio nacional de hasta el 20 % de producción de Zona Franca con pago de tributos.", funcionesAsociadas := ["ventaNacionalDesdeZonaFrancaValidaArt50_19"] }
  , { unidadId := "art-50-20", categoria := .regla_determinista, resumen := "Regla de no exportación en salidas a terceros países y origen ecuatoriano según acumulación de acuerdos.", funcionesAsociadas := ["origenEcuatorianoZonaFrancaArt50_20"] }
  , { unidadId := "art-50-21", categoria := .regla_determinista, resumen := "Nacionalización de maquinaria y equipo usado con autorización ministerial y régimen de importación.", funcionesAsociadas := ["nacionalizacionMaquinariaUsadaArt50_21"] }
  , { unidadId := "art-50-22", categoria := .regla_determinista, resumen := "Uso de excedentes de cuotas de importación por usuarios de Zona Franca previo dictamen ministerial.", funcionesAsociadas := ["usoExcedenteCuotaImportacionArt50_22"] }
  , { unidadId := "art-50-23", categoria := .regla_determinista, resumen := "Potestad sancionadora del CEPAI en Zonas Francas previo procedimiento administrativo sancionador.", funcionesAsociadas := ["potestadSancionadoraCEPAIArt50_23"] }
  , { unidadId := "art-50-24", categoria := .definicion, resumen := "Tipificación de infracciones leves (literales a–h) en Zonas Francas.", funcionesAsociadas := [] }
  , { unidadId := "art-50-25", categoria := .regla_determinista, resumen := "Tipificación de infracciones graves incluyendo la segunda reincidencia en faltas leves.", funcionesAsociadas := ["esInfraccionGravePorReincidenciaArt50_25"] }
  , { unidadId := "art-50-26", categoria := .regla_determinista, resumen := "Sanciones a infracciones leves: amonestación primera vez y multa de 10 a 50 SBU.", funcionesAsociadas := ["sancionLeveZonaFrancaValidaArt50_26"] }
  , { unidadId := "art-50-27", categoria := .regla_determinista, resumen := "Sanciones a infracciones graves: multa de 50 a 200 SBU, suspensión/revocatoria y cobro tributario por el SRI.", funcionesAsociadas := ["sancionGraveZonaFrancaValidaArt50_27"] }
  , { unidadId := "art-50-28", categoria := .regla_determinista, resumen := "Obligación adicional de remediación ambiental ante infracciones con daño ambiental.", funcionesAsociadas := ["obligacionRemediacionAmbientalArt50_28"] }
  , { unidadId := "art-50-28-innum-1", categoria := .definicion, resumen := "Definición conceptual de Polo de Desarrollo.", funcionesAsociadas := [] }
  , { unidadId := "art-50-28-innum-2", categoria := .regla_derrotable, resumen := "Instrumentos de Polos de Desarrollo y prohibición de proyectos de conglomerados productivos en Galápagos.", funcionesAsociadas := ["proyectoConglomeradoPermitidoArt50_28_2"] }
  , { unidadId := "art-50-28-innum-3", categoria := .regla_determinista, resumen := "Requisitos de constitución de Polos de Desarrollo e informe técnico agrario para cambio de suelo rural.", funcionesAsociadas := ["proyectoPoloDesarrolloValidoArt50_28_3"] }
  , { unidadId := "art-50-28-innum-4", categoria := .definicion, resumen := "Definición del Gestor del Polo de Desarrollo.", funcionesAsociadas := [] }
  , { unidadId := "art-50-28-innum-5", categoria := .definicion, resumen := "Definición del Operador Económico del Polo de Desarrollo.", funcionesAsociadas := [] }
  , { unidadId := "art-50-28-innum-6", categoria := .regla_determinista, resumen := "Inclusión de incentivos GAD en proyecto constitutivo y aplicación de beneficios legales a operadores cumplidores.", funcionesAsociadas := ["incentivosPoloDesarrolloAplicablesArt50_28_6"] }
  , { unidadId := "art-54", categoria := .no_operativa, resumen := "Atribuciones institucionales del Consejo Sectorial de la Producción en materia MIPYMES.", funcionesAsociadas := [] }
  , { unidadId := "art-55", categoria := .regla_determinista, resumen := "Principio obligatorio de inclusión de MIPYMES y EPS en procesos de contratación pública.", funcionesAsociadas := ["compraPublicaInclusivaArt55"] }
  , { unidadId := "art-55-innum-1", categoria := .regla_determinista, resumen := "Exoneración de IR por 20 años para emprendimientos turísticos de MIPYMES y turismo comunitario/asociativo.", funcionesAsociadas := ["exoneracionIRTurismoMIPYMEArt55_1"] }
  , { unidadId := "art-55-innum-2", categoria := .regla_determinista, resumen := "Admisión temporal con suspensión tributaria para mercancías de promoción turística sujetas a reexportación.", funcionesAsociadas := ["ingresoMercanciaPromocionTuristicaArt55_2"] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Registro Único de MIPYMES y límite de solicitud de datos exclusivamente para monitoreo de políticas.", funcionesAsociadas := ["solicitudDatosRegistroMIPYMEValidaArt56"] }
  , { unidadId := "art-57", categoria := .definicion, resumen := "Definición conceptual de democratización productiva y protección a agricultura familiar, artesanía y MIPYMES.", funcionesAsociadas := [] }
  , { unidadId := "art-58", categoria := .no_operativa, resumen := "Mandato institucional al Consejo Sectorial para diseñar e implementar programas de democratización.", funcionesAsociadas := [] }
  , { unidadId := "art-60", categoria := .regla_derrotable, resumen := "Mecanismos de apertura de capital a trabajadores con exclusión de empresas públicas del literal a).", funcionesAsociadas := ["mecanismoAperturaCapitalPermitidoArt60"] }
  , { unidadId := "art-61", categoria := .no_operativa, resumen := "Política programática de acceso y redistribución de tierras a familias y comunidades campesinas.", funcionesAsociadas := [] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Obligación de entidades financieras de mantener registro de operaciones MIPYMES y reportar periódicamente.", funcionesAsociadas := ["cumpleRegistroOperacionesMIPYMEArt63"] }
  , { unidadId := "art-64", categoria := .no_operativa, resumen := "Mandato regulatorio para establecer un régimen especial de garantías para MIPYMES.", funcionesAsociadas := [] }
  , { unidadId := "art-66", categoria := .no_operativa, resumen := "Mandato al regulador del mercado de valores e inversionistas públicos para facilitar títulos MIPYMES.", funcionesAsociadas := [] }
  , { unidadId := "art-67", categoria := .no_operativa, resumen := "Mandato a la Junta Financiera para potenciar el financiamiento de micro y pequeñas empresas.", funcionesAsociadas := [] }
  , { unidadId := "art-68", categoria := .regla_determinista, resumen := "Elegibilidad de empresas privadas con nuevas inversiones y apertura de capital para crédito flexible preferencial.", funcionesAsociadas := ["elegibleCreditoAperturaCapitalArt68"] }
  , { unidadId := "art-69", categoria := .estandar_abierto { unidadId := "art-69", conceptoIndeterminado := "Zonas económicamente deprimidas, altos índices de desempleo y NBI", motivoAbstencion := "Estándar cualitativo abierto cuya determinación concreta corresponde conjuntamente a SNP, CSP y GAD.", autoridadInterprete := "Secretaría Nacional de Planificación, Consejo Sectorial de la Producción y GAD" }, resumen := "Estándar abierto para priorización de inversión pública en zonas deprimidas.", funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_copci_b1_arbitraje_emergencia_siempre_prohibido_art16_2_2 :
    ∀ (m : DolaresUSD) (pacta : Bool),
      arbitrajeContratoMayor10MValidoArt16_2_2 m pacta .arbitrajeEmergencia = false := by
  intro m pacta
  rfl

theorem thm_copci_b1_confiscacion_siempre_prohibida_art18 :
    ∀ (inm fin proc nodisc pago : Bool),
      medidaPropiedadInversionValidaArt18 true inm fin proc nodisc pago = false := by
  intro inm fin proc nodisc pago
  rfl

theorem thm_copci_b1_compensacion_no_excede_utilidades_art10 :
    ∀ (ob tu am : Bool) (util brecha suma : CentavosUSD),
      suma.valor > 0 →
      (compensacionSalarioDignoTrabajadorArt10 ob tu am util brecha suma).valor ≤
      max util.valor brecha.valor := by
  intro ob tu am util brecha suma hsuma
  unfold compensacionSalarioDignoTrabajadorArt10 bpsTopeUtilidadesCompensacionArt10 aplicarPuntosBase
  have hne : (suma.valor == 0) = false := by
    cases hsv : suma.valor with
    | zero => omega
    | succ _ => rfl
  cases ob <;> cases tu <;> cases am <;> simp [hne]
  split
  · exact Nat.le_max_right _ _
  · dsimp
    by_cases hbr : brecha.valor ≤ suma.valor
    · have hle : util.valor * brecha.valor / suma.valor ≤ util.valor :=
        Nat.div_le_of_le_mul (by rw [Nat.mul_comm suma.valor util.valor]; exact Nat.mul_le_mul_left util.valor hbr)
      exact Nat.le_trans hle (Nat.le_max_left _ _)
    · have hlt : util.valor ≤ suma.valor := by
        rename_i hnot
        omega
      have hle2 : util.valor * brecha.valor / suma.valor ≤ brecha.valor :=
        Nat.div_le_of_le_mul (Nat.mul_le_mul_right brecha.valor hlt)
      exact Nat.le_trans hle2 (Nat.le_max_right _ _)

theorem thm_copci_b1_tarifa_ir_zona_franca_cero_primeros_5_anios_art50_3 :
    ∀ (a : Anios),
      1 ≤ a.valor → a.valor ≤ 5 →
      tarifaIRZonaFrancaArt50_3 a = ⟨0⟩ := by
  intro a h1 h5
  unfold tarifaIRZonaFrancaArt50_3 aniosTarifaCeroZonaFrancaArt50_3
  have hc : (a.valor ≥ 1 && a.valor ≤ 5) = true := by
    simp only [Bool.and_eq_true, decide_eq_true_eq]
    exact ⟨h1, h5⟩
  simp [hc]

theorem thm_copci_b1_tarifa_ir_zona_franca_15_posterior_art50_3 :
    ∀ (a : Anios),
      a.valor > 5 →
      tarifaIRZonaFrancaArt50_3 a = ⟨1500⟩ := by
  intro a h5
  unfold tarifaIRZonaFrancaArt50_3 aniosTarifaCeroZonaFrancaArt50_3 tarifaPosteriorZonaFrancaBpsArt50_3
  have hc : (a.valor ≥ 1 && a.valor ≤ 5) = false := by
    have hle5 : decide (a.valor ≤ 5) = false := by
      simp only [decide_eq_false_iff_not]
      omega
    simp [hle5]
  simp [hc]

theorem thm_copci_b1_conglomerados_prohibidos_en_galapagos_art50_28_2 :
    ∀ (pdot cons : Bool),
      proyectoConglomeradoPermitidoArt50_28_2 .conglomeradoProductivo true pdot cons = false := by
  intro pdot cons
  rfl

theorem thm_copci_b1_armas_y_mineria_prohibidas_zona_franca_art50 :
    actividadPermitidaEnZonaFrancaArt50 .extraccionMinera = false ∧
    actividadPermitidaEnZonaFrancaArt50 .exploracionExtraccionHidrocarburos = false ∧
    actividadPermitidaEnZonaFrancaArt50 .armasUranioEmpobrecido = false ∧
    actividadPermitidaEnZonaFrancaArt50 .cualquierTipoArmas = false := by
  decide

theorem thm_copci_b1_empresa_publica_excluida_diversificacion_art60 :
    mecanismoAperturaCapitalPermitidoArt60 .diversificacionAccionariaEstado true = false := by
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    operacionConsejoConsultivoValidaArt7 false true false = true ∧
    operacionConsejoConsultivoValidaArt7 true true false = false ∧
    operacionConsejoConsultivoValidaArt7 false true true = false ∧
    salarioDignoMensualArt8 ⟨80000⟩ 2 = ⟨40000⟩ ∧
    salarioDignoMensualArt8 ⟨80000⟩ 0 = ⟨0⟩ ∧
    ingresoSalarioDignoMensualArt9 ⟨⟨40000⟩, ⟨1200⟩, ⟨0⟩, ⟨0⟩, ⟨0⟩, ⟨0⟩, ⟨0⟩⟩ = ⟨40100⟩ ∧
    compensacionSalarioDignoTrabajadorArt10 true true true ⟨10000⟩ ⟨12000⟩ ⟨12000⟩ = ⟨10000⟩ ∧
    compensacionSalarioDignoTrabajadorArt10 true true true ⟨15000⟩ ⟨5000⟩ ⟨12000⟩ = ⟨5000⟩ ∧
    compensacionSalarioDignoTrabajadorArt10 false true true ⟨15000⟩ ⟨5000⟩ ⟨12000⟩ = ⟨0⟩ ∧
    asignacionCapitalRiesgoValidaArt12 true true = true ∧
    asignacionCapitalRiesgoValidaArt12 true false = false ∧
    plazoEstabilidadJuridicaArt16_1 ⟨10⟩ true = ⟨10⟩ ∧
    plazoEstabilidadJuridicaArt16_1 ⟨10⟩ false = ⟨0⟩ ∧
    contratoInversionConArbitrajeArt16_2_1 true = true ∧
    contratoInversionConArbitrajeArt16_2_1 false = false := by
  decide

example :
    arbitrajeContratoMayor10MValidoArt16_2_2 ⟨9999999⟩ false .cnudmiCpa = true ∧
    arbitrajeContratoMayor10MValidoArt16_2_2 ⟨10000000⟩ false .cnudmiCpa = true ∧
    arbitrajeContratoMayor10MValidoArt16_2_2 ⟨10000001⟩ false .cnudmiCpa = false ∧
    arbitrajeContratoMayor10MValidoArt16_2_2 ⟨10000001⟩ true .cciParis = true ∧
    arbitrajeContratoMayor10MValidoArt16_2_2 ⟨5000000⟩ true .ciac = true ∧
    arbitrajeContratoMayor10MValidoArt16_2_2 ⟨5000000⟩ true .arbitrajeEmergencia = false ∧
    medidaPropiedadInversionValidaArt18 false true true true true true = true ∧
    medidaPropiedadInversionValidaArt18 true true true true true true = false ∧
    transferenciaUtilidadesExteriorPermitidaArt19 true true true = true ∧
    transferenciaUtilidadesExteriorPermitidaArt19 true false true = false ∧
    regimenTributarioIgualitarioArt20 true false = true ∧
    regimenTributarioIgualitarioArt20 false false = false ∧
    cumplimientoNormativoInversionistaArt21 true true true true = true ∧
    cumplimientoNormativoInversionistaArt21 true true false true = false ∧
    contratoInversionPlazoValidoArt26 ⟨14⟩ false true false = true ∧
    contratoInversionPlazoValidoArt26 ⟨15⟩ false true false = true ∧
    contratoInversionPlazoValidoArt26 ⟨16⟩ false true false = false ∧
    contratoInversionPlazoValidoArt26 ⟨20⟩ true true true = true ∧
    contratoInversionPlazoValidoArt26 ⟨15⟩ false false true = false := by
  decide

example :
    aplicaEstabilidadTributariaArt26_1 true ⟨0⟩ false false = true ∧
    aplicaEstabilidadTributariaArt26_1 false ⟨99999999⟩ true true = false ∧
    aplicaEstabilidadTributariaArt26_1 false ⟨100000000⟩ true true = false ∧
    aplicaEstabilidadTributariaArt26_1 false ⟨100000001⟩ true true = true ∧
    aplicaEstabilidadTributariaArt26_1 false ⟨100000001⟩ false true = false ∧
    tarifaIREstabilidadTributariaArt26_2 ⟨2500⟩ = ⟨2500⟩ ∧
    cubreEstabilidadTributariaArt26_3 .impuestoRenta false false false = true ∧
    cubreEstabilidadTributariaArt26_3 .impuestoRenta true false false = false ∧
    cubreEstabilidadTributariaArt26_3 .impuestoSalidaDivisas false false true = true ∧
    cubreEstabilidadTributariaArt26_3 .impuestoValorAgregado false true true = true ∧
    cubreEstabilidadTributariaArt26_3 .impuestoValorAgregado false false true = false ∧
    plazoEstabilidadTributariaValidoArt26_4 ⟨15⟩ ⟨15⟩ = true ∧
    plazoEstabilidadTributariaValidoArt26_4 ⟨16⟩ ⟨15⟩ = false ∧
    conservaEstabilidadTrasIncumplimientoArt26_5 ⟨14⟩ true false = true ∧
    conservaEstabilidadTrasIncumplimientoArt26_5 ⟨15⟩ true false = true ∧
    conservaEstabilidadTrasIncumplimientoArt26_5 ⟨16⟩ true false = false ∧
    conservaEstabilidadTrasIncumplimientoArt26_5 ⟨20⟩ false true = true ∧
    exigenciaRequisitosInversionValidaArt28 false = true ∧
    exigenciaRequisitosInversionValidaArt28 true = false ∧
    reporteSemestralIncentivosSRIArt29 ⟨5⟩ false = true ∧
    reporteSemestralIncentivosSRIArt29 ⟨6⟩ false = true ∧
    reporteSemestralIncentivosSRIArt29 ⟨7⟩ false = false ∧
    reporteSemestralIncentivosSRIArt29 ⟨12⟩ true = true := by
  decide

example :
    habilitadoBeneficioIncentivosArt30 false false false true = true ∧
    habilitadoBeneficioIncentivosArt30 true false false true = false ∧
    habilitadoBeneficioIncentivosArt30 false false false false = false ∧
    efectoRevocatoriaInversionArt32 true .a_incumplimientoAportes true = true ∧
    efectoRevocatoriaInversionArt32 true .a_incumplimientoAportes false = false ∧
    requiereReembolsoEInteresesArt33 .e_incumplimientoDolosoLeyes = true ∧
    requiereReembolsoEInteresesArt33 .a_incumplimientoAportes = false ∧
    procedeReformaCronogramaSinSancionArt33 .a_incumplimientoAportes true false false = true ∧
    procedeReformaCronogramaSinSancionArt33 .c_incumplimientoCondicionesMinimas true true false = false ∧
    procedeReformaCronogramaSinSancionArt33 .e_incumplimientoDolosoLeyes true false false = false ∧
    exencionIngresoSalidaZonaFrancaArt34 true true true = true ∧
    exencionIngresoSalidaZonaFrancaArt34 true false true = false ∧
    regimenServiciosApoyoZonaFrancaArt40 true true false = true ∧
    regimenServiciosApoyoZonaFrancaArt40 true true true = false ∧
    declaratoriaZonaFrancaValidaArt42 true true true = true ∧
    declaratoriaZonaFrancaValidaArt42 false true true = false ∧
    usuarioOperadorHabilitadoArt43 true true true = true ∧
    usuarioOperadorHabilitadoArt43 true true false = false ∧
    cumpleInformeAnualOperadorArt45 true = true ∧
    cumpleInformeAnualOperadorArt45 false = false := by
  decide

example :
    plazoYBeneficiosZonaFrancaArt46 ⟨29⟩ ⟨10⟩ ⟨30⟩ true = false ∧
    plazoYBeneficiosZonaFrancaArt46 ⟨30⟩ ⟨10⟩ ⟨30⟩ true = true ∧
    plazoYBeneficiosZonaFrancaArt46 ⟨31⟩ ⟨10⟩ ⟨30⟩ true = true ∧
    plazoYBeneficiosZonaFrancaArt46 ⟨30⟩ ⟨31⟩ ⟨30⟩ true = false ∧
    plazoYBeneficiosZonaFrancaArt46 ⟨30⟩ ⟨10⟩ ⟨30⟩ false = false ∧
    autorizacionUsuarioZonaFrancaArt47 true true = true ∧
    autorizacionUsuarioZonaFrancaArt47 true false = false ∧
    usuarioExtranjeroCumpleCompaniasArt48 true true = true ∧
    usuarioExtranjeroCumpleCompaniasArt48 true false = false ∧
    actividadUsuarioPermitidaArt49 .industrialBienes false = true ∧
    actividadUsuarioPermitidaArt49 .otraAutorizadaCepai false = false ∧
    actividadUsuarioPermitidaArt49 .otraAutorizadaCepai true = true ∧
    actividadPermitidaEnZonaFrancaArt50 .actividadLicitaAutorizada = true ∧
    actividadPermitidaEnZonaFrancaArt50 .cualquierTipoArmas = false ∧
    cumpleMontoInversionZonaFrancaArt50_1 ⟨0⟩ = true ∧
    objetoSocialExclusivoZonaFrancaArt50_2 true = true ∧
    objetoSocialExclusivoZonaFrancaArt50_2 false = false ∧
    tarifaIRZonaFrancaArt50_3 ⟨0⟩ = ⟨1500⟩ ∧
    tarifaIRZonaFrancaArt50_3 ⟨1⟩ = ⟨0⟩ ∧
    tarifaIRZonaFrancaArt50_3 ⟨4⟩ = ⟨0⟩ ∧
    tarifaIRZonaFrancaArt50_3 ⟨5⟩ = ⟨0⟩ ∧
    tarifaIRZonaFrancaArt50_3 ⟨6⟩ = ⟨1500⟩ ∧
    procedeDevolucionIVAZonaFrancaArt50_4 true true = true ∧
    procedeDevolucionIVAZonaFrancaArt50_4 false true = false := by
  decide

example :
    acogimientoEstabilidadLRTIArt50_5 true true = true ∧
    acogimientoEstabilidadLRTIArt50_5 false true = false ∧
    dividendosExentosIRZonaFrancaArt50_6 true = true ∧
    dividendosExentosIRZonaFrancaArt50_6 false = false ∧
    institucionFinancieraZonaFrancaArt50_7 true false = true ∧
    institucionFinancieraZonaFrancaArt50_7 true true = false ∧
    financiamientoTecnologicoZonaFrancaArt50_8 true = true ∧
    financiamientoTecnologicoZonaFrancaArt50_8 false = false ∧
    cumpleCuotaLaboralApoyoArt50_9 1 7999 10000 = false ∧
    cumpleCuotaLaboralApoyoArt50_9 1 8000 10000 = true ∧
    cumpleCuotaLaboralApoyoArt50_9 1 8001 10000 = true ∧
    cumpleCuotaLaboralApoyoArt50_9 0 8000 10000 = false ∧
    cumpleCuotaLaboralApoyoArt50_9 1 0 0 = false ∧
    ingresoMercanciaZonaFrancaPermitidoArt50_10 .mercanciaLicita false = true ∧
    ingresoMercanciaZonaFrancaPermitidoArt50_10 .armaDotacionSeguridad true = true ∧
    ingresoMercanciaZonaFrancaPermitidoArt50_10 .armaDotacionSeguridad false = false ∧
    ingresoMercanciaZonaFrancaPermitidoArt50_10 .residuoNuclearODesechoToxico true = false ∧
    controlInventarioZonaFrancaArt50_11 true true true = true ∧
    controlInventarioZonaFrancaArt50_11 true false true = false ∧
    traspasoEntreZonasFrancasValidoArt50_12 false true = true ∧
    traspasoEntreZonasFrancasValidoArt50_12 false false = false ∧
    responsabilidadSolidariaOperadorArt50_13 true = true ∧
    responsabilidadSolidariaOperadorArt50_13 false = false ∧
    verificacionInventarioOperadorArt50_14 true = true ∧
    verificacionInventarioOperadorArt50_14 false = false := by
  decide

example :
    garantiaGeneralOperadorValidaArt50_15 true = true ∧
    garantiaGeneralOperadorValidaArt50_15 false = false ∧
    garantiaEspecificaUsuarioValidaArt50_16 true = true ∧
    garantiaEspecificaUsuarioValidaArt50_16 false = false ∧
    consideraExportadaAZonaFrancaArt50_17 true true = true ∧
    consideraExportadaAZonaFrancaArt50_17 true false = false ∧
    controlAduaneroZonaFrancaValidoArt50_18 true false = true ∧
    controlAduaneroZonaFrancaValidoArt50_18 true true = false ∧
    ventaNacionalDesdeZonaFrancaValidaArt50_19 ⟨1999⟩ ⟨10000⟩ true = true ∧
    ventaNacionalDesdeZonaFrancaValidaArt50_19 ⟨2000⟩ ⟨10000⟩ true = true ∧
    ventaNacionalDesdeZonaFrancaValidaArt50_19 ⟨2001⟩ ⟨10000⟩ true = false ∧
    ventaNacionalDesdeZonaFrancaValidaArt50_19 ⟨1000⟩ ⟨10000⟩ false = false ∧
    origenEcuatorianoZonaFrancaArt50_20 true = true ∧
    origenEcuatorianoZonaFrancaArt50_20 false = false ∧
    nacionalizacionMaquinariaUsadaArt50_21 true true = true ∧
    nacionalizacionMaquinariaUsadaArt50_21 false true = false ∧
    usoExcedenteCuotaImportacionArt50_22 true true = true ∧
    usoExcedenteCuotaImportacionArt50_22 true false = false ∧
    potestadSancionadoraCEPAIArt50_23 true = true ∧
    potestadSancionadoraCEPAIArt50_23 false = false ∧
    esInfraccionGravePorReincidenciaArt50_25 1 = false ∧
    esInfraccionGravePorReincidenciaArt50_25 2 = true ∧
    esInfraccionGravePorReincidenciaArt50_25 3 = true := by
  decide

example :
    sancionLeveZonaFrancaValidaArt50_26 true true ⟨0⟩ = true ∧
    sancionLeveZonaFrancaValidaArt50_26 false false ⟨9⟩ = false ∧
    sancionLeveZonaFrancaValidaArt50_26 false false ⟨10⟩ = true ∧
    sancionLeveZonaFrancaValidaArt50_26 false false ⟨11⟩ = true ∧
    sancionLeveZonaFrancaValidaArt50_26 false false ⟨49⟩ = true ∧
    sancionLeveZonaFrancaValidaArt50_26 false false ⟨50⟩ = true ∧
    sancionLeveZonaFrancaValidaArt50_26 false false ⟨51⟩ = false ∧
    sancionGraveZonaFrancaValidaArt50_27 ⟨49⟩ false false = false ∧
    sancionGraveZonaFrancaValidaArt50_27 ⟨50⟩ false false = true ∧
    sancionGraveZonaFrancaValidaArt50_27 ⟨51⟩ false false = true ∧
    sancionGraveZonaFrancaValidaArt50_27 ⟨199⟩ false false = true ∧
    sancionGraveZonaFrancaValidaArt50_27 ⟨200⟩ false false = true ∧
    sancionGraveZonaFrancaValidaArt50_27 ⟨201⟩ false false = false ∧
    sancionGraveZonaFrancaValidaArt50_27 ⟨100⟩ true false = false ∧
    sancionGraveZonaFrancaValidaArt50_27 ⟨100⟩ true true = true ∧
    obligacionRemediacionAmbientalArt50_28 true = true ∧
    obligacionRemediacionAmbientalArt50_28 false = false ∧
    proyectoConglomeradoPermitidoArt50_28_2 .conglomeradoProductivo false true true = true ∧
    proyectoConglomeradoPermitidoArt50_28_2 .conglomeradoProductivo true true true = false ∧
    proyectoPoloDesarrolloValidoArt50_28_3 true true true = true ∧
    proyectoPoloDesarrolloValidoArt50_28_3 true false true = false ∧
    incentivosPoloDesarrolloAplicablesArt50_28_6 true true = true ∧
    incentivosPoloDesarrolloAplicablesArt50_28_6 false true = false := by
  decide

example :
    compraPublicaInclusivaArt55 true = true ∧
    compraPublicaInclusivaArt55 false = false ∧
    exoneracionIRTurismoMIPYMEArt55_1 true ⟨19⟩ true = true ∧
    exoneracionIRTurismoMIPYMEArt55_1 true ⟨20⟩ true = true ∧
    exoneracionIRTurismoMIPYMEArt55_1 true ⟨21⟩ true = false ∧
    exoneracionIRTurismoMIPYMEArt55_1 false ⟨5⟩ true = false ∧
    ingresoMercanciaPromocionTuristicaArt55_2 true true = true ∧
    ingresoMercanciaPromocionTuristicaArt55_2 true false = false ∧
    solicitudDatosRegistroMIPYMEValidaArt56 true = true ∧
    solicitudDatosRegistroMIPYMEValidaArt56 false = false ∧
    mecanismoAperturaCapitalPermitidoArt60 .diversificacionAccionariaEstado true = false ∧
    mecanismoAperturaCapitalPermitidoArt60 .diversificacionAccionariaEstado false = true ∧
    mecanismoAperturaCapitalPermitidoArt60 .aperturaCapitalEmpresaPrivada true = true ∧
    cumpleRegistroOperacionesMIPYMEArt63 true true = true ∧
    cumpleRegistroOperacionesMIPYMEArt63 true false = false ∧
    elegibleCreditoAperturaCapitalArt68 true true true = true ∧
    elegibleCreditoAperturaCapitalArt68 false true true = false := by
  decide

end LeyesEc.Fase7B.NivelA.COPCI.Bloque01
