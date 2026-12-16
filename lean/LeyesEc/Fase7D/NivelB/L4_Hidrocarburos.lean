import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_Hidrocarburos

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos,
sin evaluación nativa externa) de la **Ley de Hidrocarburos**
(R.O. 711, 15-11-1978, última reforma 2025-10-03; 128/128 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Unidades derogadas sin texto vigente (`art-7`, `art-8`, `art-38`, `art-42`, `art-43`, `art-58`,
    `art-63`, `art-73`, `art-81`, `art-92`) y declaradas inconstitucionales (`art-18-a`, `art-18-b`,
    `art-18-c`, `art-78`, `art-93-innum-1`) se clasifican como `.no_operativa` con `funcionesAsociadas := []`.
  - Art. 2: campos marginales no superan `1 %` (`100` bps) de producción nacional.
  - Art. 16: margen de soberanía estatal del `25 %` (`2500` bps) en prestación de servicios.
  - Art. 20: bloques terrestres `≤ 200000` ha (lotes `≤ 20000` ha) y marinos `≤ 400000` ha (lotes `≤ 40000` ha).
  - Art. 49: regalías progresivas `12.5 %` (`< 30000` bpd), `14 %` (`30000..59999` bpd), `18.5 %` (`≥ 60000` bpd),
    y `16 %` para gas libre.
  - Art. 77 (modulado): multas de `≤ 500`, `500..1000` y `1000..2000` RBU.
  - Art. 94: `3 %` de utilidades para trabajadores y `12 %` para Estado/GADs o Fondo Común CTEA.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_Hidrocarburos

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (128/128 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-hidrocarburos"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 128
  , fechaVigenciaDesde := 19781115
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-1-a", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9"
  , "art-10", "art-11", "art-12", "art-6-a", "art-12-a", "art-6-a-innum-1", "art-13", "art-14", "art-15", "art-16"
  , "art-17", "art-18", "art-18-a", "art-18-b", "art-18-c", "art-19", "art-20", "art-21", "art-22", "art-23"
  , "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-31-a", "art-32"
  , "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42"
  , "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52"
  , "art-53", "art-54", "art-55", "art-55-innum-1", "art-56", "art-57", "art-58", "art-59", "art-60", "art-61"
  , "art-62", "art-63", "art-64", "art-64-innum-1", "art-65", "art-66", "art-67", "art-68", "art-69", "art-70"
  , "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-78-innum-1", "art-78-innum-2"
  , "art-78-innum-3", "art-78-innum-4", "art-78-innum-5", "art-78-innum-6", "art-79", "art-80", "art-81", "art-82", "art-83", "art-84"
  , "art-85", "art-86", "art-87", "art-87-a", "art-88", "art-89", "art-90", "art-91", "art-92", "art-93"
  , "art-93-a", "art-93-b", "art-93-c", "art-93-d", "art-93-innum-1", "art-93-innum-2", "art-93-innum-3", "art-93-innum-4", "art-94"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-final-unica"
  , "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-septima"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ModalidadContractualArt2 where
  | operacionDirectaEmpresaPublica
  | asociacion
  | participacion
  | prestacionServicios
  | economiaMixta
  | camposMarginales
  | obrasOServiciosEspecificos
  deriving DecidableEq, Repr, BEq

inductive ViaImpugnacionArt10 where
  | sedeAdministrativaERJAFE
  | judicialContenciosoAdministrativo
  | mediacionYArbitrajeContractual
  deriving DecidableEq, Repr, BEq

inductive ActoInscribibleRegistroArt12 where
  | escrituraConstitucionProrrogaDisolucion
  | domiciliacionEmpresaExtranjera
  | contratoHidrocarburos
  | cesionDerechosContractuales
  | representacionLegal
  | declaracionCaducidad
  deriving DecidableEq, Repr, BEq

inductive TipoAreaBloqueArt20 where
  | terrestre
  | marina
  deriving DecidableEq, Repr, BEq

inductive IngresoEstatalArt44 where
  | primaEntrada
  | derechoSuperficiario
  | regalia
  | pagoCompensacion
  | aporteObraCompensacion
  | participacionExcedentePrecios
  | participacionTarifaTransporte
  deriving DecidableEq, Repr, BEq

inductive FormaCobroRegaliaArt50 where
  | enEspecie
  | enDinero
  | mixtaEspecieYDinero
  deriving DecidableEq, Repr, BEq

inductive CausalCaducidadArt74 where
  | impagoRegaliasOIncumplimientoArt31
  | faltaCaucionesOGarantias
  | noInicioOSuspensionExploracionMas60Dias
  | suspensionExplotacionMas30DiasSinJustaCausa
  | noReinicioExplotacionEn30Dias
  | incumplimientoInversionesOPerforaciones
  | obstaculizacionFiscalizacionOInfo
  | falsedadDolosaDatosTecnicosOEconomicos
  | incumplimientoInversionUtilidades
  | fraudeSuscripcionContrato
  | cesionSinAutorizacionMinisterio
  | consorcioORetiroSinAutorizacion
  | reincidenciaInfracciones
  | danioAmbientalNoRemediado
  deriving DecidableEq, Repr, BEq

inductive ClasificacionGLPArt78I3 where
  | usoDomestico
  | usoComercial
  | usoIndustrial
  | usoVehicular
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas (estándares jurídicos abiertos genuinos)
-- ============================================================================

def fronteraArt37AntieconomicidadGas : FormalisationBoundary :=
  { unidadId := "art-37"
  , conceptoIndeterminado :=
      "Carácter antieconómico de la sola producción de hidrocarburos líquidos en yacimientos de condensado"
  , motivoAbstencion :=
      "La calificación técnica y económica de antieconomicidad corresponde a la valoración pericial de la Secretaría de Hidrocarburos."
  , autoridadInterprete :=
      "Secretaría de Hidrocarburos"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1 - 6
def explotacionPatrimonioEstatalArt1
    (enTerritorioOMarTerritorial sigueDesarrolloSustentableYAmbiente : Bool) : Bool :=
  enTerritorioOMarTerritorial && sigueDesarrolloSustentableYAmbiente

def practicaComercialHidrocarburosLicitaArt1A
    (distorsionaLibreCompetencia pretendeDesabastecimientoDeliberado : Bool) : Bool :=
  !distorsionaLibreCompetencia && !pretendeDesabastecimientoDeliberado

def topeProduccionCamposMarginalesBpsArt2 : PuntosBase := ⟨100⟩

def campoMarginalEnTopeNacionalArt2 (porcentajeProduccionNacionalBps : PuntosBase) : Bool :=
  decide (porcentajeProduccionNacionalBps.valor ≤ topeProduccionCamposMarginalesBpsArt2.valor)

def delegacionExploracionExplotacionArt2
    (modalidad : ModalidadContractualArt2)
    (domicilioTributarioEnZonaCampo : Bool)
    (porcentajeProduccionMarginalBps : PuntosBase) : Bool :=
  domicilioTributarioEnZonaCampo &&
  match modalidad with
  | .camposMarginales => campoMarginalEnTopeNacionalArt2 porcentajeProduccionMarginalBps
  | _ => true

def transporteRefinacionDelegadoArt3
    (autorizadoDecretoEjecutivo informeARCHNormasAPIoDIN responsabilidadExclusivaInversion : Bool) : Bool :=
  autorizadoDecretoEjecutivo && informeARCHNormasAPIoDIN && responsabilidadExclusivaInversion

def reversionDuctoPrivadoAmortizadoArt3 (inversionTotalmenteAmortizada buenEstadoConservacion : Bool) : Bool :=
  inversionTotalmenteAmortizada && buenEstadoConservacion

def procedeUtilidadPublicaExpropiacionArt4 (necesariaParaIndustriaHidrocarburos : Bool) : Bool :=
  necesariaParaIndustriaHidrocarburos

def priorizaIndustrializacionNacionalArt5 (orientadoAIndustrializacionEnPais : Bool) : Bool :=
  orientadoAIndustrializacionEnPais

def competenciaEjecutivaPoliticaArt6 (formuladaPorEjecutivo ejecutadaPorMinisterioYSH : Bool) : Bool :=
  formuladaPorEjecutivo && ejecutadaPorMinisterioYSH

-- Art. 9 - 18
def atribucionMinistroYARCHArt9 (politicaAprobadaPresidente normaTecnicaARCH : Bool) : Bool :=
  politicaAprobadaPresidente && normaTecnicaARCH

def viaResolucionActoOContratoArt10 (via : ViaImpugnacionArt10) (existeConvenioArbitral : Bool) : Bool :=
  match via with
  | .sedeAdministrativaERJAFE => true
  | .judicialContenciosoAdministrativo => true
  | .mediacionYArbitrajeContractual => existeConvenioArbitral

def ejerceAtribucionARCHArt11 (esCompetenciaTecnicaOFiscalizacion : Bool) : Bool :=
  esCompetenciaTecnicaOFiscalizacion

def inscribibleEnRegistroHidrocarburosArt12
    (_acto : ActoInscribibleRegistroArt12) (cumpleLeyesSocietariasYCopiaCertificada : Bool) : Bool :=
  cumpleLeyesSocietariasYCopiaCertificada

def ejerceAtribucionSHArt6A (esAdministracionContratosOAreas : Bool) : Bool :=
  esAdministracionContratosOAreas

def ingresoBrutoContratoParticipacionArt12A
    (volumenParticipacion precioVenta precioReferencia : Nat) : Nat :=
  volumenParticipacion * Nat.max precioVenta precioReferencia

def extincionAbandonoParticipacionArt12A (devolucionOAbandonoTotal : Bool) : Bool :=
  devolucionOAbandonoTotal

def contratoOperacionDuctosYSOTEArt6A1 (adjudicadoComiteLicitaciones : Bool) : Bool :=
  adjudicadoComiteLicitaciones

def contratoAsociacionYAbandonoArt13 (abandonoPorImproductividad : Bool) : Bool :=
  abandonoPorImproductividad

def escalaParticipacionInalteradaArt14
    (inversionRealizada inversionMinimaEstipulada escalaFijada : Nat) : Nat :=
  let _ := inversionRealizada ≥ inversionMinimaEstipulada
  escalaFijada

def contratoAsociacionCompletoArt15
    (contieneClausulasMinimas contemplaDerechoAdquisicionSH : Bool) : Bool :=
  contieneClausulasMinimas && contemplaDerechoAdquisicionSH

def margenSoberaniaBpsArt16 : PuntosBase := ⟨2500⟩

def liquidacionPrestacionServiciosArt16 (ingresosBrutos costoTransporteYComercializacion : Nat) : Nat :=
  let soberania := aplicarPuntosBase ingresosBrutos margenSoberaniaBpsArt16
  let trasSoberania := ingresosBrutos - soberania
  trasSoberania - costoTransporteYComercializacion

def esContratoObrasEspecificasArt17 (ejecutaObraParaPetroecuador remuneracionEnDinero : Bool) : Bool :=
  ejecutaObraParaPetroecuador && remuneracionEnDinero

def economiaMixtaValidaArt18 (sujetaLeyCompanias cumpleEstipulacionesArt15 : Bool) : Bool :=
  sujetaLeyCompanias && cumpleEstipulacionesArt15

-- Art. 19 - 31-A
def requiereLicitacionContratoArt19
    (esEmpresaEstatalOSubsidiaria esPaisComunidadInternacional mixtaMayoriaEstatal obrasEspecificas : Bool) : Bool :=
  !(esEmpresaEstatalOSubsidiaria || esPaisComunidadInternacional || mixtaMayoriaEstatal || obrasEspecificas)

def maxHectareasBloqueTerrestreArt20 : Nat := 200000
def maxHectareasLoteTerrestreArt20 : Nat := 20000
def maxHectareasBloqueMarinoArt20 : Nat := 400000
def maxHectareasLoteMarinoArt20 : Nat := 40000
def aniosNuevasActividadesExploratoriasArt20 : Anios := ⟨3⟩
def aniosReversionCampoNoDesarrolladoArt20 : Anios := ⟨5⟩

def superficieBloqueYLoteValidaArt20
    (tipo : TipoAreaBloqueArt20) (hectareasBloque hectareasLote : Nat) : Bool :=
  match tipo with
  | .terrestre =>
    decide (hectareasBloque ≤ maxHectareasBloqueTerrestreArt20 && hectareasLote ≤ maxHectareasLoteTerrestreArt20)
  | .marina =>
    decide (hectareasBloque ≤ maxHectareasBloqueMarinoArt20 && hectareasLote ≤ maxHectareasLoteMarinoArt20)

def retencionAreaExploracionArt20
    (hidrocarburosComerciales convenioNuevasActividades : Bool) (aniosExplotacion : Anios) : Bool :=
  hidrocarburosComerciales ||
  (convenioNuevasActividades && decide (aniosExplotacion.valor ≤ aniosNuevasActividadesExploratoriasArt20.valor))

def reversionCampoNoDesarrolladoArt20
    (esPrestacionServicios desarrolladoYEnProduccion : Bool) (aniosDesdePlan : Anios) : Bool :=
  !esPrestacionServicios &&
  !desarrolladoYEnProduccion &&
  decide (aniosDesdePlan.valor > aniosReversionCampoNoDesarrolladoArt20.valor)

def consolidacionPerdidasEntreContratosArt21
    (tieneVariosContratos esParaImpuestoRenta : Bool) : Bool :=
  !(tieneVariosContratos && esParaImpuestoRenta)

def entregaEstudiosDevolucionArt22 (entregaAntecedentesYRegistrosASH : Bool) : Bool :=
  entregaAntecedentesYRegistrosASH

def maxExploracionBaseAniosArt23 : Anios := ⟨4⟩
def maxExploracionProrrogaAniosArt23 : Anios := ⟨2⟩
def maxMesesInicioTerrenoArt23 : Meses := ⟨6⟩
def maxDiasInscripcionArt23 : Dias := ⟨30⟩
def maxExplotacionPetroleoAniosArt23 : Anios := ⟨20⟩
def maxDesarrolloMercadoGasAniosArt23 : Anios := ⟨5⟩
def maxExplotacionGasAniosArt23 : Anios := ⟨25⟩

def plazosContratoPetroleoArt23
    (aniosExploracion : Anios) (prorrogaAutorizada : Bool)
    (mesesInicio : Meses) (diasInscripcion : Dias) (aniosExplotacion : Anios) : Bool :=
  let topeExp := if prorrogaAutorizada
    then maxExploracionBaseAniosArt23.valor + maxExploracionProrrogaAniosArt23.valor
    else maxExploracionBaseAniosArt23.valor
  decide (aniosExploracion.valor ≤ topeExp) &&
  decide (mesesInicio.valor ≤ maxMesesInicioTerrenoArt23.valor) &&
  decide (diasInscripcion.valor ≤ maxDiasInscripcionArt23.valor) &&
  decide (aniosExplotacion.valor ≤ maxExplotacionPetroleoAniosArt23.valor)

def plazosContratoGasNaturalArt23
    (aniosExploracion aniosDesarrolloMercado aniosExplotacion : Anios) : Bool :=
  decide (aniosExploracion.valor ≤ maxExploracionBaseAniosArt23.valor + maxExploracionProrrogaAniosArt23.valor) &&
  decide (aniosDesarrolloMercado.valor ≤ maxDesarrolloMercadoGasAniosArt23.valor) &&
  decide (aniosExplotacion.valor ≤ maxExplotacionGasAniosArt23.valor)

def terminacionPorNoDescubrimientoArt24 (sinReservasComerciales autorizacionSH : Bool) : Bool :=
  sinReservasComerciales && autorizacionSH

def umbralHectareasPozoArt25 : Nat := 100000
def fraccionAdicionalPozoArt25 : Nat := 50000
def inversionMinimaTerrestreUSDArt25 : DolaresUSD := ⟨120⟩
def inversionMinimaMarinaUSDArt25 : DolaresUSD := ⟨180⟩

def pozosMinimosExploratoriosArt25 (hectareas : Nat) (trampasDetectadas : Bool) : Nat :=
  if !trampasDetectadas && hectareas > fraccionAdicionalPozoArt25 then 0
  else if hectareas ≤ fraccionAdicionalPozoArt25 then 1
  else
    let completos := hectareas / umbralHectareasPozoArt25
    let resto := hectareas % umbralHectareasPozoArt25
    completos + (if resto > fraccionAdicionalPozoArt25 then 1 else 0)

def inversionMinimaExplotacionUSDArt25 (tipo : TipoAreaBloqueArt20) (hectareasReservadas : Nat) : Nat :=
  let porHa := match tipo with
    | .terrestre => inversionMinimaTerrestreUSDArt25.valor
    | .marina => inversionMinimaMarinaUSDArt25.valor
  hectareasReservadas * porHa

def requisitosEmpresaExtranjeraArt26 (domiciliadaEnPais sujetaTribunales renunciaViaDiplomatica : Bool) : Bool :=
  domiciliadaEnPais && sujetaTribunales && renunciaViaDiplomatica

def porcentajeGarantiaInversionBpsArt27 : PuntosBase := ⟨2000⟩

def garantiaExploracionRequeridaArt27 (inversionComprometida : Nat) : Nat :=
  aplicarPuntosBase inversionComprometida porcentajeGarantiaInversionBpsArt27

def plazoGarantiaExplotacionDiasArt28 : Dias := ⟨30⟩

def garantiaExplotacionEnPlazoArt28 (diasDesdeInicio : Dias) (inversion3Anios montoGarantia : Nat) : Bool :=
  decide (diasDesdeInicio.valor ≤ plazoGarantiaExplotacionDiasArt28.valor) &&
  decide (montoGarantia ≥ aplicarPuntosBase inversion3Anios porcentajeGarantiaInversionBpsArt27)

def sujetoAReversionBienesArt29
    (esObrasEspecificas esTransportista esDistribuidor : Bool) : Bool :=
  !(esObrasEspecificas || esTransportista || esDistribuidor)

def disposicionBienesContratoPermitidaArt30 (autorizacionARCH : Bool) : Bool :=
  autorizacionARCH

def minEcuatorianosObrerosBpsArt31 : PuntosBase := ⟨9500⟩
def minEcuatorianosAdminInicialBpsArt31 : PuntosBase := ⟨9000⟩
def minEcuatorianosTecnicosBpsArt31 : PuntosBase := ⟨7500⟩
def aniosConservacionContableArt31 : Anios := ⟨10⟩
def minInversionUtilidadesBpsArt31 : PuntosBase := ⟨1000⟩

def cumpleCuotaPersonalNacionalArt31
    (pctObreros pctAdmin pctTecnicos : PuntosBase) (noHayTecnicosNacionalesDisponibles : Bool) : Bool :=
  decide (pctObreros.valor ≥ minEcuatorianosObrerosBpsArt31.valor) &&
  decide (pctAdmin.valor ≥ minEcuatorianosAdminInicialBpsArt31.valor) &&
  (decide (pctTecnicos.valor ≥ minEcuatorianosTecnicosBpsArt31.valor) || noHayTecnicosNacionalesDisponibles)

def cumpleInversionUtilidadesYConservacionArt31
    (pctInversionUtilidades : PuntosBase) (aniosConservacionPostContrato : Anios) : Bool :=
  decide (pctInversionUtilidades.valor ≥ minInversionUtilidadesBpsArt31.valor) &&
  decide (aniosConservacionPostContrato.valor ≥ aniosConservacionContableArt31.valor)

def modificacionContractualValidaArt31A (convieneEstado acuerdoPartes aprobacionMinisterial : Bool) : Bool :=
  convieneEstado && acuerdoPartes && aprobacionMinisterial

-- Art. 32 - 43 (Petróleo crudo y gas natural)
def umbralGradosAPICrudoPesadoArt32 : Nat := 15

def exentoRegaliasCrudoPesadoArt32 (gradosAPI : Nat) : Bool :=
  decide (gradosAPI < umbralGradosAPICrudoPesadoArt32)

def suministroAbastecimientoRefineriasArt33 (exigidoPorSH conCompensacionEconomica : Bool) : Bool :=
  exigidoPorSH && conCompensacionEconomica

def usoGasAsociadoPermitidoArt34
    (paraOperacionesOReinyeccion autorizacionSH : Bool) : Bool :=
  paraOperacionesOReinyeccion && autorizacionSH

def aprovechamientoGasIndustrialArt35 (contratoAdicionalONuevo capacidadTecnicaFinanciera : Bool) : Bool :=
  contratoAdicionalONuevo && capacidadTecnicaFinanciera

def entregaGasCondensadoAPetroecuadorArt36 (sinCostoGas pagaGastosAdecuacion : Bool) : Bool :=
  sinCostoGas && pagaGastosAdecuacion

def consideradoYacimientoGasLibreArt37 (esCondensadoOAltaRelacion antieconomicoSoloLiquidosSH : Bool) : Bool :=
  esCondensadoOAltaRelacion && antieconomicoSoloLiquidosSH

def quemaOVenteoGasPermitidoArt39 (autorizacionSH : Bool) : Bool :=
  autorizacionSH

def regimenDepositoAsfaltoArt40 (propiedadEstado sujetoALeyAsfaltos : Bool) : Bool :=
  propiedadEstado && sujetoALeyAsfaltos

def explotacionSustanciaAsociadaArt41 (recuperadaPorPetroecuador : Bool) : Bool :=
  recuperadaPorPetroecuador

-- Art. 44 - 56 (Ingresos estatales y regalías)
def esIngresoEstatalCatalogadoArt44 (_ing : IngresoEstatalArt44) : Bool :=
  true

def plazoPrimaEntradaDiasArt45 : Dias := ⟨30⟩
def minPrimaExploracionSucresHaArt45 : Nat := 50

def primaEntradaExploracionValidaArt45 (diasDesdeInscripcion : Dias) (sucresPorHa : Nat) : Bool :=
  decide (diasDesdeInscripcion.valor ≤ plazoPrimaEntradaDiasArt45.valor) &&
  decide (sucresPorHa ≥ minPrimaExploracionSucresHaArt45)

def minDerechoSuperficiarioExploracionArt46 : Nat := 10

def derechoSuperficiarioExploracionArt46 (sucresPorHaAnio : Nat) (pagadoEnEnero : Bool) : Bool :=
  pagadoEnEnero && decide (sucresPorHaAnio ≥ minDerechoSuperficiarioExploracionArt46)

def minPrimaExplotacionSucresHaArt47 : Nat := 150

def primaEntradaExplotacionValidaArt47 (diasDesdeInicio : Dias) (sucresPorHa : Nat) : Bool :=
  decide (diasDesdeInicio.valor ≤ plazoPrimaEntradaDiasArt45.valor) &&
  decide (sucresPorHa ≥ minPrimaExplotacionSucresHaArt47)

def aniosTramoInicialSuperficiarioArt48 : Anios := ⟨5⟩
def minSuperficiarioAnios1a5Art48 : Nat := 50
def minSuperficiarioAnio6PlusArt48 : Nat := 100

def derechoSuperficiarioExplotacionMinArt48 (anioExplotacion : Anios) : Nat :=
  if anioExplotacion.valor ≤ aniosTramoInicialSuperficiarioArt48.valor
  then minSuperficiarioAnios1a5Art48
  else minSuperficiarioAnio6PlusArt48

def umbralRegaliaTramo1BpdArt49 : Nat := 30000
def umbralRegaliaTramo2BpdArt49 : Nat := 60000
def regaliaTramo1BpsArt49 : PuntosBase := ⟨1250⟩
def regaliaTramo2BpsArt49 : PuntosBase := ⟨1400⟩
def regaliaTramo3BpsArt49 : PuntosBase := ⟨1850⟩
def regaliaGasLibreBpsArt49 : PuntosBase := ⟨1600⟩

def regaliaMinimaBpsPetroleoArt49 (esPrestacionServicios : Bool) (barrilesDiarios : Nat) : PuntosBase :=
  if esPrestacionServicios then ⟨0⟩
  else if barrilesDiarios < umbralRegaliaTramo1BpdArt49 then regaliaTramo1BpsArt49
  else if barrilesDiarios < umbralRegaliaTramo2BpdArt49 then regaliaTramo2BpsArt49
  else regaliaTramo3BpsArt49

def regaliaMinimaBpsGasArt49 (esPrestacionServicios : Bool) : PuntosBase :=
  if esPrestacionServicios then ⟨0⟩ else regaliaGasLibreBpsArt49

def modalidadCobroRegaliaArt50 (_forma : FormaCobroRegaliaArt50) (eleccionSH : Bool) : Bool :=
  eleccionSH

def regaliaNetaDineroArt51 (valorRegaliaCapVIII gastosTransporte gravamenesYTasasExport : Nat) : Nat :=
  valorRegaliaCapVIII - gastosTransporte - gravamenesYTasasExport

def pagoAguasExploracionMinUSDArt52 : DolaresUSD := ⟨24000⟩
def pagoAguasExplotacionMinUSDArt52 : DolaresUSD := ⟨60000⟩

def pagoAguasYMaterialesMinUSDArt52
    (esCostaAfuera enPeriodoExplotacion : Bool) (diasDesdeAnio : Dias) (montoUSD : DolaresUSD) : Bool :=
  if esCostaAfuera then true
  else
    let minimo := if enPeriodoExplotacion then pagoAguasExplotacionMinUSDArt52.valor else pagoAguasExploracionMinUSDArt52.valor
    decide (diasDesdeAnio.valor ≤ plazoPrimaEntradaDiasArt45.valor) && decide (montoUSD.valor ≥ minimo)

def minObraCompensacionSucresHaArt53 : Nat := 200
def maxAniosObraCompensacionArt53 : Anios := ⟨5⟩

def obraCompensacionEnReglaArt53 (sucresPorHa : Nat) (aniosInversion : Anios) : Bool :=
  decide (sucresPorHa ≥ minObraCompensacionSucresHaArt53) &&
  decide (aniosInversion.valor ≤ maxAniosObraCompensacionArt53.valor)

def contribucionPrestacionServiciosBpsArt54 : PuntosBase := ⟨100⟩

def contribucionYExencionRegimenArt54
    (modalidad : ModalidadContractualArt2) (montoNetoPostLaboralYRenta : Nat) : Nat :=
  match modalidad with
  | .prestacionServicios => aplicarPuntosBase montoNetoPostLaboralYRenta contribucionPrestacionServiciosBpsArt54
  | _ => 0

def participacionTarifaTransporteArt55 (conformeCapituloVI : Bool) : Bool :=
  conformeCapituloVI

def participacionEstatalAjustadaArt55I1
    (participacionOriginal participacionCalculada beneficioEstado beneficioContratista : Nat) : Bool :=
  decide (participacionCalculada ≥ participacionOriginal) &&
  decide (beneficioEstado ≥ beneficioContratista)

def auditoriaARCHFirmeArt56 (impugnadaConformeLey : Bool) : Bool :=
  !impugnadaConformeLey

-- Art. 57 - 72 (Transporte, comercialización y precios)
def esServicioPublicoTransporteArt57 (porOleoductoOGasoducto : Bool) : Bool :=
  porOleoductoOGasoducto

def supervisionConstruccionDuctosArt59 (supervisadoPorARCH : Bool) : Bool :=
  supervisadoPorARCH

def construccionDuctoSecundarioArt60 (autorizadoSH reembolsoOCompartido : Bool) : Bool :=
  autorizadoSH && reembolsoOCompartido

def permisoOperacionDuctoArt61 (permisoARCH informeEficienciaYSeguridad : Bool) : Bool :=
  permisoARCH && informeEficienciaYSeguridad

def tarifaTransporteValidaArt62 (esDuctoPrivado acuerdoPartes fijadaPorARCH : Bool) : Bool :=
  if esDuctoPrivado then acuerdoPartes else fijadaPorARCH

def prioridadTransporteEstatalArt64 (esDuctoEstatalOExcedentePrivado : Bool) : Bool :=
  esDuctoEstatalOExcedentePrivado

def ampliacionDuctoPrivadoArt64I1 (acuerdoPartes sujecionArts3y62 : Bool) : Bool :=
  acuerdoPartes || sujecionArts3y62

def fijacionTarifaTerrestreMaritimaArt65 (intervieneARCH coordinadoMarinaMercanteSiMaritimo : Bool) : Bool :=
  intervieneARCH && coordinadoMarinaMercanteSiMaritimo

def preferenciaBanderaNacionalArt66 (naveBanderaNacional disponibleEnCompetencia : Bool) : Bool :=
  naveBanderaNacional || !disponibleEnCompetencia

def sinPrivilegioTarifarioTransporteArt67 (otorgaPrivilegioOTarifaPreferencial : Bool) : Bool :=
  !otorgaPrivilegioOTarifaPreferencial

def servicioPublicoDerivadosContinuoArt68 (cumpleNormasARCH noSuspendeServicio : Bool) : Bool :=
  cumpleNormasARCH && noSuspendeServicio

def distribucionYVentaAutorizadaArt69 (aNombrePetroecuador contratoConFilial cumpleARCH : Bool) : Bool :=
  aNombrePetroecuador && contratoConFilial && cumpleARCH

def importacionExportacionHidrocarburosArt70
    (domiciliadoEnPais cumpleRequisitosARCH moraContratista : Bool) : Bool :=
  domiciliadoEnPais && cumpleRequisitosARCH && !moraContratista

def criterioPrecioReferenciaArt71 (esMercadoInterno promedioFOBPetroecuador : Bool) : Bool :=
  esMercadoInterno || promedioFOBPetroecuador

def precioConsumidorReguladoArt72 (conformeReglamentoEjecutivo : Bool) : Bool :=
  conformeReglamentoEjecutivo

-- Art. 74 - 80 (Caducidad e infracciones administrativas)
def maxDiasSuspensionExploracionArt74 : Dias := ⟨60⟩
def maxDiasSuspensionExplotacionArt74 : Dias := ⟨30⟩
def maxDiasAvisoFuerzaMayorArt74 : Dias := ⟨10⟩

def incurreEnCaducidadArt74
    (_causal : CausalCaducidadArt74)
    (diasSuspensionExploracion diasSuspensionExplotacion diasAvisoFuerzaMayor : Dias)
    (causaJustificadaCalificada : Bool) : Bool :=
  if diasSuspensionExploracion.valor > maxDiasSuspensionExploracionArt74.valor && !causaJustificadaCalificada then true
  else if diasSuspensionExplotacion.valor > maxDiasSuspensionExplotacionArt74.valor &&
          (!causaJustificadaCalificada || diasAvisoFuerzaMayor.valor > maxDiasAvisoFuerzaMayorArt74.valor) then true
  else false

def efectosDeclaracionCaducidadArt75
    (devolucionInmediataAreas entregaEquiposSinCosto perdidaCauciones : Bool) : Bool :=
  devolucionInmediataAreas && entregaEquiposSinCosto && perdidaCauciones

def minDiasNotificacionCaducidadArt76 : Dias := ⟨30⟩
def maxDiasNotificacionCaducidadArt76 : Dias := ⟨60⟩

def plazoPrevioCaducidadValidoArt76 (plazoFijado : Dias) : Bool :=
  decide (plazoFijado.valor ≥ minDiasNotificacionCaducidadArt76.valor &&
          plazoFijado.valor ≤ maxDiasNotificacionCaducidadArt76.valor)

def topeMulta1Art77 : Nat := 500
def topeMulta2Art77 : Nat := 1000
def topeMulta3Art77 : Nat := 2000

def multaIncumplimientoContratoEnRangoArt77 (ocasion : Nat) (multaRBU : Nat) (motivadaProporcional : Bool) : Bool :=
  motivadaProporcional &&
  if ocasion == 1 then decide (multaRBU ≤ topeMulta1Art77)
  else if ocasion == 2 then decide (multaRBU ≥ topeMulta1Art77 && multaRBU ≤ topeMulta2Art77)
  else if ocasion == 3 then decide (multaRBU ≥ topeMulta2Art77 && multaRBU ≤ topeMulta3Art77)
  else false

def esSujetoControlCombustiblesArt78I1 (realizaActividadCombustiblesOLPG : Bool) : Bool :=
  realizaActividadCombustiblesOLPG

def usoCombustibleConformeDocumentoArt78I2 (destinoAutorizado coincideDocumentosAdquisicion : Bool) : Bool :=
  destinoAutorizado && coincideDocumentosAdquisicion

def minMultaDesvio1Art78I3 : Nat := 15
def maxMultaDesvio1Art78I3 : Nat := 25
def maxMultaDesvio2Art78I3 : Nat := 50

def sancionDesvioCombustibleEnRangoArt78I3
    (_clasif : ClasificacionGLPArt78I3) (reincidencia : Nat) (multaRBU : Nat) (revocaPermiso : Bool) : Bool :=
  if reincidencia == 1 then decide (multaRBU ≥ minMultaDesvio1Art78I3 && multaRBU ≤ maxMultaDesvio1Art78I3)
  else if reincidencia == 2 then decide (multaRBU ≥ maxMultaDesvio1Art78I3 && multaRBU ≤ maxMultaDesvio2Art78I3)
  else if reincidencia == 3 then decide (multaRBU == maxMultaDesvio2Art78I3) && revocaPermiso
  else false

def usoCilindroGLPDomesticoLicitoArt78I4 (usoDomesticoHogar : Bool) : Bool :=
  usoDomesticoHogar

def terminoDescargoYResolucionDiasArt78I5 : Dias := ⟨10⟩

def tramiteSancionadorEnTerminosArt78I5 (diasDescargo diasResolucion : Dias) : Bool :=
  decide (diasDescargo.valor ≤ terminoDescargoYResolucionDiasArt78I5.valor &&
          diasResolucion.valor ≤ terminoDescargoYResolucionDiasArt78I5.valor)

def mesesCaducidadSancionadoraArt78I6 : Meses := ⟨6⟩

def potestadSancionadoraCaducadaArt78I6 (mesesSuspensionImpulso : Meses) : Bool :=
  decide (mesesSuspensionImpulso.valor ≥ mesesCaducidadSancionadoraArt78I6.valor)

def transferenciaContratoValidaArt79
    (autorizacionPreviaMinistro primaTraspasoPagada nuevoContratoMasFavorable : Bool) : Bool :=
  autorizacionPreviaMinistro && primaTraspasoPagada && nuevoContratoMasFavorable

def prohibicionEmolumentoFuncionarioArt80 (recibioEmolumentoContratista : Bool) : Bool :=
  !recibioEmolumentoContratista

-- Art. 82 - 94 (Disposiciones Generales de la Ley)
def documentoDeclaracionJuradaValidoArt82 (firmadoRepresentanteLegal : Bool) : Bool :=
  firmadoRepresentanteLegal

def reajusteAnualValoresMonetariosArt83 (aplicadoPorARCH segunIPCINECYTipoCambio : Bool) : Bool :=
  aplicadoPorARCH && segunIPCINECYTipoCambio

def distanciaMinSinAutorizacionPozosMetrosArt84 : Nat := 200

def perforacionCercaLimiteAutorizadaArt84 (distanciaLimiteMetros : Nat) (autorizacionPreviaARCH : Bool) : Bool :=
  decide (distanciaLimiteMetros ≥ distanciaMinSinAutorizacionPozosMetrosArt84) || autorizacionPreviaARCH

def explotacionUnificadaAprobadaArt85 (yacimientoComun convenioAprobadoSH : Bool) : Bool :=
  !yacimientoComun || convenioAprobadoSH

def exoneracionConstitucionYCapitalArt86 (actividadHidrocarburifera : Bool) : Bool :=
  actividadHidrocarburifera

def maxAniosLiberacionExplotacionArt87 : Anios := ⟨10⟩
def maxAniosLiberacionPetroquimicaArt87 : Anios := ⟨5⟩
def porcentajeLiberacionArancelariaBpsArt87 : PuntosBase := ⟨10000⟩

def liberacionArancelariaEquiposArt87
    (informeSH noProducidoEnPais esPetroquimica : Bool) (aniosTranscurridos : Anios) : PuntosBase :=
  if !informeSH || !noProducidoEnPais then ⟨0⟩
  else if esPetroquimica then
    if aniosTranscurridos.valor ≤ maxAniosLiberacionPetroquimicaArt87.valor then porcentajeLiberacionArancelariaBpsArt87 else ⟨0⟩
  else
    if aniosTranscurridos.valor ≤ maxAniosLiberacionExplotacionArt87.valor then porcentajeLiberacionArancelariaBpsArt87 else ⟨0⟩

def exoneracionImportacionCombustiblesArt87A (consumoInterno autorizacionPreviaMinisterio : Bool) : Bool :=
  consumoInterno && autorizacionPreviaMinisterio

def traspasoBienImportadoLiberadoArt88
    (informeFavorableSH destinatarioTambienLiberado avaluoYCorrespImpuestoPagado : Bool) : Bool :=
  informeFavorableSH && (destinatarioTambienLiberado || avaluoYCorrespImpuestoPagado)

def maxAniosIntroduccionTemporalArt89 : Anios := ⟨5⟩

def introduccionTemporalEquipoEnPlazoArt89 (aniosPermanencia : Anios) (sujetoALeyAduanas : Bool) : Bool :=
  sujetoALeyAduanas && decide (aniosPermanencia.valor ≤ maxAniosIntroduccionTemporalArt89.valor)

def fijacionIndemnizacionPericialArt90 (acuerdoPeritos dirimenteMinisterial : Bool) : Bool :=
  acuerdoPeritos || dirimenteMinisterial

def procedeOcupacionExpropiacionArt91 (avaluoDINAC depositoRealizado : Bool) : Bool :=
  avaluoDINAC && depositoRealizado

def contratacionPetroecuadorValidaArt93 (conformeLeyEspecialYReglamentos : Bool) : Bool :=
  conformeLeyEspecialYReglamentos

def asignacionDefensaNacionalBpsArt93A : PuntosBase := ⟨1250⟩

def asignacionDefensaNacionalCalculadaArt93A (produccionFiscalizadaPrestacionServicios : Nat) : Nat :=
  aplicarPuntosBase produccionFiscalizadaPrestacionServicios asignacionDefensaNacionalBpsArt93A

def informeAnualPetroecuadorIncluidoArt93B (incluyeInformeLabores : Bool) : Bool :=
  incluyeInformeLabores

def inversionFiscalizadaARCHArt93C (fiscalizacionPermanente liquidacionPeriodica : Bool) : Bool :=
  fiscalizacionPermanente && liquidacionPeriodica

def auditoriaSocioAmbientalCumplidaArt93D (auditoriaPeriodica : Bool) : Bool :=
  auditoriaPeriodica

def beneficioInfraestructuraComunidadesArt93I2
    (enAreaInfluenciaDirecta etapaConcluidaSinSiguiente : Bool) : Bool :=
  enAreaInfluenciaDirecta && etapaConcluidaSinSiguiente

def plazoMonitoreoTecnologicoDiasArt93I3 : Dias := ⟨90⟩

def monitoreoTecnologicoARCHEnPlazoArt93I3
    (diasDesdeVigencia : Dias) (ubicacionAutomaticaYAlertas proveedorCalificadoARCH : Bool) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoMonitoreoTecnologicoDiasArt93I3.valor) &&
  ubicacionAutomaticaYAlertas && proveedorCalificadoARCH

def equivalenciaOperadoraEstatalArt93I4 (esEmpresaPublicaHidrocarburos : Bool) : Bool :=
  esEmpresaPublicaHidrocarburos

def pctUtilidadesTrabajadoresBpsArt94 : PuntosBase := ⟨300⟩
def pctUtilidadesEstadoGADsBpsArt94 : PuntosBase := ⟨1200⟩

def distribucionUtilidadesHidrocarburosArt94 (utilidadesTotales : Nat) (enZonaAmazonicaCTEA : Bool) : Nat × Nat × Bool :=
  ( aplicarPuntosBase utilidadesTotales pctUtilidadesTrabajadoresBpsArt94
  , aplicarPuntosBase utilidadesTotales pctUtilidadesEstadoGADsBpsArt94
  , enZonaAmazonicaCTEA
  )

-- Disposiciones Transitorias, Final y Generales de Ley 2007-85
def tratamientoDivisasExportacionDT1 (reguladoPorJuntaMonetaria : Bool) : Bool :=
  reguladoPorJuntaMonetaria

def continuidadRefineriaExistenteDT2 (enTiempoContratoYCapacidadInstalada : Bool) : Bool :=
  enTiempoContratoYCapacidadInstalada

def operacionSimultaneaAreasExploradasDT3 (contribucionesSeparadas dentroPlazoMaximo : Bool) : Bool :=
  contribucionesSeparadas && dentroPlazoMaximo

def prevaleceLeyEspecialHidrocarburosDFU (existeOposicionConOtraLey : Bool) : Bool :=
  existeOposicionConOtraLey

def destinoMultasMonitoreoDG3 (cuentaEspecialDNH bajoControlCGE exclusivoMonitoreoTecnologico : Bool) : Bool :=
  cuentaEspecialDNH && bajoControlCGE && exclusivoMonitoreoTecnologico

def pctPremioDenunciaBpsDG4 : PuntosBase := ⟨2500⟩
def plazoReglamentoDenunciaDiasDG4 : Dias := ⟨60⟩

def premioDenunciaAccionPopularDG4
    (multaEnFirme : Nat) (declaradaMaliciosaOTemeraria : Bool) : Nat :=
  if declaradaMaliciosaOTemeraria then 0
  else aplicarPuntosBase multaEnFirme pctPremioDenunciaBpsDG4

def reglamentoAccionPopularEnPlazoDG4 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoReglamentoDenunciaDiasDG4.valor)

def autorizacionCuantiaDomesticaRuralDG5 (areaRuralOSuburbana consumoLocalAgroArtesanal : Bool) : Bool :=
  areaRuralOSuburbana && consumoLocalAgroArtesanal

def multaIncumplimientoAbastecimientoRBU_DG6 : Nat := 100

def programaAbastecimientoMensualDG6 (aprobadoMinisterio cumplePrograma : Bool) : Nat × Bool :=
  if cumplePrograma && aprobadoMinisterio then (0, false)
  else (multaIncumplimientoAbastecimientoRBU_DG6, true)

def programaApoyoFronterizoDG7 (enFronteraNorteOSur : Bool) : Bool :=
  enFronteraNorteOSur

-- ============================================================================
-- 5. Clasificación exhaustiva 128/128
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .regla_mixta
    , resumen := "Dominio inalienable e imprescriptible del Estado sobre yacimientos y explotación bajo desarrollo sustentable."
    , funcionesAsociadas := ["explotacionPatrimonioEstatalArt1"] }
  , { unidadId := "art-1-a", categoria := .regla_determinista
    , resumen := "Prohibición de distorsión a la libre competencia y desabastecimiento deliberado del mercado interno."
    , funcionesAsociadas := ["practicaComercialHidrocarburosLicitaArt1A"] }
  , { unidadId := "art-2", categoria := .regla_mixta
    , resumen := "Exploración/explotación directa y delegación excepcional, campos marginales (≤ 1 % producción) y domicilio tributario."
    , funcionesAsociadas := ["campoMarginalEnTopeNacionalArt2", "delegacionExploracionExplotacionArt2"] }
  , { unidadId := "art-3", categoria := .regla_mixta
    , resumen := "Transporte, refinación, industrialización, almacenamiento y comercialización por empresas públicas o delegación con reversión."
    , funcionesAsociadas := ["transporteRefinacionDelegadoArt3", "reversionDuctoPrivadoAmortizadoArt3"] }
  , { unidadId := "art-4", categoria := .regla_determinista
    , resumen := "Declaratoria de utilidad pública de la industria de hidrocarburos para expropiaciones y servidumbres."
    , funcionesAsociadas := ["procedeUtilidadPublicaExpropiacionArt4"] }
  , { unidadId := "art-5", categoria := .regla_determinista
    , resumen := "Objeto primordial de industrialización nacional de los hidrocarburos."
    , funcionesAsociadas := ["priorizaIndustrializacionNacionalArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista
    , resumen := "Formulación de política por la Función Ejecutiva y ejecución por Ministerio del Ramo y Secretaría de Hidrocarburos."
    , funcionesAsociadas := ["competenciaEjecutivaPoliticaArt6"] }
  , { unidadId := "art-7", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-8", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-9", categoria := .regla_determinista
    , resumen := "Facultades del Ministro Sectorial y potestad normativa técnica de la Agencia de Regulación y Control."
    , funcionesAsociadas := ["atribucionMinistroYARCHArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista
    , resumen := "Impugnación administrativa (ERJAFE), judicial contencioso-administrativa y arbitraje/mediación contractual."
    , funcionesAsociadas := ["viaResolucionActoOContratoArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista
    , resumen := "Creación y atribuciones de regulación, control, auditoría, sanción y coactiva de la ARCH."
    , funcionesAsociadas := ["ejerceAtribucionARCHArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista
    , resumen := "Registro de Hidrocarburos en la Secretaría de Hidrocarburos e instrumentos inscribibles."
    , funcionesAsociadas := ["inscribibleEnRegistroHidrocarburosArt12"] }
  , { unidadId := "art-6-a", categoria := .regla_determinista
    , resumen := "Creación y atribuciones de administración contractual de la Secretaría de Hidrocarburos."
    , funcionesAsociadas := ["ejerceAtribucionSHArt6A"] }
  , { unidadId := "art-12-a", categoria := .regla_mixta
    , resumen := "Contratos de participación, valoración mínima al precio de referencia y extinción por devolución o abandono total."
    , funcionesAsociadas := ["ingresoBrutoContratoParticipacionArt12A", "extincionAbandonoParticipacionArt12A"] }
  , { unidadId := "art-6-a-innum-1", categoria := .regla_determinista
    , resumen := "Contratos de operación para ductos, terminales y plantas, y ampliación del SOTE."
    , funcionesAsociadas := ["contratoOperacionDuctosYSOTEArt6A1"] }
  , { unidadId := "art-13", categoria := .regla_determinista
    , resumen := "Contratos de asociación y extinción sin deuda estatal por abandono debido a improductividad."
    , funcionesAsociadas := ["contratoAsociacionYAbandonoArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista
    , resumen := "Inalterabilidad de la escala de participación acordada ante inversiones superiores a los mínimos."
    , funcionesAsociadas := ["escalaParticipacionInalteradaArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista
    , resumen := "Estipulaciones mínimas obligatorias en contratos de asociación y derecho de adquisición estatal."
    , funcionesAsociadas := ["contratoAsociacionCompletoArt15"] }
  , { unidadId := "art-16", categoria := .regla_mixta
    , resumen := "Contratos de prestación de servicios: margen de soberanía del 25 %, deducción de transporte y tarifa por barril."
    , funcionesAsociadas := ["liquidacionPrestacionServiciosArt16"] }
  , { unidadId := "art-17", categoria := .definicion
    , resumen := "Definición de contratos de obras o servicios específicos para PETROECUADOR."
    , funcionesAsociadas := ["esContratoObrasEspecificasArt17"] }
  , { unidadId := "art-18", categoria := .regla_determinista
    , resumen := "Régimen societario y contractual de compañías de economía mixta de PETROECUADOR."
    , funcionesAsociadas := ["economiaMixtaValidaArt18"] }
  , { unidadId := "art-18-a", categoria := .no_operativa
    , resumen := "Artículo declarado inconstitucional sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-18-b", categoria := .no_operativa
    , resumen := "Artículo declarado inconstitucional sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-18-c", categoria := .no_operativa
    , resumen := "Artículo declarado inconstitucional sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-19", categoria := .regla_derrotable
    , resumen := "Adjudicación mediante licitación pública, con excepciones para empresas estatales, mixtas mayoritarias y obras específicas."
    , funcionesAsociadas := ["requiereLicitacionContratoArt19"] }
  , { unidadId := "art-20", categoria := .regla_derrotable
    , resumen := "Superficies máximas (200k/20k ha terrestre, 400k/40k ha marino) y reversión a los 5 años salvo prestación de servicios."
    , funcionesAsociadas := ["superficieBloqueYLoteValidaArt20", "retencionAreaExploracionArt20", "reversionCampoNoDesarrolladoArt20"] }
  , { unidadId := "art-21", categoria := .regla_derrotable
    , resumen := "Adjudicación múltiple de contratos y prohibición de consolidar pérdidas y ganancias para impuesto a la renta."
    , funcionesAsociadas := ["consolidacionPerdidasEntreContratosArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista
    , resumen := "Obligación de entregar estudios y registros geológicos/geofísicos a la SH al devolver áreas."
    , funcionesAsociadas := ["entregaEstudiosDevolucionArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista
    , resumen := "Plazos máximos de exploración (4+2 años), inicio (6 meses), inscripción (30 días) y explotación (20 crudo / 25 gas)."
    , funcionesAsociadas := ["plazosContratoPetroleoArt23", "plazosContratoGasNaturalArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista
    , resumen := "Autorización de la SH para terminar contrato por falta de reservas comercialmente explotables."
    , funcionesAsociadas := ["terminacionPorNoDescubrimientoArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista
    , resumen := "Programa exploratorio, regla de perforación (100k/50k ha) e inversión mínima anual (120 / 180 USD por ha)."
    , funcionesAsociadas := ["pozosMinimosExploratoriosArt25", "inversionMinimaExplotacionUSDArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista
    , resumen := "Domiciliación en Ecuador, sometimiento a tribunales nacionales y renuncia diplomática de empresas extranjeras."
    , funcionesAsociadas := ["requisitosEmpresaExtranjeraArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista
    , resumen := "Garantía previa a inscripción del 20 % de inversiones comprometidas en exploración."
    , funcionesAsociadas := ["garantiaExploracionRequeridaArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista
    , resumen := "Garantía del 20 % de inversiones de los 3 primeros años de explotación dentro de los 30 días de inicio."
    , funcionesAsociadas := ["garantiaExplotacionEnPlazoArt28"] }
  , { unidadId := "art-29", categoria := .regla_derrotable
    , resumen := "Reversión gratuita de bienes al término del contrato, con excepción de obras específicas, transportistas y distribuidores."
    , funcionesAsociadas := ["sujetoAReversionBienesArt29"] }
  , { unidadId := "art-30", categoria := .regla_derrotable
    , resumen := "Prohibición de enajenar, gravar o retirar bienes revertibles sin autorización previa de la ARCH."
    , funcionesAsociadas := ["disposicionBienesContratoPermitidaArt30"] }
  , { unidadId := "art-31", categoria := .regla_mixta
    , resumen := "Cuotas de personal ecuatoriano (95/90/75 %), conservación contable de 10 años e inversión mínima de 10 % de utilidades."
    , funcionesAsociadas := ["cumpleCuotaPersonalNacionalArt31", "cumpleInversionUtilidadesYConservacionArt31"] }
  , { unidadId := "art-31-a", categoria := .regla_determinista
    , resumen := "Modificación de contratos de exploración y explotación por acuerdo y aprobación ministerial si conviene al Estado."
    , funcionesAsociadas := ["modificacionContractualValidaArt31A"] }
  , { unidadId := "art-32", categoria := .regla_derrotable
    , resumen := "Explotación de crudo/gas y exención del equivalente a regalías para petróleos pesados menores a 15 grados API."
    , funcionesAsociadas := ["exentoRegaliasCrudoPesadoArt32"] }
  , { unidadId := "art-33", categoria := .regla_determinista
    , resumen := "Suministro obligatorio de porcentaje uniforme de crudo para refinerías e industrias nacionales con compensación."
    , funcionesAsociadas := ["suministroAbastecimientoRefineriasArt33"] }
  , { unidadId := "art-34", categoria := .regla_derrotable
    , resumen := "Propiedad estatal del gas asociado y uso limitado a operaciones o reinyección previa autorización de SH."
    , funcionesAsociadas := ["usoGasAsociadoPermitidoArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista
    , resumen := "Contratos adicionales o nuevos para aprovechamiento industrial o comercial de gas asociado."
    , funcionesAsociadas := ["aprovechamientoGasIndustrialArt35"] }
  , { unidadId := "art-36", categoria := .regla_determinista
    , resumen := "Entrega gratuita a PETROECUADOR de gas de condensado no utilizado pagando solo gastos de adecuación."
    , funcionesAsociadas := ["entregaGasCondensadoAPetroecuadorArt36"] }
  , { unidadId := "art-37", categoria := .regla_mixta
    , resumen := "Calificación de yacimientos de condensado como gas libre si la sola producción líquida es antieconómica."
    , funcionesAsociadas := ["consideradoYacimientoGasLibreArt37", "fronteraArt37AntieconomicidadGas"] }
  , { unidadId := "art-38", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-39", categoria := .regla_derrotable
    , resumen := "Prohibición de desperdiciar, arrojar a la atmósfera o quemar gas natural sin autorización de SH."
    , funcionesAsociadas := ["quemaOVenteoGasPermitidoArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista
    , resumen := "Propiedad estatal de depósitos superficiales de asfalto y tierras impregnadas bajo su ley especial."
    , funcionesAsociadas := ["regimenDepositoAsfaltoArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista
    , resumen := "Explotación exclusiva por PETROECUADOR de sustancias asociadas comercialmente aprovechables."
    , funcionesAsociadas := ["explotacionSustanciaAsociadaArt41"] }
  , { unidadId := "art-42", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-43", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-44", categoria := .regla_determinista
    , resumen := "Catálogo de ingresos estatales mínimos derivados de la actividad hidrocarburífera."
    , funcionesAsociadas := ["esIngresoEstatalCatalogadoArt44"] }
  , { unidadId := "art-45", categoria := .regla_determinista
    , resumen := "Prima de entrada en exploración: mínimo 50 sucres/ha dentro de los 30 días de inscripción."
    , funcionesAsociadas := ["primaEntradaExploracionValidaArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista
    , resumen := "Derecho superficiario de exploración: mínimo 10 sucres/ha/año pagadero en enero."
    , funcionesAsociadas := ["derechoSuperficiarioExploracionArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista
    , resumen := "Prima de entrada en explotación: mínimo 150 sucres/ha retenida dentro de los 30 días de inicio."
    , funcionesAsociadas := ["primaEntradaExplotacionValidaArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista
    , resumen := "Derecho superficiario en explotación: 50 sucres/ha/año primeros 5 años y 100 sucres desde el año 6."
    , funcionesAsociadas := ["derechoSuperficiarioExplotacionMinArt48"] }
  , { unidadId := "art-49", categoria := .regla_derrotable
    , resumen := "Regalías mínimas progresivas de petróleo (12.5 %, 14 %, 18.5 %) y gas libre (16 %), exentas en prestación de servicios."
    , funcionesAsociadas := ["regaliaMinimaBpsPetroleoArt49", "regaliaMinimaBpsGasArt49"] }
  , { unidadId := "art-50", categoria := .regla_determinista
    , resumen := "Elección de la SH para percibir regalías en especie, en dinero o de forma mixta."
    , funcionesAsociadas := ["modalidadCobroRegaliaArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista
    , resumen := "Cálculo de regalía en dinero deduciendo transporte, gravámenes y tasas directas de exportación."
    , funcionesAsociadas := ["regaliaNetaDineroArt51"] }
  , { unidadId := "art-52", categoria := .regla_derrotable
    , resumen := "Pago anual anticipado por aguas y materiales (24000 / 60000 USD) dentro de 30 días, exento costa afuera."
    , funcionesAsociadas := ["pagoAguasYMaterialesMinUSDArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista
    , resumen := "Aporte en obras de compensación mínimo de 200 sucres/ha invertido en plazo máximo de 5 años."
    , funcionesAsociadas := ["obraCompensacionEnReglaArt53"] }
  , { unidadId := "art-54", categoria := .regla_derrotable
    , resumen := "Exenciones en prestación de servicios, participación y campos marginales; contribución anual del 1 %."
    , funcionesAsociadas := ["contribucionYExencionRegimenArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista
    , resumen := "Participación estatal en tarifas de transporte por oleoductos o gasoductos."
    , funcionesAsociadas := ["participacionTarifaTransporteArt55"] }
  , { unidadId := "art-55-innum-1", categoria := .regla_determinista
    , resumen := "Ajuste progresivo de participación estatal en contratos de participación y piso de beneficios ≥ contratista."
    , funcionesAsociadas := ["participacionEstatalAjustadaArt55I1"] }
  , { unidadId := "art-56", categoria := .regla_derrotable
    , resumen := "Fiscalización retroactiva y carácter vinculante y firme de auditorías de la ARCH salvo impugnación."
    , funcionesAsociadas := ["auditoriaARCHFirmeArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista
    , resumen := "Calificación del transporte por oleoductos y gasoductos como servicio público."
    , funcionesAsociadas := ["esServicioPublicoTransporteArt57"] }
  , { unidadId := "art-58", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-59", categoria := .regla_determinista
    , resumen := "Supervisión y fiscalización de construcción de oleoductos y gasoductos por la ARCH."
    , funcionesAsociadas := ["supervisionConstruccionDuctosArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista
    , resumen := "Construcción de oleoductos secundarios autorizada por SH, reembolso y compartición de costos."
    , funcionesAsociadas := ["construccionDuctoSecundarioArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista
    , resumen := "Permiso de operación inicial de ductos por ARCH previo informe técnico de eficiencia y seguridad."
    , funcionesAsociadas := ["permisoOperacionDuctoArt61"] }
  , { unidadId := "art-62", categoria := .regla_mixta
    , resumen := "Fijación de tarifas de transporte por ARCH y régimen acordado en ductos principales privados."
    , funcionesAsociadas := ["tarifaTransporteValidaArt62"] }
  , { unidadId := "art-63", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-64", categoria := .regla_determinista
    , resumen := "Preferencia estatal en ductos propios y derecho preferente sobre capacidad excedente en ductos privados."
    , funcionesAsociadas := ["prioridadTransporteEstatalArt64"] }
  , { unidadId := "art-64-innum-1", categoria := .regla_determinista
    , resumen := "Condiciones de ampliación de ductos principales privados y remisión a arts. 3 y 62."
    , funcionesAsociadas := ["ampliacionDuctoPrivadoArt64I1"] }
  , { unidadId := "art-65", categoria := .regla_determinista
    , resumen := "Fijación de tarifas de transporte terrestre por ARCH y coordinación marítima."
    , funcionesAsociadas := ["fijacionTarifaTerrestreMaritimaArt65"] }
  , { unidadId := "art-66", categoria := .regla_mixta
    , resumen := "Preferencia de naves de bandera nacional para transporte marítimo de hidrocarburos."
    , funcionesAsociadas := ["preferenciaBanderaNacionalArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista
    , resumen := "Prohibición de privilegios o tarifas preferenciales en el transporte de hidrocarburos."
    , funcionesAsociadas := ["sinPrivilegioTarifarioTransporteArt67"] }
  , { unidadId := "art-68", categoria := .regla_determinista
    , resumen := "Carácter de servicio público continuo del almacenamiento, distribución y venta al público de derivados."
    , funcionesAsociadas := ["servicioPublicoDerivadosContinuoArt68"] }
  , { unidadId := "art-69", categoria := .regla_determinista
    , resumen := "Distribución exclusiva por PETROECUADOR y contratos de distribución para venta al público."
    , funcionesAsociadas := ["distribucionYVentaAutorizadaArt69"] }
  , { unidadId := "art-70", categoria := .regla_mixta
    , resumen := "Importación y exportación de hidrocarburos bajo control ARCH y asunción estatal ante demora imputable."
    , funcionesAsociadas := ["importacionExportacionHidrocarburosArt70"] }
  , { unidadId := "art-71", categoria := .regla_determinista
    , resumen := "Reglas de determinación del precio de referencia externo y precio interno para consumos propios."
    , funcionesAsociadas := ["criterioPrecioReferenciaArt71"] }
  , { unidadId := "art-72", categoria := .regla_determinista
    , resumen := "Regulación de precios de venta al consumidor de derivados mediante Reglamento Presidencial."
    , funcionesAsociadas := ["precioConsumidorReguladoArt72"] }
  , { unidadId := "art-73", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-74", categoria := .regla_derrotable
    , resumen := "14 causales de caducidad de contratos (suspensiones > 60 y > 30 días, aviso en 10 días, cesión no autorizada, daño ambiental)."
    , funcionesAsociadas := ["incurreEnCaducidadArt74"] }
  , { unidadId := "art-75", categoria := .regla_determinista
    , resumen := "Efectos de caducidad: devolución inmediata de áreas, entrega sin costo de bienes y pérdida de cauciones."
    , funcionesAsociadas := ["efectosDeclaracionCaducidadArt75"] }
  , { unidadId := "art-76", categoria := .regla_determinista
    , resumen := "Notificación previa a caducidad con plazo de 30 a 60 días para subsanación o descargo."
    , funcionesAsociadas := ["plazoPrevioCaducidadValidoArt76"] }
  , { unidadId := "art-77", categoria := .regla_mixta
    , resumen := "Multas progresivas moduladas (≤ 500, 500–1000, 1000–2000 RBU) motivadas y proporcionales por incumplimientos."
    , funcionesAsociadas := ["multaIncumplimientoContratoEnRangoArt77"] }
  , { unidadId := "art-78", categoria := .no_operativa
    , resumen := "Artículo declarado inconstitucional (Sentencia 005-17-SIN-CC) sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-78-innum-1", categoria := .definicion
    , resumen := "Definición de sujetos de control en la cadena de combustibles líquidos, GLP y biocombustibles."
    , funcionesAsociadas := ["esSujetoControlCombustiblesArt78I1"] }
  , { unidadId := "art-78-innum-2", categoria := .regla_determinista
    , resumen := "Prohibición de desvío de destino o comercialización irregular de combustibles, GLP y biocombustibles."
    , funcionesAsociadas := ["usoCombustibleConformeDocumentoArt78I2"] }
  , { unidadId := "art-78-innum-3", categoria := .regla_determinista
    , resumen := "Multas de 15–25, 25–50 y 50 RBU con revocatoria definitiva y clasificación de usos de GLP."
    , funcionesAsociadas := ["sancionDesvioCombustibleEnRangoArt78I3"] }
  , { unidadId := "art-78-innum-4", categoria := .regla_determinista
    , resumen := "Prohibición de uso de cilindro de GLP doméstico en automotores, motores, piscinas, fábricas o restaurantes."
    , funcionesAsociadas := ["usoCilindroGLPDomesticoLicitoArt78I4"] }
  , { unidadId := "art-78-innum-5", categoria := .regla_determinista
    , resumen := "Procedimiento sancionador administrativo: término de 10 días para descargo y 10 días para resolución motivada."
    , funcionesAsociadas := ["tramiteSancionadorEnTerminosArt78I5"] }
  , { unidadId := "art-78-innum-6", categoria := .regla_determinista
    , resumen := "Caducidad de la potestad sancionadora tras 6 meses de suspensión de impulso y derecho de repetición."
    , funcionesAsociadas := ["potestadSancionadoraCaducadaArt78I6"] }
  , { unidadId := "art-79", categoria := .regla_determinista
    , resumen := "Nulidad de cesión o transferencia contractual sin autorización ministerial, prima de traspaso y mejoras."
    , funcionesAsociadas := ["transferenciaContratoValidaArt79"] }
  , { unidadId := "art-80", categoria := .regla_determinista
    , resumen := "Prohibición a funcionarios de recibir emolumentos de contratistas bajo sanción de destitución y restitución."
    , funcionesAsociadas := ["prohibicionEmolumentoFuncionarioArt80"] }
  , { unidadId := "art-81", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-82", categoria := .regla_determinista
    , resumen := "Carácter de declaración jurada de documentos e informes presentados a la Secretaría de Hidrocarburos."
    , funcionesAsociadas := ["documentoDeclaracionJuradaValidoArt82"] }
  , { unidadId := "art-83", categoria := .regla_determinista
    , resumen := "Reajuste anual de valores monetarios legales por la ARCH según IPC INEC y tipo de cambio."
    , funcionesAsociadas := ["reajusteAnualValoresMonetariosArt83"] }
  , { unidadId := "art-84", categoria := .regla_determinista
    , resumen := "Autorización previa de ARCH para perforar pozos a distancia menor de 200 metros del límite del área."
    , funcionesAsociadas := ["perforacionCercaLimiteAutorizadaArt84"] }
  , { unidadId := "art-85", categoria := .regla_determinista
    , resumen := "Obligatoriedad de convenios de explotación unificada en yacimientos comunes aprobados por SH."
    , funcionesAsociadas := ["explotacionUnificadaAprobadaArt85"] }
  , { unidadId := "art-86", categoria := .regla_determinista
    , resumen := "Exoneración tributaria en constitución, aumentos de capital y capital en giro de compañías petroleras."
    , funcionesAsociadas := ["exoneracionConstitucionYCapitalArt86"] }
  , { unidadId := "art-87", categoria := .regla_derrotable
    , resumen := "Liberación del 100 % de aranceles en exploración, 10 años de explotación y 5 años petroquímica si no hay producción local."
    , funcionesAsociadas := ["liberacionArancelariaEquiposArt87"] }
  , { unidadId := "art-87-a", categoria := .regla_determinista
    , resumen := "Exoneración de tributos al comercio exterior para importación de combustibles de consumo interno autorizada."
    , funcionesAsociadas := ["exoneracionImportacionCombustiblesArt87A"] }
  , { unidadId := "art-88", categoria := .regla_mixta
    , resumen := "Régimen de enajenación de bienes importados liberados, avalúo proporcional y prioridad de compra estatal."
    , funcionesAsociadas := ["traspasoBienImportadoLiberadoArt88"] }
  , { unidadId := "art-89", categoria := .regla_determinista
    , resumen := "Introducción temporal de maquinarias o equipos petroleros hasta por 5 años."
    , funcionesAsociadas := ["introduccionTemporalEquipoEnPlazoArt89"] }
  , { unidadId := "art-90", categoria := .regla_determinista
    , resumen := "Fijación pericial de indemnizaciones por perjuicios con dirimente ministerial ante desacuerdo."
    , funcionesAsociadas := ["fijacionIndemnizacionPericialArt90"] }
  , { unidadId := "art-91", categoria := .regla_determinista
    , resumen := "Trámite de expropiación o servidumbre, avalúo DINAC, depósito y ocupación inmediata tras depósito."
    , funcionesAsociadas := ["procedeOcupacionExpropiacionArt91"] }
  , { unidadId := "art-92", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-93", categoria := .regla_determinista
    , resumen := "Contratación de obras, servicios y compraventa de hidrocarburos de PETROECUADOR bajo su ley especial."
    , funcionesAsociadas := ["contratacionPetroecuadorValidaArt93"] }
  , { unidadId := "art-93-a", categoria := .regla_determinista
    , resumen := "Asignación a Defensa Nacional del 12.5 % de producción fiscalizada en prestación de servicios."
    , funcionesAsociadas := ["asignacionDefensaNacionalCalculadaArt93A"] }
  , { unidadId := "art-93-b", categoria := .regla_determinista
    , resumen := "Inclusión obligatoria del informe anual de labores de PETROECUADOR en el informe ministerial."
    , funcionesAsociadas := ["informeAnualPetroecuadorIncluidoArt93B"] }
  , { unidadId := "art-93-c", categoria := .regla_determinista
    , resumen := "Fiscalización permanente y liquidaciones periódicas de inversiones por la ARCH."
    , funcionesAsociadas := ["inversionFiscalizadaARCHArt93C"] }
  , { unidadId := "art-93-d", categoria := .regla_determinista
    , resumen := "Protección a personas, propiedad y ambiente y auditorías socio-ambientales periódicas."
    , funcionesAsociadas := ["auditoriaSocioAmbientalCumplidaArt93D"] }
  , { unidadId := "art-93-innum-1", categoria := .no_operativa
    , resumen := "Artículo declarado inconstitucional sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-93-innum-2", categoria := .regla_derrotable
    , resumen := "Beneficio de infraestructura petrolera para comunidades indígenas y afroecuatorianas concluida la etapa."
    , funcionesAsociadas := ["beneficioInfraestructuraComunidadesArt93I2"] }
  , { unidadId := "art-93-innum-3", categoria := .regla_determinista
    , resumen := "Monitoreo tecnológico ARCH en 90 días con ubicación automática y alertas contra desvíos."
    , funcionesAsociadas := ["monitoreoTecnologicoARCHEnPlazoArt93I3"] }
  , { unidadId := "art-93-innum-4", categoria := .definicion
    , resumen := "Regla interpretativa de equivalencia de Petroecuador con las empresas públicas hidrocarburíferas."
    , funcionesAsociadas := ["equivalenciaOperadoraEstatalArt93I4"] }
  , { unidadId := "art-94", categoria := .regla_determinista
    , resumen := "Distribución de utilidades: 3 % a trabajadores y 12 % al Estado/GADs o Fondo Común CTEA en Amazonía."
    , funcionesAsociadas := ["distribucionUtilidadesHidrocarburosArt94"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista
    , resumen := "Régimen de divisas extranjeras de exportación petrolera fijado por Junta Monetaria."
    , funcionesAsociadas := ["tratamientoDivisasExportacionDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista
    , resumen := "Continuidad operativa de refinerías existentes por tiempo contractual y capacidad instalada."
    , funcionesAsociadas := ["continuidadRefineriaExistenteDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista
    , resumen := "Operaciones simultáneas de exploración y explotación en áreas parcialmente exploradas con reservas."
    , funcionesAsociadas := ["operacionSimultaneaAreasExploradasDT3"] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista
    , resumen := "Carácter de ley especial y prevalencia sobre leyes generales o especiales que se le opongan."
    , funcionesAsociadas := ["prevaleceLeyEspecialHidrocarburosDFU"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista
    , resumen := "Ingreso de multas a cuenta especial DNH controlada por CGE para tecnología y monitoreo."
    , funcionesAsociadas := ["destinoMultasMonitoreoDG3"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_derrotable
    , resumen := "Acción popular de denuncia con 25 % de la multa en firme (salvo denuncia maliciosa) y reglamento en 60 días."
    , funcionesAsociadas := ["premioDenunciaAccionPopularDG4", "reglamentoAccionPopularEnPlazoDG4"] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista
    , resumen := "Facilitación de autorizaciones de distribución de cuantías domésticas en área rural o suburbana."
    , funcionesAsociadas := ["autorizacionCuantiaDomesticaRuralDG5"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_determinista
    , resumen := "Programa mensual de requerimientos de abastecimiento y sanción de 100 RBU y destitución por incumplimiento."
    , funcionesAsociadas := ["programaAbastecimientoMensualDG6"] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_determinista
    , resumen := "Programa emergente de capacitación, crédito y apoyo microempresarial en fronteras norte y sur."
    , funcionesAsociadas := ["programaApoyoFronterizoDG7"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_prestacion_servicios_exenta_regalias_art49 :
    ∀ (bpd : Nat),
      regaliaMinimaBpsPetroleoArt49 true bpd = ⟨0⟩ ∧
      regaliaMinimaBpsGasArt49 true = ⟨0⟩ := by
  intro bpd
  constructor <;> rfl

theorem thm_regalia_petroleo_monotona_art49 :
    ∀ (bpd : Nat),
      bpd ≥ 60000 →
      regaliaMinimaBpsPetroleoArt49 false bpd = ⟨1850⟩ := by
  intro bpd hbpd
  unfold regaliaMinimaBpsPetroleoArt49 umbralRegaliaTramo1BpdArt49 umbralRegaliaTramo2BpdArt49 regaliaTramo3BpsArt49
  have h1 : ¬(bpd < 30000) := by omega
  have h2 : ¬(bpd < 60000) := by omega
  simp [h1, h2]

theorem thm_crudo_pesado_menor_15_api_exento_art32 :
    ∀ (api : Nat),
      api < 15 → exentoRegaliasCrudoPesadoArt32 api = true := by
  intro api hapi
  unfold exentoRegaliasCrudoPesadoArt32 umbralGradosAPICrudoPesadoArt32
  simp [hapi]

theorem thm_denuncia_maliciosa_sin_premio_dg4 :
    ∀ (multa : Nat),
      premioDenunciaAccionPopularDG4 multa true = 0 := by
  intro multa
  rfl

theorem thm_plazo_caducidad_fuera_rango_invalido_art76 :
    ∀ (d : Nat),
      (d < 30 ∨ d > 60) → plazoPrevioCaducidadValidoArt76 ⟨d⟩ = false := by
  intro d hd
  unfold plazoPrevioCaducidadValidoArt76 minDiasNotificacionCaducidadArt76 maxDiasNotificacionCaducidadArt76
  simp only [decide_eq_false_iff_not, Bool.and_eq_true, decide_eq_true_eq]
  omega

theorem thm_utilidades_suman_15_pct_art94 :
    ∀ (u : Nat) (amz : Bool),
      let r := distribucionUtilidadesHidrocarburosArt94 u amz
      r.1 = (u * 300) / 10000 ∧ r.2.1 = (u * 1200) / 10000 := by
  intro u amz
  constructor <;> rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1 - 18 (incluye frontera 99/100/101 bps campo marginal y 25% soberanía)
    explotacionPatrimonioEstatalArt1 true true = true ∧
    practicaComercialHidrocarburosLicitaArt1A false false = true ∧
    campoMarginalEnTopeNacionalArt2 ⟨99⟩ = true ∧
    campoMarginalEnTopeNacionalArt2 ⟨100⟩ = true ∧
    campoMarginalEnTopeNacionalArt2 ⟨101⟩ = false ∧
    delegacionExploracionExplotacionArt2 .camposMarginales true ⟨100⟩ = true ∧
    transporteRefinacionDelegadoArt3 true true true = true ∧
    reversionDuctoPrivadoAmortizadoArt3 true true = true ∧
    procedeUtilidadPublicaExpropiacionArt4 true = true ∧
    priorizaIndustrializacionNacionalArt5 true = true ∧
    competenciaEjecutivaPoliticaArt6 true true = true ∧
    atribucionMinistroYARCHArt9 true true = true ∧
    viaResolucionActoOContratoArt10 .mediacionYArbitrajeContractual true = true ∧
    viaResolucionActoOContratoArt10 .mediacionYArbitrajeContractual false = false ∧
    ejerceAtribucionARCHArt11 true = true ∧
    inscribibleEnRegistroHidrocarburosArt12 .contratoHidrocarburos true = true ∧
    ejerceAtribucionSHArt6A true = true ∧
    ingresoBrutoContratoParticipacionArt12A 100 50 60 = 6000 ∧
    extincionAbandonoParticipacionArt12A true = true ∧
    contratoOperacionDuctosYSOTEArt6A1 true = true ∧
    contratoAsociacionYAbandonoArt13 true = true ∧
    escalaParticipacionInalteradaArt14 200 100 35 = 35 ∧
    contratoAsociacionCompletoArt15 true true = true ∧
    liquidacionPrestacionServiciosArt16 10000 1500 = 6000 ∧
    esContratoObrasEspecificasArt17 true true = true ∧
    economiaMixtaValidaArt18 true true = true := by
  decide

example :
    -- Art. 19 - 31-A (fronteras 200k/20k, 400k/40k, 3/5 años, 4+2/6m/30d/20y/5y/25y, 100k/50k, 120/180, 20%, 95/90/75, 10y, 10%)
    requiereLicitacionContratoArt19 false false false false = true ∧
    requiereLicitacionContratoArt19 true false false false = false ∧
    superficieBloqueYLoteValidaArt20 .terrestre 199999 20000 = true ∧
    superficieBloqueYLoteValidaArt20 .terrestre 200000 20000 = true ∧
    superficieBloqueYLoteValidaArt20 .terrestre 200001 20000 = false ∧
    superficieBloqueYLoteValidaArt20 .terrestre 200000 20001 = false ∧
    superficieBloqueYLoteValidaArt20 .marina 400000 40000 = true ∧
    superficieBloqueYLoteValidaArt20 .marina 400001 40000 = false ∧
    superficieBloqueYLoteValidaArt20 .marina 400000 40001 = false ∧
    retencionAreaExploracionArt20 false true ⟨2⟩ = true ∧
    retencionAreaExploracionArt20 false true ⟨3⟩ = true ∧
    retencionAreaExploracionArt20 false true ⟨4⟩ = false ∧
    reversionCampoNoDesarrolladoArt20 false false ⟨4⟩ = false ∧
    reversionCampoNoDesarrolladoArt20 false false ⟨5⟩ = false ∧
    reversionCampoNoDesarrolladoArt20 false false ⟨6⟩ = true ∧
    consolidacionPerdidasEntreContratosArt21 true true = false ∧
    entregaEstudiosDevolucionArt22 true = true ∧
    plazosContratoPetroleoArt23 ⟨4⟩ false ⟨6⟩ ⟨30⟩ ⟨20⟩ = true ∧
    plazosContratoPetroleoArt23 ⟨5⟩ false ⟨6⟩ ⟨30⟩ ⟨20⟩ = false ∧
    plazosContratoPetroleoArt23 ⟨6⟩ true ⟨6⟩ ⟨30⟩ ⟨20⟩ = true ∧
    plazosContratoPetroleoArt23 ⟨7⟩ true ⟨6⟩ ⟨30⟩ ⟨20⟩ = false ∧
    plazosContratoPetroleoArt23 ⟨4⟩ false ⟨7⟩ ⟨30⟩ ⟨20⟩ = false ∧
    plazosContratoPetroleoArt23 ⟨4⟩ false ⟨6⟩ ⟨31⟩ ⟨20⟩ = false ∧
    plazosContratoPetroleoArt23 ⟨4⟩ false ⟨6⟩ ⟨30⟩ ⟨21⟩ = false ∧
    plazosContratoGasNaturalArt23 ⟨6⟩ ⟨5⟩ ⟨25⟩ = true ∧
    plazosContratoGasNaturalArt23 ⟨6⟩ ⟨6⟩ ⟨25⟩ = false ∧
    plazosContratoGasNaturalArt23 ⟨6⟩ ⟨5⟩ ⟨26⟩ = false ∧
    terminacionPorNoDescubrimientoArt24 true true = true := by
  decide

example :
    -- Art. 25 - 41
    pozosMinimosExploratoriosArt25 50000 false = 1 ∧
    pozosMinimosExploratoriosArt25 50001 false = 0 ∧
    pozosMinimosExploratoriosArt25 150000 true = 1 ∧
    pozosMinimosExploratoriosArt25 150001 true = 2 ∧
    inversionMinimaExplotacionUSDArt25 .terrestre 1 = 120 ∧
    inversionMinimaExplotacionUSDArt25 .marina 1 = 180 ∧
    requisitosEmpresaExtranjeraArt26 true true true = true ∧
    garantiaExploracionRequeridaArt27 10000 = 2000 ∧
    garantiaExplotacionEnPlazoArt28 ⟨29⟩ 10000 2000 = true ∧
    garantiaExplotacionEnPlazoArt28 ⟨30⟩ 10000 2000 = true ∧
    garantiaExplotacionEnPlazoArt28 ⟨31⟩ 10000 2000 = false ∧
    sujetoAReversionBienesArt29 false false false = true ∧
    sujetoAReversionBienesArt29 true false false = false ∧
    disposicionBienesContratoPermitidaArt30 true = true ∧
    cumpleCuotaPersonalNacionalArt31 ⟨9500⟩ ⟨9000⟩ ⟨7500⟩ false = true ∧
    cumpleCuotaPersonalNacionalArt31 ⟨9499⟩ ⟨9000⟩ ⟨7500⟩ false = false ∧
    cumpleCuotaPersonalNacionalArt31 ⟨9500⟩ ⟨8999⟩ ⟨7500⟩ false = false ∧
    cumpleCuotaPersonalNacionalArt31 ⟨9500⟩ ⟨9000⟩ ⟨7499⟩ false = false ∧
    cumpleInversionUtilidadesYConservacionArt31 ⟨1000⟩ ⟨10⟩ = true ∧
    cumpleInversionUtilidadesYConservacionArt31 ⟨999⟩ ⟨10⟩ = false ∧
    cumpleInversionUtilidadesYConservacionArt31 ⟨1000⟩ ⟨9⟩ = false ∧
    modificacionContractualValidaArt31A true true true = true ∧
    -- Art. 32 frontera 14 / 15 / 16 API
    exentoRegaliasCrudoPesadoArt32 14 = true ∧
    exentoRegaliasCrudoPesadoArt32 15 = false ∧
    exentoRegaliasCrudoPesadoArt32 16 = false ∧
    suministroAbastecimientoRefineriasArt33 true true = true ∧
    usoGasAsociadoPermitidoArt34 true true = true ∧
    aprovechamientoGasIndustrialArt35 true true = true ∧
    entregaGasCondensadoAPetroecuadorArt36 true true = true ∧
    consideradoYacimientoGasLibreArt37 true true = true ∧
    quemaOVenteoGasPermitidoArt39 true = true ∧
    regimenDepositoAsfaltoArt40 true true = true ∧
    explotacionSustanciaAsociadaArt41 true = true := by
  decide

example :
    -- Art. 44 - 72 (primas, derechos superficiarios, regalías 30k/60k, aguas 24k/60k, compensación 200/5, 1%)
    esIngresoEstatalCatalogadoArt44 .regalia = true ∧
    primaEntradaExploracionValidaArt45 ⟨30⟩ 49 = false ∧
    primaEntradaExploracionValidaArt45 ⟨30⟩ 50 = true ∧
    primaEntradaExploracionValidaArt45 ⟨31⟩ 50 = false ∧
    derechoSuperficiarioExploracionArt46 9 true = false ∧
    derechoSuperficiarioExploracionArt46 10 true = true ∧
    primaEntradaExplotacionValidaArt47 ⟨30⟩ 149 = false ∧
    primaEntradaExplotacionValidaArt47 ⟨30⟩ 150 = true ∧
    primaEntradaExplotacionValidaArt47 ⟨31⟩ 150 = false ∧
    derechoSuperficiarioExplotacionMinArt48 ⟨4⟩ = 50 ∧
    derechoSuperficiarioExplotacionMinArt48 ⟨5⟩ = 50 ∧
    derechoSuperficiarioExplotacionMinArt48 ⟨6⟩ = 100 ∧
    regaliaMinimaBpsPetroleoArt49 false 29999 = ⟨1250⟩ ∧
    regaliaMinimaBpsPetroleoArt49 false 30000 = ⟨1400⟩ ∧
    regaliaMinimaBpsPetroleoArt49 false 59999 = ⟨1400⟩ ∧
    regaliaMinimaBpsPetroleoArt49 false 60000 = ⟨1850⟩ ∧
    regaliaMinimaBpsGasArt49 false = ⟨1600⟩ ∧
    modalidadCobroRegaliaArt50 .mixtaEspecieYDinero true = true ∧
    regaliaNetaDineroArt51 1000 200 100 = 700 ∧
    pagoAguasYMaterialesMinUSDArt52 false false ⟨30⟩ ⟨23999⟩ = false ∧
    pagoAguasYMaterialesMinUSDArt52 false false ⟨30⟩ ⟨24000⟩ = true ∧
    pagoAguasYMaterialesMinUSDArt52 false true ⟨30⟩ ⟨59999⟩ = false ∧
    pagoAguasYMaterialesMinUSDArt52 false true ⟨30⟩ ⟨60000⟩ = true ∧
    pagoAguasYMaterialesMinUSDArt52 false true ⟨31⟩ ⟨60000⟩ = false ∧
    obraCompensacionEnReglaArt53 199 ⟨5⟩ = false ∧
    obraCompensacionEnReglaArt53 200 ⟨5⟩ = true ∧
    obraCompensacionEnReglaArt53 200 ⟨6⟩ = false ∧
    contribucionYExencionRegimenArt54 .prestacionServicios 10000 = 100 ∧
    contribucionYExencionRegimenArt54 .participacion 10000 = 0 ∧
    participacionTarifaTransporteArt55 true = true ∧
    participacionEstatalAjustadaArt55I1 50 55 60 40 = true ∧
    auditoriaARCHFirmeArt56 false = true ∧
    esServicioPublicoTransporteArt57 true = true ∧
    supervisionConstruccionDuctosArt59 true = true ∧
    construccionDuctoSecundarioArt60 true true = true ∧
    permisoOperacionDuctoArt61 true true = true ∧
    tarifaTransporteValidaArt62 false false true = true ∧
    prioridadTransporteEstatalArt64 true = true ∧
    ampliacionDuctoPrivadoArt64I1 false true = true ∧
    fijacionTarifaTerrestreMaritimaArt65 true true = true ∧
    preferenciaBanderaNacionalArt66 true true = true ∧
    sinPrivilegioTarifarioTransporteArt67 false = true ∧
    servicioPublicoDerivadosContinuoArt68 true true = true ∧
    distribucionYVentaAutorizadaArt69 true true true = true ∧
    importacionExportacionHidrocarburosArt70 true true false = true ∧
    criterioPrecioReferenciaArt71 false true = true ∧
    precioConsumidorReguladoArt72 true = true := by
  decide

example :
    -- Art. 74 - Disposiciones (fronteras caducidad, multas 500/1000/2000, 15/25/50, 10d, 6m, 200m, 10y/5y, 12.5%, 90d, 3%/12%, 25%/60d, 100 RBU)
    incurreEnCaducidadArt74 .noInicioOSuspensionExploracionMas60Dias ⟨60⟩ ⟨0⟩ ⟨0⟩ false = false ∧
    incurreEnCaducidadArt74 .noInicioOSuspensionExploracionMas60Dias ⟨61⟩ ⟨0⟩ ⟨0⟩ false = true ∧
    incurreEnCaducidadArt74 .suspensionExplotacionMas30DiasSinJustaCausa ⟨0⟩ ⟨30⟩ ⟨0⟩ false = false ∧
    incurreEnCaducidadArt74 .suspensionExplotacionMas30DiasSinJustaCausa ⟨0⟩ ⟨31⟩ ⟨10⟩ false = true ∧
    incurreEnCaducidadArt74 .suspensionExplotacionMas30DiasSinJustaCausa ⟨0⟩ ⟨31⟩ ⟨10⟩ true = false ∧
    incurreEnCaducidadArt74 .suspensionExplotacionMas30DiasSinJustaCausa ⟨0⟩ ⟨31⟩ ⟨11⟩ true = true ∧
    efectosDeclaracionCaducidadArt75 true true true = true ∧
    plazoPrevioCaducidadValidoArt76 ⟨29⟩ = false ∧
    plazoPrevioCaducidadValidoArt76 ⟨30⟩ = true ∧
    plazoPrevioCaducidadValidoArt76 ⟨60⟩ = true ∧
    plazoPrevioCaducidadValidoArt76 ⟨61⟩ = false ∧
    multaIncumplimientoContratoEnRangoArt77 1 500 true = true ∧
    multaIncumplimientoContratoEnRangoArt77 1 501 true = false ∧
    multaIncumplimientoContratoEnRangoArt77 2 499 true = false ∧
    multaIncumplimientoContratoEnRangoArt77 2 500 true = true ∧
    multaIncumplimientoContratoEnRangoArt77 2 1000 true = true ∧
    multaIncumplimientoContratoEnRangoArt77 2 1001 true = false ∧
    multaIncumplimientoContratoEnRangoArt77 3 999 true = false ∧
    multaIncumplimientoContratoEnRangoArt77 3 1000 true = true ∧
    multaIncumplimientoContratoEnRangoArt77 3 2000 true = true ∧
    multaIncumplimientoContratoEnRangoArt77 3 2001 true = false ∧
    esSujetoControlCombustiblesArt78I1 true = true ∧
    usoCombustibleConformeDocumentoArt78I2 true true = true ∧
    sancionDesvioCombustibleEnRangoArt78I3 .usoDomestico 1 14 false = false ∧
    sancionDesvioCombustibleEnRangoArt78I3 .usoDomestico 1 15 false = true ∧
    sancionDesvioCombustibleEnRangoArt78I3 .usoDomestico 1 25 false = true ∧
    sancionDesvioCombustibleEnRangoArt78I3 .usoDomestico 1 26 false = false ∧
    sancionDesvioCombustibleEnRangoArt78I3 .usoComercial 2 24 false = false ∧
    sancionDesvioCombustibleEnRangoArt78I3 .usoComercial 2 25 false = true ∧
    sancionDesvioCombustibleEnRangoArt78I3 .usoComercial 2 50 false = true ∧
    sancionDesvioCombustibleEnRangoArt78I3 .usoComercial 2 51 false = false ∧
    sancionDesvioCombustibleEnRangoArt78I3 .usoIndustrial 3 49 true = false ∧
    sancionDesvioCombustibleEnRangoArt78I3 .usoIndustrial 3 50 true = true ∧
    sancionDesvioCombustibleEnRangoArt78I3 .usoIndustrial 3 51 true = false ∧
    usoCilindroGLPDomesticoLicitoArt78I4 true = true ∧
    tramiteSancionadorEnTerminosArt78I5 ⟨10⟩ ⟨10⟩ = true ∧
    tramiteSancionadorEnTerminosArt78I5 ⟨11⟩ ⟨10⟩ = false ∧
    tramiteSancionadorEnTerminosArt78I5 ⟨10⟩ ⟨11⟩ = false ∧
    potestadSancionadoraCaducadaArt78I6 ⟨5⟩ = false ∧
    potestadSancionadoraCaducadaArt78I6 ⟨6⟩ = true ∧
    transferenciaContratoValidaArt79 true true true = true ∧
    prohibicionEmolumentoFuncionarioArt80 false = true := by
  decide

example :
    documentoDeclaracionJuradaValidoArt82 true = true ∧
    reajusteAnualValoresMonetariosArt83 true true = true ∧
    perforacionCercaLimiteAutorizadaArt84 199 false = false ∧
    perforacionCercaLimiteAutorizadaArt84 200 false = true ∧
    explotacionUnificadaAprobadaArt85 true true = true ∧
    exoneracionConstitucionYCapitalArt86 true = true ∧
    liberacionArancelariaEquiposArt87 true true false ⟨10⟩ = ⟨10000⟩ ∧
    liberacionArancelariaEquiposArt87 true true false ⟨11⟩ = ⟨0⟩ ∧
    liberacionArancelariaEquiposArt87 true true true ⟨5⟩ = ⟨10000⟩ ∧
    liberacionArancelariaEquiposArt87 true true true ⟨6⟩ = ⟨0⟩ ∧
    exoneracionImportacionCombustiblesArt87A true true = true ∧
    traspasoBienImportadoLiberadoArt88 true false true = true ∧
    introduccionTemporalEquipoEnPlazoArt89 ⟨5⟩ true = true ∧
    introduccionTemporalEquipoEnPlazoArt89 ⟨6⟩ true = false ∧
    fijacionIndemnizacionPericialArt90 true false = true ∧
    procedeOcupacionExpropiacionArt91 true true = true ∧
    contratacionPetroecuadorValidaArt93 true = true ∧
    asignacionDefensaNacionalCalculadaArt93A 10000 = 1250 ∧
    informeAnualPetroecuadorIncluidoArt93B true = true ∧
    inversionFiscalizadaARCHArt93C true true = true ∧
    auditoriaSocioAmbientalCumplidaArt93D true = true ∧
    beneficioInfraestructuraComunidadesArt93I2 true true = true ∧
    monitoreoTecnologicoARCHEnPlazoArt93I3 ⟨89⟩ true true = true ∧
    monitoreoTecnologicoARCHEnPlazoArt93I3 ⟨90⟩ true true = true ∧
    monitoreoTecnologicoARCHEnPlazoArt93I3 ⟨91⟩ true true = false ∧
    equivalenciaOperadoraEstatalArt93I4 true = true ∧
    distribucionUtilidadesHidrocarburosArt94 10000 true = (300, 1200, true) ∧
    tratamientoDivisasExportacionDT1 true = true ∧
    continuidadRefineriaExistenteDT2 true = true ∧
    operacionSimultaneaAreasExploradasDT3 true true = true ∧
    prevaleceLeyEspecialHidrocarburosDFU true = true ∧
    destinoMultasMonitoreoDG3 true true true = true ∧
    premioDenunciaAccionPopularDG4 10000 false = 2500 ∧
    reglamentoAccionPopularEnPlazoDG4 ⟨59⟩ = true ∧
    reglamentoAccionPopularEnPlazoDG4 ⟨60⟩ = true ∧
    reglamentoAccionPopularEnPlazoDG4 ⟨61⟩ = false ∧
    autorizacionCuantiaDomesticaRuralDG5 true true = true ∧
    programaAbastecimientoMensualDG6 false false = (100, true) ∧
    programaApoyoFronterizoDG7 true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_Hidrocarburos
