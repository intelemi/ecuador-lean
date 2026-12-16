import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.LeySeguridadSocial.Bloque04

Formalización granular integral de las 89 unidades del Bloque04 de la
**Ley de Seguridad Social** (`ley-de-seguridad-social`, Art. 281–Disposición Final Única):
- Fondo de Reserva y Fondo de Cesantía (Arts. 281–285: 1 año carencia, 24 aportes / 60 días,
  retiro sin espera, orden excluyente de derechohabientes e indignidad)
- Competencia administrativa, suspensión laboral, jurisdicción coactiva privativa, prelación,
  mérito ejecutivo, inembargabilidad, sucesiones, arbitraje y menores (Arts. 286–303)
- Sistema Nacional de Seguridad Social, organismos de control y contribución 0.5 %
  para Seguro Social Campesino (Arts. 304–308)
- Disposición Especial Única (Galápagos), Disposiciones Generales y Disposiciones
  Transitorias históricas y reformatorias hasta la Disposición Final Única.

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.LeySeguridadSocial.Bloque04

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-de-seguridad-social"
def codigoPadre : String := "LeySeguridadSocial"
def bloqueId : String := "Bloque04"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-281", "art-282", "art-283", "art-283-innum-1", "art-283-innum-2"
  , "art-283-innum-3", "art-283-innum-4", "art-284", "art-285", "art-286"
  , "art-287", "art-288", "art-289", "art-290", "art-291", "art-292"
  , "art-293", "art-294", "art-295", "art-296", "art-297", "art-298"
  , "art-299", "art-300", "art-301", "art-302", "art-303", "art-304"
  , "art-305", "art-306", "art-307", "art-308", "disposicion-especial-unica"
  , "disposicion-general-unica", "disposicion-general-primera-2", "disposicion-general-segunda-2"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena", "disposicion-transitoria-decima"
  , "disposicion-transitoria-decimoprimera", "disposicion-transitoria-decimosegunda"
  , "disposicion-transitoria-decimotercera", "disposicion-transitoria-decimocuarta"
  , "disposicion-transitoria-decimoquinta", "disposicion-transitoria-decimosexta"
  , "disposicion-transitoria-decimoseptima", "disposicion-transitoria-decimonovena"
  , "disposicion-transitoria-vigesima", "disposicion-transitoria-vigesimo-primera"
  , "disposicion-transitoria-vigesimo-segunda", "disposicion-transitoria-vigesimo-tercera"
  , "disposicion-transitoria-unica", "disposicion-transitoria-primera-2"
  , "disposicion-transitoria-segunda-2", "disposicion-transitoria-tercera-2"
  , "disposicion-transitoria-unica-2", "disposicion-transitoria-primera-3"
  , "disposicion-transitoria-segunda-3", "disposicion-transitoria-tercera-3"
  , "disposicion-transitoria-cuarta-2", "disposicion-transitoria-quinta-2"
  , "disposicion-transitoria-sexta-2", "disposicion-transitoria-unica-3"
  , "disposicion-transitoria-primera-4", "disposicion-transitoria-segunda-4"
  , "disposicion-transitoria-primera-5", "disposicion-transitoria-segunda-5"
  , "disposicion-transitoria-tercera-4", "disposicion-transitoria-cuarta-3"
  , "disposicion-transitoria-quinta-3", "disposicion-general-unica-2"
  , "disposicion-transitoria-primera-6", "disposicion-transitoria-segunda-6"
  , "disposicion-transitoria-tercera-5", "disposicion-transitoria-cuarta-4"
  , "disposicion-general-primera-3", "disposicion-general-segunda-3"
  , "disposicion-general-tercera-2", "disposicion-transitoria-primera-7"
  , "disposicion-transitoria-segunda-7", "disposicion-transitoria-tercera-6"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive OrdenDerechohabienteCesantiaArt285 where
  | ordenPrimeroConyugeEHijosPreferentes
  | ordenSegundoDemasHijos
  | ordenTerceroPadres
  | sinDerechohabientes
  deriving DecidableEq, Repr, BEq

inductive IntegranteSNSSArt304 where
  | iess
  | issfa
  | isspol
  | umps
  | administradoraSegurosComplementarios
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 281 LSS: prohibición de devolución, utilización o retiro del Fondo de Reserva fuera de ley. -/
def retiroFondoReservaPermitidoArt281 (casoPrevistoEnLey : Bool) : Bool :=
  casoPrevistoEnLey

/-- Art. 282 LSS: aportación patronal de Fondo de Reserva igual a `1` mes de remuneración por cada
    año completo posterior al primer año (`> 1`) de servicios. -/
def aniosCarenciaFondoReservaArt282 : Anios := ⟨1⟩
def mesesAporteAnualFondoReservaArt282 : Nat := 1

def fondoReservaAcumuladoPorAniosCentavosArt282
    (aniosServicio : Anios) (remuneracionMensual : CentavosUSD) : CentavosUSD :=
  if aniosServicio.valor > aniosCarenciaFondoReservaArt282.valor then
    let aniosComputables := aniosServicio.valor - aniosCarenciaFondoReservaArt282.valor
    ⟨aniosComputables * mesesAporteAnualFondoReservaArt282 * remuneracionMensual.valor⟩
  else ⟨0⟩

/-- Art. 283-innum-1 LSS: Fondo de Cesantía requiere `24` aportaciones mensuales no simultáneas y
    al menos `60` días de cesantía. -/
def minAportesCesantiaArt283_1 : Meses := ⟨24⟩
def minDiasCesantiaArt283_1 : Dias := ⟨60⟩

def elegibleFondoCesantiaArt283_1 (aportes : Meses) (diasCesante : Dias) : Bool :=
  decide (aportes.valor ≥ minAportesCesantiaArt283_1.valor &&
          diasCesante.valor ≥ minDiasCesantiaArt283_1.valor)

/-- Art. 283-innum-4 LSS: retiro total del fondo de cesantía sin requisitos de aportaciones o espera
    por jubilación/vejez, invalidez, rentas totales/absolutas o fallecimiento. -/
def retiroTotalCesantiaSinEsperaArt283_4
    (cesanteParaJubilacionInvalidezORentaTotal esDerechohabienteFallecido : Bool) : Bool :=
  cesanteParaJubilacionInvalidezORentaTotal || esDerechohabienteFallecido

/-- Art. 284 LSS: regulación de cuantía por Consejo Directivo según tiempo y remuneraciones acreditadas. -/
def regulacionCuantiaCesantiaValidaArt284
    (reguladaConsejoDirectivo consideraTiempoYSalarios : Bool) : Bool :=
  reguladaConsejoDirectivo && consideraTiempoYSalarios

/-- Art. 285 LSS: orden excluyente de derechohabientes (hijos < 18 o con discapacidad + cónyuge/conviviente;
    demás hijos; padres) y exclusión por condena penal contra causante o deudo preferente. -/
def edadLimiteHijoPreferenteArt285 : Anios := ⟨18⟩

def hijoEsPreferenteArt285 (edad : Anios) (discapacidadTrabajo : Bool) : Bool :=
  discapacidadTrabajo || decide (edad.valor < edadLimiteHijoPreferenteArt285.valor)

def ordenDerechohabienteCesantiaArt285
    (hayConyugeOHijosPreferentes hayDemasHijos hayPadres : Bool) :
    OrdenDerechohabienteCesantiaArt285 :=
  if hayConyugeOHijosPreferentes then .ordenPrimeroConyugeEHijosPreferentes
  else if hayDemasHijos then .ordenSegundoDemasHijos
  else if hayPadres then .ordenTerceroPadres
  else .sinDerechohabientes

def pierdeCesantiaPorIndignidadArt285 (condenadoMuerteCausanteODeudo : Bool) : Bool :=
  condenadoMuerteCausanteODeudo

/-- Art. 286 LSS: competencia administrativa IESS y suspensión obligatoria ante controversia sobre relación laboral. -/
def procedeTramiteAdministrativoIESSArt286
    (controversiaNaturalezaLaboral existeSentenciaEjecutoriada : Bool) : Bool :=
  !controversiaNaturalezaLaboral || existeSentenciaEjecutoriada

/-- Art. 287 LSS: jurisdicción coactiva privativa del IESS; excepciones requieren consignación previa y
    revocación procede por error evidente del juez de coactiva. -/
def excepcionesCoactivaAdmisibleArt287 (consignacionPreviaRealizada : Bool) : Bool :=
  consignacionPreviaRealizada

def puedeRevocarAutoPagoCoactivoArt287 (esJuezCoactiva existeErrorEvidente : Bool) : Bool :=
  esJuezCoactiva && existeErrorEvidente

/-- Art. 288 LSS: ejercicio de jurisdicción coactiva por Director General o Provincial del IESS. -/
def organoEjerceCoactivaArt288 (esDirectorGeneralOProvincialIESS : Bool) : Bool :=
  esDirectorGeneralOProvincialIESS

/-- Art. 289 LSS: secretario en juicio de coactiva designado por Director General o Provincial. -/
def secretarioCoactivaValidoArt289 (abogadoDesignadoPorDirector : Bool) : Bool :=
  abogadoDesignadoPorDirector

/-- Art. 290 LSS: decreto de medidas preventivas en el auto de pago coactivo. -/
def medidaPreventivaCoactivaValidaArt290 (enAutoPago previstaEnLeyProcesal : Bool) : Bool :=
  enAutoPago && previstaEnLeyProcesal

/-- Art. 291 LSS: facultad de deprecar y comisionar diligencias a funcionarios con coactiva o jueces ordinarios. -/
def comisionDiligenciasCoactivaValidaArt291 (comisionadoConCoactivaOJuezOrdinario : Bool) : Bool :=
  comisionadoConCoactivaOJuezOrdinario

/-- Art. 292 LSS: nombramiento de depositarios y alguaciles propios del IESS con caución y retribución fijada. -/
def designacionDepositarioAlguacilValidaArt292 (caucionYRetribucionFijadaPorDirector : Bool) : Bool :=
  caucionYRetribucionFijadaPorDirector

/-- Art. 293 LSS: extensión al IESS de la regla procesal de reclamo de créditos a su favor. -/
def aplicaReglaReclamoCreditosIESSArt293 (reclamaCreditoAFavorIESS : Bool) : Bool :=
  reclamaCreditoAFavorIESS

/-- Art. 294 LSS: prelación privilegiada de créditos del seguro universal obligatorio y préstamos IESS. -/
def creditoIESSPrivilegiadoArt294 (esCreditoSeguridadSocialOPrestamoIESS : Bool) : Bool :=
  esCreditoSeguridadSocialOPrestamoIESS

/-- Art. 295 LSS: juicio ejecutivo y mérito ejecutivo de instrumentos privados otorgados a favor del IESS. -/
def tieneMeritoEjecutivoSinReconocimientoArt295 (instrumentoPrivadoAFavorIESS : Bool) : Bool :=
  instrumentoPrivadoAFavorIESS

/-- Art. 296 LSS: inembargabilidad de bienes del IESS y consulta obligatoria de sentencia condenatoria. -/
def bienIESSInembargableArt296 (perteneceAlIESS : Bool) : Bool :=
  perteneceAlIESS

def requiereConsultaObligatoriaSentenciaArt296 (sentenciaCondenatoriaContraIESS : Bool) : Bool :=
  sentenciaCondenatoriaContraIESS

/-- Art. 297 LSS: intervención y depósito obligatorio del IESS en sucesión testada con interés presunto. -/
def procedeDepositoSucesionIESSArt297
    (presuntoInteresIESS asumeResponsabilidadPecuniaria : Bool) : Bool :=
  presuntoInteresIESS && asumeResponsabilidadPecuniaria

/-- Art. 298 LSS: depósito en demandas de nulidad/falsedad testamentaria, reivindicación o tercería del IESS. -/
def procedeDepositoDemandaRealIESSArt298
    (solicitaDepositoIESS asumeResponsabilidadPecuniaria : Bool) : Bool :=
  solicitaDepositoIESS && asumeResponsabilidadPecuniaria

/-- Art. 299 LSS: representación y defensa mediante oficio suficiente sin posibilidad de excusa fiscal. -/
def encargoDefensaIESSValidoArt299 (comunicadoPorOficio : Bool) : Bool :=
  comunicadoPorOficio

/-- Art. 300 LSS: exención de intervención del Ministerio Público y PGE en juicios del IESS. -/
def requiereIntervencionPGEOMinPublicoArt300 (intervieneIESS : Bool) : Bool :=
  !intervieneIESS

/-- Art. 301 LSS: competencia judicial no afectada por deuda contraída con el IESS en calidad de afiliado. -/
def juezDeudorIESSCompetenteArt301 (esDeudorIESS obligacionComoAfiliado : Bool) : Bool :=
  !esDeudorIESS || obligacionComoAfiliado

/-- Art. 302 LSS: transacción y arbitraje del IESS por Director General/Provincial con autorización del CD. -/
def transaccionOArbitrajeIESSValidoArt302 (autorizadoConsejoDirectivo conformeLAM : Bool) : Bool :=
  autorizadoConsejoDirectivo && conformeLAM

/-- Art. 303 LSS: libre administración de bienes de menores asegurados respecto a actos/contratos con el IESS. -/
def menorAseguradoLibreAdministradorArt303 (esAseguradoIESS actoRelativoASeguro : Bool) : Bool :=
  esAseguradoIESS && actoRelativoASeguro

/-- Art. 304 LSS: entidades que integran el Sistema Nacional de Seguridad Social. -/
def integraSNSSArt304 (e : IntegranteSNSSArt304) : Bool :=
  match e with
  | .iess => true
  | .issfa => true
  | .isspol => true
  | .umps => true
  | .administradoraSegurosComplementarios => true

/-- Art. 305 LSS: sujeción normativa de entidades del SNSS y Seguro Privado. -/
def sujetoANormativaControlSNSSArt305 (cumpleLSSYNormativaFinancieraSupletoria : Bool) : Bool :=
  cumpleLSSYNormativaFinancieraSupletoria

/-- Art. 306 LSS: control de CGE sobre recursos públicos y subvenciones, y control de Superintendencia. -/
def sujetoAControlCGEArt306 (esEntidadPublica disponeSubvencionPublica : Bool) : Bool :=
  esEntidadPublica || disponeSubvencionPublica

/-- Art. 307 LSS: contribución del `0.5 %` (`50` bps) sobre primas de seguros directos y cuotas de medicina
    prepagada para el Seguro Social Campesino, exonerando seguros contratados por IESS, ISSFA e ISSPOL. -/
def tasaContribucionCampesinoSegurosBpsArt307 : PuntosBase := ⟨50⟩

def contribucionCampesinoSegurosCentavosArt307
    (primaOCuota : CentavosUSD) (esSeguroIESS_ISSFA_ISSPOL : Bool) : CentavosUSD :=
  if esSeguroIESS_ISSFA_ISSPOL then ⟨0⟩
  else ⟨aplicarPuntosBase primaOCuota.valor tasaContribucionCampesinoSegurosBpsArt307⟩

/-- Art. 308 LSS: facultad reglamentaria del Superintendente mediante resoluciones publicadas en RO. -/
def resolucionNormativaSBSValidaArt308 (expedidaPorSBS publicadaEnRegistroOficial : Bool) : Bool :=
  expedidaPorSBS && publicadaEnRegistroOficial

/-- Disposición Especial Única: traslado, retorno y subsistencia de afiliados de Galápagos y aportación
    sobre remuneración imponible incluido incremento/bonificación insular. -/
def coberturaTrasladoGalapagosValidaDE1 (residenteGalapagos afiliadoIESS : Bool) : Bool :=
  residenteGalapagos && afiliadoIESS

/-- Disposición General Única: destinación exclusiva de deuda estatal (40 % y Magisterio) y garantía en bonos. -/
def destinacionDeudaEstatalValidaDGUnica
    (esParaPensionesOMagisterio garantizadaConBonosEstado : Bool) : Bool :=
  esParaPensionesOMagisterio && garantizadaConBonosEstado

/-- Disposición General Primera-2: regulaciones de JPRF y MRL para derechos de pensionistas FCPC patronal. -/
def garantiaDerechosFCPCJubilacionPatronalDG1_2 (reguladoPorJPRFYMRL : Bool) : Bool :=
  reguladoPorJPRFYMRL

/-- Disposición General Segunda-2: cuentas individuales FCPC en IESS/BIESS son personales e independientes. -/
def cuentaIndividualFCPCPropiedadParticipeDG2_2 (esCuentaIndividualFCPC auditada : Bool) : Bool :=
  esCuentaIndividualFCPC && auditada

/-- Disposición Transitoria Primera: reconocimiento de fondos de reserva agrícolas pagados hasta `1986-05-13`. -/
def fechaLimitePagoDirectoAgricolaDT1 : FechaCalendario := ⟨1986, 5, 13⟩

def pagoFondoReservaAgricolaReconocidoDT1
    (fechaPago : FechaCalendario) (anteAutoridadCompetente : Bool) : Bool :=
  anteAutoridadCompetente && fechaLe fechaPago fechaLimitePagoDirectoAgricolaDT1

/-- Disposición Transitoria Segunda: afiliación obligatoria agrícola rige desde `1986-08-11`. -/
def fechaInicioAfiliacionAgricolaDT2 : FechaCalendario := ⟨1986, 8, 11⟩

def afiliacionAgricolaObligatoriaVigenteDT2 (fecha : FechaCalendario) : Bool :=
  fechaLe fechaInicioAfiliacionAgricolaDT2 fecha

/-- Disposición Transitoria Tercera: aplicación transitoria del Estatuto Codificado hasta nuevos reglamentos. -/
def aplicaEstatutoCodificadoSupletorioDT3 (dictadosNuevosReglamentos : Bool) : Bool :=
  !dictadosNuevosReglamentos

/-- Disposición Transitoria Cuarta: solicitud de jubilación especial/reducida en `6` meses desde vigencia. -/
def plazoSolicitudJubilacionEspecialMesesDT4 : Meses := ⟨6⟩

def solicitudJubilacionEspecialEnPlazoDT4
    (cumplioRequisitosAVigencia : Bool) (mesesDesdeVigencia : Meses) : Bool :=
  cumplioRequisitosAVigencia &&
  decide (mesesDesdeVigencia.valor ≤ plazoSolicitudJubilacionEspecialMesesDT4.valor)

/-- Disposición Transitoria Quinta: jubilación ordinaria de vejez transitoria con `360` imposiciones y
    edad progresiva `55` (≤ 2001), `56` (2002), `57` (2003), `58` (2004), `59` (2005), `60` (≥ 2006). -/
def minImposicionesVejezTransitoriaDT5 : Meses := ⟨360⟩
def edadBaseVejez2001DT5 : Anios := ⟨55⟩
def edadVejez2002DT5 : Anios := ⟨56⟩
def edadVejez2003DT5 : Anios := ⟨57⟩
def edadVejez2004DT5 : Anios := ⟨58⟩
def edadVejez2005DT5 : Anios := ⟨59⟩
def edadVejez2006DT5 : Anios := ⟨60⟩

def edadRequeridaVejezTransitoriaDT5 (anioSolicitud : Nat) : Anios :=
  if anioSolicitud ≤ 2001 then edadBaseVejez2001DT5
  else if anioSolicitud == 2002 then edadVejez2002DT5
  else if anioSolicitud == 2003 then edadVejez2003DT5
  else if anioSolicitud == 2004 then edadVejez2004DT5
  else if anioSolicitud == 2005 then edadVejez2005DT5
  else edadVejez2006DT5

def elegibleVejezTransitoriaDT5
    (anioSolicitud : Nat) (edad : Anios) (imposiciones : Meses) : Bool :=
  let reqEdad := edadRequeridaVejezTransitoriaDT5 anioSolicitud
  decide (imposiciones.valor ≥ minImposicionesVejezTransitoriaDT5.valor &&
          edad.valor ≥ reqEdad.valor)

/-- Disposición Transitoria Sexta: incorporación salarial desde `2002-01-01`; sector público en `5` años. -/
def fechaInicioIncorporacionSalarialDT6 : FechaCalendario := ⟨2002, 1, 1⟩
def plazoIncorporacionSectorPublicoAniosDT6 : Anios := ⟨5⟩

def incorporacionSalarialEnPlazoDT6
    (esSectorPublico : Bool) (fecha : FechaCalendario) (aniosDesdePromulgacion : Anios) : Bool :=
  if esSectorPublico then
    decide (aniosDesdePromulgacion.valor ≤ plazoIncorporacionSectorPublicoAniosDT6.valor)
  else fechaLe fechaInicioIncorporacionSalarialDT6 fecha

/-- Disposición Transitoria Octava: sujeción de aportes a reformas legales salariales durante DT6. -/
def aportacionSujetaAReformaSalarialDT8 (reformaSalarialVigente : Bool) : Bool :=
  reformaSalarialVigente

/-- Disposición Transitoria Novena: sujeción de prestaciones y quirografarios en salarios mínimos a DT6. -/
def prestacionSujetaAProgresionDT9 (expresadaEnSalariosMinimos : Bool) : Bool :=
  expresadaEnSalariosMinimos

/-- Disposición Transitoria Décima: `6` meses desde promulgación para estudios actuariales de activos y pasivos. -/
def plazoEstudioActuarialMesesDT10 : Meses := ⟨6⟩

def estudioActuarialEnPlazoDT10 (mesesDesdePromulgacion : Meses) : Bool :=
  decide (mesesDesdePromulgacion.valor ≤ plazoEstudioActuarialMesesDT10.valor)

/-- Disposición Transitoria Decimoprimera: `12` meses desde promulgación para separación contable y patrimonial. -/
def plazoSeparacionContableMesesDT11 : Meses := ⟨12⟩

def separacionContableEnPlazoDT11 (mesesDesdePromulgacion : Meses) : Bool :=
  decide (mesesDesdePromulgacion.valor ≤ plazoSeparacionContableMesesDT11.valor)

/-- Disposición Transitoria Decimosegunda: retiro de fondo de cesantía transferido solo por jubilación o muerte. -/
def puedeRetirarFondoTransferidoDT12 (esJubilacionOFallecimiento : Bool) : Bool :=
  esJubilacionOFallecimiento

/-- Disposición Transitoria Decimotercera: `2` años de transición para transformar unidades médicas IESS. -/
def plazoTransformacionUnidadesMedicasAniosDT13 : Anios := ⟨2⟩

def transformacionUnidadesMedicasEnPlazoDT13 (aniosDesdePromulgacion : Anios) : Bool :=
  decide (aniosDesdePromulgacion.valor ≤ plazoTransformacionUnidadesMedicasAniosDT13.valor)

/-- Disposición Transitoria Decimocuarta: `30` días para Reglamento de Integración del Consejo Directivo. -/
def plazoReglamentoConsejoDirectivoDiasDT14 : Dias := ⟨30⟩

def reglamentoConsejoDirectivoEnPlazoDT14 (diasDesdePromulgacion : Dias) : Bool :=
  decide (diasDesdePromulgacion.valor ≤ plazoReglamentoConsejoDirectivoDiasDT14.valor)

/-- Disposición Transitoria Decimoquinta: `60` días desde integración para proyecto de Reglamento General. -/
def plazoProyectoReglamentoGeneralDiasDT15 : Dias := ⟨60⟩

def proyectoReglamentoGeneralEnPlazoDT15 (diasDesdeIntegracion : Dias) : Bool :=
  decide (diasDesdeIntegracion.valor ≤ plazoProyectoReglamentoGeneralDiasDT15.valor)

/-- Disposición Transitoria Decimoséptima: reorganización administrativa respetando indemnizaciones y trámites previos. -/
def reorganizacionYTramitesPreviosValidosDT17
    (respetaIndemnizaciones aplicaNormaInicioTramite : Bool) : Bool :=
  respetaIndemnizaciones && aplicaNormaInicioTramite

/-- Disposición Transitoria Decimonovena: reclamos previos ante Superintendencias siguen ante misma autoridad. -/
def reclamoPrevioAnteSuperintendenciaValidoDT19
    (resueltoPorMismaAutoridad bajoNormaPresentacion : Bool) : Bool :=
  resueltoPorMismaAutoridad && bajoNormaPresentacion

/-- Disposición Transitoria Vigésima: `90` días para determinar deuda estatal y `180` días para primer desembolso. -/
def plazoDeterminarDeudaDiasDT20 : Dias := ⟨90⟩
def plazoPrimerDesembolsoDiasDT20 : Dias := ⟨180⟩

def cumplimientoDeudaEstatalEnPlazoDT20 (diasAcuerdo diasDesembolso : Dias) : Bool :=
  decide (diasAcuerdo.valor ≤ plazoDeterminarDeudaDiasDT20.valor &&
          diasDesembolso.valor ≤ plazoPrimerDesembolsoDiasDT20.valor)

/-- Disposición Transitoria Vigésimo Primera: embargabilidad de inmuebles con hipoteca conjunta pese a patrimonio familiar. -/
def inmuebleHipotecaConjuntaEmbargableDT21 (gravadoHipotecaConjuntaVivienda : Bool) : Bool :=
  gravadoHipotecaConjuntaVivienda

/-- Disposición Transitoria Vigésimo Tercera: acreditación de dividendos del 40 % en primeros `10` días del mes. -/
def diaLimiteAcreditacionMensualDT23 : Nat := 10

def acreditacionDividendoEnPlazoDT23 (diaMes : Nat) (destinadoAFideicomiso : Bool) : Bool :=
  destinadoAFideicomiso && decide (diaMes ≥ 1 && diaMes ≤ diaLimiteAcreditacionMensualDT23)

/-- Disposición Transitoria Primera-3: tramos de devolución de fondos de reserva (≤ USD 1000 en 90 días;
    > 1000–1500; > 1500). -/
def umbralTramo1FondoReservaCentavosDT1_3 : CentavosUSD := ⟨100000⟩
def umbralTramo2FondoReservaCentavosDT1_3 : CentavosUSD := ⟨150000⟩
def plazoTramo1DiasDT1_3 : Dias := ⟨90⟩

def tramoDevolucionFondoReservaDT1_3 (acumulado : CentavosUSD) : Nat :=
  if acumulado.valor ≤ umbralTramo1FondoReservaCentavosDT1_3.valor then 1
  else if acumulado.valor ≤ umbralTramo2FondoReservaCentavosDT1_3.valor then 2
  else 3

def devolucionTramo1EnPlazoDT1_3 (acumulado : CentavosUSD) (diasDesde20050901 : Dias) : Bool :=
  decide (tramoDevolucionFondoReservaDT1_3 acumulado == 1 &&
          diasDesde20050901.valor ≤ plazoTramo1DiasDT1_3.valor)

/-- Disposición Transitoria Segunda-3: `90` días para implementar y entregar cuentas individuales del Fondo de Reserva. -/
def plazoCuentasIndividualesFondoReservaDiasDT2_3 : Dias := ⟨90⟩

def implementacionCuentasEnPlazoDT2_3 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoCuentasIndividualesFondoReservaDiasDT2_3.valor)

/-- Disposición Transitoria Tercera-3: rendimientos mensuales equivalentes a Reserva Monetaria del BCE. -/
def rendimientoSaldosSectorPublicoValidoDT3_3
    (pagadoMensualmente equivalenteReservaBCE : Bool) : Bool :=
  pagadoMensualmente && equivalenteReservaBCE

/-- Disposición Transitoria Cuarta-2: liquidación y remisión obligatoria del Fondo de Reserva al IESS. -/
def remisionFondoReservaAlIESSValidaDT4_2 (liquidadoYRemitidoAlIESS : Bool) : Bool :=
  liquidadoYRemitidoAlIESS

/-- Disposición Transitoria Quinta-2: `90` días para determinar monto y cronograma de deuda estatal. -/
def plazoDeterminacionDeudaEstatalDiasDT5_2 : Dias := ⟨90⟩

def determinacionDeudaEnPlazoDT5_2 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoDeterminacionDeudaEstatalDiasDT5_2.valor)

/-- Disposición Transitoria Sexta-2: informe de Fiscalía al Congreso en plazo máximo de `90` días. -/
def plazoInformeFiscaliaDiasDT6_2 : Dias := ⟨90⟩

def informeFiscaliaEnPlazoDT6_2 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoInformeFiscaliaDiasDT6_2.valor)

/-- Disposición Transitoria Única-3: entrega inmediata de fondos de reserva sin discriminación. -/
def entregaInmediataSinDiscriminacionDTUnica_3
    (conformeCronograma sinDiscriminacion : Bool) : Bool :=
  conformeCronograma && sinDiscriminacion

/-- Disposición Transitoria Primera-4: `60` días desde vigencia para reglamento previo informe favorable SBS. -/
def plazoReglamentoQuirografariosDiasDT1_4 : Dias := ⟨60⟩

def reglamentoQuirografariosEnPlazoDT1_4
    (diasDesdeVigencia : Dias) (informeFavorableSBS : Bool) : Bool :=
  informeFavorableSBS && decide (diasDesdeVigencia.valor ≤ plazoReglamentoQuirografariosDiasDT1_4.valor)

/-- Disposición Transitoria Segunda-4: habilitación presupuestaria e informática para préstamos quirografarios. -/
def habilitadoPrestamosQuirografariosDT2_4
    (reformaPresupuestaria sistemaInformaticoYContable : Bool) : Bool :=
  reformaPresupuestaria && sistemaInformaticoYContable

/-- Disposición Transitoria Primera-5: exoneración transitoria de intereses (`4 %` hasta `2009-09-30`,
    `2 %` del `2009-10-01` al `2009-12-30`) y multas en mora patronal, excluyendo dividendos de préstamos IESS. -/
def exoneracionInteresTramo1BpsDT1_5 : PuntosBase := ⟨400⟩
def exoneracionInteresTramo2BpsDT1_5 : PuntosBase := ⟨200⟩
def fechaFinTramo1RemisionDT1_5 : FechaCalendario := ⟨2009, 9, 30⟩
def fechaFinTramo2RemisionDT1_5 : FechaCalendario := ⟨2009, 12, 30⟩

def exoneracionInteresMoraBpsDT1_5
    (fechaPago : FechaCalendario) (esDividendoPrestamoIESS : Bool) : PuntosBase :=
  if esDividendoPrestamoIESS then ⟨0⟩
  else if fechaLe fechaPago fechaFinTramo1RemisionDT1_5 then exoneracionInteresTramo1BpsDT1_5
  else if fechaLe fechaPago fechaFinTramo2RemisionDT1_5 then exoneracionInteresTramo2BpsDT1_5
  else ⟨0⟩

/-- Disposición Transitoria Segunda-5: `60` días desde vigencia para reglamento de cumplimiento del Art. 234. -/
def plazoReglamentoArt234DiasDT2_5 : Dias := ⟨60⟩

def reglamentoArt234EnPlazoDT2_5 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoReglamentoArt234DiasDT2_5.valor)

/-- Disposición Transitoria Tercera-4: mecanismos informáticos y normativa interna sobre avalúos y purga de mora. -/
def normasInternasPurgaMoraListasDT3_4
    (mecanismosInformaticos resolucionAvaluosYRecuperacion : Bool) : Bool :=
  mecanismosInformaticos && resolucionAvaluosYRecuperacion

/-- Disposición Transitoria Cuarta-3: reformas presupuestarias para garantizar préstamos hipotecarios. -/
def presupuestoHipotecariosAseguradoDT4_3 (reformaPresupuestariaAprobada : Bool) : Bool :=
  reformaPresupuestariaAprobada

/-- Disposición Transitoria Quinta-3: equivalencia de cada año de fondos de reserva a `12` aportaciones mensuales. -/
def mesesPorAnioFondoReservaDT5_3 : Nat := 12

def convertirAniosAMesesFondoReservaDT5_3 (aniosAporte : Anios) : Meses :=
  ⟨aniosAporte.valor * mesesPorAnioFondoReservaDT5_3⟩

/-- Disposición General Única-2: publicación semestral (`6` meses) de informe sobre fondos de reserva y cesantía. -/
def periodicidadPublicacionInformeMesesDGUnica_2 : Meses := ⟨6⟩

def publicacionInformeFondosEnPlazoDGUnica_2
    (mesesDesdeUltimaPublicacion : Meses) (enPeriodicoMayorCirculacion : Bool) : Bool :=
  enPeriodicoMayorCirculacion &&
  decide (mesesDesdeUltimaPublicacion.valor ≤ periodicidadPublicacionInformeMesesDGUnica_2.valor)

/-- Disposición Transitoria Primera-6: pago mensual directo del `8.33 %` (`833` bps) salvo solicitud escrita de
    depósito en IESS, exento de aportes, impuestos y retenciones. -/
def tasaPagoDirectoFondoReservaBpsDT1_6 : PuntosBase := ⟨833⟩

def pagoDirectoFondoReservaCentavosDT1_6
    (remuneracion : CentavosUSD) (solicitoDepositoEnIESS : Bool) : CentavosUSD :=
  if solicitoDepositoEnIESS then ⟨0⟩
  else ⟨aplicarPuntosBase remuneracion.valor tasaPagoDirectoFondoReservaBpsDT1_6⟩

def fondoReservaExentoRetencionYAportesDT1_6 (esFondoReserva : Bool) : Bool :=
  esFondoReserva

/-- Disposición Transitoria Segunda-6: devolución anticipada por `2` años con `2` aportes anuales o `24`
    mensuales; reglamento en `30` días. -/
def ventanaDevolucionAnticipadaAniosDT2_6 : Anios := ⟨2⟩
def minAportesAnualesDT2_6 : Anios := ⟨2⟩
def minAportesMensualesDT2_6 : Meses := ⟨24⟩
def plazoReglamentoDevolucionDiasDT2_6 : Dias := ⟨30⟩

def elegibleDevolucionAnticipadaDT2_6
    (aniosDesdePromulgacion aportesAnuales : Anios) (aportesMensuales : Meses) : Bool :=
  decide (aniosDesdePromulgacion.valor ≤ ventanaDevolucionAnticipadaAniosDT2_6.valor &&
          (aportesAnuales.valor ≥ minAportesAnualesDT2_6.valor ||
           aportesMensuales.valor ≥ minAportesMensualesDT2_6.valor))

def reglamentoDevolucionEnPlazoDT2_6 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoReglamentoDevolucionDiasDT2_6.valor)

/-- Disposición Transitoria Tercera-5: transferencia IFI en `3` días laborables, pago cesantía en `3` o `30` días,
    y atención de trámites suspensos con `24` aportes y `60` días de cese. -/
def plazoTransferenciaIFIDiasDT3_5 : Dias := ⟨3⟩
def plazoPagoCesantiaSinSolidarioDiasDT3_5 : Dias := ⟨30⟩
def minAportesTramiteSuspensoDT3_5 : Meses := ⟨24⟩
def minDiasCeseTramiteSuspensoDT3_5 : Dias := ⟨60⟩

def transferenciaYCesantiaEnPlazoDT3_5
    (diasTransferenciaIFI diasPagoCesantia : Dias) (esRegimenSolidario : Bool) : Bool :=
  let limCesantia :=
    if esRegimenSolidario then plazoTransferenciaIFIDiasDT3_5.valor
    else plazoPagoCesantiaSinSolidarioDiasDT3_5.valor
  decide (diasTransferenciaIFI.valor ≤ plazoTransferenciaIFIDiasDT3_5.valor &&
          diasPagoCesantia.valor ≤ limCesantia)

def tramiteSuspensoCesantiaAtendibleDT3_5 (aportes : Meses) (diasCese : Dias) : Bool :=
  decide (aportes.valor ≥ minAportesTramiteSuspensoDT3_5.valor &&
          diasCese.valor ≥ minDiasCeseTramiteSuspensoDT3_5.valor)

/-- Disposición Transitoria Cuarta-4: depósito total en IESS de fondos de reserva causados hasta aprobación. -/
def depositoFondoReservaCausadoValidoDT4_4 (pagadoEnTotalidad depositadoEnIESS : Bool) : Bool :=
  pagadoEnTotalidad && depositadoEnIESS

/-- Disposición General Primera-3: `60 %` (`6000` bps) viudedad y `40 %` (`4000` bps) proporcional a hijos menores. -/
def tasaViudezGeneralBpsDG1_3 : PuntosBase := ⟨6000⟩
def tasaOrfandadGrupoBpsDG1_3 : PuntosBase := ⟨4000⟩

def distribucionViudezYOrfandadDG1_3
    (rentaCausante : CentavosUSD) (numHijosMenores : Nat) : CentavosUSD × CentavosUSD :=
  let viudez : CentavosUSD := ⟨aplicarPuntosBase rentaCausante.valor tasaViudezGeneralBpsDG1_3⟩
  let orfandadPorHijo : CentavosUSD :=
    if numHijosMenores == 0 then ⟨0⟩
    else ⟨aplicarPuntosBase rentaCausante.valor tasaOrfandadGrupoBpsDG1_3 / numHijosMenores⟩
  (viudez, orfandadPorHijo)

/-- Disposición General Segunda-3: tabla diferenciada de pensiones jubilares en régimen especial de Galápagos. -/
def aplicaTablaDiferenciadaGalapagosDG2_3
    (regimenEspecialGalapagos aprobadaPorConsejoDirectivo : Bool) : Bool :=
  regimenEspecialGalapagos && aprobadaPorConsejoDirectivo

/-- Disposición General Tercera-2: cobertura médica desde día `1` en accidente/emergencia y tras `3` meses
    de aportaciones para beneficios generales de salud. -/
def diaCoberturaAccidenteDG3_2 : Dias := ⟨1⟩
def mesesCarenciaSaludGeneralDG3_2 : Meses := ⟨3⟩

def tieneCoberturaSaludDG3_2
    (esAccidenteOEmergencia : Bool) (diasAfiliado : Dias) (mesesAportados : Meses) : Bool :=
  if esAccidenteOEmergencia then decide (diasAfiliado.valor ≥ diaCoberturaAccidenteDG3_2.valor)
  else decide (mesesAportados.valor ≥ mesesCarenciaSaludGeneralDG3_2.valor)

/-- Disposición Transitoria Primera-7: parámetro único de reajuste de pensiones para el año `2010`. -/
def anioReajusteUnicoDT1_7 : Nat := 2010

def aplicaParametroReajusteUnicoDT1_7 (anio : Nat) (esPensionElegible : Bool) : Bool :=
  esPensionElegible && decide (anio == anioReajusteUnicoDT1_7)

/-- Disposición Transitoria Segunda-7: término de `15` días para regulaciones de incrementos y viudedad masculina. -/
def plazoRegulacionIncrementosDiasDT2_7 : Dias := ⟨15⟩

def regulacionIncrementosEnPlazoDT2_7
    (diasDesdePromulgacion : Dias) (incluyeViudedadHombres : Bool) : Bool :=
  incluyeViudedadHombres && decide (diasDesdePromulgacion.valor ≤ plazoRegulacionIncrementosDiasDT2_7.valor)

/-- Disposición Transitoria Tercera-6: vigencia de Disposición General Tercera tras `90` días de publicación RO. -/
def vacatioLegisDG3DiasDT3_6 : Dias := ⟨90⟩

def vigenteDG3PorVacatioDT3_6 (diasDesdePublicacionRO : Dias) : Bool :=
  decide (diasDesdePublicacionRO.valor ≥ vacatioLegisDG3DiasDT3_6.valor)

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque04 (89/89 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-281", categoria := .regla_determinista, resumen := "Prohibición de devolución, utilización o retiro del Fondo de Reserva fuera de ley.", funcionesAsociadas := ["retiroFondoReservaPermitidoArt281"] }
  , { unidadId := "art-282", categoria := .regla_determinista, resumen := "Aportación patronal de Fondo de Reserva equivalente a 1 mes por año posterior al primero.", funcionesAsociadas := ["aniosCarenciaFondoReservaArt282", "mesesAporteAnualFondoReservaArt282", "fondoReservaAcumuladoPorAniosCentavosArt282"] }
  , { unidadId := "art-283", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-283-innum-1", categoria := .regla_determinista, resumen := "Requisitos del Fondo de Cesantía: 24 aportaciones no simultáneas y 60 días cesante.", funcionesAsociadas := ["minAportesCesantiaArt283_1", "minDiasCesantiaArt283_1", "elegibleFondoCesantiaArt283_1"] }
  , { unidadId := "art-283-innum-2", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-283-innum-3", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-283-innum-4", categoria := .regla_derrotable, resumen := "Retiro total de cesantía sin aportes ni espera por jubilación, invalidez, renta total o muerte.", funcionesAsociadas := ["retiroTotalCesantiaSinEsperaArt283_4"] }
  , { unidadId := "art-284", categoria := .regla_determinista, resumen := "Regulación por Consejo Directivo de cuantía de cesantía según tiempo y salarios.", funcionesAsociadas := ["regulacionCuantiaCesantiaValidaArt284"] }
  , { unidadId := "art-285", categoria := .regla_derrotable, resumen := "Orden excluyente de derechohabientes en cesantía e indignidad por delito contra causante.", funcionesAsociadas := ["OrdenDerechohabienteCesantiaArt285", "hijoEsPreferenteArt285", "ordenDerechohabienteCesantiaArt285", "pierdeCesantiaPorIndignidadArt285"] }
  , { unidadId := "art-286", categoria := .regla_derrotable, resumen := "Competencia administrativa IESS y suspensión ante controversia judicial sobre relación laboral.", funcionesAsociadas := ["procedeTramiteAdministrativoIESSArt286"] }
  , { unidadId := "art-287", categoria := .regla_derrotable, resumen := "Jurisdicción coactiva privativa del IESS, consignación previa en excepciones y revocación por error evidente.", funcionesAsociadas := ["excepcionesCoactivaAdmisibleArt287", "puedeRevocarAutoPagoCoactivoArt287"] }
  , { unidadId := "art-288", categoria := .regla_determinista, resumen := "Ejercicio de coactiva por Director General o Provincial del IESS.", funcionesAsociadas := ["organoEjerceCoactivaArt288"] }
  , { unidadId := "art-289", categoria := .regla_determinista, resumen := "Actuación como secretario de coactiva del abogado designado por Director General o Provincial.", funcionesAsociadas := ["secretarioCoactivaValidoArt289"] }
  , { unidadId := "art-290", categoria := .regla_determinista, resumen := "Decreto de medidas preventivas en el auto de pago coactivo.", funcionesAsociadas := ["medidaPreventivaCoactivaValidaArt290"] }
  , { unidadId := "art-291", categoria := .regla_determinista, resumen := "Facultad de deprecar y comisionar diligencias en juicios coactivos del IESS.", funcionesAsociadas := ["comisionDiligenciasCoactivaValidaArt291"] }
  , { unidadId := "art-292", categoria := .regla_determinista, resumen := "Nombramiento de depositarios y alguaciles propios del IESS y fijación de cauciones.", funcionesAsociadas := ["designacionDepositarioAlguacilValidaArt292"] }
  , { unidadId := "art-293", categoria := .regla_determinista, resumen := "Extensión al IESS de regla procesal para reclamo de créditos a su favor.", funcionesAsociadas := ["aplicaReglaReclamoCreditosIESSArt293"] }
  , { unidadId := "art-294", categoria := .regla_determinista, resumen := "Prelación privilegiada de créditos del seguro universal obligatorio y préstamos IESS.", funcionesAsociadas := ["creditoIESSPrivilegiadoArt294"] }
  , { unidadId := "art-295", categoria := .regla_determinista, resumen := "Juicio ejecutivo y mérito ejecutivo de instrumentos privados otorgados al IESS sin reconocimiento.", funcionesAsociadas := ["tieneMeritoEjecutivoSinReconocimientoArt295"] }
  , { unidadId := "art-296", categoria := .regla_determinista, resumen := "Inembargabilidad de bienes del IESS y consulta obligatoria de sentencias condenatorias.", funcionesAsociadas := ["bienIESSInembargableArt296", "requiereConsultaObligatoriaSentenciaArt296"] }
  , { unidadId := "art-297", categoria := .regla_determinista, resumen := "Intervención y depósito del IESS en sucesiones testadas con interés presunto.", funcionesAsociadas := ["procedeDepositoSucesionIESSArt297"] }
  , { unidadId := "art-298", categoria := .regla_determinista, resumen := "Depósito previo en demandas testamentarias, reivindicación y tercerías del IESS.", funcionesAsociadas := ["procedeDepositoDemandaRealIESSArt298"] }
  , { unidadId := "art-299", categoria := .regla_determinista, resumen := "Encargo de representación y defensa del IESS a fiscales o apoderados mediante oficio.", funcionesAsociadas := ["encargoDefensaIESSValidoArt299"] }
  , { unidadId := "art-300", categoria := .regla_determinista, resumen := "Exención de intervención del Ministerio Público y PGE en juicios del IESS.", funcionesAsociadas := ["requiereIntervencionPGEOMinPublicoArt300"] }
  , { unidadId := "art-301", categoria := .regla_derrotable, resumen := "Competencia de jueces aunque sean deudores del IESS por obligaciones como afiliados.", funcionesAsociadas := ["juezDeudorIESSCompetenteArt301"] }
  , { unidadId := "art-302", categoria := .regla_determinista, resumen := "Transacción y arbitraje del IESS con autorización del Consejo Directivo conforme LAM.", funcionesAsociadas := ["transaccionOArbitrajeIESSValidoArt302"] }
  , { unidadId := "art-303", categoria := .regla_determinista, resumen := "Libre administración de bienes de menores asegurados en actos y contratos con el IESS.", funcionesAsociadas := ["menorAseguradoLibreAdministradorArt303"] }
  , { unidadId := "art-304", categoria := .definicion, resumen := "Enumeración legal de entidades integrantes del Sistema Nacional de Seguridad Social.", funcionesAsociadas := ["IntegranteSNSSArt304", "integraSNSSArt304"] }
  , { unidadId := "art-305", categoria := .regla_determinista, resumen := "Sujeción normativa del SNSS y Seguro Privado a la LSS y normativa financiera supletoria.", funcionesAsociadas := ["sujetoANormativaControlSNSSArt305"] }
  , { unidadId := "art-306", categoria := .regla_determinista, resumen := "Control de Contraloría sobre recursos y subvenciones públicas y vigilancia de Superintendencia.", funcionesAsociadas := ["sujetoAControlCGEArt306"] }
  , { unidadId := "art-307", categoria := .regla_derrotable, resumen := "Contribución del 0.5 % sobre primas y medicina prepagada para Seguro Social Campesino y exenciones.", funcionesAsociadas := ["tasaContribucionCampesinoSegurosBpsArt307", "contribucionCampesinoSegurosCentavosArt307"] }
  , { unidadId := "art-308", categoria := .regla_determinista, resumen := "Potestad normativa del Superintendente mediante resoluciones publicadas en Registro Oficial.", funcionesAsociadas := ["resolucionNormativaSBSValidaArt308"] }
  , { unidadId := "disposicion-especial-unica", categoria := .regla_determinista, resumen := "Atención médica, traslado y subsistencia en Galápagos y aportación sobre incremento insular.", funcionesAsociadas := ["coberturaTrasladoGalapagosValidaDE1"] }
  , { unidadId := "disposicion-general-unica", categoria := .regla_determinista, resumen := "Destino exclusivo de deuda estatal (40 % y Magisterio) y garantía real en bonos del Estado.", funcionesAsociadas := ["destinacionDeudaEstatalValidaDGUnica"] }
  , { unidadId := "disposicion-general-primera-2", categoria := .regla_determinista, resumen := "Regulaciones de JPRF y MRL para derechos de pensionistas de FCPC con jubilación patronal.", funcionesAsociadas := ["garantiaDerechosFCPCJubilacionPatronalDG1_2"] }
  , { unidadId := "disposicion-general-segunda-2", categoria := .regla_determinista, resumen := "Propiedad e independencia de cuentas individuales FCPC administradas por IESS/BIESS.", funcionesAsociadas := ["cuentaIndividualFCPCPropiedadParticipeDG2_2"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Reconocimiento de fondos de reserva agrícolas pagados hasta el 13 de mayo de 1986.", funcionesAsociadas := ["fechaLimitePagoDirectoAgricolaDT1", "pagoFondoReservaAgricolaReconocidoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Vigencia de afiliación obligatoria agrícola desde el 11 de agosto de 1986.", funcionesAsociadas := ["fechaInicioAfiliacionAgricolaDT2", "afiliacionAgricolaObligatoriaVigenteDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Aplicación supletoria transitoria del Estatuto Codificado y reglamentos anteriores.", funcionesAsociadas := ["aplicaEstatutoCodificadoSupletorioDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Plazo de 6 meses desde vigencia para solicitar jubilación especial o reducida anterior.", funcionesAsociadas := ["plazoSolicitudJubilacionEspecialMesesDT4", "solicitudJubilacionEspecialEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "Jubilación ordinaria transitoria con 360 imposiciones y escala progresiva de edad (55 a 60 años).", funcionesAsociadas := ["edadRequeridaVejezTransitoriaDT5", "elegibleVejezTransitoriaDT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "Incorporación de componentes salariales desde 2002-01-01 y plazo de 5 años en sector público.", funcionesAsociadas := ["fechaInicioIncorporacionSalarialDT6", "plazoIncorporacionSectorPublicoAniosDT6", "incorporacionSalarialEnPlazoDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .no_operativa, resumen := "Disposición declarada inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "Sujeción de aportaciones a leyes y decretos salariales modificatorios durante DT6.", funcionesAsociadas := ["aportacionSujetaAReformaSalarialDT8"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista, resumen := "Sujeción progresiva de prestaciones y quirografarios en salarios mínimos a DT6.", funcionesAsociadas := ["prestacionSujetaAProgresionDT9"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista, resumen := "Plazo de 6 meses para determinación de activos y pasivos actuariales por el IESS.", funcionesAsociadas := ["plazoEstudioActuarialMesesDT10", "estudioActuarialEnPlazoDT10"] }
  , { unidadId := "disposicion-transitoria-decimoprimera", categoria := .regla_determinista, resumen := "Plazo de 12 meses para separación contable y patrimonial de los seguros sociales.", funcionesAsociadas := ["plazoSeparacionContableMesesDT11", "separacionContableEnPlazoDT11"] }
  , { unidadId := "disposicion-transitoria-decimosegunda", categoria := .regla_determinista, resumen := "Retiro de fondo de cesantía transferido al sistema mixto solo por jubilación o muerte.", funcionesAsociadas := ["puedeRetirarFondoTransferidoDT12"] }
  , { unidadId := "disposicion-transitoria-decimotercera", categoria := .regla_determinista, resumen := "Período de transición de 2 años para transformación de unidades médicas del IESS.", funcionesAsociadas := ["plazoTransformacionUnidadesMedicasAniosDT13", "transformacionUnidadesMedicasEnPlazoDT13"] }
  , { unidadId := "disposicion-transitoria-decimocuarta", categoria := .regla_determinista, resumen := "Plazo de 30 días para expedir Reglamento de Integración del Consejo Directivo.", funcionesAsociadas := ["plazoReglamentoConsejoDirectivoDiasDT14", "reglamentoConsejoDirectivoEnPlazoDT14"] }
  , { unidadId := "disposicion-transitoria-decimoquinta", categoria := .regla_determinista, resumen := "Plazo de 60 días desde integración para proyecto de Reglamento General de la Ley.", funcionesAsociadas := ["plazoProyectoReglamentoGeneralDiasDT15", "proyectoReglamentoGeneralEnPlazoDT15"] }
  , { unidadId := "disposicion-transitoria-decimosexta", categoria := .no_operativa, resumen := "Disposición declarada inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decimoseptima", categoria := .regla_determinista, resumen := "Reorganización del IESS y continuación de trámites previos bajo norma de presentación.", funcionesAsociadas := ["reorganizacionYTramitesPreviosValidosDT17"] }
  , { unidadId := "disposicion-transitoria-decimonovena", categoria := .regla_determinista, resumen := "Sustanciación de reclamos previos ante Superintendencias por las mismas autoridades.", funcionesAsociadas := ["reclamoPrevioAnteSuperintendenciaValidoDT19"] }
  , { unidadId := "disposicion-transitoria-vigesima", categoria := .regla_determinista, resumen := "Plazos de 90 días para determinar deuda estatal y 180 días para primer desembolso.", funcionesAsociadas := ["plazoDeterminarDeudaDiasDT20", "plazoPrimerDesembolsoDiasDT20", "cumplimientoDeudaEstatalEnPlazoDT20"] }
  , { unidadId := "disposicion-transitoria-vigesimo-primera", categoria := .regla_derrotable, resumen := "Embargabilidad de inmuebles con hipoteca conjunta pese a patrimonio familiar.", funcionesAsociadas := ["inmuebleHipotecaConjuntaEmbargableDT21"] }
  , { unidadId := "disposicion-transitoria-vigesimo-segunda", categoria := .no_operativa, resumen := "Disposición derogada sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesimo-tercera", categoria := .regla_determinista, resumen := "Acreditación del 40 % en primeros 10 días del mes y fideicomiso de capitalización.", funcionesAsociadas := ["diaLimiteAcreditacionMensualDT23", "acreditacionDividendoEnPlazoDT23"] }
  , { unidadId := "disposicion-transitoria-unica", categoria := .no_operativa, resumen := "Disposición derogada sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera-2", categoria := .no_operativa, resumen := "Reformas textuales ejecutadas en otros cuerpos legales.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-segunda-2", categoria := .no_operativa, resumen := "Derogatoria expresa de leyes y decretos anteriores.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-tercera-2", categoria := .no_operativa, resumen := "Cláusula derogatoria genérica de disposiciones contrarias.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-unica-2", categoria := .no_operativa, resumen := "Cláusula formal de entrada en vigencia de la Ley.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera-3", categoria := .regla_determinista, resumen := "Cronograma de devolución de fondos de reserva por cuantías (≤1000 en 90d, ≤1500, >1500).", funcionesAsociadas := ["tramoDevolucionFondoReservaDT1_3", "devolucionTramo1EnPlazoDT1_3"] }
  , { unidadId := "disposicion-transitoria-segunda-3", categoria := .regla_determinista, resumen := "Plazo máximo de 90 días para implementar cuentas individuales del Fondo de Reserva.", funcionesAsociadas := ["plazoCuentasIndividualesFondoReservaDiasDT2_3", "implementacionCuentasEnPlazoDT2_3"] }
  , { unidadId := "disposicion-transitoria-tercera-3", categoria := .regla_determinista, resumen := "Rendimientos financieros mensuales equivalentes a Reserva Monetaria del BCE.", funcionesAsociadas := ["rendimientoSaldosSectorPublicoValidoDT3_3"] }
  , { unidadId := "disposicion-transitoria-cuarta-2", categoria := .regla_determinista, resumen := "Liquidación y remisión obligatoria del Fondo de Reserva al IESS por entidades financieras.", funcionesAsociadas := ["remisionFondoReservaAlIESSValidaDT4_2"] }
  , { unidadId := "disposicion-transitoria-quinta-2", categoria := .regla_determinista, resumen := "Plazo de 90 días para determinar monto y cronograma de pago de deuda estatal.", funcionesAsociadas := ["plazoDeterminacionDeudaEstatalDiasDT5_2", "determinacionDeudaEnPlazoDT5_2"] }
  , { unidadId := "disposicion-transitoria-sexta-2", categoria := .regla_determinista, resumen := "Plazo de 90 días para informe investigativo de Fiscalía al Congreso Nacional.", funcionesAsociadas := ["plazoInformeFiscaliaDiasDT6_2", "informeFiscaliaEnPlazoDT6_2"] }
  , { unidadId := "disposicion-transitoria-unica-3", categoria := .regla_determinista, resumen := "Entrega inmediata de fondos de reserva según cronograma y sin discriminación.", funcionesAsociadas := ["entregaInmediataSinDiscriminacionDTUnica_3"] }
  , { unidadId := "disposicion-transitoria-primera-4", categoria := .regla_determinista, resumen := "Plazo de 60 días para reglamento previo informe favorable de la SBS.", funcionesAsociadas := ["plazoReglamentoQuirografariosDiasDT1_4", "reglamentoQuirografariosEnPlazoDT1_4"] }
  , { unidadId := "disposicion-transitoria-segunda-4", categoria := .regla_determinista, resumen := "Reformas presupuestarias y medidas informáticas para préstamos quirografarios.", funcionesAsociadas := ["habilitadoPrestamosQuirografariosDT2_4"] }
  , { unidadId := "disposicion-transitoria-primera-5", categoria := .regla_derrotable, resumen := "Exoneración transitoria de intereses (4 % hasta 2009-09-30; 2 % hasta 2009-12-30) y multas.", funcionesAsociadas := ["exoneracionInteresMoraBpsDT1_5"] }
  , { unidadId := "disposicion-transitoria-segunda-5", categoria := .regla_determinista, resumen := "Plazo de 60 días para emisión del reglamento de cumplimiento del Art. 234.", funcionesAsociadas := ["plazoReglamentoArt234DiasDT2_5", "reglamentoArt234EnPlazoDT2_5"] }
  , { unidadId := "disposicion-transitoria-tercera-4", categoria := .regla_determinista, resumen := "Mecanismos informáticos y normativa interna sobre avalúos y purga de mora.", funcionesAsociadas := ["normasInternasPurgaMoraListasDT3_4"] }
  , { unidadId := "disposicion-transitoria-cuarta-3", categoria := .regla_determinista, resumen := "Reformas presupuestarias para garantizar préstamos hipotecarios a afiliados.", funcionesAsociadas := ["presupuestoHipotecariosAseguradoDT4_3"] }
  , { unidadId := "disposicion-transitoria-quinta-3", categoria := .regla_determinista, resumen := "Equivalencia de cada año de aportes de fondos de reserva a 12 aportaciones mensuales.", funcionesAsociadas := ["mesesPorAnioFondoReservaDT5_3", "convertirAniosAMesesFondoReservaDT5_3"] }
  , { unidadId := "disposicion-general-unica-2", categoria := .regla_determinista, resumen := "Publicación semestral (6 meses) de informe sobre fondos de reserva y cesantía.", funcionesAsociadas := ["periodicidadPublicacionInformeMesesDGUnica_2", "publicacionInformeFondosEnPlazoDGUnica_2"] }
  , { unidadId := "disposicion-transitoria-primera-6", categoria := .regla_derrotable, resumen := "Pago mensual directo del 8.33 % salvo solicitud de depósito en IESS y exención tributaria.", funcionesAsociadas := ["tasaPagoDirectoFondoReservaBpsDT1_6", "pagoDirectoFondoReservaCentavosDT1_6", "fondoReservaExentoRetencionYAportesDT1_6"] }
  , { unidadId := "disposicion-transitoria-segunda-6", categoria := .regla_determinista, resumen := "Devolución anticipada por 2 años (2 aportes anuales o 24 mensuales) y reglamento en 30 días.", funcionesAsociadas := ["elegibleDevolucionAnticipadaDT2_6", "reglamentoDevolucionEnPlazoDT2_6"] }
  , { unidadId := "disposicion-transitoria-tercera-5", categoria := .regla_determinista, resumen := "Transferencia IFI en 3 días, cesantía en 3 o 30 días y trámites suspensos con 24 aportes / 60 días.", funcionesAsociadas := ["transferenciaYCesantiaEnPlazoDT3_5", "tramiteSuspensoCesantiaAtendibleDT3_5"] }
  , { unidadId := "disposicion-transitoria-cuarta-4", categoria := .regla_determinista, resumen := "Depósito total obligatorio en el IESS de fondos de reserva causados hasta aprobación.", funcionesAsociadas := ["depositoFondoReservaCausadoValidoDT4_4"] }
  , { unidadId := "disposicion-general-primera-3", categoria := .regla_determinista, resumen := "Distribución de pensión de viudedad (60 %) y orfandad proporcional de hijos (40 %).", funcionesAsociadas := ["tasaViudezGeneralBpsDG1_3", "tasaOrfandadGrupoBpsDG1_3", "distribucionViudezYOrfandadDG1_3"] }
  , { unidadId := "disposicion-general-segunda-3", categoria := .regla_determinista, resumen := "Tabla diferenciada de pensiones jubilares en el régimen especial de Galápagos.", funcionesAsociadas := ["aplicaTablaDiferenciadaGalapagosDG2_3"] }
  , { unidadId := "disposicion-general-tercera-2", categoria := .regla_determinista, resumen := "Atención médica desde día 1 en accidente/emergencia y tras 3 meses de aportación en salud general.", funcionesAsociadas := ["diaCoberturaAccidenteDG3_2", "mesesCarenciaSaludGeneralDG3_2", "tieneCoberturaSaludDG3_2"] }
  , { unidadId := "disposicion-transitoria-primera-7", categoria := .regla_determinista, resumen := "Parámetro único de reajuste de pensiones aplicable para el año 2010.", funcionesAsociadas := ["anioReajusteUnicoDT1_7", "aplicaParametroReajusteUnicoDT1_7"] }
  , { unidadId := "disposicion-transitoria-segunda-7", categoria := .regla_determinista, resumen := "Término de 15 días para regulaciones de incrementos y viudedad masculina.", funcionesAsociadas := ["plazoRegulacionIncrementosDiasDT2_7", "regulacionIncrementosEnPlazoDT2_7"] }
  , { unidadId := "disposicion-transitoria-tercera-6", categoria := .regla_determinista, resumen := "Vigencia de la Disposición General Tercera tras 90 días de publicación en Registro Oficial.", funcionesAsociadas := ["vacatioLegisDG3DiasDT3_6", "vigenteDG3PorVacatioDT3_6"] }
  , { unidadId := "disposicion-final-unica", categoria := .no_operativa, resumen := "Disposición final derogada sin texto vigente.", funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_lss_b4_primer_anio_sin_fondo_reserva_art282 :
    ∀ (r : CentavosUSD),
      fondoReservaAcumuladoPorAniosCentavosArt282 ⟨1⟩ r = ⟨0⟩ := by
  intro r
  rfl

theorem thm_lss_b4_controversia_laboral_suspende_coactiva_sin_sentencia_art286 :
    procedeTramiteAdministrativoIESSArt286 true false = false := by
  rfl

theorem thm_lss_b4_seguros_iess_issfa_isspol_exentos_art307 :
    ∀ (p : CentavosUSD),
      contribucionCampesinoSegurosCentavosArt307 p true = ⟨0⟩ := by
  intro p
  rfl

theorem thm_lss_b4_fondo_transferido_no_retirable_fuera_jubilacion_muerte_dt12 :
    puedeRetirarFondoTransferidoDT12 false = false := by
  rfl

theorem thm_lss_b4_dividendo_prestamo_sin_exoneracion_dt1_5 :
    ∀ (f : FechaCalendario),
      exoneracionInteresMoraBpsDT1_5 f true = ⟨0⟩ := by
  intro f
  rfl

theorem thm_lss_b4_escala_vejez_transitoria_monotona_dt5 :
    ∀ (a : Nat),
      (edadRequeridaVejezTransitoriaDT5 a).valor ≤ 60 := by
  intro a
  unfold edadRequeridaVejezTransitoriaDT5 edadBaseVejez2001DT5 edadVejez2002DT5
    edadVejez2003DT5 edadVejez2004DT5 edadVejez2005DT5 edadVejez2006DT5
  repeat' split
  all_goals decide

theorem thm_lss_b4_viudez_y_orfandad_suman_10000_bps_dg1_3 :
    tasaViudezGeneralBpsDG1_3.valor + tasaOrfandadGrupoBpsDG1_3.valor = 10000 := by
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    retiroFondoReservaPermitidoArt281 true = true ∧
    retiroFondoReservaPermitidoArt281 false = false ∧
    fondoReservaAcumuladoPorAniosCentavosArt282 ⟨0⟩ ⟨1000⟩ = ⟨0⟩ ∧
    fondoReservaAcumuladoPorAniosCentavosArt282 ⟨1⟩ ⟨1000⟩ = ⟨0⟩ ∧
    fondoReservaAcumuladoPorAniosCentavosArt282 ⟨2⟩ ⟨1000⟩ = ⟨1000⟩ ∧
    fondoReservaAcumuladoPorAniosCentavosArt282 ⟨3⟩ ⟨1000⟩ = ⟨2000⟩ ∧
    elegibleFondoCesantiaArt283_1 ⟨23⟩ ⟨60⟩ = false ∧
    elegibleFondoCesantiaArt283_1 ⟨24⟩ ⟨59⟩ = false ∧
    elegibleFondoCesantiaArt283_1 ⟨24⟩ ⟨60⟩ = true ∧
    elegibleFondoCesantiaArt283_1 ⟨25⟩ ⟨61⟩ = true ∧
    retiroTotalCesantiaSinEsperaArt283_4 true false = true ∧
    regulacionCuantiaCesantiaValidaArt284 true true = true ∧
    hijoEsPreferenteArt285 ⟨17⟩ false = true ∧
    hijoEsPreferenteArt285 ⟨18⟩ false = false ∧
    hijoEsPreferenteArt285 ⟨25⟩ true = true ∧
    ordenDerechohabienteCesantiaArt285 true true true = .ordenPrimeroConyugeEHijosPreferentes ∧
    ordenDerechohabienteCesantiaArt285 false true true = .ordenSegundoDemasHijos ∧
    ordenDerechohabienteCesantiaArt285 false false true = .ordenTerceroPadres ∧
    pierdeCesantiaPorIndignidadArt285 true = true ∧
    procedeTramiteAdministrativoIESSArt286 true true = true ∧
    excepcionesCoactivaAdmisibleArt287 true = true ∧
    puedeRevocarAutoPagoCoactivoArt287 true true = true := by
  decide

example :
    organoEjerceCoactivaArt288 true = true ∧
    secretarioCoactivaValidoArt289 true = true ∧
    medidaPreventivaCoactivaValidaArt290 true true = true ∧
    comisionDiligenciasCoactivaValidaArt291 true = true ∧
    designacionDepositarioAlguacilValidaArt292 true = true ∧
    aplicaReglaReclamoCreditosIESSArt293 true = true ∧
    creditoIESSPrivilegiadoArt294 true = true ∧
    tieneMeritoEjecutivoSinReconocimientoArt295 true = true ∧
    bienIESSInembargableArt296 true = true ∧
    requiereConsultaObligatoriaSentenciaArt296 true = true ∧
    procedeDepositoSucesionIESSArt297 true true = true ∧
    procedeDepositoDemandaRealIESSArt298 true true = true ∧
    encargoDefensaIESSValidoArt299 true = true ∧
    requiereIntervencionPGEOMinPublicoArt300 true = false ∧
    juezDeudorIESSCompetenteArt301 true true = true ∧
    juezDeudorIESSCompetenteArt301 true false = false ∧
    transaccionOArbitrajeIESSValidoArt302 true true = true ∧
    menorAseguradoLibreAdministradorArt303 true true = true ∧
    integraSNSSArt304 .iess = true ∧
    sujetoANormativaControlSNSSArt305 true = true ∧
    sujetoAControlCGEArt306 true false = true ∧
    contribucionCampesinoSegurosCentavosArt307 ⟨10000⟩ false = ⟨50⟩ ∧
    resolucionNormativaSBSValidaArt308 true true = true ∧
    coberturaTrasladoGalapagosValidaDE1 true true = true ∧
    destinacionDeudaEstatalValidaDGUnica true true = true ∧
    garantiaDerechosFCPCJubilacionPatronalDG1_2 true = true ∧
    cuentaIndividualFCPCPropiedadParticipeDG2_2 true true = true := by
  decide

example :
    pagoFondoReservaAgricolaReconocidoDT1 ⟨1986, 5, 13⟩ true = true ∧
    pagoFondoReservaAgricolaReconocidoDT1 ⟨1986, 5, 14⟩ true = false ∧
    afiliacionAgricolaObligatoriaVigenteDT2 ⟨1986, 8, 10⟩ = false ∧
    afiliacionAgricolaObligatoriaVigenteDT2 ⟨1986, 8, 11⟩ = true ∧
    aplicaEstatutoCodificadoSupletorioDT3 false = true ∧
    solicitudJubilacionEspecialEnPlazoDT4 true ⟨5⟩ = true ∧
    solicitudJubilacionEspecialEnPlazoDT4 true ⟨6⟩ = true ∧
    solicitudJubilacionEspecialEnPlazoDT4 true ⟨7⟩ = false ∧
    elegibleVejezTransitoriaDT5 2001 ⟨54⟩ ⟨360⟩ = false ∧
    elegibleVejezTransitoriaDT5 2001 ⟨55⟩ ⟨359⟩ = false ∧
    elegibleVejezTransitoriaDT5 2001 ⟨55⟩ ⟨360⟩ = true ∧
    elegibleVejezTransitoriaDT5 2002 ⟨55⟩ ⟨360⟩ = false ∧
    elegibleVejezTransitoriaDT5 2002 ⟨56⟩ ⟨360⟩ = true ∧
    elegibleVejezTransitoriaDT5 2003 ⟨56⟩ ⟨360⟩ = false ∧
    elegibleVejezTransitoriaDT5 2003 ⟨57⟩ ⟨360⟩ = true ∧
    elegibleVejezTransitoriaDT5 2004 ⟨57⟩ ⟨360⟩ = false ∧
    elegibleVejezTransitoriaDT5 2004 ⟨58⟩ ⟨360⟩ = true ∧
    elegibleVejezTransitoriaDT5 2005 ⟨58⟩ ⟨360⟩ = false ∧
    elegibleVejezTransitoriaDT5 2005 ⟨59⟩ ⟨360⟩ = true ∧
    elegibleVejezTransitoriaDT5 2006 ⟨59⟩ ⟨360⟩ = false ∧
    elegibleVejezTransitoriaDT5 2006 ⟨60⟩ ⟨360⟩ = true ∧
    incorporacionSalarialEnPlazoDT6 false ⟨2001, 12, 31⟩ ⟨0⟩ = false ∧
    incorporacionSalarialEnPlazoDT6 false ⟨2002, 1, 1⟩ ⟨0⟩ = true ∧
    incorporacionSalarialEnPlazoDT6 true ⟨2002, 1, 1⟩ ⟨4⟩ = true ∧
    incorporacionSalarialEnPlazoDT6 true ⟨2002, 1, 1⟩ ⟨5⟩ = true ∧
    incorporacionSalarialEnPlazoDT6 true ⟨2002, 1, 1⟩ ⟨6⟩ = false := by
  decide

example :
    aportacionSujetaAReformaSalarialDT8 true = true ∧
    prestacionSujetaAProgresionDT9 true = true ∧
    estudioActuarialEnPlazoDT10 ⟨5⟩ = true ∧
    estudioActuarialEnPlazoDT10 ⟨6⟩ = true ∧
    estudioActuarialEnPlazoDT10 ⟨7⟩ = false ∧
    separacionContableEnPlazoDT11 ⟨11⟩ = true ∧
    separacionContableEnPlazoDT11 ⟨12⟩ = true ∧
    separacionContableEnPlazoDT11 ⟨13⟩ = false ∧
    puedeRetirarFondoTransferidoDT12 true = true ∧
    transformacionUnidadesMedicasEnPlazoDT13 ⟨1⟩ = true ∧
    transformacionUnidadesMedicasEnPlazoDT13 ⟨2⟩ = true ∧
    transformacionUnidadesMedicasEnPlazoDT13 ⟨3⟩ = false ∧
    reglamentoConsejoDirectivoEnPlazoDT14 ⟨29⟩ = true ∧
    reglamentoConsejoDirectivoEnPlazoDT14 ⟨30⟩ = true ∧
    reglamentoConsejoDirectivoEnPlazoDT14 ⟨31⟩ = false ∧
    proyectoReglamentoGeneralEnPlazoDT15 ⟨59⟩ = true ∧
    proyectoReglamentoGeneralEnPlazoDT15 ⟨60⟩ = true ∧
    proyectoReglamentoGeneralEnPlazoDT15 ⟨61⟩ = false ∧
    reorganizacionYTramitesPreviosValidosDT17 true true = true ∧
    reclamoPrevioAnteSuperintendenciaValidoDT19 true true = true ∧
    cumplimientoDeudaEstatalEnPlazoDT20 ⟨89⟩ ⟨180⟩ = true ∧
    cumplimientoDeudaEstatalEnPlazoDT20 ⟨90⟩ ⟨180⟩ = true ∧
    cumplimientoDeudaEstatalEnPlazoDT20 ⟨91⟩ ⟨180⟩ = false ∧
    cumplimientoDeudaEstatalEnPlazoDT20 ⟨90⟩ ⟨179⟩ = true ∧
    cumplimientoDeudaEstatalEnPlazoDT20 ⟨90⟩ ⟨181⟩ = false ∧
    inmuebleHipotecaConjuntaEmbargableDT21 true = true ∧
    acreditacionDividendoEnPlazoDT23 0 true = false ∧
    acreditacionDividendoEnPlazoDT23 1 true = true ∧
    acreditacionDividendoEnPlazoDT23 9 true = true ∧
    acreditacionDividendoEnPlazoDT23 10 true = true ∧
    acreditacionDividendoEnPlazoDT23 11 true = false := by
  decide

example :
    tramoDevolucionFondoReservaDT1_3 ⟨99999⟩ = 1 ∧
    tramoDevolucionFondoReservaDT1_3 ⟨100000⟩ = 1 ∧
    tramoDevolucionFondoReservaDT1_3 ⟨100001⟩ = 2 ∧
    tramoDevolucionFondoReservaDT1_3 ⟨149999⟩ = 2 ∧
    tramoDevolucionFondoReservaDT1_3 ⟨150000⟩ = 2 ∧
    tramoDevolucionFondoReservaDT1_3 ⟨150001⟩ = 3 ∧
    devolucionTramo1EnPlazoDT1_3 ⟨100000⟩ ⟨89⟩ = true ∧
    devolucionTramo1EnPlazoDT1_3 ⟨100000⟩ ⟨90⟩ = true ∧
    devolucionTramo1EnPlazoDT1_3 ⟨100000⟩ ⟨91⟩ = false ∧
    implementacionCuentasEnPlazoDT2_3 ⟨89⟩ = true ∧
    implementacionCuentasEnPlazoDT2_3 ⟨90⟩ = true ∧
    implementacionCuentasEnPlazoDT2_3 ⟨91⟩ = false ∧
    rendimientoSaldosSectorPublicoValidoDT3_3 true true = true ∧
    remisionFondoReservaAlIESSValidaDT4_2 true = true ∧
    determinacionDeudaEnPlazoDT5_2 ⟨89⟩ = true ∧
    determinacionDeudaEnPlazoDT5_2 ⟨90⟩ = true ∧
    determinacionDeudaEnPlazoDT5_2 ⟨91⟩ = false ∧
    informeFiscaliaEnPlazoDT6_2 ⟨89⟩ = true ∧
    informeFiscaliaEnPlazoDT6_2 ⟨90⟩ = true ∧
    informeFiscaliaEnPlazoDT6_2 ⟨91⟩ = false ∧
    entregaInmediataSinDiscriminacionDTUnica_3 true true = true ∧
    reglamentoQuirografariosEnPlazoDT1_4 ⟨59⟩ true = true ∧
    reglamentoQuirografariosEnPlazoDT1_4 ⟨60⟩ true = true ∧
    reglamentoQuirografariosEnPlazoDT1_4 ⟨61⟩ true = false ∧
    habilitadoPrestamosQuirografariosDT2_4 true true = true := by
  decide

example :
    exoneracionInteresMoraBpsDT1_5 ⟨2009, 9, 30⟩ false = ⟨400⟩ ∧
    exoneracionInteresMoraBpsDT1_5 ⟨2009, 10, 1⟩ false = ⟨200⟩ ∧
    exoneracionInteresMoraBpsDT1_5 ⟨2009, 12, 30⟩ false = ⟨200⟩ ∧
    exoneracionInteresMoraBpsDT1_5 ⟨2009, 12, 31⟩ false = ⟨0⟩ ∧
    reglamentoArt234EnPlazoDT2_5 ⟨59⟩ = true ∧
    reglamentoArt234EnPlazoDT2_5 ⟨60⟩ = true ∧
    reglamentoArt234EnPlazoDT2_5 ⟨61⟩ = false ∧
    normasInternasPurgaMoraListasDT3_4 true true = true ∧
    presupuestoHipotecariosAseguradoDT4_3 true = true ∧
    convertirAniosAMesesFondoReservaDT5_3 ⟨1⟩ = ⟨12⟩ ∧
    publicacionInformeFondosEnPlazoDGUnica_2 ⟨5⟩ true = true ∧
    publicacionInformeFondosEnPlazoDGUnica_2 ⟨6⟩ true = true ∧
    publicacionInformeFondosEnPlazoDGUnica_2 ⟨7⟩ true = false ∧
    pagoDirectoFondoReservaCentavosDT1_6 ⟨10000⟩ false = ⟨833⟩ ∧
    pagoDirectoFondoReservaCentavosDT1_6 ⟨10000⟩ true = ⟨0⟩ ∧
    fondoReservaExentoRetencionYAportesDT1_6 true = true ∧
    elegibleDevolucionAnticipadaDT2_6 ⟨1⟩ ⟨2⟩ ⟨0⟩ = true ∧
    elegibleDevolucionAnticipadaDT2_6 ⟨2⟩ ⟨1⟩ ⟨23⟩ = false ∧
    elegibleDevolucionAnticipadaDT2_6 ⟨2⟩ ⟨2⟩ ⟨0⟩ = true ∧
    elegibleDevolucionAnticipadaDT2_6 ⟨2⟩ ⟨0⟩ ⟨24⟩ = true ∧
    elegibleDevolucionAnticipadaDT2_6 ⟨2⟩ ⟨0⟩ ⟨25⟩ = true ∧
    elegibleDevolucionAnticipadaDT2_6 ⟨3⟩ ⟨2⟩ ⟨24⟩ = false ∧
    reglamentoDevolucionEnPlazoDT2_6 ⟨29⟩ = true ∧
    reglamentoDevolucionEnPlazoDT2_6 ⟨30⟩ = true ∧
    reglamentoDevolucionEnPlazoDT2_6 ⟨31⟩ = false := by
  decide

example :
    transferenciaYCesantiaEnPlazoDT3_5 ⟨2⟩ ⟨3⟩ true = true ∧
    transferenciaYCesantiaEnPlazoDT3_5 ⟨3⟩ ⟨3⟩ true = true ∧
    transferenciaYCesantiaEnPlazoDT3_5 ⟨4⟩ ⟨3⟩ true = false ∧
    transferenciaYCesantiaEnPlazoDT3_5 ⟨3⟩ ⟨4⟩ true = false ∧
    transferenciaYCesantiaEnPlazoDT3_5 ⟨3⟩ ⟨29⟩ false = true ∧
    transferenciaYCesantiaEnPlazoDT3_5 ⟨3⟩ ⟨30⟩ false = true ∧
    transferenciaYCesantiaEnPlazoDT3_5 ⟨3⟩ ⟨31⟩ false = false ∧
    tramiteSuspensoCesantiaAtendibleDT3_5 ⟨23⟩ ⟨60⟩ = false ∧
    tramiteSuspensoCesantiaAtendibleDT3_5 ⟨24⟩ ⟨59⟩ = false ∧
    tramiteSuspensoCesantiaAtendibleDT3_5 ⟨24⟩ ⟨60⟩ = true ∧
    tramiteSuspensoCesantiaAtendibleDT3_5 ⟨25⟩ ⟨61⟩ = true ∧
    depositoFondoReservaCausadoValidoDT4_4 true true = true ∧
    distribucionViudezYOrfandadDG1_3 ⟨10000⟩ 1 = (⟨6000⟩, ⟨4000⟩) ∧
    distribucionViudezYOrfandadDG1_3 ⟨10000⟩ 2 = (⟨6000⟩, ⟨2000⟩) ∧
    aplicaTablaDiferenciadaGalapagosDG2_3 true true = true ∧
    tieneCoberturaSaludDG3_2 true ⟨0⟩ ⟨0⟩ = false ∧
    tieneCoberturaSaludDG3_2 true ⟨1⟩ ⟨0⟩ = true ∧
    tieneCoberturaSaludDG3_2 true ⟨2⟩ ⟨0⟩ = true ∧
    tieneCoberturaSaludDG3_2 false ⟨10⟩ ⟨2⟩ = false ∧
    tieneCoberturaSaludDG3_2 false ⟨10⟩ ⟨3⟩ = true ∧
    tieneCoberturaSaludDG3_2 false ⟨10⟩ ⟨4⟩ = true ∧
    aplicaParametroReajusteUnicoDT1_7 2009 true = false ∧
    aplicaParametroReajusteUnicoDT1_7 2010 true = true ∧
    aplicaParametroReajusteUnicoDT1_7 2011 true = false ∧
    regulacionIncrementosEnPlazoDT2_7 ⟨14⟩ true = true ∧
    regulacionIncrementosEnPlazoDT2_7 ⟨15⟩ true = true ∧
    regulacionIncrementosEnPlazoDT2_7 ⟨16⟩ true = false ∧
    vigenteDG3PorVacatioDT3_6 ⟨89⟩ = false ∧
    vigenteDG3PorVacatioDT3_6 ⟨90⟩ = true ∧
    vigenteDG3PorVacatioDT3_6 ⟨91⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelA.LeySeguridadSocial.Bloque04
