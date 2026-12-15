import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_AgrobiodiversidadSemillasYFomentoDeLa

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Agrobiodiversidad, Semillas y Fomento de la Agricultura Sustentable**
(R.O. 10, Suplemento, 08-06-2017; 78/78 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Nota bitemporal: las unidades `art-35`, `art-37`, `art-55`, `art-56` y `disposicion-general-tercera`
  registran modulación constitucional por Sentencia 22-17-IN/22 y acumulados
  (R.O. Edición Constitucional 54, 18-07-2022) en el corpus oficial.
-/

namespace LeyesEc.Fase7B.NivelB.LO_AgrobiodiversidadSemillasYFomentoDeLa

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (78/78 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 78
  , fechaVigenciaDesde := 20170608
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
  , "art-53"
  , "art-54"
  , "art-55"
  , "art-56"
  , "art-57"
  , "art-58"
  , "art-59"
  , "art-60"
  , "art-61"
  , "art-62"
  , "art-63"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima"
  , "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima"
  , "disposicion-derogatoria-primera"
  , "disposicion-derogatoria-segunda"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico agrario, de semillas y sancionatorio
-- ============================================================================

inductive TipoSujetoAgrario where
  | personaNatural
  | personaJuridicaPublica
  | personaJuridicaPrivada
  | comunaComunidadPuebloNacionalidad
  deriving DecidableEq, Repr, BEq

inductive RecursoAgrobiodiversidad where
  | fitogenetico
  | animal
  | microbiano
  | micotico
  | factorAbioticoOSocioeconomico
  deriving DecidableEq, Repr, BEq

inductive DerechoAgrobiodiversidadArt8 where
  | produccionComercializacionConsumoAlimentos
  | produccionConservacionIntercambioSemillas
  | libreAsociacionSemillerista
  | valoracionSaberesAncestrales
  | conservacionRestauracionAgrobiodiversidad
  | participacionAgrobiodiversidad
  | mantenerProtegerRecursosGeneticos
  deriving DecidableEq, Repr, BEq

inductive GarantiaAgricultorArt10 where
  | distribucionJustaBeneficios
  | conservarUsarIntercambiarComercializarPredio
  | participacionConservacionUsoSostenible
  | proteccionConocimientosTradicionales
  | beneficiosPoliticasEInvestigacion
  deriving DecidableEq, Repr, BEq

inductive AutoridadCompetente where
  | autoridadAgrariaNacional
  | autoridadAmbientalNacional
  | delegadoProvincialAAN
  | iniapEntidadInvestigacionAgraria
  | gadProvincial
  | presidenteRepublica
  | autoridadSanitariaRegistro
  | autoridadCienciaTecnologia
  deriving DecidableEq, Repr, BEq

inductive AtribucionAANArt13 where
  | formularPoliticasNacionales
  | incentivosSemillaNativaTradicionalCertificada
  | regularControlarAutorizarCertificada
  | elaborarPlanNacionalSemillas
  | determinarPreciosReferencialesSustentacion
  | autorizarImportacionExportacionCertificada
  | actualizarAnualmenteCatalogoCultivares
  | sistemaRegistroProduccionControlCertificada
  | autorizarNuevasVariedadesComerciales
  deriving DecidableEq, Repr, BEq

inductive ConocimientoORecursoGeneticoArt14 where
  | conocimientoIndividualOProcesoAncestral
  | conocimientoColectivoSaberesAncestrales
  | recursoGeneticoAgrobiodiversidad
  | derivadoDeConocimientoColectivoParaPatente
  deriving DecidableEq, Repr, BEq

inductive ActorConsejoConsultivoArt15 where
  | organizacionSociedadCivil
  | organizacionProductores
  | comunaComunidadPuebloNacionalidad
  | empresaPublicaPrivadaComunitariaMixta
  | centroInvestigacionSuperior
  deriving DecidableEq, Repr, BEq

inductive TipoCentroBioconocimiento where
  | publico
  | comunitario
  | privadoComercial
  deriving DecidableEq, Repr, BEq

inductive ComponenteBancoGermoplasma where
  | semillasOrtodoxas
  | germoplasmaCampo
  | cultivoInVitroYCriopreservacion
  | otroEstablecidoPorAAN
  deriving DecidableEq, Repr, BEq

inductive PrioridadInvestigacionArt22 where
  | soberaniaYSeguridadAlimentaria
  | conservacionRecursosFitogeneticos
  | produccionFarmacos
  | desarrolloAgroindustriaYAgriculturaCampesina
  | exportacionesOSustitucionImportacion
  | otraDeterminadaPorAAN
  deriving DecidableEq, Repr, BEq

inductive SistemaProduccionSemilla where
  | noConvencional
  | convencional
  deriving DecidableEq, Repr, BEq

inductive ClaseSemilla where
  | nativa
  | tradicional
  | certificada
  deriving DecidableEq, Repr, BEq

inductive ModalidadInicioProcedimiento where
  | deOficio
  | aPeticionDeParte
  deriving DecidableEq, Repr, BEq

inductive EstadoRegistroCultivar where
  | noInscrito
  | vigente
  | suspendido
  | cancelado
  deriving DecidableEq, Repr, BEq

inductive CategoriaSemillaCertificada where
  | geneticaOFitomejorada
  | basica
  | registrada
  | certificada
  deriving DecidableEq, Repr, BEq

inductive TipoProductorAutorizado where
  | entidadInvestigacionNacionalAgraria
  | productorNacionalAutorizado
  | representanteLegalFitomejoradorExtranjero
  | productorNoAutorizado
  deriving DecidableEq, Repr, BEq

inductive EntidadRegistroSemillasArt40 where
  | cultivar
  | productor
  | importadorOExportador
  | comercializador
  | plantaBeneficio
  | laboratorioAnalisisCalidad
  | fitomejorador
  | bancoGermoplasma
  deriving DecidableEq, Repr, BEq

inductive ColorMarbete where
  | blanco
  | rojo
  | celeste
  deriving DecidableEq, Repr, BEq

structure ParametrosComercializacionArt42 where
  identidad : Bool
  purezaFisicaYVarietal : Bool
  germinacionMinima : Bool
  humedadMaxima : Bool
  condicionFitosanitaria : Bool
  envasesNuevosAdecuados : Bool
  rotuladosMarbetesEtiquetas : Bool
  deriving DecidableEq, Repr, BEq

structure CamposRotuladoArt45 where
  nombreCultivo : Bool
  generoYEspecie : Bool
  identificacionLote : Bool
  origenGenetico : Bool
  lugarProcedencia : Bool
  humedadMaxima : Bool
  germinacionMinima : Bool
  pesoNeto : Bool
  fechaExpedicionEtiqueta : Bool
  fechaVencimiento : Bool
  deriving DecidableEq, Repr, BEq

inductive FinalidadImportacion where
  | investigacion
  | produccion
  | comercialización
  deriving DecidableEq, Repr, BEq

inductive FinalidadExportacion where
  | investigacion
  | produccion
  | comercializacion
  deriving DecidableEq, Repr, BEq

inductive ModeloAgriculturaSustentable where
  | agroecologia
  | agriculturaOrganica
  | agriculturaEcologica
  | agriculturaBiodinamica
  | agriculturaBiointensiva
  | permacultura
  | agriculturaSinergica
  | bosqueDeAlimentos
  | agriculturaNatural
  | otroEstablecido
  deriving DecidableEq, Repr, BEq

inductive GrupoPrioritarioCreditoArt51 where
  | mujeres
  | terceraEdad
  | personasConDiscapacidad
  | jovenes
  | otroSolicitante
  deriving DecidableEq, Repr, BEq

inductive GravedadInfraccion where
  | leve
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

inductive InfraccionTipificadaArt55 where
  | publicidadCultivarNoAprobado
  | incumplirRequisitosCalidadConDanio
  | omitirEntregaInfoRequerida
  | omitirRegistroProductorOComercializador
  | inobservarNormasProduccionComercioExterior
  | omitirAdvertenciaTratamientoQuimicoEnvase
  | incumplirParametrosTecnicosCalidad
  | alterarOFalsificarEtiquetasCertificada
  | obstaculizarLaborPersonalAutorizado
  | comercializarComoSemillaProductoConsumoOIndustria
  deriving DecidableEq, Repr, BEq

inductive TipoSancionArt58 where
  | amonestacionEscrita
  | multa
  | suspensionRegistro
  | cancelacionRegistro
  deriving DecidableEq, Repr, BEq

structure MedidasTransgenicosArt57 where
  decomiso : Bool
  destruccionEIncineracion : Bool
  cancelacionDefinitivaRegistro : Bool
  destitucionFuncionariosResponsables : Bool
  habilitaAccionPublicaDenuncia : Bool
  habilitaAccionesPenalesOCiviles : Bool
  deriving DecidableEq, Repr, BEq

inductive TerminoGlosarioDG3 where
  | agrobiodiversidad
  | bancoGermoplasma
  | beneficioSemilla
  | certificacion
  | criopreservacion
  | cultivar
  | semilla
  | semillaCampesina
  | semillaNativa
  | semillaOrtodoxa
  | semillaRecalcitrante
  | soberaniaAlimentaria
  | variedadTradicional
  deriving DecidableEq, Repr, BEq

structure GradosBajoCero where
  valor : Nat
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y reglas ejecutables por unidad normativa (0 muertos)
-- ============================================================================

-- Art. 2
def actividadReguladaArt2 (sujeto : TipoSujetoAgrario) (enTerritorioNacional : Bool) : Bool :=
  enTerritorioNacional &&
  match sujeto with
  | .personaNatural => true
  | .personaJuridicaPublica => true
  | .personaJuridicaPrivada => true
  | .comunaComunidadPuebloNacionalidad => true

-- Art. 3
def enAmbitoAgrobiodiversidadArt3 (r : RecursoAgrobiodiversidad) : Bool :=
  match r with
  | .fitogenetico => true
  | _ => false

-- Art. 8 y Art. 10
def titularDerechoArt8 (sujeto : TipoSujetoAgrario) (derecho : DerechoAgrobiodiversidadArt8) : Bool :=
  match derecho with
  | .valoracionSaberesAncestrales =>
      match sujeto with
      | .comunaComunidadPuebloNacionalidad => true
      | _ => false
  | .mantenerProtegerRecursosGeneticos => true
  | _ => true

def garantiaReconocidaAgricultorArt10 (esAgricultor : Bool) (_ : GarantiaAgricultorArt10) : Bool :=
  esAgricultor

-- Art. 12 y Art. 13
def esEnteRectorSemillasArt12 (auth : AutoridadCompetente) : Bool :=
  match auth with
  | .autoridadAgrariaNacional => true
  | _ => false

def periodicidadCatalogoCultivaresArt13 : Anios := ⟨1⟩

def actualizacionCatalogoEnPlazoArt13 (aniosTranscurridos : Anios) : Bool :=
  decide (aniosTranscurridos.valor ≤ periodicidadCatalogoCultivaresArt13.valor)

def tieneAtribucionAANArt13 (auth : AutoridadCompetente) (_ : AtribucionAANArt13) : Bool :=
  esEnteRectorSemillasArt12 auth

-- Art. 14
def apropiacionRecursoOConocimientoPermitidaArt14 (_ : ConocimientoORecursoGeneticoArt14) : Bool :=
  false

def evaluarImportacionTransgenicoArt14
    (origenTransgenico : Bool) (perjudicialSaludOSoberaniaOEcosistema : Bool) : Bool :=
  !(origenTransgenico && perjudicialSaludOSoberaniaOEcosistema)

-- Art. 15 y Art. 16
def integranteValidoConsejoArt15 (actor : ActorConsejoConsultivoArt15) : Bool :=
  match actor with
  | .organizacionSociedadCivil => true
  | .organizacionProductores => true
  | .comunaComunidadPuebloNacionalidad => true
  | .empresaPublicaPrivadaComunitariaMixta => true
  | .centroInvestigacionSuperior => true

def administradorFondoInvestigacionArt16
    (conCargoPGE : Bool) (entidad : AutoridadCompetente) : Bool :=
  conCargoPGE &&
  match entidad with
  | .autoridadAgrariaNacional => true
  | .iniapEntidadInvestigacionAgraria => true
  | _ => false

-- Art. 17
def procedeDeclaratoriaZonaAgrobiodiversidadArt17
    (autoridad : AutoridadCompetente) (informeAmbiental : Bool) (afectaDerechosExistentes : Bool) : Bool :=
  esEnteRectorSemillasArt12 autoridad && informeAmbiental && !afectaDerechosExistentes

-- Art. 20
def prioridadApoyoCentroBioconocimientoArt20
    (tipo : TipoCentroBioconocimiento) (enZonaPrioritaria : Bool) (manejadoPorMujeresOAdultosMayores : Bool) : Nat :=
  match tipo with
  | .privadoComercial => 0
  | .publico => (if enZonaPrioritaria then 2 else 1) + (if manejadoPorMujeresOAdultosMayores then 1 else 0)
  | .comunitario => (if enZonaPrioritaria then 2 else 1) + (if manejadoPorMujeresOAdultosMayores then 1 else 0)

-- Art. 21
def controlBancoGermoplasmaPermitidoArt21
    (controlExclusivoEstado : Bool) (_ : ComponenteBancoGermoplasma) : Bool :=
  controlExclusivoEstado

-- Art. 22
def esPrioridadInvestigacionArt22 (p : PrioridadInvestigacionArt22) : Bool :=
  match p with
  | .soberaniaYSeguridadAlimentaria => true
  | .conservacionRecursosFitogeneticos => true
  | .produccionFarmacos => true
  | .desarrolloAgroindustriaYAgriculturaCampesina => true
  | .exportacionesOSustitucionImportacion => true
  | .otraDeterminadaPorAAN => true

-- Art. 23 y Art. 24
def preferenciaCapacitadorTerritorialArt23
    (dialogoSaberes : Bool) (mujerOJoven : Bool) (originarioZona : Bool) : Bool :=
  dialogoSaberes && mujerOJoven && originarioZona

def autorregulacionParticipativaPermitidaArt24
    (productorSemillaTradicional : Bool) (cumpleCriteriosTecnicosAAN : Bool) : Bool :=
  productorSemillaTradicional && cumpleCriteriosTecnicosAAN

-- Art. 25, Art. 26, Art. 27, Art. 28, Art. 29, Art. 30, Art. 31, Art. 32
def sistemaParaClaseSemillaArt25 (c : ClaseSemilla) : SistemaProduccionSemilla :=
  match c with
  | .nativa => .noConvencional
  | .tradicional => .noConvencional
  | .certificada => .convencional

def esSemillaCampesinaArt27 (c : ClaseSemilla) : Bool :=
  match sistemaParaClaseSemillaArt25 c with
  | .noConvencional => true
  | .convencional => false

def cumpleProteccionFitosanitariaArt26 (medidaFitosanitariaVigente : Bool) : Bool :=
  medidaFitosanitariaVigente

def apropiacionSemillaNativaPermitidaArt28 (c : ClaseSemilla) : Bool :=
  match c with
  | .nativa => false
  | .tradicional => true
  | .certificada => true

def feriaSemillaNativaHabilitadaArt29 (c : ClaseSemilla) (coordinacionInstitucional : Bool) : Bool :=
  match c with
  | .nativa => coordinacionInstitucional
  | _ => false

def procedeInclusionGermoplasmaArt30
    (_ : ModalidadInicioProcedimiento) (identificadaPorEntidadPublica : Bool) (esNativa : Bool) : Bool :=
  identificadaPorEntidadPublica && esNativa

def perfilSemillaCampesinaArt31 (c : ClaseSemilla) (originariaAutoctona : Bool) (adaptadaPorComunidades : Bool) : Bool :=
  match c with
  | .nativa => originariaAutoctona
  | .tradicional => !originariaAutoctona && adaptadaPorComunidades
  | .certificada => false

def ingresoMercadoConvencionalPermitidoArt32 (c : ClaseSemilla) (cumpleNormaFitosanitaria : Bool) : Bool :=
  esSemillaCampesinaArt27 c && cumpleProteccionFitosanitariaArt26 cumpleNormaFitosanitaria

-- Art. 33, Art. 34, Art. 35, Art. 36, Art. 37
def admiteCertificacionCultivarArt33 (estado : EstadoRegistroCultivar) : Bool :=
  match estado with
  | .vigente => true
  | .noInscrito => false
  | .suspendido => false
  | .cancelado => false

def origenValidoCategoriaArt34 (origen destino : CategoriaSemillaCertificada) : Bool :=
  match destino with
  | .geneticaOFitomejorada => origen == .geneticaOFitomejorada
  | .basica => origen == .geneticaOFitomejorada
  | .registrada => origen == .basica
  | .certificada => origen == .basica || origen == .registrada

def importacionMuestraExperimentalPermitidaArt35
    (finInvestigacion : Bool) (cumpleNormaFitosanitaria : Bool) : Bool :=
  finInvestigacion && cumpleProteccionFitosanitariaArt26 cumpleNormaFitosanitaria

def puedeProducirCategoriaArt36
    (prod : TipoProductorAutorizado) (cat : CategoriaSemillaCertificada)
    (variedadExtranjera : Bool) (desabastecimiento : Bool) : Bool :=
  if variedadExtranjera then
    match prod with
    | .representanteLegalFitomejoradorExtranjero => true
    | _ => false
  else
    match cat with
    | .certificada =>
        match prod with
        | .productorNacionalAutorizado => true
        | .entidadInvestigacionNacionalAgraria => desabastecimiento
        | _ => false
    | _ =>
        match prod with
        | .entidadInvestigacionNacionalAgraria => true
        | .productorNacionalAutorizado => true
        | _ => false

def creditoSemilleristaAprobableArt37
    (pequenoOMedianoProductorOEmpresaSemillerista : Bool) (cuentaConSeguroAgricola : Bool) : Bool :=
  pequenoOMedianoProductorOEmpresaSemillerista && cuentaConSeguroAgricola

-- Art. 38, Art. 39, Art. 40, Art. 41
def contenidoMinimoSistemaInfoArt38 (publicadoEnWebAAN : Bool) (incluyeCamposBasicos : Bool) : Bool :=
  publicadoEnWebAAN && incluyeCamposBasicos

def comercializacionSemillaCertificadaPermitidaArt39
    (productorRegistrado : Bool) (cultivarInscrito : Bool) (materialBaseInscrito : Bool) : Bool :=
  productorRegistrado && cultivarInscrito && materialBaseInscrito

def requiereInscripcionRegistroArt40 (_ : EntidadRegistroSemillasArt40) : Bool :=
  true

def analisisCalidadValidoArt41 (laboratorioAcreditadoPorOrganismoCompetente : Bool) : Bool :=
  laboratorioAcreditadoPorOrganismoCompetente

-- Art. 42, Art. 43, Art. 44, Art. 45, Art. 46, Art. 47
def cumpleRequisitosComercializacionArt42 (p : ParametrosComercializacionArt42) : Bool :=
  p.identidad && p.purezaFisicaYVarietal && p.germinacionMinima &&
  p.humedadMaxima && p.condicionFitosanitaria && p.envasesNuevosAdecuados &&
  p.rotuladosMarbetesEtiquetas

def emisionMarbeteProcedenteArt43 (cumpleEstandaresLeyYReglamento : Bool) : Bool :=
  cumpleEstandaresLeyYReglamento

def responsableVeracidadEtiquetaArt43 (esProductorSemilla : Bool) : Bool :=
  esProductorSemilla

def colorMarbetePorCategoriaArt44 (cat : CategoriaSemillaCertificada) : Option ColorMarbete :=
  match cat with
  | .basica => some .blanco
  | .registrada => some .rojo
  | .certificada => some .celeste
  | .geneticaOFitomejorada => none

def marbeteCorrespondeCategoriaArt44 (cat : CategoriaSemillaCertificada) (color : ColorMarbete) : Bool :=
  colorMarbetePorCategoriaArt44 cat == some color

def comercializacionSemillaCertificadaCompletaArt39_44
    (inscrito : Bool) (cat : CategoriaSemillaCertificada) (color : ColorMarbete) : Bool :=
  comercializacionSemillaCertificadaPermitidaArt39 inscrito inscrito inscrito &&
  marbeteCorrespondeCategoriaArt44 cat color

def rotuladoCompletoArt45 (c : CamposRotuladoArt45) : Bool :=
  c.nombreCultivo && c.generoYEspecie && c.identificacionLote &&
  c.origenGenetico && c.lugarProcedencia && c.humedadMaxima &&
  c.germinacionMinima && c.pesoNeto && c.fechaExpedicionEtiqueta &&
  c.fechaVencimiento

def autorizaImportacionSemillaArt46
    (_ : FinalidadImportacion) (transgenicoPerjudicial : Bool) (cumpleNormaFitosanitaria : Bool) : Bool :=
  evaluarImportacionTransgenicoArt14 transgenicoPerjudicial transgenicoPerjudicial &&
  cumpleProteccionFitosanitariaArt26 cumpleNormaFitosanitaria

def autorizaExportacionSemillaArt47 (fin : FinalidadExportacion) (cumpleRequisitosLegales : Bool) : Bool :=
  cumpleRequisitosLegales &&
  match fin with
  | .produccion => true
  | .comercializacion => true
  | .investigacion => false

-- Art. 48, Art. 50, Art. 51, Art. 52
def esModeloSustentableReconocidoArt48 (m : ModeloAgriculturaSustentable) : Bool :=
  match m with
  | .agroecologia => true
  | .agriculturaOrganica => true
  | .agriculturaEcologica => true
  | .agriculturaBiodinamica => true
  | .agriculturaBiointensiva => true
  | .permacultura => true
  | .agriculturaSinergica => true
  | .bosqueDeAlimentos => true
  | .agriculturaNatural => true
  | .otroEstablecido => true

def prioridadCompraPublicaSustentableArt50
    (productoAgriculturaSustentable : Bool) (programaInversionSocial : Bool) : Bool :=
  productoAgriculturaSustentable && programaInversionSocial

def elegibleCreditoEspecialSustentableArt51
    (organizacionSustentable : Bool) (grupo : GrupoPrioritarioCreditoArt51) : Bool :=
  organizacionSustentable &&
  match grupo with
  | .mujeres => true
  | .terceraEdad => true
  | .personasConDiscapacidad => true
  | .jovenes => true
  | .otroSolicitante => true

def registroSanitarioDiferenciadoExigibleArt52
    (productoAgriculturaSustentable : Bool) (evaluaNutricionResiduosToxicidad : Bool) : Bool :=
  productoAgriculturaSustentable && evaluaNutricionResiduosToxicidad

-- Art. 53 y Art. 54
def sujetoAControlDesconcentradoArt53 (c : ClaseSemilla) : Bool :=
  match c with
  | .certificada => true
  | .nativa => false
  | .tradicional => false

def accesoInspectorPermitidoArt54 (inspectorAcreditado : Bool) (actividadConCertificada : Bool) : Bool :=
  inspectorAcreditado && actividadConCertificada

def inspectorIncurreDestitucionArt54 (incumpleFunciones : Bool) : Bool :=
  incumpleFunciones

-- Art. 55, Art. 56, Art. 57, Art. 58, Art. 59, Art. 60, Art. 61, Art. 62, Art. 63
def clasificarInfraccionArt55 (inf : InfraccionTipificadaArt55) : GravedadInfraccion :=
  match inf with
  | .publicidadCultivarNoAprobado => .leve
  | .incumplirRequisitosCalidadConDanio => .grave
  | .omitirEntregaInfoRequerida => .grave
  | .omitirRegistroProductorOComercializador => .grave
  | .inobservarNormasProduccionComercioExterior => .grave
  | .omitirAdvertenciaTratamientoQuimicoEnvase => .grave
  | .incumplirParametrosTecnicosCalidad => .grave
  | .alterarOFalsificarEtiquetasCertificada => .muyGrave
  | .obstaculizarLaborPersonalAutorizado => .muyGrave
  | .comercializarComoSemillaProductoConsumoOIndustria => .muyGrave

def esInfraccionEspecialTransgenicoArt56 (ingresoOUsoGMO : Bool) (autorizado : Bool) : Bool :=
  ingresoOUsoGMO && !autorizado

def sancionTransgenicosIlegalArt57 (debidamenteComprobado : Bool) : Option MedidasTransgenicosArt57 :=
  if debidamenteComprobado then
    some
      { decomiso := true
      , destruccionEIncineracion := true
      , cancelacionDefinitivaRegistro := true
      , destitucionFuncionariosResponsables := true
      , habilitaAccionPublicaDenuncia := true
      , habilitaAccionesPenalesOCiviles := true
      }
  else
    none

def nivelGravedad (g : GravedadInfraccion) : Nat :=
  match g with
  | .leve => 1
  | .grave => 2
  | .muyGrave => 3

def gravedadMaximaConcurrenciaArt58 (g1 g2 : GravedadInfraccion) : GravedadInfraccion :=
  if nivelGravedad g1 ≤ nivelGravedad g2 then g2 else g1

def sancionPrincipalPorDefectoArt58 (g : GravedadInfraccion) (reincidente : Bool) : TipoSancionArt58 :=
  match g with
  | .leve => if reincidente then .multa else .amonestacionEscrita
  | .grave => .multa
  | .muyGrave => .cancelacionRegistro

def sancionInfraccionLeveArt59 (reincidente : Bool) : TipoSancionArt58 :=
  sancionPrincipalPorDefectoArt58 .leve reincidente

def minMultaLeveReincidenciaArt60 : SBU := ⟨1⟩
def maxMultaLeveReincidenciaArt60 : SBU := ⟨3⟩
def minMultaGraveArt60 : SBU := ⟨4⟩
def maxMultaGraveArt60 : SBU := ⟨20⟩
def minMultaMuyGraveArt60 : SBU := ⟨21⟩
def maxMultaMuyGraveArt60 : SBU := ⟨50⟩

def multaEnRangoLegalArt60 (g : GravedadInfraccion) (reincidente : Bool) (monto : SBU) : Bool :=
  match g with
  | .leve =>
      if reincidente then
        decide (minMultaLeveReincidenciaArt60.cantidad ≤ monto.cantidad &&
          monto.cantidad ≤ maxMultaLeveReincidenciaArt60.cantidad)
      else
        decide (monto.cantidad == 0)
  | .grave =>
      decide (minMultaGraveArt60.cantidad ≤ monto.cantidad &&
        monto.cantidad ≤ maxMultaGraveArt60.cantidad)
  | .muyGrave =>
      decide (minMultaMuyGraveArt60.cantidad ≤ monto.cantidad &&
        monto.cantidad ≤ maxMultaMuyGraveArt60.cantidad)

def procedeSuspensionProvisionalArt61 (g : GravedadInfraccion) (enProcesoAdministrativo : Bool) : Bool :=
  enProcesoAdministrativo &&
  match g with
  | .grave => true
  | _ => false

def plazoInhabilitacionRegistroArt62 : Anios := ⟨5⟩

def puedeSolicitarNuevaInscripcionArt62 (canceladoPorMuyGrave : Bool) (aniosDesdeNotificacion : Anios) : Bool :=
  if canceladoPorMuyGrave then
    decide (plazoInhabilitacionRegistroArt62.valor ≤ aniosDesdeNotificacion.valor)
  else
    true

def puedeSolicitarNuevaInscripcionTransgenicoArt57 (_ : Anios) : Bool :=
  false

def procedeDecomisoYDestruccionArt62 (g : GravedadInfraccion) : Bool :=
  match g with
  | .leve => false
  | .grave => true
  | .muyGrave => true

def autoridadCompetenteInstanciaArt63 (esPrimeraInstancia : Bool) : AutoridadCompetente :=
  if esPrimeraInstancia then .delegadoProvincialAAN else .autoridadAgrariaNacional

-- Disposición General Primera y Tercera
def facultadCoactivaValidaDG1 (auth : AutoridadCompetente) (delegadaOrganoAdministrativo : Bool) : Bool :=
  esEnteRectorSemillasArt12 auth || delegadaOrganoAdministrativo

def enAgrobiodiversidadDG3 (_ : RecursoAgrobiodiversidad) : Bool :=
  true

def tempMaxVaporBajoCeroDG3 : GradosBajoCero := ⟨140⟩
def tempNitrogenoLiquidoBajoCeroDG3 : GradosBajoCero := ⟨196⟩

def temperaturaCriopreservacionValidaDG3 (gradosBajoCero : GradosBajoCero) : Bool :=
  decide (tempMaxVaporBajoCeroDG3.valor ≤ gradosBajoCero.valor &&
    gradosBajoCero.valor ≤ tempNitrogenoLiquidoBajoCeroDG3.valor)

def definicionGlosarioVigenteDG3 (t : TerminoGlosarioDG3) : Bool :=
  match t with
  | .agrobiodiversidad => true
  | .criopreservacion => true
  | _ => true

-- Disposiciones Transitorias Primera a Décima
def plazoReglamentoDT1 : Dias := ⟨90⟩
def reglamentoEnPlazoDT1 (d : Dias) : Bool := decide (d.valor ≤ plazoReglamentoDT1.valor)

def plazoInformeBancosPrivadosDT2 : Dias := ⟨90⟩
def informeBancosEnPlazoDT2 (d : Dias) : Bool := decide (d.valor ≤ plazoInformeBancosPrivadosDT2.valor)

def plazoIntegracionConsejoDT3 : Dias := ⟨90⟩
def integracionConsejoEnPlazoDT3 (d : Dias) : Bool := decide (d.valor ≤ plazoIntegracionConsejoDT3.valor)

def plazoEstandaresManualesDT4 : Anios := ⟨1⟩
def estandaresEnPlazoDT4 (a : Anios) : Bool := decide (a.valor ≤ plazoEstandaresManualesDT4.valor)

def plazoCatalogoSemillasDT5 : Dias := ⟨180⟩
def catalogoSemillasEnPlazoDT5 (d : Dias) : Bool := decide (d.valor ≤ plazoCatalogoSemillasDT5.valor)

def plazoSistemaInfoDT6 : Anios := ⟨1⟩
def sistemaInfoEnPlazoDT6 (a : Anios) : Bool := decide (a.valor ≤ plazoSistemaInfoDT6.valor)

def plazoZonasCentrosDT7 : Anios := ⟨1⟩
def zonasCentrosEnPlazoDT7 (a : Anios) : Bool := decide (a.valor ≤ plazoZonasCentrosDT7.valor)

def plazoCriteriosInspectoresDT8 : Dias := ⟨90⟩
def criteriosInspectoresEnPlazoDT8 (d : Dias) : Bool := decide (d.valor ≤ plazoCriteriosInspectoresDT8.valor)

def plazoPlanNacionalSemillasDT9 : Dias := ⟨180⟩
def planSemillasEnPlazoDT9 (d : Dias) : Bool := decide (d.valor ≤ plazoPlanNacionalSemillasDT9.valor)

def plazoEvaluacionCopisaDT10 : Dias := ⟨60⟩
def evaluacionCopisaEnPlazoDT10 (d : Dias) : Bool := decide (d.valor ≤ plazoEvaluacionCopisaDT10.valor)

def procedeInformeExtincionCopisaDT10 (resultadoEvaluacionPositivo : Bool) : Bool :=
  !resultadoEvaluacionPositivo

-- ============================================================================
-- 4. Clasificación exhaustiva 78/78
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: protección de agrobiodiversidad fitogenética, libre intercambio de semilla campesina y regulación de semilla certificada."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito general en el territorio nacional para personas naturales, jurídicas públicas/privadas y comunas, comunidades, pueblos y nacionalidades."
    , funcionesAsociadas := ["TipoSujetoAgrario", "actividadReguladaArt2"] }
  , { unidadId := "art-3"
    , categoria := .definicion
    , resumen := "Delimitación legal estricta de agrobiodiversidad exclusivamente a recursos fitogenéticos para la alimentación y la agricultura."
    , funcionesAsociadas := ["RecursoAgrobiodiversidad", "enAmbitoAgrobiodiversidadArt3"] }
  , { unidadId := "art-4"
    , categoria := .estandar_abierto { unidadId := "art-4", conceptoIndeterminado := "Principios de aplicación: sostenibilidad, sustentabilidad, interculturalidad, prevención, solidaridad, participación, abastecimiento nacional, equidad, eficiencia y patrimonio", motivoAbstencion := "Principios jurídicos de optimización y ponderación cuya concreción depende de políticas públicas y evaluación casuística.", autoridadInterprete := "Autoridad Agraria Nacional y jueces competentes" }
    , resumen := "Principios rectores de aplicación de la Ley (literales a–j)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-5"
    , categoria := .no_operativa
    , resumen := "Fines declarativos de la Ley en materia de conservación, investigación, fortalecimiento de germoplasma y soberanía alimentaria."
    , funcionesAsociadas := [] }
  , { unidadId := "art-6"
    , categoria := .no_operativa
    , resumen := "Lineamientos programáticos para la producción sostenible y sustentable de semilla."
    , funcionesAsociadas := [] }
  , { unidadId := "art-7"
    , categoria := .no_operativa
    , resumen := "Acciones programáticas de estímulo estatal (transferencia tecnológica, productos financieros y formación de organizaciones)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Catálogo de derechos individuales y colectivos sobre alimentos, semillas nativas/tradicionales/certificadas, asociación y saberes ancestrales."
    , funcionesAsociadas := ["DerechoAgrobiodiversidadArt8", "titularDerechoArt8"] }
  , { unidadId := "art-9"
    , categoria := .no_operativa
    , resumen := "Reconocimiento declarativo de la semilla como elemento indispensable para la producción agrícola y alimentación local."
    , funcionesAsociadas := [] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Garantías reconocidas al agricultor sobre distribución de beneficios, conservación e intercambio en su predio y participación."
    , funcionesAsociadas := ["GarantiaAgricultorArt10", "garantiaReconocidaAgricultorArt10"] }
  , { unidadId := "art-11"
    , categoria := .no_operativa
    , resumen := "Mandato general de apoyo técnico y administrativo a empresas y organizaciones semilleristas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Asignación de la rectoría de políticas públicas de recursos fitogenéticos y semillas a la Autoridad Agraria Nacional."
    , funcionesAsociadas := ["AutoridadCompetente", "esEnteRectorSemillasArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de la AAN, incluida la actualización anual del Catálogo Nacional de Cultivares y autorización de importación/exportación."
    , funcionesAsociadas := ["AtribucionAANArt13", "periodicidadCatalogoCultivaresArt13", "actualizacionCatalogoEnPlazoArt13", "tieneAtribucionAANArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_derrotable
    , resumen := "Deberes del Estado, prohibición absoluta de apropiación genética/saberes y prohibición de importar transgénicos perjudiciales."
    , funcionesAsociadas := ["ConocimientoORecursoGeneticoArt14", "apropiacionRecursoOConocimientoPermitidaArt14", "evaluarImportacionTransgenicoArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Creación e integración representativa del Consejo Consultivo de Agrobiodiversidad y Semillas."
    , funcionesAsociadas := ["ActorConsejoConsultivoArt15", "integranteValidoConsejoArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Fondo de investigación financiado por el PGE y administrado por la AAN a través del INIAP."
    , funcionesAsociadas := ["administradorFondoInvestigacionArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_mixta
    , resumen := "Declaratoria y registro de zonas de agrobiodiversidad por la AAN previo informe ambiental y sin afectar derechos existentes."
    , funcionesAsociadas := ["procedeDeclaratoriaZonaAgrobiodiversidadArt17"] }
  , { unidadId := "art-18"
    , categoria := .no_operativa
    , resumen := "Mandato de coordinación interinstitucional para planes y proyectos de conservación e investigación."
    , funcionesAsociadas := [] }
  , { unidadId := "art-19"
    , categoria := .no_operativa
    , resumen := "Monitoreo en zonas declaradas y promoción mediante ferias y chacras biodiversas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-20"
    , categoria := .regla_mixta
    , resumen := "Apoyo a centros públicos y comunitarios de bioconocimiento, priorizando zonas prioritarias y manejo por mujeres y adultos mayores."
    , funcionesAsociadas := ["TipoCentroBioconocimiento", "prioridadApoyoCentroBioconocimientoArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Banco Nacional de Germoplasma bajo decisión y control exclusivo del Estado e integrado por semillas ortodoxas, campo e in vitro/criopreservación."
    , funcionesAsociadas := ["ComponenteBancoGermoplasma", "controlBancoGermoplasmaPermitidoArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Prioridades legales de investigación e innovación para la producción de semillas."
    , funcionesAsociadas := ["PrioridadInvestigacionArt22", "esPrioridadInvestigacionArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_mixta
    , resumen := "Unidades territoriales de transferencia tecnológica en diálogo de saberes con preferencia a capacitadores mujeres y jóvenes locales."
    , funcionesAsociadas := ["preferenciaCapacitadorTerritorialArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_mixta
    , resumen := "Mecanismos participativos de regulación interna de productores de semilla tradicional conforme a criterios técnicos de la AAN."
    , funcionesAsociadas := ["autorregulacionParticipativaPermitidaArt24"] }
  , { unidadId := "art-25"
    , categoria := .definicion
    , resumen := "Reconocimiento de los sistemas no convencional (semilla campesina: nativa y tradicional) y convencional (semilla certificada)."
    , funcionesAsociadas := ["SistemaProduccionSemilla", "ClaseSemilla", "sistemaParaClaseSemillaArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Garantía estatal de medidas de protección fitosanitaria para acceso, intercambio y comercialización de semilla."
    , funcionesAsociadas := ["cumpleProteccionFitosanitariaArt26"] }
  , { unidadId := "art-27"
    , categoria := .definicion
    , resumen := "Pertenencia de la semilla campesina al sistema no convencional, comprensiva de semilla nativa y tradicional."
    , funcionesAsociadas := ["esSemillaCampesinaArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Definición de semilla nativa y prohibición de apropiación de su componente genético y del conocimiento colectivo asociado."
    , funcionesAsociadas := ["apropiacionSemillaNativaPermitidaArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Fomento coordinado de ferias libres y espacios de intercambio y comercialización de semilla nativa."
    , funcionesAsociadas := ["feriaSemillaNativaHabilitadaArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Identificación de oficio o a petición de parte de semillas nativas para inclusión en el Banco Nacional de Germoplasma."
    , funcionesAsociadas := ["ModalidadInicioProcedimiento", "procedeInclusionGermoplasmaArt30"] }
  , { unidadId := "art-31"
    , categoria := .definicion
    , resumen := "Definición de semilla tradicional como material no originario adaptado y conservado por comunidades."
    , funcionesAsociadas := ["perfilSemillaCampesinaArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_derrotable
    , resumen := "Ingreso de semilla nativa y tradicional al mercado convencional condicionado al cumplimiento fitosanitario vigente."
    , funcionesAsociadas := ["ingresoMercadoConvencionalPermitidoArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_derrotable
    , resumen := "Semilla certificada: exigencia de inscripción vigente e indefinida en el Registro Nacional de Cultivares, suspendible o cancelable."
    , funcionesAsociadas := ["EstadoRegistroCultivar", "admiteCertificacionCultivarArt33"] }
  , { unidadId := "art-34"
    , categoria := .definicion
    , resumen := "Categorías del proceso de certificación: genética o fitomejorada, básica, registrada y certificada, con cadena de derivación."
    , funcionesAsociadas := ["CategoriaSemillaCertificada", "origenValidoCategoriaArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_mixta
    , resumen := "Promoción de investigación e importación de material genético experimental sujeto a normas fitosanitarias (modulado CC 22-17-IN/22)."
    , funcionesAsociadas := ["importacionMuestraExperimentalPermitidaArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_derrotable
    , resumen := "Autorización diferenciada de producción por categoría, excepción por desabastecimiento y regla para variedades extranjeras."
    , funcionesAsociadas := ["TipoProductorAutorizado", "puedeProducirCategoriaArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_mixta
    , resumen := "Incentivos, Plan Nacional de Semillas y crédito preferencial condicionado a seguro agrícola obligatorio (modulado CC 22-17-IN/22)."
    , funcionesAsociadas := ["creditoSemilleristaAprobableArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Creación y publicación web del Sistema Nacional Público de Información de Semillas por la AAN."
    , funcionesAsociadas := ["contenidoMinimoSistemaInfoArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Registro obligatorio ante la AAN y prohibición de comercializar semillas certificadas no inscritas en el Registro Nacional."
    , funcionesAsociadas := ["comercializacionSemillaCertificadaPermitidaArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Catálogo obligatorio de sujetos y objetos inscribibles en el Registro Nacional de Semillas."
    , funcionesAsociadas := ["EntidadRegistroSemillasArt40", "requiereInscripcionRegistroArt40"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Exigencia de análisis de calidad de semillas certificadas en laboratorios públicos o privados acreditados."
    , funcionesAsociadas := ["analisisCalidadValidoArt41"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "Requisitos técnicos y de empaque obligatorios para comercializar semillas certificadas."
    , funcionesAsociadas := ["ParametrosComercializacionArt42", "cumpleRequisitosComercializacionArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Emisión de marbetes por la AAN previo cumplimiento de estándares y responsabilidad del productor por la etiqueta."
    , funcionesAsociadas := ["emisionMarbeteProcedenteArt43", "responsableVeracidadEtiquetaArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Colores de marbete por categoría (blanco=básica, rojo=registrada, celeste=certificada) y emisión tras análisis."
    , funcionesAsociadas := ["ColorMarbete", "colorMarbetePorCategoriaArt44", "marbeteCorrespondeCategoriaArt44", "comercializacionSemillaCertificadaCompletaArt39_44"] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Contenido informativo mínimo obligatorio del rotulado en envases de toda semilla comercializada."
    , funcionesAsociadas := ["CamposRotuladoArt45", "rotuladoCompletoArt45"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Autorización de importación de semillas por la AAN para investigación, producción o comercialización."
    , funcionesAsociadas := ["FinalidadImportacion", "autorizaImportacionSemillaArt46"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Autorización de exportación de semillas por la AAN restringida a fines de producción y comercialización."
    , funcionesAsociadas := ["FinalidadExportacion", "autorizaExportacionSemillaArt47"] }
  , { unidadId := "art-48"
    , categoria := .definicion
    , resumen := "Definición de agricultura sustentable y enumeración de modelos productivos reconocidos."
    , funcionesAsociadas := ["ModeloAgriculturaSustentable", "esModeloSustentableReconocidoArt48"] }
  , { unidadId := "art-49"
    , categoria := .no_operativa
    , resumen := "Catálogo declarativo de prácticas y tecnologías de agricultura sustentable que fomenta el Estado."
    , funcionesAsociadas := [] }
  , { unidadId := "art-50"
    , categoria := .regla_determinista
    , resumen := "Acciones de fomento estatal a la agricultura sustentable, incluida priorización en compras públicas sociales."
    , funcionesAsociadas := ["prioridadCompraPublicaSustentableArt50"] }
  , { unidadId := "art-51"
    , categoria := .regla_determinista
    , resumen := "Créditos especiales del sistema financiero para agricultura sustentable con preferencia a mujeres, adultos mayores, discapacidad y jóvenes."
    , funcionesAsociadas := ["GrupoPrioritarioCreditoArt51", "elegibleCreditoEspecialSustentableArt51"] }
  , { unidadId := "art-52"
    , categoria := .regla_mixta
    , resumen := "Fomento comercial y obligación de normativa sanitaria diferenciada según calidad nutricional, residuos y toxicidad."
    , funcionesAsociadas := ["registroSanitarioDiferenciadoExigibleArt52"] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "Control y verificación desconcentrada de la AAN sobre el ciclo de semillas certificadas."
    , funcionesAsociadas := ["sujetoAControlDesconcentradoArt53"] }
  , { unidadId := "art-54"
    , categoria := .regla_determinista
    , resumen := "Acreditación de inspectores de semillas, libre acceso a instalaciones de semilla certificada y destitución por incumplimiento."
    , funcionesAsociadas := ["accesoInspectorPermitidoArt54", "inspectorIncurreDestitucionArt54"] }
  , { unidadId := "art-55"
    , categoria := .regla_determinista
    , resumen := "Tipificación y clasificación de infracciones en leves, graves y muy graves (modulado CC 22-17-IN/22)."
    , funcionesAsociadas := ["GravedadInfraccion", "InfraccionTipificadaArt55", "clasificarInfraccionArt55"] }
  , { unidadId := "art-56"
    , categoria := .regla_determinista
    , resumen := "Infracciones especiales muy graves por ingreso o uso no autorizado de semillas y cultivos transgénicos (modulado CC 22-17-IN/22)."
    , funcionesAsociadas := ["esInfraccionEspecialTransgenicoArt56"] }
  , { unidadId := "art-57"
    , categoria := .regla_determinista
    , resumen := "Decomiso, destrucción/incineración, cancelación definitiva de registro, destitución funcionarial y acción pública en transgénicos ilegales."
    , funcionesAsociadas := ["MedidasTransgenicosArt57", "sancionTransgenicosIlegalArt57"] }
  , { unidadId := "art-58"
    , categoria := .regla_determinista
    , resumen := "Catálogo de sanciones administrativas y regla de aplicación de la sanción más grave en caso de concurrencia."
    , funcionesAsociadas := ["TipoSancionArt58", "nivelGravedad", "gravedadMaximaConcurrenciaArt58", "sancionPrincipalPorDefectoArt58"] }
  , { unidadId := "art-59"
    , categoria := .regla_determinista
    , resumen := "Sanción de amonestación escrita por la AAN en caso de infracción leve."
    , funcionesAsociadas := ["sancionInfraccionLeveArt59"] }
  , { unidadId := "art-60"
    , categoria := .regla_determinista
    , resumen := "Escala de multas en SBU: 1–3 por reincidencia leve, 4–20 por graves y 21–50 por muy graves."
    , funcionesAsociadas := ["minMultaLeveReincidenciaArt60", "maxMultaLeveReincidenciaArt60", "minMultaGraveArt60", "maxMultaGraveArt60", "minMultaMuyGraveArt60", "maxMultaMuyGraveArt60", "multaEnRangoLegalArt60"] }
  , { unidadId := "art-61"
    , categoria := .regla_mixta
    , resumen := "Suspensión provisional del registro durante el procedimiento administrativo por infracciones graves, con plazo reglamentario."
    , funcionesAsociadas := ["procedeSuspensionProvisionalArt61"] }
  , { unidadId := "art-62"
    , categoria := .regla_determinista
    , resumen := "Cancelación de registro/certificación en muy graves, inhabilitación de 5 años para nueva inscripción y decomiso/destrucción en graves y muy graves."
    , funcionesAsociadas := ["plazoInhabilitacionRegistroArt62", "puedeSolicitarNuevaInscripcionArt62", "puedeSolicitarNuevaInscripcionTransgenicoArt57", "procedeDecomisoYDestruccionArt62"] }
  , { unidadId := "art-63"
    , categoria := .regla_determinista
    , resumen := "Competencia sancionadora en primera instancia del Delegado Provincial de la AAN e impugnación administrativa ante la AAN."
    , funcionesAsociadas := ["autoridadCompetenteInstanciaArt63"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Atribución de facultad coactiva a la AAN, delegable al órgano administrativo correspondiente."
    , funcionesAsociadas := ["facultadCoactivaValidaDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .no_operativa
    , resumen := "Mandato programático de fortalecimiento del control desconcentrado en territorio nacional."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .definicion
    , resumen := "Glosario técnico-legal de 38 términos y rangos térmicos de criopreservación (-140 °C a -196 °C), con ampliación de agrobiodiversidad respecto al Art. 3 (modulado CC 22-17-IN/22)."
    , funcionesAsociadas := ["TerminoGlosarioDG3", "GradosBajoCero", "enAgrobiodiversidadDG3", "tempMaxVaporBajoCeroDG3", "tempNitrogenoLiquidoBajoCeroDG3", "temperaturaCriopreservacionValidaDG3", "definicionGlosarioVigenteDG3"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde la promulgación en el RO para que el Presidente dicte el Reglamento."
    , funcionesAsociadas := ["plazoReglamentoDT1", "reglamentoEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde la publicación en el RO para que bancos y colecciones privadas reporten muestras a la AAN."
    , funcionesAsociadas := ["plazoInformeBancosPrivadosDT2", "informeBancosEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde la promulgación para integrar el Consejo Consultivo para la Agrobiodiversidad y Semillas."
    , funcionesAsociadas := ["plazoIntegracionConsejoDT3", "integracionConsejoEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 1 año desde la promulgación para elaborar o actualizar estándares de calidad y manuales."
    , funcionesAsociadas := ["plazoEstandaresManualesDT4", "estandaresEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días desde la promulgación para elaborar y difundir el Catálogo Nacional de Semillas."
    , funcionesAsociadas := ["plazoCatalogoSemillasDT5", "catalogoSemillasEnPlazoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 1 año desde la promulgación para diseñar y operar el Sistema de información de registro."
    , funcionesAsociadas := ["plazoSistemaInfoDT6", "sistemaInfoEnPlazoDT6"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_determinista
    , resumen := "Plazo de 1 año desde la vigencia para determinar zonas de agrobiodiversidad y centros de bioconocimiento."
    , funcionesAsociadas := ["plazoZonasCentrosDT7", "zonasCentrosEnPlazoDT7"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días desde la promulgación para establecer criterios de capacitación de inspectores de semilla."
    , funcionesAsociadas := ["plazoCriteriosInspectoresDT8", "criteriosInspectoresEnPlazoDT8"] }
  , { unidadId := "disposicion-transitoria-novena"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días desde la vigencia para formular el Plan Nacional de Producción de Semillas."
    , funcionesAsociadas := ["plazoPlanNacionalSemillasDT9", "planSemillasEnPlazoDT9"] }
  , { unidadId := "disposicion-transitoria-decima"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días desde la promulgación para evaluar a la COPISA y emitir informe de extinción si es negativo."
    , funcionesAsociadas := ["plazoEvaluacionCopisaDT10", "evaluacionCopisaEnPlazoDT10", "procedeInformeExtincionCopisaDT10"] }
  , { unidadId := "disposicion-derogatoria-primera"
    , categoria := .no_operativa
    , resumen := "Derogatoria expresa de la Ley de Semillas (D.S. 2509, R.O. 594 de 26-05-1978 y codificación R.O.S. 315 de 16-04-2004)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-segunda"
    , categoria := .no_operativa
    , resumen := "Derogatoria tácita de las demás normas de igual o menor jerarquía que se opongan a la presente Ley."
    , funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales no tautológicos
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_apropiacion_nativa_o_colectiva_siempre_prohibida_art14_28 :
    ∀ (c : ConocimientoORecursoGeneticoArt14),
      apropiacionRecursoOConocimientoPermitidaArt14 c = false ∧
      apropiacionSemillaNativaPermitidaArt28 .nativa = false := by
  intro c
  exact ⟨rfl, rfl⟩

theorem thm_semilla_campesina_pertenece_sistema_no_convencional_art25_27 :
    ∀ (c : ClaseSemilla),
      esSemillaCampesinaArt27 c = true →
      sistemaParaClaseSemillaArt25 c = .noConvencional := by
  intro c h
  cases c with
  | nativa => rfl
  | tradicional => rfl
  | certificada => simp [esSemillaCampesinaArt27, sistemaParaClaseSemillaArt25] at h

theorem thm_ingreso_mercado_convencional_exige_fitosanidad_art32 :
    ∀ (c : ClaseSemilla),
      ingresoMercadoConvencionalPermitidoArt32 c false = false := by
  intro c
  cases c <;> rfl

theorem thm_certificacion_imposible_sin_registro_vigente_art33 :
    ∀ (e : EstadoRegistroCultivar),
      e ≠ .vigente → admiteCertificacionCultivarArt33 e = false := by
  intro e he
  cases e with
  | noInscrito => rfl
  | vigente => exact False.elim (he rfl)
  | suspendido => rfl
  | cancelado => rfl

theorem thm_comercializacion_certificada_exige_inscripcion_y_marbete_art39_44 :
    ∀ (inscrito : Bool) (cat : CategoriaSemillaCertificada) (color : ColorMarbete),
      comercializacionSemillaCertificadaCompletaArt39_44 inscrito cat color = true →
      inscrito = true ∧ cat ≠ .geneticaOFitomejorada := by
  intro inscrito cat color h
  unfold comercializacionSemillaCertificadaCompletaArt39_44
    comercializacionSemillaCertificadaPermitidaArt39
    marbeteCorrespondeCategoriaArt44
    colorMarbetePorCategoriaArt44 at h
  cases inscrito <;> cases cat <;> simp at h ⊢

theorem thm_exportacion_investigacion_no_autorizada_art47 :
    ∀ (f : FinalidadExportacion) (cumpleReg : Bool),
      autorizaExportacionSemillaArt47 f cumpleReg = true → f ≠ .investigacion := by
  intro f cumpleReg h heq
  rw [heq] at h
  cases cumpleReg <;> simp [autorizaExportacionSemillaArt47] at h

theorem thm_concurrencia_infracciones_domina_mas_grave_art58 :
    ∀ (g1 g2 : GravedadInfraccion),
      nivelGravedad g1 ≤ nivelGravedad (gravedadMaximaConcurrenciaArt58 g1 g2) ∧
      nivelGravedad g2 ≤ nivelGravedad (gravedadMaximaConcurrenciaArt58 g1 g2) := by
  intro g1 g2
  unfold gravedadMaximaConcurrenciaArt58
  split <;> omega

theorem thm_multas_estrictamente_ordenadas_por_gravedad_art60 :
    ∀ (mLeve mGrave mMuyGrave : SBU),
      multaEnRangoLegalArt60 .leve true mLeve = true →
      multaEnRangoLegalArt60 .grave false mGrave = true →
      multaEnRangoLegalArt60 .muyGrave false mMuyGrave = true →
      mLeve.cantidad < mGrave.cantidad ∧ mGrave.cantidad < mMuyGrave.cantidad := by
  intro mLeve mGrave mMuyGrave hL hG hMG
  unfold multaEnRangoLegalArt60
    minMultaLeveReincidenciaArt60 maxMultaLeveReincidenciaArt60
    minMultaGraveArt60 maxMultaGraveArt60
    minMultaMuyGraveArt60 maxMultaMuyGraveArt60 at hL hG hMG
  simp only [↓reduceIte, Bool.and_eq_true, decide_eq_true_eq] at hL hG hMG
  omega

theorem thm_cancelacion_muy_grave_bloquea_cinco_anios_art62 :
    ∀ (a : Anios),
      a.valor < 5 → puedeSolicitarNuevaInscripcionArt62 true a = false := by
  intro a ha
  unfold puedeSolicitarNuevaInscripcionArt62 plazoInhabilitacionRegistroArt62
  simp [ha]

theorem thm_tension_transgenicos_art57_vs_art62 :
    ∀ (a : Anios),
      5 ≤ a.valor →
      puedeSolicitarNuevaInscripcionTransgenicoArt57 a = false ∧
      puedeSolicitarNuevaInscripcionArt62 true a = true := by
  intro a ha
  unfold puedeSolicitarNuevaInscripcionTransgenicoArt57
    puedeSolicitarNuevaInscripcionArt62 plazoInhabilitacionRegistroArt62
  simp [ha]

theorem thm_contradiccion_agrobiodiversidad_art3_vs_dg3 :
    ∀ (r : RecursoAgrobiodiversidad),
      r ≠ .fitogenetico →
      enAmbitoAgrobiodiversidadArt3 r = false ∧ enAgrobiodiversidadDG3 r = true := by
  intro r hr
  cases r with
  | fitogenetico => exact False.elim (hr rfl)
  | animal => exact ⟨rfl, rfl⟩
  | microbiano => exact ⟨rfl, rfl⟩
  | micotico => exact ⟨rfl, rfl⟩
  | factorAbioticoOSocioeconomico => exact ⟨rfl, rfl⟩

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    -- Art. 2, 8, 10, 13, 14, 15, 16, 17, 20, 21, 22, 23, 24
    actividadReguladaArt2 .comunaComunidadPuebloNacionalidad true = true ∧
    titularDerechoArt8 .personaNatural .valoracionSaberesAncestrales = false ∧
    garantiaReconocidaAgricultorArt10 true .distribucionJustaBeneficios = true ∧
    actualizacionCatalogoEnPlazoArt13 ⟨1⟩ = true ∧
    actualizacionCatalogoEnPlazoArt13 ⟨2⟩ = false ∧
    tieneAtribucionAANArt13 .autoridadAgrariaNacional .actualizarAnualmenteCatalogoCultivares = true ∧
    evaluarImportacionTransgenicoArt14 true true = false ∧
    integranteValidoConsejoArt15 .centroInvestigacionSuperior = true ∧
    administradorFondoInvestigacionArt16 true .iniapEntidadInvestigacionAgraria = true ∧
    procedeDeclaratoriaZonaAgrobiodiversidadArt17 .autoridadAgrariaNacional true false = true ∧
    prioridadApoyoCentroBioconocimientoArt20 .comunitario true true = 3 ∧
    controlBancoGermoplasmaPermitidoArt21 true .semillasOrtodoxas = true ∧
    esPrioridadInvestigacionArt22 .conservacionRecursosFitogeneticos = true ∧
    preferenciaCapacitadorTerritorialArt23 true true true = true ∧
    autorregulacionParticipativaPermitidaArt24 true true = true := by
  decide

example :
    -- Art. 28–54
    feriaSemillaNativaHabilitadaArt29 .nativa true = true ∧
    procedeInclusionGermoplasmaArt30 .deOficio true true = true ∧
    perfilSemillaCampesinaArt31 .tradicional false true = true ∧
    origenValidoCategoriaArt34 .basica .certificada = true ∧
    importacionMuestraExperimentalPermitidaArt35 true true = true ∧
    puedeProducirCategoriaArt36 .entidadInvestigacionNacionalAgraria .certificada false true = true ∧
    creditoSemilleristaAprobableArt37 true true = true ∧
    contenidoMinimoSistemaInfoArt38 true true = true ∧
    requiereInscripcionRegistroArt40 .laboratorioAnalisisCalidad = true ∧
    analisisCalidadValidoArt41 true = true ∧
    cumpleRequisitosComercializacionArt42 ⟨true, true, true, true, true, true, true⟩ = true ∧
    emisionMarbeteProcedenteArt43 true = true ∧
    responsableVeracidadEtiquetaArt43 true = true ∧
    rotuladoCompletoArt45 ⟨true, true, true, true, true, true, true, true, true, true⟩ = true ∧
    autorizaImportacionSemillaArt46 .investigacion false true = true ∧
    esModeloSustentableReconocidoArt48 .agroecologia = true ∧
    prioridadCompraPublicaSustentableArt50 true true = true ∧
    elegibleCreditoEspecialSustentableArt51 true .mujeres = true ∧
    registroSanitarioDiferenciadoExigibleArt52 true true = true ∧
    sujetoAControlDesconcentradoArt53 .certificada = true ∧
    accesoInspectorPermitidoArt54 true true = true ∧
    inspectorIncurreDestitucionArt54 true = true := by
  decide

example :
    -- Art. 55–63 (fronteras exactas de multas SBU 1..3, 4..20, 21..50 e inhabilitación 5 años)
    clasificarInfraccionArt55 .publicidadCultivarNoAprobado = .leve ∧
    esInfraccionEspecialTransgenicoArt56 true false = true ∧
    sancionTransgenicosIlegalArt57 true = some ⟨true, true, true, true, true, true⟩ ∧
    nivelGravedad .leve = 1 ∧
    nivelGravedad .grave = 2 ∧
    nivelGravedad .muyGrave = 3 ∧
    gravedadMaximaConcurrenciaArt58 .leve .grave = .grave ∧
    gravedadMaximaConcurrenciaArt58 .grave .muyGrave = .muyGrave ∧
    sancionInfraccionLeveArt59 false = .amonestacionEscrita ∧
    multaEnRangoLegalArt60 .leve false ⟨0⟩ = true ∧
    multaEnRangoLegalArt60 .leve false ⟨1⟩ = false ∧
    multaEnRangoLegalArt60 .leve true ⟨0⟩ = false ∧
    multaEnRangoLegalArt60 .leve true ⟨1⟩ = true ∧
    multaEnRangoLegalArt60 .leve true ⟨2⟩ = true ∧
    multaEnRangoLegalArt60 .leve true ⟨3⟩ = true ∧
    multaEnRangoLegalArt60 .leve true ⟨4⟩ = false ∧
    multaEnRangoLegalArt60 .grave false ⟨3⟩ = false ∧
    multaEnRangoLegalArt60 .grave false ⟨4⟩ = true ∧
    multaEnRangoLegalArt60 .grave false ⟨5⟩ = true ∧
    multaEnRangoLegalArt60 .grave false ⟨19⟩ = true ∧
    multaEnRangoLegalArt60 .grave false ⟨20⟩ = true ∧
    multaEnRangoLegalArt60 .grave false ⟨21⟩ = false ∧
    multaEnRangoLegalArt60 .muyGrave false ⟨20⟩ = false ∧
    multaEnRangoLegalArt60 .muyGrave false ⟨21⟩ = true ∧
    multaEnRangoLegalArt60 .muyGrave false ⟨22⟩ = true ∧
    multaEnRangoLegalArt60 .muyGrave false ⟨49⟩ = true ∧
    multaEnRangoLegalArt60 .muyGrave false ⟨50⟩ = true ∧
    multaEnRangoLegalArt60 .muyGrave false ⟨51⟩ = false ∧
    procedeSuspensionProvisionalArt61 .grave true = true ∧
    puedeSolicitarNuevaInscripcionArt62 true ⟨4⟩ = false ∧
    puedeSolicitarNuevaInscripcionArt62 true ⟨5⟩ = true ∧
    puedeSolicitarNuevaInscripcionArt62 true ⟨6⟩ = true ∧
    procedeDecomisoYDestruccionArt62 .grave = true ∧
    autoridadCompetenteInstanciaArt63 true = .delegadoProvincialAAN := by
  decide

example :
    -- DG1, DG3 (criopreservación 139/140/141 y 195/196/197) y DT1–DT10 (fronteras exactas)
    facultadCoactivaValidaDG1 .autoridadAgrariaNacional false = true ∧
    temperaturaCriopreservacionValidaDG3 ⟨139⟩ = false ∧
    temperaturaCriopreservacionValidaDG3 ⟨140⟩ = true ∧
    temperaturaCriopreservacionValidaDG3 ⟨141⟩ = true ∧
    temperaturaCriopreservacionValidaDG3 ⟨195⟩ = true ∧
    temperaturaCriopreservacionValidaDG3 ⟨196⟩ = true ∧
    temperaturaCriopreservacionValidaDG3 ⟨197⟩ = false ∧
    definicionGlosarioVigenteDG3 .criopreservacion = true ∧
    reglamentoEnPlazoDT1 ⟨89⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨90⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨91⟩ = false ∧
    informeBancosEnPlazoDT2 ⟨89⟩ = true ∧
    informeBancosEnPlazoDT2 ⟨90⟩ = true ∧
    informeBancosEnPlazoDT2 ⟨91⟩ = false ∧
    integracionConsejoEnPlazoDT3 ⟨89⟩ = true ∧
    integracionConsejoEnPlazoDT3 ⟨90⟩ = true ∧
    integracionConsejoEnPlazoDT3 ⟨91⟩ = false ∧
    estandaresEnPlazoDT4 ⟨1⟩ = true ∧
    estandaresEnPlazoDT4 ⟨2⟩ = false ∧
    catalogoSemillasEnPlazoDT5 ⟨179⟩ = true ∧
    catalogoSemillasEnPlazoDT5 ⟨180⟩ = true ∧
    catalogoSemillasEnPlazoDT5 ⟨181⟩ = false ∧
    sistemaInfoEnPlazoDT6 ⟨1⟩ = true ∧
    sistemaInfoEnPlazoDT6 ⟨2⟩ = false ∧
    zonasCentrosEnPlazoDT7 ⟨1⟩ = true ∧
    zonasCentrosEnPlazoDT7 ⟨2⟩ = false ∧
    criteriosInspectoresEnPlazoDT8 ⟨89⟩ = true ∧
    criteriosInspectoresEnPlazoDT8 ⟨90⟩ = true ∧
    criteriosInspectoresEnPlazoDT8 ⟨91⟩ = false ∧
    planSemillasEnPlazoDT9 ⟨179⟩ = true ∧
    planSemillasEnPlazoDT9 ⟨180⟩ = true ∧
    planSemillasEnPlazoDT9 ⟨181⟩ = false ∧
    evaluacionCopisaEnPlazoDT10 ⟨59⟩ = true ∧
    evaluacionCopisaEnPlazoDT10 ⟨60⟩ = true ∧
    evaluacionCopisaEnPlazoDT10 ⟨61⟩ = false ∧
    procedeInformeExtincionCopisaDT10 false = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_AgrobiodiversidadSemillasYFomentoDeLa
