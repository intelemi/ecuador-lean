import LeyesEc.Fase7B.Comun
import LeyesEc.Fase7D.NivelA.LeyMineria.Bloque01
import LeyesEc.Fase7D.NivelA.LeyMineria.Bloque02

/-!
# LeyesEc.Fase7D.NivelA.LeyMineria

Formalización artesanal profunda del núcleo de la Ley de Minería: prohibición extractiva en áreas protegidas salvo Art. 407 CRE (Art. 25), concesión minera y duración máxima de 25 años con resolución de renovación en 90 días (Arts. 30 y 36), regalías mineras del 3 % al 8 % sobre ventas y distribución 60 % inversión social GAD (45 % provincial, 35 % cantonal, 20 % parroquial) (Art. 93), y clasificación de regímenes artesanales y pequeña minería (Arts. 134 y 138).

- Norma: **Ley de Minería** (`ley-de-mineria`, `197/197` unidades)
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `artesanal-neon` (núcleo estructural artesanal profundo en Lean 4.36.0 puro,
  0 pruebas pendientes, 0 postulados externos, 0 evaluación nativa, 0 constantes muertas, fronteras `x-1/x/x+1`).
-/

set_option maxRecDepth 200000
set_option maxHeartbeats 400000

namespace LeyesEc.Fase7D.NivelA.LeyMineria

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-de-mineria"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .artesanalNeon

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 197
  , fechaVigenciaDesde := 20090129
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-57-innum-1", "art-58", "art-59", "art-60", "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-66-1", "art-66-2", "art-66-3", "art-67", "art-68", "art-69", "art-70", "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80", "art-81", "art-82", "art-83", "art-84", "art-85", "art-86", "art-86-innum-1", "art-87", "art-88", "art-89", "art-90", "art-91", "art-92", "art-93", "art-94", "art-95", "art-96", "art-97", "art-98", "art-99", "art-100", "art-101", "art-102", "art-103", "art-104", "art-105", "art-106", "art-107", "art-108", "art-109", "art-110", "art-111", "art-112", "art-113", "art-114", "art-115", "art-116", "art-117", "art-117-innum-1", "art-118", "art-119", "art-120", "art-121", "art-122", "art-123", "art-124", "art-125", "art-126", "art-127", "art-127-innum-1", "art-128", "art-129", "art-130", "art-130-innum-1", "art-130-innum-2", "art-131", "art-132", "art-133", "art-133-innum-1", "art-133-innum-2", "art-133-innum-3", "art-133-innum-4", "art-134", "art-134-innum-1", "art-134-innum-2", "art-135", "art-136", "art-137", "art-138", "art-138-innum-1", "art-138-innum-2", "art-139", "art-140", "art-141", "art-142", "art-143", "art-144", "art-145", "art-146", "art-147", "art-148", "art-149", "art-150", "art-151", "art-152", "art-153", "art-154", "art-155", "art-156", "art-157", "art-158", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-octava-2", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-final-primera", "disposicion-final-segunda" ]

/-- Art. 25 Ley de Minería + Art. 407 CRE: prohibición extractiva en áreas protegidas salvo petición presidencial y declaratoria legislativa. -/
def actividadExtractivaAreaProtegidaPermitidaArt25 (esAreaProtegida peticionPresidencial declaratoriaInteresNacionalAN : Bool) : Bool :=
  if !esAreaProtegida then true
  else peticionPresidencial && declaratoriaInteresNacionalAN

/-- Art. 30 y 36: concesión minera hasta 25 años, transferencia con calificación ministerial y resolución de renovación en 90 días. -/
def plazoMaximoConcesionAniosArt36 : Nat := 25
def plazoResolucionRenovacionDiasArt36 : Nat := 90

def concesionMineraPlazoValidoArt36 (plazoAnios : Anios) : Bool :=
  plazoAnios.valor > 0 && decide (plazoAnios.valor ≤ plazoMaximoConcesionAniosArt36)

def renovacionResueltaEnPlazoArt36 (diasResolucion : Dias) : Bool :=
  decide (diasResolucion.valor ≤ plazoResolucionRenovacionDiasArt36)

/-- Art. 93 Ley de Minería: regalía entre 3 % (300 bps) y 8 % (800 bps) sobre ventas;
    60 % a inversión social distribuido en 45 % GAD provincial, 35 % cantonal y 20 % parroquial. -/
def regaliaMineraMinBpsArt93 : Nat := 300
def regaliaMineraMaxBpsArt93 : Nat := 800
def porcentajeInversionSocialBpsArt93 : Nat := 6000
def cuotaGADProvincialBpsArt93 : Nat := 4500
def cuotaGADCantonalBpsArt93 : Nat := 3500
def cuotaGADParroquialBpsArt93 : Nat := 2000

def tasaRegaliaMineraValidaArt93 (tasaBps : PuntosBase) : Bool :=
  decide (tasaBps.valor ≥ regaliaMineraMinBpsArt93 && tasaBps.valor ≤ regaliaMineraMaxBpsArt93)

def calcularRegaliaMineraCentavosArt93 (ventasCentavos : CentavosUSD) (tasaBps : PuntosBase) : CentavosUSD :=
  if tasaRegaliaMineraValidaArt93 tasaBps then
    ⟨aplicarPuntosBase ventasCentavos.valor tasaBps⟩
  else ⟨0⟩

def cuotaInversionSocialGADArt93 (regaliaCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase regaliaCentavos.valor ⟨porcentajeInversionSocialBpsArt93⟩⟩

def repartoGADRegaliaArt93 (regaliaSocialCentavos : CentavosUSD) :
    CentavosUSD × CentavosUSD × CentavosUSD :=
  ( ⟨aplicarPuntosBase regaliaSocialCentavos.valor ⟨cuotaGADProvincialBpsArt93⟩⟩
  , ⟨aplicarPuntosBase regaliaSocialCentavos.valor ⟨cuotaGADCantonalBpsArt93⟩⟩
  , ⟨aplicarPuntosBase regaliaSocialCentavos.valor ⟨cuotaGADParroquialBpsArt93⟩⟩
  )

/-- Arts. 134 y 138: tipología de regímenes mineros. -/
inductive RegimenMineroArt134 where
  | artesanalYSustento
  | pequenaMineria
  | medianaMineria
  | granMineria
  deriving DecidableEq, Repr, BEq

def clasificacion : List EntradaClasificacion :=
  [
  { unidadId := "art-1", categoria := .no_operativa, resumen := "Objeto general de soberanía estatal sobre el sector estratégico minero.", funcionesAsociadas := [] },
  { unidadId := "art-2", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Objeto general de la Ley de Minería sobre delegación y relaciones jurídicas mineras.", funcionesAsociadas := [] },
  { unidadId := "art-3", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Cláusula de supletoriedad normativa del ordenamiento jurídico ecuatoriano.", funcionesAsociadas := [] },
  { unidadId := "art-4", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Atribución presidencial de política minera y ejecución a cargo del Ministerio Sectorial.", funcionesAsociadas := ["Bloque01.politicaMineraEjecutivaValidaArt4"] },
  { unidadId := "art-5", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Estructura orgánica del sector minero (Ministerio, ARCOM, INIGEMM, ENAMI, municipalidades).", funcionesAsociadas := ["Bloque01.OrganoSectorMineroArt5", "Bloque01.esOrganoEstructuraMineraArt5"] },
  { unidadId := "art-6", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Rectoría, planificación territorial y fomento a la minería artesanal y pequeña minería.", funcionesAsociadas := ["Bloque01.rectoriaYPlanificacionMineraArt6"] },
  { unidadId := "art-7", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Enumeración taxativa de atribuciones del Ministerio Sectorial.", funcionesAsociadas := ["Bloque01.AtribucionMinisterioSectorialArt7", "Bloque01.atribucionMinisterioSectorialValidaArt7"] },
  { unidadId := "art-8", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Naturaleza y potestad de vigilancia, auditoría, intervención y control de la ARCOM.", funcionesAsociadas := ["Bloque01.controlARCOMCompetenteArt8"] },
  { unidadId := "art-9", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Atribuciones de ARCOM condicionadas a delegación expresa y vigente del Ministerio Sectorial.", funcionesAsociadas := ["Bloque01.ejercicioAtribucionControlValidoArt9"] },
  { unidadId := "art-10", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Creación y competencias de investigación geológico-minero-metalúrgica del INIGEMM.", funcionesAsociadas := ["Bloque01.CompetenciaINIGEMMArt10", "Bloque01.competenciaINIGEMMAplicaArt10"] },
  { unidadId := "art-11", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Integración del Directorio de la ARCOM por 3 miembros sin relación de dependencia.", funcionesAsociadas := ["Bloque01.miembrosDirectorioARCOMArt11", "Bloque01.directorioARCOMValidoArt11"] },
  { unidadId := "art-12", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Naturaleza pública y capacidad asociativa de la Empresa Nacional Minera bajo LOEP.", funcionesAsociadas := ["Bloque01.asociacionENAMIValidaArt12"] },
  { unidadId := "art-13", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Sujeción de servidores al régimen general de servicio público salvo ENAMI.", funcionesAsociadas := ["Bloque01.sujetoARegimenServicioPublicoGeneralArt13"] },
  { unidadId := "art-14", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Sometimiento a leyes y tribunales nacionales y al Art. 422 CRE para extranjeros.", funcionesAsociadas := ["Bloque01.sometimientoJurisdiccionNacionalArt14"] },
  { unidadId := "art-15", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Declaratoria de utilidad pública minera y servidumbres sujetas al Art. 407 CRE.", funcionesAsociadas := ["Bloque01.servidumbreUtilidadPublicaProcedeArt15"] },
  { unidadId := "art-16", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Dominio estatal inalienable del subsuelo e independencia de la propiedad superficial.", funcionesAsociadas := ["Bloque01.dominioEstatalSubsueloIndependienteArt16"] },
  { unidadId := "art-17", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Definición de derechos mineros emanados de títulos, contratos, licencias y autorizaciones.", funcionesAsociadas := ["Bloque01.TipoDerechoMineroArt17", "Bloque01.esDerechoMineroReconocidoArt17"] },
  { unidadId := "art-18", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Capacidad y requisitos legales de los sujetos de derecho minero.", funcionesAsociadas := ["Bloque01.sujetoDerechoMineroHabilitadoArt18"] },
  { unidadId := "art-19", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Exigencia de domicilio legal en Ecuador e igualdad de trato para titulares extranjeros.", funcionesAsociadas := ["Bloque01.titularExtranjeroDomiciliadoArt19"] },
  { unidadId := "art-20", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Prohibiciones de otorgamiento por conflicto de interés y parentesco hasta 4to/2do grado.", funcionesAsociadas := ["Bloque01.maxGradoConsanguinidadInhabilArt20", "Bloque01.maxGradoAfinidadInhabilArt20", "Bloque01.incurreEnInhabilidadConcesionArt20"] },
  { unidadId := "art-21", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Clasificación de actores de la actividad minera nacional con igualdad de garantías.", funcionesAsociadas := ["Bloque01.ActorActividadMineraArt21", "Bloque01.gozaGarantiasYProteccionEstatalArt21"] },
  { unidadId := "art-22", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Régimen jurídico de derechos mineros de ENAMI (Art. 316 CRE) y privados asociados.", funcionesAsociadas := ["Bloque01.regimenENAMIYMixtasValidoArt22"] },
  { unidadId := "art-23", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Designación de interventor por ARCOM y rechazo sancionado de denuncias infundadas.", funcionesAsociadas := ["Bloque01.procedeIntervencionARCOMArt23"] },
  { unidadId := "art-24", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Áreas Mineras Especiales por máximo 4 años y preferencia de 4 años para ENAMI.", funcionesAsociadas := ["Bloque01.plazoMaxAreaMineraEspecialAniosArt24", "Bloque01.plazoPreferenciaENAMIAniosArt24", "Bloque01.vigenciaAreaEspecialValidaArt24", "Bloque01.preferenciaENAMIActivaArt24"] },
  { unidadId := "art-25", categoria := .regla_derrotable, resumen := "Prohibición extractiva en áreas protegidas salvo excepción Art. 407 CRE.", funcionesAsociadas := ["actividadExtractivaAreaProtegidaPermitidaArt25"] },
  { unidadId := "art-26", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Actos previos obligatorios (ambiente, agua, declaración) y silencio favorable en 30 días.", funcionesAsociadas := ["Bloque01.terminoPronunciamientoBienesPublicosDiasArt26", "Bloque01.actosPreviosEjecucionMineraCumplidosArt26", "Bloque01.silencioFavorableBienesPublicosArt26"] },
  { unidadId := "art-27", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Fases de la actividad minera y obligación transversal de reparación ambiental.", funcionesAsociadas := ["Bloque01.FaseActividadMineraArt27", "Bloque01.faseRequiereReparacionAmbientalArt27"] },
  { unidadId := "art-28", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Libre prospección minera salvo zonas excluidas y cumplimiento del Art. 26.", funcionesAsociadas := ["Bloque01.prospeccionLibrePermitidaArt28"] },
  { unidadId := "art-29", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Subasta y remate público metálico, exclusividad de pequeña minería y prohibición extranjera en artesanal.", funcionesAsociadas := ["Bloque01.participacionOtorgamientoMetalicoValidaArt29"] },
  { unidadId := "art-30", categoria := .no_operativa, resumen := "Naturaleza administrativa de la concesión minera y calificación de cesionarios.", funcionesAsociadas := [] },
  { unidadId := "art-31", categoria := .regla_mixta, resumen := "[autoformalizado-hydrogen-auditado] Contenido exclusivo del título minero sujeto al Art. 26 y exclusión de subasta en no metálicos.", funcionesAsociadas := ["Bloque01.ejercicioTituloMineroValidoArt31", "Bloque01.requiereSubastaORemateArt31"] },
  { unidadId := "art-32", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Hectárea minera (100 m por lado) y límites entre 1 y 5.000 hectáreas por concesión.", funcionesAsociadas := ["Bloque01.ladoHectareaMineraMetrosArt32", "Bloque01.minHectareasConcesionArt32", "Bloque01.maxHectareasConcesionArt32", "Bloque01.extensionConcesionValidaArt32"] },
  { unidadId := "art-33", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Derecho no reembolsable de 5 RBU y comprobante obligatorio por solicitud de concesión.", funcionesAsociadas := ["Bloque01.derechoTramiteSolicitudSBUArt33", "Bloque01.solicitudConcesionAdmisibleArt33"] },
  { unidadId := "art-34", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Patente anual de conservación (2,5 % / 5 % / 10 % / 2 % RBU/ha) hasta marzo; primer pago en 30 días.", funcionesAsociadas := ["Bloque01.mesLimitePatenteAnualArt34", "Bloque01.terminoPrimerPagoPatenteDiasArt34", "Bloque01.anioCortePatenteExploracionArt34", "Bloque01.patenteExploracionInicialBpsArt34", "Bloque01.patenteExploracionAvanzadaBpsArt34", "Bloque01.patenteExplotacionBpsArt34", "Bloque01.patentePequenaMineriaBpsArt34", "Bloque01.calcularPatenteAnualCentavosArt34", "Bloque01.pagoPatenteEnTiempoArt34"] },
  { unidadId := "art-35", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Límite de 5.000 ha contiguas por concesión y calificación de demasías menores a 1 ha.", funcionesAsociadas := ["Bloque01.maxHectareasContiguasArt35", "Bloque01.concesionContiguaEnLimiteArt35", "Bloque01.calificaComoDemasiaArt35"] },
  { unidadId := "art-36", categoria := .regla_determinista, resumen := "Duración máxima de 25 años de concesión minera y plazo de 90 días para resolver renovación.", funcionesAsociadas := ["plazoMaximoConcesionAniosArt36", "plazoResolucionRenovacionDiasArt36", "concesionMineraPlazoValidoArt36", "renovacionResueltaEnPlazoArt36"] },
  { unidadId := "art-37", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo de exploración hasta 15 años (4 años inicial y 11 años avanzada/evaluación).", funcionesAsociadas := ["Bloque01.maxExploracionTotalAniosArt37", "Bloque01.maxExploracionInicialAniosArt37", "Bloque01.maxExploracionAvanzadaAniosArt37", "Bloque01.exploracionTotalEnPlazoArt37", "Bloque01.plazosExploracionValidosArt37"] },
  { unidadId := "art-38", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Informe anual hasta marzo y compensación para evitar caducidad desde 80 % de inversión mínima.", funcionesAsociadas := ["Bloque01.mesLimiteInformeExploracionArt38", "Bloque01.inversionMinimaEvitaCaducidadBpsArt38", "Bloque01.evitaCaducidadExploracionArt38"] },
  { unidadId := "art-39", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Paso a explotación (5.000 ha, silencio positivo 60/30 días) y suspensión 2 años con 1 RBU/ha.", funcionesAsociadas := ["Bloque01.maxHectareasExplotacionConjuntasArt39", "Bloque01.plazoAmpliacionExplotacionDiasArt39", "Bloque01.plazoSilencioSolicitudExplotacionDiasArt39", "Bloque01.plazoMaxSuspensionExplotacionAniosArt39", "Bloque01.compensacionSuspensionSBUHaAnualArt39", "Bloque01.pasoAExplotacionValidoArt39", "Bloque01.suspensionInicioExplotacionValidaArt39"] },
  { unidadId := "art-40", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Contrato de prestación de servicios y transferencia del 3 % de ventas a GADs (45/35/20).", funcionesAsociadas := ["Bloque01.transferenciaVentasServiciosBpsArt40", "Bloque01.cuotaGADProvincialServiciosBpsArt40", "Bloque01.cuotaGADMunicipalServiciosBpsArt40", "Bloque01.cuotaGADParroquialServiciosBpsArt40", "Bloque01.repartoTransferenciaServiciosGADArt40"] },
  { unidadId := "art-41", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Contrato de explotación minera en 6 meses, Licencia Ambiental previa y fuero judicial/latinoamericano.", funcionesAsociadas := ["Bloque01.plazoSuscripcionContratoExplotacionMesesArt41", "Bloque01.contratoExplotacionValidoArt41"] },
  { unidadId := "art-42", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Informes semestrales auditados de producción antes del 15 de enero y 15 de julio.", funcionesAsociadas := ["Bloque01.diaCorteInformeSemestralArt42", "Bloque01.mesCorteSemestre1Art42", "Bloque01.mesCorteSemestre2Art42", "Bloque01.informeSemestralProduccionEnPlazoArt42"] },
  { unidadId := "art-43", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Definición de residuos minero-metalúrgicos accesorios de libre aprovechamiento por el titular.", funcionesAsociadas := ["Bloque01.ResiduoMineroMetalurgicoArt43", "Bloque01.titularPuedeAprovecharResiduoArt43"] },
  { unidadId := "art-44", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Residuos abandonados tras 2 años de inactividad de planta salvo fuerza mayor previa.", funcionesAsociadas := ["Bloque01.plazoInactividadAbandonoAniosArt44", "Bloque01.residuosConsideradosAbandonadosArt44"] },
  { unidadId := "art-45", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Autorización de plantas (10 t/día o 50 t/día en pequeña minería), Licencia Ambiental y regalía 3 % de relaves.", funcionesAsociadas := ["Bloque01.capacidadTrituracionPequenaMineriaTonArt45", "Bloque01.capacidadMinFlotacionPequenaMineriaTonArt45", "Bloque01.regaliaRelavesAjenosBpsArt45", "Bloque01.plantaBeneficioPequenaMineriaValidaArt45", "Bloque01.calcularRegaliaRelavesAjenosCentavosArt45"] },
  { unidadId := "art-46", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Exención de autorización del Art. 45 cuando la planta procesa solo minerales de la propia concesión.", funcionesAsociadas := ["Bloque01.plantaConcesionarioExentaAutorizacionArt46"] },
  { unidadId := "art-47", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Obligación de presentar informes semestrales de actividades de plantas de beneficio, fundición y refinación.", funcionesAsociadas := ["Bloque01.informeSemestralPlantaCumplidoArt47"] },
  { unidadId := "art-48", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Remisión normativa pura a los Títulos III y IV respecto de titulares de plantas.", funcionesAsociadas := [] },
  { unidadId := "art-49", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Libre comercialización minera salvo oro de pequeña minería y artesanal reservado al BCE.", funcionesAsociadas := ["Bloque01.comercializacionOroPermitidaArt49"] },
  { unidadId := "art-50", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Licencia de comercialización/exportación y excepciones para venta interna no metálica y joyería artesanal.", funcionesAsociadas := ["Bloque01.requiereLicenciaComercializacionArt50"] },
  { unidadId := "art-51", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Vigencia de licencias de comercialización por 3 años, intransferibles y renovables.", funcionesAsociadas := ["Bloque01.vigenciaLicenciaComercializacionAniosArt51", "Bloque01.licenciaComercializacionVigenteArt51"] },
  { unidadId := "art-52", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Registro de Comercializadores y Exportadores a cargo de la ARCOM.", funcionesAsociadas := ["Bloque01.registroComercializadorARCOMValidoArt52"] },
  { unidadId := "art-53", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Deberes de comercializadores autorizados: retención, declaraciones e informe semestral.", funcionesAsociadas := ["Bloque01.obligacionesComercializadorCumplidasArt53"] },
  { unidadId := "art-54", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Cancelación de licencia de comercialización por incumplimiento del Art. 53.", funcionesAsociadas := ["Bloque01.procedeCancelacionLicenciaArt54"] },
  { unidadId := "art-55", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Tipificación administrativa del comercio clandestino de sustancias minerales.", funcionesAsociadas := ["Bloque01.incurreEnComercioClandestinoArt55"] },
  { unidadId := "art-56", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Tipificación de explotación ilegal de sustancias minerales sin título o permiso.", funcionesAsociadas := ["Bloque01.incurreEnExplotacionIlegalArt56"] },
  { unidadId := "art-57", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Multa de 200 a 500 RBU en término de 5 días, decomiso y restauración por minería ilegal.", funcionesAsociadas := ["Bloque01.multaMinMineriaIlegalSBUArt57", "Bloque01.multaMaxMineriaIlegalSBUArt57", "Bloque01.terminoPagoMultaMineraDiasArt57", "Bloque01.multaMineriaIlegalValidaArt57"] },
  { unidadId := "art-57-innum-1", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Sanciones y caducidad al titular que permita minería ilegal de terceros o sin licencia ambiental.", funcionesAsociadas := ["Bloque01.sancionTitularPermiteIlegalArt57Innum1"] },
  { unidadId := "art-58", categoria := .regla_mixta, resumen := "[autoformalizado-hydrogen-auditado] Suspensión de actividades mineras ordenada exclusivamente por el Ministro Sectorial mediante resolución motivada.", funcionesAsociadas := ["Bloque01.suspensionActividadesMinerasValidaArt58"] },
  { unidadId := "art-59", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Instalación de infraestructura dentro de la concesión sujeta a normativa ambiental y acuerdo superficial.", funcionesAsociadas := ["Bloque01.instalacionEnConcesionPermitidaArt59"] },
  { unidadId := "art-60", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Permiso previo obligatorio de la Autoridad Única del Agua para aprovechamiento hídrico minero.", funcionesAsociadas := ["Bloque01.aprovechamientoAguaMineraValidoArt60"] },
  { unidadId := "art-61", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Estudio técnico hídrico aprobado y descarga ambientalmente conforme de aguas alumbradas.", funcionesAsociadas := ["Bloque01.usoYDescargaAguasAlumbradasValidoArt61"] },
  { unidadId := "art-62", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Prohibición de internación y requisitos de admisibilidad de denuncia ante ARCOM.", funcionesAsociadas := ["Bloque01.denunciaInternacionAdmisibleArt62"] },
  { unidadId := "art-63", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Amparo administrativo otorgado por ARCOM ante internación, despojo o invasión.", funcionesAsociadas := ["Bloque01.procedeAmparoAdministrativoArt63"] },
  { unidadId := "art-64", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo máximo de 3 días para abandono de área en amparo y orden policial de desalojo.", funcionesAsociadas := ["Bloque01.plazoAbandonoAmparoDiasArt64", "Bloque01.ordenDesalojoAmparoProcedeArt64"] },
  { unidadId := "art-65", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Sanción de 200 SBU y decomiso por invasión de áreas mineras especiales, concesionadas o artesanales.", funcionesAsociadas := ["Bloque01.multaInvasionMineraSBUArt65", "Bloque01.sancionInvasorMineroValidaArt65"] },
  { unidadId := "art-66", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Oposición de titulares concesionarios por superposición frente a nuevas solicitudes.", funcionesAsociadas := ["Bloque01.procedeOposicionSuperposicionArt66"] },
  { unidadId := "art-66-1", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Clústeres Mineros Integrales bajo rectoría ministerial, sin subsidio de combustibles y control de explosivos.", funcionesAsociadas := ["Bloque01.clusterMineroYHabilitantesValidosArt66_1"] },
  { unidadId := "art-66-2", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Facilitación administrativa de inversiones mineras sin derechos adquiridos ni exoneraciones automáticas.", funcionesAsociadas := ["Bloque01.facilitacionInversionValidaArt66_2"] },
  { unidadId := "art-66-3", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Áreas Mineras con Protección de Seguridad Estratégica y responsabilidad mantenida del titular.", funcionesAsociadas := ["Bloque01.proteccionSeguridadEstrategicaValidaArt66_3"] },
  { unidadId := "art-67", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Distribución de utilidades mineras: 3 %/12 % general y 10 %/5 % en pequeña minería.", funcionesAsociadas := ["Bloque01.utilidadesTrabajadoresGeneralBpsArt67", "Bloque01.utilidadesEstadoGeneralBpsArt67", "Bloque01.utilidadesTrabajadoresPequenaBpsArt67", "Bloque01.utilidadesEstadoPequenaBpsArt67", "Bloque01.repartoUtilidadesMinerasCentavosArt67"] },
  { unidadId := "art-68", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Seguridad ocupacional, higiene industrial, campamentos aprobados y reglamento interno vigente.", funcionesAsociadas := ["Bloque01.seguridadOcupacionalMineraCumplidaArt68"] },
  { unidadId := "art-69", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Prohibición de trabajo infantil en minería con multa única inicial y caducidad en reincidencia.", funcionesAsociadas := ["Bloque01.caducidadPorTrabajoInfantilArt69"] },
  { unidadId := "art-70", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Métodos de minimización de daños ambientales y a terceros y deber de resarcimiento.", funcionesAsociadas := ["Bloque01.cumplimientoTecnicoAmbientalArt70"] },
  { unidadId := "art-71", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Obligación de conservación de hitos demarcatorios bajo sanción administrativa ARCOM.", funcionesAsociadas := ["Bloque01.conservacionHitosCumplidaArt71"] },
  { unidadId := "art-72", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Multa de 100 RBU por alterar, trasladar o derribar hitos demarcatorios de concesiones.", funcionesAsociadas := ["Bloque01.multaAlteracionHitosSBUArt72", "Bloque01.sancionAlteracionHitosValidaArt72"] },
  { unidadId := "art-73", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Mantenimiento de registros contables/técnicos y acceso público tras entrega al Ministerio.", funcionesAsociadas := ["Bloque01.registrosYAccesoMineroCumplidosArt73"] },
  { unidadId := "art-74", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Obligación de permitir inspecciones de autoridades sectoriales y ambientales.", funcionesAsociadas := ["Bloque01.inspeccionMineraPermitidaArt74"] },
  { unidadId := "art-75", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Cuota mínima del 80 % de personal ecuatoriano en operaciones mineras.", funcionesAsociadas := ["Bloque01.cuotaMinimaPersonalNacionalBpsArt75", "Bloque01.cumpleCuotaPersonalEcuatorianoArt75"] },
  { unidadId := "art-76", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Programas permanentes de entrenamiento y capacitación comunicados al Ministerio Sectorial.", funcionesAsociadas := ["Bloque01.capacitacionPermanenteCumplidaArt76"] },
  { unidadId := "art-77", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Contratación local preferente y acogida a prácticas y pasantías estudiantiles.", funcionesAsociadas := ["Bloque01.vinculacionLocalYPasantiasCumplidaArt77"] },
  { unidadId := "art-78", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Autorizaciones ambientales por fase, garantías y primera auditoría al 1 año.", funcionesAsociadas := ["Bloque01.plazoPrimeraAuditoriaAmbientalAniosArt78", "Bloque01.cumplimientoAmbientalPorFaseArt78"] },
  { unidadId := "art-79", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Devolución de aguas dentro de límites permisibles y obligación permanente de recirculación.", funcionesAsociadas := ["Bloque01.manejoYRecirculacionAguaValidoArt79"] },
  { unidadId := "art-80", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Revegetación y reforestación obligatoria con especies nativas tras retiro vegetal.", funcionesAsociadas := ["Bloque01.reforestacionObligatoriaCumplidaArt80"] },
  { unidadId := "art-81", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Manejo técnico de residuos mineros y prohibición de descarga no tratada a cauces hídricos.", funcionesAsociadas := ["Bloque01.depositoResiduosSeguroArt81"] },
  { unidadId := "art-82", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Inventario, monitoreo y mitigación sobre flora y fauna en estudios y planes ambientales.", funcionesAsociadas := ["Bloque01.estudioFloraFaunaIncluidoArt82"] },
  { unidadId := "art-83", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Manejo de desechos sólidos, líquidos y emisiones gaseosas conforme normativa ambiental.", funcionesAsociadas := ["Bloque01.manejoDesechosYEmisionesValidoArt83"] },
  { unidadId := "art-84", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Medidas de protección del ecosistema en todas las fases de la actividad minera.", funcionesAsociadas := ["Bloque01.proteccionEcosistemaTodasFasesArt84"] },
  { unidadId := "art-85", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plan de cierre desde prefactibilidad y presentación del plan definitivo 2 años antes del fin.", funcionesAsociadas := ["Bloque01.plazoPrevioPlanCierreDefinitivoAniosArt85", "Bloque01.planCierreDefinitivoEnPlazoArt85"] },
  { unidadId := "art-86", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Competencia ambiental del Ministerio del Ambiente y potestad sancionadora sectorial.", funcionesAsociadas := ["Bloque01.sancionAmbientalMineraCompetenteArt86"] },
  { unidadId := "art-86-innum-1", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Prohibición total del uso de mercurio en actividades mineras bajo revocatoria del derecho.", funcionesAsociadas := ["Bloque01.actividadMineraLibreDeMercurioArt86Innum1"] },
  { unidadId := "art-87", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Consulta social indelegable del Estado y resolución motivada ministerial ante oposición.", funcionesAsociadas := ["Bloque01.consultaSocialMineraValidaArt87"] },
  { unidadId := "art-88", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Información permanente sobre impactos y libre acceso a estudios ambientales y sociales.", funcionesAsociadas := ["Bloque01.transparenciaImpactosMinerosCumplidaArt88"] },
  { unidadId := "art-89", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Participación ciudadana en todas las fases de la actividad minera.", funcionesAsociadas := ["Bloque01.participacionCiudadanaTodasFasesArt89"] },
  { unidadId := "art-90", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Consulta previa especial obligatoria a comunas, pueblos y nacionalidades en territorios ancestrales.", funcionesAsociadas := ["Bloque01.consultaTerritoriosAncestralesCumplidaArt90"] },
  { unidadId := "art-91", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Acción popular ambiental y medidas protectoras precautorias ante duda científica.", funcionesAsociadas := ["Bloque01.medidasPrecautoriasAmbientalesArt91"] },
  { unidadId := "art-92", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Pago semestral de regalías (marzo/septiembre) y abono del 2 % salvo regalía anticipada.", funcionesAsociadas := ["Bloque01.mesPagoRegaliaSemestre1Art92", "Bloque01.mesPagoRegaliaSemestre2Art92", "Bloque01.abonoRegaliaComercializacionBpsArt92", "Bloque01.mesPagoRegaliaValidoArt92", "Bloque01.abonoRegaliaComercializacionCentavosArt92"] },
  { unidadId := "art-93", categoria := .regla_determinista, resumen := "Regalías mineras 3 %–8 % sobre ventas y distribución 60 % inversión social GAD (45/35/20 %).", funcionesAsociadas := ["regaliaMineraMinBpsArt93", "regaliaMineraMaxBpsArt93", "porcentajeInversionSocialBpsArt93", "cuotaGADProvincialBpsArt93", "cuotaGADCantonalBpsArt93", "cuotaGADParroquialBpsArt93", "tasaRegaliaMineraValidaArt93", "calcularRegaliaMineraCentavosArt93", "cuotaInversionSocialGADArt93", "repartoGADRegaliaArt93"] },
  { unidadId := "art-94", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Ingreso obligatorio de colindantes ante peligro de daño, derrumbe o sospecha de internación.", funcionesAsociadas := ["Bloque01.permisoIngresoColindanteObligatorioArt94"] },
  { unidadId := "art-95", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Desagüe total obligatorio en máximo 48 horas por acumulación de aguas que dañe a colindantes.", funcionesAsociadas := ["Bloque01.plazoDesagueColindanteHorasArt95", "Bloque01.desagueColindanteEnPlazoArt95"] },
  { unidadId := "art-96", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Aprovechamiento de aguas subterráneas alumbradas abandonadas conforme ley hídrica.", funcionesAsociadas := ["Bloque01.aprovechamientoAguasAlumbradasPermitidoArt96"] },
  { unidadId := "art-97", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Responsabilidad por internación no consentida en concesión ajena.", funcionesAsociadas := ["Bloque01.responsabilidadInternacionNoConsentidaArt97"] },
  { unidadId := "art-98", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Denuncia de internación ante ARCOM con suspensión cautelar de labores en zona de litigio.", funcionesAsociadas := ["Bloque01.procedimientoDenunciaInternacionValidoArt98"] },
  { unidadId := "art-99", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Presunción de internación dolosa sobre 20 metros o tras suspensión ARCOM sin deducción de costos.", funcionesAsociadas := ["Bloque01.distanciaInternacionDolosaMetrosArt99", "Bloque01.esInternacionDolosaArt99"] },
  { unidadId := "art-100", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Servidumbres legales sobre predios superficiales y pago obligatorio en ocupación.", funcionesAsociadas := ["Bloque01.TipoServidumbreMineraArt100", "Bloque01.servidumbreMineraValidaArt100"] },
  { unidadId := "art-101", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Servidumbres convenidas sobre predios superficiales y autorización INPC en patrimonio cultural.", funcionesAsociadas := ["Bloque02.servidumbreSueloValidaArt101"] },
  { unidadId := "art-102", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Servidumbres sobre concesiones colindantes o áreas libres para ventilación, desagüe o acceso.", funcionesAsociadas := ["Bloque02.servidumbreColindantePermitidaArt102"] },
  { unidadId := "art-103", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Carácter transitorio de servidumbres, solemnidad pública e inscripción en Registro Minero.", funcionesAsociadas := ["Bloque02.servidumbreInscritaYVigenteArt103"] },
  { unidadId := "art-104", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Determinación y consignación previa de indemnización antes de ejercer servidumbre.", funcionesAsociadas := ["Bloque02.ejercicioServidumbreHabilitadoArt104"] },
  { unidadId := "art-105", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Gastos de constitución de servidumbre a cargo exclusivo del concesionario beneficiado.", funcionesAsociadas := ["Bloque02.gastosServidumbreACargoBeneficiadoArt105"] },
  { unidadId := "art-106", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Extinción de concesión o permiso por expiración del plazo o falta de solicitud.", funcionesAsociadas := ["Bloque02.concesionExtinguidaPorPlazoArt106"] },
  { unidadId := "art-107", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Renuncia total o reducción de concesión sin afectar derechos de terceros.", funcionesAsociadas := ["Bloque02.renunciaOReduccionConcesionValidaArt107"] },
  { unidadId := "art-108", categoria := .regla_mixta, resumen := "[autoformalizado-hydrogen-auditado] Procedimiento administrativo de caducidad (15 días descargos, 15 días subsanación) e irreunciabilidad.", funcionesAsociadas := ["Bloque02.terminoDescargosCaducidadDiasArt108", "Bloque02.terminoSubsanacionCaducidadDiasArt108", "Bloque02.procedimientoCaducidadValidoArt108", "Bloque02.renunciaPermitidaEnCaducidadArt108"] },
  { unidadId := "art-109", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Efectos de caducidad en firme: revocatoria, restitución sin pago y responsabilidad ambiental.", funcionesAsociadas := ["Bloque02.efectosCaducidadEnFirmeArt109"] },
  { unidadId := "art-110", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Caducidad por impago de patentes, tasas, regalías y tributos.", funcionesAsociadas := ["Bloque02.caducaPorImpagoTributosArt110"] },
  { unidadId := "art-111", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Caducidad por falta de presentación del informe anual de exploración e inversiones.", funcionesAsociadas := ["Bloque02.caducaPorNoInformeExploracionArt111"] },
  { unidadId := "art-112", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Caducidad por omitir informes auditados de producción en el plazo del Art. 42.", funcionesAsociadas := ["Bloque02.caducaPorNoInformeProduccionArt112"] },
  { unidadId := "art-113", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Caducidad por explotación previa al contrato o falsedad maliciosa en informes.", funcionesAsociadas := ["Bloque02.caducaPorExplotacionAnticipadaOFalsedadArt113"] },
  { unidadId := "art-114", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Caducidad por alteración maliciosa comprobada de hitos demarcatorios.", funcionesAsociadas := ["Bloque02.caducaPorAlteracionHitosArt114"] },
  { unidadId := "art-115", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Caducidad por daño ambiental calificado y pronunciamiento hídrico si aplica.", funcionesAsociadas := ["Bloque02.caducaPorDanoAmbientalArt115"] },
  { unidadId := "art-116", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Caducidad previo informe INPC por daño grave, permanente o irreparable al patrimonio cultural.", funcionesAsociadas := ["Bloque02.caducaPorDanoPatrimonioCulturalArt116"] },
  { unidadId := "art-117", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Caducidad por violación de derechos humanos acreditada en sentencia ejecutoriada.", funcionesAsociadas := ["Bloque02.caducaPorViolacionDDHHArt117"] },
  { unidadId := "art-117-innum-1", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Caducidad de concesiones obtenidas por subasta y remate por incumplir inversión comprometida.", funcionesAsociadas := ["Bloque02.caducaPorIncumplimientoInversionSubastaArt117_1"] },
  { unidadId := "art-118", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Inhabilidad de 3 años tras caducidad por incumplimiento para obtener nueva concesión.", funcionesAsociadas := ["Bloque02.aniosInhabilidadPostCaducidadArt118", "Bloque02.inhabilitadoTrasCaducidadArt118"] },
  { unidadId := "art-119", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Responsabilidad administrativa, civil y penal de funcionarios y profesionales.", funcionesAsociadas := ["Bloque02.responsabilidadFuncionariosYProfesionalesArt119"] },
  { unidadId := "art-120", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Nulidad de títulos otorgados contra ley o superpuestos sobre concesión inscrita.", funcionesAsociadas := ["Bloque02.tituloMineroEsNuloArt120"] },
  { unidadId := "art-121", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Competencia ministerial para resolver nulidad y devolver el área minera.", funcionesAsociadas := ["Bloque02.resolucionNulidadConcesionArt121"] },
  { unidadId := "art-122", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Conservación de propiedad y retiro de bienes tras extinción salvo caducidad Art. 109.", funcionesAsociadas := ["Bloque02.puedeRetirarBienesTrasExtincionArt122"] },
  { unidadId := "art-123", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Sujeción de contratos mineros al Art. 125 y supletoriedad del derecho privado.", funcionesAsociadas := ["Bloque02.regimenContratoMineroArt123"] },
  { unidadId := "art-124", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Validez de contratos mineros por escritura pública, registro y publicación web.", funcionesAsociadas := ["Bloque02.contratoMineroValidoArt124"] },
  { unidadId := "art-125", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Cesión de derechos mineros previa autorización ARCOM e inscripción registral.", funcionesAsociadas := ["Bloque02.cesionDerechosMinerosValidaArt125"] },
  { unidadId := "art-126", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Promesa irrevocable de cesión o transferencia obligatoria para el oferente.", funcionesAsociadas := ["Bloque02.promesaCesionMineraValidaArt126"] },
  { unidadId := "art-127", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Improcedencia de rescisión por lesión enorme en cesiones y permutas mineras.", funcionesAsociadas := ["Bloque02.rescisionPorLesionEnormeProcedeArt127"] },
  { unidadId := "art-127-innum-1", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Registro y comunicación en 30 días de transferencias societarias > 10 %.", funcionesAsociadas := ["Bloque02.umbralTransferenciaAccionariaBpsArt127_1", "Bloque02.terminoComunicacionTransferenciaDiasArt127_1", "Bloque02.debeInscribirYComunicarTransferenciaArt127_1"] },
  { unidadId := "art-128", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Cesión en garantía mediante escritura pública e inscripción en Registro Minero.", funcionesAsociadas := ["Bloque02.cesionEnGarantiaValidaArt128"] },
  { unidadId := "art-129", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Prenda minera sobre bienes muebles y minerales extraídos con marginación registral.", funcionesAsociadas := ["Bloque02.prendaMineraValidaArt129"] },
  { unidadId := "art-130", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Ejecución judicial hasta remate sin interrupción de labores mineras.", funcionesAsociadas := ["Bloque02.ejecucionGarantiaRespetaLaboresArt130"] },
  { unidadId := "art-130-innum-1", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Exclusividad de la ENAMI para celebrar contratos de operación en pequeña minería.", funcionesAsociadas := ["Bloque02.contratoOperacionPequenaMineriaValidoArt130_1"] },
  { unidadId := "art-130-innum-2", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Autorización previa de la Autoridad Nacional Minera para contratos de operación ENAMI.", funcionesAsociadas := ["Bloque02.autorizacionContratoOperacionENAMIArt130_2"] },
  { unidadId := "art-131", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Constitución de condominio minero por solicitud conjunta de personas naturales.", funcionesAsociadas := ["Bloque02.condominioMineroConstituidoArt131"] },
  { unidadId := "art-132", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Responsabilidad solidaria de condóminos y régimen de procurador común.", funcionesAsociadas := ["Bloque02.notificacionCondominioSurtEfectoArt132"] },
  { unidadId := "art-133", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Equiparación de cooperativas, asociaciones, condominios y microempresas mineras.", funcionesAsociadas := ["Bloque02.sujetoAsociativoMineroHabilitadoArt133"] },
  { unidadId := "art-133-innum-1", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Régimen de mediana minería exento de contrato Art. 41 con manifiestos y patente.", funcionesAsociadas := ["Bloque02.regimenMedianaMineriaAplicaArt133_1"] },
  { unidadId := "art-133-innum-2", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Regalías en mediana minería y utilidades: 5 % trabajadores y 10 % Estado.", funcionesAsociadas := ["Bloque02.cuotaUtilidadesTrabajadoresMedianaBpsArt133_2", "Bloque02.cuotaUtilidadesEstadoMedianaBpsArt133_2", "Bloque02.repartoUtilidadesMedianaMineriaArt133_2"] },
  { unidadId := "art-133-innum-3", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Rangos de producción diaria en mediana minería (301–3000 t o m3/día).", funcionesAsociadas := ["Bloque02.CategoriaProduccionMinera", "Bloque02.rangoMedianaMineriaArt133_3", "Bloque02.enRangoMedianaMineriaArt133_3"] },
  { unidadId := "art-133-innum-4", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Definición de minería a gran escala por superación de máximos de mediana minería.", funcionesAsociadas := ["Bloque02.esGranEscalaArt133_4"] },
  { unidadId := "art-134", categoria := .definicion, resumen := "Régimen especial de minería artesanal y de sustento.", funcionesAsociadas := ["RegimenMineroArt134"] },
  { unidadId := "art-134-innum-1", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Topes de producción diaria en minería artesanal (10, 50, 100, 120).", funcionesAsociadas := ["Bloque02.topeMineriaArtesanalArt134_1", "Bloque02.enRangoMineriaArtesanalArt134_1"] },
  { unidadId := "art-134-innum-2", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Conversión de permisos artesanales a pequeña minería y acumulación de áreas.", funcionesAsociadas := ["Bloque02.modificacionYAcumulacionAreasArt134_2"] },
  { unidadId := "art-135", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Extinción de permisos artesanales conforme al Título VI Capítulos I y III.", funcionesAsociadas := ["Bloque02.extincionPermisoArtesanalProcedeArt135"] },
  { unidadId := "art-136", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Mandato programático de asistencia técnica, ambiental y capacitación artesanal.", funcionesAsociadas := [] },
  { unidadId := "art-137", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Delegación del régimen especial de pequeña minería a iniciativa privada, cooperativas y EPS.", funcionesAsociadas := ["Bloque02.delegacionPequenaMineriaPermitidaArt137"] },
  { unidadId := "art-138", categoria := .definicion, resumen := "Régimen especial de pequeña minería.", funcionesAsociadas := ["RegimenMineroArt134"] },
  { unidadId := "art-138-innum-1", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Topes de producción diaria en pequeña minería (300, 500, 800, 1000, 1500).", funcionesAsociadas := ["Bloque02.topePequenaMineriaArt138_1", "Bloque02.enRangoPequenaMineriaArt138_1"] },
  { unidadId := "art-138-innum-2", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Informes anuales hasta 31 de marzo y suspensión definitiva tras demora > 90 días.", funcionesAsociadas := ["Bloque02.plazoMaxDemoraManifiestosDiasArt138_2", "Bloque02.fechaLimiteInformeAnualMesArt138_2", "Bloque02.fechaLimiteInformeAnualDiaArt138_2", "Bloque02.cumplimientoManifiestosPequenaMineriaArt138_2"] },
  { unidadId := "art-139", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Otorgamiento y alcance exclusivo de concesiones de pequeña minería.", funcionesAsociadas := ["Bloque02.concesionPequenaMineriaOtorgadaArt139"] },
  { unidadId := "art-140", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Registro obligatorio de la condición de pequeño minero ante el Ministerio.", funcionesAsociadas := ["Bloque02.habilitadoBeneficiosPequenoMineroArt140"] },
  { unidadId := "art-141", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Cumplimiento de Título IV, normativa ambiental y capacitación en pequeña minería.", funcionesAsociadas := ["Bloque02.cumpleObligacionesPequenaMineriaArt141"] },
  { unidadId := "art-142", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Competencia ministerial y municipal en materiales de construcción, áridos y pétreos.", funcionesAsociadas := ["Bloque02.AutoridadMaterialConstruccionArt142", "Bloque02.autoridadCompetenteMaterialConstruccionArt142"] },
  { unidadId := "art-143", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Régimen de materiales de construcción, preferencia del propietario del suelo y regalías.", funcionesAsociadas := ["Bloque02.regimenMaterialesConstruccionArt143"] },
  { unidadId := "art-144", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Libre aprovechamiento para obra pública y sanción de 200 RBU por desvío.", funcionesAsociadas := ["Bloque02.multaDesvioLibreAprovechamientoRBUArt144", "Bloque02.libreAprovechamientoYSancionArt144"] },
  { unidadId := "art-145", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Sujeción de minería no metálica a normas generales de concesiones y regalías.", funcionesAsociadas := ["Bloque02.regimenMineriaNoMetalicaValidoArt145"] },
  { unidadId := "art-146", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Aprovechamiento de sustancias minerales en fondo marino por INIGEMM y ENAMI.", funcionesAsociadas := ["Bloque02.aprovechamientoFondoMarinoValidoArt146"] },
  { unidadId := "art-147", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Depreciación acelerada ante el SRI previo informe de ARCOM.", funcionesAsociadas := ["Bloque02.procedeDepreciacionAceleradaArt147"] },
  { unidadId := "art-148", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Acogimiento de mineros artesanales al Régimen Impositivo Simplificado (RISE).", funcionesAsociadas := ["Bloque02.artesanalElegibleRISEArt148"] },
  { unidadId := "art-149", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Tarifa 0 % de IVA en compras de oro efectuadas por el BCE o agentes autorizados.", funcionesAsociadas := ["Bloque02.ivaTarifaCeroOroBCEArt149"] },
  { unidadId := "art-150", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Competencia ARCOM, jurisdicción contenciosa e informe técnico previo en 30 días.", funcionesAsociadas := ["Bloque02.terminoInformeTecnicoARCOMDiasArt150", "Bloque02.informeARCOMEnTerminoOResolucionDirectaArt150"] },
  { unidadId := "art-151", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Jurisdicción coactiva del SRI para cobro de regalías, patentes, tributos y multas.", funcionesAsociadas := ["Bloque02.procedeCoactivaSRIArt151"] },
  { unidadId := "art-152", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Renuncia total o parcial a hectáreas mineras sin perjuicio de terceros.", funcionesAsociadas := ["Bloque02.renunciaHectareasPermitidaArt152"] },
  { unidadId := "art-153", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Conversión de renuncia voluntaria en contenciosa por oposición de terceros.", funcionesAsociadas := ["Bloque02.renunciaEsContenciosaArt153"] },
  { unidadId := "art-154", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Solicitud de renuncia para cancelación o modificación registral.", funcionesAsociadas := ["Bloque02.DestinoRenunciaArt154", "Bloque02.solicitudRenunciaValidaArt154"] },
  { unidadId := "art-155", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Protocolización notarial e inscripción registral del acto aprobatorio de renuncia.", funcionesAsociadas := ["Bloque02.perfeccionamientoRenunciaArt155"] },
  { unidadId := "art-156", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Consentimiento de terceros por escritura pública o citación por una publicación.", funcionesAsociadas := ["Bloque02.numPublicacionesCitacionRenunciaArt156", "Bloque02.tramiteAfectacionTercerosRenunciaArt156"] },
  { unidadId := "art-157", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Causales taxativas de oposición a renuncia y apelación en 5 días término.", funcionesAsociadas := ["Bloque02.terminoApelacionOposicionRenunciaDiasArt157", "Bloque02.oposicionYApelacionRenunciaValidaArt157"] },
  { unidadId := "art-158", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Entrega de copia certificada de renuncia inscrita para fines catastrales.", funcionesAsociadas := ["Bloque02.entregaCatastralRenunciaCompletaArt158"] },
  { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Deber de comunicar descubrimiento de sustancias radiactivas explotables.", funcionesAsociadas := ["Bloque02.debeComunicarRadiactivosDG1"] },
  { unidadId := "disposicion-general-segunda", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Multas de 20 a 500 RBU más 0.1 % de la inversión por infracciones no extintivas.", funcionesAsociadas := ["Bloque02.multaMinInfraccionRBU_DG2", "Bloque02.multaMaxInfraccionRBU_DG2", "Bloque02.porcentajeAdicionalInversionBpsDG2", "Bloque02.sancionInfraccionMineraValidaDG2"] },
  { unidadId := "disposicion-general-tercera", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Titularidad estatal y recaudación por SRI de regalías, patentes y utilidades.", funcionesAsociadas := ["Bloque02.recaudacionSRIEstatalDG3"] },
  { unidadId := "disposicion-general-cuarta", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Declaración sobre ejecutoria de extinciones derivadas del Mandato No. 6.", funcionesAsociadas := [] },
  { unidadId := "disposicion-general-quinta", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Responsabilidad objetiva por todo daño ambiental en actividad minera.", funcionesAsociadas := ["Bloque02.responsabilidadObjetivaDanoAmbientalDG5"] },
  { unidadId := "disposicion-general-sexta", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Prohibición absoluta de minería en territorios de pueblos en aislamiento voluntario.", funcionesAsociadas := ["Bloque02.actividadEnTerritorioAislamientoPermitidaDG6"] },
  { unidadId := "disposicion-general-septima", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Disposición derogada expresamente por el Art. 45 de la Ley s/n, R.O. 405-S, 29-XII-2014.", funcionesAsociadas := [] },
  { unidadId := "disposicion-general-octava", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Régimen restringido en Galápagos a libre aprovechamiento y áridos en ZAS.", funcionesAsociadas := ["Bloque02.permisoGalapagosValidoDG8"] },
  { unidadId := "disposicion-general-novena", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Régimen aplicable a solicitudes de cambio de período previas a LOTS.", funcionesAsociadas := ["Bloque02.aplicaRegimenAnteriorLOTS_DG9"] },
  { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Regularización transitoria en 120 días para concesiones y 1 año para plantas.", funcionesAsociadas := ["Bloque02.plazoRegularizacionConcesionesDiasDT1", "Bloque02.plazoAdecuacionPlantasAniosDT1", "Bloque02.regularizacionTransitoriaEnPlazoDT1"] },
  { unidadId := "disposicion-transitoria-segunda", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Régimen transitorio orgánico de suplencia institucional hasta creación de ARCOM e INIGEMM.", funcionesAsociadas := [] },
  { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Remisión de archivos mineros por Registradores a ARCOM en 90 días término.", funcionesAsociadas := ["Bloque02.plazoRemisionArchivosDiasDT3", "Bloque02.remisionArchivosRegistradoresEnPlazoDT3"] },
  { unidadId := "disposicion-transitoria-cuarta", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Disposición derogada expresamente por el Art. 46 de la Ley s/n, R.O. 405-S, 29-XII-2014.", funcionesAsociadas := [] },
  { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Acuerdo ministerial de restitución de áreas mineras Art. 24 en 90 días.", funcionesAsociadas := ["Bloque02.plazoAcuerdoRestitucionDiasDT5", "Bloque02.acuerdoRestitucionEnPlazoDT5"] },
  { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Remisión de proyecto de Ley de Fomento a Pequeña Minería en 180 días.", funcionesAsociadas := ["Bloque02.plazoProyectoLeyFomentoDiasDT6", "Bloque02.proyectoLeyFomentoEnPlazoDT6"] },
  { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Reglamentos especiales para Josefina, Portovelo y Nambija en 180 días.", funcionesAsociadas := ["Bloque02.plazoReglamentosZonasRiesgoDiasDT7", "Bloque02.reglamentosZonasRiesgoEnPlazoDT7"] },
  { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Actualización de catálogo ambiental minero en plazo máximo de 3 meses.", funcionesAsociadas := ["Bloque02.plazoCatalogoAmbientalMesesDT8", "Bloque02.catalogoAmbientalActualizadoEnPlazoDT8"] },
  { unidadId := "disposicion-transitoria-octava-2", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Censo artesanal en 180 días para quienes acrediten al menos 2 años previos.", funcionesAsociadas := ["Bloque02.plazoCensoArtesanalDiasDT8_2", "Bloque02.aniosTrabajoPrevioCensoDT8_2", "Bloque02.elegibleRegularizacionCensoDT8_2"] },
  { unidadId := "disposicion-transitoria-novena", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Continuidad operativa de plantas preexistentes con licencia ambiental.", funcionesAsociadas := ["Bloque02.plantaPreexistentePuedeContinuarDT9"] },
  { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Verificación ARCOM en 90 días de inversión mínima en concesiones de subasta/remate.", funcionesAsociadas := ["Bloque02.plazoVerificacionSubastaDiasDT10", "Bloque02.verificacionInversionSubastaEnPlazoDT10"] },
  { unidadId := "disposicion-final-primera", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Derogatoria de la Ley de Minería 126 de 1991 y reformas Decreto Ley 2000.", funcionesAsociadas := [] },
  { unidadId := "disposicion-final-segunda", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Vigencia desde publicación en Registro Oficial y exigencia de reforma expresa.", funcionesAsociadas := [] }
  ]

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_mineria_reparto_gad_exacto_100 :
    cuotaGADProvincialBpsArt93 + cuotaGADCantonalBpsArt93 + cuotaGADParroquialBpsArt93 = 10000 := by
  rfl

theorem thm_mineria_area_protegida_sin_asamblea_prohibida :
    ∀ (p : Bool), actividadExtractivaAreaProtegidaPermitidaArt25 true p false = false := by
  intro p; cases p <;> rfl

example :
    actividadExtractivaAreaProtegidaPermitidaArt25 false false false = true ∧
    actividadExtractivaAreaProtegidaPermitidaArt25 true true true = true ∧
    actividadExtractivaAreaProtegidaPermitidaArt25 true false true = false ∧
    concesionMineraPlazoValidoArt36 ⟨0⟩ = false ∧
    concesionMineraPlazoValidoArt36 ⟨1⟩ = true ∧
    concesionMineraPlazoValidoArt36 ⟨25⟩ = true ∧
    concesionMineraPlazoValidoArt36 ⟨26⟩ = false ∧
    renovacionResueltaEnPlazoArt36 ⟨89⟩ = true ∧
    renovacionResueltaEnPlazoArt36 ⟨90⟩ = true ∧
    renovacionResueltaEnPlazoArt36 ⟨91⟩ = false ∧
    tasaRegaliaMineraValidaArt93 ⟨299⟩ = false ∧
    tasaRegaliaMineraValidaArt93 ⟨300⟩ = true ∧
    tasaRegaliaMineraValidaArt93 ⟨500⟩ = true ∧
    tasaRegaliaMineraValidaArt93 ⟨800⟩ = true ∧
    tasaRegaliaMineraValidaArt93 ⟨801⟩ = false ∧
    calcularRegaliaMineraCentavosArt93 ⟨100000⟩ ⟨500⟩ = ⟨5000⟩ ∧
    calcularRegaliaMineraCentavosArt93 ⟨100000⟩ ⟨200⟩ = ⟨0⟩ ∧
    cuotaInversionSocialGADArt93 ⟨10000⟩ = ⟨6000⟩ ∧
    repartoGADRegaliaArt93 ⟨10000⟩ = (⟨4500⟩, ⟨3500⟩, ⟨2000⟩) := by
  decide

theorem thm_cero_pendiente_granular :
    clasificacion.all (fun e => match e.categoria with | .pendiente_granular => false | _ => true) = true := by
  decide

theorem thm_bloques_granulares_tier_auditado :
    Bloque01.tierFormalizacion = .autoformalizadoHydrogenAuditado ∧
    Bloque02.tierFormalizacion = .autoformalizadoHydrogenAuditado := by
  decide

end LeyesEc.Fase7D.NivelA.LeyMineria
