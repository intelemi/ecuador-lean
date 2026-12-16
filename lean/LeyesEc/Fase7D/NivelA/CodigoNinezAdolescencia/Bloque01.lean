import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoNinezAdolescencia.Bloque01

Formalización granular integral de las 105 unidades del Bloque01 del
**Código de la Niñez y Adolescencia** (`codigo-de-la-ninez-y-adolescencia`,
Arts. 3–104, excluyendo el núcleo artesanal `art-1`, `art-2`, `art-4`, `art-11`, `art-82`):
- Principios fundamentales: supletoriedad favorable (Art. 3), presunción de edad pro-minoría
  (Art. 5), igualdad y no discriminación (Art. 6), interculturalidad (Art. 7), psicoeducación
  (Art. 8), prioridad absoluta y menores de 6 años (Art. 12), ejercicio progresivo (Art. 13),
  estándar abierto de interés superior del niño (Art. 14), irrenunciabilidad (Art. 16),
  denuncia obligatoria en 48 horas (Art. 17) y responsabilidad civil acumulable (Art. 19)
- Derechos de supervivencia y desarrollo: vida desde concepción (Art. 20), relaciones parentales
  y familia biológica (Arts. 21–22), sustitución de privación de libertad hasta 90 días postparto
  (Art. 23), lactancia y peso neonatal <2500g (Arts. 24–25), salud y prohibición de venta de
  sustancias/armas (Arts. 27–30-1), identidad e inscripción (Arts. 33–36), educación inicial 0–5
  y básica obligatoria hasta 10mo año (Arts. 37–42), información y entornos digitales seguros
  (Arts. 45–47-2), recreación y espectáculos (Arts. 48–49)
- Derechos de protección, participación y capacidad: integridad y libertad (Arts. 50–51),
  consentimiento de imagen desde los 15 años (Art. 52), privacidad y reserva penal juvenil
  (Arts. 53–54), discapacidad, PPL, desastres/reclutamiento, refugio (Arts. 55–58), libertades
  y consulta (Arts. 59–63), capacidad jurídica especial <15 / ≥15 años y tope de 2000 USD
  (Art. 65) y responsabilidad civil sobre peculio (Art. 66)
- Protección contra maltrato, abuso, explotación, tráfico, pérdida y reclutamiento/uso/utilización
  (Arts. 67–73, 75–80): denuncia profesional en 24h (Art. 72) y medidas de emergencia en 72h (Art. 79)
- Protección contra explotación laboral (Arts. 81, 84–95): jornada máx. 6h/día y 5d/semana
  (Art. 84), prácticas ancestrales (Art. 86), 7 labores prohibidas (Art. 87), registro en 30 días
  (Art. 88), aprendizaje máx. 24m artesanal / 6m industrial y ≥80 % remuneración (Art. 90),
  permiso cuenta propia ≥15 años (Art. 93) y multas 50–300 / 200–1000 USD (Art. 95)
- De la familia y deberes filiales (Arts. 96–104): familia biológica hasta 4to grado y adopción
  (Art. 98), igualdad filial y corresponsabilidad (Arts. 99–100), 9 deberes parentales (Art. 102)
  y deberes de hijos/reinserción (Art. 103).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoNinezAdolescencia.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-de-la-ninez-y-adolescencia"
def codigoPadre : String := "CodigoNinezAdolescencia"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-3", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-12"
  , "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20"
  , "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28"
  , "art-29", "art-30", "art-30-1", "art-31", "art-32", "art-33", "art-34", "art-35"
  , "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43"
  , "art-44", "art-45", "art-46", "art-47", "art-47-1", "art-47-2", "art-48", "art-49"
  , "art-50", "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57"
  , "art-58", "art-59", "art-60", "art-61", "art-62", "art-63", "art-64", "art-65"
  , "art-66", "art-67", "art-67-1", "art-68", "art-69", "art-70", "art-71", "art-72"
  , "art-73", "art-74", "art-74-1", "art-74-2", "art-75", "art-76", "art-77", "art-78"
  , "art-79", "art-80", "art-81", "art-83", "art-84", "art-85", "art-86", "art-87"
  , "art-88", "art-89", "art-90", "art-91", "art-92", "art-93", "art-94", "art-95"
  , "art-96", "art-97", "art-98", "art-99", "art-100", "art-101", "art-102", "art-103"
  , "art-104"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive CategoriaEdadPresuntaArt5 where
  | ninoONina
  | adolescente
  | mayorDeEdad
  deriving DecidableEq, Repr, BEq

inductive RegimenUnidadEducativaArt8 where
  | publica
  | privada
  | fiscomisional
  deriving DecidableEq, Repr, BEq

inductive ProductoProhibidoVentaNNAArt27 where
  | estupefacienteOPsicotropico
  | bebidaAlcoholica
  | pegamentoIndustrial
  | tabaco
  | armaDeFuego
  | explosivo
  deriving DecidableEq, Repr, BEq

inductive ModalidadInscripcionIdentidadArt36 where
  | ambosProgenitoresConocidos
  | unProgenitorConocido
  | ambosProgenitoresDesconocidos
  | nombrePropioIdiomaIndigena
  deriving DecidableEq, Repr, BEq

inductive SancionEscolarProhibidaArt41 where
  | sancionCorporal
  | sancionPsicologicaAtentatoria
  | sancionColectiva
  | exclusionPorCondicionPadresOEmbarazo
  deriving DecidableEq, Repr, BEq

inductive ConductaInstrumentalizacionDelictivaArt67_1 where
  | reclutamiento
  | uso
  | utilizacion
  deriving DecidableEq, Repr, BEq

inductive ModalidadMaltratoArt67 where
  | fisico
  | psicologico
  | sexual
  | tratoNegligenteOMendicidad
  | institucional
  deriving DecidableEq, Repr, BEq

inductive ModalidadExplotacionSexualArt69 where
  | prostitucionInfantil
  | pornografiaInfantil
  deriving DecidableEq, Repr, BEq

inductive ConductaRiesgoProtegidaArt78 where
  | consumoAlcoholTabacoEstupefacientes
  | produccionComercializacionPublicidad
  | usoArmasExplosivos
  | exposicionPublicaDiscapacidadLucrativa
  | induccionJuegosAzar
  deriving DecidableEq, Repr, BEq

inductive MedidaProteccionEspecialArt79 where
  | allanamientoJudicial
  | custodiaFamiliarOAcogimiento
  | insercionProgramaProteccion
  | boletaAuxilio
  | amonestacionAgresor
  | programaEspecializadoAgresor
  | salidaAgresorVivienda
  | prohibicionAcercamiento
  | prohibicionAmenazas
  | suspensionFuncionesAgresor
  | suspensionEntidadMaltratoInstitucional
  | talleresFormativosPersonal
  | seguimientoTrabajoSocial
  deriving DecidableEq, Repr, BEq

inductive ActividadLaboralPeligrosaArt87 where
  | minasBasuralesCamalesCanteras
  | sustanciasExplosivasToxicasONocivas
  | prostibulosAzarAlcohol
  | maquinariaPeligrosaORuidoExcesivo
  | agravarDiscapacidad
  | prohibidaTratadosOLeyes
  | hogarConAntecedenteAbusoOMaltrato
  deriving DecidableEq, Repr, BEq

inductive ModalidadAprendizajeArt90 where
  | artesanal
  | industrialUOtro
  deriving DecidableEq, Repr, BEq

inductive MedidaProteccionLaboralArt94 where
  | separacionActividadLaboral
  | insercionProgramaProteccion
  | separacionTemporalMedioFamiliar
  deriving DecidableEq, Repr, BEq

inductive SujetoInfractorLaboralArt95 where
  | progenitorOResponsableCuidado
  | empleadorOBeneficiario
  deriving DecidableEq, Repr, BEq

inductive DeberParentalEspecificoArt102 where
  | requerimientosMaterialesYPsicologicos
  | educacionBasicaYMedia
  | valoresDignidadYDemocracia
  | concienciaYDefensaDerechos
  | formacionCultural
  | participacionVidaFamiliar
  | actividadesRecreativas
  | medidasPreventivasCompatibles
  | demasObligacionesLegales
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 3 CONA: aplicación supletoria de otras normas internas solo si no contradicen los principios
    del Código y resultan más favorables para los derechos de NNA. -/
def normaSupletoriaAplicableArt3
    (previstaExpresamenteEnCONA contradicePrincipiosCONA esMasFavorable : Bool) : Bool :=
  !previstaExpresamenteEnCONA && !contradicePrincipiosCONA && esMasFavorable

/-- Art. 5 CONA: en caso de duda sobre la edad, se presume niño o niña antes que adolescente (< `12`)
    y adolescente antes que mayor de `18` años. -/
def edadLimiteNinoPresuntaArt5 : Nat := 12
def edadMayoriaCONAArt5 : Nat := 18

def presuncionEdadEnDudaArt5
    (existeDudaEntreNinoYAdolescente existeDudaEntreAdolescenteYMayor : Bool)
    (edadEstimada : Nat) : CategoriaEdadPresuntaArt5 :=
  if existeDudaEntreNinoYAdolescente then .ninoONina
  else if existeDudaEntreAdolescenteYMayor then .adolescente
  else if edadEstimada < edadLimiteNinoPresuntaArt5 then .ninoONina
  else if edadEstimada < edadMayoriaCONAArt5 then .adolescente
  else .mayorDeEdad

/-- Art. 6 CONA: igualdad y prohibición de toda discriminación por condición propia o de progenitores/familiares. -/
def tratoIgualitarioValidoArt6
    (diferenciaPorCondicionPersonal diferenciaPorCondicionFamiliar : Bool) : Bool :=
  !diferenciaPorCondicionPersonal && !diferenciaPorCondicionFamiliar

/-- Art. 7 CONA: derecho a prácticas culturales indígenas y afroecuatorianas siempre que no conculquen
    los derechos de niños, niñas y adolescentes. -/
def practicaCulturalPermitidaArt7 (practicaConculcaDerechosNNA : Bool) : Bool :=
  !practicaConculcaDerechosNNA

/-- Art. 8 CONA: incorporación obligatoria de la materia "Psicoeducación" en la malla curricular de
    unidades educativas públicas, privadas y fiscomisionales. -/
def garantiaPsicoeducacionCumplidaArt8
    (regimen : RegimenUnidadEducativaArt8) (incorporaPsicoeducacionEnMalla : Bool) : Bool :=
  let _ := regimen
  incorporaPsicoeducacionEnMalla

/-- Art. 12 CONA: prioridad absoluta a NNA, prioridad especial a menores de `6` años y prevalencia de
    los derechos de NNA en caso de conflicto. -/
def edadPrioridadEspecialAniosArt12 : Anios := ⟨6⟩

def tienePrioridadEspecialPrimeraInfanciaArt12 (edad : Anios) : Bool :=
  decide (edad.valor < edadPrioridadEspecialAniosArt12.valor)

def prevaleceDerechoNNAEnConflictoArt12 (esDerechoNNA : Bool) : Bool :=
  esDerechoNNA

/-- Art. 13 CONA: ejercicio progresivo y prohibición de restricciones no contempladas expresamente en el Código. -/
def restriccionDerechoNNAPermitidaArt13
    (expresamenteContempladaEnCONA respetaDesarrolloYMadurez : Bool) : Bool :=
  expresamenteContempladaEnCONA && respetaDesarrolloYMadurez

-- Art. 14 CONA se clasifica directamente como `.estandar_abierto` en `clasificacionBloque`.

/-- Art. 15 CONA: NNA extranjeros bajo jurisdicción ecuatoriana gozan de iguales derechos salvo
    limitaciones establecidas en la Constitución y las leyes. -/
def goceDerechosNNAExtranjeroArt15
    (bajoJurisdiccionEcuador limitacionConstitucionalOLegalExpresa : Bool) : Bool :=
  bajoJurisdiccionEcuador && !limitacionConstitucionalOLegalExpresa

/-- Art. 16 CONA: irrenunciabilidad e intransigibilidad de derechos y garantías, salvo excepción legal expresa. -/
def transaccionORenunciaDerechoNNAPermitidaArt16 (excepcionExpresaLey : Bool) : Bool :=
  excepcionExpresaLey

/-- Art. 17 CONA: obligación de toda persona o autoridad de denunciar la violación de un derecho de NNA
    en un plazo máximo de `48` horas. -/
def plazoDenunciaViolacionHorasArt17 : Horas := ⟨48⟩

def denunciaViolacionEnPlazoArt17 (horasDesdeConocimiento : Horas) : Bool :=
  decide (horasDesdeConocimiento.valor ≤ plazoDenunciaViolacionHorasArt17.valor)

/-- Art. 19 CONA: la sanción legal por violación de derechos no excluye la reparación civil correspondiente. -/
def acumulacionSancionYReparacionCivilArt19
    (impuestaSancionLegal correspondeReparacionCivil : Bool) : Bool :=
  impuestaSancionLegal && correspondeReparacionCivil

/-- Art. 20 CONA: protección de vida desde concepción, prohibición de experimentos peligrosos y autorización
    regulada de investigaciones en salud conforme a normativa sanitaria y estándares éticos. -/
def investigacionSaludNNAPermitidaArt20
    (poneEnPeligroVidaOIntegridad cumpleNormativaSanitariaYEstandaresEticos : Bool) : Bool :=
  !poneEnPeligroVidaOIntegridad && cumpleNormativaSanitariaYEstandaresEticos

/-- Art. 21 CONA: derecho a relación afectiva permanente con ambos progenitores sin privación por escasez
    económica, salvo que la convivencia afecte derechos y garantías. -/
def relacionParentalGarantizadaArt21
    (afectaDerechosYGarantiasNNA : Bool) : Bool :=
  !afectaDerechosYGarantiasNNA

/-- Art. 22 CONA: prioridad de familia biológica; acogimiento o privación de libertad solo como medida
    última y excepcional cuando la permanencia sea imposible o contraria al interés superior. -/
def medidaSeparacionFamiliarAdmisibleArt22
    (permanenciaBiologicaImposibleOContraria esUltimaMedidaExcepcional : Bool) : Bool :=
  permanenciaBiologicaImposibleOContraria && esUltimaMedidaExcepcional

/-- Art. 23 CONA: sustitución obligatoria de penas/medidas privativas de libertad a mujer embarazada
    hasta `90` días después del parto, ampliable por hijo con discapacidad grave calificada. -/
def plazoSustitucionPostpartoDiasArt23 : Dias := ⟨90⟩

def sustitucionPrivacionLibertadEmbarazadaArt23
    (estaEmbarazada diasPostparto : Dias) (esEmbarazoOEnPostparto hijoConDiscapacidadGraveCalificada : Bool) : Bool :=
  let _ := estaEmbarazada
  esEmbarazoOEnPostparto &&
  (hijoConDiscapacidadGraveCalificada || decide (diasPostparto.valor ≤ plazoSustitucionPostpartoDiasArt23.valor))

/-- Art. 24 CONA: obligación de establecimientos de salud públicos y privados de desarrollar programas de
    estimulación de la lactancia materna. -/
def establecimientoCumpleLactanciaArt24
    (esEstablecimientoSalud desarrollaProgramaLactancia : Bool) : Bool :=
  !esEstablecimientoSalud || desarrollaProgramaLactancia

/-- Art. 25 CONA: atención especial prioritaria en embarazo y parto a madres adolescentes y recién
    nacidos con peso inferior a `2500` gramos. -/
def pesoUmbralAtencionNeonatalGramosArt25 : Nat := 2500

def requiereAtencionEspecialNeonatalArt25
    (esMadreAdolescente : Bool) (pesoRecienNacidoGramos : Nat) : Bool :=
  esMadreAdolescente || decide (pesoRecienNacidoGramos < pesoUmbralAtencionNeonatalGramosArt25)

/-- Art. 26 CONA: garantía de ayudas técnicas y eliminación de barreras arquitectónicas para NNA con discapacidad. -/
def garantiaVidaDignaDiscapacidadArt26
    (tieneDiscapacidad proveeAyudasTecnicas eliminaBarrerasArquitectonicas : Bool) : Bool :=
  !tieneDiscapacidad || (proveeAyudasTecnicas && eliminaBarrerasArquitectonicas)

/-- Art. 27 CONA: gratuidad de salud pública, interrupción voluntaria en violación y prohibición absoluta
    de venta a NNA de estupefacientes, alcohol, pegamentos, tabaco, armas y explosivos. -/
def ventaProductoANNAPermitidaArt27
    (producto : ProductoProhibidoVentaNNAArt27) (compradorEsMenorDe18 : Bool) : Bool :=
  let _ := producto
  !compradorEsMenorDe18

/-- Art. 29 CONA: deber de progenitores/cuidadores de brindar atención de salud y cumplir prescripciones médicas. -/
def cumpleDeberCuidadoSaludArt29
    (brindaAtencionAlAlcance cumplePrescripcionesYControles : Bool) : Bool :=
  brindaAtencionAlAlcance && cumplePrescripcionesYControles

/-- Art. 30 CONA: atención de emergencia sin pago anticipado ni excusa, identificación dactilar/plantar y
    fomento de lactancia materna por al menos `1` año de vida. -/
def aniosMinimosLactanciaFomentadaArt30 : Anios := ⟨1⟩

def atencionEstablecimientoSaludValidaArt30
    (exigePagoAnticipadoOGarantia registroHuellaMadreYRecienNacido : Bool)
    (aniosLactanciaFomentada : Anios) : Bool :=
  !exigePagoAnticipadoOGarantia &&
  registroHuellaMadreYRecienNacido &&
  decide (aniosLactanciaFomentada.valor ≥ aniosMinimosLactanciaFomentadaArt30.valor)

/-- Art. 30.1 CONA: garantía estatal de reinserción educativa, familiar, comunitaria y social tras concluir
    procesos de intervención, atención o tratamiento. -/
def garantiaReinsercionPostTratamientoArt30_1
    (concluyoIntervencion garantizoReinsercionIntegral : Bool) : Bool :=
  !concluyoIntervencion || garantizoReinsercionIntegral

/-- Art. 33 CONA: preservación de identidad (nombre, nacionalidad, familia) y prohibición de alteración o sustitución. -/
def actoRespetaIdentidadNNAArt33 (alteraSustituyeOPrivaIdentidad : Bool) : Bool :=
  !alteraSustituyeOPrivaIdentidad

/-- Art. 34 CONA: derecho a identidad cultural, espiritual, religiosa, lingüística, política y social. -/
def actoRespetaIdentidadCulturalArt34 (sustituyeAlteraODisminuyeValores : Bool) : Bool :=
  !sustituyeAlteraODisminuyeValores

/-- Art. 35 CONA: inscripción inmediata tras nacimiento con apellidos paterno y materno y gratuidad del servicio. -/
def inscripcionNacimientoValidaArt35
    (inscripcionInmediata servicioGratuito : Bool) : Bool :=
  inscripcionInmediata && servicioGratuito

/-- Art. 36 CONA: modalidades de inscripción de identidad, restablecimiento gratuito y obligación de inscribir
    nombres propios en idiomas indígenas sin limitación u objeción. -/
def inscripcionIdentidadValidaArt36
    (mod : ModalidadInscripcionIdentidadArt36)
    (admiteNombreSinObjecion restableceSinCosto : Bool) : Bool :=
  match mod with
  | .nombrePropioIdiomaIndigena => admiteNombreSinObjecion && restableceSinCosto
  | .ambosProgenitoresConocidos | .unProgenitorConocido | .ambosProgenitoresDesconocidos => restableceSinCosto

/-- Art. 37 CONA: educación inicial de `0` a `5` años, educación básica obligatoria hasta `10`mo año,
    gratuidad pública hasta bachillerato y materia Psicoeducación. -/
def edadMinEducacionInicialAniosArt37 : Anios := ⟨0⟩
def edadMaxEducacionInicialAniosArt37 : Anios := ⟨5⟩
def aniosObligatoriosEducacionBasicaArt37 : Nat := 10

def enRangoEducacionInicialArt37 (edad : Anios) : Bool :=
  decide (edad.valor ≥ edadMinEducacionInicialAniosArt37.valor && edad.valor ≤ edadMaxEducacionInicialAniosArt37.valor)

def educacionPublicaCumpleArt37
    (aniosBasicaGarantizados : Nat) (esLaicaYGratuita incorporaPsicoeducacion : Bool) : Bool :=
  decide (aniosBasicaGarantizados ≥ aniosObligatoriosEducacionBasicaArt37) &&
  esLaicaYGratuita &&
  incorporaPsicoeducacion

/-- Art. 39 CONA: derechos y deberes educativos de progenitores (matrícula, control de asistencia y denuncia). -/
def progenitorCumpleDeberEducativoArt39
    (matriculadoEnPlantel controlaAsistencia vigilaYDenunciaViolaciones : Bool) : Bool :=
  matriculadoEnPlantel && controlaAsistencia && vigilaYDenunciaViolaciones

/-- Art. 40 CONA: práctica docente y disciplina escolar excluyen todo abuso, maltrato y castigo cruel o degradante. -/
def disciplinaDocentePermitidaArt40 (implicaAbusoMaltratoOCastigoDegradante : Bool) : Bool :=
  !implicaAbusoMaltratoOCastigoDegradante

/-- Art. 41 CONA: prohibición de sanciones corporales, psicológicas, colectivas o exclusión por embarazo/padres,
    garantía de defensa y aviso al Agente Fiscal ante atentado sexual. -/
def sancionEscolarPermitidaArt41
    (sancionProhibida : Option SancionEscolarProhibidaArt41)
    (garantizaDefensa casoAtentadoSexualPuestoEnFiscalia : Bool) : Bool :=
  sancionProhibida.isNone && garantizaDefensa && casoAtentadoSexualPuestoEnFiscalia

/-- Art. 42 CONA: inclusión obligatoria de NNA con discapacidad en unidades educativas con apoyos y adaptaciones. -/
def unidadEducativaCumpleInclusionArt42
    (admiteAlEstudiante creaApoyosYAdaptaciones : Bool) : Bool :=
  admiteAlEstudiante && creaApoyosYAdaptaciones

/-- Art. 43 CONA: acceso a espectáculos públicos calificados como adecuados para la edad por autoridad competente. -/
def accesoEspectaculoCulturalPermitidoArt43 (calificadoAdecuadoParaEdad : Bool) : Bool :=
  calificadoAdecuadoParaEdad

/-- Art. 44 CONA: respeto a cosmovisión indígena/afroecuatoriana y coordinación con sus entidades en atención. -/
def programaAtencionInterculturalValidoArt44
    (respetaCosmovisionYConocimientos coordinaConEntidadesDelPueblo : Bool) : Bool :=
  respetaCosmovisionYConocimientos && coordinaConEntidadesDelPueblo

/-- Art. 45 CONA: libertad de buscar información y usar medios con límites legales y de patria potestad. -/
def accesoInformacionNNAPermitidoArt45
    (prohibidoPorLey restringidoPorPatriaPotestad : Bool) : Bool :=
  !prohibidoPorLey && !restringidoPorPatriaPotestad

/-- Art. 46 CONA: prohibición de publicaciones/videos/envoltorios con contenido inadecuado y difusión en franja familiar. -/
def difusionPublicacionEnFranjaValidaArt46
    (contieneMaterialInadecuadoNNA enFranjaFamiliarOProductoInfantil : Bool) : Bool :=
  !(contieneMaterialInadecuadoNNA && enFranjaFamiliarOProductoInfantil)

/-- Art. 47 CONA: aptitud del contenido audiovisual (sin violencia/miedo/pornografía) y anuncio previo de edad. -/
def contenidoAudiovisualAptoNNAArt47
    (incitaViolenciaMiedoOPornografia anunciaClasificacionEdad : Bool) : Bool :=
  !incitaViolenciaMiedoOPornografia && anunciaClasificacionEdad

/-- Art. 47.1 CONA: bloqueo temporal de IP, dominios o URL que promuevan reclutamiento, uso o utilización de NNA. -/
def procedeBloqueoDigitalPreventivoArt47_1 (difundeReclutamientoUsoOUtilizacionNNA : Bool) : Bool :=
  difundeReclutamientoUsoOUtilizacionNNA

/-- Art. 47.2 CONA: supervisión parental en entornos digitales según desarrollo/madurez y medidas de protección. -/
def activaProteccionPorRiesgoDigitalArt47_2
    (incumpleSupervisionParental generaAmenazaOVulneracion : Bool) : Bool :=
  incumpleSupervisionParental && generaAmenazaOVulneracion

/-- Art. 48 CONA: obligatoriedad de áreas deportivas, recreativas, artísticas y culturales con presupuesto en planteles. -/
def plantelCumpleInfraestructuraRecreativaArt48
    (cuentaAreasDeportivasYCulturales destinaPresupuestoSuficiente : Bool) : Bool :=
  cuentaAreasDeportivasYCulturales && destinaPresupuestoSuficiente

/-- Art. 49 CONA: prohibición de ingreso a espectáculos inconvenientes, exoneración tributaria si exclusivos para
    establecimientos de protección y admisión gratuita obligatoria de NNA en protección. -/
def espectaculoPublicoCumpleCONAArt49
    (calificadoInconvenienteParaEdad permiteIngresoNNA exclusivoProteccion admiteGratisEstablecimientos : Bool) : Bool :=
  !(calificadoInconvenienteParaEdad && permiteIngresoNNA) &&
  (!exclusivoProteccion || admiteGratisEstablecimientos)

/-- Art. 50 CONA: integridad personal integral (física, psíquica, moral, sexual, cultural, afectiva) y
    prohibición absoluta de tortura, trato cruel, violencia o explotación. -/
def actoRespetaIntegridadNNAArt50 (implicaTorturaViolenciaOExplotacion : Bool) : Bool :=
  !implicaTorturaViolenciaOExplotacion

/-- Art. 51 CONA: libertad limitada solo por ley y respeto a dignidad, honra, reputación e imagen propia. -/
def respetoLibertadYDignidadNNAArt51
    (restriccionPrevistaEnLey tratoDeCalidezYBuenTrato : Bool) : Bool :=
  restriccionPrevistaEnLey && tratoDeCalidezYBuenTrato

/-- Art. 52 CONA: prohibición de imagen de víctimas/acusados o uso pornográfico/proselitista, y umbral de `15` años
    para autorización expresa propia vs. representante legal sin lesión de derechos. -/
def edadConsentimientoImagenAniosArt52 : Anios := ⟨15⟩

def usoPublicoImagenNNAPermitidoArt52
    (edad : Anios) (casoProhibidoPorArt52 autorizacionExpresaAdolescente autorizacionRepresentanteSinLesion : Bool) : Bool :=
  if casoProhibidoPorArt52 then false
  else if edad.valor ≥ edadConsentimientoImagenAniosArt52.valor then autorizacionExpresaAdolescente
  else autorizacionRepresentanteSinLesion

/-- Art. 53 CONA: inviolabilidad de domicilio, correspondencia y comunicaciones, prohibiéndose injerencia
    arbitraria o ilegal, sin perjuicio de la natural vigilancia de padres y maestros. -/
def injerenciaPrivacidadNNAJustificadaArt53
    (esVigilanciaNaturalPadresOMaestros esLegalYNoArbitraria : Bool) : Bool :=
  esVigilanciaNaturalPadresOMaestros || esLegalYNoArbitraria

/-- Art. 54 CONA: reserva de antecedentes policiales/judiciales e información procesal de adolescentes,
    salvo autorización judicial en resolución motivada. -/
def publicacionAntecedentesAdolescentePermitidaArt54
    (autorizadaPorJuezEnResolucionMotivada : Bool) : Bool :=
  autorizadaPorJuezEnResolucionMotivada

/-- Art. 55 CONA: gratuidad de servicios de estimulación temprana, rehabilitación y capacitación para NNA
    con discapacidad cuyos progenitores no puedan pagarlos. -/
def gratuidadServiciosDiscapacidadAplicaArt55
    (tieneDiscapacidadONecesidadEspecial progenitoresSinCapacidadPago : Bool) : Bool :=
  tieneDiscapacidadONecesidadEspecial && progenitoresSinCapacidadPago

/-- Art. 56 CONA: atención y protección especial fuera de centros de rehabilitación para hijos de personas privadas de libertad. -/
def atencionExternaHijosPPLValidaArt56
    (progenitorPrivadoLibertad atencionFueraCentroRehabilitacion : Bool) : Bool :=
  !progenitorPrivadoLibertad || atencionFueraCentroRehabilitacion

/-- Art. 57 CONA: prohibición absoluta de reclutamiento, uso o utilización directa o indirecta de NNA en
    hostilidades armadas o delincuencia organizada. -/
def prohibicionReclutamientoNNAArt57 (implicaReclutamientoUsoOUtilizacion : Bool) : Bool :=
  !implicaReclutamientoUsoOUtilizacion

/-- Art. 58 CONA: protección humanitaria y asistencia a NNA solicitantes o beneficiarios de estatuto de refugiado. -/
def procedeAsistenciaRefugiadoNNAArt58 (solicitaOTieneEstatutoRefugiado : Bool) : Bool :=
  solicitaOTieneEstatutoRefugiado

/-- Art. 59 CONA: libertad de expresión de NNA salvo restricciones establecidas por ley para proteger seguridad,
    orden público, salud, moral pública o derechos de terceros. -/
def restriccionExpresionNNALegitimaArt59
    (previstaEnLey finalidadOrdenSaludMoralODerechosTerceros : Bool) : Bool :=
  previstaEnLey && finalidadOrdenSaludMoralODerechosTerceros

/-- Art. 60 CONA: derecho de NNA a ser consultados según edad y madurez y prohibición absoluta de coerción o presión. -/
def consultaNNACumpleGarantiaArt60
    (fueConsultadoSinPresionNiCoercion opinionTomadaSegunEdadYMadurez : Bool) : Bool :=
  fueConsultadoSinPresionNiCoercion && opinionTomadaSegunEdadYMadurez

/-- Art. 61 CONA: libertades de pensamiento, conciencia y religión con límites legales necesarios y orientación parental. -/
def limiteConcienciaReligionValidoArt61 (previstoEnLey necesarioParaSeguridadODerechos : Bool) : Bool :=
  previstoEnLey && necesarioParaSeguridadODerechos

/-- Art. 62 CONA: derecho a reunirse pública y pacíficamente para promoción, defensa y ejercicio de derechos. -/
def reunionNNAPermitidaArt62 (esPublicaYPacifica : Bool) : Bool :=
  esPublicaYPacifica

/-- Art. 63 CONA: derecho a asociarse libremente con fines lícitos y de adolescentes a constituir asociaciones
    sin fines de lucro; prohibición de restricción no prevista expresamente en la ley. -/
def asociacionNNAPermitidaArt63
    (finesLicitos restriccionExpresaEnLey : Bool) : Bool :=
  finesLicitos && !restriccionExpresaEnLey

/-- Art. 65 CONA: capacidad jurídica especial: <`15` años nulidad relativa salvo excepción legal; ≥`15` años
    capacidad laboral; actos asociativos válidos hasta `2000` USD. -/
def edadCapacidadLaboralYAsociativaAniosArt65 : Anios := ⟨15⟩
def topeCuantiaActoAsociativoUSDArt65 : DolaresUSD := ⟨2000⟩

def capacidadActoJuridicoNNAArt65
    (edad : Anios) (esContratoTrabajo esActoAsociativoRepresentado : Bool)
    (cuantia : DolaresUSD) (excepcionLegalValidez : Bool) : Bool :=
  if esActoAsociativoRepresentado then
    decide (cuantia.valor ≤ topeCuantiaActoAsociativoUSDArt65.valor)
  else if esContratoTrabajo then
    decide (edad.valor ≥ edadCapacidadLaboralYAsociativaAniosArt65.valor)
  else
    decide (edad.valor ≥ edadCapacidadLaboralYAsociativaAniosArt65.valor) || excepcionLegalValidez

/-- Art. 66 CONA: exención de responsabilidad jurídica de niños/niñas (responden progenitores/guardadores);
    adolescentes responden civilmente sobre peculio profesional/industrial o bienes de asociación que representen. -/
def ejecucionResponsabilidadCivilNNAArt66
    (esAdolescente sobrePeculioOBienesAsociacion : Bool) : Bool :=
  !esAdolescente || sobrePeculioOBienesAsociacion

/-- Art. 67 CONA: calificación legal de modalidades de maltrato e inclusión de responsabilidad institucional. -/
def configuraMaltratoYResponsabilidadArt67
    (modalidad : ModalidadMaltratoArt67) (danoOAmenazaIntegridad autorEsServidorPublicoOPrivado : Bool) : Bool :=
  match modalidad with
  | .institucional => danoOAmenazaIntegridad && autorEsServidorPublicoOPrivado
  | _ => danoOAmenazaIntegridad

/-- Art. 67.1 CONA: invalidez absoluta de todo supuesto consentimiento de NNA en reclutamiento, uso o utilización. -/
def consentimientoInstrumentalizacionValidoArt67_1
    (conducta : ConductaInstrumentalizacionDelictivaArt67_1) (alegaConsentimientoNNA : Bool) : Bool :=
  let _ := conducta
  let _ := alegaConsentimientoNNA
  false

/-- Art. 68 CONA: abuso sexual (aun con aparente consentimiento) y obligación de poner en conocimiento del Fiscal. -/
def constituyeAbusoSexualYNotificaFiscalArt68
    (contactoOSugerenciaSexual aparenteConsentimientoNNA puestoEnConocimientoFiscal : Bool) : Bool :=
  let _ := aparenteConsentimientoNNA
  !contactoOSugerenciaSexual || puestoEnConocimientoFiscal

/-- Art. 69 CONA: definición legal de explotación sexual (prostitución infantil y pornografía infantil). -/
def esExplotacionSexualCONAArt69
    (modalidad : ModalidadExplotacionSexualArt69) (involucraMenorDe18 : Bool) : Bool :=
  let _ := modalidad
  involucraMenorDe18

/-- Art. 70 CONA: definición de tráfico de NNA (sustracción, traslado o retención ilícita aun con consentimiento fraudulento). -/
def configuraTraficoNNAArt70
    (sustraccionTrasladoORetencion finalidadIlicita : Bool) : Bool :=
  sustraccionTrasladoORetencion && finalidadIlicita

/-- Art. 71 CONA: definición legal de pérdida de NNA (ausencia del hogar o plantel sin conocimiento de responsables). -/
def configuraPerdidaNNAArt71
    (ausenciaHogarOPlantel sinConocimientoResponsables : Bool) : Bool :=
  ausenciaHogarOPlantel && sinConocimientoResponsables

/-- Art. 72 CONA: deber de denuncia de profesionales u oficios dentro de las `24` horas siguientes al conocimiento. -/
def plazoDenunciaProfesionalHorasArt72 : Horas := ⟨24⟩

def denunciaProfesionalEnPlazoArt72 (horasDesdeConocimiento : Horas) : Bool :=
  decide (horasDesdeConocimiento.valor ≤ plazoDenunciaProfesionalHorasArt72.valor)

/-- Art. 73 CONA: deber de intervención inmediata ante flagrancia y requerimiento a autoridad competente. -/
def procedeIntervencionFlagranciaNNAArt73 (esCasoFlagrante : Bool) : Bool :=
  esCasoFlagrante

/-- Art. 75 CONA: obligación de toda institución pública o privada de excluir maltrato y abuso en sus prácticas. -/
def practicaInstitucionalValidaArt75 (excluyeTodoMaltratoYAbuso : Bool) : Bool :=
  excluyeTodoMaltratoYAbuso

/-- Art. 76 CONA: inadmisibilidad de alegar métodos formativos o prácticas culturales tradicionales como justificación o atenuante. -/
def eximenteOAtenuanteCulturalAdmisibleArt76 (alegaMetodoFormativoOCultural : Bool) : Bool :=
  !alegaMetodoFormativoOCultural

/-- Art. 77 CONA: prohibición de traslado o retención violando patria potestad, visitas o autorización de salida del país. -/
def trasladoORetencionNNALicitoArt77
    (respetaPatriaPotestadVisitasYAutorizacionSalida : Bool) : Bool :=
  respetaPatriaPotestadVisitasYAutorizacionSalida

/-- Art. 78 CONA: protección integral contra alcohol/drogas, armas/explosivos, explotación pública de discapacidad y juegos de azar. -/
def actividadProtegidaContraRiesgoArt78
    (riesgo : ConductaRiesgoProtegidaArt78) (exponeONoProtegeAlNNA : Bool) : Bool :=
  let _ := riesgo
  !exponeONoProtegeAlNNA

/-- Art. 79 CONA: medidas especiales de protección (`allanamientoJudicial` exclusivo de Juez) y ejecución provisional
    de emergencia de medidas `2`–`9`, `12` y `13` con aviso a autoridad competente en máximo `72` horas. -/
def plazoComunicacionMedidaEmergenciaHorasArt79 : Horas := ⟨72⟩

def medidaProteccionEjecutadaValidamenteArt79
    (medida : MedidaProteccionEspecialArt79) (decretadaPorJuezNNA esEmergenciaEntidadAutorizada : Bool)
    (horasAvisoAutoridad : Horas) : Bool :=
  match medida with
  | .allanamientoJudicial => decretadaPorJuezNNA
  | .suspensionFuncionesAgresor | .suspensionEntidadMaltratoInstitucional => !esEmergenciaEntidadAutorizada
  | _ =>
      if esEmergenciaEntidadAutorizada then
        decide (horasAvisoAutoridad.valor ≤ plazoComunicacionMedidaEmergenciaHorasArt79.valor)
      else true

/-- Art. 80 CONA: confidencialidad de exámenes médico-legales y prohibición de repetirlos salvo que sea imprescindible
    para tratamiento y recuperación. -/
def repeticionExamenMedicoLegalPermitidaArt80 (imprescindibleTratamientoYRecuperacion : Bool) : Bool :=
  imprescindibleTratamientoYRecuperacion

/-- Art. 81 CONA: protección contra explotación laboral, trabajo forzoso o trabajo que entorpezca la educación. -/
def actividadLaboralCompatibleProteccionArt81
    (esForzosoONocivo entorpeceEducacion : Bool) : Bool :=
  !esForzosoONocivo && !entorpeceEducacion

/-- Art. 84 CONA: jornada máxima de adolescentes trabajadores de `6` horas diarias y máximo `5` días a la semana,
    sin limitar su derecho a la educación. -/
def maxHorasDiariasTrabajoAdolescenteArt84 : Horas := ⟨6⟩
def maxDiasSemanalesTrabajoAdolescenteArt84 : Dias := ⟨5⟩

def jornadaAdolescenteValidaArt84
    (horasDiarias : Horas) (diasSemanales : Dias) (limitaDerechoEducacion : Bool) : Bool :=
  !limitaDerechoEducacion &&
  decide (horasDiarias.valor ≤ maxHorasDiariasTrabajoAdolescenteArt84.valor) &&
  decide (diasSemanales.valor ≤ maxDiasSemanalesTrabajoAdolescenteArt84.valor)

/-- Art. 85 CONA: obligación del Ministerio de Trabajo de llevar registro cantonal de adolescentes trabajadores
    y remitir información periódicamente a los concejos cantonales. -/
def registroTrabajoAdolescenteCumplidoArt85
    (registradoPorCanton remitidoAConcejoCantonal : Bool) : Bool :=
  registradoPorCanton && remitidoAConcejoCantonal

/-- Art. 86 CONA: excepción al límite de edad del Art. 82 para prácticas ancestrales formativas con 4 condiciones. -/
def practicaAncestralFormativaPermitidaArt86
    (respetaDesarrollo tareasFormativasDestrezas armoniaCultural ambitoYBeneficioComunidad : Bool) : Bool :=
  respetaDesarrollo && tareasFormativasDestrezas && armoniaCultural && ambitoYBeneficioComunidad

/-- Art. 87 CONA: prohibición absoluta de trabajo adolescente en 7 categorías de labores peligrosas, nocivas o riesgosas. -/
def trabajoAdolescentePermitidoArt87 (peligro : Option ActividadLaboralPeligrosaArt87) : Bool :=
  peligro.isNone

/-- Art. 88 CONA: contrato escrito del adolescente registrado en Municipio e Inspección en `30` días,
    y presunción legal de relación laboral por mero beneficio. -/
def plazoRegistroContratoAdolescenteDiasArt88 : Dias := ⟨30⟩

def registroContratoAdolescenteEnPlazoArt88
    (contratoEscrito registradoEnMunicipioEInspeccion : Bool) (diasDesdeCelebracion : Dias) : Bool :=
  contratoEscrito && registradoEnMunicipioEInspeccion &&
  decide (diasDesdeCelebracion.valor ≤ plazoRegistroContratoAdolescenteDiasArt88.valor)

def presumeRelacionLaboralAdolescenteArt88 (personaSeBeneficiaDelTrabajo : Bool) : Bool :=
  personaSeBeneficiaDelTrabajo

/-- Art. 89 CONA: goce pleno de derechos laborales, seguridad social y educación para adolescentes bajo dependencia. -/
def adolescenteGozaDerechosLaboralesPlenosArt89 (bajoRelacionDependencia : Bool) : Bool :=
  bajoRelacionDependencia

/-- Art. 90 CONA: contrato de aprendizaje: máximo `24` meses (`2` años) en artesanal y `6` meses en industrial/otro,
    y remuneración mínima de `80 %` (`8000` bps) de la del adulto. -/
def maxMesesAprendizajeArtesanalArt90 : Meses := ⟨24⟩
def maxMesesAprendizajeIndustrialArt90 : Meses := ⟨6⟩
def minRemuneracionAprendizBpsArt90 : PuntosBase := ⟨8000⟩

def contratoAprendizajeValidoArt90
    (mod : ModalidadAprendizajeArt90) (duracionMeses : Meses) (remuneracionPorcentajeBps : PuntosBase)
    (incluyeClausulaTransferencia : Bool) : Bool :=
  let topeMeses := match mod with
    | .artesanal => maxMesesAprendizajeArtesanalArt90.valor
    | .industrialUOtro => maxMesesAprendizajeIndustrialArt90.valor
  incluyeClausulaTransferencia &&
  decide (duracionMeses.valor ≤ topeMeses) &&
  decide (remuneracionPorcentajeBps.valor ≥ minRemuneracionAprendizBpsArt90.valor)

/-- Art. 91 CONA: servicio doméstico adolescente con iguales derechos y garantía de alimentación, educación, salud y descanso. -/
def servicioDomesticoAdolescenteValidoArt91
    (igualesDerechos garantizaAlimentacionEducacionSaludDescanso : Bool) : Bool :=
  igualesDerechos && garantizaAlimentacionEducacionSaludDescanso

/-- Art. 92 CONA: programas formativos con trabajo priorizan exigencias pedagógicas sobre objetivos productivos. -/
def programaFormativoLaboralValidoArt92
    (priorizaExigenciasPedagogicasSobreProductivas respetaEdadYDescanso : Bool) : Bool :=
  priorizaExigenciasPedagogicasSobreProductivas && respetaEdadYDescanso

/-- Art. 93 CONA: permiso municipal y carnet laboral para trabajo por cuenta propia desde los `15` años
    en actividades no perjudiciales ni prohibidas. -/
def edadMinimaCuentaPropiaAniosArt93 : Anios := ⟨15⟩

def permisoCuentaPropiaAdolescenteValidoArt93
    (edad : Anios) (actividadPerjudicialOProhibida cuentaConPermisoYCarnetMunicipal : Bool) : Bool :=
  decide (edad.valor ≥ edadMinimaCuentaPropiaAniosArt93.valor) &&
  !actividadPerjudicialOProhibida &&
  cuentaConPermisoYCarnetMunicipal

/-- Art. 94 CONA: medidas de protección ante infracciones laborales asegurando sustento diario compatible con vida digna. -/
def medidaInfraccionLaboralValidaArt94
    (medida : MedidaProteccionLaboralArt94) (aseguraSustentoDiarioVidaDigna : Bool) : Bool :=
  let _ := medida
  aseguraSustentoDiarioVidaDigna

/-- Art. 95 CONA: sanciones por trabajo prohibido: multa `50`–`300` USD (progenitores/cuidadores),
    `200`–`1000` USD (empleador/beneficiario) y clausura del establecimiento en reincidencia. -/
def minMultaProgenitorUSDArt95 : DolaresUSD := ⟨50⟩
def maxMultaProgenitorUSDArt95 : DolaresUSD := ⟨300⟩
def minMultaEmpleadorUSDArt95 : DolaresUSD := ⟨200⟩
def maxMultaEmpleadorUSDArt95 : DolaresUSD := ⟨1000⟩

def multaTrabajoProhibidoEnRangoArt95 (sujeto : SujetoInfractorLaboralArt95) (multa : DolaresUSD) : Bool :=
  match sujeto with
  | .progenitorOResponsableCuidado =>
      decide (multa.valor ≥ minMultaProgenitorUSDArt95.valor && multa.valor ≤ maxMultaProgenitorUSDArt95.valor)
  | .empleadorOBeneficiario =>
      decide (multa.valor ≥ minMultaEmpleadorUSDArt95.valor && multa.valor ≤ maxMultaEmpleadorUSDArt95.valor)

def procedeClausuraReincidenciaArt95 (esReincidencia : Bool) : Bool :=
  esReincidencia

/-- Art. 96 CONA: relaciones jurídicas familiares no patrimoniales son irrenunciables, intransferibles,
    intransmisibles e imprescriptibles, salvo casos expresos de ley. -/
def relacionFamiliarNoPatrimonialPrescriptibleArt96 (casoExpresoLey : Bool) : Bool :=
  casoExpresoLey

/-- Art. 98 CONA: familia biológica (padre, madre, descendientes, ascendientes y colaterales hasta `4`to grado
    de consanguinidad) y asimilación plena de hijos y progenitores adoptivos. -/
def maxGradoColateralFamiliaBiologicaArt98 : Nat := 4

def integraFamiliaBiologicaOAdoptivaArt98
    (esPadreMadreAscendienteODescendiente esAdoptivo : Bool) (gradoColateralConsanguinidad : Nat) : Bool :=
  esPadreMadreAscendienteODescendiente ||
  esAdoptivo ||
  decide (gradoColateralConsanguinidad ≥ 1 && gradoColateralConsanguinidad ≤ maxGradoColateralFamiliaBiologicaArt98)

/-- Art. 99 CONA: igualdad de todos los hijos y prohibición de indicar diferencias o modalidad de filiación. -/
def registroFiliacionValidoArt99 (indicaDiferenciaOExigeModalidadFiliacion : Bool) : Bool :=
  !indicaDiferenciaOExigeModalidadFiliacion

/-- Art. 100 CONA: iguales responsabilidades de padre y madre en dirección, mantenimiento, cuidado y educación. -/
def corresponsabilidadParentalIgualitariaArt100 (asumenIgualResponsabilidad : Bool) : Bool :=
  asumenIgualResponsabilidad

/-- Art. 102 CONA: deberes específicos de los progenitores frente a sus hijos. -/
def cumpleDeberParentalEspecificoArt102
    (deber : DeberParentalEspecificoArt102) (observadoPorProgenitores : Bool) : Bool :=
  let _ := deber
  observadoPorProgenitores

/-- Art. 103 CONA: prohibición de abandono del hogar sin autorización; juez ordena reinserción tras oír al NNA
    salvo imposibilidad o inconveniencia. -/
def abandonoHogarRequiereReinsercionArt103
    (abandonoSinAutorizacion juezOyoAlNNA reinsercionPosibleYConveniente : Bool) : Bool :=
  abandonoSinAutorizacion && juezOyoAlNNA && reinsercionPosibleYConveniente

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque01 (105/105 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-3", categoria := .regla_derrotable, resumen := "Supletoriedad de normas internas condicionada a no contradicción y mayor favorabilidad a derechos NNA.", funcionesAsociadas := ["normaSupletoriaAplicableArt3"] }
  , { unidadId := "art-5", categoria := .regla_determinista, resumen := "Presunción de edad pro-minoría ante duda: niño/niña antes que adolescente (<12) y adolescente antes que mayor (18).", funcionesAsociadas := ["CategoriaEdadPresuntaArt5", "edadLimiteNinoPresuntaArt5", "edadMayoriaCONAArt5", "presuncionEdadEnDudaArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista, resumen := "Igualdad ante la ley y prohibición absoluta de discriminación por condición propia o familiar.", funcionesAsociadas := ["tratoIgualitarioValidoArt6"] }
  , { unidadId := "art-7", categoria := .regla_derrotable, resumen := "Derecho a identidad cultural indígena y afroecuatoriana siempre que no conculque derechos NNA.", funcionesAsociadas := ["practicaCulturalPermitidaArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "Corresponsabilidad Estado-sociedad-familia e incorporación obligatoria de Psicoeducación en malla curricular.", funcionesAsociadas := ["RegimenUnidadEducativaArt8", "garantiaPsicoeducacionCumplidaArt8"] }
  , { unidadId := "art-9", categoria := .no_operativa, resumen := "Reconocimiento principista de la familia y corresponsabilidad prioritaria de padre y madre.", funcionesAsociadas := [] }
  , { unidadId := "art-10", categoria := .no_operativa, resumen := "Mandato programático estatal de políticas y programas de apoyo a la familia.", funcionesAsociadas := [] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Prioridad absoluta a NNA, prioridad especial a menores de 6 años y prevalencia en conflicto.", funcionesAsociadas := ["edadPrioridadEspecialAniosArt12", "tienePrioridadEspecialPrimeraInfanciaArt12", "prevaleceDerechoNNAEnConflictoArt12"] }
  , { unidadId := "art-13", categoria := .regla_derrotable, resumen := "Ejercicio progresivo según madurez y prohibición de restricciones no previstas expresamente.", funcionesAsociadas := ["restriccionDerechoNNAPermitidaArt13"] }
  , { unidadId := "art-14", categoria := .estandar_abierto { unidadId := "art-14", conceptoIndeterminado := "Principio del interés superior del niño como criterio de interpretación e integración", motivoAbstencion := "Estándar jurídico abierto de ponderación casuística entre derechos en conflicto que no admite reducción a fórmula numérica.", autoridadInterprete := "Jueces de Niñez y Adolescencia, Juntas Cantonales de Protección y Corte Constitucional" }, resumen := "Estándar jurídico abierto de interpretación según el principio del interés superior del niño.", funcionesAsociadas := [] }
  , { unidadId := "art-15", categoria := .regla_derrotable, resumen := "Equiparación de derechos de NNA extranjeros bajo jurisdicción ecuatoriana salvo límites legales expresos.", funcionesAsociadas := ["goceDerechosNNAExtranjeroArt15"] }
  , { unidadId := "art-16", categoria := .regla_derrotable, resumen := "Irrenunciabilidad e intransigibilidad de derechos y garantías NNA salvo excepción legal expresa.", funcionesAsociadas := ["transaccionORenunciaDerechoNNAPermitidaArt16"] }
  , { unidadId := "art-17", categoria := .regla_determinista, resumen := "Deber universal de denunciar violaciones de derechos de NNA en plazo máximo de 48 horas.", funcionesAsociadas := ["plazoDenunciaViolacionHorasArt17", "denunciaViolacionEnPlazoArt17"] }
  , { unidadId := "art-18", categoria := .no_operativa, resumen := "Declaración general de exigibilidad de derechos y garantías frente a obligados.", funcionesAsociadas := [] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Sanción por violación de derechos sin perjuicio de la reparación por responsabilidad civil.", funcionesAsociadas := ["acumulacionSancionYReparacionCivilArt19"] }
  , { unidadId := "art-20", categoria := .regla_derrotable, resumen := "Derecho a la vida desde concepción, prohibición de experimentos peligrosos e investigación regulada.", funcionesAsociadas := ["investigacionSaludNNAPermitidaArt20"] }
  , { unidadId := "art-21", categoria := .regla_derrotable, resumen := "Derecho a relación afectiva regular con ambos progenitores salvo afectación a derechos y garantías.", funcionesAsociadas := ["relacionParentalGarantizadaArt21"] }
  , { unidadId := "art-22", categoria := .regla_derrotable, resumen := "Prioridad de familia biológica y carácter último y excepcional de separación o internamiento.", funcionesAsociadas := ["medidaSeparacionFamiliarAdmisibleArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Sustitución de privación de libertad a mujer embarazada hasta 90 días postparto, ampliable por discapacidad grave.", funcionesAsociadas := ["plazoSustitucionPostpartoDiasArt23", "sustitucionPrivacionLibertadEmbarazadaArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Obligación de establecimientos de salud de desarrollar programas de estimulación de lactancia materna.", funcionesAsociadas := ["establecimientoCumpleLactanciaArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista, resumen := "Atención prioritaria en embarazo y parto a madres adolescentes y neonatos con peso <2500 gramos.", funcionesAsociadas := ["pesoUmbralAtencionNeonatalGramosArt25", "requiereAtencionEspecialNeonatalArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Derecho a vida digna, ayudas técnicas y eliminación de barreras arquitectónicas por discapacidad.", funcionesAsociadas := ["garantiaVidaDignaDiscapacidadArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Derecho a salud integral y prohibición absoluta de venta a NNA de sustancias, alcohol, tabaco, armas y explosivos.", funcionesAsociadas := ["ProductoProhibidoVentaNNAArt27", "ventaProductoANNAPermitidaArt27"] }
  , { unidadId := "art-28", categoria := .no_operativa, resumen := "Mandatos programáticos de política pública sanitaria y coordinación presupuestaria ministerial.", funcionesAsociadas := [] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "Obligación de progenitores y cuidadores de brindar atención de salud y cumplir prescripciones médicas.", funcionesAsociadas := ["cumpleDeberCuidadoSaludArt29"] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Emergencia sin pago anticipado, registro dactilar/plantar y fomento de lactancia hasta 1 año en establecimientos.", funcionesAsociadas := ["aniosMinimosLactanciaFomentadaArt30", "atencionEstablecimientoSaludValidaArt30"] }
  , { unidadId := "art-30-1", categoria := .regla_determinista, resumen := "Derecho garantizado a reinserción educativa, familiar y social tras procesos de atención o tratamiento.", funcionesAsociadas := ["garantiaReinsercionPostTratamientoArt30_1"] }
  , { unidadId := "art-31", categoria := .no_operativa, resumen := "Reconocimiento general del derecho de acceso a prestaciones de seguridad social conforme a la ley.", funcionesAsociadas := [] }
  , { unidadId := "art-32", categoria := .no_operativa, resumen := "Declaración programática del derecho a ambiente sano y políticas ambientales gubernamentales.", funcionesAsociadas := [] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "Derecho a identidad (nombre, nacionalidad, familia) y prohibición de alteración, sustitución o privación.", funcionesAsociadas := ["actoRespetaIdentidadNNAArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Protección de identidad cultural, espiritual, religiosa, lingüística, política y social contra interferencias.", funcionesAsociadas := ["actoRespetaIdentidadCulturalArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "Inscripción inmediata tras nacimiento con apellidos paterno y materno en servicio gratuito de Registro Civil.", funcionesAsociadas := ["inscripcionNacimientoValidaArt35"] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "Reglas de certificación nacido vivo, filiación desconocida, restablecimiento gratuito y nombres en idiomas indígenas.", funcionesAsociadas := ["ModalidadInscripcionIdentidadArt36", "inscripcionIdentidadValidaArt36"] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Educación inicial 0 a 5 años, básica obligatoria hasta 10mo año, gratuidad hasta bachillerato y Psicoeducación.", funcionesAsociadas := ["edadMinEducacionInicialAniosArt37", "edadMaxEducacionInicialAniosArt37", "aniosObligatoriosEducacionBasicaArt37", "enRangoEducacionInicialArt37", "educacionPublicaCumpleArt37"] }
  , { unidadId := "art-38", categoria := .no_operativa, resumen := "Fines y objetivos formativos generales de la educación básica y media.", funcionesAsociadas := [] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Deberes educativos de progenitores: matrícula, control de asistencia, vigilancia y denuncia.", funcionesAsociadas := ["progenitorCumpleDeberEducativoArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Prohibición de abuso, maltrato y castigo cruel, inhumano o degradante en docencia y disciplina escolar.", funcionesAsociadas := ["disciplinaDocentePermitidaArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Prohibición de sanciones corporales, psicológicas, colectivas o exclusión, defensa y denuncia al Fiscal.", funcionesAsociadas := ["SancionEscolarProhibidaArt41", "sancionEscolarPermitidaArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Inclusión obligatoria de NNA con discapacidad en unidades educativas con apoyos y adaptaciones.", funcionesAsociadas := ["unidadEducativaCumpleInclusionArt42"] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Acceso libre a cultura y a espectáculos públicos calificados adecuados para la edad.", funcionesAsociadas := ["accesoEspectaculoCulturalPermitidoArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Respeto intercultural y coordinación obligatoria con entidades de nacionalidades y pueblos indígenas/afroecuatorianos.", funcionesAsociadas := ["programaAtencionInterculturalValidoArt44"] }
  , { unidadId := "art-45", categoria := .regla_derrotable, resumen := "Derecho a buscar información y usar medios de comunicación con límites de ley y patria potestad.", funcionesAsociadas := ["accesoInformacionNNAPermitidoArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Prohibición de material inadecuado en publicaciones/envoltorios dirigidos a NNA y en franja familiar.", funcionesAsociadas := ["difusionPublicacionEnFranjaValidaArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Garantías de información adecuada, clasificación de edad audiovisual y exclusión de violencia/pornografía.", funcionesAsociadas := ["contenidoAudiovisualAptoNNAArt47"] }
  , { unidadId := "art-47-1", categoria := .regla_determinista, resumen := "Entornos digitales seguros y bloqueo temporal de IP/dominios/URL que promuevan reclutamiento o utilización.", funcionesAsociadas := ["procedeBloqueoDigitalPreventivoArt47_1"] }
  , { unidadId := "art-47-2", categoria := .regla_determinista, resumen := "Deber de supervisión digital parental y activación de medidas de protección ante amenaza o vulneración.", funcionesAsociadas := ["activaProteccionPorRiesgoDigitalArt47_2"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Derecho a recreación/deporte y obligatoriedad de áreas deportivas, recreativas y presupuesto en planteles.", funcionesAsociadas := ["plantelCumpleInfraestructuraRecreativaArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Prohibición de ingreso a espectáculos inconvenientes y gratuidad obligatoria para NNA en protección.", funcionesAsociadas := ["espectaculoPublicoCumpleCONAArt49"] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Integridad personal en 6 dimensiones y prohibición absoluta de tortura, trato cruel, violencia o explotación.", funcionesAsociadas := ["actoRespetaIntegridadNNAArt50"] }
  , { unidadId := "art-51", categoria := .regla_derrotable, resumen := "Libertad personal limitada solo por ley y respeto a dignidad, honra, reputación e imagen propia.", funcionesAsociadas := ["respetoLibertadYDignidadNNAArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista, resumen := "Prohibiciones de imagen de víctimas/acusados y consentimiento expreso propio desde los 15 años.", funcionesAsociadas := ["edadConsentimientoImagenAniosArt52", "usoPublicoImagenNNAPermitidoArt52"] }
  , { unidadId := "art-53", categoria := .regla_derrotable, resumen := "Privacidad e inviolabilidad de domicilio y comunicaciones, salvo vigilancia natural de padres y maestros o ley.", funcionesAsociadas := ["injerenciaPrivacidadNNAJustificadaArt53"] }
  , { unidadId := "art-54", categoria := .regla_derrotable, resumen := "Reserva de antecedentes e información procesal de adolescentes infractores salvo resolución judicial motivada.", funcionesAsociadas := ["publicacionAntecedentesAdolescentePermitidaArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista, resumen := "Gratuidad de servicios de estimulación, rehabilitación y capacitación laboral por discapacidad sin capacidad de pago.", funcionesAsociadas := ["gratuidadServiciosDiscapacidadAplicaArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Atención especial estatal fuera de centros de rehabilitación para hijos de personas privadas de libertad.", funcionesAsociadas := ["atencionExternaHijosPPLValidaArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Protección especial en desastres/conflictos y prohibición absoluta de reclutamiento, uso o utilización NNA.", funcionesAsociadas := ["prohibicionReclutamientoNNAArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Protección humanitaria y asistencia a NNA solicitantes o beneficiarios de estatuto de refugiado.", funcionesAsociadas := ["procedeAsistenciaRefugiadoNNAArt58"] }
  , { unidadId := "art-59", categoria := .regla_derrotable, resumen := "Libertad de expresión de NNA sujeta únicamente a restricciones legales por orden, salud, moral o derechos ajenos.", funcionesAsociadas := ["restriccionExpresionNNALegitimaArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "Derecho a ser consultados según edad y madurez y prohibición absoluta de coacción o presión.", funcionesAsociadas := ["consultaNNACumpleGarantiaArt60"] }
  , { unidadId := "art-61", categoria := .regla_derrotable, resumen := "Libertades de pensamiento, conciencia y religión con límites legales necesarios para seguridad o derechos ajenos.", funcionesAsociadas := ["limiteConcienciaReligionValidoArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "Derecho de reunión pública y pacífica de NNA para promoción, defensa y ejercicio de derechos.", funcionesAsociadas := ["reunionNNAPermitidaArt62"] }
  , { unidadId := "art-63", categoria := .regla_derrotable, resumen := "Libertad de asociación lícita sin restricciones no previstas expresamente en la ley.", funcionesAsociadas := ["asociacionNNAPermitidaArt63"] }
  , { unidadId := "art-64", categoria := .no_operativa, resumen := "Catálogo general de deberes cívicos y éticos de niños, niñas y adolescentes.", funcionesAsociadas := [] }
  , { unidadId := "art-65", categoria := .regla_mixta, resumen := "Capacidad jurídica especial: <15 nulidad relativa salvo excepción, ≥15 contrato laboral, y actos asociativos ≤2000 USD.", funcionesAsociadas := ["edadCapacidadLaboralYAsociativaAniosArt65", "topeCuantiaActoAsociativoUSDArt65", "capacidadActoJuridicoNNAArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista, resumen := "Exención de responsabilidad jurídica de niños/niñas y ejecución civil de adolescentes sobre peculio o bienes asociativos.", funcionesAsociadas := ["ejecucionResponsabilidadCivilNNAArt66"] }
  , { unidadId := "art-67", categoria := .definicion, resumen := "Definición legal de maltrato físico, psicológico, sexual, negligente, mendicidad e institucional.", funcionesAsociadas := ["ModalidadMaltratoArt67", "configuraMaltratoYResponsabilidadArt67"] }
  , { unidadId := "art-67-1", categoria := .definicion, resumen := "Definiciones legales de reclutamiento, uso y utilización e invalidez absoluta del consentimiento de NNA.", funcionesAsociadas := ["ConductaInstrumentalizacionDelictivaArt67_1", "consentimientoInstrumentalizacionValidoArt67_1"] }
  , { unidadId := "art-68", categoria := .definicion, resumen := "Definición legal de abuso sexual contra NNA (aun con aparente consentimiento) y aviso obligatorio al Fiscal.", funcionesAsociadas := ["constituyeAbusoSexualYNotificaFiscalArt68"] }
  , { unidadId := "art-69", categoria := .definicion, resumen := "Definición legal de explotación sexual (prostitución infantil y pornografía infantil).", funcionesAsociadas := ["ModalidadExplotacionSexualArt69", "esExplotacionSexualCONAArt69"] }
  , { unidadId := "art-70", categoria := .definicion, resumen := "Definición legal de tráfico de NNA y medios fraudulentos, forzados o de pago indebido.", funcionesAsociadas := ["configuraTraficoNNAArt70"] }
  , { unidadId := "art-71", categoria := .definicion, resumen := "Definición legal de pérdida de NNA por ausencia sin conocimiento de progenitores o responsables.", funcionesAsociadas := ["configuraPerdidaNNAArt71"] }
  , { unidadId := "art-72", categoria := .regla_determinista, resumen := "Deber de denuncia profesional u oficio dentro de las 24 horas siguientes al conocimiento.", funcionesAsociadas := ["plazoDenunciaProfesionalHorasArt72", "denunciaProfesionalEnPlazoArt72"] }
  , { unidadId := "art-73", categoria := .regla_determinista, resumen := "Deber de intervención inmediata ante flagrancia de violación de derechos y requerimiento a autoridad.", funcionesAsociadas := ["procedeIntervencionFlagranciaNNAArt73"] }
  , { unidadId := "art-74", categoria := .no_operativa, resumen := "Mandatos programáticos estatales de políticas de prevención, búsqueda y cultura de buen trato.", funcionesAsociadas := [] }
  , { unidadId := "art-74-1", categoria := .no_operativa, resumen := "Creación orgánica del Mecanismo Permanente de Coordinación contra reclutamiento, uso o utilización.", funcionesAsociadas := [] }
  , { unidadId := "art-74-2", categoria := .no_operativa, resumen := "Reconocimiento de factores estructurales de riesgo y directriz de prevención articulada sin criminalización.", funcionesAsociadas := [] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "Obligación institucional pública y privada de excluir todo maltrato y abuso en prácticas formativas o culturales.", funcionesAsociadas := ["practicaInstitucionalValidaArt75"] }
  , { unidadId := "art-76", categoria := .regla_determinista, resumen := "Inadmisibilidad de métodos formativos o prácticas culturales tradicionales como justificación o atenuante.", funcionesAsociadas := ["eximenteOAtenuanteCulturalAdmisibleArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "Prohibición de traslado o retención ilegal violando patria potestad, visitas o autorización de salida del país.", funcionesAsociadas := ["trasladoORetencionNNALicitoArt77"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "Protección contra consumo/producción de sustancias, armas, explotación de discapacidad y juegos de azar.", funcionesAsociadas := ["ConductaRiesgoProtegidaArt78", "actividadProtegidaContraRiesgoArt78"] }
  , { unidadId := "art-79", categoria := .regla_determinista, resumen := "Catálogo de 13 medidas de protección (allanamiento exclusivo del Juez) y aviso de emergencia en 72 horas.", funcionesAsociadas := ["MedidaProteccionEspecialArt79", "plazoComunicacionMedidaEmergenciaHorasArt79", "medidaProteccionEjecutadaValidamenteArt79"] }
  , { unidadId := "art-80", categoria := .regla_derrotable, resumen := "Confidencialidad médico-legal, valor pericial y prohibición de repetir examen salvo imprescindible para recuperación.", funcionesAsociadas := ["repeticionExamenMedicoLegalPermitidaArt80"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Protección contra explotación laboral, trabajo forzoso, esclavitud y labores que entorpezcan educación.", funcionesAsociadas := ["actividadLaboralCompatibleProteccionArt81"] }
  , { unidadId := "art-83", categoria := .no_operativa, resumen := "Directriz programática para erradicar el trabajo infantil y de adolescentes menores de quince años.", funcionesAsociadas := [] }
  , { unidadId := "art-84", categoria := .regla_determinista, resumen := "Límite máximo de jornada laboral adolescente: 6 horas diarias y 5 días semanales sin limitar educación.", funcionesAsociadas := ["maxHorasDiariasTrabajoAdolescenteArt84", "maxDiasSemanalesTrabajoAdolescenteArt84", "jornadaAdolescenteValidaArt84"] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Registro cantonal obligatorio del Ministerio de Trabajo sobre adolescentes trabajadores y remisión a concejos.", funcionesAsociadas := ["registroTrabajoAdolescenteCumplidoArt85"] }
  , { unidadId := "art-86", categoria := .regla_derrotable, resumen := "Excepción al límite de edad laboral para prácticas ancestrales formativas bajo 4 condiciones acumulativas.", funcionesAsociadas := ["practicaAncestralFormativaPermitidaArt86"] }
  , { unidadId := "art-87", categoria := .regla_determinista, resumen := "Prohibición absoluta de trabajo adolescente en 7 categorías de actividades peligrosas, nocivas o inadecuadas.", funcionesAsociadas := ["ActividadLaboralPeligrosaArt87", "trabajoAdolescentePermitidoArt87"] }
  , { unidadId := "art-88", categoria := .regla_determinista, resumen := "Contrato escrito registrado en 30 días en Municipio e Inspección y presunción laboral por mero beneficio.", funcionesAsociadas := ["plazoRegistroContratoAdolescenteDiasArt88", "registroContratoAdolescenteEnPlazoArt88", "presumeRelacionLaboralAdolescenteArt88"] }
  , { unidadId := "art-89", categoria := .regla_determinista, resumen := "Equiparación de derechos laborales, seguridad social y educación para adolescentes bajo dependencia.", funcionesAsociadas := ["adolescenteGozaDerechosLaboralesPlenosArt89"] }
  , { unidadId := "art-90", categoria := .regla_determinista, resumen := "Contrato de aprendizaje: máx. 24 meses artesanal / 6 meses industrial y remuneración ≥80 % de adulto.", funcionesAsociadas := ["ModalidadAprendizajeArt90", "maxMesesAprendizajeArtesanalArt90", "maxMesesAprendizajeIndustrialArt90", "minRemuneracionAprendizBpsArt90", "contratoAprendizajeValidoArt90"] }
  , { unidadId := "art-91", categoria := .regla_determinista, resumen := "Equiparación en servicio doméstico adolescente y garantías de alimentación, educación, salud y descanso.", funcionesAsociadas := ["servicioDomesticoAdolescenteValidoArt91"] }
  , { unidadId := "art-92", categoria := .regla_determinista, resumen := "Prioridad de exigencias pedagógicas de desarrollo integral sobre objetivos productivos en trabajo formativo.", funcionesAsociadas := ["programaFormativoLaboralValidoArt92"] }
  , { unidadId := "art-93", categoria := .regla_determinista, resumen := "Permisos municipales y carnet laboral para trabajo por cuenta propia desde los 15 años en labor no nociva.", funcionesAsociadas := ["edadMinimaCuentaPropiaAniosArt93", "permisoCuentaPropiaAdolescenteValidoArt93"] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "Medidas de protección ante infracciones laborales asegurando sustento diario compatible con vida digna.", funcionesAsociadas := ["MedidaProteccionLaboralArt94", "medidaInfraccionLaboralValidaArt94"] }
  , { unidadId := "art-95", categoria := .regla_mixta, resumen := "Sanciones laborales: multas 50–300 USD (progenitores), 200–1000 USD (empleador) y clausura en reincidencia.", funcionesAsociadas := ["SujetoInfractorLaboralArt95", "minMultaProgenitorUSDArt95", "maxMultaProgenitorUSDArt95", "minMultaEmpleadorUSDArt95", "maxMultaEmpleadorUSDArt95", "multaTrabajoProhibidoEnRangoArt95", "procedeClausuraReincidenciaArt95"] }
  , { unidadId := "art-96", categoria := .regla_derrotable, resumen := "Relaciones jurídicas familiares no patrimoniales son irrenunciables, intransferibles e imprescriptibles salvo ley.", funcionesAsociadas := ["relacionFamiliarNoPatrimonialPrescriptibleArt96"] }
  , { unidadId := "art-97", categoria := .no_operativa, resumen := "Declaración programática sobre protección estatal mediante políticas sociales y recursos para la familia.", funcionesAsociadas := [] }
  , { unidadId := "art-98", categoria := .definicion, resumen := "Definición de familia biológica hasta 4to grado de consanguinidad y asimilación plena de familia adoptiva.", funcionesAsociadas := ["maxGradoColateralFamiliaBiologicaArt98", "integraFamiliaBiologicaOAdoptivaArt98"] }
  , { unidadId := "art-99", categoria := .regla_determinista, resumen := "Igualdad filial y prohibición de consignar diferencias o exigir declaraciones sobre modalidad de filiación.", funcionesAsociadas := ["registroFiliacionValidoArt99"] }
  , { unidadId := "art-100", categoria := .regla_determinista, resumen := "Corresponsabilidad igualitaria de padre y madre en dirección del hogar, crianza y educación.", funcionesAsociadas := ["corresponsabilidadParentalIgualitariaArt100"] }
  , { unidadId := "art-101", categoria := .no_operativa, resumen := "Deber relacional mutuo de afecto, solidaridad, socorro y respeto entre progenitores e hijos.", funcionesAsociadas := [] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "Catálogo de 9 deberes específicos de los progenitores respecto de necesidades y derechos de sus hijos.", funcionesAsociadas := ["DeberParentalEspecificoArt102", "cumpleDeberParentalEspecificoArt102"] }
  , { unidadId := "art-103", categoria := .regla_derrotable, resumen := "Deberes filiales, prohibición de abandono del hogar y reinserción judicial salvo imposibilidad o inconveniencia.", funcionesAsociadas := ["abandonoHogarRequiereReinsercionArt103"] }
  , { unidadId := "art-104", categoria := .no_operativa, resumen := "Remisión normativa al Código Civil sobre patria potestad sin perjuicio de artículos siguientes.", funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cona_b1_duda_edad_nunca_mayor_de_edad_art5 :
    ∀ (d1 d2 : Bool) (e : Nat),
      d1 = true ∨ d2 = true →
      presuncionEdadEnDudaArt5 d1 d2 e ≠ .mayorDeEdad := by
  intro d1 d2 e h
  unfold presuncionEdadEnDudaArt5
  rcases h with rfl | rfl
  · simp
  · by_cases h1 : d1 = true <;> simp [h1]

theorem thm_cona_b1_consentimiento_instrumentalizacion_siempre_nulo_art67_1 :
    ∀ (c : ConductaInstrumentalizacionDelictivaArt67_1) (alega : Bool),
      consentimientoInstrumentalizacionValidoArt67_1 c alega = false := by
  intro c alega
  rfl

theorem thm_cona_b1_venta_productos_prohibidos_a_menores_imposible_art27 :
    ∀ (p : ProductoProhibidoVentaNNAArt27),
      ventaProductoANNAPermitidaArt27 p true = false := by
  intro p
  rfl

theorem thm_cona_b1_jornada_adolescente_nunca_excede_6h_ni_5d_art84 :
    ∀ (h : Horas) (d : Dias) (lim : Bool),
      jornadaAdolescenteValidaArt84 h d lim = true →
      h.valor ≤ 6 ∧ d.valor ≤ 5 := by
  intro h d lim hj
  unfold jornadaAdolescenteValidaArt84 maxHorasDiariasTrabajoAdolescenteArt84 maxDiasSemanalesTrabajoAdolescenteArt84 at hj
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hj
  exact ⟨hj.1.2, hj.2⟩

theorem thm_cona_b1_aprendiz_siempre_al_menos_80_pct_art90 :
    ∀ (m : ModalidadAprendizajeArt90) (dur : Meses) (bps : PuntosBase) (cl : Bool),
      bps.valor < 8000 →
      contratoAprendizajeValidoArt90 m dur bps cl = false := by
  intro m dur bps cl hbps
  unfold contratoAprendizajeValidoArt90 minRemuneracionAprendizBpsArt90
  simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right
  omega

theorem thm_cona_b1_allanamiento_reservado_exclusivamente_al_juez_art79 :
    ∀ (em : Bool) (hrs : Horas),
      medidaProteccionEjecutadaValidamenteArt79 .allanamientoJudicial false em hrs = false := by
  intro em hrs
  rfl

theorem thm_cona_b1_cultural_nunca_exime_maltrato_art76 :
    eximenteOAtenuanteCulturalAdmisibleArt76 true = false := by
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    normaSupletoriaAplicableArt3 false false true = true ∧
    normaSupletoriaAplicableArt3 false true true = false ∧
    presuncionEdadEnDudaArt5 true false 19 = .ninoONina ∧
    presuncionEdadEnDudaArt5 false true 19 = .adolescente ∧
    presuncionEdadEnDudaArt5 false false 11 = .ninoONina ∧
    presuncionEdadEnDudaArt5 false false 12 = .adolescente ∧
    presuncionEdadEnDudaArt5 false false 17 = .adolescente ∧
    presuncionEdadEnDudaArt5 false false 18 = .mayorDeEdad ∧
    tratoIgualitarioValidoArt6 false false = true ∧
    tratoIgualitarioValidoArt6 true false = false ∧
    practicaCulturalPermitidaArt7 false = true ∧
    practicaCulturalPermitidaArt7 true = false ∧
    garantiaPsicoeducacionCumplidaArt8 .fiscomisional true = true ∧
    garantiaPsicoeducacionCumplidaArt8 .publica false = false ∧
    tienePrioridadEspecialPrimeraInfanciaArt12 ⟨5⟩ = true ∧
    tienePrioridadEspecialPrimeraInfanciaArt12 ⟨6⟩ = false ∧
    tienePrioridadEspecialPrimeraInfanciaArt12 ⟨7⟩ = false ∧
    prevaleceDerechoNNAEnConflictoArt12 true = true ∧
    prevaleceDerechoNNAEnConflictoArt12 false = false ∧
    restriccionDerechoNNAPermitidaArt13 true true = true ∧
    restriccionDerechoNNAPermitidaArt13 false true = false ∧
    goceDerechosNNAExtranjeroArt15 true false = true ∧
    goceDerechosNNAExtranjeroArt15 true true = false ∧
    transaccionORenunciaDerechoNNAPermitidaArt16 false = false ∧
    transaccionORenunciaDerechoNNAPermitidaArt16 true = true ∧
    denunciaViolacionEnPlazoArt17 ⟨47⟩ = true ∧
    denunciaViolacionEnPlazoArt17 ⟨48⟩ = true ∧
    denunciaViolacionEnPlazoArt17 ⟨49⟩ = false ∧
    acumulacionSancionYReparacionCivilArt19 true true = true ∧
    acumulacionSancionYReparacionCivilArt19 true false = false ∧
    investigacionSaludNNAPermitidaArt20 false true = true ∧
    investigacionSaludNNAPermitidaArt20 true true = false := by
  decide

example :
    relacionParentalGarantizadaArt21 false = true ∧
    relacionParentalGarantizadaArt21 true = false ∧
    medidaSeparacionFamiliarAdmisibleArt22 true true = true ∧
    medidaSeparacionFamiliarAdmisibleArt22 false true = false ∧
    sustitucionPrivacionLibertadEmbarazadaArt23 ⟨0⟩ ⟨89⟩ true false = true ∧
    sustitucionPrivacionLibertadEmbarazadaArt23 ⟨0⟩ ⟨90⟩ true false = true ∧
    sustitucionPrivacionLibertadEmbarazadaArt23 ⟨0⟩ ⟨91⟩ true false = false ∧
    sustitucionPrivacionLibertadEmbarazadaArt23 ⟨0⟩ ⟨120⟩ true true = true ∧
    establecimientoCumpleLactanciaArt24 true true = true ∧
    establecimientoCumpleLactanciaArt24 true false = false ∧
    requiereAtencionEspecialNeonatalArt25 false 2499 = true ∧
    requiereAtencionEspecialNeonatalArt25 false 2500 = false ∧
    requiereAtencionEspecialNeonatalArt25 false 2501 = false ∧
    garantiaVidaDignaDiscapacidadArt26 true true true = true ∧
    garantiaVidaDignaDiscapacidadArt26 true true false = false ∧
    ventaProductoANNAPermitidaArt27 .tabaco false = true ∧
    cumpleDeberCuidadoSaludArt29 true true = true ∧
    cumpleDeberCuidadoSaludArt29 true false = false ∧
    atencionEstablecimientoSaludValidaArt30 false true ⟨0⟩ = false ∧
    atencionEstablecimientoSaludValidaArt30 false true ⟨1⟩ = true ∧
    atencionEstablecimientoSaludValidaArt30 false true ⟨2⟩ = true ∧
    garantiaReinsercionPostTratamientoArt30_1 true true = true ∧
    garantiaReinsercionPostTratamientoArt30_1 true false = false ∧
    actoRespetaIdentidadNNAArt33 false = true ∧
    actoRespetaIdentidadNNAArt33 true = false ∧
    actoRespetaIdentidadCulturalArt34 false = true ∧
    actoRespetaIdentidadCulturalArt34 true = false ∧
    inscripcionNacimientoValidaArt35 true true = true ∧
    inscripcionNacimientoValidaArt35 true false = false ∧
    inscripcionIdentidadValidaArt36 .nombrePropioIdiomaIndigena true true = true ∧
    inscripcionIdentidadValidaArt36 .nombrePropioIdiomaIndigena false true = false := by
  decide

example :
    enRangoEducacionInicialArt37 ⟨0⟩ = true ∧
    enRangoEducacionInicialArt37 ⟨4⟩ = true ∧
    enRangoEducacionInicialArt37 ⟨5⟩ = true ∧
    enRangoEducacionInicialArt37 ⟨6⟩ = false ∧
    educacionPublicaCumpleArt37 9 true true = false ∧
    educacionPublicaCumpleArt37 10 true true = true ∧
    educacionPublicaCumpleArt37 11 true true = true ∧
    progenitorCumpleDeberEducativoArt39 true true true = true ∧
    progenitorCumpleDeberEducativoArt39 true false true = false ∧
    disciplinaDocentePermitidaArt40 false = true ∧
    disciplinaDocentePermitidaArt40 true = false ∧
    sancionEscolarPermitidaArt41 none true true = true ∧
    sancionEscolarPermitidaArt41 (some .sancionCorporal) true true = false ∧
    unidadEducativaCumpleInclusionArt42 true true = true ∧
    unidadEducativaCumpleInclusionArt42 true false = false ∧
    accesoEspectaculoCulturalPermitidoArt43 true = true ∧
    accesoEspectaculoCulturalPermitidoArt43 false = false ∧
    programaAtencionInterculturalValidoArt44 true true = true ∧
    programaAtencionInterculturalValidoArt44 true false = false ∧
    accesoInformacionNNAPermitidoArt45 false false = true ∧
    accesoInformacionNNAPermitidoArt45 true false = false ∧
    difusionPublicacionEnFranjaValidaArt46 true true = false ∧
    difusionPublicacionEnFranjaValidaArt46 false true = true ∧
    contenidoAudiovisualAptoNNAArt47 false true = true ∧
    contenidoAudiovisualAptoNNAArt47 true true = false ∧
    procedeBloqueoDigitalPreventivoArt47_1 true = true ∧
    procedeBloqueoDigitalPreventivoArt47_1 false = false ∧
    activaProteccionPorRiesgoDigitalArt47_2 true true = true ∧
    activaProteccionPorRiesgoDigitalArt47_2 false true = false ∧
    plantelCumpleInfraestructuraRecreativaArt48 true true = true ∧
    plantelCumpleInfraestructuraRecreativaArt48 true false = false ∧
    espectaculoPublicoCumpleCONAArt49 false false true true = true ∧
    espectaculoPublicoCumpleCONAArt49 true true false false = false := by
  decide

example :
    actoRespetaIntegridadNNAArt50 false = true ∧
    actoRespetaIntegridadNNAArt50 true = false ∧
    respetoLibertadYDignidadNNAArt51 true true = true ∧
    respetoLibertadYDignidadNNAArt51 false true = false ∧
    usoPublicoImagenNNAPermitidoArt52 ⟨14⟩ false true false = false ∧
    usoPublicoImagenNNAPermitidoArt52 ⟨14⟩ false false true = true ∧
    usoPublicoImagenNNAPermitidoArt52 ⟨15⟩ false true false = true ∧
    usoPublicoImagenNNAPermitidoArt52 ⟨16⟩ false false true = false ∧
    usoPublicoImagenNNAPermitidoArt52 ⟨16⟩ true true true = false ∧
    injerenciaPrivacidadNNAJustificadaArt53 true false = true ∧
    injerenciaPrivacidadNNAJustificadaArt53 false false = false ∧
    publicacionAntecedentesAdolescentePermitidaArt54 true = true ∧
    publicacionAntecedentesAdolescentePermitidaArt54 false = false ∧
    gratuidadServiciosDiscapacidadAplicaArt55 true true = true ∧
    gratuidadServiciosDiscapacidadAplicaArt55 true false = false ∧
    atencionExternaHijosPPLValidaArt56 true true = true ∧
    atencionExternaHijosPPLValidaArt56 true false = false ∧
    prohibicionReclutamientoNNAArt57 false = true ∧
    prohibicionReclutamientoNNAArt57 true = false ∧
    procedeAsistenciaRefugiadoNNAArt58 true = true ∧
    procedeAsistenciaRefugiadoNNAArt58 false = false ∧
    restriccionExpresionNNALegitimaArt59 true true = true ∧
    restriccionExpresionNNALegitimaArt59 false true = false ∧
    consultaNNACumpleGarantiaArt60 true true = true ∧
    consultaNNACumpleGarantiaArt60 false true = false ∧
    limiteConcienciaReligionValidoArt61 true true = true ∧
    limiteConcienciaReligionValidoArt61 false true = false ∧
    reunionNNAPermitidaArt62 true = true ∧
    reunionNNAPermitidaArt62 false = false ∧
    asociacionNNAPermitidaArt63 true false = true ∧
    asociacionNNAPermitidaArt63 true true = false := by
  decide

example :
    capacidadActoJuridicoNNAArt65 ⟨14⟩ true false ⟨0⟩ false = false ∧
    capacidadActoJuridicoNNAArt65 ⟨15⟩ true false ⟨0⟩ false = true ∧
    capacidadActoJuridicoNNAArt65 ⟨16⟩ true false ⟨0⟩ false = true ∧
    capacidadActoJuridicoNNAArt65 ⟨14⟩ false true ⟨1999⟩ false = true ∧
    capacidadActoJuridicoNNAArt65 ⟨14⟩ false true ⟨2000⟩ false = true ∧
    capacidadActoJuridicoNNAArt65 ⟨14⟩ false true ⟨2001⟩ false = false ∧
    capacidadActoJuridicoNNAArt65 ⟨14⟩ false false ⟨0⟩ true = true ∧
    ejecucionResponsabilidadCivilNNAArt66 true true = true ∧
    ejecucionResponsabilidadCivilNNAArt66 true false = false ∧
    configuraMaltratoYResponsabilidadArt67 .institucional true true = true ∧
    configuraMaltratoYResponsabilidadArt67 .institucional true false = false ∧
    constituyeAbusoSexualYNotificaFiscalArt68 true true true = true ∧
    constituyeAbusoSexualYNotificaFiscalArt68 true false false = false ∧
    esExplotacionSexualCONAArt69 .pornografiaInfantil true = true ∧
    esExplotacionSexualCONAArt69 .prostitucionInfantil false = false ∧
    configuraTraficoNNAArt70 true true = true ∧
    configuraTraficoNNAArt70 true false = false ∧
    configuraPerdidaNNAArt71 true true = true ∧
    configuraPerdidaNNAArt71 true false = false ∧
    denunciaProfesionalEnPlazoArt72 ⟨23⟩ = true ∧
    denunciaProfesionalEnPlazoArt72 ⟨24⟩ = true ∧
    denunciaProfesionalEnPlazoArt72 ⟨25⟩ = false ∧
    procedeIntervencionFlagranciaNNAArt73 true = true ∧
    procedeIntervencionFlagranciaNNAArt73 false = false ∧
    practicaInstitucionalValidaArt75 true = true ∧
    practicaInstitucionalValidaArt75 false = false ∧
    eximenteOAtenuanteCulturalAdmisibleArt76 false = true ∧
    trasladoORetencionNNALicitoArt77 true = true ∧
    trasladoORetencionNNALicitoArt77 false = false ∧
    actividadProtegidaContraRiesgoArt78 .induccionJuegosAzar false = true ∧
    actividadProtegidaContraRiesgoArt78 .usoArmasExplosivos true = false := by
  decide

example :
    medidaProteccionEjecutadaValidamenteArt79 .allanamientoJudicial true false ⟨0⟩ = true ∧
    medidaProteccionEjecutadaValidamenteArt79 .boletaAuxilio false true ⟨71⟩ = true ∧
    medidaProteccionEjecutadaValidamenteArt79 .boletaAuxilio false true ⟨72⟩ = true ∧
    medidaProteccionEjecutadaValidamenteArt79 .boletaAuxilio false true ⟨73⟩ = false ∧
    medidaProteccionEjecutadaValidamenteArt79 .suspensionEntidadMaltratoInstitucional false true ⟨10⟩ = false ∧
    repeticionExamenMedicoLegalPermitidaArt80 true = true ∧
    repeticionExamenMedicoLegalPermitidaArt80 false = false ∧
    actividadLaboralCompatibleProteccionArt81 false false = true ∧
    actividadLaboralCompatibleProteccionArt81 false true = false ∧
    jornadaAdolescenteValidaArt84 ⟨5⟩ ⟨5⟩ false = true ∧
    jornadaAdolescenteValidaArt84 ⟨6⟩ ⟨5⟩ false = true ∧
    jornadaAdolescenteValidaArt84 ⟨7⟩ ⟨5⟩ false = false ∧
    jornadaAdolescenteValidaArt84 ⟨6⟩ ⟨4⟩ false = true ∧
    jornadaAdolescenteValidaArt84 ⟨6⟩ ⟨6⟩ false = false ∧
    registroTrabajoAdolescenteCumplidoArt85 true true = true ∧
    registroTrabajoAdolescenteCumplidoArt85 true false = false ∧
    practicaAncestralFormativaPermitidaArt86 true true true true = true ∧
    practicaAncestralFormativaPermitidaArt86 true true false true = false ∧
    trabajoAdolescentePermitidoArt87 none = true ∧
    trabajoAdolescentePermitidoArt87 (some .minasBasuralesCamalesCanteras) = false ∧
    registroContratoAdolescenteEnPlazoArt88 true true ⟨29⟩ = true ∧
    registroContratoAdolescenteEnPlazoArt88 true true ⟨30⟩ = true ∧
    registroContratoAdolescenteEnPlazoArt88 true true ⟨31⟩ = false ∧
    presumeRelacionLaboralAdolescenteArt88 true = true ∧
    presumeRelacionLaboralAdolescenteArt88 false = false ∧
    adolescenteGozaDerechosLaboralesPlenosArt89 true = true ∧
    adolescenteGozaDerechosLaboralesPlenosArt89 false = false := by
  decide

example :
    contratoAprendizajeValidoArt90 .artesanal ⟨23⟩ ⟨8000⟩ true = true ∧
    contratoAprendizajeValidoArt90 .artesanal ⟨24⟩ ⟨8000⟩ true = true ∧
    contratoAprendizajeValidoArt90 .artesanal ⟨25⟩ ⟨8000⟩ true = false ∧
    contratoAprendizajeValidoArt90 .industrialUOtro ⟨5⟩ ⟨8000⟩ true = true ∧
    contratoAprendizajeValidoArt90 .industrialUOtro ⟨6⟩ ⟨8000⟩ true = true ∧
    contratoAprendizajeValidoArt90 .industrialUOtro ⟨7⟩ ⟨8000⟩ true = false ∧
    contratoAprendizajeValidoArt90 .artesanal ⟨12⟩ ⟨7999⟩ true = false ∧
    contratoAprendizajeValidoArt90 .artesanal ⟨12⟩ ⟨8001⟩ true = true ∧
    servicioDomesticoAdolescenteValidoArt91 true true = true ∧
    servicioDomesticoAdolescenteValidoArt91 true false = false ∧
    programaFormativoLaboralValidoArt92 true true = true ∧
    programaFormativoLaboralValidoArt92 false true = false ∧
    permisoCuentaPropiaAdolescenteValidoArt93 ⟨14⟩ false true = false ∧
    permisoCuentaPropiaAdolescenteValidoArt93 ⟨15⟩ false true = true ∧
    permisoCuentaPropiaAdolescenteValidoArt93 ⟨16⟩ false true = true ∧
    medidaInfraccionLaboralValidaArt94 .separacionActividadLaboral true = true ∧
    medidaInfraccionLaboralValidaArt94 .separacionActividadLaboral false = false ∧
    multaTrabajoProhibidoEnRangoArt95 .progenitorOResponsableCuidado ⟨49⟩ = false ∧
    multaTrabajoProhibidoEnRangoArt95 .progenitorOResponsableCuidado ⟨50⟩ = true ∧
    multaTrabajoProhibidoEnRangoArt95 .progenitorOResponsableCuidado ⟨51⟩ = true ∧
    multaTrabajoProhibidoEnRangoArt95 .progenitorOResponsableCuidado ⟨299⟩ = true ∧
    multaTrabajoProhibidoEnRangoArt95 .progenitorOResponsableCuidado ⟨300⟩ = true ∧
    multaTrabajoProhibidoEnRangoArt95 .progenitorOResponsableCuidado ⟨301⟩ = false ∧
    multaTrabajoProhibidoEnRangoArt95 .empleadorOBeneficiario ⟨199⟩ = false ∧
    multaTrabajoProhibidoEnRangoArt95 .empleadorOBeneficiario ⟨200⟩ = true ∧
    multaTrabajoProhibidoEnRangoArt95 .empleadorOBeneficiario ⟨201⟩ = true ∧
    multaTrabajoProhibidoEnRangoArt95 .empleadorOBeneficiario ⟨999⟩ = true ∧
    multaTrabajoProhibidoEnRangoArt95 .empleadorOBeneficiario ⟨1000⟩ = true ∧
    multaTrabajoProhibidoEnRangoArt95 .empleadorOBeneficiario ⟨1001⟩ = false ∧
    procedeClausuraReincidenciaArt95 true = true ∧
    procedeClausuraReincidenciaArt95 false = false := by
  decide

example :
    relacionFamiliarNoPatrimonialPrescriptibleArt96 false = false ∧
    relacionFamiliarNoPatrimonialPrescriptibleArt96 true = true ∧
    integraFamiliaBiologicaOAdoptivaArt98 false false 0 = false ∧
    integraFamiliaBiologicaOAdoptivaArt98 false false 1 = true ∧
    integraFamiliaBiologicaOAdoptivaArt98 false false 3 = true ∧
    integraFamiliaBiologicaOAdoptivaArt98 false false 4 = true ∧
    integraFamiliaBiologicaOAdoptivaArt98 false false 5 = false ∧
    integraFamiliaBiologicaOAdoptivaArt98 false true 0 = true ∧
    registroFiliacionValidoArt99 false = true ∧
    registroFiliacionValidoArt99 true = false ∧
    corresponsabilidadParentalIgualitariaArt100 true = true ∧
    corresponsabilidadParentalIgualitariaArt100 false = false ∧
    cumpleDeberParentalEspecificoArt102 .educacionBasicaYMedia true = true ∧
    cumpleDeberParentalEspecificoArt102 .medidasPreventivasCompatibles false = false ∧
    abandonoHogarRequiereReinsercionArt103 true true true = true ∧
    abandonoHogarRequiereReinsercionArt103 true true false = false := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoNinezAdolescencia.Bloque01
