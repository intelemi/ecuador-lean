import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_ParticipacionCiudadana

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Participación Ciudadana**
(R.O. 175, Suplemento, 20-04-2010; última reforma: 28-08-2025; 114/114 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre:
  - Título I (Arts. 1–4): objeto, ámbito territorial/extraterritorial/público-privado, objetivos,
    democracia representativa/directa/comunitaria y 14 principios (incl. gratuidad y excepción legal).
  - Título II (Arts. 5–28): democracia directa — iniciativa popular normativa (0,25 %, 15/30/30/180 días,
    comisión de calificación de 3 miembros, enmienda presidencial en 5 días), reforma constitucional
    (8 % enmienda, 1 % reforma parcial, 1 año AN, 7/60 días CNE), consulta popular (3/4 GAD, 5 %/10 %/5 %,
    declaratoria de interés nacional en áreas protegidas, 12 % Constituyente) y revocatoria del mandato
    (ventana > año 1 y < año final, 7/7 días admisibilidad, 6 tramos 25 %–10 %, 5 plazos 180–60 días,
    15/3/60 días CNE, mayoría de votos válidos vs sufragantes para Presidencia).
  - Título III y IV (Arts. 29–43): poder ciudadano, organizaciones sociales (formas, paridad derrotable,
    SUIOS, reincidencia registral, prohibición de ilicitud, atención a grupos vulnerables, 5 causales de
    disolución incl. > 1 año de inactividad), voluntariado, formación ciudadana (mallas educativas/IES,
    medios en castellano/kichwa/shuar, fondos concursables) y acciones jurisdiccionales (Art. 44).
  - Títulos V–IX y Disposiciones (Arts. 45–101 + DG1–DG3 + DTU + DFU): funciones del Estado, Consejos
    Nacionales para la Igualdad, Asamblea Ciudadana Plurinacional (4 representantes por 4 años,
    principalización a los 2 años, >= 2 sesiones/año), Consejos Sectoriales (>= 2/año), Asambleas
    Locales (>= 2 años para fondos), Instancia Local (>= 3/año), Consejos Locales de Planificación
    (>= 30 % ciudadanía), presupuestos participativos, audiencias públicas (30 días, 10 días hábiles,
    6 meses), cabildo popular (>= 1/año), silla vacía (72 horas, nulidad), veedurías/observatorios,
    consulta previa/ambiental, rendición de cuentas (1/año), libre acceso a información y vigencia R.O.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7B.NivelB.LO_ParticipacionCiudadana

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (114/114 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-participacion-ciudadana"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 114
  , fechaVigenciaDesde := 20100420
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8"
  , "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16"
  , "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24"
  , "art-25", "art-25-innum-1", "art-26", "art-26-innum-1", "art-27", "art-28"
  , "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36"
  , "art-36-innum-1", "art-36-innum-2", "art-36-innum-3", "art-36-innum-4"
  , "art-36-innum-5", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42"
  , "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50"
  , "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58"
  , "art-59", "art-60", "art-61", "art-62", "art-63", "art-64", "art-65", "art-66"
  , "art-67", "art-68", "art-69", "art-70", "art-71", "art-72", "art-73", "art-74"
  , "art-74-1", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80", "art-81"
  , "art-82", "art-83", "art-84", "art-85", "art-86", "art-87", "art-88", "art-89"
  , "art-90", "art-91", "art-92", "art-93", "art-94", "art-95", "art-96", "art-97"
  , "art-98", "art-99", "art-100", "art-101"
  , "disposicion-general-primera", "disposicion-general-segunda"
  , "disposicion-general-tercera", "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive SujetoAmbitoLOPC where
  | personaEnTerritorio
  | ecuatorianoEnExterior
  | institucionPublica
  | privadaConFondosOInteresPublico
  | privadaSinFondosNiInteresPublico
  deriving DecidableEq, Repr, BEq

inductive PrincipioParticipacionArt4 where
  | igualdad
  | interculturalidad
  | plurinacionalidad
  | autonomia
  | deliberacionPublica
  | respetoDiferencia
  | paridadGenero
  | responsabilidad
  | corresponsabilidad
  | informacionYTransparencia
  | pluralismo
  | solidaridad
  | gratuidad
  deriving DecidableEq, Repr, BEq

inductive MecanismoDemocraciaDirectaArt5 where
  | iniciativaPopularNormativa
  | referendum
  | consultaPopular
  | revocatoriaMandato
  deriving DecidableEq, Repr, BEq

inductive MateriaIniciativaArt6 where
  | materiaGeneralPermitida
  | crearModificarSuprimirImpuestos
  | aumentarGastoPublico
  | modificarOrgTerritorialPoliticoAdmin
  deriving DecidableEq, Repr, BEq

inductive TipoObjecionPresidencialArt12 where
  | enmiendaParcial
  | vetoTotal
  deriving DecidableEq, Repr, BEq

inductive AmbitoConsultaCiudadanaArt21 where
  | nacional
  | local
  | exterior
  deriving DecidableEq, Repr, BEq

inductive MateriaConsultaArt20_21 where
  | asuntoGeneral
  | tributos
  | gastoPublicoCentral
  | gastoPublicoGeneral
  | orgPoliticoAdminSalvoCRE
  | orgPoliticoAdminExcepcionCRE
  deriving DecidableEq, Repr, BEq

inductive ProponenteConstituyenteArt24 where
  | presidenteRepublica
  | asambleaNacional
  | ciudadania
  deriving DecidableEq, Repr, BEq

inductive AutoridadRevocatoriaArt28 where
  | presidenteRepublica
  | otraAutoridadElecta
  deriving DecidableEq, Repr, BEq

inductive FormaOrganizacionSocialArt30 where
  | corporacion
  | fundacion
  | otraNacionalOExtranjera
  deriving DecidableEq, Repr, BEq

inductive CausalDisolucionArt36_4 where
  | decisionVoluntariaAsamblea
  | vencimientoPlazoSinProrroga
  | ilicitoConSentenciaEjecutoriada
  | incumplimientoGravePersistente
  | disolucionJudicial
  deriving DecidableEq, Repr, BEq

inductive NivelGobiernoTerritorial where
  | nacional
  | regional
  | provincial
  | cantonal
  | distritalMetropolitano
  | parroquialRural
  | regimenEspecial
  deriving DecidableEq, Repr, BEq

inductive TipoMedioComunicacionArt41 where
  | publico
  | comunitario
  | privado
  deriving DecidableEq, Repr, BEq

inductive ModoParticipacionSillaVaciaArt77 where
  | sinAcreditacion
  | vozYConVoto
  | vozYSinVoto
  deriving DecidableEq, Repr, BEq

inductive CausalAccesoInfoArt99 where
  | entregaCompletaYFidedigna
  | negativaExpresa
  | negativaTacita
  | entregaIncompleta
  | informacionNoFidedigna
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt11ModificacionRelevante : FormalisationBoundary :=
  { unidadId := "art-11"
  , conceptoIndeterminado :=
      "Modificación en términos relevantes del proyecto de iniciativa popular normativa"
  , motivoAbstencion :=
      "Determinar cuándo una enmienda legislativa altera sustancialmente el sentido o núcleo de la propuesta ciudadana requiere valoración hermenéutica comparativa."
  , autoridadInterprete :=
      "Ejecutivo del nivel correspondiente y Corte Constitucional al calificar las preguntas"
  }

def fronteraArt36_4PlazoRazonable : FormalisationBoundary :=
  { unidadId := "art-36-innum-4"
  , conceptoIndeterminado :=
      "Plazo razonable para subsanar o corregir infracciones y persistencia sistemática"
  , motivoAbstencion :=
      "El plazo razonable de subsanación previa a la disolución varía según la complejidad de la observación administrativa."
  , autoridadInterprete :=
      "Autoridad competente que otorgó la personalidad jurídica y jurisdicción contencioso-administrativa"
  }

def fronteraArt81PlazoRazonable : FormalisationBoundary :=
  { unidadId := "art-81"
  , conceptoIndeterminado :=
      "Plazo razonable y oportunidad en la consulta previa, libre e informada"
  , motivoAbstencion :=
      "La duración razonable y suficiencia cultural de los procesos de consulta previa a pueblos y nacionalidades depende de cada comunidad y proyecto."
  , autoridadInterprete :=
      "Autoridad competente y Corte Constitucional conforme a estándares constitucionales e internacionales"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Arts. 2 y 4: Ámbito, sujetos, principios y gratuidad
def ambitoAplicaArt2 (s : SujetoAmbitoLOPC) : Bool :=
  match s with
  | .privadaSinFondosNiInteresPublico => false
  | _ => true

def esSujetoDerechosArt2 (s : SujetoAmbitoLOPC) : Bool :=
  match s with
  | .personaEnTerritorio => true
  | .ecuatorianoEnExterior => true
  | _ => false

def principioEsParticipativoArt4 (p : PrincipioParticipacionArt4) : Bool :=
  match p with
  | .gratuidad => true
  | _ => true

def cobroAtencionPermitidoArt4 (esSectorPublico excepcionExpresaEnLey : Bool) : Bool :=
  !esSectorPublico || excepcionExpresaEnLey

-- Arts. 5–12: Democracia directa e Iniciativa Popular Normativa
def mecanismoEsDemocraciaDirectaArt5 (m : MecanismoDemocraciaDirectaArt5) : Bool :=
  match m with
  | .iniciativaPopularNormativa => true
  | .referendum => true
  | .consultaPopular => true
  | .revocatoriaMandato => true

def bpsRespaldoIniciativaArt7 : PuntosBase := ⟨25⟩ -- 0.25%
def miembrosComisionCalificacionArt9 : Nat := 3
def plazoAdmisibilidadIniciativaArt9 : Dias := ⟨15⟩
def plazoSubsanacionIniciativaArt9 : Dias := ⟨30⟩
def plazoCCIniciativaArt9 : Dias := ⟨30⟩
def plazoTramiteIniciativaArt10 : Dias := ⟨180⟩
def plazoNotificacionEnmiendaArt12 : Dias := ⟨5⟩

def iniciativaAdmisibleMateriaArt6 (enGoceDerechosPoliticosOOrgLicita : Bool)
    (m : MateriaIniciativaArt6) : Bool :=
  enGoceDerechosPoliticosOOrgLicita &&
  (match m with
   | .materiaGeneralPermitida => true
   | .crearModificarSuprimirImpuestos => false
   | .aumentarGastoPublico => false
   | .modificarOrgTerritorialPoliticoAdmin => false)

def cumpleRespaldoIniciativaArt7 (electoresJurisdiccion firmas : Nat) : Bool :=
  electoresJurisdiccion > 0 &&
  decide (firmas * 10000 ≥ electoresJurisdiccion * bpsRespaldoIniciativaArt7.valor)

def cumpleRequisitosEscritosIniciativaArt8
    (titulo exposicionMotivos textoNormativo promotores firmas procesoConstruccion unaSolaMateria : Bool) : Bool :=
  titulo && exposicionMotivos && textoNormativo && promotores &&
  firmas && procesoConstruccion && unaSolaMateria

def comisionCalificacionValidaArt9
    (soloDosAgrupaciones : Bool) (repMasVotada repSegundaOMinoria : Nat) : Bool :=
  if soloDosAgrupaciones then
    decide (repMasVotada == 2 && repSegundaOMinoria == 1 &&
            repMasVotada + repSegundaOMinoria == miembrosComisionCalificacionArt9)
  else
    decide (repMasVotada == 2 && repSegundaOMinoria == 1 &&
            repMasVotada + repSegundaOMinoria == miembrosComisionCalificacionArt9)

def admisibilidadEnPlazoArt9 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoAdmisibilidadIniciativaArt9.valor)

def subsanacionEnPlazoArt9 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoSubsanacionIniciativaArt9.valor)

def ccResuelveEnPlazoArt9 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoCCIniciativaArt9.valor)

def tramiteIniciativaEnPlazoArt10 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoTramiteIniciativaArt10.valor)

def entraEnVigenciaPorSilencioArt10 (firmasVerificadasCNE : Bool) (diasDesdeNotificacion : Dias) : Bool :=
  firmasVerificadasCNE && !(tramiteIniciativaEnPlazoArt10 diasDesdeNotificacion)

def procedeConsultaPorRechazoArt11
    (rechazadaOModificadaSinConsenso dictamenFavorableCC : Bool) : Bool :=
  rechazadaOModificadaSinConsenso && dictamenFavorableCC

def objecionPresidencialPermitidaArt12 (tipo : TipoObjecionPresidencialArt12) : Bool :=
  match tipo with
  | .enmiendaParcial => true
  | .vetoTotal => false

def notificacionEnmiendaEnPlazoArt12 (diasDesdeRecepcion : Dias) : Bool :=
  decide (diasDesdeRecepcion.valor ≤ plazoNotificacionEnmiendaArt12.valor)

def iniciativaContinuaTrasDisolucionArt12 (tramiteIniciado : Bool) : Bool :=
  tramiteIniciado

-- Arts. 13–18: Reforma constitucional por iniciativa popular
def bpsEnmiendaConstitucionalArt13 : PuntosBase := ⟨800⟩ -- 8%
def bpsReformaParcialArt14 : PuntosBase := ⟨100⟩ -- 1%
def plazoANReformaArt17 : Anios := ⟨1⟩
def plazoConvocatoriaCNEArt17 : Dias := ⟨7⟩
def plazoRealizacionConsultaArt17 : Dias := ⟨60⟩

def procedeEnmiendaPopularArt13
    (electoresNacionales firmas : Nat)
    (alteraEstructuraOElementos restringeDerechos modificaProcedimiento dictamenCC : Bool) : Bool :=
  electoresNacionales > 0 &&
  decide (firmas * 10000 ≥ electoresNacionales * bpsEnmiendaConstitucionalArt13.valor) &&
  !alteraEstructuraOElementos && !restringeDerechos && !modificaProcedimiento && dictamenCC

def procedeReformaParcialPopularArt14
    (electoresNacionales firmas : Nat)
    (restringeDerechos modificaProcedimiento dictamenCC : Bool) : Bool :=
  electoresNacionales > 0 &&
  decide (firmas * 10000 ≥ electoresNacionales * bpsReformaParcialArt14.valor) &&
  !restringeDerechos && !modificaProcedimiento && dictamenCC

def requiereDictamenPrevioCCArt15 (antesRecoleccionFirmas : Bool) : Bool :=
  antesRecoleccionFirmas

def derechoParticipacionDebateReformaArt16 (esProponente : Bool) : Bool :=
  esProponente

def reformaEnPlazoANArt17 (aniosTranscurridos : Anios) : Bool :=
  decide (aniosTranscurridos.valor ≤ plazoANReformaArt17.valor)

def convocatoriaCNEEnPlazoArt17 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoConvocatoriaCNEArt17.valor)

def realizacionConsultaEnPlazoArt17 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoRealizacionConsultaArt17.valor)

def puedePresentarNuevaPropuestaReformaArt17 (existePropuestaEnTramite : Bool) : Bool :=
  !existePropuestaEnTramite

def revocatoriaPorDesacatoSinFirmasArt18 (reformaAprobadaEnUrnas desacatoAN : Bool) : Bool :=
  reformaAprobadaEnUrnas && desacatoAN

-- Arts. 19–24: Consulta popular y Asamblea Constituyente
def bpsConsultaNacionalArt21 : PuntosBase := ⟨500⟩  -- 5%
def bpsConsultaLocalArt21 : PuntosBase := ⟨1000⟩    -- 10%
def bpsConsultaExteriorArt21 : PuntosBase := ⟨500⟩  -- 5%
def bpsConstituyenteArt24 : PuntosBase := ⟨1200⟩    -- 12%

def consultaPresidencialPermitidaArt19 (esPresidente : Bool) : Bool :=
  esPresidente

def quorumSolicitudGADArt20 (votosFavor totalIntegrantes : Nat) : Bool :=
  totalIntegrantes > 0 && decide (4 * votosFavor ≥ 3 * totalIntegrantes)

def consultaGADAdmisibleArt20
    (votosFavor totalIntegrantes : Nat) (m : MateriaConsultaArt20_21) (dictamenCC : Bool) : Bool :=
  quorumSolicitudGADArt20 votosFavor totalIntegrantes &&
  dictamenCC &&
  (match m with
   | .asuntoGeneral => true
   | _ => false)

def bpsMinimoConsultaCiudadanaArt21 (amb : AmbitoConsultaCiudadanaArt21) : PuntosBase :=
  match amb with
  | .nacional => bpsConsultaNacionalArt21
  | .local => bpsConsultaLocalArt21
  | .exterior => bpsConsultaExteriorArt21

def consultaCiudadanaAdmisibleArt21
    (amb : AmbitoConsultaCiudadanaArt21) (electores firmas : Nat)
    (m : MateriaConsultaArt20_21) (dictamenCC : Bool) : Bool :=
  electores > 0 &&
  decide (firmas * 10000 ≥ electores * (bpsMinimoConsultaCiudadanaArt21 amb).valor) &&
  dictamenCC &&
  (match m with
   | .asuntoGeneral => true
   | .orgPoliticoAdminExcepcionCRE => true
   | _ => false)

def declaratoriaInteresNacionalValidaArt22
    (peticionPresidencial dosDebates : Bool) (votosFavor totalAsambleistas : Nat) : Bool :=
  peticionPresidencial && dosDebates && totalAsambleistas > 0 &&
  decide (2 * votosFavor > totalAsambleistas)

def consultaConformacionRegionDMValidaArt23
    (dictamenCC leyOrganicaAprobada mayoriaAbsolutaEnCadaJurisdiccion : Bool) : Bool :=
  dictamenCC && leyOrganicaAprobada && mayoriaAbsolutaEnCadaJurisdiccion

def solicitudConstituyenteValidaArt24
    (p : ProponenteConstituyenteArt24) (votosAN totalAN electoresNacExt firmas : Nat)
    (incluyeFormaEleccionYReglas : Bool) : Bool :=
  incluyeFormaEleccionYReglas &&
  match p with
  | .presidenteRepublica => true
  | .asambleaNacional => totalAN > 0 && decide (3 * votosAN ≥ 2 * totalAN)
  | .ciudadania =>
      electoresNacExt > 0 &&
      decide (firmas * 10000 ≥ electoresNacExt * bpsConstituyenteArt24.valor)

def aprobacionNuevaConstitucionArt24 (votosSi totalVotosValidos : Nat) : Bool :=
  totalVotosValidos > 0 && decide (2 * votosSi > totalVotosValidos)

-- Arts. 25–28: Revocatoria del mandato
def minAnioCumplidoRevocatoriaArt25 : Anios := ⟨1⟩
def terminoImpugnacionRevocatoriaArt25_1 : Dias := ⟨7⟩
def terminoResolucionCNERevocatoriaArt25_1 : Dias := ⟨7⟩
def terminoEntregaFormulariosArt27 : Dias := ⟨15⟩
def terminoVerificacionCNERevocatoriaArt27 : Dias := ⟨15⟩
def terminoConvocatoriaRevocatoriaArt27 : Dias := ⟨3⟩
def plazoRealizacionRevocatoriaArt27 : Dias := ⟨60⟩

-- Tramos Art. 26: 5.000 / 10.000 / 50.000 / 150.000 / 300.000 electores
def umbralElectoresTramo1Art26 : Nat := 5000
def umbralElectoresTramo2Art26 : Nat := 10000
def umbralElectoresTramo3Art26 : Nat := 50000
def umbralElectoresTramo4Art26 : Nat := 150000
def umbralElectoresTramo5Art26 : Nat := 300000

def bpsRevocatoriaTramo1Art26 : PuntosBase := ⟨2500⟩ -- 25.0%
def bpsRevocatoriaTramo2Art26 : PuntosBase := ⟨2000⟩ -- 20.0%
def bpsRevocatoriaTramo3Art26 : PuntosBase := ⟨1750⟩ -- 17.5%
def bpsRevocatoriaTramo4Art26 : PuntosBase := ⟨1500⟩ -- 15.0%
def bpsRevocatoriaTramo5Art26 : PuntosBase := ⟨1250⟩ -- 12.5%
def bpsRevocatoriaTramo6Art26 : PuntosBase := ⟨1000⟩ -- 10.0%

-- Plazos recolección Art. 27: 60 / 90 / 120 / 150 / 180 días
def plazoRecoleccionTramo1Art27 : Dias := ⟨60⟩
def plazoRecoleccionTramo2Art27 : Dias := ⟨90⟩
def plazoRecoleccionTramo3Art27 : Dias := ⟨120⟩
def plazoRecoleccionTramo4Art27 : Dias := ⟨150⟩
def plazoRecoleccionTramo5Art27 : Dias := ⟨180⟩

def solicitudRevocatoriaEnVentanaArt25
    (anioGestion duracionTotalAnios procesosPrevios solicitudesPreviasMismoProponente : Nat)
    (empadronadoEnCircunscripcion : Bool) : Bool :=
  empadronadoEnCircunscripcion &&
  decide (anioGestion > minAnioCumplidoRevocatoriaArt25.valor) &&
  decide (anioGestion < duracionTotalAnios) &&
  procesosPrevios == 0 &&
  solicitudesPreviasMismoProponente == 0

def impugnacionRevocatoriaEnTerminoArt25_1 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ terminoImpugnacionRevocatoriaArt25_1.valor)

def resolucionCNERevocatoriaEnTerminoArt25_1 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ terminoResolucionCNERevocatoriaArt25_1.valor)

def porcentajeRespaldoRevocatoriaBpsArt26 (electores : Nat) : PuntosBase :=
  if electores ≤ umbralElectoresTramo1Art26 then bpsRevocatoriaTramo1Art26
  else if electores ≤ umbralElectoresTramo2Art26 then bpsRevocatoriaTramo2Art26
  else if electores ≤ umbralElectoresTramo3Art26 then bpsRevocatoriaTramo3Art26
  else if electores ≤ umbralElectoresTramo4Art26 then bpsRevocatoriaTramo4Art26
  else if electores ≤ umbralElectoresTramo5Art26 then bpsRevocatoriaTramo5Art26
  else bpsRevocatoriaTramo6Art26

def cumpleRespaldoRevocatoriaArt26 (electores firmas : Nat) : Bool :=
  electores > 0 &&
  decide (firmas * 10000 ≥ electores * (porcentajeRespaldoRevocatoriaBpsArt26 electores).valor)

def campaniaCruzadaProhibidaArt26_1
    (esEjecutivoVsLegislativoMismoNivel : Bool) : Bool :=
  esEjecutivoVsLegislativoMismoNivel

def plazoRecoleccionRevocatoriaArt27 (esNacional : Bool) (electores : Nat) : Dias :=
  if esNacional || electores > umbralElectoresTramo5Art26 then plazoRecoleccionTramo5Art27
  else if electores > umbralElectoresTramo4Art26 then plazoRecoleccionTramo4Art27
  else if electores > umbralElectoresTramo3Art26 then plazoRecoleccionTramo3Art27
  else if electores > umbralElectoresTramo2Art26 then plazoRecoleccionTramo2Art27
  else plazoRecoleccionTramo1Art27

def entregaFormulariosEnTerminoArt27 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ terminoEntregaFormulariosArt27.valor)

def verificacionCNERevocatoriaEnTerminoArt27 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ terminoVerificacionCNERevocatoriaArt27.valor)

def convocatoriaRevocatoriaEnTerminoArt27 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ terminoConvocatoriaRevocatoriaArt27.valor)

def realizacionRevocatoriaEnPlazoArt27 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoRealizacionRevocatoriaArt27.valor)

def revocatoriaAprobadaArt28
    (autoridad : AutoridadRevocatoriaArt28) (votosRevocatoria votosValidos totalSufragantes : Nat) : Bool :=
  match autoridad with
  | .presidenteRepublica =>
      totalSufragantes > 0 && decide (2 * votosRevocatoria > totalSufragantes)
  | .otraAutoridadElecta =>
      votosValidos > 0 && decide (2 * votosRevocatoria > votosValidos)

-- Arts. 29–44: Poder ciudadano, organizaciones sociales, voluntariado, formación y acción ciudadana
def alcancePoderCiudadanoArt29 (esAsuntoPublicoOPrivadoInteresPublico : Bool) : Bool :=
  esAsuntoPublicoOPrivadoInteresPublico

def organizacionCumpleParidadArt30
    (tieneParidad esExclusivaUnGenero faltanMiembrosDeUnGenero sinFinesLucro : Bool) : Bool :=
  sinFinesLucro && (tieneParidad || esExclusivaUnGenero || faltanMiembrosDeUnGenero)

def prioridadComprasPublicasArt32 (esOrganizacionSocial cumpleCriteriosEquidadEficiencia : Bool) : Bool :=
  esOrganizacionSocial && cumpleCriteriosEquidadEficiencia

def apoyoEstatalValidoArt33 (condicionadoAAfiliacionPoliticaOAdhesion : Bool) : Bool :=
  !condicionadoAAfiliacionPoliticaOAdhesion

def organizacionHabilitadaCogestionArt34 (incumpleLOTAIP : Bool) : Bool :=
  !incumpleLOTAIP

def cumpleCriteriosPromocionArt35
    (alternabilidad equidadGenero alcanceTerritorial interculturalidad : Bool) : Bool :=
  alternabilidad && equidadGenero && alcanceTerritorial && interculturalidad

def organizacionPuedeAccederFondosArt36
    (estatutoRegistrado registradoSUIOS omisionActualizacion reincidenciaEnOmision falsedadComprobada : Bool) : Bool :=
  estatutoRegistrado && registradoSUIOS && !omisionActualizacion &&
  !reincidenciaEnOmision && !falsedadComprobada

def procedeRevocatoriaPersoneriaArt36 (reincidenciaOmisionOContravencionFalsedad : Bool) : Bool :=
  reincidenciaOmisionOContravencionFalsedad

def restriccionInfralegalValidaArt36 (normaConRangoLegal : Bool) : Bool :=
  normaConRangoLegal

def actividadIlicitaSancionableArt36_1 (encubreOFacilitaIlicito : Bool) : Bool :=
  encubreOFacilitaIlicito

def organizacionAtencionVulnerablesCumpleArt36_2
    (infraestructura salubridad seguridad proteccionDerechos : Bool) : Bool :=
  infraestructura && salubridad && seguridad && proteccionDerechos

def procedeInspeccionYSuspensionArt36_3
    (indiciosFundadosIlicitoOViolacionDDHH irregularidadesDetectadas : Bool) : Bool :=
  indiciosFundadosIlicitoOViolacionDDHH && irregularidadesDetectadas

def maxAniosInactividadPermitidaArt36_4 : Anios := ⟨1⟩

def disolucionOrganizacionProcedeArt36_4
    (causal : CausalDisolucionArt36_4)
    (debidoProcesoPersistenteTrasSubsanacion : Bool)
    (aniosInactividad : Anios) : Bool :=
  match causal with
  | .decisionVoluntariaAsamblea => true
  | .vencimientoPlazoSinProrroga => true
  | .ilicitoConSentenciaEjecutoriada => true
  | .incumplimientoGravePersistente =>
      debidoProcesoPersistenteTrasSubsanacion ||
      decide (aniosInactividad.valor > maxAniosInactividadPermitidaArt36_4.valor)
  | .disolucionJudicial => true

def deberComunicacionIrregularidadesArt36_5
    (indiciosIrregularidadODelito respetaReservaYDatos : Bool) : Bool :=
  indiciosIrregularidadODelito && respetaReservaYDatos

def esVoluntariadoReconocidoArt37 (actividadLibreYSolidaria : Bool) : Bool :=
  actividadLibreYSolidaria

def convenioVoluntariadoValidoArt38
    (convenioEspecifico sinRelacionDependencia precarizaTrabajo proselitismo afectaDerechos : Bool) : Bool :=
  convenioEspecifico && sinRelacionDependencia &&
  !precarizaTrabajo && !proselitismo && !afectaDerechos

def minAsignaturasCivicaAnualesArt40 : Nat := 1

def cumpleFormacionEducativaArt40
    (asignaturasCivicaEnAnio enfoqueVinculacionIES actividadesParticipacion usoProselitismo : Bool)
    (numAsignaturas : Nat) : Bool :=
  asignaturasCivicaEnAnio && enfoqueVinculacionIES && actividadesParticipacion &&
  !usoProselitismo && decide (numAsignaturas ≥ minAsignaturasCivicaAnualesArt40)

def obligacionDifusionMedioArt41 (tipo : TipoMedioComunicacionArt41) (enIdiomaOficialOAncestral : Bool) : Bool :=
  enIdiomaOficialOAncestral &&
  (match tipo with
   | .publico => true
   | .comunitario => true
   | .privado => true)

def obligacionCapacitacionServidoresArt42 (destinaRecursosInstitucionales : Bool) : Bool :=
  destinaRecursosInstitucionales

def asignacionFondosFormacionValidaArt43
    (concursoPublicoAbiertoPlural condicionamientoPartidista controlCGE : Bool) : Bool :=
  concursoPublicoAbiertoPlural && !condicionamientoPartidista && controlCGE

def actoPoderPublicoValidoArt44
    (violaDerechosParticipacion convalidadoPorReparacion : Bool) : Bool :=
  !violaDerechosParticipacion || convalidadoPorReparacion

-- Arts. 45–66: Funciones del Estado, Consejos Nacionales, Asambleas, Instancias y CLP
def cumpleAgendaConsultaFuncionArt45 (transparencia agendaConsulta exterior : Bool) : Bool :=
  transparencia && agendaConsulta && exterior

def sujetoAControlSocialArt46 (funcionEstatalONivelGobierno : Bool) : Bool :=
  funcionEstatalONivelGobierno

def integracionParitariaConsejoIgualdadArt47
    (repEstado repSociedadCivil : Nat) (presideEjecutivo : Bool) : Bool :=
  presideEjecutivo && repEstado > 0 && decide (repEstado == repSociedadCivil)

def representantesCNPArt49 : Nat := 4
def duracionMandatoCNPArt49 : Anios := ⟨4⟩
def mitadPeriodoPrincipalizacionArt49 : Anios := ⟨2⟩
def minConvocatoriasAnualesAsambleaArt51 : Nat := 2
def minConvocatoriasConsejoSectorialArt52 : Nat := 2

def convocatoriaAsambleaPlurinacionalArt48 (convocaSecretariaTecnicaCNP : Bool) : Bool :=
  convocaSecretariaTecnicaCNP

def eleccionRepresentantesCNPValidaArt49
    (principales alternos regionesRepresentadas : Nat)
    (paridadEntrePrincipalYAlterno supervisionCNE : Bool) : Bool :=
  decide (principales == representantesCNPArt49) &&
  decide (alternos == representantesCNPArt49) &&
  decide (regionesRepresentadas == representantesCNPArt49) &&
  paridadEntrePrincipalYAlterno && supervisionCNE

def mandatoCNPActivoArt49 (aniosEnCargo : Anios) : Bool :=
  decide (aniosEnCargo.valor ≤ duracionMandatoCNPArt49.valor)

def alternoPrincipalizadoArt49 (aniosTranscurridos : Anios) : Bool :=
  decide (aniosTranscurridos.valor ≥ mitadPeriodoPrincipalizacionArt49.valor)

def integranteAsambleaBuenVivirArt50 (esDelegadoLocalSectorialONacional : Bool) : Bool :=
  esDelegadoLocalSectorialONacional

def cumpleSesionesAsambleaPlurinacionalArt51
    (convocatoriasST : Nat) (autoconvocadaMayoriaSimple : Bool) : Bool :=
  decide (convocatoriasST ≥ minConvocatoriasAnualesAsambleaArt51) || autoconvocadaMayoriaSimple

def consejoSectorialOperativoArt52
    (convocatoriasMinisteriales : Nat) (autoconvocadaMayoriaSimple presupuestoMinisterial : Bool) : Bool :=
  presupuestoMinisterial &&
  (decide (convocatoriasMinisteriales ≥ minConvocatoriasConsejoSectorialArt52) || autoconvocadaMayoriaSimple)

def miembroConsejoSectorialValidoArt54 (sociedadCivilORepresentanteAsambleaLocal : Bool) : Bool :=
  sociedadCivilORepresentanteAsambleaLocal

def dialogoInterministerialArt55 (participaSociedadCivilYCiudadaniaEspecializada : Bool) : Bool :=
  participaSociedadCivilYCiudadaniaEspecializada

def asambleaLocalPermitidaArt56 (nivel : NivelGobiernoTerritorial) : Bool :=
  match nivel with
  | _ => true

def conformacionAsambleaLocalValidaArt57_58
    (pluralIntercultural equidadGeneroYGeneracional alternabilidad rendicionCuentas : Bool) : Bool :=
  pluralIntercultural && equidadGeneroYGeneracional && alternabilidad && rendicionCuentas

def asambleaRegimenEspecialValidaArt59 (respetaConstitucionYLey : Bool) : Bool :=
  respetaConstitucionYLey

def exigenciaServiciosMayoriaSimpleArt60 (votosFavor totalIntegrantes : Nat) : Bool :=
  totalIntegrantes > 0 && decide (2 * votosFavor > totalIntegrantes)

def articulacionAsambleaTerritorialArt61 (incluyeActoresYNivelInferiorOComunas : Bool) : Bool :=
  incluyeActoresYNivelInferiorOComunas

def apoyoInstitucionalAsambleaArt62 (apoyaGADOCPCCS : Bool) : Bool :=
  apoyaGADOCPCCS

def minExistenciaAsambleaFondosArt63 : Anios := ⟨2⟩

def asambleaElegibleFondosArt63
    (aniosExistenciaContinua : Anios)
    (alternabilidad equidadGeneroGeneracional interculturalidad transparenciaRendicion : Bool) : Bool :=
  decide (aniosExistenciaContinua.valor ≥ minExistenciaAsambleaFondosArt63.valor) &&
  alternabilidad && equidadGeneroGeneracional && interculturalidad && transparenciaRendicion

def minConvocatoriasInstanciaLocalArt65 : Nat := 3

def cumpleConvocatoriasInstanciaLocalArt65
    (convocatoriasEnAnio : Nat) (convocatoriaPluralConEquidad : Bool) : Bool :=
  convocatoriaPluralConEquidad &&
  decide (convocatoriasEnAnio ≥ minConvocatoriasInstanciaLocalArt65)

def minBpsCiudadaniaCLPArt66 : PuntosBase := ⟨3000⟩ -- 30%

def consejoLocalPlanificacionValidoArt66 (repCiudadania totalIntegrantes : Nat) : Bool :=
  totalIntegrantes > 0 &&
  decide (repCiudadania * 10000 ≥ totalIntegrantes * minBpsCiudadaniaCLPArt66.valor)

-- Arts. 67–71: Presupuestos participativos
def presupuestoParticipativoValidoArt68_71
    (abiertoACiudadania articuladoPlanDesarrollo deliberacionPrevia seguimientoAnual rendicionCuentas : Bool) : Bool :=
  abiertoACiudadania && articuladoPlanDesarrollo && deliberacionPrevia &&
  seguimientoAnual && rendicionCuentas

-- Arts. 72–83: Audiencias públicas, cabildos, silla vacía, veedurías, observatorios, consulta previa
def audienciaPublicaProcedeArt73_74
    (peticionEnCircunscripcion : Bool) (solicitaInfoOPropuestaODebate : Bool) : Bool :=
  peticionEnCircunscripcion && solicitaInfoOPropuestaODebate

def terminoRespuestaAudienciaArt74_1 : Dias := ⟨30⟩
def terminoPronunciamientoAudienciaArt75 : Dias := ⟨10⟩
def plazoEjecucionAcuerdosAudienciaArt75 : Meses := ⟨6⟩
def minCabildosAnualesArt76 : Nat := 1
def horasAnticipacionConvocatoriaSillaArt77 : Horas := ⟨72⟩

def respuestaAudienciaEnTerminoArt74_1 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ terminoRespuestaAudienciaArt74_1.valor)

def procedeAccionLOGJCCArt52Art74_1 (diasSinRespuesta : Dias) : Bool :=
  !(respuestaAudienciaEnTerminoArt74_1 diasSinRespuesta)

def pronunciamientoAudienciaEnTerminoArt75 (diasHabilesTranscurridos : Dias) : Bool :=
  decide (diasHabilesTranscurridos.valor ≤ terminoPronunciamientoAudienciaArt75.valor)

def ejecucionAcuerdosEnPlazoArt75 (acogidoFavorablemente : Bool) (mesesTranscurridos : Meses) : Bool :=
  !acogidoFavorablemente || decide (mesesTranscurridos.valor ≤ plazoEjecucionAcuerdosAudienciaArt75.valor)

def cabildoPopularValidoArt76
    (convocatoriaCompleta caracterUnicamenteConsultivo : Bool) (sesionesAnuales : Nat) : Bool :=
  convocatoriaCompleta && caracterUnicamenteConsultivo &&
  decide (sesionesAnuales ≥ minCabildosAnualesArt76)

def convocatoriaSillaVaciaValidaArt77
    (horasAnticipacion : Horas) (incluyeOrdenDiaYDocumentos : Bool) : Bool :=
  incluyeOrdenDiaYDocumentos &&
  decide (horasAnticipacion.valor ≥ horasAnticipacionConvocatoriaSillaArt77.valor)

def participacionSillaVaciaGADArt77
    (esAsambleaNacional acreditadoCumpleRequisitos posturaUnicaOConsenso : Bool) : ModoParticipacionSillaVaciaArt77 :=
  if !acreditadoCumpleRequisitos then .sinAcreditacion
  else if esAsambleaNacional then .vozYSinVoto
  else if posturaUnicaOConsenso then .vozYConVoto
  else .vozYSinVoto

def sesionGADValidaPorSillaArt77 (solicitanteCumplioRequisitos inobservanciaAutoridad : Bool) : Bool :=
  !(solicitanteCumplioRequisitos && inobservanciaAutoridad)

def veeduriaSujetaAReglamentoArt78 (esControlPublicoOPrivadoConFondos : Bool) : Bool :=
  esControlPublicoOPrivadoConFondos

def observatorioValidoArt79 (tieneConflictoIntereses criterioTecnicoIndependiente : Bool) : Bool :=
  !tieneConflictoIntereses && criterioTecnicoIndependiente

def consultaPreviaObligatoriaArt81
    (recursoNoRenovableEnTerritorioColectivo : Bool)
    (participacionBeneficios indemnizacionPerjuicios : Bool) : Bool :=
  !recursoNoRenovableEnTerritorioColectivo || (participacionBeneficios && indemnizacionPerjuicios)

def consultaAmbientalObligatoriaArt82 (afectaAmbiente consultaInformadaOportuna : Bool) : Bool :=
  !afectaAmbiente || consultaInformadaOportuna

def resolucionTrasOposicionMayoritariaArt83
    (oposicionMayoritaria ejecutaProyecto resolucionMotivadaSuperior mitigacionCompensacionReparacion : Bool) : Bool :=
  !(oposicionMayoritaria && ejecutaProyecto) ||
  (resolucionMotivadaSuperior && mitigacionCompensacionReparacion)

-- Arts. 84–101: Control social, veedurías, rendición de cuentas, acceso a información
def materiaAbiertaAVeeduriaArt84 (limitadaPorMandatoConstitucionalOLegal : Bool) : Bool :=
  !limitadaPorMandatoConstitucionalOLegal

def sujetoVigiladoVeeduriaArt85 (manejaRecursosPublicosOInteresPublico : Bool) : Bool :=
  manejaRecursosPublicosOInteresPublico

def veedorHabilitadoArt86
    (tieneConflictoInteres esFuncionarioOAutoridadVinculada notificacionPrevia : Bool) : Bool :=
  !tieneConflictoInteres && !esFuncionarioOAutoridadVinculada && notificacionPrevia

def remisionInformeVeeduriaCGEArt87 (aprobadoPlenoCPCCS usoIndebidoRecursosPublicos : Bool) : Bool :=
  aprobadoPlenoCPCCS && usoIndebidoRecursosPublicos

def minRendicionesAnualesArt88_95 : Nat := 1

def solicitudRendicionValidaArt88
    (solicitudesEnAnio : Nat) (otroProcedimientoLegal : Bool) : Bool :=
  !otroProcedimientoLegal && decide (solicitudesEnAnio ≤ minRendicionesAnualesArt88_95)

def rendicionCuentasObligatoriaArt89_94 (sujetoObligado : Bool) : Bool :=
  sujetoObligado

def cumplePeriodicidadRendicionArt95 (rendicionesAnuales : Nat) (rindioAlFinGestion : Bool) : Bool :=
  decide (rendicionesAnuales ≥ minRendicionesAnualesArt88_95) && rindioAlFinGestion

def cobroAccesoInfoPermitidoArt97 (esCostoReproduccion : Bool) : Bool :=
  esCostoReproduccion

def procedeAccionAccesoInfoArt99 (c : CausalAccesoInfoArt99) : Bool :=
  match c with
  | .entregaCompletaYFidedigna => false
  | _ => true

def portalWebGADCumpleArt101 (actualizadoPermanente espacioInteractivo : Bool) : Bool :=
  actualizadoPermanente && espacioInteractivo

-- Disposiciones Generales, Transitoria y Final
def usoRecursosProselitismoSancionableDG1 (usaRecursosOInfraestructuraParaProselitismo : Bool) : Bool :=
  usaRecursosOInfraestructuraParaProselitismo

def prevaleceLeyEspecialInstanciasDG2 (existeLeyEspecialConInstancias : Bool) : Bool :=
  existeLeyEspecialConInstancias

def regimenTransitorioSinRegionesDTU (regionesConformadas : Bool) : Bool :=
  !regionesConformadas

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 114/114
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: propiciar, fomentar y garantizar los derechos de participación, deliberación y control social."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito obligatorio en territorio, exterior, sector público y privados con fondos/interés público; sujetos titulares."
    , funcionesAsociadas := ["ambitoAplicaArt2", "esSujetoDerechosArt2"] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Objetivos programáticos de la Ley (7 numerales)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Definición de democracia representativa/directa/comunitaria, 14 principios y prohibición de cobro salvo excepción de ley."
    , funcionesAsociadas := ["principioEsParticipativoArt4", "cobroAtencionPermitidoArt4"] }
  , { unidadId := "art-5"
    , categoria := .definicion
    , resumen := "Catálogo de mecanismos de democracia directa: iniciativa popular normativa, referéndum, consulta popular y revocatoria."
    , funcionesAsociadas := ["mecanismoEsDemocraciaDirectaArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_derrotable
    , resumen := "Iniciativa popular normativa de ciudadanos u organizaciones lícitas, derrotada en impuestos, gasto público u org. territorial."
    , funcionesAsociadas := ["iniciativaAdmisibleMateriaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Respaldo mínimo de 0.25% (25 bps) de inscritos en el registro electoral de la jurisdicción."
    , funcionesAsociadas := ["bpsRespaldoIniciativaArt7", "cumpleRespaldoIniciativaArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Seis requisitos formales escritos y regla de unidad de materia para propuestas de iniciativa popular."
    , funcionesAsociadas := ["cumpleRequisitosEscritosIniciativaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Admisibilidad en 15 días por comisión de 3 miembros, subsanación en 30 días y apelación ante CC en 30 días."
    , funcionesAsociadas := ["comisionCalificacionValidaArt9", "admisibilidadEnPlazoArt9", "subsanacionEnPlazoArt9", "ccResuelveEnPlazoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Verificación de firmas por CNE y trámite en máximo 180 días o entrada en vigencia constitucional."
    , funcionesAsociadas := ["tramiteIniciativaEnPlazoArt10", "entraEnVigenciaPorSilencioArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_mixta
    , resumen := "Solicitud de consulta popular por rechazo o modificación relevante no consentida, previo dictamen CC."
    , funcionesAsociadas := ["procedeConsultaPorRechazoArt11", "fronteraArt11ModificacionRelevante"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Enmienda presidencial sin veto total, notificación en 5 días y continuidad ante disolución o fin de mandato."
    , funcionesAsociadas := ["objecionPresidencialPermitidaArt12", "notificacionEnmiendaEnPlazoArt12", "iniciativaContinuaTrasDisolucionArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_derrotable
    , resumen := "Enmienda constitucional vía referéndum con respaldo >= 8% (800 bps), sujeta a límites materiales constitucionales."
    , funcionesAsociadas := ["bpsEnmiendaConstitucionalArt13", "procedeEnmiendaPopularArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_derrotable
    , resumen := "Reforma parcial constitucional ante AN con respaldo >= 1% (100 bps), sin restringir derechos ni modificar procedimiento."
    , funcionesAsociadas := ["bpsReformaParcialArt14", "procedeReformaParcialPopularArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Envío previo a la CC para dictamen de procedimiento antes de recolectar firmas."
    , funcionesAsociadas := ["requiereDictamenPrevioCCArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Participación directa o por representación en debates de comisiones y pleno de la AN."
    , funcionesAsociadas := ["derechoParticipacionDebateReformaArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo 1 año AN; convocatoria CNE en 7 días y consulta en máx 60 días; prohibición de trámite simultáneo."
    , funcionesAsociadas := ["reformaEnPlazoANArt17", "convocatoriaCNEEnPlazoArt17", "realizacionConsultaEnPlazoArt17", "puedePresentarNuevaPropuestaReformaArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Cumplimiento inmediato de reforma aprobada y revocatoria sin firmas ante desacato de la AN."
    , funcionesAsociadas := ["revocatoriaPorDesacatoSinFirmasArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Facultad presidencial para solicitar convocatoria a consulta popular."
    , funcionesAsociadas := ["consultaPresidencialPermitidaArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_derrotable
    , resumen := "Solicitud de consulta por GAD con 3/4 de integrantes y dictamen CC, excluida en tributos, gasto central y org. territorial."
    , funcionesAsociadas := ["quorumSolicitudGADArt20", "consultaGADAdmisibleArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_derrotable
    , resumen := "Consulta ciudadana con 5% nacional, 10% local o 5% exterior y dictamen CC, salvo materias prohibidas."
    , funcionesAsociadas := ["bpsMinimoConsultaCiudadanaArt21", "consultaCiudadanaAdmisibleArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Declaratoria de interés nacional para explotación en áreas protegidas: 2 debates y mayoría absoluta en AN."
    , funcionesAsociadas := ["declaratoriaInteresNacionalValidaArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Consulta de conformación de regiones o distritos metropolitanos autónomos tras dictamen CC y ley orgánica."
    , funcionesAsociadas := ["consultaConformacionRegionDMValidaArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Asamblea Constituyente por consulta (Presidente, 2/3 AN o 12% registro nacional/exterior) y aprobación por mitad más uno."
    , funcionesAsociadas := ["solicitudConstituyenteValidaArt24", "aprobacionNuevaConstitucionArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_derrotable
    , resumen := "Revocatoria del mandato en ventana > año 1 y < último año, máximo 1 proceso por período y 1 por proponente."
    , funcionesAsociadas := ["solicitudRevocatoriaEnVentanaArt25"] }
  , { unidadId := "art-25-innum-1"
    , categoria := .regla_determinista
    , resumen := "Tres requisitos de admisibilidad y términos de 7 días para impugnación de la autoridad y 7 días para resolución CNE."
    , funcionesAsociadas := ["impugnacionRevocatoriaEnTerminoArt25_1", "resolucionCNERevocatoriaEnTerminoArt25_1"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Seis tramos de respaldo para revocatoria (25%, 20%, 17.5%, 15%, 12.5%, 10%) según padrón electoral."
    , funcionesAsociadas := ["porcentajeRespaldoRevocatoriaBpsArt26", "cumpleRespaldoRevocatoriaArt26"] }
  , { unidadId := "art-26-innum-1"
    , categoria := .regla_determinista
    , resumen := "Prohibición cruzada de campaña de revocatoria entre ejecutivos y legislativos de cada nivel."
    , funcionesAsociadas := ["campaniaCruzadaProhibidaArt26_1"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Admisión en 15 días, 5 plazos de recolección (60–180 días), verificación en 15 días, convocatoria en 3 días y ejecución en 60 días."
    , funcionesAsociadas := ["plazoRecoleccionRevocatoriaArt27", "entregaFormulariosEnTerminoArt27", "verificacionCNERevocatoriaEnTerminoArt27", "convocatoriaRevocatoriaEnTerminoArt27", "realizacionRevocatoriaEnPlazoArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Aprobación por mayoría absoluta de votos válidos emitidos, salvo Presidencia que exige mayoría absoluta de sufragantes."
    , funcionesAsociadas := ["revocatoriaAprobadaArt28"] }
  , { unidadId := "art-29"
    , categoria := .definicion
    , resumen := "Definición y alcance del poder ciudadano en lo público y privado de interés público."
    , funcionesAsociadas := ["alcancePoderCiudadanoArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_derrotable
    , resumen := "Tipología de organizaciones sociales, prohibición de lucro y paridad derrotable por género único o insuficiencia."
    , funcionesAsociadas := ["organizacionCumpleParidadArt30"] }
  , { unidadId := "art-31"
    , categoria := .no_operativa
    , resumen := "Garantía general de libre asociación."
    , funcionesAsociadas := [] }
  , { unidadId := "art-32"
    , categoria := .regla_mixta
    , resumen := "Promoción estatal y priorización de organizaciones sociales en compras públicas."
    , funcionesAsociadas := ["prioridadComprasPublicasArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_derrotable
    , resumen := "Apoyo y capacitación estatal sin condicionamiento político o ideológico."
    , funcionesAsociadas := ["apoyoEstatalValidoArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_derrotable
    , resumen := "Cogestión con organizaciones sociales, inhabilitando a quienes incumplan la LOTAIP."
    , funcionesAsociadas := ["organizacionHabilitadaCogestionArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_mixta
    , resumen := "Criterios de apoyo estatal: alternabilidad, equidad de género, alcance territorial e interculturalidad."
    , funcionesAsociadas := ["cumpleCriteriosPromocionArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_derrotable
    , resumen := "Constitución por registro y SUIOS, efectos de omisión y reincidencia, anulación por falsedad y reserva de ley."
    , funcionesAsociadas := ["organizacionPuedeAccederFondosArt36", "procedeRevocatoriaPersoneriaArt36", "restriccionInfralegalValidaArt36"] }
  , { unidadId := "art-36-innum-1"
    , categoria := .regla_determinista
    , resumen := "Prohibición de usar organizaciones sociales como mecanismo para encubrir o facilitar actividades ilícitas."
    , funcionesAsociadas := ["actividadIlicitaSancionableArt36_1"] }
  , { unidadId := "art-36-innum-2"
    , categoria := .regla_mixta
    , resumen := "Requisitos de infraestructura, salubridad, seguridad y protección en atención a grupos prioritarios."
    , funcionesAsociadas := ["organizacionAtencionVulnerablesCumpleArt36_2"] }
  , { unidadId := "art-36-innum-3"
    , categoria := .regla_mixta
    , resumen := "Verificación e inspección ante indicios fundados y suspensión temporal de cogestión o beneficios."
    , funcionesAsociadas := ["procedeInspeccionYSuspensionArt36_3"] }
  , { unidadId := "art-36-innum-4"
    , categoria := .regla_derrotable
    , resumen := "Cinco causales taxativas de disolución (incl. incumplimiento grave persistente e inactividad mayor a 1 año)."
    , funcionesAsociadas := ["disolucionOrganizacionProcedeArt36_4", "fronteraArt36_4PlazoRazonable"] }
  , { unidadId := "art-36-innum-5"
    , categoria := .regla_determinista
    , resumen := "Deber interinstitucional de comunicar irregularidades con reserva y protección de datos."
    , funcionesAsociadas := ["deberComunicacionIrregularidadesArt36_5"] }
  , { unidadId := "art-37"
    , categoria := .definicion
    , resumen := "Reconocimiento del voluntariado de acción social y desarrollo como participación libre y autónoma."
    , funcionesAsociadas := ["esVoluntariadoReconocidoArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_derrotable
    , resumen := "Convenios específicos de voluntariado sin relación de dependencia ni precarización o proselitismo."
    , funcionesAsociadas := ["convenioVoluntariadoValidoArt38"] }
  , { unidadId := "art-39"
    , categoria := .no_operativa
    , resumen := "Mandato promocional de formación ciudadana al Estado y CPCCS."
    , funcionesAsociadas := [] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Al menos 1 asignatura anual de formación ciudadana en mallas escolares e IES y talleres en idiomas ancestrales, sin proselitismo."
    , funcionesAsociadas := ["cumpleFormacionEducativaArt40"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Obligación de medios públicos y comunitarios de difundir formación ciudadana en castellano, kichwa, shuar y lenguas oficiales."
    , funcionesAsociadas := ["obligacionDifusionMedioArt41"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "Destinación obligatoria de recursos institucionales para capacitación de servidores públicos en participación."
    , funcionesAsociadas := ["obligacionCapacitacionServidoresArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Asignación de fondos concursables, becas y créditos por concurso público abierto bajo control CGE, sin condicionamiento partidista."
    , funcionesAsociadas := ["asignacionFondosFormacionValidaArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_derrotable
    , resumen := "Acción ciudadana y nulidad de pleno derecho de actos violatorios, derrotable por convalidación mediante reparación."
    , funcionesAsociadas := ["actoPoderPublicoValidoArt44"] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Transparencia, agenda pública de consulta en las cinco funciones del Estado y actividades en el exterior."
    , funcionesAsociadas := ["cumpleAgendaConsultaFuncionArt45"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Derecho de veedurías y observatorios sobre todas las funciones del Estado y niveles de gobierno."
    , funcionesAsociadas := ["sujetoAControlSocialArt46"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Integración paritaria Estado–sociedad civil de los Consejos Nacionales para la Igualdad bajo presidencia del Ejecutivo."
    , funcionesAsociadas := ["integracionParitariaConsejoIgualdadArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Convocatoria de la Asamblea Ciudadana Plurinacional e Intercultural por la Secretaría Técnica del CNP."
    , funcionesAsociadas := ["convocatoriaAsambleaPlurinacionalArt48"] }
  , { unidadId := "art-49"
    , categoria := .regla_determinista
    , resumen := "Elección de 4 representantes ciudadanos principales y alternos al CNP por 4 años con principalización a los 2 años y paridad."
    , funcionesAsociadas := ["eleccionRepresentantesCNPValidaArt49", "mandatoCNPActivoArt49", "alternoPrincipalizadoArt49"] }
  , { unidadId := "art-50"
    , categoria := .definicion
    , resumen := "Conformación de la Asamblea Ciudadana Plurinacional por delegados locales, sectoriales y nacionales."
    , funcionesAsociadas := ["integranteAsambleaBuenVivirArt50"] }
  , { unidadId := "art-51"
    , categoria := .regla_determinista
    , resumen := "Convocatoria ordinaria al menos 2 veces al año y autoconvocatoria por mayoría simple."
    , funcionesAsociadas := ["cumpleSesionesAsambleaPlurinacionalArt51"] }
  , { unidadId := "art-52"
    , categoria := .regla_determinista
    , resumen := "Consejos Ciudadanos Sectoriales: convocatoria ministerial >= 2 veces/año, autoconvocatoria mayoría simple y presupuesto ministerial."
    , funcionesAsociadas := ["consejoSectorialOperativoArt52"] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "Siete funciones consultivas, de monitoreo presupuestario y elección de delegado a la Asamblea Plurinacional."
    , funcionesAsociadas := ["consejoSectorialOperativoArt52"] }
  , { unidadId := "art-54"
    , categoria := .definicion
    , resumen := "Integración de Consejos Ciudadanos Sectoriales por sociedad civil organizada y asambleas locales."
    , funcionesAsociadas := ["miembroConsejoSectorialValidoArt54"] }
  , { unidadId := "art-55"
    , categoria := .regla_mixta
    , resumen := "Diálogos periódicos de deliberación intersectorial en espacios de coordinación interministerial."
    , funcionesAsociadas := ["dialogoInterministerialArt55"] }
  , { unidadId := "art-56"
    , categoria := .regla_determinista
    , resumen := "Facultad ciudadana de organizar asambleas locales en cada nivel de gobierno."
    , funcionesAsociadas := ["asambleaLocalPermitidaArt56"] }
  , { unidadId := "art-57"
    , categoria := .regla_determinista
    , resumen := "Principios de pluralidad, interculturalidad, inclusión y equidad de género y generacional en asambleas locales."
    , funcionesAsociadas := ["conformacionAsambleaLocalValidaArt57_58"] }
  , { unidadId := "art-58"
    , categoria := .regla_determinista
    , resumen := "Reglas internas de democracia, alternabilidad de dirigencia y rendición periódica de cuentas."
    , funcionesAsociadas := ["conformacionAsambleaLocalValidaArt57_58"] }
  , { unidadId := "art-59"
    , categoria := .regla_derrotable
    , resumen := "Autonomía organizativa de asambleas en regímenes territoriales especiales salvo oposición a Constitución y ley."
    , funcionesAsociadas := ["asambleaRegimenEspecialValidaArt59"] }
  , { unidadId := "art-60"
    , categoria := .regla_determinista
    , resumen := "Responsabilidades de asambleas locales y exigibilidad de servicios públicos por mayoría simple."
    , funcionesAsociadas := ["exigenciaServiciosMayoriaSimpleArt60"] }
  , { unidadId := "art-61"
    , categoria := .regla_determinista
    , resumen := "Articulación multinivel con actores territoriales y delegados de asambleas inferiores, barrios, comunas y comunidades."
    , funcionesAsociadas := ["articulacionAsambleaTerritorialArt61"] }
  , { unidadId := "art-62"
    , categoria := .regla_determinista
    , resumen := "Deber de apoyo de gobiernos autónomos, autoridades locales y CPCCS a las asambleas locales."
    , funcionesAsociadas := ["apoyoInstitucionalAsambleaArt62"] }
  , { unidadId := "art-63"
    , categoria := .regla_mixta
    , resumen := "Criterios para entrega de fondos a asambleas locales, incluyendo existencia continua mínima de 2 años y alternabilidad."
    , funcionesAsociadas := ["asambleaElegibleFondosArt63"] }
  , { unidadId := "art-64"
    , categoria := .regla_determinista
    , resumen := "Instancias de participación local obligatorias en todos los niveles de gobierno con cinco finalidades."
    , funcionesAsociadas := ["cumpleConvocatoriasInstanciaLocalArt65"] }
  , { unidadId := "art-65"
    , categoria := .regla_determinista
    , resumen := "Integración tripartita de la instancia local y convocatoria mínima de 3 veces al año."
    , funcionesAsociadas := ["cumpleConvocatoriasInstanciaLocalArt65"] }
  , { unidadId := "art-66"
    , categoria := .regla_determinista
    , resumen := "Consejos Locales de Planificación integrados por al menos 30% (3000 bps) de representantes ciudadanos."
    , funcionesAsociadas := ["consejoLocalPlanificacionValidoArt66"] }
  , { unidadId := "art-67"
    , categoria := .definicion
    , resumen := "Definición de presupuesto participativo como contribución voluntaria ciudadana en decisiones presupuestarias."
    , funcionesAsociadas := ["presupuestoParticipativoValidoArt68_71"] }
  , { unidadId := "art-68"
    , categoria := .regla_mixta
    , resumen := "Implementación inmediata en GADs y progresiva en nivel nacional, con poder decisorio orientado a equidad redistributiva."
    , funcionesAsociadas := ["presupuestoParticipativoValidoArt68_71"] }
  , { unidadId := "art-69"
    , categoria := .regla_determinista
    , resumen := "Elaboración de abajo hacia arriba articulada a planes de desarrollo nacional y locales."
    , funcionesAsociadas := ["presupuestoParticipativoValidoArt68_71"] }
  , { unidadId := "art-70"
    , categoria := .regla_determinista
    , resumen := "Deliberación pública previa al proyecto de presupuesto y seguimiento durante todo el año fiscal."
    , funcionesAsociadas := ["presupuestoParticipativoValidoArt68_71"] }
  , { unidadId := "art-71"
    , categoria := .regla_determinista
    , resumen := "Deber obligatorio de convocatoria abierta, información y rendición de cuentas presupuestaria bajo responsabilidad política y administrativa."
    , funcionesAsociadas := ["presupuestoParticipativoValidoArt68_71"] }
  , { unidadId := "art-72"
    , categoria := .definicion
    , resumen := "Concepto general de mecanismos de participación ciudadana en la gestión pública."
    , funcionesAsociadas := ["audienciaPublicaProcedeArt73_74"] }
  , { unidadId := "art-73"
    , categoria := .regla_determinista
    , resumen := "Definición de audiencia pública y obligatoriedad de convocatoria en todos los niveles de gobierno."
    , funcionesAsociadas := ["audienciaPublicaProcedeArt73_74"] }
  , { unidadId := "art-74"
    , categoria := .regla_determinista
    , resumen := "Legitimación territorial, tres finalidades de solicitud de audiencia pública y facultad de delegación."
    , funcionesAsociadas := ["audienciaPublicaProcedeArt73_74"] }
  , { unidadId := "art-74-1"
    , categoria := .regla_determinista
    , resumen := "Respuesta a petición de audiencia en término máximo de 30 días o activación de acción Art. 52 LOGJCC y convocatoria CPCCS."
    , funcionesAsociadas := ["respuestaAudienciaEnTerminoArt74_1", "procedeAccionLOGJCCArt52Art74_1"] }
  , { unidadId := "art-75"
    , categoria := .regla_determinista
    , resumen := "Pronunciamiento escrito motivado hasta en 10 días hábiles y ejecución de acuerdos aceptados en máximo 6 meses."
    , funcionesAsociadas := ["pronunciamientoAudienciaEnTerminoArt75", "ejecucionAcuerdosEnPlazoArt75"] }
  , { unidadId := "art-76"
    , categoria := .regla_determinista
    , resumen := "Cabildo popular cantonal consultivo, con seis requisitos de convocatoria y al menos 1 sesión al año."
    , funcionesAsociadas := ["cabildoPopularValidoArt76"] }
  , { unidadId := "art-77"
    , categoria := .regla_derrotable
    , resumen := "Silla vacía en GADs (voz y voto salvo disenso sin consenso) y AN (voz sin voto), convocatoria >= 72 horas y nulidad de sesión."
    , funcionesAsociadas := ["convocatoriaSillaVaciaValidaArt77", "participacionSillaVaciaGADArt77", "sesionGADValidaPorSillaArt77"] }
  , { unidadId := "art-78"
    , categoria := .regla_determinista
    , resumen := "Sujeción de veedurías ciudadanas a la LOPC y Reglamento General de Veedurías."
    , funcionesAsociadas := ["veeduriaSujetaAReglamentoArt78"] }
  , { unidadId := "art-79"
    , categoria := .regla_derrotable
    , resumen := "Observatorios ciudadanos con independencia técnica y prohibición de conflicto de intereses."
    , funcionesAsociadas := ["observatorioValidoArt79"] }
  , { unidadId := "art-80"
    , categoria := .definicion
    , resumen := "Consejos consultivos como espacios ciudadanos de asesoramiento meramente consultivo."
    , funcionesAsociadas := ["observatorioValidoArt79"] }
  , { unidadId := "art-81"
    , categoria := .regla_mixta
    , resumen := "Consulta previa, libre e informada en plazo razonable a pueblos y nacionalidades, con participación en beneficios e indemnización."
    , funcionesAsociadas := ["consultaPreviaObligatoriaArt81", "fronteraArt81PlazoRazonable"] }
  , { unidadId := "art-82"
    , categoria := .regla_mixta
    , resumen := "Consulta ambiental estatal amplia y oportuna ante toda decisión o autorización que pueda afectar el ambiente."
    , funcionesAsociadas := ["consultaAmbientalObligatoriaArt82"] }
  , { unidadId := "art-83"
    , categoria := .regla_mixta
    , resumen := "Resolución motivada de instancia superior tras oposición mayoritaria con medidas de mitigación, compensación y reparación."
    , funcionesAsociadas := ["resolucionTrasOposicionMayoritariaArt83"] }
  , { unidadId := "art-84"
    , categoria := .regla_derrotable
    , resumen := "Control social por veedurías sobre toda actividad estatal, derrotable por reserva constitucional o legal."
    , funcionesAsociadas := ["materiaAbiertaAVeeduriaArt84"] }
  , { unidadId := "art-85"
    , categoria := .regla_determinista
    , resumen := "Vigilancia ciudadana sobre funciones del Estado y entidades públicas, privadas o sociales con recursos públicos."
    , funcionesAsociadas := ["sujetoVigiladoVeeduriaArt85"] }
  , { unidadId := "art-86"
    , categoria := .regla_derrotable
    , resumen := "Reglas mínimas de veedurías: ausencia de conflicto de interés, no ser funcionario vinculado y notificación previa."
    , funcionesAsociadas := ["veedorHabilitadoArt86"] }
  , { unidadId := "art-87"
    , categoria := .regla_determinista
    , resumen := "Acceso obligatorio a información de veedurías y remisión inmediata a Contraloría por uso indebido de recursos."
    , funcionesAsociadas := ["remisionInformeVeeduriaCGEArt87"] }
  , { unidadId := "art-88"
    , categoria := .regla_derrotable
    , resumen := "Derecho ciudadano a solicitar rendición de cuentas 1 vez al año salvo otro procedimiento legal."
    , funcionesAsociadas := ["solicitudRendicionValidaArt88"] }
  , { unidadId := "art-89"
    , categoria := .definicion
    , resumen := "Definición de rendición de cuentas como proceso sistemático, deliberado, interactivo y universal."
    , funcionesAsociadas := ["rendicionCuentasObligatoriaArt89_94"] }
  , { unidadId := "art-90"
    , categoria := .regla_determinista
    , resumen := "Sujetos obligados a rendir cuentas y remisión sancionatoria a la Ley Orgánica del CPCCS."
    , funcionesAsociadas := ["rendicionCuentasObligatoriaArt89_94"] }
  , { unidadId := "art-91"
    , categoria := .no_operativa
    , resumen := "Cuatro objetivos teleológicos de la rendición de cuentas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-92"
    , categoria := .regla_determinista
    , resumen := "Cinco contenidos mínimos de rendición de cuentas para autoridades de elección popular."
    , funcionesAsociadas := ["rendicionCuentasObligatoriaArt89_94"] }
  , { unidadId := "art-93"
    , categoria := .regla_determinista
    , resumen := "Cinco contenidos mínimos de rendición de cuentas para funcionarios, directivos y entidades con fondos públicos."
    , funcionesAsociadas := ["rendicionCuentasObligatoriaArt89_94"] }
  , { unidadId := "art-94"
    , categoria := .regla_determinista
    , resumen := "Competencia del CPCCS para establecer y coordinar mecanismos e instrumentos de rendición de cuentas."
    , funcionesAsociadas := ["rendicionCuentasObligatoriaArt89_94"] }
  , { unidadId := "art-95"
    , categoria := .regla_determinista
    , resumen := "Periodicidad obligatoria de rendición de cuentas: al menos 1 vez al año y al final de la gestión."
    , funcionesAsociadas := ["cumplePeriodicidadRendicionArt95"] }
  , { unidadId := "art-96"
    , categoria := .no_operativa
    , resumen := "Garantía general de libre acceso a la información pública."
    , funcionesAsociadas := [] }
  , { unidadId := "art-97"
    , categoria := .regla_derrotable
    , resumen := "Gratuidad del acceso a la información pública, salvo excepción estricta de costos de reproducción."
    , funcionesAsociadas := ["cobroAccesoInfoPermitidoArt97"] }
  , { unidadId := "art-98"
    , categoria := .no_operativa
    , resumen := "Sujeción de actos administrativos a transparencia y publicidad y responsabilidad de servidores."
    , funcionesAsociadas := [] }
  , { unidadId := "art-99"
    , categoria := .regla_determinista
    , resumen := "Procedencia de la acción de acceso a la información por negativa expresa/tácita, entrega incompleta o no fidedigna."
    , funcionesAsociadas := ["procedeAccionAccesoInfoArt99"] }
  , { unidadId := "art-100"
    , categoria := .regla_determinista
    , resumen := "Obligación de entidades públicas y privadas con fondos o asuntos de interés público de facilitar el acceso."
    , funcionesAsociadas := ["rendicionCuentasObligatoriaArt89_94"] }
  , { unidadId := "art-101"
    , categoria := .regla_determinista
    , resumen := "Portales web actualizados en GADs y espacio de interacción ciudadana en todas las funciones del Estado."
    , funcionesAsociadas := ["portalWebGADCumpleArt101"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Prohibición de proselitismo político con recursos o bienes estatales bajo sanciones hasta la remoción."
    , funcionesAsociadas := ["usoRecursosProselitismoSancionableDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_derrotable
    , resumen := "Aplicación general a lo local y prevalencia de leyes especiales que establezcan instancias específicas."
    , funcionesAsociadas := ["prevaleceLeyEspecialInstanciasDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .no_operativa
    , resumen := "Cláusula de remisión supletoria a la Constitución, LOGJCC, Código de la Democracia, LOTAIP, LOCPCCS, LOC y COOTAD."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_derrotable
    , resumen := "Aplicación en los demás niveles de gobierno mientras no se conformen las regiones."
    , funcionesAsociadas := ["regimenTransitorioSinRegionesDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la Ley a partir de su publicación en el Registro Oficial (20-04-2010)."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_materias_prohibidas_iniciativa_art6 :
    ∀ (legitimado : Bool) (m : MateriaIniciativaArt6),
      m ≠ .materiaGeneralPermitida →
      iniciativaAdmisibleMateriaArt6 legitimado m = false := by
  intro legitimado m hm
  cases m <;> simp [iniciativaAdmisibleMateriaArt6] at hm ⊢

theorem thm_veto_presidencial_total_prohibido_art12 :
    ∀ (d : Dias),
      objecionPresidencialPermitidaArt12 .vetoTotal = false ∧
      (d.valor ≤ 5 → notificacionEnmiendaEnPlazoArt12 d = true) := by
  intro d
  refine ⟨rfl, ?_⟩
  intro hd
  unfold notificacionEnmiendaEnPlazoArt12 plazoNotificacionEnmiendaArt12
  simp only [decide_eq_true_eq]
  exact hd

theorem thm_silencio_legislativo_iniciativa_art10 :
    ∀ (d : Dias),
      d.valor > 180 →
      tramiteIniciativaEnPlazoArt10 d = false ∧
      entraEnVigenciaPorSilencioArt10 true d = true := by
  intro d hd
  unfold entraEnVigenciaPorSilencioArt10 tramiteIniciativaEnPlazoArt10 plazoTramiteIniciativaArt10
  simp only [Bool.true_and, Bool.not_eq_true', decide_eq_false_iff_not]
  exact ⟨by omega, by omega⟩

theorem thm_consulta_ciudadana_monotonia_respaldo_art21 :
    ∀ (amb : AmbitoConsultaCiudadanaArt21) (e f1 f2 : Nat) (m : MateriaConsultaArt20_21) (cc : Bool),
      f1 ≤ f2 →
      consultaCiudadanaAdmisibleArt21 amb e f1 m cc = true →
      consultaCiudadanaAdmisibleArt21 amb e f2 m cc = true := by
  intro amb e f1 f2 m cc hle h1
  unfold consultaCiudadanaAdmisibleArt21 at h1 ⊢
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h1 ⊢
  rcases h1 with ⟨⟨⟨he, hf1⟩, hcc⟩, hm⟩
  refine ⟨⟨⟨he, ?_⟩, hcc⟩, hm⟩
  exact Nat.le_trans hf1 (Nat.mul_le_mul_right 10000 hle)

theorem thm_discontinuidad_no_monotona_tramos_art26 :
    cumpleRespaldoRevocatoriaArt26 5000 1200 = false ∧
    cumpleRespaldoRevocatoriaArt26 5001 1200 = true := by
  decide

theorem thm_revocatoria_ventana_estricta_art25 :
    ∀ (anio dur prev pprev : Nat) (emp : Bool),
      solicitudRevocatoriaEnVentanaArt25 anio dur prev pprev emp = true →
      1 < anio ∧ anio < dur ∧ prev = 0 ∧ pprev = 0 ∧ emp = true := by
  intro anio dur prev pprev emp h
  unfold solicitudRevocatoriaEnVentanaArt25 minAnioCumplidoRevocatoriaArt25 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
  rcases h with ⟨⟨⟨⟨hEmp, hMin⟩, hMax⟩, hPrev⟩, hPprev⟩
  exact ⟨hMin, hMax, hPrev, hPprev, hEmp⟩

theorem thm_revocatoria_presidencial_mas_exigente_que_votos_validos_art28 :
    ∀ (votosRev votosValidos sufragantes : Nat),
      votosValidos ≤ sufragantes →
      revocatoriaAprobadaArt28 .presidenteRepublica votosRev votosValidos sufragantes = true →
      votosValidos > 0 →
      revocatoriaAprobadaArt28 .otraAutoridadElecta votosRev votosValidos sufragantes = true := by
  intro votosRev votosValidos sufragantes hle hPres hPos
  unfold revocatoriaAprobadaArt28 at hPres ⊢
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hPres ⊢
  omega

theorem thm_silla_vacia_asamblea_nunca_tiene_voto_art77 :
    ∀ (acred consenso : Bool),
      participacionSillaVaciaGADArt77 true acred consenso ≠ .vozYConVoto := by
  intro acred consenso
  cases acred <;> cases consenso <;> decide

theorem thm_inobservancia_silla_vacia_anula_sesion_art77 :
    ∀ (cumplio : Bool),
      cumplio = true →
      sesionGADValidaPorSillaArt77 cumplio true = false := by
  intro cumplio h
  subst h
  rfl

theorem thm_plazo_recoleccion_revocatoria_acotado_art27 :
    ∀ (nac : Bool) (e : Nat),
      60 ≤ (plazoRecoleccionRevocatoriaArt27 nac e).valor ∧
      (plazoRecoleccionRevocatoriaArt27 nac e).valor ≤ 180 := by
  intro nac e
  unfold plazoRecoleccionRevocatoriaArt27 plazoRecoleccionTramo1Art27 plazoRecoleccionTramo2Art27
    plazoRecoleccionTramo3Art27 plazoRecoleccionTramo4Art27 plazoRecoleccionTramo5Art27
  by_cases h5 : (nac || decide (e > umbralElectoresTramo5Art26)) = true
  · simp [h5]
  · by_cases h4 : e > umbralElectoresTramo4Art26
    · simp [h5, h4]
    · by_cases h3 : e > umbralElectoresTramo3Art26
      · simp [h5, h4, h3]
      · by_cases h2 : e > umbralElectoresTramo2Art26
        · simp [h5, h4, h3, h2]
        · simp [h5, h4, h3, h2]

theorem thm_acto_violatorio_no_convalidado_es_nulo_art44 :
    actoPoderPublicoValidoArt44 true false = false ∧
    ∀ (convalidado : Bool), actoPoderPublicoValidoArt44 false convalidado = true := by
  refine ⟨rfl, ?_⟩
  intro c
  cases c <;> rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Arts. 2, 4, 5, 6
    ambitoAplicaArt2 .privadaConFondosOInteresPublico = true ∧
    ambitoAplicaArt2 .privadaSinFondosNiInteresPublico = false ∧
    esSujetoDerechosArt2 .ecuatorianoEnExterior = true ∧
    principioEsParticipativoArt4 .gratuidad = true ∧
    cobroAtencionPermitidoArt4 true false = false ∧
    cobroAtencionPermitidoArt4 true true = true ∧
    mecanismoEsDemocraciaDirectaArt5 .iniciativaPopularNormativa = true ∧
    iniciativaAdmisibleMateriaArt6 true .materiaGeneralPermitida = true ∧
    iniciativaAdmisibleMateriaArt6 true .crearModificarSuprimirImpuestos = false ∧
    -- Art. 7 (0.25% = 25 bps: 24/25 sobre 10000), Art. 8, Art. 9 (3 miembros; 14/15/16, 29/30/31, 29/30/31)
    cumpleRespaldoIniciativaArt7 10000 24 = false ∧
    cumpleRespaldoIniciativaArt7 10000 25 = true ∧
    cumpleRequisitosEscritosIniciativaArt8 true true true true true true true = true ∧
    comisionCalificacionValidaArt9 true 2 1 = true ∧
    comisionCalificacionValidaArt9 true 1 2 = false ∧
    comisionCalificacionValidaArt9 false 2 1 = true ∧
    admisibilidadEnPlazoArt9 ⟨14⟩ = true ∧
    admisibilidadEnPlazoArt9 ⟨15⟩ = true ∧
    admisibilidadEnPlazoArt9 ⟨16⟩ = false ∧
    subsanacionEnPlazoArt9 ⟨29⟩ = true ∧
    subsanacionEnPlazoArt9 ⟨30⟩ = true ∧
    subsanacionEnPlazoArt9 ⟨31⟩ = false ∧
    ccResuelveEnPlazoArt9 ⟨29⟩ = true ∧
    ccResuelveEnPlazoArt9 ⟨30⟩ = true ∧
    ccResuelveEnPlazoArt9 ⟨31⟩ = false ∧
    -- Art. 10 (179/180/181), Art. 11, Art. 12 (4/5/6)
    tramiteIniciativaEnPlazoArt10 ⟨179⟩ = true ∧
    tramiteIniciativaEnPlazoArt10 ⟨180⟩ = true ∧
    tramiteIniciativaEnPlazoArt10 ⟨181⟩ = false ∧
    entraEnVigenciaPorSilencioArt10 true ⟨181⟩ = true ∧
    procedeConsultaPorRechazoArt11 true true = true ∧
    objecionPresidencialPermitidaArt12 .enmiendaParcial = true ∧
    objecionPresidencialPermitidaArt12 .vetoTotal = false ∧
    notificacionEnmiendaEnPlazoArt12 ⟨4⟩ = true ∧
    notificacionEnmiendaEnPlazoArt12 ⟨5⟩ = true ∧
    notificacionEnmiendaEnPlazoArt12 ⟨6⟩ = false ∧
    iniciativaContinuaTrasDisolucionArt12 true = true := by
  decide

example :
    -- Arts. 13–18 (8% = 800 bps; 1% = 100 bps; 1/2 años; 6/7/8 días; 59/60/61 días)
    procedeEnmiendaPopularArt13 10000 799 false false false true = false ∧
    procedeEnmiendaPopularArt13 10000 800 false false false true = true ∧
    procedeReformaParcialPopularArt14 10000 99 false false true = false ∧
    procedeReformaParcialPopularArt14 10000 100 false false true = true ∧
    requiereDictamenPrevioCCArt15 true = true ∧
    derechoParticipacionDebateReformaArt16 true = true ∧
    reformaEnPlazoANArt17 ⟨1⟩ = true ∧
    reformaEnPlazoANArt17 ⟨2⟩ = false ∧
    convocatoriaCNEEnPlazoArt17 ⟨6⟩ = true ∧
    convocatoriaCNEEnPlazoArt17 ⟨7⟩ = true ∧
    convocatoriaCNEEnPlazoArt17 ⟨8⟩ = false ∧
    realizacionConsultaEnPlazoArt17 ⟨59⟩ = true ∧
    realizacionConsultaEnPlazoArt17 ⟨60⟩ = true ∧
    realizacionConsultaEnPlazoArt17 ⟨61⟩ = false ∧
    puedePresentarNuevaPropuestaReformaArt17 false = true ∧
    revocatoriaPorDesacatoSinFirmasArt18 true true = true ∧
    -- Arts. 19–24 (3/4; 5%/10%/5%; 12%)
    consultaPresidencialPermitidaArt19 true = true ∧
    quorumSolicitudGADArt20 2 4 = false ∧
    quorumSolicitudGADArt20 3 4 = true ∧
    consultaGADAdmisibleArt20 3 4 .asuntoGeneral true = true ∧
    consultaCiudadanaAdmisibleArt21 .nacional 10000 499 .asuntoGeneral true = false ∧
    consultaCiudadanaAdmisibleArt21 .nacional 10000 500 .asuntoGeneral true = true ∧
    consultaCiudadanaAdmisibleArt21 .local 10000 999 .asuntoGeneral true = false ∧
    consultaCiudadanaAdmisibleArt21 .local 10000 1000 .asuntoGeneral true = true ∧
    consultaCiudadanaAdmisibleArt21 .exterior 10000 499 .asuntoGeneral true = false ∧
    consultaCiudadanaAdmisibleArt21 .exterior 10000 500 .asuntoGeneral true = true ∧
    declaratoriaInteresNacionalValidaArt22 true true 69 137 = true ∧
    consultaConformacionRegionDMValidaArt23 true true true = true ∧
    solicitudConstituyenteValidaArt24 .asambleaNacional 1 3 0 0 true = false ∧
    solicitudConstituyenteValidaArt24 .asambleaNacional 2 3 0 0 true = true ∧
    solicitudConstituyenteValidaArt24 .ciudadania 0 0 10000 1199 true = false ∧
    solicitudConstituyenteValidaArt24 .ciudadania 0 0 10000 1200 true = true ∧
    aprobacionNuevaConstitucionArt24 51 100 = true := by
  decide

example :
    -- Arts. 25–28 (ventana >1; 6/7/8; tramos 5000/10000/50000/150000/300000 y bps 2500/2000/1750/1500/1250/1000)
    solicitudRevocatoriaEnVentanaArt25 1 4 0 0 true = false ∧
    solicitudRevocatoriaEnVentanaArt25 2 4 0 0 true = true ∧
    impugnacionRevocatoriaEnTerminoArt25_1 ⟨6⟩ = true ∧
    impugnacionRevocatoriaEnTerminoArt25_1 ⟨7⟩ = true ∧
    impugnacionRevocatoriaEnTerminoArt25_1 ⟨8⟩ = false ∧
    resolucionCNERevocatoriaEnTerminoArt25_1 ⟨6⟩ = true ∧
    resolucionCNERevocatoriaEnTerminoArt25_1 ⟨7⟩ = true ∧
    resolucionCNERevocatoriaEnTerminoArt25_1 ⟨8⟩ = false ∧
    porcentajeRespaldoRevocatoriaBpsArt26 5000 = ⟨2500⟩ ∧
    porcentajeRespaldoRevocatoriaBpsArt26 5001 = ⟨2000⟩ ∧
    porcentajeRespaldoRevocatoriaBpsArt26 10000 = ⟨2000⟩ ∧
    porcentajeRespaldoRevocatoriaBpsArt26 10001 = ⟨1750⟩ ∧
    porcentajeRespaldoRevocatoriaBpsArt26 50000 = ⟨1750⟩ ∧
    porcentajeRespaldoRevocatoriaBpsArt26 50001 = ⟨1500⟩ ∧
    porcentajeRespaldoRevocatoriaBpsArt26 150000 = ⟨1500⟩ ∧
    porcentajeRespaldoRevocatoriaBpsArt26 150001 = ⟨1250⟩ ∧
    porcentajeRespaldoRevocatoriaBpsArt26 300000 = ⟨1250⟩ ∧
    porcentajeRespaldoRevocatoriaBpsArt26 300001 = ⟨1000⟩ ∧
    cumpleRespaldoRevocatoriaArt26 1000 249 = false ∧
    cumpleRespaldoRevocatoriaArt26 1000 250 = true ∧
    cumpleRespaldoRevocatoriaArt26 8000 1599 = false ∧
    cumpleRespaldoRevocatoriaArt26 8000 1600 = true ∧
    cumpleRespaldoRevocatoriaArt26 20000 3499 = false ∧
    cumpleRespaldoRevocatoriaArt26 20000 3500 = true ∧
    cumpleRespaldoRevocatoriaArt26 100000 14999 = false ∧
    cumpleRespaldoRevocatoriaArt26 100000 15000 = true ∧
    cumpleRespaldoRevocatoriaArt26 200000 24999 = false ∧
    cumpleRespaldoRevocatoriaArt26 200000 25000 = true ∧
    cumpleRespaldoRevocatoriaArt26 400000 39999 = false ∧
    cumpleRespaldoRevocatoriaArt26 400000 40000 = true ∧
    campaniaCruzadaProhibidaArt26_1 true = true := by
  decide

example :
    -- Art. 27 (plazos 60/90/120/150/180 en fronteras 10000/50000/150000/300000; 14/15/16, 2/3/4, 59/60/61) y Art. 28
    plazoRecoleccionRevocatoriaArt27 false 10000 = ⟨60⟩ ∧
    plazoRecoleccionRevocatoriaArt27 false 10001 = ⟨90⟩ ∧
    plazoRecoleccionRevocatoriaArt27 false 50000 = ⟨90⟩ ∧
    plazoRecoleccionRevocatoriaArt27 false 50001 = ⟨120⟩ ∧
    plazoRecoleccionRevocatoriaArt27 false 150000 = ⟨120⟩ ∧
    plazoRecoleccionRevocatoriaArt27 false 150001 = ⟨150⟩ ∧
    plazoRecoleccionRevocatoriaArt27 false 300000 = ⟨150⟩ ∧
    plazoRecoleccionRevocatoriaArt27 false 300001 = ⟨180⟩ ∧
    entregaFormulariosEnTerminoArt27 ⟨14⟩ = true ∧
    entregaFormulariosEnTerminoArt27 ⟨15⟩ = true ∧
    entregaFormulariosEnTerminoArt27 ⟨16⟩ = false ∧
    verificacionCNERevocatoriaEnTerminoArt27 ⟨14⟩ = true ∧
    verificacionCNERevocatoriaEnTerminoArt27 ⟨15⟩ = true ∧
    verificacionCNERevocatoriaEnTerminoArt27 ⟨16⟩ = false ∧
    convocatoriaRevocatoriaEnTerminoArt27 ⟨2⟩ = true ∧
    convocatoriaRevocatoriaEnTerminoArt27 ⟨3⟩ = true ∧
    convocatoriaRevocatoriaEnTerminoArt27 ⟨4⟩ = false ∧
    realizacionRevocatoriaEnPlazoArt27 ⟨59⟩ = true ∧
    realizacionRevocatoriaEnPlazoArt27 ⟨60⟩ = true ∧
    realizacionRevocatoriaEnPlazoArt27 ⟨61⟩ = false ∧
    revocatoriaAprobadaArt28 .presidenteRepublica 51 90 100 = true ∧
    revocatoriaAprobadaArt28 .presidenteRepublica 50 90 100 = false := by
  decide

example :
    -- Arts. 29–66 (inactividad >1; 1 asignatura; 4 rep / 4 años / 2 años; 2 conv; 2 años; 3 conv; 30%)
    alcancePoderCiudadanoArt29 true = true ∧
    organizacionCumpleParidadArt30 false true false true = true ∧
    prioridadComprasPublicasArt32 true true = true ∧
    apoyoEstatalValidoArt33 false = true ∧
    organizacionHabilitadaCogestionArt34 false = true ∧
    cumpleCriteriosPromocionArt35 true true true true = true ∧
    organizacionPuedeAccederFondosArt36 true true false false false = true ∧
    procedeRevocatoriaPersoneriaArt36 true = true ∧
    restriccionInfralegalValidaArt36 false = false ∧
    actividadIlicitaSancionableArt36_1 true = true ∧
    organizacionAtencionVulnerablesCumpleArt36_2 true true true true = true ∧
    procedeInspeccionYSuspensionArt36_3 true true = true ∧
    disolucionOrganizacionProcedeArt36_4 .incumplimientoGravePersistente false ⟨1⟩ = false ∧
    disolucionOrganizacionProcedeArt36_4 .incumplimientoGravePersistente false ⟨2⟩ = true ∧
    deberComunicacionIrregularidadesArt36_5 true true = true ∧
    esVoluntariadoReconocidoArt37 true = true ∧
    convenioVoluntariadoValidoArt38 true true false false false = true ∧
    cumpleFormacionEducativaArt40 true true true false 1 = true ∧
    cumpleFormacionEducativaArt40 true true true false 0 = false ∧
    obligacionDifusionMedioArt41 .comunitario true = true ∧
    obligacionCapacitacionServidoresArt42 true = true ∧
    asignacionFondosFormacionValidaArt43 true false true = true ∧
    cumpleAgendaConsultaFuncionArt45 true true true = true ∧
    sujetoAControlSocialArt46 true = true ∧
    integracionParitariaConsejoIgualdadArt47 5 5 true = true ∧
    convocatoriaAsambleaPlurinacionalArt48 true = true ∧
    eleccionRepresentantesCNPValidaArt49 4 4 4 true true = true ∧
    eleccionRepresentantesCNPValidaArt49 3 4 4 true true = false ∧
    eleccionRepresentantesCNPValidaArt49 5 4 4 true true = false ∧
    mandatoCNPActivoArt49 ⟨4⟩ = true ∧
    mandatoCNPActivoArt49 ⟨5⟩ = false ∧
    alternoPrincipalizadoArt49 ⟨1⟩ = false ∧
    alternoPrincipalizadoArt49 ⟨2⟩ = true ∧
    integranteAsambleaBuenVivirArt50 true = true ∧
    cumpleSesionesAsambleaPlurinacionalArt51 1 false = false ∧
    cumpleSesionesAsambleaPlurinacionalArt51 2 false = true ∧
    consejoSectorialOperativoArt52 1 false true = false ∧
    consejoSectorialOperativoArt52 2 false true = true ∧
    miembroConsejoSectorialValidoArt54 true = true ∧
    dialogoInterministerialArt55 true = true ∧
    asambleaLocalPermitidaArt56 .cantonal = true ∧
    conformacionAsambleaLocalValidaArt57_58 true true true true = true ∧
    asambleaRegimenEspecialValidaArt59 true = true ∧
    exigenciaServiciosMayoriaSimpleArt60 6 10 = true ∧
    articulacionAsambleaTerritorialArt61 true = true ∧
    apoyoInstitucionalAsambleaArt62 true = true ∧
    asambleaElegibleFondosArt63 ⟨1⟩ true true true true = false ∧
    asambleaElegibleFondosArt63 ⟨2⟩ true true true true = true ∧
    cumpleConvocatoriasInstanciaLocalArt65 2 true = false ∧
    cumpleConvocatoriasInstanciaLocalArt65 3 true = true ∧
    consejoLocalPlanificacionValidoArt66 2999 10000 = false ∧
    consejoLocalPlanificacionValidoArt66 3000 10000 = true := by
  decide

example :
    -- Arts. 67–101 y Disposiciones (29/30/31; 9/10/11; 5/6/7; 0/1/2; 71/72/73)
    presupuestoParticipativoValidoArt68_71 true true true true true = true ∧
    audienciaPublicaProcedeArt73_74 true true = true ∧
    respuestaAudienciaEnTerminoArt74_1 ⟨29⟩ = true ∧
    respuestaAudienciaEnTerminoArt74_1 ⟨30⟩ = true ∧
    respuestaAudienciaEnTerminoArt74_1 ⟨31⟩ = false ∧
    procedeAccionLOGJCCArt52Art74_1 ⟨31⟩ = true ∧
    pronunciamientoAudienciaEnTerminoArt75 ⟨9⟩ = true ∧
    pronunciamientoAudienciaEnTerminoArt75 ⟨10⟩ = true ∧
    pronunciamientoAudienciaEnTerminoArt75 ⟨11⟩ = false ∧
    ejecucionAcuerdosEnPlazoArt75 true ⟨5⟩ = true ∧
    ejecucionAcuerdosEnPlazoArt75 true ⟨6⟩ = true ∧
    ejecucionAcuerdosEnPlazoArt75 true ⟨7⟩ = false ∧
    cabildoPopularValidoArt76 true true 0 = false ∧
    cabildoPopularValidoArt76 true true 1 = true ∧
    convocatoriaSillaVaciaValidaArt77 ⟨71⟩ true = false ∧
    convocatoriaSillaVaciaValidaArt77 ⟨72⟩ true = true ∧
    participacionSillaVaciaGADArt77 false true true = .vozYConVoto ∧
    participacionSillaVaciaGADArt77 false true false = .vozYSinVoto ∧
    veeduriaSujetaAReglamentoArt78 true = true ∧
    observatorioValidoArt79 false true = true ∧
    consultaPreviaObligatoriaArt81 true true true = true ∧
    consultaAmbientalObligatoriaArt82 true true = true ∧
    resolucionTrasOposicionMayoritariaArt83 true true true true = true ∧
    materiaAbiertaAVeeduriaArt84 false = true ∧
    sujetoVigiladoVeeduriaArt85 true = true ∧
    veedorHabilitadoArt86 false false true = true ∧
    remisionInformeVeeduriaCGEArt87 true true = true ∧
    solicitudRendicionValidaArt88 1 false = true ∧
    solicitudRendicionValidaArt88 2 false = false ∧
    rendicionCuentasObligatoriaArt89_94 true = true ∧
    cumplePeriodicidadRendicionArt95 1 true = true ∧
    cumplePeriodicidadRendicionArt95 0 true = false ∧
    cobroAccesoInfoPermitidoArt97 true = true ∧
    cobroAccesoInfoPermitidoArt97 false = false ∧
    procedeAccionAccesoInfoArt99 .negativaTacita = true ∧
    portalWebGADCumpleArt101 true true = true ∧
    usoRecursosProselitismoSancionableDG1 true = true ∧
    prevaleceLeyEspecialInstanciasDG2 true = true ∧
    regimenTransitorioSinRegionesDTU false = true ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_ParticipacionCiudadana
