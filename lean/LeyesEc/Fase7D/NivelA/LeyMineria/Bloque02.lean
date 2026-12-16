import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.LeyMineria.Bloque02

Formalización granular integral de las 90 unidades del Bloque02 de la
**Ley de Minería** (`ley-de-mineria`, Arts. 101–158 y Disposiciones Generales,
Transitorias y Finales, excluyendo `art-134` y `art-138` del núcleo artesanal):
- Servidumbres mineras, indemnización previa y extinción/renuncia (Arts. 101–107)
- Caducidad de derechos mineros (15/15 días, causales Arts. 110–117-1, inhabilidad 3 años), nulidad y retiro de bienes (Arts. 108–122)
- Contratos mineros, cesión > 10 % en 30 días, garantías, prenda y contratos de operación ENAMI (Arts. 123–132)
- Mediana minería (5 %/10 % utilidades, rangos 301–3000), gran escala, minería artesanal (10–120) y pequeña minería (300–1500, demora 90 días) (Arts. 133–141)
- Materiales de construcción, libre aprovechamiento (multa 200 RBU), fondo marino, tributación (IVA 0 % BCE), coactiva SRI, informe ARCOM (30 días) y renuncia/oposición (5 días) (Arts. 142–158)
- Disposiciones Generales (1–9: multa 20–500 RBU + 0.1 %, responsabilidad objetiva, Galápagos), Transitorias (1–10: 120d/1a, 90d, 180d, 3m) y Finales (1–2).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.LeyMineria.Bloque02

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-de-mineria"
def codigoPadre : String := "LeyMineria"
def bloqueId : String := "Bloque02"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-101", "art-102", "art-103", "art-104", "art-105", "art-106", "art-107", "art-108"
  , "art-109", "art-110", "art-111", "art-112", "art-113", "art-114", "art-115", "art-116"
  , "art-117", "art-117-innum-1", "art-118", "art-119", "art-120", "art-121", "art-122"
  , "art-123", "art-124", "art-125", "art-126", "art-127", "art-127-innum-1", "art-128"
  , "art-129", "art-130", "art-130-innum-1", "art-130-innum-2", "art-131", "art-132"
  , "art-133", "art-133-innum-1", "art-133-innum-2", "art-133-innum-3", "art-133-innum-4"
  , "art-134-innum-1", "art-134-innum-2", "art-135", "art-136", "art-137"
  , "art-138-innum-1", "art-138-innum-2", "art-139", "art-140", "art-141", "art-142"
  , "art-143", "art-144", "art-145", "art-146", "art-147", "art-148", "art-149", "art-150"
  , "art-151", "art-152", "art-153", "art-154", "art-155", "art-156", "art-157", "art-158"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta"
  , "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava"
  , "disposicion-transitoria-octava-2", "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima", "disposicion-final-primera", "disposicion-final-segunda"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive CategoriaProduccionMinera where
  | metalicosSubterranea
  | metalicosCieloAbierto
  | metalicosAluvial
  | noMetalicos
  | construccionTerrazasAluviales
  | construccionRocaDuraCantera
  deriving DecidableEq, Repr, BEq

inductive AutoridadMaterialConstruccionArt142 where
  | ministerioSectorial
  | gobiernoMunicipal
  deriving DecidableEq, Repr, BEq

inductive DestinoRenunciaArt154 where
  | cancelacionTotal
  | modificacionParcial
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 101 LM: servidumbre sobre predio superficial con destino minero exclusivo y aval INPC en patrimonio cultural. -/
def servidumbreSueloValidaArt101
    (destinoMineroExclusivo esZonaPatrimonioCultural autorizacionINPC : Bool) : Bool :=
  destinoMineroExclusivo && (!esZonaPatrimonioCultural || autorizacionINPC)

/-- Art. 102 LM: servidumbre sobre concesiones colindantes o áreas libres para ventilación, desagüe o acceso. -/
def servidumbreColindantePermitidaArt102
    (paraVentilacionDesagueOAcceso sobreColindanteOAreaLibre : Bool) : Bool :=
  paraVentilacionDesagueOAcceso && sobreColindanteOAreaLibre

/-- Art. 103 LM: carácter transitorio, escritura/protocolización e inscripción registral vigente. -/
def servidumbreInscritaYVigenteArt103
    (escrituraOProtocolizacionARCOM inscritaRegistroMinero derechoMineroVigente : Bool) : Bool :=
  escrituraOProtocolizacionARCOM && inscritaRegistroMinero && derechoMineroVigente

/-- Art. 104 LM: ejercicio de la servidumbre condicionado a determinación y consignación previa de indemnización. -/
def ejercicioServidumbreHabilitadoArt104 (indemnizacionDeterminada consignadaPreviamente : Bool) : Bool :=
  indemnizacionDeterminada && consignadaPreviamente

/-- Art. 105 LM: gastos de constitución a cargo exclusivo del concesionario o titular de planta beneficiado. -/
def gastosServidumbreACargoBeneficiadoArt105 (asumidosPorBeneficiado : Bool) : Bool :=
  asumidosPorBeneficiado

/-- Art. 106 LM: extinción de concesión o permiso por vencimiento del plazo o falta de solicitud oportuna. -/
def concesionExtinguidaPorPlazoArt106
    (plazoYProrrogaExpirados omitioSolicitudExplotacionORenovacion : Bool) : Bool :=
  plazoYProrrogaExpirados || omitioSolicitudExplotacionORenovacion

/-- Art. 107 LM: renuncia total o reducción durante vigencia sin afectar derechos de terceros. -/
def renunciaOReduccionConcesionValidaArt107 (derechoVigente afectaDerechosTerceros : Bool) : Bool :=
  derechoVigente && !afectaDerechosTerceros

/-- Art. 108 LM: procedimiento de caducidad (`15` días descargos y `15` días subsanación),
    sentencia previa para Art. 117, caducidad automática por daño ambiental y prohibición de renuncia. -/
def terminoDescargosCaducidadDiasArt108 : Dias := ⟨15⟩
def terminoSubsanacionCaducidadDiasArt108 : Dias := ⟨15⟩

def procedimientoCaducidadValidoArt108
    (esCausalArt117 tieneSentenciaEjecutoriada danoAmbientalCalificadoNotificado
     informeARCOM : Bool) (diasDescargos diasSubsanacion : Nat) : Bool :=
  if danoAmbientalCalificadoNotificado then true
  else if esCausalArt117 && !tieneSentenciaEjecutoriada then false
  else
    informeARCOM &&
    decide (diasDescargos ≥ terminoDescargosCaducidadDiasArt108.valor) &&
    decide (diasSubsanacion ≥ terminoSubsanacionCaducidadDiasArt108.valor)

def renunciaPermitidaEnCaducidadArt108 (tramiteCaducidadIniciado : Bool) : Bool :=
  !tramiteCaducidadIniciado

/-- Art. 109 LM: efectos de caducidad en firme (restitución sin compensación, terminación contrato y pasivo ambiental). -/
def efectosCaducidadEnFirmeArt109
    (caducidadEnFirme compensacionAlExTitular subsisteResponsabilidadAmbiental : Bool) : Bool :=
  caducidadEnFirme && !compensacionAlExTitular && subsisteResponsabilidadAmbiental

/-- Art. 110 LM: caducidad por falta de pago de patentes, tasas, regalías y tributos legales. -/
def caducaPorImpagoTributosArt110 (dejoDePagarPatentesTasasORegalias : Bool) : Bool :=
  dejoDePagarPatentesTasasORegalias

/-- Art. 111 LM: caducidad por no presentar informe anual de actividades e inversiones en exploración. -/
def caducaPorNoInformeExploracionArt111 (presentoInformeAnualExploracion : Bool) : Bool :=
  !presentoInformeAnualExploracion

/-- Art. 112 LM: caducidad por no acompañar informes auditados de producción dentro del plazo del Art. 42. -/
def caducaPorNoInformeProduccionArt112 (presentoInformeAuditadoEnPlazoArt42 : Bool) : Bool :=
  !presentoInformeAuditadoEnPlazoArt42

/-- Art. 113 LM: caducidad por explotación previa al Contrato de Explotación o informes falsos/maliciosos. -/
def caducaPorExplotacionAnticipadaOFalsedadArt113
    (explotoAntesContrato informesFalsosOMaliciosos : Bool) : Bool :=
  explotoAntesContrato || informesFalsosOMaliciosos

/-- Art. 114 LM: caducidad por alteración maliciosa comprobada de hitos demarcatorios. -/
def caducaPorAlteracionHitosArt114 (alteracionMaliciosaHitosComprobada : Bool) : Bool :=
  alteracionMaliciosaHitosComprobada

/-- Art. 115 LM: caducidad por daño ambiental calificado (con pronunciamiento autoridad del agua si hay afectación hídrica). -/
def caducaPorDanoAmbientalArt115
    (danoAmbientalCalificado afectaRecursosHidricos pronunciamientoAutoridadAgua : Bool) : Bool :=
  danoAmbientalCalificado && (!afectaRecursosHidricos || pronunciamientoAutoridadAgua)

/-- Art. 116 LM: caducidad por daño grave, permanente o irreparable al patrimonio cultural previo informe INPC. -/
def caducaPorDanoPatrimonioCulturalArt116
    (informeTecnicoINPC danoGravePermanenteOIrreparable : Bool) : Bool :=
  informeTecnicoINPC && danoGravePermanenteOIrreparable

/-- Art. 117 LM: caducidad por violación de derechos humanos declarada por sentencia judicial ejecutoriada. -/
def caducaPorViolacionDDHHArt117 (sentenciaEjecutoriadaViolacionDDHH : Bool) : Bool :=
  sentenciaEjecutoriadaViolacionDDHH

/-- Art. 117-1 LM: caducidad de concesiones de subasta y remate por incumplir inversión mínima o comprometida. -/
def caducaPorIncumplimientoInversionSubastaArt117_1
    (obtenidaPorSubasta incumplioInversionMinimaOComprometida : Bool) : Bool :=
  obtenidaPorSubasta && incumplioInversionMinimaOComprometida

/-- Art. 118 LM: inhabilidad de `3` años desde ejecutoria de caducidad para obtener nueva concesión minera. -/
def aniosInhabilidadPostCaducidadArt118 : Anios := ⟨3⟩

def inhabilitadoTrasCaducidadArt118 (caducadoPorIncumplimiento : Bool) (aniosDesdeEjecutoria : Anios) : Bool :=
  caducadoPorIncumplimiento && decide (aniosDesdeEjecutoria.valor < aniosInhabilidadPostCaducidadArt118.valor)

/-- Art. 119 LM: responsabilidad administrativa, civil y penal por incumplimiento funcional o información falsa. -/
def responsabilidadFuncionariosYProfesionalesArt119
    (incumplimientoFuncionario informacionFalsaProfesional : Bool) : Bool :=
  incumplimientoFuncionario || informacionFalsaProfesional

/-- Art. 120 LM: nulidad de títulos otorgados contra ley o en la parte superpuesta a concesión inscrita válida. -/
def tituloMineroEsNuloArt120
    (otorgadoContraLey superpuestoSobreConcesionValida produceEfectosCaducidad : Bool) : Bool :=
  otorgadoContraLey || (superpuestoSobreConcesionValida && !produceEfectosCaducidad)

/-- Art. 121 LM: competencia ministerial para declarar nulidad y restituir el área al preferente o al Estado. -/
def resolucionNulidadConcesionArt121 (resueltaPorMinisterioSectorial : Bool) : Bool :=
  resueltaPorMinisterioSectorial

/-- Art. 122 LM: propiedad y retiro de instalaciones/maquinaria tras extinción no sancionatoria con autorización. -/
def puedeRetirarBienesTrasExtincionArt122 (esCaducidadArt109 autorizacionMinisterio : Bool) : Bool :=
  !esCaducidadArt109 && autorizacionMinisterio

/-- Art. 123 LM: sujeción de contratos mineros al Art. 125 y al derecho privado en lo no opuesto. -/
def regimenContratoMineroArt123 (cumpleArt125 conformeDerechoPrivadoNoOpuesto : Bool) : Bool :=
  cumpleArt125 && conformeDerechoPrivadoNoOpuesto

/-- Art. 124 LM: validez de contratos mineros por escritura pública, inscripción registral y publicación web. -/
def contratoMineroValidoArt124
    (escrituraPublica inscritoRegistroMinero publicadoPortalRegistro : Bool) : Bool :=
  escrituraPublica && inscritoRegistroMinero && publicadoPortalRegistro

/-- Art. 125 LM: cesión/transferencia con autorización previa ARCOM e inscripción, o transmisión mortis causa. -/
def cesionDerechosMinerosValidaArt125
    (porCausaDeMuerte autorizacionPreviaARCOM inscritoRegistroMinero : Bool) : Bool :=
  if porCausaDeMuerte then inscritoRegistroMinero
  else autorizacionPreviaARCOM && inscritoRegistroMinero

/-- Art. 126 LM: promesa irrevocable de cesión con requisitos Art. 125, obligatoria solo para el oferente. -/
def promesaCesionMineraValidaArt126 (cumpleArt125 obligaOferente : Bool) : Bool :=
  cumpleArt125 && obligaOferente

/-- Art. 127 LM: improcedencia de rescisión por lesión enorme en cesiones, transferencias y permutas mineras. -/
def rescisionPorLesionEnormeProcedeArt127 (esCesionTransferenciaOPermutaMinera : Bool) : Bool :=
  !esCesionTransferenciaOPermutaMinera

/-- Art. 127-1 LM: inscripción y comunicación en `30` días de transferencias directas/indirectas > `10 %` (`1000` bps). -/
def umbralTransferenciaAccionariaBpsArt127_1 : PuntosBase := ⟨1000⟩
def terminoComunicacionTransferenciaDiasArt127_1 : Dias := ⟨30⟩

def debeInscribirYComunicarTransferenciaArt127_1
    (porcentajeVotoBps : PuntosBase) (diasDesdeInscripcionSocietaria : Dias) (comunicadaEnPlazo : Bool) : Bool :=
  if porcentajeVotoBps.valor ≤ umbralTransferenciaAccionariaBpsArt127_1.valor then true
  else comunicadaEnPlazo && decide (diasDesdeInscripcionSocietaria.valor ≤ terminoComunicacionTransferenciaDiasArt127_1.valor)

/-- Art. 128 LM: cesión en garantía sobre construcciones, plantas o derechos por escritura pública e inscripción. -/
def cesionEnGarantiaValidaArt128 (escrituraPublica inscritaRegistroMinero : Bool) : Bool :=
  escrituraPublica && inscritaRegistroMinero

/-- Art. 129 LM: prenda sobre bienes muebles operativos y minerales extraídos con marginación en Registro Minero. -/
def prendaMineraValidaArt129 (sobreMueblesOMineralesExtraidos marginadaEnRegistro : Bool) : Bool :=
  sobreMueblesOMineralesExtraidos && marginadaEnRegistro

/-- Art. 130 LM: ejecución judicial de garantías de Arts. 128–129 hasta remate sin interrumpir labores mineras. -/
def ejecucionGarantiaRespetaLaboresArt130 (interrumpeLaboresMineras : Bool) : Bool :=
  !interrumpeLaboresMineras

/-- Art. 130-1 LM: exclusividad de ENAMI para suscribir contratos de operación en pequeña minería. -/
def contratoOperacionPequenaMineriaValidoArt130_1 (suscritoPorENAMI esConcesionENAMI : Bool) : Bool :=
  suscritoPorENAMI && esConcesionENAMI

/-- Art. 130-2 LM: autorización previa de Autoridad Nacional Minera para contratos de operación de ENAMI. -/
def autorizacionContratoOperacionENAMIArt130_2
    (autorizacionPreviaAutoridad estandaresTecnicosAmbientalesYTransparencia : Bool) : Bool :=
  autorizacionPreviaAutoridad && estandaresTecnicosAmbientalesYTransparencia

/-- Art. 131 LM: condominio minero por otorgamiento a varias personas naturales mediante petición única. -/
def condominioMineroConstituidoArt131 (multiplesPersonasNaturales peticionUnica : Bool) : Bool :=
  multiplesPersonasNaturales && peticionUnica

/-- Art. 132 LM: notificación al procurador común inscrito o a cualquiera de los condóminos solidarios. -/
def notificacionCondominioSurtEfectoArt132
    (procuradorComunInscrito notificadoProcurador notificadoUnCondomino : Bool) : Bool :=
  if procuradorComunInscrito then notificadoProcurador
  else notificadoUnCondomino

/-- Art. 133 LM: igualdad de derechos y capacidad contractual de cooperativas, asociaciones, condominios y microempresas. -/
def sujetoAsociativoMineroHabilitadoArt133 (esCooperativaAsociacionCondominioOMicroempresa : Bool) : Bool :=
  esCooperativaAsociacionCondominioOMicroempresa

/-- Art. 133-1 LM: régimen de mediana minería exento de contrato Art. 41 pero sujeto a manifiestos y patente Art. 34. -/
def regimenMedianaMineriaAplicaArt133_1
    (reservasCuantificadasSobrePequenaMineria presentaManifiestos pagaPatenteArt34 : Bool) : Bool :=
  reservasCuantificadasSobrePequenaMineria && presentaManifiestos && pagaPatenteArt34

/-- Art. 133-2 LM: reparto de utilidades en mediana minería (`5 %` trabajadores, `10 %` Estado para desarrollo local). -/
def cuotaUtilidadesTrabajadoresMedianaBpsArt133_2 : PuntosBase := ⟨500⟩
def cuotaUtilidadesEstadoMedianaBpsArt133_2 : PuntosBase := ⟨1000⟩

def repartoUtilidadesMedianaMineriaArt133_2 (utilidadesCentavos : CentavosUSD) :
    CentavosUSD × CentavosUSD :=
  ( ⟨aplicarPuntosBase utilidadesCentavos.valor cuotaUtilidadesTrabajadoresMedianaBpsArt133_2⟩
  , ⟨aplicarPuntosBase utilidadesCentavos.valor cuotaUtilidadesEstadoMedianaBpsArt133_2⟩
  )

/-- Art. 133-3 LM: rangos exactos de producción diaria para mediana minería por tipo de mineral y método. -/
def rangoMedianaMineriaArt133_3 (cat : CategoriaProduccionMinera) : Nat × Nat :=
  match cat with
  | .metalicosSubterranea => (301, 1000)
  | .metalicosCieloAbierto => (1001, 2000)
  | .metalicosAluvial => (1501, 3000)
  | .noMetalicos => (1001, 3000)
  | .construccionTerrazasAluviales => (801, 2000)
  | .construccionRocaDuraCantera => (501, 1000)

def enRangoMedianaMineriaArt133_3 (cat : CategoriaProduccionMinera) (produccionDiaria : Nat) : Bool :=
  let (minV, maxV) := rangoMedianaMineriaArt133_3 cat
  decide (produccionDiaria ≥ minV && produccionDiaria ≤ maxV)

/-- Art. 133-4 LM: minería a gran escala es aquella que supera los volúmenes máximos de mediana minería. -/
def esGranEscalaArt133_4 (cat : CategoriaProduccionMinera) (produccionDiaria : Nat) : Bool :=
  let (_, maxMediana) := rangoMedianaMineriaArt133_3 cat
  decide (produccionDiaria > maxMediana)

/-- Art. 134-1 LM: capacidades máximas de producción diaria bajo el régimen de minería artesanal. -/
def topeMineriaArtesanalArt134_1 (cat : CategoriaProduccionMinera) : Nat :=
  match cat with
  | .metalicosSubterranea => 10
  | .metalicosCieloAbierto => 10
  | .metalicosAluvial => 120
  | .noMetalicos => 50
  | .construccionTerrazasAluviales => 100
  | .construccionRocaDuraCantera => 50

def enRangoMineriaArtesanalArt134_1 (cat : CategoriaProduccionMinera) (produccionDiaria : Nat) : Bool :=
  decide (produccionDiaria ≥ 1 && produccionDiaria ≤ topeMineriaArtesanalArt134_1 cat)

/-- Art. 134-2 LM: cambio de permiso artesanal a concesión de pequeña minería y acumulación dentro del límite legal. -/
def modificacionYAcumulacionAreasArt134_2 (informeARCOM dentroLimiteDimension : Bool) : Bool :=
  informeARCOM && dentroLimiteDimension

/-- Art. 135 LM: extinción de permisos artesanales en la forma y condiciones del Título VI Capítulos I y III. -/
def extincionPermisoArtesanalProcedeArt135 (causalTituloVI : Bool) : Bool :=
  causalTituloVI

/-- Art. 137 LM: delegación en pequeña minería a iniciativa privada, cooperativas y economía popular y solidaria. -/
def delegacionPequenaMineriaPermitidaArt137 (esPrivadoCooperativaOEPS : Bool) : Bool :=
  esPrivadoCooperativaOEPS

/-- Art. 138-1 LM: rangos máximos de producción diaria para cada operador en pequeña minería. -/
def topePequenaMineriaArt138_1 (cat : CategoriaProduccionMinera) : Nat :=
  match cat with
  | .metalicosSubterranea => 300
  | .metalicosCieloAbierto => 1000
  | .metalicosAluvial => 1500
  | .noMetalicos => 1000
  | .construccionTerrazasAluviales => 800
  | .construccionRocaDuraCantera => 500

def enRangoPequenaMineriaArt138_1 (cat : CategoriaProduccionMinera) (produccionDiaria : Nat) : Bool :=
  decide (produccionDiaria ≥ 1 && produccionDiaria ≤ topePequenaMineriaArt138_1 cat)

/-- Art. 138-2 LM: informes anuales hasta el `31` de marzo y demora máxima de `90` días antes de suspensión definitiva. -/
def plazoMaxDemoraManifiestosDiasArt138_2 : Dias := ⟨90⟩
def fechaLimiteInformeAnualMesArt138_2 : Nat := 3
def fechaLimiteInformeAnualDiaArt138_2 : Nat := 31

def cumplimientoManifiestosPequenaMineriaArt138_2
    (fechaPresentacion : FechaCalendario) (anioInforme : Nat)
    (presentoManifiestos : Bool) (diasDemora : Dias) : Bool :=
  let fechaOk := fechaLe fechaPresentacion ⟨anioInforme, fechaLimiteInformeAnualMesArt138_2, fechaLimiteInformeAnualDiaArt138_2⟩
  fechaOk && (presentoManifiestos || decide (diasDemora.valor ≤ plazoMaxDemoraManifiestosDiasArt138_2.valor))

/-- Art. 139 LM: concesión de pequeña minería otorgada por Ministerio con derechos exclusivos integrales. -/
def concesionPequenaMineriaOtorgadaArt139 (otorgadaPorMinisterioSectorial cumpleReglamento : Bool) : Bool :=
  otorgadaPorMinisterioSectorial && cumpleReglamento

/-- Art. 140 LM: registro obligatorio de la condición de pequeño minero ante el Ministerio Sectorial. -/
def habilitadoBeneficiosPequenoMineroArt140 (registradoAnteMinisterio : Bool) : Bool :=
  registradoAnteMinisterio

/-- Art. 141 LM: cumplimiento de Título IV, normativa ambiental y capacitación del INIGEMM. -/
def cumpleObligacionesPequenaMineriaArt141
    (obligacionesTituloIV normativaAmbiental aprobacionCapacitacion : Bool) : Bool :=
  obligacionesTituloIV && normativaAmbiental && aprobacionCapacitacion

/-- Art. 142 LM: distribución competencial entre Ministerio Sectorial y GAD Municipales en áridos y pétreos. -/
def autoridadCompetenteMaterialConstruccionArt142
    (enLechoRioLagoPlayaOCantera : Bool) : AutoridadMaterialConstruccionArt142 :=
  if enLechoRioLagoPlayaOCantera then .gobiernoMunicipal else .ministerioSectorial

/-- Art. 143 LM: exploración libre, explotación con contrato, preferencia del dueño del suelo salvo renuncia y regalías. -/
def regimenMaterialesConstruccionArt143
    (esExplotacion tieneContrato respetaPreferenciaORenuncia pagaRegaliasPequenaMineria : Bool) : Bool :=
  (!esExplotacion || tieneContrato) && respetaPreferenciaORenuncia && pagaRegaliasPequenaMineria

/-- Art. 144 LM: libre aprovechamiento exclusivo para obra pública; desvío sancionado con `200` RBU y terminación. -/
def multaDesvioLibreAprovechamientoRBUArt144 : Nat := 200

def libreAprovechamientoYSancionArt144
    (autorizadoMinisterio usoExclusivoObraPublica incluyeCostoEnObra planManejoAmbiental : Bool) :
    Bool × Nat :=
  let valido := autorizadoMinisterio && usoExclusivoObraPublica && !incluyeCostoEnObra && planManejoAmbiental
  let multa := if !usoExclusivoObraPublica then multaDesvioLibreAprovechamientoRBUArt144 else 0
  (valido, multa)

/-- Art. 145 LM: sujeción de minería no metálica a régimen general de concesiones y pago de regalías. -/
def regimenMineriaNoMetalicaValidoArt145 (cumpleNormasGenerales pagaRegalias : Bool) : Bool :=
  cumpleNormasGenerales && pagaRegalias

/-- Art. 146 LM: aprovechamiento en fondo marino a cargo de INIGEMM y ENAMI según reglamento especial. -/
def aprovechamientoFondoMarinoValidoArt146 (aCargoINIGEMMoENAMI conformeReglamentoEspecial : Bool) : Bool :=
  aCargoINIGEMMoENAMI && conformeReglamentoEspecial

/-- Art. 147 LM: procedencia de depreciación acelerada ante el SRI previo informe de ARCOM. -/
def procedeDepreciacionAceleradaArt147
    (tieneContratoExplotacion informeARCOM bienEnListadoReglamento : Bool) : Bool :=
  tieneContratoExplotacion && informeARCOM && bienEnListadoReglamento

/-- Art. 148 LM: acceso de mineros artesanales al Régimen Impositivo Simplificado (IR e IVA) LRTI. -/
def artesanalElegibleRISEArt148 (esMineroArtesanal cumpleRequisitosLRTI : Bool) : Bool :=
  esMineroArtesanal && cumpleRequisitosLRTI

/-- Art. 149 LM: tarifa `0 %` de IVA para compras de oro del BCE y agentes económicos autorizados. -/
def ivaTarifaCeroOroBCEArt149 (compraBCE compraAgenteAutorizadoBCE : Bool) : Bool :=
  compraBCE || compraAgenteAutorizadoBCE

/-- Art. 150 LM: informe técnico previo de ARCOM en término ≤ `30` días para otorgamiento, gestión y extinción. -/
def terminoInformeTecnicoARCOMDiasArt150 : Dias := ⟨30⟩

def informeARCOMEnTerminoOResolucionDirectaArt150
    (diasTranscurridos : Dias) (informeEmitido resolucionMotivadaMinisterial : Bool) : Bool :=
  if informeEmitido then decide (diasTranscurridos.valor ≤ terminoInformeTecnicoARCOMDiasArt150.valor)
  else decide (diasTranscurridos.valor > terminoInformeTecnicoARCOMDiasArt150.valor) && resolucionMotivadaMinisterial

/-- Art. 151 LM: jurisdicción coactiva del Servicio de Rentas Internas para cobro de obligaciones mineras. -/
def procedeCoactivaSRIArt151 (obligacionMineraImpagaAFavorEstado : Bool) : Bool :=
  obligacionMineraImpagaAFavorEstado

/-- Art. 152 LM: renuncia parcial o total a hectáreas mineras sin perjuicio de terceros. -/
def renunciaHectareasPermitidaArt152 (concesionConstituida perjudicaTerceros : Bool) : Bool :=
  concesionConstituida && !perjudicaTerceros

/-- Art. 153 LM: transformación de renuncia voluntaria en procedimiento contencioso por oposición de terceros. -/
def renunciaEsContenciosaArt153 (oposicionTerceroPerjudicado : Bool) : Bool :=
  oposicionTerceroPerjudicado

/-- Art. 154 LM: solicitud de renuncia ante Ministerio Sectorial pidiendo cancelación total o modificación parcial. -/
def solicitudRenunciaValidaArt154 (destino : DestinoRenunciaArt154) (presentadaAnteMinisterio : Bool) : Bool :=
  match destino with
  | .cancelacionTotal => presentadaAnteMinisterio
  | .modificacionParcial => presentadaAnteMinisterio

/-- Art. 155 LM: protocolización notarial e inscripción registral del acto aprobatorio de la renuncia. -/
def perfeccionamientoRenunciaArt155
    (resolucionAprobatoria protocolizadaNotaria inscritaRegistroMinero : Bool) : Bool :=
  resolucionAprobatoria && protocolizadaNotaria && inscritaRegistroMinero

/-- Art. 156 LM: consentimiento de terceros por escritura pública o citación por `1` publicación en prensa. -/
def numPublicacionesCitacionRenunciaArt156 : Nat := 1

def tramiteAfectacionTercerosRenunciaArt156
    (afectaTerceros consentimientoEscrituraPublica publicacionesPrensa : Nat) : Bool :=
  if afectaTerceros == 0 then true
  else consentimientoEscrituraPublica == 1 || decide (publicacionesPrensa ≥ numPublicacionesCitacionRenunciaArt156)

/-- Art. 157 LM: causales taxativas de oposición a renuncia y apelación en término de `5` días. -/
def terminoApelacionOposicionRenunciaDiasArt157 : Dias := ⟨5⟩

def oposicionYApelacionRenunciaValidaArt157
    (existeContratoGravamenOEmbargo : Bool) (diasApelacion : Dias) : Bool :=
  existeContratoGravamenOEmbargo && decide (diasApelacion.valor ≤ terminoApelacionOposicionRenunciaDiasArt157.valor)

/-- Art. 158 LM: entrega de copia certificada de renuncia aprobada e inscrita para fines catastrales. -/
def entregaCatastralRenunciaCompletaArt158 (copiaCertificadaEntregadaAMinisterio : Bool) : Bool :=
  copiaCertificadaEntregadaAMinisterio

/-- DG 1 LM: deber de notificar al Ministerio el descubrimiento de minerales o sustancias radiactivas explotables. -/
def debeComunicarRadiactivosDG1 (concentracionEconomicamenteExplotable : Bool) : Bool :=
  concentracionEconomicamenteExplotable

/-- DG 2 LM: sanción por infracción no extintiva: `20` a `500` RBU más `0.1 %` (`10` bps) de la inversión. -/
def multaMinInfraccionRBU_DG2 : Nat := 20
def multaMaxInfraccionRBU_DG2 : Nat := 500
def porcentajeAdicionalInversionBpsDG2 : PuntosBase := ⟨10⟩

def sancionInfraccionMineraValidaDG2
    (multaRBU : Nat) (inversionCentavos adicionalCobrado : CentavosUSD) : Bool :=
  decide (multaRBU ≥ multaMinInfraccionRBU_DG2 && multaRBU ≤ multaMaxInfraccionRBU_DG2) &&
  decide (adicionalCobrado.valor == aplicarPuntosBase inversionCentavos.valor porcentajeAdicionalInversionBpsDG2)

/-- DG 3 LM: recaudación por SRI de regalías, patentes, utilidades atribuibles y ajuste soberano Art. 408 CRE. -/
def recaudacionSRIEstatalDG3 (recaudadoPorSRI : Bool) : Bool :=
  recaudadoPorSRI

/-- DG 5 LM: responsabilidad objetiva por todo daño ambiental derivado de actividad minera. -/
def responsabilidadObjetivaDanoAmbientalDG5 (existeDanoAmbiental : Bool) : Bool :=
  existeDanoAmbiental

/-- DG 6 LM: prohibición absoluta de actividad minera en territorios ancestrales de pueblos en aislamiento. -/
def actividadEnTerritorioAislamientoPermitidaDG6 (esTerritorioPueblosAislamientoVoluntario : Bool) : Bool :=
  !esTerritorioPueblosAislamientoVoluntario

/-- DG 8 LM: permisos permitidos en Galápagos únicamente en ZAS y fuera del Parque Nacional Galápagos. -/
def permisoGalapagosValidoDG8
    (esLibreAprovechamientoOAridosConstruccion enZonaZAS fueraParqueNacionalGalapagos : Bool) : Bool :=
  esLibreAprovechamientoOAridosConstruccion && enZonaZAS && fueraParqueNacionalGalapagos

/-- DG 9 LM: solicitudes previas a LOTS se sustancian bajo el régimen vigente al momento de su presentación. -/
def aplicaRegimenAnteriorLOTS_DG9 (presentadaAntesVigenciaLOTS : Bool) : Bool :=
  presentadaAntesVigenciaLOTS

/-- DT 1 LM: regularización en `120` días (concesiones Mandato 6) y `1` año (plantas de beneficio). -/
def plazoRegularizacionConcesionesDiasDT1 : Dias := ⟨120⟩
def plazoAdecuacionPlantasAniosDT1 : Anios := ⟨1⟩

def regularizacionTransitoriaEnPlazoDT1
    (esPlantaBeneficio : Bool) (diasConcesion : Dias) (aniosPlanta : Anios) : Bool :=
  if esPlantaBeneficio then decide (aniosPlanta.valor ≤ plazoAdecuacionPlantasAniosDT1.valor)
  else decide (diasConcesion.valor ≤ plazoRegularizacionConcesionesDiasDT1.valor)

/-- DT 3 LM: remisión de archivos mineros por Registradores de la Propiedad a ARCOM en `90` días término. -/
def plazoRemisionArchivosDiasDT3 : Dias := ⟨90⟩

def remisionArchivosRegistradoresEnPlazoDT3 (diasDesdePromulgacion : Dias) : Bool :=
  decide (diasDesdePromulgacion.valor ≤ plazoRemisionArchivosDiasDT3.valor)

/-- DT 5 LM: expedición de acuerdo ministerial de restitución de áreas en plazo de `90` días. -/
def plazoAcuerdoRestitucionDiasDT5 : Dias := ⟨90⟩

def acuerdoRestitucionEnPlazoDT5 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoAcuerdoRestitucionDiasDT5.valor)

/-- DT 6 LM: remisión del proyecto de Ley de Fomento a la Pequeña Minería en `180` días. -/
def plazoProyectoLeyFomentoDiasDT6 : Dias := ⟨180⟩

def proyectoLeyFomentoEnPlazoDT6 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoProyectoLeyFomentoDiasDT6.valor)

/-- DT 7 LM: dictación de reglamentos especiales para Josefina, Portovelo y Nambija en `180` días. -/
def plazoReglamentosZonasRiesgoDiasDT7 : Dias := ⟨180⟩

def reglamentosZonasRiesgoEnPlazoDT7 (diasDesdePromulgacion : Dias) : Bool :=
  decide (diasDesdePromulgacion.valor ≤ plazoReglamentosZonasRiesgoDiasDT7.valor)

/-- DT 8 LM: actualización del catálogo ambiental minero en plazo máximo de `3` meses. -/
def plazoCatalogoAmbientalMesesDT8 : Meses := ⟨3⟩

def catalogoAmbientalActualizadoEnPlazoDT8 (mesesDesdeVigencia : Meses) : Bool :=
  decide (mesesDesdeVigencia.valor ≤ plazoCatalogoAmbientalMesesDT8.valor)

/-- DT 8-2 LM: censo en `180` días para mineros artesanales con al menos `2` años de trabajo previo. -/
def plazoCensoArtesanalDiasDT8_2 : Dias := ⟨180⟩
def aniosTrabajoPrevioCensoDT8_2 : Anios := ⟨2⟩

def elegibleRegularizacionCensoDT8_2 (diasCenso : Dias) (aniosTrabajoPrevio : Anios) : Bool :=
  decide (diasCenso.valor ≤ plazoCensoArtesanalDiasDT8_2.valor) &&
  decide (aniosTrabajoPrevio.valor ≥ aniosTrabajoPrevioCensoDT8_2.valor)

/-- DT 9 LM: continuidad de plantas de beneficio preexistentes con permiso tras obtener licencia ambiental. -/
def plantaPreexistentePuedeContinuarDT9 (teniaPermisoYFuncionaba obtuvoLicenciaAmbiental : Bool) : Bool :=
  teniaPermisoYFuncionaba && obtuvoLicenciaAmbiental

/-- DT 10 LM: verificación por ARCOM en `90` días de inversión mínima y comprometida en subasta/remate. -/
def plazoVerificacionSubastaDiasDT10 : Dias := ⟨90⟩

def verificacionInversionSubastaEnPlazoDT10 (diasDesdeVigenciaLOTS : Dias) (cumpleInversion : Bool) : Bool :=
  decide (diasDesdeVigenciaLOTS.valor ≤ plazoVerificacionSubastaDiasDT10.valor) && cumpleInversion

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque02 (90/90 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-101", categoria := .regla_derrotable, resumen := "Servidumbres convenidas sobre predios superficiales y autorización INPC en patrimonio cultural.", funcionesAsociadas := ["servidumbreSueloValidaArt101"] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "Servidumbres sobre concesiones colindantes o áreas libres para ventilación, desagüe o acceso.", funcionesAsociadas := ["servidumbreColindantePermitidaArt102"] }
  , { unidadId := "art-103", categoria := .regla_determinista, resumen := "Carácter transitorio de servidumbres, solemnidad pública e inscripción en Registro Minero.", funcionesAsociadas := ["servidumbreInscritaYVigenteArt103"] }
  , { unidadId := "art-104", categoria := .regla_determinista, resumen := "Determinación y consignación previa de indemnización antes de ejercer servidumbre.", funcionesAsociadas := ["ejercicioServidumbreHabilitadoArt104"] }
  , { unidadId := "art-105", categoria := .regla_determinista, resumen := "Gastos de constitución de servidumbre a cargo exclusivo del concesionario beneficiado.", funcionesAsociadas := ["gastosServidumbreACargoBeneficiadoArt105"] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "Extinción de concesión o permiso por expiración del plazo o falta de solicitud.", funcionesAsociadas := ["concesionExtinguidaPorPlazoArt106"] }
  , { unidadId := "art-107", categoria := .regla_derrotable, resumen := "Renuncia total o reducción de concesión sin afectar derechos de terceros.", funcionesAsociadas := ["renunciaOReduccionConcesionValidaArt107"] }
  , { unidadId := "art-108", categoria := .regla_mixta, resumen := "Procedimiento administrativo de caducidad (15 días descargos, 15 días subsanación) e irreunciabilidad.", funcionesAsociadas := ["terminoDescargosCaducidadDiasArt108", "terminoSubsanacionCaducidadDiasArt108", "procedimientoCaducidadValidoArt108", "renunciaPermitidaEnCaducidadArt108"] }
  , { unidadId := "art-109", categoria := .regla_determinista, resumen := "Efectos de caducidad en firme: revocatoria, restitución sin pago y responsabilidad ambiental.", funcionesAsociadas := ["efectosCaducidadEnFirmeArt109"] }
  , { unidadId := "art-110", categoria := .regla_determinista, resumen := "Caducidad por impago de patentes, tasas, regalías y tributos.", funcionesAsociadas := ["caducaPorImpagoTributosArt110"] }
  , { unidadId := "art-111", categoria := .regla_determinista, resumen := "Caducidad por falta de presentación del informe anual de exploración e inversiones.", funcionesAsociadas := ["caducaPorNoInformeExploracionArt111"] }
  , { unidadId := "art-112", categoria := .regla_determinista, resumen := "Caducidad por omitir informes auditados de producción en el plazo del Art. 42.", funcionesAsociadas := ["caducaPorNoInformeProduccionArt112"] }
  , { unidadId := "art-113", categoria := .regla_determinista, resumen := "Caducidad por explotación previa al contrato o falsedad maliciosa en informes.", funcionesAsociadas := ["caducaPorExplotacionAnticipadaOFalsedadArt113"] }
  , { unidadId := "art-114", categoria := .regla_determinista, resumen := "Caducidad por alteración maliciosa comprobada de hitos demarcatorios.", funcionesAsociadas := ["caducaPorAlteracionHitosArt114"] }
  , { unidadId := "art-115", categoria := .regla_determinista, resumen := "Caducidad por daño ambiental calificado y pronunciamiento hídrico si aplica.", funcionesAsociadas := ["caducaPorDanoAmbientalArt115"] }
  , { unidadId := "art-116", categoria := .regla_determinista, resumen := "Caducidad previo informe INPC por daño grave, permanente o irreparable al patrimonio cultural.", funcionesAsociadas := ["caducaPorDanoPatrimonioCulturalArt116"] }
  , { unidadId := "art-117", categoria := .regla_determinista, resumen := "Caducidad por violación de derechos humanos acreditada en sentencia ejecutoriada.", funcionesAsociadas := ["caducaPorViolacionDDHHArt117"] }
  , { unidadId := "art-117-innum-1", categoria := .regla_determinista, resumen := "Caducidad de concesiones obtenidas por subasta y remate por incumplir inversión comprometida.", funcionesAsociadas := ["caducaPorIncumplimientoInversionSubastaArt117_1"] }
  , { unidadId := "art-118", categoria := .regla_determinista, resumen := "Inhabilidad de 3 años tras caducidad por incumplimiento para obtener nueva concesión.", funcionesAsociadas := ["aniosInhabilidadPostCaducidadArt118", "inhabilitadoTrasCaducidadArt118"] }
  , { unidadId := "art-119", categoria := .regla_determinista, resumen := "Responsabilidad administrativa, civil y penal de funcionarios y profesionales.", funcionesAsociadas := ["responsabilidadFuncionariosYProfesionalesArt119"] }
  , { unidadId := "art-120", categoria := .regla_determinista, resumen := "Nulidad de títulos otorgados contra ley o superpuestos sobre concesión inscrita.", funcionesAsociadas := ["tituloMineroEsNuloArt120"] }
  , { unidadId := "art-121", categoria := .regla_determinista, resumen := "Competencia ministerial para resolver nulidad y devolver el área minera.", funcionesAsociadas := ["resolucionNulidadConcesionArt121"] }
  , { unidadId := "art-122", categoria := .regla_derrotable, resumen := "Conservación de propiedad y retiro de bienes tras extinción salvo caducidad Art. 109.", funcionesAsociadas := ["puedeRetirarBienesTrasExtincionArt122"] }
  , { unidadId := "art-123", categoria := .regla_derrotable, resumen := "Sujeción de contratos mineros al Art. 125 y supletoriedad del derecho privado.", funcionesAsociadas := ["regimenContratoMineroArt123"] }
  , { unidadId := "art-124", categoria := .regla_determinista, resumen := "Validez de contratos mineros por escritura pública, registro y publicación web.", funcionesAsociadas := ["contratoMineroValidoArt124"] }
  , { unidadId := "art-125", categoria := .regla_determinista, resumen := "Cesión de derechos mineros previa autorización ARCOM e inscripción registral.", funcionesAsociadas := ["cesionDerechosMinerosValidaArt125"] }
  , { unidadId := "art-126", categoria := .regla_determinista, resumen := "Promesa irrevocable de cesión o transferencia obligatoria para el oferente.", funcionesAsociadas := ["promesaCesionMineraValidaArt126"] }
  , { unidadId := "art-127", categoria := .regla_determinista, resumen := "Improcedencia de rescisión por lesión enorme en cesiones y permutas mineras.", funcionesAsociadas := ["rescisionPorLesionEnormeProcedeArt127"] }
  , { unidadId := "art-127-innum-1", categoria := .regla_determinista, resumen := "Registro y comunicación en 30 días de transferencias societarias > 10 %.", funcionesAsociadas := ["umbralTransferenciaAccionariaBpsArt127_1", "terminoComunicacionTransferenciaDiasArt127_1", "debeInscribirYComunicarTransferenciaArt127_1"] }
  , { unidadId := "art-128", categoria := .regla_determinista, resumen := "Cesión en garantía mediante escritura pública e inscripción en Registro Minero.", funcionesAsociadas := ["cesionEnGarantiaValidaArt128"] }
  , { unidadId := "art-129", categoria := .regla_determinista, resumen := "Prenda minera sobre bienes muebles y minerales extraídos con marginación registral.", funcionesAsociadas := ["prendaMineraValidaArt129"] }
  , { unidadId := "art-130", categoria := .regla_determinista, resumen := "Ejecución judicial hasta remate sin interrupción de labores mineras.", funcionesAsociadas := ["ejecucionGarantiaRespetaLaboresArt130"] }
  , { unidadId := "art-130-innum-1", categoria := .regla_determinista, resumen := "Exclusividad de la ENAMI para celebrar contratos de operación en pequeña minería.", funcionesAsociadas := ["contratoOperacionPequenaMineriaValidoArt130_1"] }
  , { unidadId := "art-130-innum-2", categoria := .regla_determinista, resumen := "Autorización previa de la Autoridad Nacional Minera para contratos de operación ENAMI.", funcionesAsociadas := ["autorizacionContratoOperacionENAMIArt130_2"] }
  , { unidadId := "art-131", categoria := .regla_determinista, resumen := "Constitución de condominio minero por solicitud conjunta de personas naturales.", funcionesAsociadas := ["condominioMineroConstituidoArt131"] }
  , { unidadId := "art-132", categoria := .regla_determinista, resumen := "Responsabilidad solidaria de condóminos y régimen de procurador común.", funcionesAsociadas := ["notificacionCondominioSurtEfectoArt132"] }
  , { unidadId := "art-133", categoria := .regla_determinista, resumen := "Equiparación de cooperativas, asociaciones, condominios y microempresas mineras.", funcionesAsociadas := ["sujetoAsociativoMineroHabilitadoArt133"] }
  , { unidadId := "art-133-innum-1", categoria := .regla_derrotable, resumen := "Régimen de mediana minería exento de contrato Art. 41 con manifiestos y patente.", funcionesAsociadas := ["regimenMedianaMineriaAplicaArt133_1"] }
  , { unidadId := "art-133-innum-2", categoria := .regla_determinista, resumen := "Regalías en mediana minería y utilidades: 5 % trabajadores y 10 % Estado.", funcionesAsociadas := ["cuotaUtilidadesTrabajadoresMedianaBpsArt133_2", "cuotaUtilidadesEstadoMedianaBpsArt133_2", "repartoUtilidadesMedianaMineriaArt133_2"] }
  , { unidadId := "art-133-innum-3", categoria := .regla_determinista, resumen := "Rangos de producción diaria en mediana minería (301–3000 t o m3/día).", funcionesAsociadas := ["CategoriaProduccionMinera", "rangoMedianaMineriaArt133_3", "enRangoMedianaMineriaArt133_3"] }
  , { unidadId := "art-133-innum-4", categoria := .definicion, resumen := "Definición de minería a gran escala por superación de máximos de mediana minería.", funcionesAsociadas := ["esGranEscalaArt133_4"] }
  , { unidadId := "art-134-innum-1", categoria := .regla_determinista, resumen := "Topes de producción diaria en minería artesanal (10, 50, 100, 120).", funcionesAsociadas := ["topeMineriaArtesanalArt134_1", "enRangoMineriaArtesanalArt134_1"] }
  , { unidadId := "art-134-innum-2", categoria := .regla_determinista, resumen := "Conversión de permisos artesanales a pequeña minería y acumulación de áreas.", funcionesAsociadas := ["modificacionYAcumulacionAreasArt134_2"] }
  , { unidadId := "art-135", categoria := .regla_determinista, resumen := "Extinción de permisos artesanales conforme al Título VI Capítulos I y III.", funcionesAsociadas := ["extincionPermisoArtesanalProcedeArt135"] }
  , { unidadId := "art-136", categoria := .no_operativa, resumen := "Mandato programático de asistencia técnica, ambiental y capacitación artesanal.", funcionesAsociadas := [] }
  , { unidadId := "art-137", categoria := .regla_determinista, resumen := "Delegación del régimen especial de pequeña minería a iniciativa privada, cooperativas y EPS.", funcionesAsociadas := ["delegacionPequenaMineriaPermitidaArt137"] }
  , { unidadId := "art-138-innum-1", categoria := .regla_determinista, resumen := "Topes de producción diaria en pequeña minería (300, 500, 800, 1000, 1500).", funcionesAsociadas := ["topePequenaMineriaArt138_1", "enRangoPequenaMineriaArt138_1"] }
  , { unidadId := "art-138-innum-2", categoria := .regla_determinista, resumen := "Informes anuales hasta 31 de marzo y suspensión definitiva tras demora > 90 días.", funcionesAsociadas := ["plazoMaxDemoraManifiestosDiasArt138_2", "fechaLimiteInformeAnualMesArt138_2", "fechaLimiteInformeAnualDiaArt138_2", "cumplimientoManifiestosPequenaMineriaArt138_2"] }
  , { unidadId := "art-139", categoria := .regla_determinista, resumen := "Otorgamiento y alcance exclusivo de concesiones de pequeña minería.", funcionesAsociadas := ["concesionPequenaMineriaOtorgadaArt139"] }
  , { unidadId := "art-140", categoria := .regla_determinista, resumen := "Registro obligatorio de la condición de pequeño minero ante el Ministerio.", funcionesAsociadas := ["habilitadoBeneficiosPequenoMineroArt140"] }
  , { unidadId := "art-141", categoria := .regla_determinista, resumen := "Cumplimiento de Título IV, normativa ambiental y capacitación en pequeña minería.", funcionesAsociadas := ["cumpleObligacionesPequenaMineriaArt141"] }
  , { unidadId := "art-142", categoria := .regla_determinista, resumen := "Competencia ministerial y municipal en materiales de construcción, áridos y pétreos.", funcionesAsociadas := ["AutoridadMaterialConstruccionArt142", "autoridadCompetenteMaterialConstruccionArt142"] }
  , { unidadId := "art-143", categoria := .regla_derrotable, resumen := "Régimen de materiales de construcción, preferencia del propietario del suelo y regalías.", funcionesAsociadas := ["regimenMaterialesConstruccionArt143"] }
  , { unidadId := "art-144", categoria := .regla_determinista, resumen := "Libre aprovechamiento para obra pública y sanción de 200 RBU por desvío.", funcionesAsociadas := ["multaDesvioLibreAprovechamientoRBUArt144", "libreAprovechamientoYSancionArt144"] }
  , { unidadId := "art-145", categoria := .regla_determinista, resumen := "Sujeción de minería no metálica a normas generales de concesiones y regalías.", funcionesAsociadas := ["regimenMineriaNoMetalicaValidoArt145"] }
  , { unidadId := "art-146", categoria := .regla_determinista, resumen := "Aprovechamiento de sustancias minerales en fondo marino por INIGEMM y ENAMI.", funcionesAsociadas := ["aprovechamientoFondoMarinoValidoArt146"] }
  , { unidadId := "art-147", categoria := .regla_determinista, resumen := "Depreciación acelerada ante el SRI previo informe de ARCOM.", funcionesAsociadas := ["procedeDepreciacionAceleradaArt147"] }
  , { unidadId := "art-148", categoria := .regla_determinista, resumen := "Acogimiento de mineros artesanales al Régimen Impositivo Simplificado (RISE).", funcionesAsociadas := ["artesanalElegibleRISEArt148"] }
  , { unidadId := "art-149", categoria := .regla_determinista, resumen := "Tarifa 0 % de IVA en compras de oro efectuadas por el BCE o agentes autorizados.", funcionesAsociadas := ["ivaTarifaCeroOroBCEArt149"] }
  , { unidadId := "art-150", categoria := .regla_derrotable, resumen := "Competencia ARCOM, jurisdicción contenciosa e informe técnico previo en 30 días.", funcionesAsociadas := ["terminoInformeTecnicoARCOMDiasArt150", "informeARCOMEnTerminoOResolucionDirectaArt150"] }
  , { unidadId := "art-151", categoria := .regla_determinista, resumen := "Jurisdicción coactiva del SRI para cobro de regalías, patentes, tributos y multas.", funcionesAsociadas := ["procedeCoactivaSRIArt151"] }
  , { unidadId := "art-152", categoria := .regla_derrotable, resumen := "Renuncia total o parcial a hectáreas mineras sin perjuicio de terceros.", funcionesAsociadas := ["renunciaHectareasPermitidaArt152"] }
  , { unidadId := "art-153", categoria := .regla_determinista, resumen := "Conversión de renuncia voluntaria en contenciosa por oposición de terceros.", funcionesAsociadas := ["renunciaEsContenciosaArt153"] }
  , { unidadId := "art-154", categoria := .regla_determinista, resumen := "Solicitud de renuncia para cancelación o modificación registral.", funcionesAsociadas := ["DestinoRenunciaArt154", "solicitudRenunciaValidaArt154"] }
  , { unidadId := "art-155", categoria := .regla_determinista, resumen := "Protocolización notarial e inscripción registral del acto aprobatorio de renuncia.", funcionesAsociadas := ["perfeccionamientoRenunciaArt155"] }
  , { unidadId := "art-156", categoria := .regla_derrotable, resumen := "Consentimiento de terceros por escritura pública o citación por una publicación.", funcionesAsociadas := ["numPublicacionesCitacionRenunciaArt156", "tramiteAfectacionTercerosRenunciaArt156"] }
  , { unidadId := "art-157", categoria := .regla_determinista, resumen := "Causales taxativas de oposición a renuncia y apelación en 5 días término.", funcionesAsociadas := ["terminoApelacionOposicionRenunciaDiasArt157", "oposicionYApelacionRenunciaValidaArt157"] }
  , { unidadId := "art-158", categoria := .regla_determinista, resumen := "Entrega de copia certificada de renuncia inscrita para fines catastrales.", funcionesAsociadas := ["entregaCatastralRenunciaCompletaArt158"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Deber de comunicar descubrimiento de sustancias radiactivas explotables.", funcionesAsociadas := ["debeComunicarRadiactivosDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista, resumen := "Multas de 20 a 500 RBU más 0.1 % de la inversión por infracciones no extintivas.", funcionesAsociadas := ["multaMinInfraccionRBU_DG2", "multaMaxInfraccionRBU_DG2", "porcentajeAdicionalInversionBpsDG2", "sancionInfraccionMineraValidaDG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista, resumen := "Titularidad estatal y recaudación por SRI de regalías, patentes y utilidades.", funcionesAsociadas := ["recaudacionSRIEstatalDG3"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .no_operativa, resumen := "Declaración sobre ejecutoria de extinciones derivadas del Mandato No. 6.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista, resumen := "Responsabilidad objetiva por todo daño ambiental en actividad minera.", funcionesAsociadas := ["responsabilidadObjetivaDanoAmbientalDG5"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_determinista, resumen := "Prohibición absoluta de minería en territorios de pueblos en aislamiento voluntario.", funcionesAsociadas := ["actividadEnTerritorioAislamientoPermitidaDG6"] }
  , { unidadId := "disposicion-general-septima", categoria := .no_operativa, resumen := "Disposición derogada expresamente por el Art. 45 de la Ley s/n, R.O. 405-S, 29-XII-2014.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-octava", categoria := .regla_determinista, resumen := "Régimen restringido en Galápagos a libre aprovechamiento y áridos en ZAS.", funcionesAsociadas := ["permisoGalapagosValidoDG8"] }
  , { unidadId := "disposicion-general-novena", categoria := .regla_determinista, resumen := "Régimen aplicable a solicitudes de cambio de período previas a LOTS.", funcionesAsociadas := ["aplicaRegimenAnteriorLOTS_DG9"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Regularización transitoria en 120 días para concesiones y 1 año para plantas.", funcionesAsociadas := ["plazoRegularizacionConcesionesDiasDT1", "plazoAdecuacionPlantasAniosDT1", "regularizacionTransitoriaEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .no_operativa, resumen := "Régimen transitorio orgánico de suplencia institucional hasta creación de ARCOM e INIGEMM.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Remisión de archivos mineros por Registradores a ARCOM en 90 días término.", funcionesAsociadas := ["plazoRemisionArchivosDiasDT3", "remisionArchivosRegistradoresEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .no_operativa, resumen := "Disposición derogada expresamente por el Art. 46 de la Ley s/n, R.O. 405-S, 29-XII-2014.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "Acuerdo ministerial de restitución de áreas mineras Art. 24 en 90 días.", funcionesAsociadas := ["plazoAcuerdoRestitucionDiasDT5", "acuerdoRestitucionEnPlazoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "Remisión de proyecto de Ley de Fomento a Pequeña Minería en 180 días.", funcionesAsociadas := ["plazoProyectoLeyFomentoDiasDT6", "proyectoLeyFomentoEnPlazoDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista, resumen := "Reglamentos especiales para Josefina, Portovelo y Nambija en 180 días.", funcionesAsociadas := ["plazoReglamentosZonasRiesgoDiasDT7", "reglamentosZonasRiesgoEnPlazoDT7"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "Actualización de catálogo ambiental minero en plazo máximo de 3 meses.", funcionesAsociadas := ["plazoCatalogoAmbientalMesesDT8", "catalogoAmbientalActualizadoEnPlazoDT8"] }
  , { unidadId := "disposicion-transitoria-octava-2", categoria := .regla_determinista, resumen := "Censo artesanal en 180 días para quienes acrediten al menos 2 años previos.", funcionesAsociadas := ["plazoCensoArtesanalDiasDT8_2", "aniosTrabajoPrevioCensoDT8_2", "elegibleRegularizacionCensoDT8_2"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_derrotable, resumen := "Continuidad operativa de plantas preexistentes con licencia ambiental.", funcionesAsociadas := ["plantaPreexistentePuedeContinuarDT9"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista, resumen := "Verificación ARCOM en 90 días de inversión mínima en concesiones de subasta/remate.", funcionesAsociadas := ["plazoVerificacionSubastaDiasDT10", "verificacionInversionSubastaEnPlazoDT10"] }
  , { unidadId := "disposicion-final-primera", categoria := .no_operativa, resumen := "Derogatoria de la Ley de Minería 126 de 1991 y reformas Decreto Ley 2000.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-segunda", categoria := .no_operativa, resumen := "Vigencia desde publicación en Registro Oficial y exigencia de reforma expresa.", funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_min_b2_territorios_aislamiento_prohibidos_dg6 :
    actividadEnTerritorioAislamientoPermitidaDG6 true = false := by
  rfl

theorem thm_min_b2_enami_exclusiva_pequena_mineria_art130_1 :
    ∀ (c : Bool), contratoOperacionPequenaMineriaValidoArt130_1 false c = false := by
  intro c
  rfl

theorem thm_min_b2_particion_estricta_artesanal_pequena_mediana_gran_escala :
    ∀ (cat : CategoriaProduccionMinera) (v : Nat),
      enRangoMedianaMineriaArt133_3 cat v = true →
      esGranEscalaArt133_4 cat v = false := by
  intro cat v hv
  unfold enRangoMedianaMineriaArt133_3 esGranEscalaArt133_4 at *
  cases cat <;>
    (dsimp only [rangoMedianaMineriaArt133_3] at *;
     simp only [Bool.and_eq_true, decide_eq_true_eq, decide_eq_false_iff_not] at *;
     omega)

theorem thm_min_b2_caducidad_art109_impide_retiro_bienes_art122 :
    ∀ (a : Bool), puedeRetirarBienesTrasExtincionArt122 true a = false := by
  intro a
  rfl

theorem thm_min_b2_lesion_enorme_excluida_contratos_mineros_art127 :
    rescisionPorLesionEnormeProcedeArt127 true = false := by
  rfl

theorem thm_min_b2_inhabilidad_3_anios_post_caducidad_art118 :
    ∀ (a : Anios), a.valor ≥ 3 → inhabilitadoTrasCaducidadArt118 true a = false := by
  intro a ha
  unfold inhabilitadoTrasCaducidadArt118 aniosInhabilidadPostCaducidadArt118
  simp only [Bool.true_and, decide_eq_false_iff_not]
  omega

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    servidumbreSueloValidaArt101 true true true = true ∧
    servidumbreColindantePermitidaArt102 true true = true ∧
    servidumbreInscritaYVigenteArt103 true true true = true ∧
    ejercicioServidumbreHabilitadoArt104 true true = true ∧
    gastosServidumbreACargoBeneficiadoArt105 true = true ∧
    concesionExtinguidaPorPlazoArt106 true false = true ∧
    renunciaOReduccionConcesionValidaArt107 true false = true ∧
    procedimientoCaducidadValidoArt108 false false false true 14 15 = false ∧
    procedimientoCaducidadValidoArt108 false false false true 15 15 = true ∧
    procedimientoCaducidadValidoArt108 false false false true 16 15 = true ∧
    procedimientoCaducidadValidoArt108 false false false true 15 14 = false ∧
    procedimientoCaducidadValidoArt108 false false false true 15 16 = true ∧
    renunciaPermitidaEnCaducidadArt108 false = true ∧
    efectosCaducidadEnFirmeArt109 true false true = true ∧
    caducaPorImpagoTributosArt110 true = true ∧
    caducaPorNoInformeExploracionArt111 false = true ∧
    caducaPorNoInformeProduccionArt112 false = true ∧
    caducaPorExplotacionAnticipadaOFalsedadArt113 true false = true ∧
    caducaPorAlteracionHitosArt114 true = true ∧
    caducaPorDanoAmbientalArt115 true true true = true ∧
    caducaPorDanoPatrimonioCulturalArt116 true true = true ∧
    caducaPorViolacionDDHHArt117 true = true ∧
    caducaPorIncumplimientoInversionSubastaArt117_1 true true = true ∧
    inhabilitadoTrasCaducidadArt118 true ⟨2⟩ = true ∧
    inhabilitadoTrasCaducidadArt118 true ⟨3⟩ = false ∧
    inhabilitadoTrasCaducidadArt118 true ⟨4⟩ = false ∧
    responsabilidadFuncionariosYProfesionalesArt119 true false = true ∧
    tituloMineroEsNuloArt120 true false false = true ∧
    resolucionNulidadConcesionArt121 true = true ∧
    puedeRetirarBienesTrasExtincionArt122 false true = true := by
  decide

example :
    regimenContratoMineroArt123 true true = true ∧
    contratoMineroValidoArt124 true true true = true ∧
    cesionDerechosMinerosValidaArt125 false true true = true ∧
    promesaCesionMineraValidaArt126 true true = true ∧
    rescisionPorLesionEnormeProcedeArt127 false = true ∧
    debeInscribirYComunicarTransferenciaArt127_1 ⟨999⟩ ⟨40⟩ false = true ∧
    debeInscribirYComunicarTransferenciaArt127_1 ⟨1000⟩ ⟨40⟩ false = true ∧
    debeInscribirYComunicarTransferenciaArt127_1 ⟨1001⟩ ⟨29⟩ true = true ∧
    debeInscribirYComunicarTransferenciaArt127_1 ⟨1001⟩ ⟨30⟩ true = true ∧
    debeInscribirYComunicarTransferenciaArt127_1 ⟨1001⟩ ⟨31⟩ true = false ∧
    cesionEnGarantiaValidaArt128 true true = true ∧
    prendaMineraValidaArt129 true true = true ∧
    ejecucionGarantiaRespetaLaboresArt130 false = true ∧
    contratoOperacionPequenaMineriaValidoArt130_1 true true = true ∧
    autorizacionContratoOperacionENAMIArt130_2 true true = true ∧
    condominioMineroConstituidoArt131 true true = true ∧
    notificacionCondominioSurtEfectoArt132 true true false = true ∧
    sujetoAsociativoMineroHabilitadoArt133 true = true ∧
    regimenMedianaMineriaAplicaArt133_1 true true true = true ∧
    repartoUtilidadesMedianaMineriaArt133_2 ⟨10000⟩ = (⟨500⟩, ⟨1000⟩) ∧
    repartoUtilidadesMedianaMineriaArt133_2 ⟨10000⟩ ≠ (⟨490⟩, ⟨1000⟩) := by
  decide

example :
    enRangoMedianaMineriaArt133_3 .metalicosSubterranea 300 = false ∧
    enRangoMedianaMineriaArt133_3 .metalicosSubterranea 301 = true ∧
    enRangoMedianaMineriaArt133_3 .metalicosSubterranea 302 = true ∧
    enRangoMedianaMineriaArt133_3 .metalicosSubterranea 999 = true ∧
    enRangoMedianaMineriaArt133_3 .metalicosSubterranea 1000 = true ∧
    enRangoMedianaMineriaArt133_3 .metalicosSubterranea 1001 = false ∧
    enRangoMedianaMineriaArt133_3 .metalicosCieloAbierto 1000 = false ∧
    enRangoMedianaMineriaArt133_3 .metalicosCieloAbierto 1001 = true ∧
    enRangoMedianaMineriaArt133_3 .metalicosCieloAbierto 1002 = true ∧
    enRangoMedianaMineriaArt133_3 .metalicosCieloAbierto 1999 = true ∧
    enRangoMedianaMineriaArt133_3 .metalicosCieloAbierto 2000 = true ∧
    enRangoMedianaMineriaArt133_3 .metalicosCieloAbierto 2001 = false ∧
    enRangoMedianaMineriaArt133_3 .metalicosAluvial 1500 = false ∧
    enRangoMedianaMineriaArt133_3 .metalicosAluvial 1501 = true ∧
    enRangoMedianaMineriaArt133_3 .metalicosAluvial 1502 = true ∧
    enRangoMedianaMineriaArt133_3 .metalicosAluvial 2999 = true ∧
    enRangoMedianaMineriaArt133_3 .metalicosAluvial 3000 = true ∧
    enRangoMedianaMineriaArt133_3 .metalicosAluvial 3001 = false ∧
    enRangoMedianaMineriaArt133_3 .noMetalicos 1000 = false ∧
    enRangoMedianaMineriaArt133_3 .noMetalicos 1001 = true ∧
    enRangoMedianaMineriaArt133_3 .noMetalicos 1002 = true ∧
    enRangoMedianaMineriaArt133_3 .noMetalicos 2999 = true ∧
    enRangoMedianaMineriaArt133_3 .noMetalicos 3000 = true ∧
    enRangoMedianaMineriaArt133_3 .noMetalicos 3001 = false := by
  decide

example :
    enRangoMedianaMineriaArt133_3 .construccionTerrazasAluviales 800 = false ∧
    enRangoMedianaMineriaArt133_3 .construccionTerrazasAluviales 801 = true ∧
    enRangoMedianaMineriaArt133_3 .construccionTerrazasAluviales 802 = true ∧
    enRangoMedianaMineriaArt133_3 .construccionTerrazasAluviales 1999 = true ∧
    enRangoMedianaMineriaArt133_3 .construccionTerrazasAluviales 2000 = true ∧
    enRangoMedianaMineriaArt133_3 .construccionTerrazasAluviales 2001 = false ∧
    enRangoMedianaMineriaArt133_3 .construccionRocaDuraCantera 500 = false ∧
    enRangoMedianaMineriaArt133_3 .construccionRocaDuraCantera 501 = true ∧
    enRangoMedianaMineriaArt133_3 .construccionRocaDuraCantera 502 = true ∧
    enRangoMedianaMineriaArt133_3 .construccionRocaDuraCantera 999 = true ∧
    enRangoMedianaMineriaArt133_3 .construccionRocaDuraCantera 1000 = true ∧
    enRangoMedianaMineriaArt133_3 .construccionRocaDuraCantera 1001 = false ∧
    esGranEscalaArt133_4 .metalicosSubterranea 1000 = false ∧
    esGranEscalaArt133_4 .metalicosSubterranea 1001 = true ∧
    enRangoMineriaArtesanalArt134_1 .metalicosSubterranea 0 = false ∧
    enRangoMineriaArtesanalArt134_1 .metalicosSubterranea 1 = true ∧
    enRangoMineriaArtesanalArt134_1 .metalicosSubterranea 9 = true ∧
    enRangoMineriaArtesanalArt134_1 .metalicosSubterranea 10 = true ∧
    enRangoMineriaArtesanalArt134_1 .metalicosSubterranea 11 = false ∧
    enRangoMineriaArtesanalArt134_1 .metalicosCieloAbierto 10 = true ∧
    enRangoMineriaArtesanalArt134_1 .metalicosCieloAbierto 11 = false ∧
    enRangoMineriaArtesanalArt134_1 .metalicosAluvial 119 = true ∧
    enRangoMineriaArtesanalArt134_1 .metalicosAluvial 120 = true ∧
    enRangoMineriaArtesanalArt134_1 .metalicosAluvial 121 = false ∧
    enRangoMineriaArtesanalArt134_1 .noMetalicos 49 = true ∧
    enRangoMineriaArtesanalArt134_1 .noMetalicos 50 = true ∧
    enRangoMineriaArtesanalArt134_1 .noMetalicos 51 = false ∧
    enRangoMineriaArtesanalArt134_1 .construccionTerrazasAluviales 99 = true ∧
    enRangoMineriaArtesanalArt134_1 .construccionTerrazasAluviales 100 = true ∧
    enRangoMineriaArtesanalArt134_1 .construccionTerrazasAluviales 101 = false ∧
    enRangoMineriaArtesanalArt134_1 .construccionRocaDuraCantera 49 = true ∧
    enRangoMineriaArtesanalArt134_1 .construccionRocaDuraCantera 50 = true ∧
    enRangoMineriaArtesanalArt134_1 .construccionRocaDuraCantera 51 = false := by
  decide

example :
    modificacionYAcumulacionAreasArt134_2 true true = true ∧
    extincionPermisoArtesanalProcedeArt135 true = true ∧
    delegacionPequenaMineriaPermitidaArt137 true = true ∧
    enRangoPequenaMineriaArt138_1 .metalicosSubterranea 0 = false ∧
    enRangoPequenaMineriaArt138_1 .metalicosSubterranea 1 = true ∧
    enRangoPequenaMineriaArt138_1 .metalicosSubterranea 299 = true ∧
    enRangoPequenaMineriaArt138_1 .metalicosSubterranea 300 = true ∧
    enRangoPequenaMineriaArt138_1 .metalicosSubterranea 301 = false ∧
    enRangoPequenaMineriaArt138_1 .metalicosCieloAbierto 999 = true ∧
    enRangoPequenaMineriaArt138_1 .metalicosCieloAbierto 1000 = true ∧
    enRangoPequenaMineriaArt138_1 .metalicosCieloAbierto 1001 = false ∧
    enRangoPequenaMineriaArt138_1 .metalicosAluvial 1499 = true ∧
    enRangoPequenaMineriaArt138_1 .metalicosAluvial 1500 = true ∧
    enRangoPequenaMineriaArt138_1 .metalicosAluvial 1501 = false ∧
    enRangoPequenaMineriaArt138_1 .noMetalicos 999 = true ∧
    enRangoPequenaMineriaArt138_1 .noMetalicos 1000 = true ∧
    enRangoPequenaMineriaArt138_1 .noMetalicos 1001 = false ∧
    enRangoPequenaMineriaArt138_1 .construccionTerrazasAluviales 799 = true ∧
    enRangoPequenaMineriaArt138_1 .construccionTerrazasAluviales 800 = true ∧
    enRangoPequenaMineriaArt138_1 .construccionTerrazasAluviales 801 = false ∧
    enRangoPequenaMineriaArt138_1 .construccionRocaDuraCantera 499 = true ∧
    enRangoPequenaMineriaArt138_1 .construccionRocaDuraCantera 500 = true ∧
    enRangoPequenaMineriaArt138_1 .construccionRocaDuraCantera 501 = false ∧
    cumplimientoManifiestosPequenaMineriaArt138_2 ⟨2025, 3, 30⟩ 2025 false ⟨89⟩ = true ∧
    cumplimientoManifiestosPequenaMineriaArt138_2 ⟨2025, 3, 31⟩ 2025 false ⟨90⟩ = true ∧
    cumplimientoManifiestosPequenaMineriaArt138_2 ⟨2025, 3, 32⟩ 2025 false ⟨90⟩ = false ∧
    cumplimientoManifiestosPequenaMineriaArt138_2 ⟨2025, 4, 1⟩ 2025 false ⟨90⟩ = false ∧
    cumplimientoManifiestosPequenaMineriaArt138_2 ⟨2025, 2, 28⟩ 2025 false ⟨90⟩ = true ∧
    cumplimientoManifiestosPequenaMineriaArt138_2 ⟨2025, 3, 31⟩ 2025 false ⟨91⟩ = false := by
  decide

example :
    concesionPequenaMineriaOtorgadaArt139 true true = true ∧
    habilitadoBeneficiosPequenoMineroArt140 true = true ∧
    cumpleObligacionesPequenaMineriaArt141 true true true = true ∧
    autoridadCompetenteMaterialConstruccionArt142 true = .gobiernoMunicipal ∧
    autoridadCompetenteMaterialConstruccionArt142 false = .ministerioSectorial ∧
    regimenMaterialesConstruccionArt143 true true true true = true ∧
    libreAprovechamientoYSancionArt144 true true false true = (true, 0) ∧
    libreAprovechamientoYSancionArt144 true false false true = (false, 200) ∧
    regimenMineriaNoMetalicaValidoArt145 true true = true ∧
    aprovechamientoFondoMarinoValidoArt146 true true = true ∧
    procedeDepreciacionAceleradaArt147 true true true = true ∧
    artesanalElegibleRISEArt148 true true = true ∧
    ivaTarifaCeroOroBCEArt149 true false = true ∧
    informeARCOMEnTerminoOResolucionDirectaArt150 ⟨29⟩ true false = true ∧
    informeARCOMEnTerminoOResolucionDirectaArt150 ⟨30⟩ true false = true ∧
    informeARCOMEnTerminoOResolucionDirectaArt150 ⟨31⟩ true false = false ∧
    procedeCoactivaSRIArt151 true = true ∧
    renunciaHectareasPermitidaArt152 true false = true ∧
    renunciaEsContenciosaArt153 true = true ∧
    solicitudRenunciaValidaArt154 .cancelacionTotal true = true ∧
    perfeccionamientoRenunciaArt155 true true true = true ∧
    tramiteAfectacionTercerosRenunciaArt156 1 0 0 = false ∧
    tramiteAfectacionTercerosRenunciaArt156 1 0 1 = true ∧
    tramiteAfectacionTercerosRenunciaArt156 1 0 2 = true ∧
    tramiteAfectacionTercerosRenunciaArt156 1 1 0 = true ∧
    tramiteAfectacionTercerosRenunciaArt156 1 2 0 = false ∧
    oposicionYApelacionRenunciaValidaArt157 true ⟨4⟩ = true ∧
    oposicionYApelacionRenunciaValidaArt157 true ⟨5⟩ = true ∧
    oposicionYApelacionRenunciaValidaArt157 true ⟨6⟩ = false ∧
    entregaCatastralRenunciaCompletaArt158 true = true := by
  decide

example :
    debeComunicarRadiactivosDG1 true = true ∧
    sancionInfraccionMineraValidaDG2 19 ⟨10000⟩ ⟨10⟩ = false ∧
    sancionInfraccionMineraValidaDG2 20 ⟨10000⟩ ⟨10⟩ = true ∧
    sancionInfraccionMineraValidaDG2 21 ⟨10000⟩ ⟨10⟩ = true ∧
    sancionInfraccionMineraValidaDG2 499 ⟨10000⟩ ⟨10⟩ = true ∧
    sancionInfraccionMineraValidaDG2 500 ⟨10000⟩ ⟨10⟩ = true ∧
    sancionInfraccionMineraValidaDG2 501 ⟨10000⟩ ⟨10⟩ = false ∧
    sancionInfraccionMineraValidaDG2 20 ⟨10000⟩ ⟨9⟩ = false ∧
    sancionInfraccionMineraValidaDG2 20 ⟨10000⟩ ⟨11⟩ = false ∧
    recaudacionSRIEstatalDG3 true = true ∧
    responsabilidadObjetivaDanoAmbientalDG5 true = true ∧
    actividadEnTerritorioAislamientoPermitidaDG6 false = true ∧
    permisoGalapagosValidoDG8 true true true = true ∧
    aplicaRegimenAnteriorLOTS_DG9 true = true ∧
    regularizacionTransitoriaEnPlazoDT1 false ⟨119⟩ ⟨0⟩ = true ∧
    regularizacionTransitoriaEnPlazoDT1 false ⟨120⟩ ⟨0⟩ = true ∧
    regularizacionTransitoriaEnPlazoDT1 false ⟨121⟩ ⟨0⟩ = false ∧
    regularizacionTransitoriaEnPlazoDT1 true ⟨0⟩ ⟨1⟩ = true ∧
    regularizacionTransitoriaEnPlazoDT1 true ⟨0⟩ ⟨2⟩ = false ∧
    remisionArchivosRegistradoresEnPlazoDT3 ⟨89⟩ = true ∧
    remisionArchivosRegistradoresEnPlazoDT3 ⟨90⟩ = true ∧
    remisionArchivosRegistradoresEnPlazoDT3 ⟨91⟩ = false ∧
    acuerdoRestitucionEnPlazoDT5 ⟨89⟩ = true ∧
    acuerdoRestitucionEnPlazoDT5 ⟨90⟩ = true ∧
    acuerdoRestitucionEnPlazoDT5 ⟨91⟩ = false ∧
    proyectoLeyFomentoEnPlazoDT6 ⟨179⟩ = true ∧
    proyectoLeyFomentoEnPlazoDT6 ⟨180⟩ = true ∧
    proyectoLeyFomentoEnPlazoDT6 ⟨181⟩ = false ∧
    reglamentosZonasRiesgoEnPlazoDT7 ⟨179⟩ = true ∧
    reglamentosZonasRiesgoEnPlazoDT7 ⟨180⟩ = true ∧
    reglamentosZonasRiesgoEnPlazoDT7 ⟨181⟩ = false ∧
    catalogoAmbientalActualizadoEnPlazoDT8 ⟨2⟩ = true ∧
    catalogoAmbientalActualizadoEnPlazoDT8 ⟨3⟩ = true ∧
    catalogoAmbientalActualizadoEnPlazoDT8 ⟨4⟩ = false ∧
    elegibleRegularizacionCensoDT8_2 ⟨179⟩ ⟨2⟩ = true ∧
    elegibleRegularizacionCensoDT8_2 ⟨180⟩ ⟨2⟩ = true ∧
    elegibleRegularizacionCensoDT8_2 ⟨181⟩ ⟨2⟩ = false ∧
    elegibleRegularizacionCensoDT8_2 ⟨180⟩ ⟨1⟩ = false ∧
    elegibleRegularizacionCensoDT8_2 ⟨180⟩ ⟨3⟩ = true ∧
    plantaPreexistentePuedeContinuarDT9 true true = true ∧
    verificacionInversionSubastaEnPlazoDT10 ⟨89⟩ true = true ∧
    verificacionInversionSubastaEnPlazoDT10 ⟨90⟩ true = true ∧
    verificacionInversionSubastaEnPlazoDT10 ⟨91⟩ true = false := by
  decide

end LeyesEc.Fase7D.NivelA.LeyMineria.Bloque02
