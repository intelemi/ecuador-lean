import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_ArmasMunicionesExplosivosYMaterialesRelacionados

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos,
sin evaluación nativa externa) de la **Ley de Armas, Municiones, Explosivos y Materiales Relacionados**
(R.O. 680, Cuarto Suplemento, 11-11-2024; 109/109 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 5 num. 11 define arma de fuego antigua como la fabricada en `1899` o antes.
  - Art. 57 fija edad mínima de `25` años para tenencia y porte de defensa personal.
  - Art. 63 fija vigencia máxima de `5` años para autorizaciones y término máximo de respuesta de `30` días.
  - Art. 65 fija término de `8` días para reimpresión por pérdida o deterioro.
  - Arts. 83–85 fijan sanciones administrativas de 1.ª (`50 %` SBU, `1` mes), 2.ª (`75 %` SBU, `2` meses)
    y 3.ª clase (`100 %` SBU, `3` meses).
  - Disposiciones Transitorias 2, 4, 5, 7, 8 y 9 fijan plazos de `90` días, `1` año, `90` días, `2` años y `6` meses.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_ArmasMunicionesExplosivosYMaterialesRelacionados

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (109/109 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-armas-municiones-explosivos-y-materiales-relacionados"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 109
  , fechaVigenciaDesde := 20241111
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20"
  , "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30"
  , "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40"
  , "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50"
  , "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60"
  , "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69", "art-70"
  , "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80"
  , "art-81", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta"
  , "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena"
  , "disposicion-general-decima"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena"
  , "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive SujetoReguladoArt2 where
  | institucionPublicaNacional
  | organismoPublicoExtranjero
  | personaNatural
  | personaJuridica
  deriving DecidableEq, Repr, BEq

inductive PrincipioRectorArt4 where
  | derechosHumanosYConstitucion
  | tratadosInternacionales
  | legalidad
  | transparencia
  | tratoJusto
  | interesPublico
  | confidencialidad
  | proporcionalidad
  | responsabilidad
  | necesidad
  | profesionalizacion
  | respetoMedioAmbiente
  | coordinacionInterinstitucional
  | responsabilidadSocial
  deriving DecidableEq, Repr, BEq

inductive CategoriaMaterialArt5 where
  | armaDeFuego
  | armaDeFuegoAntigua
  | armaNeumatica
  | armaElectrica
  | armaBiologicaOToxinica
  | armaQuimica
  | municion
  | explosivo
  | sustanciaQuimicaControlada
  | agenteBiologicoControlado
  | materialRelacionado
  deriving DecidableEq, Repr, BEq

inductive BienReguladoArt6 where
  | armaUsoPrivativoFuerzaPublica
  | armaNeumatica
  | armaElectrica
  | armaDestruccionMasiva
  | armaDeFuego
  | municion
  | explosivo
  | medioInflamableOFuegoArtificio
  | sustanciaQuimicaOAgenteBiologico
  | instalacionFabricacionAlmacenamientoComercio
  deriving DecidableEq, Repr, BEq

inductive AtribucionEnteRectorArt9 where
  | politicasYLineamientosCCFFAA
  | autorizarAdquisicionFuerzasArmadas
  | autorizarAdquisicionSeguridadCiudadana
  | autorizarAdquisicionSistemaPenitenciario
  | autorizarFabricasExplosivos
  | presidirAutoridadQuimicaBiologica
  | fijarValoresYRubros
  | determinarCuposImportExport
  | establecerSistemaTrazabilidad
  deriving DecidableEq, Repr, BEq

inductive OrganismoApoyoArt15 where
  | policiaNacional
  | servicioNacionalAduanas
  | otroOrganismoReglamentario
  deriving DecidableEq, Repr, BEq

inductive FinArmaUsoCivilArt19 where
  | defensaPersonal
  | seguridadYVigilancia
  | deporteYTiroRecreativo
  | coleccion
  deriving DecidableEq, Repr, BEq

inductive ClasificacionMunicionArt27 where
  | exclusivoFFAA
  | exclusivoPoliciaNacional
  | exclusivoVigilanciaPenitenciaria
  | usoParticular
  | usoMenosLetal
  deriving DecidableEq, Repr, BEq

inductive CategoriaQuimicaControladaArt37 where
  | lista1CAQ
  | lista2CAQ
  | lista3CAQ
  | precursorExplosivoOADM
  | agenteRepresionDisturbios
  | inflamableAsfixianteToxinicaCorrosiva
  | instalacionQuimicaDefinida
  deriving DecidableEq, Repr, BEq

inductive ModalidadInternacionArt46 where
  | definitivaResidente
  | temporalDeportistaExtranjero
  | temporalExhibicionFabricante
  deriving DecidableEq, Repr, BEq

inductive ResultadoInternacionArt46 where
  | autorizadaConsularYCaudiaTemporal
  | autorizadaTemporalConRetorno
  | incautacionPorInobservancia
  deriving DecidableEq, Repr, BEq

inductive InfraccionPermisoArt61 where
  | modificacionIdentificacion
  | modificacionCalibrePotencia
  | porteBajoAlcoholODrogas
  | porteEnManifestacionOEvento
  | porteSinPermisoOCaducado
  | municionProhibidaOExcedida
  | supresorOcultamiento
  | dispositivoOpticoNoAutorizado
  | exhibicionSinDesactivar
  | porteExpuesto
  | porteEnCentroEducativo
  deriving DecidableEq, Repr, BEq

inductive NivelSancionAdminArt83 where
  | primeraClase
  | segundaClase
  | terceraClase
  | graveCancelacion
  deriving DecidableEq, Repr, BEq

structure SancionAdministrativaArt83 where
  multaPorcentajeSBU : PuntosBase
  mesesIncautacion : Meses
  cancelaPermiso : Bool
  incautaMaterial : Bool
  deriving DecidableEq, Repr, BEq

inductive InstanciaSancionadoraArt82 where
  | jefeCentroControlArmas
  | directorControlArmasCCFFAA
  deriving DecidableEq, Repr, BEq

inductive ViaTransferenciaArmaDG6 where
  | entreParticularesOEscripturaPublica
  | compraNuevaAComercianteAutorizado
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas (estándares jurídicos abiertos genuinos)
-- ============================================================================

def fronteraArt20EstadoNecesidad : FormalisationBoundary :=
  { unidadId := "art-20"
  , conceptoIndeterminado :=
      "Protección ante ataque o agresión en situación de estado de necesidad"
  , motivoAbstencion :=
      "La existencia de ataque actual e ilegítimo y necesidad racional de defensa depende de los hechos del caso."
  , autoridadInterprete :=
      "Juez competente y Dirección de Control de Armas en vía administrativa"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2 y Art. 4
def aplicaEnTerritorioArt2 (enTerritorioNacional : Bool) (_sujeto : SujetoReguladoArt2) : Bool :=
  enTerritorioNacional

def principioRigeLeyArt4 (_p : PrincipioRectorArt4) (cumpleDerechosYLegalidad : Bool) : Bool :=
  cumpleDerechosYLegalidad

-- Art. 5 (umbral 1899 para arma de fuego antigua) y Art. 6
def anioLimiteArmaAntiguaArt5 : Nat := 1899

def esArmaFuegoAntiguaArt5 (anioFabricacion : Nat) : Bool :=
  decide (anioFabricacion ≤ anioLimiteArmaAntiguaArt5)

def tipoMaterialDefinidoArt5 (cat : CategoriaMaterialArt5) (anioFabricacion : Nat) : CategoriaMaterialArt5 :=
  match cat with
  | .armaDeFuego => if esArmaFuegoAntiguaArt5 anioFabricacion then .armaDeFuegoAntigua else .armaDeFuego
  | otro => otro

def esBienReguladoPorLeyArt6 (_bien : BienReguladoArt6) : Bool :=
  true

-- Art. 7 - 16 (Estructura institucional)
def esEnteRectorDefensaArt7 (esMinisterioDefensa : Bool) : Bool :=
  esMinisterioDefensa

def potestadControlRectorArt8 (esEnteRectorOCCFFAA cumpleMotivacion : Bool) : Bool :=
  esEnteRectorOCCFFAA && cumpleMotivacion

def ejerceAtribucionEnteRectorArt9
    (_attr : AtribucionEnteRectorArt9) (informePrevioCCFFAA : Bool) : Bool :=
  informePrevioCCFFAA

def competenciaDesconcentradaCCFFAAArt10 (enJurisdiccion : Bool) (esCCFFAA : Bool) : Bool :=
  enJurisdiccion && esCCFFAA

def puedeAutorizarCCFFAAArt11 (cumpleRequisitos esUsoPrivativoFuerzaPublica : Bool) : Bool :=
  cumpleRequisitos && !esUsoPrivativoFuerzaPublica

def ejecutaPoliticaControlArmasArt12 (esDireccionControlArmas : Bool) (lineamientoRector : Bool) : Bool :=
  esDireccionControlArmas && lineamientoRector

def ejerceAtribucionDCAArt13
    (esDireccionControlArmas requiereAprobacionCCFFAA aprobacionCCFFAA : Bool) : Bool :=
  esDireccionControlArmas && (!requiereAprobacionCCFFAA || aprobacionCCFFAA)

def esOrganoOperativoControlArt14 (lineamientoReglamentario : Bool) : Bool :=
  lineamientoReglamentario

def esOrganismoDeApoyoArt15 (o : OrganismoApoyoArt15) (definidoEnReglamento : Bool) : Bool :=
  match o with
  | .policiaNacional => true
  | .servicioNacionalAduanas => true
  | .otroOrganismoReglamentario => definidoEnReglamento

def cumpleObligacionApoyoArt16 (enAmbitoCompetencia cooperaConFFAA : Bool) : Bool :=
  enAmbitoCompetencia && cooperaConFFAA

-- Art. 17 - 25 (Clasificación de armas)
def esArmaDeFuegoArt17 (portatilConCanon lanzaPorExplosivo : Bool) : Bool :=
  portatilConCanon && lanzaPorExplosivo

def esArmaDotacionEstatalArt18 (entregadaPorEstado paraMisionConstitucional : Bool) : Bool :=
  entregadaPorEstado && paraMisionConstitucional

def esFinUsoCivilAutorizadoArt19 (_fin : FinArmaUsoCivilArt19) (conformeReglamento : Bool) : Bool :=
  conformeReglamento

def habilitaDefensaPersonalArt20 (esPersonaNatural cumpleCalibreReglamento estadoNecesidad : Bool) : Bool :=
  esPersonaNatural && cumpleCalibreReglamento && estadoNecesidad

def habilitaArmaSeguridadPrivadaArt21
    (prestadoraAutorizada usoExclusivoServicio esMisionDiplomatica procEspecial : Bool) : Bool :=
  usoExclusivoServicio && (prestadoraAutorizada || (esMisionDiplomatica && procEspecial))

def usoArmaDeportivaPermitidoArt22
    (clubOFederacionAdscrita esCaceriaDeportivaOEntretenimiento : Bool) : Bool :=
  clubOFederacionAdscrita && !esCaceriaDeportivaOEntretenimiento

def armaColeccionAutorizadaArt23 (autorizadaReglamento tienePermisoTenencia : Bool) : Bool :=
  autorizadaReglamento && tienePermisoTenencia

def esArmaMenosLetalAutorizadaArt24 (autorizadaPorEnteRector esTraumaticaOFogueo : Bool) : Bool :=
  autorizadaPorEnteRector && esTraumaticaOFogueo

def esArmaElectricaAutorizadaArt25 (tienePermisoOAutorizacionRector : Bool) : Bool :=
  tienePermisoOAutorizacionRector

-- Art. 26 - 38 (Municiones, explosivos, materiales relacionados, sustancias químicas y biológicas)
def esMunicionDefinidaArt26 (esCartuchoOComponente : Bool) : Bool :=
  esCartuchoOComponente

def usoMunicionPermitidoArt27 (c : ClasificacionMunicionArt27) (esFuerzaPublicaAutorizada : Bool) : Bool :=
  match c with
  | .exclusivoFFAA => esFuerzaPublicaAutorizada
  | .exclusivoPoliciaNacional => esFuerzaPublicaAutorizada
  | .exclusivoVigilanciaPenitenciaria => esFuerzaPublicaAutorizada
  | .usoParticular => true
  | .usoMenosLetal => true

def manejoExplosivoPermitidoArt28
    (tieneAutorizacion finDeterminadoInformado fabricacionArtesanalQuimicosSinAut : Bool) : Bool :=
  tieneAutorizacion && finDeterminadoInformado && !fabricacionArtesanalQuimicosSinAut

def materiaPrimaExplosivosAutorizadaArt29 (finDeterminado autorizadoPorDefensa : Bool) : Bool :=
  finDeterminado && autorizadoPorDefensa

def habilitaUsoSustanciasArt30
    (informeFavorableCCFFAA localAutorizado esAridosYPetreos permisoPrevioGAD : Bool) : Bool :=
  informeFavorableCCFFAA && localAutorizado && (!esAridosYPetreos || permisoPrevioGAD)

def actividadFuegosArtificioPermitidaArt31 (cumpleRequisitosReglamento : Bool) : Bool :=
  cumpleRequisitosReglamento

def exportacionExplosivosAutorizadaArt32 (autorizadoComercianteExportador cumpleReglamento : Bool) : Bool :=
  autorizadoComercianteExportador && cumpleReglamento

def usoMaterialRelacionadoPermitidoArt33 (cumpleReglamento esAccesorioPrivativoFuerzaPublica : Bool) : Bool :=
  cumpleReglamento && !esAccesorioPrivativoFuerzaPublica

def usoAccesoriosDeportistasArt34 (deportistaRegistrado torneoOPracticaAdscrita : Bool) : Bool :=
  deportistaRegistrado && torneoOPracticaAdscrita

def listaEquiposQuimicosVigentesArt35 (emitidaPorANAQB actualizada : Bool) : Bool :=
  emitidaPorANAQB && actualizada

def equipoQuimicoSometidoControlArt36 (enListaANAQB : Bool) : Bool :=
  enListaANAQB

def sustanciaQuimicaSometidaControlArt37 (_cat : CategoriaQuimicaControladaArt37) : Bool :=
  true

def agenteBiologicoControladoArt38 (determinadoAmenazaANAQB : Bool) : Bool :=
  determinadoAmenazaANAQB

-- Art. 39 - 50 (Fabricación, marcación, importación, exportación y comercialización)
def fabricacionExportacionArmasArt39
    (esPersonaJuridica autorizadoPorDefensa informeCCFFAA trazabilidad uranioEmpobrecido enZonaFranca : Bool) : Bool :=
  esPersonaJuridica && autorizadoPorDefensa && informeCCFFAA && trazabilidad && !uranioEmpobrecido && !enZonaFranca

def marcacionArmaCompletaArt40 (indicaEstado marcaFabricante numeroSerie : Bool) : Bool :=
  indicaEstado && marcaFabricante && numeroSerie

def marcacionMunicionCompletaArt41 (marcaFabricante numeroLote calibre : Bool) : Bool :=
  marcaFabricante && numeroLote && calibre

def instalacionFabricaAutorizadaArt42
    (esFuegosArtificio esPersonaJuridica autorizadoDefensa informeFavorableCCFFAA trazabilidad : Bool) : Bool :=
  (esFuegosArtificio || esPersonaJuridica) && autorizadoDefensa && informeFavorableCCFFAA && trazabilidad

def prototipoAprobadoParaProduccionArt43 (entidadAutorizada aprobacionTecnicaRector : Bool) : Bool :=
  entidadAutorizada && aprobacionTecnicaRector

def importacionPermitidaArt44
    (esOrganismoEstatalSeguridad autorizadoDefensa sinFabricacionNacional cupoAutorizado : Bool) : Bool :=
  if esOrganismoEstatalSeguridad then autorizadoDefensa
  else autorizadoDefensa && sinFabricacionNacional && cupoAutorizado

def comercianteNoImportadorHabilitadoArt45 (adquiereDeNacionalOImportador cumpleReglamento : Bool) : Bool :=
  adquiereDeNacionalOImportador && cumpleReglamento

def evaluarInternacionArmaArt46
    (modalidad : ModalidadInternacionArt46)
    (autorizacionConsularPrevia retornaAlFinalizar : Bool) : ResultadoInternacionArt46 :=
  match modalidad with
  | .definitivaResidente =>
    if autorizacionConsularPrevia then .autorizadaConsularYCaudiaTemporal
    else .incautacionPorInobservancia
  | .temporalDeportistaExtranjero =>
    if retornaAlFinalizar then .autorizadaTemporalConRetorno
    else .incautacionPorInobservancia
  | .temporalExhibicionFabricante =>
    if autorizacionConsularPrevia && retornaAlFinalizar then .autorizadaTemporalConRetorno
    else .incautacionPorInobservancia

def controlImportacionYComisoArt47 (importacionFacultada controlCalidadDCA : Bool) : Bool :=
  importacionFacultada && controlCalidadDCA

def despachoAduaneroPermitidoArt48
    (esDotacionFuerzaPublica autorizacionDefensa tieneDocumentacionYGuiaDCA : Bool) : Bool :=
  if esDotacionFuerzaPublica then autorizacionDefensa
  else tieneDocumentacionYGuiaDCA

def registroComercializacionCumplidoArt49 (registraArmas registraMunicionesYMateriales : Bool) : Bool :=
  registraArmas && registraMunicionesYMateriales

def priorizaCompraEntidadPublicaArt50 (entidadPublicaAutorizada conformeLeyCompras : Bool) : Bool :=
  entidadPublicaAutorizada && conformeLeyCompras

-- Art. 51 - 53 (Almacenamiento y transporte)
def localAlmacenamientoExplosivosValidoArt51
    (inspeccionadoYAutorizadoDCA enCentroPoblado enPropiedadComunitariaOAncestral soloPersonalEspecializado : Bool) : Bool :=
  inspeccionadoYAutorizadoDCA && !enCentroPoblado && !enPropiedadComunitariaOAncestral && soloPersonalEspecializado

def manejoExplosivoCaducadoArt51 (caducado dadoDeBajaYDestruido esEstatal informeCCFFAA : Bool) : Bool :=
  !caducado || (dadoDeBajaYDestruido && (!esEstatal || informeCCFFAA))

def localAlmacenamientoArmasValidoArt52 (inspeccionadoYAutorizadoDCA : Bool) : Bool :=
  inspeccionadoYAutorizadoDCA

def transporteMaterialControladoValidoArt53 (autorizado cumpleSeguridadYTrazabilidad : Bool) : Bool :=
  autorizado && cumpleSeguridadYTrazabilidad

-- Art. 54 - 62 (Permisos de tenencia, porte, prohibiciones y excepciones)
def permisoNominalValidoArt54 (emitidoCCFFAA nominalIntransferible armaRegistrada : Bool) : Bool :=
  emitidoCCFFAA && nominalIntransferible && armaRegistrada

def permisoTenenciaValidoArt55 (emitidoDCA direccionDeterminada : Bool) : Bool :=
  emitidoDCA && direccionDeterminada

def permisoPorteValidoArt56 (esPersonaNatural emitidoDCA armaRegistrada : Bool) : Bool :=
  esPersonaNatural && emitidoDCA && armaRegistrada

def edadMinimaPorteTenenciaArt57 : Anios := ⟨25⟩

def cumpleRequisitosDefensaPersonalArt57
    (edad : Anios)
    (certificadoSaludAvaladoMSP certificadoDestreza esDeportistaSoloTenencia : Bool)
    (sinCondenaEjecutoriada sinAntecedentesViolenciaFamiliar : Bool) : Bool :=
  edad.valor ≥ edadMinimaPorteTenenciaArt57.valor &&
  certificadoSaludAvaladoMSP &&
  (certificadoDestreza || esDeportistaSoloTenencia) &&
  sinCondenaEjecutoriada &&
  sinAntecedentesViolenciaFamiliar

def permisoSeguridadPrivadaValidoArt58 (companiaVigilancia solicitaCCFFAA finExclusivoServicio : Bool) : Bool :=
  companiaVigilancia && solicitaCCFFAA && finExclusivoServicio

def solicitudTenenciaDeportivaArt59
    (deportistaAcreditado cumpleEdadLegal solicitaPadreOTutor : Bool) : Bool :=
  deportistaAcreditado && (cumpleEdadLegal || solicitaPadreOTutor)

def permisoSeguridadDiplomaticaArt60 (esSedeDiplomatica informeFavorableCCFFAA cumpleReglamento : Bool) : Bool :=
  esSedeDiplomatica && informeFavorableCCFFAA && cumpleReglamento

def cumpleProhibicionesPermisoArt61
    (infraccion : Option InfraccionPermisoArt61)
    (esDeporteEnLocalidadTiro esDispositivoOpticoDeporte esSeguridadEducativaAutorizada : Bool) : Bool :=
  match infraccion with
  | none => true
  | some .porteEnManifestacionOEvento => esDeporteEnLocalidadTiro
  | some .dispositivoOpticoNoAutorizado => esDispositivoOpticoDeporte
  | some .porteEnCentroEducativo => esSeguridadEducativaAutorizada
  | some _ => false

def tenenciaOPorteLicitoArt62 (tienePermisoRespectivo esDotacionEstatalFuerzaPublica : Bool) : Bool :=
  tienePermisoRespectivo || esDotacionEstatalFuerzaPublica

-- Art. 63 - 70 (Autorizaciones, reimpresiones, guías y valores)
def vigenciaMaxAutorizacionAniosArt63 : Anios := ⟨5⟩
def terminoRespuestaAutorizacionDiasArt63 : Dias := ⟨30⟩

def autorizacionEmitidaEnReglaArt63
    (inspeccionTecnicaFavorable : Bool)
    (vigenciaSolicitada : Anios)
    (diasRespuesta : Dias) : Bool :=
  inspeccionTecnicaFavorable &&
  decide (vigenciaSolicitada.valor ≤ vigenciaMaxAutorizacionAniosArt63.valor) &&
  decide (diasRespuesta.valor ≤ terminoRespuestaAutorizacionDiasArt63.valor)

def solicitudAutorizacionCompetenteArt64
    (esIndustriaDefensa anteDefensa informeCCFFAA anteUnidadCCFFAA : Bool) : Bool :=
  if esIndustriaDefensa then anteDefensa && informeCCFFAA
  else anteUnidadCCFFAA

def terminoReimpresionDiasArt65 : Dias := ⟨8⟩

def reimpresionEnTerminoArt65 (perdidaODeterioro requisitosCumplidos : Bool) (diasTramite : Dias) : Bool :=
  perdidaODeterioro && requisitosCumplidos && decide (diasTramite.valor ≤ terminoReimpresionDiasArt65.valor)

def requiereGuiaLibreTransitoArt66 (esDeportistaAcreditadoParaEntrenamientoOCompetencia tienePermiso : Bool) : Bool :=
  !(esDeportistaAcreditadoParaEntrenamientoOCompetencia && tienePermiso)

def cobroAutorizacionDefensaValidoArt67 (acuerdoMinisterialDefensa informeCCFFAA ingresaCuentaUnica : Bool) : Bool :=
  acuerdoMinisterialDefensa && informeCCFFAA && ingresaCuentaUnica

def cobroCertificadoPolicialValidoArt68 (acuerdoSeguridadCiudadana informePolicia ingresaCuentaUnica : Bool) : Bool :=
  acuerdoSeguridadCiudadana && informePolicia && ingresaCuentaUnica

def destinoFondosIdentificacionPolicialArt69 (destinadoASistemasHumanoYBalistico : Bool) : Bool :=
  destinadoASistemasHumanoYBalistico

def tablaCostosCertificadosValidaArt70 (montoCobrado montoMaximoTabla : CentavosUSD) : Bool :=
  decide (montoCobrado.valor ≤ montoMaximoTabla.valor)

-- Art. 71 - 80 (Sistema informático, control, cadena de custodia, destrucción, capacitación y denuncia)
def sistemaInformaticoOperativoArt71 (administradoPorDefensa conformeReglamento : Bool) : Bool :=
  administradoPorDefensa && conformeReglamento

def accesoCompartidoRegistroArt72 (cooperacionCCFFAAyPolicia : Bool) : Bool :=
  cooperacionCCFFAAyPolicia

def registroPermanenteDocumentosArt73 (conservaRegistroSistema : Bool) : Bool :=
  conservaRegistroSistema

def registroBiometricoYBalisticoArt74 (mantienePoliciaNacional : Bool) : Bool :=
  mantienePoliciaNacional

def registroRastreoPolicialArt75 (mantieneRastreoArmas : Bool) : Bool :=
  mantieneRastreoArmas

def reporteTransaccionesActualizadoArt76 (reportesActualizadosEnSistema : Bool) : Bool :=
  reportesActualizadosEnSistema

def procedeIncautacionControlArt77 (sinPermisoOAutorizacionOGuia mantieneCadenaCustodiaCOIP : Bool) : Bool :=
  sinPermisoOAutorizacionOGuia && mantieneCadenaCustodiaCOIP

def procedeDestruccionComisoArt78 (sentenciaEjecutoriada ejecutadaPorCCFFAA remiteInformeJuezYPolicia : Bool) : Bool :=
  sentenciaEjecutoriada && ejecutadaPorCCFFAA && remiteInformeJuezYPolicia

def cumpleCapacitacionArmasArt79 (tieneCertificadoCapacitacion esDeportistaTiroAutorizado : Bool) : Bool :=
  tieneCertificadoCapacitacion || esDeportistaTiroAutorizado

def habilitadoAccionPublicaDenunciaArt80 (esCiudadano : Bool) : Bool :=
  esCiudadano

-- Art. 81 - 87 (Régimen administrativo sancionador)
def esInfraccionAdministrativaArt81 (accionUOmisionContravencional : Bool) : Bool :=
  accionUOmisionContravencional

def organoCompetenteSancionArt82 (esApelacion : Bool) : InstanciaSancionadoraArt82 :=
  if esApelacion then .directorControlArmasCCFFAA else .jefeCentroControlArmas

def sancionPorClaseArt83 (nivel : NivelSancionAdminArt83) : SancionAdministrativaArt83 :=
  match nivel with
  | .primeraClase => ⟨⟨5000⟩, ⟨1⟩, false, true⟩
  | .segundaClase => ⟨⟨7500⟩, ⟨2⟩, false, true⟩
  | .terceraClase => ⟨⟨10000⟩, ⟨3⟩, false, true⟩
  | .graveCancelacion => ⟨⟨0⟩, ⟨0⟩, true, true⟩

def sancionPrimeraClaseArt83 : SancionAdministrativaArt83 := sancionPorClaseArt83 .primeraClase
def sancionSegundaClaseArt84 : SancionAdministrativaArt83 := sancionPorClaseArt83 .segundaClase
def sancionTerceraClaseArt85 : SancionAdministrativaArt83 := sancionPorClaseArt83 .terceraClase
def sancionInfraccionGraveArt86 : SancionAdministrativaArt83 := sancionPorClaseArt83 .graveCancelacion

def notificaCancelacionSeguridadArt87
    (resolucionEnFirme esCompaniaSeguridadPrivada notificaSeguridadYSupercias : Bool) : Bool :=
  !resolucionEnFirme || !esCompaniaSeguridadPrivada || notificaSeguridadYSupercias

-- Disposiciones Generales 1 - 10
def procedeRegularizacionHeredadaDG1 (personaNatural armaHeredadaConPermiso : Bool) : Bool :=
  personaNatural && armaHeredadaConPermiso

def puedeEntregarCustodiaCCFFAADG2 (relacionadoConInvestigacionPenal : Bool) : Bool :=
  !relacionadoConInvestigacionPenal

def calculoValorPorcentajeSBUDG3 (sbuCentavos : CentavosUSD) (porcentaje : PuntosBase) : Nat :=
  aplicarPuntosBase sbuCentavos.valor porcentaje

def requiereControlPrevioArancelarioDG4 (enListaCOMEX : Bool) : Bool :=
  enListaCOMEX

def excluidoAlcanceLeyDG5
    (esFuerzaPublicaEnFunciones esPirotecniaNavegacionAereaOMaritima : Bool) : Bool :=
  esFuerzaPublicaEnFunciones || esPirotecniaNavegacionAereaOMaritima

def documentoValidoTransferenciaArmasDG6
    (via : ViaTransferenciaArmaDG6) (certificadoUnicoYEscriptura facturaComercialRegistrada : Bool) : Bool :=
  match via with
  | .entreParticularesOEscripturaPublica => certificadoUnicoYEscriptura
  | .compraNuevaAComercianteAutorizado => facturaComercialRegistrada

def transferenciaArmaInstitucionalPermitidaDG7
    (institucionDisueltaCertificada : Bool) : Bool :=
  institucionDisueltaCertificada

def armaArtesanalProhibidaDG8 (esArmaArtesanal : Bool) : Bool :=
  !esArmaArtesanal

def solicitudImportacionGremialDG9 (gremioConstituido porImportadorAutorizado : Bool) : Bool :=
  gremioConstituido && porImportadorAutorizado

def reconoceVigenciaAnteriorDG10 (emitidoAntesDePromulgacion dentroTiempoOtorgado : Bool) : Bool :=
  emitidoAntesDePromulgacion && dentroTiempoOtorgado

-- Disposiciones Transitorias, Derogatorias y Final
def mantienePermisoHastaVencimientoDT1 (emitidoLegalmente noVencido : Bool) : Bool :=
  emitidoLegalmente && noVencido

def plazoReglamentoEspecificoDiasDT2 : Dias := ⟨90⟩

def reglamentoExpedidoEnPlazoDT2 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoReglamentoEspecificoDiasDT2.valor)

def actualizaSistemaInformaticoDT3 (actualizadoPorCCFFAA : Bool) : Bool :=
  actualizadoPorCCFFAA

def plazoEntregaPublicaAniosDT4 : Anios := ⟨1⟩

def entregaVoluntariaPublicaEnPlazoDT4 (certificacionBalistica : Bool) (aniosTranscurridos : Anios) : Bool :=
  certificacionBalistica && decide (aniosTranscurridos.valor ≤ plazoEntregaPublicaAniosDT4.valor)

def cumpleDisposicionArmasPrivadasDT5
    (esCompaniaVigilancia transferidaOEntregada : Bool) (aniosTranscurridos : Anios) : Bool :=
  esCompaniaVigilancia || (transferidaOEntregada && decide (aniosTranscurridos.valor ≤ plazoEntregaPublicaAniosDT4.valor))

def normativaAplicableTramiteEnCursoDT6 (iniciadoAntesDePromulgacion : Bool) : Bool :=
  iniciadoAntesDePromulgacion

def plazoEntregaArtesanalesDiasDT7 : Dias := ⟨90⟩

def entregaArmaArtesanalEnPlazoDT7 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoEntregaArtesanalesDiasDT7.valor)

def plazoEntregaTestigosAniosDT8 : Anios := ⟨2⟩

def entregaTestigosBalisticosEnPlazoDT8 (conFichaTecnica : Bool) (aniosTranscurridos : Anios) : Bool :=
  conFichaTecnica && decide (aniosTranscurridos.valor ≤ plazoEntregaTestigosAniosDT8.valor)

def plazoRegistroExcepcionalMesesDT9 : Meses := ⟨6⟩

def registroPorDeclaracionJuramentadaEnPlazoDT9
    (declaracionAnteNotario : Bool) (mesesTranscurridos : Meses) : Bool :=
  declaracionAnteNotario && decide (mesesTranscurridos.valor ≤ plazoRegistroExcepcionalMesesDT9.valor)

def leyArmas1980DerogadaDD1 (esLey1980RO311 : Bool) : Bool :=
  esLey1980RO311

def derogaNormaOpuestaDD2 (igualOMenorJerarquia contradiceLey : Bool) : Bool :=
  igualOMenorJerarquia && contradiceLey

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaPublicacionRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacionRO fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 109/109
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa
    , resumen := "Objeto declarativo: regular, registrar y controlar armas, municiones, explosivos, sustancias químicas y agentes biológicos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .regla_determinista
    , resumen := "Ámbito de aplicación territorial nacional vinculante para entidades públicas y personas naturales o jurídicas."
    , funcionesAsociadas := ["aplicaEnTerritorioArt2"] }
  , { unidadId := "art-3", categoria := .no_operativa
    , resumen := "Finalidad programática: prevenir y erradicar el desvío y fortalecer la cooperación nacional e internacional."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .regla_mixta
    , resumen := "Principios rectores de la Ley (derechos humanos, tratados, legalidad, transparencia, proporcionalidad, necesidad, etc.)."
    , funcionesAsociadas := ["principioRigeLeyArt4"] }
  , { unidadId := "art-5", categoria := .definicion
    , resumen := "48 definiciones legales incluyendo arma de fuego antigua (≤ 1899), porte, tenencia, trazabilidad y sustancias químicas."
    , funcionesAsociadas := ["esArmaFuegoAntiguaArt5", "tipoMaterialDefinidoArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista
    , resumen := "Catálogo de bienes e instalaciones reguladas por la Ley."
    , funcionesAsociadas := ["esBienReguladoPorLeyArt6"] }
  , { unidadId := "art-7", categoria := .regla_determinista
    , resumen := "Designa al ente rector de la Defensa Nacional para ejercer la rectoría y políticas públicas."
    , funcionesAsociadas := ["esEnteRectorDefensaArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista
    , resumen := "Potestad del ente rector y del CCFFAA para planificar, regular, vigilar, restringir y sancionar."
    , funcionesAsociadas := ["potestadControlRectorArt8"] }
  , { unidadId := "art-9", categoria := .regla_determinista
    , resumen := "Atribuciones del ente rector de la Defensa Nacional respecto a adquisiciones estatales, fábricas, cupos y trazabilidad."
    , funcionesAsociadas := ["ejerceAtribucionEnteRectorArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista
    , resumen := "Rol asesor del CCFFAA y organización interna desconcentrada de control e incautación."
    , funcionesAsociadas := ["competenciaDesconcentradaCCFFAAArt10"] }
  , { unidadId := "art-11", categoria := .regla_derrotable
    , resumen := "Atribuciones del CCFFAA para autorizar actividades civiles, derrotadas respecto a armas de uso privativo de la fuerza pública."
    , funcionesAsociadas := ["puedeAutorizarCCFFAAArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista
    , resumen := "Dirección de Control de Armas del CCFFAA como ente ejecutor de políticas de control."
    , funcionesAsociadas := ["ejecutaPoliticaControlArmasArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista
    , resumen := "Atribuciones operativas y registrales de la Dirección de Control de Armas del CCFFAA."
    , funcionesAsociadas := ["ejerceAtribucionDCAArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista
    , resumen := "Carácter de órganos operativos de control sujeto a lineamientos reglamentarios."
    , funcionesAsociadas := ["esOrganoOperativoControlArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista
    , resumen := "Organismos de apoyo al control: Policía Nacional, SENAE y otros reglamentarios."
    , funcionesAsociadas := ["esOrganismoDeApoyoArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista
    , resumen := "Obligaciones de cooperación, colaboración operativa y comiso/incautación de organismos de apoyo."
    , funcionesAsociadas := ["cumpleObligacionApoyoArt16"] }
  , { unidadId := "art-17", categoria := .definicion
    , resumen := "Definición legal de arma de fuego."
    , funcionesAsociadas := ["esArmaDeFuegoArt17"] }
  , { unidadId := "art-18", categoria := .definicion
    , resumen := "Definición de armas de uso militar, policial y de seguridad penitenciaria entregadas en dotación estatal."
    , funcionesAsociadas := ["esArmaDotacionEstatalArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista
    , resumen := "Fines habilitados de armas de uso civil: defensa personal, seguridad, deporte y colección."
    , funcionesAsociadas := ["esFinUsoCivilAutorizadoArt19"] }
  , { unidadId := "art-20", categoria := .regla_mixta
    , resumen := "Armas de uso civil para defensa personal en situaciones de estado de necesidad."
    , funcionesAsociadas := ["habilitaDefensaPersonalArt20", "fronteraArt20EstadoNecesidad"] }
  , { unidadId := "art-21", categoria := .regla_mixta
    , resumen := "Armas para vigilancia y seguridad privada y régimen especial para misiones diplomáticas."
    , funcionesAsociadas := ["habilitaArmaSeguridadPrivadaArt21"] }
  , { unidadId := "art-22", categoria := .regla_derrotable
    , resumen := "Armas de deporte y tiro recreativo; prohibición de uso para cacería deportiva o de entretenimiento."
    , funcionesAsociadas := ["usoArmaDeportivaPermitidoArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista
    , resumen := "Armas de colección sujetas a autorización de tenencia reglamentaria."
    , funcionesAsociadas := ["armaColeccionAutorizadaArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista
    , resumen := "Armas menos letales (proyectil de goma, traumáticas, fogueo, irritantes) autorizadas por el ente rector."
    , funcionesAsociadas := ["esArmaMenosLetalAutorizadaArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista
    , resumen := "Armas eléctricas sujetas a permiso o autorización del ente rector."
    , funcionesAsociadas := ["esArmaElectricaAutorizadaArt25"] }
  , { unidadId := "art-26", categoria := .definicion
    , resumen := "Definición de municiones como cartuchos terminados, ensamblados y componentes."
    , funcionesAsociadas := ["esMunicionDefinidaArt26"] }
  , { unidadId := "art-27", categoria := .definicion
    , resumen := "Clasificación de municiones por uso exclusivo institucional, particular o menos letal."
    , funcionesAsociadas := ["usoMunicionPermitidoArt27"] }
  , { unidadId := "art-28", categoria := .regla_derrotable
    , resumen := "Definición de explosivos, autorización previa con fin determinado y prohibición de fabricación artesanal ilícita."
    , funcionesAsociadas := ["manejoExplosivoPermitidoArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista
    , resumen := "Destino específico y autorización del ente rector de Defensa para materia prima de explosivos."
    , funcionesAsociadas := ["materiaPrimaExplosivosAutorizadaArt29"] }
  , { unidadId := "art-30", categoria := .regla_mixta
    , resumen := "Requisitos de informe CCFFAA, permiso GAD para áridos y pétreos, locales autorizados y tasas de trazabilidad."
    , funcionesAsociadas := ["habilitaUsoSustanciasArt30"] }
  , { unidadId := "art-31", categoria := .regla_determinista
    , resumen := "Actividades con fuegos de artificio sujetas a requisitos del Reglamento."
    , funcionesAsociadas := ["actividadFuegosArtificioPermitidaArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista
    , resumen := "Exportación de explosivos y componentes sujeta a autorización como comerciante exportador."
    , funcionesAsociadas := ["exportacionExplosivosAutorizadaArt32"] }
  , { unidadId := "art-33", categoria := .regla_derrotable
    , resumen := "Regulación de materiales relacionados y prohibición de uso particular de accesorios de FFAA y PN."
    , funcionesAsociadas := ["usoMaterialRelacionadoPermitidoArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista
    , resumen := "Habilitación de uso de accesorios para deportistas registrados en prácticas y torneos adscritos."
    , funcionesAsociadas := ["usoAccesoriosDeportistasArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista
    , resumen := "Emisión y actualización por ANAQB de lista de equipos que emplean sustancias químicas controladas."
    , funcionesAsociadas := ["listaEquiposQuimicosVigentesArt35"] }
  , { unidadId := "art-36", categoria := .regla_determinista
    , resumen := "Control del CCFFAA sobre equipos que emplean sustancias químicas controladas."
    , funcionesAsociadas := ["equipoQuimicoSometidoControlArt36"] }
  , { unidadId := "art-37", categoria := .regla_determinista
    , resumen := "Sometimiento a control del CCFFAA de sustancias químicas (Listas 1-3 CAQ), precursores e instalaciones."
    , funcionesAsociadas := ["sustanciaQuimicaSometidaControlArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista
    , resumen := "Control del CCFFAA sobre agentes biológicos, toxinas y tecnología dual listados por ANAQB."
    , funcionesAsociadas := ["agenteBiologicoControladoArt38"] }
  , { unidadId := "art-39", categoria := .regla_derrotable
    , resumen := "Autorización y trazabilidad de fabricación/exportación de armas; prohibición de uranio empobrecido y Zonas Francas."
    , funcionesAsociadas := ["fabricacionExportacionArmasArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista
    , resumen := "Marcación obligatoria de armas de fuego fabricadas en el país (Estado, fabricante, serie)."
    , funcionesAsociadas := ["marcacionArmaCompletaArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista
    , resumen := "Marcación obligatoria de municiones fabricadas (fabricante, lote, calibre)."
    , funcionesAsociadas := ["marcacionMunicionCompletaArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista
    , resumen := "Autorización de instalación de fábricas de armas, explosivos, sustancias y fuegos de artificio."
    , funcionesAsociadas := ["instalacionFabricaAutorizadaArt42"] }
  , { unidadId := "art-43", categoria := .regla_determinista
    , resumen := "Aprobación técnica previa de prototipos de municiones, explosivos y materiales relacionados."
    , funcionesAsociadas := ["prototipoAprobadoParaProduccionArt43"] }
  , { unidadId := "art-44", categoria := .regla_mixta
    , resumen := "Importación directa estatal y requisitos/cupos de importación ante ausencia de producción nacional."
    , funcionesAsociadas := ["importacionPermitidaArt44"] }
  , { unidadId := "art-45", categoria := .regla_determinista
    , resumen := "Régimen del comerciante no importador en mercado interno."
    , funcionesAsociadas := ["comercianteNoImportadorHabilitadoArt45"] }
  , { unidadId := "art-46", categoria := .regla_mixta
    , resumen := "Internación de armas por residentes con autorización consular previa, custodia temporal e internación deportiva/exhibición."
    , funcionesAsociadas := ["evaluarInternacionArmaArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista
    , resumen := "Autorización de importación, control de calidad posterior e incautación/comiso de material no facultado."
    , funcionesAsociadas := ["controlImportacionYComisoArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista
    , resumen := "Despacho aduanero sujeto a documentación y guía de libre tránsito DCA, y canal exclusivo para dotación estatal."
    , funcionesAsociadas := ["despachoAduaneroPermitidoArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista
    , resumen := "Obligación de registro de armas, municiones y materiales relacionados comercializados."
    , funcionesAsociadas := ["registroComercializacionCumplidoArt49"] }
  , { unidadId := "art-50", categoria := .regla_determinista
    , resumen := "Priorización de compra pública de armas y materiales a entidad pública autorizada."
    , funcionesAsociadas := ["priorizaCompraEntidadPublicaArt50"] }
  , { unidadId := "art-51", categoria := .regla_derrotable
    , resumen := "Locales de producción/almacenamiento de explosivos fuera de centros poblados/tierras comunitarias y destrucción al caducar."
    , funcionesAsociadas := ["localAlmacenamientoExplosivosValidoArt51", "manejoExplosivoCaducadoArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista
    , resumen := "Almacenamiento de armas de fuego y municiones en locales inspeccionados y autorizados por DCA."
    , funcionesAsociadas := ["localAlmacenamientoArmasValidoArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista
    , resumen := "Obligaciones de seguridad y trazabilidad en el transporte autorizado."
    , funcionesAsociadas := ["transporteMaterialControladoValidoArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista
    , resumen := "Naturaleza nominal, intransferible y alcance nacional del permiso habilitante emitido por el CCFFAA."
    , funcionesAsociadas := ["permisoNominalValidoArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista
    , resumen := "Permiso de tenencia emitido por la Dirección de Control de Armas para domicilio determinado."
    , funcionesAsociadas := ["permisoTenenciaValidoArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista
    , resumen := "Permiso de porte emitido por la Dirección de Control de Armas a personas naturales."
    , funcionesAsociadas := ["permisoPorteValidoArt56"] }
  , { unidadId := "art-57", categoria := .regla_mixta
    , resumen := "Requisitos de tenencia y porte para defensa personal: edad ≥ 25 años, evaluaciones médicas, destreza y sin antecedentes."
    , funcionesAsociadas := ["edadMinimaPorteTenenciaArt57", "cumpleRequisitosDefensaPersonalArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista
    , resumen := "Permisos de seguridad fija y móvil para compañías de vigilancia y seguridad privada."
    , funcionesAsociadas := ["permisoSeguridadPrivadaValidoArt58"] }
  , { unidadId := "art-59", categoria := .regla_mixta
    , resumen := "Permiso de tenencia de uso deportivo y solicitud por padres o tutores cuando el deportista no alcanza edad legal."
    , funcionesAsociadas := ["solicitudTenenciaDeportivaArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista
    , resumen := "Permisos de seguridad fija o móvil para sedes diplomáticas previo informe favorable CCFFAA."
    , funcionesAsociadas := ["permisoSeguridadDiplomaticaArt60"] }
  , { unidadId := "art-61", categoria := .regla_derrotable
    , resumen := "Prohibiciones a titulares de permisos (modificaciones, alcohol, manifestaciones, centros educativos) y revocatoria definitiva."
    , funcionesAsociadas := ["cumpleProhibicionesPermisoArt61"] }
  , { unidadId := "art-62", categoria := .regla_derrotable
    , resumen := "Prohibición general de tenencia o porte sin permiso, derrotada por dotación estatal de FFAA, PN y CSVP."
    , funcionesAsociadas := ["tenenciaOPorteLicitoArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista
    , resumen := "Autorizaciones con vigencia máxima de 5 años, inspección técnica favorable y término de respuesta de 30 días."
    , funcionesAsociadas := ["autorizacionEmitidaEnReglaArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista
    , resumen := "Autoridad competente para solicitar autorizaciones (CCFFAA o ente rector Defensa para industria de defensa)."
    , funcionesAsociadas := ["solicitudAutorizacionCompetenteArt64"] }
  , { unidadId := "art-65", categoria := .regla_determinista
    , resumen := "Obligación de reimpresión por pérdida o deterioro en el término de 8 días."
    , funcionesAsociadas := ["reimpresionEnTerminoArt65"] }
  , { unidadId := "art-66", categoria := .regla_derrotable
    , resumen := "Guías de libre tránsito para traslado nacional, con excepción para deportistas acreditados."
    , funcionesAsociadas := ["requiereGuiaLibreTransitoArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista
    , resumen := "Fijación de valores por autorizaciones/permisos por el ente rector Defensa e ingreso a Cuenta Única."
    , funcionesAsociadas := ["cobroAutorizacionDefensaValidoArt67"] }
  , { unidadId := "art-68", categoria := .regla_determinista
    , resumen := "Fijación de valores por certificados balísticos y biométricos e ingreso a Cuenta Única."
    , funcionesAsociadas := ["cobroCertificadoPolicialValidoArt68"] }
  , { unidadId := "art-69", categoria := .regla_determinista
    , resumen := "Destino específico de tasas de certificados balísticos y biométricos para fortalecer sistemas policiales."
    , funcionesAsociadas := ["destinoFondosIdentificacionPolicialArt69"] }
  , { unidadId := "art-70", categoria := .regla_determinista
    , resumen := "Tabla de montos máximos elaborada por los entes rectores para emisión de certificados."
    , funcionesAsociadas := ["tablaCostosCertificadosValidaArt70"] }
  , { unidadId := "art-71", categoria := .regla_determinista
    , resumen := "Sistema informático administrado por el ente rector de Defensa para control de actividades y sustancias."
    , funcionesAsociadas := ["sistemaInformaticoOperativoArt71"] }
  , { unidadId := "art-72", categoria := .regla_determinista
    , resumen := "Acceso compartido entre CCFFAA y Policía Nacional sobre registros de control y rastreo."
    , funcionesAsociadas := ["accesoCompartidoRegistroArt72"] }
  , { unidadId := "art-73", categoria := .regla_determinista
    , resumen := "Conservación permanente de registros documentales tramitados en el sistema informático del CCFFAA."
    , funcionesAsociadas := ["registroPermanenteDocumentosArt73"] }
  , { unidadId := "art-74", categoria := .regla_determinista
    , resumen := "Registro biométrico de usuarios y registro balístico de armas a cargo de la Policía Nacional."
    , funcionesAsociadas := ["registroBiometricoYBalisticoArt74"] }
  , { unidadId := "art-75", categoria := .regla_determinista
    , resumen := "Mantenimiento del registro de rastreo de armas de fuego por la Policía Nacional."
    , funcionesAsociadas := ["registroRastreoPolicialArt75"] }
  , { unidadId := "art-76", categoria := .regla_determinista
    , resumen := "Obligación de personas autorizadas de actualizar reportes de transacciones en el sistema informático."
    , funcionesAsociadas := ["reporteTransaccionesActualizadoArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista
    , resumen := "Incautación de material sin permiso, autorización o guía y cadena de custodia conforme al COIP."
    , funcionesAsociadas := ["procedeIncautacionControlArt77"] }
  , { unidadId := "art-78", categoria := .regla_determinista
    , resumen := "Destrucción de material comisado por el CCFFAA tras sentencia ejecutoriada e informe judicial y policial."
    , funcionesAsociadas := ["procedeDestruccionComisoArt78"] }
  , { unidadId := "art-79", categoria := .regla_derrotable
    , resumen := "Obligación de certificado de capacitación para actividades controladas, con exención para deportistas de tiro."
    , funcionesAsociadas := ["cumpleCapacitacionArmasArt79"] }
  , { unidadId := "art-80", categoria := .regla_determinista
    , resumen := "Acción pública ciudadana para denunciar infracciones a la Ley y su reglamento."
    , funcionesAsociadas := ["habilitadoAccionPublicaDenunciaArt80"] }
  , { unidadId := "art-81", categoria := .definicion
    , resumen := "Definición general de infracciones administrativas contravencionales."
    , funcionesAsociadas := ["esInfraccionAdministrativaArt81"] }
  , { unidadId := "art-82", categoria := .regla_determinista
    , resumen := "Competencia sancionatoria de Jefes de Centros de Control y apelación ante el Director de Control de Armas."
    , funcionesAsociadas := ["organoCompetenteSancionArt82"] }
  , { unidadId := "art-83", categoria := .regla_determinista
    , resumen := "Sanción de primera clase: multa del 50 % de 1 SBU, suspensión e incautación por 1 mes."
    , funcionesAsociadas := ["sancionPrimeraClaseArt83"] }
  , { unidadId := "art-84", categoria := .regla_determinista
    , resumen := "Sanción de segunda clase: multa del 75 % de 1 SBU, suspensión e incautación por 2 meses."
    , funcionesAsociadas := ["sancionSegundaClaseArt84"] }
  , { unidadId := "art-85", categoria := .regla_determinista
    , resumen := "Sanción de tercera clase: multa del 100 % de 1 SBU, suspensión e incautación por 3 meses."
    , funcionesAsociadas := ["sancionTerceraClaseArt85"] }
  , { unidadId := "art-86", categoria := .regla_determinista
    , resumen := "Sanción para infracciones administrativas graves: cancelación de autorización/permiso e incautación."
    , funcionesAsociadas := ["sancionInfraccionGraveArt86"] }
  , { unidadId := "art-87", categoria := .regla_determinista
    , resumen := "Notificación de cancelaciones en firme de compañías de seguridad privada al ente rector y Superintendencia."
    , funcionesAsociadas := ["notificaCancelacionSeguridadArt87"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista
    , resumen := "Regularización de armas heredadas con permiso por personas naturales."
    , funcionesAsociadas := ["procedeRegularizacionHeredadaDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_derrotable
    , resumen := "Prohibición de entregar en custodia al CCFFAA material vinculado a una investigación penal."
    , funcionesAsociadas := ["puedeEntregarCustodiaCCFFAADG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista
    , resumen := "Cálculo porcentual respecto del SBU para tasas de permisos, autorizaciones y certificaciones."
    , funcionesAsociadas := ["calculoValorPorcentajeSBUDG3"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista
    , resumen := "Listas COMEX de partidas arancelarias sujetas a control previo para nacionalización y desaduanización."
    , funcionesAsociadas := ["requiereControlPrevioArancelarioDG4"] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_derrotable
    , resumen := "Exclusión del alcance legal para dotación en funciones de FFAA, PN, seguridad complementaria y pirotecnia aeronáutica/marítima."
    , funcionesAsociadas := ["excluidoAlcanceLeyDG5"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_derrotable
    , resumen := "Certificado único de armas y escritura pública en transferencias de dominio, salvo factura para armas nuevas."
    , funcionesAsociadas := ["documentoValidoTransferenciaArmasDG6"] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_derrotable
    , resumen := "Propiedad institucional de armas de clubes de tiro y empresas de seguridad; prohibición de cesión salvo disolución."
    , funcionesAsociadas := ["transferenciaArmaInstitucionalPermitidaDG7"] }
  , { unidadId := "disposicion-general-octava", categoria := .regla_determinista
    , resumen := "Prohibición absoluta de fabricación, tenencia, porte y autorización de armas de fuego artesanales."
    , funcionesAsociadas := ["armaArtesanalProhibidaDG8"] }
  , { unidadId := "disposicion-general-novena", categoria := .regla_determinista
    , resumen := "Solicitud extraordinaria de importación de armas de uso civil por gremios a través de importador autorizado."
    , funcionesAsociadas := ["solicitudImportacionGremialDG9"] }
  , { unidadId := "disposicion-general-decima", categoria := .regla_determinista
    , resumen := "Reconocimiento del tiempo de vigencia y número de permisos/autorizaciones anteriores a la ley."
    , funcionesAsociadas := ["reconoceVigenciaAnteriorDG10"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista
    , resumen := "Mantenimiento hasta su vencimiento de permisos y autorizaciones otorgados con anterioridad."
    , funcionesAsociadas := ["mantienePermisoHastaVencimientoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde la promulgación en RO para expedir reglamentación específica."
    , funcionesAsociadas := ["reglamentoExpedidoEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista
    , resumen := "Actualización del Sistema Informático de Control de Armas a cargo del CCFFAA."
    , funcionesAsociadas := ["actualizaSistemaInformaticoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista
    , resumen := "Plazo de 1 año para entrega voluntaria de armas de baja de entidades públicas previo certificado balístico."
    , funcionesAsociadas := ["entregaVoluntariaPublicaEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_derrotable
    , resumen := "Plazo de hasta 1 año para que personas jurídicas privadas (salvo seguridad privada) transfieran o entreguen armas."
    , funcionesAsociadas := ["cumpleDisposicionArmasPrivadasDT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista
    , resumen := "Conclusión de trámites iniciados antes de la promulgación bajo la normativa vigente al inicio."
    , funcionesAsociadas := ["normativaAplicableTramiteEnCursoDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días para entrega de armas artesanales y revocatoria de sus permisos."
    , funcionesAsociadas := ["entregaArmaArtesanalEnPlazoDT7"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista
    , resumen := "Plazo de 2 años para entrega con ficha técnica de testigos balísticos a la Policía Nacional."
    , funcionesAsociadas := ["entregaTestigosBalisticosEnPlazoDT8"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista
    , resumen := "Plazo único de 6 meses para registro de armas mediante declaración juramentada ante Notario Público."
    , funcionesAsociadas := ["registroPorDeclaracionJuramentadaEnPlazoDT9"] }
  , { unidadId := "disposicion-derogatoria-primera", categoria := .regla_determinista
    , resumen := "Derogación expresa de la Ley de Armas de 1980 (R.O. 311 de 07-11-1980)."
    , funcionesAsociadas := ["leyArmas1980DerogadaDD1"] }
  , { unidadId := "disposicion-derogatoria-segunda", categoria := .regla_determinista
    , resumen := "Derogación de normas de igual o menor jerarquía que se opongan."
    , funcionesAsociadas := ["derogaNormaOpuestaDD2"] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de la publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_menor_25_no_habilitado_defensa_personal_art57 :
    ∀ (edad : Nat) (s d dep sc sv : Bool),
      edad < 25 →
      cumpleRequisitosDefensaPersonalArt57 ⟨edad⟩ s d dep sc sv = false := by
  intro edad s d dep sc sv h
  unfold cumpleRequisitosDefensaPersonalArt57 edadMinimaPorteTenenciaArt57
  have hge : ¬(edad ≥ 25) := by omega
  simp [hge]

theorem thm_zona_franca_o_uranio_prohibido_art39 :
    ∀ (pj aut inf tr ue zf : Bool),
      (ue = true ∨ zf = true) →
      fabricacionExportacionArmasArt39 pj aut inf tr ue zf = false := by
  intro pj aut inf tr ue zf hbad
  unfold fabricacionExportacionArmasArt39
  rcases hbad with rfl | rfl <;> simp

theorem thm_uso_privativo_excluido_autorizacion_civil_art11 :
    ∀ (req : Bool),
      puedeAutorizarCCFFAAArt11 req true = false := by
  intro req
  cases req <;> rfl

theorem thm_autorizacion_fuera_vigencia_o_plazo_art63 :
    ∀ (insp : Bool) (vig dias : Nat),
      (vig > 5 ∨ dias > 30) →
      autorizacionEmitidaEnReglaArt63 insp ⟨vig⟩ ⟨dias⟩ = false := by
  intro insp vig dias hbad
  unfold autorizacionEmitidaEnReglaArt63 vigenciaMaxAutorizacionAniosArt63 terminoRespuestaAutorizacionDiasArt63
  rcases hbad with hv | hd
  · have hnv : ¬(vig ≤ 5) := by omega
    simp [hnv]
  · have hnd : ¬(dias ≤ 30) := by omega
    simp [hnd]

theorem thm_investigacion_penal_impide_custodia_ccffaa_dg2 :
    puedeEntregarCustodiaCCFFAADG2 true = false := by
  rfl

theorem thm_dotacion_estatal_exceptuada_art62 :
    ∀ (perm : Bool),
      tenenciaOPorteLicitoArt62 perm true = true := by
  intro perm
  cases perm <;> rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2 - 16
    aplicaEnTerritorioArt2 true .personaNatural = true ∧
    principioRigeLeyArt4 .legalidad true = true ∧
    -- Art. 5 frontera 1898 / 1899 / 1900
    esArmaFuegoAntiguaArt5 1898 = true ∧
    esArmaFuegoAntiguaArt5 1899 = true ∧
    esArmaFuegoAntiguaArt5 1900 = false ∧
    tipoMaterialDefinidoArt5 .armaDeFuego 1899 = .armaDeFuegoAntigua ∧
    tipoMaterialDefinidoArt5 .armaDeFuego 1900 = .armaDeFuego ∧
    esBienReguladoPorLeyArt6 .armaDeFuego = true ∧
    esEnteRectorDefensaArt7 true = true ∧
    potestadControlRectorArt8 true true = true ∧
    ejerceAtribucionEnteRectorArt9 .autorizarAdquisicionFuerzasArmadas true = true ∧
    competenciaDesconcentradaCCFFAAArt10 true true = true ∧
    puedeAutorizarCCFFAAArt11 true false = true ∧
    ejecutaPoliticaControlArmasArt12 true true = true ∧
    ejerceAtribucionDCAArt13 true true true = true ∧
    esOrganoOperativoControlArt14 true = true ∧
    esOrganismoDeApoyoArt15 .policiaNacional false = true ∧
    esOrganismoDeApoyoArt15 .otroOrganismoReglamentario false = false ∧
    cumpleObligacionApoyoArt16 true true = true ∧
    -- Art. 17 - 38
    esArmaDeFuegoArt17 true true = true ∧
    esArmaDotacionEstatalArt18 true true = true ∧
    esFinUsoCivilAutorizadoArt19 .defensaPersonal true = true ∧
    habilitaDefensaPersonalArt20 true true true = true ∧
    habilitaArmaSeguridadPrivadaArt21 true true false false = true ∧
    usoArmaDeportivaPermitidoArt22 true false = true ∧
    usoArmaDeportivaPermitidoArt22 true true = false ∧
    armaColeccionAutorizadaArt23 true true = true ∧
    esArmaMenosLetalAutorizadaArt24 true true = true ∧
    esArmaElectricaAutorizadaArt25 true = true := by
  decide

example :
    esMunicionDefinidaArt26 true = true ∧
    usoMunicionPermitidoArt27 .exclusivoFFAA false = false ∧
    usoMunicionPermitidoArt27 .usoParticular false = true ∧
    manejoExplosivoPermitidoArt28 true true false = true ∧
    materiaPrimaExplosivosAutorizadaArt29 true true = true ∧
    habilitaUsoSustanciasArt30 true true true false = false ∧
    habilitaUsoSustanciasArt30 true true true true = true ∧
    actividadFuegosArtificioPermitidaArt31 true = true ∧
    exportacionExplosivosAutorizadaArt32 true true = true ∧
    usoMaterialRelacionadoPermitidoArt33 true false = true ∧
    usoAccesoriosDeportistasArt34 true true = true ∧
    listaEquiposQuimicosVigentesArt35 true true = true ∧
    equipoQuimicoSometidoControlArt36 true = true ∧
    sustanciaQuimicaSometidaControlArt37 .lista1CAQ = true ∧
    agenteBiologicoControladoArt38 true = true ∧
    -- Art. 39 - 56
    fabricacionExportacionArmasArt39 true true true true false false = true ∧
    marcacionArmaCompletaArt40 true true true = true ∧
    marcacionMunicionCompletaArt41 true true true = true ∧
    instalacionFabricaAutorizadaArt42 false true true true true = true ∧
    prototipoAprobadoParaProduccionArt43 true true = true ∧
    importacionPermitidaArt44 false true true true = true ∧
    comercianteNoImportadorHabilitadoArt45 true true = true ∧
    evaluarInternacionArmaArt46 .definitivaResidente true false = .autorizadaConsularYCaudiaTemporal ∧
    evaluarInternacionArmaArt46 .definitivaResidente false false = .incautacionPorInobservancia ∧
    controlImportacionYComisoArt47 true true = true ∧
    despachoAduaneroPermitidoArt48 false false true = true ∧
    registroComercializacionCumplidoArt49 true true = true ∧
    priorizaCompraEntidadPublicaArt50 true true = true ∧
    localAlmacenamientoExplosivosValidoArt51 true false false true = true ∧
    manejoExplosivoCaducadoArt51 true true true true = true ∧
    localAlmacenamientoArmasValidoArt52 true = true ∧
    transporteMaterialControladoValidoArt53 true true = true ∧
    permisoNominalValidoArt54 true true true = true ∧
    permisoTenenciaValidoArt55 true true = true ∧
    permisoPorteValidoArt56 true true true = true := by
  decide

example :
    -- Art. 57 frontera 24 / 25 / 26 años
    cumpleRequisitosDefensaPersonalArt57 ⟨24⟩ true true false true true = false ∧
    cumpleRequisitosDefensaPersonalArt57 ⟨25⟩ true true false true true = true ∧
    cumpleRequisitosDefensaPersonalArt57 ⟨26⟩ true true false true true = true ∧
    permisoSeguridadPrivadaValidoArt58 true true true = true ∧
    solicitudTenenciaDeportivaArt59 true false true = true ∧
    permisoSeguridadDiplomaticaArt60 true true true = true ∧
    cumpleProhibicionesPermisoArt61 (some .porteEnCentroEducativo) false false true = true ∧
    cumpleProhibicionesPermisoArt61 (some .porteBajoAlcoholODrogas) true true true = false ∧
    tenenciaOPorteLicitoArt62 false true = true ∧
    -- Art. 63 fronteras 4 / 5 / 6 años y 29 / 30 / 31 días
    autorizacionEmitidaEnReglaArt63 true ⟨4⟩ ⟨30⟩ = true ∧
    autorizacionEmitidaEnReglaArt63 true ⟨5⟩ ⟨30⟩ = true ∧
    autorizacionEmitidaEnReglaArt63 true ⟨6⟩ ⟨30⟩ = false ∧
    autorizacionEmitidaEnReglaArt63 true ⟨5⟩ ⟨29⟩ = true ∧
    autorizacionEmitidaEnReglaArt63 true ⟨5⟩ ⟨31⟩ = false ∧
    solicitudAutorizacionCompetenteArt64 true true true false = true ∧
    -- Art. 65 frontera 7 / 8 / 9 días
    reimpresionEnTerminoArt65 true true ⟨7⟩ = true ∧
    reimpresionEnTerminoArt65 true true ⟨8⟩ = true ∧
    reimpresionEnTerminoArt65 true true ⟨9⟩ = false ∧
    -- Art. 66 - 82
    requiereGuiaLibreTransitoArt66 true true = false ∧
    requiereGuiaLibreTransitoArt66 false true = true ∧
    cobroAutorizacionDefensaValidoArt67 true true true = true ∧
    cobroCertificadoPolicialValidoArt68 true true true = true ∧
    destinoFondosIdentificacionPolicialArt69 true = true ∧
    tablaCostosCertificadosValidaArt70 ⟨5000⟩ ⟨5000⟩ = true ∧
    tablaCostosCertificadosValidaArt70 ⟨5001⟩ ⟨5000⟩ = false ∧
    sistemaInformaticoOperativoArt71 true true = true ∧
    accesoCompartidoRegistroArt72 true = true ∧
    registroPermanenteDocumentosArt73 true = true ∧
    registroBiometricoYBalisticoArt74 true = true ∧
    registroRastreoPolicialArt75 true = true ∧
    reporteTransaccionesActualizadoArt76 true = true ∧
    procedeIncautacionControlArt77 true true = true ∧
    procedeDestruccionComisoArt78 true true true = true ∧
    cumpleCapacitacionArmasArt79 false true = true ∧
    habilitadoAccionPublicaDenunciaArt80 true = true ∧
    esInfraccionAdministrativaArt81 true = true ∧
    organoCompetenteSancionArt82 true = .directorControlArmasCCFFAA := by
  decide

example :
    -- Art. 83 - 87 sanciones exactas (50%, 75%, 100%, 1/2/3 meses)
    sancionPrimeraClaseArt83 = ⟨⟨5000⟩, ⟨1⟩, false, true⟩ ∧
    sancionSegundaClaseArt84 = ⟨⟨7500⟩, ⟨2⟩, false, true⟩ ∧
    sancionTerceraClaseArt85 = ⟨⟨10000⟩, ⟨3⟩, false, true⟩ ∧
    sancionInfraccionGraveArt86 = ⟨⟨0⟩, ⟨0⟩, true, true⟩ ∧
    notificaCancelacionSeguridadArt87 true true true = true ∧
    -- Disposiciones Generales
    procedeRegularizacionHeredadaDG1 true true = true ∧
    puedeEntregarCustodiaCCFFAADG2 false = true ∧
    calculoValorPorcentajeSBUDG3 ⟨46000⟩ ⟨5000⟩ = 23000 ∧
    requiereControlPrevioArancelarioDG4 true = true ∧
    excluidoAlcanceLeyDG5 true false = true ∧
    documentoValidoTransferenciaArmasDG6 .compraNuevaAComercianteAutorizado false true = true ∧
    transferenciaArmaInstitucionalPermitidaDG7 false = false ∧
    armaArtesanalProhibidaDG8 true = false ∧
    solicitudImportacionGremialDG9 true true = true ∧
    reconoceVigenciaAnteriorDG10 true true = true ∧
    -- Disposiciones Transitorias, Derogatorias y Final (90 días, 1 año, 2 años, 6 meses)
    mantienePermisoHastaVencimientoDT1 true true = true ∧
    reglamentoExpedidoEnPlazoDT2 ⟨89⟩ = true ∧
    reglamentoExpedidoEnPlazoDT2 ⟨90⟩ = true ∧
    reglamentoExpedidoEnPlazoDT2 ⟨91⟩ = false ∧
    actualizaSistemaInformaticoDT3 true = true ∧
    entregaVoluntariaPublicaEnPlazoDT4 true ⟨1⟩ = true ∧
    entregaVoluntariaPublicaEnPlazoDT4 true ⟨2⟩ = false ∧
    cumpleDisposicionArmasPrivadasDT5 false true ⟨1⟩ = true ∧
    cumpleDisposicionArmasPrivadasDT5 false true ⟨2⟩ = false ∧
    normativaAplicableTramiteEnCursoDT6 true = true ∧
    entregaArmaArtesanalEnPlazoDT7 ⟨89⟩ = true ∧
    entregaArmaArtesanalEnPlazoDT7 ⟨90⟩ = true ∧
    entregaArmaArtesanalEnPlazoDT7 ⟨91⟩ = false ∧
    entregaTestigosBalisticosEnPlazoDT8 true ⟨1⟩ = true ∧
    entregaTestigosBalisticosEnPlazoDT8 true ⟨2⟩ = true ∧
    entregaTestigosBalisticosEnPlazoDT8 true ⟨3⟩ = false ∧
    registroPorDeclaracionJuramentadaEnPlazoDT9 true ⟨5⟩ = true ∧
    registroPorDeclaracionJuramentadaEnPlazoDT9 true ⟨6⟩ = true ∧
    registroPorDeclaracionJuramentadaEnPlazoDT9 true ⟨7⟩ = false ∧
    leyArmas1980DerogadaDD1 true = true ∧
    derogaNormaOpuestaDD2 true true = true ∧
    leyVigenteDesdeRO true ⟨2024, 11, 11⟩ ⟨2024, 11, 11⟩ = true ∧
    leyVigenteDesdeRO true ⟨2024, 11, 10⟩ ⟨2024, 11, 11⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_ArmasMunicionesExplosivosYMaterialesRelacionados
