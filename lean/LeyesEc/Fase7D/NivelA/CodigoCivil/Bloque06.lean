import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque06

Formalización granular integral de las 110 unidades del Bloque06 del
**Código Civil** (`codigo-civil`, Arts. 554–663):
- Libro I, Título XXVIII (cont.): Remuneración de los tutores y curadores sobre frutos
  realizados, frutos pendientes, materias que no renacen vs canteras/minas y curadores sin
  derecho a décima (Arts. 554–557)
- Libro I, Título XXIX: Remoción de los tutores y curadores (causales, presunción de descuido,
  extensión, trámite, interino e indemnización, Arts. 558–563)
- Libro I, Título XXX: Personas jurídicas (corporaciones y fundaciones, responsabilidad, sala y
  mayoría, representación, declaratoria de inconstitucionalidad de Arts. 567 y 577, Arts. 564–582)
- Libro II, Título I: Varias clases de bienes (corporales e incorporales, muebles e inmuebles
  por naturaleza, adherencia, destino y anticipación, fungibles, derechos reales y personales,
  Arts. 583–598)
- Libro II, Título II: Del dominio (concepto, cosas incorporales, propiedad intelectual, cosas
  comunes, modos de adquirir, Arts. 599–603)
- Libro II, Título III: De los bienes nacionales (uso público >4500 m, fiscales, plataforma
  continental 200 millas, espacios marítimos 12/24/188/200 millas, aguas y playas, Arts. 604–621)
- Libro II, Título IV: De la ocupación (caza, pesca, franja de 8 metros, abejas, palomas,
  invención, tesoro 1/2, especies perdidas 3 parajes / 3 avisos / 8 días / 1 año, naufragio
  3 avisos / 3 meses / tope 1/2, presas, Arts. 622–658)
- Libro II, Título V: De la accesión de frutos naturales y civiles (Arts. 659–663).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque06

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-civil"
def codigoPadre : String := "CodigoCivil"
def bloqueId : String := "Bloque06"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-554", "art-555", "art-556", "art-557", "art-558", "art-559", "art-560", "art-561"
  , "art-562", "art-563", "art-564", "art-565", "art-566", "art-567", "art-568", "art-569"
  , "art-570", "art-571", "art-572", "art-573", "art-574", "art-575", "art-576", "art-577"
  , "art-578", "art-579", "art-580", "art-581", "art-582", "art-583", "art-584", "art-585"
  , "art-586", "art-587", "art-588", "art-589", "art-590", "art-591", "art-592", "art-593"
  , "art-594", "art-595", "art-596", "art-597", "art-598", "art-599", "art-600", "art-601"
  , "art-602", "art-603", "art-604", "art-605", "art-606", "art-607", "art-608", "art-609"
  , "art-610", "art-611", "art-612", "art-613", "art-614", "art-615", "art-616", "art-617"
  , "art-618", "art-619", "art-620", "art-621", "art-622", "art-623", "art-624", "art-625"
  , "art-626", "art-627", "art-628", "art-629", "art-630", "art-631", "art-632", "art-633"
  , "art-634", "art-635", "art-636", "art-637", "art-638", "art-639", "art-640", "art-641"
  , "art-642", "art-643", "art-644", "art-645", "art-646", "art-647", "art-648", "art-649"
  , "art-650", "art-651", "art-652", "art-653", "art-654", "art-655", "art-656", "art-657"
  , "art-658", "art-659", "art-660", "art-661", "art-662", "art-663"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive CausalRemocionGuardadorArt558 where
  | incapacidad
  | fraudeOCulpaGrave
  | ineptitudManifiesta
  | descuidoRepetidoAdministracion
  | conductaInmoralDanina
  deriving DecidableEq, Repr, BEq

inductive MedidaRemocionArt558 where
  | remocionCompleta
  | asociacionOtroGuardador
  deriving DecidableEq, Repr, BEq

inductive EspeciePersonaJuridicaArt564 where
  | corporacion
  | fundacionBeneficenciaPublica
  | mixtaCorporacionYFundacion
  deriving DecidableEq, Repr, BEq

inductive ResponsabilidadMiembroCorpArt568 where
  | sinResponsabilidadPersonal
  | obligacionPersonalSimple
  | obligacionPersonalSolidaria
  deriving DecidableEq, Repr, BEq

inductive ClaseBienArt583 where
  | corporal
  | incorporal
  deriving DecidableEq, Repr, BEq

inductive NaturalezaCorporalArt584 where
  | mueble
  | inmueble
  deriving DecidableEq, Repr, BEq

inductive ClaseDerechoIncorporalArt594 where
  | derechoReal
  | derechoPersonal
  deriving DecidableEq, Repr, BEq

inductive TipoDerechoRealArt595 where
  | dominio
  | herencia
  | usufructo
  | uso
  | habitacion
  | servidumbreActiva
  | prenda
  | hipoteca
  deriving DecidableEq, Repr, BEq

inductive TipoPropiedadArt599 where
  | propiedadPlena
  | meraONudaPropiedad
  deriving DecidableEq, Repr, BEq

inductive ModoAdquirirDominioArt603 where
  | ocupacion
  | accesion
  | tradicion
  | sucesionPorCausaDeMuerte
  | prescripcion
  | sentenciaExtincionDominio
  deriving DecidableEq, Repr, BEq

inductive CategoriaBienNacionalArt604 where
  | bienNacionalUsoPublico
  | bienFiscalEstado
  | bienParticular
  deriving DecidableEq, Repr, BEq

inductive EspacioMaritimoArt609 where
  | aguasInteriores
  | marTerritorial
  | zonaContigua
  | zonaEconomicaExclusiva
  | altaMar
  deriving DecidableEq, Repr, BEq

inductive EspecieOcupacionAnimalArt623 where
  | caza
  | pesca
  deriving DecidableEq, Repr, BEq

inductive ClaseAnimalOcupacionArt624 where
  | bravioOSalvaje
  | domestico
  | domesticado
  deriving DecidableEq, Repr, BEq

inductive TipoFrutoAccesionArt659 where
  | frutoNatural
  | frutoCivil
  deriving DecidableEq, Repr, BEq

inductive EstadoFrutoNaturalArt661 where
  | pendiente
  | percibido
  | consumido
  deriving DecidableEq, Repr, BEq

inductive EstadoFrutoCivilArt663 where
  | pendienteMientrasSeDebe
  | percibidoDesdeCobro
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 554 CC: cálculo de la décima (`1/10`) a medida que se realicen los frutos, deducidas
    expensas de producción y pensiones/cargas usufructuarias del patrimonio. -/
def divisorDecimaArt554 : Nat := 10

def decimaNetaFrutosRealizadosArt554
    (frutosRealizadosCentavos expensasProduccionCentavos cargasUsufructuariasCentavos : CentavosUSD) : CentavosUSD :=
  let deducciones := expensasProduccionCentavos.valor + cargasUsufructuariasCentavos.valor
  if frutosRealizadosCentavos.valor ≤ deducciones then ⟨0⟩
  else ⟨(frutosRealizadosCentavos.valor - deducciones) / divisorDecimaArt554⟩

/-- Art. 555 CC: sujeción de los frutos pendientes al principiar o expirar la tutela a las
    reglas del usufructo. -/
def aplicaReglasUsufructoFrutosPendientesArt555 (esFrutoPendienteAlInicioOFin : Bool) : Bool :=
  esFrutoPendienteAlInicioOFin

/-- Art. 556 CC: exclusión de materias que no renacen o deterioran el fundo (leña sin corta
    regular), con inclusión expresa del producto de canteras y minas en la décima. -/
def productoComputaParaDecimaArt556
    (renaceOSinDeterioro cortaRegularBosque esCanteraOMina : Bool) : Bool :=
  esCanteraOMina || (renaceOSinDeterioro && cortaRegularBosque)

/-- Art. 557 CC: exclusión de la décima para curadores de ausentes, póstumo, herencia yacente
    y curadores especiales (quienes perciben remuneración equitativa fijada por juez). -/
def tieneDerechoADecimaCuradorArt557 (esCuradorAusentePostumoYacenteOEspecial : Bool) : Bool :=
  !esCuradorAusentePostumoYacenteOEspecial

/-- Art. 558 CC: causales de remoción de guardadores; la cuarta causal (descuido repetido) no
    produce remoción del ascendiente, descendiente o cónyuge, sino asociación de otro guardador. -/
def medidaPorCausalRemocionArt558
    (causal : CausalRemocionGuardadorArt558) (esAscDescOConyuge : Bool) : MedidaRemocionArt558 :=
  match causal with
  | .descuidoRepetidoAdministracion =>
    if esAscDescOConyuge then .asociacionOtroGuardador else .remocionCompleta
  | _ => .remocionCompleta

/-- Art. 559 CC: presunción de descuido habitual por deterioro de bienes o disminución considerable
    de frutos, desvanecible mediante explicación satisfactoria. -/
def procedeRemocionPorPresuncionDescuidoArt559
    (deterioroODisminucionFrutos explicacionSatisfactoria : Bool) : Bool :=
  deterioroODisminucionFrutos && !explicacionSatisfactoria

/-- Art. 560 CC: la remoción de una guarda por fraude o culpa grave conlleva remoción de las
    demás guardas ejercidas por el mismo guardador. -/
def remocionExtensivaOtrasGuardasArt560 (removidoDeUnaPorFraudeOCulpaGrave : Bool) : Bool :=
  removidoDeUnaPorFraudeOCulpaGrave

/-- Art. 561 CC: legitimación pública o de oficio para promover remoción y audiencia obligatoria
    de los parientes del pupilo. -/
def tramiteRemocionValidoArt561 (deOficioOPeticionCualquiera oidosParientesPupilo : Bool) : Bool :=
  deOficioOPeticionCualquiera && oidosParientesPupilo

/-- Art. 562 CC: guardador interino durante el juicio de remoción excluye al propietario salvo
    que éste sea ascendiente, descendiente o cónyuge (caso en que se agrega). -/
def interinoExcluyePropietarioArt562 (propietarioEsAscDescOConyuge : Bool) : Bool :=
  !propietarioEsAscDescOConyuge

/-- Art. 563 CC: obligación de indemnizar cumplidamente al pupilo y persecución penal por delitos
    cometidos por el guardador removido. -/
def generaIndemnizacionYAccionPenalArt563 (removido cometioDelitoEnCargo : Bool) : Bool :=
  removido && cometioDelitoEnCargo

/-- Art. 565 CC: exigencia de establecimiento por ley o aprobación del Presidente de la República
    para adquirir personalidad jurídica como corporación o fundación. -/
def tienePersonalidadJuridicaArt565 (establecidaPorLey aprobadaPorPresidente : Bool) : Bool :=
  establecidaPorLey || aprobadaPorPresidente

/-- Art. 566 CC: exclusión de sociedades industriales y corporaciones/fundaciones de derecho
    público del régimen del Título XXX. -/
def aplicaTituloPersonasJuridicasArt566
    (esSociedadIndustrial esEntidadDerechoPublico : Bool) : Bool :=
  !esSociedadIndustrial && !esEntidadDerechoPublico

/-- Art. 568 CC: separación patrimonial corporativa; obligación solidaria si no tiene existencia
    legal (Art. 565) o si los miembros estipulan expresamente la solidaridad. -/
def responsabilidadMiembroCorporacionArt568
    (tieneExistenciaLegal obligacionExpresaParticular estipuladaSolidaridad : Bool) : ResponsabilidadMiembroCorpArt568 :=
  if !tieneExistenciaLegal then .obligacionPersonalSolidaria
  else if !obligacionExpresaParticular then .sinResponsabilidadPersonal
  else if estipuladaSolidaridad then .obligacionPersonalSolidaria
  else .obligacionPersonalSimple

/-- Art. 569 CC: formación de sala por mayoría de miembros con voto deliberativo y decisión por
    mayoría de sala, salvo regla estatutaria distinta. -/
def hayQuorumYDecisionSalaArt569
    (totalConVotoDeliberativo presentesConVoto votosAFavor : Nat)
    (reglaEstatutariaCumplida : Bool) : Bool :=
  reglaEstatutariaCumplida ||
  (totalConVotoDeliberativo > 0 &&
   presentesConVoto * 2 > totalConVotoDeliberativo &&
   votosAFavor * 2 > presentesConVoto)

/-- Art. 570 CC: representación de corporaciones por quien designe la ley, las ordenanzas o,
    en defecto de ambas, acuerdo de la corporación. -/
def representanteCorporacionValidoArt570
    (designadoPorLeyUOrdenanza designadoPorAcuerdoCorporacion : Bool) : Bool :=
  designadoPorLeyUOrdenanza || designadoPorAcuerdoCorporacion

/-- Art. 571 CC: imputación de actos del representante a la corporación dentro de los límites
    del ministerio conferido; exceso obliga solo personalmente al representante. -/
def actoObligaACorporacionArt571 (dentroDeLimitesMinisterio : Bool) : Bool :=
  dentroDeLimitesMinisterio

/-- Art. 572 CC: fuerza obligatoria de los estatutos sobre toda la corporación y sus miembros. -/
def estatutoObligatorioParaMiembroArt572 (esMiembroCorporacion : Bool) : Bool :=
  esMiembroCorporacion

/-- Art. 573 CC: ejercicio del derecho de policía correccional conferido por los estatutos. -/
def potestadCorreccionalValidaArt573 (conferidaEnEstatutos conformeAEstatutos : Bool) : Bool :=
  conferidaEnEstatutos && conformeAEstatutos

/-- Art. 574 CC: sanción estatutaria de estafas y defraudaciones sin perjuicio de leyes comunes. -/
def procedeSancionDefraudacionArt574 (estafaODefraudacionFondos : Bool) : Bool :=
  estafaODefraudacionFondos

/-- Art. 575 CC: capacidad de las corporaciones para conservar indefinidamente bienes raíces sin
    autorización especial. -/
def puedeConservarRaicesIndefinidamenteArt575 (esCorporacionLegal : Bool) : Bool :=
  esCorporacionLegal

/-- Art. 576 CC: acción de acreedores de la corporación sobre los bienes de ésta. -/
def acreedorTieneAccionSobreBienesCorpArt576 (creditoContraCorporacion : Bool) : Bool :=
  creditoContraCorporacion

/-- Art. 578 CC: integración o renovación de corporación por la autoridad legitimadora cuando
    quedan insuficientes miembros o faltan todos sin previsión estatutaria. -/
def autoridadIntegraCorporacionArt578
    (miembrosInsuficientesOFaltanTodos previstoEnEstatutos : Bool) : Bool :=
  miembrosInsuficientesOFaltanTodos && !previstoEnEstatutos

/-- Art. 579 CC: bienes de corporación disuelta pasan al Estado para objetos análogos si los
    estatutos no previeron destino. -/
def bienesDisolucionPasanAlEstadoArt579 (estatutosPrevenDestino : Bool) : Bool :=
  !estatutosPrevenDestino

/-- Art. 580 CC: gobierno de fundaciones por estatutos del fundador y supletoriedad del
    Presidente de la República ante falta o regulación incompleta. -/
def supleEstatutosPresidenteArt580 (voluntadFundadorCompleta : Bool) : Bool :=
  !voluntadFundadorCompleta

/-- Art. 581 CC: aplicación extensiva de los Arts. 568–579 a las fundaciones de beneficencia. -/
def aplicaRegimenCorporacionesAFundacionArt581 (esFundacionBeneficencia : Bool) : Bool :=
  esFundacionBeneficencia

/-- Art. 582 CC: extinción de fundaciones por destrucción de los bienes destinados a su manutención. -/
def fundacionPerecePorDestruccionArt582 (bienesManutencionDestruidos : Bool) : Bool :=
  bienesManutencionDestruidos

/-- Art. 585 CC: calificación de bienes muebles transportables, salvo reputados inmuebles por
    destino conforme al Art. 588. -/
def esBienMuebleArt585
    (transportablePorSiOExterno reputadoInmueblePorDestinoArt588 : Bool) : Bool :=
  transportablePorSiOExterno && !reputadoInmueblePorDestinoArt588

/-- Art. 586 CC: calificación de bienes inmuebles o raíces (no transportables o adherentes permanentes). -/
def esInmueblePorNaturalezaOAdherenciaArt586 (noTransportableOAdherentePermanente : Bool) : Bool :=
  noTransportableOAdherentePermanente

/-- Art. 587 CC: plantas adheridas al suelo son inmuebles salvo en macetas o cajones transportables. -/
def plantaEsInmuebleArt587 (adheridaAlSuelo enMacetaOCajonTransportable : Bool) : Bool :=
  adheridaAlSuelo && !enMacetaOCajonTransportable

/-- Art. 588 CC: inmuebles por destino puestos permanentemente por el dueño para uso, cultivo o
    beneficio de un inmueble. -/
def esInmueblePorDestinoArt588
    (destinoPermanenteUsoCultivoBeneficio puestoPorDuenoInmueble : Bool) : Bool :=
  destinoPermanenteUsoCultivoBeneficio && puestoPorDuenoInmueble

/-- Art. 589 CC: muebles por anticipación para constituir derechos sobre productos o accesorios
    de un inmueble en favor de persona distinta del dueño. -/
def seReputaMueblePorAnticipacionArt589
    (esProductoOAccesorioInmueble derechoEnFavorDeTercero : Bool) : Bool :=
  esProductoOAccesorioInmueble && derechoEnFavorDeTercero

/-- Art. 590 CC: cosas de comodidad u ornato (muebles si removibles fácilmente; inmuebles si
    embutidas formando un mismo cuerpo con las paredes). -/
def ornatoEsMuebleArt590 (embutidoFormandoCuerpoConPared : Bool) : Bool :=
  !embutidoFormandoCuerpoConPared

/-- Art. 591 CC: permanencia de la calidad de inmueble por destino durante separación momentánea
    con ánimo de reposición. -/
def conservaCalidadInmuebleSeparadoArt591
    (separacionMomentanea animoDeVolverAInmueble : Bool) : Bool :=
  separacionMomentanea && animoDeVolverAInmueble

/-- Art. 592 CC: delimitación restrictiva de la expresión "muebles de una casa" al ajuar doméstico. -/
def incluidoEnMueblesDeCasaArt592 (perteneceAlAjuarDomestico : Bool) : Bool :=
  perteneceAlAjuarDomestico

/-- Art. 593 CC: clasificación de bienes muebles en fungibles (incluidas especies monetarias) y
    no fungibles. -/
def esMuebleFungibleArt593 (destruyeConUsoConveniente esEspecieMonetariaEmpleada : Bool) : Bool :=
  destruyeConUsoConveniente || esEspecieMonetariaEmpleada

/-- Art. 596 CC: caracterización de derechos personales o créditos exigibles solo a ciertas personas. -/
def esDerechoPersonalArt596 (exigibleSoloACiertasPersonas : Bool) : Bool :=
  exigibleSoloACiertasPersonas

/-- Art. 597 CC: calificación de derechos y acciones como muebles o inmuebles según la cosa objeto. -/
def derechoOAccionEsInmuebleArt597 (cosaObjetoEsInmueble : Bool) : Bool :=
  cosaObjetoEsInmueble

/-- Art. 598 CC: los hechos que se deben y acciones de ejecución/indemnización de obra son muebles. -/
def hechoDebidoEsMuebleArt598 (esHechoDebido : Bool) : Bool :=
  esHechoDebido

/-- Art. 600 CC: propiedad sobre cosas incorporales (derechos reales y personales). -/
def admitePropiedadIncorporalArt600 (esCosaIncorporal : Bool) : Bool :=
  esCosaIncorporal

/-- Art. 601 CC: propiedad intelectual de los autores sobre producciones del talento o del ingenio. -/
def esPropiedadDeAutorArt601 (produccionTalentoOIngenio : Bool) : Bool :=
  produccionTalentoOIngenio

/-- Art. 602 CC: inapropiabilidad de cosas comunes a todos los hombres como la alta mar. -/
def cosaComunEsApropiableArt602 (esCosaComunNaturaleza : Bool) : Bool :=
  !esCosaComunNaturaleza

/-- Art. 604 CC: bienes nacionales de uso público (calles, plazas, mar, nevados perpetuos y zonas
    a más de `4500` metros de altura) vs bienes fiscales del Estado. -/
def alturaMinimaUsoPublicoMetrosArt604 : Nat := 4500

def clasificarBienNacionalArt604
    (perteneceALaNacion usoPerteneceATodos : Bool) (alturaMetros : Nat) : CategoriaBienNacionalArt604 :=
  if !perteneceALaNacion then .bienParticular
  else if usoPerteneceATodos || alturaMetros > alturaMinimaUsoPublicoMetrosArt604 then .bienNacionalUsoPublico
  else .bienFiscalEstado

/-- Art. 605 CC: tierras dentro de los límites territoriales que carecen de otro dueño pertenecen
    al Estado. -/
def tierraSinDuenoEsDelEstadoArt605 (dentroLimitesTerritoriales tieneOtroDueno : Bool) : Bool :=
  dentroLimitesTerritoriales && !tieneOtroDueno

/-- Art. 606 CC: soberanía exclusiva sobre plataforma continental hasta `200` millas marinas (o
    extensión recomendada en Galápagos); prohíbe actividades sin autorización expresa del Estado. -/
def distanciaBasePlataformaMillasArt606 : Nat := 200

def actividadEnPlataformaPermitidaArt606
    (distanciaMillas : Nat) (enExtensionGalapagos autorizacionExpresaEstado : Bool) : Bool :=
  if distanciaMillas ≤ distanciaBasePlataformaMillasArt606 || enExtensionGalapagos then
    autorizacionExpresaEstado
  else true

/-- Art. 607 CC: dominio del Estado sobre minas/yacimientos y facultad particular de catar y
    labrar conforme a las leyes de minería. -/
def facultadMineraParticularValidaArt607 (cumpleLeyesMineria : Bool) : Bool :=
  cumpleLeyesMineria

/-- Art. 608 CC: puentes, caminos y construcciones particulares en tierra propia conservan carácter
    privado aunque el dueño permita el uso público. -/
def construccionParticularEsBienNacionalArt608
    (aExpensasParticularesEnTierraPropia : Bool) : Bool :=
  !aExpensasParticularesEnTierraPropia

/-- Art. 609 CC: espacios marítimos jurisdiccionales (`200` millas marinas): aguas interiores,
    mar territorial (`12` millas), zona contigua (`24` millas) y ZEE (`188` millas desde el
    mar territorial). -/
def marAdyacenteTotalMillasArt609 : Nat := 200
def marTerritorialMillasArt609 : Nat := 12
def zonaContiguaMillasArt609 : Nat := 24
def zeeExtensionDesdeMarTerritorialMillasArt609 : Nat := 188

def clasificarEspacioMaritimoArt609
    (dentroLineasBase : Bool) (millasDesdeLineasBase : Nat) : EspacioMaritimoArt609 :=
  if dentroLineasBase then .aguasInteriores
  else if millasDesdeLineasBase ≤ marTerritorialMillasArt609 then .marTerritorial
  else if millasDesdeLineasBase ≤ zonaContiguaMillasArt609 then .zonaContigua
  else if millasDesdeLineasBase ≤ marTerritorialMillasArt609 + zeeExtensionDesdeMarTerritorialMillasArt609 then
    .zonaEconomicaExclusiva
  else .altaMar

def estaEnEspacioMaritimoJurisdiccionalArt609 (millasDesdeLineasBase : Nat) : Bool :=
  decide (millasDesdeLineasBase ≤ marAdyacenteTotalMillasArt609)

/-- Art. 610 CC: soberanía exclusiva del Estado ecuatoriano sobre el espacio aéreo sobre su
    territorio y mar territorial. -/
def espacioAereoSoberanoArt610 (sobreTerritorioOMarTerritorial : Bool) : Bool :=
  sobreTerritorioOMarTerritorial

/-- Art. 611 CC: delimitación de playa del mar hasta donde llegan las más altas mareas. -/
def esPlayaDelMarArt611 (banadaHastaMasAltasMareas : Bool) : Bool :=
  banadaHastaMasAltasMareas

/-- Art. 612 CC: carácter de bien nacional de uso público de ríos, lagos naturales y vertientes
    que nacen y mueren dentro de una misma heredad. -/
def aguaEsBienNacionalUsoPublicoArt612
    (cauceOLagoNatural vertienteNaceYMuereEnHeredad : Bool) : Bool :=
  cauceOLagoNatural || vertienteNaceYMuereEnHeredad

/-- Art. 613 CC: dominio del Estado sobre nuevas islas formadas en aguas jurisdiccionales, ríos
    o lagos de dominio público. -/
def nuevaIslaEsDelEstadoArt613 (enAguasJurisdiccionalesORiosLagosPublicos : Bool) : Bool :=
  enAguasJurisdiccionalesORiosLagosPublicos

/-- Art. 614 CC: sujeción del uso y goce particular de bienes nacionales de uso público al Código
    Civil, leyes especiales y ordenanzas. -/
def usoBienPublicoLicitoArt614 (objetoLicito cumpleNormativaYOrdenanzas : Bool) : Bool :=
  objetoLicito && cumpleNormativaYOrdenanzas

/-- Art. 615 CC: prohibición de construir obra alguna en lugares de propiedad nacional sin permiso
    especial de autoridad competente. -/
def construccionEnLugarNacionalPermitidaArt615 (permisoEspecialAutoridad : Bool) : Bool :=
  permisoEspecialAutoridad

/-- Art. 616 CC: prohibición de que elementos constructivos ocupen espacio alguno de vías o
    lugares de propiedad nacional (aplicable al reconstruirse). -/
def salienteEnViaPublicaPermitidoArt616
    (ocupaEspacioNacional edificioNuevoOReconstruido : Bool) : Bool :=
  !ocupaEspacioNacional || !edificioNuevoOReconstruido

/-- Art. 617 CC: obligación de observar ordenanzas y reglamentos municipales en edificios a los
    costados de calles o plazas. -/
def edificioCostadoCalleValidoArt617 (cumpleOrdenanzasMunicipales : Bool) : Bool :=
  cumpleOrdenanzasMunicipales

/-- Art. 618 CC: uso y goce precario sobre obras autorizadas en sitio nacional y restitución por
    abandono o fin de plazo, salvo concesión expresa del suelo. -/
def restituyeObraYSueloAlEstadoArt618
    (abandonadaOPlazoTerminado propiedadSueloConcedidaExpresamente : Bool) : Bool :=
  abandonadaOPlazoTerminado && !propiedadSueloConcedidaExpresamente

/-- Art. 619 CC: prohibición de extraer canales de los ríos salvo con arreglo a leyes u ordenanzas. -/
def extraccionCanalRioPermitidaArt619 (conformeLeyesUOrdenanzas : Bool) : Bool :=
  conformeLeyesUOrdenanzas

/-- Art. 620 CC: prohibición a naves de tocar playa fuera de puertos designados salvo peligro
    inminente o necesidad semejante; libre acceso y socorro a náufragos. -/
def acercamientoPlayaPermitidoArt620 (puertoDesignado peligroInminenteNaufragio : Bool) : Bool :=
  puertoDesignado || peligroInminenteNaufragio

/-- Art. 621 CC: subsistencia de derechos adquiridos por particulares en ríos, lagos e islas
    conforme a la Ley de Aguas. -/
def subsisteDerechoParticularAguasArt621 (conformeLeyDeAguas : Bool) : Bool :=
  conformeLeyDeAguas

/-- Art. 622 CC: requisitos de la ocupación para adquirir el dominio de cosas sin dueño. -/
def adquierePorOcupacionArt622
    (sinDueno prohibidaPorLeyODerechoInternacional : Bool) : Bool :=
  sinDueno && !prohibidaPorLeyODerechoInternacional

/-- Art. 624 CC: clasificación de animales y retorno de los domesticados a bravíos cuando pierden
    la costumbre de volver al amparo humano. -/
def claseActualAnimalDomesticadoArt624 (conservaCostumbreVolver : Bool) : ClaseAnimalOcupacionArt624 :=
  if conservaCostumbreVolver then .domestico else .bravioOSalvaje

/-- Art. 625 CC: reglas de caza en tierras propias o ajenas según cercamiento, cultivo, permiso
    o prohibición expresa notificada. -/
def cazaLicitaEnPredioArt625
    (tierraPropia permisoDueno tierraCercadaOCultivada prohibicionExpresaNotificada : Bool) : Bool :=
  tierraPropia || permisoDueno || (!tierraCercadaOCultivada && !prohibicionExpresaNotificada)

/-- Art. 626 CC: adjudicación al dueño del predio e indemnización cuando alguien caza sin permiso
    debido en tierras ajenas. -/
def duenoAdquiereCazaIlicitaArt626 (cazaEnTierraAjenaSinPermisoDebida : Bool) : Bool :=
  cazaEnTierraAjenaSinPermisoDebida

/-- Art. 627 CC: pesca libre en mares, ríos y lagos públicos; reserva del mar territorial a
    ecuatorianos y extranjeros domiciliados. -/
def pescaPermitidaArt627 (enMarTerritorial esEcuatorianoOExtranjeroDomiciliado : Bool) : Bool :=
  !enMarTerritorial || esEcuatorianoOExtranjeroDomiciliado

/-- Art. 628 CC: uso lícito de playas por pescadores sin invadir edificios ni estorbar a otros. -/
def usoPlayaPescadoresPermitidoArt628
    (usaConstruccionAjenaSinPermiso embarazaOtrosPescadores : Bool) : Bool :=
  !usaConstruccionAjenaSinPermiso && !embarazaOtrosPescadores

/-- Art. 629 CC: uso de tierras contiguas por pescadores hasta `8` metros de la playa sin tocar
    edificios, cercas ni plantíos. -/
def franjaPescaContiguaPlayaMetrosArt629 : Nat := 8

def usoTierraContiguaPescadorPermitidoArt629
    (distanciaPlayaMetros : Nat) (tocaEdificioCercaOPlantio : Bool) : Bool :=
  decide (distanciaPlayaMetros ≤ franjaPescaContiguaPlayaMetrosArt629) && !tocaEdificioCercaOPlantio

/-- Art. 630 CC: prohibición a dueños de cerrar o edificar dentro de los `8` metros contiguos
    a la playa sin dejar espacios suficientes para la pesca. -/
def construccionDuenoEnFranjaPermitidaArt630
    (distanciaPlayaMetros : Nat) (dejaEspaciosSuficientesPesca : Bool) : Bool :=
  if distanciaPlayaMetros ≤ franjaPescaContiguaPlayaMetrosArt629 then dejaEspaciosSuficientesPesca
  else true

/-- Art. 631 CC: prohibición a pescadores fluviales/lacustres de usar edificios, terrenos
    cultivados ribereños o atravesar cercas. -/
def pescaRiberaRioLagoPermitidaArt631
    (usaEdificioOTerrenoCultivado atraviesaCerca : Bool) : Bool :=
  !usaEdificioOTerrenoCultivado && !atraviesaCerca

/-- Art. 632 CC: extensión de la sanción del Art. 626 a la pesca en propiedad ajena. -/
def duenoAdquierePescaAjenaArt632 (pescaEnPropiedadAjenaSinPermiso : Bool) : Bool :=
  pescaEnPropiedadAjenaSinPermiso

/-- Art. 633 CC: aprehensión de animal bravío por herida grave seguida de persecución o caída
    en trampas/redes lícitas, salvo entrada a tierra ajena vedada. -/
def cazadorAdquiereAnimalArt633
    (heridoGraveYPerseguidoOEnRedLicita entroTierraAjenaVedada : Bool) : Bool :=
  heridoGraveYPerseguidoOEnRedLicita && !entroTierraAjenaVedada

/-- Art. 634 CC: prohibición de perseguir animal bravío ya perseguido por otro cazador/pescador
    sin su consentimiento. -/
def primerCazadorReclamaAnimalArt634
    (yaPerseguidoPorPrimero sinConsentimientoPrimero : Bool) : Bool :=
  yaPerseguidoPorPrimero && sinConsentimientoPrimero

/-- Art. 635 CC: ocupación por terceros de animales bravíos fugados de encierros, salvo que el
    dueño vaya en seguimiento teniéndolos a la vista y cumpliendo el Art. 625. -/
def terceroPuedeOcuparAnimalFugadoArt635
    (recobroLibertadNatural duenoPersigueALaVista cumpleArt625 : Bool) : Bool :=
  recobroLibertadNatural && !duenoPersigueALaVista && cumpleArt625

/-- Art. 636 CC: persecución de abejas fugitivas permitida al dueño en tierras no cercadas ni
    cultivadas. -/
def duenoPuedePerseguirAbejasFugitivasArt636 (tierraCercadaOCultivada : Bool) : Bool :=
  !tierraCercadaOCultivada

/-- Art. 637 CC: ocupación legítima de palomas que cambian de palomar sin industria de atracción. -/
def ocupacionPalomasLegitimaArt637 (usoIndustriaAtraccion : Bool) : Bool :=
  !usoIndustriaAtraccion

/-- Art. 638 CC: cumplimiento de leyes especiales sobre lugares, temporadas, armas y métodos de
    caza y pesca. -/
def cazaOPescaConformeLeyEspecialArt638
    (lugarYTemporadaPermitidos armaYProcedimientoPermitidos : Bool) : Bool :=
  lugarYTemporadaPermitidos && armaYProcedimientoPermitidos

/-- Art. 639 CC: conservación del dominio sobre animales domésticos fugitivos aun en tierras
    ajenas, salvo ordenanza en contrario. -/
def conservaDominioDomesticoFugitivoArt639 (esDomestico ordenanzaEnContrario : Bool) : Bool :=
  esDomestico && !ordenanzaEnContrario

/-- Art. 640 CC: adquisición por invención o hallazgo de cosa inanimada sin dueño o abandonada,
    excluyendo cosas arrojadas al mar para alijar la nave. -/
def adquierePorHallazgoArt640
    (cosaInanimadaSinDuenoOAbandonada arrojadaAlMarParaAlijar : Bool) : Bool :=
  cosaInanimadaSinDuenoOAbandonada && !arrojadaAlMarParaAlijar

/-- Art. 641 CC: requisitos definitorios del tesoro (efectos preciosos elaborados, largo tiempo
    sepultados sin memoria ni indicio de dueño). -/
def esTesoroLegalArt641
    (efectosPreciososElaborados largoTiempoOcultos sinMemoriaNiIndicioDueno : Bool) : Bool :=
  efectosPreciososElaborados && largoTiempoOcultos && sinMemoriaNiIndicioDueno

/-- Art. 642 CC: división del tesoro en partes iguales (`1/2`) entre dueño del terreno y
    descubridor si es fortuito o buscado con permiso; de lo contrario íntegro para el dueño. -/
def divisorMitadTesoroArt642 : Nat := 2

def porcionDescubridorTesoroCentavosArt642
    (valorTesoroCentavos : CentavosUSD)
    (enTerrenoPropio descubrimientoFortuito buscadoConPermiso : Bool) : CentavosUSD :=
  if enTerrenoPropio then valorTesoroCentavos
  else if descubrimientoFortuito || buscadoConPermiso then ⟨valorTesoroCentavos.valor / divisorMitadTesoroArt642⟩
  else ⟨0⟩

/-- Art. 643 CC: obligación del dueño de permitir excavación para extraer dinero o alhajas
    propios señalando paraje y otorgando seguridad competente. -/
def debePermitirExcavacionArt643
    (senalaParaje daSeguridadPruebaYPerjuicios : Bool) : Bool :=
  senalaParaje && daSeguridadPruebaYPerjuicios

/-- Art. 644 CC: exclusión de indemnización de perjuicios al dueño que acepta su mitad del tesoro
    hallado sin prueba de dominio del denunciador. -/
def duenoCobraPerjuiciosHallazgoArt644 (proboDerechoBuscador renunciaPorcionTesoro : Bool) : Bool :=
  proboDerechoBuscador || renunciaPorcionTesoro

/-- Art. 645 CC: publicidad de especie mueble perdida: periódico y carteles en al menos `3`
    parajes frecuentados hasta por `3` veces con `8` días de intervalo. -/
def minParajesCartelesPerdidaArt645 : Nat := 3
def numeroAvisosPerdidaArt645 : Nat := 3
def diasEntreAvisosPerdidaArt645 : Dias := ⟨8⟩

def publicidadEspeciePerdidaValidaArt645
    (parajesCarteles avisosDados : Nat) (diasIntervalo : Dias) : Bool :=
  decide (parajesCarteles ≥ minParajesCartelesPerdidaArt645) &&
  decide (avisosDados ≥ numeroAvisosPerdidaArt645) &&
  decide (diasIntervalo.valor ≥ diasEntreAvisosPerdidaArt645.valor)

/-- Art. 646 CC: transcurrido `1` año desde el último aviso sin dueño, subasta y reparto por
    mitades (`1/2`) entre hallador e institución legal. -/
def plazoReclamoEspeciePerdidaAniosArt646 : Anios := ⟨1⟩
def divisorMitadRemanenteArt646 : Nat := 2

def remanenteHalladorSubastaCentavosArt646
    (aniosDesdeUltimoAviso : Anios) (productoNetoCentavos : CentavosUSD) : CentavosUSD :=
  if aniosDesdeUltimoAviso.valor ≥ plazoReclamoEspeciePerdidaAniosArt646.valor then
    ⟨productoNetoCentavos.valor / divisorMitadRemanenteArt646⟩
  else ⟨0⟩

/-- Art. 647 CC: pérdida de porción y sujeción a perjuicios/pena por omitir diligencias de hallazgo. -/
def pierdePorcionPorOmisionArt647 (omitioDiligenciasLegales : Bool) : Bool :=
  omitioDiligenciasLegales

/-- Art. 648 CC: restitución antes de subasta pagando expensas y premio de salvamento o
    recompensa ofrecida a elección del denunciador. -/
def premioDenunciadorAntesSubastaArt648
    (premioSalvamento recompensaOfrecida : CentavosUSD) (eligeRecompensa : Bool) : CentavosUSD :=
  if eligeRecompensa then recompensaOfrecida else premioSalvamento

/-- Art. 649 CC: pérdida irrevocable para el dueño una vez subastada la especie perdida. -/
def especieIrrevocablementePerdidaArt649 (subastadaPublicamente : Bool) : Bool :=
  subastadaPublicamente

/-- Art. 650 CC: subasta anticipada de especie corruptible o dispendiosa y derecho del dueño al
    precio dentro de `1` año desde el último aviso. -/
def plazoReclamoPrecioAnticipadoAniosArt650 : Anios := ⟨1⟩

def duenoRecuperaPrecioAnticipadoArt650
    (corruptibleOCustodiaDispendiosa : Bool) (aniosDesdeUltimoAviso : Anios) : Bool :=
  corruptibleOCustodiaDispendiosa &&
  decide (aniosDesdeUltimoAviso.valor < plazoReclamoPrecioAnticipadoAniosArt650.valor)

/-- Art. 651 CC: deber de denunciar y asegurar especies naufragadas, sancionando su apropiación. -/
def cumpleDeberNaufragioArt651
    (denuncioAutoridad aseguroParaRestituir seApropioEspecies : Bool) : Bool :=
  denuncioAutoridad && aseguroParaRestituir && !seApropioEspecies

/-- Art. 652 CC: restitución de especies naufragadas salvadas previo pago de expensas y
    gratificación de salvamento. -/
def procedeRestitucionNaufragioArt652 (pagoExpensas pagoGratificacion : Bool) : Bool :=
  pagoExpensas && pagoGratificacion

/-- Art. 653 CC: `3` avisos por periódicos y carteles mediando `3` meses entre avisos cuando no
    aparecen interesados en especies naufragadas. -/
def numeroAvisosNaufragioArt653 : Nat := 3
def mesesEntreAvisosNaufragioArt653 : Meses := ⟨3⟩

def avisosNaufragioValidosArt653 (avisosDados : Nat) (mesesIntervalo : Meses) : Bool :=
  decide (avisosDados ≥ numeroAvisosNaufragioArt653) &&
  decide (mesesIntervalo.valor ≥ mesesEntreAvisosNaufragioArt653.valor)

/-- Art. 654 CC: tope de gratificación de salvamento en la mitad (`1/2`) del valor de especies,
    y gratuidad (solo expensas) cuando el salvamento ocurre bajo dirección de autoridad pública. -/
def divisorTopeGratificacionNaufragioArt654 : Nat := 2

def gratificacionSalvamentoValidaArt654
    (bajoDireccionAutoridadPublica : Bool)
    (valorEspeciesCentavos gratificacionCentavos : CentavosUSD) : Bool :=
  if bajoDireccionAutoridadPublica then decide (gratificacionCentavos.valor == 0)
  else decide (gratificacionCentavos.valor ≤ valorEspeciesCentavos.valor / divisorTopeGratificacionNaufragioArt654)

/-- Art. 655 CC: prevalencia de tratados internacionales y reglamentos fiscales en naufragios. -/
def aplicaTratadoOReglamentoFiscalArt655 (existeTratadoOReglamentoAplicable : Bool) : Bool :=
  existeTratadoOReglamentoAplicable

/-- Art. 656 CC: adquisición estatal de propiedades tomadas en guerra de nación a nación. -/
def estadoAdquierePresaGuerraArt656 (tomadaEnGuerraEntreNaciones : Bool) : Bool :=
  tomadaEnGuerraEntreNaciones

/-- Art. 657 CC: ineficacia traslativa de presas de bandidos, piratas o insurgentes y restitución
    mediante premio de salvamento al represador. -/
def presaIlegalTransfiereDominioArt657 (hechaPorBandidosPiratasOInsurgentes : Bool) : Bool :=
  !hechaPorBandidosPiratasOInsurgentes

/-- Art. 658 CC: consolidación de derechos de represadores tras `1` año desde último aviso sin
    reclamo del dueño. -/
def plazoReclamoPresaRepresadaAniosArt658 : Anios := ⟨1⟩

def represadorAdquiereDerechosGuerraArt658
    (duenoReclamo : Bool) (aniosDesdeUltimoAviso : Anios) : Bool :=
  !duenoReclamo && decide (aniosDesdeUltimoAviso.valor ≥ plazoReclamoPresaRepresadaAniosArt658.valor)

/-- Art. 660 CC: caracterización de los frutos naturales (dados por la naturaleza con o sin
    industria humana). -/
def esFrutoNaturalArt660 (producidoPorNaturaleza : Bool) : Bool :=
  producidoPorNaturaleza

/-- Art. 662 CC: atribución de frutos naturales al dueño de la cosa, salvo derechos constituidos
    en favor del poseedor de buena fe, usufructuario o arrendatario. -/
def frutoNaturalPerteneceADuenoArt662
    (derechoPoseedorBFUsufructuarioOArrendatario : Bool) : Bool :=
  !derechoPoseedorBFUsufructuarioOArrendatario

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque06 (110/110 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-554", categoria := .regla_determinista, resumen := "Cálculo de la décima sobre frutos realizados previas expensas y cargas.", funcionesAsociadas := ["divisorDecimaArt554", "decimaNetaFrutosRealizadosArt554"] }
  , { unidadId := "art-555", categoria := .regla_determinista, resumen := "Sujeción de frutos pendientes al inicio o fin de tutela a reglas de usufructo.", funcionesAsociadas := ["aplicaReglasUsufructoFrutosPendientesArt555"] }
  , { unidadId := "art-556", categoria := .regla_derrotable, resumen := "Exclusión de materias que no renacen salvo canteras y minas.", funcionesAsociadas := ["productoComputaParaDecimaArt556"] }
  , { unidadId := "art-557", categoria := .regla_determinista, resumen := "Exclusión de la décima para curadores de bienes y curadores especiales.", funcionesAsociadas := ["tieneDerechoADecimaCuradorArt557"] }
  , { unidadId := "art-558", categoria := .regla_derrotable, resumen := "Causales de remoción y sustitución por asociación para familia cercana.", funcionesAsociadas := ["CausalRemocionGuardadorArt558", "MedidaRemocionArt558", "medidaPorCausalRemocionArt558"] }
  , { unidadId := "art-559", categoria := .regla_derrotable, resumen := "Presunción iuris tantum de descuido habitual por deterioro o baja de frutos.", funcionesAsociadas := ["procedeRemocionPorPresuncionDescuidoArt559"] }
  , { unidadId := "art-560", categoria := .regla_determinista, resumen := "Remoción extensiva a otras guardas por fraude o culpa grave.", funcionesAsociadas := ["remocionExtensivaOtrasGuardasArt560"] }
  , { unidadId := "art-561", categoria := .regla_determinista, resumen := "Acción de oficio o pública y audiencia obligatoria de parientes en remoción.", funcionesAsociadas := ["tramiteRemocionValidoArt561"] }
  , { unidadId := "art-562", categoria := .regla_determinista, resumen := "Regla de exclusión o agregación del guardador interino durante remoción.", funcionesAsociadas := ["interinoExcluyePropietarioArt562"] }
  , { unidadId := "art-563", categoria := .regla_determinista, resumen := "Indemnización integral al pupilo y responsabilidad penal tras remoción.", funcionesAsociadas := ["generaIndemnizacionYAccionPenalArt563"] }
  , { unidadId := "art-564", categoria := .definicion, resumen := "Definición legal de persona jurídica y especies corporación y fundación.", funcionesAsociadas := ["EspeciePersonaJuridicaArt564"] }
  , { unidadId := "art-565", categoria := .regla_determinista, resumen := "Exigencia de creación legal o aprobación ejecutiva para personalidad jurídica.", funcionesAsociadas := ["tienePersonalidadJuridicaArt565"] }
  , { unidadId := "art-566", categoria := .regla_determinista, resumen := "Exclusión de sociedades industriales y entidades de derecho público.", funcionesAsociadas := ["aplicaTituloPersonasJuridicasArt566"] }
  , { unidadId := "art-567", categoria := .no_operativa, resumen := "Norma declarada inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-568", categoria := .regla_determinista, resumen := "Separación patrimonial corporativa y solidaridad sin existencia legal.", funcionesAsociadas := ["ResponsabilidadMiembroCorpArt568", "responsabilidadMiembroCorporacionArt568"] }
  , { unidadId := "art-569", categoria := .regla_derrotable, resumen := "Quórum de sala y voluntad mayoritaria de la corporación salvo estatutos.", funcionesAsociadas := ["hayQuorumYDecisionSalaArt569"] }
  , { unidadId := "art-570", categoria := .regla_determinista, resumen := "Representación de corporaciones por ley, ordenanzas o acuerdo.", funcionesAsociadas := ["representanteCorporacionValidoArt570"] }
  , { unidadId := "art-571", categoria := .regla_determinista, resumen := "Límites del mandato representativo frente a la corporación y terceros.", funcionesAsociadas := ["actoObligaACorporacionArt571"] }
  , { unidadId := "art-572", categoria := .regla_determinista, resumen := "Fuerza obligatoria interna de los estatutos corporativos.", funcionesAsociadas := ["estatutoObligatorioParaMiembroArt572"] }
  , { unidadId := "art-573", categoria := .regla_determinista, resumen := "Derecho de policía correccional de la corporación conforme a estatutos.", funcionesAsociadas := ["potestadCorreccionalValidaArt573"] }
  , { unidadId := "art-574", categoria := .regla_determinista, resumen := "Sanción estatutaria y común por estafa y defraudación de fondos.", funcionesAsociadas := ["procedeSancionDefraudacionArt574"] }
  , { unidadId := "art-575", categoria := .regla_determinista, resumen := "Conservación indefinida de bienes raíces por corporaciones.", funcionesAsociadas := ["puedeConservarRaicesIndefinidamenteArt575"] }
  , { unidadId := "art-576", categoria := .regla_determinista, resumen := "Acción de acreedores sobre el patrimonio de la corporación.", funcionesAsociadas := ["acreedorTieneAccionSobreBienesCorpArt576"] }
  , { unidadId := "art-577", categoria := .no_operativa, resumen := "Norma declarada inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-578", categoria := .regla_determinista, resumen := "Integración o renovación por autoridad legitimadora ante falta de miembros.", funcionesAsociadas := ["autoridadIntegraCorporacionArt578"] }
  , { unidadId := "art-579", categoria := .regla_determinista, resumen := "Destino estatutario o estatal de bienes tras disolución corporativa.", funcionesAsociadas := ["bienesDisolucionPasanAlEstadoArt579"] }
  , { unidadId := "art-580", categoria := .regla_determinista, resumen := "Estatutos del fundador y supletoriedad presidencial en fundaciones.", funcionesAsociadas := ["supleEstatutosPresidenteArt580"] }
  , { unidadId := "art-581", categoria := .regla_determinista, resumen := "Extensión de reglas corporativas a las fundaciones de beneficencia.", funcionesAsociadas := ["aplicaRegimenCorporacionesAFundacionArt581"] }
  , { unidadId := "art-582", categoria := .regla_determinista, resumen := "Extinción de fundaciones por destrucción de bienes de manutención.", funcionesAsociadas := ["fundacionPerecePorDestruccionArt582"] }
  , { unidadId := "art-583", categoria := .definicion, resumen := "Clasificación fundamental de los bienes en cosas corporales e incorporales.", funcionesAsociadas := ["ClaseBienArt583"] }
  , { unidadId := "art-584", categoria := .definicion, resumen := "División de las cosas corporales en muebles e inmuebles.", funcionesAsociadas := ["NaturalezaCorporalArt584"] }
  , { unidadId := "art-585", categoria := .regla_derrotable, resumen := "Definición de muebles, semovientes y excepción de inmuebles por destino.", funcionesAsociadas := ["esBienMuebleArt585"] }
  , { unidadId := "art-586", categoria := .definicion, resumen := "Definición de bienes inmuebles, fincas, predios o bienes raíces.", funcionesAsociadas := ["esInmueblePorNaturalezaOAdherenciaArt586"] }
  , { unidadId := "art-587", categoria := .regla_derrotable, resumen := "Inmuebles por adherencia respecto de plantas salvo en macetas transportables.", funcionesAsociadas := ["plantaEsInmuebleArt587"] }
  , { unidadId := "art-588", categoria := .regla_determinista, resumen := "Inmuebles por destino permanente al uso, cultivo y beneficio de un predio.", funcionesAsociadas := ["esInmueblePorDestinoArt588"] }
  , { unidadId := "art-589", categoria := .regla_determinista, resumen := "Muebles por anticipación sobre productos y accesorios de inmuebles.", funcionesAsociadas := ["seReputaMueblePorAnticipacionArt589"] }
  , { unidadId := "art-590", categoria := .regla_determinista, resumen := "Distinción entre ornato mueble removible y ornato embutido en paredes.", funcionesAsociadas := ["ornatoEsMuebleArt590"] }
  , { unidadId := "art-591", categoria := .regla_determinista, resumen := "Separación momentánea de inmuebles por destino con ánimo de reposición.", funcionesAsociadas := ["conservaCalidadInmuebleSeparadoArt591"] }
  , { unidadId := "art-592", categoria := .regla_determinista, resumen := "Alcance de bienes muebles frente a muebles de una casa (ajuar).", funcionesAsociadas := ["incluidoEnMueblesDeCasaArt592"] }
  , { unidadId := "art-593", categoria := .definicion, resumen := "División de muebles en fungibles y no fungibles incluyendo dinero.", funcionesAsociadas := ["esMuebleFungibleArt593"] }
  , { unidadId := "art-594", categoria := .definicion, resumen := "División de cosas incorporales en derechos reales y derechos personales.", funcionesAsociadas := ["ClaseDerechoIncorporalArt594"] }
  , { unidadId := "art-595", categoria := .definicion, resumen := "Definición y catálogo de derechos reales y acciones reales.", funcionesAsociadas := ["TipoDerechoRealArt595"] }
  , { unidadId := "art-596", categoria := .definicion, resumen := "Definición de derechos personales o créditos y acciones personales.", funcionesAsociadas := ["esDerechoPersonalArt596"] }
  , { unidadId := "art-597", categoria := .regla_determinista, resumen := "Calificación mueble o inmueble de derechos y acciones según su objeto.", funcionesAsociadas := ["derechoOAccionEsInmuebleArt597"] }
  , { unidadId := "art-598", categoria := .regla_determinista, resumen := "Calificación legal de los hechos que se deben como bienes muebles.", funcionesAsociadas := ["hechoDebidoEsMuebleArt598"] }
  , { unidadId := "art-599", categoria := .definicion, resumen := "Definición del dominio o propiedad y de la mera o nuda propiedad.", funcionesAsociadas := ["TipoPropiedadArt599"] }
  , { unidadId := "art-600", categoria := .regla_determinista, resumen := "Reconocimiento de propiedad sobre las cosas incorporales.", funcionesAsociadas := ["admitePropiedadIncorporalArt600"] }
  , { unidadId := "art-601", categoria := .regla_determinista, resumen := "Propiedad de autores sobre producciones del talento o del ingenio.", funcionesAsociadas := ["esPropiedadDeAutorArt601"] }
  , { unidadId := "art-602", categoria := .regla_determinista, resumen := "Inapropiabilidad de cosas comunes a todos los hombres como la alta mar.", funcionesAsociadas := ["cosaComunEsApropiableArt602"] }
  , { unidadId := "art-603", categoria := .definicion, resumen := "Enumeración taxativa de los modos de adquirir el dominio.", funcionesAsociadas := ["ModoAdquirirDominioArt603"] }
  , { unidadId := "art-604", categoria := .regla_determinista, resumen := "Bienes nacionales de uso público (>4500 m, vías, playas) y bienes fiscales.", funcionesAsociadas := ["alturaMinimaUsoPublicoMetrosArt604", "CategoriaBienNacionalArt604", "clasificarBienNacionalArt604"] }
  , { unidadId := "art-605", categoria := .regla_determinista, resumen := "Dominio estatal sobre tierras situadas dentro del territorio sin otro dueño.", funcionesAsociadas := ["tierraSinDuenoEsDelEstadoArt605"] }
  , { unidadId := "art-606", categoria := .regla_determinista, resumen := "Plataforma continental hasta 200 millas y exclusividad estatal de explotación.", funcionesAsociadas := ["distanciaBasePlataformaMillasArt606", "actividadEnPlataformaPermitidaArt606"] }
  , { unidadId := "art-607", categoria := .regla_determinista, resumen := "Dominio estatal sobre minas y facultad minera conforme a ley especial.", funcionesAsociadas := ["facultadMineraParticularValidaArt607"] }
  , { unidadId := "art-608", categoria := .regla_determinista, resumen := "Carácter privado de caminos y obras particulares pese a permiso de uso público.", funcionesAsociadas := ["construccionParticularEsBienNacionalArt608"] }
  , { unidadId := "art-609", categoria := .regla_determinista, resumen := "Espacios marítimos: 12 millas territorial, 24 contigua, 188 ZEE y 200 totales.", funcionesAsociadas := ["EspacioMaritimoArt609", "marAdyacenteTotalMillasArt609", "marTerritorialMillasArt609", "zonaContiguaMillasArt609", "zeeExtensionDesdeMarTerritorialMillasArt609", "clasificarEspacioMaritimoArt609", "estaEnEspacioMaritimoJurisdiccionalArt609"] }
  , { unidadId := "art-610", categoria := .regla_determinista, resumen := "Soberanía exclusiva sobre el espacio aéreo territorial y marítimo.", funcionesAsociadas := ["espacioAereoSoberanoArt610"] }
  , { unidadId := "art-611", categoria := .definicion, resumen := "Definición legal de playa del mar hasta las más altas mareas.", funcionesAsociadas := ["esPlayaDelMarArt611"] }
  , { unidadId := "art-612", categoria := .regla_determinista, resumen := "Ríos, lagos naturales y vertientes como bienes nacionales de uso público.", funcionesAsociadas := ["aguaEsBienNacionalUsoPublicoArt612"] }
  , { unidadId := "art-613", categoria := .regla_determinista, resumen := "Dominio estatal de nuevas islas en aguas jurisdiccionales, ríos o lagos.", funcionesAsociadas := ["nuevaIslaEsDelEstadoArt613"] }
  , { unidadId := "art-614", categoria := .regla_determinista, resumen := "Sujeción del uso de bienes públicos al Código, leyes y ordenanzas.", funcionesAsociadas := ["usoBienPublicoLicitoArt614"] }
  , { unidadId := "art-615", categoria := .regla_determinista, resumen := "Exigencia de permiso especial para construir en sitios de propiedad nacional.", funcionesAsociadas := ["construccionEnLugarNacionalPermitidaArt615"] }
  , { unidadId := "art-616", categoria := .regla_determinista, resumen := "Prohibición de ocupación de superficie de vías públicas por salientes.", funcionesAsociadas := ["salienteEnViaPublicaPermitidoArt616"] }
  , { unidadId := "art-617", categoria := .regla_determinista, resumen := "Observancia de ordenanzas municipales en construcciones frente a vías.", funcionesAsociadas := ["edificioCostadoCalleValidoArt617"] }
  , { unidadId := "art-618", categoria := .regla_derrotable, resumen := "Uso y goce sobre obras en suelo nacional y restitución salvo concesión.", funcionesAsociadas := ["restituyeObraYSueloAlEstadoArt618"] }
  , { unidadId := "art-619", categoria := .regla_determinista, resumen := "Sujeción a leyes y ordenanzas para sacar canales de los ríos.", funcionesAsociadas := ["extraccionCanalRioPermitidaArt619"] }
  , { unidadId := "art-620", categoria := .regla_derrotable, resumen := "Prohibición de tocar playas fuera de puertos salvo peligro y socorro a náufragos.", funcionesAsociadas := ["acercamientoPlayaPermitidoArt620"] }
  , { unidadId := "art-621", categoria := .regla_derrotable, resumen := "Subsistencia de derechos adquiridos de particulares conforme a Ley de Aguas.", funcionesAsociadas := ["subsisteDerechoParticularAguasArt621"] }
  , { unidadId := "art-622", categoria := .regla_determinista, resumen := "Adquisición por ocupación de cosas sin dueño no prohibida por ley o DI.", funcionesAsociadas := ["adquierePorOcupacionArt622"] }
  , { unidadId := "art-623", categoria := .definicion, resumen := "Caza y pesca como especies de ocupación sobre animales bravíos.", funcionesAsociadas := ["EspecieOcupacionAnimalArt623"] }
  , { unidadId := "art-624", categoria := .definicion, resumen := "Clasificación de animales bravíos, domésticos y domesticados.", funcionesAsociadas := ["ClaseAnimalOcupacionArt624", "claseActualAnimalDomesticadoArt624"] }
  , { unidadId := "art-625", categoria := .regla_derrotable, resumen := "Licitud de caza en tierras propias o ajenas no cercadas ni vedadas.", funcionesAsociadas := ["cazaLicitaEnPredioArt625"] }
  , { unidadId := "art-626", categoria := .regla_determinista, resumen := "Adjudicación al dueño e indemnización por caza ilícita en tierra ajena.", funcionesAsociadas := ["duenoAdquiereCazaIlicitaArt626"] }
  , { unidadId := "art-627", categoria := .regla_derrotable, resumen := "Pesca libre y reserva del mar territorial a ecuatorianos y domiciliados.", funcionesAsociadas := ["pescaPermitidaArt627"] }
  , { unidadId := "art-628", categoria := .regla_determinista, resumen := "Uso lícito de playas para faenas de pesca sin afectar obras ni terceros.", funcionesAsociadas := ["usoPlayaPescadoresPermitidoArt628"] }
  , { unidadId := "art-629", categoria := .regla_determinista, resumen := "Uso de franja contigua de 8 metros de playa para faenas de pesca.", funcionesAsociadas := ["franjaPescaContiguaPlayaMetrosArt629", "usoTierraContiguaPescadorPermitidoArt629"] }
  , { unidadId := "art-630", categoria := .regla_derrotable, resumen := "Obligación de propietarios de dejar espacios en franja de 8 metros.", funcionesAsociadas := ["construccionDuenoEnFranjaPermitidaArt630"] }
  , { unidadId := "art-631", categoria := .regla_determinista, resumen := "Prohibición de usar edificios, cultivos o atravesar cercas en pesca fluvial.", funcionesAsociadas := ["pescaRiberaRioLagoPermitidaArt631"] }
  , { unidadId := "art-632", categoria := .regla_determinista, resumen := "Extensión de sanción de caza ilícita a pesca en propiedad ajena.", funcionesAsociadas := ["duenoAdquierePescaAjenaArt632"] }
  , { unidadId := "art-633", categoria := .regla_derrotable, resumen := "Momento de aprehensión por herida grave o trampa salvo predio vedado.", funcionesAsociadas := ["cazadorAdquiereAnimalArt633"] }
  , { unidadId := "art-634", categoria := .regla_determinista, resumen := "Derecho de reclamo frente a persecución por segundo cazador sin permiso.", funcionesAsociadas := ["primerCazadorReclamaAnimalArt634"] }
  , { unidadId := "art-635", categoria := .regla_derrotable, resumen := "Ocupación de animales bravíos fugados salvo seguimiento a la vista.", funcionesAsociadas := ["terceroPuedeOcuparAnimalFugadoArt635"] }
  , { unidadId := "art-636", categoria := .regla_derrotable, resumen := "Régimen de persecución y ocupación de abejas fugitivas en predios ajenos.", funcionesAsociadas := ["duenoPuedePerseguirAbejasFugitivasArt636"] }
  , { unidadId := "art-637", categoria := .regla_derrotable, resumen := "Ocupación de palomas que cambian de palomar sin industria de atracción.", funcionesAsociadas := ["ocupacionPalomasLegitimaArt637"] }
  , { unidadId := "art-638", categoria := .regla_determinista, resumen := "Sujeción de caza y pesca a disposiciones especiales de veda y armas.", funcionesAsociadas := ["cazaOPescaConformeLeyEspecialArt638"] }
  , { unidadId := "art-639", categoria := .regla_derrotable, resumen := "Conservación de dominio sobre animales domésticos fugitivos salvo ordenanza.", funcionesAsociadas := ["conservaDominioDomesticoFugitivoArt639"] }
  , { unidadId := "art-640", categoria := .regla_derrotable, resumen := "Invención o hallazgo y exclusión de cosas arrojadas al mar para alijar.", funcionesAsociadas := ["adquierePorHallazgoArt640"] }
  , { unidadId := "art-641", categoria := .definicion, resumen := "Definición legal del descubrimiento de tesoro.", funcionesAsociadas := ["esTesoroLegalArt641"] }
  , { unidadId := "art-642", categoria := .regla_determinista, resumen := "División por partes iguales (1/2) del tesoro fortuito o con permiso.", funcionesAsociadas := ["divisorMitadTesoroArt642", "porcionDescubridorTesoroCentavosArt642"] }
  , { unidadId := "art-643", categoria := .regla_determinista, resumen := "Permiso forzoso para excavar alhajas propias con caución suficiente.", funcionesAsociadas := ["debePermitirExcavacionArt643"] }
  , { unidadId := "art-644", categoria := .regla_determinista, resumen := "Efectos de no probar derecho tras excavación y renuncia a porción.", funcionesAsociadas := ["duenoCobraPerjuiciosHallazgoArt644"] }
  , { unidadId := "art-645", categoria := .regla_determinista, resumen := "Entrega y 3 avisos de especie perdida en 3 parajes con 8 días de intervalo.", funcionesAsociadas := ["minParajesCartelesPerdidaArt645", "numeroAvisosPerdidaArt645", "diasEntreAvisosPerdidaArt645", "publicidadEspeciePerdidaValidaArt645"] }
  , { unidadId := "art-646", categoria := .regla_determinista, resumen := "Subasta tras 1 año desde último aviso y reparto por mitades del remanente.", funcionesAsociadas := ["plazoReclamoEspeciePerdidaAniosArt646", "divisorMitadRemanenteArt646", "remanenteHalladorSubastaCentavosArt646"] }
  , { unidadId := "art-647", categoria := .regla_determinista, resumen := "Pérdida de porción y responsabilidad por omitir diligencias de hallazgo.", funcionesAsociadas := ["pierdePorcionPorOmisionArt647"] }
  , { unidadId := "art-648", categoria := .regla_determinista, resumen := "Restitución al dueño antes de subasta y elección de recompensa.", funcionesAsociadas := ["premioDenunciadorAntesSubastaArt648"] }
  , { unidadId := "art-649", categoria := .regla_determinista, resumen := "Pérdida irrevocable del dominio para el dueño tras la subasta.", funcionesAsociadas := ["especieIrrevocablementePerdidaArt649"] }
  , { unidadId := "art-650", categoria := .regla_determinista, resumen := "Subasta anticipada de corruptibles y derecho al precio dentro de 1 año.", funcionesAsociadas := ["plazoReclamoPrecioAnticipadoAniosArt650", "duenoRecuperaPrecioAnticipadoArt650"] }
  , { unidadId := "art-651", categoria := .regla_determinista, resumen := "Deber de denuncia y aseguramiento de especies naufragadas.", funcionesAsociadas := ["cumpleDeberNaufragioArt651"] }
  , { unidadId := "art-652", categoria := .regla_determinista, resumen := "Restitución de especies naufragadas previo abono de expensas y salvamento.", funcionesAsociadas := ["procedeRestitucionNaufragioArt652"] }
  , { unidadId := "art-653", categoria := .regla_determinista, resumen := "Tres avisos en naufragio mediando 3 meses entre cada aviso.", funcionesAsociadas := ["numeroAvisosNaufragioArt653", "mesesEntreAvisosNaufragioArt653", "avisosNaufragioValidosArt653"] }
  , { unidadId := "art-654", categoria := .regla_determinista, resumen := "Tope de gratificación de salvamento en 1/2 y exención bajo autoridad.", funcionesAsociadas := ["divisorTopeGratificacionNaufragioArt654", "gratificacionSalvamentoValidaArt654"] }
  , { unidadId := "art-655", categoria := .regla_derrotable, resumen := "Reserva de tratados internacionales y reglamentos fiscales en naufragios.", funcionesAsociadas := ["aplicaTratadoOReglamentoFiscalArt655"] }
  , { unidadId := "art-656", categoria := .regla_determinista, resumen := "Dominio estatal sobre propiedades tomadas en guerra entre naciones.", funcionesAsociadas := ["estadoAdquierePresaGuerraArt656"] }
  , { unidadId := "art-657", categoria := .regla_determinista, resumen := "Nulidad traslativa de presas de piratas o bandidos y premio al represador.", funcionesAsociadas := ["presaIlegalTransfiereDominioArt657"] }
  , { unidadId := "art-658", categoria := .regla_determinista, resumen := "Derechos del represador si dueño no reclama en 1 año desde último aviso.", funcionesAsociadas := ["plazoReclamoPresaRepresadaAniosArt658", "represadorAdquiereDerechosGuerraArt658"] }
  , { unidadId := "art-659", categoria := .definicion, resumen := "Definición de accesión y clasificación en frutos naturales y civiles.", funcionesAsociadas := ["TipoFrutoAccesionArt659"] }
  , { unidadId := "art-660", categoria := .definicion, resumen := "Definición legal de frutos naturales.", funcionesAsociadas := ["esFrutoNaturalArt660"] }
  , { unidadId := "art-661", categoria := .definicion, resumen := "Estados jurídicos de frutos naturales: pendientes, percibidos y consumidos.", funcionesAsociadas := ["EstadoFrutoNaturalArt661"] }
  , { unidadId := "art-662", categoria := .regla_derrotable, resumen := "Atribución de frutos naturales al dueño salvo derechos de terceros.", funcionesAsociadas := ["frutoNaturalPerteneceADuenoArt662"] }
  , { unidadId := "art-663", categoria := .definicion, resumen := "Definición y estados de frutos civiles (pendientes y percibidos).", funcionesAsociadas := ["EstadoFrutoCivilArt663"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cc_b6_espacios_maritimos_suma_200_millas_art609 :
    marTerritorialMillasArt609 + zeeExtensionDesdeMarTerritorialMillasArt609 =
    marAdyacenteTotalMillasArt609 := by
  rfl

theorem thm_cc_b6_curadores_bienes_y_especiales_sin_decima_art557 :
    tieneDerechoADecimaCuradorArt557 true = false := by
  rfl

theorem thm_cc_b6_descuido_familiar_no_remueve_sino_asocia_art558 :
    medidaPorCausalRemocionArt558 .descuidoRepetidoAdministracion true = .asociacionOtroGuardador := by
  rfl

theorem thm_cc_b6_alta_mar_nunca_apropiable_art602 :
    cosaComunEsApropiableArt602 true = false := by
  rfl

theorem thm_cc_b6_tesoro_buscado_sin_permiso_nulo_para_buscador_art642 :
    ∀ (v : CentavosUSD),
      porcionDescubridorTesoroCentavosArt642 v false false false = ⟨0⟩ := by
  intro v
  rfl

theorem thm_cc_b6_gratificacion_salvamento_bajo_autoridad_nula_art654 :
    ∀ (v g : CentavosUSD),
      g.valor > 0 →
      gratificacionSalvamentoValidaArt654 true v g = false := by
  intro v g hg
  unfold gratificacionSalvamentoValidaArt654
  simp only [↓reduceIte, decide_eq_false_iff_not, beq_iff_eq]
  omega

theorem thm_cc_b6_decima_neta_acotada_por_frutos_art554 :
    ∀ (f e c : CentavosUSD),
      (decimaNetaFrutosRealizadosArt554 f e c).valor ≤ f.valor := by
  intro f e c
  unfold decimaNetaFrutosRealizadosArt554 divisorDecimaArt554
  dsimp only
  split
  · simp
  · exact Nat.le_trans (Nat.div_le_self _ _) (Nat.sub_le _ _)

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    decimaNetaFrutosRealizadosArt554 ⟨1000⟩ ⟨100⟩ ⟨100⟩ = ⟨80⟩ ∧
    decimaNetaFrutosRealizadosArt554 ⟨100⟩ ⟨100⟩ ⟨50⟩ = ⟨0⟩ ∧
    aplicaReglasUsufructoFrutosPendientesArt555 true = true ∧
    aplicaReglasUsufructoFrutosPendientesArt555 false = false ∧
    productoComputaParaDecimaArt556 false false true = true ∧
    productoComputaParaDecimaArt556 false false false = false ∧
    tieneDerechoADecimaCuradorArt557 false = true ∧
    medidaPorCausalRemocionArt558 .descuidoRepetidoAdministracion false = .remocionCompleta ∧
    medidaPorCausalRemocionArt558 .fraudeOCulpaGrave true = .remocionCompleta ∧
    procedeRemocionPorPresuncionDescuidoArt559 true false = true ∧
    procedeRemocionPorPresuncionDescuidoArt559 true true = false ∧
    remocionExtensivaOtrasGuardasArt560 true = true ∧
    remocionExtensivaOtrasGuardasArt560 false = false ∧
    tramiteRemocionValidoArt561 true true = true ∧
    tramiteRemocionValidoArt561 true false = false ∧
    interinoExcluyePropietarioArt562 false = true ∧
    interinoExcluyePropietarioArt562 true = false ∧
    generaIndemnizacionYAccionPenalArt563 true true = true ∧
    generaIndemnizacionYAccionPenalArt563 true false = false ∧
    tienePersonalidadJuridicaArt565 true false = true ∧
    tienePersonalidadJuridicaArt565 false false = false ∧
    aplicaTituloPersonasJuridicasArt566 false false = true ∧
    aplicaTituloPersonasJuridicasArt566 true false = false ∧
    responsabilidadMiembroCorporacionArt568 false false false = .obligacionPersonalSolidaria ∧
    responsabilidadMiembroCorporacionArt568 true false false = .sinResponsabilidadPersonal ∧
    responsabilidadMiembroCorporacionArt568 true true false = .obligacionPersonalSimple ∧
    responsabilidadMiembroCorporacionArt568 true true true = .obligacionPersonalSolidaria ∧
    hayQuorumYDecisionSalaArt569 4 2 2 false = false ∧
    hayQuorumYDecisionSalaArt569 4 3 2 false = true ∧
    hayQuorumYDecisionSalaArt569 4 3 1 false = false ∧
    representanteCorporacionValidoArt570 false true = true ∧
    representanteCorporacionValidoArt570 false false = false ∧
    actoObligaACorporacionArt571 true = true ∧
    actoObligaACorporacionArt571 false = false ∧
    estatutoObligatorioParaMiembroArt572 true = true ∧
    estatutoObligatorioParaMiembroArt572 false = false ∧
    potestadCorreccionalValidaArt573 true true = true ∧
    potestadCorreccionalValidaArt573 true false = false ∧
    procedeSancionDefraudacionArt574 true = true ∧
    procedeSancionDefraudacionArt574 false = false := by
  decide

example :
    puedeConservarRaicesIndefinidamenteArt575 true = true ∧
    puedeConservarRaicesIndefinidamenteArt575 false = false ∧
    acreedorTieneAccionSobreBienesCorpArt576 true = true ∧
    acreedorTieneAccionSobreBienesCorpArt576 false = false ∧
    autoridadIntegraCorporacionArt578 true false = true ∧
    autoridadIntegraCorporacionArt578 true true = false ∧
    bienesDisolucionPasanAlEstadoArt579 false = true ∧
    bienesDisolucionPasanAlEstadoArt579 true = false ∧
    supleEstatutosPresidenteArt580 false = true ∧
    supleEstatutosPresidenteArt580 true = false ∧
    aplicaRegimenCorporacionesAFundacionArt581 true = true ∧
    aplicaRegimenCorporacionesAFundacionArt581 false = false ∧
    fundacionPerecePorDestruccionArt582 true = true ∧
    fundacionPerecePorDestruccionArt582 false = false ∧
    esBienMuebleArt585 true false = true ∧
    esBienMuebleArt585 true true = false ∧
    esInmueblePorNaturalezaOAdherenciaArt586 true = true ∧
    esInmueblePorNaturalezaOAdherenciaArt586 false = false ∧
    plantaEsInmuebleArt587 true false = true ∧
    plantaEsInmuebleArt587 true true = false ∧
    esInmueblePorDestinoArt588 true true = true ∧
    esInmueblePorDestinoArt588 true false = false ∧
    seReputaMueblePorAnticipacionArt589 true true = true ∧
    seReputaMueblePorAnticipacionArt589 true false = false ∧
    ornatoEsMuebleArt590 false = true ∧
    ornatoEsMuebleArt590 true = false ∧
    conservaCalidadInmuebleSeparadoArt591 true true = true ∧
    conservaCalidadInmuebleSeparadoArt591 true false = false ∧
    incluidoEnMueblesDeCasaArt592 true = true ∧
    incluidoEnMueblesDeCasaArt592 false = false ∧
    esMuebleFungibleArt593 false true = true ∧
    esMuebleFungibleArt593 false false = false ∧
    esDerechoPersonalArt596 true = true ∧
    esDerechoPersonalArt596 false = false ∧
    derechoOAccionEsInmuebleArt597 true = true ∧
    derechoOAccionEsInmuebleArt597 false = false ∧
    hechoDebidoEsMuebleArt598 true = true ∧
    hechoDebidoEsMuebleArt598 false = false ∧
    admitePropiedadIncorporalArt600 true = true ∧
    admitePropiedadIncorporalArt600 false = false ∧
    esPropiedadDeAutorArt601 true = true ∧
    esPropiedadDeAutorArt601 false = false ∧
    cosaComunEsApropiableArt602 false = true := by
  decide

example :
    clasificarBienNacionalArt604 true false 4499 = .bienFiscalEstado ∧
    clasificarBienNacionalArt604 true false 4500 = .bienFiscalEstado ∧
    clasificarBienNacionalArt604 true false 4501 = .bienNacionalUsoPublico ∧
    clasificarBienNacionalArt604 false true 5000 = .bienParticular ∧
    tierraSinDuenoEsDelEstadoArt605 true false = true ∧
    tierraSinDuenoEsDelEstadoArt605 true true = false ∧
    actividadEnPlataformaPermitidaArt606 199 false false = false ∧
    actividadEnPlataformaPermitidaArt606 200 false false = false ∧
    actividadEnPlataformaPermitidaArt606 201 false false = true ∧
    actividadEnPlataformaPermitidaArt606 200 false true = true ∧
    facultadMineraParticularValidaArt607 true = true ∧
    facultadMineraParticularValidaArt607 false = false ∧
    construccionParticularEsBienNacionalArt608 true = false ∧
    construccionParticularEsBienNacionalArt608 false = true ∧
    clasificarEspacioMaritimoArt609 true 0 = .aguasInteriores ∧
    clasificarEspacioMaritimoArt609 false 11 = .marTerritorial ∧
    clasificarEspacioMaritimoArt609 false 12 = .marTerritorial ∧
    clasificarEspacioMaritimoArt609 false 13 = .zonaContigua ∧
    clasificarEspacioMaritimoArt609 false 23 = .zonaContigua ∧
    clasificarEspacioMaritimoArt609 false 24 = .zonaContigua ∧
    clasificarEspacioMaritimoArt609 false 25 = .zonaEconomicaExclusiva ∧
    clasificarEspacioMaritimoArt609 false 199 = .zonaEconomicaExclusiva ∧
    clasificarEspacioMaritimoArt609 false 200 = .zonaEconomicaExclusiva ∧
    clasificarEspacioMaritimoArt609 false 201 = .altaMar ∧
    estaEnEspacioMaritimoJurisdiccionalArt609 199 = true ∧
    estaEnEspacioMaritimoJurisdiccionalArt609 200 = true ∧
    estaEnEspacioMaritimoJurisdiccionalArt609 201 = false ∧
    espacioAereoSoberanoArt610 true = true ∧
    espacioAereoSoberanoArt610 false = false ∧
    esPlayaDelMarArt611 true = true ∧
    esPlayaDelMarArt611 false = false ∧
    aguaEsBienNacionalUsoPublicoArt612 false true = true ∧
    aguaEsBienNacionalUsoPublicoArt612 false false = false ∧
    nuevaIslaEsDelEstadoArt613 true = true ∧
    nuevaIslaEsDelEstadoArt613 false = false ∧
    usoBienPublicoLicitoArt614 true true = true ∧
    usoBienPublicoLicitoArt614 true false = false ∧
    construccionEnLugarNacionalPermitidaArt615 true = true ∧
    construccionEnLugarNacionalPermitidaArt615 false = false ∧
    salienteEnViaPublicaPermitidoArt616 true true = false ∧
    salienteEnViaPublicaPermitidoArt616 false true = true ∧
    edificioCostadoCalleValidoArt617 true = true ∧
    edificioCostadoCalleValidoArt617 false = false ∧
    restituyeObraYSueloAlEstadoArt618 true false = true ∧
    restituyeObraYSueloAlEstadoArt618 true true = false ∧
    extraccionCanalRioPermitidaArt619 true = true ∧
    extraccionCanalRioPermitidaArt619 false = false ∧
    acercamientoPlayaPermitidoArt620 false true = true ∧
    acercamientoPlayaPermitidoArt620 false false = false ∧
    subsisteDerechoParticularAguasArt621 true = true ∧
    subsisteDerechoParticularAguasArt621 false = false := by
  decide

example :
    adquierePorOcupacionArt622 true false = true ∧
    adquierePorOcupacionArt622 true true = false ∧
    claseActualAnimalDomesticadoArt624 true = .domestico ∧
    claseActualAnimalDomesticadoArt624 false = .bravioOSalvaje ∧
    cazaLicitaEnPredioArt625 false false false false = true ∧
    cazaLicitaEnPredioArt625 false false true false = false ∧
    duenoAdquiereCazaIlicitaArt626 true = true ∧
    duenoAdquiereCazaIlicitaArt626 false = false ∧
    pescaPermitidaArt627 true true = true ∧
    pescaPermitidaArt627 true false = false ∧
    usoPlayaPescadoresPermitidoArt628 false false = true ∧
    usoPlayaPescadoresPermitidoArt628 true false = false ∧
    usoTierraContiguaPescadorPermitidoArt629 7 false = true ∧
    usoTierraContiguaPescadorPermitidoArt629 8 false = true ∧
    usoTierraContiguaPescadorPermitidoArt629 9 false = false ∧
    construccionDuenoEnFranjaPermitidaArt630 7 false = false ∧
    construccionDuenoEnFranjaPermitidaArt630 8 false = false ∧
    construccionDuenoEnFranjaPermitidaArt630 9 false = true ∧
    pescaRiberaRioLagoPermitidaArt631 false false = true ∧
    pescaRiberaRioLagoPermitidaArt631 true false = false ∧
    duenoAdquierePescaAjenaArt632 true = true ∧
    duenoAdquierePescaAjenaArt632 false = false ∧
    cazadorAdquiereAnimalArt633 true false = true ∧
    cazadorAdquiereAnimalArt633 true true = false ∧
    primerCazadorReclamaAnimalArt634 true true = true ∧
    primerCazadorReclamaAnimalArt634 true false = false ∧
    terceroPuedeOcuparAnimalFugadoArt635 true false true = true ∧
    terceroPuedeOcuparAnimalFugadoArt635 true true true = false ∧
    duenoPuedePerseguirAbejasFugitivasArt636 false = true ∧
    duenoPuedePerseguirAbejasFugitivasArt636 true = false ∧
    ocupacionPalomasLegitimaArt637 false = true ∧
    ocupacionPalomasLegitimaArt637 true = false ∧
    cazaOPescaConformeLeyEspecialArt638 true true = true ∧
    cazaOPescaConformeLeyEspecialArt638 true false = false ∧
    conservaDominioDomesticoFugitivoArt639 true false = true ∧
    conservaDominioDomesticoFugitivoArt639 true true = false := by
  decide

example :
    adquierePorHallazgoArt640 true false = true ∧
    adquierePorHallazgoArt640 true true = false ∧
    esTesoroLegalArt641 true true true = true ∧
    esTesoroLegalArt641 true false true = false ∧
    porcionDescubridorTesoroCentavosArt642 ⟨1000⟩ true false false = ⟨1000⟩ ∧
    porcionDescubridorTesoroCentavosArt642 ⟨1000⟩ false true false = ⟨500⟩ ∧
    debePermitirExcavacionArt643 true true = true ∧
    debePermitirExcavacionArt643 true false = false ∧
    duenoCobraPerjuiciosHallazgoArt644 false true = true ∧
    duenoCobraPerjuiciosHallazgoArt644 false false = false ∧
    publicidadEspeciePerdidaValidaArt645 2 3 ⟨8⟩ = false ∧
    publicidadEspeciePerdidaValidaArt645 3 3 ⟨8⟩ = true ∧
    publicidadEspeciePerdidaValidaArt645 4 3 ⟨8⟩ = true ∧
    publicidadEspeciePerdidaValidaArt645 3 2 ⟨8⟩ = false ∧
    publicidadEspeciePerdidaValidaArt645 3 4 ⟨8⟩ = true ∧
    publicidadEspeciePerdidaValidaArt645 3 3 ⟨7⟩ = false ∧
    publicidadEspeciePerdidaValidaArt645 3 3 ⟨9⟩ = true ∧
    remanenteHalladorSubastaCentavosArt646 ⟨0⟩ ⟨1000⟩ = ⟨0⟩ ∧
    remanenteHalladorSubastaCentavosArt646 ⟨1⟩ ⟨1000⟩ = ⟨500⟩ ∧
    remanenteHalladorSubastaCentavosArt646 ⟨2⟩ ⟨1000⟩ = ⟨500⟩ ∧
    pierdePorcionPorOmisionArt647 true = true ∧
    pierdePorcionPorOmisionArt647 false = false ∧
    premioDenunciadorAntesSubastaArt648 ⟨200⟩ ⟨500⟩ true = ⟨500⟩ ∧
    premioDenunciadorAntesSubastaArt648 ⟨200⟩ ⟨500⟩ false = ⟨200⟩ ∧
    especieIrrevocablementePerdidaArt649 true = true ∧
    especieIrrevocablementePerdidaArt649 false = false ∧
    duenoRecuperaPrecioAnticipadoArt650 true ⟨0⟩ = true ∧
    duenoRecuperaPrecioAnticipadoArt650 true ⟨1⟩ = false ∧
    duenoRecuperaPrecioAnticipadoArt650 true ⟨2⟩ = false ∧
    cumpleDeberNaufragioArt651 true true false = true ∧
    cumpleDeberNaufragioArt651 true true true = false ∧
    procedeRestitucionNaufragioArt652 true true = true ∧
    procedeRestitucionNaufragioArt652 true false = false ∧
    avisosNaufragioValidosArt653 2 ⟨3⟩ = false ∧
    avisosNaufragioValidosArt653 3 ⟨3⟩ = true ∧
    avisosNaufragioValidosArt653 4 ⟨3⟩ = true ∧
    avisosNaufragioValidosArt653 3 ⟨2⟩ = false ∧
    avisosNaufragioValidosArt653 3 ⟨4⟩ = true ∧
    gratificacionSalvamentoValidaArt654 false ⟨1000⟩ ⟨499⟩ = true ∧
    gratificacionSalvamentoValidaArt654 false ⟨1000⟩ ⟨500⟩ = true ∧
    gratificacionSalvamentoValidaArt654 false ⟨1000⟩ ⟨501⟩ = false ∧
    aplicaTratadoOReglamentoFiscalArt655 true = true ∧
    aplicaTratadoOReglamentoFiscalArt655 false = false ∧
    estadoAdquierePresaGuerraArt656 true = true ∧
    estadoAdquierePresaGuerraArt656 false = false ∧
    presaIlegalTransfiereDominioArt657 true = false ∧
    presaIlegalTransfiereDominioArt657 false = true ∧
    represadorAdquiereDerechosGuerraArt658 false ⟨0⟩ = false ∧
    represadorAdquiereDerechosGuerraArt658 false ⟨1⟩ = true ∧
    represadorAdquiereDerechosGuerraArt658 false ⟨2⟩ = true ∧
    esFrutoNaturalArt660 true = true ∧
    esFrutoNaturalArt660 false = false ∧
    frutoNaturalPerteneceADuenoArt662 false = true ∧
    frutoNaturalPerteneceADuenoArt662 true = false := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque06
