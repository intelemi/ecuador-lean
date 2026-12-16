import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque07

Formalización granular integral de las 110 unidades del Bloque07 del
**Código Civil** (`codigo-civil`, Arts. 664–773):
- Accesión de frutos civiles y accesión del suelo: aluvión, avulsión (1 año),
  inundación, mutación de cauce, brazos y nuevas islas (mitad diámetro) (Arts. 664–672)
- Accesión de mueble a mueble y de mueble a inmueble: adjunción, especificación,
  mezcla, edificación y plantación (Arts. 673–685)
- De la tradición: requisitos, error, entrega mueble, inscripción inmobiliaria
  (3 parajes en finca no inscrita), servidumbres y derechos personales (Arts. 686–714)
- De la posesión: regular/irregular, justo título, buena fe, vicios, mera tenencia,
  adquisición, conservación y pérdida (Arts. 715–746; Art. 738 inconstitucional)
- De la propiedad fiduciaria: constitución, condición máxima de 15 años,
  sustitución, prohibición sucesiva, expensas (rebaja 1/10 por año >10) (Arts. 747–773).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque07

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-civil"
def codigoPadre : String := "CodigoCivil"
def bloqueId : String := "Bloque07"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-664", "art-665", "art-666", "art-667", "art-668", "art-669", "art-670", "art-671"
  , "art-672", "art-673", "art-674", "art-675", "art-676", "art-677", "art-678", "art-679"
  , "art-680", "art-681", "art-682", "art-683", "art-684", "art-685", "art-686", "art-687"
  , "art-688", "art-689", "art-690", "art-691", "art-692", "art-693", "art-694", "art-695"
  , "art-696", "art-697", "art-698", "art-699", "art-700", "art-701", "art-702", "art-703"
  , "art-704", "art-705", "art-706", "art-707", "art-708", "art-709", "art-710", "art-711"
  , "art-712", "art-713", "art-714", "art-715", "art-716", "art-717", "art-718", "art-719"
  , "art-720", "art-721", "art-722", "art-723", "art-724", "art-725", "art-726", "art-727"
  , "art-728", "art-729", "art-730", "art-731", "art-732", "art-733", "art-734", "art-735"
  , "art-736", "art-737", "art-738", "art-739", "art-740", "art-741", "art-742", "art-743"
  , "art-744", "art-745", "art-746", "art-747", "art-748", "art-749", "art-750", "art-751"
  , "art-752", "art-753", "art-754", "art-755", "art-756", "art-757", "art-758", "art-759"
  , "art-760", "art-761", "art-762", "art-763", "art-764", "art-765", "art-766", "art-767"
  , "art-768", "art-769", "art-770", "art-771", "art-772", "art-773"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

structure CaracteristicasAluvionArt665 where
  aumentoRiberaMarRioOLago : Bool
  retiroLentoEImperceptible : Bool
  deriving DecidableEq, Repr, BEq

inductive TitularTerrenoAluvionArt666 where
  | heredadesRiberenas
  | estadoPorPuertoHabilitado
  | riberaOCauceNoAccede
  deriving DecidableEq, Repr, BEq

inductive TitularSueloAvulsionArt668 where
  | duenoOriginalParaLlevarse
  | duenoSitioDestino
  deriving DecidableEq, Repr, BEq

inductive TipoIslaNuevaArt672 where
  | ocupadaAlternativamentePorAguas
  | brazosQueVuelvenAJuntarse
  | islaEnRioMasCercanaAUnaRibera
  | islaEnRioEquidistanteAmbasRiberas
  | aluvionSobreIslaDeRio
  | islaEnLago
  deriving DecidableEq, Repr, BEq

structure ConfiguraAdjuncionArt673 where
  dosCosasMuebles : Bool
  diferentesDuenos : Bool
  seJuntanUnaConOtra : Bool
  puedenSepararseYSubsistir : Bool
  deriving DecidableEq, Repr, BEq

inductive PrincipalAdjuncionArt675 where
  | primeraCosa
  | segundaCosa
  | indeterminadaPorEstimacion
  deriving DecidableEq, Repr, BEq

inductive TitularEspecificacionArt678 where
  | duenoMateriaPagandoHechura
  | especificanteIndemnizandoPerjuicios
  | comunidadProRata
  deriving DecidableEq, Repr, BEq

inductive TitularMezclaArt679 where
  | comunidadProindivisoProRata
  | duenoMateriaSuperiorPagandoResto
  deriving DecidableEq, Repr, BEq

inductive SancionUsoSinJustaCausaArt683 where
  | sinSancionPorJustaCausaOExcesoObraDeBuenaFe
  | pierdeLoSuyoYPagaPerjuicios
  | pierdeYPagaPerjuiciosMasAccionPenal
  deriving DecidableEq, Repr, BEq

inductive OpcionDuenoTerrenoEdificadoArt685 where
  | hacerSuyoPagandoIndemnizacionesPosesorias
  | cobrarJustoPrecioEInteresesORentaYPerjuicios
  | obligadoAPagarValorObraParaRecobrar
  deriving DecidableEq, Repr, BEq

structure ElementosTradicionArt686 where
  entregaCosa : Bool
  facultadEIntencionTransferir : Bool
  capacidadEIntencionAdquirir : Bool
  deriving DecidableEq, Repr, BEq

inductive MedioTradicionMuebleArt700 where
  | aprehensionMaterialPresente
  | mostrandosela
  | entregaLlavesLugarGuarda
  | encargoPonerADisposicion
  | traditioBreviManuOConstitutumPossessorium
  deriving DecidableEq, Repr, BEq

inductive DerechoRealInmobiliarioArt702 where
  | dominio
  | usufructo
  | uso
  | habitacion
  | servidumbre
  | hipoteca
  deriving DecidableEq, Repr, BEq

inductive TipoDisposicionInmuebleHereditarioArt704 where
  | disposicionDeConsunoHerederos
  | disposicionIndividualPorHerederoAdjudicatario
  deriving DecidableEq, Repr, BEq

structure RequisitosInscripcionArt706 where
  exhibeCopiaAutenticaYDisposicion : Bool
  constaFechaNaturalezaYFechaTitulo : Bool
  constanPartesYDesignacionCosa : Bool
  constaOficinaArchivoYFirmaRegistrador : Bool
  deriving DecidableEq, Repr, BEq

inductive TipoActoEspecialInscripcionArt707 where
  | testamento
  | sentenciaODecreto
  | actoParticion
  deriving DecidableEq, Repr, BEq

structure ElementosPosesionArt715 where
  tenenciaCosaDeterminada : Bool
  animoSenorODueno : Bool
  deriving DecidableEq, Repr, BEq

inductive CalidadPosesionArt717 where
  | regular
  | irregular
  deriving DecidableEq, Repr, BEq

inductive NaturalezaTituloArt718 where
  | constitutivoOcupacionAccesionPrescripcion
  | translaticioVentaPermutaDonacionParticion
  | sentenciaSobreDerechosLitigiosos
  | transaccionDeclarativaPreexistente
  | transaccionTranslativaObjetoNoDisputado
  deriving DecidableEq, Repr, BEq

inductive DefectoTituloArt719 where
  | falsificado
  | conferidoPorFalsoRepresentante
  | vicioDeNulidad
  | meramentePutativoSinRespaldoJudicial
  | putativoConPosesionEfectivaOTestamentoReconocido
  deriving DecidableEq, Repr, BEq

inductive VicioPosesionArt724 where
  | violenta
  | clandestina
  | sinVicio
  deriving DecidableEq, Repr, BEq

inductive TituloMeraTenenciaArt729 where
  | acreedorPrendario
  | secuestre
  | usufructuario
  | usuario
  | habitador
  | otroReconociendoDominioAjeno
  deriving DecidableEq, Repr, BEq

inductive CausalCancelacionInscripcionArt743 where
  | voluntadPartes
  | nuevaInscripcionTransferencia
  | decisionJudicial
  | subsisteInscripcion
  deriving DecidableEq, Repr, BEq

inductive ModoLimitacionDominioArt747 where
  | propiedadFiduciariaCondicional
  | usufructoUsoOHabitacion
  | patrimonioFamiliar
  | servidumbre
  deriving DecidableEq, Repr, BEq

structure ConceptoFideicomisoArt748 where
  propiedadSujetaACondicion : Bool
  gravamenPasoAOtraPersona : Bool
  deriving DecidableEq, Repr, BEq

inductive ObjetoFideicomisoArt749 where
  | totalidadHerencia
  | cuotaDeterminadaHerencia
  | unoOMasCuerposCiertos
  | cosaIndeterminadaNoCuerpoCierto
  deriving DecidableEq, Repr, BEq

inductive TitularFiduciarioSupletorioArt761 where
  | fiduciarioDesignado
  | constituyenteViviente
  | herederosConstituyente
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 664 CC: los frutos civiles pertenecen al dueño con la misma regla y limitación
    que los frutos naturales. -/
def frutosCivilesPertenecenADuenoArt664 (esDuenoCosa sinLimitacionLegalOContractual : Bool) : Bool :=
  esDuenoCosa && sinLimitacionLegalOContractual

/-- Art. 665 CC: verifica la definición legal de aluvión. -/
def esAluvionArt665 (c : CaracteristicasAluvionArt665) : Bool :=
  c.aumentoRiberaMarRioOLago && c.retiroLentoEImperceptible

/-- Art. 666 CC: titularidad del terreno de aluvión y exclusión de creces/bajas periódicas
    y puertos habilitados. -/
def asignarTerrenoAluvionArt666 (esPuertoHabilitado crecesYBajasPeriodicas : Bool) : TitularTerrenoAluvionArt666 :=
  if crecesYBajasPeriodicas then .riberaOCauceNoAccede
  else if esPuertoHabilitado then .estadoPorPuertoHabilitado
  else .heredadesRiberenas

/-- Art. 667 CC: división en dos partes iguales (`5000` bps) del triángulo formado por líneas
    de demarcación que se cortan antes del agua. -/
def porcentajeMitadAluvionBpsArt667 : PuntosBase := ⟨5000⟩

def superficieTrianguloAluvionPorHeredadArt667 (areaTrianguloTotal : Nat) : Nat :=
  aplicarPuntosBase areaTrianguloTotal porcentajeMitadAluvionBpsArt667

/-- Art. 668 CC: avulsión por fuerza violenta; plazo de `1` año para reclamar el suelo
    transportado. -/
def plazoReclamoAvulsionAniosArt668 : Anios := ⟨1⟩

def titularSueloAvulsionArt668 (aniosTranscurridos : Anios) (reclamadoParaLlevar : Bool) : TitularSueloAvulsionArt668 :=
  if reclamadoParaLlevar && aniosTranscurridos.valor ≤ plazoReclamoAvulsionAniosArt668.valor then
    .duenoOriginalParaLlevarse
  else if aniosTranscurridos.valor > plazoReclamoAvulsionAniosArt668.valor && !reclamadoParaLlevar then
    .duenoSitioDestino
  else
    .duenoOriginalParaLlevarse

/-- Art. 669 CC: heredad inundada conserva su dominio y recupera la posesión al retirarse las aguas. -/
def conservaPropiedadYRecuperaPosesionInundacionArt669 (aguasSeRetiraron : Bool) : Bool × Bool :=
  (true, aguasSeRetiraron)

/-- Art. 670 CC: permiso de autoridad para restituir curso del río y accesión de cauce seco
    dividido por mitad entre ambas riberas. -/
def restitucionYAccesionCauceSecoArt670
    (tienePermisoAutoridad cauceSecoPermanente concurrenAmbasRiberas : Bool) : Bool × Nat :=
  (tienePermisoAutoridad, if cauceSecoPermanente then (if concurrenAmbasRiberas then 2 else 1) else 0)

/-- Art. 671 CC: cauce descubierto cuando un río se divide en dos brazos que no vuelven a juntarse. -/
def accesionBrazosNoReunidosArt671 (noVuelvenAJuntarse parteDescubierta : Bool) : Bool :=
  noVuelvenAJuntarse && parteDescubierta

/-- Art. 672 CC: reglas 1a a 6a de nuevas islas; en lago se excluyen heredades cuya menor
    distancia exceda la mitad (`1/2`) del diámetro de la isla. -/
def asignacionNuevaIslaArt672 (tipo : TipoIslaNuevaArt672) (menorDistancia diametroIsla : Nat) : Bool :=
  match tipo with
  | .ocupadaAlternativamentePorAguas => false
  | .brazosQueVuelvenAJuntarse => false
  | .islaEnRioMasCercanaAUnaRibera => true
  | .islaEnRioEquidistanteAmbasRiberas => true
  | .aluvionSobreIslaDeRio => true
  | .islaEnLago => decide (menorDistancia * 2 ≤ diametroIsla)

/-- Art. 673 CC: verifica si dos cosas muebles configuran adjunción. -/
def configuraAdjuncionArt673 (c : ConfiguraAdjuncionArt673) : Bool :=
  c.dosCosasMuebles && c.diferentesDuenos && c.seJuntanUnaConOtra && c.puedenSepararseYSubsistir

/-- Art. 674 CC: en adjunción sin conocimiento ni mala fe, lo accesorio accede a lo principal
    con cargo de pagar su valor. -/
def adquisicionPorAdjuncionArt674 (sinConocimientoUnaParte sinMalaFeOtra pagaValorAccesorio : Bool) : Bool :=
  sinConocimientoUnaParte && sinMalaFeOtra && pagaValorAccesorio

/-- Art. 675 CC: prioridad por gran valor de afección o mayor estimación para determinar la cosa principal. -/
def principalPorEstimacionOAfeccionArt675
    (primeraMuchoMasEstimacion segundaMuchoMasEstimacion primeraGranValorAfeccion segundaGranValorAfeccion : Bool) :
    PrincipalAdjuncionArt675 :=
  if primeraGranValorAfeccion && !segundaGranValorAfeccion then .primeraCosa
  else if segundaGranValorAfeccion && !primeraGranValorAfeccion then .segundaCosa
  else if primeraMuchoMasEstimacion && !segundaMuchoMasEstimacion then .primeraCosa
  else if segundaMuchoMasEstimacion && !primeraMuchoMasEstimacion then .segundaCosa
  else .indeterminadaPorEstimacion

/-- Art. 676 CC: cuando no hay gran diferencia de estimación, es accesoria la cosa que sirve
    para uso, ornato o complemento de la otra. -/
def principalPorUsoOrnatoComplementoArt676 (primeraSirveUsoOrnatoComplementoSegunda : Bool) : Bool :=
  !primeraSirveUsoOrnatoComplementoSegunda

/-- Art. 677 CC: regla subsidiaria en adjunción: se mira como principal lo de mayor volumen. -/
def principalPorMayorVolumenArt677 (volumenPrimera volumenSegunda : Nat) : PrincipalAdjuncionArt675 :=
  if volumenPrimera > volumenSegunda then .primeraCosa
  else if volumenSegunda > volumenPrimera then .segundaCosa
  else .indeterminadaPorEstimacion

/-- Art. 678 CC: especificación (materia ajena transformada en obra o artefacto). -/
def titularObraEspecificacionArt678
    (sinConocimientoUnaParte sinMalaFeOtra obraValeMuchoMasQueMateria materiaEnPartePropiaYSinSeparacion : Bool) :
    TitularEspecificacionArt678 :=
  if materiaEnPartePropiaYSinSeparacion then .comunidadProRata
  else if sinConocimientoUnaParte && sinMalaFeOtra && obraValeMuchoMasQueMateria then
    .especificanteIndemnizandoPerjuicios
  else
    .duenoMateriaPagandoHechura

/-- Art. 679 CC: mezcla de materias áridas o líquidas de distintos dueños. -/
def titularMezclaArt679
    (sinConocimientoUnaParte sinMalaFeOtra materiaUnaConsiderablementeSuperior : Bool) :
    Option TitularMezclaArt679 :=
  if !(sinConocimientoUnaParte && sinMalaFeOtra) then none
  else if materiaUnaConsiderablementeSuperior then some .duenoMateriaSuperiorPagandoResto
  else some .comunidadProindivisoProRata

/-- Art. 680 CC: derecho a pedir separación y entrega cuando la materia no es fácil de reemplazar
    y puede separarse sin deterioro. -/
def puedePedirSeparacionMateriaArt680
    (dificilReemplazoMismaCalidad separableSinDeterioro sinConocimientoDueno : Bool) : Bool :=
  dificilReemplazoMismaCalidad && separableSinDeterioro && sinConocimientoDueno

/-- Art. 681 CC: opción de pedir restitución de otro tanto de igual naturaleza/calidad/aptitud o su valor. -/
def derechoRestitucionEquivalenteOValorArt681 (usoSinConocimiento tieneDerechoAPropiedadCosa : Bool) : Bool :=
  usoSinConocimiento && tieneDerechoAPropiedadCosa

/-- Art. 682 CC: conocimiento del uso de materia propia presume consentimiento y limita al pago de su valor. -/
def presuncionConsentimientoUsoMateriaArt682 (tuvoConocimientoDelUso : Bool) : Bool × Bool :=
  (tuvoConocimientoDelUso, tuvoConocimientoDelUso)

/-- Art. 683 CC: uso de materia ajena sin conocimiento ni justa causa de error, y excepción cuando
    la obra excede notablemente a la materia salvo dolo a sabiendas. -/
def sancionUsoMateriaSinJustaCausaArt683
    (sinConocimientoDueno sinJustaCausaError aSabiendas obraExcedeNotableMateria : Bool) :
    SancionUsoSinJustaCausaArt683 :=
  if !(sinConocimientoDueno && sinJustaCausaError) then .sinSancionPorJustaCausaOExcesoObraDeBuenaFe
  else if aSabiendas then .pierdeYPagaPerjuiciosMasAccionPenal
  else if obraExcedeNotableMateria then .sinSancionPorJustaCausaOExcesoObraDeBuenaFe
  else .pierdeLoSuyoYPagaPerjuicios

/-- Art. 684 CC: edificación o plantación con materiales/semillas ajenos en suelo propio. -/
def reglaEdificacionSueloPropioMaterialAjenoArt684
    (incorporadoOArraigado sinJustaCausaError aSabiendas duenoMaterialTuvoConocimiento : Bool) :
    Bool × Bool × Bool :=
  if !incorporadoOArraigado then (false, false, false)
  else if duenoMaterialTuvoConocimiento then (true, false, false)
  else (true, sinJustaCausaError, sinJustaCausaError && aSabiendas)

/-- Art. 685 CC: edificación, plantación o sementera en terreno ajeno, con o sin ciencia y paciencia del dueño. -/
def derechoDuenoTerrenoEdificadoArt685
    (aCienciaYPaciencia eligeHacerSuyo : Bool) : OpcionDuenoTerrenoEdificadoArt685 :=
  if aCienciaYPaciencia then .obligadoAPagarValorObraParaRecobrar
  else if eligeHacerSuyo then .hacerSuyoPagandoIndemnizacionesPosesorias
  else .cobrarJustoPrecioEInteresesORentaYPerjuicios

/-- Art. 686 CC: configuración de la tradición como modo de adquirir el dominio y demás derechos reales. -/
def configuraTradicionArt686 (e : ElementosTradicionArt686) : Bool :=
  e.entregaCosa && e.facultadEIntencionTransferir && e.capacidadEIntencionAdquirir

/-- Art. 687 CC: tradente y representación por mandatario o por el juez en ventas forzadas en pública subasta. -/
def tradenteYRepresentacionValidaArt687
    (esDuenoTradente esMandatarioAutorizado esVentaForzadaConJuezRepresentante : Bool) : Bool :=
  esDuenoTradente || esMandatarioAutorizado || esVentaForzadaConJuezRepresentante

/-- Art. 688 CC: validez de la tradición por voluntad del tradente o ratificación retroactiva. -/
def validezTradicionPorVoluntadTradenteArt688 (hechaVoluntariamentePorTradenteORep ratificadaPorFacultado : Bool) : Bool :=
  hechaVoluntariamentePorTradenteORep || ratificadaPorFacultado

/-- Art. 689 CC: validez de la tradición por consentimiento del adquirente o ratificación retroactiva. -/
def validezTradicionPorConsentimientoAdquirenteArt689 (consentimientoAdquirenteORep ratificada : Bool) : Bool :=
  consentimientoAdquirenteORep || ratificada

/-- Art. 690 CC: validez de la tradición por mandatarios o representantes dentro de los límites de su poder. -/
def validezTradicionPorMandatarioDentroLimitesArt690 (obraDentroLimitesMandatoORepresentacion : Bool) : Bool :=
  obraDentroLimitesMandatoORepresentacion

/-- Art. 691 CC: exigencia de título translativo de dominio válido respecto de la persona (ej. prohibición
    de donación irrevocable entre cónyuges). -/
def validezTituloTranslativoTradicionArt691
    (esTituloTranslativo validoRespectoPersona esDonacionIrrevocableEntreConyuges : Bool) : Bool :=
  esTituloTranslativo && validoRespectoPersona && !esDonacionIrrevocableEntreConyuges

/-- Art. 692 CC: ausencia de error en identidad de especie, persona o título; el mero error en el nombre no invalida. -/
def validezTradicionSinErrorEsencialArt692 (errorEspecie errorPersona errorTitulo _soloErrorNombre : Bool) : Bool :=
  let hayErrorEsencial := errorEspecie || errorPersona || errorTitulo
  !hayErrorEsencial

/-- Art. 693 CC: el error en el título invalida la tradición, sea unilateral o bilateral sobre títulos translativos distintos. -/
def tradicionInvalidaPorErrorTituloArt693 (unaParteSuponeNoTranslativo dosPartesTitulosDistintos : Bool) : Bool :=
  unaParteSuponeNoTranslativo || dosPartesTitulosDistintos

/-- Art. 694 CC: el error de mandatarios o representantes legales invalida la tradición. -/
def validezTradicionRepresentanteSinErrorArt694 (errorMandatarioORepresentante : Bool) : Bool :=
  !errorMandatarioORepresentante

/-- Art. 695 CC: exigencia de solemnidades especiales legales para transferir el dominio. -/
def transfiereDominioConSolemnidadesArt695 (leyExigeSolemnidadEspecial cumpleSolemnidad : Bool) : Bool :=
  !leyExigeSolemnidadEspecial || cumpleSolemnidad

/-- Art. 696 CC: transferencia bajo condición o tras entrega aunque no se pague el precio, salvo reserva de dominio. -/
def transfiereDominioTrasEntregaArt696
    (verificadaEntrega precioPagado reservaDominioHastaPagoOCondicion condicionSuspensivaCumplida : Bool) : Bool :=
  verificadaEntrega && condicionSuspensivaCumplida && (!reservaDominioHastaPagoOCondicion || precioPagado)

/-- Art. 697 CC: exigibilidad de la tradición de lo debido sin plazo pendiente y sin orden judicial en contrario. -/
def exigibilidadTradicionDeudaArt697 (esDebida plazoPendiente disposicionJudicialEnContrario : Bool) : Bool :=
  esDebida && !plazoPendiente && !disposicionJudicialEnContrario

/-- Art. 698 CC: tradición por no dueño solo transfiere sus derechos transmisibles, salvo adquisición ulterior
    del dominio con efecto retroactivo. -/
def derechosAdquiridosTradenteNoDuenoArt698 (tradenteEraDueno adquiereDominioDespues : Bool) : Bool :=
  tradenteEraDueno || adquiereDominioDespues

/-- Art. 699 CC: la tradición habilita al adquirente a ganar el dominio por prescripción aunque el tradente careciera de él. -/
def habilitaPrescripcionAdquirenteArt699 (huboTradicion cumpleRequisitosPrescripcion : Bool) : Bool :=
  huboTradicion && cumpleRequisitosPrescripcion

/-- Art. 700 CC: tradición de cosa corporal mueble significando transferencia mediante alguno de los 5 medios legales. -/
def tradicionMuebleValidaArt700 (significaTransferencia : Bool) (_medio : MedioTradicionMuebleArt700) : Bool :=
  significaTransferencia

/-- Art. 701 CC: separación con permiso del dueño perfecciona la tradición de piedras o frutos pendientes. -/
def momentoTradicionFrutosOPiedrasArt701 (permisoDuenoPredio separadosDelPredio : Bool) : Bool :=
  permisoDuenoPredio && separadosDelPredio

/-- Art. 702 CC: tradición del dominio y otros derechos reales sobre inmuebles mediante inscripción en el
    Registro de la Propiedad. -/
def tradicionInmueblePorInscripcionArt702
    (_derecho : DerechoRealInmobiliarioArt702) (tituloInscritoEnRegistroPropiedad : Bool) : Bool :=
  tituloInscritoEnRegistroPropiedad

/-- Art. 703 CC: inscripción en el registro de cada cantón donde esté situado el inmueble o los inmuebles. -/
def inscripcionCantonalCompletaArt703 (totalCantonesSituacion cantonesInscritos : Nat) : Bool :=
  totalCantonesSituacion ≥ 1 && decide (cantonesInscritos == totalCantonesSituacion)

/-- Art. 704 CC: habilitación del heredero para disponer de inmuebles hereditarios tras inscripción de
    testamento y/o inscripciones especiales de herencia y partición. -/
def habilitadoDisponerInmuebleHereditarioArt704
    (tipo : TipoDisposicionInmuebleHereditarioArt704)
    (hayTestamento testamentoInscrito inscripcionEspecialHerencia inscripcionParticion : Bool) : Bool :=
  let reqTestamento := !hayTestamento || testamentoInscrito
  match tipo with
  | .disposicionDeConsunoHerederos => reqTestamento && inscripcionEspecialHerencia
  | .disposicionIndividualPorHerederoAdjudicatario => reqTestamento && inscripcionEspecialHerencia && inscripcionParticion

/-- Art. 705 CC: sentencia ejecutoriada que reconoce prescripción sirve de título inscribible. -/
def sentenciaPrescripcionComoTituloInscribibleArt705 (sentenciaEjecutoriadaReconocePrescripcion : Bool) : Bool :=
  sentenciaEjecutoriadaReconocePrescripcion

/-- Art. 706 CC: requisitos formales de toda inscripción registral. -/
def inscripcionTituloValidaArt706 (r : RequisitosInscripcionArt706) : Bool :=
  r.exhibeCopiaAutenticaYDisposicion &&
  r.constaFechaNaturalezaYFechaTitulo &&
  r.constanPartesYDesignacionCosa &&
  r.constaOficinaArchivoYFirmaRegistrador

/-- Art. 707 CC: contenido especial de inscripción de testamento, sentencia/decreto o partición. -/
def contenidoEspecialInscripcionValidoArt707
    (_tipo : TipoActoEspecialInscripcionArt707) (cumpleRequisitosArt706 cumpleContenidoEspecifico : Bool) : Bool :=
  cumpleRequisitosArt706 && cumpleContenidoEspecifico

/-- Art. 708 CC: mención obligatoria de la inscripción precedente al transferir derecho antes inscrito. -/
def mencionInscripcionPrecedenteArt708 (fueAntesInscrito mencionaInscripcionPrecedente : Bool) : Bool :=
  !fueAntesInscrito || mencionaInscripcionPrecedente

/-- Art. 709 CC: primera inscripción de transferencia o derecho real entre vivos sobre inmueble no inscrito:
    aviso en periódico cantonal (si lo hubiere) y carteles en `3` parajes más frecuentados del cantón. -/
def cartelesMinimosFincaNoInscritaArt709 : Nat := 3

def requisitosPrimeraInscripcionActoEntreVivosArt709
    (hayPeriodicoCantonal avisoEnPeriodico : Bool) (numeroCartelesParajesFrecuentados : Nat) : Bool :=
  (!hayPeriodicoCantonal || avisoEnPeriodico) &&
  decide (numeroCartelesParajesFrecuentados ≥ cartelesMinimosFincaNoInscritaArt709)

/-- Art. 710 CC: archivo y custodia de minutas o documentos no protocolizados en el Registro, salvo
    documentos de crédito regulados especialmente. -/
def custodiaMinutasEnRegistroArt710
    (enOficinaPublica esDocumentoCreditoEspecial guardadoEnArchivoRegistrador : Bool) : Bool :=
  enOficinaPublica || esDocumentoCreditoEspecial || guardadoEnArchivoRegistrador

/-- Art. 712 CC: títulos sujetos a inscripción no transfieren posesión efectiva del derecho mientras no se inscriban. -/
def posesionEfectivaDerechoInscritoArt712 (requiereInscripcion inscripcionEfectuadaCorrectamente : Bool) : Bool :=
  !requiereInscripcion || inscripcionEfectuadaCorrectamente

/-- Art. 713 CC: tradición de servidumbre mediante inscripción de escritura pública con expresión de tradente y aceptación. -/
def tradicionServidumbrePorEscrituraInscritaArt713
    (escrituraPublica tradenteConstituye adquirenteAcepta inscrita : Bool) : Bool :=
  escrituraPublica && tradenteConstituye && adquirenteAcepta && inscrita

/-- Art. 714 CC: tradición de derechos personales cedidos mediante entrega del título del cedente al cesionario. -/
def tradicionDerechosPersonalesArt714 (entregaTituloPorCedenteACesionario : Bool) : Bool :=
  entregaTituloPorCedenteACesionario

/-- Art. 715 CC: posesión (tenencia con ánimo de señor o dueño) y presunción de dominio mientras otro no justifique serlo. -/
def esPoseedorYReputadoDuenoArt715 (e : ElementosPosesionArt715) (otroJustificoSerDueno : Bool) : Bool × Bool :=
  let esPoseedor := e.tenenciaCosaDeterminada && e.animoSenorODueno
  (esPoseedor, esPoseedor && !otroJustificoSerDueno)

/-- Art. 716 CC: se puede poseer una cosa por varios títulos. -/
def posesionPorVariosTitulosPermitidaArt716 (cantidadTitulos : Nat) : Bool :=
  decide (cantidadTitulos ≥ 1)

/-- Art. 717 CC: clasificación en posesión regular (justo título, buena fe inicial, y tradición si es translativo)
    o irregular. -/
def clasificarPosesionArt717
    (justoTitulo buenaFeAlAdquirir tituloEsTranslativo huboTradicion : Bool) : CalidadPosesionArt717 :=
  if justoTitulo && buenaFeAlAdquirir && (!tituloEsTranslativo || huboTradicion) then .regular
  else .irregular

/-- Art. 718 CC: determinación de justo título (constitutivo, translaticio o transacción sobre objeto no disputado). -/
def esJustoTituloArt718 (t : NaturalezaTituloArt718) : Bool :=
  match t with
  | .constitutivoOcupacionAccesionPrescripcion => true
  | .translaticioVentaPermutaDonacionParticion => true
  | .sentenciaSobreDerechosLitigiosos => false
  | .transaccionDeclarativaPreexistente => false
  | .transaccionTranslativaObjetoNoDisputado => true

/-- Art. 719 CC: causales de injusticia del título y salvedad de posesión efectiva o testamento reconocido. -/
def tituloEsInjustoArt719 (d : DefectoTituloArt719) : Bool :=
  match d with
  | .falsificado => true
  | .conferidoPorFalsoRepresentante => true
  | .vicioDeNulidad => true
  | .meramentePutativoSinRespaldoJudicial => true
  | .putativoConPosesionEfectivaOTestamentoReconocido => false

/-- Art. 720 CC: validación ulterior de título nulo se retrotrae a la fecha en que fue conferido. -/
def validacionTituloRetroactivaArt720 (validadoPorRatificacionOMedioLegal : Bool) : Bool :=
  validadoPorRatificacionOMedioLegal

/-- Art. 721 CC: buena fe posesoria; justo error de hecho no se opone, pero el error de derecho presume
    mala fe iure et de iure. -/
def evaluarBuenaFePoseedorArt721
    (concienciaMediosLegitimosSinFraude justoErrorDeHecho errorDeDerecho : Bool) : Bool :=
  !errorDeDerecho && (concienciaMediosLegitimosSinFraude || justoErrorDeHecho)

/-- Art. 722 CC: presunción general de buena fe salvo presunción legal contraria o prueba de mala fe. -/
def presuncionBuenaFeArt722 (leyPresumeMalaFe malaFeProbada : Bool) : Bool :=
  !leyPresumeMalaFe && !malaFeProbada

/-- Art. 723 CC: posesión irregular es la que carece de uno o más requisitos de la posesión regular (Art. 717). -/
def esPosesionIrregularArt723
    (justoTitulo buenaFeAlAdquirir tituloEsTranslativo huboTradicion : Bool) : Bool :=
  clasificarPosesionArt717 justoTitulo buenaFeAlAdquirir tituloEsTranslativo huboTradicion == .irregular

/-- Art. 724 CC: posesiones viciosas son la violenta y la clandestina. -/
def esPosesionViciosaArt724 (v : VicioPosesionArt724) : Bool :=
  match v with
  | .violenta => true
  | .clandestina => true
  | .sinVicio => false

/-- Art. 725 CC: posesión violenta adquirida por fuerza actual o inminente. -/
def esPosesionViolentaArt725 (fuerzaActual fuerzaInminente : Bool) : Bool :=
  fuerzaActual || fuerzaInminente

/-- Art. 726 CC: apoderamiento en ausencia del dueño y repulsión cuando vuelve constituye posesión violenta. -/
def apoderamientoConRepulsionEsViolentoArt726 (apoderaEnAusencia repeleAlVolverDueno : Bool) : Bool :=
  apoderaEnAusencia && repeleAlVolverDueno

/-- Art. 727 CC: violencia posesoria contra dueño, poseedor o tenedor, directa o por agentes, consentida o ratificada. -/
def configuraViolenciaPosesoriaArt727 (ejercidaPorSiOPorAgentes consentidaORatificada : Bool) : Bool :=
  ejercidaPorSiOPorAgentes && consentidaORatificada

/-- Art. 728 CC: posesión clandestina ejercida ocultándola a quienes tienen derecho de oponerse. -/
def esPosesionClandestinaArt728 (ejercidaOcultandoADerechohabientes : Bool) : Bool :=
  ejercidaOcultandoADerechohabientes

/-- Art. 729 CC: mera tenencia ejercida reconociendo dominio ajeno. -/
def esMeroTenedorArt729 (_titulo : TituloMeraTenenciaArt729) (reconoceDominioAjeno : Bool) : Bool :=
  reconoceDominioAjeno

/-- Art. 730 CC: posesión de cosas incorporales admite las mismas calidades y vicios que la corporal. -/
def posesionIncorporalMismasCalidadesArt730 (esRegular : Bool) (v : VicioPosesionArt724) : CalidadPosesionArt717 × Bool :=
  (if esRegular then .regular else .irregular, esPosesionViciosaArt724 v)

/-- Art. 731 CC: el simple lapso no muda la mera tenencia en posesión, salvo la regla 4a del Art. 2410. -/
def lapsoMudaMeraTenenciaEnPosesionArt731 (cumpleExcepcionArt2410Regla4 : Bool) : Bool :=
  cumpleExcepcionArt2410Regla4

/-- Art. 732 CC: posesión del sucesor comienza en él salvo accesión voluntaria de la serie no interrumpida
    de antecesores con sus calidades y vicios. -/
def accesionPosesionAntecesoresArt732
    (quiereAnadirAntecesores serieNoInterrumpida : Bool) (aniosPropios aniosAntecesores : Nat) : Nat :=
  if quiereAnadirAntecesores && serieNoInterrumpida then aniosPropios + aniosAntecesores else aniosPropios

/-- Art. 733 CC: efecto retroactivo de la partición sobre posesión exclusiva de la cuota adjudicada y
    subsistencia de enajenaciones/gravámenes solo sobre lo comprendido en la hijuela salvo consentimiento. -/
def efectoParticionSobrePosesionYEnajenacionesArt733
    (comprendidoEnParteAdjudicada voluntadAdjudicatariosSobreExceso : Bool) : Bool :=
  comprendidoEnParteAdjudicada || voluntadAdjudicatariosSobreExceso

/-- Art. 734 CC: presunciones de continuidad de posesión a nombre propio, a nombre ajeno y en el tiempo intermedio. -/
def presuncionContinuidadPosesionArt734 (proboPosesionAnterior proboPosesionActual : Bool) : Bool :=
  proboPosesionAnterior && proboPosesionActual

/-- Art. 735 CC: facultad de tomar posesión por sí mismo, por mandatario o por representante legal. -/
def tomaPosesionPorRepresentanteArt735 (porSiMismo porMandatario porRepresentanteLegal : Bool) : Bool :=
  porSiMismo || porMandatario || porRepresentanteLegal

/-- Art. 736 CC: inicio de posesión tomada por mandatario/representante (inmediata) vs gestor sin poder
    (con conocimiento y aceptación, retrotraída). -/
def inicioPosesionPorMandatarioOGestorArt736
    (esMandatarioORepresentanteLegal conocimientoYAceptacionDelRepresentado : Bool) : Bool :=
  esMandatarioORepresentanteLegal || conocimientoYAceptacionDelRepresentado

/-- Art. 737 CC: posesión legal de la herencia desde la delación aunque el heredero lo ignore, salvo repudiación. -/
def posesionHerenciaDesdeDelacionArt737 (herenciaDeferida validamenteRepudiada : Bool) : Bool :=
  herenciaDeferida && !validamenteRepudiada

/-- Art. 739 CC: en bienes cuya tradición exige inscripción registral, nadie adquiere posesión sino por inscripción. -/
def adquisicionPosesionBienInscribibleArt739 (requiereInscripcion inscritaEnRegistro : Bool) : Bool :=
  !requiereInscripcion || inscritaEnRegistro

/-- Art. 740 CC: el poseedor conserva la posesión aunque transfiera la mera tenencia por título no translativo. -/
def conservaPosesionAlCederTenenciaArt740 (tituloNoTranslativoDominio : Bool) : Bool :=
  tituloNoTranslativoDominio

/-- Art. 741 CC: pérdida de posesión por apoderamiento ajeno con ánimo de dueño, salvo excepciones legales. -/
def perdidaPosesionPorApoderamientoArt741 (otroSeApoderoConAnimoDueno excepcionLegalAplicable : Bool) : Bool :=
  otroSeApoderoConAnimoDueno && !excepcionLegalAplicable

/-- Art. 742 CC: no se pierde posesión de cosa mueble mientras siga bajo poder del poseedor aunque ignore su paradero. -/
def conservaPosesionMuebleBajoPoderArt742 (bajoPoderPoseedor _ignoraParaderoAccidentalmente : Bool) : Bool :=
  bajoPoderPoseedor

/-- Art. 743 CC: cesación de posesión inscrita únicamente por cancelación (voluntad, nueva inscripción o
    decisión judicial). -/
def cesaPosesionInscritaArt743 (c : CausalCancelacionInscripcionArt743) : Bool :=
  match c with
  | .voluntadPartes => true
  | .nuevaInscripcionTransferencia => true
  | .decisionJudicial => true
  | .subsisteInscripcion => false

/-- Art. 744 CC: pérdida de posesión de inmueble no inscrito por apoderamiento violento o clandestino con ánimo de dueño. -/
def perdidaPosesionInmuebleNoInscritoArt744
    (tituloNoInscrito dandosePorDueno apoderamientoViolentoOClandestino : Bool) : Bool :=
  tituloNoInscrito && dandosePorDueno && apoderamientoViolentoOClandestino

/-- Art. 745 CC: usurpación por mero tenedor no muda posesión por sí sola; si enajena a propio nombre cesa la
    anterior salvo que se trate de título inscrito sin nueva inscripción. -/
def efectoUsurpacionPorMeroTenedorArt745
    (usurpadorEnajenoAPropionombre poseedorTieneTituloInscrito huboCompetenteInscripcion : Bool) : Bool :=
  usurpadorEnajenoAPropionombre && (!poseedorTieneTituloInscrito || huboCompetenteInscripcion)

/-- Art. 746 CC: quien recupera legalmente la posesión perdida se entiende haberla tenido durante todo el intermedio. -/
def recuperacionLegalRetrotraePosesionArt746 (recuperoLegalmentePosesion : Bool) : Bool :=
  recuperoLegalmentePosesion

/-- Art. 747 CC: cuatro modos taxativos de limitación del dominio. -/
def esLimitacionDominioValidaArt747 (_m : ModoLimitacionDominioArt747) : Bool :=
  true

/-- Art. 748 CC: configuración conceptual de propiedad fiduciaria / fideicomiso. -/
def esPropiedadFiduciariaArt748 (c : ConceptoFideicomisoArt748) : Bool :=
  c.propiedadSujetaACondicion && c.gravamenPasoAOtraPersona

/-- Art. 749 CC: objeto válido del fideicomiso (totalidad o cuota de herencia, o uno o más cuerpos ciertos). -/
def objetoFideicomisoValidoArt749 (o : ObjetoFideicomisoArt749) : Bool :=
  match o with
  | .totalidadHerencia => true
  | .cuotaDeterminadaHerencia => true
  | .unoOMasCuerposCiertos => true
  | .cosaIndeterminadaNoCuerpoCierto => false

/-- Art. 750 CC: constitución solemne de fideicomiso (instrumento público entre vivos o testamento) e inscripción
    si comprende inmuebles. -/
def constitucionFideicomisoValidaArt750
    (porInstrumentoPublicoEntreVivos porTestamento comprendeInmueble inscritoEnRegistro : Bool) : Bool :=
  (porInstrumentoPublicoEntreVivos || porTestamento) && (!comprendeInmueble || inscritoEnRegistro)

/-- Art. 751 CC: compatibilidad de constituir usufructo a favor de una persona y fideicomiso a favor de otra
    sobre la misma propiedad. -/
def coexistenciaUsufructoYFideicomisoArt751 (tieneUsufructuario tieneFideicomisario : Bool) : Bool :=
  tieneUsufructuario && tieneFideicomisario

/-- Art. 752 CC: capacidad del fideicomisario que aún no existe al deferirse pero cuya existencia se espera. -/
def fideicomisarioFuturoPermitidoArt752 (existeAlDeferirse existenciaSeEspera : Bool) : Bool :=
  existeAlDeferirse || existenciaSeEspera

/-- Art. 753 CC: condición esencial expresa o tácita de existir el fideicomisario o su sustituto al tiempo de
    la restitución. -/
def condicionExistenciaFideicomisarioArt753
    (existeFideicomisarioAlRestituir existeSustituto cumpleCondicionesAdicionales : Bool) : Bool :=
  (existeFideicomisarioAlRestituir || existeSustituto) && cumpleCondicionesAdicionales

/-- Art. 754 CC: límite máximo de `15` años desde la delación para el cumplimiento de la condición del
    fideicomiso, salvo cuando la condición sea la muerte del fiduciario. -/
def plazoMaxCondicionFideicomisoAniosArt754 : Anios := ⟨15⟩

def condicionFideicomisoEnPlazoArt754 (aniosDesdeDelacion : Anios) (condicionEsMuerteFiduciario : Bool) : Bool :=
  condicionEsMuerteFiduciario || decide (aniosDesdeDelacion.valor ≤ plazoMaxCondicionFideicomisoAniosArt754.valor)

/-- Art. 755 CC: las disposiciones a día que no equivalen a condición no constituyen fideicomiso. -/
def disposicionADiaNoEsFideicomisoArt755 (equivaleACondicion : Bool) : Bool :=
  !equivaleACondicion

/-- Art. 756 CC: licitud de designar pluralidad de fiduciarios y fideicomisarios. -/
def pluralidadFiduciariosYFideicomisariosArt756 (numFiduciarios numFideicomisarios : Nat) : Bool :=
  decide (numFiduciarios ≥ 1 && numFideicomisarios ≥ 1)

/-- Art. 757 CC: facultad de nombrar sustitutos de diferentes grados al fideicomisario. -/
def sustitucionFideicomisariaPermitidaArt757 (gradoSustitucion : Nat) (dejaExistirAntesRestitucion : Bool) : Bool :=
  decide (gradoSustitucion ≥ 1) && dejaExistirAntesRestitucion

/-- Art. 758 CC: solo se reconocen sustitutos designados expresamente en el acto entre vivos o testamento. -/
def sustitutoFideicomisarioReconocidoArt758 (designadoExpresamenteEnActoOTestamento : Bool) : Bool :=
  designadoExpresamenteEnActoOTestamento

/-- Art. 759 CC: prohibición de fideicomisos sucesivos; adquirido el fideicomiso por uno, se extingue la
    expectativa de los posteriores. -/
def fideicomisosSucesivosProhibidosArt759 (yaAdquiridoPorUnFideicomisario : Bool) : Bool :=
  !yaAdquiridoPorUnFideicomisario

/-- Art. 760 CC: ingreso gradual de fideicomisarios de primer grado cuya existencia se espera dentro del límite
    de `15` años del Art. 754. -/
def ingresoFideicomisariosPrimerGradoEnPlazoArt760 (aniosDesdeDelacion : Anios) (cumpleCondicion : Bool) : Bool :=
  cumpleCondicion && condicionFideicomisoEnPlazoArt754 aniosDesdeDelacion false

/-- Art. 761 CC: si falta designación o falta el fiduciario pendiente la condición, goza fiduciariamente el
    constituyente si vive, o sus herederos. -/
def fiduciarioSupletorioPorFaltaArt761
    (existeFiduciarioDesignado viveConstituyente : Bool) : TitularFiduciarioSupletorioArt761 :=
  if existeFiduciarioDesignado then .fiduciarioDesignado
  else if viveConstituyente then .constituyenteViviente
  else .herederosConstituyente

/-- Art. 762 CC: administrador de bienes con frutos reservados tiene únicamente facultades de curador de bienes. -/
def tenedorFiduciarioReservaFrutosArt762 (frutosReservadosPendienteCondicion excedeFacultadesCurador : Bool) : Bool :=
  !frutosReservadosPendienteCondicion || !excedeFacultadesCurador

/-- Art. 763 CC: derecho de acrecer entre dos o más propietarios fiduciarios. -/
def acrecerEntreConfiduciariosArt763 (numFiduciarios : Nat) (constituyenteNoDispusoConsolidacion : Bool) : Bool :=
  decide (numFiduciarios ≥ 2) && constituyenteNoDispusoConsolidacion

/-- Art. 764 CC: enajenabilidad entre vivos y transmisibilidad por muerte del fideicomiso, con excepciones por
    prohibición expresa o condición de muerte del fiduciario. -/
def enajenacionYTransmisionFiduciariaArt764
    (esTransmisionPorMuerte prohibidaEnajenacionEntreVivos restitucionEsMuerteFiduciario mantieneGravamenIndiviso : Bool) : Bool :=
  if !mantieneGravamenIndiviso then false
  else if esTransmisionPorMuerte then !restitucionEsMuerteFiduciario
  else !prohibidaEnajenacionEntreVivos

/-- Art. 765 CC: administración judicial confiada a quien dé mejores seguridades cuando hay pluralidad de fiduciarios. -/
def administracionPluralFiduciariosArt765 (numFiduciarios : Nat) (peticionParte daMejoresSeguridades : Bool) : Bool :=
  decide (numFiduciarios ≥ 2) && peticionParte && daMejoresSeguridades

/-- Art. 766 CC: quien reúne cuota fiduciaria y cuota absoluta ejerce facultades de fiduciario mientras dura la
    indivisión y puede pedir división con intervención del Art. 774. -/
def concurrenciaFiduciarioYDuenoAbsolutoArt766 (indivisa pideDivision intervienenLegitimadosArt774 : Bool) : Bool :=
  if indivisa then true else pideDivision && intervienenLegitimadosArt774

/-- Art. 767 CC: el propietario fiduciario tiene los derechos y cargas del usufructuario salvo modificaciones legales. -/
def derechosYCargasFiduciarioComoUsufructuarioArt767 (aplicaModificacionEspecialFideicomiso : Bool) : Bool :=
  !aplicaModificacionEspecialFideicomiso

/-- Art. 768 CC: el fiduciario no está obligado a rendir caución salvo sentencia judicial como providencia conservatoria. -/
def fiduciarioObligadoACaucionArt768 (ordenadaPorSentenciaConservatoriaArt774 : Bool) : Bool :=
  ordenadaPorSentenciaConservatoriaArt774

/-- Art. 769 CC: reembolso previo de expensas extraordinarias al fiduciario: obras materiales al valor de
    restitución; objetos inmateriales con rebaja de `1/10` por año y `0` pasados `10` años. -/
def aniosAmortizacionExpensaInmaterialArt769 : Anios := ⟨10⟩

def reembolsoExpensaExtraordinariaFiduciarioArt769
    (esObraMaterial : Bool) (valorActualObra costoOriginalInmaterial : CentavosUSD) (aniosTranscurridos : Anios) :
    CentavosUSD :=
  if esObraMaterial then valorActualObra
  else if aniosTranscurridos.valor > aniosAmortizacionExpensaInmaterialArt769.valor then ⟨0⟩
  else
    let decimasRestantes := aniosAmortizacionExpensaInmaterialArt769.valor - aniosTranscurridos.valor
    ⟨(costoOriginalInmaterial.valor * decimasRestantes) / aniosAmortizacionExpensaInmaterialArt769.valor⟩

/-- Art. 770 CC: inoponibilidad de hipotecas, servidumbres o gravámenes impuestos por el fiduciario sin
    autorización judicial previa con audiencia del Art. 774. -/
def gravamenFiduciarioOponibleArt770 (autorizacionJudicialConocimientoCausa audienciaLegitimadosArt774 : Bool) : Bool :=
  autorizacionJudicialConocimientoCausa && audienciaLegitimadosArt774

/-- Art. 771 CC: libre administración del fiduciario conservando integridad y valor, con responsabilidad por
    menoscabos imputables a su hecho o culpa. -/
def administracionYResponsabilidadFiduciarioArt771
    (conservaIntegridadYValor deterioroPorHechoOCulpa : Bool) : Bool × Bool :=
  (conservaIntegridadYValor, deterioroPorHechoOCulpa)

/-- Art. 772 CC: ausencia de derecho a reclamar mejoras no necesarias salvo pacto, pero compensables hasta
    concurrencia de la indemnización debida. -/
def reclamoOCompensacionMejorasNoNecesariasArt772
    (hayPactoConFideicomisario : Bool) (aumentoValorMejoras indemnizacionDebida : CentavosUSD) : CentavosUSD :=
  if hayPactoConFideicomisario then aumentoValorMejoras
  else ⟨Nat.min aumentoValorMejoras.valor indemnizacionDebida.valor⟩

/-- Art. 773 CC: concesión expresa al fiduciario del derecho de gozar a su arbitrio (sin responsabilidad por
    deterioro) y de libre disposición (reclamo limitado a lo existente al tiempo de la restitución). -/
def regimenFiduciarioLibreGozoyDisposicionArt773
    (concedeGozarASuArbitrio concedeLibreDisposicion : Bool) : Bool × Bool :=
  (!concedeGozarASuArbitrio, concedeLibreDisposicion)

-- ============================================================================
-- 3. Clasificación exhaustiva auditable (110/110 unidades del Bloque07)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-664", categoria := .regla_determinista, resumen := "Pertenencia de los frutos civiles al dueño bajo las mismas reglas y limitaciones que los naturales.", funcionesAsociadas := ["frutosCivilesPertenecenADuenoArt664"] }
  , { unidadId := "art-665", categoria := .definicion, resumen := "Definición de aluvión por lento e imperceptible retiro de las aguas.", funcionesAsociadas := ["CaracteristicasAluvionArt665", "esAluvionArt665"] }
  , { unidadId := "art-666", categoria := .regla_derrotable, resumen := "Accesión de terreno de aluvión a heredades ribereñas salvo puertos habilitados o creces periódicas.", funcionesAsociadas := ["TitularTerrenoAluvionArt666", "asignarTerrenoAluvionArt666"] }
  , { unidadId := "art-667", categoria := .regla_determinista, resumen := "División por mitad (5000 bps) del triángulo de aluvión cuando las líneas de demarcación se cortan.", funcionesAsociadas := ["porcentajeMitadAluvionBpsArt667", "superficieTrianguloAluvionPorHeredadArt667"] }
  , { unidadId := "art-668", categoria := .regla_determinista, resumen := "Plazo de 1 año para reclamar el suelo transportado por fuerza natural violenta (avulsión).", funcionesAsociadas := ["plazoReclamoAvulsionAniosArt668", "TitularSueloAvulsionArt668", "titularSueloAvulsionArt668"] }
  , { unidadId := "art-669", categoria := .regla_determinista, resumen := "Conservación del dominio y recuperación de la posesión en heredad inundada al retirarse las aguas.", funcionesAsociadas := ["conservaPropiedadYRecuperaPosesionInundacionArt669"] }
  , { unidadId := "art-670", categoria := .regla_derrotable, resumen := "Mutación de cauce de río, obras de restitución con permiso y división longitudinal del cauce seco.", funcionesAsociadas := ["restitucionYAccesionCauceSecoArt670"] }
  , { unidadId := "art-671", categoria := .regla_determinista, resumen := "Accesión del cauce descubierto cuando un río se divide en dos brazos que no vuelven a juntarse.", funcionesAsociadas := ["accesionBrazosNoReunidosArt671"] }
  , { unidadId := "art-672", categoria := .regla_determinista, resumen := "Reglas de accesión de nuevas islas fluviales y lacustres (exclusión sobre mitad del diámetro).", funcionesAsociadas := ["TipoIslaNuevaArt672", "asignacionNuevaIslaArt672"] }
  , { unidadId := "art-673", categoria := .definicion, resumen := "Definición y requisitos de la adjunción entre cosas muebles de distintos dueños.", funcionesAsociadas := ["ConfiguraAdjuncionArt673", "configuraAdjuncionArt673"] }
  , { unidadId := "art-674", categoria := .regla_derrotable, resumen := "Accesión de lo accesorio a lo principal en adjunción de buena fe pagando el valor accesorio.", funcionesAsociadas := ["adquisicionPorAdjuncionArt674"] }
  , { unidadId := "art-675", categoria := .regla_mixta, resumen := "Determinación de la cosa principal por mucho mayor estimación o gran valor de afección.", funcionesAsociadas := ["PrincipalAdjuncionArt675", "principalPorEstimacionOAfeccionArt675"] }
  , { unidadId := "art-676", categoria := .regla_determinista, resumen := "Criterio de uso, ornato o complemento para identificar la cosa accesoria.", funcionesAsociadas := ["principalPorUsoOrnatoComplementoArt676"] }
  , { unidadId := "art-677", categoria := .regla_determinista, resumen := "Regla subsidiaria del mayor volumen para determinar la cosa principal en adjunción.", funcionesAsociadas := ["principalPorMayorVolumenArt677"] }
  , { unidadId := "art-678", categoria := .regla_mixta, resumen := "Régimen de la especificación según valor de obra, buena fe y mezcla parcial de materia propia.", funcionesAsociadas := ["TitularEspecificacionArt678", "titularObraEspecificacionArt678"] }
  , { unidadId := "art-679", categoria := .regla_mixta, resumen := "Régimen de la mezcla de materias áridas o líquidas (comunidad proindiviso o materia superior).", funcionesAsociadas := ["TitularMezclaArt679", "titularMezclaArt679"] }
  , { unidadId := "art-680", categoria := .regla_determinista, resumen := "Derecho a exigir separación y entrega de materia difícilmente reemplazable separable sin deterioro.", funcionesAsociadas := ["puedePedirSeparacionMateriaArt680"] }
  , { unidadId := "art-681", categoria := .regla_determinista, resumen := "Derecho a pedir restitución de otro tanto equivalente o su valor en dinero.", funcionesAsociadas := ["derechoRestitucionEquivalenteOValorArt681"] }
  , { unidadId := "art-682", categoria := .regla_determinista, resumen := "Presunción de consentimiento cuando el dueño conoció el uso de su materia, limitando al valor.", funcionesAsociadas := ["presuncionConsentimientoUsoMateriaArt682"] }
  , { unidadId := "art-683", categoria := .regla_derrotable, resumen := "Sanción por uso sin justa causa de error, acción penal a sabiendas y salvedad por obra notable.", funcionesAsociadas := ["SancionUsoSinJustaCausaArt683", "sancionUsoMateriaSinJustaCausaArt683"] }
  , { unidadId := "art-684", categoria := .regla_derrotable, resumen := "Edificación o plantación con materiales o semillas ajenos en suelo propio.", funcionesAsociadas := ["reglaEdificacionSueloPropioMaterialAjenoArt684"] }
  , { unidadId := "art-685", categoria := .regla_derrotable, resumen := "Opciones del dueño del terreno edificado, plantado o sembrado por tercero con o sin su conocimiento.", funcionesAsociadas := ["OpcionDuenoTerrenoEdificadoArt685", "derechoDuenoTerrenoEdificadoArt685"] }
  , { unidadId := "art-686", categoria := .definicion, resumen := "Definición de la tradición como modo de adquirir el dominio y demás derechos reales.", funcionesAsociadas := ["ElementosTradicionArt686", "configuraTradicionArt686"] }
  , { unidadId := "art-687", categoria := .regla_determinista, resumen := "Tradente, adquirente, mandatarios y representación legal por el juez en ventas forzadas.", funcionesAsociadas := ["tradenteYRepresentacionValidaArt687"] }
  , { unidadId := "art-688", categoria := .regla_derrotable, resumen := "Voluntad del tradente o representante y validación retroactiva por ratificación.", funcionesAsociadas := ["validezTradicionPorVoluntadTradenteArt688"] }
  , { unidadId := "art-689", categoria := .regla_derrotable, resumen := "Consentimiento del adquirente o representante y validación retroactiva por ratificación.", funcionesAsociadas := ["validezTradicionPorConsentimientoAdquirenteArt689"] }
  , { unidadId := "art-690", categoria := .regla_determinista, resumen := "Exigencia de actuación de mandatarios o representantes dentro de los límites de su poder.", funcionesAsociadas := ["validezTradicionPorMandatarioDentroLimitesArt690"] }
  , { unidadId := "art-691", categoria := .regla_determinista, resumen := "Exigencia de título translativo de dominio válido respecto de la persona.", funcionesAsociadas := ["validezTituloTranslativoTradicionArt691"] }
  , { unidadId := "art-692", categoria := .regla_derrotable, resumen := "Nulidad de tradición por error en identidad de especie, persona o título; irrelevancia del error nominal.", funcionesAsociadas := ["validezTradicionSinErrorEsencialArt692"] }
  , { unidadId := "art-693", categoria := .regla_determinista, resumen := "Invalidez de la tradición por error unilateral o bilateral sobre el título translativo.", funcionesAsociadas := ["tradicionInvalidaPorErrorTituloArt693"] }
  , { unidadId := "art-694", categoria := .regla_determinista, resumen := "Invalidez de la tradición por error de mandatarios o representantes legales.", funcionesAsociadas := ["validezTradicionRepresentanteSinErrorArt694"] }
  , { unidadId := "art-695", categoria := .regla_determinista, resumen := "Exigencia de solemnidades especiales legales para la transferencia del dominio.", funcionesAsociadas := ["transfiereDominioConSolemnidadesArt695"] }
  , { unidadId := "art-696", categoria := .regla_derrotable, resumen := "Tradición bajo condición suspensiva o resolutoria y transferencia aun sin pago salvo reserva.", funcionesAsociadas := ["transfiereDominioTrasEntregaArt696"] }
  , { unidadId := "art-697", categoria := .regla_derrotable, resumen := "Exigibilidad de la tradición de lo debido sin plazo pendiente ni disposición judicial en contrario.", funcionesAsociadas := ["exigibilidadTradicionDeudaArt697"] }
  , { unidadId := "art-698", categoria := .regla_derrotable, resumen := "Tradición hecha por quien no es verdadero dueño y convalidación retroactiva si adquiere después.", funcionesAsociadas := ["derechosAdquiridosTradenteNoDuenoArt698"] }
  , { unidadId := "art-699", categoria := .regla_determinista, resumen := "Habilitación del adquirente para ganar el dominio por prescripción mediante la tradición.", funcionesAsociadas := ["habilitaPrescripcionAdquirenteArt699"] }
  , { unidadId := "art-700", categoria := .definicion, resumen := "Medios taxativos para verificar la tradición de cosas corporales muebles.", funcionesAsociadas := ["MedioTradicionMuebleArt700", "tradicionMuebleValidaArt700"] }
  , { unidadId := "art-701", categoria := .regla_determinista, resumen := "Tradición de piedras o frutos pendientes en el momento de separación con permiso del dueño.", funcionesAsociadas := ["momentoTradicionFrutosOPiedrasArt701"] }
  , { unidadId := "art-702", categoria := .regla_determinista, resumen := "Tradición de dominio y derechos reales inmobiliarios por inscripción en el Registro de la Propiedad.", funcionesAsociadas := ["DerechoRealInmobiliarioArt702", "tradicionInmueblePorInscripcionArt702"] }
  , { unidadId := "art-703", categoria := .regla_determinista, resumen := "Competencia territorial cantonal para la inscripción registral de uno o varios inmuebles.", funcionesAsociadas := ["inscripcionCantonalCompletaArt703"] }
  , { unidadId := "art-704", categoria := .regla_determinista, resumen := "Inscripciones previas habilitantes para disponer de inmuebles hereditarios de consuno o por hijuela.", funcionesAsociadas := ["TipoDisposicionInmuebleHereditarioArt704", "habilitadoDisponerInmuebleHereditarioArt704"] }
  , { unidadId := "art-705", categoria := .regla_determinista, resumen := "Sentencia ejecutoriada de prescripción adquisitiva como título inscribible.", funcionesAsociadas := ["sentenciaPrescripcionComoTituloInscribibleArt705"] }
  , { unidadId := "art-706", categoria := .regla_determinista, resumen := "Requisitos formales de exhibición documental y contenido general de la inscripción.", funcionesAsociadas := ["RequisitosInscripcionArt706", "inscripcionTituloValidaArt706"] }
  , { unidadId := "art-707", categoria := .regla_determinista, resumen := "Requisitos específicos para inscripción de testamentos, sentencias/decretos y particiones.", funcionesAsociadas := ["TipoActoEspecialInscripcionArt707", "contenidoEspecialInscripcionValidoArt707"] }
  , { unidadId := "art-708", categoria := .regla_determinista, resumen := "Obligación de mencionar la inscripción precedente al transferir un derecho antes inscrito.", funcionesAsociadas := ["mencionInscripcionPrecedenteArt708"] }
  , { unidadId := "art-709", categoria := .regla_determinista, resumen := "Publicidad previa en periódico y carteles en 3 parajes para primera inscripción entre vivos.", funcionesAsociadas := ["cartelesMinimosFincaNoInscritaArt709", "requisitosPrimeraInscripcionActoEntreVivosArt709"] }
  , { unidadId := "art-710", categoria := .regla_derrotable, resumen := "Custodia en archivo del registrador de minutas o documentos no protocolizados.", funcionesAsociadas := ["custodiaMinutasEnRegistroArt710"] }
  , { unidadId := "art-711", categoria := .no_operativa, resumen := "Remisión normativa a la Ley de Registro e Inscripciones sobre deberes y solemnidades.", funcionesAsociadas := [] }
  , { unidadId := "art-712", categoria := .regla_determinista, resumen := "Ineficacia posesoria de títulos sujetos a inscripción mientras ésta no se efectúe.", funcionesAsociadas := ["posesionEfectivaDerechoInscritoArt712"] }
  , { unidadId := "art-713", categoria := .regla_determinista, resumen := "Tradición del derecho real de servidumbre mediante inscripción de escritura pública.", funcionesAsociadas := ["tradicionServidumbrePorEscrituraInscritaArt713"] }
  , { unidadId := "art-714", categoria := .regla_determinista, resumen := "Tradición de derechos personales cedidos mediante entrega del título al cesionario.", funcionesAsociadas := ["tradicionDerechosPersonalesArt714"] }
  , { unidadId := "art-715", categoria := .definicion, resumen := "Definición de posesión y presunción legal de dominio a favor del poseedor.", funcionesAsociadas := ["ElementosPosesionArt715", "esPoseedorYReputadoDuenoArt715"] }
  , { unidadId := "art-716", categoria := .regla_determinista, resumen := "Posibilidad jurídica de poseer una misma cosa por varios títulos.", funcionesAsociadas := ["posesionPorVariosTitulosPermitidaArt716"] }
  , { unidadId := "art-717", categoria := .definicion, resumen := "Clasificación de la posesión en regular e irregular y sus requisitos constitutivos.", funcionesAsociadas := ["CalidadPosesionArt717", "clasificarPosesionArt717"] }
  , { unidadId := "art-718", categoria := .definicion, resumen := "Taxonomía del justo título (constitutivo, translaticio, transacciones y exclusiones).", funcionesAsociadas := ["NaturalezaTituloArt718", "esJustoTituloArt718"] }
  , { unidadId := "art-719", categoria := .regla_derrotable, resumen := "Causales de título injusto y salvedad de posesión efectiva o testamento reconocido.", funcionesAsociadas := ["DefectoTituloArt719", "tituloEsInjustoArt719"] }
  , { unidadId := "art-720", categoria := .regla_determinista, resumen := "Efecto retroactivo de la validación del título inicialmente nulo.", funcionesAsociadas := ["validacionTituloRetroactivaArt720"] }
  , { unidadId := "art-721", categoria := .regla_determinista, resumen := "Concepto de buena fe posesoria y presunción iure et de iure de mala fe por error de derecho.", funcionesAsociadas := ["evaluarBuenaFePoseedorArt721"] }
  , { unidadId := "art-722", categoria := .regla_derrotable, resumen := "Presunción general de buena fe y carga de probar la mala fe salvo presunción legal contraria.", funcionesAsociadas := ["presuncionBuenaFeArt722"] }
  , { unidadId := "art-723", categoria := .definicion, resumen := "Definición residual de posesión irregular por falta de requisitos del Art. 717.", funcionesAsociadas := ["esPosesionIrregularArt723"] }
  , { unidadId := "art-724", categoria := .definicion, resumen := "Enumeración taxativa de posesiones viciosas: violenta y clandestina.", funcionesAsociadas := ["VicioPosesionArt724", "esPosesionViciosaArt724"] }
  , { unidadId := "art-725", categoria := .definicion, resumen := "Definición de posesión violenta adquirida mediante fuerza actual o inminente.", funcionesAsociadas := ["esPosesionViolentaArt725"] }
  , { unidadId := "art-726", categoria := .regla_determinista, resumen := "Calificación como violento de quien se apodera en ausencia y repele al dueño al volver.", funcionesAsociadas := ["apoderamientoConRepulsionEsViolentoArt726"] }
  , { unidadId := "art-727", categoria := .regla_determinista, resumen := "Alcance subjetivo y por agentes o ratificación de la violencia posesoria.", funcionesAsociadas := ["configuraViolenciaPosesoriaArt727"] }
  , { unidadId := "art-728", categoria := .definicion, resumen := "Definición de posesión clandestina ejercida ocultándola a los legitimados para oponerse.", funcionesAsociadas := ["esPosesionClandestinaArt728"] }
  , { unidadId := "art-729", categoria := .definicion, resumen := "Definición de mera tenencia y supuestos que reconocen dominio ajeno.", funcionesAsociadas := ["TituloMeraTenenciaArt729", "esMeroTenedorArt729"] }
  , { unidadId := "art-730", categoria := .regla_determinista, resumen := "Susceptibilidad de las cosas incorporales a las mismas calidades y vicios posesorios.", funcionesAsociadas := ["posesionIncorporalMismasCalidadesArt730"] }
  , { unidadId := "art-731", categoria := .regla_derrotable, resumen := "Inmutabilidad de la mera tenencia por el simple lapso salvo regla 4a del Art. 2410.", funcionesAsociadas := ["lapsoMudaMeraTenenciaEnPosesionArt731"] }
  , { unidadId := "art-732", categoria := .regla_determinista, resumen := "Carácter originario de la posesión del sucesor y facultad de añadir la serie de antecesores.", funcionesAsociadas := ["accesionPosesionAntecesoresArt732"] }
  , { unidadId := "art-733", categoria := .regla_derrotable, resumen := "Efecto declarativo de la partición sobre la posesión exclusiva y validez de gravámenes parciales.", funcionesAsociadas := ["efectoParticionSobrePosesionYEnajenacionesArt733"] }
  , { unidadId := "art-734", categoria := .regla_determinista, resumen := "Presunciones de continuidad posesoria y de posesión en el tiempo intermedio.", funcionesAsociadas := ["presuncionContinuidadPosesionArt734"] }
  , { unidadId := "art-735", categoria := .regla_determinista, resumen := "Adquisición de la posesión personalmente, por mandatario o por representante legal.", funcionesAsociadas := ["tomaPosesionPorRepresentanteArt735"] }
  , { unidadId := "art-736", categoria := .regla_determinista, resumen := "Momento de inicio y retroactividad de la posesión tomada por mandatario o gestor sin poder.", funcionesAsociadas := ["inicioPosesionPorMandatarioOGestorArt736"] }
  , { unidadId := "art-737", categoria := .regla_derrotable, resumen := "Adquisición de posesión legal de la herencia desde la delación y efecto retroactivo de repudiación.", funcionesAsociadas := ["posesionHerenciaDesdeDelacionArt737"] }
  , { unidadId := "art-738", categoria := .no_operativa, resumen := "Norma declarada inconstitucional según estado oficial vigente del corpus.", funcionesAsociadas := [] }
  , { unidadId := "art-739", categoria := .regla_determinista, resumen := "Exigencia de inscripción registral para adquirir posesión de bienes sujetos a tradición inscrita.", funcionesAsociadas := ["adquisicionPosesionBienInscribibleArt739"] }
  , { unidadId := "art-740", categoria := .regla_determinista, resumen := "Conservación de la posesión al transferir la mera tenencia por título no translativo.", funcionesAsociadas := ["conservaPosesionAlCederTenenciaArt740"] }
  , { unidadId := "art-741", categoria := .regla_derrotable, resumen := "Pérdida de posesión por apoderamiento ajeno con ánimo de dueño salvo excepciones legales.", funcionesAsociadas := ["perdidaPosesionPorApoderamientoArt741"] }
  , { unidadId := "art-742", categoria := .regla_determinista, resumen := "Conservación de posesión de mueble bajo poder del poseedor aunque ignore su paradero.", funcionesAsociadas := ["conservaPosesionMuebleBajoPoderArt742"] }
  , { unidadId := "art-743", categoria := .regla_determinista, resumen := "Causales taxativas de cancelación para hacer cesar la posesión inscrita.", funcionesAsociadas := ["CausalCancelacionInscripcionArt743", "cesaPosesionInscritaArt743"] }
  , { unidadId := "art-744", categoria := .regla_determinista, resumen := "Pérdida de posesión de inmueble no inscrito por apoderamiento violento o clandestino.", funcionesAsociadas := ["perdidaPosesionInmuebleNoInscritoArt744"] }
  , { unidadId := "art-745", categoria := .regla_derrotable, resumen := "Ineficacia de la usurpación del tenedor y efecto de su enajenación según exista inscripción.", funcionesAsociadas := ["efectoUsurpacionPorMeroTenedorArt745"] }
  , { unidadId := "art-746", categoria := .regla_determinista, resumen := "Efecto retroactivo de la recuperación legal de la posesión durante el tiempo intermedio.", funcionesAsociadas := ["recuperacionLegalRetrotraePosesionArt746"] }
  , { unidadId := "art-747", categoria := .definicion, resumen := "Enumeración taxativa de los modos de limitación del dominio.", funcionesAsociadas := ["ModoLimitacionDominioArt747", "esLimitacionDominioValidaArt747"] }
  , { unidadId := "art-748", categoria := .definicion, resumen := "Definición de propiedad fiduciaria, fideicomiso y restitución.", funcionesAsociadas := ["ConceptoFideicomisoArt748", "esPropiedadFiduciariaArt748"] }
  , { unidadId := "art-749", categoria := .regla_determinista, resumen := "Objeto lícito del fideicomiso sobre herencia, cuota determinada o cuerpos ciertos.", funcionesAsociadas := ["ObjetoFideicomisoArt749", "objetoFideicomisoValidoArt749"] }
  , { unidadId := "art-750", categoria := .regla_determinista, resumen := "Solemnidad constitutiva del fideicomiso e inscripción obligatoria sobre inmuebles.", funcionesAsociadas := ["constitucionFideicomisoValidaArt750"] }
  , { unidadId := "art-751", categoria := .regla_determinista, resumen := "Compatibilidad simultánea de usufructo y fideicomiso sobre una misma propiedad.", funcionesAsociadas := ["coexistenciaUsufructoYFideicomisoArt751"] }
  , { unidadId := "art-752", categoria := .regla_determinista, resumen := "Validez de designar fideicomisario que aún no existe pero cuya existencia se espera.", funcionesAsociadas := ["fideicomisarioFuturoPermitidoArt752"] }
  , { unidadId := "art-753", categoria := .regla_determinista, resumen := "Condición esencial de existencia del fideicomisario o sustituto al tiempo de la restitución.", funcionesAsociadas := ["condicionExistenciaFideicomisarioArt753"] }
  , { unidadId := "art-754", categoria := .regla_derrotable, resumen := "Plazo máximo de 15 años para cumplimiento de la condición fiduciaria salvo muerte del fiduciario.", funcionesAsociadas := ["plazoMaxCondicionFideicomisoAniosArt754", "condicionFideicomisoEnPlazoArt754"] }
  , { unidadId := "art-755", categoria := .regla_determinista, resumen := "Exclusión del fideicomiso respecto de disposiciones a día que no equivalen a condición.", funcionesAsociadas := ["disposicionADiaNoEsFideicomisoArt755"] }
  , { unidadId := "art-756", categoria := .regla_determinista, resumen := "Facultad de nombrar pluralidad de fiduciarios y fideicomisarios.", funcionesAsociadas := ["pluralidadFiduciariosYFideicomisariosArt756"] }
  , { unidadId := "art-757", categoria := .regla_determinista, resumen := "Facultad de designar sustitutos de diversos grados para el fideicomisario.", funcionesAsociadas := ["sustitucionFideicomisariaPermitidaArt757"] }
  , { unidadId := "art-758", categoria := .regla_determinista, resumen := "Reconocimiento exclusivo de sustitutos designados expresamente en el acto constitutivo.", funcionesAsociadas := ["sustitutoFideicomisarioReconocidoArt758"] }
  , { unidadId := "art-759", categoria := .regla_determinista, resumen := "Prohibición de fideicomisos sucesivos y extinción de expectativas ulteriores.", funcionesAsociadas := ["fideicomisosSucesivosProhibidosArt759"] }
  , { unidadId := "art-760", categoria := .regla_determinista, resumen := "Distribución e ingreso gradual de fideicomisarios de primer grado dentro del límite de 15 años.", funcionesAsociadas := ["ingresoFideicomisariosPrimerGradoEnPlazoArt760"] }
  , { unidadId := "art-761", categoria := .regla_determinista, resumen := "Atribución supletoria del goce fiduciario al constituyente o sus herederos si falta fiduciario.", funcionesAsociadas := ["TitularFiduciarioSupletorioArt761", "fiduciarioSupletorioPorFaltaArt761"] }
  , { unidadId := "art-762", categoria := .regla_determinista, resumen := "Restricción a facultades de curador de bienes cuando se reservan frutos pendiente la condición.", funcionesAsociadas := ["tenedorFiduciarioReservaFrutosArt762"] }
  , { unidadId := "art-763", categoria := .regla_determinista, resumen := "Derecho de acrecer entre dos o más propietarios fiduciarios.", funcionesAsociadas := ["acrecerEntreConfiduciariosArt763"] }
  , { unidadId := "art-764", categoria := .regla_derrotable, resumen := "Enajenabilidad y transmisibilidad de la propiedad fiduciaria con mantenimiento de indivisión y gravamen.", funcionesAsociadas := ["enajenacionYTransmisionFiduciariaArt764"] }
  , { unidadId := "art-765", categoria := .regla_mixta, resumen := "Atribución judicial de administración al confiduciario que dé mejores seguridades de conservación.", funcionesAsociadas := ["administracionPluralFiduciariosArt765"] }
  , { unidadId := "art-766", categoria := .regla_determinista, resumen := "Régimen de indivisión y facultad de pedir división cuando concurren cuota fiduciaria y absoluta.", funcionesAsociadas := ["concurrenciaFiduciarioYDuenoAbsolutoArt766"] }
  , { unidadId := "art-767", categoria := .regla_determinista, resumen := "Equiparación general de derechos y cargas del fiduciario a los del usufructuario.", funcionesAsociadas := ["derechosYCargasFiduciarioComoUsufructuarioArt767"] }
  , { unidadId := "art-768", categoria := .regla_derrotable, resumen := "Exención de caución para el fiduciario salvo sentencia judicial como providencia conservatoria.", funcionesAsociadas := ["fiduciarioObligadoACaucionArt768"] }
  , { unidadId := "art-769", categoria := .regla_mixta, resumen := "Reembolso de expensas extraordinarias: valor actual en obras materiales y rebaja de 1/10 anual en inmateriales.", funcionesAsociadas := ["aniosAmortizacionExpensaInmaterialArt769", "reembolsoExpensaExtraordinariaFiduciarioArt769"] }
  , { unidadId := "art-770", categoria := .regla_determinista, resumen := "Asimilación a tutela/curaduría para gravámenes y requisito de autorización judicial previa con audiencia.", funcionesAsociadas := ["gravamenFiduciarioOponibleArt770"] }
  , { unidadId := "art-771", categoria := .regla_determinista, resumen := "Libre administración conservando integridad y valor, y responsabilidad por deterioro culpable.", funcionesAsociadas := ["administracionYResponsabilidadFiduciarioArt771"] }
  , { unidadId := "art-772", categoria := .regla_derrotable, resumen := "Improcedencia de cobro de mejoras no necesarias salvo pacto, y compensación hasta la indemnización debida.", funcionesAsociadas := ["reclamoOCompensacionMejorasNoNecesariasArt772"] }
  , { unidadId := "art-773", categoria := .regla_determinista, resumen := "Cláusulas de goce a su arbitrio y libre disposición en la propiedad fiduciaria.", funcionesAsociadas := ["regimenFiduciarioLibreGozoyDisposicionArt773"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cc_b7_aluvion_puerto_habilitado_pertenece_estado_art666 :
    asignarTerrenoAluvionArt666 true false = .estadoPorPuertoHabilitado := by
  rfl

theorem thm_cc_b7_avulsion_fuera_de_anio_sin_reclamo_pasa_destino_art668 :
    ∀ (a : Anios),
      a.valor > 1 →
      titularSueloAvulsionArt668 a false = .duenoSitioDestino := by
  intro a ha
  unfold titularSueloAvulsionArt668 plazoReclamoAvulsionAniosArt668
  have h1 : (false && decide (a.valor ≤ 1)) = false := rfl
  simp [ha]

theorem thm_cc_b7_condicion_fideicomiso_supera_15_anios_fallida_art754 :
    ∀ (a : Anios),
      a.valor > 15 →
      condicionFideicomisoEnPlazoArt754 a false = false := by
  intro a ha
  unfold condicionFideicomisoEnPlazoArt754 plazoMaxCondicionFideicomisoAniosArt754
  simp only [Bool.false_or, decide_eq_false_iff_not]
  omega

theorem thm_cc_b7_condicion_muerte_fiduciario_no_caduca_a_15_anios_art754 :
    ∀ (a : Anios),
      condicionFideicomisoEnPlazoArt754 a true = true := by
  intro a
  rfl

theorem thm_cc_b7_expensa_inmaterial_amortizada_a_cero_tras_10_anios_art769 :
    ∀ (v c : CentavosUSD) (a : Anios),
      a.valor > 10 →
      reembolsoExpensaExtraordinariaFiduciarioArt769 false v c a = ⟨0⟩ := by
  intro v c a ha
  unfold reembolsoExpensaExtraordinariaFiduciarioArt769 aniosAmortizacionExpensaInmaterialArt769
  simp [ha]

theorem thm_cc_b7_error_derecho_presume_mala_fe_art721 :
    ∀ (c j : Bool),
      evaluarBuenaFePoseedorArt721 c j true = false := by
  intro c j
  rfl

theorem thm_cc_b7_posesion_irregular_complemento_regular_art723 :
    ∀ (jt bf tr ht : Bool),
      esPosesionIrregularArt723 jt bf tr ht =
      !(clasificarPosesionArt717 jt bf tr ht == .regular) := by
  intro jt bf tr ht
  unfold esPosesionIrregularArt723
  cases clasificarPosesionArt717 jt bf tr ht <;> rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    frutosCivilesPertenecenADuenoArt664 true true = true ∧
    frutosCivilesPertenecenADuenoArt664 true false = false ∧
    esAluvionArt665 ⟨true, true⟩ = true ∧
    esAluvionArt665 ⟨true, false⟩ = false ∧
    asignarTerrenoAluvionArt666 false false = .heredadesRiberenas ∧
    asignarTerrenoAluvionArt666 false true = .riberaOCauceNoAccede ∧
    superficieTrianguloAluvionPorHeredadArt667 1000 = 500 ∧
    superficieTrianguloAluvionPorHeredadArt667 10000 = 5000 ∧
    superficieTrianguloAluvionPorHeredadArt667 999 = 499 ∧
    titularSueloAvulsionArt668 ⟨0⟩ true = .duenoOriginalParaLlevarse ∧
    titularSueloAvulsionArt668 ⟨1⟩ true = .duenoOriginalParaLlevarse ∧
    titularSueloAvulsionArt668 ⟨1⟩ false = .duenoOriginalParaLlevarse ∧
    titularSueloAvulsionArt668 ⟨2⟩ false = .duenoSitioDestino ∧
    conservaPropiedadYRecuperaPosesionInundacionArt669 true = (true, true) ∧
    conservaPropiedadYRecuperaPosesionInundacionArt669 false = (true, false) ∧
    restitucionYAccesionCauceSecoArt670 true true true = (true, 2) ∧
    accesionBrazosNoReunidosArt671 true true = true ∧
    asignacionNuevaIslaArt672 .ocupadaAlternativamentePorAguas 0 10 = false ∧
    asignacionNuevaIslaArt672 .islaEnLago 5 10 = true ∧
    asignacionNuevaIslaArt672 .islaEnLago 6 10 = false ∧
    configuraAdjuncionArt673 ⟨true, true, true, true⟩ = true ∧
    configuraAdjuncionArt673 ⟨true, false, true, true⟩ = false ∧
    adquisicionPorAdjuncionArt674 true true true = true ∧
    principalPorEstimacionOAfeccionArt675 false true true false = .primeraCosa ∧
    principalPorUsoOrnatoComplementoArt676 true = false ∧
    principalPorMayorVolumenArt677 10 5 = .primeraCosa ∧
    titularObraEspecificacionArt678 true true true false = .especificanteIndemnizandoPerjuicios ∧
    titularMezclaArt679 true true true = some .duenoMateriaSuperiorPagandoResto ∧
    puedePedirSeparacionMateriaArt680 true true true = true ∧
    derechoRestitucionEquivalenteOValorArt681 true true = true ∧
    presuncionConsentimientoUsoMateriaArt682 true = (true, true) ∧
    sancionUsoMateriaSinJustaCausaArt683 true true true false = .pierdeYPagaPerjuiciosMasAccionPenal ∧
    reglaEdificacionSueloPropioMaterialAjenoArt684 true true false false = (true, true, false) ∧
    derechoDuenoTerrenoEdificadoArt685 true false = .obligadoAPagarValorObraParaRecobrar := by
  decide

example :
    configuraTradicionArt686 ⟨true, true, true⟩ = true ∧
    tradenteYRepresentacionValidaArt687 false false true = true ∧
    validezTradicionPorVoluntadTradenteArt688 false true = true ∧
    validezTradicionPorConsentimientoAdquirenteArt689 false true = true ∧
    validezTradicionPorMandatarioDentroLimitesArt690 true = true ∧
    validezTituloTranslativoTradicionArt691 true true true = false ∧
    validezTradicionSinErrorEsencialArt692 false false false true = true ∧
    validezTradicionSinErrorEsencialArt692 true false false false = false ∧
    tradicionInvalidaPorErrorTituloArt693 false true = true ∧
    validezTradicionRepresentanteSinErrorArt694 true = false ∧
    transfiereDominioConSolemnidadesArt695 true false = false ∧
    transfiereDominioTrasEntregaArt696 true false true true = false ∧
    exigibilidadTradicionDeudaArt697 true false false = true ∧
    derechosAdquiridosTradenteNoDuenoArt698 false true = true ∧
    habilitaPrescripcionAdquirenteArt699 true true = true ∧
    tradicionMuebleValidaArt700 true .entregaLlavesLugarGuarda = true ∧
    momentoTradicionFrutosOPiedrasArt701 true true = true ∧
    tradicionInmueblePorInscripcionArt702 .hipoteca true = true ∧
    inscripcionCantonalCompletaArt703 0 0 = false ∧
    inscripcionCantonalCompletaArt703 1 1 = true ∧
    inscripcionCantonalCompletaArt703 2 1 = false ∧
    inscripcionCantonalCompletaArt703 2 2 = true ∧
    habilitadoDisponerInmuebleHereditarioArt704 .disposicionIndividualPorHerederoAdjudicatario true true true false = false ∧
    sentenciaPrescripcionComoTituloInscribibleArt705 true = true ∧
    inscripcionTituloValidaArt706 ⟨true, true, true, true⟩ = true ∧
    contenidoEspecialInscripcionValidoArt707 .testamento true true = true ∧
    mencionInscripcionPrecedenteArt708 true false = false ∧
    requisitosPrimeraInscripcionActoEntreVivosArt709 true true 2 = false ∧
    requisitosPrimeraInscripcionActoEntreVivosArt709 true true 3 = true ∧
    requisitosPrimeraInscripcionActoEntreVivosArt709 true true 4 = true ∧
    custodiaMinutasEnRegistroArt710 false false true = true ∧
    posesionEfectivaDerechoInscritoArt712 true false = false ∧
    tradicionServidumbrePorEscrituraInscritaArt713 true true true true = true ∧
    tradicionDerechosPersonalesArt714 true = true := by
  decide

example :
    esPoseedorYReputadoDuenoArt715 ⟨true, true⟩ false = (true, true) ∧
    posesionPorVariosTitulosPermitidaArt716 0 = false ∧
    posesionPorVariosTitulosPermitidaArt716 1 = true ∧
    clasificarPosesionArt717 true true true true = .regular ∧
    esJustoTituloArt718 .sentenciaSobreDerechosLitigiosos = false ∧
    tituloEsInjustoArt719 .putativoConPosesionEfectivaOTestamentoReconocido = false ∧
    validacionTituloRetroactivaArt720 true = true ∧
    evaluarBuenaFePoseedorArt721 true false false = true ∧
    presuncionBuenaFeArt722 false false = true ∧
    esPosesionIrregularArt723 true true true false = true ∧
    esPosesionViciosaArt724 .violenta = true ∧
    esPosesionViolentaArt725 false true = true ∧
    apoderamientoConRepulsionEsViolentoArt726 true true = true ∧
    configuraViolenciaPosesoriaArt727 true true = true ∧
    esPosesionClandestinaArt728 true = true ∧
    esMeroTenedorArt729 .usufructuario true = true ∧
    posesionIncorporalMismasCalidadesArt730 true .clandestina = (.regular, true) ∧
    lapsoMudaMeraTenenciaEnPosesionArt731 false = false ∧
    accesionPosesionAntecesoresArt732 true true 3 4 = 7 ∧
    efectoParticionSobrePosesionYEnajenacionesArt733 false false = false ∧
    presuncionContinuidadPosesionArt734 true true = true ∧
    tomaPosesionPorRepresentanteArt735 false true false = true ∧
    inicioPosesionPorMandatarioOGestorArt736 false true = true ∧
    posesionHerenciaDesdeDelacionArt737 true true = false ∧
    adquisicionPosesionBienInscribibleArt739 true false = false ∧
    conservaPosesionAlCederTenenciaArt740 true = true ∧
    perdidaPosesionPorApoderamientoArt741 true false = true ∧
    conservaPosesionMuebleBajoPoderArt742 true true = true ∧
    cesaPosesionInscritaArt743 .subsisteInscripcion = false ∧
    perdidaPosesionInmuebleNoInscritoArt744 true true true = true ∧
    efectoUsurpacionPorMeroTenedorArt745 true true false = false ∧
    recuperacionLegalRetrotraePosesionArt746 true = true := by
  decide

example :
    esLimitacionDominioValidaArt747 .patrimonioFamiliar = true ∧
    esPropiedadFiduciariaArt748 ⟨true, true⟩ = true ∧
    objetoFideicomisoValidoArt749 .unoOMasCuerposCiertos = true ∧
    objetoFideicomisoValidoArt749 .cosaIndeterminadaNoCuerpoCierto = false ∧
    constitucionFideicomisoValidaArt750 true false true true = true ∧
    coexistenciaUsufructoYFideicomisoArt751 true true = true ∧
    fideicomisarioFuturoPermitidoArt752 false true = true ∧
    condicionExistenciaFideicomisarioArt753 false true true = true ∧
    condicionFideicomisoEnPlazoArt754 ⟨14⟩ false = true ∧
    condicionFideicomisoEnPlazoArt754 ⟨15⟩ false = true ∧
    condicionFideicomisoEnPlazoArt754 ⟨16⟩ false = false ∧
    disposicionADiaNoEsFideicomisoArt755 false = true ∧
    pluralidadFiduciariosYFideicomisariosArt756 0 1 = false ∧
    pluralidadFiduciariosYFideicomisariosArt756 1 0 = false ∧
    pluralidadFiduciariosYFideicomisariosArt756 1 1 = true ∧
    sustitucionFideicomisariaPermitidaArt757 0 true = false ∧
    sustitucionFideicomisariaPermitidaArt757 1 true = true ∧
    sustitutoFideicomisarioReconocidoArt758 true = true ∧
    fideicomisosSucesivosProhibidosArt759 true = false ∧
    ingresoFideicomisariosPrimerGradoEnPlazoArt760 ⟨15⟩ true = true ∧
    ingresoFideicomisariosPrimerGradoEnPlazoArt760 ⟨16⟩ true = false ∧
    fiduciarioSupletorioPorFaltaArt761 false true = .constituyenteViviente ∧
    tenedorFiduciarioReservaFrutosArt762 true false = true ∧
    acrecerEntreConfiduciariosArt763 1 true = false ∧
    acrecerEntreConfiduciariosArt763 2 true = true ∧
    acrecerEntreConfiduciariosArt763 3 true = true ∧
    enajenacionYTransmisionFiduciariaArt764 true false true true = false ∧
    administracionPluralFiduciariosArt765 1 true true = false ∧
    administracionPluralFiduciariosArt765 2 true true = true ∧
    administracionPluralFiduciariosArt765 3 true true = true ∧
    concurrenciaFiduciarioYDuenoAbsolutoArt766 true false false = true ∧
    derechosYCargasFiduciarioComoUsufructuarioArt767 false = true ∧
    fiduciarioObligadoACaucionArt768 true = true ∧
    reembolsoExpensaExtraordinariaFiduciarioArt769 true ⟨5000⟩ ⟨1000⟩ ⟨5⟩ = ⟨5000⟩ ∧
    reembolsoExpensaExtraordinariaFiduciarioArt769 false ⟨0⟩ ⟨1000⟩ ⟨1⟩ = ⟨900⟩ ∧
    reembolsoExpensaExtraordinariaFiduciarioArt769 false ⟨0⟩ ⟨1000⟩ ⟨9⟩ = ⟨100⟩ ∧
    reembolsoExpensaExtraordinariaFiduciarioArt769 false ⟨0⟩ ⟨1000⟩ ⟨10⟩ = ⟨0⟩ ∧
    reembolsoExpensaExtraordinariaFiduciarioArt769 false ⟨0⟩ ⟨1000⟩ ⟨11⟩ = ⟨0⟩ ∧
    gravamenFiduciarioOponibleArt770 true true = true ∧
    administracionYResponsabilidadFiduciarioArt771 true false = (true, false) ∧
    reclamoOCompensacionMejorasNoNecesariasArt772 false ⟨800⟩ ⟨500⟩ = ⟨500⟩ ∧
    regimenFiduciarioLibreGozoyDisposicionArt773 true true = (false, true) := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque07
