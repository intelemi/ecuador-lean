import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_TransformacionEconomicaDelEcuadorLeyTroleI

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley para la Transformación Económica del Ecuador (Trole I)**
(R.O. 34, Suplemento, 13-03-2000; 148/148 unidades).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - De las 148 unidades del corpus consolidado, `80` se encuentran expresamente derogadas y `1`
    declarada inconstitucional (`art-43`, Resolución TC No. 129, R.O. 128-S, 26-07-2000),
    por lo que esas `81` unidades se clasifican como `.no_operativa` con `funcionesAsociadas := []`.
  - Las `67` unidades vigentes se formalizan íntegramente: régimen mercantil (Arts. 41–42),
    reformas hidrocarburíferas, eléctricas y de telecomunicaciones (Arts. 45–59),
    reforma laboral, unificación salarial y prohibición de indexación (Arts. 91–95),
    reformas tributarias y de cierre contable en USD (Arts. 99–102),
    disposiciones generales de dolarización, desagio, preferencia de depositantes hasta USD 8.000
    y regularización bancaria (DG1–DG17, excluyendo DG9 derogada),
    y disposiciones transitorias y final (DT1–DT20-g, DFU y DT 2000-10 1ª–5ª).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_TransformacionEconomicaDelEcuadorLeyTroleI

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (148/148 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-para-la-transformacion-economica-del-ecuador-ley-trole-i"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 148
  , fechaVigenciaDesde := 20000313
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20"
  , "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30"
  , "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40"
  , "art-41", "art-42", "art-43", "art-44", "art-44-a", "art-45", "art-46", "art-47", "art-48", "art-49"
  , "art-50", "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59"
  , "art-60", "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69"
  , "art-70", "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79"
  , "art-80", "art-81", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87", "art-88", "art-89"
  , "art-90", "art-91", "art-92", "art-93", "art-94", "art-95", "art-96", "art-97", "art-98", "art-99"
  , "art-100", "art-101", "art-102"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta"
  , "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena"
  , "disposicion-general-decima", "disposicion-general-decima-primera", "disposicion-general-decima-segunda"
  , "disposicion-general-decima-tercera", "disposicion-general-decima-cuarta", "disposicion-general-decima-quinta"
  , "disposicion-general-decima-sexta", "disposicion-general-decima-septima"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda"
  , "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta", "disposicion-transitoria-decima-quinta"
  , "disposicion-transitoria-decima-sexta", "disposicion-transitoria-decima-septima", "disposicion-transitoria-decima-octava"
  , "disposicion-transitoria-decima-novena", "disposicion-transitoria-vigesima", "disposicion-transitoria-vigesima-f"
  , "disposicion-transitoria-vigesima-g", "disposicion-final-unica"
  , "disposicion-transitoria-2000-10--primera", "disposicion-transitoria-2000-10--segunda"
  , "disposicion-transitoria-2000-10--tercera", "disposicion-transitoria-2000-10--cuarta"
  , "disposicion-transitoria-2000-10--quinta"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive OperadorHidrocarburosArt46 where
  | petroecuadorDirecto
  | petroecuadorDelegado
  | empresaPrivadaAutorizada
  | empresaNoAutorizada
  deriving DecidableEq, Repr, BEq

inductive EmpresaElectricaArt52 where
  | empresaGeneralFS
  | hidropauteSA
  deriving DecidableEq, Repr, BEq

inductive SectorLaboralArt92 where
  | sectorPrivadoCodigoTrabajo
  | servidorPublicoLOSCCA
  | obreroSectorPublicoCodigoTrabajo
  deriving DecidableEq, Repr, BEq

inductive OrganoFijacionSalarialArt92 where
  | conades
  | ministroTrabajoIPC
  | conarem
  deriving DecidableEq, Repr, BEq

inductive ModalidadPagoMonedaDG3 where
  | dolaresUSD
  | sucresParidad25000
  deriving DecidableEq, Repr, BEq

inductive TipoTributoDG3 where
  | impuestoInternoSRI
  | retencionFuenteIRoIVA
  | tributoComercioExterior
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Arts. 41 - 42: Derecho mercantil
def comercianteObligadoContabilidadArt41 (cumpleRequisitosLRTI : Bool) : Bool :=
  cumpleRequisitosLRTI

def pagoLetraMonedaExtranjeraValidoArt42
    (enMonedaPactada acuerdoPagoMonedaCursoLegal cotizacionAlPago : Bool) : Bool :=
  enMonedaPactada || (acuerdoPagoMonedaCursoLegal && cotizacionAlPago)

-- Arts. 45 - 59: Finanzas Públicas, Hidrocarburos, Electricidad y Telecomunicaciones
def accionistaConDerechoVotoArt45 (esAccionistaConDerechoVoto : Bool) : Bool :=
  esAccionistaConDerechoVoto

def autorizadoDuctoHidrocarburosArt46
    (op : OperadorHidrocarburosArt46) (decretoEjecutivo informeMinistroAPIDIN informePGE : Bool) : Bool :=
  match op with
  | .petroecuadorDirecto => true
  | .petroecuadorDelegado => true
  | .empresaPrivadaAutorizada => decretoEjecutivo && informeMinistroAPIDIN && informePGE
  | .empresaNoAutorizada => false

def procedeTransferenciaDuctoEstadoArt46
    (inversionTotalmenteAmortizada buenEstadoConservacion : Bool) : Bool :=
  inversionTotalmenteAmortizada && buenEstadoConservacion

def tarifaDuctoPrivadoValidaArt47
    (acuerdoUsuarioOperadora fijadaPorMinistroConRentabilidad : Bool) : Bool :=
  acuerdoUsuarioOperadora || fijadaPorMinistroConRentabilidad

def tarifaAmpliacionDuctoArt48
    (acuerdoPartesConAmortizacion aplicaSupletorioArts3y62 : Bool) : Bool :=
  acuerdoPartesConAmortizacion || aplicaSupletorioArts3y62

def accesoCapacidadDuctoPrivadoArt49
    (tieneConvenioPrioritario esCapacidadExcedenteOfertaEstado : Bool) : Bool :=
  tieneConvenioPrioritario || esCapacidadExcedenteOfertaEstado

def regimenPrivadoEmpresaElectricaArt50 (autorizadaYEstablecidaEnPais : Bool) : Bool :=
  autorizadaYEstablecidaEnPais

def topeAccionesTrabajadoresElectricoBpsArt51 : PuntosBase := ⟨1000⟩

def compraAccionesTrabajadoresElectricoValidaArt51
    (esTrabajadorExOJubilado : Bool) (porcentajeCapitalBps : PuntosBase) : Bool :=
  esTrabajadorExOJubilado && decide (porcentajeCapitalBps.valor ≤ topeAccionesTrabajadoresElectricoBpsArt51.valor)

def topeVentaGeneralElectricoBpsArt52 : PuntosBase := ⟨5100⟩
def topeVentaHidropauteBpsArt52 : PuntosBase := ⟨4900⟩
def minAniosCapitalizacionHidropauteArt52 : Anios := ⟨5⟩

def ventaAccionesFondoElectricoValidaArt52
    (emp : EmpresaElectricaArt52) (porcentajeVentaBps : PuntosBase)
    (aniosCapitalizacion : Anios) (procedimientoCompetitivo : Bool) : Bool :=
  if !procedimientoCompetitivo then false
  else match emp with
  | .empresaGeneralFS => decide (porcentajeVentaBps.valor ≤ topeVentaGeneralElectricoBpsArt52.valor)
  | .hidropauteSA =>
      decide (aniosCapitalizacion.valor ≥ minAniosCapitalizacionHidropauteArt52.valor) &&
      decide (porcentajeVentaBps.valor ≤ topeVentaHidropauteBpsArt52.valor)

def clausulaConcesionElectricaValidaArt53
    (controlCalidadYCobertura garantizaRentabilidad tratoTributarioEspecial : Bool) : Bool :=
  controlCalidadYCobertura && !garantizaRentabilidad && !tratoTributarioEspecial

def proteccionCompetenciaCONELECArt54 (atiendeReclamosYLibreCompetencia : Bool) : Bool :=
  atiendeReclamosYLibreCompetencia

def tarifaElectricaEnTopeInternacionalArt55
    (tarifaCentavos topeMercadoInternacionalCentavos : CentavosUSD) : Bool :=
  decide (tarifaCentavos.valor ≤ topeMercadoInternacionalCentavos.valor)

def garantiaLaboralSectorElectricoArt56 (respetaEstabilidadYContratosColectivos : Bool) : Bool :=
  respetaEstabilidadYContratosColectivos

def plazoCapitalizacionElectricoDiasArt57 : Dias := ⟨180⟩
def topeTenenciaConsejoProvincialBpsArt57 : PuntosBase := ⟨500⟩

def capitalizacionAportesElectricosEnPlazoArt57 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoCapitalizacionElectricoDiasArt57.valor)

def tenenciaAccionesConsejoProvincialValidaArt57
    (porcentajeBps : PuntosBase) (informesFavorablesCGEyPGE : Bool) : Bool :=
  decide (porcentajeBps.valor ≤ topeTenenciaConsejoProvincialBpsArt57.valor) || informesFavorablesCGEyPGE

def plazoReglamentoCONATELDiasArt58 : Dias := ⟨180⟩

def reglamentoCONATELEnPlazoArt58 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoReglamentoCONATELDiasArt58.valor)

def cumpleRegimenTelecomunicacionesArt58
    (libreCompetencia inviolabilidadSecreta facturacionTiempoEfectivo : Bool) : Bool :=
  libreCompetencia && inviolabilidadSecreta && facturacionTiempoEfectivo

def plazoCompraTrabajadoresTelecomAniosArt59 : Anios := ⟨5⟩
def topeTrabajadoresPost1995BpsArt59 : PuntosBase := ⟨1000⟩
def topeJubiladosPre1995BpsArt59 : PuntosBase := ⟨250⟩

def compraAccionesTelecomTrabajadorValidaArt59
    (post30Ago1995 : Bool) (aniosDesdeVentaOperador : Anios) (porcentajeBps : PuntosBase) : Bool :=
  if aniosDesdeVentaOperador.valor > plazoCompraTrabajadoresTelecomAniosArt59.valor then false
  else if post30Ago1995 then decide (porcentajeBps.valor ≤ topeTrabajadoresPost1995BpsArt59.valor)
  else decide (porcentajeBps.valor ≤ topeJubiladosPre1995BpsArt59.valor)

-- Arts. 91 - 95: Reformas al Código del Trabajo y Unificación Salarial
def sbuAplicableSectorPrivadoArt91 (sujetoCodigoTrabajoSectorPrivado : Bool) : Bool :=
  sujetoCodigoTrabajoSectorPrivado

def plazoAutoconvocatoriaCONADESDiasArt92 : Dias := ⟨5⟩

def plazoAutoconvocatoriaCONADESValidoArt92 (diasHabiles : Dias) : Bool :=
  decide (diasHabiles.valor ≤ plazoAutoconvocatoriaCONADESDiasArt92.valor)

def organoFijacionSalarialArt92
    (sector : SectorLaboralArt92) (huboConsensoCONADES : Bool) : OrganoFijacionSalarialArt92 :=
  match sector with
  | .sectorPrivadoCodigoTrabajo => if huboConsensoCONADES then .conades else .ministroTrabajoIPC
  | .servidorPublicoLOSCCA => .conarem
  | .obreroSectorPublicoCodigoTrabajo => .conarem

def esValidaClausulaSinIndexacionArt93 (indexadaAlSBUoSalarioSectorial : Bool) : Bool :=
  !indexadaAlSBUoSalarioSectorial

def sumaComponentesCongeladosSucresArt94 : Nat := 1000000
def tramoAnualIncorporacionSucresArt94 : Nat := 200000
def smvgReferencialSucresArt94 : Nat := 100000
def anioInicioIncorporacionArt94 : Nat := 2001
def anioFinIncorporacionArt94 : Nat := 2005

def remanenteComponentesSalarialesArt94 (anio : Nat) : Nat :=
  if anio < anioInicioIncorporacionArt94 then sumaComponentesCongeladosSucresArt94
  else if anio ≥ anioFinIncorporacionArt94 then 0
  else
    let pasos := anio - anioInicioIncorporacionArt94 + 1
    sumaComponentesCongeladosSucresArt94 - pasos * tramoAnualIncorporacionSucresArt94

def smvgReferencialArt94 : Nat := smvgReferencialSucresArt94

def prevaleceContratoColectivoArt95
    (contratoColectivoVigente contieneDisposicionContraria pactoContrario : Bool) : Bool :=
  contratoColectivoVigente && contieneDisposicionContraria && !pactoContrario

-- Arts. 99 - 102: Reformas varias, derogatorias y CRM
def porcentajeSRILey97BpsArt99 : PuntosBase := ⟨150⟩
def anioInicioSRIArt99 : Nat := 1999
def anioFinSRIArt99 : Nat := 2005

def devolucionIVAConvenioArt99
    (fondoConvenioOCreditoMultilateral registradoEnSRI : Bool) : Bool :=
  fondoConvenioOCreditoMultilateral && registradoEnSRI

def participacionSRIEnAnioArt99 (anio : Nat) : PuntosBase :=
  if anioInicioSRIArt99 ≤ anio && anio ≤ anioFinSRIArt99 then porcentajeSRILey97BpsArt99
  else ⟨0⟩

def topeAhorroICC_SucresArt100 : Nat := 3000000
def plazoAnualizacionICC_DiasArt100 : Dias := ⟨30⟩

def aplicaReglaAnualizada30DiasICCArt100 (saldoAhorroSucres : Nat) : Bool :=
  decide (saldoAhorroSucres ≤ topeAhorroICC_SucresArt100)

def baseDiasCalculoICCArt100 (saldoAhorroSucres : Nat) : Dias :=
  if aplicaReglaAnualizada30DiasICCArt100 saldoAhorroSucres then plazoAnualizacionICC_DiasArt100
  else ⟨360⟩

def restitucionRentasCRMArt102 (transferenciaDirectaIFI : Bool) : Bool :=
  transferenciaDirectaIFI

-- Disposiciones Generales Vigentes (DG1 - DG8, DG10 - DG17)
def paridadSucrePorDolar : Nat := 25000

def contabilidadEnDolaresDG1 (expresadaEnUSD : Bool) : Bool :=
  expresadaEnUSD

def pagoContratoEstadoSucresEquivalentesDG2
    (montoUSD : DolaresUSD) (modalidad : ModalidadPagoMonedaDG3) : Nat :=
  match modalidad with
  | .dolaresUSD => montoUSD.valor
  | .sucresParidad25000 => montoUSD.valor * paridadSucrePorDolar

def pagoTributoEnMonedaValidaDG3
    (tributo : TipoTributoDG3) (modalidad : ModalidadPagoMonedaDG3) : Bool :=
  match tributo with
  | .tributoComercioExterior => modalidad == .dolaresUSD
  | _ => true

def desagioSinNovacionNiTributosDG4 (pierdeCalidadEjecutiva cobraTributo : Bool) : Bool :=
  !pierdeCalidadEjecutiva && !cobraTributo

def fechaCorteContratosSucresDG5 : FechaCalendario := ⟨2000, 1, 11⟩

def conversionObligacionSucresADolaresDG5
    (fechaContrato : FechaCalendario) (montoSucres : Nat) : Nat :=
  if fechaLe fechaCorteContratosSucresDG5 fechaContrato then montoSucres / paridadSucrePorDolar
  else montoSucres

def tasaInteresPactadaEnDolaresDG6 (enDolaresUSD : Bool) : Bool :=
  enDolaresUSD

def plazoIndicesINECContratoDiasDG7 : Dias := ⟨30⟩

def indicesINECOportunosDG7 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoIndicesINECContratoDiasDG7.valor)

def habilitadoPrivatizacionDG8 (exDirectivoIFISaneadaConAGD : Bool) : Bool :=
  !exDirectivoIFISaneadaConAGD

def topePreferenciaDepositanteUSD_DG10 : DolaresUSD := ⟨8000⟩

def montoPreferenteLiquidacionIFI_DG10 (depositoConsolidado : DolaresUSD) : DolaresUSD :=
  ⟨min depositoConsolidado.valor topePreferenciaDepositanteUSD_DG10.valor⟩

def fechaTopeIndexacionAnteriorDG11 : FechaCalendario := ⟨2000, 1, 10⟩

def permitidaClausulaIndexacionDG11
    (esContratacionPublicaOConsultoria : Bool) (fechaAjuste : FechaCalendario) : Bool :=
  esContratacionPublicaOConsultoria || fechaLe fechaAjuste fechaTopeIndexacionAnteriorDG11

def normaIFIExigibleDG12 (publicadaPreviamenteEnRO : Bool) : Bool :=
  publicadaPreviamenteEnRO

def prohibidaCongelacionDepositosDG13 (congelaDepositos : Bool) : Bool :=
  !congelaDepositos

def garantiaParticipacionAmazonicaDG14 (respetaLeyesEspeciales : Bool) : Bool :=
  respetaLeyesEspeciales

def limiteVentaCapitalTotalDG15 (porcentajeCapitalTotalBps : PuntosBase) : Bool :=
  decide (porcentajeCapitalTotalBps.valor ≤ topeVentaGeneralElectricoBpsArt52.valor)

def topeDeficienciaPatrimonioRegularizacionBpsDG16 : PuntosBase := ⟨8000⟩
def plazoMaxAmpliacionRegularizacionAniosDG16 : Anios := ⟨3⟩
def plazoSubsanacionDeficienciaMayorDiasDG16 : Dias := ⟨90⟩
def umbralComisionAuditoraBpsDG16 : PuntosBase := ⟨900⟩
def plazoInformeAuditoraDiasDG16 : Dias := ⟨90⟩

def plazoMaxRegularizacionIFIDiasDG16
    (deficienciaPatrimonioBps : PuntosBase) (aniosAmpliados : Anios) (diasSubsanacion : Dias)
    (incumplioTotalmente : Bool) : Bool :=
  if incumplioTotalmente then false
  else if deficienciaPatrimonioBps.valor ≤ topeDeficienciaPatrimonioRegularizacionBpsDG16.valor then
    decide (aniosAmpliados.valor ≤ plazoMaxAmpliacionRegularizacionAniosDG16.valor)
  else
    aniosAmpliados.valor == 0 && decide (diasSubsanacion.valor ≤ plazoSubsanacionDeficienciaMayorDiasDG16.valor)

def requiereComisionAuditoraIFIDG16
    (patrimonioTecnicoBps : PuntosBase) (diasInforme : Dias) : Bool :=
  decide (patrimonioTecnicoBps.valor < umbralComisionAuditoraBpsDG16.valor) &&
  decide (diasInforme.valor ≤ plazoInformeAuditoraDiasDG16.valor)

def umbralDeficienciaRemocionDirectorioBpsDG17 : PuntosBase := ⟨5000⟩

def procedeRemocionDirectorioIFIDG17
    (deficienciaPatrimonioBps : PuntosBase) (infraccionLegal indicioDelitoOFalsedad : Bool) : Bool :=
  decide (deficienciaPatrimonioBps.valor > umbralDeficienciaRemocionDirectorioBpsDG17.valor) ||
  infraccionLegal || indicioDelitoOFalsedad

-- Disposiciones Transitorias, Final y Disposiciones Transitorias Ley 2000-10
def conversionOfertaPrecontractualDT1 (ofertaSucres : Nat) : DolaresUSD :=
  ⟨ofertaSucres / paridadSucrePorDolar⟩

def declaracionIR1999EnSucresDT2 (periodoMayoDiciembre1999 : Bool) : Bool :=
  periodoMayoDiciembre1999

def creditoTributarioIVADolarizadoDT3 (saldoSucres : Nat) : DolaresUSD :=
  ⟨saldoSucres / paridadSucrePorDolar⟩

def competenciaSaneamientoAGDDT4 (enReestructuracionOSaneamiento : Bool) : Bool :=
  enReestructuracionOSaneamiento

def topeOperacionExteriorGrupoDT5 (montoActual montoRegistradoVigencia : DolaresUSD) : Bool :=
  decide (montoActual.valor ≤ montoRegistradoVigencia.valor)

def plazoContratacionAuditoriasDiasDT6 : Dias := ⟨60⟩
def retrospectivaAuditoriasAniosDT6 : Anios := ⟨15⟩

def auditoriaInternacionalValidaDT6 (diasContratacion : Dias) (aniosRetrospectivos : Anios) : Bool :=
  decide (diasContratacion.valor ≤ plazoContratacionAuditoriasDiasDT6.valor) &&
  decide (aniosRetrospectivos.valor ≥ retrospectivaAuditoriasAniosDT6.valor)

def porcentajeTarifaNotarial2000BpsDT7 : PuntosBase := ⟨2500⟩

def tarifaNotarialCapitalizacion2000DT7
    (anioActo : Nat) (tarifaNormal : CentavosUSD) : CentavosUSD :=
  if anioActo == 2000 then ⟨aplicarPuntosBase tarifaNormal.valor porcentajeTarifaNotarial2000BpsDT7⟩
  else tarifaNormal

def funcionamientoTransitorioCONADESDT8 (reestructuradoCONADES : Bool) : Bool :=
  !reestructuradoCONADES

def ambitoExclusivoPrivadoDT9 (sector : SectorLaboralArt92) : Bool :=
  sector == .sectorPrivadoCodigoTrabajo

def plazoResolucionTasasDiasDT10 : Dias := ⟨360⟩
def recargoPuntosAcreedorNoFinancieroBpsDT10 : PuntosBase := ⟨500⟩

def tasaMaximaAcreedorNoFinancieroDT10
    (vinculadoSFN : Bool) (tasaMaxSFNBps : PuntosBase) (diasVigencia : Dias) : PuntosBase :=
  if vinculadoSFN || diasVigencia.valor > plazoResolucionTasasDiasDT10.valor then tasaMaxSFNBps
  else ⟨tasaMaxSFNBps.valor + recargoPuntosAcreedorNoFinancieroBpsDT10.valor⟩

def plazoBaseCanjeSucresDiasDT11 : Dias := ⟨180⟩
def plazoAmpliadoCanjeSucresDiasDT11 : Dias := ⟨360⟩

def enPlazoCanjeSucresDT11 (diasDesdeVigencia : Dias) (ampliadoPorDecreto : Bool) : Bool :=
  if ampliadoPorDecreto then decide (diasDesdeVigencia.valor ≤ plazoAmpliadoCanjeSucresDiasDT11.valor)
  else decide (diasDesdeVigencia.valor ≤ plazoBaseCanjeSucresDiasDT11.valor)

def plazoRetiroNuevosSucresDiasDT12 : Dias := ⟨180⟩

def enPlazoRetiroNuevosSucresDT12 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoRetiroNuevosSucresDiasDT12.valor)

def plazoPublicacionNormaPreviaDiasDT13 : Dias := ⟨30⟩

def normaPreviaExigibleDT13 (publicadaEnRO : Bool) (diasDesdeVigencia : Dias) : Bool :=
  publicadaEnRO && decide (diasDesdeVigencia.valor ≤ plazoPublicacionNormaPreviaDiasDT13.valor)

def topeInmovilizacionAniosDT15 : Anios := ⟨10⟩
def fechaCorteINNFADT15 : FechaCalendario := ⟨2003, 12, 31⟩
def aniosPromedioPartidaDT15 : Nat := 3

def depositoInmovilizadoVaAINNFADT15
    (fecha : FechaCalendario) (aniosInmovilizado : Anios) : Bool :=
  fechaLe fecha fechaCorteINNFADT15 &&
  decide (aniosInmovilizado.valor > topeInmovilizacionAniosDT15.valor)

def partidaMinimaINNFADT15 (rendimiento3UltimosAnios : CentavosUSD) (partidaPGE : CentavosUSD) : Bool :=
  decide (partidaPGE.valor ≥ rendimiento3UltimosAnios.valor / aniosPromedioPartidaDT15)

def plazoJointVentureDiasDT16 : Dias := ⟨45⟩

def enPlazoJointVentureDT16 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoJointVentureDiasDT16.valor)

def compensacionPresupuestariaDT17 (presupuestado recaudado : CentavosUSD) : CentavosUSD :=
  ⟨presupuestado.valor - min presupuestado.valor recaudado.valor⟩

def diferenciaFondoSaludBpsDT19 : PuntosBase := ⟨578⟩
def tasaDesagioFondoSaludBpsDT19 : PuntosBase := ⟨935⟩
def tasaRendimientoBEMS_BpsDT19 : PuntosBase := ⟨1200⟩

def aporteFondoSaludMSP_DT19 (capitalBEMS : CentavosUSD) (porDiferenciaDesde935 : Bool) : CentavosUSD :=
  let bps :=
    if porDiferenciaDesde935 then tasaRendimientoBEMS_BpsDT19.valor - tasaDesagioFondoSaludBpsDT19.valor
    else diferenciaFondoSaludBpsDT19.valor
  ⟨aplicarPuntosBase capitalBEMS.valor ⟨bps⟩⟩

def plazoAdecuacionPresupuestoDiasDT20 : Dias := ⟨30⟩

def adecuacionPresupuestariaEnPlazoDT20 (diasDesdeExpedicion : Dias) : Bool :=
  decide (diasDesdeExpedicion.valor ≤ plazoAdecuacionPresupuestoDiasDT20.valor)

def facultadIncrementoCONADES2000DT20F (anio : Nat) : Bool :=
  anio == 2000

def vigenciaAumentoJunio2000DT20G (fecha : FechaCalendario) : Bool :=
  fechaLe ⟨2000, 6, 1⟩ fecha

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaRO fechaActual

def plazoReliquidacionArt15DiasDT2000_1 : Dias := ⟨60⟩
def plazoProcedimientoArt96DiasDT2000_1 : Dias := ⟨30⟩

def enPlazoProcedimientosSB_DT2000_1
    (diasArt15 diasArt96 : Dias) (generaNuevosInteresesSobreIntereses : Bool) : Bool :=
  !generaNuevosInteresesSobreIntereses &&
  decide (diasArt15.valor ≤ plazoReliquidacionArt15DiasDT2000_1.valor) &&
  decide (diasArt96.valor ≤ plazoProcedimientoArt96DiasDT2000_1.valor)

def obligadaReprogramacionSimultaneaDT2000_2
    (empresaComercialNoVinculadaSFN reprogramoSusPasivos : Bool) : Bool :=
  empresaComercialNoVinculadaSFN && reprogramoSusPasivos

def publicacionTrimestralReprogramacionDT2000_3 (publicadaEnRO : Bool) : Bool :=
  publicadaEnRO

def plazoMaximoDesagioDiasDT2000_4 : Dias := ⟨60⟩

def enPlazoTasasDesagioDT2000_4 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoMaximoDesagioDiasDT2000_4.valor)

def esReprogramacionPasivosCapXIIIDT2000_5 (refinanciamientoOReestructuracion : Bool) : Bool :=
  refinanciamientoOReestructuracion

-- ============================================================================
-- 4. Clasificación exhaustiva 148/148
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-5", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-6", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-7", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-8", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-9", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-10", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-11", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-12", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-13", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-14", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-15", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-16", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-17", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-18", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-19", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-20", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-21", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-22", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-23", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-24", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-25", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-26", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-27", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-28", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-29", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-30", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-31", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-32", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-33", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-34", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-35", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-36", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-37", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-38", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-39", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-40", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-41", categoria := .regla_determinista
    , resumen := "Obligación del comerciante de llevar contabilidad conforme a la Ley de Régimen Tributario Interno."
    , funcionesAsociadas := ["comercianteObligadoContabilidadArt41"] }
  , { unidadId := "art-42", categoria := .regla_derrotable
    , resumen := "Pago de letra de cambio en moneda extranjera pactada, salvo acuerdo de pago en moneda de curso legal a cotización vigente."
    , funcionesAsociadas := ["pagoLetraMonedaExtranjeraValidoArt42"] }
  , { unidadId := "art-43", categoria := .no_operativa
    , resumen := "Artículo declarado inconstitucional mediante Resolución del Tribunal Constitucional No. 129 (R.O. 128-S, 26-07-2000)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-44", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-44-a", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-45", categoria := .regla_determinista
    , resumen := "Reforma de la Octava Transitoria y Disposición Final Primera (derecho a voto) de la Ley para la Reforma de las Finanzas Públicas."
    , funcionesAsociadas := ["accionistaConDerechoVotoArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista
    , resumen := "Sustitución del Art. 3 de la Ley de Hidrocarburos: transporte por ductos privados con autorización ejecutiva, normas API/DIN y reversión al Estado tras amortización."
    , funcionesAsociadas := ["autorizadoDuctoHidrocarburosArt46", "procedeTransferenciaDuctoEstadoArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista
    , resumen := "Fijación de tarifas en ductos principales privados por acuerdo de partes o por el Ministro del ramo en capacidad excedente."
    , funcionesAsociadas := ["tarifaDuctoPrivadoValidaArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista
    , resumen := "Acuerdo de tarifas y margen de amortización en ampliaciones de ductos principales privados."
    , funcionesAsociadas := ["tarifaAmpliacionDuctoArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista
    , resumen := "Derecho prioritario de acceso de usuarios con convenio y derecho preferente del Estado sobre capacidad excedente en ductos privados."
    , funcionesAsociadas := ["accesoCapacidadDuctoPrivadoArt49"] }
  , { unidadId := "art-50", categoria := .regla_determinista
    , resumen := "Sujeción de empresas de generación, transmisión y distribución eléctrica al régimen de derecho privado."
    , funcionesAsociadas := ["regimenPrivadoEmpresaElectricaArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista
    , resumen := "Participación privada en empresas eléctricas y derecho de trabajadores y jubilados a adquirir hasta el 10 % del capital suscrito."
    , funcionesAsociadas := ["compraAccionesTrabajadoresElectricoValidaArt51"] }
  , { unidadId := "art-52", categoria := .regla_derrotable
    , resumen := "Venta por el Fondo de Solidaridad de hasta 51 % de acciones eléctricas por concurso competitivo, salvo Hidropaute S.A. (mín. 5 años y hasta 49 %)."
    , funcionesAsociadas := ["ventaAccionesFondoElectricoValidaArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista
    , resumen := "Control de calidad en contratos de concesión eléctrica y prohibición estatal de garantizar rentabilidad o dar régimen tributario especial."
    , funcionesAsociadas := ["clausulaConcesionElectricaValidaArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista
    , resumen := "Competencia del regulador eléctrico (CONELEC) en libre competencia y mecanismos de reclamación de consumidores."
    , funcionesAsociadas := ["proteccionCompetenciaCONELECArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista
    , resumen := "Tope de tarifas eléctricas reflejando costos reales y sin exceder las del mercado internacional."
    , funcionesAsociadas := ["tarifaElectricaEnTopeInternacionalArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista
    , resumen := "Garantía de derechos laborales, estabilidad e incorporación preferente a CONELEC/CENACE de trabajadores del sector eléctrico."
    , funcionesAsociadas := ["garantiaLaboralSectorElectricoArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista
    , resumen := "Capitalización de aportes seccionales en distribuidoras eléctricas en 180 días y límite del 5 % para Consejos Provinciales."
    , funcionesAsociadas := ["capitalizacionAportesElectricosEnPlazoArt57", "tenenciaAccionesConsejoProvincialValidaArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista
    , resumen := "Régimen de libre competencia en telecomunicaciones, reglamento CONATEL en 180 días, titularidad de Cuenca y secreto/facturación efectiva."
    , funcionesAsociadas := ["reglamentoCONATELEnPlazoArt58", "cumpleRegimenTelecomunicacionesArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista
    , resumen := "Venta hasta 51 % en telecomunicaciones y adquisición por trabajadores en 5 años (10 % post 30-08-1995; 2,5 % pre 30-08-1995)."
    , funcionesAsociadas := ["compraAccionesTelecomTrabajadorValidaArt59"] }
  , { unidadId := "art-60", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-61", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-62", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-63", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-64", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-65", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-66", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-67", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-68", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-69", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-70", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-71", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-72", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-73", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-74", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-75", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-76", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-77", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-78", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-79", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-80", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-81", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-82", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-83", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-84", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente (Mandato 8).", funcionesAsociadas := [] }
  , { unidadId := "art-85", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente (Mandato 8).", funcionesAsociadas := [] }
  , { unidadId := "art-86", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente (Mandato 8).", funcionesAsociadas := [] }
  , { unidadId := "art-87", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente (Mandato 8).", funcionesAsociadas := [] }
  , { unidadId := "art-88", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente (Mandato 8).", funcionesAsociadas := [] }
  , { unidadId := "art-89", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente (Mandato 8).", funcionesAsociadas := [] }
  , { unidadId := "art-90", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente (Mandato 8).", funcionesAsociadas := [] }
  , { unidadId := "art-91", categoria := .definicion
    , resumen := "Definición de Remuneración Unificada y competencia anual del CONADES exclusiva para el sector privado."
    , funcionesAsociadas := ["sbuAplicableSectorPrivadoArt91"] }
  , { unidadId := "art-92", categoria := .regla_determinista
    , resumen := "Composición del CONADES, autoconvocatoria en 5 días hábiles, fijación ministerial por IPC y competencia del CONAREM en el sector público."
    , funcionesAsociadas := ["plazoAutoconvocatoriaCONADESValidoArt92", "organoFijacionSalarialArt92"] }
  , { unidadId := "art-93", categoria := .regla_determinista
    , resumen := "Prohibición absoluta de indexar ingresos públicos o privados al SBU o salario sectorial unificado."
    , funcionesAsociadas := ["esValidaClausulaSinIndexacionArt93"] }
  , { unidadId := "art-94", categoria := .regla_determinista
    , resumen := "Unificación salarial escalonada 2001–2005 (200.000 sucres/año de 1.000.000 sucres congelados) y SMVG referencial de 100.000 sucres."
    , funcionesAsociadas := ["remanenteComponentesSalarialesArt94", "smvgReferencialArt94"] }
  , { unidadId := "art-95", categoria := .regla_derrotable
    , resumen := "Obligatoriedad de las reformas al Código del Trabajo salvo estipulación contraria en contratos colectivos vigentes."
    , funcionesAsociadas := ["prevaleceContratoColectivoArt95"] }
  , { unidadId := "art-96", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-97", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-98", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-99", categoria := .regla_determinista
    , resumen := "Devolución de IVA en convenios internacionales/multilaterales registrados en el SRI y participación SRI del 1,5 % (1999–2005)."
    , funcionesAsociadas := ["devolucionIVAConvenioArt99", "participacionSRIEnAnioArt99"] }
  , { unidadId := "art-100", categoria := .regla_determinista
    , resumen := "Derogatorias expresas y regla vigente del literal n) sobre anualización a 30 días en libretas de ahorro hasta 3.000.000 sucres."
    , funcionesAsociadas := ["aplicaReglaAnualizada30DiasICCArt100", "baseDiasCalculoICCArt100"] }
  , { unidadId := "art-101", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-102", categoria := .regla_determinista
    , resumen := "Restitución obligatoria de rentas al Centro de Rehabilitación de Manabí (CRM) y entrega directa por instituciones recaudadoras."
    , funcionesAsociadas := ["restitucionRentasCRMArt102"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista
    , resumen := "Obligación de llevar contabilidad y expresar el capital en dólares de los Estados Unidos de América."
    , funcionesAsociadas := ["contabilidadEnDolaresDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista
    , resumen := "Pacto obligatorio en dólares USD de contratos estatales, pagaderos en dólares o sucres a S/. 25.000."
    , funcionesAsociadas := ["pagoContratoEstadoSucresEquivalentesDG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista
    , resumen := "Declaraciones SRI y retenciones en USD; pago en USD o sucres; comercio exterior exclusivamente en USD."
    , funcionesAsociadas := ["pagoTributoEnMonedaValidaDG3"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista
    , resumen := "Desagio y conversión a dólares sin nuevos títulos, sin novación y exentos de todo tributo."
    , funcionesAsociadas := ["desagioSinNovacionNiTributosDG4"] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista
    , resumen := "Pago en dólares o sucres equivalentes a S/. 25.000/USD para obligaciones contraídas desde el 11-01-2000."
    , funcionesAsociadas := ["conversionObligacionSucresADolaresDG5"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_determinista
    , resumen := "Pacto exclusivo de tasas de interés en dólares USD en operaciones civiles y mercantiles."
    , funcionesAsociadas := ["tasaInteresPactadaEnDolaresDG6"] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_determinista
    , resumen := "Readecuación de contratos de obra, consultoría, suministros y servicios con índices INEC a 30 días y dolarización."
    , funcionesAsociadas := ["indicesINECOportunosDG7"] }
  , { unidadId := "disposicion-general-octava", categoria := .regla_determinista
    , resumen := "Inhabilitación en privatizaciones de ex-directivos de entidades financieras saneadas con recursos de la AGD."
    , funcionesAsociadas := ["habilitadoPrivatizacionDG8"] }
  , { unidadId := "disposicion-general-novena", categoria := .no_operativa, resumen := "Disposición derogada sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima", categoria := .regla_determinista
    , resumen := "Derecho de preferencia de personas naturales depositantes en liquidación de IFIs hasta el equivalente a USD 8.000 consolidados."
    , funcionesAsociadas := ["montoPreferenteLiquidacionIFI_DG10"] }
  , { unidadId := "disposicion-general-decima-primera", categoria := .regla_derrotable
    , resumen := "Derogación general de indexación de deudas salvo Contratación Pública y Consultoría, con ajuste límite al 10-01-2000."
    , funcionesAsociadas := ["permitidaClausulaIndexacionDG11"] }
  , { unidadId := "disposicion-general-decima-segunda", categoria := .regla_determinista
    , resumen := "Requisito de publicación previa en el Registro Oficial para la vigencia y exigibilidad de toda norma sobre IFIs."
    , funcionesAsociadas := ["normaIFIExigibleDG12"] }
  , { unidadId := "disposicion-general-decima-tercera", categoria := .regla_determinista
    , resumen := "Prohibición de congelación de depósitos en bancos, administradoras de fondos e instituciones financieras."
    , funcionesAsociadas := ["prohibidaCongelacionDepositosDG13"] }
  , { unidadId := "disposicion-general-decima-cuarta", categoria := .regla_determinista
    , resumen := "Garantía de beneficios y participaciones petroleras de la Región Amazónica conforme a leyes especiales."
    , funcionesAsociadas := ["garantiaParticipacionAmazonicaDG14"] }
  , { unidadId := "disposicion-general-decima-quinta", categoria := .regla_determinista
    , resumen := "Aclaración interpretativa del límite del 51 % del Art. 52 respecto del capital social total de la empresa."
    , funcionesAsociadas := ["limiteVentaCapitalTotalDG15"] }
  , { unidadId := "disposicion-general-decima-sexta", categoria := .regla_determinista
    , resumen := "Ampliación hasta 3 años si deficiencia patrimonial ≤ 80 %, subsanación en 90 días si > 80 %, y Comisión Auditora en 90 días si patrimonio < 9 %."
    , funcionesAsociadas := ["plazoMaxRegularizacionIFIDiasDG16", "requiereComisionAuditoraIFIDG16"] }
  , { unidadId := "disposicion-general-decima-septima", categoria := .regla_determinista
    , resumen := "Remoción del Directorio de IFI ante deficiencia patrimonial > 50 %, infracciones legales o indicios delictivos/falsedad."
    , funcionesAsociadas := ["procedeRemocionDirectorioIFIDG17"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista
    , resumen := "Presentación y conversión a dólares USD en procedimientos precontractuales del Estado iniciados previamente."
    , funcionesAsociadas := ["conversionOfertaPrecontractualDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista
    , resumen := "Declaración del impuesto a la renta 1999 en sucres sobre período mayo–diciembre 1999, pagadera también en USD."
    , funcionesAsociadas := ["declaracionIR1999EnSucresDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista
    , resumen := "Conversión a USD de saldos de crédito tributario IVA de sucres dividiendo para S/. 25.000."
    , funcionesAsociadas := ["creditoTributarioIVADolarizadoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista
    , resumen := "Continuidad de competencias de SB, BCE y AGD en instituciones sometidas a reestructuración o saneamiento."
    , funcionesAsociadas := ["competenciaSaneamientoAGDDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista
    , resumen := "Límite de operaciones de bancos cabeza de grupo por cuenta de IFIs del exterior hasta el monto registrado a la vigencia."
    , funcionesAsociadas := ["topeOperacionExteriorGrupoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista
    , resumen := "Contratación en 60 días de auditorías internacionales retrospectivas de 15 años a BCE, IFIs en saneamiento y SB."
    , funcionesAsociadas := ["auditoriaInternacionalValidaDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista
    , resumen := "Conversión contable según NEC y reducción al 25 % de tarifas notariales y registrales en año 2000 para capitalización."
    , funcionesAsociadas := ["tarifaNotarialCapitalizacion2000DT7"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista
    , resumen := "Continuidad operativa del CONADES con reglamento y miembros actuales hasta su reestructuración."
    , funcionesAsociadas := ["funcionamientoTransitorioCONADESDT8"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista
    , resumen := "Aplicación exclusiva de reformas laborales al sector privado y competencia exclusiva del CONAREM en el sector público."
    , funcionesAsociadas := ["ambitoExclusivoPrivadoDT9"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista
    , resumen := "Fijación trimestral de tasa por SB durante 360 días y margen de +5 puntos para acreedores no vinculados al SFN."
    , funcionesAsociadas := ["tasaMaximaAcreedorNoFinancieroDT10"] }
  , { unidadId := "disposicion-transitoria-decima-primera", categoria := .regla_determinista
    , resumen := "Canje de billetes sucres por dólares USD en el BCE durante 180 días, ampliable hasta 180 días adicionales."
    , funcionesAsociadas := ["enPlazoCanjeSucresDT11"] }
  , { unidadId := "disposicion-transitoria-decima-segunda", categoria := .regla_determinista
    , resumen := "Obligación del BCE de retirar nuevos sucres emitidos desde el 10-01-2000 en plazo máximo de 180 días."
    , funcionesAsociadas := ["enPlazoRetiroNuevosSucresDT12"] }
  , { unidadId := "disposicion-transitoria-decima-tercera", categoria := .regla_determinista
    , resumen := "Plazo de 30 días para publicar en el R.O. normas financieras previas so pena de reputarse inexistentes."
    , funcionesAsociadas := ["normaPreviaExigibleDT13"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta", categoria := .no_operativa, resumen := "Disposición derogada sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-quinta", categoria := .regla_determinista
    , resumen := "Acreditación al INNFA de depósitos inmovilizados > 10 años hasta 31-12-2003 y partida presupuestaria desde 2004 ≥ promedio de 3 años."
    , funcionesAsociadas := ["depositoInmovilizadoVaAINNFADT15", "partidaMinimaINNFADT15"] }
  , { unidadId := "disposicion-transitoria-decima-sexta", categoria := .regla_determinista
    , resumen := "Plazo máximo de 45 días para viabilizar contratos de gestión compartida (Joint Ventures) petroleros."
    , funcionesAsociadas := ["enPlazoJointVentureDT16"] }
  , { unidadId := "disposicion-transitoria-decima-septima", categoria := .regla_determinista
    , resumen := "Compensación presupuestaria por el Ministerio de Finanzas a SENACYT, CGE y PGE ante mermas por el Art. 83."
    , funcionesAsociadas := ["compensacionPresupuestariaDT17"] }
  , { unidadId := "disposicion-transitoria-decima-octava", categoria := .no_operativa, resumen := "Disposición derogada sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-novena", categoria := .regla_determinista
    , resumen := "Transferencia del diferencial de tasas BEMS/MINIBEMS (5,78 % y entre 9,35 % y 12 %) al Fondo de Salud del MSP."
    , funcionesAsociadas := ["aporteFondoSaludMSP_DT19"] }
  , { unidadId := "disposicion-transitoria-vigesima", categoria := .regla_determinista
    , resumen := "Plazo de 30 días para adecuar el Presupuesto General del Estado al nuevo modelo económico."
    , funcionesAsociadas := ["adecuacionPresupuestariaEnPlazoDT20"] }
  , { unidadId := "disposicion-transitoria-vigesima-f", categoria := .regla_determinista
    , resumen := "Facultad excepcional del CONADES durante el año 2000 para decretar incrementos salariales de recuperación adquisitiva."
    , funcionesAsociadas := ["facultadIncrementoCONADES2000DT20F"] }
  , { unidadId := "disposicion-transitoria-vigesima-g", categoria := .regla_determinista
    , resumen := "Vigencia retroactiva al 01-06-2000 de los aumentos salariales resueltos por CONADES en junio de 2000."
    , funcionesAsociadas := ["vigenciaAumentoJunio2000DT20G"] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de la publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  , { unidadId := "disposicion-transitoria-2000-10--primera", categoria := .regla_determinista
    , resumen := "Plazos de 60 días (Art. 15) y 30 días (Art. 96) para procedimientos SB sin anatocismo sobre intereses reprogramados."
    , funcionesAsociadas := ["enPlazoProcedimientosSB_DT2000_1"] }
  , { unidadId := "disposicion-transitoria-2000-10--segunda", categoria := .regla_determinista
    , resumen := "Reprogramación simultánea obligatoria a clientes por empresas comerciales que reprogramen pasivos con el sistema financiero."
    , funcionesAsociadas := ["obligadaReprogramacionSimultaneaDT2000_2"] }
  , { unidadId := "disposicion-transitoria-2000-10--tercera", categoria := .regla_determinista
    , resumen := "Publicación trimestral en el Registro Oficial por SB y SC de quienes hayan reprogramado sus pasivos."
    , funcionesAsociadas := ["publicacionTrimestralReprogramacionDT2000_3"] }
  , { unidadId := "disposicion-transitoria-2000-10--cuarta", categoria := .regla_determinista
    , resumen := "Plazo máximo de 60 días para vigencia de las tasas de desagio del Art. 10."
    , funcionesAsociadas := ["enPlazoTasasDesagioDT2000_4"] }
  , { unidadId := "disposicion-transitoria-2000-10--quinta", categoria := .definicion
    , resumen := "Definición de reprogramación de pasivos como refinanciamiento o reestructuración de plazos y tasas de interés."
    , funcionesAsociadas := ["esReprogramacionPasivosCapXIIIDT2000_5"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_hidropaute_requiere_5_anios_y_tope_49_art52 :
    ∀ (pct : PuntosBase) (anios : Anios),
      ventaAccionesFondoElectricoValidaArt52 .hidropauteSA pct anios true = true →
      anios.valor ≥ 5 ∧ pct.valor ≤ 4900 := by
  intro pct anios h
  unfold ventaAccionesFondoElectricoValidaArt52 at h
  unfold minAniosCapitalizacionHidropauteArt52 topeVentaHidropauteBpsArt52 at h
  simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h

theorem thm_indexacion_siempre_prohibida_art93 :
    esValidaClausulaSinIndexacionArt93 true = false := by
  rfl

theorem thm_unificacion_salarial_completa_desde_2005_art94 :
    ∀ (anio : Nat),
      anio ≥ 2005 →
      remanenteComponentesSalarialesArt94 anio = 0 := by
  intro anio h
  unfold remanenteComponentesSalarialesArt94 anioInicioIncorporacionArt94 anioFinIncorporacionArt94
  have h1 : ¬ (anio < 2001) := by omega
  simp [h1, h]

theorem thm_preferencia_depositante_acotada_8000_dg10 :
    ∀ (dep : DolaresUSD),
      (montoPreferenteLiquidacionIFI_DG10 dep).valor ≤ 8000 := by
  intro dep
  unfold montoPreferenteLiquidacionIFI_DG10 topePreferenciaDepositanteUSD_DG10
  exact Nat.min_le_right _ _

theorem thm_comercio_exterior_solo_dolares_dg3 :
    pagoTributoEnMonedaValidaDG3 .tributoComercioExterior .sucresParidad25000 = false := by
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

-- Fronteras Arts. 41 - 59
example :
    comercianteObligadoContabilidadArt41 true = true ∧
    pagoLetraMonedaExtranjeraValidoArt42 false true true = true ∧
    accionistaConDerechoVotoArt45 true = true ∧
    autorizadoDuctoHidrocarburosArt46 .empresaPrivadaAutorizada true true true = true ∧
    procedeTransferenciaDuctoEstadoArt46 true true = true ∧
    tarifaDuctoPrivadoValidaArt47 true false = true ∧
    tarifaAmpliacionDuctoArt48 true false = true ∧
    accesoCapacidadDuctoPrivadoArt49 true false = true ∧
    regimenPrivadoEmpresaElectricaArt50 true = true ∧
    compraAccionesTrabajadoresElectricoValidaArt51 true ⟨999⟩ = true ∧
    compraAccionesTrabajadoresElectricoValidaArt51 true ⟨1000⟩ = true ∧
    compraAccionesTrabajadoresElectricoValidaArt51 true ⟨1001⟩ = false ∧
    ventaAccionesFondoElectricoValidaArt52 .empresaGeneralFS ⟨5099⟩ ⟨0⟩ true = true ∧
    ventaAccionesFondoElectricoValidaArt52 .empresaGeneralFS ⟨5100⟩ ⟨0⟩ true = true ∧
    ventaAccionesFondoElectricoValidaArt52 .empresaGeneralFS ⟨5101⟩ ⟨0⟩ true = false ∧
    ventaAccionesFondoElectricoValidaArt52 .hidropauteSA ⟨4900⟩ ⟨4⟩ true = false ∧
    ventaAccionesFondoElectricoValidaArt52 .hidropauteSA ⟨4900⟩ ⟨5⟩ true = true ∧
    ventaAccionesFondoElectricoValidaArt52 .hidropauteSA ⟨4900⟩ ⟨6⟩ true = true ∧
    ventaAccionesFondoElectricoValidaArt52 .hidropauteSA ⟨4899⟩ ⟨5⟩ true = true ∧
    ventaAccionesFondoElectricoValidaArt52 .hidropauteSA ⟨4901⟩ ⟨5⟩ true = false ∧
    clausulaConcesionElectricaValidaArt53 true false false = true ∧
    proteccionCompetenciaCONELECArt54 true = true ∧
    tarifaElectricaEnTopeInternacionalArt55 ⟨100⟩ ⟨100⟩ = true ∧
    tarifaElectricaEnTopeInternacionalArt55 ⟨101⟩ ⟨100⟩ = false ∧
    garantiaLaboralSectorElectricoArt56 true = true ∧
    capitalizacionAportesElectricosEnPlazoArt57 ⟨179⟩ = true ∧
    capitalizacionAportesElectricosEnPlazoArt57 ⟨180⟩ = true ∧
    capitalizacionAportesElectricosEnPlazoArt57 ⟨181⟩ = false ∧
    tenenciaAccionesConsejoProvincialValidaArt57 ⟨499⟩ false = true ∧
    tenenciaAccionesConsejoProvincialValidaArt57 ⟨500⟩ false = true ∧
    tenenciaAccionesConsejoProvincialValidaArt57 ⟨501⟩ false = false ∧
    reglamentoCONATELEnPlazoArt58 ⟨179⟩ = true ∧
    reglamentoCONATELEnPlazoArt58 ⟨180⟩ = true ∧
    reglamentoCONATELEnPlazoArt58 ⟨181⟩ = false ∧
    cumpleRegimenTelecomunicacionesArt58 true true true = true ∧
    compraAccionesTelecomTrabajadorValidaArt59 true ⟨4⟩ ⟨1000⟩ = true ∧
    compraAccionesTelecomTrabajadorValidaArt59 true ⟨5⟩ ⟨1000⟩ = true ∧
    compraAccionesTelecomTrabajadorValidaArt59 true ⟨6⟩ ⟨1000⟩ = false ∧
    compraAccionesTelecomTrabajadorValidaArt59 true ⟨5⟩ ⟨999⟩ = true ∧
    compraAccionesTelecomTrabajadorValidaArt59 true ⟨5⟩ ⟨1001⟩ = false ∧
    compraAccionesTelecomTrabajadorValidaArt59 false ⟨5⟩ ⟨249⟩ = true ∧
    compraAccionesTelecomTrabajadorValidaArt59 false ⟨5⟩ ⟨250⟩ = true ∧
    compraAccionesTelecomTrabajadorValidaArt59 false ⟨5⟩ ⟨251⟩ = false := by
  decide

-- Fronteras Arts. 91 - 102 y Disposiciones Generales
example :
    sbuAplicableSectorPrivadoArt91 true = true ∧
    plazoAutoconvocatoriaCONADESValidoArt92 ⟨4⟩ = true ∧
    plazoAutoconvocatoriaCONADESValidoArt92 ⟨5⟩ = true ∧
    plazoAutoconvocatoriaCONADESValidoArt92 ⟨6⟩ = false ∧
    organoFijacionSalarialArt92 .sectorPrivadoCodigoTrabajo false = .ministroTrabajoIPC ∧
    organoFijacionSalarialArt92 .servidorPublicoLOSCCA true = .conarem ∧
    esValidaClausulaSinIndexacionArt93 false = true ∧
    remanenteComponentesSalarialesArt94 2000 = 1000000 ∧
    remanenteComponentesSalarialesArt94 2001 = 800000 ∧
    remanenteComponentesSalarialesArt94 2002 = 600000 ∧
    remanenteComponentesSalarialesArt94 2004 = 200000 ∧
    remanenteComponentesSalarialesArt94 2005 = 0 ∧
    smvgReferencialArt94 = 100000 ∧
    prevaleceContratoColectivoArt95 true true false = true ∧
    devolucionIVAConvenioArt99 true true = true ∧
    participacionSRIEnAnioArt99 1998 = ⟨0⟩ ∧
    participacionSRIEnAnioArt99 1999 = ⟨150⟩ ∧
    participacionSRIEnAnioArt99 2000 = ⟨150⟩ ∧
    participacionSRIEnAnioArt99 2005 = ⟨150⟩ ∧
    participacionSRIEnAnioArt99 2006 = ⟨0⟩ ∧
    baseDiasCalculoICCArt100 2999999 = ⟨30⟩ ∧
    baseDiasCalculoICCArt100 3000000 = ⟨30⟩ ∧
    baseDiasCalculoICCArt100 3000001 = ⟨360⟩ ∧
    restitucionRentasCRMArt102 true = true ∧
    contabilidadEnDolaresDG1 true = true ∧
    pagoContratoEstadoSucresEquivalentesDG2 ⟨2⟩ .sucresParidad25000 = 50000 ∧
    pagoTributoEnMonedaValidaDG3 .impuestoInternoSRI .sucresParidad25000 = true ∧
    pagoTributoEnMonedaValidaDG3 .tributoComercioExterior .dolaresUSD = true ∧
    desagioSinNovacionNiTributosDG4 false false = true ∧
    conversionObligacionSucresADolaresDG5 ⟨2000, 1, 10⟩ 50000 = 50000 ∧
    conversionObligacionSucresADolaresDG5 ⟨2000, 1, 11⟩ 50000 = 2 ∧
    tasaInteresPactadaEnDolaresDG6 true = true ∧
    indicesINECOportunosDG7 ⟨29⟩ = true ∧
    indicesINECOportunosDG7 ⟨30⟩ = true ∧
    indicesINECOportunosDG7 ⟨31⟩ = false ∧
    habilitadoPrivatizacionDG8 false = true ∧
    habilitadoPrivatizacionDG8 true = false ∧
    montoPreferenteLiquidacionIFI_DG10 ⟨7999⟩ = ⟨7999⟩ ∧
    montoPreferenteLiquidacionIFI_DG10 ⟨8000⟩ = ⟨8000⟩ ∧
    montoPreferenteLiquidacionIFI_DG10 ⟨8001⟩ = ⟨8000⟩ ∧
    permitidaClausulaIndexacionDG11 false ⟨2000, 1, 10⟩ = true ∧
    permitidaClausulaIndexacionDG11 false ⟨2000, 1, 11⟩ = false ∧
    normaIFIExigibleDG12 true = true ∧
    prohibidaCongelacionDepositosDG13 false = true ∧
    garantiaParticipacionAmazonicaDG14 true = true ∧
    limiteVentaCapitalTotalDG15 ⟨5100⟩ = true ∧
    limiteVentaCapitalTotalDG15 ⟨5101⟩ = false ∧
    plazoMaxRegularizacionIFIDiasDG16 ⟨7999⟩ ⟨3⟩ ⟨0⟩ false = true ∧
    plazoMaxRegularizacionIFIDiasDG16 ⟨8000⟩ ⟨3⟩ ⟨0⟩ false = true ∧
    plazoMaxRegularizacionIFIDiasDG16 ⟨8000⟩ ⟨4⟩ ⟨0⟩ false = false ∧
    plazoMaxRegularizacionIFIDiasDG16 ⟨8001⟩ ⟨1⟩ ⟨89⟩ false = false ∧
    plazoMaxRegularizacionIFIDiasDG16 ⟨8001⟩ ⟨0⟩ ⟨89⟩ false = true ∧
    plazoMaxRegularizacionIFIDiasDG16 ⟨8001⟩ ⟨0⟩ ⟨90⟩ false = true ∧
    plazoMaxRegularizacionIFIDiasDG16 ⟨8001⟩ ⟨0⟩ ⟨91⟩ false = false ∧
    requiereComisionAuditoraIFIDG16 ⟨899⟩ ⟨90⟩ = true ∧
    requiereComisionAuditoraIFIDG16 ⟨900⟩ ⟨90⟩ = false ∧
    requiereComisionAuditoraIFIDG16 ⟨899⟩ ⟨91⟩ = false ∧
    procedeRemocionDirectorioIFIDG17 ⟨4999⟩ false false = false ∧
    procedeRemocionDirectorioIFIDG17 ⟨5000⟩ false false = false ∧
    procedeRemocionDirectorioIFIDG17 ⟨5001⟩ false false = true := by
  decide

-- Fronteras Disposiciones Transitorias, Final y Ley 2000-10
example :
    conversionOfertaPrecontractualDT1 50000 = ⟨2⟩ ∧
    declaracionIR1999EnSucresDT2 true = true ∧
    creditoTributarioIVADolarizadoDT3 75000 = ⟨3⟩ ∧
    competenciaSaneamientoAGDDT4 true = true ∧
    topeOperacionExteriorGrupoDT5 ⟨100⟩ ⟨100⟩ = true ∧
    topeOperacionExteriorGrupoDT5 ⟨101⟩ ⟨100⟩ = false ∧
    auditoriaInternacionalValidaDT6 ⟨59⟩ ⟨15⟩ = true ∧
    auditoriaInternacionalValidaDT6 ⟨60⟩ ⟨15⟩ = true ∧
    auditoriaInternacionalValidaDT6 ⟨61⟩ ⟨15⟩ = false ∧
    auditoriaInternacionalValidaDT6 ⟨60⟩ ⟨14⟩ = false ∧
    auditoriaInternacionalValidaDT6 ⟨60⟩ ⟨16⟩ = true ∧
    tarifaNotarialCapitalizacion2000DT7 1999 ⟨10000⟩ = ⟨10000⟩ ∧
    tarifaNotarialCapitalizacion2000DT7 2000 ⟨10000⟩ = ⟨2500⟩ ∧
    tarifaNotarialCapitalizacion2000DT7 2001 ⟨10000⟩ = ⟨10000⟩ ∧
    funcionamientoTransitorioCONADESDT8 false = true ∧
    ambitoExclusivoPrivadoDT9 .sectorPrivadoCodigoTrabajo = true ∧
    ambitoExclusivoPrivadoDT9 .servidorPublicoLOSCCA = false ∧
    tasaMaximaAcreedorNoFinancieroDT10 false ⟨1200⟩ ⟨359⟩ = ⟨1700⟩ ∧
    tasaMaximaAcreedorNoFinancieroDT10 false ⟨1200⟩ ⟨360⟩ = ⟨1700⟩ ∧
    tasaMaximaAcreedorNoFinancieroDT10 false ⟨1200⟩ ⟨361⟩ = ⟨1200⟩ ∧
    enPlazoCanjeSucresDT11 ⟨180⟩ false = true ∧
    enPlazoCanjeSucresDT11 ⟨181⟩ false = false ∧
    enPlazoCanjeSucresDT11 ⟨360⟩ true = true ∧
    enPlazoCanjeSucresDT11 ⟨361⟩ true = false ∧
    enPlazoRetiroNuevosSucresDT12 ⟨179⟩ = true ∧
    enPlazoRetiroNuevosSucresDT12 ⟨180⟩ = true ∧
    enPlazoRetiroNuevosSucresDT12 ⟨181⟩ = false ∧
    normaPreviaExigibleDT13 true ⟨29⟩ = true ∧
    normaPreviaExigibleDT13 true ⟨30⟩ = true ∧
    normaPreviaExigibleDT13 true ⟨31⟩ = false ∧
    depositoInmovilizadoVaAINNFADT15 ⟨2003, 12, 31⟩ ⟨10⟩ = false ∧
    depositoInmovilizadoVaAINNFADT15 ⟨2003, 12, 31⟩ ⟨11⟩ = true ∧
    depositoInmovilizadoVaAINNFADT15 ⟨2004, 1, 1⟩ ⟨11⟩ = false ∧
    partidaMinimaINNFADT15 ⟨300⟩ ⟨100⟩ = true ∧
    partidaMinimaINNFADT15 ⟨300⟩ ⟨99⟩ = false ∧
    enPlazoJointVentureDT16 ⟨44⟩ = true ∧
    enPlazoJointVentureDT16 ⟨45⟩ = true ∧
    enPlazoJointVentureDT16 ⟨46⟩ = false ∧
    compensacionPresupuestariaDT17 ⟨1000⟩ ⟨700⟩ = ⟨300⟩ ∧
    aporteFondoSaludMSP_DT19 ⟨10000⟩ false = ⟨578⟩ ∧
    aporteFondoSaludMSP_DT19 ⟨10000⟩ true = ⟨265⟩ ∧
    adecuacionPresupuestariaEnPlazoDT20 ⟨29⟩ = true ∧
    adecuacionPresupuestariaEnPlazoDT20 ⟨30⟩ = true ∧
    adecuacionPresupuestariaEnPlazoDT20 ⟨31⟩ = false ∧
    facultadIncrementoCONADES2000DT20F 2000 = true ∧
    facultadIncrementoCONADES2000DT20F 2001 = false ∧
    vigenciaAumentoJunio2000DT20G ⟨2000, 6, 1⟩ = true ∧
    vigenciaAumentoJunio2000DT20G ⟨2000, 5, 31⟩ = false ∧
    leyVigenteDesdeRO true ⟨2000, 3, 13⟩ ⟨2000, 3, 13⟩ = true ∧
    leyVigenteDesdeRO true ⟨2000, 3, 12⟩ ⟨2000, 3, 13⟩ = false ∧
    enPlazoProcedimientosSB_DT2000_1 ⟨59⟩ ⟨29⟩ false = true ∧
    enPlazoProcedimientosSB_DT2000_1 ⟨60⟩ ⟨30⟩ false = true ∧
    enPlazoProcedimientosSB_DT2000_1 ⟨61⟩ ⟨30⟩ false = false ∧
    enPlazoProcedimientosSB_DT2000_1 ⟨60⟩ ⟨31⟩ false = false ∧
    obligadaReprogramacionSimultaneaDT2000_2 true true = true ∧
    publicacionTrimestralReprogramacionDT2000_3 true = true ∧
    enPlazoTasasDesagioDT2000_4 ⟨59⟩ = true ∧
    enPlazoTasasDesagioDT2000_4 ⟨60⟩ = true ∧
    enPlazoTasasDesagioDT2000_4 ⟨61⟩ = false ∧
    esReprogramacionPasivosCapXIIIDT2000_5 true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_TransformacionEconomicaDelEcuadorLeyTroleI
