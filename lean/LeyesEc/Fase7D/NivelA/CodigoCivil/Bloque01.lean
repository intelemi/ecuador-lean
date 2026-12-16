import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque01

Formalización granular integral de las 110 unidades del Bloque01 del
**Código Civil del Ecuador** (`codigo-civil`, Arts. 2–116, excluyendo el núcleo
artesanal `art-1`, `art-6`, `art-7`, `art-21`, `art-33`, `art-81`, `art-110`):
- Título Preliminar: fuerza de la ley, promulgación, prohibiciones, irretroactividad
  supletoria, estatuto personal/real, interpretación judicial, parentesco, culpa,
  fuerza mayor, caución, presunciones, plazos, abuso del derecho y derogación (Arts. 2–39)
- Libro I, Título I–II: principio y fin de la existencia de las personas, domicilio,
  concepción (180–300 días), conmoriencia y muerte presunta (Arts. 40–80)
- Libro I, Título III–IV: matrimonio, edad mínima (18 años), impedimentos dirimentes,
  vicios del consentimiento, solemnidades, testigos, nulidad (2 años / imprescriptibles)
  y efectos del divorcio (Arts. 82–116).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-civil"
def codigoPadre : String := "CodigoCivil"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2", "art-3", "art-4", "art-5", "art-8", "art-9", "art-10", "art-11"
  , "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19"
  , "art-20", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28"
  , "art-29", "art-30", "art-31", "art-32", "art-34", "art-35", "art-36", "art-36-innum-1"
  , "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44"
  , "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52"
  , "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60"
  , "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68"
  , "art-69", "art-70", "art-71", "art-72", "art-73", "art-74", "art-75", "art-76"
  , "art-77", "art-78", "art-79", "art-80", "art-82", "art-83", "art-84", "art-85"
  , "art-86", "art-87", "art-88", "art-89", "art-90", "art-91", "art-92", "art-93"
  , "art-94", "art-95", "art-96", "art-97", "art-98", "art-99", "art-100", "art-101"
  , "art-102", "art-103", "art-104", "art-105", "art-106", "art-107", "art-108", "art-109"
  , "art-111", "art-112", "art-113", "art-114", "art-115", "art-116"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive ReglaInterpretacionArt18 where
  | tenorLiteralClaro
  | intencionOEspiritu
  | sentidoNaturalYObvio
  | definicionLegalExpresa
  | sentidoTecnicoCienciaOArte
  | contextoYArmoniaLegal
  | espirituGeneralYEquidadNatural
  | analogiaYPrincipiosUniversales
  deriving DecidableEq, Repr, BEq

inductive FuenteFiliacionArt24 where
  | matrimonioOUnionHecho
  | reconocimientoVoluntario
  | declaracionJudicial
  deriving DecidableEq, Repr, BEq

inductive TipoHermandadArt26 where
  | carnal
  | medioHermano
  deriving DecidableEq, Repr, BEq

inductive RepresentanteLegalArt28 where
  | padreOMadrePatriaPotestad
  | tutorOCurador
  | designadoPersonaJuridica
  deriving DecidableEq, Repr, BEq

inductive EspecieCulpaODoloArt29 where
  | culpaGraveOLata
  | culpaLeve
  | culpaLevisima
  | dolo
  deriving DecidableEq, Repr, BEq

inductive EspecieCaucionArt31 where
  | fianza
  | prenda
  | hipoteca
  | otraObligacionSeguridad
  deriving DecidableEq, Repr, BEq

inductive TipoPresuncionArt32 where
  | simplementeLegal
  | deDerecho
  deriving DecidableEq, Repr, BEq

inductive FormaDerogacionArt37 where
  | expresaTotal
  | expresaParcial
  | tacitaTotal
  | tacitaParcial
  deriving DecidableEq, Repr, BEq

inductive TipoPersonaArt40 where
  | natural
  | juridica
  deriving DecidableEq, Repr, BEq

inductive NacionalidadPersonaArt41 where
  | ecuatoriano
  | extranjero
  deriving DecidableEq, Repr, BEq

inductive CondicionDomiciliariaArt44 where
  | domiciliada
  | transeunte
  deriving DecidableEq, Repr, BEq

inductive TipoDomicilioArt45 where
  | politico
  | civil
  deriving DecidableEq, Repr, BEq

inductive EstadoDerechosNasciturusArt63 where
  | suspensos
  | consolidadosPorNacimientoVivo
  | transferidosPorMuerteAntesSeparacion
  deriving DecidableEq, Repr, BEq

inductive LegitimadoRevocatoriaArt79 where
  | desaparecido
  | legitimariosDuranteDesaparecimiento
  | conyugeMatrimonioEnDesaparecimiento
  deriving DecidableEq, Repr, BEq

inductive CausalNulidadImpedimentoArt95 where
  | homicidioDelConyuge
  | menorDieciochoAnios
  | vinculoMatrimonialNoDisuelto
  | discapacidadIntelectualSinConsentimiento
  | consanguinidadLineaRecta
  | consanguinidadColateralSegundoGrado
  deriving DecidableEq, Repr, BEq

inductive VicioConsentimientoMatrimonialArt96 where
  | errorIdentidadContrayente
  | discapacidadIntelectualPrivaRazon
  | matrimonioServil
  | amenazasGravesYSerias
  deriving DecidableEq, Repr, BEq

structure SolemnidadesMatrimonioArt102 where
  comparecenciaPartesOApoderado : Bool
  constanciaSinImpedimentos : Bool
  consentimientoLibreYAdminSociedad : Bool
  dosTestigosHabiles : Bool
  otorgamientoYSuscripcionActa : Bool
  deriving DecidableEq, Repr, BEq

inductive CausalTerminacionMatrimonioArt105 where
  | muerteConyuge
  | sentenciaNulidadEjecutoriada
  | sentenciaPosesionDefinitivaDesaparecido
  | divorcio
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales (Título Preliminar: Arts. 2–39)
-- ============================================================================

/-- Art. 2 CC: la costumbre no constituye derecho sino cuando la ley se remite a ella. -/
def costumbreConstituyeDerechoArt2 (leySeRemiteAElla : Bool) : Bool :=
  leySeRemiteAElla

/-- Art. 3 CC: interpretación generalmente obligatoria reservada al legislador;
    sentencias solo obligan en las causas en que se pronunciaren. -/
def tieneFuerzaObligatoriaInterpretacionArt3
    (esInterpretacionLegislativa esMismaCausaJudicial : Bool) : Bool :=
  esInterpretacionLegislativa || esMismaCausaJudicial

/-- Art. 4 CC: supletoriedad del Código Civil frente a leyes orgánicas o especiales. -/
def aplicaCodigoCivilSupletorioArt4
    (materiaArregladaPorLeyEspecial existeVacioEnLeyEspecial : Bool) : Bool :=
  !materiaArregladaPorLeyEspecial || existeVacioEnLeyEspecial

/-- Art. 5 CC: obligatoriedad de la ley por promulgación presidencial en el Registro Oficial
    (incluyendo ediciones especiales reservadas de defensa y policía). -/
def promulgacionLeyValidaArt5
    (promulgadaPorPresidente publicadaEnRO esSecretaMilitarOPolicial edicionEspecialAutorizada : Bool) : Bool :=
  promulgadaPorPresidente &&
  (if esSecretaMilitarOPolicial then edicionEspecialAutorizada else publicadaEnRO)

/-- Art. 8 CC: principio de libertad jurídica general salvo prohibición legal. -/
def accionPermitidaArt8 (prohibidaPorLey : Bool) : Bool :=
  !prohibidaPorLey

/-- Art. 9 CC: nulidad de los actos prohibidos por la ley salvo otro efecto expreso. -/
def actoProhibidoEsNuloArt9 (prohibidoPorLey leyDesignaOtroEfectoExpreso : Bool) : Bool :=
  prohibidoPorLey && !leyDesignaOtroEfectoExpreso

/-- Art. 10 CC: prohibición absoluta al juez de validar un acto ordenado nulo por ley. -/
def juezPuedeDeclararValidoActoArt10 (leyOrdenaNulidad : Bool) : Bool :=
  !leyOrdenaNulidad

/-- Art. 11 CC: renunciabilidad de derechos solo de interés individual y no prohibida. -/
def derechoRenunciableArt11 (soloInteresIndividual renunciaProhibidaPorLey : Bool) : Bool :=
  soloInteresIndividual && !renunciaProhibidaPorLey

/-- Art. 12 CC: prevalencia de disposiciones especiales sobre generales en una misma ley. -/
def prevaleceDisposicionArt12 (esEspecial frenteADisposicionOpuesta : Bool) : Bool :=
  esEspecial && frenteADisposicionOpuesta

/-- Art. 13 CC: obligatoriedad territorial general y exclusión de excusa por ignorancia. -/
def leyObligaAHabitanteArt13 (habitaEnRepublica _esExtranjero : Bool) : Bool :=
  habitaEnRepublica

/-- Art. 14 CC: sujeción del ecuatoriano en el extranjero en estado/capacidad (para actos en
    Ecuador) y relaciones de familia con cónyuge o parientes ecuatorianos. -/
def sujecionEcuatorianoEnExtranjeroArt14
    (esEcuatoriano actoVerificableEnEcuador relacionFamiliaConEcuatorianos : Bool) : Bool :=
  esEcuatoriano && (actoVerificableEnEcuador || relacionFamiliaConEcuatorianos)

/-- Art. 15 CC: lex rei sitae sobre bienes en Ecuador y efectos contractuales a cumplirse en Ecuador. -/
def aplicaLeyEcuatorianaBienesArt15
    (bienSituadoEnEcuador efectoContratoEnEcuador : Bool) : Bool :=
  bienSituadoEnEcuador || efectoContratoEnEcuador

/-- Art. 16 CC: forma de instrumentos públicos por ley del lugar de otorgamiento y autenticidad COGEP. -/
def instrumentoPublicoExtranjeroValidoArt16
    (cumpleFormaLugarOtorgamiento autenticidadProbadaSegunCOGEP : Bool) : Bool :=
  cumpleFormaLugarOtorgamiento && autenticidadProbadaSegunCOGEP

/-- Art. 17 CC: invalidez de escritura privada cuando la ley ecuatoriana exige instrumento público. -/
def escrituraPrivadaValidaComoPruebaArt17
    (leyEcuatorianaExigeInstrumentoPublico : Bool) : Bool :=
  !leyEcuatorianaExigeInstrumentoPublico

/-- Art. 18 CC: deber inexcusable de juzgar y reglas de interpretación (1a–7a). -/
def puedeJuezDenegarJusticiaArt18 (_oscuridadOFaltaDeLey : Bool) : Bool :=
  false

def reglaInterpretacionAplicableArt18
    (sentidoClaro tieneDefinicionLegal esTerminoTecnico hayFaltaDeLey : Bool) : ReglaInterpretacionArt18 :=
  if hayFaltaDeLey then .analogiaYPrincipiosUniversales
  else if tieneDefinicionLegal then .definicionLegalExpresa
  else if esTerminoTecnico then .sentidoTecnicoCienciaOArte
  else if sentidoClaro then .tenorLiteralClaro
  else .contextoYArmoniaLegal

/-- Art. 19 CC: consulta a la Legislatura vía Corte ante falta u oscuridad, sin suspender fallo. -/
def procedeConsultaLegislativaArt19 (faltaUOscuridadDeLey juzgaSinSuspender : Bool) : Bool :=
  faltaUOscuridadDeLey && juzgaSinSuspender

/-- Art. 20 CC: comprensión genérica de términos humanos vs especificidad de términos femeninos. -/
def terminoLegalComprendeAmbosSexosArt20
    (esTerminoHumanoGeneral esTerminoFemenino contextoLimitaASoloUno leyExtiendeAlOtroSexo : Bool) : Bool :=
  if esTerminoFemenino then leyExtiendeAlOtroSexo
  else esTerminoHumanoGeneral && !contextoLimitaASoloUno

/-- Art. 22 CC: cómputo de grados y líneas de consanguinidad por generaciones. -/
def gradoConsanguinidadValidoArt22 (generaciones : Nat) (enLineaRecta : Bool) : Bool :=
  if enLineaRecta then decide (generaciones ≥ 1)
  else decide (generaciones ≥ 2)

/-- Art. 24 CC: fuentes taxativas de filiación. -/
def filiacionLegalmenteEstablecidaArt24 (fuente : FuenteFiliacionArt24) : Bool :=
  match fuente with
  | .matrimonioOUnionHecho => true
  | .reconocimientoVoluntario => true
  | .declaracionJudicial => true

/-- Art. 25 CC: derechos correlativos salvo declaración judicial sin reconocimiento voluntario. -/
def progenitorTieneDerechosFrenteAHijoArt25
    (fuente : FuenteFiliacionArt24) (huboReconocimientoOAllamiento : Bool) : Bool :=
  match fuente with
  | .matrimonioOUnionHecho => true
  | .reconocimientoVoluntario => true
  | .declaracionJudicial => huboReconocimientoOAllamiento

/-- Art. 26 CC: clasificación de hermanos en carnales y medios hermanos. -/
def clasificarHermandadArt26 (mismoPadre mismaMadre : Bool) : Option TipoHermandadArt26 :=
  if mismoPadre && mismaMadre then some .carnal
  else if mismoPadre || mismaMadre then some .medioHermano
  else none

/-- Art. 27 CC: parientes que deben ser oídos (cónyuge, consanguíneos mayores hasta 4to grado;
    a falta en número suficiente, afines hasta 2do grado). -/
def maxGradoConsanguinidadOirArt27 : Nat := 4
def maxGradoAfinidadOirArt27 : Nat := 2
def edadMayoriaOirParientesArt27 : Anios := ⟨18⟩

def parienteDebeSerOidoArt27
    (esConyuge : Bool) (edad : Anios) (gradoConsanguinidad gradoAfinidad : Nat)
    (faltanConsanguineosSuficientes : Bool) : Bool :=
  if esConyuge then true
  else if edad.valor < edadMayoriaOirParientesArt27.valor then false
  else
    let consangOk :=
      gradoConsanguinidad ≥ 1 && gradoConsanguinidad ≤ maxGradoConsanguinidadOirArt27
    let afinOk :=
      faltanConsanguineosSuficientes &&
      gradoAfinidad ≥ 1 && gradoAfinidad ≤ maxGradoAfinidadOirArt27
    consangOk || afinOk

/-- Art. 28 CC: representantes legales de personas naturales y jurídicas. -/
def esRepresentanteLegalArt28 (rep : RepresentanteLegalArt28) : Bool :=
  match rep with
  | .padreOMadrePatriaPotestad => true
  | .tutorOCurador => true
  | .designadoPersonaJuridica => true

/-- Art. 29 CC: especies de culpa (grave equivale a dolo; culpa sin calificación = leve). -/
def culpaEquivaleADoloArt29 (especie : EspecieCulpaODoloArt29) : Bool :=
  match especie with
  | .culpaGraveOLata => true
  | .dolo => true
  | .culpaLeve => false
  | .culpaLevisima => false

def culpaPorDefectoArt29 : EspecieCulpaODoloArt29 := .culpaLeve

/-- Art. 30 CC: fuerza mayor o caso fortuito como imprevisto imposible de resistir. -/
def esFuerzaMayorOCasoFortuitoArt30 (imprevisto imposibleDeResistir : Bool) : Bool :=
  imprevisto && imposibleDeResistir

/-- Art. 31 CC: caución y sus especies típicas (fianza, prenda, hipoteca). -/
def esCaucionLegalArt31 (especie : EspecieCaucionArt31) : Bool :=
  match especie with
  | .fianza => true
  | .prenda => true
  | .hipoteca => true
  | .otraObligacionSeguridad => true

/-- Art. 32 CC: presunción legal (admite prueba en contrario salvo rechazo legal) vs de derecho. -/
def admitePruebaContrariaArt32 (tipo : TipoPresuncionArt32) (leyRechazaExpresamente : Bool) : Bool :=
  match tipo with
  | .deDerecho => false
  | .simplementeLegal => !leyRechazaExpresamente

/-- Art. 34 CC: cumplimiento de plazos antes de medianoche y nacimiento/expiración después. -/
def actoEjecutadoEnPlazoArt34
    (diasTranscurridos plazoDias : Dias) (antesMedianocheUltimoDia : Bool) : Bool :=
  if diasTranscurridos.valor < plazoDias.valor then true
  else if diasTranscurridos.valor == plazoDias.valor then antesMedianocheUltimoDia
  else false

def derechoNaceOExpiraTrasPlazoArt34
    (diasTranscurridos plazoDias : Dias) (despuesMedianocheUltimoDia : Bool) : Bool :=
  if diasTranscurridos.valor > plazoDias.valor then true
  else if diasTranscurridos.valor == plazoDias.valor then despuesMedianocheUltimoDia
  else false

/-- Art. 35 CC: inclusión de días feriados salvo que el plazo sea expresamente de días útiles. -/
def incluyeDiasFeriadosArt35 (plazoExpresamenteDiasUtiles : Bool) : Bool :=
  !plazoExpresamenteDiasUtiles

/-- Art. 36 CC: interpretación de medidas según definición legal o sentido general y popular. -/
def usaDefinicionLegalMedidaArt36 (existeDefinicionLegal disposicionExpresaDistinta : Bool) : Bool :=
  existeDefinicionLegal && !disposicionExpresaDistinta

/-- Art. 37 CC: clasificación de la derogación de las leyes. -/
def esDerogacionExpresaArt37 (forma : FormaDerogacionArt37) : Bool :=
  match forma with
  | .expresaTotal => true
  | .expresaParcial => true
  | .tacitaTotal => false
  | .tacitaParcial => false

/-- Art. 38 CC: subsistencia de normas anteriores que no pugnan en derogación tácita. -/
def normaAnteriorSubsisteTrasDerogacionTacitaArt38 (pugnaConNuevaLey : Bool) : Bool :=
  !pugnaConNuevaLey

/-- Art. 39 CC: ley especial anterior no se deroga por general posterior si no se expresa. -/
def leyEspecialAnteriorDerogadaPorGeneralArt39 (derogacionExpresa : Bool) : Bool :=
  derogacionExpresa

-- ============================================================================
-- 3. Reglas ejecutables puras (Libro I, Títulos I–II: Personas y Domicilio, Arts. 40–80)
-- ============================================================================

/-- Art. 40 CC: división fundamental de las personas en naturales y jurídicas. -/
def esPersonaReconocidaArt40 (tipo : TipoPersonaArt40) : Bool :=
  match tipo with
  | .natural => true
  | .juridica => true

/-- Art. 41 y 42 CC: individuos de la especie humana y clasificación constitucional en ecuatorianos/extranjeros. -/
def clasificarNacionalidadArt42 (ecuatorianoSegunConstitucion : Bool) : NacionalidadPersonaArt41 :=
  if ecuatorianoSegunConstitucion then .ecuatoriano else .extranjero

def esPersonaNaturalArt41 (individuoEspecieHumana : Bool) : Bool :=
  individuoEspecieHumana

/-- Art. 43 CC: igualdad civil entre ecuatorianos y extranjeros en goce de derechos civiles. -/
def igualGoceDerechosCivilesArt43 (nac : NacionalidadPersonaArt41) : Bool :=
  match nac with
  | .ecuatoriano => true
  | .extranjero => true

/-- Art. 44 y 45 CC: división en domiciliadas/transeúntes; domicilio = residencia + ánimo. -/
def condicionDomiciliariaArt44 (tieneDomicilio : Bool) : CondicionDomiciliariaArt44 :=
  if tieneDomicilio then .domiciliada else .transeunte

def constituyeDomicilioArt45 (residencia animoPermanecer : Bool) (tipo : TipoDomicilioArt45) : Bool :=
  match tipo with
  | .politico => residencia && animoPermanecer
  | .civil => residencia && animoPermanecer

/-- Art. 46 CC: domicilio político relativo al territorio del Estado en general. -/
def domicilioPoliticoEnEcuadorArt46 (miembroSociedadEcuatoriana _conservaCalidadExtranjero : Bool) : Bool :=
  miembroSociedadEcuatoriana

/-- Art. 47 CC: domicilio civil relativo a parte determinada del territorio del Estado. -/
def domicilioCivilEnParteTerritorioArt47 (parteDeterminadaTerritorioEstado : Bool) : Bool :=
  parteDeterminadaTerritorioEstado

/-- Art. 48 CC: asiento o ejercicio habitual de profesión u oficio determina domicilio civil. -/
def determinaDomicilioCivilArt48 (estaDeAsiento ejerceHabitualmenteProfesionUOficio : Bool) : Bool :=
  estaDeAsiento || ejerceHabitualmenteProfesionUOficio

/-- Art. 49 CC: no se presume ánimo de permanecer por habitación meramente accidental. -/
def presumeAnimoPermanecerPorMeraHabitacionArt49
    (hogarDomesticoEnOtraParte residenciaAccidental : Bool) : Bool :=
  !hogarDomesticoEnOtraParte && !residenciaAccidental

/-- Art. 50 CC: presunción de ánimo de permanecer por establecimiento durable o cargo fijo. -/
def presumeAnimoPermanecerPorArraigoArt50
    (abreEstablecimientoDurableAdministraEnPersona aceptaCargoConcejilOEmpleoFijo : Bool) : Bool :=
  abreEstablecimientoDurableAdministraEnPersona || aceptaCargoConcejilOEmpleoFijo

/-- Art. 51 CC: conservación del domicilio civil anterior pese a residencia larga en otro lugar. -/
def conservaDomicilioCivilAnteriorArt51
    (conservaFamilia asientoPrincipalNegociosEnAnterior : Bool) : Bool :=
  conservaFamilia && asientoPrincipalNegociosEnAnterior

/-- Art. 52 CC: pluralidad de domicilios civiles y exclusividad por relación especial. -/
def domicilioCivilEnSeccionArt52
    (concurrenCircunstanciasEnSeccion relacionEspecialExclusivaConOtra : Bool) : Bool :=
  concurrenCircunstanciasEnSeccion && !relacionEspecialExclusivaConOtra

/-- Art. 53 CC: domicilio de miembros de la Fuerza Pública en servicio activo. -/
def domicilioFuerzaPublicaArt53 (enServicioActivo lugarDondeSirve : Bool) : Bool :=
  enServicioActivo && lugarDondeSirve

/-- Art. 54 CC: mera residencia suple domicilio civil a falta de otro. -/
def residenciaSupleDomicilioCivilArt54 (tieneDomicilioEnOtraParte resideEnLugar : Bool) : Bool :=
  !tieneDomicilioEnOtraParte && resideEnLugar

/-- Art. 55 CC: validez de domicilio civil especial pactado en contrato. -/
def domicilioContractualEspecialValidoArt55 (acuerdoComunParaActosDelContrato : Bool) : Bool :=
  acuerdoComunParaActosDelContrato

/-- Art. 56 CC: supletoriedad de reglas generales en domicilio parroquial, cantonal o provincial. -/
def aplicaReglaGeneralDomicilioSeccionalArt56 (existeLeyEspecialSeccional : Bool) : Bool :=
  !existeLeyEspecialSeccional

/-- Art. 57 CC: domicilio originario conyugal (lugar matrimonio) y libre cambio posterior. -/
def domicilioConyugeEsOriginarioArt57 (adquirioOtroDomicilioSegunReglasGenerales : Bool) : Bool :=
  !adquirioOtroDomicilioSegunReglasGenerales

/-- Art. 58 CC: domicilio de personas bajo patria potestad o tutela/curaduría. -/
def domicilioLegalSigueRepresentanteArt58 (bajoPatriaPotestad bajoTutelaOCuraduria : Bool) : Bool :=
  bajoPatriaPotestad || bajoTutelaOCuraduria

/-- Art. 59 CC: domicilio de empleados domésticos y dependientes residentes en misma casa. -/
def domicilioDependienteDomesticoSigueEmpleadorArt59
    (resideEnMismaCasa aplicaArts57o58 : Bool) : Bool :=
  resideEnMismaCasa && !aplicaArts57o58

/-- Art. 60 CC: principio de existencia legal al separarse completamente con vida; presunción de vida. -/
def tieneExistenciaLegalNacimientoArt60
    (separadoCompletamenteDeMadre probadoMuertoAntesDeSeparacion : Bool) : Bool :=
  separadoCompletamenteDeMadre && !probadoMuertoAntesDeSeparacion

/-- Art. 61 CC: protección judicial del no nacido y diferimiento de sanciones a la madre. -/
def debeDiferirSancionAMadreArt61 (embarazada sanciónPoneEnPeligroCriatura : Bool) : Bool :=
  embarazada && sanciónPoneEnPeligroCriatura

/-- Art. 62 CC: presunción de derecho de época de concepción: `[180, 300]` días antes del nacimiento. -/
def minDiasConcepcionArt62 : Dias := ⟨180⟩
def maxDiasConcepcionArt62 : Dias := ⟨300⟩

def enVentanaConcepcionDerechoArt62 (diasAntesNacimiento : Dias) : Bool :=
  decide (diasAntesNacimiento.valor ≥ minDiasConcepcionArt62.valor) &&
  decide (diasAntesNacimiento.valor ≤ maxDiasConcepcionArt62.valor)

/-- Art. 63 CC: estado de derechos del nasciturus antes y tras nacimiento o muerte intrauterina. -/
def estadoDerechosNasciturusArt63
    (nacioVivoSeparadoCompletamente murioAntesSeparacion : Bool) : EstadoDerechosNasciturusArt63 :=
  if murioAntesSeparacion then .transferidosPorMuerteAntesSeparacion
  else if nacioVivoSeparadoCompletamente then .consolidadosPorNacimientoVivo
  else .suspensos

/-- Art. 64 CC: la persona termina con la muerte. -/
def personaTerminaArt64 (fallecimiento : Bool) : Bool :=
  fallecimiento

/-- Art. 65 CC: regla de conmoriencia en acontecimiento común sin orden cierto de fallecimientos. -/
def aplicaConmorienciaArt65 (mismoAcontecimiento ordenFallecimientoConocido : Bool) : Bool :=
  mismoAcontecimiento && !ordenFallecimientoConocido

/-- Art. 66 CC: procedencia general de presunción de muerte por desaparición. -/
def procedePresuncionMuerteArt66 (desaparecido ignoraseSiVive cumpleCondiciones : Bool) : Bool :=
  desaparecido && ignoraseSiVive && cumpleCondiciones

/-- Art. 67 CC: declaración de muerte presunta (`2` años noticias, `3` meses desde última citación,
    `3` años posesión provisional) y peligro grave guerra/naufragio (`6` meses -> posesión definitiva). -/
def aniosMinUltimasNoticiasArt67 : Anios := ⟨2⟩
def mesesMinDesdeUltimaCitacionArt67 : Meses := ⟨3⟩
def aniosPosesionProvisionalArt67 : Anios := ⟨3⟩
def mesesPeligroGuerraNaufragioArt67 : Meses := ⟨6⟩

def declaracionMuertePresuntaOrdinariaValidaArt67
    (ignoraParadero diligenciasHechas citacionCOGEP : Bool)
    (aniosDesdeUltimasNoticias : Anios) (mesesDesdeUltimaCitacion : Meses) : Bool :=
  ignoraParadero && diligenciasHechas && citacionCOGEP &&
  decide (aniosDesdeUltimasNoticias.valor ≥ aniosMinUltimasNoticiasArt67.valor) &&
  decide (mesesDesdeUltimaCitacion.valor ≥ mesesMinDesdeUltimaCitacionArt67.valor)

def procedePosesionProvisionalArt67 (aniosDesdeUltimasNoticias : Anios) : Bool :=
  decide (aniosDesdeUltimasNoticias.valor ≥ aniosPosesionProvisionalArt67.valor)

def procedePosesionDefinitivaPorPeligroArt67
    (peligroGuerraNaufragio justificacionYCitaciones : Bool) (mesesDesdeSuceso : Meses) : Bool :=
  peligroGuerraNaufragio && justificacionYCitaciones &&
  decide (mesesDesdeSuceso.valor ≥ mesesPeligroGuerraNaufragioArt67.valor)

/-- Art. 68 CC: posesión definitiva directa tras `3` años si tuviera `80` años desde nacimiento,
    o tras `10` años desde últimas noticias cualquiera sea la edad. -/
def aniosCumplidosParaReglaEdadArt68 : Anios := ⟨3⟩
def edadMinPosesionDefinitivaArt68 : Anios := ⟨80⟩
def aniosSinNoticiasDefinitivaArt68 : Anios := ⟨10⟩

def procedePosesionDefinitivaDirectaArt68
    (aniosDesdeUltimasNoticias edadDesdeNacimiento : Anios) : Bool :=
  (decide (aniosDesdeUltimasNoticias.valor ≥ aniosCumplidosParaReglaEdadArt68.valor) &&
   decide (edadDesdeNacimiento.valor ≥ edadMinPosesionDefinitivaArt68.valor)) ||
  decide (aniosDesdeUltimasNoticias.valor ≥ aniosSinNoticiasDefinitivaArt68.valor)

/-- Art. 69 CC: régimen de mera ausencia y cuidado de apoderados/representantes antes de posesión. -/
def esMeraAusenciaBajoRepresentantesArt69
    (decretadaPosesionProvisionalODefinitiva tieneApoderadoORepresentante : Bool) : Bool :=
  !decretadaPosesionProvisionalODefinitiva && tieneApoderadoORepresentante

/-- Art. 70 CC: efectos de posesión provisional (disolución sociedad conyugal, apertura testamento). -/
def efectosPosesionProvisionalArt70
    (decretoDictado existeSociedadConyugal existeTestamento : Bool) : Bool :=
  decretoDictado && (existeSociedadConyugal || existeTestamento)

/-- Art. 71 CC: determinación de herederos presuntivos a la fecha de la muerte presunta. -/
def esHerederoPresuntivoArt71 (testamentarioOLegitimoEnFechaMuertePresunta : Bool) : Bool :=
  testamentarioOLegitimoEnFechaMuertePresunta

/-- Art. 72 CC: obligación de inventario solemne previo por poseedores provisionales. -/
def cumpleInventarioProvisionalArt72 (inventarioSolemneFormadoORectificado : Bool) : Bool :=
  inventarioSolemneFormadoORectificado

/-- Art. 73 CC: representación de la sucesión por poseedores provisionales contra terceros. -/
def representaSucesionArt73 (esPoseedorProvisional : Bool) : Bool :=
  esPoseedorProvisional

/-- Art. 74 CC: venta de muebles con venia judicial e inmuebles solo por causa necesaria o utilidad
    evidente en pública subasta. -/
def enajenacionBienProvisionalValidaArt74
    (esInmueble veniaJudicial causaNecesariaOUtilidadEvidente publicaSubasta : Bool) : Bool :=
  publicaSubasta &&
  (if esInmueble then causaNecesariaOUtilidadEvidente else veniaJudicial)

/-- Art. 75 CC: caución de conservación y restitución para hacer suyos frutos e intereses. -/
def poseedorProvisionalHabilitadoFrutosArt75 (prestoCaucionConservacionYRestitucion : Bool) : Bool :=
  prestoCaucionConservacionYRestitucion

/-- Art. 76 CC: efectos de posesión definitiva (cancelación de cauciones, cese restricciones y fin matrimonio). -/
def efectosPosesionDefinitivaArt76 (decretoPosesionDefinitiva noVolvioNiHuboNoticias : Bool) : Bool :=
  decretoPosesionDefinitiva && noVolvioNiHuboNoticias

/-- Art. 77 CC: ejercicio de derechos subordinados a condición de muerte tras posesión definitiva. -/
def puedeEjercerDerechosSubordinadosAMuerteArt77 (posesionDefinitivaDecretada : Bool) : Bool :=
  posesionDefinitivaDecretada

/-- Art. 78 CC: carga probatoria sobre fecha de muerte presunta vs muerte anterior o posterior. -/
def requiereProbarFechaMuerteDistintaArt78 (reclamaMuerteAntesODespuesDeFechaPresunta : Bool) : Bool :=
  reclamaMuerteAntesODespuesDeFechaPresunta

/-- Art. 79 CC: legitimación activa para pedir revocatoria de posesión definitiva. -/
def legitimadoRevocatoriaPosesionDefinitivaArt79 (leg : LegitimadoRevocatoriaArt79) : Bool :=
  match leg with
  | .desaparecido => true
  | .legitimariosDuranteDesaparecimiento => true
  | .conyugeMatrimonioEnDesaparecimiento => true

/-- Art. 80 CC: reglas de revocatoria (imprescriptible para desaparecido, plazos prescripción para
    demás, efecto relativo de sentencia, subsistencia de derechos reales y buena/mala fe). -/
def revocatoriaPosesionDefinitivaProcedeArt80
    (esDesaparecido dentroPlazoPrescripcionDesdeMuerteReal obtuvoSentenciaJudicial : Bool) : Bool :=
  obtuvoSentenciaJudicial && (esDesaparecido || dentroPlazoPrescripcionDesdeMuerteReal)

-- ============================================================================
-- 4. Reglas ejecutables puras (Libro I, Título III–IV: Matrimonio y Divorcio, Arts. 83–116)
-- ============================================================================

/-- Art. 83 CC: prohibición absoluta de matrimonio a menores de `18` años. -/
def edadMinimaMatrimonioAniosArt83 : Anios := ⟨18⟩

def cumpleEdadMinimaMatrimonioArt83 (edad : Anios) : Bool :=
  decide (edad.valor ≥ edadMinimaMatrimonioAniosArt83.valor)

/-- Art. 91 CC: validez y efectos en Ecuador del matrimonio celebrado en el extranjero. -/
def matrimonioExtranjeroSurtEfectosArt91
    (cumpleLeyLugarOLeyEcuatoriana declaradoNuloPorAutoridadCompetente contravencionDeEcuatoriano : Bool) : Bool :=
  cumpleLeyLugarOLeyEcuatoriana && !declaradoNuloPorAutoridadCompetente && !contravencionDeEcuatoriano

/-- Art. 92 CC: inhabilidad para casarse en Ecuador tras divorcio extranjero no admitido por ley ecuatoriana. -/
def habilitadoCasarseTrasDivorcioExtranjeroArt92
    (disueltoConformeLeyEcuatoriana disueltoValidamenteEnEcuador : Bool) : Bool :=
  disueltoConformeLeyEcuatoriana || disueltoValidamenteEnEcuador

/-- Art. 93 CC: sujeción exclusiva a leyes ecuatorianas para disolver matrimonio en Ecuador. -/
def disolucionMatrimonioEnEcuadorValidaArt93 (conformeLeyesEcuatorianas : Bool) : Bool :=
  conformeLeyesEcuatorianas

/-- Art. 94 CC: matrimonio putativo (efectos respecto del cónyuge de buena fe y justa causa de error,
    e hijos; subsistencia de donaciones/promesas al cónyuge de buena fe). -/
def surteEfectosMatrimonioPutativoArt94
    (celebradoConSolemnidades buenaFeYJustaCausaError : Bool) : Bool :=
  celebradoConSolemnidades && buenaFeYJustaCausaError

/-- Art. 95 CC: impedimentos dirimentes causantes de nulidad matrimonial (incluye 18 años y
    colateral en 2do grado civil de consanguinidad). -/
def gradoColateralImpedimentoArt95 : Nat := 2

def esImpedimentoDirimenteArt95
    (causal : CausalNulidadImpedimentoArt95) (edadMenor : Anios) (gradoColateral : Nat) : Bool :=
  match causal with
  | .menorDieciochoAnios => decide (edadMenor.valor < edadMinimaMatrimonioAniosArt83.valor)
  | .consanguinidadColateralSegundoGrado => decide (gradoColateral == gradoColateralImpedimentoArt95)
  | _ => true

/-- Art. 96 CC: falta de libre y espontáneo consentimiento por vicios taxativos. -/
def configuraVicioConsentimientoMatrimonioArt96 (vicio : VicioConsentimientoMatrimonialArt96) : Bool :=
  match vicio with
  | .errorIdentidadContrayente => true
  | .discapacidadIntelectualPrivaRazon => true
  | .matrimonioServil => true
  | .amenazasGravesYSerias => true

/-- Art. 97 CC: nueva celebración tras subsanación o remoción de causas invalidantes. -/
def puedeVolverACelebrarseMatrimonioArt97
    (causasSubsanadasORemovidas naturalezaLoPermite : Bool) : Bool :=
  causasSubsanadasORemovidas && naturalezaLoPermite

/-- Art. 98 CC: legitimación para demandar nulidad (cualquiera por Art. 95/forma; solo perjudicado por Art. 96). -/
def legitimadoDemandarNulidadArt98
    (porDefectoFormaOArt95 porVicioArt96 esConyuge esConyugePerjudicado : Bool) : Bool :=
  if porDefectoFormaOArt95 then esConyuge
  else if porVicioArt96 then esConyugePerjudicado
  else false

/-- Art. 99 CC: prescripción de nulidad en `2` años salvo causales imprescriptibles (1, 3, 5 y 6 del Art. 95);
    improcedente una vez disuelto el matrimonio. -/
def plazoPrescripcionNulidadMatrimonioAniosArt99 : Anios := ⟨2⟩

def accionNulidadMatrimonioEnPlazoArt99
    (matrimonioYaDisuelto esCausalImprescriptible1356 : Bool) (aniosTranscurridos : Anios) : Bool :=
  !matrimonioYaDisuelto &&
  (esCausalImprescriptible1356 || decide (aniosTranscurridos.valor ≤ plazoPrescripcionNulidadMatrimonioAniosArt99.valor))

/-- Art. 100 CC: autoridad competente de Registro Civil (o delegado) y presencia de `2` testigos. -/
def numTestigosMatrimonioArt100 : Nat := 2

def celebracionMatrimonioCompetenteArt100
    (autoridadRegistroCivilODelegado : Bool) (numeroTestigos : Nat) : Bool :=
  autoridadRegistroCivilODelegado && decide (numeroTestigos == numTestigosMatrimonioArt100)

/-- Art. 101 CC: comparecencia personal o mediante apoderado con poder especial ante Notario Público. -/
def comparecenciaContrayenteValidaArt101
    (comparecePersonalmente tienePoderEspecialNotarial : Bool) : Bool :=
  comparecePersonalmente || tienePoderEspecialNotarial

/-- Art. 102 CC: las cinco solemnidades esenciales para la validez del matrimonio. -/
def cumpleSolemnidadesMatrimonioArt102 (s : SolemnidadesMatrimonioArt102) : Bool :=
  s.comparecenciaPartesOApoderado &&
  s.constanciaSinImpedimentos &&
  s.consentimientoLibreYAdminSociedad &&
  s.dosTestigosHabiles &&
  s.otorgamientoYSuscripcionActa

/-- Art. 103 CC: habilidad para ser testigo matrimonial (mayor de `18` años, sin privación de
    conciencia/voluntad ni imposibilidad de darse a entender). -/
def edadMinimaTestigoMatrimonioAniosArt103 : Anios := ⟨18⟩

def testigoMatrimonioHabilArt103
    (edad : Anios) (privaConcienciaOVoluntad imposibilidadDarseAEntender : Bool) : Bool :=
  decide (edad.valor ≥ edadMinimaTestigoMatrimonioAniosArt103.valor) &&
  !privaConcienciaOVoluntad && !imposibilidadDarseAEntender

/-- Art. 104 CC: competencia de agentes diplomáticos y consulares para celebrar matrimonios. -/
def matrimonioConsularValidoArt104
    (esAgenteConsularEcuatorianoEntreNacionalesOExtranjerosDomiciliados
     esConsulNacionAmigaConCompetenciaPaisAcreditante : Bool) : Bool :=
  esAgenteConsularEcuatorianoEntreNacionalesOExtranjerosDomiciliados ||
  esConsulNacionAmigaConCompetenciaPaisAcreditante

/-- Art. 105 CC: causales de terminación del matrimonio. -/
def terminaMatrimonioArt105 (causal : CausalTerminacionMatrimonioArt105) : Bool :=
  match causal with
  | .muerteConyuge => true
  | .sentenciaNulidadEjecutoriada => true
  | .sentenciaPosesionDefinitivaDesaparecido => true
  | .divorcio => true

/-- Art. 106 CC: disolución del vínculo por divorcio y prohibición de `1` año para nuevo matrimonio
    del actor cuyo fallo se dictó en rebeldía (excepto con el último cónyuge). -/
def esperaAniosActorDivorcioRebeldiaArt106 : Anios := ⟨1⟩

def habilitadoNuevoMatrimonioTrasDivorcioArt106
    (fueActorEnRebeldia nuevoConUltimoConyuge : Bool) (aniosDesdeEjecutoria : Anios) : Bool :=
  if !fueActorEnRebeldia || nuevoConUltimoConyuge then true
  else decide (aniosDesdeEjecutoria.valor ≥ esperaAniosActorDivorcioRebeldiaArt106.valor)

/-- Art. 107 CC: divorcio por mutuo consentimiento en procedimiento voluntario COGEP. -/
def divorcioMutuoConsentimientoValidoArt107 (mutuoConsentimiento tramiteVoluntarioCOGEP : Bool) : Bool :=
  mutuoConsentimiento && tramiteVoluntarioCOGEP

/-- Art. 112 CC: derecho del cónyuge carente de congrua sustentación a la quinta parte (`20 %` =
    `2000` bps) de los bienes del otro, salvo causante del divorcio, imputando bienes y gananciales. -/
def porcentajeQuintaParteBpsArt112 : PuntosBase := ⟨2000⟩

def complementoQuintaParteArt112
    (bienesOtroConyuge bienesYGanancialesPropios : CentavosUSD)
    (careceCongruaSustentacion esCausanteDivorcio : Bool) : CentavosUSD :=
  if !careceCongruaSustentacion || esCausanteDivorcio then ⟨0⟩
  else
    let quinta := aplicarPuntosBase bienesOtroConyuge.valor porcentajeQuintaParteBpsArt112
    ⟨quinta - bienesYGanancialesPropios.valor⟩

/-- Art. 113 CC: derecho a solicitar liquidación de sociedad conyugal y fijación del Art. 112 en el divorcio. -/
def puedeLiquidarSociedadEnJuicioDivorcioArt113 (solicitadoPorConyuge : Bool) : Bool :=
  solicitadoPorConyuge

/-- Art. 114 CC: revocación de donaciones hechas al cónyuge que hubiere causado el divorcio. -/
def puedeRevocarDonacionesDivorcioArt114 (donatarioCausoDivorcio : Bool) : Bool :=
  donatarioCausoDivorcio

/-- Art. 115 CC: requisito indispensable previo a sentencia de divorcio sobre situación económica,
    cuidado, alimentación y educación de hijos menores de edad. -/
def procedeSentenciaDivorcioConHijosArt115
    (existenHijosMenores situacionEconomicaYCuidadoResueltos : Bool) : Bool :=
  !existenHijosMenores || situacionEconomicaYCuidadoResueltos

/-- Art. 116 CC: exclusión en liquidación de adquisiciones por trabajo exclusivo del cónyuge
    agraviado en divorcio por abandono injustificado. -/
def excluyeAdquisicionesTrabajoPropioPorAbandonoArt116
    (causalAbandonoInjustificado adquiridoConTrabajoExclusivoAgraviado : Bool) : Bool :=
  causalAbandonoInjustificado && adquiridoConTrabajoExclusivoAgraviado

-- ============================================================================
-- 5. Clasificación 100 % exhaustiva del Bloque01 (110/110 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2", categoria := .regla_derrotable, resumen := "La costumbre solo constituye derecho cuando la ley se remite a ella.", funcionesAsociadas := ["costumbreConstituyeDerechoArt2"] }
  , { unidadId := "art-3", categoria := .regla_determinista, resumen := "Interpretación generalmente obligatoria del legislador y efecto relativo de sentencias.", funcionesAsociadas := ["tieneFuerzaObligatoriaInterpretacionArt3"] }
  , { unidadId := "art-4", categoria := .regla_derrotable, resumen := "Aplicación supletoria del Código Civil a falta de leyes orgánicas o especiales.", funcionesAsociadas := ["aplicaCodigoCivilSupletorioArt4"] }
  , { unidadId := "art-5", categoria := .regla_determinista, resumen := "Obligatoriedad de la ley desde su promulgación presidencial en el Registro Oficial.", funcionesAsociadas := ["promulgacionLeyValidaArt5"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "Libertad jurídica para toda acción no prohibida por la ley.", funcionesAsociadas := ["accionPermitidaArt8"] }
  , { unidadId := "art-9", categoria := .regla_derrotable, resumen := "Nulidad de los actos prohibidos por ley salvo otro efecto expresamente designado.", funcionesAsociadas := ["actoProhibidoEsNuloArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "Prohibición absoluta al juez de declarar válido un acto ordenado nulo por ley.", funcionesAsociadas := ["juezPuedeDeclararValidoActoArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Renunciabilidad de derechos solo de interés individual cuya renuncia no esté prohibida.", funcionesAsociadas := ["derechoRenunciableArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Prevalencia de disposiciones especiales sobre generales en caso de oposición.", funcionesAsociadas := ["prevaleceDisposicionArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Obligatoriedad de la ley a todos los habitantes y exclusión de excusa por ignorancia.", funcionesAsociadas := ["leyObligaAHabitanteArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Estatuto personal de ecuatorianos en el extranjero (estado, capacidad y familia).", funcionesAsociadas := ["sujecionEcuatorianoEnExtranjeroArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista, resumen := "Sujeción de bienes situados en Ecuador y efectos contractuales aquí a la ley ecuatoriana.", funcionesAsociadas := ["aplicaLeyEcuatorianaBienesArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista, resumen := "Forma de instrumentos públicos por lugar de otorgamiento y autenticidad COGEP.", funcionesAsociadas := ["instrumentoPublicoExtranjeroValidoArt16"] }
  , { unidadId := "art-17", categoria := .regla_determinista, resumen := "Invalidez de escrituras privadas cuando la ley ecuatoriana exige instrumento público.", funcionesAsociadas := ["escrituraPrivadaValidaComoPruebaArt17"] }
  , { unidadId := "art-18", categoria := .regla_mixta, resumen := "Prohibición de denegar justicia y reglas graduadas de interpretación judicial (1a–7a).", funcionesAsociadas := ["ReglaInterpretacionArt18", "puedeJuezDenegarJusticiaArt18", "reglaInterpretacionAplicableArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Consulta judicial a la Legislatura por falta u oscuridad sin perjuicio de juzgar.", funcionesAsociadas := ["procedeConsultaLegislativaArt19"] }
  , { unidadId := "art-20", categoria := .regla_derrotable, resumen := "Comprensión de ambos sexos en términos humanos generales y especificidad de términos femeninos.", funcionesAsociadas := ["terminoLegalComprendeAmbosSexosArt20"] }
  , { unidadId := "art-22", categoria := .definicion, resumen := "Definición y cómputo de grados y líneas de consanguinidad por generaciones.", funcionesAsociadas := ["gradoConsanguinidadValidoArt22"] }
  , { unidadId := "art-23", categoria := .no_operativa, resumen := "Declarado inconstitucional por Sentencia CC 0001-11-SIN-CC (R.O. 2S 452, 2011).", funcionesAsociadas := [] }
  , { unidadId := "art-24", categoria := .definicion, resumen := "Fuentes taxativas de establecimiento de filiación, paternidad y maternidad.", funcionesAsociadas := ["FuenteFiliacionArt24", "filiacionLegalmenteEstablecidaArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista, resumen := "Correlatividad de derechos filiales salvo declaración judicial sin reconocimiento voluntario.", funcionesAsociadas := ["progenitorTieneDerechosFrenteAHijoArt25"] }
  , { unidadId := "art-26", categoria := .definicion, resumen := "Distinción entre hermanos carnales y medios hermanos.", funcionesAsociadas := ["TipoHermandadArt26", "clasificarHermandadArt26"] }
  , { unidadId := "art-27", categoria := .regla_derrotable, resumen := "Parientes que deben ser oídos: cónyuge, consanguíneos mayores hasta 4to grado y afines hasta 2do.", funcionesAsociadas := ["maxGradoConsanguinidadOirArt27", "maxGradoAfinidadOirArt27", "edadMayoriaOirParientesArt27", "parienteDebeSerOidoArt27"] }
  , { unidadId := "art-28", categoria := .definicion, resumen := "Enumeración legal de representantes legales de personas naturales y jurídicas.", funcionesAsociadas := ["RepresentanteLegalArt28", "esRepresentanteLegalArt28"] }
  , { unidadId := "art-29", categoria := .definicion, resumen := "Tres especies de culpa (grave equivalente a dolo, leve por defecto, levísima) y dolo.", funcionesAsociadas := ["EspecieCulpaODoloArt29", "culpaEquivaleADoloArt29", "culpaPorDefectoArt29"] }
  , { unidadId := "art-30", categoria := .definicion, resumen := "Definición de fuerza mayor o caso fortuito como imprevisto imposible de resistir.", funcionesAsociadas := ["esFuerzaMayorOCasoFortuitoArt30"] }
  , { unidadId := "art-31", categoria := .definicion, resumen := "Definición de caución y sus especies (fianza, prenda, hipoteca).", funcionesAsociadas := ["EspecieCaucionArt31", "esCaucionLegalArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Presunciones simplemente legales y presunciones de derecho inadmisibles en contrario.", funcionesAsociadas := ["TipoPresuncionArt32", "admitePruebaContrariaArt32"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Cómputo hasta medianoche del último día para ejecución de actos y nacimiento/expiración de derechos.", funcionesAsociadas := ["actoEjecutadoEnPlazoArt34", "derechoNaceOExpiraTrasPlazoArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "Inclusión de días feriados en plazos legales salvo expresión de días útiles.", funcionesAsociadas := ["incluyeDiasFeriadosArt35"] }
  , { unidadId := "art-36", categoria := .regla_derrotable, resumen := "Interpretación de medidas legales según definiciones legales o sentido popular.", funcionesAsociadas := ["usaDefinicionLegalMedidaArt36"] }
  , { unidadId := "art-36-innum-1", categoria := .estandar_abierto { unidadId := "art-36-innum-1", conceptoIndeterminado := "Exceso irrazonable y manifiesto de los límites del derecho con desviación de fines del ordenamiento", motivoAbstencion := "Estándar valorativo judicial sobre razonabilidad y finalidad del ejercicio de derechos subjetivos.", autoridadInterprete := "Jueces y Tribunales de Justicia" }, resumen := "Estándar abierto que tipifica el abuso del derecho.", funcionesAsociadas := [] }
  , { unidadId := "art-37", categoria := .definicion, resumen := "Clasificación de derogación de leyes en expresa o tácita, total o parcial.", funcionesAsociadas := ["FormaDerogacionArt37", "esDerogacionExpresaArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Subsistencia en derogación tácita de disposiciones anteriores no incompatibles.", funcionesAsociadas := ["normaAnteriorSubsisteTrasDerogacionTacitaArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Inalterabilidad de ley especial anterior frente a general posterior salvo expresión.", funcionesAsociadas := ["leyEspecialAnteriorDerogadaPorGeneralArt39"] }
  , { unidadId := "art-40", categoria := .definicion, resumen := "División de las personas en naturales y jurídicas.", funcionesAsociadas := ["TipoPersonaArt40", "esPersonaReconocidaArt40"] }
  , { unidadId := "art-41", categoria := .definicion, resumen := "Definición de personas naturales y división en ecuatorianos y extranjeros.", funcionesAsociadas := ["NacionalidadPersonaArt41", "esPersonaNaturalArt41"] }
  , { unidadId := "art-42", categoria := .definicion, resumen := "Remisión constitucional para determinación de nacionalidad ecuatoriana.", funcionesAsociadas := ["clasificarNacionalidadArt42"] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Igualdad de ecuatorianos y extranjeros en adquisición y goce de derechos civiles.", funcionesAsociadas := ["igualGoceDerechosCivilesArt43"] }
  , { unidadId := "art-44", categoria := .definicion, resumen := "División de las personas en domiciliadas y transeúntes.", funcionesAsociadas := ["CondicionDomiciliariaArt44", "condicionDomiciliariaArt44"] }
  , { unidadId := "art-45", categoria := .definicion, resumen := "Definición del domicilio (residencia y ánimo de permanecer) y división en político y civil.", funcionesAsociadas := ["TipoDomicilioArt45", "constituyeDomicilioArt45"] }
  , { unidadId := "art-46", categoria := .definicion, resumen := "Concepto de domicilio político relativo al territorio del Estado en general.", funcionesAsociadas := ["domicilioPoliticoEnEcuadorArt46"] }
  , { unidadId := "art-47", categoria := .definicion, resumen := "Concepto de domicilio civil relativo a parte determinada del territorio.", funcionesAsociadas := ["domicilioCivilEnParteTerritorioArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Determinación del domicilio civil por asiento o ejercicio habitual de profesión u oficio.", funcionesAsociadas := ["determinaDomicilioCivilArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Exclusión de presunción de ánimo de permanecer por residencia accidental.", funcionesAsociadas := ["presumeAnimoPermanecerPorMeraHabitacionArt49"] }
  , { unidadId := "art-50", categoria := .regla_derrotable, resumen := "Presunción de ánimo de permanecer por apertura de establecimiento durable o cargo fijo.", funcionesAsociadas := ["presumeAnimoPermanecerPorArraigoArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Conservación del domicilio civil si mantiene familia y asiento principal de negocios.", funcionesAsociadas := ["conservaDomicilioCivilAnteriorArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista, resumen := "Pluralidad de domicilios civiles y regla de especialidad territorial.", funcionesAsociadas := ["domicilioCivilEnSeccionArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Domicilio de miembros de la Fuerza Pública en servicio activo.", funcionesAsociadas := ["domicilioFuerzaPublicaArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Función supletoria de la mera residencia como domicilio civil.", funcionesAsociadas := ["residenciaSupleDomicilioCivilArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista, resumen := "Facultad de fijar domicilio civil especial en contratos.", funcionesAsociadas := ["domicilioContractualEspecialValidoArt55"] }
  , { unidadId := "art-56", categoria := .regla_derrotable, resumen := "Supletoriedad del Título para domicilio parroquial, cantonal y provincial.", funcionesAsociadas := ["aplicaReglaGeneralDomicilioSeccionalArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Domicilio originario de cónyuges y facultad de adquirir nuevo domicilio.", funcionesAsociadas := ["domicilioConyugeEsOriginarioArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Domicilio legal dependiente de patria potestad, tutela o curaduría.", funcionesAsociadas := ["domicilioLegalSigueRepresentanteArt58"] }
  , { unidadId := "art-59", categoria := .regla_derrotable, resumen := "Domicilio de empleados domésticos y dependientes residentes en la misma casa.", funcionesAsociadas := ["domicilioDependienteDomesticoSigueEmpleadorArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "Principio de existencia legal por nacimiento y presunción de nacimiento con vida.", funcionesAsociadas := ["tieneExistenciaLegalNacimientoArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "Protección del que está por nacer y diferimiento de sanciones peligrosas a la madre.", funcionesAsociadas := ["debeDiferirSancionAMadreArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "Presunción de derecho de época de concepción entre 180 y 300 días antes del nacimiento.", funcionesAsociadas := ["minDiasConcepcionArt62", "maxDiasConcepcionArt62", "enVentanaConcepcionDerechoArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Suspensión y consolidación retroactiva de derechos de la criatura en el vientre.", funcionesAsociadas := ["EstadoDerechosNasciturusArt63", "estadoDerechosNasciturusArt63"] }
  , { unidadId := "art-64", categoria := .definicion, resumen := "Fin de la existencia de la persona natural por la muerte.", funcionesAsociadas := ["personaTerminaArt64"] }
  , { unidadId := "art-65", categoria := .regla_determinista, resumen := "Regla de conmoriencia ante imposibilidad de determinar orden de fallecimientos.", funcionesAsociadas := ["aplicaConmorienciaArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista, resumen := "Regla general de presunción de muerte por desaparición.", funcionesAsociadas := ["procedePresuncionMuerteArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista, resumen := "Requisitos y plazos de muerte presunta (2 años noticias, 3 meses citación, 3 años posesión provisional, 6 meses peligro grave).", funcionesAsociadas := ["aniosMinUltimasNoticiasArt67", "mesesMinDesdeUltimaCitacionArt67", "aniosPosesionProvisionalArt67", "mesesPeligroGuerraNaufragioArt67", "declaracionMuertePresuntaOrdinariaValidaArt67", "procedePosesionProvisionalArt67", "procedePosesionDefinitivaPorPeligroArt67"] }
  , { unidadId := "art-68", categoria := .regla_determinista, resumen := "Posesión definitiva directa tras 3 años con 80 años de edad o tras 10 años sin noticias.", funcionesAsociadas := ["aniosCumplidosParaReglaEdadArt68", "edadMinPosesionDefinitivaArt68", "aniosSinNoticiasDefinitivaArt68", "procedePosesionDefinitivaDirectaArt68"] }
  , { unidadId := "art-69", categoria := .regla_determinista, resumen := "Régimen de mera ausencia y cuidado de intereses antes de posesión provisional.", funcionesAsociadas := ["esMeraAusenciaBajoRepresentantesArt69"] }
  , { unidadId := "art-70", categoria := .regla_determinista, resumen := "Efectos del decreto de posesión provisional sobre sociedad conyugal, testamento y herencia.", funcionesAsociadas := ["efectosPosesionProvisionalArt70"] }
  , { unidadId := "art-71", categoria := .definicion, resumen := "Definición de herederos presuntivos y patrimonio sucesorio a la fecha presuntiva.", funcionesAsociadas := ["esHerederoPresuntivoArt71"] }
  , { unidadId := "art-72", categoria := .regla_determinista, resumen := "Obligación de inventario solemne previo por los poseedores provisionales.", funcionesAsociadas := ["cumpleInventarioProvisionalArt72"] }
  , { unidadId := "art-73", categoria := .regla_determinista, resumen := "Representación judicial de la sucesión por poseedores provisionales contra terceros.", funcionesAsociadas := ["representaSucesionArt73"] }
  , { unidadId := "art-74", categoria := .regla_derrotable, resumen := "Límites de enajenación e hipoteca de bienes durante la posesión provisional.", funcionesAsociadas := ["enajenacionBienProvisionalValidaArt74"] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "Caución de conservación/restitución y percepción de frutos por poseedores provisionales.", funcionesAsociadas := ["poseedorProvisionalHabilitadoFrutosArt75"] }
  , { unidadId := "art-76", categoria := .regla_determinista, resumen := "Decreto de posesión definitiva, cancelación de cauciones y terminación del matrimonio.", funcionesAsociadas := ["efectosPosesionDefinitivaArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "Exigibilidad de derechos subordinados a muerte tras decreto de posesión definitiva.", funcionesAsociadas := ["puedeEjercerDerechosSubordinadosAMuerteArt77"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "Distribución de carga de prueba respecto de fecha distinta de la muerte presunta.", funcionesAsociadas := ["requiereProbarFechaMuerteDistintaArt78"] }
  , { unidadId := "art-79", categoria := .regla_determinista, resumen := "Legitimados para solicitar revocatoria de decreto de posesión definitiva.", funcionesAsociadas := ["LegitimadoRevocatoriaArt79", "legitimadoRevocatoriaPosesionDefinitivaArt79"] }
  , { unidadId := "art-80", categoria := .regla_mixta, resumen := "Reglas procesales y patrimoniales de revocatoria del decreto de posesión definitiva.", funcionesAsociadas := ["revocatoriaPosesionDefinitivaProcedeArt80"] }
  , { unidadId := "art-82", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-83", categoria := .regla_determinista, resumen := "Edad mínima absoluta de 18 años para contraer matrimonio.", funcionesAsociadas := ["edadMinimaMatrimonioAniosArt83", "cumpleEdadMinimaMatrimonioArt83"] }
  , { unidadId := "art-84", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-85", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-86", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-87", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-88", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-89", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-90", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-91", categoria := .regla_determinista, resumen := "Efectos civiles del matrimonio celebrado en el extranjero y contravenciones de ecuatorianos.", funcionesAsociadas := ["matrimonioExtranjeroSurtEfectosArt91"] }
  , { unidadId := "art-92", categoria := .regla_determinista, resumen := "Inhabilidad para nuevo matrimonio en Ecuador tras divorcio extranjero no reconocido.", funcionesAsociadas := ["habilitadoCasarseTrasDivorcioExtranjeroArt92"] }
  , { unidadId := "art-93", categoria := .regla_determinista, resumen := "Sujeción exclusiva a leyes ecuatorianas para disolución matrimonial en Ecuador.", funcionesAsociadas := ["disolucionMatrimonioEnEcuadorValidaArt93"] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "Efectos civiles del matrimonio putativo celebrado de buena fe y con justa causa de error.", funcionesAsociadas := ["surteEfectosMatrimonioPutativoArt94"] }
  , { unidadId := "art-95", categoria := .regla_determinista, resumen := "Causales dirimentes de nulidad absoluta del matrimonio (edad 18 años, 2do grado colateral, etc.).", funcionesAsociadas := ["CausalNulidadImpedimentoArt95", "gradoColateralImpedimentoArt95", "esImpedimentoDirimenteArt95"] }
  , { unidadId := "art-96", categoria := .regla_determinista, resumen := "Causales de nulidad matrimonial por vicios del libre y espontáneo consentimiento.", funcionesAsociadas := ["VicioConsentimientoMatrimonialArt96", "configuraVicioConsentimientoMatrimonioArt96"] }
  , { unidadId := "art-97", categoria := .regla_derrotable, resumen := "Posibilidad de nueva celebración matrimonial subsanadas o removidas las causas invalidantes.", funcionesAsociadas := ["puedeVolverACelebrarseMatrimonioArt97"] }
  , { unidadId := "art-98", categoria := .regla_determinista, resumen := "Legitimación activa diferenciada en demandas de nulidad del matrimonio.", funcionesAsociadas := ["legitimadoDemandarNulidadArt98"] }
  , { unidadId := "art-99", categoria := .regla_derrotable, resumen := "Prescripción de 2 años para acción de nulidad e imprescriptibilidad de causales 1, 3, 5 y 6 del Art. 95.", funcionesAsociadas := ["plazoPrescripcionNulidadMatrimonioAniosArt99", "accionNulidadMatrimonioEnPlazoArt99"] }
  , { unidadId := "art-100", categoria := .regla_determinista, resumen := "Autoridad competente de Registro Civil y presencia obligatoria de 2 testigos.", funcionesAsociadas := ["numTestigosMatrimonioArt100", "celebracionMatrimonioCompetenteArt100"] }
  , { unidadId := "art-101", categoria := .regla_determinista, resumen := "Comparecencia personal o mediante apoderado con poder especial notarial.", funcionesAsociadas := ["comparecenciaContrayenteValidaArt101"] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "Cinco solemnidades esenciales para la validez del matrimonio.", funcionesAsociadas := ["SolemnidadesMatrimonioArt102", "cumpleSolemnidadesMatrimonioArt102"] }
  , { unidadId := "art-103", categoria := .regla_derrotable, resumen := "Requisitos de idoneidad para ser testigo del matrimonio (mayor de 18 años) y traductor.", funcionesAsociadas := ["edadMinimaTestigoMatrimonioAniosArt103", "testigoMatrimonioHabilArt103"] }
  , { unidadId := "art-104", categoria := .regla_determinista, resumen := "Competencia matrimonial de agentes diplomáticos y consulares en el exterior y en Ecuador.", funcionesAsociadas := ["matrimonioConsularValidoArt104"] }
  , { unidadId := "art-105", categoria := .definicion, resumen := "Causales taxativas de terminación del matrimonio.", funcionesAsociadas := ["CausalTerminacionMatrimonioArt105", "terminaMatrimonioArt105"] }
  , { unidadId := "art-106", categoria := .regla_derrotable, resumen := "Disolución del vínculo por divorcio y espera de 1 año para actor en rebeldía salvo último cónyuge.", funcionesAsociadas := ["esperaAniosActorDivorcioRebeldiaArt106", "habilitadoNuevoMatrimonioTrasDivorcioArt106"] }
  , { unidadId := "art-107", categoria := .regla_determinista, resumen := "Divorcio por mutuo consentimiento en procedimiento voluntario conforme COGEP.", funcionesAsociadas := ["divorcioMutuoConsentimientoValidoArt107"] }
  , { unidadId := "art-108", categoria := .no_operativa, resumen := "Remisión normativa pura al Código Orgánico de la Niñez y Adolescencia sobre cuidado de hijos.", funcionesAsociadas := [] }
  , { unidadId := "art-109", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-111", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-112", categoria := .regla_derrotable, resumen := "Derecho del cónyuge no culpable carente de congrua sustentación a la quinta parte (20 %) de bienes.", funcionesAsociadas := ["porcentajeQuintaParteBpsArt112", "complementoQuintaParteArt112"] }
  , { unidadId := "art-113", categoria := .regla_determinista, resumen := "Facultad de solicitar liquidación de sociedad conyugal y quinta parte en el juicio de divorcio.", funcionesAsociadas := ["puedeLiquidarSociedadEnJuicioDivorcioArt113"] }
  , { unidadId := "art-114", categoria := .regla_determinista, resumen := "Revocabilidad de donaciones hechas al cónyuge que hubiere causado el divorcio.", funcionesAsociadas := ["puedeRevocarDonacionesDivorcioArt114"] }
  , { unidadId := "art-115", categoria := .regla_determinista, resumen := "Resolución previa indispensable sobre situación económica y cuidado de hijos menores en divorcio.", funcionesAsociadas := ["procedeSentenciaDivorcioConHijosArt115"] }
  , { unidadId := "art-116", categoria := .regla_determinista, resumen := "Exclusión de patrimonio adquirido por trabajo exclusivo del cónyuge agraviado por abandono injustificado.", funcionesAsociadas := ["excluyeAdquisicionesTrabajoPropioPorAbandonoArt116"] }
  ]

-- ============================================================================
-- 6. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cc_b1_juez_nunca_valida_acto_nulo_art10 :
    juezPuedeDeclararValidoActoArt10 true = false := by
  rfl

theorem thm_cc_b1_menor_18_no_puede_casarse_art83 :
    ∀ (e : Anios), e.valor < 18 → cumpleEdadMinimaMatrimonioArt83 e = false := by
  intro e he
  unfold cumpleEdadMinimaMatrimonioArt83 edadMinimaMatrimonioAniosArt83
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_cc_b1_ventana_concepcion_acotada_art62 :
    ∀ (d : Dias),
      enVentanaConcepcionDerechoArt62 d = true →
      180 ≤ d.valor ∧ d.valor ≤ 300 := by
  intro d hd
  unfold enVentanaConcepcionDerechoArt62 minDiasConcepcionArt62 maxDiasConcepcionArt62 at hd
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
  exact hd

theorem thm_cc_b1_presuncion_derecho_inadmisible_prueba_contraria_art32 :
    ∀ (r : Bool), admitePruebaContrariaArt32 .deDerecho r = false := by
  intro r
  rfl

theorem thm_cc_b1_quinta_parte_nula_si_es_causante_art112 :
    ∀ (b g : CentavosUSD) (c : Bool),
      complementoQuintaParteArt112 b g c true = ⟨0⟩ := by
  intro b g c
  unfold complementoQuintaParteArt112
  simp

theorem thm_cc_b1_declaracion_judicial_sin_reconocimiento_sin_derechos_art25 :
    progenitorTieneDerechosFrenteAHijoArt25 .declaracionJudicial false = false := by
  rfl

theorem thm_cc_b1_nulidad_imprescriptible_vigente_matrimonio_art99 :
    ∀ (a : Anios), accionNulidadMatrimonioEnPlazoArt99 false true a = true := by
  intro a
  rfl

-- ============================================================================
-- 7. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    costumbreConstituyeDerechoArt2 true = true ∧
    costumbreConstituyeDerechoArt2 false = false ∧
    tieneFuerzaObligatoriaInterpretacionArt3 true false = true ∧
    aplicaCodigoCivilSupletorioArt4 true false = false ∧
    promulgacionLeyValidaArt5 true true false false = true ∧
    accionPermitidaArt8 false = true ∧
    actoProhibidoEsNuloArt9 true false = true ∧
    juezPuedeDeclararValidoActoArt10 false = true ∧
    derechoRenunciableArt11 true false = true ∧
    prevaleceDisposicionArt12 true true = true ∧
    leyObligaAHabitanteArt13 true true = true ∧
    sujecionEcuatorianoEnExtranjeroArt14 true true false = true ∧
    aplicaLeyEcuatorianaBienesArt15 true false = true ∧
    instrumentoPublicoExtranjeroValidoArt16 true true = true ∧
    escrituraPrivadaValidaComoPruebaArt17 true = false ∧
    puedeJuezDenegarJusticiaArt18 true = false ∧
    reglaInterpretacionAplicableArt18 true false false false = .tenorLiteralClaro ∧
    procedeConsultaLegislativaArt19 true true = true ∧
    terminoLegalComprendeAmbosSexosArt20 true false false false = true ∧
    gradoConsanguinidadValidoArt22 0 true = false ∧
    gradoConsanguinidadValidoArt22 1 true = true ∧
    gradoConsanguinidadValidoArt22 2 true = true ∧
    gradoConsanguinidadValidoArt22 1 false = false ∧
    gradoConsanguinidadValidoArt22 2 false = true ∧
    gradoConsanguinidadValidoArt22 3 false = true ∧
    filiacionLegalmenteEstablecidaArt24 .matrimonioOUnionHecho = true ∧
    progenitorTieneDerechosFrenteAHijoArt25 .reconocimientoVoluntario false = true ∧
    clasificarHermandadArt26 true true = some .carnal := by
  decide

example :
    parienteDebeSerOidoArt27 false ⟨17⟩ 1 0 false = false ∧
    parienteDebeSerOidoArt27 false ⟨18⟩ 1 0 false = true ∧
    parienteDebeSerOidoArt27 false ⟨19⟩ 1 0 false = true ∧
    parienteDebeSerOidoArt27 false ⟨25⟩ 0 0 false = false ∧
    parienteDebeSerOidoArt27 false ⟨25⟩ 4 0 false = true ∧
    parienteDebeSerOidoArt27 false ⟨25⟩ 5 0 false = false ∧
    parienteDebeSerOidoArt27 false ⟨25⟩ 0 0 true = false ∧
    parienteDebeSerOidoArt27 false ⟨25⟩ 0 1 true = true ∧
    parienteDebeSerOidoArt27 false ⟨25⟩ 0 2 true = true ∧
    parienteDebeSerOidoArt27 false ⟨25⟩ 0 3 true = false ∧
    esRepresentanteLegalArt28 .tutorOCurador = true ∧
    culpaEquivaleADoloArt29 .culpaGraveOLata = true ∧
    culpaEquivaleADoloArt29 culpaPorDefectoArt29 = false ∧
    esFuerzaMayorOCasoFortuitoArt30 true true = true ∧
    esCaucionLegalArt31 .hipoteca = true ∧
    admitePruebaContrariaArt32 .simplementeLegal false = true ∧
    actoEjecutadoEnPlazoArt34 ⟨5⟩ ⟨5⟩ true = true ∧
    actoEjecutadoEnPlazoArt34 ⟨5⟩ ⟨5⟩ false = false ∧
    derechoNaceOExpiraTrasPlazoArt34 ⟨5⟩ ⟨5⟩ true = true ∧
    incluyeDiasFeriadosArt35 false = true ∧
    usaDefinicionLegalMedidaArt36 true false = true ∧
    esDerogacionExpresaArt37 .expresaTotal = true ∧
    normaAnteriorSubsisteTrasDerogacionTacitaArt38 false = true ∧
    leyEspecialAnteriorDerogadaPorGeneralArt39 false = false := by
  decide

example :
    esPersonaReconocidaArt40 .natural = true ∧
    clasificarNacionalidadArt42 true = .ecuatoriano ∧
    esPersonaNaturalArt41 true = true ∧
    igualGoceDerechosCivilesArt43 .extranjero = true ∧
    condicionDomiciliariaArt44 true = .domiciliada ∧
    constituyeDomicilioArt45 true true .civil = true ∧
    domicilioPoliticoEnEcuadorArt46 true true = true ∧
    domicilioCivilEnParteTerritorioArt47 true = true ∧
    determinaDomicilioCivilArt48 true false = true ∧
    presumeAnimoPermanecerPorMeraHabitacionArt49 false false = true ∧
    presumeAnimoPermanecerPorArraigoArt50 true false = true ∧
    conservaDomicilioCivilAnteriorArt51 true true = true ∧
    domicilioCivilEnSeccionArt52 true false = true ∧
    domicilioFuerzaPublicaArt53 true true = true ∧
    residenciaSupleDomicilioCivilArt54 false true = true ∧
    domicilioContractualEspecialValidoArt55 true = true ∧
    aplicaReglaGeneralDomicilioSeccionalArt56 false = true ∧
    domicilioConyugeEsOriginarioArt57 false = true ∧
    domicilioLegalSigueRepresentanteArt58 true false = true ∧
    domicilioDependienteDomesticoSigueEmpleadorArt59 true false = true ∧
    tieneExistenciaLegalNacimientoArt60 true false = true ∧
    debeDiferirSancionAMadreArt61 true true = true ∧
    enVentanaConcepcionDerechoArt62 ⟨179⟩ = false ∧
    enVentanaConcepcionDerechoArt62 ⟨180⟩ = true ∧
    enVentanaConcepcionDerechoArt62 ⟨181⟩ = true ∧
    enVentanaConcepcionDerechoArt62 ⟨299⟩ = true ∧
    enVentanaConcepcionDerechoArt62 ⟨300⟩ = true ∧
    enVentanaConcepcionDerechoArt62 ⟨301⟩ = false ∧
    estadoDerechosNasciturusArt63 true false = .consolidadosPorNacimientoVivo ∧
    personaTerminaArt64 true = true ∧
    aplicaConmorienciaArt65 true false = true ∧
    procedePresuncionMuerteArt66 true true true = true := by
  decide

example :
    declaracionMuertePresuntaOrdinariaValidaArt67 true true true ⟨1⟩ ⟨3⟩ = false ∧
    declaracionMuertePresuntaOrdinariaValidaArt67 true true true ⟨2⟩ ⟨3⟩ = true ∧
    declaracionMuertePresuntaOrdinariaValidaArt67 true true true ⟨3⟩ ⟨3⟩ = true ∧
    declaracionMuertePresuntaOrdinariaValidaArt67 true true true ⟨2⟩ ⟨2⟩ = false ∧
    declaracionMuertePresuntaOrdinariaValidaArt67 true true true ⟨2⟩ ⟨4⟩ = true ∧
    procedePosesionProvisionalArt67 ⟨2⟩ = false ∧
    procedePosesionProvisionalArt67 ⟨3⟩ = true ∧
    procedePosesionProvisionalArt67 ⟨4⟩ = true ∧
    procedePosesionDefinitivaPorPeligroArt67 true true ⟨5⟩ = false ∧
    procedePosesionDefinitivaPorPeligroArt67 true true ⟨6⟩ = true ∧
    procedePosesionDefinitivaPorPeligroArt67 true true ⟨7⟩ = true ∧
    procedePosesionDefinitivaDirectaArt68 ⟨2⟩ ⟨80⟩ = false ∧
    procedePosesionDefinitivaDirectaArt68 ⟨3⟩ ⟨79⟩ = false ∧
    procedePosesionDefinitivaDirectaArt68 ⟨3⟩ ⟨80⟩ = true ∧
    procedePosesionDefinitivaDirectaArt68 ⟨4⟩ ⟨81⟩ = true ∧
    procedePosesionDefinitivaDirectaArt68 ⟨9⟩ ⟨40⟩ = false ∧
    procedePosesionDefinitivaDirectaArt68 ⟨10⟩ ⟨40⟩ = true ∧
    procedePosesionDefinitivaDirectaArt68 ⟨11⟩ ⟨40⟩ = true ∧
    esMeraAusenciaBajoRepresentantesArt69 false true = true ∧
    efectosPosesionProvisionalArt70 true true false = true ∧
    esHerederoPresuntivoArt71 true = true ∧
    cumpleInventarioProvisionalArt72 true = true ∧
    representaSucesionArt73 true = true ∧
    enajenacionBienProvisionalValidaArt74 true false true true = true ∧
    poseedorProvisionalHabilitadoFrutosArt75 true = true ∧
    efectosPosesionDefinitivaArt76 true true = true ∧
    puedeEjercerDerechosSubordinadosAMuerteArt77 true = true ∧
    requiereProbarFechaMuerteDistintaArt78 true = true ∧
    legitimadoRevocatoriaPosesionDefinitivaArt79 .desaparecido = true ∧
    revocatoriaPosesionDefinitivaProcedeArt80 true false true = true := by
  decide

example :
    cumpleEdadMinimaMatrimonioArt83 ⟨17⟩ = false ∧
    cumpleEdadMinimaMatrimonioArt83 ⟨18⟩ = true ∧
    cumpleEdadMinimaMatrimonioArt83 ⟨19⟩ = true ∧
    matrimonioExtranjeroSurtEfectosArt91 true false false = true ∧
    habilitadoCasarseTrasDivorcioExtranjeroArt92 true false = true ∧
    disolucionMatrimonioEnEcuadorValidaArt93 true = true ∧
    surteEfectosMatrimonioPutativoArt94 true true = true ∧
    esImpedimentoDirimenteArt95 .consanguinidadColateralSegundoGrado ⟨25⟩ 1 = false ∧
    esImpedimentoDirimenteArt95 .consanguinidadColateralSegundoGrado ⟨25⟩ 2 = true ∧
    esImpedimentoDirimenteArt95 .consanguinidadColateralSegundoGrado ⟨25⟩ 3 = false ∧
    configuraVicioConsentimientoMatrimonioArt96 .errorIdentidadContrayente = true ∧
    puedeVolverACelebrarseMatrimonioArt97 true true = true ∧
    legitimadoDemandarNulidadArt98 true false true false = true ∧
    accionNulidadMatrimonioEnPlazoArt99 false false ⟨1⟩ = true ∧
    accionNulidadMatrimonioEnPlazoArt99 false false ⟨2⟩ = true ∧
    accionNulidadMatrimonioEnPlazoArt99 false false ⟨3⟩ = false ∧
    celebracionMatrimonioCompetenteArt100 true 1 = false ∧
    celebracionMatrimonioCompetenteArt100 true 2 = true ∧
    celebracionMatrimonioCompetenteArt100 true 3 = false ∧
    comparecenciaContrayenteValidaArt101 true false = true ∧
    cumpleSolemnidadesMatrimonioArt102 ⟨true, true, true, true, true⟩ = true ∧
    testigoMatrimonioHabilArt103 ⟨17⟩ false false = false ∧
    testigoMatrimonioHabilArt103 ⟨18⟩ false false = true ∧
    testigoMatrimonioHabilArt103 ⟨19⟩ false false = true ∧
    matrimonioConsularValidoArt104 true false = true ∧
    terminaMatrimonioArt105 .divorcio = true ∧
    habilitadoNuevoMatrimonioTrasDivorcioArt106 true false ⟨0⟩ = false ∧
    habilitadoNuevoMatrimonioTrasDivorcioArt106 true false ⟨1⟩ = true ∧
    habilitadoNuevoMatrimonioTrasDivorcioArt106 true false ⟨2⟩ = true ∧
    divorcioMutuoConsentimientoValidoArt107 true true = true ∧
    complementoQuintaParteArt112 ⟨10000⟩ ⟨0⟩ true false = ⟨2000⟩ ∧
    puedeLiquidarSociedadEnJuicioDivorcioArt113 true = true ∧
    puedeRevocarDonacionesDivorcioArt114 true = true ∧
    procedeSentenciaDivorcioConHijosArt115 true true = true ∧
    excluyeAdquisicionesTrabajoPropioPorAbandonoArt116 true true = true := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque01
