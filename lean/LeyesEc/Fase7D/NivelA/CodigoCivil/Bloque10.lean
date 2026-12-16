import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque10

Formalización granular integral de las 110 unidades del Bloque10 del
**Código Civil** (`codigo-civil`, `art-994` a `art-1103`):
- Sucesión testamentaria, intestada y mixta; apertura, delación, transmisión, conmoriencia y acervo líquido (Arts. 994–1003)
- Capacidad e indignidad para suceder, prescripción y purga en 5 años (Arts. 1004–1020)
- Sucesión intestada: órdenes sucesorios, representación, cónyuge, hermanos y cuota del Estado con sobrinos (Arts. 1021–1036)
- Testamento en general, solemne abierto y cerrado en el Ecuador, en el extranjero y privilegiados militar/marítimo (Arts. 1037–1083)
- Asignaciones testamentarias: certeza, prohibiciones, objeto, interpretación y condiciones (Arts. 1084–1103).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque10

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-civil"
def codigoPadre : String := "CodigoCivil"
def bloqueId : String := "Bloque10"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-994", "art-995", "art-996", "art-997", "art-998", "art-999", "art-1000", "art-1001"
  , "art-1002", "art-1003", "art-1004", "art-1005", "art-1006", "art-1007", "art-1008", "art-1009"
  , "art-1010", "art-1011", "art-1012", "art-1013", "art-1014", "art-1015", "art-1016", "art-1017"
  , "art-1018", "art-1019", "art-1020", "art-1021", "art-1022", "art-1023", "art-1024", "art-1025"
  , "art-1026", "art-1027", "art-1028", "art-1029", "art-1030", "art-1031", "art-1032", "art-1033"
  , "art-1034", "art-1035", "art-1036", "art-1037", "art-1038", "art-1039", "art-1040", "art-1041"
  , "art-1042", "art-1043", "art-1044", "art-1045", "art-1046", "art-1047", "art-1048", "art-1049"
  , "art-1050", "art-1051", "art-1052", "art-1053", "art-1054", "art-1055", "art-1056", "art-1057"
  , "art-1058", "art-1059", "art-1060", "art-1061", "art-1062", "art-1063", "art-1064", "art-1065"
  , "art-1066", "art-1067", "art-1068", "art-1069", "art-1070", "art-1071", "art-1072", "art-1073"
  , "art-1074", "art-1075", "art-1076", "art-1077", "art-1078", "art-1079", "art-1080", "art-1081"
  , "art-1082", "art-1083", "art-1084", "art-1085", "art-1086", "art-1087", "art-1088", "art-1089"
  , "art-1090", "art-1091", "art-1092", "art-1093", "art-1094", "art-1095", "art-1096", "art-1097"
  , "art-1098", "art-1099", "art-1100", "art-1101", "art-1102", "art-1103"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Art. 994 CC: clasificación de la sucesión según su fuente. -/
inductive NaturalezaSucesionArt994 where
  | testamentaria
  | intestada
  | parteTestamentariaParteIntestada
  deriving DecidableEq, Repr, BEq

/-- Art. 995 CC: concepto de asignación por causa de muerte y asignatario. -/
structure AsignacionPorCausaMuerteArt995 where
  hechaPorLeyOTestamento : Bool
  tieneAsignatario : Bool
  deriving DecidableEq, Repr, BEq

/-- Art. 996 CC: distinción entre herencia (título universal) y legado (título singular). -/
inductive ClaseAsignacionArt996 where
  | herenciaHeredero
  | legadoLegatario
  deriving DecidableEq, Repr, BEq

/-- Art. 1023 CC: categorías de llamados a la sucesión intestada. -/
inductive OrdenLlamadoIntestadoArt1023 where
  | hijos
  | ascendientesYPadres
  | hermanos
  | conyugeSobreviviente
  | estado
  deriving DecidableEq, Repr, BEq

/-- Art. 1024 CC: modos de suceder abintestato (personal vs representación). -/
inductive ModoSucederAbintestatoArt1024 where
  | derechoPersonal
  | derechoRepresentacion
  deriving DecidableEq, Repr, BEq

/-- Art. 1037 CC: elementos esenciales del testamento. -/
structure DefinicionTestamentoArt1037 where
  actoSolemneOMenosSolemne : Bool
  disponeBienesPostMortem : Bool
  facultadRevocarEnVida : Bool
  deriving DecidableEq, Repr, BEq

/-- Art. 1046 CC: clasificación formal de los testamentos. -/
inductive ClasificacionTestamentoArt1046 where
  | solemneAbierto
  | solemneCerrado
  | menosSolemnePrivilegiado
  deriving DecidableEq, Repr, BEq

/-- Art. 1068 CC: especies taxativas de testamentos privilegiados. -/
inductive TestamentoPrivilegiadoArt1068 where
  | militar
  | maritimo
  deriving DecidableEq, Repr, BEq

/-- Art. 1098 CC: estructura de la asignación testamentaria condicional. -/
structure AsignacionCondicionalArt1098 where
  sucesoFuturoEIncierto : Bool
  sujetaAReglasObligacionesCondicionales : Bool
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 997 CC: apertura de la sucesión al fallecimiento en el último domicilio y sujeción a su ley. -/
def aperturaSucesionValidaArt997
    (momentoFallecimiento ultimoDomicilio leyDomicilioApertura excepcionLegalExpresa : Bool) : Bool :=
  momentoFallecimiento && (ultimoDomicilio || excepcionLegalExpresa) &&
  (leyDomicilioApertura || excepcionLegalExpresa)

/-- Art. 998 CC: delación al fallecer o al cumplirse la condición; condición potestativa negativa
    se defiere al fallecer con caución suficiente salvo designación de otro asignatario. -/
def delacionInmediataAlFallecimientoArt998
    (esCondicional esCondicionNoHacerSolaVoluntad rindeCaucionSuficiente asignadoAOtroMientrasPenda : Bool) : Bool :=
  !esCondicional ||
  (esCondicionNoHacerSolaVoluntad && rindeCaucionSuficiente && !asignadoAOtroMientrasPenda)

/-- Art. 999 CC: derecho de transmisión exige derechos no prescritos y aceptación de la herencia del transmitente. -/
def derechoTransmisionProcedeArt999
    (derechosNoPrescritos fallecioSinAceptarNiRepudiar aceptaHerenciaTransmitente : Bool) : Bool :=
  derechosNoPrescritos && fallecioSinAceptarNiRepudiar && aceptaHerenciaTransmitente

/-- Art. 1000 CC: en caso de conmoriencia (Art. 65), ninguna de las personas sucede en bienes de las otras. -/
def sucedeEnCasoConmorienciaArt1000 (enCasoArt65 : Bool) : Bool :=
  !enCasoArt65

/-- Art. 1001 CC: determinación del acervo líquido deduciendo costas/gastos funerales, deudas,
    impuesto progresivo y porción conyugal. -/
def acervoLiquidoSucesorioArt1001
    (acervoBruto costasYFunerales deudasHereditarias impuestoProgresivo porcionConyugal : CentavosUSD) : CentavosUSD :=
  let deducciones :=
    costasYFunerales.valor + deudasHereditarias.valor + impuestoProgresivo.valor + porcionConyugal.valor
  ⟨acervoBruto.valor - deducciones⟩

/-- Art. 1002 CC: alimentos forzosos gravan solo al partícipe gravado; pensiones a no ascendientes ni
    descendientes a prorrata entre herederos sin posibilidad de aumento. -/
def accionAlimentosHerederosArt1002
    (esDescendienteOAscendiente gozabaPensionEnVida pideAumento : Bool) : Bool :=
  !esDescendienteOAscendiente && gozabaPensionEnVida && !pideAumento

/-- Art. 1003 CC: el impuesto a la renta sobre herencias, legados y donaciones se carga a beneficiarios. -/
def impuestoHerenciasACargoBeneficiarioArt1003 (cargadoABeneficiario : Bool) : Bool :=
  cargadoABeneficiario

/-- Art. 1004 CC: regla general de capacidad y dignidad sucesoria salvo declaración legal expresa. -/
def esCapazYDignoSucederArt1004 (declaradoIncapazPorLey declaradoIndignoPorLey : Bool) : Bool :=
  !declaradoIncapazPorLey && !declaradoIndignoPorLey

/-- Art. 1005 CC: existencia al abrirse la sucesión (o del transmitente) y al cumplirse condición;
    personas futuras o por premio válido si existen dentro de `15` años de la apertura. -/
def maxAniosExistenciaFuturaArt1005 : Anios := ⟨15⟩

def capazPorExistenciaArt1005
    (existeAlAbrirOTransmision : Bool) (esPersonaFuturaOPremio : Bool)
    (aniosHastaExistir : Anios) (existeAlCumplirCondicion : Bool) : Bool :=
  existeAlCumplirCondicion &&
  (existeAlAbrirOTransmision ||
   (esPersonaFuturaOPremio && decide (aniosHastaExistir.valor ≤ maxAniosExistenciaFuturaArt1005.valor)))

/-- Art. 1006 CC: incapacidad de cofradías o establecimientos sin personería jurídica, salvo fundación
    que obtenga aprobación legal. -/
def entidadCapazSucederArt1006 (esPersonaJuridica esParaFundacion aprobacionLegalObtenida : Bool) : Bool :=
  esPersonaJuridica || (esParaFundacion && aprobacionLegalObtenida)

/-- Art. 1007 CC: incapacidad del confesor en última enfermedad o `2` años previos, su orden/convento,
    parientes hasta `3`er grado (consang/afin) e iglesia salvo la parroquial propia o cuota abintestato. -/
def maxAniosConfesionHabitualArt1007 : Anios := ⟨2⟩
def maxGradoDeudoConfesorArt1007 : Nat := 3

def incapazPorAsistenciaEspiritualArt1007
    (testamentoEnUltimaEnfermedad confesoEnEnfermedad : Bool)
    (aniosDesdeUltimaConfesionHabitual gradoDeudoConConfesor : Nat)
    (esIglesiaParroquialDelTestador esPorcionAbintestato : Bool) : Bool :=
  testamentoEnUltimaEnfermedad && !esPorcionAbintestato && !esIglesiaParroquialDelTestador &&
  (confesoEnEnfermedad ||
   decide (aniosDesdeUltimaConfesionHabitual ≤ maxAniosConfesionHabitualArt1007.valor) ||
   (gradoDeudoConConfesor ≥ 1 && gradoDeudoConConfesor ≤ maxGradoDeudoConfesorArt1007))

/-- Art. 1008 CC: nulidad absoluta de disposición a favor de incapaz bajo contrato oneroso o interpósita persona. -/
def disposicionAFavorIncapazValidaArt1008 (_disfrazOnerosoOInterpuesta : Bool) : Bool :=
  false

/-- Art. 1009 CC: el incapaz no adquiere mientras no prescriban las acciones de los interesados. -/
def incapazAdquiereAsignacionArt1009 (prescribieronAccionesInteresados : Bool) : Bool :=
  prescribieronAccionesInteresados

/-- Art. 1011 CC: indignidad por no denunciar homicidio del difunto; excepciones de justicia en curso,
    eclesiástico, cónyuge, ascendiente, descendiente, `4`to grado consanguinidad o `2`do de afinidad. -/
def maxGradoConsangExentoDenunciaArt1011 : Nat := 4
def maxGradoAfinExentoDenunciaArt1011 : Nat := 2

def indignoPorNoDenunciarHomicidioArt1011
    (mayorEdad omitioDenunciaTanPrestoPosible justiciaEmpezoProceder : Bool)
    (esEclesiasticoConyugeAscDesc : Bool)
    (gradoConsangConAutor gradoAfinConAutor : Nat) : Bool :=
  let parentescoExento :=
    (gradoConsangConAutor ≥ 1 && gradoConsangConAutor ≤ maxGradoConsangExentoDenunciaArt1011) ||
    (gradoAfinConAutor ≥ 1 && gradoAfinConAutor ≤ maxGradoAfinExentoDenunciaArt1011)
  mayorEdad && omitioDenunciaTanPrestoPosible && !justiciaEmpezoProceder &&
  !esEclesiasticoConyugeAscDesc && !parentescoExento

/-- Art. 1013 CC: indignidad de tutor/curador o albacea testamentario que se excusa sin causa legítima
    o inconveniente grave, salvo asignatario forzoso en su cuantía o si sirve tras rechazo. -/
def indignoPorExcusaCargoArt1013
    (seExcusoSinCausaOInconveniente esAsignatarioForzosoEnCuantia entroAServirTrasRechazo : Bool) : Bool :=
  seExcusoSinCausaOInconveniente && !esAsignatarioForzosoEnCuantia && !entroAServirTrasRechazo

/-- Art. 1014 CC: indignidad por prometer pasar bienes a un incapaz, salvo temor reverencial sin ejecución. -/
def indignoPorPromesaAIncapazArt1014
    (prometioASabiendas porTemorReverencial ejecutoPromesa : Bool) : Bool :=
  prometioASabiendas && (!porTemorReverencial || ejecutoPromesa)

/-- Art. 1015 CC: imposibilidad de alegar indignidades anteriores frente a testamento posterior. -/
def puedeAlegarIndignidadContraTestamentoPosteriorArt1015 (_proboIgnoranciaTestador : Bool) : Bool :=
  false

/-- Art. 1016 CC: indignidad requiere declaración judicial y obliga a restituir con accesiones y frutos. -/
def indignidadSurteEfectoArt1016 (declaradaEnJuicio : Bool) : Bool :=
  declaradaEnJuicio

/-- Art. 1017 CC: la indignidad se purga en `5` años de posesión de la herencia o legado. -/
def aniosPurgaIndignidadArt1017 : Anios := ⟨5⟩

def indignidadPurgadaArt1017 (aniosPosesion : Anios) : Bool :=
  decide (aniosPosesion.valor ≥ aniosPurgaIndignidadArt1017.valor)

/-- Art. 1018 CC: improcedencia de la acción de indignidad contra terceros de buena fe. -/
def accionIndignidadContraTerceroArt1018 (terceroDeBuenaFe : Bool) : Bool :=
  !terceroDeBuenaFe

/-- Art. 1019 CC: transmisión de herencia o legado viciado por indignidad por el tiempo restante de `5` años. -/
def aniosFaltantesPurgaHerederoArt1019 (aniosPosesionAntecesor : Anios) : Anios :=
  ⟨aniosPurgaIndignidadArt1017.valor - aniosPosesionAntecesor.valor⟩

/-- Art. 1020 CC: prohibición a deudores hereditarios o testamentarios de oponer incapacidad o indignidad. -/
def deudorPuedeOponerIncapacidadOIndignidadArt1020 (_esDeudorHereditario : Bool) : Bool :=
  false

/-- Art. 1021 CC: procedencia de la sucesión intestada en ausencia o ineficacia de disposición testamentaria. -/
def procedeSucesionIntestadaArt1021
    (noDispuso dispusoNoConformeDerecho noSurtieronEfecto : Bool) : Bool :=
  noDispuso || dispusoNoConformeDerecho || noSurtieronEfecto

/-- Art. 1022 CC: la ley no atiende al origen de los bienes para reglar la sucesión intestada ni reservas. -/
def atiendeOrigenBienesIntestadaArt1022 (_origenFamiliar : Bool) : Bool :=
  false

/-- Art. 1025 CC: distribución por estirpes en representación y por cabezas en derecho personal. -/
def cuotaPorGrupoSucesorioArt1025 (montoTotal : CentavosUSD) (numeroEstirpesOCabezas : Nat) : CentavosUSD :=
  if numeroEstirpesOCabezas == 0 then ⟨0⟩ else ⟨montoTotal.valor / numeroEstirpesOCabezas⟩

/-- Art. 1026 CC: representación procede únicamente en la descendencia del difunto o de sus hermanos. -/
def procedeRepresentacionArt1026 (enDescendenciaDifunto enDescendenciaHermanos : Bool) : Bool :=
  enDescendenciaDifunto || enDescendenciaHermanos

/-- Art. 1027 CC: procedencia de representación aun respecto de repudiantes, incapaces, indignos o desheredados. -/
def representacionDeInhabilORepudianteArt1027
    (repudioAscendiente esIncapazOIndignoODesheredadoORepudiante : Bool) : Bool :=
  repudioAscendiente || esIncapazOIndignoODesheredadoORepudiante

/-- Art. 1028 CC: los hijos excluyen a los demás herederos sin perjuicio de la porción conyugal. -/
def hijosExcluyenOtrosHerederosArt1028 (existenHijos : Bool) : Bool :=
  existenHijos

/-- Art. 1029 CC: división en partes iguales entre los hijos del difunto. -/
def porcionPorHijoArt1029 (herencia : CentavosUSD) (numeroHijos : Nat) : CentavosUSD :=
  if numeroHijos == 0 then ⟨0⟩ else ⟨herencia.valor / numeroHijos⟩

/-- Art. 1030 CC: sin posteridad, división en `2` partes iguales entre ascendientes más próximos y cónyuge;
    totalidad al sobreviviente si falta la otra línea. -/
def partesOrdenAscendientesConyugeArt1030 : Nat := 2

def porcionConyugeSegundoOrdenArt1030
    (hayAscendientes hayConyuge : Bool) (herencia : CentavosUSD) : CentavosUSD :=
  if !hayConyuge then ⟨0⟩
  else if !hayAscendientes then herencia
  else ⟨herencia.valor / partesOrdenAscendientesConyugeArt1030⟩

/-- Art. 1031 CC: tercer orden (hermanos): cada hermano carnal recibe el doble (`* 2`) que cada medio hermano. -/
def factorHermanoCarnalArt1031 : Nat := 2

def cuotaHermanoCarnalArt1031
    (herencia : CentavosUSD) (numCarnales numMedios : Nat) : CentavosUSD :=
  let totalPartes := numMedios + factorHermanoCarnalArt1031 * numCarnales
  if totalPartes == 0 then ⟨0⟩ else ⟨(herencia.valor * factorHermanoCarnalArt1031) / totalPartes⟩

/-- Art. 1032 CC: concurrencia de sobrinos con el Estado (`1/2` si 1 sobrino, `1/3` si 2, `1/4` si 3 o más). -/
def divisorEstadoUnSobrinoArt1032 : Nat := 2
def divisorEstadoDosSobrinosArt1032 : Nat := 3
def divisorEstadoTresOMasSobrinosArt1032 : Nat := 4

def cuotaEstadoConSobrinosArt1032 (porcionSobrinos : CentavosUSD) (numSobrinos : Nat) : CentavosUSD :=
  if numSobrinos == 0 then porcionSobrinos
  else if numSobrinos == 1 then ⟨porcionSobrinos.valor / divisorEstadoUnSobrinoArt1032⟩
  else if numSobrinos == 2 then ⟨porcionSobrinos.valor / divisorEstadoDosSobrinosArt1032⟩
  else ⟨porcionSobrinos.valor / divisorEstadoTresOMasSobrinosArt1032⟩

/-- Art. 1033 CC: llamamiento final del Estado a falta de todos los herederos abintestato. -/
def heredaEstadoUltimoOrdenArt1033 (existenOtrosHerederosAbintestato : Bool) : Bool :=
  !existenOtrosHerederosAbintestato

/-- Art. 1034 CC: imputación de lo recibido por testamento a la cuota intestada en sucesión mixta,
    reteniendo todo lo testamentario si excede, salvo voluntad expresa del testador. -/
def cuotaIntestadaAdicionalMixtaArt1034
    (voluntadExpresaAcumular : Bool) (cuotaIntestada asignacionTestamentaria : CentavosUSD) : CentavosUSD :=
  if voluntadExpresaAcumular then cuotaIntestada
  else ⟨cuotaIntestada.valor - asignacionTestamentaria.valor⟩

/-- Art. 1035 CC: igualdad de llamamiento abintestato para extranjeros y ecuatorianos. -/
def extranjeroIgualLlamamientoArt1035 (abiertaEnEcuador : Bool) : Bool :=
  abiertaEnEcuador

/-- Art. 1036 CC: preferencia de ecuatorianos sobre bienes situados en Ecuador en sucesión de extranjero. -/
def adjudicacionPreferenteEcuatorianosArt1036 (bienesEnEcuador interesadoEcuatoriano : Bool) : Bool :=
  bienesEnEcuador && interesadoEcuatoriano

/-- Art. 1038 CC: donaciones o promesas revocables por muerte son testamento, salvo entre cónyuges. -/
def requiereSolemnidadesTestamentoArt1038 (revocableHastaMuerte entreConyuges : Bool) : Bool :=
  revocableHastaMuerte && !entreConyuges

/-- Art. 1039 CC: revocabilidad esencial del testamento y nulidad de cláusulas derogatorias futuras. -/
def clausulaIrrevocabilidadValidaArt1039 (_confirmadaJuramento : Bool) : Bool :=
  false

/-- Art. 1040 CC: cédulas o papeles referidos en testamento no integran el testamento. -/
def cedulaReferidaEsParteTestamentoArt1040 (_ordenadoEnTestamento : Bool) : Bool :=
  false

/-- Art. 1041 CC: testamento como acto unipersonal; prohibición de testamento mancomunado (`1` solo otorgante). -/
def maxOtorgantesTestamentoArt1041 : Nat := 1

def testamentoUnipersonalValidoArt1041 (numeroOtorgantes : Nat) : Bool :=
  decide (numeroOtorgantes == maxOtorgantesTestamentoArt1041)

/-- Art. 1042 CC: carácter estrictamente indelegable de la facultad de testar. -/
def facultadTestarDelegableArt1042 (_poderEspecial : Bool) : Bool :=
  false

/-- Art. 1044 CC: momento de calificación de la habilidad para testar (al otorgarse, no sobreviniente). -/
def testamentoValidoPorMomentoCapacidadArt1044
    (inhabilAlOtorgar _inhabilSobreviniente : Bool) : Bool :=
  !inhabilAlOtorgar

/-- Art. 1045 CC: nulidad total del testamento en que haya intervenido la fuerza. -/
def testamentoLibreDeFuerzaArt1045 (intervinoFuerza : Bool) : Bool :=
  !intervinoFuerza

/-- Art. 1047 CC: competencia judicial de apertura y publicación en el último domicilio del testador. -/
def juezCompetenteAperturaArt1047 (esJuezUltimoDomicilio excepcionLegal : Bool) : Bool :=
  esJuezUltimoDomicilio || excepcionLegal

/-- Art. 1048 CC: verificación previa de la muerte del testador salvo muerte presunta legal. -/
def procedeAperturaPublicacionArt1048 (muerteCerciorada muertePresuntaLegal : Bool) : Bool :=
  muerteCerciorada || muertePresuntaLegal

/-- Art. 1049 CC: exigencia de forma escrita para todo testamento solemne. -/
def formaEscritaSolemneCumplidaArt1049 (esEscrito : Bool) : Bool :=
  esEscrito

/-- Art. 1051 CC: habilidad putativa de testigo basada en hechos públicos e ignorancia general,
    admisible para como máximo `1` testigo. -/
def maxTestigosHabilidadPutativaArt1051 : Nat := 1

def habilidadPutativaAdmisibleArt1051
    (testigosPutativos : Nat) (ignoranciaGeneral hechosPublicosPositivos : Bool) : Bool :=
  decide (testigosPutativos ≤ maxTestigosHabilidadPutativaArt1051) &&
  (testigosPutativos == 0 || (ignoranciaGeneral && hechosPublicosPositivos))

/-- Art. 1052 CC: testamento solemne abierto en Ecuador ante notario (o juez civil) y `3` testigos,
    o ante `5` testigos sin notario. -/
def minTestigosAbiertoConNotarioArt1052 : Nat := 3
def minTestigosAbiertoSinNotarioArt1052 : Nat := 5

def quorumTestamentoAbiertoArt1052 (anteNotarioOJuezCivil : Bool) (numeroTestigos : Nat) : Bool :=
  if anteNotarioOJuezCivil then decide (numeroTestigos ≥ minTestigosAbiertoConNotarioArt1052)
  else decide (numeroTestigos ≥ minTestigosAbiertoSinNotarioArt1052)

/-- Art. 1053 CC: unidad de acto y conocimiento de disposiciones por notario y testigos. -/
def presenciaContinuaAbiertoArt1053 (hizoSabedores presenciaIninterrumpidaMismos : Bool) : Bool :=
  hizoSabedores && presenciaIninterrumpidaMismos

/-- Art. 1054 CC: designaciones de identidad, familia, juicio, lugar, fecha y notario en el testamento. -/
def designacionesTestamentoAbiertoCompletasArt1054
    (identidadTestador estadoJuicioYFamilia lugarYFecha datosTestigosYNotario : Bool) : Bool :=
  identidadTestador && estadoJuicioYFamilia && lugarYFecha && datosTestigosYNotario

/-- Art. 1055 CC: lectura íntegra en alta voz por el notario o testigo designado, a la vista del testador. -/
def lecturaAbiertoValidaArt1055 (leidoAltaVozPorNotarioOTestigo testadorALaVista : Bool) : Bool :=
  leidoAltaVozPorNotarioOTestigo && testadorALaVista

/-- Art. 1056 CC: firmas del testador, testigos y notario, o constancia/firma a ruego por impedimento. -/
def firmasTestamentoAbiertoValidasArt1056
    (firmaTestadorOMencionCausa firmanTestigosORuego firmaNotarioSiHubo : Bool) : Bool :=
  firmaTestadorOMencionCausa && firmanTestigosORuego && firmaNotarioSiHubo

/-- Art. 1057 CC: testamento del ciego: solo nuncupativo ante notario y leído `2` veces en alta voz. -/
def lecturasObligatoriasCiegoArt1057 : Nat := 2

def testamentoCiegoValidoArt1057
    (esNuncupativo anteNotarioOEquivalente : Bool)
    (numeroLecturasAltaVoz : Nat) (mencionEspecialEnTestamento : Bool) : Bool :=
  esNuncupativo && anteNotarioOEquivalente &&
  decide (numeroLecturasAltaVoz == lecturasObligatoriasCiegoArt1057) &&
  mencionEspecialEnTestamento

/-- Art. 1058 CC: publicación judicial del testamento otorgado ante `5` testigos sin notario. -/
def testigosPublicacionSinNotarioArt1058 : Nat := 5

def publicacionCincoTestigosValidaArt1058
    (numeroTestigos : Nat) (firmasReconocidasOAbonadas rubricaJudicialEIncorporacion : Bool) : Bool :=
  decide (numeroTestigos ≥ testigosPublicacionSinNotarioArt1058) &&
  firmasReconocidasOAbonadas && rubricaJudicialEIncorporacion

/-- Art. 1059 CC: testamento solemne cerrado ante notario (sin suplencia judicial) y `5` testigos. -/
def minTestigosCerradoArt1059 : Nat := 5

def quorumTestamentoCerradoArt1059 (anteNotarioNoJuez : Bool) (numeroTestigos : Nat) : Bool :=
  anteNotarioNoJuez && decide (numeroTestigos ≥ minTestigosCerradoArt1059)

/-- Art. 1060 CC: prohibición de otorgar testamento cerrado a quien no sepa leer y escribir. -/
def habilParaTestamentoCerradoArt1060 (sabeLeerYEscribir : Bool) : Bool :=
  sabeLeerYEscribir

/-- Art. 1061 CC: presentación de escritura cerrada, cubierta sellada, menciones y firmas sobre cubierta. -/
def otorgamientoTestamentoCerradoValidoArt1061
    (escritoOFirmadoPorTestador cubiertaCerradaSinExtraccion declaracionTestador mencionesYFirmasCubierta actoContinuo : Bool) : Bool :=
  escritoOFirmadoPorTestador && cubiertaCerradaSinExtraccion &&
  declaracionTestador && mencionesYFirmasCubierta && actoContinuo

/-- Art. 1062 CC: testador que no entiende o no es entendido de viva voz: solo cerrado con leyenda autógrafa. -/
def testamentoCerradoSordoNoOralValidoArt1062
    (esCerrado escribioPalabraTestamentoYNombreDeSuLetra cumpleArt1061 : Bool) : Bool :=
  esCerrado && escribioPalabraTestamentoYNombreDeSuLetra && cumpleArt1061

/-- Art. 1063 CC: apertura judicial del testamento cerrado previo reconocimiento de firmas y cubierta. -/
def aperturaCerradoProcedeArt1063
    (presentadoAlJuez firmasNotarioYTestigosReconocidasOAbonadas cubiertaIntacta : Bool) : Bool :=
  presentadoAlJuez && firmasNotarioYTestigosReconocidasOAbonadas && cubiertaIntacta

/-- Art. 1064 CC: nulidad por omisión de solemnidades, salvo omisión de designaciones sin duda de identidad. -/
def testamentoSolemneSubsisteArt1064
    (omisionFormalEsencial soloOmisionDesignacionSinDudaIdentidad : Bool) : Bool :=
  !omisionFormalEsencial || soloOmisionDesignacionSinDudaIdentidad

/-- Art. 1065 CC: validez en Ecuador del testamento escrito otorgado conforme a ley extranjera. -/
def testamentoLeyExtranjeraValidoArt1065
    (esEscrito conformeALeyPaisOtorgamiento autenticidadProbada : Bool) : Bool :=
  esEscrito && conformeALeyPaisOtorgamiento && autenticidadProbada

/-- Art. 1066 CC: validez del testamento consular/diplomático otorgado en el extranjero. -/
def testamentoConsularValidoArt1066
    (ecuatorianoODomiciliadoEcuador funcionarioConsularODiplomatico testigosHabilitados selloLegacionOConsulado : Bool) : Bool :=
  ecuatorianoODomiciliadoEcuador && funcionarioConsularODiplomatico &&
  testigosHabilitados && selloLegacionOConsulado

/-- Art. 1067 CC: visto bueno, rúbrica de páginas y remisión vía MRE para protocolización. -/
def tramiteProtocolizacionConsularArt1067
    (vistoBuenoYRubricaJefeLegacion remitidoPorMREAJuezDomicilioOQuito : Bool) : Bool :=
  vistoBuenoYRubricaJefeLegacion && remitidoPorMREAJuezDomicilioOQuito

/-- Art. 1069 CC: requisitos de testigos en testamentos privilegiados: mayor de `18` años, sano juicio,
    ver/oír/entender al testador y saber leer y escribir si el testamento es escrito. -/
def edadMinimaTestigoPrivilegiadoArt1069 : Nat := 18

def testigoPrivilegiadoHabilArt1069
    (edadAnios : Nat) (sanoJuicio veOyeYEntiende testamentoEscrito sabeLeerYEscribir : Bool) : Bool :=
  decide (edadAnios ≥ edadMinimaTestigoPrivilegiadoArt1069) &&
  sanoJuicio && veOyeYEntiende && (!testamentoEscrito || sabeLeerYEscribir)

/-- Art. 1070 CC: declaración expresa de intención de testar, unidad de personas y continuidad del acto. -/
def solemnidadComunPrivilegiadoArt1070
    (declaracionExpresaIntencion mismosPresentesDeInicioAFin actoContinuo : Bool) : Bool :=
  declaracionExpresaIntencion && mismosPresentesDeInicioAFin && actoContinuo

/-- Art. 1071 CC: funcionario habilitado en testamento militar (capitán+, médico/capellán si enfermo,
    u oficial de destacamento). -/
def funcionarioMilitarHabilitadoArt1071
    (capitanOSuperior enfermoOHeridoAnteCapellanOMedico enDestacamentoAnteComandante : Bool) : Bool :=
  capitanOSuperior || enfermoOHeridoAnteCapellanOMedico || enDestacamentoAnteComandante

/-- Art. 1072 CC: firmas del testador (o mención), empleado y `3` testigos en testamento militar. -/
def testigosTestamentoMilitarArt1072 : Nat := 3

def testamentoMilitarFormalizadoArt1072
    (firmaOMencionTestador firmaEmpleado : Bool) (numeroTestigos : Nat) : Bool :=
  firmaOMencionTestador && firmaEmpleado && decide (numeroTestigos ≥ testigosTestamentoMilitarArt1072)

/-- Art. 1073 CC: presupuesto fáctico habilitante del testamento militar (expedición en marcha o plaza sitiada). -/
def habilitadoParaTestarMilitarmenteArt1073 (enExpedicionMarchaOCampana enPlazaSitiada : Bool) : Bool :=
  enExpedicionMarchaOCampana || enPlazaSitiada

/-- Art. 1074 CC: caducidad del testamento militar si el testador sobrevive a los `90` días subsiguientes
    al cese de las circunstancias habilitantes. -/
def plazoCaducidadMilitarDiasArt1074 : Dias := ⟨90⟩

def testamentoMilitarVigenteArt1074
    (fallecioAntesCese : Bool) (diasDesdeCeseHastaMuerte : Dias) : Bool :=
  fallecioAntesCese || decide (diasDesdeCeseHastaMuerte.valor ≤ plazoCaducidadMilitarDiasArt1074.valor)

/-- Art. 1075 CC: visto bueno, rúbrica de páginas y remisión al Ministerio de Defensa Nacional. -/
def remisionMilitarMinDefensaValidaArt1075
    (vistoBuenoYRubricaJefeOComandante remitidoAMinDefensa : Bool) : Bool :=
  vistoBuenoYRubricaJefeOComandante && remitidoAMinDefensa

/-- Art. 1076 CC: testamento militar cerrado conforme al Art. 1061 y visado del Art. 1075. -/
def testamentoMilitarCerradoValidoArt1076 (cumpleArt1061AnteAutoridadMilitar cubiertaVisadaYRemitida : Bool) : Bool :=
  cumpleArt1061AnteAutoridadMilitar && cubiertaVisadaYRemitida

/-- Art. 1077 CC: testamento marítimo a bordo de buque ecuatoriano de guerra en alta mar ante comandante
    o segundo, `3` testigos y duplicado con las mismas firmas. -/
def testigosTestamentoMaritimoArt1077 : Nat := 3

def testamentoMaritimoValidoArt1077
    (buqueGuerraEnAltaMar anteComandanteOSegundo : Bool)
    (numeroTestigos : Nat) (duplicadoConMismasFirmas : Bool) : Bool :=
  buqueGuerraEnAltaMar && anteComandanteOSegundo &&
  decide (numeroTestigos ≥ testigosTestamentoMaritimoArt1077) && duplicadoConMismasFirmas

/-- Art. 1078 CC: custodia del testamento marítimo entre papeles importantes y anotación en el diario. -/
def custodiaMaritimaCumplidaArt1078 (guardadoPapelesImportantes anotadoEnDiarioNave : Bool) : Bool :=
  guardadoPapelesImportantes && anotadoEnDiarioNave

/-- Art. 1079 CC: entrega de ejemplar al agente diplomático/consular o capitán de puerto para remisión al
    Ministerio de Defensa Nacional. -/
def entregaEjemplarMaritimoValidaArt1079
    (entregadoAAgenteOCapitanPuerto reciboYNotaDiario remitidoMinDefensa : Bool) : Bool :=
  entregadoAAgenteOCapitanPuerto && reciboYNotaDiario && remitidoMinDefensa

/-- Art. 1080 CC: legitimación para testar marítimamente extensible a toda persona a bordo en alta mar. -/
def legitimadoTestarMaritimoArt1080 (aBordoBuqueGuerraAltaMar : Bool) : Bool :=
  aBordoBuqueGuerraAltaMar

/-- Art. 1081 CC: testamento marítimo vale solo si testador fallece antes de desembarcar o dentro de `90` días
    subsiguientes al desembarco definitivo. -/
def plazoCaducidadMaritimoDiasArt1081 : Dias := ⟨90⟩

def testamentoMaritimoVigenteArt1081
    (fallecioAntesDesembarcoDefinitivo : Bool) (diasDesdeDesembarco : Dias) : Bool :=
  fallecioAntesDesembarcoDefinitivo ||
  decide (diasDesdeDesembarco.valor ≤ plazoCaducidadMaritimoDiasArt1081.valor)

/-- Art. 1082 CC: testamento marítimo cerrado conforme al Art. 1061, Art. 1078 y copia de sobrescrito. -/
def testamentoMaritimoCerradoValidoArt1082
    (cumpleArt1061AnteComandante cumpleArt1078 remitidaCopiaSobrescrito : Bool) : Bool :=
  cumpleArt1061AnteComandante && cumpleArt1078 && remitidaCopiaSobrescrito

/-- Art. 1083 CC: facultad de testar en buques mercantes bajo bandera ecuatoriana ante capitán, segundo o piloto. -/
def testamentoBuqueMercanteValidoArt1083
    (buqueMercanteBanderaEcuatoriana anteCapitanSegundoOPiloto cumpleArts1077Y1079 : Bool) : Bool :=
  buqueMercanteBanderaEcuatoriana && anteCapitanSegundoOPiloto && cumpleArts1077Y1079

/-- Art. 1084 CC: determinación del asignatario salvo objetos de beneficencia, alma o pobres. -/
def asignatarioValidoArt1084 (personaCiertaYDeterminada objetoBeneficenciaAlmaOPobres : Bool) : Bool :=
  personaCiertaYDeterminada || objetoBeneficenciaAlmaOPobres

/-- Art. 1085 CC: error en nombre o calidad no vicia la asignación si no hay duda sobre la persona. -/
def errorNombreNoViciaArt1085 (sinDudaSobrePersona : Bool) : Bool :=
  sinDudaSobrePersona

/-- Art. 1086 CC: ineficacia de asignación motivada determinadamente por un error de hecho. -/
def asignacionConErrorDeterminanteValidaArt1086 (sinErrorNoHabriaTenidoLugar : Bool) : Bool :=
  !sinErrorNoHabriaTenidoLugar

/-- Art. 1087 CC: invalidez de disposiciones captatorias recíprocas. -/
def disposicionCaptatoriaValidaArt1087 (_condicionReciproca : Bool) : Bool :=
  false

/-- Art. 1088 CC: invalidez de disposición testamentaria dada a conocer solo por sí, no o señal. -/
def disposicionPorSiONoValidaArt1088 (_respuestaASeñal : Bool) : Bool :=
  false

/-- Art. 1089 CC: prohibición de asignaciones a favor del notario, empleado, testigos, cónyuge,
    parientes cercanos o empleados domésticos. -/
def asignacionANotarioOTestigosValidaArt1089 (esNotarioTestigoOAllegadoArt1089 : Bool) : Bool :=
  !esNotarioTestigoOAllegadoArt1089

/-- Art. 1090 CC: acreedor cuyo crédito consta únicamente en el testamento es tratado como legatario
    para las prohibiciones del Art. 1089. -/
def acreedorSoloPorTestamentoEsLegatarioArt1090 (constaSoloEnTestamento : Bool) : Bool :=
  constaSoloEnTestamento

/-- Art. 1091 CC: prohibición de dejar la elección del asignatario al puro arbitrio ajeno. -/
def eleccionPuroArbitrioAjenoValidaArt1091 (_entreNumeroPersonas : Bool) : Bool :=
  false

/-- Art. 1092 CC: asignación indeterminada a parientes favorece al grado consanguíneo más próximo
    (con representación), o concurre grado inmediato si hubo uno solo al testar. -/
def incluyeGradoInmediatoParientesArt1092 (unoSoloEnGradoMasProximoAlTestar : Bool) : Bool :=
  unoSoloEnGradoMasProximoAlTestar

/-- Art. 1093 CC: nulidad de asignación ambigua cuando no se sabe a cuál de dos o más personas designó. -/
def asignacionAmbiguaDosPersonasValidaArt1093 (_dosPosibles : Bool) : Bool :=
  false

/-- Art. 1094 CC: objeto determinado o determinable de la asignación, salvo objeto de beneficencia
    que el juez determina oyendo a herederos. -/
def objetoAsignacionValidoArt1094 (universalOEspecieOGeneroDeterminable objetoBeneficenciaExpresado : Bool) : Bool :=
  universalOEspecieOGeneroDeterminable || objetoBeneficenciaExpresado

/-- Art. 1095 CC: obligación de cumplir asignación dejada al arbitrio de quien (o su cónyuge/pariente)
    aprovecha rehusarla, salvo justo motivo probado. -/
def obligadoCumplirArbitrioArt1095 (aprovechaAObligadoOAllegados proboJustoMotivo : Bool) : Bool :=
  aprovechaAObligadoOAllegados && !proboJustoMotivo

/-- Art. 1096 CC: transferencia de cargas en acrecimiento/sustitución y delación subsidiaria a los
    beneficiarios de gravámenes si todos repudian. -/
def defiereABeneficiariosGravamenesArt1096 (repudiadaPorTodosLosLlamadosPorGravada : Bool) : Bool :=
  repudiadaPorTodosLosLlamadosPorGravada

/-- Art. 1099 CC: condición de hecho presente o pasado al testar no suspende: si existe se mira como
    no escrita; si no existe, no vale la disposición. -/
def disposicionCondicionPresenteOPasadaValeArt1099 (hechoExisteOHaExistido : Bool) : Bool :=
  hechoExisteOHaExistido

/-- Art. 1100 CC: condición sobre hecho ya ocurrido en vida del testador: solo exige repetición si
    el testador lo supo y el hecho puede repetirse. -/
def exigeRepeticionHechoOcurridoArt1100 (testadorLoSupoAlTestar puedeRepetirse : Bool) : Bool :=
  testadorLoSupoAlTestar && puedeRepetirse

/-- Art. 1101 CC: la condición de no impugnar el testamento no abarca demandas de nulidad formal. -/
def condicionNoImpugnarImpideNulidadFormaArt1101 (_impuestaEnTestamento : Bool) : Bool :=
  false

/-- Art. 1102 CC: condición de no contraer matrimonio se tiene por no escrita salvo limitación a antes
    de los `18` años de edad. -/
def edadLimiteCondicionMatrimonioArt1102 : Nat := 18

def condicionNoCasarseValidaArt1102 (limitadaAAntesEdadAnios : Nat) (esIlimitada : Bool) : Bool :=
  !esIlimitada && decide (limitadaAAntesEdadAnios ≤ edadLimiteCondicionMatrimonioArt1102)

/-- Art. 1103 CC: condición de permanecer en viudedad se tiene por no puesta salvo tener `1` o más hijos
    del anterior matrimonio al tiempo de deferirse la asignación. -/
def minHijosCondicionViudedadArt1103 : Nat := 1

def condicionViudedadValidaArt1103 (hijosMatrimonioAnteriorAlDeferirse : Nat) : Bool :=
  decide (hijosMatrimonioAnteriorAlDeferirse ≥ minHijosCondicionViudedadArt1103)

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque10 (110/110 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-994", categoria := .definicion, resumen := "Definición de sucesión testamentaria, intestada o abintestato y mixta.", funcionesAsociadas := ["NaturalezaSucesionArt994"] }
  , { unidadId := "art-995", categoria := .definicion, resumen := "Definición legal de asignaciones por causa de muerte y asignatario.", funcionesAsociadas := ["AsignacionPorCausaMuerteArt995"] }
  , { unidadId := "art-996", categoria := .definicion, resumen := "Distinción entre herencia/heredero (universal) y legado/legatario (singular).", funcionesAsociadas := ["ClaseAsignacionArt996"] }
  , { unidadId := "art-997", categoria := .regla_derrotable, resumen := "Apertura de la sucesión al fallecimiento en el último domicilio y sujeción a su ley salvo excepciones.", funcionesAsociadas := ["aperturaSucesionValidaArt997"] }
  , { unidadId := "art-998", categoria := .regla_derrotable, resumen := "Delación al fallecer o cumplirse condición, y excepción de condición potestativa negativa con caución.", funcionesAsociadas := ["delacionInmediataAlFallecimientoArt998"] }
  , { unidadId := "art-999", categoria := .regla_determinista, resumen := "Derecho de transmisión sujeto a no prescripción y aceptación de la herencia del transmitente.", funcionesAsociadas := ["derechoTransmisionProcedeArt999"] }
  , { unidadId := "art-1000", categoria := .regla_determinista, resumen := "Exclusión sucesoria recíproca en el supuesto de conmoriencia del Art. 65.", funcionesAsociadas := ["sucedeEnCasoConmorienciaArt1000"] }
  , { unidadId := "art-1001", categoria := .regla_determinista, resumen := "Deducciones previas de la masa hereditaria para determinar el acervo líquido.", funcionesAsociadas := ["acervoLiquidoSucesorioArt1001"] }
  , { unidadId := "art-1002", categoria := .regla_determinista, resumen := "Régimen de alimentos debidos por ley y acción a prorrata sin aumento de pensionados no ascendientes/descendientes.", funcionesAsociadas := ["accionAlimentosHerederosArt1002"] }
  , { unidadId := "art-1003", categoria := .regla_determinista, resumen := "Imputación del impuesto a la renta sobre herencias, legados y donaciones a cada beneficiario.", funcionesAsociadas := ["impuestoHerenciasACargoBeneficiarioArt1003"] }
  , { unidadId := "art-1004", categoria := .regla_derrotable, resumen := "Presunción general de capacidad y dignidad sucesoria salvo exclusión legal.", funcionesAsociadas := ["esCapazYDignoSucederArt1004"] }
  , { unidadId := "art-1005", categoria := .regla_derrotable, resumen := "Capacidad por existencia al abrirse o dentro de 15 años para personas futuras o premios.", funcionesAsociadas := ["maxAniosExistenciaFuturaArt1005", "capazPorExistenciaArt1005"] }
  , { unidadId := "art-1006", categoria := .regla_derrotable, resumen := "Incapacidad de entidades sin personería jurídica salvo asignación para fundación aprobada.", funcionesAsociadas := ["entidadCapazSucederArt1006"] }
  , { unidadId := "art-1007", categoria := .regla_derrotable, resumen := "Incapacidad testamentaria del confesor en última enfermedad o 2 años previos y deudos hasta 3er grado.", funcionesAsociadas := ["maxAniosConfesionHabitualArt1007", "maxGradoDeudoConfesorArt1007", "incapazPorAsistenciaEspiritualArt1007"] }
  , { unidadId := "art-1008", categoria := .regla_determinista, resumen := "Nulidad absoluta de disposiciones a incapaces disfrazadas o por interpósita persona.", funcionesAsociadas := ["disposicionAFavorIncapazValidaArt1008"] }
  , { unidadId := "art-1009", categoria := .regla_determinista, resumen := "Imposibilidad de adquisición por el incapaz mientras no prescriban acciones de interesados.", funcionesAsociadas := ["incapazAdquiereAsignacionArt1009"] }
  , { unidadId := "art-1010", categoria := .no_operativa, resumen := "Unidad no operativa (estado inconstitucional en corpus por Sentencia CC 10-24-IN/25).", funcionesAsociadas := [] }
  , { unidadId := "art-1011", categoria := .regla_derrotable, resumen := "Indignidad por omisión de denuncia de homicidio y excepciones por parentesco (4to consang / 2do afin).", funcionesAsociadas := ["maxGradoConsangExentoDenunciaArt1011", "maxGradoAfinExentoDenunciaArt1011", "indignoPorNoDenunciarHomicidioArt1011"] }
  , { unidadId := "art-1012", categoria := .no_operativa, resumen := "Unidad no operativa (estado inconstitucional en corpus por Sentencia CC 10-24-IN/25).", funcionesAsociadas := [] }
  , { unidadId := "art-1013", categoria := .regla_derrotable, resumen := "Indignidad de tutor, curador o albacea testamentario que se excusa sin causa legítima.", funcionesAsociadas := ["indignoPorExcusaCargoArt1013"] }
  , { unidadId := "art-1014", categoria := .regla_derrotable, resumen := "Indignidad por prometer pasar bienes a incapaz y excepción de temor reverencial no ejecutado.", funcionesAsociadas := ["indignoPorPromesaAIncapazArt1014"] }
  , { unidadId := "art-1015", categoria := .regla_determinista, resumen := "Inoponibilidad de indignidades anteriores frente a testamento posterior.", funcionesAsociadas := ["puedeAlegarIndignidadContraTestamentoPosteriorArt1015"] }
  , { unidadId := "art-1016", categoria := .regla_determinista, resumen := "Necesidad de declaración judicial de indignidad y restitución con accesiones y frutos.", funcionesAsociadas := ["indignidadSurteEfectoArt1016"] }
  , { unidadId := "art-1017", categoria := .regla_determinista, resumen := "Purga de la indignidad en 5 años de posesión de la herencia o legado.", funcionesAsociadas := ["aniosPurgaIndignidadArt1017", "indignidadPurgadaArt1017"] }
  , { unidadId := "art-1018", categoria := .regla_determinista, resumen := "Improcedencia de la acción de indignidad contra terceros de buena fe.", funcionesAsociadas := ["accionIndignidadContraTerceroArt1018"] }
  , { unidadId := "art-1019", categoria := .regla_determinista, resumen := "Transmisión del vicio de indignidad a los herederos por el tiempo restante de 5 años.", funcionesAsociadas := ["aniosFaltantesPurgaHerederoArt1019"] }
  , { unidadId := "art-1020", categoria := .regla_determinista, resumen := "Prohibición a deudores hereditarios o testamentarios de oponer incapacidad o indignidad.", funcionesAsociadas := ["deudorPuedeOponerIncapacidadOIndignidadArt1020"] }
  , { unidadId := "art-1021", categoria := .regla_determinista, resumen := "Ámbito de procedencia de la sucesión intestada ante falta o ineficacia de testamento.", funcionesAsociadas := ["procedeSucesionIntestadaArt1021"] }
  , { unidadId := "art-1022", categoria := .regla_determinista, resumen := "Irrelevancia del origen de los bienes en la sucesión intestada.", funcionesAsociadas := ["atiendeOrigenBienesIntestadaArt1022"] }
  , { unidadId := "art-1023", categoria := .definicion, resumen := "Enumeración legal de llamados a la sucesión intestada.", funcionesAsociadas := ["OrdenLlamadoIntestadoArt1023"] }
  , { unidadId := "art-1024", categoria := .definicion, resumen := "Modos de suceder abintestato por derecho personal o derecho de representación.", funcionesAsociadas := ["ModoSucederAbintestatoArt1024"] }
  , { unidadId := "art-1025", categoria := .regla_determinista, resumen := "Herencia por estirpes en representación y por cabezas en derecho personal.", funcionesAsociadas := ["cuotaPorGrupoSucesorioArt1025"] }
  , { unidadId := "art-1026", categoria := .regla_determinista, resumen := "Límite de la representación a la descendencia del difunto o de sus hermanos.", funcionesAsociadas := ["procedeRepresentacionArt1026"] }
  , { unidadId := "art-1027", categoria := .regla_determinista, resumen := "Representación de quien repudió o es incapaz, indigno o desheredado.", funcionesAsociadas := ["representacionDeInhabilORepudianteArt1027"] }
  , { unidadId := "art-1028", categoria := .regla_determinista, resumen := "Primer orden: exclusión de demás herederos por los hijos sin perjuicio de porción conyugal.", funcionesAsociadas := ["hijosExcluyenOtrosHerederosArt1028"] }
  , { unidadId := "art-1029", categoria := .regla_determinista, resumen := "División en partes iguales entre los hijos del causante.", funcionesAsociadas := ["porcionPorHijoArt1029"] }
  , { unidadId := "art-1030", categoria := .regla_determinista, resumen := "Segundo orden: división en 2 mitades entre ascendientes más próximos y cónyuge.", funcionesAsociadas := ["partesOrdenAscendientesConyugeArt1030", "porcionConyugeSegundoOrdenArt1030"] }
  , { unidadId := "art-1031", categoria := .regla_determinista, resumen := "Tercer orden: hermanos carnales reciben cuota doble respecto de medios hermanos.", funcionesAsociadas := ["factorHermanoCarnalArt1031", "cuotaHermanoCarnalArt1031"] }
  , { unidadId := "art-1032", categoria := .regla_determinista, resumen := "Cuota del Estado en concurrencia con sobrinos: 1/2 con 1, 1/3 con 2, 1/4 con 3 o más.", funcionesAsociadas := ["divisorEstadoUnSobrinoArt1032", "divisorEstadoDosSobrinosArt1032", "divisorEstadoTresOMasSobrinosArt1032", "cuotaEstadoConSobrinosArt1032"] }
  , { unidadId := "art-1033", categoria := .regla_determinista, resumen := "Sucesión del Estado a falta de todos los herederos abintestato.", funcionesAsociadas := ["heredaEstadoUltimoOrdenArt1033"] }
  , { unidadId := "art-1034", categoria := .regla_derrotable, resumen := "Regla de sucesión mixta e imputación de lo testamentario a la cuota intestada salvo voluntad expresa.", funcionesAsociadas := ["cuotaIntestadaAdicionalMixtaArt1034"] }
  , { unidadId := "art-1035", categoria := .regla_determinista, resumen := "Igualdad de derechos sucesorios abintestato para extranjeros en Ecuador.", funcionesAsociadas := ["extranjeroIgualLlamamientoArt1035"] }
  , { unidadId := "art-1036", categoria := .regla_determinista, resumen := "Derecho de adjudicación preferente de ecuatorianos sobre bienes en Ecuador de causante extranjero.", funcionesAsociadas := ["adjudicacionPreferenteEcuatorianosArt1036"] }
  , { unidadId := "art-1037", categoria := .definicion, resumen := "Definición estructural del testamento y su revocabilidad esencial.", funcionesAsociadas := ["DefinicionTestamentoArt1037"] }
  , { unidadId := "art-1038", categoria := .regla_derrotable, resumen := "Equiparación de donaciones revocables a testamentos salvo entre cónyuges.", funcionesAsociadas := ["requiereSolemnidadesTestamentoArt1038"] }
  , { unidadId := "art-1039", categoria := .regla_determinista, resumen := "Revocabilidad esencial de disposiciones testamentarias y nulidad de cláusulas derogatorias.", funcionesAsociadas := ["clausulaIrrevocabilidadValidaArt1039"] }
  , { unidadId := "art-1040", categoria := .regla_determinista, resumen := "Inoponibilidad testamentaria de cédulas o papeles referidos en el testamento.", funcionesAsociadas := ["cedulaReferidaEsParteTestamentoArt1040"] }
  , { unidadId := "art-1041", categoria := .regla_determinista, resumen := "Carácter unipersonal (1 otorgante) del testamento y nulidad de testamentos conjuntos.", funcionesAsociadas := ["maxOtorgantesTestamentoArt1041", "testamentoUnipersonalValidoArt1041"] }
  , { unidadId := "art-1042", categoria := .regla_determinista, resumen := "Indelegabilidad absoluta de la facultad de testar.", funcionesAsociadas := ["facultadTestarDelegableArt1042"] }
  , { unidadId := "art-1043", categoria := .no_operativa, resumen := "Unidad no operativa (estado inconstitucional en corpus por Sentencia CC 10-24-IN/25).", funcionesAsociadas := [] }
  , { unidadId := "art-1044", categoria := .regla_determinista, resumen := "Calificación de capacidad al momento de testar; validez frente a inhabilidad sobreviniente.", funcionesAsociadas := ["testamentoValidoPorMomentoCapacidadArt1044"] }
  , { unidadId := "art-1045", categoria := .regla_determinista, resumen := "Nulidad integral del testamento otorgado con intervención de fuerza.", funcionesAsociadas := ["testamentoLibreDeFuerzaArt1045"] }
  , { unidadId := "art-1046", categoria := .definicion, resumen := "Clasificación del testamento en solemne (abierto o cerrado) y menos solemne o privilegiado.", funcionesAsociadas := ["ClasificacionTestamentoArt1046"] }
  , { unidadId := "art-1047", categoria := .regla_determinista, resumen := "Competencia del juez del último domicilio para apertura y publicación testamentaria.", funcionesAsociadas := ["juezCompetenteAperturaArt1047"] }
  , { unidadId := "art-1048", categoria := .regla_derrotable, resumen := "Certeza previa de la muerte del testador salvo muerte presunta legal.", funcionesAsociadas := ["procedeAperturaPublicacionArt1048"] }
  , { unidadId := "art-1049", categoria := .regla_determinista, resumen := "Exigencia de forma escrita en todo testamento solemne.", funcionesAsociadas := ["formaEscritaSolemneCumplidaArt1049"] }
  , { unidadId := "art-1050", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Derogatoria Séptima del COGEP (sin texto vigente).", funcionesAsociadas := [] }
  , { unidadId := "art-1051", categoria := .regla_determinista, resumen := "Habilidad putativa de testigo admisible para un máximo de 1 testigo.", funcionesAsociadas := ["maxTestigosHabilidadPutativaArt1051", "habilidadPutativaAdmisibleArt1051"] }
  , { unidadId := "art-1052", categoria := .regla_determinista, resumen := "Quórum de testamento solemne abierto: notario/juez civil y 3 testigos, o 5 testigos.", funcionesAsociadas := ["minTestigosAbiertoConNotarioArt1052", "minTestigosAbiertoSinNotarioArt1052", "quorumTestamentoAbiertoArt1052"] }
  , { unidadId := "art-1053", categoria := .regla_determinista, resumen := "Esencia del testamento abierto: comunicación a notario y testigos con presencia continua.", funcionesAsociadas := ["presenciaContinuaAbiertoArt1053"] }
  , { unidadId := "art-1054", categoria := .regla_determinista, resumen := "Menciones obligatorias de identidad, juicio, familia, testigos, fecha y notario.", funcionesAsociadas := ["designacionesTestamentoAbiertoCompletasArt1054"] }
  , { unidadId := "art-1055", categoria := .regla_determinista, resumen := "Lectura íntegra en alta voz a vista y oído de los intervinientes.", funcionesAsociadas := ["lecturaAbiertoValidaArt1055"] }
  , { unidadId := "art-1056", categoria := .regla_determinista, resumen := "Conclusión del acto con firmas o constancia/firma a ruego.", funcionesAsociadas := ["firmasTestamentoAbiertoValidasArt1056"] }
  , { unidadId := "art-1057", categoria := .regla_determinista, resumen := "Testamento del ciego: solo abierto ante notario y leído 2 veces en alta voz.", funcionesAsociadas := ["lecturasObligatoriasCiegoArt1057", "testamentoCiegoValidoArt1057"] }
  , { unidadId := "art-1058", categoria := .regla_determinista, resumen := "Publicación judicial del testamento otorgado ante 5 testigos sin notario.", funcionesAsociadas := ["testigosPublicacionSinNotarioArt1058", "publicacionCincoTestigosValidaArt1058"] }
  , { unidadId := "art-1059", categoria := .regla_determinista, resumen := "Testamento solemne cerrado ante notario (sin suplencia de juez) y 5 testigos.", funcionesAsociadas := ["minTestigosCerradoArt1059", "quorumTestamentoCerradoArt1059"] }
  , { unidadId := "art-1060", categoria := .regla_determinista, resumen := "Requisito de saber leer y escribir para otorgar testamento cerrado.", funcionesAsociadas := ["habilParaTestamentoCerradoArt1060"] }
  , { unidadId := "art-1061", categoria := .regla_determinista, resumen := "Solemnidades esenciales, cubierta cerrada y firmas del testamento cerrado.", funcionesAsociadas := ["otorgamientoTestamentoCerradoValidoArt1061"] }
  , { unidadId := "art-1062", categoria := .regla_determinista, resumen := "Régimen del testador que no puede entender o ser entendido de viva voz.", funcionesAsociadas := ["testamentoCerradoSordoNoOralValidoArt1062"] }
  , { unidadId := "art-1063", categoria := .regla_determinista, resumen := "Apertura judicial del testamento cerrado previo reconocimiento de firmas y cubierta.", funcionesAsociadas := ["aperturaCerradoProcedeArt1063"] }
  , { unidadId := "art-1064", categoria := .regla_derrotable, resumen := "Nulidad por omisión de solemnidades salvo omisión accidental sin duda de identidad.", funcionesAsociadas := ["testamentoSolemneSubsisteArt1064"] }
  , { unidadId := "art-1065", categoria := .regla_determinista, resumen := "Validez en Ecuador de testamento escrito otorgado conforme a la ley extranjera.", funcionesAsociadas := ["testamentoLeyExtranjeraValidoArt1065"] }
  , { unidadId := "art-1066", categoria := .regla_determinista, resumen := "Requisitos del testamento otorgado en el extranjero ante agente consular o diplomático.", funcionesAsociadas := ["testamentoConsularValidoArt1066"] }
  , { unidadId := "art-1067", categoria := .regla_determinista, resumen := "Visto bueno, rúbrica y remisión por Cancillería para protocolización en Ecuador.", funcionesAsociadas := ["tramiteProtocolizacionConsularArt1067"] }
  , { unidadId := "art-1068", categoria := .definicion, resumen := "Enumeración taxativa de testamentos privilegiados: militar y marítimo.", funcionesAsociadas := ["TestamentoPrivilegiadoArt1068"] }
  , { unidadId := "art-1069", categoria := .regla_determinista, resumen := "Capacidad de testigos en testamentos privilegiados: mayor de 18 años, sano juicio y alfabetismo si escrito.", funcionesAsociadas := ["edadMinimaTestigoPrivilegiadoArt1069", "testigoPrivilegiadoHabilArt1069"] }
  , { unidadId := "art-1070", categoria := .regla_determinista, resumen := "Solemnidades comunes de los testamentos privilegiados: intención expresa, unidad y continuidad.", funcionesAsociadas := ["solemnidadComunPrivilegiadoArt1070"] }
  , { unidadId := "art-1071", categoria := .regla_determinista, resumen := "Autoridades receptoras del testamento militar en tiempo de guerra.", funcionesAsociadas := ["funcionarioMilitarHabilitadoArt1071"] }
  , { unidadId := "art-1072", categoria := .regla_determinista, resumen := "Firmas y quórum de 3 testigos en el testamento militar.", funcionesAsociadas := ["testigosTestamentoMilitarArt1072", "testamentoMilitarFormalizadoArt1072"] }
  , { unidadId := "art-1073", categoria := .regla_determinista, resumen := "Presupuesto de expedición en marcha/campaña o plaza sitiada para testar militarmente.", funcionesAsociadas := ["habilitadoParaTestarMilitarmenteArt1073"] }
  , { unidadId := "art-1074", categoria := .regla_determinista, resumen := "Caducidad del testamento militar tras sobrevivir 90 días al cese de las circunstancias.", funcionesAsociadas := ["plazoCaducidadMilitarDiasArt1074", "testamentoMilitarVigenteArt1074"] }
  , { unidadId := "art-1075", categoria := .regla_determinista, resumen := "Visto bueno, rúbrica y remisión del testamento militar al Ministerio de Defensa Nacional.", funcionesAsociadas := ["remisionMilitarMinDefensaValidaArt1075"] }
  , { unidadId := "art-1076", categoria := .regla_determinista, resumen := "Modalidad cerrada del testamento militar sujeta al Art. 1061 y Art. 1075.", funcionesAsociadas := ["testamentoMilitarCerradoValidoArt1076"] }
  , { unidadId := "art-1077", categoria := .regla_determinista, resumen := "Testamento marítimo en buque de guerra en alta mar ante comandante, 3 testigos y duplicado.", funcionesAsociadas := ["testigosTestamentoMaritimoArt1077", "testamentoMaritimoValidoArt1077"] }
  , { unidadId := "art-1078", categoria := .regla_determinista, resumen := "Custodia del testamento marítimo y asiento en el diario de la nave.", funcionesAsociadas := ["custodiaMaritimaCumplidaArt1078"] }
  , { unidadId := "art-1079", categoria := .regla_determinista, resumen := "Entrega del ejemplar en puerto extranjero o nacional y remisión al Ministerio de Defensa.", funcionesAsociadas := ["entregaEjemplarMaritimoValidaArt1079"] }
  , { unidadId := "art-1080", categoria := .regla_determinista, resumen := "Extensión de legitimación del testamento marítimo a toda persona a bordo en alta mar.", funcionesAsociadas := ["legitimadoTestarMaritimoArt1080"] }
  , { unidadId := "art-1081", categoria := .regla_determinista, resumen := "Caducidad del testamento marítimo si no fallece a bordo o dentro de 90 días del desembarco.", funcionesAsociadas := ["plazoCaducidadMaritimoDiasArt1081", "testamentoMaritimoVigenteArt1081"] }
  , { unidadId := "art-1082", categoria := .regla_determinista, resumen := "Testamento marítimo cerrado ante comandante o segundo y remisión de copia del sobrescrito.", funcionesAsociadas := ["testamentoMaritimoCerradoValidoArt1082"] }
  , { unidadId := "art-1083", categoria := .regla_determinista, resumen := "Testamento en buques mercantes bajo bandera ecuatoriana ante capitán, segundo o piloto.", funcionesAsociadas := ["testamentoBuqueMercanteValidoArt1083"] }
  , { unidadId := "art-1084", categoria := .regla_derrotable, resumen := "Certeza y determinación del asignatario salvo objetos de beneficencia, alma o pobres.", funcionesAsociadas := ["asignatarioValidoArt1084"] }
  , { unidadId := "art-1085", categoria := .regla_determinista, resumen := "Irrelevancia del error en nombre o calidad cuando no existe duda sobre la persona.", funcionesAsociadas := ["errorNombreNoViciaArt1085"] }
  , { unidadId := "art-1086", categoria := .regla_determinista, resumen := "Ineficacia de asignación motivada determinadamente por error de hecho.", funcionesAsociadas := ["asignacionConErrorDeterminanteValidaArt1086"] }
  , { unidadId := "art-1087", categoria := .regla_determinista, resumen := "Nulidad de disposiciones testamentarias captatorias.", funcionesAsociadas := ["disposicionCaptatoriaValidaArt1087"] }
  , { unidadId := "art-1088", categoria := .regla_determinista, resumen := "Nulidad de disposiciones expresadas únicamente mediante sí, no o señal a pregunta.", funcionesAsociadas := ["disposicionPorSiONoValidaArt1088"] }
  , { unidadId := "art-1089", categoria := .regla_determinista, resumen := "Invalidez de asignaciones a favor del notario, empleado, testigos, cónyuge, parientes o domésticos.", funcionesAsociadas := ["asignacionANotarioOTestigosValidaArt1089"] }
  , { unidadId := "art-1090", categoria := .regla_determinista, resumen := "Equiparación a legatario del acreedor cuyo crédito conste solo por el testamento.", funcionesAsociadas := ["acreedorSoloPorTestamentoEsLegatarioArt1090"] }
  , { unidadId := "art-1091", categoria := .regla_determinista, resumen := "Prohibición de remitir la elección del asignatario al puro arbitrio ajeno.", funcionesAsociadas := ["eleccionPuroArbitrioAjenoValidaArt1091"] }
  , { unidadId := "art-1092", categoria := .regla_derrotable, resumen := "Interpretación de asignación indeterminada a parientes según grado más próximo y representación.", funcionesAsociadas := ["incluyeGradoInmediatoParientesArt1092"] }
  , { unidadId := "art-1093", categoria := .regla_determinista, resumen := "Nulidad de asignación ambigua entre dos o más personas indistinguibles.", funcionesAsociadas := ["asignacionAmbiguaDosPersonasValidaArt1093"] }
  , { unidadId := "art-1094", categoria := .regla_mixta, resumen := "Determinabilidad objetiva de la asignación y determinación judicial en objetos de beneficencia.", funcionesAsociadas := ["objetoAsignacionValidoArt1094"] }
  , { unidadId := "art-1095", categoria := .regla_derrotable, resumen := "Asignación al arbitrio del obligado interesado (o parientes/cónyuge) exigible salvo justo motivo.", funcionesAsociadas := ["obligadoCumplirArbitrioArt1095"] }
  , { unidadId := "art-1096", categoria := .regla_determinista, resumen := "Transferencia de cargas y delación subsidiaria a beneficiarios de gravámenes ante repudio total.", funcionesAsociadas := ["defiereABeneficiariosGravamenesArt1096"] }
  , { unidadId := "art-1097", categoria := .estandar_abierto { unidadId := "art-1097", conceptoIndeterminado := "Voluntad del testador claramente manifestada atendiendo más a la sustancia que a las palabras", motivoAbstencion := "Canon hermenéutico abierto que pondera el sentido sustancial de la voluntad testamentaria frente al tenor literal.", autoridadInterprete := "Juez de lo Civil competente" }, resumen := "Estándar abierto de prevalencia sustancial de la voluntad del testador.", funcionesAsociadas := [] }
  , { unidadId := "art-1098", categoria := .definicion, resumen := "Definición de asignación testamentaria condicional y su remisión estructural.", funcionesAsociadas := ["AsignacionCondicionalArt1098"] }
  , { unidadId := "art-1099", categoria := .regla_determinista, resumen := "Efecto de condición sobre hecho presente o pasado al momento de testar.", funcionesAsociadas := ["disposicionCondicionPresenteOPasadaValeArt1099"] }
  , { unidadId := "art-1100", categoria := .regla_determinista, resumen := "Régimen de condición futura sobre hecho ya cumplido en vida del testador.", funcionesAsociadas := ["exigeRepeticionHechoOcurridoArt1100"] }
  , { unidadId := "art-1101", categoria := .regla_determinista, resumen := "Inaplicabilidad de la condición de no impugnar el testamento frente a nulidades de forma.", funcionesAsociadas := ["condicionNoImpugnarImpideNulidadFormaArt1101"] }
  , { unidadId := "art-1102", categoria := .regla_derrotable, resumen := "Nulidad de condición de no contraer matrimonio salvo limitación a antes de los 18 años.", funcionesAsociadas := ["edadLimiteCondicionMatrimonioArt1102", "condicionNoCasarseValidaArt1102"] }
  , { unidadId := "art-1103", categoria := .regla_derrotable, resumen := "Nulidad de condición de viudedad salvo existencia de 1 o más hijos del matrimonio anterior.", funcionesAsociadas := ["minHijosCondicionViudedadArt1103", "condicionViudedadValidaArt1103"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cc_b10_acervo_liquido_acotado_por_bruto_art1001 :
    ∀ (b c d imp pc : CentavosUSD),
      (acervoLiquidoSucesorioArt1001 b c d imp pc).valor ≤ b.valor := by
  intro b c d imp pc
  unfold acervoLiquidoSucesorioArt1001
  exact Nat.sub_le b.valor _

theorem thm_cc_b10_hermanos_carnales_doble_medios_art1031 :
    ∀ (h : CentavosUSD) (nc nm : Nat),
      (cuotaHermanoCarnalArt1031 h nc nm).valor ≤ (h.valor * 2) := by
  intro h nc nm
  unfold cuotaHermanoCarnalArt1031 factorHermanoCarnalArt1031
  dsimp only
  by_cases h0 : nm + 2 * nc = 0
  · simp [h0]
  · have hbe : ((nm + 2 * nc) == 0) = false := beq_false_of_ne h0
    rw [hbe]
    simp only [Bool.false_eq_true, ↓reduceIte]
    have hpos : 1 ≤ nm + 2 * nc := Nat.pos_of_ne_zero h0
    exact Nat.div_le_of_le_mul (Nat.le_mul_of_pos_left _ hpos)

theorem thm_cc_b10_cuota_estado_sobrinos_acotada_mitad_art1032 :
    ∀ (p : CentavosUSD) (n : Nat),
      n ≥ 1 →
      (cuotaEstadoConSobrinosArt1032 p n).valor ≤ p.valor / 2 := by
  intro p n hn
  unfold cuotaEstadoConSobrinosArt1032 divisorEstadoUnSobrinoArt1032
    divisorEstadoDosSobrinosArt1032 divisorEstadoTresOMasSobrinosArt1032
  have hn0 : (n == 0) = false := by
    cases n with
    | zero => omega
    | succ _ => rfl
  simp only [hn0, Bool.false_eq_true, ↓reduceIte]
  split
  · exact Nat.le_refl _
  · split
    · exact Nat.div_le_div_left (by omega) (by omega)
    · exact Nat.div_le_div_left (by omega) (by omega)

theorem thm_cc_b10_testamento_unipersonal_rechaza_pluralidad_art1041 :
    ∀ (n : Nat), n > 1 → testamentoUnipersonalValidoArt1041 n = false := by
  intro n hn
  unfold testamentoUnipersonalValidoArt1041 maxOtorgantesTestamentoArt1041
  simp only [decide_eq_false_iff_not, beq_iff_eq]
  omega

theorem thm_cc_b10_indignidad_purgada_tras_cinco_anios_art1017 :
    ∀ (a : Anios), a.valor ≥ 5 → indignidadPurgadaArt1017 a = true := by
  intro a ha
  unfold indignidadPurgadaArt1017 aniosPurgaIndignidadArt1017
  simp only [decide_eq_true_eq]
  exact ha

theorem thm_cc_b10_deudores_nunca_oponen_indignidad_art1020 :
    ∀ (b : Bool), deudorPuedeOponerIncapacidadOIndignidadArt1020 b = false := by
  intro b
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    aperturaSucesionValidaArt997 true true true false = true ∧
    aperturaSucesionValidaArt997 false true true false = false ∧
    delacionInmediataAlFallecimientoArt998 false false false false = true ∧
    delacionInmediataAlFallecimientoArt998 true true true true = false ∧
    derechoTransmisionProcedeArt999 true true true = true ∧
    derechoTransmisionProcedeArt999 true true false = false ∧
    sucedeEnCasoConmorienciaArt1000 true = false ∧
    sucedeEnCasoConmorienciaArt1000 false = true ∧
    acervoLiquidoSucesorioArt1001 ⟨1000⟩ ⟨100⟩ ⟨200⟩ ⟨50⟩ ⟨150⟩ = ⟨500⟩ ∧
    accionAlimentosHerederosArt1002 false true false = true ∧
    accionAlimentosHerederosArt1002 false true true = false ∧
    impuestoHerenciasACargoBeneficiarioArt1003 true = true ∧
    esCapazYDignoSucederArt1004 false false = true ∧
    esCapazYDignoSucederArt1004 true false = false ∧
    capazPorExistenciaArt1005 false true ⟨14⟩ true = true ∧
    capazPorExistenciaArt1005 false true ⟨15⟩ true = true ∧
    capazPorExistenciaArt1005 false true ⟨16⟩ true = false ∧
    entidadCapazSucederArt1006 false true true = true ∧
    entidadCapazSucederArt1006 false true false = false ∧
    incapazPorAsistenciaEspiritualArt1007 true false 1 0 false false = true ∧
    incapazPorAsistenciaEspiritualArt1007 true false 2 0 false false = true ∧
    incapazPorAsistenciaEspiritualArt1007 true false 3 0 false false = false ∧
    incapazPorAsistenciaEspiritualArt1007 true false 99 1 false false = true ∧
    incapazPorAsistenciaEspiritualArt1007 true false 99 3 false false = true ∧
    incapazPorAsistenciaEspiritualArt1007 true false 99 4 false false = false := by
  decide

example :
    disposicionAFavorIncapazValidaArt1008 true = false ∧
    incapazAdquiereAsignacionArt1009 true = true ∧
    incapazAdquiereAsignacionArt1009 false = false ∧
    indignoPorNoDenunciarHomicidioArt1011 true true false false 0 0 = true ∧
    indignoPorNoDenunciarHomicidioArt1011 true true false false 1 0 = false ∧
    indignoPorNoDenunciarHomicidioArt1011 true true false false 4 0 = false ∧
    indignoPorNoDenunciarHomicidioArt1011 true true false false 5 0 = true ∧
    indignoPorNoDenunciarHomicidioArt1011 true true false false 0 1 = false ∧
    indignoPorNoDenunciarHomicidioArt1011 true true false false 0 2 = false ∧
    indignoPorNoDenunciarHomicidioArt1011 true true false false 0 3 = true ∧
    indignoPorExcusaCargoArt1013 true false false = true ∧
    indignoPorExcusaCargoArt1013 true true false = false ∧
    indignoPorPromesaAIncapazArt1014 true true false = false ∧
    indignoPorPromesaAIncapazArt1014 true true true = true ∧
    puedeAlegarIndignidadContraTestamentoPosteriorArt1015 true = false ∧
    indignidadSurteEfectoArt1016 true = true ∧
    indignidadPurgadaArt1017 ⟨4⟩ = false ∧
    indignidadPurgadaArt1017 ⟨5⟩ = true ∧
    indignidadPurgadaArt1017 ⟨6⟩ = true ∧
    accionIndignidadContraTerceroArt1018 true = false ∧
    aniosFaltantesPurgaHerederoArt1019 ⟨2⟩ = ⟨3⟩ ∧
    aniosFaltantesPurgaHerederoArt1019 ⟨5⟩ = ⟨0⟩ ∧
    deudorPuedeOponerIncapacidadOIndignidadArt1020 true = false ∧
    procedeSucesionIntestadaArt1021 true false false = true ∧
    atiendeOrigenBienesIntestadaArt1022 true = false := by
  decide

example :
    cuotaPorGrupoSucesorioArt1025 ⟨1000⟩ 4 = ⟨250⟩ ∧
    procedeRepresentacionArt1026 true false = true ∧
    procedeRepresentacionArt1026 false false = false ∧
    representacionDeInhabilORepudianteArt1027 false true = true ∧
    hijosExcluyenOtrosHerederosArt1028 true = true ∧
    porcionPorHijoArt1029 ⟨900⟩ 3 = ⟨300⟩ ∧
    porcionConyugeSegundoOrdenArt1030 true true ⟨1000⟩ = ⟨500⟩ ∧
    porcionConyugeSegundoOrdenArt1030 false true ⟨1000⟩ = ⟨1000⟩ ∧
    cuotaHermanoCarnalArt1031 ⟨300⟩ 1 1 = ⟨200⟩ ∧
    cuotaEstadoConSobrinosArt1032 ⟨1200⟩ 0 = ⟨1200⟩ ∧
    cuotaEstadoConSobrinosArt1032 ⟨1200⟩ 1 = ⟨600⟩ ∧
    cuotaEstadoConSobrinosArt1032 ⟨1200⟩ 2 = ⟨400⟩ ∧
    cuotaEstadoConSobrinosArt1032 ⟨1200⟩ 3 = ⟨300⟩ ∧
    cuotaEstadoConSobrinosArt1032 ⟨1200⟩ 4 = ⟨300⟩ ∧
    heredaEstadoUltimoOrdenArt1033 false = true ∧
    cuotaIntestadaAdicionalMixtaArt1034 false ⟨1000⟩ ⟨400⟩ = ⟨600⟩ ∧
    extranjeroIgualLlamamientoArt1035 true = true ∧
    adjudicacionPreferenteEcuatorianosArt1036 true true = true ∧
    requiereSolemnidadesTestamentoArt1038 true false = true ∧
    requiereSolemnidadesTestamentoArt1038 true true = false ∧
    clausulaIrrevocabilidadValidaArt1039 true = false ∧
    cedulaReferidaEsParteTestamentoArt1040 true = false ∧
    testamentoUnipersonalValidoArt1041 0 = false ∧
    testamentoUnipersonalValidoArt1041 1 = true ∧
    testamentoUnipersonalValidoArt1041 2 = false ∧
    facultadTestarDelegableArt1042 true = false ∧
    testamentoValidoPorMomentoCapacidadArt1044 false true = true ∧
    testamentoValidoPorMomentoCapacidadArt1044 true false = false ∧
    testamentoLibreDeFuerzaArt1045 false = true := by
  decide

example :
    juezCompetenteAperturaArt1047 true false = true ∧
    procedeAperturaPublicacionArt1048 false true = true ∧
    formaEscritaSolemneCumplidaArt1049 true = true ∧
    habilidadPutativaAdmisibleArt1051 0 false false = true ∧
    habilidadPutativaAdmisibleArt1051 1 true true = true ∧
    habilidadPutativaAdmisibleArt1051 2 true true = false ∧
    quorumTestamentoAbiertoArt1052 true 2 = false ∧
    quorumTestamentoAbiertoArt1052 true 3 = true ∧
    quorumTestamentoAbiertoArt1052 true 4 = true ∧
    quorumTestamentoAbiertoArt1052 false 4 = false ∧
    quorumTestamentoAbiertoArt1052 false 5 = true ∧
    quorumTestamentoAbiertoArt1052 false 6 = true ∧
    presenciaContinuaAbiertoArt1053 true true = true ∧
    designacionesTestamentoAbiertoCompletasArt1054 true true true true = true ∧
    lecturaAbiertoValidaArt1055 true true = true ∧
    firmasTestamentoAbiertoValidasArt1056 true true true = true ∧
    testamentoCiegoValidoArt1057 true true 1 true = false ∧
    testamentoCiegoValidoArt1057 true true 2 true = true ∧
    testamentoCiegoValidoArt1057 true true 3 true = false ∧
    publicacionCincoTestigosValidaArt1058 4 true true = false ∧
    publicacionCincoTestigosValidaArt1058 5 true true = true ∧
    publicacionCincoTestigosValidaArt1058 6 true true = true ∧
    quorumTestamentoCerradoArt1059 true 4 = false ∧
    quorumTestamentoCerradoArt1059 true 5 = true ∧
    quorumTestamentoCerradoArt1059 true 6 = true ∧
    habilParaTestamentoCerradoArt1060 true = true := by
  decide

example :
    otorgamientoTestamentoCerradoValidoArt1061 true true true true true = true ∧
    testamentoCerradoSordoNoOralValidoArt1062 true true true = true ∧
    aperturaCerradoProcedeArt1063 true true true = true ∧
    testamentoSolemneSubsisteArt1064 true false = false ∧
    testamentoSolemneSubsisteArt1064 true true = true ∧
    testamentoLeyExtranjeraValidoArt1065 true true true = true ∧
    testamentoConsularValidoArt1066 true true true true = true ∧
    tramiteProtocolizacionConsularArt1067 true true = true ∧
    testigoPrivilegiadoHabilArt1069 17 true true true true = false ∧
    testigoPrivilegiadoHabilArt1069 18 true true true true = true ∧
    testigoPrivilegiadoHabilArt1069 19 true true true true = true ∧
    solemnidadComunPrivilegiadoArt1070 true true true = true ∧
    funcionarioMilitarHabilitadoArt1071 true false false = true ∧
    testamentoMilitarFormalizadoArt1072 true true 2 = false ∧
    testamentoMilitarFormalizadoArt1072 true true 3 = true ∧
    testamentoMilitarFormalizadoArt1072 true true 4 = true ∧
    habilitadoParaTestarMilitarmenteArt1073 true false = true ∧
    testamentoMilitarVigenteArt1074 false ⟨89⟩ = true ∧
    testamentoMilitarVigenteArt1074 false ⟨90⟩ = true ∧
    testamentoMilitarVigenteArt1074 false ⟨91⟩ = false ∧
    remisionMilitarMinDefensaValidaArt1075 true true = true ∧
    testamentoMilitarCerradoValidoArt1076 true true = true := by
  decide

example :
    testamentoMaritimoValidoArt1077 true true 2 true = false ∧
    testamentoMaritimoValidoArt1077 true true 3 true = true ∧
    testamentoMaritimoValidoArt1077 true true 4 true = true ∧
    custodiaMaritimaCumplidaArt1078 true true = true ∧
    entregaEjemplarMaritimoValidaArt1079 true true true = true ∧
    legitimadoTestarMaritimoArt1080 true = true ∧
    testamentoMaritimoVigenteArt1081 false ⟨89⟩ = true ∧
    testamentoMaritimoVigenteArt1081 false ⟨90⟩ = true ∧
    testamentoMaritimoVigenteArt1081 false ⟨91⟩ = false ∧
    testamentoMaritimoCerradoValidoArt1082 true true true = true ∧
    testamentoBuqueMercanteValidoArt1083 true true true = true ∧
    asignatarioValidoArt1084 true false = true ∧
    errorNombreNoViciaArt1085 true = true ∧
    asignacionConErrorDeterminanteValidaArt1086 true = false ∧
    disposicionCaptatoriaValidaArt1087 true = false ∧
    disposicionPorSiONoValidaArt1088 true = false ∧
    asignacionANotarioOTestigosValidaArt1089 true = false ∧
    acreedorSoloPorTestamentoEsLegatarioArt1090 true = true ∧
    eleccionPuroArbitrioAjenoValidaArt1091 true = false ∧
    incluyeGradoInmediatoParientesArt1092 true = true ∧
    asignacionAmbiguaDosPersonasValidaArt1093 true = false ∧
    objetoAsignacionValidoArt1094 false true = true ∧
    obligadoCumplirArbitrioArt1095 true false = true ∧
    defiereABeneficiariosGravamenesArt1096 true = true ∧
    disposicionCondicionPresenteOPasadaValeArt1099 true = true ∧
    exigeRepeticionHechoOcurridoArt1100 true true = true ∧
    condicionNoImpugnarImpideNulidadFormaArt1101 true = false ∧
    condicionNoCasarseValidaArt1102 17 false = true ∧
    condicionNoCasarseValidaArt1102 18 false = true ∧
    condicionNoCasarseValidaArt1102 19 false = false ∧
    condicionViudedadValidaArt1103 0 = false ∧
    condicionViudedadValidaArt1103 1 = true ∧
    condicionViudedadValidaArt1103 2 = true := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque10
