import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque08

Formalización granular integral de las 110 unidades del Bloque08 del
**Código Civil** (`codigo-civil`, Arts. 774–883):
- Extinción del fideicomiso (Arts. 774–777)
- Del derecho de usufructo: constitución, tope de 30 años para corporaciones/fundaciones,
  caución e inventario, derechos, cargas, refecciones mayores y extinción (Arts. 778–824)
- De los derechos de uso y de habitación y habitación vitalicia conyugal (Arts. 825–834)
- Del patrimonio familiar: tope USD 48.000 + USD 4.000 por hijo, publicidad 3d/10d,
  descendientes hasta 2do grado, exención alcabala y 50 % aranceles (Arts. 835–858)
- De las servidumbres: clasificación, ejercicio, aguas, demarcación, cerramiento
  (prescripción 10 años), medianería y tránsito legal (Arts. 859–883).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque08

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-civil"
def codigoPadre : String := "CodigoCivil"
def bloqueId : String := "Bloque08"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-774", "art-775", "art-776", "art-777", "art-778", "art-779", "art-780", "art-781"
  , "art-782", "art-783", "art-784", "art-785", "art-786", "art-787", "art-788", "art-789"
  , "art-790", "art-791", "art-792", "art-793", "art-794", "art-795", "art-796", "art-797"
  , "art-798", "art-799", "art-800", "art-801", "art-802", "art-803", "art-804", "art-805"
  , "art-806", "art-807", "art-808", "art-809", "art-810", "art-811", "art-812", "art-813"
  , "art-814", "art-815", "art-816", "art-817", "art-818", "art-819", "art-820", "art-821"
  , "art-822", "art-823", "art-824", "art-825", "art-826", "art-827", "art-828", "art-829"
  , "art-830", "art-831", "art-832", "art-833", "art-834", "art-835", "art-836", "art-837"
  , "art-838", "art-839", "art-840", "art-841", "art-842", "art-843", "art-844", "art-845"
  , "art-846", "art-847", "art-848", "art-849", "art-850", "art-851", "art-852", "art-853"
  , "art-854", "art-855", "art-856", "art-857", "art-858", "art-859", "art-860", "art-861"
  , "art-862", "art-863", "art-864", "art-865", "art-866", "art-867", "art-868", "art-869"
  , "art-870", "art-871", "art-872", "art-873", "art-874", "art-875", "art-876", "art-877"
  , "art-878", "art-879", "art-880", "art-881", "art-882", "art-883"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive TitularProvidenciaConservatoriaArt774 where
  | fideicomisario
  | ascendientesFideicomisarioNoExistente
  | personeroCorporacionOFundacion
  | personeroEstablecimientoCaridad
  deriving DecidableEq, Repr, BEq

inductive CausalExtincionFideicomisoArt776 where
  | restitucion
  | resolucionDerechoAutor
  | destruccionTotalCosa
  | renunciaFideicomisario
  | faltaOExpiracionCondicion
  | confusionUnicoFideicomisarioYFiduciario
  deriving DecidableEq, Repr, BEq

inductive ModalidadRestitucionUsufructoArt778 where
  | conservarYRestituirMismaCosa
  | devolverIgualCantidadYCalidadOValor
  deriving DecidableEq, Repr, BEq

inductive ModoConstitucionUsufructoArt780 where
  | porLey
  | porTestamento
  | porActoEntreVivos
  | porPrescripcion
  deriving DecidableEq, Repr, BEq

structure ConceptoObraMayorArt812 where
  ocurreUnaVezOALargosIntervalos : Bool
  concierneConservacionYUtilidadPermanente : Bool
  deriving DecidableEq, Repr, BEq

inductive CausalExtincionUsufructoArt820 where
  | muerteUsufructuario
  | resolucionDerechoConstituyente
  | consolidacionConPropiedad
  | prescripcion
  | renunciaUsufructuario
  deriving DecidableEq, Repr, BEq

inductive SancionJudicialUsufructoArt823 where
  | sinTerminacionJudicial
  | cesacionAbsolutaUsufructo
  | restitucionConPensionAnual
  deriving DecidableEq, Repr, BEq

inductive ModalidadUsoOHabitacionArt825 where
  | derechoDeUso
  | derechoDeHabitacion
  deriving DecidableEq, Repr, BEq

structure NecesidadesFamiliaArt829 where
  esConyugeOHijo : Bool
  viviaACostaAlConstituirse : Bool
  esAlimentarioLegal : Bool
  deriving DecidableEq, Repr, BEq

inductive ActoRestringidoPatrimonioArt840 where
  | division
  | comodato
  | sociedad
  | rentaVitalicia
  | anticresis
  deriving DecidableEq, Repr, BEq

structure RequisitosSolicitudPatrimonioArt845 where
  datosPeticionarioYBeneficiarios : Bool
  individualizacionYLinderosInmuebles : Bool
  certificadoRegistralLibreGravamenesYLitigios : Bool
  avaluoPericialDentroLimiteArt843 : Bool
  deriving DecidableEq, Repr, BEq

inductive CausalExtincionPatrimonioArt851 where
  | fallecimientoTodosBeneficiariosDeCelibe
  | terminacionMatrimonioSinBeneficiariosVivos
  | acuerdoConyugesSinHijosONietosBeneficiarios
  | subrogacionAutorizadaPorJuezONotario
  deriving DecidableEq, Repr, BEq

structure ElementosServidumbreArt859 where
  gravamenSobrePredio : Bool
  utilidadDeOtroPredio : Bool
  prediosDeDistintoDueno : Bool
  deriving DecidableEq, Repr, BEq

inductive RolPredioServidumbreArt860 where
  | predioDominanteActiva
  | predioSirvientePasiva
  deriving DecidableEq, Repr, BEq

inductive ContinuidadServidumbreArt861 where
  | continuaSinHechoActualHombre
  | discontinuaConHechoActualHombre
  deriving DecidableEq, Repr, BEq

inductive OrigenServidumbreArt870 where
  | natural
  | legal
  | voluntaria
  deriving DecidableEq, Repr, BEq

inductive ServidumbreLegalPrivadaArt877 where
  | demarcacion
  | cerramiento
  | transito
  | medianeria
  | acueducto
  | luz
  | vista
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 774 CC: legitimación para pedir providencias conservatorias pendiente la condición del
    fideicomiso cuando la propiedad peligre o parezca deteriorarse. -/
def puedePedirProvidenciaConservatoriaArt774
    (_titular : TitularProvidenciaConservatoriaArt774) (propiedadPeligraODeteriora : Bool) : Bool :=
  propiedadPeligraODeteriora

/-- Art. 775 CC: el fideicomisario que fallece antes de la restitución no transmite derecho alguno
    ni expectativa, pasando ipso jure al sustituto designado. -/
def efectoFallecimientoFideicomisarioAntesRestitucionArt775 (haySustitutoDesignado : Bool) : Bool × Bool :=
  (false, haySustitutoDesignado)

/-- Art. 776 CC: extinción del fideicomiso por las 6 causales legales, respetando derechos de sustitutos
    en caso de renuncia. -/
def extingueFideicomisoArt776 (c : CausalExtincionFideicomisoArt776) (existenSustitutosEnRenuncia : Bool) : Bool :=
  match c with
  | .renunciaFideicomisario => !existenSustitutosEnRenuncia
  | _ => true

/-- Art. 778 CC: modalidad de conservación o restitución en usufructo según fungibilidad de la cosa. -/
def regimenUsufructoSegunFungibilidadArt778 (esFungible : Bool) : ModalidadRestitucionUsufructoArt778 :=
  if esFungible then .devolverIgualCantidadYCalidadOValor
  else .conservarYRestituirMismaCosa

/-- Art. 779 CC: coexistencia necesaria de nudo propietario y usufructuario y consolidación final. -/
def coexistenciaYConsolidacionUsufructoArt779 (hayNudoPropietario hayUsufructuario : Bool) : Bool :=
  hayNudoPropietario && hayUsufructuario

/-- Art. 780 CC: modos válidos de constitución del usufructo. -/
def modoConstitucionUsufructoValidoArt780 (_m : ModoConstitucionUsufructoArt780) : Bool :=
  true

/-- Art. 781 CC: validez del usufructo constituido por acto entre vivos sobre inmuebles (instrumento
    público inscrito). -/
def constitucionUsufructoInmuebleValidaArt781
    (esSobreInmueblePorActoEntreVivos instrumentoPublico inscrito : Bool) : Bool :=
  !esSobreInmueblePorActoEntreVivos || (instrumentoPublico && inscrito)

/-- Art. 782 CC: prohibición de usufructo bajo condición o plazo suspensivo, salvo testamento cuya
    condición/plazo se cumplió antes de morir el testador. -/
def validezUsufructoConTerminoSuspensivoArt782
    (tieneCondicionOPlazoSuspensivo esPorTestamento cumplidoAntesMuerteTestador : Bool) : Bool :=
  !tieneCondicionOPlazoSuspensivo || (esPorTestamento && cumplidoAntesMuerteTestador)

/-- Art. 783 CC: prohibición de usufructos sucesivos o alternativos; los posteriores valen solo como
    sustitutos antes de deferirse el primero. -/
def efectoUsufructosSucesivosOAlternativosArt783
    (primerUsufructoTuvoEfecto faltaAnteriorAntesDeferirse : Bool) : Bool :=
  !primerUsufructoTuvoEfecto && faltaAnteriorAntesDeferirse

/-- Art. 784 CC: duración determinada o vitalicia del usufructo; tope máximo de `30` años cuando
    se constituye a favor de una corporación o fundación. -/
def plazoMaxUsufructoPersonaJuridicaAniosArt784 : Anios := ⟨30⟩

def duracionUsufructoValidaArt784 (esCorporacionOFundacion : Bool) (aniosFijados : Anios) : Bool :=
  if esCorporacionOFundacion then decide (aniosFijados.valor ≤ plazoMaxUsufructoPersonaJuridicaAniosArt784.valor)
  else true

/-- Art. 785 CC: condición resolutoria agregada al usufructo consolida la propiedad si se cumple dentro
    del plazo o vida del usufructuario; en caso contrario se tiene por no escrita. -/
def efectoCondicionResolutoriaUsufructoArt785 (cumplidaAntesExpiracionOMuerte : Bool) : Bool :=
  cumplidaAntesExpiracionOMuerte

/-- Art. 786 CC: usufructo simultáneo a favor de dos o más personas y división de común acuerdo. -/
def usufructoSimultaneoPluralArt786 (numUsufructuarios : Nat) (acuerdoDivision : Bool) : Bool × Bool :=
  (decide (numUsufructuarios ≥ 2), acuerdoDivision)

/-- Art. 787 CC: nuda propiedad transferible y transmisible; usufructo intransmisible por causa de muerte. -/
def transmisibilidadDerechosUsufructoArt787 (esNudaPropiedad esActoEntreVivos : Bool) : Bool :=
  esNudaPropiedad || esActoEntreVivos

/-- Art. 788 CC: recepción de la cosa en el estado de delación e indemnización por deterioro culpable
    en poder del propietario desde entonces. -/
def recepcionEIndemnizacionDeterioroPrevioArt788 (deterioroDesdeDelacionPorCulpaPropietario : Bool) : Bool :=
  deterioroDesdeDelacionPorCulpaPropietario

/-- Art. 789 CC: prohibición de tener la cosa sin caución e inventario solemne, salvo exoneración o
    donante con reserva de usufructo. -/
def habilitadoTenerCosaUsufructoArt789
    (tieneInventarioSolemne rindioCaucion exoneradoCaucion esDonanteConReserva : Bool) : Bool :=
  tieneInventarioSolemne && (rindioCaucion || exoneradoCaucion || esDonanteConReserva)

/-- Art. 790 CC: administración del propietario con entrega de frutos líquidos mientras no haya caución
    ni inventario terminado. -/
def administracionProvisionalPorFaltaCaucionArt790 (caucionEInventarioCompletos : Bool) : Bool :=
  !caucionEInventarioCompletos

/-- Art. 791 CC: administración del propietario tras mora en rendir caución y derecho del usufructuario
    a recuperarla prestando caución en todo tiempo. -/
def regimenAdministracionPorMoraEnCaucionArt791 (usufructuarioPrestoCaucionAhora vencioPlazoJudicial : Bool) : Bool :=
  !usufructuarioPrestoCaucionAhora && vencioPlazoJudicial

/-- Art. 792 CC: preclusión del propietario para tachar de inexacto o incompleto el inventario practicado. -/
def preclusionTachaInventarioPropietarioArt792 (inventarioPracticado : Bool) : Bool :=
  !inventarioPracticado

/-- Art. 793 CC: prohibición de acto perjudicial del propietario sin consentimiento formal; reparaciones
    en tiempo razonable; transmisión de propiedad mantiene el gravamen de usufructo. -/
def actoPropietarioSobreCosaUsufructuadaArt793 (perjudicaUsufructuario consentimientoFormalUsufructuario : Bool) : Bool :=
  !perjudicaUsufructuario || consentimientoFormalUsufructuario

/-- Art. 794 CC: derecho de acrecer entre cousufructuarios salvo cláusula expresa de consolidación parcial. -/
def acrecerEntreUsufructuariosArt794 (numUsufructuarios : Nat) (constituyenteDispusoConsolidacionParcial : Bool) : Bool :=
  decide (numUsufructuarios ≥ 2) && !constituyenteDispusoConsolidacionParcial

/-- Art. 795 CC: frutos naturales pendientes al deferirse pertenecen al usufructuario; los pendientes al
    terminar pertenecen al propietario. -/
def titularFrutosNaturalesPendientesArt795 (alInicioDelacion : Bool) : Bool :=
  alInicioDelacion

/-- Art. 796 CC: goce de servidumbres activas y sujeción a servidumbres pasivas de la heredad usufructuada. -/
def servidumbresDeHeredadUsufructuadaArt796 (esServidumbreActiva esServidumbrePasiva : Bool) : Bool :=
  esServidumbreActiva || esServidumbrePasiva

/-- Art. 797 CC: obligación de conservar bosques y reponer árboles derribados, salvo causa natural o fortuita. -/
def responsabilidadBosquesUsufructuarioArt797 (derriboArboles causaNaturalOAccidenteFortuito : Bool) : Bool :=
  derriboArboles && !causaNaturalOAccidenteFortuito

/-- Art. 798 CC: aprovechamiento de minas y canteras en actual laboreo observando la ordenanza respectiva. -/
def aprovechamientoMinasEnActualLaboreoArt798 (enActualLaboreo observoOrdenanzaRespectiva : Bool) : Bool :=
  enActualLaboreo && observoOrdenanzaRespectiva

/-- Art. 799 CC: extensión del usufructo a aumentos de la heredad por aluvión u otras accesiones naturales. -/
def usufructoExtiendeAAccesionesNaturalesArt799 (esAccesionNatural : Bool) : Bool :=
  esAccesionNatural

/-- Art. 800 CC: el usufructuario carece del derecho que la ley concede al propietario sobre tesoros. -/
def usufructuarioTieneDerechoATesoroArt800 (_esUsufructuario : Bool) : Bool :=
  false

/-- Art. 801 CC: responsabilidad del usufructuario de cosa mueble limitada a pérdidas o deterioros por
    dolo o culpa. -/
def responsabilidadUsufructuarioMuebleArt801 (doloOCulpaUsufructuario : Bool) : Bool :=
  doloOCulpaUsufructuario

/-- Art. 802 CC: reposición de ganados o rebaños con incremento natural, responsabilidad por culpa, o
    entrega de despojos ante epidemia o caso fortuito. -/
def obligacionReposicionGanadoArt802 (porHechoOCulpa porEpidemiaOCasoFortuito : Bool) : Bool × Bool :=
  (porHechoOCulpa, porEpidemiaOCasoFortuito)

/-- Art. 803 CC: en cuasiusufructo de fungibles, transferencia de dominio y crédito de restitución en
    especie equivalente o valor final. -/
def regimenUsufructoFungiblesArt803 (esCosaFungible : Bool) : Bool :=
  esCosaFungible

/-- Art. 804 CC: adquisición de frutos civiles por el usufructuario día por día. -/
def frutosCivilesDiaPorDiaArt804 (rentaDiariaCentavos : CentavosUSD) (diasUsufructo : Dias) : CentavosUSD :=
  ⟨rentaDiariaCentavos.valor * diasUsufructo.valor⟩

/-- Art. 805 CC: prevalencia de convenciones celebradas entre nudo propietario y usufructuario o ventajas
    expresas en la constitución. -/
def prevaleceConvencionUsufructoArt805 (existeConvencionOVentajaExpresa : Bool) : Bool :=
  existeConvencionOVentajaExpresa

/-- Art. 806 CC: obligación de respetar arriendos anteriores del propietario y subrogación en la renta. -/
def respetoYSubrogacionArriendoPrevioArt806 (arriendoAnteriorAConstitucionOMuerte : Bool) : Bool :=
  arriendoAnteriorAConstitucionOMuerte

/-- Art. 807 CC: facultad de arrendar o ceder el usufructo manteniendo responsabilidad directa, salvo
    prohibición del constituyente no relevada (cuya contravención extingue el derecho). -/
def cesionOArriendoUsufructoPermitidoArt807 (prohibidoPorConstituyente relevadoPorPropietario : Bool) : Bool :=
  !prohibidoPorConstituyente || relevadoPorPropietario

/-- Art. 808 CC: resolución de contratos del usufructuario al terminar el usufructo, con prórroga hasta
    la próxima percepción de frutos. -/
def resolucionContratoUsufructuarioAlFinArt808 (terminoUsufructo pendienteProximaPercepcionFrutos : Bool) : Bool :=
  terminoUsufructo && !pendienteProximaPercepcionFrutos

/-- Art. 809 CC: imputación de todas las expensas ordinarias de conservación y cultivo al usufructuario. -/
def expensasOrdinariasCargoUsufructuarioArt809 (esExpensaOrdinariaConservacionOCultivo : Bool) : Bool :=
  esExpensaOrdinariaConservacionOCultivo

/-- Art. 810 CC: cargas periódicas preexistentes e impuestos periódicos fiscales/municipales a cargo del
    usufructuario; prohibición al propietario de imponer nuevas cargas. -/
def cargasPeriodicasEImpuestosUsufructoArt810 (esCargaPreexistenteOImpuestoPeriodico : Bool) : Bool :=
  esCargaPreexistenteOImpuestoPeriodico

/-- Art. 811 CC: obras o refecciones mayores a cargo del propietario (con interés legal a cargo del
    usufructuario) o ejecutadas por el usufructuario ante mora con reembolso sin interés. -/
def regimenObrasMayoresUsufructoArt811 (propietarioRehusaORetarda : Bool) : Bool × Bool :=
  (!propietarioRehusaORetarda, propietarioRehusaORetarda)

/-- Art. 812 CC: calificación de obra o refección mayor. -/
def esObraORefeccionMayorArt812 (c : ConceptoObraMayorArt812) : Bool :=
  c.ocurreUnaVezOALargosIntervalos && c.concierneConservacionYUtilidadPermanente

/-- Art. 813 CC: ni propietario ni usufructuario están obligados a reponer edificio destruido totalmente
    por vejez o caso fortuito. -/
def obligacionReponerEdificioDestruidoArt813 (destruidoTotalmentePorVejezOCasoFortuito : Bool) : Bool :=
  !destruidoTotalmentePorVejezOCasoFortuito

/-- Art. 814 CC: derecho de retención del usufructuario hasta el pago de reembolsos e indemnizaciones
    debidos por el propietario. -/
def derechoRetencionUsufructuarioArt814 (existenReembolsosOIndemnizacionesImpagos : Bool) : Bool :=
  existenReembolsosOIndemnizacionesImpagos

/-- Art. 815 CC: régimen de mejoras voluntarias del usufructuario (sin cobro salvo convención,
    compensables con deterioros o retiro de materiales separables sin detrimento). -/
def tratamientoMejorasVoluntariasUsufructoArt815
    (hayConvencionSeparacionAbone separableSinDetrimento tieneDeteriorosImputables : Bool) : Bool × Bool :=
  (hayConvencionSeparacionAbone || tieneDeteriorosImputables, separableSinDetrimento)

/-- Art. 816 CC: responsabilidad del usufructuario por negligencia, servidumbres toleradas y usurpaciones
    no denunciadas oportunamente al propietario. -/
def responsabilidadUsufructuarioPorNegligenciaYDenunciaArt816
    (negligenciaOServidumbreTolerada usurpacionNoDenunciadaPudiendo : Bool) : Bool :=
  negligenciaOServidumbreTolerada || usurpacionNoDenunciadaPudiendo

/-- Art. 817 CC: embargo del usufructo por acreedores prestando caución y oposición a actos en fraude. -/
def accionAcreedoresUsufructuarioArt817 (prestanCaucion actoEnFraudeAcreedores : Bool) : Bool × Bool :=
  (prestanCaucion, actoEnFraudeAcreedores)

/-- Art. 818 CC: extinción del usufructo por llegada del día o condición, o fecha en que habría cumplido
    la edad prefijada un tercero fallecido antes. -/
def extincionUsufructoPorPlazoOEdadTerceroArt818
    (llegoDiaOCondicion terceroFallecioAntes fechaCumpliriaEdadAlcanzada : Bool) : Bool :=
  llegoDiaOCondicion || (terceroFallecioAntes && fechaCumpliriaEdadAlcanzada)

/-- Art. 819 CC: en la duración legal del usufructo se computa también el tiempo no gozado por ignorancia,
    despojo o cualquier otra causa. -/
def computoDuracionLegalUsufructoArt819 (diasGozados diasSinGocePorDespojoOIgnorancia : Dias) : Dias :=
  ⟨diasGozados.valor + diasSinGocePorDespojoOIgnorancia.valor⟩

/-- Art. 820 CC: causales generales de extinción del usufructo. -/
def extingueUsufructoPorCausalArt820 (_c : CausalExtincionUsufructoArt820) : Bool :=
  true

/-- Art. 821 CC: extinción por destrucción total de la cosa; subsistencia en resto no destruido o en el
    suelo cuando el edificio pertenece a una heredad. -/
def efectoDestruccionCosaUsufructuadaArt821
    (destruccionCompleta reducidoAUnSoloEdificio perteneceAHeredad : Bool) : Bool :=
  if !destruccionCompleta then true
  else if reducidoAUnSoloEdificio then perteneceAHeredad
  else false

/-- Art. 822 CC: reviviscencia del usufructo de heredad inundada cuando las aguas se retiran después. -/
def reviveUsufructoTrasInundacionArt822 (aguasSeRetiraron quedaTiempoRestante : Bool) : Bool :=
  aguasSeRetiraron && quedaTiempoRestante

/-- Art. 823 CC: terminación judicial del usufructo a instancia del propietario por falta grave o daños
    considerables. -/
def terminacionJudicialUsufructoArt823
    (instanciaPropietario faltaGraveODanosConsiderables gravedadExtrema : Bool) : SancionJudicialUsufructoArt823 :=
  if !(instanciaPropietario && faltaGraveODanosConsiderables) then .sinTerminacionJudicial
  else if gravedadExtrema then .cesacionAbsolutaUsufructo
  else .restitucionConPensionAnual

/-- Art. 825 CC: distinción conceptual entre derecho real de uso y derecho real de habitación. -/
def esDerechoHabitacionArt825 (m : ModalidadUsoOHabitacionArt825) : Bool :=
  match m with
  | .derechoDeUso => false
  | .derechoDeHabitacion => true

/-- Art. 826 CC: los derechos de uso y habitación se constituyen y pierden de la misma manera que el usufructo. -/
def constitucionYExtincionUsoHabitacionArt826 (cumpleReglaUsufructo : Bool) : Bool :=
  cumpleReglaUsufructo

/-- Art. 827 CC: exención de caución para usuario y habitador; inventario obligatorio para habitador y
    para usuario de cosas restituibles en especie. -/
def caucionEInventarioUsoHabitacionArt827 (esHabitador restituibleEnEspecie : Bool) : Bool × Bool :=
  (false, esHabitador || restituibleEnEspecie)

/-- Art. 828 CC: extensión del uso o habitación regida primariamente por el título constitutivo y en su
    defecto por las normas legales. -/
def reglaExtensionUsoOHabitacionArt828 (tituloDeterminaExtension : Bool) : Bool :=
  tituloDeterminaExtension

/-- Art. 829 CC: alcance de las necesidades personales y familiares del usuario o habitador. -/
def comprendeNecesidadFamiliarArt829 (n : NecesidadesFamiliaArt829) : Bool :=
  n.esConyugeOHijo || n.viviaACostaAlConstituirse || n.esAlimentarioLegal

/-- Art. 830 CC: exclusión de fines industriales o de tráfico salvo destino natural y ordinario vinculado
    a la profesión o industria del titular. -/
def usoIndustrialPermitidoArt830 (cosaDestinadaPorNaturalezaAProfesionOIndustria : Bool) : Bool :=
  cosaDestinadaPorNaturalezaAProfesionOIndustria

/-- Art. 831 CC: límite a objetos comunes de alimentación y combustible para el usuario de heredad. -/
def derechoFrutosUsuarioHeredadArt831 (esObjetoComunAlimentacionOCombustible entregadoOPermisoDueno : Bool) : Bool :=
  esObjetoComunAlimentacionOCombustible && entregadoOPermisoDueno

/-- Art. 832 CC: deber de moderación/cuidado y contribución a expensas ordinarias a prorrata salvo uso
    o habitación concedidos caritativamente a necesitados. -/
def contribucionExpensasUsoOHabitacionArt832 (moderacionBuenPadreFamilia esConcesionCaritativaNecesitado : Bool) : Bool × Bool :=
  (moderacionBuenPadreFamilia, !esConcesionCaritativaNecesitado)

/-- Art. 833 CC: prohibición de transmitir, ceder, prestar o arrendar uso/habitación; licitud de dar
    frutos de consumo personal. -/
def actoPermitidoSobreUsoHabitacionArt833 (esSoloEntregaFrutosConsumoPersonal : Bool) : Bool :=
  esSoloEntregaFrutosConsumoPersonal

/-- Art. 834 CC: derecho real de habitación vitalicio y gratuito del cónyuge sobreviviente sobre único
    inmueble habitable del hogar conyugal dentro del tope de patrimonio familiar. -/
def derechoHabitacionVitalicioConyugeArt834
    (unicoInmuebleHabitableHogarConyugal avaluoNoSuperaLimitePatrimonio poseeOtrosBienesPropiosHabitables : Bool) : Bool :=
  unicoInmuebleHabitableHogarConyugal && avaluoNoSuperaLimitePatrimonio && !poseeOtrosBienesPropiosHabitables

/-- Art. 835 CC: constitución de patrimonio familiar sobre bienes raíces propios ante notario por
    cónyuges mayores de edad. -/
def constitucionPatrimonioBienesPropiosArt835
    (esMayorDeEdad bienesRaicesExclusivaPropiedad escrituraPublicaAnteNotario : Bool) : Bool :=
  esMayorDeEdad && bienesRaicesExclusivaPropiedad && escrituraPublicaAnteNotario

/-- Art. 836 CC: común acuerdo de ambos cónyuges para constituir patrimonio sobre bienes del haber social. -/
def acuerdoPatrimonioHaberSocialArt836 (perteneceAHaberSocial comunAcuerdoAmbosConyuges : Bool) : Bool :=
  !perteneceAHaberSocial || comunAcuerdoAmbosConyuges

/-- Art. 837 CC: facultad de persona viuda, divorciada o célibe para constituir patrimonio familiar. -/
def constitucionPatrimonioNoCasadoArt837 (esViudoDivorciadoOCelibe : Bool) : Bool :=
  esViudoDivorciadoOCelibe

/-- Art. 838 CC: derecho a habitar, cultivar y aprovechar frutos en común y carácter de limitación del
    dominio (no enajenación). -/
def derechosBeneficiariosPatrimonioArt838 (esInstituyenteOBeneficiario : Bool) : Bool :=
  esInstituyenteOBeneficiario

/-- Art. 839 CC: inalienabilidad e inembargabilidad del patrimonio familiar salvo ejecuciones/mora del
    Art. 465 inc. 6 COMF o servidumbres preestablecidas/forzosas. -/
def actoPermitidoSobrePatrimonioFamiliarArt839
    (esEjecucionOEnajenacionAutorizadaCOMF esServidumbrePreestablecidaOForzosa : Bool) : Bool :=
  esEjecucionOEnajenacionAutorizadaCOMF || esServidumbrePreestablecidaOForzosa

/-- Art. 840 CC: prohibición de división, comodato, sociedad, renta vitalicia y anticresis salvo conforme al Título. -/
def actoProhibidoPatrimonioArt840 (_a : ActoRestringidoPatrimonioArt840) (conformeAlTitulo : Bool) : Bool :=
  !conformeAlTitulo

/-- Art. 841 CC: arriendo excepcional de bienes del patrimonio familiar con calificación judicial de
    necesidad o conveniencia. -/
def arriendoPatrimonioFamiliarPermitidoArt841 (necesidadOConvenienciaCalificadaPorJuez : Bool) : Bool :=
  necesidadOConvenienciaCalificadaPorJuez

/-- Art. 842 CC: reglas de administración y requisito previo de acuerdo aprobado judicialmente para
    inscribir divorcio de instituyentes. -/
def administracionPatrimonioFamiliarArt842
    (divorcioConAcuerdoAprobadoPorJuez administradorDesignadoValido : Bool) : Bool :=
  divorcioConAcuerdoAprobadoPorJuez && administradorDesignadoValido

/-- Art. 843 CC: cuantía máxima del patrimonio familiar: USD `48000` base + USD `4000` por cada hijo,
    con imputación de leyes especiales. -/
def cuantiaBasePatrimonioUSDArt843 : DolaresUSD := ⟨48000⟩
def cuantiaAdicionalPorHijoUSDArt843 : DolaresUSD := ⟨4000⟩

def cuantiaMaximaPatrimonioUSDArt843 (numHijos : Nat) : DolaresUSD :=
  ⟨cuantiaBasePatrimonioUSDArt843.valor + numHijos * cuantiaAdicionalPorHijoUSDArt843.valor⟩

def cumpleTopeCuantiaPatrimonioArt843 (numHijos : Nat) (valorBienesUSD valorLeyesEspecialesUSD : DolaresUSD) : Bool :=
  decide (valorBienesUSD.valor + valorLeyesEspecialesUSD.valor ≤ (cuantiaMaximaPatrimonioUSDArt843 numHijos).valor)

/-- Art. 844 CC: validez formal mediante autorización judicial e inscripción en el registro cantonal de gravámenes. -/
def validezFormalPatrimonioFamiliarArt844 (autorizacionJuezCompetente inscritoRegistroGravamenesCantonal : Bool) : Bool :=
  autorizacionJuezCompetente && inscritoRegistroGravamenesCantonal

/-- Art. 845 CC: requisitos de la solicitud judicial, certificado registral limpio y avalúo pericial. -/
def solicitudPatrimonioCompletaArt845 (r : RequisitosSolicitudPatrimonioArt845) : Bool :=
  r.datosPeticionarioYBeneficiarios &&
  r.individualizacionYLinderosInmuebles &&
  r.certificadoRegistralLibreGravamenesYLitigios &&
  r.avaluoPericialDentroLimiteArt843

/-- Art. 846 CC: publicidad mediante publicación en periódico durante `3` días y fijación de carteles por `10` días. -/
def diasPublicacionPatrimonioArt846 : Dias := ⟨3⟩
def diasCartelesPatrimonioArt846 : Dias := ⟨10⟩

def publicidadSolicitudPatrimonioCumplidaArt846 (diasPublicacion diasCarteles : Dias) : Bool :=
  decide (diasPublicacion.valor ≥ diasPublicacionPatrimonioArt846.valor) &&
  decide (diasCarteles.valor ≥ diasCartelesPatrimonioArt846.valor)

/-- Art. 847 CC: oposición de acreedor con título suficiente suspende autorización hasta pago o garantía suficiente. -/
def autorizacionConOposicionAcreedorArt847 (hayOposicionAcreedorConTitulo pagoOGarantiaSuficiente : Bool) : Bool :=
  !hayOposicionAcreedorConTitulo || pagoOGarantiaSuficiente

/-- Art. 848 CC: ampliación posterior hasta completar el límite del Art. 843 siguiendo el mismo trámite. -/
def ampliacionPatrimonioPermitidaArt848
    (numHijos : Nat) (valorTotalAmpliadoUSD : DolaresUSD) (cumpleMismoTramite : Bool) : Bool :=
  cumpleMismoTramite && cumpleTopeCuantiaPatrimonioArt843 numHijos valorTotalAmpliadoUSD ⟨0⟩

/-- Art. 849 CC: beneficiarios válidos (cónyuges, hijos menores, mayores incapaces y descendientes hasta
    el `2`do grado de consanguinidad). -/
def maxGradoConsanguinidadDescendienteArt849 : Nat := 2

def esBeneficiarioValidoPatrimonioArt849
    (esConyugeOHijoMenorOIncapaz : Bool) (gradoConsanguinidadDescendiente : Nat) : Bool :=
  esConyugeOHijoMenorOIncapaz ||
  (gradoConsanguinidadDescendiente ≥ 1 && gradoConsanguinidadDescendiente ≤ maxGradoConsanguinidadDescendienteArt849)

/-- Art. 850 CC: acción rescisoria de acreedores o alimentarios perjudicados dentro del plazo de prescripción. -/
def procedeAccionRescisoriaPatrimonioArt850 (perjudicaAcreedorOAlimentario dentroPlazoPrescripcionDesdeInscripcion : Bool) : Bool :=
  perjudicaAcreedorOAlimentario && dentroPlazoPrescripcionDesdeInscripcion

/-- Art. 851 CC: causales taxativas de extinción del patrimonio familiar ya constituido. -/
def extinguePatrimonioFamiliarArt851 (_c : CausalExtincionPatrimonioArt851) (requisitosCausalCumplidos : Bool) : Bool :=
  requisitosCausalCumplidos

/-- Art. 852 CC: depósito del precio íntegro de expropiación en institución financiera para compra de nuevo inmueble. -/
def subrogacionPorExpropiacionPatrimonioArt852 (precioEIndemnizacionDepositadosEnIFI : Bool) : Bool :=
  precioEIndemnizacionDepositadosEnIFI

/-- Art. 853 CC: remisión procedimental al Art. 847 para nulidad, rescisión y cualquier litigio. -/
def tramiteLitigioPatrimonioArt853 (sigueReglaArt847 : Bool) : Bool :=
  sigueReglaArt847

/-- Art. 854 CC: exención total (`0`) del impuesto de alcabala y reducción al `50 %` (`5000` bps) de
    derechos notariales y registrales. -/
def porcentajeArancelPatrimonioBpsArt854 : PuntosBase := ⟨5000⟩

def alcabalaYArancelPatrimonioArt854 (arancelOrdinarioCentavos : CentavosUSD) : CentavosUSD × CentavosUSD :=
  (⟨0⟩, ⟨aplicarPuntosBase arancelOrdinarioCentavos.valor porcentajeArancelPatrimonioBpsArt854⟩)

/-- Art. 855 CC: diferimiento del impuesto hereditario hasta la extinción del patrimonio familiar. -/
def exigibleImpuestoHereditarioPatrimonioArt855 (patrimonioExtinguido : Bool) : Bool :=
  patrimonioExtinguido

/-- Art. 856 CC: exención tributaria durante la vigencia salvo el impuesto predial sin acumulación. -/
def tributoExigiblePatrimonioVigenteArt856 (esImpuestoPredial : Bool) : Bool :=
  esImpuestoPredial

/-- Art. 857 CC: retorno al pleno dominio del constituyente, sociedad conyugal o herederos tras extinción. -/
def destinoBienesTrasExtincionPatrimonioArt857 (patrimonioExtinguido : Bool) : Bool :=
  patrimonioExtinguido

/-- Art. 858 CC: nulidad del patrimonio constituido sin observar requisitos legales, salvo seguro de
    desgravamen del IESS. -/
def validezPatrimonioYSalvaguardaIESSArt858 (cumplePrescripcionesTitulo esSeguroDesgravamenIESS : Bool) : Bool :=
  cumplePrescripcionesTitulo || esSeguroDesgravamenIESS

/-- Art. 859 CC: configuración de la servidumbre predial entre dos predios de distinto dueño. -/
def configuraServidumbreArt859 (e : ElementosServidumbreArt859) : Bool :=
  e.gravamenSobrePredio && e.utilidadDeOtroPredio && e.prediosDeDistintoDueno

/-- Art. 860 CC: calificación de servidumbre activa (predio dominante) o pasiva (predio sirviente). -/
def calidadServidumbreSegunPredioArt860 (sufreGravamen : Bool) : RolPredioServidumbreArt860 :=
  if sufreGravamen then .predioSirvientePasiva else .predioDominanteActiva

/-- Art. 861 CC: distinción entre servidumbre continua y discontinua. -/
def clasificarContinuidadServidumbreArt861 (requiereHechoActualDelHombre : Bool) : ContinuidadServidumbreArt861 :=
  if requiereHechoActualDelHombre then .discontinuaConHechoActualHombre else .continuaSinHechoActualHombre

/-- Art. 862 CC: servidumbre positiva (dejar hacer o hacer excepcional) frente a servidumbre negativa. -/
def esServidumbrePositivaArt862 (imponeProhibicionDeHacer : Bool) : Bool :=
  !imponeProhibicionDeHacer

/-- Art. 863 CC: servidumbre aparente (continuamente a la vista por señal exterior) frente a inaparente. -/
def esServidumbreAparenteArt863 (continuamenteALaVistaPorSenalExterior : Bool) : Bool :=
  continuamenteALaVistaPorSenalExterior

/-- Art. 864 CC: inseparabilidad de la servidumbre del predio al que activa o pasivamente pertenece. -/
def servidumbreEsInseparablePredioArt864 (vinculadaAlPredio : Bool) : Bool :=
  vinculadaAlPredio

/-- Art. 865 CC: subsistencia de la servidumbre tras división del predio sirviente sobre la parte en que se ejercía. -/
def servidumbreTrasDivisionSirvienteArt865 (tocaParteEnQueSeEjercia : Bool) : Bool :=
  tocaParteEnQueSeEjercia

/-- Art. 866 CC: goce de los nuevos dueños tras división del predio dominante sin aumentar el gravamen. -/
def goceServidumbreTrasDivisionDominanteArt866 (aumentaGravamenPredioSirviente : Bool) : Bool :=
  !aumentaGravamenPredioSirviente

/-- Art. 867 CC: extensión automática del derecho a los medios necesarios para ejercer la servidumbre. -/
def incluyeMediosNecesariosServidumbreArt867 (medioIndispensableParaEjercer : Bool) : Bool :=
  medioIndispensableParaEjercer

/-- Art. 868 CC: realización de obras indispensables y exoneración del dueño sirviente mediante abandono
    de la parte del predio afectada. -/
def obrasYAbandonoExoneratorioServidumbreArt868
    (obligadoDuenoSirviente abandonaParteAfectada : Bool) : Bool :=
  !obligadoDuenoSirviente || abandonaParteAfectada

/-- Art. 869 CC: prohibición de incomodar la servidumbre, salvo variación propuesta a costa del sirviente
    cuando deviene más onerosa y no perjudica al dominante. -/
def variacionModoServidumbrePermitidaArt869
    (masOnerosoModoPrimitivo aCostaDelSirviente perjudicaPredioDominante : Bool) : Bool :=
  masOnerosoModoPrimitivo && aCostaDelSirviente && !perjudicaPredioDominante

/-- Art. 870 CC: clasificación de servidumbres en naturales, legales o voluntarias. -/
def origenServidumbreValidoArt870 (_o : OrigenServidumbreArt870) : Bool :=
  true

/-- Art. 872 CC: sujeción del predio inferior a aguas naturales sin obra humana y prohibición de dirigir
    albañal/acequia o estorbar/agravar la servidumbre natural. -/
def cumpleServidumbreNaturalAguasArt872 (esDescensoNaturalSinManoHombre sinEstorboNiAgravamiento : Bool) : Bool :=
  esDescensoNaturalSinManoHombre && sinEstorboNiAgravamiento

/-- Art. 874 CC: uso de aguas lluvias y ocasionales de caminos públicos o quebradas secas conforme a Ley de Aguas. -/
def usoAguasLluviasOQuebradasSecasArt874 (esAguaLluviaOOcasional conformeLeyAguas : Bool) : Bool :=
  esAguaLluviaOOcasional && conformeLeyAguas

/-- Art. 875 CC: servidumbres legales de uso público (navegación o flote en riberas y ordenanzas) vs utilidad privada. -/
def esServidumbreUsoPublicoArt875 (necesariaNavegacionOFloteOOOrdenanzaPublica : Bool) : Bool :=
  necesariaNavegacionOFloteOOOrdenanzaPublica

/-- Art. 876 CC: servidumbre de sirga en riberas, prohibición de ventas públicas sin permiso y de cortar
    árbol al que esté atada una embarcación. -/
def reglaUsoRiberaNavegacionArt876
    (dejaEspacioLibreSirga estableceVentaSinPermiso cortaArbolConNaveAtada : Bool) : Bool :=
  dejaEspacioLibreSirga && !estableceVentaSinPermiso && !cortaArbolConNaveAtada

/-- Art. 877 CC: catálogo de las 7 servidumbres legales de utilidad privada. -/
def esServidumbreLegalPrivadaArt877 (_s : ServidumbreLegalPrivadaArt877) : Bool :=
  true

/-- Art. 878 CC: derecho a exigir demarcación de límites y concurrencia de colindantes a expensas comunes. -/
def derechoDemarcacionExpensasComunesArt878 (esDuenoPredio concurreAExpensasComunes : Bool) : Bool :=
  esDuenoPredio && concurreAExpensasComunes

/-- Art. 879 CC: reposición de mojones removidos a costa del responsable e indemnización de perjuicios. -/
def responsabilidadRemocionMojonesArt879 (quitoMojonDeSuLugar : Bool) : Bool :=
  quitoMojonDeSuLugar

/-- Art. 880 CC: derecho a cerrar o cercar el predio por todas partes respetando servidumbres constituidas. -/
def derechoCerramientoPredioArt880 (respetaServidumbresPreexistentes : Bool) : Bool :=
  respetaServidumbresPreexistentes

/-- Art. 881 CC: exclusividad de cerramiento hecho a propia costa en terreno propio; el lindante no puede
    servirse de él salvo título o prescripción de `10` años. -/
def aniosPrescripcionCerramientoArt881 : Anios := ⟨10⟩

def lindantePuedeServirseCerramientoArt881 (tieneTitulo : Bool) (aniosPrescripcion : Anios) : Bool :=
  tieneTitulo || decide (aniosPrescripcion.valor ≥ aniosPrescripcionCerramientoArt881.valor)

/-- Art. 882 CC: concurrencia obligatoria a cercas divisorias comunes sujetas a medianería, regulada por
    el juez sin imponer gravamen ruinoso. -/
def concurrenciaCercaDivisoriaComunArt882 (esCercaDivisoriaComun imponeGravamenRuinoso : Bool) : Bool :=
  esCercaDivisoriaComun && !imponeGravamenRuinoso

/-- Art. 883 CC: imposición legal de servidumbre de tránsito para predio enclavado sin comunicación con
    camino público, pagando terreno necesario y perjuicios. -/
def procedeServidumbreTransitoLegalArt883
    (careceTodaComunicacionCaminoPublico pagaTerrenoYResarcePerjuicios : Bool) : Bool :=
  careceTodaComunicacionCaminoPublico && pagaTerrenoYResarcePerjuicios

-- ============================================================================
-- 3. Clasificación exhaustiva auditable (110/110 unidades del Bloque08)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-774", categoria := .regla_mixta, resumen := "Simple expectativa del fideicomisario y legitimación ampliada para providencias conservatorias si la propiedad peligra.", funcionesAsociadas := ["TitularProvidenciaConservatoriaArt774", "puedePedirProvidenciaConservatoriaArt774"] }
  , { unidadId := "art-775", categoria := .regla_determinista, resumen := "Intransmisibilidad sucesoria del fideicomisario fallecido antes de la restitución y paso ipso jure al sustituto.", funcionesAsociadas := ["efectoFallecimientoFideicomisarioAntesRestitucionArt775"] }
  , { unidadId := "art-776", categoria := .regla_determinista, resumen := "Causales taxativas de extinción del fideicomiso y reserva de derechos de sustitutos ante renuncia.", funcionesAsociadas := ["CausalExtincionFideicomisoArt776", "extingueFideicomisoArt776"] }
  , { unidadId := "art-777", categoria := .no_operativa, resumen := "Remisión normativa del fideicomiso mercantil a la Ley del Mercado de Valores.", funcionesAsociadas := [] }
  , { unidadId := "art-778", categoria := .definicion, resumen := "Definición del derecho real de usufructo sobre cosas no fungibles y fungibles.", funcionesAsociadas := ["ModalidadRestitucionUsufructoArt778", "regimenUsufructoSegunFungibilidadArt778"] }
  , { unidadId := "art-779", categoria := .regla_determinista, resumen := "Coexistencia necesaria de nuda propiedad y usufructo y consolidación final.", funcionesAsociadas := ["coexistenciaYConsolidacionUsufructoArt779"] }
  , { unidadId := "art-780", categoria := .definicion, resumen := "Modos de constitución del usufructo: ley, testamento, acto entre vivos y prescripción.", funcionesAsociadas := ["ModoConstitucionUsufructoArt780", "modoConstitucionUsufructoValidoArt780"] }
  , { unidadId := "art-781", categoria := .regla_determinista, resumen := "Exigencia de instrumento público inscrito para usufructo inmobiliario entre vivos.", funcionesAsociadas := ["constitucionUsufructoInmuebleValidaArt781"] }
  , { unidadId := "art-782", categoria := .regla_derrotable, resumen := "Prohibición de usufructo bajo condición o plazo suspensivo salvo testamento cumplido antes de fallecer.", funcionesAsociadas := ["validezUsufructoConTerminoSuspensivoArt782"] }
  , { unidadId := "art-783", categoria := .regla_determinista, resumen := "Prohibición de usufructos sucesivos o alternativos y conversión en sustitución previa a la delación.", funcionesAsociadas := ["efectoUsufructosSucesivosOAlternativosArt783"] }
  , { unidadId := "art-784", categoria := .regla_determinista, resumen := "Duración vitalicia o determinada del usufructo y límite máximo de 30 años para corporaciones o fundaciones.", funcionesAsociadas := ["plazoMaxUsufructoPersonaJuridicaAniosArt784", "duracionUsufructoValidaArt784"] }
  , { unidadId := "art-785", categoria := .regla_determinista, resumen := "Efecto consolidador o ineficacia de condición resolutoria agregada al usufructo.", funcionesAsociadas := ["efectoCondicionResolutoriaUsufructoArt785"] }
  , { unidadId := "art-786", categoria := .regla_determinista, resumen := "Usufructo simultáneo plural por igual o por cuotas y facultad de división acordada.", funcionesAsociadas := ["usufructoSimultaneoPluralArt786"] }
  , { unidadId := "art-787", categoria := .regla_determinista, resumen := "Transferibilidad y transmisibilidad de la nuda propiedad frente a intransmisibilidad mortis causa del usufructo.", funcionesAsociadas := ["transmisibilidadDerechosUsufructoArt787"] }
  , { unidadId := "art-788", categoria := .regla_determinista, resumen := "Recepción de la cosa en su estado de delación e indemnización por deterioro culpable previo del dueño.", funcionesAsociadas := ["recepcionEIndemnizacionDeterioroPrevioArt788"] }
  , { unidadId := "art-789", categoria := .regla_derrotable, resumen := "Requisitos previos de caución e inventario solemne, exoneración y reserva del donante.", funcionesAsociadas := ["habilitadoTenerCosaUsufructoArt789"] }
  , { unidadId := "art-790", categoria := .regla_determinista, resumen := "Administración interina del propietario mientras no se rinda caución ni concluya el inventario.", funcionesAsociadas := ["administracionProvisionalPorFaltaCaucionArt790"] }
  , { unidadId := "art-791", categoria := .regla_mixta, resumen := "Administración del propietario tras mora en caución y facultad del usufructuario de recuperarla rindiéndola.", funcionesAsociadas := ["regimenAdministracionPorMoraEnCaucionArt791"] }
  , { unidadId := "art-792", categoria := .regla_determinista, resumen := "Deber de cuidado del inventario y preclusión del propietario para tacharlo posteriormente.", funcionesAsociadas := ["preclusionTachaInventarioPropietarioArt792"] }
  , { unidadId := "art-793", categoria := .regla_mixta, resumen := "Prohibición de actos perjudiciales sin consentimiento, reparaciones necesarias y persistencia del gravamen.", funcionesAsociadas := ["actoPropietarioSobreCosaUsufructuadaArt793"] }
  , { unidadId := "art-794", categoria := .regla_derrotable, resumen := "Derecho de acrecer entre cousufructuarios salvo consolidación parcial dispuesta por el constituyente.", funcionesAsociadas := ["acrecerEntreUsufructuariosArt794"] }
  , { unidadId := "art-795", categoria := .regla_determinista, resumen := "Atribución de frutos naturales pendientes al inicio (usufructuario) y al término (propietario).", funcionesAsociadas := ["titularFrutosNaturalesPendientesArt795"] }
  , { unidadId := "art-796", categoria := .regla_determinista, resumen := "Goce de servidumbres activas y sujeción a pasivas de la heredad usufructuada.", funcionesAsociadas := ["servidumbresDeHeredadUsufructuadaArt796"] }
  , { unidadId := "art-797", categoria := .regla_derrotable, resumen := "Aprovechamiento de bosques y arbolados con cargo de reposición salvo causa natural o fortuita.", funcionesAsociadas := ["responsabilidadBosquesUsufructuarioArt797"] }
  , { unidadId := "art-798", categoria := .regla_determinista, resumen := "Aprovechamiento de minas y canteras en actual laboreo con observancia de ordenanzas.", funcionesAsociadas := ["aprovechamientoMinasEnActualLaboreoArt798"] }
  , { unidadId := "art-799", categoria := .regla_determinista, resumen := "Extensión del usufructo a aumentos de la heredad por aluvión u otras accesiones naturales.", funcionesAsociadas := ["usufructoExtiendeAAccesionesNaturalesArt799"] }
  , { unidadId := "art-800", categoria := .regla_determinista, resumen := "Exclusión del usufructuario sobre tesoros descubiertos en el suelo usufructuado.", funcionesAsociadas := ["usufructuarioTieneDerechoATesoroArt800"] }
  , { unidadId := "art-801", categoria := .regla_determinista, resumen := "Uso conforme a destino de cosa mueble y responsabilidad limitada a dolo o culpa.", funcionesAsociadas := ["responsabilidadUsufructuarioMuebleArt801"] }
  , { unidadId := "art-802", categoria := .regla_derrotable, resumen := "Reposición de ganados con incremento natural, culpa o entrega de despojos por epidemia/caso fortuito.", funcionesAsociadas := ["obligacionReposicionGanadoArt802"] }
  , { unidadId := "art-803", categoria := .regla_determinista, resumen := "Cuasiusufructo sobre fungibles con transferencia de dominio y crédito restitutivo.", funcionesAsociadas := ["regimenUsufructoFungiblesArt803"] }
  , { unidadId := "art-804", categoria := .regla_determinista, resumen := "Adquisición de frutos civiles por el usufructuario día por día.", funcionesAsociadas := ["frutosCivilesDiaPorDiaArt804"] }
  , { unidadId := "art-805", categoria := .regla_derrotable, resumen := "Prevalencia de convenciones entre partes o ventajas expresas sobre las reglas legales supletorias.", funcionesAsociadas := ["prevaleceConvencionUsufructoArt805"] }
  , { unidadId := "art-806", categoria := .regla_determinista, resumen := "Respeto obligatorio de arriendos previos del propietario y percepción de rentas.", funcionesAsociadas := ["respetoYSubrogacionArriendoPrevioArt806"] }
  , { unidadId := "art-807", categoria := .regla_derrotable, resumen := "Facultad de arrendar o ceder el usufructo salvo prohibición, y sanción de pérdida por contravención.", funcionesAsociadas := ["cesionOArriendoUsufructoPermitidoArt807"] }
  , { unidadId := "art-808", categoria := .regla_determinista, resumen := "Resolución de contratos celebrados por el usufructuario al fin del usufructo con espera de frutos.", funcionesAsociadas := ["resolucionContratoUsufructuarioAlFinArt808"] }
  , { unidadId := "art-809", categoria := .regla_determinista, resumen := "Atribución de expensas ordinarias de conservación y cultivo al usufructuario.", funcionesAsociadas := ["expensasOrdinariasCargoUsufructuarioArt809"] }
  , { unidadId := "art-810", categoria := .regla_determinista, resumen := "Cánones, pensiones e impuestos periódicos a cargo del usufructuario y prohibición de nuevas cargas.", funcionesAsociadas := ["cargasPeriodicasEImpuestosUsufructoArt810"] }
  , { unidadId := "art-811", categoria := .regla_derrotable, resumen := "Obras o refecciones mayores a cargo del propietario con interés legal o ejecución subsidiaria sin interés.", funcionesAsociadas := ["regimenObrasMayoresUsufructoArt811"] }
  , { unidadId := "art-812", categoria := .definicion, resumen := "Definición de obras o refecciones mayores por su periodicidad y función de conservación permanente.", funcionesAsociadas := ["ConceptoObraMayorArt812", "esObraORefeccionMayorArt812"] }
  , { unidadId := "art-813", categoria := .regla_determinista, resumen := "Ausencia de obligación de reponer edificio arruinado totalmente por vejez o caso fortuito.", funcionesAsociadas := ["obligacionReponerEdificioDestruidoArt813"] }
  , { unidadId := "art-814", categoria := .regla_determinista, resumen := "Derecho de retención del usufructuario hasta el pago de reembolsos e indemnizaciones debidos.", funcionesAsociadas := ["derechoRetencionUsufructuarioArt814"] }
  , { unidadId := "art-815", categoria := .regla_derrotable, resumen := "Tratamiento de mejoras voluntarias mediante compensación o retiro sin detrimento salvo convención.", funcionesAsociadas := ["tratamientoMejorasVoluntariasUsufructoArt815"] }
  , { unidadId := "art-816", categoria := .regla_determinista, resumen := "Responsabilidad por negligencia propia, servidumbres toleradas y usurpaciones no denunciadas.", funcionesAsociadas := ["responsabilidadUsufructuarioPorNegligenciaYDenunciaArt816"] }
  , { unidadId := "art-817", categoria := .regla_determinista, resumen := "Embargo del usufructo por acreedores con caución e impugnación de cesión o renuncia fraudulenta.", funcionesAsociadas := ["accionAcreedoresUsufructuarioArt817"] }
  , { unidadId := "art-818", categoria := .regla_determinista, resumen := "Extinción del usufructo por término o condición y regla sobre edad prefijada de tercero fallecido.", funcionesAsociadas := ["extincionUsufructoPorPlazoOEdadTerceroArt818"] }
  , { unidadId := "art-819", categoria := .regla_determinista, resumen := "Cómputo continuo de la duración legal incluyendo períodos de no goce por ignorancia o despojo.", funcionesAsociadas := ["computoDuracionLegalUsufructoArt819"] }
  , { unidadId := "art-820", categoria := .regla_determinista, resumen := "Causales adicionales de extinción del usufructo (muerte, resolución, consolidación, prescripción, renuncia).", funcionesAsociadas := ["CausalExtincionUsufructoArt820", "extingueUsufructoPorCausalArt820"] }
  , { unidadId := "art-821", categoria := .regla_determinista, resumen := "Extinción por destrucción completa y subsistencia parcial o sobre el suelo en heredad.", funcionesAsociadas := ["efectoDestruccionCosaUsufructuadaArt821"] }
  , { unidadId := "art-822", categoria := .regla_determinista, resumen := "Reviviscencia del usufructo sobre heredad inundada al retirarse las aguas.", funcionesAsociadas := ["reviveUsufructoTrasInundacionArt822"] }
  , { unidadId := "art-823", categoria := .regla_mixta, resumen := "Extinción judicial del usufructo por incumplimiento grave o daños considerables.", funcionesAsociadas := ["SancionJudicialUsufructoArt823", "terminacionJudicialUsufructoArt823"] }
  , { unidadId := "art-824", categoria := .no_operativa, resumen := "Remisión de los usufructos legales de patria potestad y sociedad conyugal a sus títulos especiales.", funcionesAsociadas := [] }
  , { unidadId := "art-825", categoria := .definicion, resumen := "Definición de los derechos reales de uso y de habitación.", funcionesAsociadas := ["ModalidadUsoOHabitacionArt825", "esDerechoHabitacionArt825"] }
  , { unidadId := "art-826", categoria := .regla_determinista, resumen := "Equiparación de constitución y pérdida de uso y habitación al régimen del usufructo.", funcionesAsociadas := ["constitucionYExtincionUsoHabitacionArt826"] }
  , { unidadId := "art-827", categoria := .regla_determinista, resumen := "Exención de caución y exigencia de inventario para habitador y usuario de especies.", funcionesAsociadas := ["caucionEInventarioUsoHabitacionArt827"] }
  , { unidadId := "art-828", categoria := .regla_derrotable, resumen := "Primacía del título constitutivo sobre las reglas legales supletorias de extensión.", funcionesAsociadas := ["reglaExtensionUsoOHabitacionArt828"] }
  , { unidadId := "art-829", categoria := .definicion, resumen := "Delimitación de necesidades personales y familiares comprendidas en el uso y habitación.", funcionesAsociadas := ["NecesidadesFamiliaArt829", "comprendeNecesidadFamiliarArt829"] }
  , { unidadId := "art-830", categoria := .regla_derrotable, resumen := "Exclusión de necesidades industriales o mercantiles salvo destino natural de la cosa.", funcionesAsociadas := ["usoIndustrialPermitidoArt830"] }
  , { unidadId := "art-831", categoria := .regla_determinista, resumen := "Restricción del usuario de heredad a objetos comunes de alimentación y combustible.", funcionesAsociadas := ["derechoFrutosUsuarioHeredadArt831"] }
  , { unidadId := "art-832", categoria := .regla_mixta, resumen := "Cuidado de buen padre de familia y contribución a expensas salvo concesión caritativa.", funcionesAsociadas := ["contribucionExpensasUsoOHabitacionArt832"] }
  , { unidadId := "art-833", categoria := .regla_determinista, resumen := "Intransmisibilidad e intransferibilidad de uso y habitación salvo frutos de consumo personal.", funcionesAsociadas := ["actoPermitidoSobreUsoHabitacionArt833"] }
  , { unidadId := "art-834", categoria := .regla_determinista, resumen := "Derecho real de habitación vitalicio y gratuito del cónyuge sobreviviente sobre el hogar conyugal único.", funcionesAsociadas := ["derechoHabitacionVitalicioConyugeArt834"] }
  , { unidadId := "art-835", categoria := .regla_determinista, resumen := "Constitución notarial del patrimonio familiar sobre inmuebles propios y exclusión de acreedores.", funcionesAsociadas := ["constitucionPatrimonioBienesPropiosArt835"] }
  , { unidadId := "art-836", categoria := .regla_determinista, resumen := "Común acuerdo conyugal para constituir patrimonio familiar sobre bienes del haber social.", funcionesAsociadas := ["acuerdoPatrimonioHaberSocialArt836"] }
  , { unidadId := "art-837", categoria := .regla_determinista, resumen := "Legitimación de persona viuda, divorciada o célibe para constituir patrimonio familiar.", funcionesAsociadas := ["constitucionPatrimonioNoCasadoArt837"] }
  , { unidadId := "art-838", categoria := .regla_determinista, resumen := "Derecho de habitación, cultivo y aprovechamiento común y naturaleza de limitación de dominio.", funcionesAsociadas := ["derechosBeneficiariosPatrimonioArt838"] }
  , { unidadId := "art-839", categoria := .regla_derrotable, resumen := "Inalienabilidad e inembargabilidad del patrimonio familiar y excepciones del COMF y servidumbres.", funcionesAsociadas := ["actoPermitidoSobrePatrimonioFamiliarArt839"] }
  , { unidadId := "art-840", categoria := .regla_determinista, resumen := "Prohibición de división, comodato, sociedad, renta vitalicia y anticresis sobre el patrimonio familiar.", funcionesAsociadas := ["ActoRestringidoPatrimonioArt840", "actoProhibidoPatrimonioArt840"] }
  , { unidadId := "art-841", categoria := .regla_mixta, resumen := "Arriendo excepcional de bienes del patrimonio familiar previa calificación judicial.", funcionesAsociadas := ["arriendoPatrimonioFamiliarPermitidoArt841"] }
  , { unidadId := "art-842", categoria := .regla_determinista, resumen := "Reglas de administración del patrimonio familiar y acuerdo previo a inscripción de divorcio.", funcionesAsociadas := ["administracionPatrimonioFamiliarArt842"] }
  , { unidadId := "art-843", categoria := .regla_determinista, resumen := "Tope de cuantía del patrimonio familiar: USD 48.000 base más USD 4.000 por cada hijo.", funcionesAsociadas := ["cuantiaBasePatrimonioUSDArt843", "cuantiaAdicionalPorHijoUSDArt843", "cuantiaMaximaPatrimonioUSDArt843", "cumpleTopeCuantiaPatrimonioArt843"] }
  , { unidadId := "art-844", categoria := .regla_determinista, resumen := "Requisitos solemnes de autorización judicial e inscripción en el registro de gravámenes.", funcionesAsociadas := ["validezFormalPatrimonioFamiliarArt844"] }
  , { unidadId := "art-845", categoria := .regla_determinista, resumen := "Requisitos de la solicitud judicial, certificado registral sin gravámenes y avalúo pericial.", funcionesAsociadas := ["RequisitosSolicitudPatrimonioArt845", "solicitudPatrimonioCompletaArt845"] }
  , { unidadId := "art-846", categoria := .regla_determinista, resumen := "Publicidad mediante 3 días de publicación en periódico y 10 días de carteles parroquiales.", funcionesAsociadas := ["diasPublicacionPatrimonioArt846", "diasCartelesPatrimonioArt846", "publicidadSolicitudPatrimonioCumplidaArt846"] }
  , { unidadId := "art-847", categoria := .regla_determinista, resumen := "Oposición de acreedor con título suficiente y exigencia de pago o caución suficiente.", funcionesAsociadas := ["autorizacionConOposicionAcreedorArt847"] }
  , { unidadId := "art-848", categoria := .regla_determinista, resumen := "Ampliación posterior del patrimonio familiar hasta completar el límite máximo legal.", funcionesAsociadas := ["ampliacionPatrimonioPermitidaArt848"] }
  , { unidadId := "art-849", categoria := .regla_determinista, resumen := "Beneficiarios legales del patrimonio familiar incluyendo descendientes hasta 2do grado de consanguinidad.", funcionesAsociadas := ["maxGradoConsanguinidadDescendienteArt849", "esBeneficiarioValidoPatrimonioArt849"] }
  , { unidadId := "art-850", categoria := .regla_determinista, resumen := "Acción rescisoria de acreedores y alimentarios perjudicados desde la inscripción.", funcionesAsociadas := ["procedeAccionRescisoriaPatrimonioArt850"] }
  , { unidadId := "art-851", categoria := .regla_determinista, resumen := "Causales taxativas de extinción del patrimonio familiar ya constituido.", funcionesAsociadas := ["CausalExtincionPatrimonioArt851", "extinguePatrimonioFamiliarArt851"] }
  , { unidadId := "art-852", categoria := .regla_determinista, resumen := "Subrogación real del patrimonio familiar en caso de expropiación por utilidad pública.", funcionesAsociadas := ["subrogacionPorExpropiacionPatrimonioArt852"] }
  , { unidadId := "art-853", categoria := .regla_determinista, resumen := "Sustanciación de nulidad, rescisión y litigios de patrimonio familiar según Art. 847.", funcionesAsociadas := ["tramiteLitigioPatrimonioArt853"] }
  , { unidadId := "art-854", categoria := .regla_determinista, resumen := "Exención de impuesto de alcabala (0) y reducción al 50 % (5000 bps) de aranceles notariales y registrales.", funcionesAsociadas := ["porcentajeArancelPatrimonioBpsArt854", "alcabalaYArancelPatrimonioArt854"] }
  , { unidadId := "art-855", categoria := .regla_determinista, resumen := "Diferimiento del impuesto hereditario hasta la extinción del patrimonio familiar.", funcionesAsociadas := ["exigibleImpuestoHereditarioPatrimonioArt855"] }
  , { unidadId := "art-856", categoria := .regla_determinista, resumen := "Exención tributaria del patrimonio familiar vigente salvo el gravamen predial.", funcionesAsociadas := ["tributoExigiblePatrimonioVigenteArt856"] }
  , { unidadId := "art-857", categoria := .regla_determinista, resumen := "Reversión de los bienes al pleno dominio al extinguirse el patrimonio familiar.", funcionesAsociadas := ["destinoBienesTrasExtincionPatrimonioArt857"] }
  , { unidadId := "art-858", categoria := .regla_derrotable, resumen := "Ineficacia legal del patrimonio irregularmente constituido salvo seguro de desgravamen del IESS.", funcionesAsociadas := ["validezPatrimonioYSalvaguardaIESSArt858"] }
  , { unidadId := "art-859", categoria := .definicion, resumen := "Definición de servidumbre predial como gravamen entre predios de distinto dueño.", funcionesAsociadas := ["ElementosServidumbreArt859", "configuraServidumbreArt859"] }
  , { unidadId := "art-860", categoria := .definicion, resumen := "Calificación de predio sirviente (pasiva) y predio dominante (activa).", funcionesAsociadas := ["RolPredioServidumbreArt860", "calidadServidumbreSegunPredioArt860"] }
  , { unidadId := "art-861", categoria := .definicion, resumen := "Clasificación en servidumbre continua y discontinua según necesidad de hecho actual del hombre.", funcionesAsociadas := ["ContinuidadServidumbreArt861", "clasificarContinuidadServidumbreArt861"] }
  , { unidadId := "art-862", categoria := .definicion, resumen := "Distinción entre servidumbre positiva y negativa.", funcionesAsociadas := ["esServidumbrePositivaArt862"] }
  , { unidadId := "art-863", categoria := .definicion, resumen := "Distinción entre servidumbre aparente (a la vista por señal exterior) e inaparente.", funcionesAsociadas := ["esServidumbreAparenteArt863"] }
  , { unidadId := "art-864", categoria := .regla_determinista, resumen := "Inseparabilidad de la servidumbre respecto del predio dominante o sirviente.", funcionesAsociadas := ["servidumbreEsInseparablePredioArt864"] }
  , { unidadId := "art-865", categoria := .regla_determinista, resumen := "Subsistencia de la servidumbre tras división del predio sirviente sobre la parte afectada.", funcionesAsociadas := ["servidumbreTrasDivisionSirvienteArt865"] }
  , { unidadId := "art-866", categoria := .regla_determinista, resumen := "Goce de nuevos dueños tras división del predio dominante sin aumentar el gravamen.", funcionesAsociadas := ["goceServidumbreTrasDivisionDominanteArt866"] }
  , { unidadId := "art-867", categoria := .regla_determinista, resumen := "Extensión de la servidumbre a los medios indispensables para ejercerla.", funcionesAsociadas := ["incluyeMediosNecesariosServidumbreArt867"] }
  , { unidadId := "art-868", categoria := .regla_derrotable, resumen := "Obras indispensables para ejercer servidumbre y facultad de abandono exoneratorio del sirviente.", funcionesAsociadas := ["obrasYAbandonoExoneratorioServidumbreArt868"] }
  , { unidadId := "art-869", categoria := .regla_derrotable, resumen := "Inalterabilidad de la servidumbre por el dueño sirviente salvo variación no perjudicial por onerosidad.", funcionesAsociadas := ["variacionModoServidumbrePermitidaArt869"] }
  , { unidadId := "art-870", categoria := .definicion, resumen := "Clasificación de servidumbres según origen en naturales, legales y voluntarias.", funcionesAsociadas := ["OrigenServidumbreArt870", "origenServidumbreValidoArt870"] }
  , { unidadId := "art-871", categoria := .no_operativa, resumen := "Cláusula de salvaguarda y remisión a leyes especiales y ordenanzas sobre servidumbres.", funcionesAsociadas := [] }
  , { unidadId := "art-872", categoria := .regla_determinista, resumen := "Servidumbre natural de escurrimiento de aguas sin obra humana ni estorbo o agravamiento.", funcionesAsociadas := ["cumpleServidumbreNaturalAguasArt872"] }
  , { unidadId := "art-873", categoria := .no_operativa, resumen := "Remisión normativa a la Ley de Aguas para el uso de aguas que corren naturalmente.", funcionesAsociadas := [] }
  , { unidadId := "art-874", categoria := .regla_determinista, resumen := "Aprovechamiento de aguas lluvias y ocasionales con arreglo a la Ley de Aguas.", funcionesAsociadas := ["usoAguasLluviasOQuebradasSecasArt874"] }
  , { unidadId := "art-875", categoria := .definicion, resumen := "Distinción entre servidumbres legales de uso público y de utilidad privada.", funcionesAsociadas := ["esServidumbreUsoPublicoArt875"] }
  , { unidadId := "art-876", categoria := .regla_derrotable, resumen := "Servidumbre de sirga en riberas para navegación/flote y prohibiciones conexas.", funcionesAsociadas := ["reglaUsoRiberaNavegacionArt876"] }
  , { unidadId := "art-877", categoria := .definicion, resumen := "Catálogo de servidumbres legales de utilidad privada.", funcionesAsociadas := ["ServidumbreLegalPrivadaArt877", "esServidumbreLegalPrivadaArt877"] }
  , { unidadId := "art-878", categoria := .regla_determinista, resumen := "Derecho de demarcación y concurrencia de dueños colindantes a expensas comunes.", funcionesAsociadas := ["derechoDemarcacionExpensasComunesArt878"] }
  , { unidadId := "art-879", categoria := .regla_determinista, resumen := "Reposición de mojones removidos a costa del autor e indemnización de daños.", funcionesAsociadas := ["responsabilidadRemocionMojonesArt879"] }
  , { unidadId := "art-880", categoria := .regla_determinista, resumen := "Derecho de cerramiento del predio por paredes, fosos o cercas sin perjuicio de servidumbres.", funcionesAsociadas := ["derechoCerramientoPredioArt880"] }
  , { unidadId := "art-881", categoria := .regla_derrotable, resumen := "Exclusividad del cerramiento en terreno propio salvo título o prescripción de 10 años.", funcionesAsociadas := ["aniosPrescripcionCerramientoArt881", "lindantePuedeServirseCerramientoArt881"] }
  , { unidadId := "art-882", categoria := .regla_mixta, resumen := "Concurrencia obligatoria a cercas divisorias comunes bajo medianería sin gravamen ruinoso.", funcionesAsociadas := ["concurrenciaCercaDivisoriaComunArt882"] }
  , { unidadId := "art-883", categoria := .regla_determinista, resumen := "Servidumbre legal de tránsito por enclavamiento con indemnización de terreno y perjuicios.", funcionesAsociadas := ["procedeServidumbreTransitoLegalArt883"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cc_b8_usufructo_corporacion_limitado_30_anios_art784 :
    ∀ (a : Anios),
      a.valor > 30 →
      duracionUsufructoValidaArt784 true a = false := by
  intro a ha
  unfold duracionUsufructoValidaArt784 plazoMaxUsufructoPersonaJuridicaAniosArt784
  simp only [↓reduceIte, decide_eq_false_iff_not]
  omega

theorem thm_cc_b8_usufructuario_sin_derecho_tesoro_art800 :
    ∀ (b : Bool), usufructuarioTieneDerechoATesoroArt800 b = false := by
  intro b
  rfl

theorem thm_cc_b8_tope_patrimonio_familiar_formula_art843 :
    ∀ (h : Nat),
      (cuantiaMaximaPatrimonioUSDArt843 h).valor = 48000 + h * 4000 := by
  intro h
  rfl

theorem thm_cc_b8_alcabala_nula_y_arancel_mitad_patrimonio_art854 :
    ∀ (c : CentavosUSD),
      (alcabalaYArancelPatrimonioArt854 c).1 = ⟨0⟩ ∧
      (alcabalaYArancelPatrimonioArt854 c).2.valor = (c.valor * 5000) / 10000 := by
  intro c
  unfold alcabalaYArancelPatrimonioArt854 porcentajeArancelPatrimonioBpsArt854 aplicarPuntosBase
  exact ⟨rfl, rfl⟩

theorem thm_cc_b8_destruccion_edificio_en_heredad_conserva_usufructo_art821 :
    efectoDestruccionCosaUsufructuadaArt821 true true true = true ∧
    efectoDestruccionCosaUsufructuadaArt821 true true false = false := by
  exact ⟨rfl, rfl⟩

theorem thm_cc_b8_prescripcion_cerramiento_10_anios_art881 :
    ∀ (a : Anios),
      a.valor < 10 →
      lindantePuedeServirseCerramientoArt881 false a = false := by
  intro a ha
  unfold lindantePuedeServirseCerramientoArt881 aniosPrescripcionCerramientoArt881
  simp only [Bool.false_or, decide_eq_false_iff_not]
  omega

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    puedePedirProvidenciaConservatoriaArt774 .fideicomisario true = true ∧
    puedePedirProvidenciaConservatoriaArt774 .fideicomisario false = false ∧
    efectoFallecimientoFideicomisarioAntesRestitucionArt775 true = (false, true) ∧
    extingueFideicomisoArt776 .renunciaFideicomisario true = false ∧
    extingueFideicomisoArt776 .restitucion true = true ∧
    regimenUsufructoSegunFungibilidadArt778 true = .devolverIgualCantidadYCalidadOValor ∧
    coexistenciaYConsolidacionUsufructoArt779 true true = true ∧
    modoConstitucionUsufructoValidoArt780 .porPrescripcion = true ∧
    constitucionUsufructoInmuebleValidaArt781 true true false = false ∧
    validezUsufructoConTerminoSuspensivoArt782 true true true = true ∧
    efectoUsufructosSucesivosOAlternativosArt783 false true = true ∧
    duracionUsufructoValidaArt784 true ⟨29⟩ = true ∧
    duracionUsufructoValidaArt784 true ⟨30⟩ = true ∧
    duracionUsufructoValidaArt784 true ⟨31⟩ = false ∧
    duracionUsufructoValidaArt784 false ⟨90⟩ = true ∧
    efectoCondicionResolutoriaUsufructoArt785 true = true ∧
    usufructoSimultaneoPluralArt786 1 true = (false, true) ∧
    usufructoSimultaneoPluralArt786 2 true = (true, true) ∧
    usufructoSimultaneoPluralArt786 3 true = (true, true) ∧
    transmisibilidadDerechosUsufructoArt787 false false = false ∧
    recepcionEIndemnizacionDeterioroPrevioArt788 true = true ∧
    habilitadoTenerCosaUsufructoArt789 true false false true = true ∧
    administracionProvisionalPorFaltaCaucionArt790 false = true ∧
    regimenAdministracionPorMoraEnCaucionArt791 false true = true ∧
    preclusionTachaInventarioPropietarioArt792 true = false ∧
    actoPropietarioSobreCosaUsufructuadaArt793 true false = false ∧
    acrecerEntreUsufructuariosArt794 1 false = false ∧
    acrecerEntreUsufructuariosArt794 2 false = true ∧
    acrecerEntreUsufructuariosArt794 3 false = true ∧
    titularFrutosNaturalesPendientesArt795 true = true ∧
    servidumbresDeHeredadUsufructuadaArt796 true false = true ∧
    responsabilidadBosquesUsufructuarioArt797 true false = true ∧
    aprovechamientoMinasEnActualLaboreoArt798 true true = true := by
  decide

example :
    usufructoExtiendeAAccesionesNaturalesArt799 true = true ∧
    usufructuarioTieneDerechoATesoroArt800 true = false ∧
    responsabilidadUsufructuarioMuebleArt801 true = true ∧
    obligacionReposicionGanadoArt802 false true = (false, true) ∧
    regimenUsufructoFungiblesArt803 true = true ∧
    frutosCivilesDiaPorDiaArt804 ⟨100⟩ ⟨5⟩ = ⟨500⟩ ∧
    prevaleceConvencionUsufructoArt805 true = true ∧
    respetoYSubrogacionArriendoPrevioArt806 true = true ∧
    cesionOArriendoUsufructoPermitidoArt807 true false = false ∧
    resolucionContratoUsufructuarioAlFinArt808 true false = true ∧
    expensasOrdinariasCargoUsufructuarioArt809 true = true ∧
    cargasPeriodicasEImpuestosUsufructoArt810 true = true ∧
    regimenObrasMayoresUsufructoArt811 false = (true, false) ∧
    esObraORefeccionMayorArt812 ⟨true, true⟩ = true ∧
    obligacionReponerEdificioDestruidoArt813 true = false ∧
    derechoRetencionUsufructuarioArt814 true = true ∧
    tratamientoMejorasVoluntariasUsufructoArt815 false true true = (true, true) ∧
    responsabilidadUsufructuarioPorNegligenciaYDenunciaArt816 false true = true ∧
    accionAcreedoresUsufructuarioArt817 true true = (true, true) ∧
    extincionUsufructoPorPlazoOEdadTerceroArt818 false true true = true ∧
    computoDuracionLegalUsufructoArt819 ⟨10⟩ ⟨5⟩ = ⟨15⟩ ∧
    extingueUsufructoPorCausalArt820 .consolidacionConPropiedad = true ∧
    efectoDestruccionCosaUsufructuadaArt821 false false false = true ∧
    reviveUsufructoTrasInundacionArt822 true true = true ∧
    terminacionJudicialUsufructoArt823 true true true = .cesacionAbsolutaUsufructo ∧
    esDerechoHabitacionArt825 .derechoDeHabitacion = true ∧
    constitucionYExtincionUsoHabitacionArt826 true = true ∧
    caucionEInventarioUsoHabitacionArt827 true false = (false, true) ∧
    reglaExtensionUsoOHabitacionArt828 true = true ∧
    comprendeNecesidadFamiliarArt829 ⟨false, false, true⟩ = true ∧
    usoIndustrialPermitidoArt830 false = false ∧
    derechoFrutosUsuarioHeredadArt831 true true = true ∧
    contribucionExpensasUsoOHabitacionArt832 true false = (true, true) ∧
    actoPermitidoSobreUsoHabitacionArt833 true = true ∧
    derechoHabitacionVitalicioConyugeArt834 true true false = true := by
  decide

example :
    constitucionPatrimonioBienesPropiosArt835 true true true = true ∧
    acuerdoPatrimonioHaberSocialArt836 true false = false ∧
    constitucionPatrimonioNoCasadoArt837 true = true ∧
    derechosBeneficiariosPatrimonioArt838 true = true ∧
    actoPermitidoSobrePatrimonioFamiliarArt839 false true = true ∧
    actoProhibidoPatrimonioArt840 .anticresis false = true ∧
    arriendoPatrimonioFamiliarPermitidoArt841 true = true ∧
    administracionPatrimonioFamiliarArt842 true true = true ∧
    cuantiaMaximaPatrimonioUSDArt843 0 = ⟨48000⟩ ∧
    cuantiaMaximaPatrimonioUSDArt843 1 = ⟨52000⟩ ∧
    cumpleTopeCuantiaPatrimonioArt843 2 ⟨55999⟩ ⟨0⟩ = true ∧
    cumpleTopeCuantiaPatrimonioArt843 2 ⟨56000⟩ ⟨0⟩ = true ∧
    cumpleTopeCuantiaPatrimonioArt843 2 ⟨56001⟩ ⟨0⟩ = false ∧
    validezFormalPatrimonioFamiliarArt844 true true = true ∧
    solicitudPatrimonioCompletaArt845 ⟨true, true, true, true⟩ = true ∧
    publicidadSolicitudPatrimonioCumplidaArt846 ⟨2⟩ ⟨10⟩ = false ∧
    publicidadSolicitudPatrimonioCumplidaArt846 ⟨3⟩ ⟨10⟩ = true ∧
    publicidadSolicitudPatrimonioCumplidaArt846 ⟨4⟩ ⟨10⟩ = true ∧
    publicidadSolicitudPatrimonioCumplidaArt846 ⟨3⟩ ⟨9⟩ = false ∧
    publicidadSolicitudPatrimonioCumplidaArt846 ⟨3⟩ ⟨11⟩ = true ∧
    autorizacionConOposicionAcreedorArt847 true false = false ∧
    ampliacionPatrimonioPermitidaArt848 1 ⟨52000⟩ true = true ∧
    ampliacionPatrimonioPermitidaArt848 1 ⟨52001⟩ true = false ∧
    esBeneficiarioValidoPatrimonioArt849 false 0 = false ∧
    esBeneficiarioValidoPatrimonioArt849 false 1 = true ∧
    esBeneficiarioValidoPatrimonioArt849 false 2 = true ∧
    esBeneficiarioValidoPatrimonioArt849 false 3 = false ∧
    procedeAccionRescisoriaPatrimonioArt850 true true = true ∧
    extinguePatrimonioFamiliarArt851 .subrogacionAutorizadaPorJuezONotario true = true ∧
    subrogacionPorExpropiacionPatrimonioArt852 true = true ∧
    tramiteLitigioPatrimonioArt853 true = true ∧
    alcabalaYArancelPatrimonioArt854 ⟨10000⟩ = (⟨0⟩, ⟨5000⟩) ∧
    alcabalaYArancelPatrimonioArt854 ⟨1000⟩ = (⟨0⟩, ⟨500⟩) ∧
    exigibleImpuestoHereditarioPatrimonioArt855 false = false ∧
    tributoExigiblePatrimonioVigenteArt856 true = true ∧
    destinoBienesTrasExtincionPatrimonioArt857 true = true ∧
    validezPatrimonioYSalvaguardaIESSArt858 false true = true := by
  decide

example :
    configuraServidumbreArt859 ⟨true, true, true⟩ = true ∧
    calidadServidumbreSegunPredioArt860 true = .predioSirvientePasiva ∧
    clasificarContinuidadServidumbreArt861 false = .continuaSinHechoActualHombre ∧
    esServidumbrePositivaArt862 false = true ∧
    esServidumbreAparenteArt863 true = true ∧
    servidumbreEsInseparablePredioArt864 true = true ∧
    servidumbreTrasDivisionSirvienteArt865 true = true ∧
    goceServidumbreTrasDivisionDominanteArt866 false = true ∧
    incluyeMediosNecesariosServidumbreArt867 true = true ∧
    obrasYAbandonoExoneratorioServidumbreArt868 true true = true ∧
    variacionModoServidumbrePermitidaArt869 true true false = true ∧
    origenServidumbreValidoArt870 .legal = true ∧
    cumpleServidumbreNaturalAguasArt872 true true = true ∧
    usoAguasLluviasOQuebradasSecasArt874 true true = true ∧
    esServidumbreUsoPublicoArt875 true = true ∧
    reglaUsoRiberaNavegacionArt876 true false false = true ∧
    esServidumbreLegalPrivadaArt877 .acueducto = true ∧
    derechoDemarcacionExpensasComunesArt878 true true = true ∧
    responsabilidadRemocionMojonesArt879 true = true ∧
    derechoCerramientoPredioArt880 true = true ∧
    lindantePuedeServirseCerramientoArt881 false ⟨9⟩ = false ∧
    lindantePuedeServirseCerramientoArt881 false ⟨10⟩ = true ∧
    lindantePuedeServirseCerramientoArt881 false ⟨11⟩ = true ∧
    concurrenciaCercaDivisoriaComunArt882 true false = true ∧
    procedeServidumbreTransitoLegalArt883 true true = true := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque08
