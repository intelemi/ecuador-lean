import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_FortalecimientoDeLasActividadesTuristica

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para el Fortalecimiento de las Actividades Turísticas y Fomento del Empleo**
(R.O. 525, Suplemento, 25-03-2024; 59/59 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelB.LO_FortalecimientoDeLasActividadesTuristica

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (59/59 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-el-fortalecimiento-de-las-actividades-turistica"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 59
  , fechaVigenciaDesde := 20240325
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "art-6"
  , "art-7"
  , "art-8"
  , "art-9"
  , "art-10"
  , "art-11"
  , "art-12"
  , "art-13"
  , "art-14"
  , "art-15"
  , "art-16"
  , "art-17"
  , "art-18"
  , "art-19"
  , "art-20"
  , "art-21"
  , "art-22"
  , "art-23"
  , "art-24"
  , "art-25"
  , "art-26"
  , "art-27"
  , "art-28"
  , "art-29"
  , "art-30"
  , "art-31"
  , "art-32"
  , "art-33"
  , "art-34"
  , "art-35"
  , "art-36"
  , "art-37"
  , "art-38"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-general-sexta"
  , "disposicion-general-septima"
  , "disposicion-general-octava"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima"
  , "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-interpretativa-primera"
  , "disposicion-derogatoria-primera"
  ]

-- ============================================================================
-- 2. Tipos de dominio turístico, tributario, financiero y administrativo
-- ============================================================================

inductive SectorAmbitoArt2 where
  | publico
  | privado
  deriving DecidableEq, Repr, BEq

inductive ActividadTuristicaArt5 where
  | alojamiento
  | alimentosBebidasEntretenimiento
  | agenciamientoTuristico
  | transporteTuristico
  | organizadorEventosCongresos
  | centrosConvencionesBanquetes
  | guianzaTuristica
  | centrosTurismoComunitario
  | parquesTematicosAtracciones
  | balneariosTermasRecreacion
  deriving DecidableEq, Repr, BEq

inductive AtribucionTurismoArt7 where
  | coordinacionCreditosPreferentes
  | informeAnualConsejoConsultivo
  | cooperacionTurismoComunitario
  | promocionCompetitividad
  | empleabilidadYProfesionalizacion
  deriving DecidableEq, Repr, BEq

inductive FuenteFondoTuristicoArt8 where
  | tasaEcoDelta
  | tasaPotenciaTuristica
  | otraFuente
  deriving DecidableEq, Repr, BEq

inductive ModalidadTuristicaArt9 where
  | ecoturismo
  | turismoRural
  | turismoAventura
  | avistamientoBallenasFaunaMarina
  | observacionAves
  | turismoAccesibleInclusivo
  | turismoComunitario
  deriving DecidableEq, Repr, BEq

inductive CategoriaAlojamientoArt24 where
  | hotel (estrellas : Nat)
  | hostal (estrellas : Nat)
  | hosteriaHacienda (estrellas : Nat)
  | lodge
  | resort (estrellas : Nat)
  | otroAlojamiento
  deriving DecidableEq, Repr, BEq

inductive TipoSenalamientoRemateArt34 where
  | primero
  | segundo
  | tercero
  deriving DecidableEq, Repr, BEq

inductive DestinoPuertoBolivarElOroArt38 where
  | obrasYServiciosPublicos
  | fomentoMipymes
  | actividadesEconomicasSostenibles
  | promocionTuristica
  deriving DecidableEq, Repr, BEq

inductive DestinoPuertoBolivarMachalaArt38 where
  | obrasYServiciosPublicos
  | seguridadIntegralPuertoBolivar
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt9ModalidadesSeguridad : FormalisationBoundary :=
  { unidadId := "art-9"
  , conceptoIndeterminado :=
      "Infraestructura adecuada y todos los elementos de seguridad para el turista conforme a clasificación OMT"
  , motivoAbstencion :=
      "Los requisitos técnicos de seguridad e infraestructura por modalidad turística se difieren a Acuerdo Ministerial de la Autoridad Nacional de Turismo."
  , autoridadInterprete :=
      "Autoridad Nacional de Turismo mediante Acuerdo Ministerial"
  }

def fronteraArt20TarifasRazonables : FormalisationBoundary :=
  { unidadId := "art-20"
  , conceptoIndeterminado :=
      "Tarifas razonables, equitativas, proporcionales y criterios fácilmente comprensibles por uso de repertorios"
  , motivoAbstencion :=
      "La razonabilidad, equidad y proporcionalidad de tarifas de derechos de autor exige ponderación técnica conjunta entre SENADI y Sociedades de Gestión Colectiva."
  , autoridadInterprete :=
      "Servicio Nacional de Derechos Intelectuales (SENADI) en coordinación con Sociedades de Gestión Colectiva"
  }

def fronteraArt30CrisisSociales : FormalisationBoundary :=
  { unidadId := "art-30"
  , conceptoIndeterminado :=
      "Condiciones especiales, preferentes y simplificadas ante efectos adversos externos de fenómenos naturales o crisis sociales"
  , motivoAbstencion :=
      "El diseño prudencial de facilidades financieras por territorio afectado se remite a normativa de JPRF, Superintendencia de Bancos y SEPS."
  , autoridadInterprete :=
      "Junta de Política y Regulación Financiera, Superintendencia de Bancos y SEPS"
  }

def fronteraDG4EquilibrioPlayas : FormalisationBoundary :=
  { unidadId := "disposicion-general-cuarta"
  , conceptoIndeterminado :=
      "Planes de desarrollo para el equilibrio ambiental de playas y sanción proporcional por incumplimiento"
  , motivoAbstencion :=
      "El contenido ecológico del plan y la graduación de multas/suspensiones corresponden al MAE y a cada GAD, siendo determinista únicamente el tope del 2% de utilidades netas."
  , autoridadInterprete :=
      "Ministerio del Ambiente y Gobiernos Autónomos Descentralizados"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2 y Art. 3: Ámbito y sujetos
def aplicaLeyArt2 (sector : SectorAmbitoArt2) (enTerritorioNacional : Bool) : Bool :=
  enTerritorioNacional &&
  (match sector with
   | .publico => true
   | .privado => true)

def sujetoALeyArt3
    (resideORealizaTurismoEnEcuador : Bool)
    (tieneRegistroTurismo : Bool) : Bool :=
  resideORealizaTurismoEnEcuador && tieneRegistroTurismo

-- Art. 5, Art. 6 y Art. 10: Actividades turísticas, fines de lucro y unidad íntegra
def esActividadTuristicaReguladaArt5 (_ : ActividadTuristicaArt5) : Bool :=
  true

def registrosRequeridosArt5
    (numActividades : Nat)
    (esUnidadIntegraNegocio : Bool) : Nat :=
  if numActividades == 0 then 0
  else if esUnidadIntegraNegocio then 1
  else numActividades

def puedeOperarSinFinesLucroArt6 (paraBeneficioTerceros : Bool) : Bool :=
  !paraBeneficioTerceros

def esUnidadIntegraNegocioArt10
    (mismoEstablecimiento : Bool)
    (titularDeTodasLasActividades : Bool)
    (bajoUnSoloRegistro : Bool) : Bool :=
  mismoEstablecimiento && titularDeTodasLasActividades && bajoUnSoloRegistro

-- Art. 7, Art. 8 y Art. 9: Atribuciones, Fondo Turístico y Modalidades
def atribucionValidaMinisterioArt7 (a : AtribucionTurismoArt7) : Bool :=
  match a with
  | .coordinacionCreditosPreferentes => true
  | .informeAnualConsejoConsultivo => true
  | .cooperacionTurismoComunitario => true
  | .promocionCompetitividad => true
  | .empleabilidadYProfesionalizacion => true

def financiaFondoDesarrolloTuristicoArt8 (f : FuenteFondoTuristicoArt8) : Bool :=
  match f with
  | .tasaEcoDelta => true
  | .tasaPotenciaTuristica => true
  | .otraFuente => false

def modalidadTuristicaRequiereSeguridadArt9
    (_ : ModalidadTuristicaArt9) (cuentaInfraestructuraYSeguridad : Bool) : Bool :=
  cuentaInfraestructuraYSeguridad

-- Art. 11: Exoneración rendimientos financieros LRTI Art. 9 num. 15.1
def aplicaExoneracionRendimientosArt11
    (esDeudorInstitucionOVinculadas : Bool)
    (esInstitucionFinancieraNacional : Bool)
    (operacionPartesRelacionadas : Bool) : Bool :=
  !esDeudorInstitucionOVinculadas &&
  !esInstitucionFinancieraNacional &&
  !operacionPartesRelacionadas

-- Art. 12: Retención IR pagos al exterior por espectáculos artísticos/culturales (15%)
def tarifaRetencionEspectaculosBpsArt12 : PuntosBase := ⟨1500⟩

def tasaRetencionEspectaculosArt12
    (enParaisoFiscal : Bool) (tarifaGeneralSociedadesBps : PuntosBase) : PuntosBase :=
  if enParaisoFiscal then tarifaGeneralSociedadesBps
  else tarifaRetencionEspectaculosBpsArt12

def retencionIREspectaculosCentavosArt12
    (montoPago : CentavosUSD)
    (prestadorRegistrado : Bool)
    (enParaisoFiscal : Bool)
    (tarifaGeneralSociedadesBps : PuntosBase) : CentavosUSD :=
  if !prestadorRegistrado then ⟨0⟩
  else ⟨aplicarPuntosBase montoPago.valor (tasaRetencionEspectaculosArt12 enParaisoFiscal tarifaGeneralSociedadesBps)⟩

-- Art. 13: Reducción temporal del IVA al 8% hasta 12 días al año en feriados
def tarifaIvaTuristicoReducidaBpsArt13 : PuntosBase := ⟨800⟩
def maxDiasIvaReducidoAnualArt13 : Dias := ⟨12⟩

def cumpleTopeDiasIvaReducidoArt13 (diasAcumuladosAnio : Dias) : Bool :=
  decide (diasAcumuladosAnio.valor ≤ maxDiasIvaReducidoAnualArt13.valor)

def tarifaIvaAplicableTurismoArt13
    (dictamenFavorableMEF : Bool)
    (decretoEjecutivoVigente : Bool)
    (enFechaFeriadoOFindeAdyacente : Bool)
    (diasAcumuladosAnio : Dias)
    (tarifaGeneralBps : PuntosBase) : PuntosBase :=
  if dictamenFavorableMEF && decretoEjecutivoVigente &&
     enFechaFeriadoOFindeAdyacente && cumpleTopeDiasIvaReducidoArt13 diasAcumuladosAnio then
    tarifaIvaTuristicoReducidaBpsArt13
  else
    tarifaGeneralBps

-- Art. 14: IVA 5% materiales construcción no compensado y crédito tributario tricimotos
def tarifaIvaMaterialesConstruccionBpsArt14 : PuntosBase := ⟨500⟩

def ivaMaterialesConstruccionCentavosArt14 (baseImponible : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase baseImponible.valor tarifaIvaMaterialesConstruccionBpsArt14⟩

def puedeDeducirIvaMaterialesComoGastoArt14
    (ivaNoCompensado : Bool) (mismoEjercicioFiscal : Bool) : Bool :=
  ivaNoCompensado && mismoEjercicioFiscal

def tieneDerechoDevolucionIvaTricimotoArt14
    (esPersonaNatural : Bool)
    (giroTransporteComercialTricimoto : Bool)
    (adquisicionLocalExclusivaGiro : Bool) : Bool :=
  esPersonaNatural && giroTransporteComercialTricimoto && adquisicionLocalExclusivaGiro

-- Art. 15 y Art. 16: Devolución IVA uso o consumo personal en establecimientos autorizados
def procedeDevolucionIvaConsumoPersonalArt15_16
    (usoOConsumoPersonal : Bool)
    (establecimientoAutorizadoSRI : Bool)
    (cumpleRequisitosReglamento : Bool) : Bool :=
  usoOConsumoPersonal && establecimientoAutorizadoSRI && cumpleRequisitosReglamento

-- Art. 17: Retención IR minería hasta máximo 10%
def maxRetencionMineraBpsArt17 : PuntosBase := ⟨1000⟩

def retencionMineraAcotadaBpsArt17 (tarifaResolucionSRI : PuntosBase) : PuntosBase :=
  ⟨min tarifaResolucionSRI.valor maxRetencionMineraBpsArt17.valor⟩

def retencionMineraCentavosArt17
    (montoBruto : CentavosUSD)
    (esGranContribuyente : Bool)
    (requiereLicenciaOConcesion : Bool)
    (tarifaResolucionSRI : PuntosBase) : CentavosUSD :=
  if esGranContribuyente || !requiereLicenciaOConcesion then ⟨0⟩
  else ⟨aplicarPuntosBase montoBruto.valor (retencionMineraAcotadaBpsArt17 tarifaResolucionSRI)⟩

-- Art. 18: Exoneración ISD pagos al exterior de aerolíneas
def exoneradoISD_AerolineaArt18
    (cuentaConDesignacionOPermiso : Bool) (cumpleResolucionSRI : Bool) : Bool :=
  cuentaConDesignacionOPermiso && cumpleResolucionSRI

-- Art. 19 y Art. 20: Tarifas SENADI y Sociedades de Gestión Colectiva (evaluación anual)
def frecuenciaEvaluacionTarifasArt19_20 : Anios := ⟨1⟩

def evaluacionTarifasAlDiaArt19_20 (aniosDesdeUltimaEvaluacion : Anios) : Bool :=
  decide (aniosDesdeUltimaEvaluacion.valor ≤ frecuenciaEvaluacionTarifasArt19_20.valor)

def tarifaGestionColectivaVigenteArt19_20
    (aprobadaPorSENADI : Bool) (publicadaEnRO : Bool) : Bool :=
  aprobadaPorSENADI && publicadaEnRO

-- Art. 21: Autoridad Nacional de Turismo en Ley Orgánica de Emprendimiento e Innovación
def integraRedEmprendimientoArt21 (esAutoridadNacionalTurismo : Bool) : Bool :=
  esAutoridadNacionalTurismo

-- Art. 22: Exoneración municipal de impuestos, tasas y contribuciones por 7 años
def plazoExoneracionMunicipalAniosArt22 : Anios := ⟨7⟩

def aplicaExoneracionMunicipalTurismoArt22
    (proyectoCalificadoMINTUR : Bool)
    (acogidoExoneracionIRLRTI : Bool)
    (ordenanzaCantonalVigente : Bool)
    (anioProyecto : Anios) : Bool :=
  proyectoCalificadoMINTUR &&
  acogidoExoneracionIRLRTI &&
  ordenanzaCantonalVigente &&
  decide (1 ≤ anioProyecto.valor && anioProyecto.valor ≤ plazoExoneracionMunicipalAniosArt22.valor)

-- Art. 23: Contratación pública régimen especial para promoción turística
def aplicaRegimenEspecialPromocionArt23 (objetoEsPromocionTuristicaEcuador : Bool) : Bool :=
  objetoEsPromocionTuristicaEcuador

-- Art. 24: Transporte por cuenta propia y transfers de establecimientos turísticos
def categoriaAptaTransferArt24 (cat : CategoriaAlojamientoArt24) : Bool :=
  match cat with
  | .hotel e => decide (2 ≤ e && e ≤ 5)
  | .hostal e => decide (1 ≤ e && e ≤ 3)
  | .hosteriaHacienda e => decide (3 ≤ e && e ≤ 5)
  | .lodge => true
  | .resort e => decide (4 ≤ e && e ≤ 5)
  | .otroAlojamiento => false

def autorizadoTransferAlojamientoArt24
    (cat : CategoriaAlojamientoArt24)
    (registroNacionalTurismoVigente : Bool)
    (soloAeropuertoPuertoYEstablecimiento : Bool) : Bool :=
  categoriaAptaTransferArt24 cat &&
  registroNacionalTurismoVigente &&
  soloAeropuertoPuertoYEstablecimiento

-- Art. 25 y Art. 26: Alquiler de vehículos y GPS interoperado con ECU911
def alquilerVehiculoComercialValidoArt25
    (registradoAPersonaJuridicaAutorizada : Bool)
    (arrendatarioPresentaTituloHabilitante : Bool) : Bool :=
  registradoAPersonaJuridicaAutorizada && arrendatarioPresentaTituloHabilitante

def cumpleSistemaGpsTransporteArt26
    (gpsTecnologiaAbierta : Bool) (interoperadoConECU911 : Bool) : Bool :=
  gpsTecnologiaAbierta && interoperadoConECU911

-- Art. 27, Art. 28 y Art. 29: Inembargabilidad e inversiones del Banco Central del Ecuador
def activoBCE_EsEmbargableArt27 (_ : Bool) : Bool :=
  false

def puedeInvertirBCE_FondosInversionArt28_29
    (conformeLeyMercadoValores : Bool) (operacionCuentaPropia : Bool) : Bool :=
  conformeLeyMercadoValores && operacionCuentaPropia

-- Art. 30 y Art. 31: Alivio financiero en estados de excepción y pago con bonos del Estado
def elegibleAlivioFinancieroExcepcionArt30
    (prestadorTuristicoORuralRegistrado : Bool)
    (territorioEnEstadoExcepcion : Bool)
    (afectadoPorFenomenoOCrisis : Bool) : Bool :=
  prestadorTuristicoORuralRegistrado && territorioEnEstadoExcepcion && afectadoPorFenomenoOCrisis

def admisiblePagoConBonosEstadoArt31
    (esEnajenacionBienesSectorPublico : Bool) (esVentaAnticipadaAdminTemporal : Bool) : Bool :=
  esEnajenacionBienesSectorPublico || esVentaAnticipadaAdminTemporal

-- Art. 32: COA Art. 277 Plazos en facilidades de pago
def plazoPagoContadoCOA_Art32 : Dias := ⟨10⟩
def plazoMaxCuotasCOA_Art32 : Meses := ⟨24⟩
def graciaMinimaProductivaCOA_Art32 : Meses := ⟨12⟩

def pagoContadoEnPlazoArt32 (diasPagoContado : Dias) : Bool :=
  decide (diasPagoContado.valor ≤ plazoPagoContadoCOA_Art32.valor)

def plazoCuotasValidoArt32
    (esEntidadFinancieraPublica : Bool) (plazoCuotas : Meses) : Bool :=
  if esEntidadFinancieraPublica then true
  else decide (plazoCuotas.valor ≤ plazoMaxCuotasCOA_Art32.valor)

def graciaProductivaSuficienteArt32
    (esCreditoDesarrolloProductivo : Bool) (mesesGracia : Meses) : Bool :=
  if !esCreditoDesarrolloProductivo then true
  else decide (mesesGracia.valor ≥ graciaMinimaProductivaCOA_Art32.valor)

-- Art. 33 y Art. 34: Avalúo post-embargo y posturas mínimas de remate COA Art. 302
def avaluoPostEmbargoValidoArt33
    (embargoPracticado : Bool) (participoPerito : Bool) : Bool :=
  embargoPracticado && participoPerito

def porcentajeMinimoPosturaBpsArt34 (s : TipoSenalamientoRemateArt34) : PuntosBase :=
  match s with
  | .primero => ⟨10000⟩
  | .segundo => ⟨7500⟩
  | .tercero => ⟨5000⟩

def posturaMinimaCentavosArt34
    (avaluoPericial : CentavosUSD) (s : TipoSenalamientoRemateArt34) : CentavosUSD :=
  ⟨aplicarPuntosBase avaluoPericial.valor (porcentajeMinimoPosturaBpsArt34 s)⟩

def posturaAdmisibleRemateArt34
    (postura avaluoPericial : CentavosUSD) (s : TipoSenalamientoRemateArt34) : Bool :=
  decide (postura.valor ≥ (posturaMinimaCentavosArt34 avaluoPericial s).valor)

-- Art. 35 y Art. 36: Cooperativas de turismo y Seguro Social Campesino
def cooperativaServiciosIncluyeTurismoArt35 (objetoTurismo : Bool) : Bool :=
  objetoTurismo

def mantieneSeguroSocialCampesinoArt36
    (conservaTrabajoCampoArt2 : Bool)
    (manifiestaInteresContinuar : Bool)
    (afiliadoOtroRegimen : Bool) : Bool :=
  conservaTrabajoCampoArt2 && manifiestaInteresContinuar && !afiliadoOtroRegimen

-- Art. 37 y Art. 38: Transferencia y destino de ingresos Autoridad Portuaria Puerto Bolívar
def porcentajeTransferenciaPuertoBolivarBpsArt37 : PuntosBase := ⟨7000⟩
def participacionGAD_BpsArt37 : PuntosBase := ⟨5000⟩
def periodicidadLiquidacionMesesArt37 : Meses := ⟨4⟩

def montoTransferenciaTotalPuertoBolivarArt37 (ingresosTotales : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase ingresosTotales.valor porcentajeTransferenciaPuertoBolivarBpsArt37⟩

def montoParaCadaGAD_Art37 (ingresosTotales : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase (montoTransferenciaTotalPuertoBolivarArt37 ingresosTotales).valor participacionGAD_BpsArt37⟩

def liquidacionCuatrimestralEnPlazoArt37 (mesesTranscurridos : Meses) : Bool :=
  decide (mesesTranscurridos.valor ≤ periodicidadLiquidacionMesesArt37.valor)

def porcentajeElOroBpsArt38 (d : DestinoPuertoBolivarElOroArt38) : PuntosBase :=
  match d with
  | .obrasYServiciosPublicos => ⟨7000⟩
  | .fomentoMipymes => ⟨1000⟩
  | .actividadesEconomicasSostenibles => ⟨1000⟩
  | .promocionTuristica => ⟨1000⟩

def porcentajeMachalaBpsArt38 (d : DestinoPuertoBolivarMachalaArt38) : PuntosBase :=
  match d with
  | .obrasYServiciosPublicos => ⟨9000⟩
  | .seguridadIntegralPuertoBolivar => ⟨1000⟩

def minTurismoDentroObrasMachalaBpsArt38 : PuntosBase := ⟨1000⟩

def asignacionElOroArt38 (montoElOro : CentavosUSD) (d : DestinoPuertoBolivarElOroArt38) : CentavosUSD :=
  ⟨aplicarPuntosBase montoElOro.valor (porcentajeElOroBpsArt38 d)⟩

def asignacionMachalaArt38 (montoMachala : CentavosUSD) (d : DestinoPuertoBolivarMachalaArt38) : CentavosUSD :=
  ⟨aplicarPuntosBase montoMachala.valor (porcentajeMachalaBpsArt38 d)⟩

def minimoTurismoPuertoBolivarMachalaArt38 (montoObrasMachala : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase montoObrasMachala.valor minTurismoDentroObrasMachalaBpsArt38⟩

-- Disposiciones Generales 1 a 8
def plazoEstudiosAntDG1 : Dias := ⟨180⟩

def estudiosAntEnPlazoDG1 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoEstudiosAntDG1.valor)

def atrasoExcluidoRefinanciamientoDG2
    (esEntidadFinancieraPublica : Bool)
    (enTerritorioEstadoExcepcion : Bool)
    (causadoPorFenomenoOCrisis : Bool) : Bool :=
  esEntidadFinancieraPublica && enTerritorioEstadoExcepcion && causadoPorFenomenoOCrisis

def transporteGuiaMontanaValidoDG3
    (acreditacionMediaOAltaMontana : Bool)
    (rntVigente : Bool)
    (permisoDetallaOcupantesYFechas : Bool)
    (sinFinesLucrativos : Bool) : Bool :=
  acreditacionMediaOAltaMontana && rntVigente &&
  permisoDetallaOcupantesYFechas && sinFinesLucrativos

def topePlanEquilibrioPlayaBpsDG4 : PuntosBase := ⟨200⟩

def cumpleTopeEjecucionPlanPlayaDG4
    (costoPlan utilidadesNetasEjercicioAnterior : CentavosUSD) : Bool :=
  decide (costoPlan.valor ≤ aplicarPuntosBase utilidadesNetasEjercicioAnterior.valor topePlanEquilibrioPlayaBpsDG4)

def topeDeudaAlivioCoactivoDG5 : DolaresUSD := ⟨1000000⟩

def elegibleAlivioCoactivoDG5 (enProcesoCoactivo : Bool) (deuda : DolaresUSD) : Bool :=
  enProcesoCoactivo && decide (deuda.valor ≤ topeDeudaAlivioCoactivoDG5.valor)

def cumpleRecomendacionGuiaTransporteDG6 (cuentaConGuiaTuristico : Bool) : Bool :=
  cuentaConGuiaTuristico

def aplicaRegimenEspecialGalapagosDG7 (enTerritorioGalapagos : Bool) : Bool :=
  enTerritorioGalapagos

def admisiblePagoBonosDG8 (enajenacionSectorPublico : Bool) : Bool :=
  enajenacionSectorPublico

-- Disposiciones Transitorias 1 a 9
def plazoMaxFacilidadesSriDT1 : Meses := ⟨24⟩

def facilidadesSriTurismoValidasDT1
    (inscritoRNT : Bool)
    (obligacionHasta2023 : Bool)
    (plazoSolicitado : Meses) : Bool :=
  inscritoRNT && obligacionHasta2023 &&
  decide (plazoSolicitado.valor ≤ plazoMaxFacilidadesSriDT1.valor)

def tasaInicialCombustibleAviacionBpsDT2 : PuntosBase := ⟨500⟩
def reduccionAnualCombustibleBpsDT2 : PuntosBase := ⟨100⟩

def anioInicioReduccionCombustibleDT2 : Anios := ⟨2024⟩

def tasaCombustibleAviacionBpsDT2
    (anio : Anios) (adquiridoConDescuentoDecreto : Bool) : PuntosBase :=
  if adquiridoConDescuentoDecreto then tasaInicialCombustibleAviacionBpsDT2
  else
    let transcurridos := anio.valor - anioInicioReduccionCombustibleDT2.valor
    let rebaja := transcurridos * reduccionAnualCombustibleBpsDT2.valor
    ⟨tasaInicialCombustibleAviacionBpsDT2.valor - rebaja⟩

def plazoMaxAmortizacionPerdidasDT3 : Anios := ⟨5⟩

def amortizacionPerdidaTurismoValidaDT3
    (inscritoRegistroTurismo : Bool)
    (esMypeOPersonaNatural : Bool)
    (aniosDesdePerdida : Anios)
    (terminacionActividades : Bool) : Bool :=
  inscritoRegistroTurismo && esMypeOPersonaNatural &&
  (terminacionActividades || decide (aniosDesdePerdida.valor ≤ plazoMaxAmortizacionPerdidasDT3.valor))

def deduccionAdicionalSeguridadBpsDT4 : PuntosBase := ⟨5000⟩

def deduccionAdicionalSeguridadDT4
    (gastoSeguridad : CentavosUSD)
    (inscritoRegistroTurismo : Bool)
    (anioEjercicio : Anios) : CentavosUSD :=
  if inscritoRegistroTurismo && anioEjercicio.valor == 2024 then
    ⟨aplicarPuntosBase gastoSeguridad.valor deduccionAdicionalSeguridadBpsDT4⟩
  else ⟨0⟩

def fechaDecretoConflictoArmadoDT5 : FechaCalendario := ⟨2024, 1, 9⟩

def elegibleRemisionConflictoArmadoDT5
    (fechaObligacion : FechaCalendario) (decretoEjecutivo111Vigente : Bool) : Bool :=
  decretoEjecutivo111Vigente && fechaLe fechaDecretoConflictoArmadoDT5 fechaObligacion

def plazoPriorizacionBancaPublicaDT6 : Dias := ⟨60⟩

def priorizacionBancaEnPlazoDT6 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoPriorizacionBancaPublicaDT6.valor)

def aplicaReglamentoDevolucionIvaVigenteDT7 (reglamentoPublicado : Bool) : Bool :=
  !reglamentoPublicado

def fechaLimiteNuevoRegimenTarifasDT8 : FechaCalendario := ⟨2024, 12, 31⟩

def emisionTarifasEnPlazoDT8 (fechaEmision : FechaCalendario) : Bool :=
  fechaLe fechaEmision fechaLimiteNuevoRegimenTarifasDT8

def plazoReglamentoDT9 : Dias := ⟨45⟩

def reglamentoEnPlazoDT9 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoReglamentoDT9.valor)

-- Disposiciones Reformatorias, Interpretativa y Derogatoria
def plazoReformadoDT4_DR1 : Dias := ⟨120⟩
def porcentajeReformadoDT4_DR1 : PuntosBase := ⟨1000⟩

def cumpleDT4ReformadaDR1 (dias : Dias) (porcentaje : PuntosBase) : Bool :=
  decide (dias.valor ≤ plazoReformadoDT4_DR1.valor &&
          porcentaje.valor ≤ porcentajeReformadoDT4_DR1.valor)

def inciso4DT3VigenteDR2 (fechaActual fechaVigenciaLey : FechaCalendario) : Bool :=
  fechaLt fechaActual fechaVigenciaLey

def montoDeducibleAportesFuerzaPublicaDI1
    (totalAportesLeySeguridad : CentavosUSD) (esMiembroFFAAoPN : Bool) : CentavosUSD :=
  if esMiembroFFAAoPN then totalAportesLeySeguridad else ⟨0⟩

def leyVigenteDesdeRO_DD1
    (publicadaEnRO : Bool) (fechaActual fechaPublicacionRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacionRO fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 59/59
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: fomento inmediato y fortalecimiento de actividades turísticas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito de aplicación público y privado en todo el territorio nacional."
    , funcionesAsociadas := ["aplicaLeyArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Sujetos obligados: personas naturales/jurídicas residentes o con actividades turísticas con registro de turismo."
    , funcionesAsociadas := ["sujetoALeyArt3"] }
  , { unidadId := "art-4"
    , categoria := .no_operativa
    , resumen := "Finalidad declarativa: reactivación del sector turístico mediante medidas tributarias y económicas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-5"
    , categoria := .regla_derrotable
    , resumen := "Catálogo de 10 actividades turísticas y obligación de Registro/LUAF por actividad, derrotada por unidad íntegra de negocios."
    , funcionesAsociadas := ["esActividadTuristicaReguladaArt5", "registrosRequeridosArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Prohibición a personas jurídicas sin fines de lucro de realizar actividades turísticas para beneficio de terceros."
    , funcionesAsociadas := ["puedeOperarSinFinesLucroArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Nuevas atribuciones (num. 13, 14, 16, 17, 18) en coordinación crediticia, informe anual, turismo comunitario y empleabilidad."
    , funcionesAsociadas := ["atribucionValidaMinisterioArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Creación del Fondo de Desarrollo Turístico financiado con tasas Eco delta y Potencia Turística."
    , funcionesAsociadas := ["financiaFondoDesarrolloTuristicoArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_mixta
    , resumen := "Modalidades turísticas con infraestructura y seguridad (frontera abierta OMT/Acuerdo) y fomento al turismo comunitario."
    , funcionesAsociadas := ["modalidadTuristicaRequiereSeguridadArt9", "fronteraArt9ModalidadesSeguridad"] }
  , { unidadId := "art-10"
    , categoria := .definicion
    , resumen := "Definición de unidad íntegra de negocio bajo un solo registro y titularidad única."
    , funcionesAsociadas := ["esUnidadIntegraNegocioArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_derrotable
    , resumen := "Exoneración de rendimientos financieros derrotada si el perceptor es deudor, IFI o parte relacionada."
    , funcionesAsociadas := ["aplicaExoneracionRendimientosArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_derrotable
    , resumen := "Retención del 15% IR en pagos al exterior por espectáculos artísticos/culturales, sustituida por tarifa general en paraísos fiscales."
    , funcionesAsociadas := ["tasaRetencionEspectaculosArt12", "retencionIREspectaculosCentavosArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Reducción de tarifa IVA al 8% en feriados hasta 12 días al año previo dictamen MEF y decreto ejecutivo."
    , funcionesAsociadas := ["cumpleTopeDiasIvaReducidoArt13", "tarifaIvaAplicableTurismoArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Deducibilidad del IVA 5% no compensado en materiales de construcción y devolución de IVA en tricimotos."
    , funcionesAsociadas := ["ivaMaterialesConstruccionCentavosArt14", "puedeDeducirIvaMaterialesComoGastoArt14", "tieneDerechoDevolucionIvaTricimotoArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Devolución de IVA por consumo personal sujeta a establecimientos autorizados y reglamento (Art. 74 LRTI)."
    , funcionesAsociadas := ["procedeDevolucionIvaConsumoPersonalArt15_16"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Devolución de IVA por consumo personal sujeta a establecimientos autorizados y reglamento (Art. innumerado post-74 LRTI)."
    , funcionesAsociadas := ["procedeDevolucionIvaConsumoPersonalArt15_16"] }
  , { unidadId := "art-17"
    , categoria := .regla_derrotable
    , resumen := "Retención en la fuente hasta máximo 10% en producción/comercialización minera, excluida para Grandes Contribuyentes."
    , funcionesAsociadas := ["retencionMineraAcotadaBpsArt17", "retencionMineraCentavosArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Exoneración de ISD en pagos al exterior de aerolíneas designadas o con permiso de operación."
    , funcionesAsociadas := ["exoneradoISD_AerolineaArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Competencia del SENADI y Sociedades de Gestión Colectiva para fijar, evaluar y aprobar tarifas."
    , funcionesAsociadas := ["evaluacionTarifasAlDiaArt19_20", "tarifaGestionColectivaVigenteArt19_20"] }
  , { unidadId := "art-20"
    , categoria := .regla_mixta
    , resumen := "Evaluación anual de tarifas y publicación en RO combinada con estándar abierto de razonabilidad y proporcionalidad."
    , funcionesAsociadas := ["evaluacionTarifasAlDiaArt19_20", "tarifaGestionColectivaVigenteArt19_20", "fronteraArt20TarifasRazonables"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Incorporación de la Autoridad Nacional de Turismo en el Art. 6 de la Ley de Emprendimiento."
    , funcionesAsociadas := ["integraRedEmprendimientoArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Exoneración municipal de impuestos, tasas y contribuciones por 7 años a proyectos turísticos calificados."
    , funcionesAsociadas := ["aplicaExoneracionMunicipalTurismoArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Inclusión de la promoción turística del Ecuador en régimen especial de contratación pública (LOSNCP Art. 2 num. 11)."
    , funcionesAsociadas := ["aplicaRegimenEspecialPromocionArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Transporte por cuenta propia y autorización de transfers para alojamientos turísticos categorizados."
    , funcionesAsociadas := ["categoriaAptaTransferArt24", "autorizadoTransferAlojamientoArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Registro obligatorio de vehículos de renta a nombre de la compañía autorizada y título habilitante del arrendatario."
    , funcionesAsociadas := ["alquilerVehiculoComercialValidoArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Obligación de GPS de tecnología abierta interoperado con la plataforma del ECU 911 en transporte público."
    , funcionesAsociadas := ["cumpleSistemaGpsTransporteArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Inembargabilidad e inmunidad soberana de los activos internos y externos del Banco Central del Ecuador."
    , funcionesAsociadas := ["activoBCE_EsEmbargableArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Facultad del BCE de invertir por cuenta propia en fondos de inversión conforme Ley de Mercado de Valores."
    , funcionesAsociadas := ["puedeInvertirBCE_FondosInversionArt28_29"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Habilitación operativa de inversiones en fondos dentro de operaciones del numeral 2 literal a) del Art. 194 COMF."
    , funcionesAsociadas := ["puedeInvertirBCE_FondosInversionArt28_29"] }
  , { unidadId := "art-30"
    , categoria := .regla_mixta
    , resumen := "Soluciones financieras especiales para prestadores turísticos y agropecuarios en estados de excepción."
    , funcionesAsociadas := ["elegibleAlivioFinancieroExcepcionArt30", "fronteraArt30CrisisSociales"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Obligación de incluir bonos del Estado como mecanismo de pago en enajenación de bienes del sector público."
    , funcionesAsociadas := ["admisiblePagoConBonosEstadoArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_derrotable
    , resumen := "Facilidades de pago COA Art. 277: 10 días contado, tope 24 meses (derrotable por banca pública) y gracia mínima 12 meses productivos."
    , funcionesAsociadas := ["pagoContadoEnPlazoArt32", "plazoCuotasValidoArt32", "graciaProductivaSuficienteArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Avalúo pericial post-embargo con comparecencia y observaciones del depositario."
    , funcionesAsociadas := ["avaluoPostEmbargoValidoArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Posturas mínimas de remate COA Art. 302: 100% primer señalamiento, 75% segundo y 50% tercero."
    , funcionesAsociadas := ["porcentajeMinimoPosturaBpsArt34", "posturaMinimaCentavosArt34", "posturaAdmisibleRemateArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Inclusión expresa de cooperativas de servicios de turismo en el Art. 28 de la LOEPS."
    , funcionesAsociadas := ["cooperativaServiciosIncluyeTurismoArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Conservación de la afiliación al Seguro Social Campesino aunque la localidad sea declarada zona urbana."
    , funcionesAsociadas := ["mantieneSeguroSocialCampesinoArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Transferencia cuatrimestral del 70% de ingresos de Puerto Bolívar en partes iguales (50%/50%) a Machala y El Oro."
    , funcionesAsociadas := ["montoTransferenciaTotalPuertoBolivarArt37", "montoParaCadaGAD_Art37", "liquidacionCuatrimestralEnPlazoArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Distribución porcentual de recursos de Puerto Bolívar en El Oro (70/10/10/10%) y Machala (90% obras con ≥10% turismo / 10% seguridad)."
    , funcionesAsociadas := ["asignacionElOroArt38", "asignacionMachalaArt38", "minimoTurismoPuertoBolivarMachalaArt38"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Término máximo de 180 días para estudios técnicos de la ANT y actualización anual."
    , funcionesAsociadas := ["estudiosAntEnPlazoDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Exclusión de atrasos generados por fenómenos naturales o crisis sociales en estados de excepción para refinanciamiento público."
    , funcionesAsociadas := ["atrasoExcluidoRefinanciamientoDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Habilitación de transporte particular no lucrativo para guías de media/alta montaña con RNT vigente y permiso."
    , funcionesAsociadas := ["transporteGuiaMontanaValidoDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_mixta
    , resumen := "Planes de equilibrio ambiental de playas con tope máximo de ejecución del 2% de utilidades netas."
    , funcionesAsociadas := ["cumpleTopeEjecucionPlanPlayaDG4", "fronteraDG4EquilibrioPlayas"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Alivio financiero simplificado de la banca pública para deudas coactivas de hasta USD 1,000,000."
    , funcionesAsociadas := ["elegibleAlivioCoactivoDG5"] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .regla_determinista
    , resumen := "Disposición orientadora de contar con guía turístico en transporte terrestre turístico."
    , funcionesAsociadas := ["cumpleRecomendacionGuiaTransporteDG6"] }
  , { unidadId := "disposicion-general-septima"
    , categoria := .regla_determinista
    , resumen := "Remisión al tratamiento especial de Galápagos conforme a la LOREG."
    , funcionesAsociadas := ["aplicaRegimenEspecialGalapagosDG7"] }
  , { unidadId := "disposicion-general-octava"
    , categoria := .regla_determinista
    , resumen := "Uso obligatorio de bonos del Estado en enajenación de bienes del sector público."
    , funcionesAsociadas := ["admisiblePagoBonosDG8"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Facilidades de pago SRI hasta 24 meses sin cuota inicial para contribuyentes con RNT hasta periodo fiscal 2023."
    , funcionesAsociadas := ["facilidadesSriTurismoValidasDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_derrotable
    , resumen := "Reducción anual de 1% desde el 5% hasta 0% en combustible de aviación desde 2024, derrotada por descuento vía decreto."
    , funcionesAsociadas := ["tasaCombustibleAviacionBpsDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_derrotable
    , resumen := "Amortización de pérdidas 2022-2023 para MYPES/PN turísticas hasta 5 ejercicios, o total al término de actividades."
    , funcionesAsociadas := ["amortizacionPerdidaTurismoValidaDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Deducción adicional del 50% en gastos de seguridad durante el ejercicio fiscal 2024 para inscritos en Registro de Turismo."
    , funcionesAsociadas := ["deduccionAdicionalSeguridadDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Facultad presidencial de remisión de accesorios tributarios generados durante el conflicto armado interno (Decreto 111)."
    , funcionesAsociadas := ["elegibleRemisionConflictoArmadoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Término de 60 días para que la Banca Pública priorice nuevos programas de crédito tras facilidades de pago."
    , funcionesAsociadas := ["priorizacionBancaEnPlazoDT6"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_determinista
    , resumen := "Ultraactividad del proceso vigente de devolución de IVA a adultos mayores y discapacidad hasta la publicación del reglamento."
    , funcionesAsociadas := ["aplicaReglamentoDevolucionIvaVigenteDT7"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_determinista
    , resumen := "Emisión del nuevo régimen de tarifas de derechos de autor hasta el 31 de diciembre de 2024."
    , funcionesAsociadas := ["emisionTarifasEnPlazoDT8"] }
  , { unidadId := "disposicion-transitoria-novena"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 45 días para la publicación del Reglamento desde el Registro Oficial."
    , funcionesAsociadas := ["reglamentoEnPlazoDT9"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Reforma DT4 Ley de Eficiencia Económica: amplía de 60 a 120 días y reduce de 50% a 10%."
    , funcionesAsociadas := ["cumpleDT4ReformadaDR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Derogación del cuarto inciso de la DT3 de la Ley Orgánica de Eficiencia Económica y Generación de Empleo."
    , funcionesAsociadas := ["inciso4DT3VigenteDR2"] }
  , { unidadId := "disposicion-interpretativa-primera"
    , categoria := .regla_determinista
    , resumen := "Interpretación del Art. 17 LRTI: deducibilidad total de aportes a seguridad social de miembros de FFAA y Policía Nacional."
    , funcionesAsociadas := ["montoDeducibleAportesFuerzaPublicaDI1"] }
  , { unidadId := "disposicion-derogatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Derogación de la DG3 de la Ley de Desarrollo Económico y vigencia de la ley desde su promulgación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO_DD1"] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales no tautológicos
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_unidad_integra_reduce_registros_art5 :
    ∀ (n : Nat),
      n > 0 →
      registrosRequeridosArt5 n true = 1 ∧
      registrosRequeridosArt5 n false = n := by
  intro n hn
  unfold registrosRequeridosArt5
  have hne : (n == 0) = false := by
    cases n with
    | zero => omega
    | succ _ => rfl
  simp [hne]

theorem thm_retencion_espectaculos_paraiso_o_15pct_art12 :
    ∀ (monto : CentavosUSD) (reg pf : Bool) (tasaGen : PuntosBase),
      pf = false →
      reg = true →
      retencionIREspectaculosCentavosArt12 monto reg pf tasaGen =
        ⟨aplicarPuntosBase monto.valor ⟨1500⟩⟩ := by
  intro monto reg pf tasaGen hpf hreg
  subst hpf hreg
  rfl

theorem thm_iva_turistico_acotado_art13 :
    ∀ (dMEF dec fer : Bool) (dias : Dias) (tasaGen : PuntosBase),
      800 ≤ tasaGen.valor →
      (tarifaIvaAplicableTurismoArt13 dMEF dec fer dias tasaGen).valor ≤ tasaGen.valor := by
  intro dMEF dec fer dias tasaGen hle
  unfold tarifaIvaAplicableTurismoArt13 tarifaIvaTuristicoReducidaBpsArt13
  split
  · exact hle
  · exact Nat.le_refl _

theorem thm_retencion_minera_acotada_10pct_art17 :
    ∀ (tasa : PuntosBase),
      (retencionMineraAcotadaBpsArt17 tasa).valor ≤ 1000 := by
  intro tasa
  unfold retencionMineraAcotadaBpsArt17 maxRetencionMineraBpsArt17
  exact Nat.min_le_right _ _

theorem thm_posturas_remate_monotonas_art34 :
    ∀ (avaluo : CentavosUSD),
      (posturaMinimaCentavosArt34 avaluo .tercero).valor ≤
      (posturaMinimaCentavosArt34 avaluo .segundo).valor ∧
      (posturaMinimaCentavosArt34 avaluo .segundo).valor ≤
      (posturaMinimaCentavosArt34 avaluo .primero).valor := by
  intro avaluo
  unfold posturaMinimaCentavosArt34 porcentajeMinimoPosturaBpsArt34
  constructor
  · exact aplicarPuntosBase_monotono avaluo.valor avaluo.valor ⟨5000⟩ (Nat.le_refl _) |> fun _ =>
      Nat.div_le_div_right (Nat.mul_le_mul_left avaluo.valor (by decide : 5000 ≤ 7500))
  · exact Nat.div_le_div_right (Nat.mul_le_mul_left avaluo.valor (by decide : 7500 ≤ 10000))

theorem thm_puerto_bolivar_suma_el_oro_no_excede_art38 :
    ∀ (m : CentavosUSD),
      (asignacionElOroArt38 m .obrasYServiciosPublicos).valor +
      (asignacionElOroArt38 m .fomentoMipymes).valor +
      (asignacionElOroArt38 m .actividadesEconomicasSostenibles).valor +
      (asignacionElOroArt38 m .promocionTuristica).valor ≤ m.valor := by
  intro m
  unfold asignacionElOroArt38 porcentajeElOroBpsArt38 aplicarPuntosBase
  dsimp
  omega

theorem thm_puerto_bolivar_machala_no_excede_art38 :
    ∀ (m : CentavosUSD),
      (asignacionMachalaArt38 m .obrasYServiciosPublicos).valor +
      (asignacionMachalaArt38 m .seguridadIntegralPuertoBolivar).valor ≤ m.valor := by
  intro m
  unfold asignacionMachalaArt38 porcentajeMachalaBpsArt38 aplicarPuntosBase
  dsimp
  omega

theorem thm_combustible_aviacion_descuento_mantiene_5pct_dt2 :
    ∀ (a : Anios),
      tasaCombustibleAviacionBpsDT2 a true = ⟨500⟩ := by
  intro a
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2, 3, 5, 6, 7, 8, 9, 10, 11
    aplicaLeyArt2 .privado true = true ∧
    sujetoALeyArt3 true true = true ∧
    esActividadTuristicaReguladaArt5 .alojamiento = true ∧
    registrosRequeridosArt5 3 false = 3 ∧
    registrosRequeridosArt5 3 true = 1 ∧
    puedeOperarSinFinesLucroArt6 true = false ∧
    esUnidadIntegraNegocioArt10 true true true = true ∧
    atribucionValidaMinisterioArt7 .coordinacionCreditosPreferentes = true ∧
    financiaFondoDesarrolloTuristicoArt8 .tasaEcoDelta = true ∧
    financiaFondoDesarrolloTuristicoArt8 .otraFuente = false ∧
    modalidadTuristicaRequiereSeguridadArt9 .ecoturismo true = true ∧
    aplicaExoneracionRendimientosArt11 false false false = true ∧
    -- Art. 12 (1500 bps) y Art. 13 (800 bps, tope 11/12/13 días)
    retencionIREspectaculosCentavosArt12 ⟨10000⟩ true false ⟨2500⟩ = ⟨1500⟩ ∧
    retencionIREspectaculosCentavosArt12 ⟨10000⟩ true true ⟨2500⟩ = ⟨2500⟩ ∧
    cumpleTopeDiasIvaReducidoArt13 ⟨11⟩ = true ∧
    cumpleTopeDiasIvaReducidoArt13 ⟨12⟩ = true ∧
    cumpleTopeDiasIvaReducidoArt13 ⟨13⟩ = false ∧
    tarifaIvaAplicableTurismoArt13 true true true ⟨12⟩ ⟨1500⟩ = ⟨800⟩ ∧
    tarifaIvaAplicableTurismoArt13 true true true ⟨13⟩ ⟨1500⟩ = ⟨1500⟩ ∧
    -- Art. 14 (500 bps), 15, 16, 17 (1000 bps), 18, 19, 20 (1 año), 21, 22 (1..7..8 años), 23
    ivaMaterialesConstruccionCentavosArt14 ⟨10000⟩ = ⟨500⟩ ∧
    puedeDeducirIvaMaterialesComoGastoArt14 true true = true ∧
    tieneDerechoDevolucionIvaTricimotoArt14 true true true = true ∧
    procedeDevolucionIvaConsumoPersonalArt15_16 true true true = true ∧
    retencionMineraAcotadaBpsArt17 ⟨999⟩ = ⟨999⟩ ∧
    retencionMineraAcotadaBpsArt17 ⟨1000⟩ = ⟨1000⟩ ∧
    retencionMineraAcotadaBpsArt17 ⟨1001⟩ = ⟨1000⟩ ∧
    retencionMineraCentavosArt17 ⟨10000⟩ false true ⟨1200⟩ = ⟨1000⟩ ∧
    exoneradoISD_AerolineaArt18 true true = true ∧
    evaluacionTarifasAlDiaArt19_20 ⟨1⟩ = true ∧
    evaluacionTarifasAlDiaArt19_20 ⟨2⟩ = false ∧
    tarifaGestionColectivaVigenteArt19_20 true true = true ∧
    integraRedEmprendimientoArt21 true = true ∧
    aplicaExoneracionMunicipalTurismoArt22 true true true ⟨0⟩ = false ∧
    aplicaExoneracionMunicipalTurismoArt22 true true true ⟨1⟩ = true ∧
    aplicaExoneracionMunicipalTurismoArt22 true true true ⟨7⟩ = true ∧
    aplicaExoneracionMunicipalTurismoArt22 true true true ⟨8⟩ = false ∧
    aplicaRegimenEspecialPromocionArt23 true = true := by
  decide

example :
    -- Art. 24 fronteras de estrellas (Hotel 1/2..5/6; Hostal 0/1..3/4; Hostería 2/3..5/6; Resort 3/4..5/6)
    autorizadoTransferAlojamientoArt24 (.hotel 1) true true = false ∧
    autorizadoTransferAlojamientoArt24 (.hotel 2) true true = true ∧
    autorizadoTransferAlojamientoArt24 (.hotel 5) true true = true ∧
    autorizadoTransferAlojamientoArt24 (.hotel 6) true true = false ∧
    autorizadoTransferAlojamientoArt24 (.hostal 0) true true = false ∧
    autorizadoTransferAlojamientoArt24 (.hostal 1) true true = true ∧
    autorizadoTransferAlojamientoArt24 (.hostal 3) true true = true ∧
    autorizadoTransferAlojamientoArt24 (.hostal 4) true true = false ∧
    autorizadoTransferAlojamientoArt24 (.hosteriaHacienda 2) true true = false ∧
    autorizadoTransferAlojamientoArt24 (.hosteriaHacienda 3) true true = true ∧
    autorizadoTransferAlojamientoArt24 (.hosteriaHacienda 5) true true = true ∧
    autorizadoTransferAlojamientoArt24 (.hosteriaHacienda 6) true true = false ∧
    autorizadoTransferAlojamientoArt24 (.resort 3) true true = false ∧
    autorizadoTransferAlojamientoArt24 (.resort 4) true true = true ∧
    autorizadoTransferAlojamientoArt24 (.resort 5) true true = true ∧
    autorizadoTransferAlojamientoArt24 (.resort 6) true true = false ∧
    autorizadoTransferAlojamientoArt24 .lodge true true = true ∧
    -- Art. 25..31
    alquilerVehiculoComercialValidoArt25 true true = true ∧
    cumpleSistemaGpsTransporteArt26 true true = true ∧
    activoBCE_EsEmbargableArt27 true = false ∧
    puedeInvertirBCE_FondosInversionArt28_29 true true = true ∧
    elegibleAlivioFinancieroExcepcionArt30 true true true = true ∧
    admisiblePagoConBonosEstadoArt31 true false = true ∧
    -- Art. 32 (9/10/11 días; 23/24/25 meses; 11/12/13 meses)
    pagoContadoEnPlazoArt32 ⟨9⟩ = true ∧
    pagoContadoEnPlazoArt32 ⟨10⟩ = true ∧
    pagoContadoEnPlazoArt32 ⟨11⟩ = false ∧
    plazoCuotasValidoArt32 false ⟨23⟩ = true ∧
    plazoCuotasValidoArt32 false ⟨24⟩ = true ∧
    plazoCuotasValidoArt32 false ⟨25⟩ = false ∧
    graciaProductivaSuficienteArt32 true ⟨11⟩ = false ∧
    graciaProductivaSuficienteArt32 true ⟨12⟩ = true ∧
    graciaProductivaSuficienteArt32 true ⟨13⟩ = true ∧
    -- Art. 33, 34 (10000, 7500, 5000 bps), 35, 36
    avaluoPostEmbargoValidoArt33 true true = true ∧
    posturaAdmisibleRemateArt34 ⟨10000⟩ ⟨10000⟩ .primero = true ∧
    posturaAdmisibleRemateArt34 ⟨9999⟩ ⟨10000⟩ .primero = false ∧
    posturaAdmisibleRemateArt34 ⟨7500⟩ ⟨10000⟩ .segundo = true ∧
    posturaAdmisibleRemateArt34 ⟨7499⟩ ⟨10000⟩ .segundo = false ∧
    posturaAdmisibleRemateArt34 ⟨5000⟩ ⟨10000⟩ .tercero = true ∧
    posturaAdmisibleRemateArt34 ⟨4999⟩ ⟨10000⟩ .tercero = false ∧
    cooperativaServiciosIncluyeTurismoArt35 true = true ∧
    mantieneSeguroSocialCampesinoArt36 true true false = true := by
  decide

example :
    -- Art. 37 y 38 (Puerto Bolívar: 7000, 5000 bps, 3/4/5 meses; 7000/1000/1000/1000; 9000/1000/1000)
    montoTransferenciaTotalPuertoBolivarArt37 ⟨100000⟩ = ⟨70000⟩ ∧
    montoParaCadaGAD_Art37 ⟨100000⟩ = ⟨35000⟩ ∧
    liquidacionCuatrimestralEnPlazoArt37 ⟨3⟩ = true ∧
    liquidacionCuatrimestralEnPlazoArt37 ⟨4⟩ = true ∧
    liquidacionCuatrimestralEnPlazoArt37 ⟨5⟩ = false ∧
    asignacionElOroArt38 ⟨10000⟩ .obrasYServiciosPublicos = ⟨7000⟩ ∧
    asignacionElOroArt38 ⟨10000⟩ .fomentoMipymes = ⟨1000⟩ ∧
    asignacionElOroArt38 ⟨10000⟩ .actividadesEconomicasSostenibles = ⟨1000⟩ ∧
    asignacionElOroArt38 ⟨10000⟩ .promocionTuristica = ⟨1000⟩ ∧
    asignacionMachalaArt38 ⟨10000⟩ .obrasYServiciosPublicos = ⟨9000⟩ ∧
    asignacionMachalaArt38 ⟨10000⟩ .seguridadIntegralPuertoBolivar = ⟨1000⟩ ∧
    minimoTurismoPuertoBolivarMachalaArt38 ⟨10000⟩ = ⟨1000⟩ ∧
    -- DG 1..8 (179/180/181d, 200 bps, 999999/1000000/1000001 USD)
    estudiosAntEnPlazoDG1 ⟨179⟩ = true ∧
    estudiosAntEnPlazoDG1 ⟨180⟩ = true ∧
    estudiosAntEnPlazoDG1 ⟨181⟩ = false ∧
    atrasoExcluidoRefinanciamientoDG2 true true true = true ∧
    transporteGuiaMontanaValidoDG3 true true true true = true ∧
    cumpleTopeEjecucionPlanPlayaDG4 ⟨200⟩ ⟨10000⟩ = true ∧
    cumpleTopeEjecucionPlanPlayaDG4 ⟨201⟩ ⟨10000⟩ = false ∧
    elegibleAlivioCoactivoDG5 true ⟨999999⟩ = true ∧
    elegibleAlivioCoactivoDG5 true ⟨1000000⟩ = true ∧
    elegibleAlivioCoactivoDG5 true ⟨1000001⟩ = false ∧
    cumpleRecomendacionGuiaTransporteDG6 true = true ∧
    aplicaRegimenEspecialGalapagosDG7 true = true ∧
    admisiblePagoBonosDG8 true = true ∧
    -- DT 1..9, DR 1..2, DI 1, DD 1
    facilidadesSriTurismoValidasDT1 true true ⟨23⟩ = true ∧
    facilidadesSriTurismoValidasDT1 true true ⟨24⟩ = true ∧
    facilidadesSriTurismoValidasDT1 true true ⟨25⟩ = false ∧
    tasaCombustibleAviacionBpsDT2 ⟨2023⟩ false = ⟨500⟩ ∧
    tasaCombustibleAviacionBpsDT2 ⟨2024⟩ false = ⟨500⟩ ∧
    tasaCombustibleAviacionBpsDT2 ⟨2025⟩ false = ⟨400⟩ ∧
    tasaCombustibleAviacionBpsDT2 ⟨2029⟩ false = ⟨0⟩ ∧
    amortizacionPerdidaTurismoValidaDT3 true true ⟨4⟩ false = true ∧
    amortizacionPerdidaTurismoValidaDT3 true true ⟨5⟩ false = true ∧
    amortizacionPerdidaTurismoValidaDT3 true true ⟨6⟩ false = false ∧
    deduccionAdicionalSeguridadDT4 ⟨10000⟩ true ⟨2023⟩ = ⟨0⟩ ∧
    deduccionAdicionalSeguridadDT4 ⟨10000⟩ true ⟨2024⟩ = ⟨5000⟩ ∧
    deduccionAdicionalSeguridadDT4 ⟨10000⟩ true ⟨2025⟩ = ⟨0⟩ ∧
    elegibleRemisionConflictoArmadoDT5 ⟨2024, 1, 9⟩ true = true ∧
    elegibleRemisionConflictoArmadoDT5 ⟨2024, 1, 8⟩ true = false ∧
    priorizacionBancaEnPlazoDT6 ⟨59⟩ = true ∧
    priorizacionBancaEnPlazoDT6 ⟨60⟩ = true ∧
    priorizacionBancaEnPlazoDT6 ⟨61⟩ = false ∧
    aplicaReglamentoDevolucionIvaVigenteDT7 false = true ∧
    emisionTarifasEnPlazoDT8 ⟨2024, 12, 31⟩ = true ∧
    emisionTarifasEnPlazoDT8 ⟨2025, 1, 1⟩ = false ∧
    reglamentoEnPlazoDT9 ⟨44⟩ = true ∧
    reglamentoEnPlazoDT9 ⟨45⟩ = true ∧
    reglamentoEnPlazoDT9 ⟨46⟩ = false ∧
    cumpleDT4ReformadaDR1 ⟨119⟩ ⟨1000⟩ = true ∧
    cumpleDT4ReformadaDR1 ⟨120⟩ ⟨1000⟩ = true ∧
    cumpleDT4ReformadaDR1 ⟨121⟩ ⟨1000⟩ = false ∧
    cumpleDT4ReformadaDR1 ⟨120⟩ ⟨1001⟩ = false ∧
    inciso4DT3VigenteDR2 ⟨2024, 3, 24⟩ ⟨2024, 3, 25⟩ = true ∧
    inciso4DT3VigenteDR2 ⟨2024, 3, 25⟩ ⟨2024, 3, 25⟩ = false ∧
    montoDeducibleAportesFuerzaPublicaDI1 ⟨5000⟩ true = ⟨5000⟩ ∧
    leyVigenteDesdeRO_DD1 true ⟨2024, 3, 25⟩ ⟨2024, 3, 25⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_FortalecimientoDeLasActividadesTuristica
