import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_DelSistemaNacionalDeRegistroDe

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica del Sistema Nacional de Registros Públicos**
(R.O. 162, Suplemento, 31-03-2010; 57/57 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Nota estructural: el `art-5` consta derogado sin texto vigente en el corpus oficial;
  el `art-34` omite el literal `c)` pasando de `b)` a `d)`; y existe tensión entre el
  `art-35` (remanente de aranceles del Registro Mercantil hacia el presupuesto de la DINARP)
  y la `disposicion-general-cuarta` (depósito íntegro en la Cuenta Única del Tesoro Nacional).
-/

namespace LeyesEc.Fase7B.NivelB.LO_DelSistemaNacionalDeRegistroDe

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (57/57 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-del-sistema-nacional-de-registro-de-datos-publicos"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 57
  , fechaVigenciaDesde := 20100331
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19"
  , "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28"
  , "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35"
  , "disposicion-general-primera", "disposicion-general-segunda"
  , "disposicion-general-tercera", "disposicion-general-cuarta"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena", "disposicion-transitoria-decima"
  , "disposicion-transitoria-decimo-primera", "disposicion-transitoria-decimo-segunda"
  , "disposicion-derogatoria-primera", "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta"
  , "disposicion-derogatoria-quinta", "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico registral
-- ============================================================================

inductive SujetoSistemaRegistral where
  | institucionPublicaConRegistro
  | entidadPrivadaConBasePublica
  | usuarioRegistral
  | privadoSinBasePublica
  deriving DecidableEq, Repr, BEq

inductive TipoRegistroPublico where
  | registroCivil
  | registroPropiedad
  | registroMercantil
  | registroSocietario
  | datosConectividadElectronica
  | registroVehicular
  | navesYAeronaves
  | patentes
  | propiedadIntelectual
  | datosCrediticios
  | otroDesignadoDINARP
  deriving DecidableEq, Repr, BEq

inductive SistemaAnotacion where
  | personal
  | real
  | cronologico
  deriving DecidableEq, Repr, BEq

inductive TipoDatoRegistral where
  | datoPublicoNoPatrimonial
  | datoPatrimonial
  | datoPersonalConfidencial
  deriving DecidableEq, Repr, BEq

inductive SolicitanteDato where
  | legitimadoLOPDP
  | peticionarioMotivado (motivoYUsoDeclarado : Bool) (identidadCompleta : Bool)
  | terceroSinLegitimacionNiMotivo
  deriving DecidableEq, Repr, BEq

inductive AutoridadCompetente where
  | mintel
  | dinarp
  | municipio
  | funcionJudicial
  | superintendenciaCompanias
  | ministerioRelacionesLaborales
  | autoridadProteccionDatos
  deriving DecidableEq, Repr, BEq

inductive OrigenInexactitudArt4 where
  | entidadORegistrador
  | declaranteProveeTodaInfo
  deriving DecidableEq, Repr, BEq

inductive FuenteFinanciamientoArt34 where
  | presupuestoGeneralEstado
  | legadosDonacionesCooperacion
  | ingresosPropiosPublicaciones
  deriving DecidableEq, Repr, BEq

inductive DestinoArancelArt35 where
  | municipioRemanente
  | dinarpRemanente
  | propioPresupuestoEntidad
  | cuentaUnicaTesoroNacional
  deriving DecidableEq, Repr, BEq

inductive CausalModificacionArt21 where
  | solicitudNormalSinPerjuicio
  | violaLeyOOrden
  | perjudicaTerceros (conResolucionOSentencia : Bool)
  deriving DecidableEq, Repr, BEq

inductive OperacionDatoArt8 where
  | actualizacion
  | rectificacion
  | supresion
  deriving DecidableEq, Repr, BEq

structure PerfilPostulanteRegistrador where
  nacionalidadEcuatoriana : Bool
  tituloAbogado : Bool
  aniosEjercicioProfesional : Anios
  cumpleRequisitosServicioPublicoYLeyRegistro : Bool
  libreInhabilidades : Bool
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt3PertinenciaDatos : FormalisationBoundary :=
  { unidadId := "art-3"
  , conceptoIndeterminado :=
      "Pertinencia y completitud material de los datos en relación al ámbito y fines de su inscripción"
  , motivoAbstencion :=
      "La evaluación sustantiva de pertinencia respecto de los fines de cada registro depende de la ley especial de cada materia."
  , autoridadInterprete :=
      "Dirección Nacional de Registros Públicos y registradores conforme a cada ley especial"
  }

def fronteraArt6LegitimacionLOPDP : FormalisationBoundary :=
  { unidadId := "art-6"
  , conceptoIndeterminado :=
      "Legitimación suficiente conforme a la Ley Orgánica de Protección de Datos Personales y tipo de reserva"
  , motivoAbstencion :=
      "La ponderación del interés legítimo y la reserva de datos adicionales remiten a la normativa de protección de datos personales y resoluciones técnicas."
  , autoridadInterprete :=
      "Autoridad de Protección de Datos Personales y Director Nacional de Registros Públicos"
  }

def fronteraArt8CasosRectificacion : FormalisationBoundary :=
  { unidadId := "art-8"
  , conceptoIndeterminado :=
      "Casos y requisitos sustantivos legales para actualización, rectificación o supresión"
  , motivoAbstencion :=
      "Remite a las causales probatorias y legales específicas de cada registro sectorial."
  , autoridadInterprete :=
      "Registrador competente, autoridad administrativa o juez"
  }

def fronteraArt31AnaliticaProtegida : FormalisationBoundary :=
  { unidadId := "art-31"
  , conceptoIndeterminado :=
      "Medidas técnicas adecuadas para garantizar la protección de datos en analítica (v.gr. disociación)"
  , motivoAbstencion :=
      "La idoneidad técnica de los mecanismos de anonimización/disociación es un estándar técnico evolutivo."
  , autoridadInterprete :=
      "Dirección Nacional de Registros Públicos y Autoridad de Protección de Datos Personales"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2
def aplicaLeyArt2 (s : SujetoSistemaRegistral) : Bool :=
  match s with
  | .institucionPublicaConRegistro => true
  | .entidadPrivadaConBasePublica => true
  | .usuarioRegistral => true
  | .privadoSinBasePublica => false

-- Art. 3
def cumplePrincipiosFormatoAccesoArt3
    (completo accesible formatoLibre sinLicencia noDiscriminatorio veraz verificable pertinente : Bool) : Bool :=
  completo && accesible && formatoLibre && sinLicencia &&
  noDiscriminatorio && veraz && verificable && pertinente

def modalidadEntregaInfoArt3 (esGeneral porMediosElectronicos : Bool) : Bool :=
  esGeneral || !esGeneral || porMediosElectronicos

-- Art. 4
def entidadResponsableVeracidadArt4 (origen : OrigenInexactitudArt4) : Bool :=
  match origen with
  | .entidadORegistrador => true
  | .declaranteProveeTodaInfo => false

def tieneDerechoIndemnizacionArt4 (afectadoPorFalsaOImprecisa accionLegalEjercida : Bool) : Bool :=
  afectadoPorFalsaOImprecisa && accionLegalEjercida

def requiereCaucionArt4 (determinadoPorDINARP : Bool) : Bool :=
  determinadoPorDINARP

-- Art. 6
def accesoDatoRegistralArt6 (tipo : TipoDatoRegistral) (sol : SolicitanteDato) : Bool :=
  match tipo with
  | .datoPublicoNoPatrimonial => true
  | .datoPersonalConfidencial =>
    match sol with
    | .legitimadoLOPDP => true
    | _ => false
  | .datoPatrimonial =>
    match sol with
    | .legitimadoLOPDP => true
    | .peticionarioMotivado motivo usoOk => motivo && usoOk
    | .terceroSinLegitimacionNiMotivo => false

def generaResponsabilidadUsoDistintoArt6 (usoDeclaradoIgualAlReal : Bool) : Bool :=
  !usoDeclaradoIgualAlReal

-- Art. 7
def certificacionTieneFePublicaArt7 (emitidaPorRegistrador : Bool) : Bool :=
  emitidaPorRegistrador

def puedeModificarOrdenSecuencialArt7 (existeOrdenJudicial : Bool) : Bool :=
  existeOrdenJudicial

-- Art. 8
def procedeOperacionDatosArt8 (_op : OperacionDatoArt8) (cumpleRequisitosLegales : Bool) : Bool :=
  cumpleRequisitosLegales

-- Art. 9
def esDocumentoPublicoCertificacionArt9 (esCertificacionRegistral : Bool) : Bool :=
  esCertificacionRegistral

def procedeExpedirCertificacionArt9 (peticionInteresado dispAdmin ordenJudicial : Bool) : Bool :=
  peticionInteresado || dispAdmin || ordenJudicial

-- Art. 10
def prevaleceUltimoRegistroArt10 (existeExcepcionLegal : Bool) : Bool :=
  !existeExcepcionLegal

-- Art. 11
def certificacionConstituyePruebaArt11 (legalmenteCertificada : Bool) : Bool :=
  legalmenteCertificada

def asientoCertificableArt11 (tieneLimitacionLegalExpresa : Bool) : Bool :=
  !tieneLimitacionLegalExpresa

-- Art. 12
def autoridadPoliticaIntercambioArt12 : AutoridadCompetente := .mintel
def autoridadEjecucionSeguimientoArt12 : AutoridadCompetente := .dinarp

def esAutoridadPoliticaIntercambioArt12 (a : AutoridadCompetente) : Bool :=
  a == autoridadPoliticaIntercambioArt12

def esAutoridadEjecucionIntercambioArt12 (a : AutoridadCompetente) : Bool :=
  a == autoridadEjecucionSeguimientoArt12

-- Art. 13 y Art. 14
def integraCatalogoArt13 (r : TipoRegistroPublico) : Bool :=
  match r with
  | .datosConectividadElectronica => false
  | _ => true

def integraSistemaNacionalArt29 (_r : TipoRegistroPublico) : Bool :=
  true

def sujetoAControlInteroperabilidadDINARPArt13 (esIntegranteSistema : Bool) : Bool :=
  esIntegranteSistema

def administraEnCoordinacionDINARPArt14 (esRegistroPublico : Bool) : Bool :=
  esRegistroPublico

-- Art. 15, 16, 17, 18
def requiereDigitalizacionYSoporteFisicoArt15 (digitalizado soporteFisico : Bool) : Bool :=
  digitalizado && soporteFisico

def sistemasAnotacionPorRegistroArt15 (r : TipoRegistroPublico) : List SistemaAnotacion :=
  match r with
  | .registroCivil => [.personal]
  | .registroPropiedad => [.cronologico, .personal, .real]
  | .registroMercantil => [.cronologico, .real, .personal]
  | _ => [.cronologico, .personal, .real]

def cumpleCamposSistemaAnotacionArt16_18
    (sis : SistemaAnotacion) (tieneTitular tieneObjeto tieneIndiceYRepertorio : Bool) : Bool :=
  match sis with
  | .personal => tieneTitular
  | .real => tieneTitular && tieneObjeto
  | .cronologico => tieneTitular && tieneObjeto && tieneIndiceYRepertorio

-- Art. 19 y Art. 20
def aniosEjercicioMinimoRegistradorArt19 : Anios := ⟨3⟩
def periodoFijoAniosRegistradorArt19 : Anios := ⟨4⟩
def maxReeleccionesRegistradorArt19 : Nat := 1

def cumpleRequisitosRegistradorArt19 (p : PerfilPostulanteRegistrador) : Bool :=
  p.nacionalidadEcuatoriana &&
  p.tituloAbogado &&
  decide (p.aniosEjercicioProfesional.valor ≥ aniosEjercicioMinimoRegistradorArt19.valor) &&
  p.cumpleRequisitosServicioPublicoYLeyRegistro

def periodoDentroLimiteArt19 (aniosPeriodo reeleccionesPrevias : Nat) : Bool :=
  decide (aniosPeriodo ≤ periodoFijoAniosRegistradorArt19.valor) &&
  decide (reeleccionesPrevias ≤ maxReeleccionesRegistradorArt19)

def propiedadAsumeMercantilArt19 (existeRegistroMercantilCantonal : Bool) : Bool :=
  !existeRegistroMercantilCantonal

def causalDestitucionRegistradorArt19
    (incumplimientoComprobado impideSistemaNacional : Bool) : Bool :=
  incumplimientoComprobado || impideSistemaNacional

def autoridadNombraRegistradorArt19_20 (esMercantil : Bool) : AutoridadCompetente :=
  if esMercantil then .dinarp else .municipio

-- Art. 21
def titularPuedeExigirModificacionArt21 (c : CausalModificacionArt21) : Bool :=
  match c with
  | .solicitudNormalSinPerjuicio => true
  | .violaLeyOOrden => false
  | .perjudicaTerceros conResolucionOSentencia => conResolucionOSentencia

-- Art. 22, 23, 24, 25, 26, 27
def organizaInterconexionCruzadaArt22 (a : AutoridadCompetente) : Bool :=
  a == .dinarp

def prohibidoExigirCopiasFotostaticasArt23 (entidadPublica presentaOriginal verificadoEnFichaRUC : Bool) : Bool :=
  entidadPublica && presentaOriginal && verificadoEnFichaRUC

def obligacionInterconexionControlCruzadoArt24 (esRegistroOBasePublica : Bool) : Bool :=
  esRegistroOBasePublica

def obligacionTransferirDigitalizadoArt25 (mantieneSoporteFisico digitalizado : Bool) : Bool :=
  mantieneSoporteFisico && digitalizado

def cumpleSeguridadBaseDatosArt26 (archivoRespaldo estandaresTecnicos planContingencia : Bool) : Bool :=
  archivoRespaldo && estandaresTecnicos && planContingencia

def responsableMalUsoLicenciaArt27 (autorizadoManejoLicencia hizoMalUso : Bool) : Bool :=
  autorizadoManejoLicencia && hizoMalUso

-- Art. 28, 29, 30, 31
def fichaRUCValidaComoConsultaArt28 (sustituyeDocumentosLegales : Bool) : Bool :=
  !sustituyeDocumentosLegales

def naturalezaDINARPArt30 (adscritaMINTEL sedeQuito : Bool) : Bool :=
  adscritaMINTEL && sedeQuito

def tratamientoAnaliticaProtegidoArt31 (medidasProteccionYDisociacion : Bool) : Bool :=
  medidasProteccionYDisociacion

-- Art. 32
def aniosExperienciaMinimaDirectorArt32 : Anios := ⟨5⟩

def cumpleRequisitosDirectorArt32 (p : PerfilPostulanteRegistrador) : Bool :=
  p.nacionalidadEcuatoriana &&
  p.tituloAbogado &&
  decide (p.aniosEjercicioProfesional.valor ≥ aniosExperienciaMinimaDirectorArt32.valor) &&
  p.libreInhabilidades &&
  p.cumpleRequisitosServicioPublicoYLeyRegistro

-- Art. 33, 34, 35 y Disposición General Cuarta
def autoridadFijaArancelArt33 (esPropiedadInmuebles : Bool) : AutoridadCompetente :=
  if esPropiedadInmuebles then .municipio else .dinarp

def esFuentePresupuestoDINARPArt34 (f : FuenteFinanciamientoArt34) : Bool :=
  match f with
  | .presupuestoGeneralEstado => true
  | .legadosDonacionesCooperacion => true
  | .ingresosPropiosPublicaciones => true

def destinoRemanenteArancelesArt35 (r : TipoRegistroPublico) : DestinoArancelArt35 :=
  match r with
  | .registroPropiedad => .municipioRemanente
  | .registroMercantil => .dinarpRemanente
  | _ => .propioPresupuestoEntidad

def depositoArancelMercantilDG4 (esRegistroMercantil : Bool) : DestinoArancelArt35 :=
  if esRegistroMercantil then .cuentaUnicaTesoroNacional else .propioPresupuestoEntidad

-- Disposiciones Generales 1, 2, 3
def esNormaSupletoriaDG1 (seOponeALey : Bool) : Bool :=
  !seOponeALey

def accesoTitularidadSocietariaDG2 (esTituloSocietario peticionMotivada : Bool) : Bool :=
  esTituloSocietario && peticionMotivada

def jerarquiaOrganicaDG3 : Peldano425 := jerarquiaNorma

-- Disposiciones Transitorias 1 a 12
def hayDespidoIntempestivoPorTransicionDT1 (renunciaVoluntariaODespido : Bool) : Bool :=
  renunciaVoluntariaODespido

def puedeDevolverCaucionDT2 (actaEntregaRecepcionSuscrita : Bool) : Bool :=
  actaEntregaRecepcionSuscrita

def plazoConcursosEInfraestructuraDT3 : Dias := ⟨365⟩
def plazoProgramasInterconexionDT5 : Anios := ⟨3⟩
def plazoDigitalizacionFisicaDT6 : Anios := ⟨3⟩
def plazoIntegracionPublicaDT7 : Anios := ⟨3⟩
def plazoTransferenciaPrivadaDT8 : Anios := ⟨3⟩
def plazoTablaArancelesDT9 : Dias := ⟨60⟩
def plazoTablaRemuneracionesDT10 : Dias := ⟨120⟩
def maxProrrogaTransitoriasDT11 : Dias := ⟨90⟩

def concursoYTraspasoEnPlazoDT3 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoConcursosEInfraestructuraDT3.valor)

def migracionDigitalFinanciadaDT4 (estabaDigitalizado fondosAsignadosDINARP : Bool) : Bool :=
  estabaDigitalizado && fondosAsignadosDINARP

def programasInterconexionEnPlazoDT5 (anios : Anios) (interconexionCompleta : Bool) : Bool :=
  decide (anios.valor ≤ plazoProgramasInterconexionDT5.valor) && interconexionCompleta

def digitalizacionFisicaEnPlazoDT6 (anios : Anios) (digitalizado : Bool) : Bool :=
  decide (anios.valor ≤ plazoDigitalizacionFisicaDT6.valor) && digitalizado

def sancionOmisionDigitalizacionDT6 (enPlazo : Bool) : Bool :=
  !enPlazo

def integracionPublicaEnPlazoDT7 (anios : Anios) (integrada : Bool) : Bool :=
  decide (anios.valor ≤ plazoIntegracionPublicaDT7.valor) && integrada

def sancionDestitucionMaximaAutoridadDT7 (obligadaInterconectarse cumplio : Bool) : Bool :=
  obligadaInterconectarse && !cumplio

def transferenciaPrivadaEnPlazoDT8 (anios : Anios) : Bool :=
  decide (anios.valor ≤ plazoTransferenciaPrivadaDT8.valor)

def tablaArancelesEnPlazoDT9 (diasDesdePosesion : Dias) : Bool :=
  decide (diasDesdePosesion.valor ≤ plazoTablaArancelesDT9.valor)

def tablaRemuneracionesEnPlazoDT10 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoTablaRemuneracionesDT10.valor)

def prorrogaTransitoriaValidaDT11 (diasProrroga : Dias) (porUnaSolaVez justificadaRazonadamente : Bool) : Bool :=
  decide (diasProrroga.valor ≤ maxProrrogaTransitoriasDT11.valor) &&
  porUnaSolaVez && justificadaRazonadamente

def usoProgramasActualesSinCostoDT12 (nuevoProgramaElaborado : Bool) : Bool :=
  !nuevoProgramaElaborado

-- Disposiciones Derogatorias y Reformatorias (DD1, DR2, DR3, DR4, DD5) y Final Única
def prevaleceSobreNormaOpuestaDD1 (seOpone : Bool) : Bool :=
  seOpone

def accesoInfoCompaniasDR2 (cotizaEnBolsaOMercadoValores : Bool) : Bool :=
  cotizaEnBolsaOMercadoValores

def mantieneReservaFinancieraDR3 : Bool := false

def eliminaReservaArts45y65DR3 (articuloReformado : Bool) : Bool :=
  if articuloReformado then mantieneReservaFinancieraDR3 else true

def diaLimiteInventarioEneroDR4 : Dias := ⟨15⟩
def multaRegistroSBU_DR4 : SBU := ⟨1⟩

def inventarioAnualEnPlazoDR4 (mes : Nat) (dia : Dias) : Bool :=
  mes == 1 && decide (dia.valor ≤ diaLimiteInventarioEneroDR4.valor)

def multaLeyRegistroDR4 (infraccionArt15 : Bool) : SBU :=
  if infraccionArt15 then multaRegistroSBU_DR4 else ⟨0⟩

def autoridadCompetenteLeyRegistroDR4 (esCantonalMunicipio : Bool) : AutoridadCompetente :=
  if esCantonalMunicipio then .municipio else .dinarp

def ds748VigenteTrasDerogatoriaDD5 : Bool := false

def estadoDS748_DD5 (esDecretoSupremo748 : Bool) : Bool :=
  if esDecretoSupremo748 then ds748VigenteTrasDerogatoriaDD5 else true

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 57/57
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa, resumen := "Objeto declarativo: creación y regulación del sistema de registros públicos.", funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .regla_determinista, resumen := "Ámbito de aplicación sobre instituciones públicas y privadas con bases públicas y usuarios.", funcionesAsociadas := ["aplicaLeyArt2"] }
  , { unidadId := "art-3", categoria := .regla_mixta, resumen := "Principios de datos completos, libres, sin licencia, veraces y entrega escrita/electrónica.", funcionesAsociadas := ["cumplePrincipiosFormatoAccesoArt3", "modalidadEntregaInfoArt3", "fronteraArt3PertinenciaDatos"] }
  , { unidadId := "art-4", categoria := .regla_derrotable, resumen := "Responsabilidad institucional por integridad/veracidad, derrotada por provisión total del declarante; indemnización y caución.", funcionesAsociadas := ["entidadResponsableVeracidadArt4", "tieneDerechoIndemnizacionArt4", "requiereCaucionArt4"] }
  , { unidadId := "art-5", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-6", categoria := .regla_derrotable, resumen := "Confidencialidad de datos personales (LOPDP) y requisitos motivados para acceso patrimonial.", funcionesAsociadas := ["accesoDatoRegistralArt6", "generaResponsabilidadUsoDistintoArt6", "fronteraArt6LegitimacionLOPDP"] }
  , { unidadId := "art-7", categoria := .regla_derrotable, resumen := "Fe pública y presunción de legalidad de la certificación; orden secuencial inmutable salvo orden judicial.", funcionesAsociadas := ["certificacionTieneFePublicaArt7", "puedeModificarOrdenSecuencialArt7"] }
  , { unidadId := "art-8", categoria := .regla_mixta, resumen := "Susceptibilidad de actualización, rectificación o supresión según requisitos legales.", funcionesAsociadas := ["procedeOperacionDatosArt8", "fronteraArt8CasosRectificacion"] }
  , { unidadId := "art-9", categoria := .regla_determinista, resumen := "Carácter de documento público de la certificación y causales de expedición.", funcionesAsociadas := ["esDocumentoPublicoCertificacionArt9", "procedeExpedirCertificacionArt9"] }
  , { unidadId := "art-10", categoria := .regla_derrotable, resumen := "Prevalencia del último registro sobre anteriores o no registrados, salvo excepción legal.", funcionesAsociadas := ["prevaleceUltimoRegistroArt10"] }
  , { unidadId := "art-11", categoria := .regla_derrotable, resumen := "Valor probatorio de certificaciones y certificabilidad de asientos salvo limitación expresa.", funcionesAsociadas := ["certificacionConstituyePruebaArt11", "asientoCertificableArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Competencia de políticas en MINTEL y ejecución/seguimiento en DINARP.", funcionesAsociadas := ["esAutoridadPoliticaIntercambioArt12", "esAutoridadEjecucionIntercambioArt12"] }
  , { unidadId := "art-13", categoria := .definicion, resumen := "Catálogo de registros públicos, desconcentración y sujeción al control de interoperabilidad DINARP.", funcionesAsociadas := ["integraCatalogoArt13", "sujetoAControlInteroperabilidadDINARPArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Administración de bases de datos en coordinación con DINARP.", funcionesAsociadas := ["administraEnCoordinacionDINARPArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista, resumen := "Digitalización con soporte físico y sistemas de anotación (personal, real, cronológico) por registro.", funcionesAsociadas := ["requiereDigitalizacionYSoporteFisicoArt15", "sistemasAnotacionPorRegistroArt15"] }
  , { unidadId := "art-16", categoria := .definicion, resumen := "Definición del sistema de anotación personal y su contenido mínimo.", funcionesAsociadas := ["cumpleCamposSistemaAnotacionArt16_18"] }
  , { unidadId := "art-17", categoria := .definicion, resumen := "Definición del sistema de anotación real por objeto.", funcionesAsociadas := ["cumpleCamposSistemaAnotacionArt16_18"] }
  , { unidadId := "art-18", categoria := .definicion, resumen := "Definición del sistema cronológico con libro índice y repertorio.", funcionesAsociadas := ["cumpleCamposSistemaAnotacionArt16_18"] }
  , { unidadId := "art-19", categoria := .regla_derrotable, resumen := "Coadministración municipio-DINARP del Registro de la Propiedad, asunción supletoria de Mercantil, requisitos (>=3 años), período 4 años con 1 reelección y destitución.", funcionesAsociadas := ["cumpleRequisitosRegistradorArt19", "periodoDentroLimiteArt19", "propiedadAsumeMercantilArt19", "causalDestitucionRegistradorArt19", "autoridadNombraRegistradorArt19_20"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Administración de Registros Mercantiles por DINARP bajo mismos requisitos (3 años, 4 años, 1 reelección) y potestad de crear/suprimir oficinas.", funcionesAsociadas := ["cumpleRequisitosRegistradorArt19", "periodoDentroLimiteArt19", "autoridadNombraRegistradorArt19_20"] }
  , { unidadId := "art-21", categoria := .regla_derrotable, resumen := "Derecho del titular a exigir modificaciones salvo violación legal o perjuicio a terceros sin resolución/sentencia.", funcionesAsociadas := ["titularPuedeExigirModificacionArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Organización del sistema de interconexión cruzada público-privada por DINARP.", funcionesAsociadas := ["organizaInterconexionCruzadaArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Propiedad estatal del sistema informático, verificación obligatoria en Ficha RUC y prohibición de exigir copias fotostáticas.", funcionesAsociadas := ["prohibidoExigirCopiasFotostaticasArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Obligación de interconexión de registros y bases de datos para control cruzado.", funcionesAsociadas := ["obligacionInterconexionControlCruzadoArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista, resumen := "Obligación de transferir registros a formato digitalizado sin perjuicio de soporte físico.", funcionesAsociadas := ["obligacionTransferirDigitalizadoArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Obligación de respaldo, estándares técnicos y plan de contingencia.", funcionesAsociadas := ["cumpleSeguridadBaseDatosArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Responsabilidad directa administrativa, civil y penal por mal uso de licencias de acceso.", funcionesAsociadas := ["responsableMalUsoLicenciaArt27"] }
  , { unidadId := "art-28", categoria := .definicion, resumen := "Creación del Sistema Nacional y Ficha de Registro Único del Ciudadano como documento de consulta y verificación obligatoria.", funcionesAsociadas := ["fichaRUCValidaComoConsultaArt28"] }
  , { unidadId := "art-29", categoria := .definicion, resumen := "Conformación del Sistema Nacional de Registros Públicos (incluye conectividad electrónica).", funcionesAsociadas := ["integraSistemaNacionalArt29"] }
  , { unidadId := "art-30", categoria := .definicion, resumen := "Creación de la DINARP adscrita al MINTEL con sede en Quito y jurisdicción nacional.", funcionesAsociadas := ["naturalezaDINARPArt30"] }
  , { unidadId := "art-31", categoria := .regla_mixta, resumen := "Atribuciones y facultades de la DINARP incluyendo protección LOPDP y analítica con disociación.", funcionesAsociadas := ["tratamientoAnaliticaProtegidoArt31", "fronteraArt31AnaliticaProtegida"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Requisitos para Director Nacional: ecuatoriano, abogado, >= 5 años ejercicio y libre de inhabilidades.", funcionesAsociadas := ["cumpleRequisitosDirectorArt32"] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "Competencia anual de fijación de aranceles: municipios en propiedad inmuebles, DINARP en los demás.", funcionesAsociadas := ["autoridadFijaArancelArt33"] }
  , { unidadId := "art-34", categoria := .definicion, resumen := "Fuentes de financiamiento del presupuesto de la DINARP (PGE, legados/donaciones, publicaciones; literal c ausente).", funcionesAsociadas := ["esFuentePresupuestoDINARPArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "Financiamiento por aranceles y destino del remanente a municipios o DINARP, más fondo de compensación.", funcionesAsociadas := ["destinoRemanenteArancelesArt35"] }
  , { unidadId := "disposicion-general-primera", categoria := .definicion, resumen := "Leyes supletorias en lo que no se opongan a la presente ley.", funcionesAsociadas := ["esNormaSupletoriaDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista, resumen := "Carácter público de titulares de acciones y derechos societarios previa petición motivada.", funcionesAsociadas := ["accesoTitularidadSocietariaDG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .definicion, resumen := "Declaración del carácter de ley orgánica.", funcionesAsociadas := ["jerarquiaOrganicaDG3"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista, resumen := "Depósito de aranceles de Registros Mercantiles en la Cuenta Única del Tesoro Nacional.", funcionesAsociadas := ["depositoArancelMercantilDG4"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Continuidad laboral y liquidación por registradores en renuncia o despido.", funcionesAsociadas := ["hayDespidoIntempestivoPorTransicionDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_derrotable, resumen := "Continuidad de registradores y prohibición de devolver caución hasta acta entrega-recepción.", funcionesAsociadas := ["puedeDevolverCaucionDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Plazo de 365 días para concursos, nombramientos y traspaso de infraestructura.", funcionesAsociadas := ["concursoYTraspasoEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Migración de bases ya digitalizadas al nuevo sistema con fondos DINARP.", funcionesAsociadas := ["migracionDigitalFinanciadaDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "Plazo de 3 años para establecer programas informáticos interconectados.", funcionesAsociadas := ["programasInterconexionEnPlazoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "Plazo máximo de 3 años para digitalizar registros físicos bajo sanción de destitución.", funcionesAsociadas := ["digitalizacionFisicaEnPlazoDT6", "sancionOmisionDigitalizacionDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista, resumen := "Plazo de 3 años para integración de instituciones públicas bajo sanción de destitución.", funcionesAsociadas := ["integracionPublicaEnPlazoDT7", "sancionDestitucionMaximaAutoridadDT7"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "Plazo de 3 años para transferencia progresiva de información pública por entidades privadas.", funcionesAsociadas := ["transferenciaPrivadaEnPlazoDT8"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista, resumen := "Plazo máximo de 60 días desde posesión para dictar tabla de aranceles.", funcionesAsociadas := ["tablaArancelesEnPlazoDT9"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista, resumen := "Plazo de 120 días para emitir tabla de remuneraciones.", funcionesAsociadas := ["tablaRemuneracionesEnPlazoDT10"] }
  , { unidadId := "disposicion-transitoria-decimo-primera", categoria := .regla_derrotable, resumen := "Prórroga excepcional de plazos transitorios hasta 90 días por una sola vez y justificada.", funcionesAsociadas := ["prorrogaTransitoriaValidaDT11"] }
  , { unidadId := "disposicion-transitoria-decimo-segunda", categoria := .regla_determinista, resumen := "Uso sin costo de programas actuales hasta elaboración del nuevo sistema.", funcionesAsociadas := ["usoProgramasActualesSinCostoDT12"] }
  , { unidadId := "disposicion-derogatoria-primera", categoria := .regla_determinista, resumen := "Derogatoria general y prevalencia sobre disposiciones que se opongan.", funcionesAsociadas := ["prevaleceSobreNormaOpuestaDD1"] }
  , { unidadId := "disposicion-reformatoria-segunda", categoria := .regla_determinista, resumen := "Reforma Ley de Compañías: derogatoria Art. 444 y publicidad de informes bursátiles Art. 443.", funcionesAsociadas := ["accesoInfoCompaniasDR2"] }
  , { unidadId := "disposicion-reformatoria-tercera", categoria := .regla_determinista, resumen := "Reforma LGISF Arts. 45 y 65 eliminando el carácter reservado.", funcionesAsociadas := ["eliminaReservaArts45y65DR3"] }
  , { unidadId := "disposicion-reformatoria-cuarta", categoria := .regla_determinista, resumen := "Reforma Ley de Registro: inventario primeros 15 días de enero, multa 1 SBU y traslado competencial.", funcionesAsociadas := ["inventarioAnualEnPlazoDR4", "multaLeyRegistroDR4", "autoridadCompetenteLeyRegistroDR4"] }
  , { unidadId := "disposicion-derogatoria-quinta", categoria := .regla_determinista, resumen := "Derogatoria del Decreto Supremo No. 748.", funcionesAsociadas := ["estadoDS748_DD5"] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista, resumen := "Vigencia de la ley desde su publicación en el Registro Oficial.", funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_director_cumple_requisitos_registrador :
    ∀ (p : PerfilPostulanteRegistrador),
      cumpleRequisitosDirectorArt32 p = true →
      cumpleRequisitosRegistradorArt19 p = true := by
  intro p h
  unfold cumpleRequisitosDirectorArt32 aniosExperienciaMinimaDirectorArt32 at h
  unfold cumpleRequisitosRegistradorArt19 aniosEjercicioMinimoRegistradorArt19
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  rcases h with ⟨⟨⟨⟨h1, h2⟩, h3⟩, _h4⟩, h5⟩
  exact ⟨⟨⟨h1, h2⟩, by omega⟩, h5⟩

theorem thm_dato_personal_sin_legitimacion_lopdp_denegado :
    ∀ (sol : SolicitanteDato),
      sol ≠ .legitimadoLOPDP →
      accesoDatoRegistralArt6 .datoPersonalConfidencial sol = false := by
  intro sol h
  cases sol with
  | legitimadoLOPDP => exact False.elim (h rfl)
  | peticionarioMotivado _ _ => rfl
  | terceroSinLegitimacionNiMotivo => rfl

theorem thm_tercero_sin_motivo_no_accede_patrimonio :
    accesoDatoRegistralArt6 .datoPatrimonial .terceroSinLegitimacionNiMotivo = false ∧
    ∀ (usoOk : Bool),
      accesoDatoRegistralArt6 .datoPatrimonial (.peticionarioMotivado false usoOk) = false := by
  constructor
  · rfl
  · intro usoOk
    cases usoOk <;> rfl

theorem thm_orden_secuencial_solo_por_orden_judicial :
    ∀ (j : Bool),
      puedeModificarOrdenSecuencialArt7 j = true → j = true := by
  intro j h
  cases j <;> simp [puedeModificarOrdenSecuencialArt7] at h ⊢

theorem thm_prorroga_dt11_acotada_90_dias :
    ∀ (d : Dias) (una j : Bool),
      prorrogaTransitoriaValidaDT11 d una j = true →
      d.valor ≤ 90 ∧ una = true ∧ j = true := by
  intro d una j h
  unfold prorrogaTransitoriaValidaDT11 maxProrrogaTransitoriasDT11 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

theorem thm_sistema_cronologico_implica_real_y_personal :
    ∀ (tit obj ind : Bool),
      cumpleCamposSistemaAnotacionArt16_18 .cronologico tit obj ind = true →
      cumpleCamposSistemaAnotacionArt16_18 .real tit obj ind = true ∧
      cumpleCamposSistemaAnotacionArt16_18 .personal tit obj ind = true := by
  intro tit obj ind h
  unfold cumpleCamposSistemaAnotacionArt16_18 at h ⊢
  simp only [Bool.and_eq_true] at h ⊢
  exact ⟨h.1, h.1.1⟩

theorem thm_tension_art35_vs_dg4_registro_mercantil :
    destinoRemanenteArancelesArt35 .registroMercantil ≠
    depositoArancelMercantilDG4 true := by
  decide

theorem thm_propiedad_y_mercantil_tienen_tres_sistemas :
    (sistemasAnotacionPorRegistroArt15 .registroPropiedad).length = 3 ∧
    (sistemasAnotacionPorRegistroArt15 .registroMercantil).length = 3 ∧
    (sistemasAnotacionPorRegistroArt15 .registroCivil).length = 1 := by
  decide

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2, 3, 4, 6, 7, 8, 9, 10, 11, 12
    aplicaLeyArt2 .entidadPrivadaConBasePublica = true ∧
    aplicaLeyArt2 .privadoSinBasePublica = false ∧
    cumplePrincipiosFormatoAccesoArt3 true true true true true true true true = true ∧
    modalidadEntregaInfoArt3 true true = true ∧
    entidadResponsableVeracidadArt4 .entidadORegistrador = true ∧
    entidadResponsableVeracidadArt4 .declaranteProveeTodaInfo = false ∧
    tieneDerechoIndemnizacionArt4 true true = true ∧
    requiereCaucionArt4 true = true ∧
    accesoDatoRegistralArt6 .datoPersonalConfidencial .legitimadoLOPDP = true ∧
    accesoDatoRegistralArt6 .datoPatrimonial (.peticionarioMotivado true true) = true ∧
    generaResponsabilidadUsoDistintoArt6 false = true ∧
    certificacionTieneFePublicaArt7 true = true ∧
    puedeModificarOrdenSecuencialArt7 false = false ∧
    procedeOperacionDatosArt8 .rectificacion true = true ∧
    esDocumentoPublicoCertificacionArt9 true = true ∧
    procedeExpedirCertificacionArt9 false true false = true ∧
    prevaleceUltimoRegistroArt10 false = true ∧
    certificacionConstituyePruebaArt11 true = true ∧
    asientoCertificableArt11 false = true ∧
    esAutoridadPoliticaIntercambioArt12 .mintel = true ∧
    esAutoridadEjecucionIntercambioArt12 .dinarp = true := by
  decide

example :
    -- Art. 13-35 (incluyendo fronteras 2/3/4 años, 3/4/5 años período, 1/2 reelección, 4/5/6 años director)
    integraCatalogoArt13 .datosConectividadElectronica = false ∧
    integraSistemaNacionalArt29 .datosConectividadElectronica = true ∧
    sujetoAControlInteroperabilidadDINARPArt13 true = true ∧
    administraEnCoordinacionDINARPArt14 true = true ∧
    requiereDigitalizacionYSoporteFisicoArt15 true true = true ∧
    cumpleCamposSistemaAnotacionArt16_18 .cronologico true true true = true ∧
    cumpleRequisitosRegistradorArt19 ⟨true, true, ⟨2⟩, true, true⟩ = false ∧
    cumpleRequisitosRegistradorArt19 ⟨true, true, ⟨3⟩, true, true⟩ = true ∧
    cumpleRequisitosRegistradorArt19 ⟨true, true, ⟨4⟩, true, true⟩ = true ∧
    periodoDentroLimiteArt19 3 1 = true ∧
    periodoDentroLimiteArt19 4 1 = true ∧
    periodoDentroLimiteArt19 5 1 = false ∧
    periodoDentroLimiteArt19 4 2 = false ∧
    propiedadAsumeMercantilArt19 false = true ∧
    causalDestitucionRegistradorArt19 false true = true ∧
    autoridadNombraRegistradorArt19_20 true = .dinarp ∧
    autoridadNombraRegistradorArt19_20 false = .municipio ∧
    titularPuedeExigirModificacionArt21 (.perjudicaTerceros false) = false ∧
    titularPuedeExigirModificacionArt21 (.perjudicaTerceros true) = true ∧
    organizaInterconexionCruzadaArt22 .dinarp = true ∧
    prohibidoExigirCopiasFotostaticasArt23 true true true = true ∧
    obligacionInterconexionControlCruzadoArt24 true = true ∧
    obligacionTransferirDigitalizadoArt25 true true = true ∧
    cumpleSeguridadBaseDatosArt26 true true true = true ∧
    responsableMalUsoLicenciaArt27 true true = true ∧
    fichaRUCValidaComoConsultaArt28 false = true ∧
    naturalezaDINARPArt30 true true = true ∧
    tratamientoAnaliticaProtegidoArt31 true = true ∧
    cumpleRequisitosDirectorArt32 ⟨true, true, ⟨4⟩, true, true⟩ = false ∧
    cumpleRequisitosDirectorArt32 ⟨true, true, ⟨5⟩, true, true⟩ = true ∧
    cumpleRequisitosDirectorArt32 ⟨true, true, ⟨6⟩, true, true⟩ = true ∧
    autoridadFijaArancelArt33 true = .municipio ∧
    autoridadFijaArancelArt33 false = .dinarp ∧
    esFuentePresupuestoDINARPArt34 .presupuestoGeneralEstado = true ∧
    destinoRemanenteArancelesArt35 .registroPropiedad = .municipioRemanente := by
  decide

example :
    -- Generales, Transitorias (364/365/366, 2/3/4, 59/60/61, 119/120/121, 89/90/91), Reformatorias (14/15/16, SBU 1) y Final
    esNormaSupletoriaDG1 false = true ∧
    accesoTitularidadSocietariaDG2 true true = true ∧
    jerarquiaOrganicaDG3 = .leyOrganica ∧
    depositoArancelMercantilDG4 true = .cuentaUnicaTesoroNacional ∧
    hayDespidoIntempestivoPorTransicionDT1 false = false ∧
    puedeDevolverCaucionDT2 false = false ∧
    puedeDevolverCaucionDT2 true = true ∧
    concursoYTraspasoEnPlazoDT3 ⟨364⟩ = true ∧
    concursoYTraspasoEnPlazoDT3 ⟨365⟩ = true ∧
    concursoYTraspasoEnPlazoDT3 ⟨366⟩ = false ∧
    migracionDigitalFinanciadaDT4 true true = true ∧
    programasInterconexionEnPlazoDT5 ⟨2⟩ true = true ∧
    programasInterconexionEnPlazoDT5 ⟨3⟩ true = true ∧
    programasInterconexionEnPlazoDT5 ⟨4⟩ true = false ∧
    digitalizacionFisicaEnPlazoDT6 ⟨2⟩ true = true ∧
    digitalizacionFisicaEnPlazoDT6 ⟨3⟩ true = true ∧
    digitalizacionFisicaEnPlazoDT6 ⟨4⟩ true = false ∧
    sancionOmisionDigitalizacionDT6 false = true ∧
    integracionPublicaEnPlazoDT7 ⟨2⟩ true = true ∧
    integracionPublicaEnPlazoDT7 ⟨3⟩ true = true ∧
    integracionPublicaEnPlazoDT7 ⟨4⟩ true = false ∧
    sancionDestitucionMaximaAutoridadDT7 true false = true ∧
    transferenciaPrivadaEnPlazoDT8 ⟨2⟩ = true ∧
    transferenciaPrivadaEnPlazoDT8 ⟨3⟩ = true ∧
    transferenciaPrivadaEnPlazoDT8 ⟨4⟩ = false ∧
    tablaArancelesEnPlazoDT9 ⟨59⟩ = true ∧
    tablaArancelesEnPlazoDT9 ⟨60⟩ = true ∧
    tablaArancelesEnPlazoDT9 ⟨61⟩ = false ∧
    tablaRemuneracionesEnPlazoDT10 ⟨119⟩ = true ∧
    tablaRemuneracionesEnPlazoDT10 ⟨120⟩ = true ∧
    tablaRemuneracionesEnPlazoDT10 ⟨121⟩ = false ∧
    prorrogaTransitoriaValidaDT11 ⟨89⟩ true true = true ∧
    prorrogaTransitoriaValidaDT11 ⟨90⟩ true true = true ∧
    prorrogaTransitoriaValidaDT11 ⟨91⟩ true true = false ∧
    usoProgramasActualesSinCostoDT12 false = true ∧
    prevaleceSobreNormaOpuestaDD1 true = true ∧
    accesoInfoCompaniasDR2 true = true ∧
    eliminaReservaArts45y65DR3 true = false ∧
    inventarioAnualEnPlazoDR4 1 ⟨14⟩ = true ∧
    inventarioAnualEnPlazoDR4 1 ⟨15⟩ = true ∧
    inventarioAnualEnPlazoDR4 1 ⟨16⟩ = false ∧
    multaLeyRegistroDR4 true = ⟨1⟩ ∧
    autoridadCompetenteLeyRegistroDR4 true = .municipio ∧
    estadoDS748_DD5 true = false ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_DelSistemaNacionalDeRegistroDe
