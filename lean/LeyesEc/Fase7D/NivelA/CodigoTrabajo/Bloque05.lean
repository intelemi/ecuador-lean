import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoTrabajo.Bloque05

Formalización granular integral de las 105 unidades del Bloque05 del
**Código del Trabajo** (`codigo-del-trabajo`, Arts. 372–476):
- Título IV, Cap. III–V: indemnizaciones por incapacidad temporal (75 % hasta 1 año,
  revisión a los 6 meses cada 3 meses), rebaja ocasional (<6 días, máx. 50 %),
  revisión de disminución parcial (1 año), enfermedades profesionales, derechohabientes
  y exclusiones (Art. 378), pensiones vitalicias (40 %, cese 18 años), rebaja económica
  (30 % / 50 % concurrente), denuncias (30 días), prescripción (3/4 años), comisiones
  calificadoras y centrales (>USD 200), prevención de riesgos e higiene (andamios >3m/90cm,
  carga manual ≤175 lb, pesca <21/≥21 años, suero antiofídico ≥6 dosis, botiquín/enfermería ≥25/
  servicio médico >100, peso >1000 kg, reglamento higiene >10 trabajadores cada 2 años) (Arts. 372–439).
- Título V, Cap. I–II: libertad sindical (>14 años; modulado por Sentencia CC 012-11-SCN-CC),
  constitución (≥30 trabajadores o ≥3 empleadores), registro en 30 días, cuota mínima 1 %,
  fuero de constitución (30d + 5d), comité de empresa (≥30 trabajadores, >50 % asamblea,
  subsistencia ≥25 %), pliego de peticiones (24h/3d), mediación obligatoria (24h, 15d, 2 faltas),
  integración de Tribunal de Conciliación y Arbitraje (5 vocales, 48h/24h, 2d) (Arts. 440–476).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoTrabajo.Bloque05

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-del-trabajo"
def codigoPadre : String := "CodigoTrabajo"
def bloqueId : String := "Bloque05"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-372", "art-373", "art-374", "art-375", "art-376", "art-377", "art-378", "art-379"
  , "art-380", "art-381", "art-382", "art-383", "art-384", "art-385", "art-386", "art-387"
  , "art-388", "art-389", "art-390", "art-391", "art-392", "art-393", "art-394", "art-395"
  , "art-396", "art-397", "art-398", "art-399", "art-400", "art-401", "art-402", "art-403"
  , "art-404", "art-405", "art-406", "art-407", "art-408", "art-409", "art-410", "art-411"
  , "art-412", "art-413", "art-414", "art-415", "art-416", "art-417", "art-418", "art-419"
  , "art-420", "art-421", "art-422", "art-423", "art-424", "art-425", "art-426", "art-427"
  , "art-428", "art-429", "art-430", "art-431", "art-432", "art-433", "art-434", "art-435"
  , "art-436", "art-437", "art-438", "art-439", "art-440", "art-441", "art-442", "art-443"
  , "art-444", "art-445", "art-446", "art-447", "art-448", "art-449", "art-450", "art-451"
  , "art-452", "art-453", "art-454", "art-455", "art-456", "art-457", "art-458", "art-459"
  , "art-460", "art-461", "art-462", "art-463", "art-464", "art-465", "art-466", "art-467"
  , "art-468", "art-469", "art-470", "art-471", "art-472", "art-473", "art-474", "art-475"
  , "art-476"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive ReglaEnfermedadProfesionalArt376 where
  | excluidaPreexistente
  | cargoEmpleadorUnico
  | prorrateoGradualEntreEmpleadores
  deriving DecidableEq, Repr, BEq

inductive ParentescoBeneficiarioArt378 where
  | varon
  | descendienteMujer
  | viuda
  | madre
  | hermana
  | nieto
  deriving DecidableEq, Repr, BEq

structure ContenidoDenunciaArt387 where
  causasNaturalezaYCircunstancias : Bool
  victimasYLugar : Bool
  naturalezaLesiones : Bool
  derechohabientes : Bool
  remuneracionVictima : Bool
  nombreYDomicilioEmpleador : Bool
  deriving DecidableEq, Repr, BEq

inductive SedeComisionCentralArt408 where
  | quito
  | guayaquil
  | cuenca
  | ambato
  deriving DecidableEq, Repr, BEq

structure CondicionesTallerArt412 where
  iluminacionYVentilacionLimpias : Bool
  controlHumedadYAtmosfera : Bool
  revisionPeriodicaMaquinas : Bool
  serviciosHigienicosSanitarios : Bool
  controlAfiliacionYFichaSalud : Bool
  mascarillasYVentiladoresPolvo : Bool
  fajaAbdominalEsfuerzo : Bool
  deriving DecidableEq, Repr, BEq

inductive FinAsociacionProtegidaArt441 where
  | capacitacionProfesional
  | culturaYEducacion
  | apoyoMutuoCooperativasCajas
  | mejoramientoEconomicoDefensaClase
  deriving DecidableEq, Repr, BEq

inductive FuncionComiteEmpresaArt461 where
  | celebrarContratosColectivos
  | intervenirConflictosColectivos
  | resolverConflictosInternos
  | defenderDerechosDeClase
  | propenderMejoramientoSocios
  | representarAfiliados
  deriving DecidableEq, Repr, BEq

inductive ObligacionDirectivaComiteArt462 where
  | formularBasesContratos
  | suscribirContratosAprobados
  | vigilarCumplimientoTrabajadores
  | vigilarInfraccionEmpleador
  | rendirCuentasAnualesFondos
  | cumplirInstruccionesAsamblea
  deriving DecidableEq, Repr, BEq

inductive EstadoMediacionObligatoriaArt470 where
  | enMediacion
  | terminadaPorAcuerdoTotal
  | remitidaPorAcuerdoParcial
  | remitidaPorInasistenciaEmpleador
  | remitidaPorVencimientoPlazo
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales (Arts. 372–476)
-- ============================================================================

/-- Art. 372 CT: modificación de porcentajes del cuadro valorativo por causales de los Arts. 374, 385 y 398. -/
def aplicaModificacionPorcentajeCuadroArt372
    (rebajaOcasional374 reduccionEconomica385 recargoInobservancia398 : Bool) : Bool :=
  rebajaOcasional374 || reduccionEconomica385 || recargoInobservancia398

/-- Art. 373 CT: indemnización por incapacidad temporal del `75 %` (`7500` bps) de la remuneración
    hasta `12` meses (`1` año); revisión a los `6` meses y repetible cada `3` meses. -/
def porcentajeIncapacidadTemporalBpsArt373 : PuntosBase := ⟨7500⟩
def plazoMaxIncapacidadTemporalMesesArt373 : Meses := ⟨12⟩
def mesesPrimeraRevisionIncapacidadArt373 : Meses := ⟨6⟩
def periodicidadRepeticionExamenMesesArt373 : Meses := ⟨3⟩

def indemnizacionIncapacidadTemporalCentavosArt373
    (remuneracionAlAccidente : CentavosUSD) (mesesIncapacidad : Meses) : CentavosUSD :=
  if mesesIncapacidad.valor ≤ plazoMaxIncapacidadTemporalMesesArt373.valor then
    ⟨aplicarPuntosBase remuneracionAlAccidente.valor porcentajeIncapacidadTemporalBpsArt373⟩
  else ⟨0⟩

def procedeExamenRevisionIncapacidadArt373
    (mesesDesdeInicio mesesDesdeUltimoExamen : Meses) (huboExamenPrevio : Bool) : Bool :=
  if !huboExamenPrevio then
    decide (mesesDesdeInicio.valor ≥ mesesPrimeraRevisionIncapacidadArt373.valor)
  else
    decide (mesesDesdeInicio.valor ≥ mesesPrimeraRevisionIncapacidadArt373.valor &&
      mesesDesdeUltimoExamen.valor ≥ periodicidadRepeticionExamenMesesArt373.valor)

/-- Art. 374 CT: trabajo ocasional de índole inferior a `6` días habilita rebaja judicial de hasta `50 %` (`5000` bps). -/
def umbralDiasTrabajoOcasionalArt374 : Dias := ⟨6⟩
def maxRebajaTrabajoOcasionalBpsArt374 : PuntosBase := ⟨5000⟩

def rebajaTrabajoOcasionalValidaArt374 (duracionIndoleDias : Dias) (rebajaBps : PuntosBase) : Bool :=
  decide (duracionIndoleDias.valor < umbralDiasTrabajoOcasionalArt374.valor &&
    rebajaBps.valor ≤ maxRebajaTrabajoOcasionalBpsArt374.valor)

/-- Art. 375 CT: revisión de disminución permanente parcial agravada dentro de `12` meses (`1` año) desde declaración. -/
def plazoRevisionDisminucionMesesArt375 : Meses := ⟨12⟩

def revisionDisminucionParcialProcedeArt375
    (disminucionAumento pedidoPorTrabajador : Bool) (mesesDesdeDeclaracion : Meses) : Bool :=
  disminucionAumento && pedidoPorTrabajador &&
  decide (mesesDesdeDeclaracion.valor ≤ plazoRevisionDisminucionMesesArt375.valor)

/-- Art. 376 CT: determinación de responsabilidad patronal por enfermedad profesional. -/
def responsabilidadEnfermedadProfesionalArt376
    (catalogadaOComision sufriaAntesDeOcupacion contraidaGradualmente : Bool) :
    Option ReglaEnfermedadProfesionalArt376 :=
  if !catalogadaOComision then none
  else if contraidaGradualmente then some .prorrateoGradualEntreEmpleadores
  else if sufriaAntesDeOcupacion then some .excluidaPreexistente
  else some .cargoEmpleadorUnico

/-- Art. 377 CT: derecho sucesorio intestado a indemnizaciones por muerte salvo exclusiones del Art. 378. -/
def herederoConDerechoIndemnizacionArt377
    (esHerederoOrdenIntestado excluidoArt378 : Bool) : Bool :=
  esHerederoOrdenIntestado && !excluidoArt378

/-- Art. 378 CT: exclusiones legales de derechohabientes (varón `> 18` salvo incapaz sin bienes o `> 60`,
    descendientes casadas, viuda separada por culpa `≥ 3` años, madre que abandonó en infancia,
    hermanas casadas o solteras sin dependencia `≥ 12` meses, nietos a expensas de su padre). -/
def edadLimiteVaronIndemnizacionArt378 : Anios := ⟨18⟩
def edadIncapacidadPresuntaArt378 : Anios := ⟨60⟩
def aniosMinSeparacionCulpaViudaArt378 : Anios := ⟨3⟩
def mesesMinDependenciaHermanaArt378 : Meses := ⟨12⟩

def excluidoIndemnizacionMuerteArt378
    (p : ParentescoBeneficiarioArt378) (edad : Anios)
    (incapazPermanenteAlMorir careceBienesAlMorir casada : Bool)
    (aniosSeparacionPorCulpa : Anios) (abandonoEnInfancia : Bool)
    (mesesACargoAntesMuerte : Meses) (subsisteExpensasPadre : Bool) : Bool :=
  match p with
  | .varon =>
    if edad.valor ≤ edadLimiteVaronIndemnizacionArt378.valor then false
    else
      let consideradoIncapaz :=
        incapazPermanenteAlMorir || decide (edad.valor > edadIncapacidadPresuntaArt378.valor)
      !(consideradoIncapaz && careceBienesAlMorir)
  | .descendienteMujer => casada
  | .viuda => decide (aniosSeparacionPorCulpa.valor ≥ aniosMinSeparacionCulpaViudaArt378.valor)
  | .madre => abandonoEnInfancia
  | .hermana => casada || decide (mesesACargoAntesMuerte.valor < mesesMinDependenciaHermanaArt378.valor)
  | .nieto => subsisteExpensasPadre

/-- Art. 381 CT: plena capacidad del padre o madre menor de `15` años (`< 15`) y reglas de representación del menor. -/
def umbralEdadCapacidadEspecialArt381 : Anios := ⟨15⟩

def habilitadoCapacidadEspecialMenor15Art381 (esPadreOMadre : Bool) (edad : Anios) : Bool :=
  esPadreOMadre && decide (edad.valor < umbralEdadCapacidadEspecialArt381.valor)

def representacionMenorEnRiesgosValidaArt381
    (esMadre tieneTenenciaOPersonaCuidado dictamenJuezNinez : Bool) : Bool :=
  dictamenJuezNinez && (esMadre || tieneTenenciaOPersonaCuidado)

/-- Art. 382 CT: pensión vitalicia sustitutoria del `40 %` (`4000` bps) de última remuneración;
    cesa por matrimonio de beneficiaria o al cumplir `18` años beneficiario capaz. -/
def porcentajePensionVitaliciaBpsArt382 : PuntosBase := ⟨4000⟩
def edadCesePensionVitaliciaArt382 : Anios := ⟨18⟩

def montoPensionVitaliciaCentavosArt382
    (ultimaRemuneracion : CentavosUSD) (reservoDerechoAlContestar garantizoSuficiente : Bool) : CentavosUSD :=
  if reservoDerechoAlContestar && garantizoSuficiente then
    ⟨aplicarPuntosBase ultimaRemuneracion.valor porcentajePensionVitaliciaBpsArt382⟩
  else ⟨0⟩

def pensionVitaliciaVigenteArt382
    (contrajoMatrimonio esVaron incapacitadoParaTrabajo : Bool) (edad : Anios) : Bool :=
  if contrajoMatrimonio then false
  else if esVaron && edad.valor ≥ edadCesePensionVitaliciaArt382.valor && !incapacitadoParaTrabajo then false
  else true

/-- Art. 383 CT: pago íntegro de indemnización sin deducción de remuneraciones ni gastos médicos previos. -/
def indemnizacionIntegraSinDeduccionesArt383
    (indemnizacionCorrespondiente _remuneracionesYGastosPrevios : CentavosUSD) : CentavosUSD :=
  indemnizacionCorrespondiente

/-- Art. 384 CT: improcedencia de indemnización por muerte si la víctima ya fue indemnizada por incapacidad absoluta. -/
def deudosPuedenReclamarTrasIncapacidadAbsolutaArt384
    (yaIndemnizadoIncapacidadAbsoluta fallecePorMismoRiesgo : Bool) : Bool :=
  !(yaIndemnizadoIncapacidadAbsoluta && fallecePorMismoRiesgo)

/-- Art. 385 CT: reducción prudencial por situación económica del empleador (tope `30 %` = `3000` bps;
    concurriendo con Art. 374 tope acumulado `50 %` = `5000` bps). -/
def maxRebajaEconomicaBpsArt385 : PuntosBase := ⟨3000⟩
def maxRebajaConcurrenteBpsArt385 : PuntosBase := ⟨5000⟩

def rebajaEconomicaPermitidaArt385
    (comprobadaSituacionEconomica concurreArt374 : Bool) (rebajaBps : PuntosBase) : Bool :=
  comprobadaSituacionEconomica &&
  if concurreArt374 then decide (rebajaBps.valor ≤ maxRebajaConcurrenteBpsArt385.valor)
  else decide (rebajaBps.valor ≤ maxRebajaEconomicaBpsArt385.valor)

/-- Art. 386 CT: denuncia del accidente o enfermedad ante el inspector del trabajo (verbal o escrita). -/
def denunciaAccidenteAdmisibleArt386 (anteInspectorTrabajo esVerbalOEscrita : Bool) : Bool :=
  anteInspectorTrabajo && esVerbalOEscrita

/-- Art. 387 CT: verificación de los seis requisitos de contenido de la denuncia. -/
def denunciaContieneDatosObligatoriosArt387 (c : ContenidoDenunciaArt387) : Bool :=
  c.causasNaturalezaYCircunstancias && c.victimasYLugar && c.naturalezaLesiones &&
  c.derechohabientes && c.remuneracionVictima && c.nombreYDomicilioEmpleador

/-- Art. 388 CT: deber del inspector de investigar en el lugar, comprobar datos, sentar acta y remitirla. -/
def diligenciaInspectorDenunciaCumplidaArt388
    (levantoInfoLugar comproboDatos sentoActa remitioActa : Bool) : Bool :=
  levantoInfoLugar && comproboDatos && sentoActa && remitioActa

/-- Art. 389 CT: plazo de `30` días para denunciar el accidente ante el inspector del trabajo. -/
def plazoDenunciaAccidenteDiasArt389 : Dias := ⟨30⟩

def denunciaAccidenteEnPlazoArt389 (diasDesdeAccidente : Dias) : Bool :=
  decide (diasDesdeAccidente.valor ≤ plazoDenunciaAccidenteDiasArt389.valor)

/-- Art. 390 CT: cálculo de remuneración anual (`12` meses completos o promedio proyectado cuando `< 12` meses). -/
def mesesAnioCompletoRemuneracionArt390 : Meses := ⟨12⟩

def remuneracionAnualRiesgosCentavosArt390
    (totalPercibido : CentavosUSD) (mesesLaborados : Meses) : CentavosUSD :=
  if mesesLaborados.valor == 0 then ⟨0⟩
  else if mesesLaborados.valor ≥ mesesAnioCompletoRemuneracionArt390.valor then totalPercibido
  else ⟨(totalPercibido.valor * mesesAnioCompletoRemuneracionArt390.valor) / mesesLaborados.valor⟩

/-- Art. 391 CT: remuneración anual para trabajo a destajo sujeta a las reglas del Art. 390. -/
def remuneracionDestajoAnualArt391
    (totalPercibidoDestajo : CentavosUSD) (mesesLaborados : Meses) : CentavosUSD :=
  remuneracionAnualRiesgosCentavosArt390 totalPercibidoDestajo mesesLaborados

/-- Art. 392 CT: cómputo unificado de remuneraciones en caso de pluriempleo por horas. -/
def remuneracionPluriempleoCentavosArt392
    (gananciasEmpleadorActual gananciasOtrosEmpleadores : CentavosUSD) : CentavosUSD :=
  ⟨gananciasEmpleadorActual.valor + gananciasOtrosEmpleadores.valor⟩

/-- Art. 393 CT: fijación de remuneración en especies por acuerdo o juez, nunca inferior al mínimo legal. -/
def fijacionRemuneracionEspecieValidaArt393
    (existeAcuerdo : Bool) (montoFijado salarioMinimoLegal : CentavosUSD) : Bool :=
  if existeAcuerdo then true else decide (montoFijado.valor ≥ salarioMinimoLegal.valor)

/-- Art. 394 CT: determinación de sueldo no pactado según iguales servicios o mínimo legal. -/
def remuneracionNoPactadaCentavosArt394
    (existenServiciosIguales : Bool) (sueldoIgual fijacionEquitativa salarioMinimo : CentavosUSD) : CentavosUSD :=
  if existenServiciosIguales then ⟨max sueldoIgual.valor salarioMinimo.valor⟩
  else ⟨max fijacionEquitativa.valor salarioMinimo.valor⟩

/-- Art. 395 CT: equiparación de montos pagados por el IESS para trabajadores no afiliados. -/
def baseIndemnizacionNoAfiliadoArt395 (montoPagadoPorIESS : CentavosUSD) : CentavosUSD :=
  montoPagadoPorIESS

/-- Art. 396 CT: validez de estipulación contractual de indemnizaciones superiores a las legales. -/
def estipulacionIndemnizacionValidaArt396 (montoEstipulado minimoCodigo : CentavosUSD) : Bool :=
  decide (montoEstipulado.valor ≥ minimoCodigo.valor)

/-- Art. 397 CT: obligación de primeros auxilios aun en fuerza mayor en el lugar; multa de `8` a `40` USD. -/
def multaMinPrimerosAuxiliosUSDArt397 : DolaresUSD := ⟨8⟩
def multaMaxPrimerosAuxiliosUSDArt397 : DolaresUSD := ⟨40⟩

def multaFaltaPrimerosAuxiliosValidaArt397
    (acaecioEnLugarTrabajo prestoAuxilios : Bool) (multaImpuesta : DolaresUSD) : Bool :=
  if !acaecioEnLugarTrabajo || prestoAuxilios then decide (multaImpuesta.valor == 0)
  else decide (multaImpuesta.valor ≥ multaMinPrimerosAuxiliosUSDArt397.valor &&
    multaImpuesta.valor ≤ multaMaxPrimerosAuxiliosUSDArt397.valor)

/-- Art. 398 CT: recargo del `50 %` (`5000` bps) cuando el riesgo proviene de inobservancia preventiva patronal. -/
def recargoInobservanciaPrevencionBpsArt398 : PuntosBase := ⟨5000⟩

def indemnizacionConRecargoPrevencionArt398
    (indemnizacionBase : CentavosUSD) (inobservoPrecauciones : Bool) : CentavosUSD :=
  if inobservoPrecauciones then
    ⟨indemnizacionBase.valor + aplicarPuntosBase indemnizacionBase.valor recargoInobservanciaPrevencionBpsArt398⟩
  else indemnizacionBase

/-- Art. 399 CT: prohibición de cesión, compensación, retención, embargo o forma distinta de pago. -/
def actoDisposicionIndemnizacionValidoArt399
    (esCesion esCompensacion esRetencion esEmbargo esOtraFormaPago : Bool) : Bool :=
  !esCesion && !esCompensacion && !esRetencion && !esEmbargo && !esOtraFormaPago

/-- Art. 400 CT: descuento permitido por anticipos de salario hasta `10 %` (`1000` bps) de la indemnización. -/
def maxDescuentoAnticiposBpsArt400 : PuntosBase := ⟨1000⟩

def descuentoAnticiposPermitidoArt400
    (indemnizacionTotal deudaAnticipoSalario : CentavosUSD) : CentavosUSD :=
  let tope := aplicarPuntosBase indemnizacionTotal.valor maxDescuentoAnticiposBpsArt400
  ⟨min deudaAnticipoSalario.valor tope⟩

/-- Art. 401 CT: privilegio crediticio absoluto de indemnizaciones laborales aun frente a hipotecas. -/
def tienePreferenciaSobreHipotecaArt401 (esCreditoIndemnizacionRiesgos : Bool) : Bool :=
  esCreditoIndemnizacionRiesgos

/-- Art. 402 CT: plazo de pago entre `30` y `60` días; mora genera recargo de oficio del `50 %` (`5000` bps) y rentas dobladas. -/
def plazoMinPagoRiesgosDiasArt402 : Dias := ⟨30⟩
def plazoMaxPagoRiesgosDiasArt402 : Dias := ⟨60⟩
def recargoMoraOficioBpsArt402 : PuntosBase := ⟨5000⟩

def plazoInspectorPagoRiesgosValidoArt402 (plazo : Dias) : Bool :=
  decide (plazo.valor ≥ plazoMinPagoRiesgosDiasArt402.valor &&
    plazo.valor ≤ plazoMaxPagoRiesgosDiasArt402.valor)

def liquidacionJudicialMoraRiesgosArt402
    (capitalIndemnizacion rentasVencidas : CentavosUSD) (pagoEnPlazo : Bool) : CentavosUSD :=
  if pagoEnPlazo then ⟨capitalIndemnizacion.valor + rentasVencidas.valor⟩
  else
    let recargo := aplicarPuntosBase capitalIndemnizacion.valor recargoMoraOficioBpsArt402
    ⟨capitalIndemnizacion.valor + recargo + rentasVencidas.valor * 2⟩

/-- Art. 403 CT: prescripción en `3` años desde accidente o informe médico IESS, con tope absoluto de `4` años. -/
def plazoPrescripcionRiesgosAniosArt403 : Anios := ⟨3⟩
def topeAbsolutoReclamoAniosArt403 : Anios := ⟨4⟩

def accionRiesgosEnPlazoArt403
    (secuelasPosteriores tieneInformeIESSYComision : Bool)
    (aniosDesdeAccidente aniosDesdeInforme : Anios) : Bool :=
  if aniosDesdeAccidente.valor > topeAbsolutoReclamoAniosArt403.valor then false
  else if !secuelasPosteriores then
    decide (aniosDesdeAccidente.valor ≤ plazoPrescripcionRiesgosAniosArt403.valor)
  else
    tieneInformeIESSYComision &&
    decide (aniosDesdeInforme.valor ≤ plazoPrescripcionRiesgosAniosArt403.valor)

/-- Art. 404 CT: integración tripartita de la Comisión Calificadora de Riesgos (`3` miembros). -/
def miembrosComisionCalificadoraArt404 : Nat := 3

def comisionCalificadoraIntegradaArt404
    (numMiembros : Nat) (tienePresidente tieneMedicoIESSOSust tieneMedicoMuniOSust : Bool) : Bool :=
  decide (numMiembros == miembrosComisionCalificadoraArt404) &&
  tienePresidente && tieneMedicoIESSOSust && tieneMedicoMuniOSust

/-- Art. 405 CT: obligatoriedad del informe de la Comisión Calificadora salvo muerte sin orden judicial de revisión. -/
def requiereInformeComisionCalificadoraArt405 (esFallecimiento juezPideRevision : Bool) : Bool :=
  !esFallecimiento || juezPideRevision

/-- Art. 406 CT: comisión especial supletoria integrada por al menos `1` facultativo o entendido. -/
def minMiembrosComisionEspecialArt406 : Nat := 1

def comisionEspecialValidaArt406 (hayComisionCalificadora : Bool) (numDesignados : Nat) : Bool :=
  hayComisionCalificadora || decide (numDesignados ≥ minMiembrosComisionEspecialArt406)

/-- Art. 407 CT: sustento clínico completo y dictamen especializado o de dispensario del IESS. -/
def informePericialClinicoValidoArt407
    (examenesClinicosCompletos dictamenEspecializadoOIESS : Bool) : Bool :=
  examenesClinicosCompletos && dictamenEspecializadoOIESS

/-- Art. 408 CT: Comisiones Centrales de Calificación en Quito, Guayaquil, Cuenca y Ambato (`3` miembros). -/
def miembrosComisionCentralArt408 : Nat := 3

def comisionCentralValidaArt408
    (sede : SedeComisionCentralArt408) (numMiembros : Nat)
    (presideDirectorRegional tieneMedicoSeguro tieneMedicoSeguridadHigiene : Bool) : Bool :=
  let sedeActiva := match sede with
    | .quito | .guayaquil | .cuenca | .ambato => true
  sedeActiva && decide (numMiembros == miembrosComisionCentralArt408) &&
  presideDirectorRegional && tieneMedicoSeguro && tieneMedicoSeguridadHigiene

/-- Art. 409 CT: revisión por Comisión Central cuando la cuantía de la demanda exceda de USD `200`. -/
def cuantiaMinRevisionCentralUSDArt409 : DolaresUSD := ⟨200⟩

def procedeRevisionComisionCentralArt409 (cuantiaDemanda : DolaresUSD) : Bool :=
  decide (cuantiaDemanda.valor > cuantiaMinRevisionCentralUSDArt409.valor)

/-- Art. 410 CT: deber patronal de condiciones seguras y deber laboral de acatar medidas bajo justa causa. -/
def cumpleDeberesSeguridadLaboralArt410
    (empleadorGarantizaSeguridad trabajadorAcataMedidas : Bool) : Bool :=
  empleadorGarantizaSeguridad && trabajadorAcataMedidas

/-- Art. 411 CT: aprobación de planos de fábricas por Director Regional previo estudio de comisión con médico. -/
def planosFabricaAprobadosArt411 (aproboDirectorRegional estudioComisionConMedico : Bool) : Bool :=
  aproboDirectorRegional && estudioComisionConMedico

/-- Art. 412 CT: 7 preceptos de higiene industrial y justa causa por resistencia a ficha de salud tras `30` días. -/
def plazoNotificacionFichaSaludDiasArt412 : Dias := ⟨30⟩

def cumplePreceptosTallerArt412 (c : CondicionesTallerArt412) : Bool :=
  c.iluminacionYVentilacionLimpias && c.controlHumedadYAtmosfera && c.revisionPeriodicaMaquinas &&
  c.serviciosHigienicosSanitarios && c.controlAfiliacionYFichaSalud &&
  c.mascarillasYVentiladoresPolvo && c.fajaAbdominalEsfuerzo

def justaCausaResistenciaFichaSaludArt412
    (notificadoPorInspeccion mantieneResistencia : Bool) (diasDesdeNotificacion : Dias) : Bool :=
  notificadoPorInspeccion && mantieneResistencia &&
  decide (diasDesdeNotificacion.valor ≥ plazoNotificacionFichaSaludDiasArt412.valor)

/-- Art. 413 CT: prohibición de fumar en locales de trabajo de fábricas. -/
def permitidoFumarEnLocalArt413 (esLocalTrabajoFabrica : Bool) : Bool :=
  !esLocalTrabajoFabrica

/-- Art. 414 CT: uso y dotación obligatoria de medios preventivos oculares en trabajos con riesgo visual. -/
def cumpleProteccionOcularArt414
    (trabajaParaEmpleador empleadorDoto trabajadorUsa : Bool) : Bool :=
  if trabajaParaEmpleador then empleadorDoto && trabajadorUsa else trabajadorUsa

/-- Art. 415 CT: andamios de altura `> 3` metros requieren pasamano de `≥ 90` cm a cada lado. -/
def umbralAlturaAndamioMetrosArt415 : Nat := 3
def alturaMinPasamanoCmArt415 : Nat := 90

def andamioSeguroArt415
    (alturaMetros pasamanoIzqCm pasamanoDerCm : Nat) : Bool :=
  if alturaMetros ≤ umbralAlturaAndamioMetrosArt415 then true
  else decide (pasamanoIzqCm ≥ alturaMinPasamanoCmArt415 &&
    pasamanoDerCm ≥ alturaMinPasamanoCmArt415)

/-- Art. 416 CT: prohibición de limpiar máquinas en marcha y deber de protección en mecanismos peligrosos. -/
def limpiezaMaquinaPermitidaArt416 (enMarcha adoptadasProtecciones : Bool) : Bool :=
  !enMarcha && adoptadasProtecciones

/-- Art. 417 CT: prohibición de transporte manual de carga `> 175` libras (o límite reglamentario menor). -/
def pesoMaxCargaManualLibrasArt417 : Nat := 175

def transporteManualPermitidoArt417 (pesoLibras limiteReglamentarioLibras : Nat) : Bool :=
  decide (pesoLibras ≤ min limiteReglamentarioLibras pesoMaxCargaManualLibrasArt417)

/-- Art. 418 CT: formación obligatoria sobre métodos de trabajo en transporte manual de cargas no ligeras. -/
def cumpleFormacionCargaManualArt418 (cargaNoLigera impartioFormacion : Bool) : Bool :=
  !cargaNoLigera || impartioFormacion

/-- Art. 419 CT: exigencia de certificado médico de aptitud física para empleo en barco de pesca. -/
def habilitadoEmbarquePescaArt419 (presentaCertificadoAptitudFisica : Bool) : Bool :=
  presentaCertificadoAptitudFisica

/-- Art. 420 CT: requisitos del certificado médico pesquero expedido por facultativo del IESS. -/
def certificadoMedicoPescaValidoArt420
    (expedidoPorIESS oidoYVistaSatisfactorios sinEnfermedadPeligrosaABordo : Bool) : Bool :=
  expedidoPorIESS && oidoYVistaSatisfactorios && sinEnfermedadPeligrosaABordo

/-- Art. 421 CT: vigencia del certificado pesquero: `1` año (`12` meses) si `< 21` años y `2` años (`24` meses)
    si `≥ 21` años, prorrogado hasta fin de travesía. -/
def edadUmbralVigenciaPescaArt421 : Anios := ⟨21⟩
def vigenciaPescaMenor21MesesArt421 : Meses := ⟨12⟩
def vigenciaPescaMayor21MesesArt421 : Meses := ⟨24⟩

def certificadoPescaVigenteArt421
    (edad : Anios) (mesesDesdeExpedicion : Meses) (enTravesia : Bool) : Bool :=
  if enTravesia then true
  else if edad.valor < edadUmbralVigenciaPescaArt421.valor then
    decide (mesesDesdeExpedicion.valor ≤ vigenciaPescaMenor21MesesArt421.valor)
  else
    decide (mesesDesdeExpedicion.valor ≤ vigenciaPescaMayor21MesesArt421.valor)

/-- Art. 422 CT: gratuidad absoluta de exámenes médicos para pescadores (`0` centavos). -/
def examenPescaSinCostoValidoArt422 (costoAlPescador : CentavosUSD) : Bool :=
  decide (costoAlPescador.valor == 0)

/-- Art. 423 CT: ventilación eficaz previa en canales, pozos negros y espacios confinados. -/
def trabajoCanalOPozoPermitidoArt423 (ventilacionPreviaEficaz : Bool) : Bool :=
  ventilacionPreviaEficaz

/-- Art. 424 CT: uso obligatorio de vestidos adecuados en labores peligrosas o manejo de maquinarias. -/
def vestimentaLaboralAdecuadaArt424 (laborPeligrosaOMaquinaria usaVestidoAdecuado : Bool) : Bool :=
  !laborPeligrosaOMaquinaria || usaVestidoAdecuado

/-- Art. 425 CT: verificación de máquina sin peligro, paralización por autoridad ante incumplimiento y acta. -/
def funcionamientoMaquinaAutorizadoArt425
    (ofrecePeligro empleadorReparo verificadaSinPeligro actaFirmada : Bool) : Bool :=
  if !ofrecePeligro then true
  else empleadorReparo && verificadaSinPeligro && actaFirmada

/-- Art. 426 CT: señal de advertencia convenida de antemano antes de poner en marcha una máquina. -/
def arranqueMaquinaSeguroArt426 (senialConvenidaEmitida : Bool) : Bool :=
  senialConvenidaEmitida

/-- Art. 427 CT: instrucción sobre peligros eléctricos y dotación de aisladores y medios de protección. -/
def trabajoElectricoSeguroArt427 (aleccionadoPeligros provistoAisladores : Bool) : Bool :=
  aleccionadoPeligros && provistoAisladores

/-- Art. 428 CT: cumplimiento de reglamentos de DRT y medidas preventivas necesarias en fábricas y talleres. -/
def cumplePreventivasIndustriaArt428 (cumpleReglamentosDRT cumpleMedidasNecesarias : Bool) : Bool :=
  cumpleReglamentosDRT && cumpleMedidasNecesarias

/-- Art. 429 CT: disponibilidad mínima de `6` dosis de suero antiofídico en trabajos al aire libre tropicales/subtropicales. -/
def minDosisSueroAntiofidicoArt429 : Nat := 6

def cumpleStockSueroAntiofidicoArt429
    (zonaTropicalOSubtropical : Bool) (dosisDisponibles : Nat)
    (tieneInstrumental atiendeTrabajadorYFamilia : Bool) : Bool :=
  !zonaTropicalOSubtropical ||
  (decide (dosisDisponibles ≥ minDosisSueroAntiofidicoArt429) && tieneInstrumental && atiendeTrabajadorYFamilia)

/-- Art. 430 CT: botiquín obligatorio; enfermería desde `25` trabajadores; servicio médico permanente si `> 100`. -/
def umbralEnfermeriaTrabajadoresArt430 : Nat := 25
def umbralServicioMedicoTrabajadoresArt430 : Nat := 100

def cumpleAsistenciaMedicaCentroArt430
    (numTrabajadores : Nat) (tieneBotiquin tieneEnfermeria tieneServicioMedico trasladoIESS : Bool) : Bool :=
  tieneBotiquin && trasladoIESS &&
  (numTrabajadores < umbralEnfermeriaTrabajadoresArt430 || tieneEnfermeria) &&
  (numTrabajadores ≤ umbralServicioMedicoTrabajadoresArt430 || tieneServicioMedico)

/-- Art. 431 CT: marcación exterior de peso bruto en bultos `> 1000` kg para transporte marítimo o fluvial. -/
def umbralPesoMarcadoKgArt431 : Nat := 1000

def cumpleMarcadoPesoBrutoArt431 (pesoKg : Nat) (marcadoClaroYDuradero : Bool) : Bool :=
  pesoKg ≤ umbralPesoMarcadoKgArt431 || marcadoClaroYDuradero

/-- Art. 432 CT: observancia obligatoria de normas del IESS en empresas sujetas al seguro de riesgos. -/
def cumpleNormativaRiesgosIESSArt432 (sujetaSeguroRiesgos cumpleNormasIESS : Bool) : Bool :=
  !sujetaSeguroRiesgos || cumpleNormasIESS

/-- Art. 434 CT: reglamento de higiene y seguridad obligatorio en centros con `> 10` trabajadores, renovado cada `2` años. -/
def umbralTrabajadoresReglamentoArt434 : Nat := 10
def vigenciaReglamentoHigieneAniosArt434 : Anios := ⟨2⟩

def cumpleReglamentoHigieneArt434
    (numTrabajadores : Nat) (aprobadoPorMRL : Bool) (aniosDesdeAprobacion : Anios) : Bool :=
  numTrabajadores ≤ umbralTrabajadoresReglamentoArt434 ||
  (aprobadoPorMRL && decide (aniosDesdeAprobacion.valor ≤ vigenciaReglamentoHigieneAniosArt434.valor))

/-- Art. 435 CT: multa por reincidencia o negligencia tras prevención previa en seguridad e higiene. -/
def procedeMultaSeguridadHigieneArt435
    (transgredioNorma prevenidoPreviamente reincidenciaONegligencia : Bool) : Bool :=
  transgredioNorma && prevenidoPreviamente && reincidenciaONegligencia

/-- Art. 436 CT: suspensión de actividades o cierre por MRL previo dictamen del Jefe de Seguridad e Higiene. -/
def cierrePorInseguridadValidoArt436 (afectaSaludOSeguridad tieneDictamenPrevioJefeSH : Bool) : Bool :=
  afectaSaludOSeguridad && tieneDictamenPrevioJefeSH

/-- Art. 437 CT: modificación favorable al trabajador de porcentajes según escalas del IESS. -/
def porcentajeCapacidadFavorableArt437 (porcentajeCodigoBps porcentajeIESSBps : PuntosBase) : PuntosBase :=
  ⟨max porcentajeCodigoBps.valor porcentajeIESSBps.valor⟩

/-- Art. 439 CT: indemnizabilidad de deformaciones puramente estéticas solo si disminuyen capacidad laboral. -/
def deformacionEsteticaIndemnizableArt439 (disminuyeCapacidadParaSuActividad : Bool) : Bool :=
  disminuyeCapacidadParaSuActividad

/-- Art. 440 CT (modulado Sentencia CC 012-11-SCN-CC): libertad sindical sin autorización previa para mayores
    de `14` años (`> 14`); suspensión o disolución solo por procedimiento oral. -/
def edadMinimaSindicalAniosArt440 : Anios := ⟨14⟩

def puedeAfiliarseSindicatoArt440 (edad : Anios) (sinAutorizacionPrevia : Bool) : Bool :=
  sinAutorizacionPrevia && decide (edad.valor > edadMinimaSindicalAniosArt440.valor)

def disolucionSindicatoValidaArt440 (medianteProcedimientoOral : Bool) : Bool :=
  medianteProcedimientoOral

/-- Art. 441 CT: protección estatal a asociaciones de trabajadores con fines lícitos taxativos. -/
def asociacionBajoProteccionEstatalArt441 (fin : FinAsociacionProtegidaArt441) : Bool :=
  match fin with
  | .capacitacionProfesional => true
  | .culturaYEducacion => true
  | .apoyoMutuoCooperativasCajas => true
  | .mejoramientoEconomicoDefensaClase => true

/-- Art. 442 CT: personería jurídica por constitución e inscripción, con retroactividad tras remisión de documentos. -/
def actoSindicalPrevioRetroactivoArt442
    (constituidaConformeLey documentosRemitidosAntesDelActo inscritaEnRegistroDRT : Bool) : Bool :=
  constituidaConformeLey && documentosRemitidosAntesDelActo && inscritaEnRegistroDRT

/-- Art. 443 CT: mínimo de `30` fundadores trabajadores o `3` fundadores empleadores y remisión de documentación. -/
def minFundadoresTrabajadoresArt443 : Nat := 30
def minFundadoresEmpleadoresArt443 : Nat := 3

def constitucionAsociacionValidaArt443
    (esDeTrabajadores : Bool) (numFundadores : Nat) (documentacionCompleta : Bool) : Bool :=
  documentacionCompleta &&
  if esDeTrabajadores then decide (numFundadores ≥ minFundadoresTrabajadoresArt443)
  else decide (numFundadores ≥ minFundadoresEmpleadoresArt443)

/-- Art. 444 CT: plazo máximo de `30` días para registro ministerial; vencido sin pronunciamiento opera reconocimiento de hecho. -/
def plazoMaxRegistroSindicatoDiasArt444 : Dias := ⟨30⟩

def personeriaReconocidaDeHechoArt444
    (diasDesdeRecepcion : Dias) (ministroRegistroORechazo : Bool) : Bool :=
  !ministroRegistroORechazo && decide (diasDesdeRecepcion.valor > plazoMaxRegistroSindicatoDiasArt444.valor)

/-- Art. 445 CT: negativa ministerial de registro dentro de `30` días cuando los estatutos contravienen Constitución o ley. -/
def negativaRegistroSindicatoValidaArt445
    (estatutosContravienenLey : Bool) (diasDesdeRecepcion : Dias) (motivoLegalFundamentado : Bool) : Bool :=
  estatutosContravienenLey && motivoLegalFundamentado &&
  decide (diasDesdeRecepcion.valor ≤ plazoMaxRegistroSindicatoDiasArt444.valor)

/-- Art. 446 CT: reforma de estatutos aprobada por asamblea general con remisión de `3` copias certificadas. -/
def copiasReformaEstatutosArt446 : Nat := 3

def reformaEstatutosValidaArt446
    (aprobadaAsambleaGeneral : Bool) (copiasRemitidas : Nat) (conCertificacionSesiones : Bool) : Bool :=
  aprobadaAsambleaGeneral && conCertificacionSesiones &&
  decide (copiasRemitidas ≥ copiasReformaEstatutosArt446)

/-- Art. 447 CT: contenido estatutario obligatorio y cuota sindical mínima del `1 %` (`100` bps) de la remuneración. -/
def cuotaSindicalMinimaBpsArt447 : PuntosBase := ⟨100⟩

def estatutoSindicalValidoArt447
    (cuotaTrabajadorBps : PuntosBase) (audienciaPreviaExpulsion prohibePoliticaYReligion : Bool) : Bool :=
  decide (cuotaTrabajadorBps.valor ≥ cuotaSindicalMinimaBpsArt447.valor) &&
  audienciaPreviaExpulsion && prohibePoliticaYReligion

/-- Art. 448 CT: exigencia de declaración expresa por escrito para afiliación sindical; nulidad de afiliación presunta. -/
def afiliacionSindicalValidaArt448
    (constaDeclaracionEscritaExpresa esAfiliacionPresunta : Bool) : Bool :=
  constaDeclaracionEscritaExpresa && !esAfiliacionPresunta

/-- Art. 449 CT: integración exclusiva de directivas sindicales por trabajadores propios de la empresa. -/
def directivoSindicalHabilitadoArt449 (esTrabajadorPropioEmpresa : Bool) : Bool :=
  esTrabajadorPropioEmpresa

/-- Art. 450 CT: extensión normativa a federaciones, confederaciones y asociaciones de empleados privados. -/
def comprendidoEnReglasSindicalesArt450 (esFederacionConfederacionOPrivados : Bool) : Bool :=
  esFederacionConfederacionOPrivados

/-- Art. 452 CT: prohibición de despido desde notificación de asamblea constitutiva salvo Art. 172;
    quórum comité de empresa `> 50 %` (`5000` bps) y `≥ 30` trabajadores. -/
def umbralMayoriaComiteBpsArt452 : PuntosBase := ⟨5000⟩
def minAsistentesComiteArt452 : Nat := 30

def despidoProhibidoConstitucionArt452
    (notificadoInspector primeraDirectivaIntegrada causalArt172 : Bool) : Bool :=
  notificadoInspector && !primeraDirectivaIntegrada && !causalArt172

def asambleaComiteEmpresaValidaArt452 (asistentes totalTrabajadoresEmpresa : Nat) : Bool :=
  totalTrabajadoresEmpresa > 0 &&
  decide (asistentes ≥ minAsistentesComiteArt452) &&
  decide (asistentes * 10000 > totalTrabajadoresEmpresa * umbralMayoriaComiteBpsArt452.valor)

/-- Art. 453 CT: duración máxima del proceso constitutivo `30` días, extensible `5` días desde aprobación tardía. -/
def plazoBaseConstitucionDiasArt453 : Dias := ⟨30⟩
def prorrogaPostAprobacionTardiaDiasArt453 : Dias := ⟨5⟩

def fueroConstitucionEnPlazoArt453
    (diasDesdeNotificacion : Dias) (aprobadoEn30Dias : Bool) (diasDesdeAprobacionTardia : Dias) : Bool :=
  if aprobadoEn30Dias then
    decide (diasDesdeNotificacion.valor ≤ plazoBaseConstitucionDiasArt453.valor)
  else
    decide (diasDesdeAprobacionTardia.valor ≤ prorrogaPostAprobacionTardiaDiasArt453.valor)

/-- Art. 454 CT: notificación del inspector al empleador dentro de `24` horas de recibida la comunicación. -/
def plazoNotificacionEmpleadorHorasArt454 : Horas := ⟨24⟩

def notificacionEmpleadorOportunaArt454 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ plazoNotificacionEmpleadorHorasArt454.valor)

/-- Art. 455 CT: indemnización especial equivalente al sueldo o salario de `12` meses (`1` año) por despido Art. 452. -/
def mesesIndemnizacionDespidoSindicalArt455 : Meses := ⟨12⟩

def indemnizacionDespidoSindicalCentavosArt455 (remuneracionMensual : CentavosUSD) : CentavosUSD :=
  ⟨remuneracionMensual.valor * mesesIndemnizacionDespidoSindicalArt455.valor⟩

/-- Art. 456 CT: registro en la Dirección Regional del Trabajo una vez aprobados los estatutos. -/
def procedeInscripcionDRTArt456 (estatutosAprobados : Bool) : Bool :=
  estatutosAprobados

/-- Art. 457 CT: derecho de asociación de trabajadores de industrias estatales y entidades de derecho público. -/
def trabajadorEntidadPublicaAsociableArt457 (observaReglasCapitulo : Bool) : Bool :=
  observaReglasCapitulo

/-- Art. 458 CT: reconocimiento legal de asociaciones de empleadores en defensa de sus intereses. -/
def asociacionEmpleadoresValidaArt458 (persigueDefensaIntereses : Bool) : Bool :=
  persigueDefensaIntereses

/-- Art. 459 CT: comité de empresa en empresas de `≥ 30` trabajadores y requisitos de directivos (`≥ 18` años, ecuatorianos, afiliados). -/
def minTrabajadoresEmpresaComiteArt459 : Nat := 30
def edadMinimaDirectivoComiteArt459 : Anios := ⟨18⟩

def directivoComiteEmpresaElegibleArt459
    (afiliadoRama esEcuatoriano : Bool) (edad : Anios) : Bool :=
  afiliadoRama && esEcuatoriano && decide (edad.valor ≥ edadMinimaDirectivoComiteArt459.valor)

def empresaHabilitadaComiteArt459 (numTrabajadores asistentesAsamblea : Nat) : Bool :=
  decide (numTrabajadores ≥ minTrabajadoresEmpresaComiteArt459) &&
  asambleaComiteEmpresaValidaArt452 asistentesAsamblea numTrabajadores

/-- Art. 460 CT: derecho igualitario de todo trabajador de la empresa a formar parte del comité de empresa. -/
def trabajadorAdmisibleComiteArt460 (esTrabajadorEmpresa cumpleEstatutos : Bool) : Bool :=
  esTrabajadorEmpresa && cumpleEstatutos

/-- Art. 461 CT: funciones taxativas del comité de empresa. -/
def esFuncionLegalComiteArt461 (f : FuncionComiteEmpresaArt461) : Bool :=
  match f with
  | .celebrarContratosColectivos => true
  | .intervenirConflictosColectivos => true
  | .resolverConflictosInternos => true
  | .defenderDerechosDeClase => true
  | .propenderMejoramientoSocios => true
  | .representarAfiliados => true

/-- Art. 462 CT: obligaciones de la directiva del comité y rendición anual (`12` meses) de cuentas ante la asamblea. -/
def periodicidadRendicionCuentasMesesArt462 : Meses := ⟨12⟩

def directivaCumpleObligacionArt462
    (ob : ObligacionDirectivaComiteArt462) (mesesDesdeUltimaRendicion : Meses) : Bool :=
  match ob with
  | .rendirCuentasAnualesFondos =>
    decide (mesesDesdeUltimaRendicion.valor ≤ periodicidadRendicionCuentasMesesArt462.valor)
  | _ => true

/-- Art. 463 CT: remoción total o parcial de la directiva por decisión de la asamblea general del comité. -/
def remocionDirectivaValidaArt463 (decisionAsambleaGeneral : Bool) : Bool :=
  decisionAsambleaGeneral

/-- Art. 464 CT: subsistencia del comité constituido aun si sus miembros descienden por debajo de `30`. -/
def comiteSubsisteBajo30Art464 (yaConstituido : Bool) (_miembrosActuales : Nat) : Bool :=
  yaConstituido

/-- Art. 465 CT: no se disuelve el comité por reducción bajo `50 %`, salvo que baje de `25 %` (`2500` bps) del total. -/
def umbralMinDisolucionComiteBpsArt465 : PuntosBase := ⟨2500⟩

def procedeDisolucionComitePorReduccionArt465
    (miembrosComite totalTrabajadores : Nat) : Bool :=
  totalTrabajadores > 0 &&
  decide (miembrosComite * 10000 < totalTrabajadores * umbralMinDisolucionComiteBpsArt465.valor)

/-- Art. 466 CT: subsistencia del comité frente a fraccionamiento patronal aunque resulten grupos menores a `30`. -/
def comiteSubsisteTrasFraccionamientoArt466
    (constituidoAntesFraccionamiento : Bool) : Bool :=
  constituidoAntesFraccionamiento

/-- Art. 467 CT: definición legal de huelga como suspensión colectiva por trabajadores coligados. -/
def configuraHuelgaArt467 (suspensionColectivaTrabajo porTrabajadoresColigados : Bool) : Bool :=
  suspensionColectivaTrabajo && porTrabajadoresColigados

/-- Art. 468 CT: notificación del pliego en `24` horas y término de `3` días para contestar. -/
def plazoNotificacionPliegoHorasArt468 : Horas := ⟨24⟩
def plazoContestacionPliegoDiasArt468 : Dias := ⟨3⟩

def tramiteInicialPliegoEnPlazoArt468
    (horasNotificacion : Horas) (diasContestacion : Dias) : Bool :=
  decide (horasNotificacion.valor ≤ plazoNotificacionPliegoHorasArt468.valor &&
    diasContestacion.valor ≤ plazoContestacionPliegoDiasArt468.valor)

/-- Art. 469 CT: terminación del conflicto mediante acta firmada ante contestación favorable. -/
def conflictoTerminaPorContestacionFavorableArt469
    (contestacionFavorable actaFirmadaAnteAutoridad : Bool) : Bool :=
  contestacionFavorable && actaFirmadaAnteAutoridad

/-- Art. 470 CT: mediación obligatoria: convocatoria con `≥ 24` horas de anticipación, término `15` días
    (ampliable por acuerdo), y regla de `2` inasistencias consecutivas injustificadas. -/
def anticipacionConvocatoriaMediacionHorasArt470 : Horas := ⟨24⟩
def terminoMediacionObligatoriaDiasArt470 : Dias := ⟨15⟩
def maxInasistenciasConsecutivasArt470 : Nat := 2

def convocatoriaMediacionValidaArt470 (horasAnticipacion : Horas) : Bool :=
  decide (horasAnticipacion.valor ≥ anticipacionConvocatoriaMediacionHorasArt470.valor)

def estadoMediacionObligatoriaArt470
    (acuerdoTotal acuerdoParcial : Bool)
    (inasistenciasEmpleador inasistenciasTrabajadores : Nat)
    (diasTranscurridos : Dias) (ampliacionConjunta : Bool) : EstadoMediacionObligatoriaArt470 :=
  if acuerdoTotal then .terminadaPorAcuerdoTotal
  else if acuerdoParcial then .remitidaPorAcuerdoParcial
  else if inasistenciasEmpleador ≥ maxInasistenciasConsecutivasArt470 then .remitidaPorInasistenciaEmpleador
  else if !ampliacionConjunta && diasTranscurridos.valor ≥ terminoMediacionObligatoriaDiasArt470.valor then
    .remitidaPorVencimientoPlazo
  else if inasistenciasTrabajadores ≥ maxInasistenciasConsecutivasArt470 &&
      !ampliacionConjunta && diasTranscurridos.valor ≥ terminoMediacionObligatoriaDiasArt470.valor then
    .remitidaPorVencimientoPlazo
  else .enMediacion

def representanteMediacionHabilitadoVocalArt470 (intervinoComoRepresentante : Bool) : Bool :=
  !intervinoComoRepresentante

/-- Art. 471 CT: prohibición de huelga durante mediación salvo causales 1, 2 y 7 del Art. 497. -/
def huelgaPermitidaDuranteMediacionArt471 (enMediacion causal497_1_2_o_7 : Bool) : Bool :=
  !enMediacion || causal497_1_2_o_7

/-- Art. 472 CT: nombramiento de vocales en `48` horas y posesión dentro de `24` horas. -/
def plazoDesignacionVocalesHorasArt472 : Horas := ⟨48⟩
def plazoPosesionVocalesHorasArt472 : Horas := ⟨24⟩

def designacionYPosesionEnPlazoArt472 (horasDesignacion horasPosesion : Horas) : Bool :=
  decide (horasDesignacion.valor ≤ plazoDesignacionVocalesHorasArt472.valor &&
    horasPosesion.valor ≤ plazoPosesionVocalesHorasArt472.valor)

/-- Art. 473 CT: designación subsidiaria de vocales por la autoridad ante omisión o falta de posesión. -/
def procedeDesignacionAutoridadArt473 (parteDesigno vocalesSePosesionaron : Bool) : Bool :=
  !parteDesigno || !vocalesSePosesionaron

/-- Art. 474 CT: Tribunal de Conciliación y Arbitraje de `5` vocales (`2` empleador, `2` trabajadores, inspector)
    y `2` suplentes por parte; inhabilidad por interés directo. -/
def totalVocalesTribunalArt474 : Nat := 5
def vocalesPorParteArt474 : Nat := 2
def suplentesPorParteArt474 : Nat := 2

def tribunalConciliacionValidoArt474
    (vocalesEmpleador vocalesTrabajadores suplentesEmpleador suplentesTrabajadores : Nat)
    (presidenteEsInspector algunVocalTieneInteresDirecto secretarioExterno : Bool) : Bool :=
  presidenteEsInspector && !algunVocalTieneInteresDirecto && secretarioExterno &&
  decide (vocalesEmpleador == vocalesPorParteArt474 &&
    vocalesTrabajadores == vocalesPorParteArt474 &&
    suplentesEmpleador == suplentesPorParteArt474 &&
    suplentesTrabajadores == suplentesPorParteArt474 &&
    (1 + vocalesEmpleador + vocalesTrabajadores) == totalVocalesTribunalArt474)

/-- Art. 475 CT: audiencia de conciliación dentro de los `2` días siguientes a la posesión de los vocales. -/
def plazoAudienciaConciliacionDiasArt475 : Dias := ⟨2⟩

def audienciaConciliacionEnPlazoArt475 (diasDesdePosesion : Dias) : Bool :=
  decide (diasDesdePosesion.valor ≤ plazoAudienciaConciliacionDiasArt475.valor)

/-- Art. 476 CT: acreditación de comparecencia de trabajadores (credenciales) y empleadores (directo o mandato escrito). -/
def comparecenciaConciliacionValidaArt476
    (esTrabajadores tieneCredencialesSuficientes comparecePersonalmente tieneMandatoEscrito : Bool) : Bool :=
  if esTrabajadores then tieneCredencialesSuficientes
  else comparecePersonalmente || tieneMandatoEscrito

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque05 (105/105 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-372", categoria := .regla_derrotable, resumen := "Sujeción de porcentajes del cuadro valorativo a modificaciones de los Arts. 374, 385 y 398.", funcionesAsociadas := ["aplicaModificacionPorcentajeCuadroArt372"] }
  , { unidadId := "art-373", categoria := .regla_determinista, resumen := "Indemnización por incapacidad temporal del 75 % hasta 12 meses y revisión a 6 meses cada 3 meses.", funcionesAsociadas := ["porcentajeIncapacidadTemporalBpsArt373", "plazoMaxIncapacidadTemporalMesesArt373", "mesesPrimeraRevisionIncapacidadArt373", "periodicidadRepeticionExamenMesesArt373", "indemnizacionIncapacidadTemporalCentavosArt373", "procedeExamenRevisionIncapacidadArt373"] }
  , { unidadId := "art-374", categoria := .regla_mixta, resumen := "Rebaja judicial máxima de 50 % en trabajo ocasional de índole inferior a 6 días.", funcionesAsociadas := ["umbralDiasTrabajoOcasionalArt374", "maxRebajaTrabajoOcasionalBpsArt374", "rebajaTrabajoOcasionalValidaArt374"] }
  , { unidadId := "art-375", categoria := .regla_determinista, resumen := "Revisión de disminución permanente parcial agravada dentro de 1 año desde declaración.", funcionesAsociadas := ["plazoRevisionDisminucionMesesArt375", "revisionDisminucionParcialProcedeArt375"] }
  , { unidadId := "art-376", categoria := .regla_derrotable, resumen := "Indemnización por enfermedad profesional: catálogo, preexistencia y prorrateo gradual.", funcionesAsociadas := ["ReglaEnfermedadProfesionalArt376", "responsabilidadEnfermedadProfesionalArt376"] }
  , { unidadId := "art-377", categoria := .regla_derrotable, resumen := "Llamamiento sucesorio intestado a indemnizaciones por muerte salvo exclusiones del Art. 378.", funcionesAsociadas := ["herederoConDerechoIndemnizacionArt377"] }
  , { unidadId := "art-378", categoria := .regla_derrotable, resumen := "Causales taxativas de exclusión de derechohabientes (18/60 años, separación 3 años, dependencia 1 año).", funcionesAsociadas := ["ParentescoBeneficiarioArt378", "edadLimiteVaronIndemnizacionArt378", "edadIncapacidadPresuntaArt378", "aniosMinSeparacionCulpaViudaArt378", "mesesMinDependenciaHermanaArt378", "excluidoIndemnizacionMuerteArt378"] }
  , { unidadId := "art-379", categoria := .estandar_abierto { unidadId := "art-379", conceptoIndeterminado := "Proporción de dependencia económica apreciada según criterio de autoridad competente", motivoAbstencion := "Distribución equitativa entre dependientes económicos sujeta a apreciación circunstanciada de la autoridad competente.", autoridadInterprete := "Juez del Trabajo / Autoridad Administrativa competente" }, resumen := "Estándar abierto sobre proporción de dependencia económica a falta de herederos.", funcionesAsociadas := [] }
  , { unidadId := "art-380", categoria := .estandar_abierto { unidadId := "art-380", conceptoIndeterminado := "Suficiencia de prueba libre sobre estado civil y parentesco extramatrimonial", motivoAbstencion := "Valoración probatoria libre a juicio del juez respecto de parentesco e identidad sin formalidades civiles.", autoridadInterprete := "Juez del Trabajo" }, resumen := "Estándar abierto de libre apreciación judicial de prueba sobre estado civil y parentesco.", funcionesAsociadas := [] }
  , { unidadId := "art-381", categoria := .regla_mixta, resumen := "Capacidad plena de padre/madre menor de 15 años y representación judicial con criterio social.", funcionesAsociadas := ["umbralEdadCapacidadEspecialArt381", "habilitadoCapacidadEspecialMenor15Art381", "representacionMenorEnRiesgosValidaArt381"] }
  , { unidadId := "art-382", categoria := .regla_derrotable, resumen := "Pensiones vitalicias sustitutorias del 40 % y causales de cese por matrimonio o 18 años.", funcionesAsociadas := ["porcentajePensionVitaliciaBpsArt382", "edadCesePensionVitaliciaArt382", "montoPensionVitaliciaCentavosArt382", "pensionVitaliciaVigenteArt382"] }
  , { unidadId := "art-383", categoria := .regla_determinista, resumen := "Pago íntegro sin deducción de remuneraciones o gastos médicos previos.", funcionesAsociadas := ["indemnizacionIntegraSinDeduccionesArt383"] }
  , { unidadId := "art-384", categoria := .regla_determinista, resumen := "Improcedencia de indemnización por muerte si ya se indemnizó incapacidad absoluta.", funcionesAsociadas := ["deudosPuedenReclamarTrasIncapacidadAbsolutaArt384"] }
  , { unidadId := "art-385", categoria := .regla_mixta, resumen := "Reducción prudencial por insolvencia patronal con tope de 30 % o 50 % concurrente con Art. 374.", funcionesAsociadas := ["maxRebajaEconomicaBpsArt385", "maxRebajaConcurrenteBpsArt385", "rebajaEconomicaPermitidaArt385"] }
  , { unidadId := "art-386", categoria := .regla_determinista, resumen := "Deber de denunciar accidente o enfermedad verbalmente o por escrito ante inspector.", funcionesAsociadas := ["denunciaAccidenteAdmisibleArt386"] }
  , { unidadId := "art-387", categoria := .definicion, resumen := "Seis elementos obligatorios de la denuncia de accidente o enfermedad.", funcionesAsociadas := ["ContenidoDenunciaArt387", "denunciaContieneDatosObligatoriosArt387"] }
  , { unidadId := "art-388", categoria := .regla_determinista, resumen := "Diligencia de información en el lugar, comprobación y acta del inspector.", funcionesAsociadas := ["diligenciaInspectorDenunciaCumplidaArt388"] }
  , { unidadId := "art-389", categoria := .regla_determinista, resumen := "Plazo de 30 días para denunciar el accidente ante el inspector del trabajo.", funcionesAsociadas := ["plazoDenunciaAccidenteDiasArt389", "denunciaAccidenteEnPlazoArt389"] }
  , { unidadId := "art-390", categoria := .regla_determinista, resumen := "Cómputo de remuneración anual en 12 meses o promedio proporcional.", funcionesAsociadas := ["mesesAnioCompletoRemuneracionArt390", "remuneracionAnualRiesgosCentavosArt390"] }
  , { unidadId := "art-391", categoria := .regla_determinista, resumen := "Cómputo de remuneración anual en trabajo a destajo conforme reglas del Art. 390.", funcionesAsociadas := ["remuneracionDestajoAnualArt391"] }
  , { unidadId := "art-392", categoria := .regla_determinista, resumen := "Cómputo unificado de remuneraciones en pluriempleo por horas.", funcionesAsociadas := ["remuneracionPluriempleoCentavosArt392"] }
  , { unidadId := "art-393", categoria := .regla_mixta, resumen := "Determinación de remuneración en especies por acuerdo o fijación judicial con piso legal.", funcionesAsociadas := ["fijacionRemuneracionEspecieValidaArt393"] }
  , { unidadId := "art-394", categoria := .regla_determinista, resumen := "Fijación de sueldo no pactado por servicios iguales con piso del mínimo legal.", funcionesAsociadas := ["remuneracionNoPactadaCentavosArt394"] }
  , { unidadId := "art-395", categoria := .regla_determinista, resumen := "Equiparación de valores pagados por IESS para trabajadores no afiliados.", funcionesAsociadas := ["baseIndemnizacionNoAfiliadoArt395"] }
  , { unidadId := "art-396", categoria := .regla_determinista, resumen := "Libertad para estipular indemnizaciones mayores a las establecidas en el Código.", funcionesAsociadas := ["estipulacionIndemnizacionValidaArt396"] }
  , { unidadId := "art-397", categoria := .regla_determinista, resumen := "Obligación de primeros auxilios en lugar de trabajo aun en fuerza mayor y multa de 8 a 40 USD.", funcionesAsociadas := ["multaMinPrimerosAuxiliosUSDArt397", "multaMaxPrimerosAuxiliosUSDArt397", "multaFaltaPrimerosAuxiliosValidaArt397"] }
  , { unidadId := "art-398", categoria := .regla_determinista, resumen := "Recargo del 50 % de indemnizaciones por inobservancia de prevención de riesgos.", funcionesAsociadas := ["recargoInobservanciaPrevencionBpsArt398", "indemnizacionConRecargoPrevencionArt398"] }
  , { unidadId := "art-399", categoria := .regla_derrotable, resumen := "Prohibición de cesión, compensación, retención, embargo o pago distinto al legal.", funcionesAsociadas := ["actoDisposicionIndemnizacionValidoArt399"] }
  , { unidadId := "art-400", categoria := .regla_determinista, resumen := "Descuento excepcional de anticipos salariales hasta el 10 % de la indemnización.", funcionesAsociadas := ["maxDescuentoAnticiposBpsArt400", "descuentoAnticiposPermitidoArt400"] }
  , { unidadId := "art-401", categoria := .regla_determinista, resumen := "Crédito privilegiado de indemnizaciones laborales aun sobre hipotecas.", funcionesAsociadas := ["tienePreferenciaSobreHipotecaArt401"] }
  , { unidadId := "art-402", categoria := .regla_determinista, resumen := "Plazo de pago entre 30 y 60 días y recargo de oficio del 50 % más rentas dobladas por mora.", funcionesAsociadas := ["plazoMinPagoRiesgosDiasArt402", "plazoMaxPagoRiesgosDiasArt402", "recargoMoraOficioBpsArt402", "plazoInspectorPagoRiesgosValidoArt402", "liquidacionJudicialMoraRiesgosArt402"] }
  , { unidadId := "art-403", categoria := .regla_derrotable, resumen := "Prescripción en 3 años desde accidente o informe IESS con tope máximo de 4 años.", funcionesAsociadas := ["plazoPrescripcionRiesgosAniosArt403", "topeAbsolutoReclamoAniosArt403", "accionRiesgosEnPlazoArt403"] }
  , { unidadId := "art-404", categoria := .definicion, resumen := "Integración tripartita de Comisiones Calificadoras de Riesgos.", funcionesAsociadas := ["miembrosComisionCalificadoraArt404", "comisionCalificadoraIntegradaArt404"] }
  , { unidadId := "art-405", categoria := .regla_derrotable, resumen := "Competencia de informe pericial de Comisión Calificadora salvo muerte sin revisión ordenada.", funcionesAsociadas := ["requiereInformeComisionCalificadoraArt405"] }
  , { unidadId := "art-406", categoria := .regla_determinista, resumen := "Constitución de comisión especial supletoria de al menos 1 facultativo o entendido.", funcionesAsociadas := ["minMiembrosComisionEspecialArt406", "comisionEspecialValidaArt406"] }
  , { unidadId := "art-407", categoria := .regla_determinista, resumen := "Requisitos clínicos completos y dictamen especializado o de dispensario IESS.", funcionesAsociadas := ["informePericialClinicoValidoArt407"] }
  , { unidadId := "art-408", categoria := .definicion, resumen := "Comisiones Centrales de Calificación en Quito, Guayaquil, Cuenca y Ambato (3 miembros).", funcionesAsociadas := ["SedeComisionCentralArt408", "miembrosComisionCentralArt408", "comisionCentralValidaArt408"] }
  , { unidadId := "art-409", categoria := .regla_determinista, resumen := "Revisión por Comisiones Centrales cuando la cuantía exceda de USD 200.", funcionesAsociadas := ["cuantiaMinRevisionCentralUSDArt409", "procedeRevisionComisionCentralArt409"] }
  , { unidadId := "art-410", categoria := .regla_determinista, resumen := "Deberes recíprocos de condiciones seguras y acatamiento de medidas de prevención.", funcionesAsociadas := ["cumpleDeberesSeguridadLaboralArt410"] }
  , { unidadId := "art-411", categoria := .regla_determinista, resumen := "Aprobación de planos de fábricas por Director Regional previo estudio de comisión con médico.", funcionesAsociadas := ["planosFabricaAprobadosArt411"] }
  , { unidadId := "art-412", categoria := .regla_determinista, resumen := "Siete preceptos de higiene en fábricas y justa causa por resistencia a ficha tras 30 días.", funcionesAsociadas := ["CondicionesTallerArt412", "plazoNotificacionFichaSaludDiasArt412", "cumplePreceptosTallerArt412", "justaCausaResistenciaFichaSaludArt412"] }
  , { unidadId := "art-413", categoria := .regla_determinista, resumen := "Prohibición de fumar en locales de trabajo de las fábricas.", funcionesAsociadas := ["permitidoFumarEnLocalArt413"] }
  , { unidadId := "art-414", categoria := .regla_determinista, resumen := "Obligación de uso y dotación de medios preventivos oculares en trabajos de riesgo visual.", funcionesAsociadas := ["cumpleProteccionOcularArt414"] }
  , { unidadId := "art-415", categoria := .regla_determinista, resumen := "Pasamano lateral mínimo de 90 cm en andamios de altura superior a 3 metros.", funcionesAsociadas := ["umbralAlturaAndamioMetrosArt415", "alturaMinPasamanoCmArt415", "andamioSeguroArt415"] }
  , { unidadId := "art-416", categoria := .regla_determinista, resumen := "Prohibición de limpieza de máquinas en marcha y deber de resguardo.", funcionesAsociadas := ["limpiezaMaquinaPermitidaArt416"] }
  , { unidadId := "art-417", categoria := .regla_derrotable, resumen := "Prohibición de transporte manual de bultos mayores a 175 libras salvo límite reglamentario menor.", funcionesAsociadas := ["pesoMaxCargaManualLibrasArt417", "transporteManualPermitidoArt417"] }
  , { unidadId := "art-418", categoria := .regla_determinista, resumen := "Deber de formación previa en métodos de trabajo para transporte manual de cargas no ligeras.", funcionesAsociadas := ["cumpleFormacionCargaManualArt418"] }
  , { unidadId := "art-419", categoria := .regla_determinista, resumen := "Exigencia de certificado médico de aptitud física para trabajo a bordo de barco pesquero.", funcionesAsociadas := ["habilitadoEmbarquePescaArt419"] }
  , { unidadId := "art-420", categoria := .regla_determinista, resumen := "Expedición del certificado pesquero por facultativo del IESS tras examen de oído, vista y salud.", funcionesAsociadas := ["certificadoMedicoPescaValidoArt420"] }
  , { unidadId := "art-421", categoria := .regla_derrotable, resumen := "Vigencia de certificado pesquero: 1 año en menores de 21 años y 2 años desde 21, prorrogada en travesía.", funcionesAsociadas := ["edadUmbralVigenciaPescaArt421", "vigenciaPescaMenor21MesesArt421", "vigenciaPescaMayor21MesesArt421", "certificadoPescaVigenteArt421"] }
  , { unidadId := "art-422", categoria := .regla_determinista, resumen := "Gratuidad total de exámenes médicos para los pescadores.", funcionesAsociadas := ["examenPescaSinCostoValidoArt422"] }
  , { unidadId := "art-423", categoria := .regla_determinista, resumen := "Ventilación eficaz previa al trabajo en canales, pozos negros y afines.", funcionesAsociadas := ["trabajoCanalOPozoPermitidoArt423"] }
  , { unidadId := "art-424", categoria := .regla_determinista, resumen := "Uso obligatorio de vestidos adecuados en labores peligrosas y operación de maquinarias.", funcionesAsociadas := ["vestimentaLaboralAdecuadaArt424"] }
  , { unidadId := "art-425", categoria := .regla_determinista, resumen := "Verificación de máquina, aviso, paralización por autoridad y acta de reanudación.", funcionesAsociadas := ["funcionamientoMaquinaAutorizadoArt425"] }
  , { unidadId := "art-426", categoria := .regla_determinista, resumen := "Advertencia previa mediante señal convenida antes de poner en marcha una máquina.", funcionesAsociadas := ["arranqueMaquinaSeguroArt426"] }
  , { unidadId := "art-427", categoria := .regla_determinista, resumen := "Instrucción sobre peligros eléctricos y provisión de aisladores y protección.", funcionesAsociadas := ["trabajoElectricoSeguroArt427"] }
  , { unidadId := "art-428", categoria := .regla_determinista, resumen := "Cumplimiento de reglamentos preventivos y medidas necesarias de seguridad industrial.", funcionesAsociadas := ["cumplePreventivasIndustriaArt428"] }
  , { unidadId := "art-429", categoria := .regla_determinista, resumen := "Stock mínimo de 6 dosis de suero antiofídico e instrumental en zonas tropicales o subtropicales.", funcionesAsociadas := ["minDosisSueroAntiofidicoArt429", "cumpleStockSueroAntiofidicoArt429"] }
  , { unidadId := "art-430", categoria := .regla_determinista, resumen := "Botiquín obligatorio, enfermería desde 25 trabajadores y servicio médico permanente sobre 100.", funcionesAsociadas := ["umbralEnfermeriaTrabajadoresArt430", "umbralServicioMedicoTrabajadoresArt430", "cumpleAsistenciaMedicaCentroArt430"] }
  , { unidadId := "art-431", categoria := .regla_determinista, resumen := "Marcación exterior clara de peso bruto en objetos mayores a 1000 kg por vía marítima o fluvial.", funcionesAsociadas := ["umbralPesoMarcadoKgArt431", "cumpleMarcadoPesoBrutoArt431"] }
  , { unidadId := "art-432", categoria := .regla_determinista, resumen := "Observancia de normas del IESS en empresas sujetas al seguro de riesgos del trabajo.", funcionesAsociadas := ["cumpleNormativaRiesgosIESSArt432"] }
  , { unidadId := "art-433", categoria := .no_operativa, resumen := "Disposición programática sobre cooperación de medios de comunicación en difusión de seguridad.", funcionesAsociadas := [] }
  , { unidadId := "art-434", categoria := .regla_determinista, resumen := "Reglamento de higiene y seguridad obligatorio en centros con más de 10 trabajadores, renovado cada 2 años.", funcionesAsociadas := ["umbralTrabajadoresReglamentoArt434", "vigenciaReglamentoHigieneAniosArt434", "cumpleReglamentoHigieneArt434"] }
  , { unidadId := "art-435", categoria := .regla_determinista, resumen := "Vigilancia, prevención a remisos y multas por reincidencia o negligencia en seguridad e higiene.", funcionesAsociadas := ["procedeMultaSeguridadHigieneArt435"] }
  , { unidadId := "art-436", categoria := .regla_determinista, resumen := "Suspensión o cierre de centros por infracción grave previo dictamen de Seguridad e Higiene.", funcionesAsociadas := ["cierrePorInseguridadValidoArt436"] }
  , { unidadId := "art-437", categoria := .regla_determinista, resumen := "Adecuación favorable al trabajador de porcentajes del cuadro según modificaciones del IESS.", funcionesAsociadas := ["porcentajeCapacidadFavorableArt437"] }
  , { unidadId := "art-438", categoria := .no_operativa, resumen := "Encabezado remisivo al cuadro valorativo de disminución de capacidad laboral sin tabla en el registro textual.", funcionesAsociadas := [] }
  , { unidadId := "art-439", categoria := .regla_determinista, resumen := "Indemnización de deformaciones estéticas únicamente cuando disminuyen la capacidad laboral.", funcionesAsociadas := ["deformacionEsteticaIndemnizableArt439"] }
  , { unidadId := "art-440", categoria := .regla_determinista, resumen := "Libertad sindical sin autorización previa para mayores de 14 años y disolución solo oral (modulado CC 012-11-SCN-CC).", funcionesAsociadas := ["edadMinimaSindicalAniosArt440", "puedeAfiliarseSindicatoArt440", "disolucionSindicatoValidaArt440"] }
  , { unidadId := "art-441", categoria := .definicion, resumen := "Fines protegidos por el Estado para asociaciones de trabajadores.", funcionesAsociadas := ["FinAsociacionProtegidaArt441", "asociacionBajoProteccionEstatalArt441"] }
  , { unidadId := "art-442", categoria := .regla_determinista, resumen := "Personería jurídica por constitución y registro DRT con retroactividad tras remisión de documentos.", funcionesAsociadas := ["actoSindicalPrevioRetroactivoArt442"] }
  , { unidadId := "art-443", categoria := .regla_determinista, resumen := "Mínimo de 30 trabajadores o 3 empleadores fundadores y cinco documentos constitutivos.", funcionesAsociadas := ["minFundadoresTrabajadoresArt443", "minFundadoresEmpleadoresArt443", "constitucionAsociacionValidaArt443"] }
  , { unidadId := "art-444", categoria := .regla_determinista, resumen := "Plazo máximo de 30 días para registro sindical bajo reconocimiento de hecho por silencio.", funcionesAsociadas := ["plazoMaxRegistroSindicatoDiasArt444", "personeriaReconocidaDeHechoArt444"] }
  , { unidadId := "art-445", categoria := .regla_determinista, resumen := "Negativa ministerial fundada de registro dentro de 30 días por contravención constitucional o legal.", funcionesAsociadas := ["negativaRegistroSindicatoValidaArt445"] }
  , { unidadId := "art-446", categoria := .regla_determinista, resumen := "Reforma estatutaria aprobada en asamblea general con remisión de 3 copias certificadas.", funcionesAsociadas := ["copiasReformaEstatutosArt446", "reformaEstatutosValidaArt446"] }
  , { unidadId := "art-447", categoria := .regla_determinista, resumen := "Contenido obligatorio de estatutos sindicales y cuota mínima del 1 % de remuneración.", funcionesAsociadas := ["cuotaSindicalMinimaBpsArt447", "estatutoSindicalValidoArt447"] }
  , { unidadId := "art-448", categoria := .regla_determinista, resumen := "Declaración expresa por escrito para afiliación sindical e invalidez de afiliación presunta.", funcionesAsociadas := ["afiliacionSindicalValidaArt448"] }
  , { unidadId := "art-449", categoria := .regla_determinista, resumen := "Integración exclusiva de directivas con trabajadores propios de la empresa.", funcionesAsociadas := ["directivoSindicalHabilitadoArt449"] }
  , { unidadId := "art-450", categoria := .regla_determinista, resumen := "Aplicación de preceptos asociativos a federaciones, confederaciones y empleados privados.", funcionesAsociadas := ["comprendidoEnReglasSindicalesArt450"] }
  , { unidadId := "art-451", categoria := .no_operativa, resumen := "Norma programática de auspicio y fomento estatal de organizaciones sindicales.", funcionesAsociadas := [] }
  , { unidadId := "art-452", categoria := .regla_derrotable, resumen := "Fuero sindical desde notificación constitutiva salvo Art. 172 y quórum comité >50 % y ≥30.", funcionesAsociadas := ["umbralMayoriaComiteBpsArt452", "minAsistentesComiteArt452", "despidoProhibidoConstitucionArt452", "asambleaComiteEmpresaValidaArt452"] }
  , { unidadId := "art-453", categoria := .regla_derrotable, resumen := "Plazo de 30 días para estatutos y directiva, extensible 5 días tras aprobación ministerial tardía.", funcionesAsociadas := ["plazoBaseConstitucionDiasArt453", "prorrogaPostAprobacionTardiaDiasArt453", "fueroConstitucionEnPlazoArt453"] }
  , { unidadId := "art-454", categoria := .regla_determinista, resumen := "Deber del inspector de notificar al empleador dentro de 24 horas con fines informativos.", funcionesAsociadas := ["plazoNotificacionEmpleadorHorasArt454", "notificacionEmpleadorOportunaArt454"] }
  , { unidadId := "art-455", categoria := .regla_determinista, resumen := "Indemnización equivalente a 12 meses de sueldo o salario por violación del fuero del Art. 452.", funcionesAsociadas := ["mesesIndemnizacionDespidoSindicalArt455", "indemnizacionDespidoSindicalCentavosArt455"] }
  , { unidadId := "art-456", categoria := .regla_determinista, resumen := "Anotación en registro de Dirección Regional del Trabajo tras aprobación de estatutos.", funcionesAsociadas := ["procedeInscripcionDRTArt456"] }
  , { unidadId := "art-457", categoria := .regla_determinista, resumen := "Derecho de asociación de trabajadores de industrias del Estado y entidades públicas.", funcionesAsociadas := ["trabajadorEntidadPublicaAsociableArt457"] }
  , { unidadId := "art-458", categoria := .regla_determinista, resumen := "Reconocimiento legal de asociaciones de empleadores en defensa de sus intereses.", funcionesAsociadas := ["asociacionEmpleadoresValidaArt458"] }
  , { unidadId := "art-459", categoria := .regla_determinista, resumen := "Comité de empresa desde 30 trabajadores y requisitos de directivos mayores de 18 años.", funcionesAsociadas := ["minTrabajadoresEmpresaComiteArt459", "edadMinimaDirectivoComiteArt459", "directivoComiteEmpresaElegibleArt459", "empresaHabilitadaComiteArt459"] }
  , { unidadId := "art-460", categoria := .regla_determinista, resumen := "Derecho igualitario de todos los trabajadores de la empresa a integrar el comité.", funcionesAsociadas := ["trabajadorAdmisibleComiteArt460"] }
  , { unidadId := "art-461", categoria := .definicion, resumen := "Seis funciones legales del comité de empresa.", funcionesAsociadas := ["FuncionComiteEmpresaArt461", "esFuncionLegalComiteArt461"] }
  , { unidadId := "art-462", categoria := .regla_determinista, resumen := "Obligaciones de directiva del comité y rendición anual (12 meses) de cuentas.", funcionesAsociadas := ["ObligacionDirectivaComiteArt462", "periodicidadRendicionCuentasMesesArt462", "directivaCumpleObligacionArt462"] }
  , { unidadId := "art-463", categoria := .regla_determinista, resumen := "Remoción total o parcial de directiva por la asamblea general del comité.", funcionesAsociadas := ["remocionDirectivaValidaArt463"] }
  , { unidadId := "art-464", categoria := .regla_determinista, resumen := "Irrelevancia disolutoria de descenso posterior bajo 30 miembros del comité.", funcionesAsociadas := ["comiteSubsisteBajo30Art464"] }
  , { unidadId := "art-465", categoria := .regla_derrotable, resumen := "Subsistencia del comité bajo el 50 % salvo reducción por debajo del 25 % del total.", funcionesAsociadas := ["umbralMinDisolucionComiteBpsArt465", "procedeDisolucionComitePorReduccionArt465"] }
  , { unidadId := "art-466", categoria := .regla_determinista, resumen := "Subsistencia del comité ante actos patronales de fraccionamiento de la empresa.", funcionesAsociadas := ["comiteSubsisteTrasFraccionamientoArt466"] }
  , { unidadId := "art-467", categoria := .definicion, resumen := "Definición legal de huelga como suspensión colectiva por trabajadores coligados.", funcionesAsociadas := ["configuraHuelgaArt467"] }
  , { unidadId := "art-468", categoria := .regla_determinista, resumen := "Pliego de peticiones, notificación en 24 horas y 3 días para contestación.", funcionesAsociadas := ["plazoNotificacionPliegoHorasArt468", "plazoContestacionPliegoDiasArt468", "tramiteInicialPliegoEnPlazoArt468"] }
  , { unidadId := "art-469", categoria := .regla_determinista, resumen := "Terminación del conflicto mediante acta ante contestación favorable.", funcionesAsociadas := ["conflictoTerminaPorContestacionFavorableArt469"] }
  , { unidadId := "art-470", categoria := .regla_derrotable, resumen := "Mediación obligatoria con convocatoria ≥24h, término de 15 días y 2 inasistencias.", funcionesAsociadas := ["EstadoMediacionObligatoriaArt470", "anticipacionConvocatoriaMediacionHorasArt470", "terminoMediacionObligatoriaDiasArt470", "maxInasistenciasConsecutivasArt470", "convocatoriaMediacionValidaArt470", "estadoMediacionObligatoriaArt470", "representanteMediacionHabilitadoVocalArt470"] }
  , { unidadId := "art-471", categoria := .regla_derrotable, resumen := "Prohibición de huelga durante mediación salvo causales 1, 2 y 7 del Art. 497.", funcionesAsociadas := ["huelgaPermitidaDuranteMediacionArt471"] }
  , { unidadId := "art-472", categoria := .regla_determinista, resumen := "Designación de vocales en 48 horas y posesión dentro de 24 horas.", funcionesAsociadas := ["plazoDesignacionVocalesHorasArt472", "plazoPosesionVocalesHorasArt472", "designacionYPosesionEnPlazoArt472"] }
  , { unidadId := "art-473", categoria := .regla_determinista, resumen := "Designación subsidiaria de vocales por la autoridad ante falta de nombramiento o posesión.", funcionesAsociadas := ["procedeDesignacionAutoridadArt473"] }
  , { unidadId := "art-474", categoria := .regla_determinista, resumen := "Tribunal de Conciliación y Arbitraje de 5 vocales (2 por parte más presidente) y 2 suplentes.", funcionesAsociadas := ["totalVocalesTribunalArt474", "vocalesPorParteArt474", "suplentesPorParteArt474", "tribunalConciliacionValidoArt474"] }
  , { unidadId := "art-475", categoria := .regla_determinista, resumen := "Audiencia de conciliación dentro de los 2 días siguientes a la posesión de vocales.", funcionesAsociadas := ["plazoAudienciaConciliacionDiasArt475", "audienciaConciliacionEnPlazoArt475"] }
  , { unidadId := "art-476", categoria := .regla_determinista, resumen := "Comparecencia mediante representantes acreditados o mandatarios con poder escrito.", funcionesAsociadas := ["comparecenciaConciliacionValidaArt476"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_ct_b5_incapacidad_temporal_tope_12_meses_art373 :
    ∀ (rem : CentavosUSD) (m : Meses),
      m.valor > 12 →
      indemnizacionIncapacidadTemporalCentavosArt373 rem m = ⟨0⟩ := by
  intro rem m hm
  unfold indemnizacionIncapacidadTemporalCentavosArt373 plazoMaxIncapacidadTemporalMesesArt373
  have hf : ¬ (m.valor ≤ 12) := by omega
  simp [hf]

theorem thm_ct_b5_rebaja_concurrente_acotada_50_porciento_art385 :
    ∀ (c : Bool) (bps : PuntosBase),
      bps.valor > 5000 →
      rebajaEconomicaPermitidaArt385 c true bps = false := by
  intro c bps hbps
  unfold rebajaEconomicaPermitidaArt385 maxRebajaConcurrenteBpsArt385
  cases c <;> simp [decide_eq_false_iff_not] <;> omega

theorem thm_ct_b5_descuento_anticipos_tope_10_porciento_art400 :
    ∀ (indem deuda : CentavosUSD),
      (descuentoAnticiposPermitidoArt400 indem deuda).valor ≤
      aplicarPuntosBase indem.valor maxDescuentoAnticiposBpsArt400 := by
  intro indem deuda
  unfold descuentoAnticiposPermitidoArt400
  exact Nat.min_le_right _ _

theorem thm_ct_b5_examen_pesca_siempre_gratuito_art422 :
    ∀ (c : CentavosUSD),
      c.valor > 0 → examenPescaSinCostoValidoArt422 c = false := by
  intro c hc
  unfold examenPescaSinCostoValidoArt422
  simp only [decide_eq_false_iff_not, beq_iff_eq]
  omega

theorem thm_ct_b5_afiliacion_presunta_siempre_invalida_art448 :
    ∀ (esc : Bool), afiliacionSindicalValidaArt448 esc true = false := by
  intro esc
  unfold afiliacionSindicalValidaArt448
  simp

theorem thm_ct_b5_representante_mediacion_inhabilitado_vocal_art470 :
    representanteMediacionHabilitadoVocalArt470 true = false := by
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    aplicaModificacionPorcentajeCuadroArt372 true false false = true ∧
    aplicaModificacionPorcentajeCuadroArt372 false false false = false ∧
    indemnizacionIncapacidadTemporalCentavosArt373 ⟨10000⟩ ⟨11⟩ = ⟨7500⟩ ∧
    indemnizacionIncapacidadTemporalCentavosArt373 ⟨10000⟩ ⟨12⟩ = ⟨7500⟩ ∧
    indemnizacionIncapacidadTemporalCentavosArt373 ⟨10000⟩ ⟨13⟩ = ⟨0⟩ ∧
    procedeExamenRevisionIncapacidadArt373 ⟨5⟩ ⟨0⟩ false = false ∧
    procedeExamenRevisionIncapacidadArt373 ⟨6⟩ ⟨0⟩ false = true ∧
    procedeExamenRevisionIncapacidadArt373 ⟨7⟩ ⟨0⟩ false = true ∧
    procedeExamenRevisionIncapacidadArt373 ⟨8⟩ ⟨2⟩ true = false ∧
    procedeExamenRevisionIncapacidadArt373 ⟨9⟩ ⟨3⟩ true = true ∧
    procedeExamenRevisionIncapacidadArt373 ⟨10⟩ ⟨4⟩ true = true ∧
    rebajaTrabajoOcasionalValidaArt374 ⟨5⟩ ⟨4999⟩ = true ∧
    rebajaTrabajoOcasionalValidaArt374 ⟨5⟩ ⟨5000⟩ = true ∧
    rebajaTrabajoOcasionalValidaArt374 ⟨5⟩ ⟨5001⟩ = false ∧
    rebajaTrabajoOcasionalValidaArt374 ⟨6⟩ ⟨5000⟩ = false ∧
    rebajaTrabajoOcasionalValidaArt374 ⟨7⟩ ⟨5000⟩ = false ∧
    revisionDisminucionParcialProcedeArt375 true true ⟨11⟩ = true ∧
    revisionDisminucionParcialProcedeArt375 true true ⟨12⟩ = true ∧
    revisionDisminucionParcialProcedeArt375 true true ⟨13⟩ = false ∧
    responsabilidadEnfermedadProfesionalArt376 true false false = some .cargoEmpleadorUnico ∧
    herederoConDerechoIndemnizacionArt377 true false = true ∧
    herederoConDerechoIndemnizacionArt377 true true = false := by
  decide

example :
    excluidoIndemnizacionMuerteArt378 .varon ⟨17⟩ false false false ⟨0⟩ false ⟨0⟩ false = false ∧
    excluidoIndemnizacionMuerteArt378 .varon ⟨18⟩ false false false ⟨0⟩ false ⟨0⟩ false = false ∧
    excluidoIndemnizacionMuerteArt378 .varon ⟨19⟩ false false false ⟨0⟩ false ⟨0⟩ false = true ∧
    excluidoIndemnizacionMuerteArt378 .varon ⟨59⟩ false true false ⟨0⟩ false ⟨0⟩ false = true ∧
    excluidoIndemnizacionMuerteArt378 .varon ⟨60⟩ false true false ⟨0⟩ false ⟨0⟩ false = true ∧
    excluidoIndemnizacionMuerteArt378 .varon ⟨61⟩ false true false ⟨0⟩ false ⟨0⟩ false = false ∧
    excluidoIndemnizacionMuerteArt378 .viuda ⟨30⟩ false false false ⟨2⟩ false ⟨0⟩ false = false ∧
    excluidoIndemnizacionMuerteArt378 .viuda ⟨30⟩ false false false ⟨3⟩ false ⟨0⟩ false = true ∧
    excluidoIndemnizacionMuerteArt378 .viuda ⟨30⟩ false false false ⟨4⟩ false ⟨0⟩ false = true ∧
    excluidoIndemnizacionMuerteArt378 .hermana ⟨25⟩ false false false ⟨0⟩ false ⟨11⟩ false = true ∧
    excluidoIndemnizacionMuerteArt378 .hermana ⟨25⟩ false false false ⟨0⟩ false ⟨12⟩ false = false ∧
    excluidoIndemnizacionMuerteArt378 .hermana ⟨25⟩ false false false ⟨0⟩ false ⟨13⟩ false = false ∧
    excluidoIndemnizacionMuerteArt378 .descendienteMujer ⟨20⟩ false false true ⟨0⟩ false ⟨0⟩ false = true ∧
    excluidoIndemnizacionMuerteArt378 .madre ⟨40⟩ false false false ⟨0⟩ true ⟨0⟩ false = true ∧
    excluidoIndemnizacionMuerteArt378 .nieto ⟨10⟩ false false false ⟨0⟩ false ⟨0⟩ true = true ∧
    habilitadoCapacidadEspecialMenor15Art381 true ⟨14⟩ = true ∧
    habilitadoCapacidadEspecialMenor15Art381 true ⟨15⟩ = false ∧
    habilitadoCapacidadEspecialMenor15Art381 true ⟨16⟩ = false ∧
    representacionMenorEnRiesgosValidaArt381 true false true = true := by
  decide

example :
    montoPensionVitaliciaCentavosArt382 ⟨10000⟩ true true = ⟨4000⟩ ∧
    pensionVitaliciaVigenteArt382 false true false ⟨17⟩ = true ∧
    pensionVitaliciaVigenteArt382 false true false ⟨18⟩ = false ∧
    pensionVitaliciaVigenteArt382 false true false ⟨19⟩ = false ∧
    indemnizacionIntegraSinDeduccionesArt383 ⟨50000⟩ ⟨12000⟩ = ⟨50000⟩ ∧
    deudosPuedenReclamarTrasIncapacidadAbsolutaArt384 true true = false ∧
    deudosPuedenReclamarTrasIncapacidadAbsolutaArt384 false true = true ∧
    rebajaEconomicaPermitidaArt385 true false ⟨2999⟩ = true ∧
    rebajaEconomicaPermitidaArt385 true false ⟨3000⟩ = true ∧
    rebajaEconomicaPermitidaArt385 true false ⟨3001⟩ = false ∧
    rebajaEconomicaPermitidaArt385 true true ⟨4999⟩ = true ∧
    rebajaEconomicaPermitidaArt385 true true ⟨5000⟩ = true ∧
    rebajaEconomicaPermitidaArt385 true true ⟨5001⟩ = false ∧
    denunciaAccidenteAdmisibleArt386 true true = true ∧
    denunciaContieneDatosObligatoriosArt387 ⟨true, true, true, true, true, true⟩ = true ∧
    diligenciaInspectorDenunciaCumplidaArt388 true true true true = true ∧
    denunciaAccidenteEnPlazoArt389 ⟨29⟩ = true ∧
    denunciaAccidenteEnPlazoArt389 ⟨30⟩ = true ∧
    denunciaAccidenteEnPlazoArt389 ⟨31⟩ = false ∧
    remuneracionAnualRiesgosCentavosArt390 ⟨1100⟩ ⟨11⟩ = ⟨1200⟩ ∧
    remuneracionAnualRiesgosCentavosArt390 ⟨1200⟩ ⟨12⟩ = ⟨1200⟩ ∧
    remuneracionAnualRiesgosCentavosArt390 ⟨1300⟩ ⟨13⟩ = ⟨1300⟩ ∧
    remuneracionDestajoAnualArt391 ⟨600⟩ ⟨6⟩ = ⟨1200⟩ := by
  decide

example :
    remuneracionPluriempleoCentavosArt392 ⟨500⟩ ⟨700⟩ = ⟨1200⟩ ∧
    fijacionRemuneracionEspecieValidaArt393 false ⟨460⟩ ⟨460⟩ = true ∧
    fijacionRemuneracionEspecieValidaArt393 false ⟨459⟩ ⟨460⟩ = false ∧
    remuneracionNoPactadaCentavosArt394 true ⟨400⟩ ⟨300⟩ ⟨460⟩ = ⟨460⟩ ∧
    baseIndemnizacionNoAfiliadoArt395 ⟨8000⟩ = ⟨8000⟩ ∧
    estipulacionIndemnizacionValidaArt396 ⟨5000⟩ ⟨4000⟩ = true ∧
    multaFaltaPrimerosAuxiliosValidaArt397 true false ⟨7⟩ = false ∧
    multaFaltaPrimerosAuxiliosValidaArt397 true false ⟨8⟩ = true ∧
    multaFaltaPrimerosAuxiliosValidaArt397 true false ⟨9⟩ = true ∧
    multaFaltaPrimerosAuxiliosValidaArt397 true false ⟨39⟩ = true ∧
    multaFaltaPrimerosAuxiliosValidaArt397 true false ⟨40⟩ = true ∧
    multaFaltaPrimerosAuxiliosValidaArt397 true false ⟨41⟩ = false ∧
    indemnizacionConRecargoPrevencionArt398 ⟨10000⟩ true = ⟨15000⟩ ∧
    actoDisposicionIndemnizacionValidoArt399 false false false false false = true ∧
    descuentoAnticiposPermitidoArt400 ⟨10000⟩ ⟨5000⟩ = ⟨1000⟩ ∧
    tienePreferenciaSobreHipotecaArt401 true = true ∧
    plazoInspectorPagoRiesgosValidoArt402 ⟨29⟩ = false ∧
    plazoInspectorPagoRiesgosValidoArt402 ⟨30⟩ = true ∧
    plazoInspectorPagoRiesgosValidoArt402 ⟨31⟩ = true ∧
    plazoInspectorPagoRiesgosValidoArt402 ⟨59⟩ = true ∧
    plazoInspectorPagoRiesgosValidoArt402 ⟨60⟩ = true ∧
    plazoInspectorPagoRiesgosValidoArt402 ⟨61⟩ = false ∧
    liquidacionJudicialMoraRiesgosArt402 ⟨10000⟩ ⟨500⟩ false = ⟨16000⟩ := by
  decide

example :
    accionRiesgosEnPlazoArt403 false false ⟨2⟩ ⟨0⟩ = true ∧
    accionRiesgosEnPlazoArt403 false false ⟨3⟩ ⟨0⟩ = true ∧
    accionRiesgosEnPlazoArt403 false false ⟨4⟩ ⟨0⟩ = false ∧
    accionRiesgosEnPlazoArt403 true true ⟨4⟩ ⟨2⟩ = true ∧
    accionRiesgosEnPlazoArt403 true true ⟨4⟩ ⟨3⟩ = true ∧
    accionRiesgosEnPlazoArt403 true true ⟨4⟩ ⟨4⟩ = false ∧
    accionRiesgosEnPlazoArt403 true true ⟨5⟩ ⟨1⟩ = false ∧
    comisionCalificadoraIntegradaArt404 2 true true true = false ∧
    comisionCalificadoraIntegradaArt404 3 true true true = true ∧
    comisionCalificadoraIntegradaArt404 4 true true true = false ∧
    requiereInformeComisionCalificadoraArt405 true false = false ∧
    comisionEspecialValidaArt406 false 0 = false ∧
    comisionEspecialValidaArt406 false 1 = true ∧
    comisionEspecialValidaArt406 false 2 = true ∧
    informePericialClinicoValidoArt407 true true = true ∧
    comisionCentralValidaArt408 .quito 2 true true true = false ∧
    comisionCentralValidaArt408 .quito 3 true true true = true ∧
    comisionCentralValidaArt408 .quito 4 true true true = false ∧
    procedeRevisionComisionCentralArt409 ⟨199⟩ = false ∧
    procedeRevisionComisionCentralArt409 ⟨200⟩ = false ∧
    procedeRevisionComisionCentralArt409 ⟨201⟩ = true ∧
    cumpleDeberesSeguridadLaboralArt410 true true = true ∧
    planosFabricaAprobadosArt411 true true = true := by
  decide

example :
    cumplePreceptosTallerArt412 ⟨true, true, true, true, true, true, true⟩ = true ∧
    justaCausaResistenciaFichaSaludArt412 true true ⟨29⟩ = false ∧
    justaCausaResistenciaFichaSaludArt412 true true ⟨30⟩ = true ∧
    justaCausaResistenciaFichaSaludArt412 true true ⟨31⟩ = true ∧
    permitidoFumarEnLocalArt413 true = false ∧
    cumpleProteccionOcularArt414 true true true = true ∧
    andamioSeguroArt415 2 0 0 = true ∧
    andamioSeguroArt415 3 0 0 = true ∧
    andamioSeguroArt415 4 89 90 = false ∧
    andamioSeguroArt415 4 90 89 = false ∧
    andamioSeguroArt415 4 90 90 = true ∧
    andamioSeguroArt415 4 91 91 = true ∧
    limpiezaMaquinaPermitidaArt416 false true = true ∧
    transporteManualPermitidoArt417 174 200 = true ∧
    transporteManualPermitidoArt417 175 200 = true ∧
    transporteManualPermitidoArt417 176 200 = false ∧
    cumpleFormacionCargaManualArt418 true true = true ∧
    habilitadoEmbarquePescaArt419 true = true ∧
    certificadoMedicoPescaValidoArt420 true true true = true ∧
    certificadoPescaVigenteArt421 ⟨20⟩ ⟨11⟩ false = true ∧
    certificadoPescaVigenteArt421 ⟨20⟩ ⟨12⟩ false = true ∧
    certificadoPescaVigenteArt421 ⟨20⟩ ⟨13⟩ false = false ∧
    certificadoPescaVigenteArt421 ⟨21⟩ ⟨23⟩ false = true ∧
    certificadoPescaVigenteArt421 ⟨21⟩ ⟨24⟩ false = true ∧
    certificadoPescaVigenteArt421 ⟨21⟩ ⟨25⟩ false = false ∧
    certificadoPescaVigenteArt421 ⟨22⟩ ⟨24⟩ false = true ∧
    examenPescaSinCostoValidoArt422 ⟨0⟩ = true := by
  decide

example :
    trabajoCanalOPozoPermitidoArt423 true = true ∧
    vestimentaLaboralAdecuadaArt424 true true = true ∧
    funcionamientoMaquinaAutorizadoArt425 true true true true = true ∧
    arranqueMaquinaSeguroArt426 true = true ∧
    trabajoElectricoSeguroArt427 true true = true ∧
    cumplePreventivasIndustriaArt428 true true = true ∧
    cumpleStockSueroAntiofidicoArt429 true 5 true true = false ∧
    cumpleStockSueroAntiofidicoArt429 true 6 true true = true ∧
    cumpleStockSueroAntiofidicoArt429 true 7 true true = true ∧
    cumpleAsistenciaMedicaCentroArt430 24 true false false true = true ∧
    cumpleAsistenciaMedicaCentroArt430 25 true false false true = false ∧
    cumpleAsistenciaMedicaCentroArt430 25 true true false true = true ∧
    cumpleAsistenciaMedicaCentroArt430 26 true true false true = true ∧
    cumpleAsistenciaMedicaCentroArt430 99 true true false true = true ∧
    cumpleAsistenciaMedicaCentroArt430 100 true true false true = true ∧
    cumpleAsistenciaMedicaCentroArt430 101 true true false true = false ∧
    cumpleAsistenciaMedicaCentroArt430 101 true true true true = true ∧
    cumpleMarcadoPesoBrutoArt431 999 false = true ∧
    cumpleMarcadoPesoBrutoArt431 1000 false = true ∧
    cumpleMarcadoPesoBrutoArt431 1001 false = false ∧
    cumpleNormativaRiesgosIESSArt432 true true = true := by
  decide

example :
    cumpleReglamentoHigieneArt434 9 false ⟨0⟩ = true ∧
    cumpleReglamentoHigieneArt434 10 false ⟨0⟩ = true ∧
    cumpleReglamentoHigieneArt434 11 false ⟨0⟩ = false ∧
    cumpleReglamentoHigieneArt434 15 true ⟨1⟩ = true ∧
    cumpleReglamentoHigieneArt434 15 true ⟨2⟩ = true ∧
    cumpleReglamentoHigieneArt434 15 true ⟨3⟩ = false ∧
    procedeMultaSeguridadHigieneArt435 true true true = true ∧
    cierrePorInseguridadValidoArt436 true true = true ∧
    porcentajeCapacidadFavorableArt437 ⟨2500⟩ ⟨3000⟩ = ⟨3000⟩ ∧
    deformacionEsteticaIndemnizableArt439 false = false ∧
    puedeAfiliarseSindicatoArt440 ⟨13⟩ true = false ∧
    puedeAfiliarseSindicatoArt440 ⟨14⟩ true = false ∧
    puedeAfiliarseSindicatoArt440 ⟨15⟩ true = true ∧
    disolucionSindicatoValidaArt440 true = true ∧
    asociacionBajoProteccionEstatalArt441 .capacitacionProfesional = true ∧
    actoSindicalPrevioRetroactivoArt442 true true true = true ∧
    constitucionAsociacionValidaArt443 true 29 true = false ∧
    constitucionAsociacionValidaArt443 true 30 true = true ∧
    constitucionAsociacionValidaArt443 true 31 true = true ∧
    constitucionAsociacionValidaArt443 false 2 true = false ∧
    constitucionAsociacionValidaArt443 false 3 true = true ∧
    constitucionAsociacionValidaArt443 false 4 true = true := by
  decide

example :
    personeriaReconocidaDeHechoArt444 ⟨29⟩ false = false ∧
    personeriaReconocidaDeHechoArt444 ⟨30⟩ false = false ∧
    personeriaReconocidaDeHechoArt444 ⟨31⟩ false = true ∧
    negativaRegistroSindicatoValidaArt445 true ⟨29⟩ true = true ∧
    negativaRegistroSindicatoValidaArt445 true ⟨30⟩ true = true ∧
    negativaRegistroSindicatoValidaArt445 true ⟨31⟩ true = false ∧
    reformaEstatutosValidaArt446 true 2 true = false ∧
    reformaEstatutosValidaArt446 true 3 true = true ∧
    reformaEstatutosValidaArt446 true 4 true = true ∧
    estatutoSindicalValidoArt447 ⟨99⟩ true true = false ∧
    estatutoSindicalValidoArt447 ⟨100⟩ true true = true ∧
    estatutoSindicalValidoArt447 ⟨101⟩ true true = true ∧
    afiliacionSindicalValidaArt448 true false = true ∧
    directivoSindicalHabilitadoArt449 true = true ∧
    comprendidoEnReglasSindicalesArt450 true = true ∧
    despidoProhibidoConstitucionArt452 true false false = true ∧
    asambleaComiteEmpresaValidaArt452 29 50 = false ∧
    asambleaComiteEmpresaValidaArt452 30 50 = true ∧
    asambleaComiteEmpresaValidaArt452 31 50 = true ∧
    asambleaComiteEmpresaValidaArt452 5000 10000 = false ∧
    asambleaComiteEmpresaValidaArt452 5001 10000 = true ∧
    fueroConstitucionEnPlazoArt453 ⟨29⟩ true ⟨0⟩ = true ∧
    fueroConstitucionEnPlazoArt453 ⟨30⟩ true ⟨0⟩ = true ∧
    fueroConstitucionEnPlazoArt453 ⟨31⟩ true ⟨0⟩ = false ∧
    fueroConstitucionEnPlazoArt453 ⟨40⟩ false ⟨4⟩ = true ∧
    fueroConstitucionEnPlazoArt453 ⟨40⟩ false ⟨5⟩ = true ∧
    fueroConstitucionEnPlazoArt453 ⟨40⟩ false ⟨6⟩ = false := by
  decide

example :
    notificacionEmpleadorOportunaArt454 ⟨23⟩ = true ∧
    notificacionEmpleadorOportunaArt454 ⟨24⟩ = true ∧
    notificacionEmpleadorOportunaArt454 ⟨25⟩ = false ∧
    indemnizacionDespidoSindicalCentavosArt455 ⟨100⟩ = ⟨1200⟩ ∧
    procedeInscripcionDRTArt456 true = true ∧
    trabajadorEntidadPublicaAsociableArt457 true = true ∧
    asociacionEmpleadoresValidaArt458 true = true ∧
    directivoComiteEmpresaElegibleArt459 true true ⟨17⟩ = false ∧
    directivoComiteEmpresaElegibleArt459 true true ⟨18⟩ = true ∧
    directivoComiteEmpresaElegibleArt459 true true ⟨19⟩ = true ∧
    empresaHabilitadaComiteArt459 29 30 = false ∧
    empresaHabilitadaComiteArt459 30 30 = true ∧
    empresaHabilitadaComiteArt459 31 30 = true ∧
    trabajadorAdmisibleComiteArt460 true true = true ∧
    esFuncionLegalComiteArt461 .celebrarContratosColectivos = true ∧
    directivaCumpleObligacionArt462 .rendirCuentasAnualesFondos ⟨11⟩ = true ∧
    directivaCumpleObligacionArt462 .rendirCuentasAnualesFondos ⟨12⟩ = true ∧
    directivaCumpleObligacionArt462 .rendirCuentasAnualesFondos ⟨13⟩ = false ∧
    remocionDirectivaValidaArt463 true = true ∧
    comiteSubsisteBajo30Art464 true 15 = true ∧
    procedeDisolucionComitePorReduccionArt465 2499 10000 = true ∧
    procedeDisolucionComitePorReduccionArt465 2500 10000 = false ∧
    procedeDisolucionComitePorReduccionArt465 2501 10000 = false ∧
    comiteSubsisteTrasFraccionamientoArt466 true = true := by
  decide

example :
    configuraHuelgaArt467 true true = true ∧
    tramiteInicialPliegoEnPlazoArt468 ⟨23⟩ ⟨3⟩ = true ∧
    tramiteInicialPliegoEnPlazoArt468 ⟨24⟩ ⟨3⟩ = true ∧
    tramiteInicialPliegoEnPlazoArt468 ⟨25⟩ ⟨3⟩ = false ∧
    tramiteInicialPliegoEnPlazoArt468 ⟨24⟩ ⟨2⟩ = true ∧
    tramiteInicialPliegoEnPlazoArt468 ⟨24⟩ ⟨4⟩ = false ∧
    conflictoTerminaPorContestacionFavorableArt469 true true = true ∧
    convocatoriaMediacionValidaArt470 ⟨23⟩ = false ∧
    convocatoriaMediacionValidaArt470 ⟨24⟩ = true ∧
    convocatoriaMediacionValidaArt470 ⟨25⟩ = true ∧
    estadoMediacionObligatoriaArt470 false false 1 0 ⟨14⟩ false = .enMediacion ∧
    estadoMediacionObligatoriaArt470 false false 2 0 ⟨5⟩ false = .remitidaPorInasistenciaEmpleador ∧
    estadoMediacionObligatoriaArt470 false false 3 0 ⟨5⟩ false = .remitidaPorInasistenciaEmpleador ∧
    estadoMediacionObligatoriaArt470 false false 0 0 ⟨15⟩ false = .remitidaPorVencimientoPlazo ∧
    estadoMediacionObligatoriaArt470 false false 0 0 ⟨16⟩ false = .remitidaPorVencimientoPlazo ∧
    huelgaPermitidaDuranteMediacionArt471 true false = false ∧
    designacionYPosesionEnPlazoArt472 ⟨47⟩ ⟨24⟩ = true ∧
    designacionYPosesionEnPlazoArt472 ⟨48⟩ ⟨24⟩ = true ∧
    designacionYPosesionEnPlazoArt472 ⟨49⟩ ⟨24⟩ = false ∧
    designacionYPosesionEnPlazoArt472 ⟨48⟩ ⟨23⟩ = true ∧
    designacionYPosesionEnPlazoArt472 ⟨48⟩ ⟨25⟩ = false ∧
    procedeDesignacionAutoridadArt473 false true = true ∧
    tribunalConciliacionValidoArt474 2 2 2 2 true false true = true ∧
    tribunalConciliacionValidoArt474 1 2 2 2 true false true = false ∧
    tribunalConciliacionValidoArt474 3 2 2 2 true false true = false ∧
    tribunalConciliacionValidoArt474 2 2 1 2 true false true = false ∧
    tribunalConciliacionValidoArt474 2 2 3 2 true false true = false ∧
    audienciaConciliacionEnPlazoArt475 ⟨1⟩ = true ∧
    audienciaConciliacionEnPlazoArt475 ⟨2⟩ = true ∧
    audienciaConciliacionEnPlazoArt475 ⟨3⟩ = false ∧
    comparecenciaConciliacionValidaArt476 true true false false = true := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoTrabajo.Bloque05
