import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COPLAFIP.Bloque03

Formalización granular integral de las 96 unidades del Bloque03 del
**Código Orgánico de Planificación y Finanzas Públicas (COPLAFIP)**
(`codigo-organico-de-planificacion-y-finanzas-publicas`):
- Regla de deuda y otras obligaciones de pago SPNF/Seguridad Social (40 % PIB, títulos < 360d) y límites GAD (200 %/25 %, excepción agua/saneamiento 300 %/40 %), EPs y Seguridad Social (Arts. 177-innum-3 a 177-innum-6)
- Reglas de resultado primario, gasto primario computable, cláusula contracíclica (2 pp, 1 % PIB, 2 años), exención constitucional educación/salud, Fondo de Estabilización y cláusulas de escape (Arts. 177-innum-7 a 177-innum-16)
- Determinación e instrumentación de metas fiscales (15 abril + 7d, Comité de 11 miembros con plazos 2d/5d/2d/3d/1d y mayoría 2/3, publicación 30 abril) (Arts. 177-innum-17 a 177-innum-21)
- Seguimiento, medidas preventivas (alerta 95 % deuda, tesorería ≤ 360d, 1 mes advertencia) y correctivas (plan de fortalecimiento: reformas 15d, vigencia 2 años, registro 1 mes, correctivos 30d) (Arts. 177-innum-22 a 177-innum-30)
- Responsabilidades e infracciones presupuestarias (Arts. 178–180)
- Disposiciones Generales (1–36) y Disposiciones Transitorias (1–29), incluyendo aporte 5‰ CGE, encaje 75 %/< 360d, convergencia de deuda 57 %/45 %/40 % y estrategia CETES a 10 años.

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COPLAFIP.Bloque03

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-de-planificacion-y-finanzas-publicas"
def codigoPadre : String := "COPLAFIP"
def bloqueId : String := "Bloque03"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-177-innum-3", "art-177-innum-4", "art-177-innum-5", "art-177-innum-6"
  , "art-177-innum-7", "art-177-innum-8", "art-177-innum-9", "art-177-innum-10"
  , "art-177-innum-11", "art-177-innum-12", "art-177-innum-13", "art-177-innum-14"
  , "art-177-innum-15", "art-177-innum-16", "art-177-innum-17", "art-177-innum-18"
  , "art-177-innum-19", "art-177-innum-20", "art-177-innum-21", "art-177-innum-22"
  , "art-177-innum-23", "art-177-innum-24", "art-177-innum-25", "art-177-innum-26"
  , "art-177-innum-27", "art-177-innum-28", "art-177-innum-29", "art-177-innum-30"
  , "art-178", "art-179", "art-180"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta"
  , "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena"
  , "disposicion-general-decima", "disposicion-general-decima-primera", "disposicion-general-decima-segunda"
  , "disposicion-general-decima-tercera", "disposicion-general-decima-cuarta", "disposicion-general-decima-quinta"
  , "disposicion-general-decima-sexta", "disposicion-general-decima-septima", "disposicion-general-decima-octava"
  , "disposicion-general-decima-novena", "disposicion-general-vigesima", "disposicion-general-vigesima-primera"
  , "disposicion-general-vigesima-segunda", "disposicion-general-vigesima-tercera", "disposicion-general-vigesima-cuarta"
  , "disposicion-general-vigesima-quinta", "disposicion-general-vigesima-sexta", "disposicion-general-vigesima-septima"
  , "disposicion-general-vigesima-octava", "disposicion-general-vigesima-novena", "disposicion-general-trigesima"
  , "disposicion-general-trigesima-primera", "disposicion-general-trigesima-segunda", "disposicion-general-trigesima-tercera"
  , "disposicion-general-trigesima-cuarta", "disposicion-general-trigesima-quinta", "disposicion-general-trigesima-sexta"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda"
  , "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta", "disposicion-transitoria-decima-quinta"
  , "disposicion-transitoria-decima-sexta", "disposicion-transitoria-decima-septima", "disposicion-transitoria-decima-octava"
  , "disposicion-transitoria-decima-novena", "disposicion-transitoria-vigesima", "disposicion-transitoria-vigesima-primera"
  , "disposicion-transitoria-vigesima-segunda", "disposicion-transitoria-vigesima-tercera", "disposicion-transitoria-vigesima-cuarta"
  , "disposicion-transitoria-vigesima-quinta", "disposicion-transitoria-vigesima-sexta", "disposicion-transitoria-vigesima-septima"
  , "disposicion-transitoria-vigesima-octava", "disposicion-transitoria-vigesima-novena"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive TipoEmpresaPublicaArt177_5 where
  | epNacionalOUniversidad
  | epGAD
  | epMancomunada
  deriving DecidableEq, Repr, BEq

inductive AutoridadPlanEPArt177_5 where
  | enteRectorFinanzas
  | organoLegislativoGAD
  | organosCreadoresMancomunados
  deriving DecidableEq, Repr, BEq

inductive CausalEscapeFiscalArt177_16 where
  | estadoExcepcionArt164
  | recesionEconomicaGrave
  deriving DecidableEq, Repr, BEq

inductive InfraccionPresupuestariaArt179 where
  | compromisoSinCertificacion
  | documentoFiscalSinAutorizacion
  | certificacionSobreTecho
  | negarInjustificadamenteInfoMEF
  | compromisoSinFuenteFinanciamiento
  deriving DecidableEq, Repr, BEq

inductive TipoBienIncautadoDG25 where
  | inmueble
  | vehiculoRegistrado
  | compania
  | otroBienMueble
  deriving DecidableEq, Repr, BEq

inductive CriterioValoracionDG25 where
  | avaluoCatastral
  | valorMatricula
  | patrimonioDeclaradoSRI
  | valorNominalAcciones
  | avaluoPericial
  deriving DecidableEq, Repr, BEq

inductive OrganoFueroAGD_DT15 where
  | corteNacionalJusticia
  | corteProvincialJusticia
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 177-innum-3 COPLAFIP: regla de deuda consolidada del SPNF y Seguridad Social
    (tope `40 %` PIB = `4000` bps) e inclusión de títulos valores con vencimiento `< 360` días. -/
def techoDeudaSPNFBpsArt177_3 : PuntosBase := ⟨4000⟩
def plazoTitulosCortoPlazoDiasArt177_3 : Dias := ⟨360⟩

def deudaConsolidadaEnTechoArt177_3 (deudaConsolidada pib : CentavosUSD) : Bool :=
  decide (deudaConsolidada.valor * 10000 ≤ pib.valor * techoDeudaSPNFBpsArt177_3.valor)

def esTituloDeudaReglaFiscalArt177_3 (vencimiento : Dias) : Bool :=
  decide (vencimiento.valor < plazoTitulosCortoPlazoDiasArt177_3.valor)

/-- Art. 177-innum-4 COPLAFIP: límites de endeudamiento de los GAD:
    regla general `200 %` saldo/ingresos y `25 %` servicio anual/ingresos;
    excepción para agua potable, alcantarillado y manejo integral de desechos sólidos: `300 %` y `40 %`. -/
def limiteSaldoGADOrdinarioBpsArt177_4 : PuntosBase := ⟨20000⟩
def limiteServicioGADOrdinarioBpsArt177_4 : PuntosBase := ⟨2500⟩
def limiteSaldoGADAguaBpsArt177_4 : PuntosBase := ⟨30000⟩
def limiteServicioGADAguaBpsArt177_4 : PuntosBase := ⟨4000⟩

def endeudamientoGADPermitidoArt177_4
    (saldoConNuevoCredito servicioAnualConNuevoCredito ingresosTotalesSinDeuda : CentavosUSD)
    (proyectoAguaAlcantarilladoDesechos : Bool) : Bool :=
  let limSaldo :=
    if proyectoAguaAlcantarilladoDesechos then limiteSaldoGADAguaBpsArt177_4
    else limiteSaldoGADOrdinarioBpsArt177_4
  let limServ :=
    if proyectoAguaAlcantarilladoDesechos then limiteServicioGADAguaBpsArt177_4
    else limiteServicioGADOrdinarioBpsArt177_4
  decide (saldoConNuevoCredito.valor * 10000 ≤ ingresosTotalesSinDeuda.valor * limSaldo.valor) &&
  decide (servicioAnualConNuevoCredito.valor * 10000 ≤ ingresosTotalesSinDeuda.valor * limServ.valor)

/-- Art. 177-innum-5 COPLAFIP: empresas públicas: autoridad competente para aprobar el plan de
    fortalecimiento y prohibición de otorgar créditos si sobrepasan límites. -/
def autoridadPlanFortalecimientoEPArt177_5 (t : TipoEmpresaPublicaArt177_5) : AutoridadPlanEPArt177_5 :=
  match t with
  | .epNacionalOUniversidad => .enteRectorFinanzas
  | .epGAD => .organoLegislativoGAD
  | .epMancomunada => .organosCreadoresMancomunados

def creditoEmpresaPublicaPermitidoArt177_5 (sobrepasaAntes sobrepasaPorCredito : Bool) : Bool :=
  !sobrepasaAntes && !sobrepasaPorCredito

/-- Art. 177-innum-6 COPLAFIP: endeudamiento de entidades de Seguridad Social condicionado a
    capacidad de pago independiente, no afectación de prestaciones y prohibición de deuda para
    costos/gastos permanentes prestacionales. -/
def endeudamientoSeguridadSocialPermitidoArt177_6
    (tieneCapacidadPago noComprometePrestaciones financiaGastoPermanentePrestaciones : Bool) : Bool :=
  tieneCapacidadPago && noComprometePrestaciones && !financiaGastoPermanentePrestaciones

/-- Art. 177-innum-7 COPLAFIP: meta obligatoria de resultado primario no petrolero para el año
    en curso en Gobierno Central/otras Funciones y horizonte indicativo de `3` años siguientes. -/
def aniosIndicativosSiguientesArt177_7 : Anios := ⟨3⟩

def metaResultadoPrimarioVinculanteArt177_7
    (esNoPetrolero esGobiernoCentralUOtraFuncion esAnioEnCurso : Bool) : Bool :=
  esNoPetrolero && esGobiernoCentralUOtraFuncion && esAnioEnCurso

def horizonteIndicativoValidoArt177_7 (aniosPosteriores : Anios) : Bool :=
  decide (aniosPosteriores.valor ≥ 1 && aniosPosteriores.valor ≤ aniosIndicativosSiguientesArt177_7.valor)

/-- Art. 177-innum-8 COPLAFIP: gasto primario computable del Gobierno Central y otras Funciones
    (excluidas preasignaciones Art. 298 CRE) y límite nominal anual ajustado por cambios normativos. -/
def gastoComputableGobiernoCentralArt177_8 (gastoPrimario preasignacionesArt298 : CentavosUSD) : CentavosUSD :=
  ⟨gastoPrimario.valor - preasignacionesArt298.valor⟩

def gastoComputableEnLimiteArt177_8
    (gastoComputableActual gastoComputableAnterior : CentavosUSD)
    (factorCrecimientoLargoPlazoBps : PuntosBase)
    (ajusteNormativoAumento ajusteNormativoReduccion : CentavosUSD) : Bool :=
  let base := aplicarPuntosBase gastoComputableAnterior.valor factorCrecimientoLargoPlazoBps
  let limite := base + ajusteNormativoAumento.valor - ajusteNormativoReduccion.valor
  decide (gastoComputableActual.valor ≤ limite)

/-- Art. 177-innum-9 COPLAFIP: gasto computable en otros niveles de gobierno (gasto primario íntegro)
    y límite nominal anual con ajustes por cambios normativos de ingresos. -/
def limiteGastoComputableNivelGobiernoArt177_9
    (gastoPrimarioAnterior : CentavosUSD) (factorCrecimientoLargoPlazoBps : PuntosBase)
    (ajusteNormativoAumento ajusteNormativoReduccion : CentavosUSD) : CentavosUSD :=
  let base := aplicarPuntosBase gastoPrimarioAnterior.valor factorCrecimientoLargoPlazoBps
  ⟨base + ajusteNormativoAumento.valor - ajusteNormativoReduccion.valor⟩

/-- Art. 177-innum-10 COPLAFIP: cláusula contracíclica cuando la proyección anual es menor de `2`
    puntos porcentuales (`200` bps) al crecimiento LP con brecha negativa: hasta `1 %` PIB (`100` bps)
    por año, máximo `2` años consecutivos, compensable en los `2` años siguientes. -/
def umbralDesviacionCrecimientoBpsArt177_10 : PuntosBase := ⟨200⟩
def espacioContraciclicoMaxPIBBpsArt177_10 : PuntosBase := ⟨100⟩
def plazoMaxContraciclicoAniosArt177_10 : Anios := ⟨2⟩
def plazoCompensacionContraciclicaAniosArt177_10 : Anios := ⟨2⟩

def espacioContraciclicoPermitidoArt177_10
    (crecimientoLPBps proyeccionAnualBps : PuntosBase) (brechaProductoNegativa : Bool)
    (espacioAdicionalPIBBps : PuntosBase) (aniosConsecutivos : Anios) : Bool :=
  brechaProductoNegativa &&
  decide (proyeccionAnualBps.valor + umbralDesviacionCrecimientoBpsArt177_10.valor < crecimientoLPBps.valor) &&
  decide (espacioAdicionalPIBBps.valor ≥ 1 && espacioAdicionalPIBBps.valor ≤ espacioContraciclicoMaxPIBBpsArt177_10.valor) &&
  decide (aniosConsecutivos.valor ≥ 1 && aniosConsecutivos.valor ≤ plazoMaxContraciclicoAniosArt177_10.valor)

def compensacionContraciclicaCompletaArt177_10
    (montoAdicionalUtilizado montoCompensado : CentavosUSD) (aniosCompensacion : Anios) : Bool :=
  decide (montoCompensado.valor ≥ montoAdicionalUtilizado.valor) &&
  decide (aniosCompensacion.valor ≥ 1 && aniosCompensacion.valor ≤ plazoCompensacionContraciclicaAniosArt177_10.valor)

/-- Art. 177-innum-11 COPLAFIP: exención por crecimiento del gasto en educación (DT 18 CRE) y
    Sistema Nacional de Salud (DT 22 CRE) descontable para verificar la regla. -/
def gastoComputableVerificableArt177_11
    (gastoComputable deltaEducacionDT18CRE deltaSaludDT22CRE : CentavosUSD) : CentavosUSD :=
  ⟨gastoComputable.valor - (deltaEducacionDT18CRE.valor + deltaSaludDT22CRE.valor)⟩

/-- Art. 177-innum-12 COPLAFIP: actualización de metodología y crecimiento LP por el BCE cada `2` años
    ante cambios estructurales o casos excepcionales, con publicación electrónica. -/
def periodicidadActualizacionBCEAniosArt177_12 : Anios := ⟨2⟩

def actualizacionCrecimientoLPValidaArt177_12
    (aniosDesdeAnterior : Anios) (cambioEstructural casoExcepcionalJustificado publicadoElectronico : Bool) : Bool :=
  publicadoElectronico &&
  (cambioEstructural || casoExcepcionalJustificado) &&
  decide (aniosDesdeAnterior.valor ≥ periodicidadActualizacionBCEAniosArt177_12.valor)

/-- Art. 177-innum-13 COPLAFIP: crecimiento nominal del gasto permanente sujeto al límite de gasto
    primario y a la provisión adecuada de bienes de capital. -/
def gastoPermanenteEnReglaArt177_13
    (gastoPermanenteActual limiteGastoPrimario : CentavosUSD)
    (garantizaBienesCapital cumpleObjetivoMEF : Bool) : Bool :=
  garantizaBienesCapital && cumpleObjetivoMEF &&
  decide (gastoPermanenteActual.valor ≤ limiteGastoPrimario.valor)

/-- Art. 177-innum-14 COPLAFIP: dictamen favorable previo del MEF para normativa de IESS/ISSFA/ISSPOL
    con impacto fiscal directo en el PGE y fuente específica distinta para nuevos subsidios. -/
def normativaSeguridadSocialValidaArt177_14
    (impactoFiscalDirectoPGE dictamenFavorableMEF creaOAmpliaSubsidio tieneFuenteDistintaPGE : Bool) : Bool :=
  (!impactoFiscalDirectoPGE || dictamenFavorableMEF) &&
  (!creaOAmpliaSubsidio || tieneFuenteDistintaPGE)

/-- Art. 177-innum-15 COPLAFIP: Fondo de Estabilización Fiscal alimentado con excedentes de recursos
    no renovables sobre lo aprobado en el PGE (descontadas preasignaciones legales); prohibido preasignar. -/
def excedenteFondoEstabilizacionArt177_15
    (ingresosNoRenovablesReales ingresosNoRenovablesPGE preasignacionesLegales : CentavosUSD) : CentavosUSD :=
  let netoReal := ingresosNoRenovablesReales.valor - preasignacionesLegales.valor
  ⟨netoReal - ingresosNoRenovablesPGE.valor⟩

def usoFondoEstabilizacionPermitidoArt177_15 (esPreasignacionOGastoAdicionalInicial : Bool) : Bool :=
  !esPreasignacionOGastoAdicionalInicial

/-- Art. 177-innum-16 COPLAFIP: suspensión excepcional de reglas fiscales por hasta `2` años fiscales
    (estado de excepción > `1 %` PIB aprobado por Presidente, o recesión grave aprobada por Asamblea con
    mayoría calificada) y extensión máxima de `1` año fiscal adicional. -/
def plazoMaxSuspensionReglasAniosArt177_16 : Anios := ⟨2⟩
def umbralImpactoExcepcionPIBBpsArt177_16 : PuntosBase := ⟨100⟩
def plazoMaxExtensionSuspensionAniosArt177_16 : Anios := ⟨1⟩

def suspensionReglaFiscalValidaArt177_16
    (causal : CausalEscapeFiscalArt177_16) (impactoPIBBps : PuntosBase) (aniosSuspension : Anios)
    (informeTecnicoYBCE planSostenibilidad aprobadoPresidente aprobadoAsambleaMayoriaCalificada : Bool) : Bool :=
  informeTecnicoYBCE && planSostenibilidad &&
  decide (aniosSuspension.valor ≥ 1 && aniosSuspension.valor ≤ plazoMaxSuspensionReglasAniosArt177_16.valor) &&
  match causal with
  | .estadoExcepcionArt164 =>
      aprobadoPresidente && decide (impactoPIBBps.valor > umbralImpactoExcepcionPIBBpsArt177_16.valor)
  | .recesionEconomicaGrave =>
      aprobadoAsambleaMayoriaCalificada

def extensionSuspensionReglasValidaArt177_16
    (aniosAdicionales : Anios) (reanudacionPerjudicial : Bool) : Bool :=
  reanudacionPerjudicial &&
  decide (aniosAdicionales.valor ≥ 1 && aniosAdicionales.valor ≤ plazoMaxExtensionSuspensionAniosArt177_16.valor)

/-- Art. 177-innum-17 COPLAFIP: metas totales SPNF hasta el `15` de abril y metas del PGE dentro
    de los `7` días siguientes. -/
def diaLimiteMetasSPNFAbrilArt177_17 : Nat := 15
def plazoMetasPGEDiasArt177_17 : Dias := ⟨7⟩

def determinacionMetasEnPlazoArt177_17
    (mesDeterminacion diaDeterminacion : Nat) (diasPosteriorPGE : Dias) : Bool :=
  decide ((mesDeterminacion < 4 && mesDeterminacion ≥ 1) ||
          (mesDeterminacion == 4 && diaDeterminacion ≥ 1 && diaDeterminacion ≤ diaLimiteMetasSPNFAbrilArt177_17)) &&
  decide (diasPosteriorPGE.valor ≤ plazoMetasPGEDiasArt177_17.valor)

/-- Art. 177-innum-18 COPLAFIP: procedimiento de metas sectoriales ante Comité Nacional de
    Coordinación Fiscal (`2d` propuesta, `5d` decisión mayoría simple, `2d` reenvío, `3d` segunda
    decisión con rechazo/modificación por `2/3`, `1d` comunicación; subsidiariamente fija el MEF). -/
def plazoPropuestaMEFDiasArt177_18 : Dias := ⟨2⟩
def plazoComitePrimeraDecisionDiasArt177_18 : Dias := ⟨5⟩
def plazoReenvioMEFDiasArt177_18 : Dias := ⟨2⟩
def plazoComiteSegundaDecisionDiasArt177_18 : Dias := ⟨3⟩
def plazoComunicacionComiteDiasArt177_18 : Dias := ⟨1⟩

def mayoriaDosTerciosComiteArt177_18 (votos totalMiembros : Nat) : Bool :=
  totalMiembros > 0 && decide (votos * 3 ≥ totalMiembros * 2)

def procedimientoMetasSectorialesEnPlazoArt177_18
    (dPropuesta dComite1 dReenvio dComite2 dComunicacion : Dias)
    (huboObservacion : Bool) : Bool :=
  let etapa1 :=
    decide (dPropuesta.valor ≤ plazoPropuestaMEFDiasArt177_18.valor) &&
    decide (dComite1.valor ≤ plazoComitePrimeraDecisionDiasArt177_18.valor) &&
    decide (dComunicacion.valor ≤ plazoComunicacionComiteDiasArt177_18.valor)
  if !huboObservacion then etapa1
  else etapa1 &&
    decide (dReenvio.valor ≤ plazoReenvioMEFDiasArt177_18.valor) &&
    decide (dComite2.valor ≤ plazoComiteSegundaDecisionDiasArt177_18.valor)

/-- Art. 177-innum-19 COPLAFIP: publicación mediante acuerdo ministerial y fijación anual. -/
def publicacionObjetivosFiscalesValidaArt177_19
    (medianteAcuerdoMinisterial fijacionAnual : Bool) : Bool :=
  medianteAcuerdoMinisterial && fijacionAnual

/-- Art. 177-innum-20 COPLAFIP: publicación de metas fiscales del SPNF hasta el `30` de abril
    (referenciales para Seguridad Social sin afectar derechos prestacionales). -/
def diaLimitePublicacionAbrilArt177_20 : Nat := 30

def publicacionMetasAbrilValidaArt177_20
    (mesPublicacion diaPublicacion : Nat) (afectaDerechosPrestacionales : Bool) : Bool :=
  !afectaDerechosPrestacionales &&
  decide ((mesPublicacion ≥ 1 && mesPublicacion < 4) ||
          (mesPublicacion == 4 && diaPublicacion ≥ 1 && diaPublicacion ≤ diaLimitePublicacionAbrilArt177_20))

/-- Art. 177-innum-21 COPLAFIP: integración del Comité Nacional de Coordinación Fiscal con
    exactamente `11` miembros con voz y voto, presidido por representante del Presidente. -/
def miembrosComiteFiscalArt177_21 : Nat := 11

def integracionComiteFiscalValidaArt177_21
    (numeroMiembros : Nat) (todosConVozYVoto presideDelegadoPresidente : Bool) : Bool :=
  decide (numeroMiembros == miembrosComiteFiscalArt177_21) &&
  todosConVozYVoto && presideDelegadoPresidente

/-- Art. 177-innum-22 COPLAFIP: comprobación consolidada del cumplimiento mediante proformas,
    presupuestos aprobados, ejecución semestral, liquidados y boletines mensuales de deuda. -/
def comprobacionReglasCompletaArt177_22
    (proformas aprobados ejecucionSemestral liquidados boletinesMensualesDeuda : Bool) : Bool :=
  proformas && aprobados && ejecucionSemestral && liquidados && boletinesMensualesDeuda

/-- Art. 177-innum-23 COPLAFIP: publicación trimestral (`3` meses) de informes de seguimiento y
    ejecución de medidas preventivas. -/
def periodicidadInformeTrimestralMesesArt177_23 : Meses := ⟨3⟩

def informeTrimestralOportunoArt177_23
    (mesesPeriodo : Meses) (activaMedidasPreventivas : Bool) : Bool :=
  activaMedidasPreventivas &&
  decide (mesesPeriodo.valor ≥ 1 && mesesPeriodo.valor ≤ periodicidadInformeTrimestralMesesArt177_23.valor)

/-- Art. 177-innum-24 COPLAFIP: informe anual de cumplimiento del ejercicio inmediato anterior y
    activación de medidas correctivas ante incumplimientos o desvíos. -/
def evaluacionAnualRequiereCorrectivosArt177_24
    (informeAnualPublicado existeIncumplimientoODesvio : Bool) : Bool :=
  informeAnualPublicado && existeIncumplimientoODesvio

/-- Art. 177-innum-25 COPLAFIP: cuando la deuda supera el `95 %` (`9500` bps) del límite legal,
    se prohíbe incremento neto de deuda y solo se habilitan operaciones de tesorería `≤ 360` días. -/
def umbralAlertaDeudaBpsArt177_25 : PuntosBase := ⟨9500⟩
def plazoMaxTesoreriaAlertaDiasArt177_25 : Dias := ⟨360⟩

def deudaEnZonaAlertaArt177_25 (saldoDeuda limiteLegal : CentavosUSD) : Bool :=
  decide (saldoDeuda.valor * 10000 > limiteLegal.valor * umbralAlertaDeudaBpsArt177_25.valor)

def operacionBajoAlertaDeudaPermitidaArt177_25
    (saldoDeuda limiteLegal : CentavosUSD) (riesgoGestionFiscal implicaIncrementoNeto esTesoreria : Bool)
    (plazoTesoreria : Dias) : Bool :=
  if deudaEnZonaAlertaArt177_25 saldoDeuda limiteLegal || riesgoGestionFiscal then
    !implicaIncrementoNeto && esTesoreria &&
    decide (plazoTesoreria.valor ≤ plazoMaxTesoreriaAlertaDiasArt177_25.valor)
  else true

/-- Art. 177-innum-26 COPLAFIP: advertencia motivada por riesgo fiscal con plazo de `1` mes para
    adoptar medidas mitigadoras e informe a la CGE. -/
def plazoMitigacionAdvertenciaMesesArt177_26 : Meses := ⟨1⟩

def respuestaAdvertenciaValidaArt177_26
    (mesesRespuesta : Meses) (adoptaMedidas informadoCGE : Bool) : Bool :=
  adoptaMedidas && informadoCGE &&
  decide (mesesRespuesta.valor ≤ plazoMitigacionAdvertenciaMesesArt177_26.valor)

/-- Art. 177-innum-27 COPLAFIP: constatación de incumplimiento obliga a comunicar hallazgos para
    correctivos necesarios. -/
def comunicacionHallazgosCumplidaArt177_27 (constataIncumplimiento comunicadaEntidad : Bool) : Bool :=
  !constataIncumplimiento || comunicadaEntidad

/-- Art. 177-innum-28 COPLAFIP: plan de fortalecimiento y sostenibilidad fiscal: aprobación de
    reformas presupuestarias en `15` días desde el incumplimiento; vigencia de `2` años (no revocable;
    terminación anticipada solo por cumplimiento previo + informe favorable MEF). -/
def plazoReformasPlanDiasArt177_28 : Dias := ⟨15⟩
def vigenciaPlanAniosArt177_28 : Anios := ⟨2⟩

def planFortalecimientoValidoArt177_28
    (diasAprobacionReformas : Dias) (aniosVigencia : Anios)
    (contenidosMinimosCompletos revocado cumpleAntes informeFavorableMEF : Bool) : Bool :=
  contenidosMinimosCompletos && !revocado &&
  decide (diasAprobacionReformas.valor ≤ plazoReformasPlanDiasArt177_28.valor) &&
  (decide (aniosVigencia.valor ≥ vigenciaPlanAniosArt177_28.valor) ||
    (cumpleAntes && informeFavorableMEF))

/-- Art. 177-innum-29 COPLAFIP: registro del plan de fortalecimiento en el Subsistema de
    Información de Finanzas Públicas en plazo máximo de `1` mes. -/
def plazoRegistroPlanMesesArt177_29 : Meses := ⟨1⟩

def registroPlanSIFIPValidoArt177_29 (mesesDesdeConstatacion : Meses) : Bool :=
  decide (mesesDesdeConstatacion.valor ≤ plazoRegistroPlanMesesArt177_29.valor)

/-- Art. 177-innum-30 COPLAFIP: seguimiento trimestral (`3` meses) y aplicación de medidas
    correctivas por desviaciones en máximo `30` días, con publicación web. -/
def periodicidadSeguimientoPlanMesesArt177_30 : Meses := ⟨3⟩
def plazoCorrectivosDesviacionDiasArt177_30 : Dias := ⟨30⟩

def seguimientoPlanCorrectivosValidoArt177_30
    (mesesInforme : Meses) (hayDesviacion : Bool) (diasAplicacionCorrectivos : Dias) (publicadoWeb : Bool) : Bool :=
  publicadoWeb &&
  decide (mesesInforme.valor ≥ 1 && mesesInforme.valor ≤ periodicidadSeguimientoPlanMesesArt177_30.valor) &&
  (!hayDesviacion || decide (diasAplicacionCorrectivos.valor ≤ plazoCorrectivosDesviacionDiasArt177_30.valor))

/-- Art. 178 COPLAFIP: responsabilidad por cumplimiento estricto de asignaciones aprobadas y metas. -/
def gestionPresupuestariaConformeArt178 (observaAsignacionesAprobadas cumpleMetas : Bool) : Bool :=
  observaAsignacionesAprobadas && cumpleMetas

/-- Art. 179 COPLAFIP: tipificación de infracciones presupuestarias. -/
def esInfraccionPresupuestariaSancionableArt179 (inf : InfraccionPresupuestariaArt179) (justificada : Bool) : Bool :=
  match inf with
  | .negarInjustificadamenteInfoMEF => !justificada
  | _ => true

/-- Art. 180 COPLAFIP: responsabilidad administrativa determinada por la CGE por omisión del plan o
    incumplimiento de reglas fiscales. -/
def incurreResponsabilidadAdministrativaArt180
    (omitePlan incumpleReglaFiscal determinadoPorCGE : Bool) : Bool :=
  determinadoPorCGE && (omitePlan || incumpleReglaFiscal)

/-- DG 1 COPLAFIP: prohibición absoluta de crear cuentas o fondos sin autorización del ente rector. -/
def cuentaOFondoPermitidoDG1 (autorizadoPorEnteRectorSINFIP : Bool) : Bool :=
  autorizadoPorEnteRectorSINFIP

/-- DG 2 COPLAFIP: compromiso de recursos públicos exige fuente de financiamiento identificada o
    inclusión presupuestaria en el ejercicio fiscal correspondiente. -/
def instrumentoCompromisoAplicableDG2
    (fuenteFinanciamientoIdentificada consideradoEnPresupuestoEjercicio : Bool) : Bool :=
  fuenteFinanciamientoIdentificada || consideradoEnPresupuestoEjercicio

/-- DG 4 COPLAFIP: tasas del PGE por servicios cuantificables e inmediatos actualizables cada `2` años. -/
def periodicidadActualizacionTasasAniosDG4 : Anios := ⟨2⟩

def tasaServicioPublicoValidaDG4
    (servicioCuantificableEInmediato aprobadaMaximaAutoridad : Bool) (aniosDesdeActualizacion : Anios) : Bool :=
  servicioCuantificableEInmediato && aprobadaMaximaAutoridad &&
  decide (aniosDesdeActualizacion.valor ≤ periodicidadActualizacionTasasAniosDG4.valor)

/-- DG 5 COPLAFIP: sumisión a otra jurisdicción/legislación extranjera requiere autorización previa
    del Procurador General del Estado. -/
def otraJurisdiccionContratoPermitidaDG5 (autorizadoPorProcuradorGeneral : Bool) : Bool :=
  autorizadoPorProcuradorGeneral

/-- DG 7 COPLAFIP: depósitos de encaje bancario en títulos del Estado Central con repago `< 360` días
    hasta máximo `75 %` (`7500` bps) del total del encaje; prohibida presión funcionaria. -/
def plazoMaxEncajeTitulosDiasDG7 : Dias := ⟨360⟩
def topeMaxEncajeTitulosBpsDG7 : PuntosBase := ⟨7500⟩

def depositoEncajeEnTitulosValidoDG7
    (montoTitulos totalEncaje : CentavosUSD) (plazoRepago : Dias) (libreDePresion : Bool) : Bool :=
  libreDePresion &&
  decide (plazoRepago.valor < plazoMaxEncajeTitulosDiasDG7.valor) &&
  decide (montoTitulos.valor * 10000 ≤ totalEncaje.valor * topeMaxEncajeTitulosBpsDG7.valor)

/-- DG 8 COPLAFIP: acreditación de formación en planificación o finanzas en directivos ejecutivos. -/
def requisitoDirectivoPlanificacionFinanzasDG8
    (acreditaFormacion preferenciaIAEN : Bool) : Bool :=
  acreditaFormacion || preferenciaIAEN

/-- DG 10 COPLAFIP: personas jurídicas privadas con capital accionario estatal `> 50 %` (`5000` bps)
    tienen el mismo tratamiento que público para asignación de recursos y anticipos en obra pública. -/
def umbralCapitalEstatalBpsDG10 : PuntosBase := ⟨5000⟩

def tieneTratamientoPublicoObraDG10 (participacionEstatalBps : PuntosBase) : Bool :=
  decide (participacionEstatalBps.valor > umbralCapitalEstatalBpsDG10.valor &&
          participacionEstatalBps.valor ≤ 10000)

/-- DG 11 COPLAFIP: constitución y gestión de fideicomisos con recursos públicos. -/
def fideicomisoPublicoValidoDG11
    (esEPNacionalOEFP esRecursoPrivadoEnBancaPublica casoExcepcional
     enInstitucionFinancieraPublica autorizacionMEF comunicadoMEF : Bool) : Bool :=
  comunicadoMEF &&
  if esEPNacionalOEFP then esRecursoPrivadoEnBancaPublica || autorizacionMEF
  else casoExcepcional && enInstitucionFinancieraPublica && autorizacionMEF

/-- DG 12 COPLAFIP: transacciones digitales del PGE en plataforma informática tienen igual validez
    que firma ológrafa y exigen archivo de soportes. -/
def transaccionDigitalPGEValidaDG12
    (claveSistemaOficial archivaSoportes infoVeraz : Bool) : Bool :=
  claveSistemaOficial && archivaSoportes && infoVeraz

/-- DG 14 COPLAFIP: compensación temporal de gastos permanentes (educación, salud, justicia) con
    ingresos no permanentes desde `2011` durante `4` ejercicios fiscales. -/
def anioInicioCompensacionDG14 : Nat := 2011
def duracionCompensacionEjerciciosDG14 : Anios := ⟨4⟩

def compensacionPetroleraPermitidaDG14 (anioEjercicio : Nat) (sectorEducacionSaludJusticia : Bool) : Bool :=
  sectorEducacionSaludJusticia &&
  decide (anioEjercicio ≥ anioInicioCompensacionDG14 &&
          anioEjercicio < anioInicioCompensacionDG14 + duracionCompensacionEjerciciosDG14.valor)

/-- DG 15 COPLAFIP: exoneración a la Administración Pública de la garantía del `10 %` (`1000` bps)
    en procesos de remate. -/
def garantiaRemateExoneradaBpsDG15 : PuntosBase := ⟨1000⟩

def garantiaExigibleEnRemateBpsDG15 (esAdministracionPublica : Bool) : PuntosBase :=
  if esAdministracionPublica then ⟨0⟩ else garantiaRemateExoneradaBpsDG15

/-- DG 17 COPLAFIP: jurisdicción coactiva del MTOP, con exclusión de contratación pública (LOSNCP). -/
def coactivaMTOPProcedeDG17 (esContratacionPublicaLOSNCP creditoAFavorMTOP : Bool) : Bool :=
  creditoAFavorMTOP && !esContratacionPublicaLOSNCP

/-- DG 18 COPLAFIP: garantía de prevalencia: solo derogable o reformable expresamente por ley de
    igual jerarquía (Art. 425 inc. 3 CRE). -/
def reformaODerogatoriaCOPLAFIPValidaDG18 (esDisposicionExpresa esLeyIgualJerarquia : Bool) : Bool :=
  esDisposicionExpresa && esLeyIgualJerarquia

/-- DG 20 COPLAFIP: excepción de cobro de aporte de transferencias a organismos de integración para
    el Banco del Pacífico S.A. -/
def aplicaCobroAporteIntegracionDG20 (esBancoDelPacifico : Bool) : Bool :=
  !esBancoDelPacifico

/-- DG 21 COPLAFIP: liquidación del aporte estatal pendiente del `40 %` (`4000` bps) de pensiones
    jubilares al IESS aplicando rendimiento promedio ponderado de cartera BIESS. -/
def aporteEstatalPensionesBpsDG21 : PuntosBase := ⟨4000⟩

def liquidacionAporteIESSDG21 (montoPensionesCentavos : CentavosUSD) (tasaRendimientoBIESSBps : PuntosBase) : CentavosUSD :=
  let capitalAdeudado := aplicarPuntosBase montoPensionesCentavos.valor aporteEstatalPensionesBpsDG21
  let interes := aplicarPuntosBase capitalAdeudado tasaRendimientoBIESSBps
  ⟨capitalAdeudado + interes⟩

/-- DG 22 y DG 23 COPLAFIP: depósito en la Cuenta Única del Tesoro Nacional de remates aduaneros
    de decomiso definitivo y multas judiciales. -/
def depositoCuentaUnicaTesoroValidoDG22_23
    (depositadoEnCuentaUnicaTesoro : Bool) : Bool :=
  depositadoEnCuentaUnicaTesoro

/-- DG 24 COPLAFIP: transferencia obligatoria al PGE del `5` por mil (`50` bps) de ingresos
    presupuestados (GADs, EPs, Seguridad Social, EFP y privadas con participación pública),
    excluyendo empréstitos, donaciones y saldos iniciales de caja. -/
def tasaAporteFinanciamientoCGEBpsDG24 : PuntosBase := ⟨50⟩

def aporteCincoPorMilCGEDG24
    (ingresosPresupuestados emprestitos donaciones saldosInicialesCaja : CentavosUSD) : CentavosUSD :=
  let base := ingresosPresupuestados.valor - (emprestitos.valor + donaciones.valor + saldosInicialesCaja.valor)
  ⟨aplicarPuntosBase base tasaAporteFinanciamientoCGEBpsDG24⟩

/-- DG 25 COPLAFIP: criterio de valoración de bienes incautados por UGEDEP AGD-CFN. -/
def criterioValoracionBienIncautadoDG25
    (tipo : TipoBienIncautadoDG25) (tieneDeclaracionSRIAnterior : Bool) : CriterioValoracionDG25 :=
  match tipo with
  | .inmueble => .avaluoCatastral
  | .vehiculoRegistrado => .valorMatricula
  | .compania => if tieneDeclaracionSRIAnterior then .patrimonioDeclaradoSRI else .valorNominalAcciones
  | .otroBienMueble => .avaluoPericial

/-- DG 29 COPLAFIP: depósito de multas pecuniarias COPLAFIP en Cuenta Única del Tesoro Nacional. -/
def depositoMultasCOPLAFIPValidoDG29 (enCuentaUnicaTesoroBCE : Bool) : Bool :=
  enCuentaUnicaTesoroBCE

/-- DG 30 COPLAFIP: prohibición absoluta de intervenir o disponer fondos/reservas de Seguridad Social. -/
def intervencionFondosSeguridadSocialPermitidaDG30 (intervieneODisponeFondos : Bool) : Bool :=
  !intervieneODisponeFondos

/-- DG 33 a DG 36 COPLAFIP: exoneración tributaria, municipal, notarial, registral y vehicular
    en operaciones de bienes muebles/inmuebles del sector público. -/
def exoneracionTributariaBienesPublicosDG33_34
    (intervieneEntidadPublica cumpleRequisitosForma : Bool) : Bool :=
  intervieneEntidadPublica && cumpleRequisitosForma

def exoneracionMatriculacionYMueblesPublicosDG35_36
    (entidadPublicaAdquirenteOBeneficiaria : Bool) : Bool :=
  entidadPublicaAdquirenteOBeneficiaria

/-- DT 1 y DT 2 COPLAFIP: plazos de `30` días para crear Banco de Proyectos y `120` días para
    dictar instrumentos y metodologías de planificación nacional. -/
def plazoBancoProyectosDiasDT1 : Dias := ⟨30⟩
def plazoMetodologiasPlanificacionDiasDT2 : Dias := ⟨120⟩

def plazosInicialesPlanificacionEnTerminoDT1_2 (diasBancoProyectos diasMetodologias : Dias) : Bool :=
  decide (diasBancoProyectos.valor ≤ plazoBancoProyectosDiasDT1.valor) &&
  decide (diasMetodologias.valor ≤ plazoMetodologiasPlanificacionDiasDT2.valor)

/-- DT 4 COPLAFIP: aprobación de proforma GAD condicionada a PDOT aprobado tras el `31/12/2011`. -/
def fechaLimitePDOT_DT4 : FechaCalendario := ⟨2011, 12, 31⟩

def proformaGADPermitidaDT4 (fechaAprobacion : FechaCalendario) (pdotAprobado : Bool) : Bool :=
  fechaLe fechaAprobacion fechaLimitePDOT_DT4 || pdotAprobado

/-- DT 7 y DT 9 COPLAFIP: reglamento financiero en máximo `90` días y asignaciones transitorias a
    empresas anónimas mayoritariamente estatales hasta su transformación en EP. -/
def plazoReglamentoFinanzasDiasDT7 : Dias := ⟨90⟩

def reglamentoYTransicionEPValidosDT7_9
    (diasExpedicionReglamento : Dias) (afectaAsignacionGAD2010 transformadaEnEP esMayoriaEstatal : Bool) : Bool :=
  !afectaAsignacionGAD2010 &&
  decide (diasExpedicionReglamento.valor ≤ plazoReglamentoFinanzasDiasDT7.valor) &&
  (transformadaEnEP || esMayoriaEstatal)

/-- DT 11 COPLAFIP: extinción de pasivos sin sustento en empresas incautadas y presunción respecto
    a parientes hasta `4`to grado de consanguinidad y `2`do de afinidad. -/
def maxGradoConsangAGD_DT11 : Nat := 4
def maxGradoAfinidadAGD_DT11 : Nat := 2

def acreedorVinculadoExtincionPasivoDT11
    (gradoConsanguinidad gradoAfinidad : Nat) (sinSustentoDocumental : Bool) : Bool :=
  sinSustentoDocumental ||
  (gradoConsanguinidad ≥ 1 && gradoConsanguinidad ≤ maxGradoConsangAGD_DT11) ||
  (gradoAfinidad ≥ 1 && gradoAfinidad ≤ maxGradoAfinidadAGD_DT11)

/-- DT 14 COPLAFIP: regularización contable CDR/CPG a valor facial en `30` días y plazo de `1` año
    (`12` meses) para cobro/compensación antes de convertirse en obligación natural. -/
def plazoRegularizacionCDR_DiasDT14 : Dias := ⟨30⟩
def plazoCobroCPG_MesesDT14 : Meses := ⟨12⟩

def regularizacionYExigibilidadCPG_DT14
    (diasRegularizacion : Dias) (mesesDesdeConvocatoria : Meses) (aValorFacial : Bool) : Bool :=
  aValorFacial &&
  decide (diasRegularizacion.valor ≤ plazoRegularizacionCDR_DiasDT14.valor) &&
  decide (mesesDesdeConvocatoria.valor ≤ plazoCobroCPG_MesesDT14.valor)

/-- DT 15 COPLAFIP: fuero judicial (Corte Nacional vs. Corte Provincial) desde el `01/01/2010`
    para autoridades y administradores relacionados con la ex AGD. -/
def fechaInicioFueroAGD_DT15 : FechaCalendario := ⟨2010, 1, 1⟩

def fueroAplicableAGD_DT15 (fechaActo : FechaCalendario) (esAltaAutoridadFideicomiso : Bool) :
    Option OrganoFueroAGD_DT15 :=
  if fechaLe fechaInicioFueroAGD_DT15 fechaActo then
    some (if esAltaAutoridadFideicomiso then .corteNacionalJusticia else .corteProvincialJusticia)
  else none

/-- DT 17 COPLAFIP: indemnización de `5` SBU por año con tope de `175` SBU; denuncia obligatoria
    por incrementos patrimoniales hasta `5` años y parientes `4`to/`2`do grado. -/
def sbuPorAnioDT17 : SBU := ⟨5⟩
def topeMaximoSBUDT17 : SBU := ⟨175⟩
def aniosRevisionPatrimonialDT17 : Anios := ⟨5⟩
def maxConsangPatrimonialDT17 : Nat := 4
def maxAfinidadPatrimonialDT17 : Nat := 2

def indemnizacionNoSeleccionadoSBUDT17 (aniosServicio : Anios) : SBU :=
  ⟨Nat.min (aniosServicio.valor * sbuPorAnioDT17.cantidad) topeMaximoSBUDT17.cantidad⟩

def obligaDenunciaIncrementoPatrimonialDT17
    (aniosDesdeCese : Anios) (gradoConsang gradoAfinidad : Nat) (incrementoInjustificado : Bool) : Bool :=
  incrementoInjustificado &&
  decide (aniosDesdeCese.valor ≤ aniosRevisionPatrimonialDT17.valor) &&
  ((gradoConsang ≥ 1 && gradoConsang ≤ maxConsangPatrimonialDT17) ||
   (gradoAfinidad ≥ 1 && gradoAfinidad ≤ maxAfinidadPatrimonialDT17))

/-- DT 20 y DT 21 COPLAFIP: plazo máximo de `180` días para normativa de atrasos y techos
    presupuestarios (obligatorio desde ejercicio fiscal `2022`). -/
def plazoNormativaAtrasosYTechosDiasDT20_21 : Dias := ⟨180⟩
def anioInicioTechosObligatoriosDT21 : Nat := 2022

def normativaAtrasosYTechosEnReglaDT20_21
    (diasAtrasos diasTechos : Dias) (anioEjercicio : Nat) (techosComunicados : Bool) : Bool :=
  decide (diasAtrasos.valor ≤ plazoNormativaAtrasosYTechosDiasDT20_21.valor) &&
  decide (diasTechos.valor ≤ plazoNormativaAtrasosYTechosDiasDT20_21.valor) &&
  (decide (anioEjercicio < anioInicioTechosObligatoriosDT21) || techosComunicados)

/-- DT 22 COPLAFIP: estrategia de reducción de CETES en `90` días de `2021`, plazo máximo `10` años,
    sin incrementar saldo anual e informe de cumplimiento dentro de `30` días posteriores al cierre. -/
def plazoPresentacionEstrategiaCETESDiasDT22 : Dias := ⟨90⟩
def plazoMaxReduccionCETESAniosDT22 : Anios := ⟨10⟩
def plazoInformeAnualCETESDiasDT22 : Dias := ⟨30⟩
def anioEstrategiaCETES_DT22 : Nat := 2021

def estrategiaCETESValidaDT22
    (anioPresentacion : Nat) (diasPresentacion : Dias) (aniosHorizonte : Anios)
    (saldoFinal saldoAnterior : CentavosUSD) (diasInformeAnual : Dias) : Bool :=
  decide (anioPresentacion == anioEstrategiaCETES_DT22) &&
  decide (diasPresentacion.valor ≤ plazoPresentacionEstrategiaCETESDiasDT22.valor) &&
  decide (aniosHorizonte.valor ≥ 1 && aniosHorizonte.valor ≤ plazoMaxReduccionCETESAniosDT22.valor) &&
  decide (saldoFinal.valor ≤ saldoAnterior.valor) &&
  decide (diasInformeAnual.valor ≤ plazoInformeAnualCETESDiasDT22.valor)

/-- DT 23 y DT 24 COPLAFIP: Notas del Tesoro dentro de `24` meses desde `01/01/2021` hasta el
    monto desinvertido en CETES; estandarización de títulos valores en máximo `5` años. -/
def ventanaNotasTesoroMesesDT23 : Meses := ⟨24⟩
def plazoEstandarizacionTitulosAniosDT24 : Anios := ⟨5⟩

def transicionNotasYEstandarizacionValidaDT23_24
    (mesesDesdeVigencia : Meses) (notasColocadas cetesDesinvertidos : CentavosUSD)
    (aniosEstandarizacion : Anios) : Bool :=
  decide (aniosEstandarizacion.valor ≤ plazoEstandarizacionTitulosAniosDT24.valor) &&
  if mesesDesdeVigencia.valor ≤ ventanaNotasTesoroMesesDT23.valor then
    decide (notasColocadas.valor ≤ cetesDesinvertidos.valor)
  else true

/-- DT 25 COPLAFIP: entrada en vigencia de reglas de gasto primario computable y resultado primario
    desde el ejercicio fiscal `2022`. -/
def anioVigenciaReglasFiscalesDT25 : Nat := 2022

def reglasFiscalesVigentesDT25 (anioEjercicio : Nat) : Bool :=
  decide (anioEjercicio ≥ anioVigenciaReglasFiscalesDT25)

/-- DT 26 COPLAFIP: trayectoria transitoria de convergencia de deuda pública:
    `57 %` (`5700` bps) hasta `2025`, `45 %` (`4500` bps) hasta `2030`, `40 %` (`4000` bps) desde `2032`;
    normativa en `90` días. -/
def techoDeuda2025BpsDT26 : PuntosBase := ⟨5700⟩
def techoDeuda2030BpsDT26 : PuntosBase := ⟨4500⟩
def techoDeuda2032BpsDT26 : PuntosBase := ⟨4000⟩
def anioHito1DT26 : Nat := 2025
def anioHito2DT26 : Nat := 2030
def anioHito3DT26 : Nat := 2032
def plazoNormativaConvergenciaDiasDT26 : Dias := ⟨90⟩

def techoTransitorioDeudaBpsDT26 (anio : Nat) : Option PuntosBase :=
  if anio ≤ anioHito1DT26 then some techoDeuda2025BpsDT26
  else if anio ≤ anioHito2DT26 then some techoDeuda2030BpsDT26
  else if anio ≥ anioHito3DT26 then some techoDeuda2032BpsDT26
  else none

def convergenciaDeudaEnMetaDT26
    (anio : Nat) (deudaPublica pib : CentavosUSD) (diasNormativa : Dias) : Bool :=
  decide (diasNormativa.valor ≤ plazoNormativaConvergenciaDiasDT26.valor) &&
  match techoTransitorioDeudaBpsDT26 anio with
  | some lim => decide (deudaPublica.valor * 10000 ≤ pib.valor * lim.valor)
  | none => decide (deudaPublica.valor * 10000 ≤ pib.valor * techoDeuda2030BpsDT26.valor)

/-- DT 27 COPLAFIP: acumulación del fondo de estabilización solo tras cumplir la regla de deuda. -/
def fondoEstabilizacionAcumulaDT27 (reglaDeudaCumplida : Bool) : Bool :=
  reglaDeudaCumplida

/-- DT 28 COPLAFIP: revisión de resoluciones de fondos de pensiones y salud en máximo `6` meses sin
    desconocer ni reducir contribuciones estatales legales. -/
def plazoRevisionSeguridadSocialMesesDT28 : Meses := ⟨6⟩

def revisionResolucionesSeguridadSocialValidaDT28
    (mesesRevision : Meses) (reduceContribucionEstatalLegal imponeAporteAdicional : Bool) : Bool :=
  !reduceContribucionEstatalLegal && !imponeAporteAdicional &&
  decide (mesesRevision.valor ≤ plazoRevisionSeguridadSocialMesesDT28.valor)

/-- DT 29 COPLAFIP: liquidación presupuestaria de entidades fuera del PGE hasta el `31` de marzo del
    año siguiente aplicable hasta el ejercicio fiscal `2022`. -/
def anioTopeLiquidacionExtendidaDT29 : Nat := 2022
def mesLimiteLiquidacionDT29 : Nat := 3
def diaLimiteLiquidacionDT29 : Nat := 31

def liquidacionFueraPGEEnPlazoDT29
    (anioEjercicio mesLiquidacion diaLiquidacion : Nat) : Bool :=
  decide (anioEjercicio ≤ anioTopeLiquidacionExtendidaDT29) &&
  decide ((mesLiquidacion ≥ 1 && mesLiquidacion < mesLimiteLiquidacionDT29) ||
          (mesLiquidacion == mesLimiteLiquidacionDT29 &&
           diaLiquidacion ≥ 1 && diaLiquidacion ≤ diaLimiteLiquidacionDT29))

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % de las 96 unidades del Bloque03
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-177-innum-3", categoria := .regla_determinista, resumen := "Regla de deuda consolidada SPNF y Seguridad Social con tope 40 % PIB e inclusión de títulos < 360 días.", funcionesAsociadas := ["techoDeudaSPNFBpsArt177_3", "plazoTitulosCortoPlazoDiasArt177_3", "deudaConsolidadaEnTechoArt177_3", "esTituloDeudaReglaFiscalArt177_3"] }
  , { unidadId := "art-177-innum-4", categoria := .regla_derrotable, resumen := "Límites de endeudamiento GAD: 200 % saldo y 25 % servicio, ampliables a 300 % y 40 % en agua y saneamiento.", funcionesAsociadas := ["endeudamientoGADPermitidoArt177_4"] }
  , { unidadId := "art-177-innum-5", categoria := .regla_determinista, resumen := "Límites de endeudamiento de empresas públicas, autoridad de plan de sostenibilidad y prohibición de crédito.", funcionesAsociadas := ["autoridadPlanFortalecimientoEPArt177_5", "creditoEmpresaPublicaPermitidoArt177_5"] }
  , { unidadId := "art-177-innum-6", categoria := .regla_determinista, resumen := "Requisitos de capacidad de pago y prohibición de deuda para gasto permanente prestacional en Seguridad Social.", funcionesAsociadas := ["endeudamientoSeguridadSocialPermitidoArt177_6"] }
  , { unidadId := "art-177-innum-7", categoria := .regla_determinista, resumen := "Metas obligatorias de resultado primario no petrolero y metas indicativas trianuales del SPNF.", funcionesAsociadas := ["metaResultadoPrimarioVinculanteArt177_7", "horizonteIndicativoValidoArt177_7"] }
  , { unidadId := "art-177-innum-8", categoria := .regla_determinista, resumen := "Gasto primario computable del Gobierno Central (excluidas preasignaciones Art. 298 CRE) y su límite nominal.", funcionesAsociadas := ["gastoComputableGobiernoCentralArt177_8", "gastoComputableEnLimiteArt177_8"] }
  , { unidadId := "art-177-innum-9", categoria := .regla_determinista, resumen := "Gasto primario computable y límite nominal de modificación en otros niveles de gobierno.", funcionesAsociadas := ["limiteGastoComputableNivelGobiernoArt177_9"] }
  , { unidadId := "art-177-innum-10", categoria := .regla_derrotable, resumen := "Cláusula contracíclica: desvío > 2 pp y brecha negativa habilitan +1 % PIB por hasta 2 años con compensación en 2 años.", funcionesAsociadas := ["espacioContraciclicoPermitidoArt177_10", "compensacionContraciclicaCompletaArt177_10"] }
  , { unidadId := "art-177-innum-11", categoria := .regla_derrotable, resumen := "Exención de la regla de gasto computable por crecimiento constitucional de educación (DT 18) y salud (DT 22).", funcionesAsociadas := ["gastoComputableVerificableArt177_11"] }
  , { unidadId := "art-177-innum-12", categoria := .regla_determinista, resumen := "Metodología y crecimiento de largo plazo por el BCE actualizable cada 2 años con publicación electrónica.", funcionesAsociadas := ["actualizacionCrecimientoLPValidaArt177_12"] }
  , { unidadId := "art-177-innum-13", categoria := .regla_determinista, resumen := "Sujeción del crecimiento nominal del gasto permanente al límite de gasto primario y provisión de bienes de capital.", funcionesAsociadas := ["gastoPermanenteEnReglaArt177_13"] }
  , { unidadId := "art-177-innum-14", categoria := .regla_determinista, resumen := "Dictamen previo del MEF y fuente distinta al PGE para normativa y subsidios de Seguridad Social.", funcionesAsociadas := ["normativaSeguridadSocialValidaArt177_14"] }
  , { unidadId := "art-177-innum-15", categoria := .regla_determinista, resumen := "Fondo único de estabilización fiscal con excedentes de recursos no renovables y prohibición de preasignación.", funcionesAsociadas := ["excedenteFondoEstabilizacionArt177_15", "usoFondoEstabilizacionPermitidoArt177_15"] }
  , { unidadId := "art-177-innum-16", categoria := .regla_derrotable, resumen := "Cláusulas de escape hasta por 2 años fiscales (excepción > 1 % PIB o recesión grave) y prórroga máxima de 1 año.", funcionesAsociadas := ["suspensionReglaFiscalValidaArt177_16", "extensionSuspensionReglasValidaArt177_16"] }
  , { unidadId := "art-177-innum-17", categoria := .regla_determinista, resumen := "Plazo hasta el 15 de abril para metas totales SPNF y 7 días adicionales para metas del PGE.", funcionesAsociadas := ["determinacionMetasEnPlazoArt177_17"] }
  , { unidadId := "art-177-innum-18", categoria := .regla_determinista, resumen := "Procedimiento de metas sectoriales en Comité Fiscal (2d/5d/2d/3d/1d y mayoría de 2/3 para rechazo).", funcionesAsociadas := ["mayoriaDosTerciosComiteArt177_18", "procedimientoMetasSectorialesEnPlazoArt177_18"] }
  , { unidadId := "art-177-innum-19", categoria := .regla_determinista, resumen := "Publicación de objetivos y límites mediante acuerdo ministerial y actualización anual de reglas.", funcionesAsociadas := ["publicacionObjetivosFiscalesValidaArt177_19"] }
  , { unidadId := "art-177-innum-20", categoria := .regla_determinista, resumen := "Publicación de metas fiscales hasta el 30 de abril sin afectar derechos prestacionales de Seguridad Social.", funcionesAsociadas := ["publicacionMetasAbrilValidaArt177_20"] }
  , { unidadId := "art-177-innum-21", categoria := .regla_determinista, resumen := "Integración del Comité Nacional de Coordinación Fiscal con 11 miembros con voz y voto.", funcionesAsociadas := ["integracionComiteFiscalValidaArt177_21"] }
  , { unidadId := "art-177-innum-22", categoria := .regla_determinista, resumen := "Comprobación del cumplimiento de reglas fiscales con reportes consolidados presupuestarios y de deuda.", funcionesAsociadas := ["comprobacionReglasCompletaArt177_22"] }
  , { unidadId := "art-177-innum-23", categoria := .regla_determinista, resumen := "Publicación trimestral (3 meses) de informes de seguimiento y ejecución de medidas preventivas.", funcionesAsociadas := ["informeTrimestralOportunoArt177_23"] }
  , { unidadId := "art-177-innum-24", categoria := .regla_determinista, resumen := "Informe anual de cumplimiento del ejercicio anterior y activación de medidas correctivas.", funcionesAsociadas := ["evaluacionAnualRequiereCorrectivosArt177_24"] }
  , { unidadId := "art-177-innum-25", categoria := .regla_derrotable, resumen := "Alerta preventiva por deuda > 95 % del límite legal: bloqueo de endeudamiento neto y tesorería ≤ 360 días.", funcionesAsociadas := ["deudaEnZonaAlertaArt177_25", "operacionBajoAlertaDeudaPermitidaArt177_25"] }
  , { unidadId := "art-177-innum-26", categoria := .regla_determinista, resumen := "Advertencia motivada con plazo de 1 mes para mitigar riesgos e informe a Contraloría General del Estado.", funcionesAsociadas := ["respuestaAdvertenciaValidaArt177_26"] }
  , { unidadId := "art-177-innum-27", categoria := .regla_determinista, resumen := "Comunicación obligatoria de hallazgos ante constatación de incumplimiento de reglas fiscales.", funcionesAsociadas := ["comunicacionHallazgosCumplidaArt177_27"] }
  , { unidadId := "art-177-innum-28", categoria := .regla_derrotable, resumen := "Plan de fortalecimiento fiscal: reformas presupuestarias en 15 días, vigencia 2 años y terminación anticipada reglada.", funcionesAsociadas := ["planFortalecimientoValidoArt177_28"] }
  , { unidadId := "art-177-innum-29", categoria := .regla_determinista, resumen := "Registro del plan de fortalecimiento fiscal en el SINFIP en plazo máximo de 1 mes.", funcionesAsociadas := ["registroPlanSIFIPValidoArt177_29"] }
  , { unidadId := "art-177-innum-30", categoria := .regla_determinista, resumen := "Seguimiento trimestral (3 meses) del plan y aplicación de correctivos por desviación en máximo 30 días.", funcionesAsociadas := ["seguimientoPlanCorrectivosValidoArt177_30"] }
  , { unidadId := "art-178", categoria := .regla_determinista, resumen := "Responsabilidad por cumplimiento estricto de asignaciones aprobadas, objetivos y metas presupuestarias.", funcionesAsociadas := ["gestionPresupuestariaConformeArt178"] }
  , { unidadId := "art-179", categoria := .regla_determinista, resumen := "Catálogo cerrado de infracciones presupuestarias sancionables conforme a la Constitución y la ley.", funcionesAsociadas := ["esInfraccionPresupuestariaSancionableArt179"] }
  , { unidadId := "art-180", categoria := .regla_determinista, resumen := "Responsabilidad administrativa determinada por la CGE por omisión de plan fiscal o incumplimiento de reglas.", funcionesAsociadas := ["incurreResponsabilidadAdministrativaArt180"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Prohibición de crear cuentas o fondos públicos sin autorización del ente rector del SINFIP.", funcionesAsociadas := ["cuentaOFondoPermitidoDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_derrotable, resumen := "Exigencia de fuente de financiamiento identificada o inclusión presupuestaria previa para comprometer recursos.", funcionesAsociadas := ["instrumentoCompromisoAplicableDG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .no_operativa, resumen := "Facultad potestativa del ministerio de finanzas para solicitar auditorías a la Contraloría.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista, resumen := "Establecimiento de tasas en el PGE por servicios cuantificables e inmediatos y actualización bianual.", funcionesAsociadas := ["tasaServicioPublicoValidaDG4"] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista, resumen := "Autorización previa del Procurador General del Estado para someter contratos a jurisdicción extranjera.", funcionesAsociadas := ["otraJurisdiccionContratoPermitidaDG5"] }
  , { unidadId := "disposicion-general-sexta", categoria := .no_operativa, resumen := "Facultad del ministerio de finanzas para requerir asesoría previa obligatoria a la CGE en el SINFIP.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_determinista, resumen := "Depósitos de encaje en títulos del Estado Central con repago < 360 días y hasta 75 % del encaje.", funcionesAsociadas := ["depositoEncajeEnTitulosValidoDG7"] }
  , { unidadId := "disposicion-general-octava", categoria := .regla_derrotable, resumen := "Acreditación de formación en planificación y finanzas para directivos de la Función Ejecutiva.", funcionesAsociadas := ["requisitoDirectivoPlanificacionFinanzasDG8"] }
  , { unidadId := "disposicion-general-novena", categoria := .no_operativa, resumen := "Disposición programática de priorización presupuestaria para capacitación de servidores en planificación y finanzas.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima", categoria := .regla_determinista, resumen := "Tratamiento público para personas jurídicas privadas con capital estatal > 50 % en recursos y anticipos.", funcionesAsociadas := ["tieneTratamientoPublicoObraDG10"] }
  , { unidadId := "disposicion-general-decima-primera", categoria := .regla_derrotable, resumen := "Autorización del ente rector y comunicación para gestionar recursos públicos mediante fideicomisos.", funcionesAsociadas := ["fideicomisoPublicoValidoDG11"] }
  , { unidadId := "disposicion-general-decima-segunda", categoria := .regla_determinista, resumen := "Validez jurídica de transacciones digitales del PGE en plataforma oficial y deber de archivo de soportes.", funcionesAsociadas := ["transaccionDigitalPGEValidaDG12"] }
  , { unidadId := "disposicion-general-decima-tercera", categoria := .no_operativa, resumen := "Potestad administrativa para fijar el domicilio principal de entidades del sector público.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-cuarta", categoria := .regla_determinista, resumen := "Financiamiento temporal de gastos permanentes en educación, salud y justicia con ingresos no permanentes por 4 años desde 2011.", funcionesAsociadas := ["compensacionPetroleraPermitidaDG14"] }
  , { unidadId := "disposicion-general-decima-quinta", categoria := .regla_determinista, resumen := "Exoneración a la Administración Pública de la garantía del 10 % en procesos de remate.", funcionesAsociadas := ["garantiaExigibleEnRemateBpsDG15"] }
  , { unidadId := "disposicion-general-decima-sexta", categoria := .no_operativa, resumen := "Competencia reglamentaria conjunta sobre gestión, administración y uso de bienes públicos.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-septima", categoria := .regla_derrotable, resumen := "Jurisdicción coactiva del MTOP sobre créditos a su favor, exceptuando contratación pública LOSNCP.", funcionesAsociadas := ["coactivaMTOPProcedeDG17"] }
  , { unidadId := "disposicion-general-decima-octava", categoria := .regla_determinista, resumen := "Garantía de prevalencia: derogatoria o reforma del COPLAFIP solo expresa y por ley de igual jerarquía.", funcionesAsociadas := ["reformaODerogatoriaCOPLAFIPValidaDG18"] }
  , { unidadId := "disposicion-general-decima-novena", categoria := .definicion, resumen := "Asignación del Consejo de Planificación del Régimen Especial de Galápagos al Consejo de Gobierno.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-vigesima", categoria := .regla_derrotable, resumen := "Transferencias a organismos de integración y exención de cobro exclusiva al Banco del Pacífico S.A.", funcionesAsociadas := ["aplicaCobroAporteIntegracionDG20"] }
  , { unidadId := "disposicion-general-vigesima-primera", categoria := .regla_determinista, resumen := "Liquidación del aporte estatal pendiente del 40 % de pensiones IESS con tasa promedio ponderada del BIESS.", funcionesAsociadas := ["liquidacionAporteIESSDG21"] }
  , { unidadId := "disposicion-general-vigesima-segunda", categoria := .regla_determinista, resumen := "Depósito en la Cuenta Única del Tesoro Nacional del producto de remates aduaneros definitivos.", funcionesAsociadas := ["depositoCuentaUnicaTesoroValidoDG22_23"] }
  , { unidadId := "disposicion-general-vigesima-tercera", categoria := .regla_determinista, resumen := "Transferencia a la Cuenta Única del Tesoro Nacional de multas impuestas por tribunales y juzgados.", funcionesAsociadas := ["depositoCuentaUnicaTesoroValidoDG22_23"] }
  , { unidadId := "disposicion-general-vigesima-cuarta", categoria := .regla_derrotable, resumen := "Transferencia obligatoria del 5 por mil (50 bps) al PGE para financiar CGE, excluyendo empréstitos, donaciones y saldos iniciales.", funcionesAsociadas := ["aporteCincoPorMilCGEDG24"] }
  , { unidadId := "disposicion-general-vigesima-quinta", categoria := .regla_mixta, resumen := "Coactiva de UGEDEP AGD-CFN y reglas de valoración de bienes incautados (catastro, matrícula, SRI, nominal, perito).", funcionesAsociadas := ["criterioValoracionBienIncautadoDG25"] }
  , { unidadId := "disposicion-general-vigesima-sexta", categoria := .no_operativa, resumen := "Coordinación institucional entre ente rector de planificación y Defensoría del Pueblo.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-vigesima-septima", categoria := .estandar_abierto { unidadId := "disposicion-general-vigesima-septima", conceptoIndeterminado := "Principios de transparencia y estandarización para emisión de títulos valores públicos", motivoAbstencion := "Remisión cualitativa a principios técnicos y normativa secundaria sin umbral numérico determinista.", autoridadInterprete := "Ente rector de las finanzas públicas y Junta de Política y Regulación Monetaria y Financiera" }, resumen := "Principios cualitativos de transparencia y estandarización de títulos valores del SPNF y Seguridad Social.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-vigesima-octava", categoria := .estandar_abierto { unidadId := "disposicion-general-vigesima-octava", conceptoIndeterminado := "Precios de mercado y rendimientos semejantes a transacciones comparables en subasta pública", motivoAbstencion := "Estándar financiero comparativo de mercado que requiere valoración económica caso por caso.", autoridadInterprete := "Ente rector de las finanzas públicas y Contraloría General del Estado" }, resumen := "Operaciones de mercado de valores y subastas públicas bajo criterio de precios y rendimientos comparables.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-vigesima-novena", categoria := .regla_determinista, resumen := "Depósito de multas pecuniarias del COPLAFIP en la Cuenta Única del Tesoro Nacional en el BCE.", funcionesAsociadas := ["depositoMultasCOPLAFIPValidoDG29"] }
  , { unidadId := "disposicion-general-trigesima", categoria := .regla_determinista, resumen := "Carácter referencial para Seguridad Social y prohibición absoluta de intervenir o disponer sus fondos y reservas.", funcionesAsociadas := ["intervencionFondosSeguridadSocialPermitidaDG30"] }
  , { unidadId := "disposicion-general-trigesima-primera", categoria := .definicion, resumen := "Definición de los Consejos Directivos como órganos máximos de gobierno de la Seguridad Social.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-trigesima-segunda", categoria := .no_operativa, resumen := "Reproducción declarativa de fuentes constitucionales de financiamiento de la Seguridad Social (Art. 371 CRE).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-trigesima-tercera", categoria := .regla_determinista, resumen := "Exoneración tributaria fiscal (incluido IVA), notarial, registral y GAD en enajenaciones con el sector público.", funcionesAsociadas := ["exoneracionTributariaBienesPublicosDG33_34"] }
  , { unidadId := "disposicion-general-trigesima-cuarta", categoria := .regla_determinista, resumen := "Exoneración de impuestos municipales, tasas y contribuciones especiales de mejoras en inmuebles del sector público.", funcionesAsociadas := ["exoneracionTributariaBienesPublicosDG33_34"] }
  , { unidadId := "disposicion-general-trigesima-quinta", categoria := .regla_determinista, resumen := "Exoneración de matrícula vehicular anual, revisión técnica y tasas ambientales para vehículos del sector público.", funcionesAsociadas := ["exoneracionMatriculacionYMueblesPublicosDG35_36"] }
  , { unidadId := "disposicion-general-trigesima-sexta", categoria := .regla_determinista, resumen := "Exoneración de impuestos, tasas y contribuciones en transferencias de dominio de bienes muebles al sector público.", funcionesAsociadas := ["exoneracionMatriculacionYMueblesPublicosDG35_36"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Plazo de 30 días para crear el Banco de Proyectos del Art. 61.", funcionesAsociadas := ["plazosInicialesPlanificacionEnTerminoDT1_2"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Plazo de 120 días para dictar instrumentos y metodologías de planificación nacional.", funcionesAsociadas := ["plazosInicialesPlanificacionEnTerminoDT1_2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .no_operativa, resumen := "Asistencia técnica transitoria de planificación territorial a gobiernos autónomos descentralizados.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Plazo hasta el 31/12/2011 para planes PDOT de GADs como condición para aprobar proformas presupuestarias.", funcionesAsociadas := ["proformaGADPermitidaDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .no_operativa, resumen := "Integración transitoria del Consejo Nacional de Planificación.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .no_operativa, resumen := "Incorporación transitoria de proyectos plurianuales al Plan Anual de Inversiones.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista, resumen := "Plazo máximo de 90 días para expedir reglamento y vigencia presupuestaria 2010 sin afectar recursos GAD.", funcionesAsociadas := ["reglamentoYTransicionEPValidosDT7_9"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .no_operativa, resumen := "Potestad transitoria presidencial de revocatoria de comodatos de la administración central.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista, resumen := "Habilitación transitoria de asignaciones PGE a sociedades anónimas mayoritariamente estatales hasta convertirse en EP.", funcionesAsociadas := ["reglamentoYTransicionEPValidosDT7_9"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .no_operativa, resumen := "Traspaso administrativo de activos, fideicomisos y pasivos de la ex AGD a la UGEDEP AGD-CFN.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-primera", categoria := .regla_determinista, resumen := "Extinción de pasivos sin sustento en empresas incautadas y regla de parentesco hasta 4to consanguinidad y 2do afinidad.", funcionesAsociadas := ["acreedorVinculadoExtincionPasivoDT11"] }
  , { unidadId := "disposicion-transitoria-decima-segunda", categoria := .no_operativa, resumen := "Disposición reformatoria a la Disposición Transitoria Primera de la LOEP.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-tercera", categoria := .no_operativa, resumen := "Disposición reformatoria al Art. 39 de la Ley de Régimen Tributario Interno.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-cuarta", categoria := .regla_determinista, resumen := "Regularización de CDR/CPG a valor facial en 30 días y caducidad de 1 año hacia obligación natural.", funcionesAsociadas := ["regularizacionYExigibilidadCPG_DT14"] }
  , { unidadId := "disposicion-transitoria-decima-quinta", categoria := .regla_determinista, resumen := "Fuero de Corte Nacional y Corte Provincial desde 01/01/2010 para funcionarios vinculados a la ex AGD.", funcionesAsociadas := ["fueroAplicableAGD_DT15"] }
  , { unidadId := "disposicion-transitoria-decima-sexta", categoria := .no_operativa, resumen := "Revisión administrativa transitoria de convenios de transferencias a personas privadas.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-septima", categoria := .regla_determinista, resumen := "Indemnización por reestructuración MEF (5 SBU/año, tope 175 SBU) y denuncia patrimonial hasta 5 años y 4to/2do grado.", funcionesAsociadas := ["indemnizacionNoSeleccionadoSBUDT17", "obligaDenunciaIncrementoPatrimonialDT17"] }
  , { unidadId := "disposicion-transitoria-decima-octava", categoria := .no_operativa, resumen := "Disposición reformatoria a la Ley Reformatoria para la Equidad Tributaria (ISD deuda pública).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-novena", categoria := .no_operativa, resumen := "Remisión penal transitoria al derogado Art. 257 del Código Penal mientras se tipificaba en el código penal.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima", categoria := .regla_determinista, resumen := "Plazo de 180 días para metodología de reporte de saldos de atrasos y depuración anual de cuentas.", funcionesAsociadas := ["normativaAtrasosYTechosEnReglaDT20_21"] }
  , { unidadId := "disposicion-transitoria-vigesima-primera", categoria := .regla_determinista, resumen := "Plazo de 180 días para normativa de techos presupuestarios obligatorios desde ejercicio 2022.", funcionesAsociadas := ["normativaAtrasosYTechosEnReglaDT20_21"] }
  , { unidadId := "disposicion-transitoria-vigesima-segunda", categoria := .regla_determinista, resumen := "Estrategia de reducción de CETES en 90 días de 2021, horizonte máximo 10 años, saldo no creciente e informe en 30 días.", funcionesAsociadas := ["estrategiaCETESValidaDT22"] }
  , { unidadId := "disposicion-transitoria-vigesima-tercera", categoria := .regla_determinista, resumen := "Colocación de Notas del Tesoro por hasta 24 meses equivalente al monto desinvertido de CETES.", funcionesAsociadas := ["transicionNotasYEstandarizacionValidaDT23_24"] }
  , { unidadId := "disposicion-transitoria-vigesima-cuarta", categoria := .regla_determinista, resumen := "Plazo máximo de 5 años para estandarizar emisiones de títulos valores del ente rector.", funcionesAsociadas := ["transicionNotasYEstandarizacionValidaDT23_24"] }
  , { unidadId := "disposicion-transitoria-vigesima-quinta", categoria := .regla_determinista, resumen := "Entrada en vigencia de reglas de gasto primario computable y resultado primario desde ejercicio fiscal 2022.", funcionesAsociadas := ["reglasFiscalesVigentesDT25"] }
  , { unidadId := "disposicion-transitoria-vigesima-sexta", categoria := .regla_determinista, resumen := "Trayectoria de convergencia de deuda: 57 % hasta 2025, 45 % hasta 2030, 40 % desde 2032 y normativa en 90 días.", funcionesAsociadas := ["techoTransitorioDeudaBpsDT26", "convergenciaDeudaEnMetaDT26"] }
  , { unidadId := "disposicion-transitoria-vigesima-septima", categoria := .regla_determinista, resumen := "Inicio de acumulación del fondo de estabilización únicamente tras alcanzar cumplimiento de la regla de deuda.", funcionesAsociadas := ["fondoEstabilizacionAcumulaDT27"] }
  , { unidadId := "disposicion-transitoria-vigesima-octava", categoria := .regla_determinista, resumen := "Plazo de 6 meses para revisión de resoluciones de Seguridad Social sin reducir contribuciones estatales.", funcionesAsociadas := ["revisionResolucionesSeguridadSocialValidaDT28"] }
  , { unidadId := "disposicion-transitoria-vigesima-novena", categoria := .regla_determinista, resumen := "Liquidación presupuestaria hasta el 31 de marzo del año siguiente para entidades fuera del PGE hasta ejercicio 2022.", funcionesAsociadas := ["liquidacionFueraPGEEnPlazoDT29"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_coplafip_b3_techo_deuda_spnf_40_porciento_art177_3 :
    ∀ (deuda pib : CentavosUSD),
      deuda.valor * 10000 > pib.valor * 4000 →
      deudaConsolidadaEnTechoArt177_3 deuda pib = false := by
  intro deuda pib h
  unfold deudaConsolidadaEnTechoArt177_3 techoDeudaSPNFBpsArt177_3
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_coplafip_b3_alerta_95_bloquea_incremento_neto_art177_25 :
    ∀ (saldo lim : CentavosUSD) (plazo : Dias) (esTes : Bool),
      saldo.valor * 10000 > lim.valor * 9500 →
      operacionBajoAlertaDeudaPermitidaArt177_25 saldo lim false true esTes plazo = false := by
  intro saldo lim plazo esTes h
  unfold operacionBajoAlertaDeudaPermitidaArt177_25 deudaEnZonaAlertaArt177_25 umbralAlertaDeudaBpsArt177_25
  have h1 : decide (saldo.valor * 10000 > lim.valor * 9500) = true := by
    simp only [decide_eq_true_eq]
    exact h
  simp [h1]

theorem thm_coplafip_b3_credito_gad_prohibido_si_supera_limite_art177_4 :
    ∀ (saldo serv ing : CentavosUSD) (esAgua : Bool),
      saldo.valor * 10000 > ing.valor * 30000 →
      endeudamientoGADPermitidoArt177_4 saldo serv ing esAgua = false := by
  intro saldo serv ing esAgua h
  unfold endeudamientoGADPermitidoArt177_4
    limiteSaldoGADAguaBpsArt177_4 limiteSaldoGADOrdinarioBpsArt177_4
  cases esAgua <;> simp only [Bool.false_eq_true, ↓reduceIte, Bool.and_eq_false_iff,
    decide_eq_false_iff_not] <;> left <;> omega

theorem thm_coplafip_b3_indemnizacion_mef_acotada_175_sbu_dt17 :
    ∀ (a : Anios), (indemnizacionNoSeleccionadoSBUDT17 a).cantidad ≤ 175 := by
  intro a
  unfold indemnizacionNoSeleccionadoSBUDT17 topeMaximoSBUDT17
  exact Nat.min_le_right _ 175

theorem thm_coplafip_b3_seguridad_social_no_financia_permanente_art177_6 :
    ∀ (cap noComp : Bool),
      endeudamientoSeguridadSocialPermitidoArt177_6 cap noComp true = false := by
  intro cap noComp
  cases cap <;> cases noComp <;> rfl

theorem thm_coplafip_b3_fondo_estabilizacion_prohibe_preasignacion_art177_15 :
    usoFondoEstabilizacionPermitidoArt177_15 true = false := by
  rfl

theorem thm_coplafip_b3_intervencion_fondos_iess_prohibida_dg30 :
    intervencionFondosSeguridadSocialPermitidaDG30 true = false := by
  rfl

theorem thm_coplafip_b3_convergencia_deuda_descendente_dt26 :
    techoTransitorioDeudaBpsDT26 2025 = some ⟨5700⟩ ∧
    techoTransitorioDeudaBpsDT26 2030 = some ⟨4500⟩ ∧
    techoTransitorioDeudaBpsDT26 2032 = some ⟨4000⟩ := by
  decide

theorem thm_coplafip_b3_aporte_cge_monotono_dg24 :
    ∀ (i1 i2 emp don sal : CentavosUSD),
      i1.valor ≤ i2.valor →
      (aporteCincoPorMilCGEDG24 i1 emp don sal).valor ≤
      (aporteCincoPorMilCGEDG24 i2 emp don sal).valor := by
  intro i1 i2 emp don sal h
  unfold aporteCincoPorMilCGEDG24
  exact aplicarPuntosBase_monotono _ _ tasaAporteFinanciamientoCGEBpsDG24 (Nat.sub_le_sub_right h _)

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    deudaConsolidadaEnTechoArt177_3 ⟨3999⟩ ⟨10000⟩ = true ∧
    deudaConsolidadaEnTechoArt177_3 ⟨4000⟩ ⟨10000⟩ = true ∧
    deudaConsolidadaEnTechoArt177_3 ⟨4001⟩ ⟨10000⟩ = false ∧
    esTituloDeudaReglaFiscalArt177_3 ⟨359⟩ = true ∧
    esTituloDeudaReglaFiscalArt177_3 ⟨360⟩ = false ∧
    esTituloDeudaReglaFiscalArt177_3 ⟨361⟩ = false ∧
    endeudamientoGADPermitidoArt177_4 ⟨19999⟩ ⟨2499⟩ ⟨10000⟩ false = true ∧
    endeudamientoGADPermitidoArt177_4 ⟨20000⟩ ⟨2500⟩ ⟨10000⟩ false = true ∧
    endeudamientoGADPermitidoArt177_4 ⟨20001⟩ ⟨2500⟩ ⟨10000⟩ false = false ∧
    endeudamientoGADPermitidoArt177_4 ⟨20000⟩ ⟨2501⟩ ⟨10000⟩ false = false ∧
    endeudamientoGADPermitidoArt177_4 ⟨29999⟩ ⟨3999⟩ ⟨10000⟩ true = true ∧
    endeudamientoGADPermitidoArt177_4 ⟨30000⟩ ⟨4000⟩ ⟨10000⟩ true = true ∧
    endeudamientoGADPermitidoArt177_4 ⟨30001⟩ ⟨4000⟩ ⟨10000⟩ true = false ∧
    endeudamientoGADPermitidoArt177_4 ⟨30000⟩ ⟨4001⟩ ⟨10000⟩ true = false ∧
    autoridadPlanFortalecimientoEPArt177_5 .epNacionalOUniversidad = .enteRectorFinanzas ∧
    autoridadPlanFortalecimientoEPArt177_5 .epGAD = .organoLegislativoGAD ∧
    autoridadPlanFortalecimientoEPArt177_5 .epMancomunada = .organosCreadoresMancomunados ∧
    creditoEmpresaPublicaPermitidoArt177_5 false false = true ∧
    creditoEmpresaPublicaPermitidoArt177_5 false true = false ∧
    endeudamientoSeguridadSocialPermitidoArt177_6 true true false = true ∧
    metaResultadoPrimarioVinculanteArt177_7 true true true = true ∧
    metaResultadoPrimarioVinculanteArt177_7 false true true = false ∧
    horizonteIndicativoValidoArt177_7 ⟨0⟩ = false ∧
    horizonteIndicativoValidoArt177_7 ⟨1⟩ = true ∧
    horizonteIndicativoValidoArt177_7 ⟨3⟩ = true ∧
    horizonteIndicativoValidoArt177_7 ⟨4⟩ = false := by
  decide

example :
    gastoComputableGobiernoCentralArt177_8 ⟨5000⟩ ⟨1200⟩ = ⟨3800⟩ ∧
    gastoComputableEnLimiteArt177_8 ⟨10500⟩ ⟨10000⟩ ⟨10500⟩ ⟨100⟩ ⟨100⟩ = true ∧
    gastoComputableEnLimiteArt177_8 ⟨10501⟩ ⟨10000⟩ ⟨10500⟩ ⟨100⟩ ⟨100⟩ = false ∧
    limiteGastoComputableNivelGobiernoArt177_9 ⟨10000⟩ ⟨10300⟩ ⟨200⟩ ⟨100⟩ = ⟨10400⟩ ∧
    espacioContraciclicoPermitidoArt177_10 ⟨500⟩ ⟨299⟩ true ⟨1⟩ ⟨1⟩ = true ∧
    espacioContraciclicoPermitidoArt177_10 ⟨500⟩ ⟨299⟩ true ⟨100⟩ ⟨2⟩ = true ∧
    espacioContraciclicoPermitidoArt177_10 ⟨500⟩ ⟨300⟩ true ⟨100⟩ ⟨2⟩ = false ∧
    espacioContraciclicoPermitidoArt177_10 ⟨500⟩ ⟨299⟩ true ⟨0⟩ ⟨1⟩ = false ∧
    espacioContraciclicoPermitidoArt177_10 ⟨500⟩ ⟨299⟩ true ⟨101⟩ ⟨2⟩ = false ∧
    espacioContraciclicoPermitidoArt177_10 ⟨500⟩ ⟨299⟩ true ⟨100⟩ ⟨0⟩ = false ∧
    espacioContraciclicoPermitidoArt177_10 ⟨500⟩ ⟨299⟩ true ⟨100⟩ ⟨3⟩ = false ∧
    compensacionContraciclicaCompletaArt177_10 ⟨1000⟩ ⟨1000⟩ ⟨1⟩ = true ∧
    compensacionContraciclicaCompletaArt177_10 ⟨1000⟩ ⟨1000⟩ ⟨2⟩ = true ∧
    compensacionContraciclicaCompletaArt177_10 ⟨1000⟩ ⟨1000⟩ ⟨0⟩ = false ∧
    compensacionContraciclicaCompletaArt177_10 ⟨1000⟩ ⟨1000⟩ ⟨3⟩ = false ∧
    gastoComputableVerificableArt177_11 ⟨1000⟩ ⟨100⟩ ⟨150⟩ = ⟨750⟩ ∧
    actualizacionCrecimientoLPValidaArt177_12 ⟨1⟩ true false true = false ∧
    actualizacionCrecimientoLPValidaArt177_12 ⟨2⟩ true false true = true ∧
    actualizacionCrecimientoLPValidaArt177_12 ⟨3⟩ true false true = true ∧
    gastoPermanenteEnReglaArt177_13 ⟨100⟩ ⟨100⟩ true true = true ∧
    gastoPermanenteEnReglaArt177_13 ⟨101⟩ ⟨100⟩ true true = false ∧
    normativaSeguridadSocialValidaArt177_14 true true true true = true ∧
    normativaSeguridadSocialValidaArt177_14 true false true true = false ∧
    excedenteFondoEstabilizacionArt177_15 ⟨1500⟩ ⟨1000⟩ ⟨200⟩ = ⟨300⟩ ∧
    usoFondoEstabilizacionPermitidoArt177_15 false = true := by
  decide

example :
    suspensionReglaFiscalValidaArt177_16 .estadoExcepcionArt164 ⟨100⟩ ⟨2⟩ true true true false = false ∧
    suspensionReglaFiscalValidaArt177_16 .estadoExcepcionArt164 ⟨101⟩ ⟨2⟩ true true true false = true ∧
    suspensionReglaFiscalValidaArt177_16 .estadoExcepcionArt164 ⟨101⟩ ⟨0⟩ true true true false = false ∧
    suspensionReglaFiscalValidaArt177_16 .estadoExcepcionArt164 ⟨101⟩ ⟨1⟩ true true true false = true ∧
    suspensionReglaFiscalValidaArt177_16 .estadoExcepcionArt164 ⟨101⟩ ⟨3⟩ true true true false = false ∧
    suspensionReglaFiscalValidaArt177_16 .recesionEconomicaGrave ⟨0⟩ ⟨2⟩ true true false true = true ∧
    extensionSuspensionReglasValidaArt177_16 ⟨0⟩ true = false ∧
    extensionSuspensionReglasValidaArt177_16 ⟨1⟩ true = true ∧
    extensionSuspensionReglasValidaArt177_16 ⟨2⟩ true = false ∧
    determinacionMetasEnPlazoArt177_17 1 1 ⟨7⟩ = true ∧
    determinacionMetasEnPlazoArt177_17 3 31 ⟨7⟩ = true ∧
    determinacionMetasEnPlazoArt177_17 4 0 ⟨7⟩ = false ∧
    determinacionMetasEnPlazoArt177_17 4 1 ⟨7⟩ = true ∧
    determinacionMetasEnPlazoArt177_17 4 15 ⟨7⟩ = true ∧
    determinacionMetasEnPlazoArt177_17 4 16 ⟨7⟩ = false ∧
    determinacionMetasEnPlazoArt177_17 5 1 ⟨7⟩ = false ∧
    determinacionMetasEnPlazoArt177_17 4 15 ⟨8⟩ = false ∧
    mayoriaDosTerciosComiteArt177_18 7 11 = false ∧
    mayoriaDosTerciosComiteArt177_18 8 11 = true ∧
    mayoriaDosTerciosComiteArt177_18 2 3 = true ∧
    procedimientoMetasSectorialesEnPlazoArt177_18 ⟨2⟩ ⟨5⟩ ⟨2⟩ ⟨3⟩ ⟨1⟩ true = true ∧
    procedimientoMetasSectorialesEnPlazoArt177_18 ⟨3⟩ ⟨5⟩ ⟨2⟩ ⟨3⟩ ⟨1⟩ true = false ∧
    procedimientoMetasSectorialesEnPlazoArt177_18 ⟨2⟩ ⟨6⟩ ⟨2⟩ ⟨3⟩ ⟨1⟩ true = false ∧
    procedimientoMetasSectorialesEnPlazoArt177_18 ⟨2⟩ ⟨5⟩ ⟨3⟩ ⟨3⟩ ⟨1⟩ true = false ∧
    procedimientoMetasSectorialesEnPlazoArt177_18 ⟨2⟩ ⟨5⟩ ⟨2⟩ ⟨4⟩ ⟨1⟩ true = false ∧
    procedimientoMetasSectorialesEnPlazoArt177_18 ⟨2⟩ ⟨5⟩ ⟨2⟩ ⟨3⟩ ⟨2⟩ true = false := by
  decide

example :
    publicacionObjetivosFiscalesValidaArt177_19 true true = true ∧
    publicacionObjetivosFiscalesValidaArt177_19 true false = false ∧
    publicacionMetasAbrilValidaArt177_20 1 1 false = true ∧
    publicacionMetasAbrilValidaArt177_20 3 15 false = true ∧
    publicacionMetasAbrilValidaArt177_20 4 0 false = false ∧
    publicacionMetasAbrilValidaArt177_20 4 1 false = true ∧
    publicacionMetasAbrilValidaArt177_20 4 30 false = true ∧
    publicacionMetasAbrilValidaArt177_20 4 31 false = false ∧
    publicacionMetasAbrilValidaArt177_20 5 1 false = false ∧
    integracionComiteFiscalValidaArt177_21 10 true true = false ∧
    integracionComiteFiscalValidaArt177_21 11 true true = true ∧
    integracionComiteFiscalValidaArt177_21 12 true true = false ∧
    comprobacionReglasCompletaArt177_22 true true true true true = true ∧
    comprobacionReglasCompletaArt177_22 true true true true false = false ∧
    informeTrimestralOportunoArt177_23 ⟨0⟩ true = false ∧
    informeTrimestralOportunoArt177_23 ⟨1⟩ true = true ∧
    informeTrimestralOportunoArt177_23 ⟨3⟩ true = true ∧
    informeTrimestralOportunoArt177_23 ⟨4⟩ true = false ∧
    evaluacionAnualRequiereCorrectivosArt177_24 true true = true ∧
    evaluacionAnualRequiereCorrectivosArt177_24 true false = false ∧
    operacionBajoAlertaDeudaPermitidaArt177_25 ⟨9500⟩ ⟨10000⟩ false true true ⟨360⟩ = true ∧
    operacionBajoAlertaDeudaPermitidaArt177_25 ⟨9501⟩ ⟨10000⟩ false true true ⟨360⟩ = false ∧
    operacionBajoAlertaDeudaPermitidaArt177_25 ⟨9501⟩ ⟨10000⟩ false false true ⟨360⟩ = true ∧
    operacionBajoAlertaDeudaPermitidaArt177_25 ⟨9501⟩ ⟨10000⟩ false false true ⟨361⟩ = false ∧
    respuestaAdvertenciaValidaArt177_26 ⟨1⟩ true true = true ∧
    respuestaAdvertenciaValidaArt177_26 ⟨2⟩ true true = false ∧
    comunicacionHallazgosCumplidaArt177_27 true true = true ∧
    comunicacionHallazgosCumplidaArt177_27 true false = false := by
  decide

example :
    planFortalecimientoValidoArt177_28 ⟨15⟩ ⟨2⟩ true false false false = true ∧
    planFortalecimientoValidoArt177_28 ⟨16⟩ ⟨2⟩ true false false false = false ∧
    planFortalecimientoValidoArt177_28 ⟨15⟩ ⟨1⟩ true false false false = false ∧
    planFortalecimientoValidoArt177_28 ⟨15⟩ ⟨1⟩ true false true true = true ∧
    registroPlanSIFIPValidoArt177_29 ⟨1⟩ = true ∧
    registroPlanSIFIPValidoArt177_29 ⟨2⟩ = false ∧
    seguimientoPlanCorrectivosValidoArt177_30 ⟨0⟩ true ⟨30⟩ true = false ∧
    seguimientoPlanCorrectivosValidoArt177_30 ⟨1⟩ true ⟨30⟩ true = true ∧
    seguimientoPlanCorrectivosValidoArt177_30 ⟨3⟩ true ⟨30⟩ true = true ∧
    seguimientoPlanCorrectivosValidoArt177_30 ⟨4⟩ true ⟨30⟩ true = false ∧
    seguimientoPlanCorrectivosValidoArt177_30 ⟨3⟩ true ⟨31⟩ true = false ∧
    gestionPresupuestariaConformeArt178 true true = true ∧
    gestionPresupuestariaConformeArt178 true false = false ∧
    esInfraccionPresupuestariaSancionableArt179 .negarInjustificadamenteInfoMEF false = true ∧
    esInfraccionPresupuestariaSancionableArt179 .negarInjustificadamenteInfoMEF true = false ∧
    esInfraccionPresupuestariaSancionableArt179 .certificacionSobreTecho true = true ∧
    incurreResponsabilidadAdministrativaArt180 true false true = true ∧
    incurreResponsabilidadAdministrativaArt180 false false true = false ∧
    cuentaOFondoPermitidoDG1 true = true ∧
    cuentaOFondoPermitidoDG1 false = false ∧
    instrumentoCompromisoAplicableDG2 false true = true ∧
    instrumentoCompromisoAplicableDG2 false false = false ∧
    tasaServicioPublicoValidaDG4 true true ⟨2⟩ = true ∧
    tasaServicioPublicoValidaDG4 true true ⟨3⟩ = false ∧
    otraJurisdiccionContratoPermitidaDG5 true = true ∧
    otraJurisdiccionContratoPermitidaDG5 false = false := by
  decide

example :
    depositoEncajeEnTitulosValidoDG7 ⟨7500⟩ ⟨10000⟩ ⟨359⟩ true = true ∧
    depositoEncajeEnTitulosValidoDG7 ⟨7501⟩ ⟨10000⟩ ⟨359⟩ true = false ∧
    depositoEncajeEnTitulosValidoDG7 ⟨7500⟩ ⟨10000⟩ ⟨360⟩ true = false ∧
    requisitoDirectivoPlanificacionFinanzasDG8 true false = true ∧
    requisitoDirectivoPlanificacionFinanzasDG8 false false = false ∧
    tieneTratamientoPublicoObraDG10 ⟨5000⟩ = false ∧
    tieneTratamientoPublicoObraDG10 ⟨5001⟩ = true ∧
    tieneTratamientoPublicoObraDG10 ⟨10000⟩ = true ∧
    tieneTratamientoPublicoObraDG10 ⟨10001⟩ = false ∧
    fideicomisoPublicoValidoDG11 true false false false true true = true ∧
    fideicomisoPublicoValidoDG11 false false true true true true = true ∧
    fideicomisoPublicoValidoDG11 false false false true true true = false ∧
    transaccionDigitalPGEValidaDG12 true true true = true ∧
    transaccionDigitalPGEValidaDG12 true false true = false ∧
    compensacionPetroleraPermitidaDG14 2010 true = false ∧
    compensacionPetroleraPermitidaDG14 2011 true = true ∧
    compensacionPetroleraPermitidaDG14 2014 true = true ∧
    compensacionPetroleraPermitidaDG14 2015 true = false ∧
    garantiaExigibleEnRemateBpsDG15 true = ⟨0⟩ ∧
    garantiaExigibleEnRemateBpsDG15 false = ⟨1000⟩ ∧
    coactivaMTOPProcedeDG17 false true = true ∧
    coactivaMTOPProcedeDG17 true true = false ∧
    reformaODerogatoriaCOPLAFIPValidaDG18 true true = true ∧
    reformaODerogatoriaCOPLAFIPValidaDG18 false true = false ∧
    aplicaCobroAporteIntegracionDG20 true = false ∧
    aplicaCobroAporteIntegracionDG20 false = true := by
  decide

example :
    liquidacionAporteIESSDG21 ⟨10000⟩ ⟨500⟩ = ⟨4200⟩ ∧
    liquidacionAporteIESSDG21 ⟨10000⟩ ⟨0⟩ = ⟨4000⟩ ∧
    depositoCuentaUnicaTesoroValidoDG22_23 true = true ∧
    depositoCuentaUnicaTesoroValidoDG22_23 false = false ∧
    aporteCincoPorMilCGEDG24 ⟨10000⟩ ⟨0⟩ ⟨0⟩ ⟨0⟩ = ⟨50⟩ ∧
    aporteCincoPorMilCGEDG24 ⟨9999⟩ ⟨0⟩ ⟨0⟩ ⟨0⟩ = ⟨49⟩ ∧
    criterioValoracionBienIncautadoDG25 .inmueble false = .avaluoCatastral ∧
    criterioValoracionBienIncautadoDG25 .vehiculoRegistrado false = .valorMatricula ∧
    criterioValoracionBienIncautadoDG25 .compania true = .patrimonioDeclaradoSRI ∧
    criterioValoracionBienIncautadoDG25 .compania false = .valorNominalAcciones ∧
    criterioValoracionBienIncautadoDG25 .otroBienMueble false = .avaluoPericial ∧
    depositoMultasCOPLAFIPValidoDG29 true = true ∧
    depositoMultasCOPLAFIPValidoDG29 false = false ∧
    intervencionFondosSeguridadSocialPermitidaDG30 false = true ∧
    exoneracionTributariaBienesPublicosDG33_34 true true = true ∧
    exoneracionTributariaBienesPublicosDG33_34 false true = false ∧
    exoneracionMatriculacionYMueblesPublicosDG35_36 true = true ∧
    exoneracionMatriculacionYMueblesPublicosDG35_36 false = false ∧
    plazosInicialesPlanificacionEnTerminoDT1_2 ⟨30⟩ ⟨120⟩ = true ∧
    plazosInicialesPlanificacionEnTerminoDT1_2 ⟨31⟩ ⟨120⟩ = false ∧
    plazosInicialesPlanificacionEnTerminoDT1_2 ⟨30⟩ ⟨121⟩ = false := by
  decide

example :
    proformaGADPermitidaDT4 ⟨2011, 12, 31⟩ false = true ∧
    proformaGADPermitidaDT4 ⟨2012, 1, 1⟩ false = false ∧
    proformaGADPermitidaDT4 ⟨2012, 1, 1⟩ true = true ∧
    reglamentoYTransicionEPValidosDT7_9 ⟨90⟩ false true false = true ∧
    reglamentoYTransicionEPValidosDT7_9 ⟨91⟩ false true false = false ∧
    acreedorVinculadoExtincionPasivoDT11 0 0 false = false ∧
    acreedorVinculadoExtincionPasivoDT11 1 0 false = true ∧
    acreedorVinculadoExtincionPasivoDT11 4 0 false = true ∧
    acreedorVinculadoExtincionPasivoDT11 5 0 false = false ∧
    acreedorVinculadoExtincionPasivoDT11 0 1 false = true ∧
    acreedorVinculadoExtincionPasivoDT11 0 2 false = true ∧
    acreedorVinculadoExtincionPasivoDT11 0 3 false = false ∧
    regularizacionYExigibilidadCPG_DT14 ⟨30⟩ ⟨12⟩ true = true ∧
    regularizacionYExigibilidadCPG_DT14 ⟨31⟩ ⟨12⟩ true = false ∧
    regularizacionYExigibilidadCPG_DT14 ⟨30⟩ ⟨13⟩ true = false ∧
    fueroAplicableAGD_DT15 ⟨2009, 12, 31⟩ true = none ∧
    fueroAplicableAGD_DT15 ⟨2010, 1, 1⟩ true = some .corteNacionalJusticia ∧
    fueroAplicableAGD_DT15 ⟨2010, 1, 1⟩ false = some .corteProvincialJusticia ∧
    indemnizacionNoSeleccionadoSBUDT17 ⟨34⟩ = ⟨170⟩ ∧
    indemnizacionNoSeleccionadoSBUDT17 ⟨35⟩ = ⟨175⟩ ∧
    indemnizacionNoSeleccionadoSBUDT17 ⟨36⟩ = ⟨175⟩ ∧
    obligaDenunciaIncrementoPatrimonialDT17 ⟨5⟩ 1 0 true = true ∧
    obligaDenunciaIncrementoPatrimonialDT17 ⟨5⟩ 4 0 true = true ∧
    obligaDenunciaIncrementoPatrimonialDT17 ⟨6⟩ 4 0 true = false ∧
    obligaDenunciaIncrementoPatrimonialDT17 ⟨5⟩ 5 0 true = false ∧
    obligaDenunciaIncrementoPatrimonialDT17 ⟨5⟩ 0 1 true = true ∧
    obligaDenunciaIncrementoPatrimonialDT17 ⟨5⟩ 0 2 true = true ∧
    obligaDenunciaIncrementoPatrimonialDT17 ⟨5⟩ 0 3 true = false := by
  decide

example :
    normativaAtrasosYTechosEnReglaDT20_21 ⟨180⟩ ⟨180⟩ 2021 false = true ∧
    normativaAtrasosYTechosEnReglaDT20_21 ⟨181⟩ ⟨180⟩ 2021 false = false ∧
    normativaAtrasosYTechosEnReglaDT20_21 ⟨180⟩ ⟨181⟩ 2021 false = false ∧
    normativaAtrasosYTechosEnReglaDT20_21 ⟨180⟩ ⟨180⟩ 2022 false = false ∧
    normativaAtrasosYTechosEnReglaDT20_21 ⟨180⟩ ⟨180⟩ 2022 true = true ∧
    estrategiaCETESValidaDT22 2020 ⟨90⟩ ⟨10⟩ ⟨100⟩ ⟨100⟩ ⟨30⟩ = false ∧
    estrategiaCETESValidaDT22 2021 ⟨90⟩ ⟨1⟩ ⟨100⟩ ⟨100⟩ ⟨30⟩ = true ∧
    estrategiaCETESValidaDT22 2021 ⟨90⟩ ⟨10⟩ ⟨100⟩ ⟨100⟩ ⟨30⟩ = true ∧
    estrategiaCETESValidaDT22 2022 ⟨90⟩ ⟨10⟩ ⟨100⟩ ⟨100⟩ ⟨30⟩ = false ∧
    estrategiaCETESValidaDT22 2021 ⟨91⟩ ⟨10⟩ ⟨100⟩ ⟨100⟩ ⟨30⟩ = false ∧
    estrategiaCETESValidaDT22 2021 ⟨90⟩ ⟨0⟩ ⟨100⟩ ⟨100⟩ ⟨30⟩ = false ∧
    estrategiaCETESValidaDT22 2021 ⟨90⟩ ⟨11⟩ ⟨100⟩ ⟨100⟩ ⟨30⟩ = false ∧
    estrategiaCETESValidaDT22 2021 ⟨90⟩ ⟨10⟩ ⟨100⟩ ⟨100⟩ ⟨31⟩ = false ∧
    transicionNotasYEstandarizacionValidaDT23_24 ⟨24⟩ ⟨500⟩ ⟨500⟩ ⟨5⟩ = true ∧
    transicionNotasYEstandarizacionValidaDT23_24 ⟨24⟩ ⟨501⟩ ⟨500⟩ ⟨5⟩ = false ∧
    transicionNotasYEstandarizacionValidaDT23_24 ⟨25⟩ ⟨501⟩ ⟨500⟩ ⟨5⟩ = true ∧
    transicionNotasYEstandarizacionValidaDT23_24 ⟨24⟩ ⟨500⟩ ⟨500⟩ ⟨6⟩ = false ∧
    reglasFiscalesVigentesDT25 2021 = false ∧
    reglasFiscalesVigentesDT25 2022 = true ∧
    convergenciaDeudaEnMetaDT26 2025 ⟨5700⟩ ⟨10000⟩ ⟨90⟩ = true ∧
    convergenciaDeudaEnMetaDT26 2025 ⟨5701⟩ ⟨10000⟩ ⟨90⟩ = false ∧
    convergenciaDeudaEnMetaDT26 2026 ⟨5700⟩ ⟨10000⟩ ⟨90⟩ = false ∧
    convergenciaDeudaEnMetaDT26 2026 ⟨4500⟩ ⟨10000⟩ ⟨90⟩ = true ∧
    convergenciaDeudaEnMetaDT26 2030 ⟨4500⟩ ⟨10000⟩ ⟨90⟩ = true ∧
    convergenciaDeudaEnMetaDT26 2030 ⟨4501⟩ ⟨10000⟩ ⟨90⟩ = false ∧
    techoTransitorioDeudaBpsDT26 2031 = none ∧
    convergenciaDeudaEnMetaDT26 2031 ⟨4500⟩ ⟨10000⟩ ⟨90⟩ = true ∧
    convergenciaDeudaEnMetaDT26 2032 ⟨4000⟩ ⟨10000⟩ ⟨90⟩ = true ∧
    convergenciaDeudaEnMetaDT26 2032 ⟨4001⟩ ⟨10000⟩ ⟨90⟩ = false ∧
    convergenciaDeudaEnMetaDT26 2025 ⟨5700⟩ ⟨10000⟩ ⟨91⟩ = false ∧
    fondoEstabilizacionAcumulaDT27 true = true ∧
    fondoEstabilizacionAcumulaDT27 false = false ∧
    revisionResolucionesSeguridadSocialValidaDT28 ⟨6⟩ false false = true ∧
    revisionResolucionesSeguridadSocialValidaDT28 ⟨7⟩ false false = false ∧
    liquidacionFueraPGEEnPlazoDT29 2022 1 15 = true ∧
    liquidacionFueraPGEEnPlazoDT29 2022 3 31 = true ∧
    liquidacionFueraPGEEnPlazoDT29 2023 3 31 = false ∧
    liquidacionFueraPGEEnPlazoDT29 2022 3 32 = false ∧
    liquidacionFueraPGEEnPlazoDT29 2022 4 1 = false ∧
    liquidacionFueraPGEEnPlazoDT29 2022 3 0 = false ∧
    liquidacionFueraPGEEnPlazoDT29 2022 3 1 = true := by
  decide

end LeyesEc.Fase7B.NivelA.COPLAFIP.Bloque03
