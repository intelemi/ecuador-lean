import LeyesEc.Fase7B.Comun
import LeyesEc.Fase7D.NivelA.LeyInquilinato.Bloque01

/-!
# LeyesEc.Fase7D.NivelA.LeyInquilinato

Formalización artesanal profunda del núcleo de la Ley de Inquilinato: tope legal de pensión mensual de arrendamiento (1/12 del 10 % del avalúo catastral, Art. 17), duración mínima de 2 años con excepciones taxativas (Art. 28), causal de terminación por mora de 2 pensiones locativas (Art. 30 lit. a), desahucio con 90 días de anticipación, renovación por 1 año y subarrendatarios 15 días / 3 meses (Art. 33), y exención de consignación para apelar si la pensión ≤ 20 % SBU (Art. 42).

- Norma: **Ley de Inquilinato** (`ley-de-inquilinato`, `66/66` unidades)
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `artesanal-neon` (núcleo estructural artesanal profundo en Lean 4.36.0 puro,
  0 pruebas pendientes, 0 postulados externos, 0 evaluación nativa, 0 constantes muertas, fronteras `x-1/x/x+1`).
-/

set_option maxRecDepth 200000
set_option maxHeartbeats 400000

namespace LeyesEc.Fase7D.NivelA.LeyInquilinato

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-de-inquilinato"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .artesanalNeon

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 66
  , fechaVigenciaDesde := 20001101
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60", "art-61", "art-62", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta" ]

/-- Art. 17 Ley de Inquilinato: pensión mensual máxima = (10 % del avalúo catastral municipal) / 12,
    equivalente en aritmética entera sin truncamiento a `pensionMensual * 120 ≤ avaluoCatastral`. -/
def divisorTopeArrendamientoArt17 : Nat := 120

def pensionMensualEnTopeLegalArt17 (pensionMensualCentavos avaluoCatastralCentavos : CentavosUSD) : Bool :=
  decide (pensionMensualCentavos.valor * divisorTopeArrendamientoArt17 ≤ avaluoCatastralCentavos.valor)

/-- Art. 28 Ley de Inquilinato: duración mínima legal de 2 años salvo excepciones (hoteles, estadía transitoria, espectáculos). -/
def plazoMinimoArrendamientoAniosArt28 : Nat := 2

def plazoContratoArrendamientoValidoArt28 (plazoAnios : Anios) (esExcepcionArt28 : Bool) : Bool :=
  esExcepcionArt28 || decide (plazoAnios.valor ≥ plazoMinimoArrendamientoAniosArt28)

/-- Art. 30 lit. a): causal de terminación por falta de pago de al menos 2 pensiones mensuales a la citación. -/
def pensionesImpagaCausalTerminacionArt30 : Nat := 2

def cumpleCausalMoraTerminacionArt30 (pensionesImpagas : Meses) : Bool :=
  decide (pensionesImpagas.valor ≥ pensionesImpagaCausalTerminacionArt30)

/-- Art. 33 Ley de Inquilinato: aviso de desahucio con al menos 90 días de anticipación (sino renovación 1 año);
    desahucio a subarrendatarios en 15 días término o indemnización de 3 meses. -/
def diasAnticipacionDesahucioArt33 : Nat := 90
def terminoDesahucioSubarrendatarioDiasArt33 : Nat := 15
def mesesIndemnizacionSubarrendatarioArt33 : Nat := 3

def desahucioArrendadorOportunoArt33 (diasAntesExpiracion : Dias) : Bool :=
  decide (diasAntesExpiracion.valor ≥ diasAnticipacionDesahucioArt33)

def indemnizacionSubarrendatarioArt33 (diasNotificacionSubarrendatario : Dias)
    (pensionMensualCentavos : CentavosUSD) : CentavosUSD :=
  if diasNotificacionSubarrendatario.valor ≤ terminoDesahucioSubarrendatarioDiasArt33 then ⟨0⟩
  else ⟨pensionMensualCentavos.valor * mesesIndemnizacionSubarrendatarioArt33⟩

/-- Art. 42 Ley de Inquilinato (modulado): apelación exige consignar pensiones adeudadas,
    excepto cuando la pensión mensual no exceda el 20 % (2000 bps) del SBU. -/
def umbralExencionConsignacionSBUBpsArt42 : Nat := 2000

def apelacionMoraAdmisibleArt42 (pensionMensualCentavos sbuCentavos : CentavosUSD) (consignoAdeudado : Bool) : Bool :=
  if pensionMensualCentavos.valor * 10000 ≤ sbuCentavos.valor * umbralExencionConsignacionSBUBpsArt42 then true
  else consignoAdeudado

def clasificacion : List EntradaClasificacion :=
  [
  { unidadId := "art-1", categoria := .no_operativa, resumen := "Ámbito de aplicación sobre arrendamiento y subarrendamiento urbano.", funcionesAsociadas := [] },
  { unidadId := "art-2", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Supletoriedad de los Códigos Civil y de Procedimiento Civil en lo no previsto.", funcionesAsociadas := ["Bloque01.aplicaSupletoriaInquilinatoArt2"] },
  { unidadId := "art-3", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Condiciones mínimas de habitabilidad, servicios, aireación, seguridad y sanidad.", funcionesAsociadas := ["Bloque01.CondicionesLocalArt3", "Bloque01.localCumpleCondicionesArt3"] },
  { unidadId := "art-4", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Obligación del arrendador de efectuar reparaciones necesarias en plazo judicial.", funcionesAsociadas := ["Bloque01.arrendadorCumpleReparacionesArt4"] },
  { unidadId := "art-5", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Reparación por arrendatario previa autorización judicial y descuento con 10 % de recargo.", funcionesAsociadas := ["Bloque01.recargoReparacionInquilinoBpsArt5", "Bloque01.descuentoReparacionConRecargoArt5"] },
  { unidadId := "art-6", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Multa de 1 a 3 pensiones e indemnización de 3 meses por incumplir reparaciones o privar servicios.", funcionesAsociadas := ["Bloque01.mesesMultaIncumplimientoArt6", "Bloque01.mesesMultaReincidenciaArt6", "Bloque01.mesesIndemnizacionDesocupacionArt6", "Bloque01.sancionEIndemnizacionArrendadorArt6"] },
  { unidadId := "art-7", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Reparación de daños por inquilino o cobro con recargo del 10 % y terminación.", funcionesAsociadas := ["Bloque01.recargoReparacionArrendadorBpsArt7", "Bloque01.cobroReparacionDanosInquilinoArt7"] },
  { unidadId := "art-8", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Competencia de oficinas de Registro de Arrendamientos y Jefaturas de Catastros.", funcionesAsociadas := ["Bloque01.OrganoRegistroArrendamientosArt8", "Bloque01.organoRegistroArrendamientosArt8"] },
  { unidadId := "art-9", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Inscripción de predios urbanos y contenido mínimo del registro.", funcionesAsociadas := ["Bloque01.DatosInscripcionPredioArt9", "Bloque01.inscripcionPredioCompletaArt9"] },
  { unidadId := "art-10", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Fijación de pensión máxima y entrega de certificado en plazo máximo de 4 meses.", funcionesAsociadas := ["Bloque01.plazoMaxCertificadoMesesArt10", "Bloque01.certificadoFijacionEnPlazoArt10"] },
  { unidadId := "art-11", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Límite de 5 sucres por predio para tasas de inscripción y certificado.", funcionesAsociadas := ["Bloque01.tasaMaxInscripcionSucresArt11", "Bloque01.tasaInscripcionValidaArt11"] },
  { unidadId := "art-12", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Prohibición de arrendar sin certificado; multa de 50 a 500 sucres salvo culpa municipal.", funcionesAsociadas := ["Bloque01.multaMinSinCertificadoSucresArt12", "Bloque01.multaMaxSinCertificadoSucresArt12", "Bloque01.arrendamientoConCertificadoOSancionArt12"] },
  { unidadId := "art-13", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Facultad de inspección en cualquier tiempo sobre predios inscritos.", funcionesAsociadas := ["Bloque01.inspeccionRegistroPermitidaArt13"] },
  { unidadId := "art-14", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Multa de 6 meses de pensiones por no inscribir predio (50 % inquilino, 50 % Estado).", funcionesAsociadas := ["Bloque01.mesesMultaNoInscripcionArt14", "Bloque01.cuotaInquilinoMultaBpsArt14", "Bloque01.cuotaEstadoMultaBpsArt14", "Bloque01.repartoMultaNoInscripcionArt14"] },
  { unidadId := "art-15", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Exoneración de inscripción para entidades de derecho público y privadas de finalidad pública.", funcionesAsociadas := ["Bloque01.exoneradoInscripcionPredioArt15"] },
  { unidadId := "art-16", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Sujeción de entidades exoneradas a los límites legales de canon.", funcionesAsociadas := ["Bloque01.institucionPublicaRespetaTopeArt16"] },
  { unidadId := "art-17", categoria := .regla_determinista, resumen := "Tope de pensión locativa mensual: 1/12 del 10 % del avalúo comercial catastral.", funcionesAsociadas := ["divisorTopeArrendamientoArt17", "pensionMensualEnTopeLegalArt17"] },
  { unidadId := "art-18", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Prohibición de incremento automático en vivienda ≤ 2 SMV durante vigencia mínima.", funcionesAsociadas := ["Bloque01.topeSMVProhibicionIncrementoArt18", "Bloque01.pactoIncrementoAutomaticoValidoArt18"] },
  { unidadId := "art-19", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Multa de un canon, devolución de exceso por sobrecobro y prescripción de 2 años.", funcionesAsociadas := ["Bloque01.aniosPrescripcionSobrecobroArt19", "Bloque01.sancionYDevolucionSobrecobroArt19"] },
  { unidadId := "art-20", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Pensiones provisionales sin avalúo comercial y autorización de edificios inconclusos.", funcionesAsociadas := ["Bloque01.autorizacionProvisionalLocalArt20"] },
  { unidadId := "art-21", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Aumento de pensión por obras de mejora o transcurso de 2 años desde última fijación.", funcionesAsociadas := ["Bloque01.aniosMinEntreFijacionesArt21", "Bloque01.aumentoPensionProcedeArt21"] },
  { unidadId := "art-22", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Irrenunciabilidad absoluta de los derechos de los inquilinos.", funcionesAsociadas := ["Bloque01.renunciaDerechoInquilinoValidaArt22"] },
  { unidadId := "art-23", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Rebaja de pensión por mal estado no imputable al arrendatario.", funcionesAsociadas := ["Bloque01.rebajaPensionMalEstadoProcedeArt23"] },
  { unidadId := "art-24", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Locales amoblados: inventario escrito o presunción de 25 % para uso de muebles.", funcionesAsociadas := ["Bloque01.porcentajeDefectoMobiliarioBpsArt24", "Bloque01.valorUsoMobiliarioArt24"] },
  { unidadId := "art-25", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Límite de renta por mobiliario en vivienda hasta la pensión máxima legal del inmueble.", funcionesAsociadas := ["Bloque01.rentaMobiliarioEnTopeArt25"] },
  { unidadId := "art-26", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Entrega, rebaja proporcional o terminación por falta de muebles inventariados.", funcionesAsociadas := ["Bloque01.RemedioMobiliarioArt26", "Bloque01.remedioFaltaMobiliarioArt26"] },
  { unidadId := "art-27", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Admisibilidad general de forma verbal o escrita del contrato de arrendamiento.", funcionesAsociadas := ["Bloque01.FormaContratoArt27", "Bloque01.formaContratoPermitidaArt27"] },
  { unidadId := "art-28", categoria := .regla_derrotable, resumen := "Duración mínima obligatoria de 2 años en arrendamientos urbanos salvo excepciones.", funcionesAsociadas := ["plazoMinimoArrendamientoAniosArt28", "plazoContratoArrendamientoValidoArt28"] },
  { unidadId := "art-29", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Forma escrita y registro notarial en 30 días para contratos con canon > 1 SBU.", funcionesAsociadas := ["Bloque01.umbralSBUContratoEscritoArt29", "Bloque01.plazoRegistroNotarialDiasArt29", "Bloque01.formalizacionYRegistroContratoArt29"] },
  { unidadId := "art-30", categoria := .regla_determinista, resumen := "Terminación anticipada por mora de 2 pensiones locativas mensuales.", funcionesAsociadas := ["pensionesImpagaCausalTerminacionArt30", "cumpleCausalMoraTerminacionArt30"] },
  { unidadId := "art-31", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Terminación por transferencia de dominio (3 meses desocupación) salvo falta de desahucio en 1 mes o escritura inscrita.", funcionesAsociadas := ["Bloque01.mesesDesocupacionTransferenciaArt31", "Bloque01.mesesPlazoDesahucioTransferenciaArt31", "Bloque01.contratoSubsisteTrasTransferenciaArt31", "Bloque01.plazoDesocupacionTransferenciaMesesArt31"] },
  { unidadId := "art-32", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Subsistencia por fallecimiento del inquilino y designación de mandatario en 30 días.", funcionesAsociadas := ["Bloque01.plazoMandatarioFallecimientoDiasArt32", "Bloque01.subsistenciaContratoPorFallecimientoArt32"] },
  { unidadId := "art-33", categoria := .regla_determinista, resumen := "Desahucio con 90 días de anticipación, renovación de 1 año y subarrendatarios 15 días / 3 meses.", funcionesAsociadas := ["diasAnticipacionDesahucioArt33", "terminoDesahucioSubarrendatarioDiasArt33", "mesesIndemnizacionSubarrendatarioArt33", "desahucioArrendadorOportunoArt33", "indemnizacionSubarrendatarioArt33"] },
  { unidadId := "art-34", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Sustitución por depositario en embargo hasta la verificación del remate.", funcionesAsociadas := ["Bloque01.efectoEmbargoSobreArrendamientoArt34"] },
  { unidadId := "art-35", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Terminación por arrendatario en contrato sin plazo o verbal con 1 mes de aviso previo.", funcionesAsociadas := ["Bloque01.mesesAvisoPrevioArrendatarioArt35", "Bloque01.terminacionPorArrendatarioValidaArt35"] },
  { unidadId := "art-36", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Prohibición de cesión o subarriendo sin autorización escrita y de sub-subarriendo.", funcionesAsociadas := ["Bloque01.cesionOSubarriendoPermitidoArt36"] },
  { unidadId := "art-37", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Primera opción de compra tras 15 años de ocupación continua cuando el dueño vende.", funcionesAsociadas := ["Bloque01.aniosMinOpcionCompraArt37", "Bloque01.tienePrimeraOpcionCompraArt37"] },
  { unidadId := "art-38", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Prohibición de subarriendo de vivienda salvo contratos ocasionales hasta 3 meses.", funcionesAsociadas := ["Bloque01.plazoMaxSubarriendoOcasionalMesesArt38", "Bloque01.subarriendoViviendaPermitidoArt38"] },
  { unidadId := "art-39", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Subarriendo no autorizado: 30 días de permanencia e indemnización de 3 meses.", funcionesAsociadas := ["Bloque01.diasPermanenciaSubarrendatarioNoAutArt39", "Bloque01.mesesIndemnizacionSubarrendadorArt39", "Bloque01.derechosSubarrendatarioNoAutorizadoArt39"] },
  { unidadId := "art-40", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Continuación directa de subarrendatarios legales ante desalojo imputable al arrendatario.", funcionesAsociadas := ["Bloque01.subarrendatarioLegalContinuaDirectoArt40"] },
  { unidadId := "art-41", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Extensión de derechos y obligaciones legales del arrendador a subarrendadores.", funcionesAsociadas := ["Bloque01.aplicaRegimenASubarrendadorArt41"] },
  { unidadId := "art-42", categoria := .regla_derrotable, resumen := "Requisito de consignación previa para apelar con exención para pensiones ≤ 20 % SBU.", funcionesAsociadas := ["umbralExencionConsignacionSBUBpsArt42", "apelacionMoraAdmisibleArt42"] },
  { unidadId := "art-43", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Designación y subrogación de jueces de inquilinato conforme al COFJ.", funcionesAsociadas := ["Bloque01.juezInquilinatoDesignadoCOFJArt43"] },
  { unidadId := "art-44", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Competencia de jueces de inquilinato en cantones donde sean creados.", funcionesAsociadas := ["Bloque01.competenciaJuezInquilinatoArt44"] },
  { unidadId := "art-45", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Determinación de competencia conforme a reglas generales del COFJ.", funcionesAsociadas := ["Bloque01.competenciaPorReglasCOFJArt45"] },
  { unidadId := "art-46", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Procedimiento sumario para habitabilidad, privación de servicios y vecindad en propiedad horizontal.", funcionesAsociadas := ["Bloque01.tramiteSumarioInquilinatoProcedeArt46"] },
  { unidadId := "art-47", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Requisitos documentales habilitantes de la demanda del arrendador.", funcionesAsociadas := ["Bloque01.demandaArrendadorAdmisibleArt47"] },
  { unidadId := "art-48", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Causales taxativas de oposición al desahucio por demolición o transferencia de dominio.", funcionesAsociadas := ["Bloque01.oposicionDesahucioAdmisibleArt48"] },
  { unidadId := "art-49", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Juicios con menores representados sin vista fiscal salvo razones especiales.", funcionesAsociadas := ["Bloque01.requiereVistaMenoresOFiscalArt49"] },
  { unidadId := "art-50", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Prescripción de acciones del arrendatario en 6 meses, o 2 años si pensión ≤ 2000 sucres.", funcionesAsociadas := ["Bloque01.mesesPrescripcionGeneralArt50", "Bloque01.umbralSucresPrescripcionLargaArt50", "Bloque01.aniosPrescripcionLargaArt50", "Bloque01.accionReintegroEnPlazoArt50"] },
  { unidadId := "art-51", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Ámbito procesal para inmuebles urbanos, vivienda rural, anticresis y vecindad en PH.", funcionesAsociadas := ["Bloque01.sujetoACompetenciaYProcedimientoArt51"] },
  { unidadId := "art-52", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Prohibición de desalojo sin previo pago de indemnizaciones o devoluciones debidas.", funcionesAsociadas := ["Bloque01.desalojoPermitidoSinDeudaArt52"] },
  { unidadId := "art-53", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Depósito judicial de pensiones por negativa de cobro y notificación en 48 horas.", funcionesAsociadas := ["Bloque01.plazoNotificacionDepositoHorasArt53", "Bloque01.depositoJudicialPensionValidoArt53"] },
  { unidadId := "art-54", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Depósito directo sin petición escrita ni gravamen para cánones ≤ 2000 sucres.", funcionesAsociadas := ["Bloque01.topeSucresDepositoSinPeticionArt54", "Bloque01.depositoSinPeticionEscritaProcedeArt54"] },
  { unidadId := "art-55", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Depósito judicial de pensiones retenidas y terminación por mora mayor a 2 meses.", funcionesAsociadas := ["Bloque01.mesesMoraRetencionTerminacionArt55", "Bloque01.moraDepositoRetencionTerminaContratoArt55"] },
  { unidadId := "art-56", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Responsabilidad por culpa propia y de familia, huéspedes, dependientes o encargados.", funcionesAsociadas := ["Bloque01.responsablePorCulpaPropiaYDependientesArt56"] },
  { unidadId := "art-57", categoria := .estandar_abierto { unidadId := "art-57", conceptoIndeterminado := "Límite discrecional de ocupantes extraños por razones de higiene o moralidad", motivoAbstencion := "Estándar administrativo casuístico dependiente de condiciones sanitarias y habitacionales concretas.", autoridadInterprete := "Autoridades Administrativas Municipales y Sanitarias" }, resumen := "[autoformalizado-hydrogen-auditado] Estándar abierto sobre limitación de ocupantes extraños por higiene o moralidad.", funcionesAsociadas := [] },
  { unidadId := "art-58", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Acción directa del arrendador contra subarrendatario por deterioros y derecho de repetición.", funcionesAsociadas := ["Bloque01.accionDirectaDeteriorosSubarrendatarioArt58"] },
  { unidadId := "art-59", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Cuantía de juicios equivalente a 6 meses de pensión o tiempo estipulado si es menor.", funcionesAsociadas := ["Bloque01.mesesCuantiaJuicioArt59", "Bloque01.cuantiaJuicioInquilinatoArt59"] },
  { unidadId := "art-60", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Subrogación de Secretario por Oficial Mayor en juzgados de Inquilinato.", funcionesAsociadas := ["Bloque01.oficialMayorPuedeActuarArt60"] },
  { unidadId := "art-61", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Exoneración predial urbana por 5 años para nuevas edificaciones (sin incluir suelo).", funcionesAsociadas := ["Bloque01.aniosExoneracionEdificiosArt61", "Bloque01.exoneradoImpuestoPredialEdificioArt61"] },
  { unidadId := "art-62", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Registro de mutuo anticrético en 90 días bajo multa del 50 % de pensiones anuales.", funcionesAsociadas := ["Bloque01.plazoRegistroAnticreticoDiasArt62", "Bloque01.porcentajeMultaAnticreticoBpsArt62", "Bloque01.multaIncumplimientoAnticreticoArt62"] },
  { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Declaración juramentada ante Juez a falta de contrato escrito como habilitante Art. 47.", funcionesAsociadas := ["Bloque01.declaracionJuramentadaHabilitanteDT1"] },
  { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Congelamiento de cánones ≤ 6 SMVG y prórroga de contratos por 2 años desde mayo de 2000.", funcionesAsociadas := ["Bloque01.aniosCongelamientoDT2", "Bloque01.topeSMVGCongelamientoDT2", "Bloque01.aplicaCongelamientoDT2"] },
  { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Tope de canon bajo DT2: 5 % vivienda y 10 % vivienda-taller o vivienda-negocio.", funcionesAsociadas := ["Bloque01.DestinoInmuebleDT3", "Bloque01.topeCanonViviendaBpsDT3", "Bloque01.topeCanonTallerNegocioBpsDT3", "Bloque01.canonRenovacionEnTopeDT3"] },
  { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Requisito del último contrato para inscripción y multa de 3 meses de canon.", funcionesAsociadas := ["Bloque01.mesesMultaInscripcionDT4", "Bloque01.multaInscripcionContratoDT4"] }
  ]

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_inquilinato_desahucio_menor_90_dias_renueva :
    ∀ (d : Nat), d < 90 → desahucioArrendadorOportunoArt33 ⟨d⟩ = false := by
  intro d h
  unfold desahucioArrendadorOportunoArt33 diasAnticipacionDesahucioArt33
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_inquilinato_exencion_consignacion_hasta_20_pct_sbu :
    ∀ (p sbu : CentavosUSD), p.valor * 10000 ≤ sbu.valor * 2000 →
      apelacionMoraAdmisibleArt42 p sbu false = true := by
  intro p sbu h
  unfold apelacionMoraAdmisibleArt42 umbralExencionConsignacionSBUBpsArt42
  simp [h]

example :
    pensionMensualEnTopeLegalArt17 ⟨100000⟩ ⟨12000000⟩ = true ∧
    pensionMensualEnTopeLegalArt17 ⟨100001⟩ ⟨12000000⟩ = false ∧
    plazoContratoArrendamientoValidoArt28 ⟨1⟩ false = false ∧
    plazoContratoArrendamientoValidoArt28 ⟨2⟩ false = true ∧
    plazoContratoArrendamientoValidoArt28 ⟨1⟩ true = true ∧
    cumpleCausalMoraTerminacionArt30 ⟨1⟩ = false ∧
    cumpleCausalMoraTerminacionArt30 ⟨2⟩ = true ∧
    cumpleCausalMoraTerminacionArt30 ⟨3⟩ = true ∧
    desahucioArrendadorOportunoArt33 ⟨89⟩ = false ∧
    desahucioArrendadorOportunoArt33 ⟨90⟩ = true ∧
    desahucioArrendadorOportunoArt33 ⟨91⟩ = true ∧
    indemnizacionSubarrendatarioArt33 ⟨15⟩ ⟨50000⟩ = ⟨0⟩ ∧
    indemnizacionSubarrendatarioArt33 ⟨16⟩ ⟨50000⟩ = ⟨150000⟩ ∧
    apelacionMoraAdmisibleArt42 ⟨9200⟩ ⟨46000⟩ false = true ∧
    apelacionMoraAdmisibleArt42 ⟨9201⟩ ⟨46000⟩ false = false ∧
    apelacionMoraAdmisibleArt42 ⟨9201⟩ ⟨46000⟩ true = true := by
  decide

theorem thm_cero_pendiente_granular :
    clasificacion.all (fun e => match e.categoria with | .pendiente_granular => false | _ => true) = true := by
  decide

theorem thm_bloques_granulares_tier_auditado :
    Bloque01.tierFormalizacion = .autoformalizadoHydrogenAuditado := by
  decide

end LeyesEc.Fase7D.NivelA.LeyInquilinato
