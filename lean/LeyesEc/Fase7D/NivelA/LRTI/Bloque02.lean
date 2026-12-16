import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.LRTI.Bloque02

Formalización granular integral de las 85 unidades del Bloque02 de la
**Ley de Régimen Tributario Interno (LRTI)**
(`ley-de-regimen-tributario-interno`, `art-40a-innum-1` a `art-89-innum-7`, excluyendo
el núcleo artesanal `art-52`, `art-65`):
- Declaración, pago, anticipo voluntario (`50 %`), fideicomisos, retenciones en la fuente
  (`10 %` tope, `1 %` interbancario, Grandes Contribuyentes, `3` años crédito tributario,
  recargo `100 %`, comprobante `5` días, multa `5 %`, BCE `24` horas) (Arts. 40A.1–51).
- Régimen de Compañías Foráneas Controladas (CFC): umbral `25 %` participación, `< 60 %`
  tasa efectiva, `10` días hábiles contabilidad (Arts. 51.1–51.7).
- Impuesto al Valor Agregado (IVA): transferencia, no causación, bienes y servicios tarifa
  `0 %` (`300 hp`, `70 %` alcohol, `5 %` FBD postal, `USD 1.500` gremios, `90` días turista),
  `5 %` materiales de construcción, `8 %` feriados turísticos, crédito tributario (`5` años),
  devoluciones (`90` días, `2` SBU discapacidad/adultos mayores, `50 %` audiovisual) (Arts. 53–74.3).
- Impuesto a los Consumos Especiales (ICE): base imponible (`30 %` margen mínimo, `USD 4,33`/L),
  exenciones (`70 %` nacional, `5` años armas, `USD 30.000` camioneta, `50 %` reciclado/jugo),
  tarifas Grupos I–V (`5 %`–`35 %` vehículos, descuento `15 %`, cigarrillos `$0,16`, alcohol
  `$10`, cerveza `$13,08`/`$1,50`, azúcar `$0,18`/`100g`, fundas `$0,10`), BCE `24` h (Arts. 75–89.7).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.LRTI.Bloque02

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-de-regimen-tributario-interno"
def codigoPadre : String := "LRTI"
def bloqueId : String := "Bloque02"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-40a-innum-1", "art-41", "art-42", "art-42-1", "art-43", "art-44", "art-45", "art-46"
  , "art-46-innum-1", "art-47", "art-48", "art-48-innum-1", "art-49", "art-50", "art-51", "art-51-1"
  , "art-51-2", "art-51-3", "art-51-4", "art-51-5", "art-51-6", "art-51-7", "art-53", "art-54"
  , "art-55", "art-55-innum-1", "art-56", "art-57", "art-58", "art-59", "art-60", "art-61"
  , "art-62", "art-63", "art-63-innum-1", "art-63-innum-2", "art-64", "art-65-innum-1", "art-66"
  , "art-66-innum-1", "art-66-innum-2", "art-66-innum-3", "art-67", "art-68", "art-69", "art-70"
  , "art-71", "art-72", "art-72-innum-1", "art-72-innum-2", "art-72-innum-3", "art-72-innum-4"
  , "art-72-innum-5", "art-72-innum-6", "art-73", "art-73-innum-1", "art-74", "art-74-innum-1"
  , "art-74-innum-2", "art-74-innum-3", "art-75", "art-75-innum-1", "art-75-innum-2", "art-76"
  , "art-77", "art-78", "art-79", "art-80", "art-81", "art-82", "art-82-innum-1", "art-83"
  , "art-84", "art-85", "art-86", "art-87", "art-88", "art-89", "art-89-innum-1", "art-89-innum-2"
  , "art-89-innum-3", "art-89-innum-4", "art-89-innum-5", "art-89-innum-6", "art-89-innum-7"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive SupuestoTransferenciaIVAArt53 where
  | dominioMuebleCorporalODerechoIntelectual
  | ventaConsignacionOArrendamientoMercantil
  | autoconsumoSujetoPasivo
  | transferenciaInmueble
  deriving DecidableEq, Repr, BEq

inductive MotivoNoCausacionIVAArt54 where
  | aporteEspecieSociedades
  | herenciaOLiquidacionSociedades
  | transferenciaEmpresaEstablecimientoComercio
  | fusionEscisionOTransformacion
  | donacionSectorPublicoOESAL
  | cesionAccionesOTitulosValores
  | cuotasCondominiosOUrbanizaciones
  | ventaComercialGravada
  deriving DecidableEq, Repr, BEq

inductive CategoriaBienCeroIVAArt55 where
  | alimentoNaturalOLecheOPan
  | tractorHasta300HP
  | medicamentoOInsumoMedico
  | alcoholOGelAntiseptico
  | libroOPapelBondOPeriodico
  | vehiculoElectricoCeroEmisiones
  | envioPostalRegimenSimplificado
  | bienGravadoTarifaGeneral
  deriving DecidableEq, Repr, BEq

inductive CategoriaServicioCeroIVAArt56 where
  | transporteNacionalOInternacionalCarga
  | saludEducacionBasicoOFunerario
  | exportacionServicios4Requisitos
  | cuotaCamaraOSindicato
  | alojamientoTuristaExtranjero
  | servicioGravadoTarifaGeneral
  deriving DecidableEq, Repr, BEq

inductive MomentoHechoGeneradorIVAArt61 where
  | entregaOPagoTransferenciaLocal
  | prestacionOPagoServicio
  | certificadoAvanceObra
  | retiroAutoconsumo
  | despachoAduanaImportacion
  | vencimientoPeriodoTractoSucesivo
  | pagoServicioDigitalNoResidente
  | comisionEntregaServicioDigital
  deriving DecidableEq, Repr, BEq

inductive RolSujetoPasivoIVAArt63 where
  | contribuyenteImportador
  | agentePercepcionBienesOServicios
  | agentePercepcionDigitalRegistrado
  | agenteRetencionEntidadPublica
  | agenteRetencionCalificadoOTarjeta
  deriving DecidableEq, Repr, BEq

inductive PeriodicidadDeclaracionIVAArt67 where
  | mensualSiguiente
  | mensualSubsiguienteCreditoUnMes
  | semestral
  deriving DecidableEq, Repr, BEq

inductive CategoriaExencionICEArt77 where
  | alcoholLocalConIngredientesNacionales
  | exportacionODiscapacidad
  | vehiculoElectricoOHibrido
  | lacteoOFocoAutomotrizOFuerzaPublica
  | armaDeportivaAutorizada
  | aeronaveComercialOFurgonetaHasta3_5t
  | camionetaTransporteComunitario
  | fundaIndustrialORecicladaOPrimaria
  | jugoContenidoNaturalMayor50
  | bienGravadoSinExencion
  deriving DecidableEq, Repr, BEq

inductive HechoGeneradorICEArt78 where
  | primeraTransferenciaNacional
  | desaduanizacionImportado
  | entregaFundaPlasticaEstablecimiento
  deriving DecidableEq, Repr, BEq

inductive RolSujetoPasivoICEArt80 where
  | contribuyenteFabricanteImportadorPrestador
  | agentePercepcionFabricanteImportadorPrestador
  | agentePercepcionDistribuidorFundasPlasticas
  deriving DecidableEq, Repr, BEq

inductive BienGrupoICEArt82 where
  | tabacoYLiquidosNicotina
  | gaseosaHasta25gYEnergizante
  | perfumeYAguaTocador
  | armaDeFuegoYMunicion
  | focoIncandescente
  | aeronaveYateRecreo
  | televisionPagadaSinStreaming
  | clubSocial
  deriving DecidableEq, Repr, BEq

inductive ProductoMixtoGrupoIVArt82 where
  | cigarrillo
  | alcoholOBebidaAlcoholica
  | cervezaIndustrial
  | cervezaArtesanal
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 40A innumerado 1 LRTI: multa del `5 %` (`500` bps) del valor real de la transacción por
    falta o error de información sobre enajenación de acciones/derechos. -/
def tasaMultaFaltaInfoAccionesBpsArt40aInnum1 : PuntosBase := ⟨500⟩

def multaFaltaInfoAccionesCentavosArt40aInnum1
    (valorRealTransaccionCentavos : CentavosUSD) (faltaOErrorInfo : Bool) : CentavosUSD :=
  if faltaOErrorInfo then
    ⟨aplicarPuntosBase valorRealTransaccionCentavos.valor tasaMultaFaltaInfoAccionesBpsArt40aInnum1⟩
  else ⟨0⟩

/-- Art. 41 LRTI: anticipo voluntario de Impuesto a la Renta equivalente al `50 %` (`5000` bps) del
    IR causado anterior menos las retenciones en la fuente del ejercicio anterior. -/
def porcentajeAnticipoVoluntarioBpsArt41 : PuntosBase := ⟨5000⟩

def anticipoVoluntarioCentavosArt41
    (irCausadoAnteriorCentavos retencionesAnterioresCentavos : CentavosUSD) : CentavosUSD :=
  let mitad := aplicarPuntosBase irCausadoAnteriorCentavos.valor porcentajeAnticipoVoluntarioBpsArt41
  ⟨mitad - retencionesAnterioresCentavos.valor⟩

/-- Art. 42 LRTI: excepción de declarar IR para domiciliados en el exterior sin representante con
    ingresos exclusivamente sujetos a retención, o personas naturales con ingresos brutos <= FBD. -/
def obligadoDeclararIRPNArt42
    (domiciliadoExteriorSinRepSoloRetencion : Bool)
    (ingresosBrutosCentavos fraccionBasicaDesgravadaCentavos : CentavosUSD)
    (excluidoPorReglamento : Bool) : Bool :=
  if domiciliadoExteriorSinRepSoloRetencion then false
  else if decide (ingresosBrutosCentavos.valor ≤ fraccionBasicaDesgravadaCentavos.valor) then false
  else !excluidoPorReglamento

/-- Art. 42.1 LRTI: los fideicomisos mercantiles con actividad empresarial o negocio en marcha
    tributan IR; los sin actividad empresarial que cumplen Art. 9.15 solo declaran informativa. -/
def fideicomisoDebePagarIRArt42_1
    (actividadEmpresarialONegocioEnMarcha cumpleArt9Num15 : Bool) : Bool :=
  actividadEmpresarialONegocioEnMarcha || !cumpleArt9Num15

/-- Art. 43 LRTI: retención en la fuente por empleadores sobre ingresos en relación de dependencia. -/
def sujetoARetencionDependenciaArt43 (enRelacionDependencia superaFraccionBasica : Bool) : Bool :=
  enRelacionDependencia && superaFraccionBasica

/-- Art. 44 LRTI: obligación de retener en pagos de intereses y rendimientos financieros. -/
def agenteRetencionRendimientosArt44 (pagaOAcreditaRendimientoFinanciero : Bool) : Bool :=
  pagaOAcreditaRendimientoFinanciero

/-- Art. 45 LRTI: tope general de retención `10 %` (`1000` bps), retención interbancaria `1 %`
    (`100` bps), y régimen de Grandes Contribuyentes (exentos salvo 4 supuestos + autorretención). -/
def topeGeneralRetencionBpsArt45 : PuntosBase := ⟨1000⟩
def tasaRetencionCreditoInterbancarioBpsArt45 : PuntosBase := ⟨100⟩

def retencionAplicableGranContribArt45
    (esGranContribuyente esContratoHidrocarburosEstado esContratoGobCentralOEP
     esContratoGADoEP esContratoSeguridadSocial esPatrimonioTitularizacion : Bool) : Bool :=
  if esPatrimonioTitularizacion then false
  else if !esGranContribuyente then true
  else esContratoHidrocarburosEstado || esContratoGobCentralOEP ||
       esContratoGADoEP || esContratoSeguridadSocial

def autorretencionMensualGCArt45
    (ingresosGravadosCentavos ingresosExentosCentavos : CentavosUSD)
    (tasaEfectivaBps : PuntosBase)
    (puedeDiferenciar sujetoARegimenEspecial : Bool) : CentavosUSD :=
  if sujetoARegimenEspecial then ⟨0⟩
  else
    let tasa := Nat.min tasaEfectivaBps.valor topeGeneralRetencionBpsArt45.valor
    let base := if puedeDiferenciar then ingresosGravadosCentavos.valor
                else ingresosGravadosCentavos.valor + ingresosExentosCentavos.valor
    ⟨aplicarPuntosBase base ⟨tasa⟩⟩

def retencionInterbancariaArt45 (interesesYComisionesCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase interesesYComisionesCentavos.valor tasaRetencionCreditoInterbancarioBpsArt45⟩

/-- Art. 46 LRTI: imputación de retenciones en la fuente como crédito tributario en declaración anual. -/
def impuestoNetoTrasRetencionesArt46
    (impuestoCausadoCentavos retencionesCentavos : CentavosUSD) : CentavosUSD :=
  ⟨impuestoCausadoCentavos.valor - retencionesCentavos.valor⟩

/-- Art. 47 LRTI: uso de saldo de crédito tributario por retenciones hasta `3` años desde la
    declaración y recargo del `100 %` (`10000` bps) si se determina crédito menor o inexistente. -/
def plazoUsoCreditoTributarioAniosArt47 : Anios := ⟨3⟩
def recargoCreditoInexistenteBpsArt47 : PuntosBase := ⟨10000⟩

def creditoRetencionVigenteArt47 (aniosDesdeDeclaracion : Anios) : Bool :=
  decide (aniosDesdeDeclaracion.valor ≤ plazoUsoCreditoTributarioAniosArt47.valor)

def recargoPorCreditoIndebidoArt47 (creditoIndebidoCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase creditoIndebidoCentavos.valor recargoCreditoInexistenteBpsArt47⟩

/-- Art. 48 LRTI: retención en la fuente en pagos al exterior y reembolsos de honorarios/comisiones/regalías. -/
def sujetoRetencionPagoExteriorArt48 (esRentaGravadaOReembolsoHCRExterior : Bool) : Bool :=
  esRentaGravadaOReembolsoHCRExterior

/-- Art. 48 innumerado 1 LRTI: cumplimiento del deber de informar beneficiario efectivo no nominal. -/
def deberInfoBeneficiarioCumplidoArt48Innum1
    (informoComposicionSocietaria demostroBeneficiarioEfectivoReal : Bool) : Bool :=
  informoComposicionSocietaria && demostroBeneficiarioEfectivoReal

/-- Art. 49 LRTI: crédito tributario por IR pagado en el extranjero limitado al impuesto atribuible
    en Ecuador. -/
def creditoTributarioExteriorArt49
    (impuestoPagadoExteriorCentavos cuotaAtribuibleEcuadorCentavos : CentavosUSD) : CentavosUSD :=
  ⟨Nat.min impuestoPagadoExteriorCentavos.valor cuotaAtribuibleEcuadorCentavos.valor⟩

/-- Art. 50 LRTI: plazo de `5` días para entrega del comprobante de retención, sanción de `100 %` por
    no retener y multa del `5 %` (`500` bps) del monto de la retención por no entregar el comprobante. -/
def plazoEntregaComprobanteDiasArt50 : Dias := ⟨5⟩
def multaFaltaEntregaComprobanteBpsArt50 : PuntosBase := ⟨500⟩

def entregaComprobanteEnPlazoArt50 (diasDesdeRecepcionFactura : Dias) : Bool :=
  decide (diasDesdeRecepcionFactura.valor ≤ plazoEntregaComprobanteDiasArt50.valor)

def multaPorIncumplimientoRetencionArt50
    (montoRetencionCentavos : CentavosUSD)
    (noRetuvo noEntregoComprobante : Bool) : CentavosUSD :=
  let m1 := if noRetuvo then montoRetencionCentavos.valor else 0
  let m3 := if noEntregoComprobante then
              aplicarPuntosBase montoRetencionCentavos.valor multaFaltaEntregaComprobanteBpsArt50
            else 0
  ⟨m1 + m3⟩

/-- Art. 51 LRTI: transferencia de recaudación del IR desde cuenta SRI BCE al Tesoro Nacional en
    plazo máximo de `24` horas. -/
def plazoTransferenciaTesoroHorasArt51 : Horas := ⟨24⟩

def transferenciaRecaudacionEnPlazoArt51 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ plazoTransferenciaTesoroHorasArt51.valor)

/-- Art. 51.1 LRTI: calificación como Compañía Foránea Controlada (CFC): no residente/EP exterior,
    participación efectiva de residente >= `25 %` (`2500` bps) y tasa efectiva < `60 %` (`6000` bps)
    de la de Ecuador o desconocida. -/
def umbralParticipacionCFCBpsArt51_1 : PuntosBase := ⟨2500⟩
def ratioTasaEfectivaCFCBpsArt51_1 : PuntosBase := ⟨6000⟩

def esCompaniaForaneaControladaArt51_1
    (esNoResidenteOEPExterior : Bool)
    (participacionEfectivaResidenteBps tasaEfectivaCFCBps tasaEcuadorBps : PuntosBase)
    (tasaDesconocida : Bool) : Bool :=
  let condPart := decide (participacionEfectivaResidenteBps.valor ≥ umbralParticipacionCFCBpsArt51_1.valor)
  let condTasa := tasaDesconocida ||
    decide (tasaEfectivaCFCBps.valor * 10000 < tasaEcuadorBps.valor * ratioTasaEfectivaCFCBpsArt51_1.valor)
  esNoResidenteOEPExterior && condPart && condTasa

/-- Art. 51.2 LRTI: rentas atribuibles CFC (pasivas o comisiones/servicios originados en Ecuador) no
    atribuidas a EP en Ecuador. -/
def rentaEsAtribuibleCFCArt51_2
    (esRentaPasiva esServicioOComisionOrigenEcuador atribuidaAEPEcuador : Bool) : Bool :=
  !atribuidaAEPEcuador && (esRentaPasiva || esServicioOComisionOrigenEcuador)

/-- Art. 51.3 LRTI: atribución proporcional de renta CFC al beneficiario final residente. -/
def rentaAtribuidaBeneficiarioCFCArt51_3
    (baseCFC_Centavos : CentavosUSD) (participacionEfectivaBps : PuntosBase) : CentavosUSD :=
  ⟨aplicarPuntosBase baseCFC_Centavos.valor participacionEfectivaBps⟩

/-- Art. 51.4 LRTI: imputación temporal de rentas CFC en el ejercicio de generación con independencia
    de la distribución de dividendos. -/
def imputacionTemporalCFCArt51_4 (generadaEnEjercicio _dividendoDistribuido : Bool) : Bool :=
  generadaEnEjercicio

/-- Art. 51.5 LRTI: base imponible neta CFC previa compensación de pérdidas de la misma CFC. -/
def baseImponibleNetaCFCArt51_5
    (utilidadNetaEjercicioUSD_Centavos perdidaAcumuladaMismaCFC_Centavos : CentavosUSD) : CentavosUSD :=
  ⟨utilidadNetaEjercicioUSD_Centavos.valor - perdidaAcumuladaMismaCFC_Centavos.valor⟩

/-- Art. 51.6 LRTI: crédito tributario por impuesto extranjero pagado efectivamente por la CFC,
    acotado al impuesto causado en Ecuador sobre tales rentas. -/
def creditoImpuestoExtranjeroCFCArt51_6
    (impuestoPagadoCFC_Centavos impuestoEcuadorRentasCFC_Centavos : CentavosUSD)
    (pagoEfectivoSinDevolucion : Bool) : CentavosUSD :=
  if !pagoEfectivoSinDevolucion then ⟨0⟩
  else ⟨Nat.min impuestoPagadoCFC_Centavos.valor impuestoEcuadorRentasCFC_Centavos.valor⟩

/-- Art. 51.7 LRTI: requerimiento de contabilidad CFC con plazo mínimo de `10` días hábiles; su
    incumplimiento grava la totalidad de ingresos brutos sin deducción. -/
def plazoMinEntregaContabilidadCFCDiasHabArt51_7 : Dias := ⟨10⟩

def basePorIncumplimientoContabilidadCFCArt51_7
    (ingresosBrutosCFCCentavos utilidadNetaCFCCentavos : CentavosUSD)
    (plazoOtorgadoDiasHab : Dias) (entregoContabilidad : Bool)
    (participacionBps : PuntosBase) : CentavosUSD :=
  let plazoValido := decide (plazoOtorgadoDiasHab.valor ≥ plazoMinEntregaContabilidadCFCDiasHabArt51_7.valor)
  let baseTotal := if !entregoContabilidad && plazoValido then ingresosBrutosCFCCentavos.valor
                   else utilidadNetaCFCCentavos.valor
  ⟨aplicarPuntosBase baseTotal participacionBps⟩

/-- Art. 53 LRTI: supuestos legales de transferencia gravada con IVA. -/
def esTransferenciaGravadaIVAArt53 (s : SupuestoTransferenciaIVAArt53) : Bool :=
  match s with
  | .dominioMuebleCorporalODerechoIntelectual => true
  | .ventaConsignacionOArrendamientoMercantil => true
  | .autoconsumoSujetoPasivo => true
  | .transferenciaInmueble => false

/-- Art. 54 LRTI: transferencias que no causan IVA. -/
def causaIVAEnTransferenciaArt54 (m : MotivoNoCausacionIVAArt54) : Bool :=
  match m with
  | .ventaComercialGravada => true
  | _ => false

/-- Art. 55 LRTI: bienes con tarifa `0 %` IVA, incluyendo tractores hasta `300` hp, alcohol/gel > `70 %`
    (`7000` bps) y envíos postales <= `5 %` (`500` bps) de la FBD. -/
def maxPotenciaTractorCeroHPArt55 : Nat := 300
def concentracionMinAlcoholCeroBpsArt55 : PuntosBase := ⟨7000⟩
def topeValorAduanaPostalBpsArt55 : PuntosBase := ⟨500⟩

def bienTieneTarifaCeroIVAArt55
    (cat : CategoriaBienCeroIVAArt55)
    (potenciaHP : Nat)
    (concentracionBps : PuntosBase)
    (valorAduanaCentavos fraccionBasicaCentavos : CentavosUSD)
    (ceroEmisionesSinAutogeneracion sinFinesComerciales : Bool) : Bool :=
  match cat with
  | .alimentoNaturalOLecheOPan => true
  | .tractorHasta300HP => potenciaHP ≥ 1 && potenciaHP ≤ maxPotenciaTractorCeroHPArt55
  | .medicamentoOInsumoMedico => true
  | .alcoholOGelAntiseptico => decide (concentracionBps.valor > concentracionMinAlcoholCeroBpsArt55.valor)
  | .libroOPapelBondOPeriodico => true
  | .vehiculoElectricoCeroEmisiones => ceroEmisionesSinAutogeneracion
  | .envioPostalRegimenSimplificado =>
    sinFinesComerciales &&
    decide (valorAduanaCentavos.valor ≤ aplicarPuntosBase fraccionBasicaCentavos.valor topeValorAduanaPostalBpsArt55)
  | .bienGravadoTarifaGeneral => false

/-- Art. 55 innumerado 1 LRTI: tarifa del `5 %` (`500` bps) IVA en transferencias locales de
    materiales de construcción. -/
def tarifaIVAMaterialesConstruccionBpsArt55Innum1 : PuntosBase := ⟨500⟩

def ivaMaterialesConstruccionCentavosArt55Innum1
    (baseImponibleCentavos : CentavosUSD) (esTransferenciaLocal : Bool) : CentavosUSD :=
  if esTransferenciaLocal then
    ⟨aplicarPuntosBase baseImponibleCentavos.valor tarifaIVAMaterialesConstruccionBpsArt55Innum1⟩
  else ⟨0⟩

/-- Art. 56 LRTI: servicios gravados con tarifa `0 %`, incluyendo cuotas de cámaras/sindicatos <=
    `USD 1.500` anuales y alojamiento a turistas extranjeros con permanencia < `90` días sin residencia. -/
def topeCuotaGremialCeroUSDArt56 : DolaresUSD := ⟨1500⟩
def maxPermanenciaTuristaCeroDiasArt56 : Dias := ⟨90⟩

def servicioTieneTarifaCeroIVAArt56
    (cat : CategoriaServicioCeroIVAArt56)
    (cuotaAnualUSD : DolaresUSD)
    (permanenciaTuristaDias : Dias)
    (sinResidenciaTurista cumple4RequisitosExportacion : Bool) : Bool :=
  match cat with
  | .transporteNacionalOInternacionalCarga => true
  | .saludEducacionBasicoOFunerario => true
  | .exportacionServicios4Requisitos => cumple4RequisitosExportacion
  | .cuotaCamaraOSindicato => decide (cuotaAnualUSD.valor ≤ topeCuotaGremialCeroUSDArt56.valor)
  | .alojamientoTuristaExtranjero =>
    sinResidenciaTurista && decide (permanenciaTuristaDias.valor < maxPermanenciaTuristaCeroDiasArt56.valor)
  | .servicioGravadoTarifaGeneral => false

/-- Art. 57 LRTI: derecho a crédito tributario y devolución de IVA para exportadores, proveedores
    directos de exportadores y combustible aéreo en transporte de carga extranjero. -/
def tieneDerechoCreditoExportadorArt57
    (esExportadorOProveedorDirectoOTransporteCargaAereo esActividadPetrolera : Bool) : Bool :=
  esExportadorOProveedorDirectoOTransporteCargaAereo && !esActividadPetrolera

/-- Art. 58 LRTI: base imponible general del IVA descontando descuentos normales, devoluciones de
    bienes/envases e intereses/seguros en ventas a plazos. -/
def baseImponibleGeneralIVAArt58
    (precioConImpuestosYTasasCentavos descuentosCentavos devolucionesCentavos interesesYSegurosPlazoCentavos : CentavosUSD) : CentavosUSD :=
  let ded := descuentosCentavos.valor + devolucionesCentavos.valor + interesesYSegurosPlazoCentavos.valor
  ⟨precioConImpuestosYTasasCentavos.valor - ded⟩

/-- Art. 59 LRTI: base imponible del IVA en importaciones (Valor en Aduana + aranceles/tasas/recargos). -/
def baseImponibleImportacionIVAArt59
    (valorEnAduanaCentavos arancelesTasasYOtrosCentavos : CentavosUSD) : CentavosUSD :=
  ⟨valorEnAduanaCentavos.valor + arancelesTasasYOtrosCentavos.valor⟩

/-- Art. 60 LRTI: base imponible del IVA en permuta, autoconsumo y donaciones a precio de mercado. -/
def baseImponibleEspecialIVAArt60 (precioMercadoCentavos : CentavosUSD) : CentavosUSD :=
  precioMercadoCentavos

/-- Art. 61 LRTI: verificación del hecho generador del IVA y emisión obligatoria de comprobante. -/
def hechoGeneradorIVAVerificadoArt61 (m : MomentoHechoGeneradorIVAArt61) (emitioComprobante : Bool) : Bool :=
  match m with
  | .despachoAduanaImportacion => true
  | .pagoServicioDigitalNoResidente => true
  | _ => emitioComprobante

/-- Art. 62 LRTI: transferencia de recaudación IVA del BCE al Tesoro Nacional en máximo `24` horas,
    salvo retenciones del sector público/GAD/universidades mantenidas en sus cuentas propias. -/
def plazoTransferenciaIVAHorasArt62 : Horas := ⟨24⟩

def transferenciaIVAEnPlazoArt62
    (horasTranscurridas : Horas) (retenidoPorEntidadPublicaOUniversidad : Bool) : Bool :=
  retenidoPorEntidadPublicaOUniversidad ||
  decide (horasTranscurridas.valor ≤ plazoTransferenciaIVAHorasArt62.valor)

/-- Art. 63 LRTI: sujetos pasivos del IVA y retención del `100 %` (`10000` bps) por entidades públicas. -/
def retencionIVAPublico100BpsArt63 : PuntosBase := ⟨10000⟩

def porcentajeRetencionIVAClasificadoArt63
    (rol : RolSujetoPasivoIVAArt63) (porcentajeResolucionSRIBps : PuntosBase) : PuntosBase :=
  match rol with
  | .agenteRetencionEntidadPublica => retencionIVAPublico100BpsArt63
  | .agenteRetencionCalificadoOTarjeta => porcentajeResolucionSRIBps
  | _ => ⟨0⟩

/-- Art. 63 innumerado 1 LRTI: sociedades APP actúan como agentes de retención de IVA como EP. -/
def appEsAgenteRetencionIVAArt63Innum1 (esSociedadAPP : Bool) : Bool :=
  esSociedadAPP

/-- Art. 63 innumerado 2 LRTI: retención de IVA en ventas de derivados de petróleo a distribuidoras. -/
def retieneIVACombustiblesArt63Innum2 (esComercializadoraVentaADistribuidora : Bool) : Bool :=
  esComercializadoraVentaADistribuidora

/-- Art. 64 LRTI: obligación de facturar y desglosar valor, tarifa e IVA incluso en tarifa 0 %. -/
def comprobanteIVACumpleDesgloseArt64 (emitioComprobante desglosaValorTarifaEIVA : Bool) : Bool :=
  emitioComprobante && desglosaValorTarifaEIVA

/-- Art. 65 innumerado 1 LRTI: reducción temporal al `8 %` (`800` bps) de IVA para actividades
    turísticas en feriados y fin de semana adyacente previo dictamen MEF y decreto ejecutivo. -/
def tarifaIVATurismoFeriadoBpsArt65Innum1 : PuntosBase := ⟨800⟩

def tarifaIVAFeriadoTuristicoBpsArt65Innum1
    (tarifaGeneralBps : PuntosBase)
    (esActividadTuristicaArt5 enFeriadoDecretoConDictamenMEF : Bool) : PuntosBase :=
  if esActividadTuristicaArt5 && enFeriadoDecretoConDictamenMEF then tarifaIVATurismoFeriadoBpsArt65Innum1
  else tarifaGeneralBps

/-- Art. 66 LRTI: crédito tributario IVA aplicable hasta `5` años, con regla del 100 %, proporcionalidad
    por factor de ventas gravadas/exportación/turismo, o exclusión para solo tarifa 0 % y sector público. -/
def plazoUsoCreditoIVAAniosArt66 : Anios := ⟨5⟩

def creditoTributarioIVAProporcionalArt66
    (ivaPagadoComprasCentavos ventasTarifaMayorCeroYExportCentavos totalVentasCentavos : CentavosUSD)
    (aniosDesdeExigibilidad : Anios)
    (esEntidadPublicaOGAD soloTarifaCero contabilidadDiferenciada : Bool) : CentavosUSD :=
  if decide (aniosDesdeExigibilidad.valor > plazoUsoCreditoIVAAniosArt66.valor) then ⟨0⟩
  else if esEntidadPublicaOGAD || soloTarifaCero then ⟨0⟩
  else if contabilidadDiferenciada then ivaPagadoComprasCentavos
  else if totalVentasCentavos.valor == 0 then ⟨0⟩
  else ⟨(ivaPagadoComprasCentavos.valor * ventasTarifaMayorCeroYExportCentavos.valor) / totalVentasCentavos.valor⟩

/-- Art. 66 innumerado 1 LRTI: IVA no compensado en materiales de construcción tarifa `5 %` deducible
    como gasto en IR del mismo ejercicio. -/
def ivaMaterialesDeducibleEnIRArt66Innum1
    (ivaNoCompensadoCentavos : CentavosUSD) (mismoEjercicioFiscal : Bool) : CentavosUSD :=
  if mismoEjercicioFiscal then ivaNoCompensadoCentavos else ⟨0⟩

/-- Art. 66 innumerado 2 LRTI: crédito tributario y devolución del IVA por compra local de tricimotos. -/
def devolucionIVATricimotosAplicaArt66Innum2
    (servicioComercialTricimotos compraLocalExclusivaGiro : Bool) : Bool :=
  servicioComercialTricimotos && compraLocalExclusivaGiro

/-- Art. 66 innumerado 3 LRTI: crédito tributario y devolución de IVA por chasis y carrocerías de
    buses de servicio urbano con tarifa fijada. -/
def devolucionIVAChasisBusesAplicaArt66Innum3
    (transporteUrbanoTarifaFijada compraLocalChasisOCarroceria : Bool) : Bool :=
  transporteUrbanoTarifaFijada && compraLocalChasisOCarroceria

/-- Art. 67 LRTI: periodicidad mensual, subsiguiente o semestral de la declaración de IVA. -/
def periodicidadDeclaracionIVAArt67
    (soloTarifaCeroONoGravadoORetencionTotal esAgenteRetencionIVA tieneCreditoMayorUnMes : Bool) :
    PeriodicidadDeclaracionIVAArt67 :=
  if soloTarifaCeroONoGravadoORetencionTotal && !esAgenteRetencionIVA then .semestral
  else if tieneCreditoMayorUnMes then .mensualSubsiguienteCreditoUnMes
  else .mensualSiguiente

/-- Art. 68 LRTI: liquidación del IVA = impuesto sobre operaciones gravadas menos crédito tributario. -/
def ivaLiquidadoNetoArt68 (ivaCausadoCentavos creditoTributarioArt66Centavos : CentavosUSD) : CentavosUSD :=
  ⟨ivaCausadoCentavos.valor - creditoTributarioArt66Centavos.valor⟩

/-- Art. 69 LRTI: saldo a pagar de IVA y solicitud de devolución por retenciones si se presume no
    compensación dentro de `6` meses, hasta `5` años desde la fecha de pago. -/
def mesesPresuncionNoCompensacionIVAArt69 : Meses := ⟨6⟩
def plazoSolicitudDevolucionIVAAniosArt69 : Anios := ⟨5⟩

def saldoAPagarIVAArt69
    (ivaLiquidadoCentavos retencionesYCreditoAnteriorCentavos : CentavosUSD) : CentavosUSD :=
  ⟨ivaLiquidadoCentavos.valor - retencionesYCreditoAnteriorCentavos.valor⟩

def procedeDevolucionPorRetencionIVAArt69
    (mesesSinCompensar : Meses) (aniosDesdePago : Anios) (originadoEnRetenciones : Bool) : Bool :=
  originadoEnRetenciones &&
  decide (mesesSinCompensar.valor ≥ mesesPresuncionNoCompensacionIVAArt69.valor) &&
  decide (aniosDesdePago.valor ≤ plazoSolicitudDevolucionIVAAniosArt69.valor)

/-- Art. 70 LRTI: pago de IVA en importación de bienes (previo al despacho) y retención del `100 %`
    (`10000` bps) en importación de servicios. -/
def retencionImportacionServiciosBpsArt70 : PuntosBase := ⟨10000⟩

def retencionIVAImportacionServicioArt70
    (valorServicioImportadoCentavos : CentavosUSD) (tarifaIVABps : PuntosBase) : CentavosUSD :=
  let ivaGenerado := aplicarPuntosBase valorServicioImportadoCentavos.valor tarifaIVABps
  ⟨aplicarPuntosBase ivaGenerado retencionImportacionServiciosBpsArt70⟩

/-- Art. 72 LRTI: reintegro de IVA a exportadores en plazo <= `90` días sin intereses (devenga
    intereses tras vencer); multa por falsedad = `2x` valor pretendido; excluye petróleo. -/
def plazoDevolucionExportadorDiasArt72 : Dias := ⟨90⟩
def multiplicadorMultaFalsedadArt72 : Nat := 2

def devolucionExportadorEnPlazoArt72
    (diasTranscurridos : Dias) (esActividadPetroleraNoMinera : Bool) : Bool :=
  !esActividadPetroleraNoMinera && decide (diasTranscurridos.valor ≤ plazoDevolucionExportadorDiasArt72.valor)

def multaFalsedadIVAArt72 (valorPretendidoCentavos : CentavosUSD) : CentavosUSD :=
  ⟨valorPretendidoCentavos.valor * multiplicadorMultaFalsedadArt72⟩

/-- Art. 72 innumerado 1 LRTI: devolución IVA proyectos inmobiliarios en <= `90` días; vivienda
    propia sin registro hasta `2` proyectos/año. -/
def plazoDevolucionInmobDiasArt72Innum1 : Dias := ⟨90⟩
def maxProyectosViviendaPropiaAnioArt72Innum1 : Nat := 2

def devolucionProyectoInmobiliarioAplicaArt72Innum1
    (registradoMinisterio proyectosViviendaPropiaAnio : Nat) (diasDevolucion : Dias) : Bool :=
  let cumpleRegistro :=
    registradoMinisterio ≥ 1 ||
    (proyectosViviendaPropiaAnio ≥ 1 && proyectosViviendaPropiaAnio ≤ maxProyectosViviendaPropiaAnioArt72Innum1)
  cumpleRegistro && decide (diasDevolucion.valor ≤ plazoDevolucionInmobDiasArt72Innum1.valor)

/-- Art. 72 innumerado 2 LRTI: devolución de IVA por renta de vehículos 100 % eléctricos con título
    habilitante en plazo <= `90` días. -/
def plazoDevolucionVehicElectricosDiasArt72Innum2 : Dias := ⟨90⟩

def devolucionRentaElectricosAplicaArt72Innum2
    (vehiculo100Electrico tieneTituloHabilitante : Bool) (diasDevolucion : Dias) : Bool :=
  vehiculo100Electrico && tieneTituloHabilitante &&
  decide (diasDevolucion.valor ≤ plazoDevolucionVehicElectricosDiasArt72Innum2.valor)

/-- Art. 72 innumerado 6 LRTI: devolución ágil del IVA para proyectos calificados de vivienda de
    interés social. -/
def devolucionAgilViviendaSocialAplicaArt72Innum6
    (esSociedad proyectoCalificadoViviendaSocial : Bool) : Bool :=
  esSociedad && proyectoCalificadoViviendaSocial

/-- Art. 73 LRTI: compensación presupuestaria de IVA a entidades benéficas, IESS, SOLCA, universidades
    privadas y ejecutoras de convenios; multa por falsedad `2x`. -/
def multiplicadorMultaFalsedadCompensacionArt73 : Nat := 2

def multaFalsedadCompensacionArt73 (valorPretendidoCentavos : CentavosUSD) (existeFalsedad : Bool) : CentavosUSD :=
  if existeFalsedad then ⟨valorPretendidoCentavos.valor * multiplicadorMultaFalsedadCompensacionArt73⟩
  else ⟨0⟩

/-- Art. 74 LRTI: devolución de IVA a personas con discapacidad en <= `90` días, base mensual tope
    de `2` SBU (ilimitada para bienes Art. 74.1-8 LOD) y multa del `100 %` adicional (`1x`) por uso indebido. -/
def plazoDevolucionDiscapacidadDiasArt74 : Dias := ⟨90⟩
def topeMensualDevolucionDiscapSBUArt74 : SBU := ⟨2⟩
def multiplicadorMultaIndebidaDiscapArt74 : Nat := 1

def montoMaximoBaseDevolucionDiscapArt74
    (consumoCentavos valorSBUCentavos : CentavosUSD)
    (diasTramite : Dias) (esBienLODSinLimite : Bool) : CentavosUSD :=
  if diasTramite.valor > plazoDevolucionDiscapacidadDiasArt74.valor then ⟨0⟩
  else if esBienLODSinLimite then consumoCentavos
  else ⟨Nat.min consumoCentavos.valor (valorSBUCentavos.valor * topeMensualDevolucionDiscapSBUArt74.cantidad)⟩

def multaConsumoIndebidoDiscapArt74 (valorIndebidoCentavos : CentavosUSD) : CentavosUSD :=
  ⟨valorIndebidoCentavos.valor + valorIndebidoCentavos.valor * multiplicadorMultaIndebidaDiscapArt74⟩

/-- Art. 74 innumerado 1 LRTI: devolución de IVA a adultos mayores con base máxima mensual de `2` SBU. -/
def topeMensualDevolucionAdultoMayorSBUArt74Innum1 : SBU := ⟨2⟩

def baseDevolucionAdultoMayorArt74Innum1
    (consumoPrimeraNecesidadCentavos valorSBUCentavos : CentavosUSD) : CentavosUSD :=
  ⟨Nat.min consumoPrimeraNecesidadCentavos.valor
           (valorSBUCentavos.valor * topeMensualDevolucionAdultoMayorSBUArt74Innum1.cantidad)⟩

/-- Art. 74 innumerado 2 LRTI: devolución del `50 %` (`5000` bps) del IVA pagado en producción
    audiovisual/cinematográfica con rodaje en Ecuador (excluye programación/transmisión). -/
def porcentajeDevolucionAudiovisualBpsArt74Innum2 : PuntosBase := ⟨5000⟩

def devolucionIVAAudiovisualArt74Innum2
    (ivaPagadoProduccionCentavos : CentavosUSD)
    (rodajeEnEcuador registradaSRI esProgramacionOTransmision : Bool) : CentavosUSD :=
  if rodajeEnEcuador && registradaSRI && !esProgramacionOTransmision then
    ⟨aplicarPuntosBase ivaPagadoProduccionCentavos.valor porcentajeDevolucionAudiovisualBpsArt74Innum2⟩
  else ⟨0⟩

/-- Art. 74 innumerado 3 LRTI: ejercicio de facultad determinadora del SRI sobre el IVA. -/
def ejerceDeterminacionIVAArt74Innum3 (facultadDeterminadoraActiva : Bool) : Bool :=
  facultadDeterminadoraActiva

/-- Art. 75 LRTI: creación y ámbito del Impuesto a los Consumos Especiales (ICE) sobre bienes del Art. 82. -/
def creacionICEArt75 (enListadoArt82 : Bool) : Bool :=
  enListadoArt82

/-- Art. 75 innumerado 1 LRTI: no sujeción al ICE en adquisiciones y donaciones a entidades públicas. -/
def noSujetoICEPublicoArt75Innum1 (adquisicionODonacionEntidadPublica cumpleLimitesSRI : Bool) : Bool :=
  adquisicionODonacionEntidadPublica && cumpleLimitesSRI

/-- Art. 76 LRTI: base imponible del ICE: margen mínimo de comercialización del `30 %` (`3000` bps),
    umbral ad valorem de bebidas alcohólicas de `USD 4,33`/L (`433` centavos, o `2x` para MIPYME/EPS). -/
def margenMinimoComercializacionICEBpsArt76 : PuntosBase := ⟨3000⟩
def umbralAdValoremAlcoholCentavosArt76 : CentavosUSD := ⟨433⟩

def baseImponibleMargen30CentavosArt76 (precioSinIvaNiIceCentavos : CentavosUSD) : CentavosUSD :=
  ⟨precioSinIvaNiIceCentavos.valor +
   aplicarPuntosBase precioSinIvaNiIceCentavos.valor margenMinimoComercializacionICEBpsArt76⟩

def baseImponibleAdValoremAlcoholCentavosArt76
    (precioPorLitroCentavos : CentavosUSD) (esMipymeOEpsArtesanal : Bool) : CentavosUSD :=
  let limite := if esMipymeOEpsArtesanal then umbralAdValoremAlcoholCentavosArt76.valor * 2
                else umbralAdValoremAlcoholCentavosArt76.valor
  ⟨precioPorLitroCentavos.valor - limite⟩

/-- Art. 77 LRTI: exenciones del ICE (`>= 70 %` ingredientes nacionales, `5` años prohibición armas
    deportivas, camioneta comunitaria `<= USD 30.000`, fundas recicladas `>= 50 %`, jugos `> 50 %`). -/
def minIngredientesNacionalesAlcoholBpsArt77 : PuntosBase := ⟨7000⟩
def plazoProhibicionEnajenarArmasAniosArt77 : Anios := ⟨5⟩
def topeCamionetaComunitariaUSDArt77 : DolaresUSD := ⟨30000⟩
def minRecicladoOMateriaNaturalBpsArt77 : PuntosBase := ⟨5000⟩

def exentoICEPorCategoriaArt77
    (cat : CategoriaExencionICEArt77)
    (porcentajeBps : PuntosBase)
    (aniosDesdeAdquisicionArma : Anios)
    (baseImponibleVehiculoUSD : DolaresUSD)
    (tieneCupoOAutorizacion : Bool) : Bool :=
  match cat with
  | .alcoholLocalConIngredientesNacionales =>
    tieneCupoOAutorizacion && decide (porcentajeBps.valor ≥ minIngredientesNacionalesAlcoholBpsArt77.valor)
  | .exportacionODiscapacidad => true
  | .vehiculoElectricoOHibrido => true
  | .lacteoOFocoAutomotrizOFuerzaPublica => true
  | .armaDeportivaAutorizada =>
    tieneCupoOAutorizacion && decide (aniosDesdeAdquisicionArma.valor ≥ plazoProhibicionEnajenarArmasAniosArt77.valor)
  | .aeronaveComercialOFurgonetaHasta3_5t => true
  | .camionetaTransporteComunitario =>
    tieneCupoOAutorizacion && decide (baseImponibleVehiculoUSD.valor ≤ topeCamionetaComunitariaUSDArt77.valor)
  | .fundaIndustrialORecicladaOPrimaria =>
    tieneCupoOAutorizacion && decide (porcentajeBps.valor ≥ minRecicladoOMateriaNaturalBpsArt77.valor)
  | .jugoContenidoNaturalMayor50 =>
    decide (porcentajeBps.valor > minRecicladoOMateriaNaturalBpsArt77.valor)
  | .bienGravadoSinExencion => false

/-- Art. 78 LRTI: hecho generador del ICE. -/
def hechoGeneradorICEVerificaArt78 (h : HechoGeneradorICEArt78) : Bool :=
  match h with
  | .primeraTransferenciaNacional => true
  | .desaduanizacionImportado => true
  | .entregaFundaPlasticaEstablecimiento => true

/-- Art. 79 LRTI: el sujeto activo del ICE es el Estado, administrado por el SRI. -/
def sujetoActivoICEArt79 (esEstado administradoPorSRI : Bool) : Bool :=
  esEstado && administradoPorSRI

/-- Art. 80 LRTI: identificación de agentes de percepción del ICE. -/
def esAgentePercepcionICEArt80 (rol : RolSujetoPasivoICEArt80) : Bool :=
  match rol with
  | .contribuyenteFabricanteImportadorPrestador => false
  | .agentePercepcionFabricanteImportadorPrestador => true
  | .agentePercepcionDistribuidorFundasPlasticas => true

/-- Art. 81 LRTI: desglose separado del ICE en factura o declaración de importación. -/
def desgloseICEValidoArt81 (desglosaICEPorSeparado : Bool) : Bool :=
  desglosaICEPorSeparado

/-- Art. 82 LRTI: tarifas ICE Grupos I–V (incluyendo tramos de vehículos `5 %`–`35 %` con descuento
    `15 %` hasta `USD 40.000`, tarifas específicas cigarrillos `$0,16`, alcohol `$10`, cerveza `$13,08`
    / `$1,50`, azúcar `$0,18`/`100g` con presunción `150g`/L, y fundas `$0,10` con rebaja `50 %`). -/
def tarifaICEGrupoIBpsArt82 (b : BienGrupoICEArt82) : PuntosBase :=
  match b with
  | .tabacoYLiquidosNicotina => ⟨15000⟩
  | .gaseosaHasta25gYEnergizante => ⟨1000⟩
  | .perfumeYAguaTocador => ⟨2000⟩
  | .armaDeFuegoYMunicion => ⟨30000⟩
  | .focoIncandescente => ⟨10000⟩
  | .aeronaveYateRecreo => ⟨1500⟩
  | .televisionPagadaSinStreaming => ⟨1500⟩
  | .clubSocial => ⟨3000⟩

def tarifaICEVehiculoBpsArt82 (pvpCentavos : CentavosUSD) (esCamionetaOFurgonetaORescate : Bool) : PuntosBase :=
  let p := pvpCentavos.valor
  if p ≤ 2000000 then ⟨500⟩
  else if p ≤ 3000000 then if esCamionetaOFurgonetaORescate then ⟨500⟩ else ⟨1000⟩
  else if p ≤ 4000000 then ⟨1500⟩
  else if p ≤ 5000000 then ⟨2000⟩
  else if p ≤ 6000000 then ⟨2500⟩
  else if p ≤ 7000000 then ⟨3000⟩
  else ⟨3500⟩

def iceVehiculoConDescuentoCentavosArt82
    (baseImponibleCentavos pvpCentavos : CentavosUSD)
    (esCamionetaOFurgonetaORescate cumple3SeguridadesYEuro3 : Bool) : CentavosUSD :=
  let tarifa := tarifaICEVehiculoBpsArt82 pvpCentavos esCamionetaOFurgonetaORescate
  let iceBruto := aplicarPuntosBase baseImponibleCentavos.valor tarifa
  if decide (baseImponibleCentavos.valor ≤ 4000000) && cumple3SeguridadesYEuro3 then
    ⟨iceBruto - aplicarPuntosBase iceBruto ⟨1500⟩⟩
  else ⟨iceBruto⟩

def iceGrupoIVCentavosArt82
    (prod : ProductoMixtoGrupoIVArt82)
    (unidadesOLitrosAlcoholPuro : Nat)
    (baseAdValoremCentavos : CentavosUSD)
    (rebajaLocalArtesanal : Bool) : CentavosUSD :=
  match prod with
  | .cigarrillo => ⟨unidadesOLitrosAlcoholPuro * 16⟩
  | .alcoholOBebidaAlcoholica =>
    let esp := if rebajaLocalArtesanal then unidadesOLitrosAlcoholPuro * 500 else unidadesOLitrosAlcoholPuro * 1000
    ⟨esp + aplicarPuntosBase baseAdValoremCentavos.valor ⟨7500⟩⟩
  | .cervezaIndustrial =>
    let esp := if rebajaLocalArtesanal then unidadesOLitrosAlcoholPuro * 654 else unidadesOLitrosAlcoholPuro * 1308
    ⟨esp + aplicarPuntosBase baseAdValoremCentavos.valor ⟨7500⟩⟩
  | .cervezaArtesanal =>
    let esp := if rebajaLocalArtesanal then unidadesOLitrosAlcoholPuro * 75 else unidadesOLitrosAlcoholPuro * 150
    ⟨esp + aplicarPuntosBase baseAdValoremCentavos.valor ⟨7500⟩⟩

def iceBebidaAzucaradaCentavosArt82
    (gramosAzucarPorLitro litros : Nat) (etiquetadoCorrecto : Bool) : CentavosUSD :=
  let g := if etiquetadoCorrecto then gramosAzucarPorLitro else 150
  ⟨((g * litros) * 18) / 100⟩

def iceFundaPlasticaCentavosArt82 (numFundas : Nat) (biodegradableCertificada : Bool) : CentavosUSD :=
  let bruto := numFundas * 10
  if biodegradableCertificada then ⟨bruto - aplicarPuntosBase bruto ⟨5000⟩⟩
  else ⟨bruto⟩

/-- Art. 82 innumerado 1 LRTI: reducción de tarifas ICE por Decreto Ejecutivo previo dictamen MEF. -/
def reduccionTarifaICEDecretoValidaArt82Innum1 (decretoEjecutivo dictamenFavorableMEF : Bool) : Bool :=
  decretoEjecutivo && dictamenFavorableMEF

/-- Art. 83 LRTI: declaración mensual del ICE en el mes siguiente (un mes adicional si crédito > `1` mes). -/
def mesLimiteDeclaracionICEArt83 (mesOperacion : Nat) (plazoCreditoMeses : Meses) : Nat :=
  if decide (plazoCreditoMeses.valor > 1) then mesOperacion + 2 else mesOperacion + 1

/-- Art. 84 LRTI: liquidación del ICE sobre el valor total de las operaciones gravadas. -/
def liquidacionICEValidaArt84 (sobreTotalOperacionesGravadas : Bool) : Bool :=
  sobreTotalOperacionesGravadas

/-- Art. 85 LRTI: pago del ICE en los mismos plazos que la declaración. -/
def pagoICEEnPlazoArt85 (mesPago mesLimiteDeclaracion : Nat) : Bool :=
  decide (mesPago ≤ mesLimiteDeclaracion)

/-- Art. 86 LRTI: liquidación y pago del ICE en importaciones previo al despacho aduanero. -/
def pagoICEImportacionPrevioDespachoArt86 (pagadoAntesDespachoAduana : Bool) : Bool :=
  pagadoAntesDespachoAduana

/-- Art. 87 LRTI: facultad del SRI para establecer mecanismos de control del ICE. -/
def controlICEHabilitadoArt87 (resolucionControlSRI : Bool) : Bool :=
  resolucionControlSRI

/-- Art. 88 LRTI: sujeción al régimen sancionatorio vigente para sujetos pasivos del ICE. -/
def sujetoASancionICEArt88 (incurrioInfraccionTributaria : Bool) : Bool :=
  incurrioInfraccionTributaria

/-- Art. 89 LRTI: transferencia del producto del ICE desde cuenta SRI BCE al Tesoro Nacional en
    plazo máximo de `24` horas. -/
def plazoTransferenciaICEHorasArt89 : Horas := ⟨24⟩

def transferenciaICEEnPlazoArt89 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ plazoTransferenciaICEHorasArt89.valor)

/-- Art. 89 innumerado 1 LRTI: facultad determinadora de la Administración Tributaria sobre el ICE. -/
def ejerceDeterminacionICEArt89Innum1 (facultadDeterminadoraActiva : Bool) : Bool :=
  facultadDeterminadoraActiva

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque02 (85/85 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-40a-innum-1", categoria := .regla_determinista, resumen := "Deber de informar enajenación de acciones y multa del 5 % del valor real.", funcionesAsociadas := ["tasaMultaFaltaInfoAccionesBpsArt40aInnum1", "multaFaltaInfoAccionesCentavosArt40aInnum1"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Pago del IR y anticipo voluntario equivalente al 50 % menos retenciones.", funcionesAsociadas := ["porcentajeAnticipoVoluntarioBpsArt41", "anticipoVoluntarioCentavosArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Personas naturales exentas del deber de declarar Impuesto a la Renta.", funcionesAsociadas := ["obligadoDeclararIRPNArt42"] }
  , { unidadId := "art-42-1", categoria := .regla_determinista, resumen := "Régimen tributario de fideicomisos mercantiles, fondos de inversión y complementarios.", funcionesAsociadas := ["fideicomisoDebePagarIRArt42_1"] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Retención en la fuente por empleadores sobre ingresos en relación de dependencia.", funcionesAsociadas := ["sujetoARetencionDependenciaArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Retención en la fuente sobre intereses y rendimientos financieros.", funcionesAsociadas := ["agenteRetencionRendimientosArt44"] }
  , { unidadId := "art-45", categoria := .regla_mixta, resumen := "Agentes de retención (10 % tope, 1 % interbancario) y autorretención Grandes Contribuyentes.", funcionesAsociadas := ["topeGeneralRetencionBpsArt45", "tasaRetencionCreditoInterbancarioBpsArt45", "retencionAplicableGranContribArt45", "autorretencionMensualGCArt45", "retencionInterbancariaArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Crédito tributario por valores retenidos en la fuente para declaración anual.", funcionesAsociadas := ["impuestoNetoTrasRetencionesArt46"] }
  , { unidadId := "art-46-innum-1", categoria := .no_operativa, resumen := "Artículo derogado en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Uso de exceso de retenciones hasta 3 años y recargo del 100 % si es inexistente.", funcionesAsociadas := ["plazoUsoCreditoTributarioAniosArt47", "recargoCreditoInexistenteBpsArt47", "creditoRetencionVigenteArt47", "recargoPorCreditoIndebidoArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Retención en pagos al exterior y reembolsos de honorarios, comisiones y regalías.", funcionesAsociadas := ["sujetoRetencionPagoExteriorArt48"] }
  , { unidadId := "art-48-innum-1", categoria := .regla_determinista, resumen := "Deber de informar composición societaria y demostrar beneficiario efectivo.", funcionesAsociadas := ["deberInfoBeneficiarioCumplidoArt48Innum1"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Crédito tributario por IR pagado en el exterior hasta el impuesto atribuible en Ecuador.", funcionesAsociadas := ["creditoTributarioExteriorArt49"] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Entrega de comprobante en 5 días y sanciones (100 % no retener; 5 % no entrega).", funcionesAsociadas := ["plazoEntregaComprobanteDiasArt50", "multaFaltaEntregaComprobanteBpsArt50", "entregaComprobanteEnPlazoArt50", "multaPorIncumplimientoRetencionArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Transferencia de recaudación IR desde BCE al Tesoro Nacional en máximo 24 horas.", funcionesAsociadas := ["plazoTransferenciaTesoroHorasArt51", "transferenciaRecaudacionEnPlazoArt51"] }
  , { unidadId := "art-51-1", categoria := .regla_determinista, resumen := "Definición de Compañía Foránea Controlada (CFC: >= 25 % y tasa < 60 %).", funcionesAsociadas := ["umbralParticipacionCFCBpsArt51_1", "ratioTasaEfectivaCFCBpsArt51_1", "esCompaniaForaneaControladaArt51_1"] }
  , { unidadId := "art-51-2", categoria := .regla_determinista, resumen := "Rentas pasivas o servicios/comisiones atribuibles en régimen CFC.", funcionesAsociadas := ["rentaEsAtribuibleCFCArt51_2"] }
  , { unidadId := "art-51-3", categoria := .regla_determinista, resumen := "Atribución de rentas CFC al beneficiario final residente en proporción a participación.", funcionesAsociadas := ["rentaAtribuidaBeneficiarioCFCArt51_3"] }
  , { unidadId := "art-51-4", categoria := .regla_determinista, resumen := "Imputación de rentas CFC en el ejercicio en que se generan sin esperar distribución.", funcionesAsociadas := ["imputacionTemporalCFCArt51_4"] }
  , { unidadId := "art-51-5", categoria := .regla_determinista, resumen := "Cálculo de base imponible neta CFC y arrastre de pérdidas de la misma CFC.", funcionesAsociadas := ["baseImponibleNetaCFCArt51_5"] }
  , { unidadId := "art-51-6", categoria := .regla_determinista, resumen := "Estado de cuenta CFC y crédito tributario por impuesto extranjero efectivamente pagado.", funcionesAsociadas := ["creditoImpuestoExtranjeroCFCArt51_6"] }
  , { unidadId := "art-51-7", categoria := .regla_determinista, resumen := "Disponibilidad de contabilidad CFC (10 días hábiles) o gravamen sobre ingresos brutos.", funcionesAsociadas := ["plazoMinEntregaContabilidadCFCDiasHabArt51_7", "basePorIncumplimientoContabilidadCFCArt51_7"] }
  , { unidadId := "art-53", categoria := .definicion, resumen := "Definición de transferencia gravada con Impuesto al Valor Agregado.", funcionesAsociadas := ["SupuestoTransferenciaIVAArt53", "esTransferenciaGravadaIVAArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Transferencias societarias, sucesorias y especiales que no causan IVA.", funcionesAsociadas := ["MotivoNoCausacionIVAArt54", "causaIVAEnTransferenciaArt54"] }
  , { unidadId := "art-55", categoria := .regla_mixta, resumen := "Bienes gravados con tarifa 0 % de IVA (300 hp, > 70 % alcohol, 5 % FBD postal).", funcionesAsociadas := ["CategoriaBienCeroIVAArt55", "maxPotenciaTractorCeroHPArt55", "concentracionMinAlcoholCeroBpsArt55", "topeValorAduanaPostalBpsArt55", "bienTieneTarifaCeroIVAArt55"] }
  , { unidadId := "art-55-innum-1", categoria := .regla_determinista, resumen := "Tarifa del 5 % de IVA en transferencias locales de materiales de construcción.", funcionesAsociadas := ["tarifaIVAMaterialesConstruccionBpsArt55Innum1", "ivaMaterialesConstruccionCentavosArt55Innum1"] }
  , { unidadId := "art-56", categoria := .regla_mixta, resumen := "Servicios con tarifa 0 % de IVA (gremios <= USD 1.500, turista < 90 días, exportación).", funcionesAsociadas := ["CategoriaServicioCeroIVAArt56", "topeCuotaGremialCeroUSDArt56", "maxPermanenciaTuristaCeroDiasArt56", "servicioTieneTarifaCeroIVAArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Crédito tributario y devolución de IVA para exportadores y carga aérea.", funcionesAsociadas := ["tieneDerechoCreditoExportadorArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Base imponible general del IVA y deducciones de descuentos, devoluciones e intereses.", funcionesAsociadas := ["baseImponibleGeneralIVAArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "Base imponible del IVA en importaciones (Valor en Aduana más tributos y gastos).", funcionesAsociadas := ["baseImponibleImportacionIVAArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "Base imponible del IVA a precio de mercado en permuta, autoconsumo y donaciones.", funcionesAsociadas := ["baseImponibleEspecialIVAArt60"] }
  , { unidadId := "art-61", categoria := .definicion, resumen := "Momentos de verificación del hecho generador del IVA.", funcionesAsociadas := ["MomentoHechoGeneradorIVAArt61", "hechoGeneradorIVAVerificadoArt61"] }
  , { unidadId := "art-62", categoria := .regla_derrotable, resumen := "Sujeto activo IVA, transferencia BCE en 24 h y retención en cuentas públicas.", funcionesAsociadas := ["plazoTransferenciaIVAHorasArt62", "transferenciaIVAEnPlazoArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Sujetos pasivos del IVA y retención del 100 % por entidades del sector público.", funcionesAsociadas := ["RolSujetoPasivoIVAArt63", "retencionIVAPublico100BpsArt63", "porcentajeRetencionIVAClasificadoArt63"] }
  , { unidadId := "art-63-innum-1", categoria := .regla_determinista, resumen := "Sociedades APP actúan como agentes de retención de IVA igual que empresas públicas.", funcionesAsociadas := ["appEsAgenteRetencionIVAArt63Innum1"] }
  , { unidadId := "art-63-innum-2", categoria := .regla_determinista, resumen := "Retención de IVA en comercialización de derivados de petróleo a distribuidoras.", funcionesAsociadas := ["retieneIVACombustiblesArt63Innum2"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Facturación obligatoria y desglose separado de precio, tarifa e IVA.", funcionesAsociadas := ["comprobanteIVACumpleDesgloseArt64"] }
  , { unidadId := "art-65-innum-1", categoria := .regla_determinista, resumen := "Reducción temporal del IVA al 8 % para actividades turísticas en feriados.", funcionesAsociadas := ["tarifaIVATurismoFeriadoBpsArt65Innum1", "tarifaIVAFeriadoTuristicoBpsArt65Innum1"] }
  , { unidadId := "art-66", categoria := .regla_mixta, resumen := "Uso del crédito tributario IVA hasta 5 años, proporcionalidad y exclusiones.", funcionesAsociadas := ["plazoUsoCreditoIVAAniosArt66", "creditoTributarioIVAProporcionalArt66"] }
  , { unidadId := "art-66-innum-1", categoria := .regla_determinista, resumen := "Deducibilidad en IR del IVA no compensado en materiales de construcción al 5 %.", funcionesAsociadas := ["ivaMaterialesDeducibleEnIRArt66Innum1"] }
  , { unidadId := "art-66-innum-2", categoria := .regla_determinista, resumen := "Crédito tributario y devolución de IVA por adquisición local de tricimotos.", funcionesAsociadas := ["devolucionIVATricimotosAplicaArt66Innum2"] }
  , { unidadId := "art-66-innum-3", categoria := .regla_determinista, resumen := "Crédito tributario y devolución de IVA por chasis y carrocerías de buses urbanos.", funcionesAsociadas := ["devolucionIVAChasisBusesAplicaArt66Innum3"] }
  , { unidadId := "art-67", categoria := .regla_determinista, resumen := "Declaración mensual, subsiguiente o semestral del IVA según operaciones.", funcionesAsociadas := ["PeriodicidadDeclaracionIVAArt67", "periodicidadDeclaracionIVAArt67"] }
  , { unidadId := "art-68", categoria := .regla_determinista, resumen := "Liquidación del IVA deduciendo el crédito tributario del Art. 66.", funcionesAsociadas := ["ivaLiquidadoNetoArt68"] }
  , { unidadId := "art-69", categoria := .regla_determinista, resumen := "Pago o arrastre de crédito IVA y devolución por retenciones (6 meses / 5 años).", funcionesAsociadas := ["mesesPresuncionNoCompensacionIVAArt69", "plazoSolicitudDevolucionIVAAniosArt69", "saldoAPagarIVAArt69", "procedeDevolucionPorRetencionIVAArt69"] }
  , { unidadId := "art-70", categoria := .regla_mixta, resumen := "Pago de IVA en importaciones de bienes y retención 100 % en servicios importados.", funcionesAsociadas := ["retencionImportacionServiciosBpsArt70", "retencionIVAImportacionServicioArt70"] }
  , { unidadId := "art-71", categoria := .no_operativa, resumen := "Artículo derogado en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-72", categoria := .regla_determinista, resumen := "Devolución de IVA a exportadores en hasta 90 días y multa 2x por falsedad.", funcionesAsociadas := ["plazoDevolucionExportadorDiasArt72", "multiplicadorMultaFalsedadArt72", "devolucionExportadorEnPlazoArt72", "multaFalsedadIVAArt72"] }
  , { unidadId := "art-72-innum-1", categoria := .regla_determinista, resumen := "Devolución de IVA en proyectos inmobiliarios (90 días, hasta 2 vivienda propia).", funcionesAsociadas := ["plazoDevolucionInmobDiasArt72Innum1", "maxProyectosViviendaPropiaAnioArt72Innum1", "devolucionProyectoInmobiliarioAplicaArt72Innum1"] }
  , { unidadId := "art-72-innum-2", categoria := .regla_determinista, resumen := "Devolución de IVA en 90 días por renta de vehículos 100 % eléctricos habilitados.", funcionesAsociadas := ["plazoDevolucionVehicElectricosDiasArt72Innum2", "devolucionRentaElectricosAplicaArt72Innum2"] }
  , { unidadId := "art-72-innum-3", categoria := .no_operativa, resumen := "Artículo derogado en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-72-innum-4", categoria := .no_operativa, resumen := "Artículo derogado en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-72-innum-5", categoria := .no_operativa, resumen := "Artículo derogado en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-72-innum-6", categoria := .regla_determinista, resumen := "Devolución ágil de IVA en proyectos calificados de vivienda de interés social.", funcionesAsociadas := ["devolucionAgilViviendaSocialAplicaArt72Innum6"] }
  , { unidadId := "art-73", categoria := .regla_determinista, resumen := "Compensación presupuestaria de IVA a entidades benéficas/públicas y multa 2x.", funcionesAsociadas := ["multiplicadorMultaFalsedadCompensacionArt73", "multaFalsedadCompensacionArt73"] }
  , { unidadId := "art-73-innum-1", categoria := .no_operativa, resumen := "Artículo derogado en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "Devolución de IVA a personas con discapacidad (90 días, 2 SBU, multa 100 %).", funcionesAsociadas := ["plazoDevolucionDiscapacidadDiasArt74", "topeMensualDevolucionDiscapSBUArt74", "multiplicadorMultaIndebidaDiscapArt74", "montoMaximoBaseDevolucionDiscapArt74", "multaConsumoIndebidoDiscapArt74"] }
  , { unidadId := "art-74-innum-1", categoria := .regla_determinista, resumen := "Devolución de IVA a adultos mayores con base máxima mensual de 2 SBU.", funcionesAsociadas := ["topeMensualDevolucionAdultoMayorSBUArt74Innum1", "baseDevolucionAdultoMayorArt74Innum1"] }
  , { unidadId := "art-74-innum-2", categoria := .regla_determinista, resumen := "Reintegro del 50 % del IVA para productoras audiovisuales con rodaje en Ecuador.", funcionesAsociadas := ["porcentajeDevolucionAudiovisualBpsArt74Innum2", "devolucionIVAAudiovisualArt74Innum2"] }
  , { unidadId := "art-74-innum-3", categoria := .regla_determinista, resumen := "Facultad determinadora de la Administración Tributaria sobre el IVA.", funcionesAsociadas := ["ejerceDeterminacionIVAArt74Innum3"] }
  , { unidadId := "art-75", categoria := .definicion, resumen := "Establecimiento del Impuesto a los Consumos Especiales (ICE) sobre bienes del Art. 82.", funcionesAsociadas := ["creacionICEArt75"] }
  , { unidadId := "art-75-innum-1", categoria := .regla_determinista, resumen := "No sujeción al ICE para adquisiciones y donaciones al sector público.", funcionesAsociadas := ["noSujetoICEPublicoArt75Innum1"] }
  , { unidadId := "art-75-innum-2", categoria := .no_operativa, resumen := "Artículo declarado inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-76", categoria := .regla_mixta, resumen := "Base imponible del ICE (30 % margen mínimo de comercialización y USD 4,33/L alcohol).", funcionesAsociadas := ["margenMinimoComercializacionICEBpsArt76", "umbralAdValoremAlcoholCentavosArt76", "baseImponibleMargen30CentavosArt76", "baseImponibleAdValoremAlcoholCentavosArt76"] }
  , { unidadId := "art-77", categoria := .regla_mixta, resumen := "Exenciones del ICE (70 % nacional, 5 años armas, USD 30.000 camioneta, 50 % reciclado/jugo).", funcionesAsociadas := ["CategoriaExencionICEArt77", "minIngredientesNacionalesAlcoholBpsArt77", "plazoProhibicionEnajenarArmasAniosArt77", "topeCamionetaComunitariaUSDArt77", "minRecicladoOMateriaNaturalBpsArt77", "exentoICEPorCategoriaArt77"] }
  , { unidadId := "art-78", categoria := .definicion, resumen := "Hecho generador del ICE (primera transferencia, desaduanización, entrega de fundas).", funcionesAsociadas := ["HechoGeneradorICEArt78", "hechoGeneradorICEVerificaArt78"] }
  , { unidadId := "art-79", categoria := .regla_determinista, resumen := "Sujeto activo del ICE (Estado administrado por el SRI).", funcionesAsociadas := ["sujetoActivoICEArt79"] }
  , { unidadId := "art-80", categoria := .regla_determinista, resumen := "Sujetos pasivos del ICE en calidad de contribuyentes y agentes de percepción.", funcionesAsociadas := ["RolSujetoPasivoICEArt80", "esAgentePercepcionICEArt80"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Obligación de desglosar el ICE por separado en facturas e importaciones.", funcionesAsociadas := ["desgloseICEValidoArt81"] }
  , { unidadId := "art-82", categoria := .regla_mixta, resumen := "Tarifas ad valorem, mixtas y específicas del ICE (Grupos I–V).", funcionesAsociadas := ["BienGrupoICEArt82", "ProductoMixtoGrupoIVArt82", "tarifaICEGrupoIBpsArt82", "tarifaICEVehiculoBpsArt82", "iceVehiculoConDescuentoCentavosArt82", "iceGrupoIVCentavosArt82", "iceBebidaAzucaradaCentavosArt82", "iceFundaPlasticaCentavosArt82"] }
  , { unidadId := "art-82-innum-1", categoria := .regla_determinista, resumen := "Reducción de tarifas ICE por Decreto Ejecutivo previo dictamen MEF.", funcionesAsociadas := ["reduccionTarifaICEDecretoValidaArt82Innum1"] }
  , { unidadId := "art-83", categoria := .regla_determinista, resumen := "Declaración mensual del ICE y mes adicional para ventas a crédito > 1 mes.", funcionesAsociadas := ["mesLimiteDeclaracionICEArt83"] }
  , { unidadId := "art-84", categoria := .regla_determinista, resumen := "Liquidación del ICE sobre el valor total de las operaciones gravadas.", funcionesAsociadas := ["liquidacionICEValidaArt84"] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Pago del ICE en los mismos plazos previstos para la declaración.", funcionesAsociadas := ["pagoICEEnPlazoArt85"] }
  , { unidadId := "art-86", categoria := .regla_determinista, resumen := "Liquidación y pago del ICE en importaciones previo al despacho aduanero.", funcionesAsociadas := ["pagoICEImportacionPrevioDespachoArt86"] }
  , { unidadId := "art-87", categoria := .regla_determinista, resumen := "Facultad del SRI para establecer mecanismos de control del ICE.", funcionesAsociadas := ["controlICEHabilitadoArt87"] }
  , { unidadId := "art-88", categoria := .regla_determinista, resumen := "Sujeción de sujetos pasivos del ICE al régimen sancionatorio vigente.", funcionesAsociadas := ["sujetoASancionICEArt88"] }
  , { unidadId := "art-89", categoria := .regla_determinista, resumen := "Transferencia de recaudación ICE del BCE al Tesoro Nacional en 24 horas.", funcionesAsociadas := ["plazoTransferenciaICEHorasArt89", "transferenciaICEEnPlazoArt89"] }
  , { unidadId := "art-89-innum-1", categoria := .regla_determinista, resumen := "Facultad determinadora de la Administración Tributaria sobre el ICE.", funcionesAsociadas := ["ejerceDeterminacionICEArt89Innum1"] }
  , { unidadId := "art-89-innum-2", categoria := .no_operativa, resumen := "Artículo declarado inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-89-innum-3", categoria := .no_operativa, resumen := "Artículo declarado inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-89-innum-4", categoria := .no_operativa, resumen := "Artículo declarado inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-89-innum-5", categoria := .no_operativa, resumen := "Artículo declarado inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-89-innum-6", categoria := .no_operativa, resumen := "Artículo declarado inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-89-innum-7", categoria := .no_operativa, resumen := "Artículo declarado inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_lrti_b2_credito_exterior_acotado_cuota_ec_art49 :
    ∀ (ext ec : CentavosUSD),
      (creditoTributarioExteriorArt49 ext ec).valor ≤ ec.valor ∧
      (creditoTributarioExteriorArt49 ext ec).valor ≤ ext.valor := by
  intro ext ec
  unfold creditoTributarioExteriorArt49
  exact ⟨Nat.min_le_right _ _, Nat.min_le_left _ _⟩

theorem thm_lrti_b2_credito_cfc_nulo_si_devuelto_art51_6 :
    ∀ (e c : CentavosUSD),
      creditoImpuestoExtranjeroCFCArt51_6 e c false = ⟨0⟩ := by
  intro e c
  rfl

theorem thm_lrti_b2_credito_iva_nulo_sector_publico_art66 :
    ∀ (p v t : CentavosUSD) (a : Anios) (sc cd : Bool),
      creditoTributarioIVAProporcionalArt66 p v t a true sc cd = ⟨0⟩ := by
  intro p v t a sc cd
  unfold creditoTributarioIVAProporcionalArt66
  cases h : decide (a.valor > plazoUsoCreditoIVAAniosArt66.valor) <;> simp

theorem thm_lrti_b2_audiovisual_excluida_transmision_art74i2 :
    ∀ (p : CentavosUSD) (r s : Bool),
      devolucionIVAAudiovisualArt74Innum2 p r s true = ⟨0⟩ := by
  intro p r s
  unfold devolucionIVAAudiovisualArt74Innum2
  simp

theorem thm_lrti_b2_recargo_credito_indebido_100_pct_art47 :
    ∀ (c : CentavosUSD),
      recargoPorCreditoIndebidoArt47 c = c := by
  intro c
  unfold recargoPorCreditoIndebidoArt47 recargoCreditoInexistenteBpsArt47 aplicarPuntosBase
  simp

theorem thm_lrti_b2_patrimonio_titularizacion_sin_retencion_art45 :
    ∀ (gc h g1 g2 ss : Bool),
      retencionAplicableGranContribArt45 gc h g1 g2 ss true = false := by
  intro gc h g1 g2 ss
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    multaFaltaInfoAccionesCentavosArt40aInnum1 ⟨100000⟩ true = ⟨5000⟩ ∧
    multaFaltaInfoAccionesCentavosArt40aInnum1 ⟨100000⟩ false = ⟨0⟩ ∧
    anticipoVoluntarioCentavosArt41 ⟨100000⟩ ⟨20000⟩ = ⟨30000⟩ ∧
    obligadoDeclararIRPNArt42 true ⟨500000⟩ ⟨100000⟩ false = false ∧
    obligadoDeclararIRPNArt42 false ⟨99999⟩ ⟨100000⟩ false = false ∧
    obligadoDeclararIRPNArt42 false ⟨100000⟩ ⟨100000⟩ false = false ∧
    obligadoDeclararIRPNArt42 false ⟨100001⟩ ⟨100000⟩ false = true ∧
    fideicomisoDebePagarIRArt42_1 true true = true ∧
    fideicomisoDebePagarIRArt42_1 false true = false ∧
    sujetoARetencionDependenciaArt43 true true = true ∧
    agenteRetencionRendimientosArt44 true = true ∧
    retencionAplicableGranContribArt45 true false false false false false = false ∧
    retencionAplicableGranContribArt45 true true false false false false = true ∧
    autorretencionMensualGCArt45 ⟨100000⟩ ⟨50000⟩ ⟨1500⟩ false false = ⟨15000⟩ ∧
    autorretencionMensualGCArt45 ⟨100000⟩ ⟨50000⟩ ⟨500⟩ true false = ⟨5000⟩ ∧
    retencionInterbancariaArt45 ⟨100000⟩ = ⟨1000⟩ ∧
    impuestoNetoTrasRetencionesArt46 ⟨50000⟩ ⟨20000⟩ = ⟨30000⟩ ∧
    creditoRetencionVigenteArt47 ⟨2⟩ = true ∧
    creditoRetencionVigenteArt47 ⟨3⟩ = true ∧
    creditoRetencionVigenteArt47 ⟨4⟩ = false ∧
    recargoPorCreditoIndebidoArt47 ⟨10000⟩ = ⟨10000⟩ ∧
    sujetoRetencionPagoExteriorArt48 true = true ∧
    deberInfoBeneficiarioCumplidoArt48Innum1 true true = true ∧
    creditoTributarioExteriorArt49 ⟨8000⟩ ⟨5000⟩ = ⟨5000⟩ := by
  decide

example :
    entregaComprobanteEnPlazoArt50 ⟨4⟩ = true ∧
    entregaComprobanteEnPlazoArt50 ⟨5⟩ = true ∧
    entregaComprobanteEnPlazoArt50 ⟨6⟩ = false ∧
    multaPorIncumplimientoRetencionArt50 ⟨10000⟩ true true = ⟨10500⟩ ∧
    transferenciaRecaudacionEnPlazoArt51 ⟨23⟩ = true ∧
    transferenciaRecaudacionEnPlazoArt51 ⟨24⟩ = true ∧
    transferenciaRecaudacionEnPlazoArt51 ⟨25⟩ = false ∧
    esCompaniaForaneaControladaArt51_1 true ⟨2499⟩ ⟨1000⟩ ⟨2500⟩ false = false ∧
    esCompaniaForaneaControladaArt51_1 true ⟨2500⟩ ⟨5999⟩ ⟨10000⟩ false = true ∧
    esCompaniaForaneaControladaArt51_1 true ⟨2500⟩ ⟨6000⟩ ⟨10000⟩ false = false ∧
    esCompaniaForaneaControladaArt51_1 true ⟨2501⟩ ⟨1500⟩ ⟨2500⟩ false = false ∧
    esCompaniaForaneaControladaArt51_1 true ⟨2501⟩ ⟨1501⟩ ⟨2500⟩ false = false ∧
    rentaEsAtribuibleCFCArt51_2 true false false = true ∧
    rentaAtribuidaBeneficiarioCFCArt51_3 ⟨100000⟩ ⟨5000⟩ = ⟨50000⟩ ∧
    imputacionTemporalCFCArt51_4 true false = true ∧
    baseImponibleNetaCFCArt51_5 ⟨50000⟩ ⟨10000⟩ = ⟨40000⟩ ∧
    creditoImpuestoExtranjeroCFCArt51_6 ⟨8000⟩ ⟨6000⟩ true = ⟨6000⟩ ∧
    basePorIncumplimientoContabilidadCFCArt51_7 ⟨100000⟩ ⟨20000⟩ ⟨9⟩ false ⟨5000⟩ = ⟨10000⟩ ∧
    basePorIncumplimientoContabilidadCFCArt51_7 ⟨100000⟩ ⟨20000⟩ ⟨10⟩ false ⟨5000⟩ = ⟨50000⟩ ∧
    basePorIncumplimientoContabilidadCFCArt51_7 ⟨100000⟩ ⟨20000⟩ ⟨11⟩ false ⟨5000⟩ = ⟨50000⟩ := by
  decide

example :
    esTransferenciaGravadaIVAArt53 .autoconsumoSujetoPasivo = true ∧
    esTransferenciaGravadaIVAArt53 .transferenciaInmueble = false ∧
    causaIVAEnTransferenciaArt54 .ventaComercialGravada = true ∧
    causaIVAEnTransferenciaArt54 .aporteEspecieSociedades = false ∧
    bienTieneTarifaCeroIVAArt55 .tractorHasta300HP 0 ⟨0⟩ ⟨0⟩ ⟨0⟩ false false = false ∧
    bienTieneTarifaCeroIVAArt55 .tractorHasta300HP 1 ⟨0⟩ ⟨0⟩ ⟨0⟩ false false = true ∧
    bienTieneTarifaCeroIVAArt55 .tractorHasta300HP 299 ⟨0⟩ ⟨0⟩ ⟨0⟩ false false = true ∧
    bienTieneTarifaCeroIVAArt55 .tractorHasta300HP 300 ⟨0⟩ ⟨0⟩ ⟨0⟩ false false = true ∧
    bienTieneTarifaCeroIVAArt55 .tractorHasta300HP 301 ⟨0⟩ ⟨0⟩ ⟨0⟩ false false = false ∧
    bienTieneTarifaCeroIVAArt55 .alcoholOGelAntiseptico 0 ⟨6999⟩ ⟨0⟩ ⟨0⟩ false false = false ∧
    bienTieneTarifaCeroIVAArt55 .alcoholOGelAntiseptico 0 ⟨7000⟩ ⟨0⟩ ⟨0⟩ false false = false ∧
    bienTieneTarifaCeroIVAArt55 .alcoholOGelAntiseptico 0 ⟨7001⟩ ⟨0⟩ ⟨0⟩ false false = true ∧
    bienTieneTarifaCeroIVAArt55 .envioPostalRegimenSimplificado 0 ⟨0⟩ ⟨499⟩ ⟨10000⟩ false true = true ∧
    bienTieneTarifaCeroIVAArt55 .envioPostalRegimenSimplificado 0 ⟨0⟩ ⟨500⟩ ⟨10000⟩ false true = true ∧
    bienTieneTarifaCeroIVAArt55 .envioPostalRegimenSimplificado 0 ⟨0⟩ ⟨501⟩ ⟨10000⟩ false true = false ∧
    ivaMaterialesConstruccionCentavosArt55Innum1 ⟨10000⟩ true = ⟨500⟩ ∧
    servicioTieneTarifaCeroIVAArt56 .cuotaCamaraOSindicato ⟨1499⟩ ⟨0⟩ false false = true ∧
    servicioTieneTarifaCeroIVAArt56 .cuotaCamaraOSindicato ⟨1500⟩ ⟨0⟩ false false = true ∧
    servicioTieneTarifaCeroIVAArt56 .cuotaCamaraOSindicato ⟨1501⟩ ⟨0⟩ false false = false ∧
    servicioTieneTarifaCeroIVAArt56 .alojamientoTuristaExtranjero ⟨0⟩ ⟨89⟩ true false = true ∧
    servicioTieneTarifaCeroIVAArt56 .alojamientoTuristaExtranjero ⟨0⟩ ⟨90⟩ true false = false ∧
    servicioTieneTarifaCeroIVAArt56 .alojamientoTuristaExtranjero ⟨0⟩ ⟨91⟩ true false = false ∧
    tieneDerechoCreditoExportadorArt57 true false = true ∧
    baseImponibleGeneralIVAArt58 ⟨10000⟩ ⟨500⟩ ⟨300⟩ ⟨200⟩ = ⟨9000⟩ ∧
    baseImponibleImportacionIVAArt59 ⟨10000⟩ ⟨2000⟩ = ⟨12000⟩ ∧
    baseImponibleEspecialIVAArt60 ⟨5000⟩ = ⟨5000⟩ ∧
    hechoGeneradorIVAVerificadoArt61 .despachoAduanaImportacion false = true := by
  decide

example :
    transferenciaIVAEnPlazoArt62 ⟨23⟩ false = true ∧
    transferenciaIVAEnPlazoArt62 ⟨24⟩ false = true ∧
    transferenciaIVAEnPlazoArt62 ⟨25⟩ false = false ∧
    porcentajeRetencionIVAClasificadoArt63 .agenteRetencionEntidadPublica ⟨3000⟩ = ⟨10000⟩ ∧
    appEsAgenteRetencionIVAArt63Innum1 true = true ∧
    retieneIVACombustiblesArt63Innum2 true = true ∧
    comprobanteIVACumpleDesgloseArt64 true true = true ∧
    tarifaIVAFeriadoTuristicoBpsArt65Innum1 ⟨1500⟩ true true = ⟨800⟩ ∧
    tarifaIVAFeriadoTuristicoBpsArt65Innum1 ⟨1500⟩ true false = ⟨1500⟩ ∧
    creditoTributarioIVAProporcionalArt66 ⟨10000⟩ ⟨50000⟩ ⟨100000⟩ ⟨4⟩ false false false = ⟨5000⟩ ∧
    creditoTributarioIVAProporcionalArt66 ⟨10000⟩ ⟨50000⟩ ⟨100000⟩ ⟨5⟩ false false false = ⟨5000⟩ ∧
    creditoTributarioIVAProporcionalArt66 ⟨10000⟩ ⟨50000⟩ ⟨100000⟩ ⟨6⟩ false false false = ⟨0⟩ ∧
    ivaMaterialesDeducibleEnIRArt66Innum1 ⟨400⟩ true = ⟨400⟩ ∧
    devolucionIVATricimotosAplicaArt66Innum2 true true = true ∧
    devolucionIVAChasisBusesAplicaArt66Innum3 true true = true ∧
    periodicidadDeclaracionIVAArt67 true false false = .semestral ∧
    periodicidadDeclaracionIVAArt67 false false true = .mensualSubsiguienteCreditoUnMes ∧
    ivaLiquidadoNetoArt68 ⟨15000⟩ ⟨5000⟩ = ⟨10000⟩ ∧
    saldoAPagarIVAArt69 ⟨10000⟩ ⟨3000⟩ = ⟨7000⟩ ∧
    procedeDevolucionPorRetencionIVAArt69 ⟨5⟩ ⟨5⟩ true = false ∧
    procedeDevolucionPorRetencionIVAArt69 ⟨6⟩ ⟨4⟩ true = true ∧
    procedeDevolucionPorRetencionIVAArt69 ⟨6⟩ ⟨5⟩ true = true ∧
    procedeDevolucionPorRetencionIVAArt69 ⟨6⟩ ⟨6⟩ true = false ∧
    procedeDevolucionPorRetencionIVAArt69 ⟨7⟩ ⟨5⟩ true = true ∧
    retencionIVAImportacionServicioArt70 ⟨100000⟩ ⟨1500⟩ = ⟨15000⟩ := by
  decide

example :
    devolucionExportadorEnPlazoArt72 ⟨89⟩ false = true ∧
    devolucionExportadorEnPlazoArt72 ⟨90⟩ false = true ∧
    devolucionExportadorEnPlazoArt72 ⟨91⟩ false = false ∧
    multaFalsedadIVAArt72 ⟨5000⟩ = ⟨10000⟩ ∧
    devolucionProyectoInmobiliarioAplicaArt72Innum1 0 0 ⟨89⟩ = false ∧
    devolucionProyectoInmobiliarioAplicaArt72Innum1 0 1 ⟨89⟩ = true ∧
    devolucionProyectoInmobiliarioAplicaArt72Innum1 0 2 ⟨90⟩ = true ∧
    devolucionProyectoInmobiliarioAplicaArt72Innum1 0 3 ⟨90⟩ = false ∧
    devolucionProyectoInmobiliarioAplicaArt72Innum1 1 0 ⟨90⟩ = true ∧
    devolucionProyectoInmobiliarioAplicaArt72Innum1 1 0 ⟨91⟩ = false ∧
    devolucionRentaElectricosAplicaArt72Innum2 true true ⟨89⟩ = true ∧
    devolucionRentaElectricosAplicaArt72Innum2 true true ⟨90⟩ = true ∧
    devolucionRentaElectricosAplicaArt72Innum2 true true ⟨91⟩ = false ∧
    devolucionAgilViviendaSocialAplicaArt72Innum6 true true = true ∧
    multaFalsedadCompensacionArt73 ⟨3000⟩ true = ⟨6000⟩ ∧
    montoMaximoBaseDevolucionDiscapArt74 ⟨100000⟩ ⟨46000⟩ ⟨89⟩ false = ⟨92000⟩ ∧
    montoMaximoBaseDevolucionDiscapArt74 ⟨100000⟩ ⟨46000⟩ ⟨90⟩ false = ⟨92000⟩ ∧
    montoMaximoBaseDevolucionDiscapArt74 ⟨100000⟩ ⟨46000⟩ ⟨91⟩ false = ⟨0⟩ ∧
    multaConsumoIndebidoDiscapArt74 ⟨5000⟩ = ⟨10000⟩ ∧
    baseDevolucionAdultoMayorArt74Innum1 ⟨100000⟩ ⟨46000⟩ = ⟨92000⟩ ∧
    devolucionIVAAudiovisualArt74Innum2 ⟨10000⟩ true true false = ⟨5000⟩ ∧
    ejerceDeterminacionIVAArt74Innum3 true = true := by
  decide

example :
    creacionICEArt75 true = true ∧
    noSujetoICEPublicoArt75Innum1 true true = true ∧
    baseImponibleMargen30CentavosArt76 ⟨10000⟩ = ⟨13000⟩ ∧
    baseImponibleAdValoremAlcoholCentavosArt76 ⟨1000⟩ false = ⟨567⟩ ∧
    baseImponibleAdValoremAlcoholCentavosArt76 ⟨1000⟩ true = ⟨134⟩ ∧
    exentoICEPorCategoriaArt77 .alcoholLocalConIngredientesNacionales ⟨6999⟩ ⟨0⟩ ⟨0⟩ true = false ∧
    exentoICEPorCategoriaArt77 .alcoholLocalConIngredientesNacionales ⟨7000⟩ ⟨0⟩ ⟨0⟩ true = true ∧
    exentoICEPorCategoriaArt77 .alcoholLocalConIngredientesNacionales ⟨7001⟩ ⟨0⟩ ⟨0⟩ true = true ∧
    exentoICEPorCategoriaArt77 .armaDeportivaAutorizada ⟨0⟩ ⟨4⟩ ⟨0⟩ true = false ∧
    exentoICEPorCategoriaArt77 .armaDeportivaAutorizada ⟨0⟩ ⟨5⟩ ⟨0⟩ true = true ∧
    exentoICEPorCategoriaArt77 .armaDeportivaAutorizada ⟨0⟩ ⟨6⟩ ⟨0⟩ true = true ∧
    exentoICEPorCategoriaArt77 .camionetaTransporteComunitario ⟨0⟩ ⟨0⟩ ⟨29999⟩ true = true ∧
    exentoICEPorCategoriaArt77 .camionetaTransporteComunitario ⟨0⟩ ⟨0⟩ ⟨30000⟩ true = true ∧
    exentoICEPorCategoriaArt77 .camionetaTransporteComunitario ⟨0⟩ ⟨0⟩ ⟨30001⟩ true = false ∧
    exentoICEPorCategoriaArt77 .fundaIndustrialORecicladaOPrimaria ⟨4999⟩ ⟨0⟩ ⟨0⟩ true = false ∧
    exentoICEPorCategoriaArt77 .fundaIndustrialORecicladaOPrimaria ⟨5000⟩ ⟨0⟩ ⟨0⟩ true = true ∧
    exentoICEPorCategoriaArt77 .fundaIndustrialORecicladaOPrimaria ⟨5001⟩ ⟨0⟩ ⟨0⟩ true = true ∧
    exentoICEPorCategoriaArt77 .jugoContenidoNaturalMayor50 ⟨4999⟩ ⟨0⟩ ⟨0⟩ false = false ∧
    exentoICEPorCategoriaArt77 .jugoContenidoNaturalMayor50 ⟨5000⟩ ⟨0⟩ ⟨0⟩ false = false ∧
    exentoICEPorCategoriaArt77 .jugoContenidoNaturalMayor50 ⟨5001⟩ ⟨0⟩ ⟨0⟩ false = true ∧
    hechoGeneradorICEVerificaArt78 .primeraTransferenciaNacional = true ∧
    sujetoActivoICEArt79 true true = true ∧
    esAgentePercepcionICEArt80 .agentePercepcionDistribuidorFundasPlasticas = true ∧
    desgloseICEValidoArt81 true = true := by
  decide

example :
    tarifaICEGrupoIBpsArt82 .tabacoYLiquidosNicotina = ⟨15000⟩ ∧
    tarifaICEGrupoIBpsArt82 .gaseosaHasta25gYEnergizante = ⟨1000⟩ ∧
    tarifaICEGrupoIBpsArt82 .perfumeYAguaTocador = ⟨2000⟩ ∧
    tarifaICEGrupoIBpsArt82 .armaDeFuegoYMunicion = ⟨30000⟩ ∧
    tarifaICEGrupoIBpsArt82 .focoIncandescente = ⟨10000⟩ ∧
    tarifaICEGrupoIBpsArt82 .aeronaveYateRecreo = ⟨1500⟩ ∧
    tarifaICEGrupoIBpsArt82 .televisionPagadaSinStreaming = ⟨1500⟩ ∧
    tarifaICEGrupoIBpsArt82 .clubSocial = ⟨3000⟩ ∧
    tarifaICEVehiculoBpsArt82 ⟨1999999⟩ false = ⟨500⟩ ∧
    tarifaICEVehiculoBpsArt82 ⟨2000000⟩ false = ⟨500⟩ ∧
    tarifaICEVehiculoBpsArt82 ⟨2000001⟩ false = ⟨1000⟩ ∧
    tarifaICEVehiculoBpsArt82 ⟨2999999⟩ true = ⟨500⟩ ∧
    tarifaICEVehiculoBpsArt82 ⟨3000000⟩ true = ⟨500⟩ ∧
    tarifaICEVehiculoBpsArt82 ⟨3000000⟩ false = ⟨1000⟩ ∧
    tarifaICEVehiculoBpsArt82 ⟨3000001⟩ true = ⟨1500⟩ ∧
    tarifaICEVehiculoBpsArt82 ⟨3999999⟩ false = ⟨1500⟩ ∧
    tarifaICEVehiculoBpsArt82 ⟨4000000⟩ false = ⟨1500⟩ ∧
    tarifaICEVehiculoBpsArt82 ⟨4000001⟩ false = ⟨2000⟩ ∧
    tarifaICEVehiculoBpsArt82 ⟨4999999⟩ false = ⟨2000⟩ ∧
    tarifaICEVehiculoBpsArt82 ⟨5000000⟩ false = ⟨2000⟩ ∧
    tarifaICEVehiculoBpsArt82 ⟨5000001⟩ false = ⟨2500⟩ ∧
    tarifaICEVehiculoBpsArt82 ⟨5999999⟩ false = ⟨2500⟩ ∧
    tarifaICEVehiculoBpsArt82 ⟨6000000⟩ false = ⟨2500⟩ ∧
    tarifaICEVehiculoBpsArt82 ⟨6000001⟩ false = ⟨3000⟩ ∧
    tarifaICEVehiculoBpsArt82 ⟨6999999⟩ false = ⟨3000⟩ ∧
    tarifaICEVehiculoBpsArt82 ⟨7000000⟩ false = ⟨3000⟩ ∧
    tarifaICEVehiculoBpsArt82 ⟨7000001⟩ false = ⟨3500⟩ := by
  decide

example :
    iceVehiculoConDescuentoCentavosArt82 ⟨3999999⟩ ⟨3999999⟩ false true = ⟨510000⟩ ∧
    iceVehiculoConDescuentoCentavosArt82 ⟨4000000⟩ ⟨4000000⟩ false true = ⟨510000⟩ ∧
    iceVehiculoConDescuentoCentavosArt82 ⟨4000001⟩ ⟨4000001⟩ false true = ⟨800000⟩ ∧
    iceGrupoIVCentavosArt82 .cigarrillo 10 ⟨0⟩ false = ⟨160⟩ ∧
    iceGrupoIVCentavosArt82 .alcoholOBebidaAlcoholica 2 ⟨10000⟩ false = ⟨9500⟩ ∧
    iceGrupoIVCentavosArt82 .alcoholOBebidaAlcoholica 2 ⟨10000⟩ true = ⟨8500⟩ ∧
    iceGrupoIVCentavosArt82 .cervezaIndustrial 1 ⟨10000⟩ false = ⟨8808⟩ ∧
    iceGrupoIVCentavosArt82 .cervezaIndustrial 1 ⟨10000⟩ true = ⟨8154⟩ ∧
    iceGrupoIVCentavosArt82 .cervezaArtesanal 2 ⟨10000⟩ false = ⟨7800⟩ ∧
    iceGrupoIVCentavosArt82 .cervezaArtesanal 2 ⟨10000⟩ true = ⟨7650⟩ ∧
    iceBebidaAzucaradaCentavosArt82 50 2 true = ⟨18⟩ ∧
    iceBebidaAzucaradaCentavosArt82 50 2 false = ⟨54⟩ ∧
    iceFundaPlasticaCentavosArt82 1000 false = ⟨10000⟩ ∧
    iceFundaPlasticaCentavosArt82 1000 true = ⟨5000⟩ ∧
    reduccionTarifaICEDecretoValidaArt82Innum1 true true = true ∧
    mesLimiteDeclaracionICEArt83 3 ⟨1⟩ = 4 ∧
    mesLimiteDeclaracionICEArt83 3 ⟨2⟩ = 5 ∧
    liquidacionICEValidaArt84 true = true ∧
    pagoICEEnPlazoArt85 4 4 = true ∧
    pagoICEImportacionPrevioDespachoArt86 true = true ∧
    controlICEHabilitadoArt87 true = true ∧
    sujetoASancionICEArt88 true = true ∧
    transferenciaICEEnPlazoArt89 ⟨23⟩ = true ∧
    transferenciaICEEnPlazoArt89 ⟨24⟩ = true ∧
    transferenciaICEEnPlazoArt89 ⟨25⟩ = false ∧
    ejerceDeterminacionICEArt89Innum1 true = true := by
  decide

end LeyesEc.Fase7D.NivelA.LRTI.Bloque02
