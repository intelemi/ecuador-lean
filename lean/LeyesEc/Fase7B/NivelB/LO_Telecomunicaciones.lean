import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_Telecomunicaciones

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Telecomunicaciones**
(R.O. 439, Tercer Suplemento, 18-02-2015; 174/174 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Nota de integridad del corpus y anomalías normativas detectadas:
  1. Se registran las 11 unidades con estado `derogado` en el corpus consolidado
     (`art-34`, `art-39-1`, `art-80`, `art-84`, `art-126`, `art-127`, `art-128`, `art-129`,
     `art-134`, `art-135` y `disposicion-transitoria-innum-1`).
  2. `art-17` enumera cuatro requisitos acumulativos para exención de título habilitante en
     redes internas usando la conjunción disyuntiva `"o,"` antes del numeral 4
     (`"3. No se afecte la prestación de servicios de telecomunicaciones; o, 4. No se use y explote el espectro radioeléctrico."`).
  3. `art-121` restringe literalmente las multas porcentuales a `"las y los prestadores de servicios
     de telecomunicaciones y radiodifusión, televisión y audio y vídeo por suscripción"`, mientras
     que los Arts. 117.a, 118.a y 119.a tipifican infracciones de personas no poseedoras de títulos
     habilitantes (cuyo régimen económico remite al esquema residual en SBU del Art. 122 o clausura del Art. 124).
  4. Contraste normativo de silencio administrativo: `art-40` prohíbe expresamente el silencio
     administrativo positivo en otorgamiento y renovación de títulos habilitantes, mientras `art-74`
     lo consagra positivamente tras 20 días hábiles para acuerdos de interconexión/acceso.
-/

namespace LeyesEc.Fase7B.NivelB.LO_Telecomunicaciones

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (174/174 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-telecomunicaciones"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 174
  , fechaVigenciaDesde := 20150218
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-13-1", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19"
  , "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29"
  , "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39"
  , "art-39-1", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48"
  , "art-49", "art-50", "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58"
  , "art-59", "art-60", "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68"
  , "art-69", "art-70", "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78"
  , "art-79", "art-80", "art-81", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87", "art-88"
  , "art-88-1", "art-89", "art-90", "art-91", "art-92", "art-93", "art-94", "art-95", "art-96", "art-97"
  , "art-98", "art-99", "art-100", "art-101", "art-102", "art-103", "art-104", "art-105", "art-106", "art-107"
  , "art-108", "art-109", "art-110", "art-111", "art-112", "art-113", "art-114", "art-115", "art-116", "art-116-1"
  , "art-117", "art-118", "art-119", "art-120", "art-121", "art-122", "art-123", "art-124", "art-125", "art-126"
  , "art-127", "art-128", "art-129", "art-130", "art-131", "art-132", "art-133", "art-134", "art-135", "art-136"
  , "art-137", "art-138", "art-139", "art-140", "art-141", "art-142", "art-143", "art-144", "art-145", "art-146"
  , "art-147", "art-148"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena"
  , "disposicion-transitoria-innum-1"
  , "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda"
  , "disposicion-final-primera", "disposicion-final-segunda", "disposicion-final-tercera"
  , "disposicion-final-cuarta", "disposicion-final-quinta"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico y unidades exactas
-- ============================================================================

/-- Cienmilésimas (`1` = `0,001 %`, `1000` = `1,00 %`, `100000` = `100,00 %`),
    unidad exacta para las multas porcentuales del Art. 121 LOT sin pérdida decimal. -/
structure CienMilesimas where
  valor : Nat
  deriving DecidableEq, Repr, BEq, Ord

def aplicarCienMilesimas (monto : Nat) (cm : CienMilesimas) : Nat :=
  (monto * cm.valor) / 100000

inductive EstadoVigenciaUnidadLOT where
  | vigente
  | derogadoActoDocumentado
  deriving DecidableEq, Repr, BEq

inductive TipoRedArt9 where
  | publica
  | privada
  | comunitaria
  deriving DecidableEq, Repr, BEq

inductive TipoPrestadorArt14 where
  | empresaPublica
  | empresaMixtaMayoriaEstatal
  | empresaPublicaExtranjera
  | iniciativaPrivada
  | economiaPopularSolidaria
  deriving DecidableEq, Repr, BEq

inductive CalidadUsuarioArt21 where
  | abonadoSuscriptor
  | clienteNegociado
  | usuarioGeneral
  deriving DecidableEq, Repr, BEq

inductive TipoServicioArt36 where
  | telecomunicaciones
  | radiodifusionSenalAbiertaPublica
  | radiodifusionSenalAbiertaPrivada
  | radiodifusionSenalAbiertaComunitaria
  | audioYVideoPorSuscripcion
  deriving DecidableEq, Repr, BEq

inductive TipoTituloHabilitanteArt37 where
  | concesion
  | autorizacion
  | permisoAVS
  | registroServicios
  deriving DecidableEq, Repr, BEq

inductive CausalExtincionTituloArt46 where
  | expiracionSinRenovacion
  | incumplimientoInstalacionOperacion
  | mutuoAcuerdoORenunciaAprobada
  | muerteTitularNatural
  | disolucionQuiebraOLiquidacion
  | perdidaCapacidadCivil
  | imposibilidadContinuidad
  | revocatoria
  | devolucionTotalAceptadaSinEvasion
  deriving DecidableEq, Repr, BEq

inductive ModalidadAsignacionEspectroArt50 where
  | adjudicacionDirecta
  | concursoPublicoCompetitivo
  deriving DecidableEq, Repr, BEq

inductive EstadoAcuerdoInterconexionArt74 where
  | aprobadoExpresamente
  | aprobadoPorSilencioPositivo
  | enRevisionEnTermino
  | rechazadoPorContravenirLey
  deriving DecidableEq, Repr, BEq

inductive CategoriaEspectroArt96 where
  | usoLibre
  | usoDeterminadoBandasLibres
  | usosDeterminados
  | usosExperimentales
  | reservadoSeguridadDefensa
  deriving DecidableEq, Repr, BEq

inductive ClaseInfraccionArt117 where
  | primeraClase
  | segundaClase
  | terceraClase
  | cuartaClase
  deriving DecidableEq, Repr, BEq

inductive RegimenTituloMultaArt122 where
  | habilitacionGeneralConcesion
  | registroActividades
  | radiodifusionOTvOAvs
  deriving DecidableEq, Repr, BEq

inductive SancionArt121 where
  | multaPorcentual (cm : CienMilesimas)
  | revocatoriaTitulo
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Registro de derogaciones y fronteras explícitas de abstención
-- ============================================================================

def estadoUnidadEnCorpusLOT (uid : String) : EstadoVigenciaUnidadLOT :=
  if uid == "art-34" || uid == "art-39-1" || uid == "art-80" || uid == "art-84" ||
     uid == "art-126" || uid == "art-127" || uid == "art-128" || uid == "art-129" ||
     uid == "art-134" || uid == "art-135" || uid == "disposicion-transitoria-innum-1"
  then .derogadoActoDocumentado
  else .vigente

def fronteraArt3Principios : FormalisationBoundary :=
  { unidadId := "art-3"
  , conceptoIndeterminado :=
      "Objetivos de política pública sectorial, interés colectivo y óptima calidad"
  , motivoAbstencion :=
      "Los 18 objetivos programáticos orientan la potestad regulatoria de ARCOTEL y MINTEL sin umbrales autoaplicativos."
  , autoridadInterprete :=
      "MINTEL y Agencia de Regulación y Control de las Telecomunicaciones (ARCOTEL)"
  }

def fronteraArt15InteresNacional : FormalisationBoundary :=
  { unidadId := "art-15"
  , conceptoIndeterminado :=
      "Satisfacción del interés público, colectivo o general e idoneidad para delegación"
  , motivoAbstencion :=
      "La ponderación de oportunidad, capacidad técnica/económica estatal y promoción de competencia corresponde a decisión motivada de ARCOTEL."
  , autoridadInterprete :=
      "Agencia de Regulación y Control de las Telecomunicaciones (ARCOTEL)"
  }

def fronteraArt63DistorsionMercado : FormalisationBoundary :=
  { unidadId := "art-63"
  , conceptoIndeterminado :=
      "Inexistencia de competencia efectiva, distorsiones de mercado y tarifas equitativas"
  , motivoAbstencion :=
      "La fijación de topes tarifarios depende de estudios económicos y análisis de mercado relevantes por ARCOTEL."
  , autoridadInterprete :=
      "Agencia de Regulación y Control de las Telecomunicaciones (ARCOTEL)"
  }

def fronteraArt70ViabilidadInterconexion : FormalisationBoundary :=
  { unidadId := "art-70"
  , conceptoIndeterminado :=
      "Viabilidad técnica y económica, riesgos de inversión inicial y competencia a largo plazo"
  , motivoAbstencion :=
      "La intervención regulatoria en interconexión y acceso exige valoración técnica y económica casuística."
  , autoridadInterprete :=
      "Agencia de Regulación y Control de las Telecomunicaciones (ARCOTEL)"
  }

def fronteraArt94ValoracionEspectro : FormalisationBoundary :=
  { unidadId := "art-94"
  , conceptoIndeterminado :=
      "Máximo rendimiento económico del espectro con estímulos necesarios para la inversión"
  , motivoAbstencion :=
      "El equilibrio entre recaudación fiscal y estímulo a la inversión depende de modelos de valoración económica (Art. 54)."
  , autoridadInterprete :=
      "ARCOTEL y MINTEL"
  }

def fronteraArt131GraduacionAgravantes : FormalisationBoundary :=
  { unidadId := "art-131"
  , conceptoIndeterminado :=
      "Valoración de circunstancias agravantes y proporcionalidad de la sanción"
  , motivoAbstencion :=
      "La dosificación sancionatoria dentro de los rangos legales depende de apreciación probatoria en el procedimiento administrativo."
  , autoridadInterprete :=
      "Organismo Desconcentrado y Director Ejecutivo de ARCOTEL"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Arts. 1–13.1 (Ámbito, emergencia, redes, convergencia)
def dentroAmbitoLOTArt2 (esRegulacionContenidos : Bool) (esInfraestructuraORedOServicio : Bool) : Bool :=
  !esRegulacionContenidos && esInfraestructuraORedOServicio

def controlDefensaNacionalVigenteArt8
    (existeDecretoEstadoExcepcion : Bool) (estadoExcepcionLevantado : Bool) : Bool :=
  existeDecretoEstadoExcepcion && !estadoExcepcionLevantado

def redRequiereTituloHabilitanteArt11 (tipo : TipoRedArt9) (usaEspectro : Bool) : Bool :=
  match tipo with
  | .publica => true
  | .privada => usaEspectro
  | .comunitaria => usaEspectro

def redComunitariaAdmisibleArt13_1
    (sinFinesDeLucro : Bool) (enZonaPriorizadaPorMintel : Bool) (disenoRedAbierta : Bool) : Bool :=
  sinFinesDeLucro && enZonaPriorizadaPorMintel && disenoRedAbierta

-- Arts. 14–20 (Delegación, reserva defensa, red interna exenta, título espectro)
def modalidadDelegacionAdmisibleArt14 (p : TipoPrestadorArt14) : Bool :=
  match p with
  | .empresaPublica => true
  | .empresaMixtaMayoriaEstatal => true
  | .empresaPublicaExtranjera => true
  | .iniciativaPrivada => true
  | .economiaPopularSolidaria => true

def redInternaExentaTituloArt17
    (sinServiciosATerceros noAfectaOtrasRedes noAfectaServicios noUsaEspectro : Bool) : Bool :=
  sinServiciosATerceros && noAfectaOtrasRedes && noAfectaServicios && noUsaEspectro

def usoEspectroRequiereTituloPrevioArt18 (categoria : CategoriaEspectroArt96) : Bool :=
  match categoria with
  | .usoLibre => false
  | .usoDeterminadoBandasLibres => false
  | .usosDeterminados => true
  | .usosExperimentales => true
  | .reservadoSeguridadDefensa => true

-- Arts. 21–25 (Derechos y obligaciones de usuarios y prestadores)
def maxPortabilidadesGratuitasAnualesArt22 : Nat := 2
def preavisoTerminacionUnilateralDiasArt22 : Dias := ⟨15⟩
def maxMesesConservacionRegistrosArt24 : Meses := ⟨12⟩

def portabilidadGratuitaAdmisibleArt22 (portabilidadesRealizadasEnAnio : Nat) : Bool :=
  decide (portabilidadesRealizadasEnAnio ≤ maxPortabilidadesGratuitasAnualesArt22)

def terminacionUnilateralSinMultaArt22 (diasPreaviso : Dias) : Bool :=
  decide (diasPreaviso.valor ≥ preavisoTerminacionUnilateralDiasArt22.valor)

def tasacionValidaSinRedondeoArt22 (usaRedondeo : Bool) (medicionEnSegundos : Bool) : Bool :=
  !usaRedondeo && medicionEnSegundos

def bloqueoInternetAdmisibleArt22
    (solicitudPreviaExpresaUsuario ordenAutoridadCompetente : Bool) : Bool :=
  solicitudPreviaExpresaUsuario || ordenAutoridadCompetente

def conservacionRegistrosEnPlazoArt24
    (mesesConservados : Meses) (ordenJudicialOInvestigacion : Bool) : Bool :=
  ordenJudicialOInvestigacion || decide (mesesConservados.valor ≤ maxMesesConservacionRegistrosArt24.valor)

def suspensionServicioPorMoraValidaArt25
    (moraOPerjuicioCalificado previaNotificacion reclamoEnTramite : Bool) : Bool :=
  moraOPerjuicioCalificado && previaNotificacion && !reclamoEnTramite

-- Arts. 26–33 (Competencia ex ante y preponderancia)
def periodicidadRevisionMercadosAniosArt31 : Anios := ⟨2⟩
def umbralPreponderanciaBpsArt33 : PuntosBase := ⟨5000⟩

def revisionMercadosEnPlazoArt31 (aniosDesdeUltima : Anios) : Bool :=
  decide (aniosDesdeUltima.valor ≤ periodicidadRevisionMercadosAniosArt31.valor)

def esOperadorPreponderanteArt33 (participacionMercadoBps : PuntosBase) : Bool :=
  decide (participacionMercadoBps.valor > umbralPreponderanciaBpsArt33.valor)

-- Arts. 35–49 (Títulos habilitantes, exoneraciones EP, silencio, plazos, extinción)
def plazoTramiteRegistroDiasHabilesArt41 : Dias := ⟨20⟩
def duracionMaximaTituloRegimenGeneralAniosArt43 : Anios := ⟨20⟩
def mesesMoraTerminacionRadiodifusionArt47 : Meses := ⟨3⟩

def tituloCorrespondienteArt37 (esEmpresaPublica : Bool) (tipoServicio : TipoServicioArt36) : TipoTituloHabilitanteArt37 :=
  match tipoServicio with
  | .audioYVideoPorSuscripcion =>
    if esEmpresaPublica then .autorizacion else .permisoAVS
  | .telecomunicaciones =>
    if esEmpresaPublica then .autorizacion else .concesion
  | _ =>
    if esEmpresaPublica then .autorizacion else .concesion

def exoneradoPagoEconomicoEmpresaPublicaArt39 (esEmpresaPublica : Bool) : Bool :=
  esEmpresaPublica

def procedeSilencioPositivoTituloArt40 : Bool := false

def tramiteRegistroEnTerminoArt41 (diasHabiles : Dias) : Bool :=
  decide (diasHabiles.valor ≤ plazoTramiteRegistroDiasHabilesArt41.valor)

def duracionTituloGeneralValidaArt43 (duracion : Anios) : Bool :=
  decide (duracion.valor ≤ duracionMaximaTituloRegimenGeneralAniosArt43.valor)

def transferenciaOCambioControlValidoArt44_49 (autorizadoPorARCOTEL : Bool) : Bool :=
  autorizadoPorARCOTEL

def extingueTituloGeneralArt46 (_causal : CausalExtincionTituloArt46) (actoMotivadoARCOTEL : Bool) : Bool :=
  actoMotivadoARCOTEL

def terminaTituloRadiodifusionPorMoraArt47 (mesesMoraConsecutivos : Meses) : Bool :=
  decide (mesesMoraConsecutivos.valor ≥ mesesMoraTerminacionRadiodifusionArt47.valor)

-- Arts. 50–65 (Espectro, plazos, indemnización, radiodifusión, tarifas)
def duracionEspectroSinServicioAsociadoAniosArt56 : Anios := ⟨5⟩
def anticipacionNotificacionTarifaHorasArt65 : Horas := ⟨48⟩

def modalidadAsignacionEspectroArt50_52
    (esFrecuenciaNoEsencial esEmpresaPublica superaOfertaDisponibilidad esMasivoNuevoPrestador : Bool) :
    ModalidadAsignacionEspectroArt50 :=
  if esEmpresaPublica || esFrecuenciaNoEsencial then .adjudicacionDirecta
  else if superaOfertaDisponibilidad || esMasivoNuevoPrestador then .concursoPublicoCompetitivo
  else .adjudicacionDirecta

def duracionEspectroNoAsociadoValidaArt56 (duracion : Anios) : Bool :=
  decide (duracion.valor == duracionEspectroSinServicioAsociadoAniosArt56.valor)

def procedeIndemnizacionReasignacionArt58
    (esEntidadPublica imposibleContinuidadSinEspectro : Bool) : Bool :=
  !esEntidadPublica && imposibleContinuidadSinEspectro

def obligadoPagoTarifaRadiodifusionArt60
    (tipo : TipoServicioArt36) : Bool :=
  match tipo with
  | .radiodifusionSenalAbiertaPublica => false
  | .radiodifusionSenalAbiertaPrivada => true
  | .radiodifusionSenalAbiertaComunitaria => true
  | .audioYVideoPorSuscripcion => true
  | .telecomunicaciones => true

def tarifaDentroTopeArt63 (tarifaCentavos topeCentavos : CentavosUSD) : Bool :=
  decide (tarifaCentavos.valor ≤ topeCentavos.valor)

def tarifaNotificadaEnPlazoArt65 (horasAnticipacion : Horas) : Bool :=
  decide (horasAnticipacion.valor ≥ anticipacionNotificacionTarifaHorasArt65.valor)

-- Arts. 66–75 (Interconexión y acceso)
def plazoNegociacionInterconexionDiasHabilesArt72 : Dias := ⟨60⟩
def plazoResolucionInterconexionDiasHabilesArt73 : Dias := ⟨45⟩
def plazoAprobacionAcuerdoInterconexionDiasHabilesArt74 : Dias := ⟨20⟩

def negociacionInterconexionEnPlazoArt72 (diasHabiles : Dias) : Bool :=
  decide (diasHabiles.valor ≤ plazoNegociacionInterconexionDiasHabilesArt72.valor)

def resolucionInterconexionEnPlazoArt73 (diasHabiles : Dias) : Bool :=
  decide (diasHabiles.valor ≤ plazoResolucionInterconexionDiasHabilesArt73.valor)

def evaluarAcuerdoInterconexionArt74
    (diasHabiles : Dias) (pronunciamientoExpresoAprobado contrarioALey : Bool) :
    EstadoAcuerdoInterconexionArt74 :=
  if contrarioALey then .rechazadoPorContravenirLey
  else if pronunciamientoExpresoAprobado then .aprobadoExpresamente
  else if decide (diasHabiles.valor > plazoAprobacionAcuerdoInterconexionDiasHabilesArt74.valor) then
    .aprobadoPorSilencioPositivo
  else .enRevisionEnTermino

def desconexionInterconexionValidaArt75 (autorizacionPreviaARCOTEL medidasProteccionUsuarios : Bool) : Bool :=
  autorizacionPreviaARCOTEL && medidasProteccionUsuarios

-- Arts. 76–87 (Seguridad, interceptación judicial, LOPDP, homologación)
def interceptacionLegalValidaArt77 (ordenExpresaJuezCompetente enInvestigacionOSeguridad : Bool) : Bool :=
  ordenExpresaJuezCompetente && enInvestigacionOSeguridad

def usoDatosPromocionComercialValidoArt82 (consentimientoEspecificoYRevocable : Bool) : Bool :=
  consentimientoEspecificoYRevocable

def equipoTerminalComercializableArt86_87
    (homologadoYCertificado compatiblePlanFrecuencias desbloqueadoSinInterferencia : Bool) : Bool :=
  homologadoYCertificado && compatiblePlanFrecuencias && desbloqueadoSinInterferencia

-- Arts. 88–92 (Servicio Universal y contribución 1%)
def contribucionServicioUniversalBpsArt92 : PuntosBase := ⟨100⟩
def plazoPagoContribucionTrimestralDiasArt92 : Dias := ⟨15⟩

def contribucionServicioUniversalCentavosArt92
    (ingresosFacturadosYPeribidos : CentavosUSD) (esRadiodifusion esEmpresaPublica : Bool) : CentavosUSD :=
  if esRadiodifusion || esEmpresaPublica then ⟨0⟩
  else ⟨aplicarPuntosBase ingresosFacturadosYPeribidos.valor contribucionServicioUniversalBpsArt92⟩

def pagoContribucionTrimestralEnPlazoArt92 (diasDesdeFinTrimestre : Dias) : Bool :=
  decide (diasDesdeFinTrimestre.valor ≤ plazoPagoContribucionTrimestralDiasArt92.valor)

-- Arts. 93–115 (Espectro, numeración, servidumbres, satélites, plazo instalación)
def plazoNegociacionServidumbreDiasArt106 : Dias := ⟨30⟩
def plazoResolucionServidumbreDiasArt106 : Dias := ⟨30⟩
def plazoInstalacionYOperacionAniosArt110 : Anios := ⟨1⟩

def transferenciaNumeracionPermitidaArt99 : Bool := false

def negociacionServidumbreEnPlazoArt106 (diasDesdePeticion : Dias) : Bool :=
  decide (diasDesdePeticion.valor ≤ plazoNegociacionServidumbreDiasArt106.valor)

def resolucionServidumbreEnPlazoArt106 (diasResolucion : Dias) : Bool :=
  decide (diasResolucion.valor ≤ plazoResolucionServidumbreDiasArt106.valor)

def formulaTarifaSatelitalValidaArt108
    (incluyeEstacionesTerrenasOTerminalesOUsuarios : Bool) (soloSegmentoEspacial : Bool) : Bool :=
  !incluyeEstacionesTerrenasOTerminalesOUsuarios && soloSegmentoEspacial

def instalacionYOperacionEnPlazoArt110 (aniosDesdeSuscripcion : Anios) : Bool :=
  decide (aniosDesdeSuscripcion.valor ≤ plazoInstalacionYOperacionAniosArt110.valor)

-- Arts. 116–139 (Potestad sancionadora, prescripción, infracciones, multas, atenuantes, medidas)
def prescripcion1a2AniosArt116_1 : Anios := ⟨1⟩
def prescripcion3aAniosArt116_1 : Anios := ⟨3⟩
def prescripcion4aAniosArt116_1 : Anios := ⟨5⟩

def plazoAvisoCambiosInterconexionDiasHabilesArt117 : Dias := ⟨30⟩
def topeSuspensionRadiodifusion2aDiasArt118 : Dias := ⟨8⟩
def ventanaReincidenciaMesesArt118 : Meses := ⟨6⟩
def topeMora4aMesesArt120 : Meses := ⟨3⟩
def topeSuspensionRadiodifusion4aDiasArt120 : Dias := ⟨90⟩

def multaMin1aCmArt121 : CienMilesimas := ⟨1⟩
def multaMax1aCmArt121 : CienMilesimas := ⟨30⟩
def multaMin2aCmArt121 : CienMilesimas := ⟨31⟩
def multaMax2aCmArt121 : CienMilesimas := ⟨70⟩
def multaMin3aCmArt121 : CienMilesimas := ⟨71⟩
def multaMax3aCmArt121 : CienMilesimas := ⟨100⟩
def multaReincidencia4aCmArt121 : CienMilesimas := ⟨1000⟩

def sbuMax1aArt122 : SBU := ⟨100⟩
def sbuMin2aArt122 : SBU := ⟨101⟩
def sbuMax2aArt122 : SBU := ⟨300⟩
def sbuMin3aArt122 : SBU := ⟨301⟩
def sbuMax3aArt122 : SBU := ⟨1500⟩
def sbuMin4aArt122 : SBU := ⟨1501⟩
def sbuMax4aArt122 : SBU := ⟨2000⟩
def factorReducidoMultaRegistroBpsArt122 : PuntosBase := ⟨500⟩

def ventanaSinSancionAtenuanteMesesArt130 : Meses := ⟨9⟩
def plazoCaducidadMedidaPreventivaDiasHabilesArt133 : Dias := ⟨15⟩

def potestadSancionadoraPrescritaArt116_1 (clase : ClaseInfraccionArt117) (aniosTranscurridos : Anios) : Bool :=
  let lim :=
    match clase with
    | .primeraClase => prescripcion1a2AniosArt116_1
    | .segundaClase => prescripcion1a2AniosArt116_1
    | .terceraClase => prescripcion3aAniosArt116_1
    | .cuartaClase => prescripcion4aAniosArt116_1
  decide (aniosTranscurridos.valor ≥ lim.valor)

def avisoCambiosInterconexionEnPlazoArt117 (diasHabiles : Dias) : Bool :=
  decide (diasHabiles.valor ≤ plazoAvisoCambiosInterconexionDiasHabilesArt117.valor)

def configuraReincidenciaArt118 (mesesDesdeResolucionAnterior : Meses) : Bool :=
  decide (mesesDesdeResolucionAnterior.valor ≤ ventanaReincidenciaMesesArt118.valor)

def suspensionRadiodifusionEs2aClaseArt118 (diasSinAutorizacion : Dias) : Bool :=
  decide (diasSinAutorizacion.valor > topeSuspensionRadiodifusion2aDiasArt118.valor) &&
  decide (diasSinAutorizacion.valor ≤ topeSuspensionRadiodifusion4aDiasArt120.valor)

def suspensionRadiodifusionEs4aClaseArt120 (diasConsecutivosSinAutorizacion : Dias) : Bool :=
  decide (diasConsecutivosSinAutorizacion.valor > topeSuspensionRadiodifusion4aDiasArt120.valor)

def moraEs4aClaseArt120 (mesesMoraConsecutivos : Meses) : Bool :=
  decide (mesesMoraConsecutivos.valor > topeMora4aMesesArt120.valor)

def multaPorcentajeEnRangoArt121 (clase : ClaseInfraccionArt117) (cm : CienMilesimas) : Bool :=
  match clase with
  | .primeraClase => decide (multaMin1aCmArt121.valor ≤ cm.valor && cm.valor ≤ multaMax1aCmArt121.valor)
  | .segundaClase => decide (multaMin2aCmArt121.valor ≤ cm.valor && cm.valor ≤ multaMax2aCmArt121.valor)
  | .terceraClase => decide (multaMin3aCmArt121.valor ≤ cm.valor && cm.valor ≤ multaMax3aCmArt121.valor)
  | .cuartaClase => decide (cm.valor == multaReincidencia4aCmArt121.valor)

def sancionAplicableArt121
    (clase : ClaseInfraccionArt117) (originadaPorReincidencia3a : Bool) (cmElegida : CienMilesimas) :
    SancionArt121 :=
  match clase with
  | .cuartaClase =>
    if originadaPorReincidencia3a then .multaPorcentual multaReincidencia4aCmArt121
    else .revocatoriaTitulo
  | _ => .multaPorcentual cmElegida

def montoMultaCentavosArt121 (montoReferencia : CentavosUSD) (cm : CienMilesimas) : CentavosUSD :=
  ⟨aplicarCienMilesimas montoReferencia.valor cm⟩

def rangoSbuFallbackValidoArt122 (clase : ClaseInfraccionArt117) (sbu : SBU) : Bool :=
  match clase with
  | .primeraClase => decide (sbu.cantidad ≥ 1 && sbu.cantidad ≤ sbuMax1aArt122.cantidad)
  | .segundaClase => decide (sbu.cantidad ≥ sbuMin2aArt122.cantidad && sbu.cantidad ≤ sbuMax2aArt122.cantidad)
  | .terceraClase => decide (sbu.cantidad ≥ sbuMin3aArt122.cantidad && sbu.cantidad ≤ sbuMax3aArt122.cantidad)
  | .cuartaClase => decide (sbu.cantidad ≥ sbuMin4aArt122.cantidad && sbu.cantidad ≤ sbuMax4aArt122.cantidad)

def multaFallbackCentavosArt122
    (sbuBase : SBU) (valorSbuCentavos : CentavosUSD) (regimen : RegimenTituloMultaArt122) : CentavosUSD :=
  let bruto := sbuBase.cantidad * valorSbuCentavos.valor
  match regimen with
  | .habilitacionGeneralConcesion => ⟨bruto⟩
  | .registroActividades | .radiodifusionOTvOAvs =>
    ⟨aplicarPuntosBase bruto factorReducidoMultaRegistroBpsArt122⟩

def cumpleAtenuante1Art130 (mesesSinSancionMismaInfraccion : Meses) : Bool :=
  decide (mesesSinSancionMismaInfraccion.valor ≥ ventanaSinSancionAtenuanteMesesArt130.valor)

def puedeAbstenerseDeSancionarArt130
    (clase : ClaseInfraccionArt117) (at1 at3 at4 : Bool) : Bool :=
  match clase with
  | .primeraClase | .segundaClase => at1 && at3 && at4
  | .terceraClase | .cuartaClase => false

def medidaPreventivaCaducadaArt133
    (diasHabilesDesdeNotificacion : Dias) (inicioProcedimiento : Bool) : Bool :=
  !inicioProcedimiento &&
  decide (diasHabilesDesdeNotificacion.valor > plazoCaducidadMedidaPreventivaDiasHabilesArt133.valor)

def habilitadoSolicitarNuevoTituloArt139 (sancionadoConRevocatoria4a : Bool) : Bool :=
  !sancionadoConRevocatoria4a

-- Arts. 140–148 (MINTEL y ARCOTEL)
def miembrosDirectorioARCOTELArt145 : Nat := 3
def sesionesMinimasMesDirectorioArt145 : Nat := 1

def integracionDirectorioValidaArt145 (miembros : Nat) (sesionesMes : Nat) : Bool :=
  decide (miembros == miembrosDirectorioARCOTELArt145) &&
  decide (sesionesMes ≥ sesionesMinimasMesDirectorioArt145)

-- Disposiciones Generales, Transitorias, Derogatorias y Finales
def miembrosConsejoConsultivoDG2 : Nat := 5
def duracionConsejoConsultivoAniosDG2 : Anios := ⟨2⟩
def plazoReclamoSaldosRecargaDiasDG3 : Dias := ⟨90⟩

def consejoConsultivoValidoDG2 (miembros : Nat) (duracion : Anios) : Bool :=
  decide (miembros == miembrosConsejoConsultivoDG2) &&
  decide (duracion.valor ≤ duracionConsejoConsultivoAniosDG2.valor)

def saldoRecargaTransfierePGE_DG3
    (contratoConcluido solicitudDevolucionPresentada : Bool) (diasDesdeCausal : Dias) : Bool :=
  contratoConcluido && !solicitudDevolucionPresentada &&
  decide (diasDesdeCausal.valor > plazoReclamoSaldosRecargaDiasDG3.valor)

def espectroExentoEmergenciaDG5 (usoEmergenciaOHumanitario cumpleLineamientos : Bool) : Bool :=
  usoEmergenciaOHumanitario && cumpleLineamientos

def plazoNormativoTransitorioDiasDT4_5_8 : Dias := ⟨180⟩
def plazoTalentoHumanoDiasHabilesDT7 : Dias := ⟨180⟩
def plazoTransferenciaRedondeoDiasDT9 : Dias := ⟨90⟩

def adecuacionNormativaEnPlazoDT4_5_8 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoNormativoTransitorioDiasDT4_5_8.valor)

def evaluacionTalentoHumanoEnPlazoDT7 (diasHabiles : Dias) : Bool :=
  decide (diasHabiles.valor ≤ plazoTalentoHumanoDiasHabilesDT7.valor)

def transferenciaRedondeoEnPlazoDT9 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoTransferenciaRedondeoDiasDT9.valor)

def leyVigenteDesdeRODF5 (publicadaEnRO : Bool) (fechaActual fechaPublicacionRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacionRO fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 174/174
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa
    , resumen := "Objeto declarativo: régimen general de telecomunicaciones y espectro como sectores estratégicos.", funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .regla_derrotable
    , resumen := "Ámbito sobre redes, espectro, servicios y AVS; excluye explícitamente la regulación de contenidos.", funcionesAsociadas := ["dentroAmbitoLOTArt2"] }
  , { unidadId := "art-3", categoria := .estandar_abierto { unidadId := "art-3", conceptoIndeterminado := "18 objetivos de política sectorial (óptima calidad, tarifas equitativas, convergencia, neutralidad)", motivoAbstencion := "Directrices programáticas para la regulación de MINTEL y ARCOTEL sin umbrales autoaplicativos.", autoridadInterprete := "MINTEL y ARCOTEL" }
    , resumen := "18 objetivos estratégicos de la Ley.", funcionesAsociadas := ["fronteraArt3Principios"] }
  , { unidadId := "art-4", categoria := .estandar_abierto { unidadId := "art-4", conceptoIndeterminado := "Principios constitucionales y sectoriales de prestación de servicios públicos", motivoAbstencion := "Principios abiertos de ponderación regulatoria (eficiencia, proporcionalidad, neutralidad tecnológica).", autoridadInterprete := "ARCOTEL y MINTEL" }
    , resumen := "Principios rectores de telecomunicaciones y servicios públicos.", funcionesAsociadas := [] }
  , { unidadId := "art-5", categoria := .definicion
    , resumen := "Definición abierta de telecomunicaciones comprensiva de medios alámbricos, ópticos e inalámbricos.", funcionesAsociadas := ["dentroAmbitoLOTArt2"] }
  , { unidadId := "art-6", categoria := .definicion
    , resumen := "Glosario legal (espectro, estación, frecuencias esenciales/no esenciales, homologación, radiaciones no ionizantes, radiodifusión, AVS) y remisión UIT.", funcionesAsociadas := ["usoEspectroRequiereTituloPrevioArt18"] }
  , { unidadId := "art-7", categoria := .regla_determinista
    , resumen := "Competencias exclusivas del Gobierno Central sobre espectro, telecomunicaciones, recaudación y normas técnicas nacionales.", funcionesAsociadas := ["controlDefensaNacionalVigenteArt8"] }
  , { unidadId := "art-8", categoria := .regla_determinista
    , resumen := "Control directo por Defensa Nacional en estados de excepción y difusión obligatoria de alertas.", funcionesAsociadas := ["controlDefensaNacionalVigenteArt8"] }
  , { unidadId := "art-9", categoria := .definicion
    , resumen := "Clasificación de redes (públicas, privadas, comunitarias) y reglas de despliegue y soterramiento.", funcionesAsociadas := ["TipoRedArt9", "redRequiereTituloHabilitanteArt11"] }
  , { unidadId := "art-10", categoria := .regla_determinista
    , resumen := "Definición de red pública, diseño abierto e interoperabilidad obligatoria.", funcionesAsociadas := ["redRequiereTituloHabilitanteArt11"] }
  , { unidadId := "art-11", categoria := .regla_determinista
    , resumen := "Título habilitante obligatorio para redes públicas y sujeción GAD a normativa nacional de tasas e infraestructura.", funcionesAsociadas := ["redRequiereTituloHabilitanteArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista
    , resumen := "Impulso regulatorio a la convergencia de servicios bajo neutralidad tecnológica.", funcionesAsociadas := ["redRequiereTituloHabilitanteArt11"] }
  , { unidadId := "art-13", categoria := .regla_determinista
    , resumen := "Redes privadas para exclusivo beneficio propio; requieren registro y excluyen servicio a terceros.", funcionesAsociadas := ["redRequiereTituloHabilitanteArt11"] }
  , { unidadId := "art-13-1", categoria := .regla_determinista
    , resumen := "Redes comunitarias sin fines de lucro o EPS en zonas priorizadas, diseño abierto y régimen tarifario preferente.", funcionesAsociadas := ["redComunitariaAdmisibleArt13_1"] }
  , { unidadId := "art-14", categoria := .regla_determinista
    , resumen := "Provisión directa por empresas públicas o delegación a economía mixta, iniciativa privada y EPS.", funcionesAsociadas := ["modalidadDelegacionAdmisibleArt14"] }
  , { unidadId := "art-15", categoria := .regla_mixta
    , resumen := "Criterios de delegación a empresas mixtas, públicas extranjeras y sector privado/EPS.", funcionesAsociadas := ["modalidadDelegacionAdmisibleArt14", "fronteraArt15InteresNacional"] }
  , { unidadId := "art-16", categoria := .regla_determinista
    , resumen := "Reserva de frecuencias de seguridad y defensa del Estado.", funcionesAsociadas := ["usoEspectroRequiereTituloPrevioArt18"] }
  , { unidadId := "art-17", categoria := .regla_derrotable
    , resumen := "Exención de título habilitante para intercomunicación interna de inmuebles/urbanizaciones bajo 4 condiciones.", funcionesAsociadas := ["redInternaExentaTituloArt17"] }
  , { unidadId := "art-18", categoria := .regla_determinista
    , resumen := "Dominio público inalienable del espectro y exigencia de título habilitante previo.", funcionesAsociadas := ["usoEspectroRequiereTituloPrevioArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista
    , resumen := "Requisitos generales de residencia/domicilio para títulos habilitantes y remisión a LOC para radiodifusión.", funcionesAsociadas := ["tituloCorrespondienteArt37"] }
  , { unidadId := "art-20", categoria := .regla_determinista
    , resumen := "Obligaciones específicas de calidad, expansión y condiciones preferenciales fijadas por ARCOTEL.", funcionesAsociadas := ["tarifaDentroTopeArt63"] }
  , { unidadId := "art-21", categoria := .definicion
    , resumen := "Distinción entre usuario, abonado/suscriptor (contrato adhesión) y cliente (cláusulas negociadas).", funcionesAsociadas := ["CalidadUsuarioArt21"] }
  , { unidadId := "art-22", categoria := .regla_mixta
    , resumen := "24 derechos de abonados/usuarios: medición en segundos sin redondeo, 2 portabilidades gratuitas/año, terminación con 15 días preaviso, neutralidad de red y acumulación de saldos.", funcionesAsociadas := ["portabilidadGratuitaAdmisibleArt22", "terminacionUnilateralSinMultaArt22", "tasacionValidaSinRedondeoArt22", "bloqueoInternetAdmisibleArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista
    , resumen := "9 obligaciones de abonados, clientes y usuarios (pago, empadronamiento, no fraude, no spam).", funcionesAsociadas := ["suspensionServicioPorMoraValidaArt25"] }
  , { unidadId := "art-24", categoria := .regla_mixta
    , resumen := "30 deberes de prestadores: acceso igualitario, secretividad, soterramiento, contabilidad regulatoria y conservación de registros hasta 12 meses.", funcionesAsociadas := ["conservacionRegistrosEnPlazoArt24"] }
  , { unidadId := "art-25", categoria := .regla_derrotable
    , resumen := "Derechos de prestadores, incluida suspensión por falta de pago previa notificación y no estando en reclamo.", funcionesAsociadas := ["suspensionServicioPorMoraValidaArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista
    , resumen := "Mandato a ARCOTEL de regulación sectorial pro-competencia.", funcionesAsociadas := ["esOperadorPreponderanteArt33"] }
  , { unidadId := "art-27", categoria := .definicion
    , resumen := "Ámbitos de regulación sectorial: técnico, económico y de acceso a insumos de infraestructura.", funcionesAsociadas := ["esOperadorPreponderanteArt33"] }
  , { unidadId := "art-28", categoria := .definicion
    , resumen := "Contenido de la regulación económica ex ante.", funcionesAsociadas := ["tarifaDentroTopeArt63"] }
  , { unidadId := "art-29", categoria := .definicion
    , resumen := "Contenido de la regulación técnica de calidad, seguridad y ambiente.", funcionesAsociadas := ["equipoTerminalComercializableArt86_87"] }
  , { unidadId := "art-30", categoria := .definicion
    , resumen := "Contenido de la regulación de acceso a facilidades esenciales.", funcionesAsociadas := ["negociacionServidumbreEnPlazoArt106"] }
  , { unidadId := "art-31", categoria := .regla_determinista
    , resumen := "Determinación de mercados relevantes al menos cada 2 años e imposición/supresión de obligaciones.", funcionesAsociadas := ["revisionMercadosEnPlazoArt31"] }
  , { unidadId := "art-32", categoria := .regla_mixta
    , resumen := "Catálogo de 13 obligaciones imponibles a operadores con poder de mercado o preponderantes.", funcionesAsociadas := ["esOperadorPreponderanteArt33"] }
  , { unidadId := "art-33", categoria := .regla_mixta
    , resumen := "Operador con poder de mercado y presunción cuantitativa de preponderancia (> 50% de abonados, líneas o tráfico).", funcionesAsociadas := ["esOperadorPreponderanteArt33"] }
  , { unidadId := "art-34", categoria := .regla_derrotable
    , resumen := "Unidad marcada como (Derogado) en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLOT"] }
  , { unidadId := "art-35", categoria := .regla_determinista
    , resumen := "Carácter público de todos los servicios de telecomunicaciones y habilitación de despliegue de redes.", funcionesAsociadas := ["redRequiereTituloHabilitanteArt11"] }
  , { unidadId := "art-36", categoria := .definicion
    , resumen := "Definición de servicios de telecomunicaciones y radiodifusión (señal abierta y por suscripción).", funcionesAsociadas := ["TipoServicioArt36", "tituloCorrespondienteArt37"] }
  , { unidadId := "art-37", categoria := .regla_determinista
    , resumen := "Tipología de títulos habilitantes: concesión, autorización, permiso AVS y registro de servicios.", funcionesAsociadas := ["TipoTituloHabilitanteArt37", "tituloCorrespondienteArt37"] }
  , { unidadId := "art-38", categoria := .definicion
    , resumen := "Habilitación General mediante resolución de ARCOTEL y anexos para servicios adicionales.", funcionesAsociadas := ["tituloCorrespondienteArt37"] }
  , { unidadId := "art-39", categoria := .regla_derrotable
    , resumen := "Autorización para empresas públicas y exoneración de 4 pagos (títulos, frecuencias, tarifas espectro y contribución 1%).", funcionesAsociadas := ["exoneradoPagoEconomicoEmpresaPublicaArt39"] }
  , { unidadId := "art-39-1", categoria := .regla_derrotable
    , resumen := "Unidad marcada como (Derogado) en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLOT"] }
  , { unidadId := "art-40", categoria := .regla_determinista
    , resumen := "Criterios de otorgamiento/renovación, prohibición expresa de silencio administrativo positivo y declaración juramentada de vinculación.", funcionesAsociadas := ["procedeSilencioPositivoTituloArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista
    , resumen := "Término máximo de 20 días hábiles para tramitación del registro de servicios.", funcionesAsociadas := ["tramiteRegistroEnTerminoArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista
    , resumen := "Registro Público de Telecomunicaciones y catálogo de actos inscribibles.", funcionesAsociadas := ["tramiteRegistroEnTerminoArt41"] }
  , { unidadId := "art-43", categoria := .regla_determinista
    , resumen := "Duración máxima de títulos habilitantes de hasta 20 años y cumplimiento de beneficios a adultos mayores y personas con discapacidad.", funcionesAsociadas := ["duracionTituloGeneralValidaArt43"] }
  , { unidadId := "art-44", categoria := .regla_derrotable
    , resumen := "Prohibición de enajenar, ceder, transferir, arrendar o gravar títulos sin autorización de ARCOTEL.", funcionesAsociadas := ["transferenciaOCambioControlValidoArt44_49"] }
  , { unidadId := "art-45", categoria := .regla_determinista
    , resumen := "Remisión al Reglamento para Otorgar Títulos Habilitantes de ARCOTEL.", funcionesAsociadas := ["tituloCorrespondienteArt37"] }
  , { unidadId := "art-46", categoria := .regla_determinista
    , resumen := "8 causales de extinción de títulos habilitantes, subrogación en fusión y reversión o retiro de bienes.", funcionesAsociadas := ["CausalExtincionTituloArt46", "extingueTituloGeneralArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista
    , resumen := "Causales adicionales de terminación en radiodifusión y AVS, incluyendo mora de 3 o más pensiones consecutivas.", funcionesAsociadas := ["terminaTituloRadiodifusionPorMoraArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista
    , resumen := "Obligación de pago de derechos por otorgamiento de títulos y tasas de trámite por delegatarios.", funcionesAsociadas := ["exoneradoPagoEconomicoEmpresaPublicaArt39"] }
  , { unidadId := "art-49", categoria := .regla_derrotable
    , resumen := "Prohibición de operaciones de cambio de control sin autorización previa del Director de ARCOTEL.", funcionesAsociadas := ["transferenciaOCambioControlValidoArt44_49"] }
  , { unidadId := "art-50", categoria := .regla_mixta
    , resumen := "Otorgamiento de espectro por adjudicación directa o concurso público y marginación de frecuencias no esenciales.", funcionesAsociadas := ["modalidadAsignacionEspectroArt50_52"] }
  , { unidadId := "art-51", categoria := .regla_determinista
    , resumen := "9 supuestos taxativos de adjudicación directa de títulos y frecuencias.", funcionesAsociadas := ["modalidadAsignacionEspectroArt50_52"] }
  , { unidadId := "art-52", categoria := .regla_determinista
    , resumen := "4 supuestos taxativos de proceso público competitivo de ofertas.", funcionesAsociadas := ["modalidadAsignacionEspectroArt50_52"] }
  , { unidadId := "art-53", categoria := .regla_determinista
    , resumen := "Competencia reglamentaria de ARCOTEL para frecuencias de uso privado.", funcionesAsociadas := ["redRequiereTituloHabilitanteArt11"] }
  , { unidadId := "art-54", categoria := .regla_mixta
    , resumen := "Criterios económicos y UIT para fijar derechos y tarifas de uso del espectro.", funcionesAsociadas := ["fronteraArt94ValoracionEspectro"] }
  , { unidadId := "art-55", categoria := .regla_determinista
    , resumen := "Derecho preferente de las empresas públicas sobre frecuencias disponibles.", funcionesAsociadas := ["modalidadAsignacionEspectroArt50_52"] }
  , { unidadId := "art-56", categoria := .regla_determinista
    , resumen := "Duración del título de espectro ligada al servicio o 5 años si no está asociado; condiciones de readecuación de plazo.", funcionesAsociadas := ["duracionEspectroNoAsociadoValidaArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista
    , resumen := "8 causales taxativas de reasignación de frecuencias por ARCOTEL.", funcionesAsociadas := ["procedeIndemnizacionReasignacionArt58"] }
  , { unidadId := "art-58", categoria := .regla_derrotable
    , resumen := "No indemnización por reasignación salvo imposibilidad de continuidad sin espectro disponible, nunca para entidades públicas.", funcionesAsociadas := ["procedeIndemnizacionReasignacionArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista
    , resumen := "Remisión a la Ley Orgánica de Comunicación para otorgamiento de frecuencias de radiodifusión.", funcionesAsociadas := ["obligadoPagoTarifaRadiodifusionArt60"] }
  , { unidadId := "art-60", categoria := .regla_derrotable
    , resumen := "Obligación de pago de tarifas por radiodifusión comunitaria y privada (aun suspensa), exenta la pública.", funcionesAsociadas := ["obligadoPagoTarifaRadiodifusionArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista
    , resumen := "Tarifas de radiodifusión y exención de recargo para radio-enlaces estudio-transmisor del canal principal.", funcionesAsociadas := ["obligadoPagoTarifaRadiodifusionArt60"] }
  , { unidadId := "art-62", categoria := .regla_determinista
    , resumen := "Potestad permanente de ARCOTEL para establecer o modificar techos tarifarios.", funcionesAsociadas := ["tarifaDentroTopeArt63"] }
  , { unidadId := "art-63", categoria := .regla_mixta
    , resumen := "Libertad tarifaria sujeta a techos de ARCOTEL, intervención ante distorsiones y tarifas preferenciales.", funcionesAsociadas := ["tarifaDentroTopeArt63", "fronteraArt63DistorsionMercado"] }
  , { unidadId := "art-64", categoria := .regla_determinista
    , resumen := "7 preceptos tarifarios generales: prohibición de redondeo, no discriminación, publicidad web y prohibición de cobros no solicitados.", funcionesAsociadas := ["tasacionValidaSinRedondeoArt22"] }
  , { unidadId := "art-65", categoria := .regla_determinista
    , resumen := "Notificación obligatoria de tarifas a ARCOTEL con al menos 48 horas de anticipación a su vigencia.", funcionesAsociadas := ["tarifaNotificadaEnPlazoArt65"] }
  , { unidadId := "art-66", categoria := .estandar_abierto { unidadId := "art-66", conceptoIndeterminado := "Principios de igualdad, no discriminación, neutralidad, buena fe y base en costos en interconexión", motivoAbstencion := "Estándares rectores de negociación e intervención regulatoria.", autoridadInterprete := "ARCOTEL" }
    , resumen := "Principios de interconexión y acceso.", funcionesAsociadas := [] }
  , { unidadId := "art-67", categoria := .definicion
    , resumen := "Definición legal de interconexión entre redes públicas.", funcionesAsociadas := ["negociacionInterconexionEnPlazoArt72"] }
  , { unidadId := "art-68", categoria := .definicion
    , resumen := "Definición legal de acceso a recursos de red o servicios.", funcionesAsociadas := ["negociacionInterconexionEnPlazoArt72"] }
  , { unidadId := "art-69", categoria := .regla_determinista
    , resumen := "Obligación de interconexión, acceso y diseño de arquitectura de red abierta para operadores de redes públicas.", funcionesAsociadas := ["negociacionInterconexionEnPlazoArt72"] }
  , { unidadId := "art-70", categoria := .regla_mixta
    , resumen := "Potestad de intervención de oficio o a petición en interconexión/acceso y criterios técnicos-económicos.", funcionesAsociadas := ["resolucionInterconexionEnPlazoArt73", "fronteraArt70ViabilidadInterconexion"] }
  , { unidadId := "art-71", categoria := .regla_determinista
    , resumen := "Separación de cuentas, fijación de cargos (incluido valor cero) y carga de prueba de costos sobre el prestador.", funcionesAsociadas := ["resolucionInterconexionEnPlazoArt73"] }
  , { unidadId := "art-72", categoria := .regla_determinista
    , resumen := "Negociación escrita de interconexión o acceso dentro de 60 días hábiles desde la solicitud.", funcionesAsociadas := ["negociacionInterconexionEnPlazoArt72"] }
  , { unidadId := "art-73", categoria := .regla_determinista
    , resumen := "Intervención de ARCOTEL vencido el plazo de negociación, con resolución en 45 días hábiles y orden inmediata cautelar.", funcionesAsociadas := ["resolucionInterconexionEnPlazoArt73"] }
  , { unidadId := "art-74", categoria := .regla_determinista
    , resumen := "Aprobación de acuerdos de interconexión en 20 días hábiles con silencio administrativo positivo en lo conforme a ley.", funcionesAsociadas := ["evaluarAcuerdoInterconexionArt74"] }
  , { unidadId := "art-75", categoria := .regla_derrotable
    , resumen := "Prohibición absoluta de desconexión o degradación sin autorización previa de ARCOTEL y salvaguardia de usuarios.", funcionesAsociadas := ["desconexionInterconexionValidaArt75"] }
  , { unidadId := "art-76", categoria := .regla_determinista
    , resumen := "Deber de preservación de seguridad de redes, secreto de comunicaciones e información de riesgos a usuarios.", funcionesAsociadas := ["interceptacionLegalValidaArt77"] }
  , { unidadId := "art-77", categoria := .regla_derrotable
    , resumen := "Interceptación únicamente con orden expresa de Juez competente en investigación penal o seguridad pública.", funcionesAsociadas := ["interceptacionLegalValidaArt77"] }
  , { unidadId := "art-78", categoria := .regla_determinista
    , resumen := "Medidas de seguridad de red para protección de datos personales conforme LOPDP.", funcionesAsociadas := ["usoDatosPromocionComercialValidoArt82"] }
  , { unidadId := "art-79", categoria := .regla_determinista
    , resumen := "Deber de informar riesgos particulares de seguridad de red pública a abonados y usuarios.", funcionesAsociadas := ["usoDatosPromocionComercialValidoArt82"] }
  , { unidadId := "art-80", categoria := .regla_derrotable
    , resumen := "Unidad marcada como (Derogado) en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLOT"] }
  , { unidadId := "art-81", categoria := .regla_determinista
    , resumen := "Derecho gratuito de exclusión e información sobre guías telefónicas conforme LOPDP.", funcionesAsociadas := ["usoDatosPromocionComercialValidoArt82"] }
  , { unidadId := "art-82", categoria := .regla_derrotable
    , resumen := "Prohibición de uso comercial o cesión de datos personales/tráfico sin consentimiento específico y revocable.", funcionesAsociadas := ["usoDatosPromocionComercialValidoArt82"] }
  , { unidadId := "art-83", categoria := .regla_determinista
    , resumen := "Minimización y destrucción inmediata de soportes de contenido en controles técnicos en coordinación con Autoridad de Datos.", funcionesAsociadas := ["interceptacionLegalValidaArt77"] }
  , { unidadId := "art-84", categoria := .regla_derrotable
    , resumen := "Unidad marcada como (Derogado) en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLOT"] }
  , { unidadId := "art-85", categoria := .regla_determinista
    , resumen := "Instrucciones vinculantes y auditorías de seguridad a costo del prestador dispuestas por ARCOTEL.", funcionesAsociadas := ["usoDatosPromocionComercialValidoArt82"] }
  , { unidadId := "art-86", categoria := .regla_determinista
    , resumen := "Homologación y certificación obligatoria de equipos terminales que usen espectro y se conecten a redes públicas.", funcionesAsociadas := ["equipoTerminalComercializableArt86_87"] }
  , { unidadId := "art-87", categoria := .regla_determinista
    , resumen := "Prohibición de comercializar o usar terminales no homologados, incompatibles, bloqueados o interferentes.", funcionesAsociadas := ["equipoTerminalComercializableArt86_87"] }
  , { unidadId := "art-88", categoria := .no_operativa
    , resumen := "Directrices programáticas del MINTEL para promover la sociedad de la información.", funcionesAsociadas := [] }
  , { unidadId := "art-88-1", categoria := .definicion
    , resumen := "Definición y 6 fines de la Sociedad de la Información y garantía de acceso universal al internet.", funcionesAsociadas := ["contribucionServicioUniversalCentavosArt92"] }
  , { unidadId := "art-89", categoria := .definicion
    , resumen := "Definición del Servicio Universal como obligación de extensión con accesibilidad, calidad y precios equitativos.", funcionesAsociadas := ["contribucionServicioUniversalCentavosArt92"] }
  , { unidadId := "art-90", categoria := .regla_determinista
    , resumen := "Elaboración del Plan de Servicio Universal por MINTEL con prioridad en zonas de menores ingresos y cobertura.", funcionesAsociadas := ["contribucionServicioUniversalCentavosArt92"] }
  , { unidadId := "art-91", categoria := .regla_determinista
    , resumen := "Planes de reducción de brecha digital financiados con la contribución del 1% del Art. 92.", funcionesAsociadas := ["contribucionServicioUniversalCentavosArt92"] }
  , { unidadId := "art-92", categoria := .regla_derrotable
    , resumen := "Contribución del 1% trimestral sobre ingresos facturados y percibidos dentro de 15 días post-trimestre (exenta radiodifusión y EP).", funcionesAsociadas := ["contribucionServicioUniversalCentavosArt92", "pagoContribucionTrimestralEnPlazoArt92"] }
  , { unidadId := "art-93", categoria := .regla_determinista
    , resumen := "Asignación directa del espectro a empresas públicas o por delegación en los casos legales.", funcionesAsociadas := ["modalidadAsignacionEspectroArt50_52"] }
  , { unidadId := "art-94", categoria := .regla_mixta
    , resumen := "9 objetivos rectores de administración del espectro radioeléctrico.", funcionesAsociadas := ["fronteraArt94ValoracionEspectro"] }
  , { unidadId := "art-95", categoria := .regla_determinista
    , resumen := "Plan Nacional de Frecuencias a cargo de ARCOTEL y sujeción obligatoria de toda asignación.", funcionesAsociadas := ["usoEspectroRequiereTituloPrevioArt18"] }
  , { unidadId := "art-96", categoria := .definicion
    , resumen := "5 categorías técnicas de uso del espectro (uso libre, bandas libres con registro, usos determinados, experimentales, reservado).", funcionesAsociadas := ["CategoriaEspectroArt96", "usoEspectroRequiereTituloPrevioArt18"] }
  , { unidadId := "art-97", categoria := .regla_determinista
    , resumen := "Plan Técnico Fundamental de Numeración bajo administración estatal.", funcionesAsociadas := ["transferenciaNumeracionPermitidaArt99"] }
  , { unidadId := "art-98", categoria := .regla_determinista
    , resumen := "Asignación de numeración sin adquisición de derechos y reasignación por interés público.", funcionesAsociadas := ["transferenciaNumeracionPermitidaArt99"] }
  , { unidadId := "art-99", categoria := .regla_determinista
    , resumen := "Prohibición absoluta a prestadores de transferir o ceder recursos de numeración asignados.", funcionesAsociadas := ["transferenciaNumeracionPermitidaArt99"] }
  , { unidadId := "art-100", categoria := .regla_determinista
    , resumen := "Obligación de garantizar portabilidad numérica sufragada por los prestadores sin afectar calidad.", funcionesAsociadas := ["portabilidadGratuitaAdmisibleArt22"] }
  , { unidadId := "art-101", categoria := .regla_determinista
    , resumen := "Ocupación de propiedad privada (acuerdo, expropiación o servidumbre), dominio público y compartición de infraestructura.", funcionesAsociadas := ["negociacionServidumbreEnPlazoArt106"] }
  , { unidadId := "art-102", categoria := .regla_determinista
    , resumen := "Declaratoria de utilidad pública y expropiación por ARCOTEL para redes de telecomunicaciones.", funcionesAsociadas := ["negociacionServidumbreEnPlazoArt106"] }
  , { unidadId := "art-103", categoria := .regla_determinista
    , resumen := "Requisitos documentales habilitantes para la declaratoria de expropiación.", funcionesAsociadas := ["negociacionServidumbreEnPlazoArt106"] }
  , { unidadId := "art-104", categoria := .regla_determinista
    , resumen := "Límites a tasas GAD en bienes privados (solo costo de trámite) y prohibición de tasas sobre espacio aéreo radioeléctrico.", funcionesAsociadas := ["negociacionServidumbreEnPlazoArt106"] }
  , { unidadId := "art-105", categoria := .regla_determinista
    , resumen := "Obligación de permitir uso compartido de infraestructura física necesaria en condiciones no discriminatorias.", funcionesAsociadas := ["negociacionServidumbreEnPlazoArt106"] }
  , { unidadId := "art-106", categoria := .regla_determinista
    , resumen := "Plazo de 30 días para negociación directa de uso compartido/servidumbre y 30 días máximo para resolución forzosa de ARCOTEL.", funcionesAsociadas := ["negociacionServidumbreEnPlazoArt106", "resolucionServidumbreEnPlazoArt106"] }
  , { unidadId := "art-107", categoria := .regla_determinista
    , resumen := "Competencia del MINTEL para gestionar posiciones orbitales ante la UIT.", funcionesAsociadas := ["formulaTarifaSatelitalValidaArt108"] }
  , { unidadId := "art-108", categoria := .regla_determinista
    , resumen := "Régimen de internet satelital: tarifa exclusiva por segmento espacial sin gravar terminales o usuarios e independencia del registro ISP.", funcionesAsociadas := ["formulaTarifaSatelitalValidaArt108"] }
  , { unidadId := "art-109", categoria := .regla_determinista
    , resumen := "Exigencia de títulos habilitantes para capacidad y comunicaciones satelitales.", funcionesAsociadas := ["formulaTarifaSatelitalValidaArt108"] }
  , { unidadId := "art-110", categoria := .regla_determinista
    , resumen := "Plazo de 1 año para instalación y operación desde la suscripción del título bajo sanción de reversión.", funcionesAsociadas := ["instalacionYOperacionEnPlazoArt110"] }
  , { unidadId := "art-111", categoria := .regla_determinista
    , resumen := "Sujeción técnica de equipos e infraestructura de radiodifusión y AVS a normativa ARCOTEL.", funcionesAsociadas := ["instalacionYOperacionEnPlazoArt110"] }
  , { unidadId := "art-112", categoria := .regla_determinista
    , resumen := "Modificaciones a títulos habilitantes que no alteren su objeto mediante acto administrativo.", funcionesAsociadas := ["transferenciaOCambioControlValidoArt44_49"] }
  , { unidadId := "art-113", categoria := .regla_determinista
    , resumen := "Obligación de compartir infraestructura para radiodifusión, TV y AVS.", funcionesAsociadas := ["negociacionServidumbreEnPlazoArt106"] }
  , { unidadId := "art-114", categoria := .regla_determinista
    , resumen := "Características técnicas de operación de radiodifusión aprobadas en adjudicación conforme LOC.", funcionesAsociadas := ["obligadoPagoTarifaRadiodifusionArt60"] }
  , { unidadId := "art-115", categoria := .regla_determinista
    , resumen := "Clasificación de estaciones de radiodifusión y TV abierta conforme la Ley Orgánica de Comunicación.", funcionesAsociadas := ["obligadoPagoTarifaRadiodifusionArt60"] }
  , { unidadId := "art-116", categoria := .regla_derrotable
    , resumen := "Ámbito sancionador y prohibición de doble sanción con LORCPM (prevalece autoridad que previene).", funcionesAsociadas := ["potestadSancionadoraPrescritaArt116_1"] }
  , { unidadId := "art-116-1", categoria := .regla_determinista
    , resumen := "Prescripción de potestad sancionadora: 1 año (1a/2a clase), 3 años (3a clase) y 5 años (4a clase).", funcionesAsociadas := ["potestadSancionadoraPrescritaArt116_1"] }
  , { unidadId := "art-117", categoria := .regla_determinista
    , resumen := "Tipificación de infracciones de 1a clase (no habilitados y habilitados), incluido plazo de 30 días hábiles para informar cambios de interconexión.", funcionesAsociadas := ["avisoCambiosInterconexionEnPlazoArt117", "multaPorcentajeEnRangoArt121"] }
  , { unidadId := "art-118", categoria := .regla_determinista
    , resumen := "Infracciones de 2a clase: suspensión radiodifusión > 8 días, inicio operaciones > 1 año y reincidencia de 1a clase dentro de 6 meses.", funcionesAsociadas := ["configuraReincidenciaArt118", "suspensionRadiodifusionEs2aClaseArt118"] }
  , { unidadId := "art-119", categoria := .regla_determinista
    , resumen := "Infracciones de 3a clase: uso clandestino de frecuencias, sobrecobro sobre topes, interrupción deliberada y reincidencia de 2a clase en 6 meses.", funcionesAsociadas := ["configuraReincidenciaArt118", "multaPorcentajeEnRangoArt121"] }
  , { unidadId := "art-120", categoria := .regla_determinista
    , resumen := "Infracciones de 4a clase: cesión prohibida, cambio de control sin autorización, mora > 3 meses, suspensión radiodifusión > 90 días y reincidencia 3a en 6 meses.", funcionesAsociadas := ["suspensionRadiodifusionEs4aClaseArt120", "moraEs4aClaseArt120"] }
  , { unidadId := "art-121", categoria := .regla_determinista
    , resumen := "Escala porcentual de multas: 0,001%-0,03% (1a), 0,031%-0,07% (2a), 0,071%-0,1% (3a), revocatoria o 1% por reincidencia (4a).", funcionesAsociadas := ["multaPorcentajeEnRangoArt121", "sancionAplicableArt121", "montoMultaCentavosArt121"] }
  , { unidadId := "art-122", categoria := .regla_derrotable
    , resumen := "Monto de referencia por IR y escala supletoria SBU (hasta 100, 101-300, 301-1500, 1501-2000) con reducción al 5% para registro/radiodifusión/AVS.", funcionesAsociadas := ["rangoSbuFallbackValidoArt122", "multaFallbackCentavosArt122"] }
  , { unidadId := "art-123", categoria := .regla_determinista
    , resumen := "Ingreso de multas al PGE y derecho de repetición obligatorio de empresas públicas contra servidores responsables.", funcionesAsociadas := ["montoMultaCentavosArt121"] }
  , { unidadId := "art-124", categoria := .regla_determinista
    , resumen := "Clausura policial inmediata de estaciones de radiodifusión, TV y AVS que operen sin habilitación.", funcionesAsociadas := ["habilitadoSolicitarNuevoTituloArt139"] }
  , { unidadId := "art-125", categoria := .regla_determinista
    , resumen := "Competencia sancionadora exclusiva de ARCOTEL y nulidad de estipulaciones contractuales que alteren el procedimiento.", funcionesAsociadas := ["potestadSancionadoraPrescritaArt116_1"] }
  , { unidadId := "art-126", categoria := .regla_derrotable
    , resumen := "Unidad marcada como (Derogado) en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLOT"] }
  , { unidadId := "art-127", categoria := .regla_derrotable
    , resumen := "Unidad marcada como (Derogado) en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLOT"] }
  , { unidadId := "art-128", categoria := .regla_derrotable
    , resumen := "Unidad marcada como (Derogado) en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLOT"] }
  , { unidadId := "art-129", categoria := .regla_derrotable
    , resumen := "Unidad marcada como (Derogado) en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLOT"] }
  , { unidadId := "art-130", categoria := .regla_derrotable
    , resumen := "4 circunstancias atenuantes (incl. 9 meses sin sanción previa) y facultad de abstención sancionatoria solo en 1a y 2a clase.", funcionesAsociadas := ["cumpleAtenuante1Art130", "puedeAbstenerseDeSancionarArt130"] }
  , { unidadId := "art-131", categoria := .regla_mixta
    , resumen := "3 circunstancias agravantes (obstaculización, beneficio económico, conducta continuada).", funcionesAsociadas := ["fronteraArt131GraduacionAgravantes"] }
  , { unidadId := "art-132", categoria := .regla_determinista
    , resumen := "Fuerza ejecutiva inmediata, no suspensión por recursos, coactiva, ejecución subsidiaria y reparación a usuarios.", funcionesAsociadas := ["montoMultaCentavosArt121"] }
  , { unidadId := "art-133", categoria := .regla_determinista
    , resumen := "Medidas preventivas y caducidad a los 15 días hábiles si no se inicia el procedimiento sancionador.", funcionesAsociadas := ["medidaPreventivaCaducadaArt133"] }
  , { unidadId := "art-134", categoria := .regla_derrotable
    , resumen := "Unidad marcada como (Derogado) en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLOT"] }
  , { unidadId := "art-135", categoria := .regla_derrotable
    , resumen := "Unidad marcada como (Derogado) en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLOT"] }
  , { unidadId := "art-136", categoria := .regla_determinista
    , resumen := "Intervención del título habilitante en procedimientos de cuarta clase o revocatoria para garantizar continuidad.", funcionesAsociadas := ["sancionAplicableArt121"] }
  , { unidadId := "art-137", categoria := .regla_determinista
    , resumen := "Designación de interventor y transición hacia remediación o revocatoria.", funcionesAsociadas := ["sancionAplicableArt121"] }
  , { unidadId := "art-138", categoria := .regla_determinista
    , resumen := "Reversión de activos afectos en revocatoria como título traslativo de dominio y valoración contable IR.", funcionesAsociadas := ["habilitadoSolicitarNuevoTituloArt139"] }
  , { unidadId := "art-139", categoria := .regla_determinista
    , resumen := "Inhabilitación permanente para solicitar u obtener nuevos títulos tras sanción de revocatoria de 4a clase.", funcionesAsociadas := ["habilitadoSolicitarNuevoTituloArt139"] }
  , { unidadId := "art-140", categoria := .regla_determinista
    , resumen := "Rectoría política del MINTEL vinculante para sector público y privado.", funcionesAsociadas := ["integracionDirectorioValidaArt145"] }
  , { unidadId := "art-141", categoria := .regla_determinista
    , resumen := "11 atribuciones del órgano rector sectorial (UIT, políticas, Plan Servicio Universal, posiciones orbitales).", funcionesAsociadas := ["integracionDirectorioValidaArt145"] }
  , { unidadId := "art-142", categoria := .regla_determinista
    , resumen := "Creación y naturaleza jurídica de ARCOTEL como ente autónomo adscrito al MINTEL.", funcionesAsociadas := ["integracionDirectorioValidaArt145"] }
  , { unidadId := "art-143", categoria := .regla_derrotable
    , resumen := "Sede en Quito y desconcentración administrativa con prohibición de desconcentrar competencias normativas.", funcionesAsociadas := ["integracionDirectorioValidaArt145"] }
  , { unidadId := "art-144", categoria := .regla_determinista
    , resumen := "32 atribuciones de ARCOTEL en regulación, control, títulos, registro, tarifas, homologación y coactiva.", funcionesAsociadas := ["integracionDirectorioValidaArt145"] }
  , { unidadId := "art-145", categoria := .regla_determinista
    , resumen := "Directorio de ARCOTEL de 3 miembros, voto dirimente, requisitos de idoneidad y sesión ordinaria mensual.", funcionesAsociadas := ["integracionDirectorioValidaArt145"] }
  , { unidadId := "art-146", categoria := .regla_determinista
    , resumen := "10 atribuciones del Directorio de ARCOTEL.", funcionesAsociadas := ["integracionDirectorioValidaArt145"] }
  , { unidadId := "art-147", categoria := .regla_determinista
    , resumen := "Competencia residual plena del Director Ejecutivo de ARCOTEL.", funcionesAsociadas := ["integracionDirectorioValidaArt145"] }
  , { unidadId := "art-148", categoria := .regla_determinista
    , resumen := "16 atribuciones específicas del Director Ejecutivo de ARCOTEL.", funcionesAsociadas := ["integracionDirectorioValidaArt145"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista
    , resumen := "Procedimiento obligatorio de consulta pública no vinculante previo a actos normativos de ARCOTEL.", funcionesAsociadas := ["adecuacionNormativaEnPlazoDT4_5_8"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista
    , resumen := "Consejo Consultivo de 5 miembros con período de 2 años y recomendaciones no vinculantes.", funcionesAsociadas := ["consejoConsultivoValidoDG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista
    , resumen := "Destino al PGE de ingresos y saldos remanentes de recargas no reclamados dentro de 90 días al concluir contrato.", funcionesAsociadas := ["saldoRecargaTransfierePGE_DG3"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista
    , resumen := "Obligación de prever ductos y cámaras de soterramiento en todo proyecto vial, urbano y de vivienda.", funcionesAsociadas := ["redRequiereTituloHabilitanteArt11"] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista
    , resumen := "Exención de tarifas de asignación y uso de espectro para emergencias y fines humanitarios.", funcionesAsociadas := ["espectroExentoEmergenciaDG5"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista
    , resumen := "Ultraactividad de títulos anteriores hasta su vencimiento con prevalencia normativa de la LOT.", funcionesAsociadas := ["duracionTituloGeneralValidaArt43"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista
    , resumen := "Trámite de solicitudes en curso bajo procedimiento previo con contenidos ajustados a la LOT.", funcionesAsociadas := ["procedeSilencioPositivoTituloArt40"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista
    , resumen := "Juzgamientos administrativos previos tramitados y sancionados bajo norma anterior.", funcionesAsociadas := ["potestadSancionadoraPrescritaArt116_1"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista
    , resumen := "Plazo de 180 días al Presidente para expedir el Reglamento General.", funcionesAsociadas := ["adecuacionNormativaEnPlazoDT4_5_8"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista
    , resumen := "Plazo de 180 días a ARCOTEL para adecuar normativa secundaria CONATEL/CONARTEL.", funcionesAsociadas := ["adecuacionNormativaEnPlazoDT4_5_8"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista
    , resumen := "Estructura temporal de ARCOTEL y subrogación provisional del Director Ejecutivo por el Ministro.", funcionesAsociadas := ["integracionDirectorioValidaArt145"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista
    , resumen := "Subrogación de talento humano y evaluación en 180 días hábiles.", funcionesAsociadas := ["evaluacionTalentoHumanoEnPlazoDT7"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista
    , resumen := "Plazo de hasta 180 días para transformación societaria de personas naturales titulares de AVS.", funcionesAsociadas := ["adecuacionNormativaEnPlazoDT4_5_8"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista
    , resumen := "Plazo de 90 días para transferencia al Estado de valores sancionados por redondeo al minuto superior.", funcionesAsociadas := ["transferenciaRedondeoEnPlazoDT9"] }
  , { unidadId := "disposicion-transitoria-innum-1", categoria := .regla_derrotable
    , resumen := "Unidad marcada como (Derogada) en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLOT"] }
  , { unidadId := "disposicion-derogatoria-primera", categoria := .no_operativa
    , resumen := "Derogatoria expresa de la Ley Especial de Telecomunicaciones, Ley de Radiodifusión y Televisión y reglamentos.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-segunda", categoria := .no_operativa
    , resumen := "Derogatoria del Mandato Constituyente No. 10 y su ley reformatoria.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-primera", categoria := .no_operativa
    , resumen := "Supresión de SUPERTEL, CONATEL y SENATEL y subrogación de activos, pasivos y contratos a ARCOTEL.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-segunda", categoria := .no_operativa
    , resumen := "Cesación de funciones del Superintendente y Secretario Nacional de Telecomunicaciones.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-tercera", categoria := .regla_determinista
    , resumen := "Asunción de representación UIT por el MINTEL con asesoramiento técnico de ARCOTEL.", funcionesAsociadas := ["integracionDirectorioValidaArt145"] }
  , { unidadId := "disposicion-final-cuarta", categoria := .regla_determinista
    , resumen := "Subrogación de competencias de firma electrónica y comercio electrónico en ARCOTEL.", funcionesAsociadas := ["integracionDirectorioValidaArt145"] }
  , { unidadId := "disposicion-final-quinta", categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley desde su publicación en el Registro Oficial.", funcionesAsociadas := ["leyVigenteDesdeRODF5"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_preponderancia_art33_estrictamente_mayor_50pct :
    ∀ (p : PuntosBase),
      esOperadorPreponderanteArt33 p = true →
      p.valor > 5000 := by
  intro p h
  unfold esOperadorPreponderanteArt33 umbralPreponderanciaBpsArt33 at h
  simp only [decide_eq_true_eq] at h
  exact h

theorem thm_empresa_publica_exenta_contribucion_art92 :
    ∀ (ing : CentavosUSD) (rad : Bool),
      contribucionServicioUniversalCentavosArt92 ing rad true = ⟨0⟩ := by
  intro ing rad
  unfold contribucionServicioUniversalCentavosArt92
  simp

theorem thm_contribucion_art92_monotona_ingresos :
    ∀ (i1 i2 : CentavosUSD),
      i1.valor ≤ i2.valor →
      (contribucionServicioUniversalCentavosArt92 i1 false false).valor ≤
      (contribucionServicioUniversalCentavosArt92 i2 false false).valor := by
  intro i1 i2 h
  unfold contribucionServicioUniversalCentavosArt92
  simp only [Bool.or_self, Bool.false_eq_true, ↓reduceIte]
  exact aplicarPuntosBase_monotono i1.valor i2.valor contribucionServicioUniversalBpsArt92 h

theorem thm_abstencion_sancion_prohibida_3a_4a_art130 :
    ∀ (c : ClaseInfraccionArt117) (a1 a3 a4 : Bool),
      (c = .terceraClase ∨ c = .cuartaClase) →
      puedeAbstenerseDeSancionarArt130 c a1 a3 a4 = false := by
  intro c a1 a3 a4 hc
  rcases hc with rfl | rfl <;> rfl

theorem thm_multa_art121_acotada_monto_referencia :
    ∀ (monto : CentavosUSD) (c : ClaseInfraccionArt117) (cm : CienMilesimas),
      multaPorcentajeEnRangoArt121 c cm = true →
      (montoMultaCentavosArt121 monto cm).valor ≤ monto.valor / 100 := by
  intro monto c cm hr
  unfold montoMultaCentavosArt121 aplicarCienMilesimas
  have hcm : cm.valor ≤ 1000 := by
    cases c with
    | primeraClase =>
      unfold multaPorcentajeEnRangoArt121 multaMin1aCmArt121 multaMax1aCmArt121 at hr
      simp only [decide_eq_true_eq, Bool.and_eq_true] at hr
      omega
    | segundaClase =>
      unfold multaPorcentajeEnRangoArt121 multaMin2aCmArt121 multaMax2aCmArt121 at hr
      simp only [decide_eq_true_eq, Bool.and_eq_true] at hr
      omega
    | terceraClase =>
      unfold multaPorcentajeEnRangoArt121 multaMin3aCmArt121 multaMax3aCmArt121 at hr
      simp only [decide_eq_true_eq, Bool.and_eq_true] at hr
      omega
    | cuartaClase =>
      unfold multaPorcentajeEnRangoArt121 multaReincidencia4aCmArt121 at hr
      simp only [decide_eq_true_eq, beq_iff_eq] at hr
      omega
  have h1 : monto.valor * cm.valor ≤ monto.valor * 1000 := Nat.mul_le_mul_left monto.valor hcm
  have h2 : (monto.valor * cm.valor) / 100000 ≤ (monto.valor * 1000) / 100000 :=
    Nat.div_le_div_right h1
  have h3 : (monto.valor * 1000) / 100000 = monto.valor / 100 := by
    rw [show (100000 : Nat) = 100 * 1000 from rfl]
    exact Nat.mul_div_mul_right monto.valor 100 (by omega)
  dsimp
  omega

theorem thm_prescripcion_monotona_art116_1 :
    ∀ (a1 a2 : Anios) (c : ClaseInfraccionArt117),
      a1.valor ≤ a2.valor →
      potestadSancionadoraPrescritaArt116_1 c a1 = true →
      potestadSancionadoraPrescritaArt116_1 c a2 = true := by
  intro a1 a2 c h12 hp
  unfold potestadSancionadoraPrescritaArt116_1 at hp ⊢
  simp only [decide_eq_true_eq] at hp ⊢
  omega

theorem thm_silencio_interconexion_opuesto_titulo_art40_vs_art74 :
    ∀ (d : Dias),
      d.valor > 20 →
      procedeSilencioPositivoTituloArt40 = false ∧
      evaluarAcuerdoInterconexionArt74 d false false = .aprobadoPorSilencioPositivo := by
  intro d hd
  constructor
  · rfl
  · unfold evaluarAcuerdoInterconexionArt74 plazoAprobacionAcuerdoInterconexionDiasHabilesArt74
    simp only [Bool.false_eq_true, ↓reduceIte]
    have hgt : decide (d.valor > 20) = true := by simp [hd]
    rw [hgt]
    rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Derogaciones y ámbito
    estadoUnidadEnCorpusLOT "art-34" = .derogadoActoDocumentado ∧
    estadoUnidadEnCorpusLOT "art-1" = .vigente ∧
    dentroAmbitoLOTArt2 false true = true ∧
    dentroAmbitoLOTArt2 true true = false ∧
    controlDefensaNacionalVigenteArt8 true false = true ∧
    redRequiereTituloHabilitanteArt11 .publica false = true ∧
    redComunitariaAdmisibleArt13_1 true true true = true ∧
    modalidadDelegacionAdmisibleArt14 .economiaPopularSolidaria = true ∧
    redInternaExentaTituloArt17 true true true true = true ∧
    redInternaExentaTituloArt17 true true true false = false ∧
    usoEspectroRequiereTituloPrevioArt18 .usoLibre = false ∧
    usoEspectroRequiereTituloPrevioArt18 .usosDeterminados = true ∧
    -- Art. 22 & 24: portabilidades (1/2/3), preaviso (14/15/16), retención (11/12/13)
    portabilidadGratuitaAdmisibleArt22 1 = true ∧
    portabilidadGratuitaAdmisibleArt22 2 = true ∧
    portabilidadGratuitaAdmisibleArt22 3 = false ∧
    terminacionUnilateralSinMultaArt22 ⟨14⟩ = false ∧
    terminacionUnilateralSinMultaArt22 ⟨15⟩ = true ∧
    terminacionUnilateralSinMultaArt22 ⟨16⟩ = true ∧
    tasacionValidaSinRedondeoArt22 false true = true ∧
    bloqueoInternetAdmisibleArt22 true false = true ∧
    conservacionRegistrosEnPlazoArt24 ⟨11⟩ false = true ∧
    conservacionRegistrosEnPlazoArt24 ⟨12⟩ false = true ∧
    conservacionRegistrosEnPlazoArt24 ⟨13⟩ false = false ∧
    suspensionServicioPorMoraValidaArt25 true true false = true ∧
    -- Art. 31 & 33: revisión mercados 2 años (1/2/3), preponderancia > 5000 bps (4999/5000/5001)
    revisionMercadosEnPlazoArt31 ⟨1⟩ = true ∧
    revisionMercadosEnPlazoArt31 ⟨2⟩ = true ∧
    revisionMercadosEnPlazoArt31 ⟨3⟩ = false ∧
    esOperadorPreponderanteArt33 ⟨4999⟩ = false ∧
    esOperadorPreponderanteArt33 ⟨5000⟩ = false ∧
    esOperadorPreponderanteArt33 ⟨5001⟩ = true ∧
    -- Art. 37..49: registro 20d (19/20/21), duración 20a (19/20/21), mora rad 3m (2/3/4)
    tituloCorrespondienteArt37 false .audioYVideoPorSuscripcion = .permisoAVS ∧
    exoneradoPagoEconomicoEmpresaPublicaArt39 true = true ∧
    procedeSilencioPositivoTituloArt40 = false ∧
    tramiteRegistroEnTerminoArt41 ⟨19⟩ = true ∧
    tramiteRegistroEnTerminoArt41 ⟨20⟩ = true ∧
    tramiteRegistroEnTerminoArt41 ⟨21⟩ = false ∧
    duracionTituloGeneralValidaArt43 ⟨19⟩ = true ∧
    duracionTituloGeneralValidaArt43 ⟨20⟩ = true ∧
    duracionTituloGeneralValidaArt43 ⟨21⟩ = false ∧
    transferenciaOCambioControlValidoArt44_49 true = true ∧
    extingueTituloGeneralArt46 .mutuoAcuerdoORenunciaAprobada true = true ∧
    terminaTituloRadiodifusionPorMoraArt47 ⟨2⟩ = false ∧
    terminaTituloRadiodifusionPorMoraArt47 ⟨3⟩ = true ∧
    terminaTituloRadiodifusionPorMoraArt47 ⟨4⟩ = true := by
  decide

example :
    -- Art. 50..65: espectro sin servicio 5a (4/5/6), notificación tarifas 48h (47/48/49)
    modalidadAsignacionEspectroArt50_52 false true false false = .adjudicacionDirecta ∧
    duracionEspectroNoAsociadoValidaArt56 ⟨4⟩ = false ∧
    duracionEspectroNoAsociadoValidaArt56 ⟨5⟩ = true ∧
    duracionEspectroNoAsociadoValidaArt56 ⟨6⟩ = false ∧
    procedeIndemnizacionReasignacionArt58 false true = true ∧
    procedeIndemnizacionReasignacionArt58 true true = false ∧
    obligadoPagoTarifaRadiodifusionArt60 .radiodifusionSenalAbiertaPublica = false ∧
    obligadoPagoTarifaRadiodifusionArt60 .radiodifusionSenalAbiertaComunitaria = true ∧
    tarifaDentroTopeArt63 ⟨50⟩ ⟨50⟩ = true ∧
    tarifaNotificadaEnPlazoArt65 ⟨47⟩ = false ∧
    tarifaNotificadaEnPlazoArt65 ⟨48⟩ = true ∧
    tarifaNotificadaEnPlazoArt65 ⟨49⟩ = true ∧
    -- Art. 72..75: interconexión 60d (59/60/61), 45d (44/45/46), 20d silencio (19/20/21)
    negociacionInterconexionEnPlazoArt72 ⟨59⟩ = true ∧
    negociacionInterconexionEnPlazoArt72 ⟨60⟩ = true ∧
    negociacionInterconexionEnPlazoArt72 ⟨61⟩ = false ∧
    resolucionInterconexionEnPlazoArt73 ⟨44⟩ = true ∧
    resolucionInterconexionEnPlazoArt73 ⟨45⟩ = true ∧
    resolucionInterconexionEnPlazoArt73 ⟨46⟩ = false ∧
    evaluarAcuerdoInterconexionArt74 ⟨19⟩ false false = .enRevisionEnTermino ∧
    evaluarAcuerdoInterconexionArt74 ⟨20⟩ false false = .enRevisionEnTermino ∧
    evaluarAcuerdoInterconexionArt74 ⟨21⟩ false false = .aprobadoPorSilencioPositivo ∧
    desconexionInterconexionValidaArt75 true true = true ∧
    -- Art. 77..110: seguridad, 1% (9999/10000), 15d (14/15/16), servidumbre 30d (29/30/31), inst 1a (1/2)
    interceptacionLegalValidaArt77 true true = true ∧
    usoDatosPromocionComercialValidoArt82 true = true ∧
    equipoTerminalComercializableArt86_87 true true true = true ∧
    contribucionServicioUniversalCentavosArt92 ⟨9999⟩ false false = ⟨99⟩ ∧
    contribucionServicioUniversalCentavosArt92 ⟨10000⟩ false false = ⟨100⟩ ∧
    pagoContribucionTrimestralEnPlazoArt92 ⟨14⟩ = true ∧
    pagoContribucionTrimestralEnPlazoArt92 ⟨15⟩ = true ∧
    pagoContribucionTrimestralEnPlazoArt92 ⟨16⟩ = false ∧
    transferenciaNumeracionPermitidaArt99 = false ∧
    negociacionServidumbreEnPlazoArt106 ⟨29⟩ = true ∧
    negociacionServidumbreEnPlazoArt106 ⟨30⟩ = true ∧
    negociacionServidumbreEnPlazoArt106 ⟨31⟩ = false ∧
    resolucionServidumbreEnPlazoArt106 ⟨29⟩ = true ∧
    resolucionServidumbreEnPlazoArt106 ⟨30⟩ = true ∧
    resolucionServidumbreEnPlazoArt106 ⟨31⟩ = false ∧
    formulaTarifaSatelitalValidaArt108 false true = true ∧
    instalacionYOperacionEnPlazoArt110 ⟨1⟩ = true ∧
    instalacionYOperacionEnPlazoArt110 ⟨2⟩ = false := by
  decide

example :
    -- Art. 116-1..120: prescripción (1a, 3a, 5a), aviso 30d, susp 8d/90d, reincidencia 6m, mora 3m
    potestadSancionadoraPrescritaArt116_1 .primeraClase ⟨1⟩ = true ∧
    potestadSancionadoraPrescritaArt116_1 .terceraClase ⟨2⟩ = false ∧
    potestadSancionadoraPrescritaArt116_1 .terceraClase ⟨3⟩ = true ∧
    potestadSancionadoraPrescritaArt116_1 .terceraClase ⟨4⟩ = true ∧
    potestadSancionadoraPrescritaArt116_1 .cuartaClase ⟨4⟩ = false ∧
    potestadSancionadoraPrescritaArt116_1 .cuartaClase ⟨5⟩ = true ∧
    potestadSancionadoraPrescritaArt116_1 .cuartaClase ⟨6⟩ = true ∧
    avisoCambiosInterconexionEnPlazoArt117 ⟨29⟩ = true ∧
    avisoCambiosInterconexionEnPlazoArt117 ⟨30⟩ = true ∧
    avisoCambiosInterconexionEnPlazoArt117 ⟨31⟩ = false ∧
    configuraReincidenciaArt118 ⟨5⟩ = true ∧
    configuraReincidenciaArt118 ⟨6⟩ = true ∧
    configuraReincidenciaArt118 ⟨7⟩ = false ∧
    suspensionRadiodifusionEs2aClaseArt118 ⟨8⟩ = false ∧
    suspensionRadiodifusionEs2aClaseArt118 ⟨9⟩ = true ∧
    suspensionRadiodifusionEs2aClaseArt118 ⟨90⟩ = true ∧
    suspensionRadiodifusionEs4aClaseArt120 ⟨89⟩ = false ∧
    suspensionRadiodifusionEs4aClaseArt120 ⟨90⟩ = false ∧
    suspensionRadiodifusionEs4aClaseArt120 ⟨91⟩ = true ∧
    moraEs4aClaseArt120 ⟨2⟩ = false ∧
    moraEs4aClaseArt120 ⟨3⟩ = false ∧
    moraEs4aClaseArt120 ⟨4⟩ = true ∧
    -- Art. 121: cienmilésimas (1/30/31/70/71/100/1000)
    multaPorcentajeEnRangoArt121 .primeraClase ⟨1⟩ = true ∧
    multaPorcentajeEnRangoArt121 .primeraClase ⟨2⟩ = true ∧
    multaPorcentajeEnRangoArt121 .primeraClase ⟨30⟩ = true ∧
    multaPorcentajeEnRangoArt121 .primeraClase ⟨31⟩ = false ∧
    multaPorcentajeEnRangoArt121 .segundaClase ⟨30⟩ = false ∧
    multaPorcentajeEnRangoArt121 .segundaClase ⟨31⟩ = true ∧
    multaPorcentajeEnRangoArt121 .segundaClase ⟨70⟩ = true ∧
    multaPorcentajeEnRangoArt121 .segundaClase ⟨71⟩ = false ∧
    multaPorcentajeEnRangoArt121 .terceraClase ⟨70⟩ = false ∧
    multaPorcentajeEnRangoArt121 .terceraClase ⟨71⟩ = true ∧
    multaPorcentajeEnRangoArt121 .terceraClase ⟨100⟩ = true ∧
    multaPorcentajeEnRangoArt121 .terceraClase ⟨101⟩ = false ∧
    multaPorcentajeEnRangoArt121 .cuartaClase ⟨999⟩ = false ∧
    multaPorcentajeEnRangoArt121 .cuartaClase ⟨1000⟩ = true ∧
    multaPorcentajeEnRangoArt121 .cuartaClase ⟨1001⟩ = false ∧
    sancionAplicableArt121 .cuartaClase true ⟨1000⟩ = .multaPorcentual ⟨1000⟩ ∧
    montoMultaCentavosArt121 ⟨100000⟩ ⟨1⟩ = ⟨1⟩ ∧
    -- Art. 122: SBU (1..100, 101..300, 301..1500, 1501..2000) y 5% (500 bps)
    rangoSbuFallbackValidoArt122 .primeraClase ⟨1⟩ = true ∧
    rangoSbuFallbackValidoArt122 .primeraClase ⟨100⟩ = true ∧
    rangoSbuFallbackValidoArt122 .primeraClase ⟨101⟩ = false ∧
    rangoSbuFallbackValidoArt122 .segundaClase ⟨100⟩ = false ∧
    rangoSbuFallbackValidoArt122 .segundaClase ⟨101⟩ = true ∧
    rangoSbuFallbackValidoArt122 .segundaClase ⟨300⟩ = true ∧
    rangoSbuFallbackValidoArt122 .segundaClase ⟨301⟩ = false ∧
    rangoSbuFallbackValidoArt122 .terceraClase ⟨300⟩ = false ∧
    rangoSbuFallbackValidoArt122 .terceraClase ⟨301⟩ = true ∧
    rangoSbuFallbackValidoArt122 .terceraClase ⟨1500⟩ = true ∧
    rangoSbuFallbackValidoArt122 .terceraClase ⟨1501⟩ = false ∧
    rangoSbuFallbackValidoArt122 .cuartaClase ⟨1500⟩ = false ∧
    rangoSbuFallbackValidoArt122 .cuartaClase ⟨1501⟩ = true ∧
    rangoSbuFallbackValidoArt122 .cuartaClase ⟨2000⟩ = true ∧
    rangoSbuFallbackValidoArt122 .cuartaClase ⟨2001⟩ = false ∧
    multaFallbackCentavosArt122 ⟨100⟩ ⟨46000⟩ .registroActividades = ⟨230000⟩ ∧
    multaFallbackCentavosArt122 ⟨100⟩ ⟨46000⟩ .habilitacionGeneralConcesion = ⟨4600000⟩ := by
  decide

example :
    -- Art. 130..145 y Disposiciones
    cumpleAtenuante1Art130 ⟨8⟩ = false ∧
    cumpleAtenuante1Art130 ⟨9⟩ = true ∧
    cumpleAtenuante1Art130 ⟨10⟩ = true ∧
    medidaPreventivaCaducadaArt133 ⟨14⟩ false = false ∧
    medidaPreventivaCaducadaArt133 ⟨15⟩ false = false ∧
    medidaPreventivaCaducadaArt133 ⟨16⟩ false = true ∧
    habilitadoSolicitarNuevoTituloArt139 false = true ∧
    integracionDirectorioValidaArt145 2 1 = false ∧
    integracionDirectorioValidaArt145 3 1 = true ∧
    integracionDirectorioValidaArt145 4 1 = false ∧
    integracionDirectorioValidaArt145 3 0 = false ∧
    consejoConsultivoValidoDG2 4 ⟨2⟩ = false ∧
    consejoConsultivoValidoDG2 5 ⟨2⟩ = true ∧
    consejoConsultivoValidoDG2 6 ⟨2⟩ = false ∧
    consejoConsultivoValidoDG2 5 ⟨3⟩ = false ∧
    saldoRecargaTransfierePGE_DG3 true false ⟨89⟩ = false ∧
    saldoRecargaTransfierePGE_DG3 true false ⟨90⟩ = false ∧
    saldoRecargaTransfierePGE_DG3 true false ⟨91⟩ = true ∧
    espectroExentoEmergenciaDG5 true true = true ∧
    adecuacionNormativaEnPlazoDT4_5_8 ⟨179⟩ = true ∧
    adecuacionNormativaEnPlazoDT4_5_8 ⟨180⟩ = true ∧
    adecuacionNormativaEnPlazoDT4_5_8 ⟨181⟩ = false ∧
    evaluacionTalentoHumanoEnPlazoDT7 ⟨179⟩ = true ∧
    evaluacionTalentoHumanoEnPlazoDT7 ⟨180⟩ = true ∧
    evaluacionTalentoHumanoEnPlazoDT7 ⟨181⟩ = false ∧
    transferenciaRedondeoEnPlazoDT9 ⟨89⟩ = true ∧
    transferenciaRedondeoEnPlazoDT9 ⟨90⟩ = true ∧
    transferenciaRedondeoEnPlazoDT9 ⟨91⟩ = false ∧
    leyVigenteDesdeRODF5 true ⟨2015, 2, 18⟩ ⟨2015, 2, 18⟩ = true ∧
    leyVigenteDesdeRODF5 true ⟨2015, 2, 17⟩ ⟨2015, 2, 18⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_Telecomunicaciones
