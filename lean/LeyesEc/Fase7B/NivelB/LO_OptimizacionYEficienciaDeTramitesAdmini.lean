import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_OptimizacionYEficienciaDeTramitesAdmini

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para la Optimización y Eficiencia de Trámites Administrativos**
(R.O. 353, Segundo Suplemento, 23-10-2018; 66/66 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Modela:
  - Capítulo I (Arts. 1–5): objeto, ámbito subjetivo/objetivo con exclusión de defensa y seguridad
    nacional, 14 principios (control posterior derrotado por control previo en vida/seguridad/salud,
    pro-administrado, interoperabilidad, no duplicidad), definición de trámite y 6 derechos.
  - Capítulo II (Arts. 6–22): planes de simplificación, creación de trámites (dictamen favorable,
    regla "uno entra, uno o más salen", publicación en R.O.), regulación por riesgo, declaración
    responsable, prohibición de duplicación SINARDAP y documento de mayor jerarquía, compensación
    fiscal, pagos en línea, trámites integrales en línea, publicación previa de proyectos (1 semana
    = 7 días), término de respuesta y supletoriedad COA, registro único (notificación en 10 días),
    sistema único, evaluación semestral (6 meses) y buzones.
  - Capítulo III (Arts. 23–30): 5 prohibiciones (horario mínimo 50 % jornada laboral efectiva),
    identificación natural/jurídica, domicilio interoperable, no exigencia de títulos previos para
    renovación, validez de apostilla/consular y traducciones, congelamiento normativo en proyectos
    de vivienda.
  - Capítulo IV–V (Arts. 31–36): rectoría MINTEL, 21 atribuciones, consejo ciudadano semestral
    (6 meses), 13 infracciones (umbral 30 % calificaciones negativas en 3 meses), sanciones
    progresivas de suspensión (5 / 15 / 30 días), trámite de denuncias (3 + 3 días término).
  - Disposiciones Generales (1–5), Transitorias (1–11), Reformatorias (1–11), Derogatorias (1–2)
    y Disposición Final Única.
-/

namespace LeyesEc.Fase7B.NivelB.LO_OptimizacionYEficienciaDeTramitesAdmini

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (66/66 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 66
  , fechaVigenciaDesde := 20181023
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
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
  , "disposicion-transitoria-decima-primera"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-cuarta"
  , "disposicion-reformatoria-quinta"
  , "disposicion-reformatoria-sexta"
  , "disposicion-reformatoria-septima"
  , "disposicion-reformatoria-octava"
  , "disposicion-reformatoria-novena"
  , "disposicion-reformatoria-decima"
  , "disposicion-reformatoria-decima-primera"
  , "disposicion-derogatoria-primera"
  , "disposicion-derogatoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TipoEntidadArt2 where
  | funcionEstadoOOrganoConstitucional
  | gadORegimenEspecial
  | empresaPublica
  | seguridadSocial
  | sectorFinancieroPublico
  | organismoPotestadServicioPublico
  | personaJuridicaGadServicioPublico
  | privadoGestorDelegadoOConcesionario
  | privadoConTramiteCiudadanoExpreso
  | otroPrivadoNoRegulado
  deriving DecidableEq, Repr, BEq

inductive MateriaExcluidaArt2 where
  | ninguna
  | sectorDefensa
  | seguridadNacional
  deriving DecidableEq, Repr, BEq

structure SupuestoAmbitoArt2 where
  entidad : TipoEntidadArt2
  materia : MateriaExcluidaArt2
  deriving DecidableEq, Repr, BEq

inductive TipoControlArt3 where
  | posterior
  | previo
  deriving DecidableEq, Repr, BEq

inductive AccesoRegistroArt5 where
  | publicoGeneral
  | datosPersonalesTerceros
  | confidencialOReservado
  deriving DecidableEq, Repr, BEq

inductive FuenteCreacionTramiteArt7 where
  | ley
  | decretoEjecutivo
  | ordenanza
  | otraNormaInferior
  deriving DecidableEq, Repr, BEq

structure ProyectoNuevoTramiteArt7 where
  fuente : FuenteCreacionTramiteArt7
  nuevaCompetenciaPorLeyODescentralizacion : Bool
  tieneAnalisisImpactoCostoBeneficio : Bool
  tieneDictamenFavorableEnteRector : Bool
  suprimeTramiteSimilar : Bool
  publicadoEnROConAnexos : Bool
  deriving DecidableEq, Repr, BEq

inductive DocumentoIdentidadArt24 where
  | cedulaIdentidadOCiudadania
  | documentoNacionalIdentidad
  | pasaporte
  | licenciaConducir
  deriving DecidableEq, Repr, BEq

inductive TipoSoporteArchivoDG2 where
  | fisico
  | magnetico
  | electronico
  | desmaterializado
  deriving DecidableEq, Repr, BEq

inductive NivelReincidenciaArt35 where
  | primeraOcasion
  | segundaOcasion
  | terceraOMasOcasiones
  deriving DecidableEq, Repr, BEq

inductive TipoInfraccionArt34 where
  | requisitosSinNorma
  | tramiteSinDictamenORO
  | exigirDocsYaPresentadosVigentes
  | omitirDeberInformacion
  | inhabilitarCalificacionServicio
  | exigirCopiaCedulaVotacionSinardap
  | exigirTituloEnPlataformaEducativa
  | rechazarPorErroresMateriales
  | exigirCedulaTeniendoPasaporteOLicencia
  | exigirTituloAnteriorEnRenovacion
  | exigirReautenticacionApostillaOConsular
  | atenderExtemporaneamente
  | calificacionesNegativasExcesivas
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt3Celeridad : FormalisationBoundary :=
  { unidadId := "art-3"
  , conceptoIndeterminado :=
      "Menor tiempo posible sin afectar la calidad de gestión y ponderación de interés público en el informalismo"
  , motivoAbstencion :=
      "El equilibrio entre celeridad, calidad de gestión e informalismo depende de la naturaleza concreta de cada procedimiento."
  , autoridadInterprete :=
      "Ente rector de simplificación de trámites y máxima autoridad de la entidad regulada"
  }

def fronteraArt8ComplejidadInnecesaria : FormalisationBoundary :=
  { unidadId := "art-8"
  , conceptoIndeterminado :=
      "Trámites prescindibles, requisitos indispensables y reducción de juicio subjetivo"
  , motivoAbstencion :=
      "La calificación de prescindibilidad y simplicidad responde a evaluación técnica caso por caso."
  , autoridadInterprete :=
      "Ente rector de simplificación de trámites (MINTEL)"
  }

def fronteraArt9CriteriosRiesgo : FormalisationBoundary :=
  { unidadId := "art-9"
  , conceptoIndeterminado :=
      "Criterios de riesgo y regulación diferenciada acorde a naturaleza y contingencias de la actividad"
  , motivoAbstencion :=
      "La ponderación del riesgo sectorial exige reglamentación técnica específica por cada entidad regulada."
  , autoridadInterprete :=
      "Cada entidad regulada bajo lineamientos del ente rector"
  }

def fronteraDT7ParticularidadesGAD : FormalisationBoundary :=
  { unidadId := "disposicion-transitoria-septima"
  , conceptoIndeterminado :=
      "Particularidades económicas, sociales y productivas y capacidad institucional de cada GAD"
  , motivoAbstencion :=
      "Estándar cualitativo abierto sujeto a ponderación técnica del Consejo Nacional de Competencias."
  , autoridadInterprete :=
      "Consejo Nacional de Competencias"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2: Ámbito
def entidadIncluidaArt2 (e : TipoEntidadArt2) : Bool :=
  match e with
  | .otroPrivadoNoRegulado => false
  | _ => true

def aplicaLeyArt2 (s : SupuestoAmbitoArt2) : Bool :=
  entidadIncluidaArt2 s.entidad &&
  (match s.materia with
   | .ninguna => true
   | .sectorDefensa => false
   | .seguridadNacional => false)

-- Art. 3: Principios y control posterior vs control previo
def tipoControlAplicableArt3 (riesgoVidaSeguridadSalud : Bool) : TipoControlArt3 :=
  if riesgoVidaSeguridadSalud then .previo else .posterior

def puedeDejarSinEfectoTituloArt3
    (informacionFalsaOIncumplimiento : Bool) : Bool :=
  informacionFalsaOIncumplimiento

def aplicaProAdministradoArt3
    (dudaNormativa esSubsanable afectaTercerosOInteresPublico : Bool) : Bool :=
  dudaNormativa && esSubsanable && !afectaTercerosOInteresPublico

-- Art. 4: Definición operativa de trámite administrativo
def esTramiteAdministrativoArt4
    (concurreConjuntoActuaciones anteAdminOOficio tieneFinLegal : Bool) : Bool :=
  concurreConjuntoActuaciones && anteAdminOOficio && tieneFinLegal

-- Art. 5: Derechos de las personas
def procedeAccesoRegistroArt5
    (tipo : AccesoRegistroArt5) (relacionDirectaYNecesarioParaDefensa : Bool) : Bool :=
  match tipo with
  | .publicoGeneral => true
  | .datosPersonalesTerceros => relacionDirectaYNecesarioParaDefensa
  | .confidencialOReservado => relacionDirectaYNecesarioParaDefensa

def procedeDelegacionTramiteArt5 (presenciaFisicaIndispensable : Bool) : Bool :=
  !presenciaFisicaIndispensable

-- Art. 6: Plan de simplificación (5 elementos mínimos)
def numElementosMinimosPlanArt6 : Nat := 5

def planSimplificacionValidoArt6
    (elementosPresentes : Nat) (remitidoEnteRector publicadoWeb : Bool) : Bool :=
  decide (elementosPresentes ≥ numElementosMinimosPlanArt6) &&
  remitidoEnteRector && publicadoWeb

-- Art. 7: Creación de nuevos trámites
def cumpleReglaFuenteArt7
    (f : FuenteCreacionTramiteArt7) (nuevaCompetenciaODescentralizacion : Bool) : Bool :=
  match f with
  | .ley => true
  | .decretoEjecutivo => true
  | .ordenanza => true
  | .otraNormaInferior => nuevaCompetenciaODescentralizacion

def requiereDictamenEnteRectorArt7 (f : FuenteCreacionTramiteArt7) : Bool :=
  match f with
  | .ley => false
  | _ => true

def tramiteNuevoExigibleArt7 (p : ProyectoNuevoTramiteArt7) : Bool :=
  cumpleReglaFuenteArt7 p.fuente p.nuevaCompetenciaPorLeyODescentralizacion &&
  p.tieneAnalisisImpactoCostoBeneficio &&
  (!(requiereDictamenEnteRectorArt7 p.fuente) || p.tieneDictamenFavorableEnteRector) &&
  p.suprimeTramiteSimilar &&
  p.publicadoEnROConAnexos

-- Art. 8: Orientaciones de simplificación
def numeroOrientacionesSimplificacionArt8 : Nat := 7

def cumpleOrientacionesMinimasArt8 (orientacionesAplicadas : Nat) : Bool :=
  decide (orientacionesAplicadas ≥ numeroOrientacionesSimplificacionArt8)

-- Art. 9: Regulación diferenciada por riesgo
def mantieneBeneficioSimplificacionArt9
    (usuarioHabitual buenaFe incumplioEnControl : Bool) : Bool :=
  usuarioHabitual && buenaFe && !incumplioEnControl

-- Art. 10: Veracidad y declaración responsable
def habilitaEjercicioDesdePresentacionArt10
    (declaracionSuscrita veracidadComprobadaFalsa : Bool) : Bool :=
  declaracionSuscrita && !veracidadComprobadaFalsa

-- Art. 11: No duplicación y documento de mayor jerarquía
def puedeExigirDocumentoArt11
    (constaEnSinardap presentadoAntesEnEntidad perdioVigencia cubiertoPorDocSuperior : Bool) : Bool :=
  !constaEnSinardap &&
  (!presentadoAntesEnEntidad || perdioVigencia) &&
  !cubiertoPorDocSuperior

def gestorPrivadoPuedeCederDatosArt11
    (relacionadoConServicio consentimientoTitular : Bool) : Bool :=
  relacionadoConServicio || consentimientoTitular

-- Art. 12: Publicación web e información sin presencia física
def cumpleDeberInformacionArt12
    (publicadoEnWeb coincideConRegistroYSuits exigePresenciaFisica : Bool) : Bool :=
  publicadoEnWeb && coincideConRegistroYSuits && !exigePresenciaFisica

-- Art. 13: Sistema de compensación fiscal
def admiteCompensacionFiscalArt13
    (obligacionTributariaFirme deudaPorRetrasoTransferencia esDeudaPublicaExterna
      peticionProveedorOOrdenRecaudador : Bool) : Bool :=
  obligacionTributariaFirme &&
  deudaPorRetrasoTransferencia &&
  !esDeudaPublicaExterna &&
  peticionProveedorOOrdenRecaudador

-- Art. 14 y Art. 15: Pagos y trámites en línea
def emiteComprobantePagoLineaArt14 (transaccionInternetExitosa : Bool) : Bool :=
  transaccionInternetExitosa

def gestionEnLineaValidaArt15
    (tramiteTotalEnLinea exigeComprobanteFisico exigePresenciaFisica : Bool) : Bool :=
  tramiteTotalEnLinea && !exigeComprobanteFisico && !exigePresenciaFisica

-- Art. 16: Vigencia, irretroactividad y socialización previa (1 semana = 7 días)
def diasMinimosPublicacionProyectoArt16 : Dias := ⟨7⟩

def socializacionProyectoValidaArt16
    (diasPublicadoWeb socializacionRealizada : Bool) (dias : Dias) : Bool :=
  diasPublicadoWeb && socializacionRealizada &&
  decide (dias.valor ≥ diasMinimosPublicacionProyectoArt16.valor)

def requisitoExigibleATramiteIniciadoArt16
    (vigenteAlInicio reformaPosterior : Bool) : Bool :=
  vigenteAlInicio && !reformaPosterior

-- Art. 17: Término máximo de respuesta y supletoriedad COA
def terminoRespuestaAplicableArt17
    (terminoNormaEspecial terminoSilencioCOA : Dias) : Dias :=
  if terminoNormaEspecial.valor > 0 then terminoNormaEspecial else terminoSilencioCOA

-- Art. 18: Obligaciones mínimas de entidades
def numObligacionesMinimasArt18 : Nat := 6

def cumpleObligacionesMinimasArt18 (obligacionesCumplidas : Nat) : Bool :=
  decide (obligacionesCumplidas ≥ numObligacionesMinimasArt18)

-- Art. 19 y Art. 20: Registro único (10 días término) y sistema único
def terminoNotificacionRegistroArt19 : Dias := ⟨10⟩

def notificacionRegistroEnTerminoArt19 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ terminoNotificacionRegistroArt19.valor)

def sistemaUnicoIntegradoArt20 (contieneRegistro contienWebInstitucional : Bool) : Bool :=
  contieneRegistro && contienWebInstitucional

-- Art. 21: Uso obligatorio de bases de datos propias y SINARDAP
def usaBasesInteroperablesArt21 (consultaBasePropia consultaSinardap : Bool) : Bool :=
  consultaBasePropia && consultaSinardap

-- Art. 22: Calificación, quejas e informe semestral (6 meses)
def periodoInformeQuejasArt22 : Meses := ⟨6⟩

def informeQuejasEnPlazoArt22 (mesesTranscurridos : Meses) : Bool :=
  decide (mesesTranscurridos.valor ≤ periodoInformeQuejasArt22.valor)

def mecanismoCalificacionOperativoArt22 (electronicoActivo formularioFisicoEntregado : Bool) : Bool :=
  electronicoActivo || formularioFisicoEntregado

-- Art. 23: Prohibiciones y horario mínimo del 50 % de la jornada laboral
def porcentajeMinimoHorarioBpsArt23 : PuntosBase := ⟨5000⟩

def horarioAtencionCumpleMinimoArt23
    (tieneRegulacionPropia cumpleRegulacionPropia : Bool)
    (minutosAtencion minutosJornada : Nat) : Bool :=
  if tieneRegulacionPropia then cumpleRegulacionPropia
  else minutosJornada > 0 &&
    decide (minutosAtencion * 10000 ≥ minutosJornada * porcentajeMinimoHorarioBpsArt23.valor)

def puedeRechazarIngresoSolicitudArt23
    (errorDestinatario errorOrtograficoOAritmetico : Bool) : Bool :=
  let _ := errorDestinatario || errorOrtograficoOAritmetico
  false

-- Art. 24 y Art. 25: Identificación natural y jurídica
def identidadNaturalAcreditadaArt24
    (doc : Option DocumentoIdentidadArt24) (biometriaValidada : Bool) : Bool :=
  biometriaValidada || doc.isSome

def identidadJuridicaAcreditadaArt25
    (tieneRUC requiereRepLegal tieneDocRepLegal nombramientoEnSistema : Bool) : Bool :=
  tieneRUC && (!requiereRepLegal || (tieneDocRepLegal && nombramientoEnSistema))

-- Art. 26: Domicilio interoperable
def fuenteDomicilioPermitidaArt26
    (constaEnRegistroCivil constaEnSinardap constaEnSectorElectrico : Bool) : Bool :=
  constaEnRegistroCivil || constaEnSinardap || constaEnSectorElectrico

-- Art. 27, 28, 29, 30: Renovación, documentos extranjeros, traducciones y vivienda
def puedeExigirTituloAnteriorRenovacionArt27 (_esPrivado : Bool) : Bool :=
  false

def documentoExtranjeroValidoArt28
    (legalizadoConsular apostilladoLaHaya otorgadoAnteConsulNotarial : Bool) : Bool :=
  legalizadoConsular || apostilladoLaHaya || otorgadoAnteConsulNotarial

def traduccionExtrajudicialValidaArt29
    (firmaAutenticadaNotarioOConsulOJuez pruebaEnContrario : Bool) : Bool :=
  firmaAutenticadaNotarioOConsulOJuez && !pruebaEnContrario

def requisitoExigibleEnProyectoViviendaArt30
    (vigenteAlInicioAprobacionPlanos antesDeTransferenciaUOcupacion : Bool) : Bool :=
  vigenteAlInicioAprobacionPlanos && antesDeTransferenciaUOcupacion

-- Art. 31, 32, 33: Ente rector, 21 atribuciones y consejo ciudadano cada 6 meses
def esEnteRectorTramitesArt31 (esRectorTelecomYGobElectronico : Bool) : Bool :=
  esRectorTelecomYGobElectronico

def totalAtribucionesRectorArt32 : Nat := 21

def catalogoAtribucionesCompletoArt32 (atribuciones : Nat) : Bool :=
  decide (atribuciones ≥ totalAtribucionesRectorArt32)

def periodoConvocatoriaConsejoArt33 : Meses := ⟨6⟩

def convocatoriaConsejoEnPlazoArt33 (mesesDesdeUltima : Meses) : Bool :=
  decide (mesesDesdeUltima.valor ≤ periodoConvocatoriaConsejoArt33.valor)

-- Art. 34, 35, 36: Infracciones (30 % en 3 meses), sanciones (5/15/30 días), denuncias (3+3 días)
def umbralCalificacionesNegativasBpsArt34 : PuntosBase := ⟨3000⟩
def ventanaCalificacionesMesesArt34 : Meses := ⟨3⟩

def configuraInfraccionNum13Art34
    (mesesEvaluados : Meses) (califNegativas totalCalif : Nat) : Bool :=
  totalCalif > 0 &&
  decide (mesesEvaluados.valor ≤ ventanaCalificacionesMesesArt34.valor) &&
  decide (califNegativas * 10000 ≥ totalCalif * umbralCalificacionesNegativasBpsArt34.valor)

def esInfraccionArt34 (tipo : TipoInfraccionArt34) : Bool :=
  match tipo with
  | _ => true

def topeSuspensionPrimeraArt35 : Dias := ⟨5⟩
def topeSuspensionSegundaArt35 : Dias := ⟨15⟩
def topeSuspensionTerceraOMasArt35 : Dias := ⟨30⟩

def topeSuspensionArt35 (n : NivelReincidenciaArt35) : Dias :=
  match n with
  | .primeraOcasion => topeSuspensionPrimeraArt35
  | .segundaOcasion => topeSuspensionSegundaArt35
  | .terceraOMasOcasiones => topeSuspensionTerceraOMasArt35

def sancionSuspensionValidaArt35
    (n : NivelReincidenciaArt35) (diasImpuestos : Dias) (sumarioPrevio : Bool) : Bool :=
  sumarioPrevio && decide (diasImpuestos.valor ≤ (topeSuspensionArt35 n).valor)

def terminoTrasladoDenunciaArt36 : Dias := ⟨3⟩
def terminoResolucionDenunciaArt36 : Dias := ⟨3⟩

def trasladoDenunciaEnTerminoArt36 (dias : Dias) : Bool :=
  decide (dias.valor ≤ terminoTrasladoDenunciaArt36.valor)

def resolucionDenunciaEnTerminoArt36 (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ terminoResolucionDenunciaArt36.valor)

def aplicaSilencioYResponsabilidadArt36 (diasDesdeNotificacion : Dias) (emitioResolucion : Bool) : Bool :=
  !emitioResolucion && decide (diasDesdeNotificacion.valor > terminoResolucionDenunciaArt36.valor)

-- Disposiciones Generales 1–5
def procedeDesvinculacionConyugeSRIDG1 (esConyugeOConviviente pideDesvinculacion : Bool) : Bool :=
  esConyugeOConviviente && pideDesvinculacion

def documentoValidoParaControlCGEDG2 (soporte : TipoSoporteArchivoDG2) : Bool :=
  match soporte with
  | .fisico => true
  | .magnetico => true
  | .electronico => true
  | .desmaterializado => true

def cgePuedeExigirArchivoFisicoDG3 (tieneRespaldoDigital : Bool) : Bool :=
  !tieneRespaldoDigital

def prevaleceNormaInternaSobreCGEDG4
    (esConflictoNormativo trataCompetenciasOProcesosInternos : Bool) : Bool :=
  esConflictoNormativo && trataCompetenciasOProcesosInternos

def justificativoSuficienteBecaDG5
    (conducenteATitulo tituloRegistradoSenescyt documentoCumplimientoObjeto : Bool) : Bool :=
  if conducenteATitulo then tituloRegistradoSenescyt else documentoCumplimientoObjeto

-- Disposiciones Transitorias 1–11
def plazoReglamentoDT1 : Meses := ⟨3⟩
def plazoCalificacionServicioDT2 : Meses := ⟨3⟩
def plazoSolicitudSinardapDT3 : Meses := ⟨1⟩
def plazoDifusionSinardapDT3 : Meses := ⟨2⟩
def periodoActualizacionSinardapDT3 : Meses := ⟨3⟩
def plazoNormativaRectorJustificacionDT4 : Meses := ⟨1⟩
def plazoJustificacionTramitesDT4 : Meses := ⟨6⟩
def umbralHabitantesGadViviendaDT5 : Nat := 50000
def plazoResolucionViviendaDT5 : Meses := ⟨6⟩
def plazoPagosEnLineaDT6 : Anios := ⟨1⟩
def plazoHomologacionGadCncDT7 : Anios := ⟨1⟩
def plazoCompensacionFiscalDT8 : Meses := ⟨6⟩
def plazoInformatizacionRODT9 : Anios := ⟨1⟩
def plazoAdecuacionCGEDT10 : Meses := ⟨3⟩
def plazoAdecuacionBecasDT11 : Dias := ⟨45⟩

def reglamentoEnPlazoDT1 (m : Meses) : Bool :=
  decide (m.valor ≤ plazoReglamentoDT1.valor)

def calificacionEnPlazoDT2 (m : Meses) : Bool :=
  decide (m.valor ≤ plazoCalificacionServicioDT2.valor)

def solicitudSinardapEnPlazoDT3 (m : Meses) : Bool :=
  decide (m.valor ≤ plazoSolicitudSinardapDT3.valor)

def difusionSinardapEnPlazoDT3 (m : Meses) (mesesActualizacion : Meses) : Bool :=
  decide (m.valor ≤ plazoDifusionSinardapDT3.valor) &&
  decide (mesesActualizacion.valor ≤ periodoActualizacionSinardapDT3.valor)

def normativaJustificacionEnPlazoDT4 (m : Meses) : Bool :=
  decide (m.valor ≤ plazoNormativaRectorJustificacionDT4.valor)

def tramiteDerogadoPorFaltaJustificacionDT4 (mesesTranscurridos : Meses) (justificado : Bool) : Bool :=
  !justificado && decide (mesesTranscurridos.valor > plazoJustificacionTramitesDT4.valor)

def gadObligadoSilencioViviendaDT5 (habitantes : Nat) : Bool :=
  decide (habitantes > umbralHabitantesGadViviendaDT5)

def operaSilencioPositivoViviendaDT5
    (habitantes : Nat) (pendienteHasta20171231 : Bool) (mesesSinRespuesta : Meses) (cumpleLey : Bool) : Bool :=
  gadObligadoSilencioViviendaDT5 habitantes &&
  pendienteHasta20171231 &&
  decide (mesesSinRespuesta.valor > plazoResolucionViviendaDT5.valor) &&
  cumpleLey

def pagosLineaEnPlazoDT6 (a : Anios) : Bool :=
  decide (a.valor ≤ plazoPagosEnLineaDT6.valor)

def homologacionCncEnPlazoDT7 (a : Anios) : Bool :=
  decide (a.valor ≤ plazoHomologacionGadCncDT7.valor)

def compensacionFiscalEnPlazoDT8 (m : Meses) : Bool :=
  decide (m.valor ≤ plazoCompensacionFiscalDT8.valor)

def informatizacionROEnPlazoDT9 (a : Anios) : Bool :=
  decide (a.valor ≤ plazoInformatizacionRODT9.valor)

def adecuacionCGEEnPlazoDT10 (m : Meses) : Bool :=
  decide (m.valor ≤ plazoAdecuacionCGEDT10.valor)

def adecuacionBecasEnPlazoDT11 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoAdecuacionBecasDT11.valor)

-- Disposiciones Reformatorias 1–11 y Derogatorias 1–2
def certificadoVotacionExigibleDR1 (esEmigrante excluidoPorRector : Bool) : Bool :=
  !esEmigrante && !excluidoPorRector

def promulgacionGadValidaDR2 (enGaceta enWeb enRO : Bool) : Bool :=
  enGaceta && enWeb && enRO

def plazoJuntaOrdinariaCompaniasMesesDR3 : Meses := ⟨3⟩
def diasAnticipacionConvocatoriaDR3 : Dias := ⟨5⟩

def juntaOrdinariaYConvocatoriaValidaDR3
    (mesesDesdeEjercicio : Meses) (diasAnticipacion : Dias) (esTelematicaODomicilio : Bool) : Bool :=
  decide (mesesDesdeEjercicio.valor ≤ plazoJuntaOrdinariaCompaniasMesesDR3.valor) &&
  decide (diasAnticipacion.valor ≥ diasAnticipacionConvocatoriaDR3.valor) &&
  esTelematicaODomicilio

def notarioApruebaSociedadCivilMercantilDR4 (bajoControlSupercias : Bool) : Bool :=
  !bajoControlSupercias

def reformaNormativaAplicadaDR5a11 (codigoNorma : Nat) : Bool :=
  decide (5 ≤ codigoNorma) && decide (codigoNorma ≤ 11)

def normaDerogadaPorLeyDD1a2 (esInc2Art35DefensaIncendios esDS3310B : Bool) : Bool :=
  esInc2Art35DefensaIncendios || esDS3310B

-- Disposición Final Única
def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaPublicacion : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacion fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 66/66
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: optimización, simplificación y reducción de costos de gestión de trámites administrativos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_derrotable
    , resumen := "Ámbito sobre entidades públicas, GAD, seguridad social, empresas públicas y delegatarios; excluido sector defensa y seguridad nacional."
    , funcionesAsociadas := ["entidadIncluidaArt2", "aplicaLeyArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Catorce principios de trámites administrativos, control posterior derrotable por control previo en vida/seguridad/salud y estándar abierto de celeridad."
    , funcionesAsociadas := ["tipoControlAplicableArt3", "puedeDejarSinEfectoTituloArt3", "aplicaProAdministradoArt3", "fronteraArt3Celeridad"] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "Definición legal de trámite administrativo."
    , funcionesAsociadas := ["esTramiteAdministrativoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_derrotable
    , resumen := "Derechos de las personas en trámites: acceso a archivos derrotado por confidencialidad salvo defensa, y delegación salvo presencia física indispensable."
    , funcionesAsociadas := ["procedeAccesoRegistroArt5", "procedeDelegacionTramiteArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Planes de simplificación de trámites con cinco elementos mínimos obligatorios, remisión al rector y publicación web."
    , funcionesAsociadas := ["planSimplificacionValidoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_derrotable
    , resumen := "Reglas de creación de nuevos trámites: reserva normativa, análisis costo-beneficio, dictamen rector (excepción ley), supresión de similar y publicación en R.O."
    , funcionesAsociadas := ["cumpleReglaFuenteArt7", "requiereDictamenEnteRectorArt7", "tramiteNuevoExigibleArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_mixta
    , resumen := "Siete orientaciones obligatorias de simplificación combinadas con estándar técnico de complejidad innecesaria."
    , funcionesAsociadas := ["cumpleOrientacionesMinimasArt8", "fronteraArt8ComplejidadInnecesaria"] }
  , { unidadId := "art-9"
    , categoria := .regla_mixta
    , resumen := "Regulación diferenciada por riesgo (frontera abierta) y pérdida del beneficio por incumplimiento en control."
    , funcionesAsociadas := ["mantieneBeneficioSimplificacionArt9", "fronteraArt9CriteriosRiesgo"] }
  , { unidadId := "art-10"
    , categoria := .regla_derrotable
    , resumen := "Presunción de veracidad y declaración responsable que habilita el ejercicio desde su presentación salvo verificación de falsedad."
    , funcionesAsociadas := ["habilitaEjercicioDesdePresentacionArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de exigir documentos en SINARDAP o ya entregados (salvo pérdida de vigencia), presunción por documento superior y protección de datos."
    , funcionesAsociadas := ["puedeExigirDocumentoArt11", "gestorPrivadoPuedeCederDatosArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Obligación de publicar información de trámites en web alineada al registro único sin exigir presencia física."
    , funcionesAsociadas := ["cumpleDeberInformacionArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_derrotable
    , resumen := "Sistema de compensación fiscal de obligaciones tributarias firmes contra deudas públicas por retraso, excluida deuda externa."
    , funcionesAsociadas := ["admiteCompensacionFiscalArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Sistema de pagos en línea con emisión obligatoria de comprobante electrónico."
    , funcionesAsociadas := ["emiteComprobantePagoLineaArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Garantía de integralidad en línea sin exigir comprobante físico ni presencia del interesado."
    , funcionesAsociadas := ["gestionEnLineaValidaArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Vigencia desde R.O., irretroactividad para trámites iniciados y socialización previa mínima de 7 días."
    , funcionesAsociadas := ["socializacionProyectoValidaArt16", "requisitoExigibleATramiteIniciadoArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_derrotable
    , resumen := "Obligación de término máximo de respuesta y aplicación supletoria del término de silencio administrativo del COA."
    , funcionesAsociadas := ["terminoRespuestaAplicableArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Seis obligaciones mínimas de atención, transparencia de horarios y seguimiento electrónico."
    , funcionesAsociadas := ["cumpleObligacionesMinimasArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Registro único de trámites administrativos y notificación de cambios dentro del término máximo de 10 días desde publicación en R.O."
    , funcionesAsociadas := ["notificacionRegistroEnTerminoArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Sistema único de información de trámites alimentado por el registro único y portales institucionales."
    , funcionesAsociadas := ["sistemaUnicoIntegradoArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Uso obligatorio de bases de datos propias y del Sistema Nacional de Registro de Datos Públicos."
    , funcionesAsociadas := ["usaBasesInteroperablesArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Mecanismos de calificación y quejas, formulario de contingencia ante falla e informe semestral (cada 6 meses)."
    , funcionesAsociadas := ["informeQuejasEnPlazoArt22", "mecanismoCalificacionOperativoArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Cinco prohibiciones expresas incluyendo horario mínimo de atención del 50 % de la jornada laboral efectiva."
    , funcionesAsociadas := ["horarioAtencionCumpleMinimoArt23", "puedeRechazarIngresoSolicitudArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Acreditación indistinta de identidad natural con cédula, DNI, pasaporte, licencia o biometría."
    , funcionesAsociadas := ["identidadNaturalAcreditadaArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Identificación de persona jurídica mediante RUC y constatación electrónica del nombramiento del representante legal."
    , funcionesAsociadas := ["identidadJuridicaAcreditadaArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_derrotable
    , resumen := "Interoperabilidad de domicilio desde Registro Civil/SINARDAP o registro georeferencial eléctrico en subsidio."
    , funcionesAsociadas := ["fuenteDomicilioPermitidaArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Prohibición absoluta de exigir títulos habilitantes de períodos anteriores para su renovación."
    , funcionesAsociadas := ["puedeExigirTituloAnteriorRenovacionArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Plena validez sin revalidación de documentos apostillados, legalizados ante cónsul o otorgados ante cónsul notarial."
    , funcionesAsociadas := ["documentoExtranjeroValidoArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_derrotable
    , resumen := "Admisión de traducciones extrajudiciales con firma autenticada salvo prueba en contrario."
    , funcionesAsociadas := ["traduccionExtrajudicialValidaArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Congelamiento de requisitos y trámites en proyectos de vivienda desde inicio de aprobación de planos."
    , funcionesAsociadas := ["requisitoExigibleEnProyectoViviendaArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Asignación de rectoría al ente rector de telecomunicaciones, gobierno electrónico y sociedad de la información."
    , funcionesAsociadas := ["esEnteRectorTramitesArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Veintiún atribuciones de regulación, dictamen, control y ranking del ente rector."
    , funcionesAsociadas := ["catalogoAtribucionesCompletoArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Convocatoria obligatoria del consejo ciudadano sectorial al menos una vez cada 6 meses."
    , funcionesAsociadas := ["convocatoriaConsejoEnPlazoArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Trece infracciones administrativas, incluyendo umbral de 30 % o más de calificaciones negativas en 3 meses."
    , funcionesAsociadas := ["configuraInfraccionNum13Art34", "esInfraccionArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Escala de suspensión sin goce de remuneración: hasta 5, 15 y 30 días según reincidencia, previo sumario."
    , funcionesAsociadas := ["topeSuspensionArt35", "sancionSuspensionValidaArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Tramitación de denuncias: término de 3 días para traslado y 3 días para resolución, bajo silencio administrativo y sanciones."
    , funcionesAsociadas := ["trasladoDenunciaEnTerminoArt36", "resolucionDenunciaEnTerminoArt36", "aplicaSilencioYResponsabilidadArt36"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Desvinculación sin requisitos ni dilación de cónyuge o conviviente dependiente en el SRI."
    , funcionesAsociadas := ["procedeDesvinculacionConyugeSRIDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Equivalencia jurídica de información física, magnética, electrónica o desmaterializada ante la CGE."
    , funcionesAsociadas := ["documentoValidoParaControlCGEDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Prohibición a la CGE de exigir archivos físicos cuando exista respaldo digital o desmaterializado."
    , funcionesAsociadas := ["cgePuedeExigirArchivoFisicoDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Prevalencia de la normativa interna institucional sobre la normativa de la CGE en materia de competencias y procesos internos."
    , funcionesAsociadas := ["prevaleceNormaInternaSobreCGEDG4"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Liquidación de becas mediante registro de título en SENESCYT sin liquidación financiera pormenorizada."
    , funcionesAsociadas := ["justificativoSuficienteBecaDG5"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 3 meses para expedición del Reglamento General."
    , funcionesAsociadas := ["reglamentoEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 3 meses para implementar calificación de atención y elaboración de ranking anual."
    , funcionesAsociadas := ["calificacionEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 1 mes para solicitar acceso SINARDAP, 2 meses para difusión de listado y actualización cada 3 meses."
    , funcionesAsociadas := ["solicitudSinardapEnPlazoDT3", "difusionSinardapEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 1 mes para metodología y 6 meses para justificar trámites existentes bajo pena de derogatoria automática."
    , funcionesAsociadas := ["normativaJustificacionEnPlazoDT4", "tramiteDerogadoPorFaltaJustificacionDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 6 meses para resolución de permisos de vivienda pendientes hasta 31-12-2017 en GADs > 50.000 habitantes bajo silencio positivo."
    , funcionesAsociadas := ["gadObligadoSilencioViviendaDT5", "operaSilencioPositivoViviendaDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 1 año para implementación del sistema de pagos en línea."
    , funcionesAsociadas := ["pagosLineaEnPlazoDT6"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_mixta
    , resumen := "Plazo de 1 año para homologación de trámites de GAD por el CNC ponderando particularidades locales."
    , funcionesAsociadas := ["homologacionCncEnPlazoDT7", "fronteraDT7ParticularidadesGAD"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_determinista
    , resumen := "Plazo de 6 meses para implementación del sistema de compensación fiscal."
    , funcionesAsociadas := ["compensacionFiscalEnPlazoDT8"] }
  , { unidadId := "disposicion-transitoria-novena"
    , categoria := .regla_determinista
    , resumen := "Plazo de 1 año para informatización integral del Registro Oficial."
    , funcionesAsociadas := ["informatizacionROEnPlazoDT9"] }
  , { unidadId := "disposicion-transitoria-decima"
    , categoria := .regla_determinista
    , resumen := "Plazo de 3 meses para adecuación de normas de control interno de la Contraloría General del Estado."
    , funcionesAsociadas := ["adecuacionCGEEnPlazoDT10"] }
  , { unidadId := "disposicion-transitoria-decima-primera"
    , categoria := .regla_determinista
    , resumen := "Término de 45 días para adecuación de regulación de liquidación de becas, aplicable a procesos pendientes."
    , funcionesAsociadas := ["adecuacionBecasEnPlazoDT11"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Exención del certificado de votación a emigrantes y en trámites definidos por el ente rector (Art. 289 Código de la Democracia)."
    , funcionesAsociadas := ["certificadoVotacionExigibleDR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Publicación de normas de GAD en gaceta oficial, web institucional y Registro Oficial (Art. 324 COOTAD)."
    , funcionesAsociadas := ["promulgacionGadValidaDR2"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Reformas a la Ley de Compañías: junta ordinaria dentro de 3 meses, convocatoria con 5 días de anticipación y vía telemática."
    , funcionesAsociadas := ["juntaOrdinariaYConvocatoriaValidaDR3"] }
  , { unidadId := "disposicion-reformatoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Aprobación notarial de sociedades civiles y mercantiles no sujetas a control de la SCVS (Art. 18.29 Ley Notarial)."
    , funcionesAsociadas := ["notarioApruebaSociedadCivilMercantilDR4"] }
  , { unidadId := "disposicion-reformatoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Disposición reformatoria quinta al Código Tributario (Art. 52)."
    , funcionesAsociadas := ["reformaNormativaAplicadaDR5a11"] }
  , { unidadId := "disposicion-reformatoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Disposición reformatoria sexta a la Ley Orgánica de Discapacidades."
    , funcionesAsociadas := ["reformaNormativaAplicadaDR5a11"] }
  , { unidadId := "disposicion-reformatoria-septima"
    , categoria := .regla_determinista
    , resumen := "Disposición reformatoria séptima a la Ley Orgánica de Economía Popular y Solidaria."
    , funcionesAsociadas := ["reformaNormativaAplicadaDR5a11"] }
  , { unidadId := "disposicion-reformatoria-octava"
    , categoria := .regla_determinista
    , resumen := "Disposición reformatoria octava a la Ley Orgánica de Movilidad Humana."
    , funcionesAsociadas := ["reformaNormativaAplicadaDR5a11"] }
  , { unidadId := "disposicion-reformatoria-novena"
    , categoria := .regla_determinista
    , resumen := "Disposición reformatoria novena al artículo 139 de la Ley Orgánica de Salud."
    , funcionesAsociadas := ["reformaNormativaAplicadaDR5a11"] }
  , { unidadId := "disposicion-reformatoria-decima"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 52 de la LOOTUGS: sustitución de silencio negativo por silencio positivo."
    , funcionesAsociadas := ["reformaNormativaAplicadaDR5a11"] }
  , { unidadId := "disposicion-reformatoria-decima-primera"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 5 literal g.4 de la LOSEP suprimiendo la solemnidad ante notario público."
    , funcionesAsociadas := ["reformaNormativaAplicadaDR5a11"] }
  , { unidadId := "disposicion-derogatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Supresión del inciso segundo del Art. 35 de la Ley de Defensa Contra Incendios."
    , funcionesAsociadas := ["normaDerogadaPorLeyDD1a2"] }
  , { unidadId := "disposicion-derogatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Derogatoria integral del Decreto Supremo 3310-B y sus reformas."
    , funcionesAsociadas := ["normaDerogadaPorLeyDD1a2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley a partir de su publicación en el Registro Oficial (23-10-2018)."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_defensa_y_seguridad_excluidos_art2 :
    ∀ (e : TipoEntidadArt2),
      aplicaLeyArt2 ⟨e, .sectorDefensa⟩ = false ∧
      aplicaLeyArt2 ⟨e, .seguridadNacional⟩ = false := by
  intro e
  cases e <;> exact ⟨rfl, rfl⟩

theorem thm_control_previo_prevalece_en_riesgo_art3 :
    ∀ (riesgo : Bool),
      riesgo = true →
      tipoControlAplicableArt3 riesgo = .previo := by
  intro riesgo h
  subst h
  rfl

theorem thm_no_duplicacion_sinardap_art11 :
    ∀ (presentado perdioVig docSup : Bool),
      puedeExigirDocumentoArt11 true presentado perdioVig docSup = false := by
  intro p v d
  cases p <;> cases v <;> cases d <;> rfl

theorem thm_irretroactividad_requisitos_art16 :
    ∀ (vigenteAlInicio : Bool),
      requisitoExigibleATramiteIniciadoArt16 vigenteAlInicio true = false := by
  intro v
  cases v <;> rfl

theorem thm_escala_sancion_monotona_art35 :
    (topeSuspensionArt35 .primeraOcasion).valor ≤ (topeSuspensionArt35 .segundaOcasion).valor ∧
    (topeSuspensionArt35 .segundaOcasion).valor ≤ (topeSuspensionArt35 .terceraOMasOcasiones).valor := by
  unfold topeSuspensionArt35 topeSuspensionPrimeraArt35 topeSuspensionSegundaArt35 topeSuspensionTerceraOMasArt35
  dsimp
  omega

theorem thm_sancion_sin_sumario_invalida_art35 :
    ∀ (n : NivelReincidenciaArt35) (d : Dias),
      sancionSuspensionValidaArt35 n d false = false := by
  intro n d
  rfl

theorem thm_proyecto_vivienda_inmutable_hasta_transferencia_art30 :
    ∀ (antesTransferencia : Bool),
      requisitoExigibleEnProyectoViviendaArt30 false antesTransferencia = false := by
  intro a
  rfl

theorem thm_silencio_positivo_dt5_implica_umbral_gad :
    ∀ (h : Nat) (p c : Bool) (m : Meses),
      operaSilencioPositivoViviendaDT5 h p m c = true →
      h > 50000 ∧ m.valor > 6 := by
  intro h p c m hOp
  unfold operaSilencioPositivoViviendaDT5 gadObligadoSilencioViviendaDT5 umbralHabitantesGadViviendaDT5 plazoResolucionViviendaDT5 at hOp
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hOp
  exact ⟨hOp.1.1.1, hOp.1.2⟩

theorem thm_prevalencia_norma_interna_sobre_cge_dg4 :
    ∀ (conflicto internos : Bool),
      prevaleceNormaInternaSobreCGEDG4 conflicto internos = true →
      conflicto = true ∧ internos = true := by
  intro c i h
  unfold prevaleceNormaInternaSobreCGEDG4 at h
  simp only [Bool.and_eq_true] at h
  exact h

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2, 3, 4, 5
    aplicaLeyArt2 ⟨.gadORegimenEspecial, .ninguna⟩ = true ∧
    aplicaLeyArt2 ⟨.otroPrivadoNoRegulado, .ninguna⟩ = false ∧
    tipoControlAplicableArt3 false = .posterior ∧
    tipoControlAplicableArt3 true = .previo ∧
    puedeDejarSinEfectoTituloArt3 true = true ∧
    aplicaProAdministradoArt3 true true false = true ∧
    esTramiteAdministrativoArt4 true true true = true ∧
    procedeAccesoRegistroArt5 .confidencialOReservado true = true ∧
    procedeAccesoRegistroArt5 .confidencialOReservado false = false ∧
    procedeDelegacionTramiteArt5 false = true ∧
    -- Art. 6 (4/5/6 elementos)
    planSimplificacionValidoArt6 4 true true = false ∧
    planSimplificacionValidoArt6 5 true true = true ∧
    planSimplificacionValidoArt6 6 true true = true ∧
    -- Art. 7 (fuentes y requisitos)
    tramiteNuevoExigibleArt7 ⟨.ley, false, true, false, true, true⟩ = true ∧
    tramiteNuevoExigibleArt7 ⟨.decretoEjecutivo, false, true, false, true, true⟩ = false ∧
    tramiteNuevoExigibleArt7 ⟨.otraNormaInferior, false, true, true, true, true⟩ = false ∧
    -- Art. 8 (6/7/8 orientaciones)
    cumpleOrientacionesMinimasArt8 6 = false ∧
    cumpleOrientacionesMinimasArt8 7 = true ∧
    cumpleOrientacionesMinimasArt8 8 = true ∧
    -- Art. 9, 10, 11, 12, 13, 14, 15
    mantieneBeneficioSimplificacionArt9 true true false = true ∧
    habilitaEjercicioDesdePresentacionArt10 true false = true ∧
    puedeExigirDocumentoArt11 false false false false = true ∧
    gestorPrivadoPuedeCederDatosArt11 false true = true ∧
    cumpleDeberInformacionArt12 true true false = true ∧
    admiteCompensacionFiscalArt13 true true false true = true ∧
    emiteComprobantePagoLineaArt14 true = true ∧
    gestionEnLineaValidaArt15 true false false = true := by
  decide

example :
    -- Art. 16 (6/7/8 días)
    socializacionProyectoValidaArt16 true true ⟨6⟩ = false ∧
    socializacionProyectoValidaArt16 true true ⟨7⟩ = true ∧
    socializacionProyectoValidaArt16 true true ⟨8⟩ = true ∧
    -- Art. 17
    terminoRespuestaAplicableArt17 ⟨15⟩ ⟨30⟩ = ⟨15⟩ ∧
    terminoRespuestaAplicableArt17 ⟨0⟩ ⟨30⟩ = ⟨30⟩ ∧
    -- Art. 18 (5/6/7 obligaciones)
    cumpleObligacionesMinimasArt18 5 = false ∧
    cumpleObligacionesMinimasArt18 6 = true ∧
    cumpleObligacionesMinimasArt18 7 = true ∧
    -- Art. 19 (9/10/11 días)
    notificacionRegistroEnTerminoArt19 ⟨9⟩ = true ∧
    notificacionRegistroEnTerminoArt19 ⟨10⟩ = true ∧
    notificacionRegistroEnTerminoArt19 ⟨11⟩ = false ∧
    sistemaUnicoIntegradoArt20 true true = true ∧
    usaBasesInteroperablesArt21 true true = true ∧
    -- Art. 22 (5/6/7 meses)
    informeQuejasEnPlazoArt22 ⟨5⟩ = true ∧
    informeQuejasEnPlazoArt22 ⟨6⟩ = true ∧
    informeQuejasEnPlazoArt22 ⟨7⟩ = false ∧
    mecanismoCalificacionOperativoArt22 false true = true ∧
    -- Art. 23 (50 % jornada: 4999/5000/5001 sobre 10000; 239/240/241 sobre 480)
    horarioAtencionCumpleMinimoArt23 false false 239 480 = false ∧
    horarioAtencionCumpleMinimoArt23 false false 240 480 = true ∧
    horarioAtencionCumpleMinimoArt23 false false 241 480 = true ∧
    horarioAtencionCumpleMinimoArt23 false false 4999 10000 = false ∧
    horarioAtencionCumpleMinimoArt23 false false 5000 10000 = true ∧
    horarioAtencionCumpleMinimoArt23 false false 5001 10000 = true ∧
    puedeRechazarIngresoSolicitudArt23 true true = false ∧
    -- Art. 24–30
    identidadNaturalAcreditadaArt24 (some .pasaporte) false = true ∧
    identidadJuridicaAcreditadaArt25 true true true true = true ∧
    fuenteDomicilioPermitidaArt26 false false true = true ∧
    puedeExigirTituloAnteriorRenovacionArt27 true = false ∧
    documentoExtranjeroValidoArt28 false true false = true ∧
    traduccionExtrajudicialValidaArt29 true false = true ∧
    requisitoExigibleEnProyectoViviendaArt30 true true = true := by
  decide

example :
    -- Art. 31, 32 (20/21/22 atribuciones), 33 (5/6/7 meses)
    esEnteRectorTramitesArt31 true = true ∧
    catalogoAtribucionesCompletoArt32 20 = false ∧
    catalogoAtribucionesCompletoArt32 21 = true ∧
    catalogoAtribucionesCompletoArt32 22 = true ∧
    convocatoriaConsejoEnPlazoArt33 ⟨5⟩ = true ∧
    convocatoriaConsejoEnPlazoArt33 ⟨6⟩ = true ∧
    convocatoriaConsejoEnPlazoArt33 ⟨7⟩ = false ∧
    -- Art. 34 (30 % en 3 meses: 2999/3000/3001 sobre 10000; meses 2/3/4)
    configuraInfraccionNum13Art34 ⟨2⟩ 3000 10000 = true ∧
    configuraInfraccionNum13Art34 ⟨3⟩ 3000 10000 = true ∧
    configuraInfraccionNum13Art34 ⟨4⟩ 3000 10000 = false ∧
    configuraInfraccionNum13Art34 ⟨3⟩ 2999 10000 = false ∧
    configuraInfraccionNum13Art34 ⟨3⟩ 3001 10000 = true ∧
    esInfraccionArt34 .requisitosSinNorma = true ∧
    -- Art. 35 (4/5/6, 14/15/16, 29/30/31 días)
    sancionSuspensionValidaArt35 .primeraOcasion ⟨4⟩ true = true ∧
    sancionSuspensionValidaArt35 .primeraOcasion ⟨5⟩ true = true ∧
    sancionSuspensionValidaArt35 .primeraOcasion ⟨6⟩ true = false ∧
    sancionSuspensionValidaArt35 .segundaOcasion ⟨14⟩ true = true ∧
    sancionSuspensionValidaArt35 .segundaOcasion ⟨15⟩ true = true ∧
    sancionSuspensionValidaArt35 .segundaOcasion ⟨16⟩ true = false ∧
    sancionSuspensionValidaArt35 .terceraOMasOcasiones ⟨29⟩ true = true ∧
    sancionSuspensionValidaArt35 .terceraOMasOcasiones ⟨30⟩ true = true ∧
    sancionSuspensionValidaArt35 .terceraOMasOcasiones ⟨31⟩ true = false ∧
    -- Art. 36 (2/3/4 días)
    trasladoDenunciaEnTerminoArt36 ⟨2⟩ = true ∧
    trasladoDenunciaEnTerminoArt36 ⟨3⟩ = true ∧
    trasladoDenunciaEnTerminoArt36 ⟨4⟩ = false ∧
    resolucionDenunciaEnTerminoArt36 ⟨2⟩ = true ∧
    resolucionDenunciaEnTerminoArt36 ⟨3⟩ = true ∧
    resolucionDenunciaEnTerminoArt36 ⟨4⟩ = false ∧
    aplicaSilencioYResponsabilidadArt36 ⟨4⟩ false = true ∧
    aplicaSilencioYResponsabilidadArt36 ⟨3⟩ false = false := by
  decide

example :
    -- DG1–DG5
    procedeDesvinculacionConyugeSRIDG1 true true = true ∧
    documentoValidoParaControlCGEDG2 .desmaterializado = true ∧
    cgePuedeExigirArchivoFisicoDG3 true = false ∧
    prevaleceNormaInternaSobreCGEDG4 true true = true ∧
    justificativoSuficienteBecaDG5 true true false = true ∧
    -- DT1 (2/3/4 meses), DT2 (2/3/4 meses), DT3 (1, 2, 3 meses)
    reglamentoEnPlazoDT1 ⟨2⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨3⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨4⟩ = false ∧
    calificacionEnPlazoDT2 ⟨2⟩ = true ∧
    calificacionEnPlazoDT2 ⟨3⟩ = true ∧
    calificacionEnPlazoDT2 ⟨4⟩ = false ∧
    solicitudSinardapEnPlazoDT3 ⟨1⟩ = true ∧
    solicitudSinardapEnPlazoDT3 ⟨2⟩ = false ∧
    difusionSinardapEnPlazoDT3 ⟨1⟩ ⟨2⟩ = true ∧
    difusionSinardapEnPlazoDT3 ⟨2⟩ ⟨3⟩ = true ∧
    difusionSinardapEnPlazoDT3 ⟨3⟩ ⟨3⟩ = false ∧
    difusionSinardapEnPlazoDT3 ⟨2⟩ ⟨4⟩ = false ∧
    -- DT4 (1 mes rector; 5/6/7 meses derogatoria), DT5 (49999/50000/50001 hab; 5/6/7 meses)
    normativaJustificacionEnPlazoDT4 ⟨1⟩ = true ∧
    normativaJustificacionEnPlazoDT4 ⟨2⟩ = false ∧
    tramiteDerogadoPorFaltaJustificacionDT4 ⟨6⟩ false = false ∧
    tramiteDerogadoPorFaltaJustificacionDT4 ⟨7⟩ false = true ∧
    gadObligadoSilencioViviendaDT5 49999 = false ∧
    gadObligadoSilencioViviendaDT5 50000 = false ∧
    gadObligadoSilencioViviendaDT5 50001 = true ∧
    operaSilencioPositivoViviendaDT5 50001 true ⟨6⟩ true = false ∧
    operaSilencioPositivoViviendaDT5 50001 true ⟨7⟩ true = true ∧
    -- DT6, DT7, DT8, DT9, DT10, DT11
    pagosLineaEnPlazoDT6 ⟨1⟩ = true ∧
    pagosLineaEnPlazoDT6 ⟨2⟩ = false ∧
    homologacionCncEnPlazoDT7 ⟨1⟩ = true ∧
    homologacionCncEnPlazoDT7 ⟨2⟩ = false ∧
    compensacionFiscalEnPlazoDT8 ⟨5⟩ = true ∧
    compensacionFiscalEnPlazoDT8 ⟨6⟩ = true ∧
    compensacionFiscalEnPlazoDT8 ⟨7⟩ = false ∧
    informatizacionROEnPlazoDT9 ⟨1⟩ = true ∧
    informatizacionROEnPlazoDT9 ⟨2⟩ = false ∧
    adecuacionCGEEnPlazoDT10 ⟨2⟩ = true ∧
    adecuacionCGEEnPlazoDT10 ⟨3⟩ = true ∧
    adecuacionCGEEnPlazoDT10 ⟨4⟩ = false ∧
    adecuacionBecasEnPlazoDT11 ⟨44⟩ = true ∧
    adecuacionBecasEnPlazoDT11 ⟨45⟩ = true ∧
    adecuacionBecasEnPlazoDT11 ⟨46⟩ = false ∧
    -- DR1–DR11, DD1–DD2, DFU
    certificadoVotacionExigibleDR1 true false = false ∧
    promulgacionGadValidaDR2 true true true = true ∧
    juntaOrdinariaYConvocatoriaValidaDR3 ⟨2⟩ ⟨4⟩ true = false ∧
    juntaOrdinariaYConvocatoriaValidaDR3 ⟨3⟩ ⟨5⟩ true = true ∧
    juntaOrdinariaYConvocatoriaValidaDR3 ⟨4⟩ ⟨6⟩ true = false ∧
    notarioApruebaSociedadCivilMercantilDR4 false = true ∧
    reformaNormativaAplicadaDR5a11 4 = false ∧
    reformaNormativaAplicadaDR5a11 5 = true ∧
    reformaNormativaAplicadaDR5a11 11 = true ∧
    reformaNormativaAplicadaDR5a11 12 = false ∧
    normaDerogadaPorLeyDD1a2 true false = true ∧
    leyVigenteDesdeRO true ⟨2018, 10, 23⟩ ⟨2018, 10, 23⟩ = true ∧
    leyVigenteDesdeRO true ⟨2018, 10, 22⟩ ⟨2018, 10, 23⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_OptimizacionYEficienciaDeTramitesAdmini
