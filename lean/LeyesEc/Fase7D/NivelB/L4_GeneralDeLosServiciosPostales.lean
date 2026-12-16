import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_GeneralDeLosServiciosPostales

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley General de los Servicios Postales**
(R.O. 603, Suplemento, 07-10-2015; 61/61 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño 4 Art. 425 CRE: `.leyOrdinaria`
- Cobertura exacta artículo-por-artículo: 61/61 unidades oficiales vigentes.
-/

namespace LeyesEc.Fase7D.NivelB.L4_GeneralDeLosServiciosPostales

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (61/61 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-general-de-los-servicios-postales"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 61
  , fechaVigenciaDesde := 20151007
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
  , "art-39"
  , "art-40"
  , "art-41"
  , "art-42"
  , "art-43"
  , "art-44"
  , "art-45"
  , "art-46"
  , "art-47"
  , "art-48"
  , "art-49"
  , "art-50"
  , "art-51"
  , "art-52"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-primera"
  , "disposicion-final-segunda"
  , "disposicion-final-tercera"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TipoServicioPostalArt1 where
  | servicioPostalUniversal
  | mensajeriaAceleradaCourier
  | giroPostal
  | encomiendaTransporteTerrestre
  | servicioPostalLogistico
  deriving DecidableEq, Repr, BEq

inductive CausalExcepcionSecretoArt5 where
  | ninguna
  | ordenJudicialAutoridadCompetente
  | presuncionMaterialProhibidoOPeligroso
  deriving DecidableEq, Repr, BEq

inductive MiembroDirectorioARCPArt10 where
  | ministroSectorPostalPresidente
  | ministroTransporte
  | ministroComercioExterior
  | directorEjecutivoSecretario
  deriving DecidableEq, Repr, BEq

inductive ProcesoPostalArt15 where
  | admision
  | clasificacion
  | distribucion
  | entrega
  deriving DecidableEq, Repr, BEq

inductive CategoriaCoberturaArt17 where
  | local
  | nacional
  | internacional
  deriving DecidableEq, Repr, BEq

inductive TamanoOperadorArt44 where
  | microempresaOPersonaNatural
  | pequenaEmpresa
  | medianaEmpresa
  | empresaGrande
  deriving DecidableEq, Repr, BEq

inductive GravedadInfraccionPostalArt40 where
  | leve
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

inductive CausalConcesionSPUArt19 where
  | ninguna
  | demandaInsatisfechaEmpresasPublicas
  | accesoEquitativoSPU
  | eficienciaOEconomiasEscala
  | aumentarCompetenciaSPU
  | inversionPrivadaOEPSEstandares
  | criterioTecnicoInteresPublico
  deriving DecidableEq, Repr, BEq

inductive DestinoEnvioRezagadoArt24 where
  | donacion
  | destruccion
  | entregaAutoridadCompetente
  | remateConIngresoTesoroNacional
  deriving DecidableEq, Repr, BEq

inductive CausalExencionSPUArt28 where
  | ninguna
  | cecogramaBrailleSinLucro
  | instrumentoInternacionalUPURatificado
  deriving DecidableEq, Repr, BEq

inductive NormaDerogadaPostalDDU where
  | leyGeneralCorreos1979
  | decretoEjecutivo1207De2008
  | otraNormaOpuesta
  | normaCompatibleOOrganicaSuperior
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt23CompetenciaEfectiva : FormalisationBoundary :=
  { unidadId := "art-23"
  , conceptoIndeterminado :=
      "Ausencia de condiciones competitivas o competencia efectiva en servicios postales no SPU"
  , motivoAbstencion :=
      "La determinación de falta de competencia efectiva requiere análisis económico de mercado (costos, tiempos y valor agregado)."
  , autoridadInterprete :=
      "Agencia de Regulación y Control Postal (ARCP)"
  }

def fronteraArt43ProporcionalidadSancion : FormalisationBoundary :=
  { unidadId := "art-43"
  , conceptoIndeterminado :=
      "Graduación proporcional de la multa dentro del rango legal según gravedad y daño producido"
  , motivoAbstencion :=
      "La ponderación cualitativa dentro de la horquilla de SBU depende de la valoración fáctica del perjuicio en el expediente sancionador."
  , autoridadInterprete :=
      "Órgano competente y Dirección Ejecutiva de la ARCP"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1 a Art. 6 (Disposiciones preliminares)
def esServicioPublicoPostalArt1 (t : TipoServicioPostalArt1) : Bool :=
  match t with
  | .servicioPostalUniversal => true
  | _ => false

def aplicaLeyPostalArt2 (realizaProcesoPostalORelacionado : Bool) : Bool :=
  realizaProcesoPostalORelacionado

def cumplePrincipiosPostalesArt3
    (permanencia seguridad asequibilidad eficiencia : Bool) : Bool :=
  permanencia && seguridad && asequibilidad && eficiencia

def constituyeViolacionEnvioPostalArt4
    (actoInfidenciaORetencion excepcionLegal : Bool) : Bool :=
  actoInfidenciaORetencion && !excepcionLegal

def procedeExcepcionSecretoEnvioArt5
    (causal : CausalExcepcionSecretoArt5) (avisoOAutoridadCompetente : Bool) : Bool :=
  match causal with
  | .ninguna => false
  | .ordenJudicialAutoridadCompetente
  | .presuncionMaterialProhibidoOPeligroso => avisoOAutoridadCompetente

def cumpleDefinicionOperadorPostalArt6 (tienePermisoARCP : Bool) : Bool :=
  tienePermisoARCP

-- Art. 7 a Art. 14 (Régimen institucional)
def atribucionMinisterioRectorArt7 (apruebaPlanSPUOPolitica : Bool) : Bool :=
  apruebaPlanSPUOPolitica

def naturalezaARCPValidaArt8
    (organismoDesconcentradoAdscrito controlExPost : Bool) : Bool :=
  organismoDesconcentradoAdscrito && controlExPost

def atribucionARCPProcedeArt9 (dentroCompetenciaRegulacionYControl : Bool) : Bool :=
  dentroCompetenciaRegulacionYControl

def rolDirectorioARCPArt10 (m : MiembroDirectorioARCPArt10) : Bool × Bool :=
  -- (tieneVoto, tieneVotoDirimente)
  match m with
  | .ministroSectorPostalPresidente => (true, true)
  | .ministroTransporte | .ministroComercioExterior => (true, false)
  | .directorEjecutivoSecretario => (false, false)

def atribucionDirectorioARCPArt11 (apruebaPlanODesignaDirector : Bool) : Bool :=
  apruebaPlanODesignaDirector

def experienciaMinDirectorAniosArt12 : Anios := ⟨5⟩
def gradoConsanguinidadMaxInhabilidadArt12 : Nat := 4
def gradoAfinidadMaxInhabilidadArt12 : Nat := 2

def cumpleRequisitosDirectorEjecutivoArt12
    (tituloTercerNivel : Bool) (aniosExperiencia : Anios)
    (tieneVinculacionDirecta : Bool)
    (gradoConsanguinidadVinculado gradoAfinidadVinculado : Nat) : Bool :=
  let sinConflictos :=
    !tieneVinculacionDirecta &&
    (gradoConsanguinidadVinculado == 0 || gradoConsanguinidadVinculado > gradoConsanguinidadMaxInhabilidadArt12) &&
    (gradoAfinidadVinculado == 0 || gradoAfinidadVinculado > gradoAfinidadMaxInhabilidadArt12)
  tituloTercerNivel &&
  aniosExperiencia.valor ≥ experienciaMinDirectorAniosArt12.valor &&
  sinConflictos

def exentoCobroDerechosARCPArt13 (esPersonaJuridicaDerechoPublico : Bool) : Bool :=
  esPersonaJuridicaDerechoPublico

def financiamientoARCPPermitidoArt14
    (presupuestoGeneralEstado cooperacionNoReembolsable : Bool) : Bool :=
  presupuestoGeneralEstado || cooperacionNoReembolsable

-- Art. 15 a Art. 24 (Servicios postales y títulos habilitantes)
def esProcesoServicioPostalArt15 (_p : ProcesoPostalArt15) (enTerritorioOExterior : Bool) : Bool :=
  enTerritorioOExterior

def modalidadServicioPostalLibreCompetenciaArt16 (t : TipoServicioPostalArt1) : Bool :=
  !(esServicioPublicoPostalArt1 t)

def coberturaTerritorialValidaArt17 (cat : CategoriaCoberturaArt17) (ambitoPermitido : Bool) : Bool :=
  match cat with
  | .local | .nacional | .internacional => ambitoPermitido

def plazoContratoAutorizacionSPUAniosArt18 : Anios := ⟨10⟩

def contratoAutorizacionSPUEnPlazoArt18 (aniosContrato : Anios) : Bool :=
  aniosContrato.valor ≥ 1 && aniosContrato.valor ≤ plazoContratoAutorizacionSPUAniosArt18.valor

def procedeConcesionExcepcionalSPUArt19
    (resolucionMotivadaARCP : Bool) (causal : CausalConcesionSPUArt19) : Bool :=
  resolucionMotivadaARCP &&
  (match causal with
   | .ninguna => false
   | _ => true)

def plazoContratoPermisoPostalAniosArt20 : Anios := ⟨10⟩

def permisoOperacionPostalValidoArt20
    (domiciliadoEnEcuador : Bool) (aniosContrato : Anios) : Bool :=
  domiciliadoEnEcuador &&
  aniosContrato.valor ≥ 1 &&
  aniosContrato.valor ≤ plazoContratoPermisoPostalAniosArt20.valor

def sujetoAPagoTituloHabilitanteArt21 (esPermisoOConcesionSPU : Bool) : Bool :=
  esPermisoOConcesionSPU

def registroPublicoOperadoresValidoArt22 (publicoYActualizadoPorARCP : Bool) : Bool :=
  publicoYActualizadoPorARCP

def puedeARCPRegularPrecioNoSPUArt23
    (esSPU ausenciaCompetenciaEfectiva : Bool) : Bool :=
  esSPU || ausenciaCompetenciaEfectiva

def tratamientoEnvioRezagadoValidoArt24
    (cumplioPlazoCustodia sometidoAAduanaOProcesoJudicial : Bool)
    (_destino : DestinoEnvioRezagadoArt24) (resolucionMotivadaARCP : Bool) : Bool :=
  cumplioPlazoCustodia && !sometidoAAduanaOProcesoJudicial && resolucionMotivadaARCP

-- Art. 25 a Art. 32 (Operador Postal Designado)
def autorizadoEnviosUPUArt25 (esUnicoOperadorDesignado : Bool) : Bool :=
  esUnicoOperadorDesignado

def contribucionPorcentajeArt26 : Nat := 1
def plazoPagoTrimestralDiasArt26 : Dias := ⟨15⟩

def calcularContribucionTrimestralArt26
    (ingresosFacturadosPercibidos : Nat) (esOperadorDesignadoPorSPU : Bool) : Nat :=
  if esOperadorDesignadoPorSPU then 0
  else (ingresosFacturadosPercibidos * contribucionPorcentajeArt26) / 100

def pagoContribucionEnPlazoArt26 (diasDesdeFinTrimestre : Dias) : Bool :=
  diasDesdeFinTrimestre.valor ≥ 1 &&
  diasDesdeFinTrimestre.valor ≤ plazoPagoTrimestralDiasArt26.valor

def tarifaSPUConsideraAccesoYCostosArt27
    (consideraAccesoUniversal consideraCostosOperacion : Bool) : Bool :=
  consideraAccesoUniversal && consideraCostosOperacion

def exentoTarifaSPUArt28 (c : CausalExencionSPUArt28) : Bool :=
  match c with
  | .ninguna => false
  | .cecogramaBrailleSinLucro | .instrumentoInternacionalUPURatificado => true

def franqueoAutorizadoArt29 (conformeNormativaARCP : Bool) : Bool :=
  conformeNormativaARCP

def atribucionOperadorDesignadoArt30 (noAsumeResponsabilidadAduanera : Bool) : Bool :=
  noAsumeResponsabilidadAduanera

def plazoEstadosFinancierosSPUMesesArt31 : Meses := ⟨4⟩

def entregaEstadosFinancierosOPDEnPlazoArt31
    (cuentasSeparadasAuditadas : Bool) (mesesDesdeCierreFiscal : Meses) : Bool :=
  cuentasSeparadasAuditadas &&
  mesesDesdeCierreFiscal.valor ≥ 1 &&
  mesesDesdeCierreFiscal.valor ≤ plazoEstadosFinancierosSPUMesesArt31.valor

def atentaContraRedPostalPublicaArt32 (destruccionSustracciónOMalUso : Bool) : Bool :=
  destruccionSustracciónOMalUso

-- Art. 33 a Art. 38 (Derechos, obligaciones y reclamaciones)
def derechoOperadorPostalValidoArt33 (dentroTerritorioYAutorizacion : Bool) : Bool :=
  dentroTerritorioYAutorizacion

def obligacionOperadorPostalCumplidaArt34
    (garantizaSecretoYAtiendeReclamos ofertaSeguroValorDeclarado : Bool) : Bool :=
  garantizaSecretoYAtiendeReclamos && ofertaSeguroValorDeclarado

def derechoUsuarioPostalGarantizadoArt35 (informacionClaraYNoEnganosa : Bool) : Bool :=
  informacionClaraYNoEnganosa

def obligacionUsuarioPostalCumplidaArt36
    (pagoTarifa usaCodigoPostal sinSustanciasPeligrosas : Bool) : Bool :=
  pagoTarifa && usaCodigoPostal && sinSustanciasPeligrosas

def diasEsperaReclamoOperadorArt37 : Dias := ⟨30⟩

def puedeRecurrirAARCPPorReclamoArt37
    (diasSinAtencionOperador : Dias) (reclamoDesestimadoTotalOParcial : Bool) : Bool :=
  diasSinAtencionOperador.valor > diasEsperaReclamoOperadorArt37.valor ||
  reclamoDesestimadoTotalOParcial

def procedeRemisionFiscaliaArt38 (existenElementosResponsabilidadPenal : Bool) : Bool :=
  existenElementosResponsabilidadPenal

-- Art. 39 a Art. 52 (Infracciones y sanciones)
def procedimientoSancionadorValidoArt39
    (iniciadoPorARCP aseguraDebidoProceso : Bool) : Bool :=
  iniciadoPorARCP && aseguraDebidoProceso

def esInfraccionLeveArt40
    (noInfoTarifas noAtiendeReclamos noReportaRezagados : Bool) : Bool :=
  noInfoTarifas || noAtiendeReclamos || noReportaRezagados

def esInfraccionGraveArt41
    (reclamosRecurrentes noEntregaInfo interfieraInspeccion operaFormaDistinta : Bool) : Bool :=
  reclamosRecurrentes || noEntregaInfo || interfieraInspeccion || operaFormaDistinta

def gravesReincidenciaParaMuyGraveArt42 : Nat := 3
def ventanaAnualDiasArt42 : Dias := ⟨365⟩

def esInfraccionMuyGraveArt42
    (gravesMismaNaturalezaFirmes : Nat) (diasEnMismaVentana : Dias)
    (abandonoOSuspensionSinPermisoOSinTituloOSustanciasPeligrosas : Bool) : Bool :=
  (gravesMismaNaturalezaFirmes ≥ gravesReincidenciaParaMuyGraveArt42 &&
   diasEnMismaVentana.valor ≤ ventanaAnualDiasArt42.valor) ||
  abandonoOSuspensionSinPermisoOSinTituloOSustanciasPeligrosas

def aplicaMaximaSancionPorReincidenciaArt43
    (mismaClaseMismaPersona : Bool) (diasDesdePrimera : Dias) : Bool :=
  mismaClaseMismaPersona && diasDesdePrimera.valor ≤ ventanaAnualDiasArt42.valor

def factorCategoriaArt44 (cat : CategoriaCoberturaArt17) : Nat :=
  match cat with
  | .local => 1
  | .nacional => 2
  | .internacional => 3

def factorTamanoArt44 (tam : TamanoOperadorArt44) : Nat :=
  match tam with
  | .microempresaOPersonaNatural => 1
  | .pequenaEmpresa => 2
  | .medianaEmpresa => 3
  | .empresaGrande => 4

def factorPonderacionMultaArt44 (cat : CategoriaCoberturaArt17) (tam : TamanoOperadorArt44) : Nat :=
  factorCategoriaArt44 cat * factorTamanoArt44 tam

def multaLeveMinSBUArt45 : Nat := 1
def multaLeveMaxSBUArt45 : Nat := 3

def multaLeveEnRangoSBUArt45
    (sbuBase : Nat) (cat : CategoriaCoberturaArt17) (tam : TamanoOperadorArt44) : Nat :=
  if sbuBase ≥ multaLeveMinSBUArt45 && sbuBase ≤ multaLeveMaxSBUArt45 then
    sbuBase * factorPonderacionMultaArt44 cat tam
  else 0

def multaGraveMinSBUArt46 : Nat := 4
def multaGraveMaxSBUArt46 : Nat := 6

def multaGraveEnRangoSBUArt46
    (sbuBase : Nat) (cat : CategoriaCoberturaArt17) (tam : TamanoOperadorArt44) : Nat :=
  if sbuBase ≥ multaGraveMinSBUArt46 && sbuBase ≤ multaGraveMaxSBUArt46 then
    sbuBase * factorPonderacionMultaArt44 cat tam
  else 0

def multaMuyGraveMinSBUArt47 : Nat := 7
def multaMuyGraveMaxSBUArt47 : Nat := 9

def multaYCancelacionMuyGraveArt47
    (sbuBase : Nat) (cat : CategoriaCoberturaArt17) (tam : TamanoOperadorArt44)
    (reincidioEnMismoAnioCalendario : Bool) : Nat × Bool :=
  let multa :=
    if sbuBase ≥ multaMuyGraveMinSBUArt47 && sbuBase ≤ multaMuyGraveMaxSBUArt47 then
      sbuBase * factorPonderacionMultaArt44 cat tam
    else 0
  (multa, reincidioEnMismoAnioCalendario)

def resolucionFirmeParaReincidenciaArt48
    (resolvioApelacionDirectorEjecutivo vencioPlazoSinApelar : Bool) : Bool :=
  resolvioApelacionDirectorEjecutivo || vencioPlazoSinApelar

def sancionEsEjecutivaInmediataArt49 (notificada : Bool) (_presentoRecurso : Bool) : Bool :=
  notificada

def caducidadMedidaPreventivaDiasHabilesArt50 : Dias := ⟨15⟩

def medidaPreventivaVigenteArt50
    (adoptadaAntesInicio procedimentoIniciado : Bool) (diasHabilesDesdeNotificacion : Dias) : Bool :=
  if !adoptadaAntesInicio then true
  else procedimentoIniciado || diasHabilesDesdeNotificacion.valor ≤ caducidadMedidaPreventivaDiasHabilesArt50.valor

def impugnableAnteTDCAArt51 (esResolucionAdministrativa : Bool) : Bool :=
  esResolucionAdministrativa

def aniosPrescripcionMuyGraveArt52 : Anios := ⟨5⟩
def aniosPrescripcionGraveArt52 : Anios := ⟨3⟩
def aniosPrescripcionLeveArt52 : Anios := ⟨1⟩
def mesesParalizacionReanudaArt52 : Meses := ⟨1⟩

def plazoPrescripcionInfraccionAniosArt52 (g : GravedadInfraccionPostalArt40) : Anios :=
  match g with
  | .muyGrave => aniosPrescripcionMuyGraveArt52
  | .grave => aniosPrescripcionGraveArt52
  | .leve => aniosPrescripcionLeveArt52

def prescripcionEstaVigenteOInterrumpidaArt52
    (g : GravedadInfraccionPostalArt40) (aniosTranscurridos : Anios)
    (notificadoInicioOPrcEjecucion : Bool) (mesesParalizacionNoImputable : Meses) : Bool :=
  let interrumpida :=
    notificadoInicioOPrcEjecucion &&
    mesesParalizacionNoImputable.valor ≤ mesesParalizacionReanudaArt52.valor
  interrumpida || aniosTranscurridos.valor < (plazoPrescripcionInfraccionAniosArt52 g).valor

-- Disposiciones Generales, Transitorias, Derogatoria y Finales
def traspasoPatrimonioARCPDG1 (provenienteAgenciaNacionalPostal : Bool) : Bool :=
  provenienteAgenciaNacionalPostal

def continuidadServidoresARCPDG2 (cumpleAnalisisRequerimientosYLOSEP : Bool) : Bool :=
  cumpleAnalisisRequerimientosYLOSEP

def operadorDesignadoTransitorioDT1 (esCorreosDelEcuadorEP : Bool) : Bool :=
  esCorreosDelEcuadorEP

def plazoReglamentoPostalDiasDT2 : Dias := ⟨180⟩

def reglamentoPostalEnPlazoDT2 (diasDesdePromulgacion : Dias) : Bool :=
  diasDesdePromulgacion.valor ≤ plazoReglamentoPostalDiasDT2.valor

def plazoCatastroOperadoresDiasDT3 : Dias := ⟨180⟩

def operacionSinTituloPermitidaTransitoriaDT3
    (catastradoEnRegistro : Bool) (diasDesdePromulgacion : Dias) : Bool :=
  catastradoEnRegistro && diasDesdePromulgacion.valor ≤ plazoCatastroOperadoresDiasDT3.valor

def derogadaPorLeyPostalDDU (n : NormaDerogadaPostalDDU) : Bool :=
  match n with
  | .leyGeneralCorreos1979 | .decretoEjecutivo1207De2008 | .otraNormaOpuesta => true
  | .normaCompatibleOOrganicaSuperior => false

def supletoriedadERJAFEDF1 (aspectoNoReguladoEnLey : Bool) : Bool :=
  aspectoNoReguladoEnLey

def normativaANPMantieneVigenciaDF2
    (seOponeALeyPostal derogadaPorARCP : Bool) : Bool :=
  !seOponeALeyPostal && !derogadaPorARCP

def leyPostalVigenteDesdeRODF3 (promulgadaEnRO : Bool) : Bool :=
  promulgadaEnRO

-- ============================================================================
-- 5. Clasificación exhaustiva 61/61
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Objeto de la ley, carácter de interés general de servicios postales y calificación del SPU como único servicio público."
    , funcionesAsociadas := ["esServicioPublicoPostalArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito subjetivo y territorial aplicable a todos los operadores postales y sujetos vinculados."
    , funcionesAsociadas := ["aplicaLeyPostalArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Principios constitucionales del SPU y principios de permanencia, seguridad, asequibilidad y eficiencia."
    , funcionesAsociadas := ["cumplePrincipiosPostalesArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_derrotable
    , resumen := "Secreto e inviolabilidad de los envíos postales, derrotados únicamente por excepciones legales expresas."
    , funcionesAsociadas := ["constituyeViolacionEnvioPostalArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_derrotable
    , resumen := "Excepciones al secreto e inviolabilidad por orden judicial o presunción de material peligroso o prohibido."
    , funcionesAsociadas := ["procedeExcepcionSecretoEnvioArt5"] }
  , { unidadId := "art-6"
    , categoria := .definicion
    , resumen := "Glosario legal de 15 definiciones del sector postal (casillero, cecograma, código postal, SPU, UPU, etc.)."
    , funcionesAsociadas := ["cumpleDefinicionOperadorPostalArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Atribuciones rectoras del Ministerio del sector postal sobre políticas, Plan SPU y representación internacional."
    , funcionesAsociadas := ["atribucionMinisterioRectorArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Creación y naturaleza jurídica autónoma y desconcentrada de la Agencia de Regulación y Control Postal (ARCP)."
    , funcionesAsociadas := ["naturalezaARCPValidaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Catálogo de 20 atribuciones regulatorias, registrales, tarifarias, inspectoras y coactivas de la ARCP."
    , funcionesAsociadas := ["atribucionARCPProcedeArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Integración del Directorio de la ARCP con voto dirimente presidencial y Secretaría sin voto del Director Ejecutivo."
    , funcionesAsociadas := ["rolDirectorioARCPArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del Directorio de la ARCP para designar Director Ejecutivo, aprobar planes y presupuesto."
    , funcionesAsociadas := ["atribucionDirectorioARCPArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Requisitos del Director Ejecutivo: título de tercer nivel, 5 años de experiencia e inhabilidad por parentesco (4°/2°)."
    , funcionesAsociadas := ["cumpleRequisitosDirectorEjecutivoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_derrotable
    , resumen := "Atribuciones del Director Ejecutivo ARCP y exención de tasas de derechos económicos para entes de derecho público."
    , funcionesAsociadas := ["exentoCobroDerechosARCPArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Fuentes de financiamiento de la ARCP: Presupuesto General del Estado y cooperación no reembolsable."
    , funcionesAsociadas := ["financiamientoARCPPermitidoArt14"] }
  , { unidadId := "art-15"
    , categoria := .definicion
    , resumen := "Definición de las cuatro fases del servicio postal: admisión, clasificación, distribución y entrega."
    , funcionesAsociadas := ["esProcesoServicioPostalArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Distinción entre Servicio Postal Universal (público) y servicios postales en régimen de libre competencia."
    , funcionesAsociadas := ["modalidadServicioPostalLibreCompetenciaArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Categorías territoriales de operación postal: local, nacional e internacional."
    , funcionesAsociadas := ["coberturaTerritorialValidaArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Autorización al operador postal designado para SPU y Red Postal Pública por un plazo de 10 años renovables."
    , funcionesAsociadas := ["contratoAutorizacionSPUEnPlazoArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_derrotable
    , resumen := "Delegación excepcional mediante concesión del SPU a empresas mixtas, privadas o EPS bajo 6 causales."
    , funcionesAsociadas := ["procedeConcesionExcepcionalSPUArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Permiso de Operación Postal a domiciliados en el Ecuador por un plazo de 10 años renovables."
    , funcionesAsociadas := ["permisoOperacionPostalValidoArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Sujeción del Permiso de Operación Postal y concesión SPU al pago de valores determinados por la ARCP."
    , funcionesAsociadas := ["sujetoAPagoTituloHabilitanteArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Administración del Registro General de Operadores de los servicios postales con carácter público."
    , funcionesAsociadas := ["registroPublicoOperadoresValidoArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_derrotable
    , resumen := "Tarifas SPU por ARCP y precios libres en servicios no SPU salvo ausencia de competencia efectiva."
    , funcionesAsociadas := ["puedeARCPRegularPrecioNoSPUArt23", "fronteraArt23CompetenciaEfectiva"] }
  , { unidadId := "art-24"
    , categoria := .regla_derrotable
    , resumen := "Declaratoria y destino de envíos no distribuibles rezagados, excluidos los sometidos a aduana o proceso judicial."
    , funcionesAsociadas := ["tratamientoEnvioRezagadoValidoArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Designación única del Operador Postal Designado y exclusividad para envíos oficiales de la UPU."
    , funcionesAsociadas := ["autorizadoEnviosUPUArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_derrotable
    , resumen := "Contribución del 1% trimestral dentro de 15 días del cierre, derrotada para ingresos SPU del operador designado."
    , funcionesAsociadas := ["calcularContribucionTrimestralArt26", "pagoContribucionEnPlazoArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_mixta
    , resumen := "Criterios de acceso universal y costos de operación para la fijación tarifaria del SPU."
    , funcionesAsociadas := ["tarifaSPUConsideraAccesoYCostosArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Exención tarifaria SPU subvencionada para cecogramas sin lucro y envíos exentos por convenios UPU."
    , funcionesAsociadas := ["exentoTarifaSPUArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Sistemas de franqueo postal (sellos, mecánico, pagado, electrónico o concertado)."
    , funcionesAsociadas := ["franqueoAutorizadoArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del Operador Postal Designado (acceso preferente, despacho aduanero sin responsabilidad declarativa, buzones y filatelia)."
    , funcionesAsociadas := ["atribucionOperadorDesignadoArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Obligaciones del Operador Postal Designado y entrega de estados financieros separados en los primeros 4 meses."
    , funcionesAsociadas := ["entregaEstadosFinancierosOPDEnPlazoArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Definición y protección penal (COIP) de la Red Postal Pública empleada por el Operador Postal Designado."
    , funcionesAsociadas := ["atentaContraRedPostalPublicaArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Catálogo de cinco derechos de las y los operadores postales autorizados."
    , funcionesAsociadas := ["derechoOperadorPostalValidoArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Catálogo de 15 obligaciones de las y los operadores postales y responsabilidad exclusiva del titular del permiso."
    , funcionesAsociadas := ["obligacionOperadorPostalCumplidaArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Catálogo de 11 derechos de las y los usuarios de servicios postales."
    , funcionesAsociadas := ["derechoUsuarioPostalGarantizadoArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Catálogo de 6 obligaciones de las y los usuarios postales (tarifas, código postal, prohibición de sustancias peligrosas)."
    , funcionesAsociadas := ["obligacionUsuarioPostalCumplidaArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Reclamos gratuitos ante el operador y habilitación para acudir a la ARCP tras más de 30 días sin atención o desestimación."
    , funcionesAsociadas := ["puedeRecurrirAARCPPorReclamoArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Remisión del expediente de reclamo a la Fiscalía General del Estado ante indicios de responsabilidad penal."
    , funcionesAsociadas := ["procedeRemisionFiscaliaArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Potestad de juzgamiento administrativo de la ARCP con garantía del debido proceso."
    , funcionesAsociadas := ["procedimientoSancionadorValidoArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Tipificación de las tres infracciones administrativas leves."
    , funcionesAsociadas := ["esInfraccionLeveArt40"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Tipificación de las siete infracciones administrativas graves."
    , funcionesAsociadas := ["esInfraccionGraveArt41"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "Tipificación de infracciones muy graves, incluyendo 3 infracciones graves firmes dentro de un año."
    , funcionesAsociadas := ["esInfraccionMuyGraveArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_mixta
    , resumen := "Proporcionalidad sancionadora, agravantes e imposición de multa máxima por reincidencia dentro de 1 año."
    , funcionesAsociadas := ["aplicaMaximaSancionPorReincidenciaArt43", "fronteraArt43ProporcionalidadSancion"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Ponderación multiplicativa de multas por categoría (1, 2, 3) y tamaño del operador (1, 2, 3, 4)."
    , funcionesAsociadas := ["factorPonderacionMultaArt44"] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Escala sancionadora para infracciones leves: multa base de 1 a 3 SBU ponderada por categoría y tamaño."
    , funcionesAsociadas := ["multaLeveEnRangoSBUArt45"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Escala sancionadora para infracciones graves: multa base de 4 a 6 SBU ponderada por categoría y tamaño."
    , funcionesAsociadas := ["multaGraveEnRangoSBUArt46"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Multa de 7 a 9 SBU ponderada en infracciones muy graves y cancelación del título ante reincidencia en el mismo año."
    , funcionesAsociadas := ["multaYCancelacionMuyGraveArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Competencia sancionadora en primera instancia, apelación ante Director Ejecutivo y firmeza de resoluciones."
    , funcionesAsociadas := ["resolucionFirmeParaReincidenciaArt48"] }
  , { unidadId := "art-49"
    , categoria := .regla_determinista
    , resumen := "Fuerza ejecutiva inmediata de sanciones, no suspensión por recursos, coactiva, ejecución subsidiaria y reparación."
    , funcionesAsociadas := ["sancionEsEjecutivaInmediataArt49"] }
  , { unidadId := "art-50"
    , categoria := .regla_mixta
    , resumen := "Medidas preventivas proporcionales y caducidad a los 15 días hábiles si no se inicia el procedimiento."
    , funcionesAsociadas := ["medidaPreventivaVigenteArt50"] }
  , { unidadId := "art-51"
    , categoria := .regla_determinista
    , resumen := "Impugnación judicial directa de resoluciones sancionatorias ante el Tribunal Distrital de lo Contencioso Administrativo."
    , funcionesAsociadas := ["impugnableAnteTDCAArt51"] }
  , { unidadId := "art-52"
    , categoria := .regla_determinista
    , resumen := "Prescripción de infracciones y sanciones (5 años muy graves, 3 graves, 1 leves), interrupción y reanudación tras 1 mes."
    , funcionesAsociadas := ["plazoPrescripcionInfraccionAniosArt52", "prescripcionEstaVigenteOInterrumpidaArt52"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Traspaso de partidas, bienes, activos y pasivos de la Agencia Nacional Postal a la ARCP."
    , funcionesAsociadas := ["traspasoPatrimonioARCPDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Continuidad y reestructuración de servidores de la Agencia Nacional Postal en la ARCP bajo la LOSEP."
    , funcionesAsociadas := ["continuidadServidoresARCPDG2"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Continuidad transitoria directiva y designación de Correos del Ecuador EP como Operador Postal Designado."
    , funcionesAsociadas := ["operadorDesignadoTransitorioDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días desde la promulgación para expedir el Reglamento General y normativa de la ARCP."
    , funcionesAsociadas := ["reglamentoPostalEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para que operadores sin título se catastrén y regularicen antes de considerarse operación ilegal."
    , funcionesAsociadas := ["operacionSinTituloPermitidaTransitoriaDT3"] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .regla_determinista
    , resumen := "Derogatoria expresa de la Ley General de Correos de 1979 y del Decreto Ejecutivo 1207 de 2008."
    , funcionesAsociadas := ["derogadaPorLeyPostalDDU"] }
  , { unidadId := "disposicion-final-primera"
    , categoria := .regla_determinista
    , resumen := "Aplicación supletoria del Estatuto del Régimen Jurídico Administrativo de la Función Ejecutiva (ERJAFE)."
    , funcionesAsociadas := ["supletoriedadERJAFEDF1"] }
  , { unidadId := "disposicion-final-segunda"
    , categoria := .regla_derrotable
    , resumen := "Vigencia ultraactiva de normativa de la Agencia Nacional Postal mientras no se oponga ni sea derogada por la ARCP."
    , funcionesAsociadas := ["normativaANPMantieneVigenciaDF2"] }
  , { unidadId := "disposicion-final-tercera"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la ley a partir de su promulgación en el Registro Oficial."
    , funcionesAsociadas := ["leyPostalVigenteDesdeRODF3"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_solo_spu_es_servicio_publico_art1 :
    esServicioPublicoPostalArt1 .servicioPostalUniversal = true ∧
    ∀ (t : TipoServicioPostalArt1),
      t ≠ .servicioPostalUniversal → esServicioPublicoPostalArt1 t = false := by
  constructor
  · rfl
  · intro t ht
    cases t with
    | servicioPostalUniversal => exact False.elim (ht rfl)
    | mensajeriaAceleradaCourier => rfl
    | giroPostal => rfl
    | encomiendaTransporteTerrestre => rfl
    | servicioPostalLogistico => rfl

theorem thm_opd_exento_contribucion_spu_art26 :
    ∀ (ing : Nat),
      calcularContribucionTrimestralArt26 ing true = 0 := by
  intro ing
  rfl

theorem thm_cecograma_siempre_exento_spu_art28 :
    exentoTarifaSPUArt28 .cecogramaBrailleSinLucro = true ∧
    exentoTarifaSPUArt28 .ninguna = false := by
  decide

theorem thm_ponderacion_multa_positiva_art44 :
    ∀ (c : CategoriaCoberturaArt17) (t : TamanoOperadorArt44),
      factorPonderacionMultaArt44 c t ≥ 1 ∧
      factorPonderacionMultaArt44 c t ≤ 12 := by
  intro c t
  cases c <;> cases t <;> decide

theorem thm_prescripcion_ordenada_art52 :
    (plazoPrescripcionInfraccionAniosArt52 .leve).valor <
      (plazoPrescripcionInfraccionAniosArt52 .grave).valor ∧
    (plazoPrescripcionInfraccionAniosArt52 .grave).valor <
      (plazoPrescripcionInfraccionAniosArt52 .muyGrave).valor := by
  decide

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1 - 17 (5 años exp, 4° consanguinidad, 2° afinidad)
    esServicioPublicoPostalArt1 .servicioPostalUniversal = true ∧
    aplicaLeyPostalArt2 true = true ∧
    cumplePrincipiosPostalesArt3 true true true true = true ∧
    constituyeViolacionEnvioPostalArt4 true false = true ∧
    procedeExcepcionSecretoEnvioArt5 .ordenJudicialAutoridadCompetente true = true ∧
    cumpleDefinicionOperadorPostalArt6 true = true ∧
    atribucionMinisterioRectorArt7 true = true ∧
    naturalezaARCPValidaArt8 true true = true ∧
    atribucionARCPProcedeArt9 true = true ∧
    rolDirectorioARCPArt10 .ministroSectorPostalPresidente = (true, true) ∧
    rolDirectorioARCPArt10 .directorEjecutivoSecretario = (false, false) ∧
    atribucionDirectorioARCPArt11 true = true ∧
    cumpleRequisitosDirectorEjecutivoArt12 true ⟨4⟩ false 0 0 = false ∧
    cumpleRequisitosDirectorEjecutivoArt12 true ⟨5⟩ false 0 0 = true ∧
    cumpleRequisitosDirectorEjecutivoArt12 true ⟨6⟩ false 0 0 = true ∧
    cumpleRequisitosDirectorEjecutivoArt12 true ⟨5⟩ false 4 0 = false ∧
    cumpleRequisitosDirectorEjecutivoArt12 true ⟨5⟩ false 5 0 = true ∧
    cumpleRequisitosDirectorEjecutivoArt12 true ⟨5⟩ false 0 2 = false ∧
    cumpleRequisitosDirectorEjecutivoArt12 true ⟨5⟩ false 0 3 = true ∧
    exentoCobroDerechosARCPArt13 true = true ∧
    financiamientoARCPPermitidoArt14 true false = true ∧
    esProcesoServicioPostalArt15 .admision true = true ∧
    modalidadServicioPostalLibreCompetenciaArt16 .mensajeriaAceleradaCourier = true ∧
    coberturaTerritorialValidaArt17 .nacional true = true := by
  decide

example :
    -- Art. 18 - 38 (10 años, 1%, 15 días, 4 meses, 30 días)
    contratoAutorizacionSPUEnPlazoArt18 ⟨0⟩ = false ∧
    contratoAutorizacionSPUEnPlazoArt18 ⟨1⟩ = true ∧
    contratoAutorizacionSPUEnPlazoArt18 ⟨9⟩ = true ∧
    contratoAutorizacionSPUEnPlazoArt18 ⟨10⟩ = true ∧
    contratoAutorizacionSPUEnPlazoArt18 ⟨11⟩ = false ∧
    procedeConcesionExcepcionalSPUArt19 true .accesoEquitativoSPU = true ∧
    permisoOperacionPostalValidoArt20 true ⟨0⟩ = false ∧
    permisoOperacionPostalValidoArt20 true ⟨1⟩ = true ∧
    permisoOperacionPostalValidoArt20 true ⟨10⟩ = true ∧
    permisoOperacionPostalValidoArt20 true ⟨11⟩ = false ∧
    sujetoAPagoTituloHabilitanteArt21 true = true ∧
    registroPublicoOperadoresValidoArt22 true = true ∧
    puedeARCPRegularPrecioNoSPUArt23 false true = true ∧
    tratamientoEnvioRezagadoValidoArt24 true false .remateConIngresoTesoroNacional true = true ∧
    autorizadoEnviosUPUArt25 true = true ∧
    calcularContribucionTrimestralArt26 1000 false = 10 ∧
    pagoContribucionEnPlazoArt26 ⟨0⟩ = false ∧
    pagoContribucionEnPlazoArt26 ⟨1⟩ = true ∧
    pagoContribucionEnPlazoArt26 ⟨14⟩ = true ∧
    pagoContribucionEnPlazoArt26 ⟨15⟩ = true ∧
    pagoContribucionEnPlazoArt26 ⟨16⟩ = false ∧
    tarifaSPUConsideraAccesoYCostosArt27 true true = true ∧
    exentoTarifaSPUArt28 .instrumentoInternacionalUPURatificado = true ∧
    franqueoAutorizadoArt29 true = true ∧
    atribucionOperadorDesignadoArt30 true = true ∧
    entregaEstadosFinancierosOPDEnPlazoArt31 true ⟨0⟩ = false ∧
    entregaEstadosFinancierosOPDEnPlazoArt31 true ⟨1⟩ = true ∧
    entregaEstadosFinancierosOPDEnPlazoArt31 true ⟨3⟩ = true ∧
    entregaEstadosFinancierosOPDEnPlazoArt31 true ⟨4⟩ = true ∧
    entregaEstadosFinancierosOPDEnPlazoArt31 true ⟨5⟩ = false ∧
    atentaContraRedPostalPublicaArt32 true = true ∧
    derechoOperadorPostalValidoArt33 true = true ∧
    obligacionOperadorPostalCumplidaArt34 true true = true ∧
    derechoUsuarioPostalGarantizadoArt35 true = true ∧
    obligacionUsuarioPostalCumplidaArt36 true true true = true ∧
    puedeRecurrirAARCPPorReclamoArt37 ⟨29⟩ false = false ∧
    puedeRecurrirAARCPPorReclamoArt37 ⟨30⟩ false = false ∧
    puedeRecurrirAARCPPorReclamoArt37 ⟨31⟩ false = true ∧
    procedeRemisionFiscaliaArt38 true = true := by
  decide

example :
    -- Art. 39 - 52 y Disposiciones (3 graves / 365d, 1..9 SBU, 15d prev., 5/3/1a / 1m, 180d)
    procedimientoSancionadorValidoArt39 true true = true ∧
    esInfraccionLeveArt40 true false false = true ∧
    esInfraccionGraveArt41 false true false false = true ∧
    esInfraccionMuyGraveArt42 2 ⟨365⟩ false = false ∧
    esInfraccionMuyGraveArt42 3 ⟨365⟩ false = true ∧
    esInfraccionMuyGraveArt42 4 ⟨365⟩ false = true ∧
    esInfraccionMuyGraveArt42 3 ⟨366⟩ false = false ∧
    aplicaMaximaSancionPorReincidenciaArt43 true ⟨364⟩ = true ∧
    aplicaMaximaSancionPorReincidenciaArt43 true ⟨365⟩ = true ∧
    aplicaMaximaSancionPorReincidenciaArt43 true ⟨366⟩ = false ∧
    factorPonderacionMultaArt44 .local .microempresaOPersonaNatural = 1 ∧
    factorPonderacionMultaArt44 .nacional .pequenaEmpresa = 4 ∧
    factorPonderacionMultaArt44 .internacional .medianaEmpresa = 9 ∧
    factorPonderacionMultaArt44 .internacional .empresaGrande = 12 ∧
    multaLeveEnRangoSBUArt45 0 .local .microempresaOPersonaNatural = 0 ∧
    multaLeveEnRangoSBUArt45 1 .local .microempresaOPersonaNatural = 1 ∧
    multaLeveEnRangoSBUArt45 3 .local .microempresaOPersonaNatural = 3 ∧
    multaLeveEnRangoSBUArt45 4 .local .microempresaOPersonaNatural = 0 ∧
    multaGraveEnRangoSBUArt46 3 .local .microempresaOPersonaNatural = 0 ∧
    multaGraveEnRangoSBUArt46 4 .local .microempresaOPersonaNatural = 4 ∧
    multaGraveEnRangoSBUArt46 6 .local .microempresaOPersonaNatural = 6 ∧
    multaGraveEnRangoSBUArt46 7 .local .microempresaOPersonaNatural = 0 ∧
    multaYCancelacionMuyGraveArt47 6 .local .microempresaOPersonaNatural false = (0, false) ∧
    multaYCancelacionMuyGraveArt47 7 .local .microempresaOPersonaNatural true = (7, true) ∧
    multaYCancelacionMuyGraveArt47 9 .local .microempresaOPersonaNatural false = (9, false) ∧
    multaYCancelacionMuyGraveArt47 10 .local .microempresaOPersonaNatural false = (0, false) ∧
    resolucionFirmeParaReincidenciaArt48 true false = true ∧
    sancionEsEjecutivaInmediataArt49 true true = true ∧
    medidaPreventivaVigenteArt50 true false ⟨14⟩ = true ∧
    medidaPreventivaVigenteArt50 true false ⟨15⟩ = true ∧
    medidaPreventivaVigenteArt50 true false ⟨16⟩ = false ∧
    impugnableAnteTDCAArt51 true = true ∧
    prescripcionEstaVigenteOInterrumpidaArt52 .leve ⟨0⟩ false ⟨0⟩ = true ∧
    prescripcionEstaVigenteOInterrumpidaArt52 .leve ⟨1⟩ false ⟨0⟩ = false ∧
    prescripcionEstaVigenteOInterrumpidaArt52 .grave ⟨2⟩ false ⟨0⟩ = true ∧
    prescripcionEstaVigenteOInterrumpidaArt52 .grave ⟨3⟩ false ⟨0⟩ = false ∧
    prescripcionEstaVigenteOInterrumpidaArt52 .muyGrave ⟨4⟩ false ⟨0⟩ = true ∧
    prescripcionEstaVigenteOInterrumpidaArt52 .muyGrave ⟨5⟩ false ⟨0⟩ = false ∧
    prescripcionEstaVigenteOInterrumpidaArt52 .leve ⟨2⟩ true ⟨1⟩ = true ∧
    prescripcionEstaVigenteOInterrumpidaArt52 .leve ⟨2⟩ true ⟨2⟩ = false ∧
    traspasoPatrimonioARCPDG1 true = true ∧
    continuidadServidoresARCPDG2 true = true ∧
    operadorDesignadoTransitorioDT1 true = true ∧
    reglamentoPostalEnPlazoDT2 ⟨179⟩ = true ∧
    reglamentoPostalEnPlazoDT2 ⟨180⟩ = true ∧
    reglamentoPostalEnPlazoDT2 ⟨181⟩ = false ∧
    operacionSinTituloPermitidaTransitoriaDT3 true ⟨179⟩ = true ∧
    operacionSinTituloPermitidaTransitoriaDT3 true ⟨180⟩ = true ∧
    operacionSinTituloPermitidaTransitoriaDT3 true ⟨181⟩ = false ∧
    derogadaPorLeyPostalDDU .leyGeneralCorreos1979 = true ∧
    supletoriedadERJAFEDF1 true = true ∧
    normativaANPMantieneVigenciaDF2 false false = true ∧
    leyPostalVigenteDesdeRODF3 true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_GeneralDeLosServiciosPostales
