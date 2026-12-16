import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque19

Formalización granular integral de las 110 unidades del Bloque19 del **Código Civil**
(`codigo-civil`, Arts. 1986–2095):
- Libro IV, Título XXVI (De la Sociedad, Parágrafos 5–7): obligaciones entre socios, respecto de terceros y disolución (Arts. 1986–2019)
- Libro IV, Título XXVII (Del Mandato, Parágrafos 1–4): reglas generales, administración, obligaciones del mandante y terminación (Arts. 2020–2076)
- Libro IV, Título XXVIII (Del Comodato o Préstamo de Uso): derechos, culpas, restitución, expensas y mala calidad (Arts. 2077–2095)

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque19

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-civil"
def codigoPadre : String := "CodigoCivil"
def bloqueId : String := "Bloque19"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-1986", "art-1987", "art-1988", "art-1989", "art-1990", "art-1991", "art-1992", "art-1993", "art-1994", "art-1995"
  , "art-1996", "art-1997", "art-1998", "art-1999", "art-2000", "art-2001", "art-2002", "art-2003", "art-2004", "art-2005"
  , "art-2006", "art-2007", "art-2008", "art-2009", "art-2010", "art-2011", "art-2012", "art-2013", "art-2014", "art-2015"
  , "art-2016", "art-2017", "art-2018", "art-2019", "art-2020", "art-2021", "art-2022", "art-2023", "art-2024", "art-2025"
  , "art-2026", "art-2027", "art-2028", "art-2029", "art-2030", "art-2031", "art-2032", "art-2033", "art-2034", "art-2035"
  , "art-2036", "art-2037", "art-2038", "art-2039", "art-2040", "art-2041", "art-2042", "art-2043", "art-2044", "art-2045"
  , "art-2046", "art-2047", "art-2048", "art-2049", "art-2050", "art-2051", "art-2052", "art-2053", "art-2054", "art-2055"
  , "art-2056", "art-2057", "art-2058", "art-2059", "art-2060", "art-2061", "art-2062", "art-2063", "art-2064", "art-2065"
  , "art-2066", "art-2067", "art-2068", "art-2069", "art-2070", "art-2071", "art-2072", "art-2073", "art-2074", "art-2075"
  , "art-2076", "art-2077", "art-2078", "art-2079", "art-2080", "art-2081", "art-2082", "art-2083", "art-2084", "art-2085"
  , "art-2086", "art-2087", "art-2088", "art-2089", "art-2090", "art-2091", "art-2092", "art-2093", "art-2094", "art-2095"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive TipoAporteSocialArt1986 where
  | propiedad
  | usufructo
  deriving DecidableEq, Repr, BEq

inductive CategoriaBienAportadoArt1988 where
  | propiedadGeneral
  | usufructoNoFungible
  | usufructoFungibleODeteriorableOTasado
  deriving DecidableEq, Repr, BEq

inductive RegimenRiesgoAporteArt1988 where
  | riesgoSociedadSinRestitucionEspecie
  | riesgoSocioAportante
  | propiedadSociedadConRestitucionValor
  deriving DecidableEq, Repr, BEq

inductive ModalidadSocioIndustrialArt1990 where
  | cantidadFijaAunEnPerdida
  | cuotaBeneficioEventual
  deriving DecidableEq, Repr, BEq

inductive EfectoSocioIndustrialArt1990 where
  | precioIndustriaNoEsSocio
  | sinDerechoEnPerdida
  | participaEnBeneficio
  deriving DecidableEq, Repr, BEq

inductive ReglaImputacionDeudaArt1996 where
  | prorrataEntreCreditos
  | cartaDePago
  | imputacionPorDeudor
  deriving DecidableEq, Repr, BEq

inductive AlcanceObligacionTercerosArt1998 where
  | obligaDirectamenteSociedad
  | obligaSubsidiariamenteHastaBeneficio
  | soloObligaAlSocioConAccionesIndirectas
  deriving DecidableEq, Repr, BEq

inductive ObjetoSociedadContinuacionArt2008 where
  | arrendamientoInmueble
  | laboreoMinas
  | sociedadAnonima
  | otroObjeto
  deriving DecidableEq, Repr, BEq

inductive EfectoMuerteSocioArt2007 where
  | disuelta
  | continuaPorPactoOLey
  | continuaPorIgnoranciaAdministradores
  deriving DecidableEq, Repr, BEq

inductive CalificacionMandatoArt2020 where
  | mandato
  | meroConsejo
  | agenciaOficiosa
  | recomendacion
  deriving DecidableEq, Repr, BEq

inductive ClasificacionMandatoArt2034 where
  | especial
  | general
  deriving DecidableEq, Repr, BEq

inductive NivelCulpaCivilArt2033 where
  | levisima
  | leve
  | leveAtenuada
  | graveOLata
  deriving DecidableEq, Repr, BEq

inductive CausalTerminacionMandatoArt2067 where
  | desempenoNegocio
  | expiracionTerminoOCondicion
  | revocacionMandante
  | renunciaMandatario
  | muerteMandanteOMandatario
  | quiebraOInsolvencia
  | interdiccion
  | cesacionFuncionesMandante
  deriving DecidableEq, Repr, BEq

inductive BeneficiarioComodatoArt2082 where
  | soloComodatario
  | ambasPartes
  | soloComodante
  deriving DecidableEq, Repr, BEq

inductive RegimenEnajenacionHerederosArt2090 where
  | justoPrecioOCesionAcciones
  | resarcimientoTotalYAccionPenal
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales (Arts. 1986–2095)
-- ============================================================================

/-- Art. 1986 CC: aportes en propiedad o usufructo; en ambos casos los frutos pertenecen a la
    sociedad desde el momento del aporte. -/
def frutosPertenecenASociedadArt1986 (_tipo : TipoAporteSocialArt1986) (aporteRealizado : Bool) : Bool :=
  aporteRealizado

/-- Art. 1987 CC: socio que aún por culpa leve retarda entrega de cosa o servicio industrial debe
    resarcir todos los perjuicios del retardo. -/
def respondePerjuiciosRetardoAporteArt1987 (retardoPorCulpaLeveOMayor : Bool) : Bool :=
  retardoPorCulpaLeveOMayor

/-- Art. 1988 CC: atribución del peligro y obligación de restitución del aporte social según su
    modalidad y naturaleza. -/
def riesgoYRestitucionAporteArt1988 (cat : CategoriaBienAportadoArt1988) : RegimenRiesgoAporteArt1988 :=
  match cat with
  | .propiedadGeneral => .riesgoSociedadSinRestitucionEspecie
  | .usufructoNoFungible => .riesgoSocioAportante
  | .usufructoFungibleODeteriorableOTasado => .propiedadSociedadConRestitucionValor

/-- Art. 1989 CC: quien aporta cuerpo cierto en propiedad o usufructo debe pleno saneamiento por
    evicción de todo perjuicio. -/
def obligadoSaneamientoEviccionArt1989 (esCuerpoCierto sufrioEviccion : Bool) : Bool :=
  esCuerpoCierto && sufrioEviccion

/-- Art. 1990 CC: régimen del prestador de industria según pacto de cantidad fija o cuota eventual. -/
def regimenSocioIndustrialArt1990
    (mod : ModalidadSocioIndustrialArt1990) (sociedadEnPerdida : Bool) : EfectoSocioIndustrialArt1990 :=
  match mod with
  | .cantidadFijaAunEnPerdida => .precioIndustriaNoEsSocio
  | .cuotaBeneficioEventual => if sociedadEnPerdida then .sinDerechoEnPerdida else .participaEnBeneficio

/-- Art. 1991 CC: prohibición de exigir aporte mayor al obligado; retiro facultativo u obligatorio
    por mutación de circunstancias si no consiente aumento. -/
def obligadoAumentarAporteORetiroArt1991
    (mutacionExigeAumento consienteAumento consociosExigenRetiro : Bool) : Bool :=
  !mutacionExigeAumento || consienteAumento || consociosExigenRetiro

/-- Art. 1992 CC: incorporación de tercero a la sociedad requiere consentimiento de consocios;
    asociación particular sobre su cuota propia no requiere consentimiento. -/
def incorporacionTerceroValidaArt1992
    (esIncorporacionASociedadPrincipal consentimientoConsocios : Bool) : Bool :=
  !esIncorporacionASociedadPrincipal || consentimientoConsocios

/-- Art. 1993 CC: derecho de reembolso por obligaciones contraídas legítimamente y de buena fe con
    conocimiento de la sociedad, y resarcimiento de peligros inseparables. -/
def derechoReembolsoYProrrataArt1993
    (conConocimientoSociedad legitimaYBuenaFe : Bool) : Bool :=
  conConocimientoSociedad && legitimaYBuenaFe

/-- Art. 1994 CC: socio que cobró su cuota de un crédito social debe comunicarla si consocios no
    pudieron cobrar la suya por insolvencia u otro motivo. -/
def debeComunicarCuotaCobradaArt1994
    (cobroSuCuotaCreditoSocial consociosNoPudieronCobrar : Bool) : Bool :=
  cobroSuCuotaCreditoSocial && consociosNoPudieronCobrar

/-- Art. 1995 CC: producto de gestiones en interés común pertenece íntegramente a la sociedad sin
    mayor beneficio para el socio cuya gestión fue más lucrativa. -/
def mayorBeneficioIndividualPorGestionLucrativaArt1995 (_gestionMasLucrativa : Bool) : CentavosUSD :=
  ⟨0⟩

/-- Art. 1996 CC: imputación de pago recibido por socio administrador de deudor común con ambas
    deudas exigibles. -/
def reglaImputacionPagoDeudorComunArt1996
    (deudorHizoImputacion ambasDeudasExigibles cartaPerjudicaSociedad : Bool) : ReglaImputacionDeudaArt1996 :=
  if deudorHizoImputacion then .imputacionPorDeudor
  else if ambasDeudasExigibles && cartaPerjudicaSociedad then .prorrataEntreCreditos
  else .cartaDePago

/-- Art. 1997 CC: prohibición de compensar perjuicios causados por culpa leve con emolumentos de
    industria, salvo cuando la industria no perteneciere al fondo social. -/
def puedeCompensarPerjuiciosConEmolumentosArt1997 (industriaPerteneceFondoSocial : Bool) : Bool :=
  !industriaPerteneceFondoSocial

/-- Art. 1998 CC: efectos respecto de terceros según nombre en que contrata el socio y suficiencia
    de poder (incluso para el socio exclusivamente administrador). -/
def obligaSociedadFrenteATercerosArt1998
    (expresoOInequivocoNombreSocial tienePoderSuficiente reportoBeneficio : Bool) : AlcanceObligacionTercerosArt1998 :=
  if !expresoOInequivocoNombreSocial then .soloObligaAlSocioConAccionesIndirectas
  else if tienePoderSuficiente then .obligaDirectamenteSociedad
  else if reportoBeneficio then .obligaSubsidiariamenteHastaBeneficio
  else .soloObligaAlSocioConAccionesIndirectas

/-- Art. 1999 CC: solidaridad de socios colectivos frente a terceros exige expresión en título y
    otorgamiento por todos o con poder especial; de lo contrario, prorrata de interés social. -/
def respondeSolidariamenteSocioColectivoArt1999
    (expresoEnTitulo contraidaPorTodosOConPoderEspecial : Bool) : Bool :=
  expresoEnTitulo && contraidaPorTodosOConPoderEspecial

/-- Art. 2000 CC: acreedor personal del socio no tiene acción directa sobre bienes introducidos,
    salvo hipoteca anterior o hipoteca posterior de inmueble no inscrito. -/
def accionAcreedorPersonalSobreBienesSocialesArt2000
    (hipotecaAnterior hipotecaPosteriorInmuebleNoInscrito : Bool) : Bool :=
  hipotecaAnterior || hipotecaPosteriorInmuebleNoInscrito

/-- Art. 2002 CC: disolución por plazo o condición, prórroga unánime formal y exención de
    codeudores que no acceden a la prórroga. -/
def codeudorRespondeEnProrrogaArt2002 (prorrogaUnanimeYFormal codeudorAccedioAProrroga : Bool) : Bool :=
  prorrogaUnanimeYFormal && codeudorAccedioAProrroga

/-- Art. 2003 CC: disolución por fin del negocio o por llegada de día cierto prefijado sin prórroga. -/
def sociedadDisueltaPorNegocioOPlazoArt2003
    (negocioFinalizado llegoDiaCiertoSinProrroga : Bool) : Bool :=
  negocioFinalizado || llegoDiaCiertoSinProrroga

/-- Art. 2004 CC: disolución por insolvencia, extinción total, o extinción parcial cuando la parte
    restante no permite continuar útilmente. -/
def sociedadDisueltaPorInsolvenciaOExtincionArt2004
    (insolvencia extincionTotal extincionParcial puedeContinuarUtilmente : Bool) : Bool :=
  insolvencia || extincionTotal || (extincionParcial && !puedeContinuarUtilmente)

/-- Art. 2005 CC: incumplimiento culpable de promesa de aportar cosa o industria habilita a los
    consocios para dar por disuelta la sociedad. -/
def facultadDisolverPorFaltaAporteArt2005 (faltaPorHechoOCulpa : Bool) : Bool :=
  faltaPorHechoOCulpa

/-- Art. 2006 CC: efecto del perecimiento de la cosa aportada en propiedad frente a usufructo. -/
def subsisteSociedadTrasPerecimientoArt2006
    (tipo : TipoAporteSocialArt1986)
    (puedeContinuarUtilmente socioReponeASatisfaccion consociosAcuerdanContinuarSinCosa : Bool) : Bool :=
  match tipo with
  | .propiedad => puedeContinuarUtilmente
  | .usufructo => socioReponeASatisfaccion || consociosAcuerdanContinuarSinCosa

/-- Art. 2007 CC: disolución por muerte de un socio, salvo pacto/ley de continuación o ignorancia de
    los socios administradores. -/
def efectoMuerteSocioArt2007
    (pactoOLeyContinuacion administradoresRecibieronNoticia : Bool) : EfectoMuerteSocioArt2007 :=
  if pactoOLeyContinuacion then .continuaPorPactoOLey
  else if !administradoresRecibieronNoticia then .continuaPorIgnoranciaAdministradores
  else .disuelta

/-- Art. 2008 CC: continuación con herederos se subentiende en arrendamiento de inmueble, laboreo
    de minas y sociedades anónimas. -/
def subentiendeContinuacionHerederosArt2008 (obj : ObjetoSociedadContinuacionArt2008) : Bool :=
  match obj with
  | .arrendamientoInmueble => true
  | .laboreoMinas => true
  | .sociedadAnonima => true
  | .otroObjeto => false

/-- Art. 2009 CC: derecho de herederos a entrar cuando continúa la sociedad (salvo exclusión
    expresa y concurriendo los incapaces por representante legal). -/
def herederoEntraEnSociedadArt2009
    (sociedadContinuaConHerederos expresamenteExcluido tieneAdministracionOPorRepresentante : Bool) : Bool :=
  sociedadContinuaConHerederos && !expresamenteExcluido && tieneAdministracionOPorRepresentante

/-- Art. 2010 CC: expiración por incapacidad superveniente o insolvencia, salvo continuación con
    curador o acreedores. -/
def expiraPorIncapacidadOInsolvenciaArt2010
    (incapacidadOInsolvencia acuerdanContinuarConCuradorOAcreedores : Bool) : Bool :=
  incapacidadOInsolvencia && !acuerdanContinuarConCuradorOAcreedores

/-- Art. 2011 CC: la sociedad puede expirar en cualquier tiempo por consentimiento unánime. -/
def expiraPorConsentimientoUnanimeArt2011 (consentimientoUnanime : Bool) : Bool :=
  consentimientoUnanime

/-- Art. 2012 CC: validez de la renuncia del socio en sociedad por tiempo fijo o negocio limitado. -/
def renunciaSocioEfectivaArt2012
    (esPorTiempoFijoONegocioLimitado facultadaEnContrato existeGraveMotivo : Bool) : Bool :=
  !esPorTiempoFijoONegocioLimitado || facultadaEnContrato || existeGraveMotivo

/-- Art. 2013 CC: notificación a todos o al socio administrador exclusivo para que la renuncia surta
    efecto, salvo aceptación posterior por los no notificados. -/
def renunciaSurteEfectoPorNotificacionArt2013
    (notificadoATodos notificadoAdminExclusivo aceptadaDespuesPorNoNotificados : Bool) : Bool :=
  notificadoATodos || notificadoAdminExclusivo || aceptadaDespuesPorNoNotificados

/-- Art. 2014 CC: invalidez de la renuncia de mala fe o intempestiva. -/
def renunciaValidaSinVicioArt2014 (esDeMalaFe esIntempestiva : Bool) : Bool :=
  !esDeMalaFe && !esIntempestiva

/-- Art. 2015 CC: calificación de renuncia de mala fe (apropiarse ganancia social) y exclusión de
    beneficios sociales manteniendo cuota de pérdidas. -/
def sancionRenunciaMalaFeArt2015 (renunciaParaApropiarseGananciaSocial : Bool) : Bool :=
  renunciaParaApropiarseGananciaSocial

/-- Art. 2016 CC: renuncia intempestiva (separación perjudicial): subsiste cooperación en negocios
    pendientes y aplican sanciones del Art. 2015. -/
def sancionYContinuidadIntempestivaArt2016
    (separacionPerjudicial negociosPendientesRequierenCooperacion : Bool) : Bool :=
  separacionPerjudicial && negociosPendientesRequierenCooperacion

/-- Art. 2017 CC: equiparación del socio que de hecho se retira sin renuncia al régimen de los
    artículos precedentes. -/
def retiroDeHechoSujetoASancionArt2017 (retiroDeHechoSinRenuncia malaFeOIntempestivo : Bool) : Bool :=
  retiroDeHechoSinRenuncia && malaFeOIntempestivo

/-- Art. 2018 CC: oponibilidad de la disolución a terceros; exige al menos `3` parajes del cantón
    para fijación de carteles cuando no se publica en periódico ni consta día cierto ni noticia. -/
def minCartelesParajesCantonArt2018 : Nat := 3

def disolucionOponibleTercerosArt2018
    (expiroDiaCierto avisoEnPeriodico : Bool) (numParajesCarteles : Nat) (noticiaProbada : Bool) : Bool :=
  expiroDiaCierto || avisoEnPeriodico || decide (numParajesCarteles ≥ minCartelesParajesCantonArt2018) || noticiaProbada

/-- Art. 2019 CC: aplicabilidad de reglas de partición hereditaria al caudal social disuelto salvo
    oposición con las normas de este Título. -/
def aplicaReglasParticionHereditariaArt2019 (sociedadDisuelta oponeNormaTituloSociedad : Bool) : Bool :=
  sociedadDisuelta && !oponeNormaTituloSociedad

/-- Art. 2020 CC: definición de mandato como gestión de negocios por cuenta y riesgo del mandante. -/
def esMandatoDefinidoArt2020 (confiaGestionNegocios aceptaPorCuentaYRiesgoMandante : Bool) : Bool :=
  confiaGestionNegocios && aceptaPorCuentaYRiesgoMandante

/-- Art. 2021 CC: validez de mandato gratuito o remunerado (honorario determinado por partes, ley,
    costumbre o juez). -/
def mandatoValidoPorRemuneracionArt2021 (_esGratuito honorarioDeterminadoSiOneroso : Bool) : Bool :=
  _esGratuito || honorarioDeterminadoSiOneroso

/-- Art. 2022 CC: sujeción de servicios de profesiones de largos estudios o con representación a las
    reglas del mandato. -/
def sujetoAReglasMandatoArt2022 (profesionLargosEstudios facultadRepresentarYObligar : Bool) : Bool :=
  profesionLargosEstudios || facultadRepresentarYObligar

/-- Art. 2023 CC: mero consejo no produce obligación salvo que sea dado maliciosamente. -/
def generaIndemnizacionConsejoArt2023 (interesaSoloAlMandatario dadoMaliciosamente : Bool) : Bool :=
  interesaSoloAlMandatario && dadoMaliciosamente

/-- Art. 2024 CC: calificación del encargo según a quién interesa y autorización del tercero. -/
def calificarEncargoArt2024
    (interesaMandante interesaMandatario interesaTercero autorizadoPorTercero : Bool) : CalificacionMandatoArt2020 :=
  if !interesaMandante && interesaMandatario && !interesaTercero then .meroConsejo
  else if !interesaMandante && !interesaMandatario && interesaTercero && !autorizadoPorTercero then .agenciaOficiosa
  else .mandato

/-- Art. 2026 CC: conversión del mandatario de buena fe en agente oficioso cuando el mandato es nulo
    o sale de límites por necesidad imperiosa. -/
def convierteEnAgenteOficiosoArt2026
    (buenaFe mandatoNulo necesidadImperiosaExcedeLimites : Bool) : Bool :=
  buenaFe && (mandatoNulo || necesidadImperiosaExcedeLimites)

/-- Art. 2027 CC: validez formal y probatoria del encargo de mandato. -/
def formaYPruebaMandatoValidaArt2027
    (requiereInstrumentoAutentico tieneInstrumentoAutentico soloPruebaTestimonialPermitidaPorLey : Bool) : Bool :=
  if requiereInstrumentoAutentico then tieneInstrumentoAutentico
  else soloPruebaTestimonialPermitidaPorLey

/-- Art. 2028 CC: perfección del mandato por aceptación (expresa o tácita) y facultad de retractación
    oportuna. -/
def retractacionMandatarioSinResponsabilidadArt2028
    (mandanteEnAptitudEjecutarOCometerAOtro : Bool) : Bool :=
  mandanteEnAptitudEjecutarOCometerAOtro

/-- Art. 2029 CC: silencio de profesional tras término razonable equivale a aceptación; deber de
    providencias conservativas urgentes aunque se excuse. -/
def silencioEquivaleAceptacionYDeberUrgenteArt2029
    (profesionNegociosAjenos terminoRazonableTranscurrido seExcusa requiereProvidenciaUrgente : Bool) : Bool × Bool :=
  let aceptado := profesionNegociosAjenos && terminoRazonableTranscurrido
  let debeConservar := profesionNegociosAjenos && (!seExcusa || requiereProvidenciaUrgente)
  (aceptado, debeConservar)

/-- Art. 2030 CC: existencia válida con uno o más (`≥ 1`) mandantes y uno o más (`≥ 1`) mandatarios. -/
def minPartesMandatoArt2030 : Nat := 1

def pluralidadMandatoValidaArt2030 (numMandantes numMandatarios : Nat) : Bool :=
  decide (numMandantes ≥ minPartesMandatoArt2030 && numMandatarios ≥ minPartesMandatoArt2030)

/-- Art. 2031 CC: división de gestión entre pluralidad de mandatarios salvo prohibición expresa de
    obrar separadamente. -/
def actoMandatarioSeparadoValidoArt2031
    (mandanteDividioGestion prohibidoObrarSeparadamente : Bool) : Bool :=
  mandanteDividioGestion || !prohibidoObrarSeparadamente

/-- Art. 2032 CC: actos de mandatario menor obligan al mandante y terceros; obligaciones internas del
    menor sujetas a reglas de incapacidad. -/
def actoMandatarioMenorObligaTercerosArt2032 (menorEjecutoActoMandato : Bool) : Bool :=
  menorEjecutoActoMandato

/-- Art. 2033 CC: graduación de responsabilidad por culpa leve del mandatario. -/
def nivelCulpaMandatarioArt2033 (esRemunerado aceptoTrasRepugnanciaPorInstancias : Bool) : NivelCulpaCivilArt2033 :=
  if !esRemunerado && aceptoTrasRepugnanciaPorInstancias then .leveAtenuada
  else .leve

/-- Art. 2034 CC: distinción entre mandato especial y mandato general. -/
def clasificarMandatoArt2034 (paraTodosLosNegociosAunConExcepciones : Bool) : ClasificacionMandatoArt2034 :=
  if paraTodosLosNegociosAunConExcepciones then .general else .especial

/-- Art. 2035 CC: deber riguroso de ceñirse a los términos del mandato salvo autorización legal. -/
def actuacionMandatarioLicitaArt2035 (dentroTerminosMandato autorizadoPorLey : Bool) : Bool :=
  dentroTerminosMandato || autorizadoPorLey

/-- Art. 2036 CC: alcance natural del mandato limitado a actos de administración ordinaria. -/
def cubiertoPorAdministracionOrdinariaArt2036 (esActoGiroAdministrativoOrdinario tienePoderEspecial : Bool) : Bool :=
  esActoGiroAdministrativoOrdinario || tienePoderEspecial

/-- Art. 2037 CC: cláusula de libre administración o conveniencia no autoriza alterar sustancia ni
    actos que exigen poder especial. -/
def autorizadoPorLibreAdministracionArt2037
    (alteraSustanciaMandato requierePoderEspecial designadoPorLeyParaLibreAdmin : Bool) : Bool :=
  !alteraSustanciaMandato && !requierePoderEspecial && designadoPorLeyParaLibreAdmin

/-- Art. 2038 CC: uso de medios equivalentes permitidos solo por necesidad y obtención completa del objeto. -/
def mediosEquivalentesPermitidosArt2038 (necesidadObliga obtieneCompletamenteObjeto : Bool) : Bool :=
  necesidadObliga && obtieneCompletamenteObjeto

/-- Art. 2039 CC: responsabilidad del mandatario por hechos del delegado. -/
def mandatarioRespondePorDelegadoArt2039
    (delegacionAutorizadaExpresamente personaDesignadaPorMandante delegadoNotoriamenteIncapazOInsolvente : Bool) : Bool :=
  if !delegacionAutorizadaExpresamente then true
  else !personaDesignadaPorMandante && delegadoNotoriamenteIncapazOInsolvente

/-- Art. 2040 CC: acción de terceros contra mandante por actos del delegado exige autorización o ratificación. -/
def terceroTieneAccionContraMandantePorDelegadoArt2040
    (delegacionAutorizada ratificadaExpresaOTacitamente : Bool) : Bool :=
  delegacionAutorizada || ratificadaExpresaOTacitamente

/-- Art. 2041 CC: delegación expresamente autorizada a persona determinada crea nuevo mandato directo. -/
def nuevoMandatoDirectoPorDelegacionArt2041
    (autorizacionExpresa personaDeterminada : Bool) : Bool :=
  autorizacionExpresa && personaDeterminada

/-- Art. 2042 CC: el mandante puede ejercer contra el delegado las acciones del mandatario delegante. -/
def mandanteEjerceAccionesContraDelegadoArt2042 (huboDelegacion : Bool) : Bool :=
  huboDelegacion

/-- Art. 2043 CC: excepción a inhabilidad para donar respecto de ligeras gratificaciones acostumbradas
    a personas de servicio. -/
def donacionMandatarioPermitidaArt2043 (esLigeraGratificacionAcostumbradaServicio : Bool) : Bool :=
  esLigeraGratificacionAcostumbradaServicio

/-- Art. 2044 CC: aceptación de lo debido al mandante requiere designación suficiente y correspondencia total. -/
def aceptacionPagoMandatarioValidaArt2044
    (cosaOCantidadDesignadaSuficientemente correspondeEnTodoADesignacion : Bool) : Bool :=
  cosaOCantidadDesignadaSuficientemente && correspondeEnTodoADesignacion

/-- Art. 2045 CC: separación de facultades de transigir y comprometer; juramento decisorio subsidiario. -/
def puedeComprometerYDeferirJuramentoArt2045
    (facultadExpresaComprometer existeOtraPrueba : Bool) : Bool × Bool :=
  (facultadExpresaComprometer, !existeOtraPrueba)

/-- Art. 2046 CC: poder especial para vender comprende la facultad de recibir el precio. -/
def puedeRecibirPrecioVentaArt2046 (tienePoderEspecialVender : Bool) : Bool :=
  tienePoderEspecialVender

/-- Art. 2047 CC: facultad de hipotecar y facultad de vender son independientes entre sí. -/
def facultadHipotecarOVenderIndependienteArt2047 (tieneFacultadEspecifica : Bool) : Bool :=
  tieneFacultadEspecifica

/-- Art. 2048 CC: prohibición de autocontratación en compraventa salvo aprobación expresa del mandante. -/
def autocontratoCompraventaPermitidoArt2048 (aprobacionExpresaMandante : Bool) : Bool :=
  aprobacionExpresaMandante

/-- Art. 2049 CC: autopréstamo según el encargo sea tomar dinero prestado o colocar dinero a interés. -/
def autoprestamoMandatarioPermitidoArt2049
    (encargoTomarPrestado aprobacionMandante : Bool) : Bool :=
  encargoTomarPrestado || aprobacionMandante

/-- Art. 2050 CC: colocación de dineros a interés requiere autorización expresa; exceso de interés se
    abona al mandante salvo autorización de apropiación. -/
def colocacionYRetencionExcesoArt2050
    (autorizacionExpresaColocar autorizadoApropiarseExceso : Bool) : Bool × Bool :=
  (autorizacionExpresaColocar, autorizacionExpresaColocar && autorizadoApropiarseExceso)

/-- Art. 2051 CC: imputación de diferencia al mandatario cuando negocia con menos beneficio o más
    gravamen que lo designado, y prohibición de apropiarse de exceso favorable. -/
def diferenciaImputableAMandatarioArt2051
    (beneficioDesignado beneficioObtenido : CentavosUSD) : CentavosUSD :=
  if beneficioObtenido.valor < beneficioDesignado.valor then
    ⟨beneficioDesignado.valor - beneficioObtenido.valor⟩
  else ⟨0⟩

/-- Art. 2053 CC: deber de abstenerse de ejecutar mandato manifiestamente pernicioso al mandante. -/
def debeAbstenerseMandatarioArt2053 (ejecucionManifiestamentePerniciosa : Bool) : Bool :=
  ejecucionManifiestamentePerniciosa

/-- Art. 2054 CC: deber de providencias conservativas o partido más conveniente en imposibilidad
    de seguir instrucciones; carga probatoria de fuerza mayor en el mandatario. -/
def actuacionAnteImposibilidadArt2054
    (imposibilidadProbadaPorMandatario comprometeGravementeSinObrar : Bool) : Bool :=
  imposibilidadProbadaPorMandatario && !comprometeGravementeSinObrar

/-- Art. 2055 CC: contratación del mandatario a nombre propio no obliga al mandante respecto de terceros. -/
def obligaMandanteFrenteTercerosArt2055 (contratoANombreDelMandante : Bool) : Bool :=
  contratoANombreDelMandante

/-- Art. 2056 CC: pacto especial de solvencia (del credere) traslada casos fortuitos y fuerza mayor. -/
def respondeCasoFortuitoPorPactoSolvenciaArt2056 (existePactoEspecialSolvencia : Bool) : Bool :=
  existePactoEspecialSolvencia

/-- Art. 2057 CC: especies metálicas perecen para el mandatario aún por fuerza mayor o caso fortuito,
    salvo cajas/sacos cerrados y sellados o prueba inequívoca de identidad. -/
def perecenEspeciesParaMandatarioArt2057
    (enCajasOSacosCerradosYSellados pruebaInequivocaIdentidad : Bool) : Bool :=
  !enCajasOSacosCerradosYSellados && !pruebaInequivocaIdentidad

/-- Art. 2058 CC: responsabilidad ante terceros del mandatario que excede límites de su mandato. -/
def mandatarioExcedidoRespondeATercerosArt2058
    (dioSuficienteConocimientoPoderes seObligoPersonalmente : Bool) : Bool :=
  !dioSuficienteConocimientoPoderes || seObligoPersonalmente

/-- Art. 2059 CC: deber de rendir cuentas documentadas; la relevación no exonera de cargos justificados. -/
def exoneradoDeCargosJustificadosArt2059 (_relevadoDeRendirCuentas existenCargosJustificados : Bool) : Bool :=
  !existenCargosJustificados

/-- Art. 2060 CC: obligación de intereses por empleo propio de dineros del mandante o mora en saldo. -/
def debeInteresesMandatarioArt2060 (empleoUtilidadPropia constituidoEnMoraSaldo : Bool) : Bool :=
  empleoUtilidadPropia || constituidoEnMoraSaldo

/-- Art. 2061 CC: responsabilidad por lo recibido en razón del mandato y lo dejado de recibir por culpa. -/
def responsablePorCobrosMandatarioArt2061 (recibidoEnRazonMandato dejadoDeRecibirPorCulpa : Bool) : Bool :=
  recibidoEnRazonMandato || dejadoDeRecibirPorCulpa

/-- Art. 2062 CC: mandante obligado a proveer, satisfacer gastos, remunerar, reembolsar anticipaciones
    e indemnizar pérdidas sin culpa, salvo prueba de culpa del mandatario. -/
def mandanteExoneradoPorMalExitoArt2062 (proboCulpaMandatario : Bool) : Bool :=
  proboCulpaMandatario

/-- Art. 2063 CC: incumplimiento del mandante autoriza al mandatario a desistir del encargo. -/
def mandatarioPuedeDesistirArt2063 (mandanteIncumpleSusObligaciones : Bool) : Bool :=
  mandanteIncumpleSusObligaciones

/-- Art. 2064 CC: mandante obligado por actos dentro de límites o ratificados expresa o tácitamente. -/
def mandanteObligadoPorActosArt2064 (dentroLimites ratificadoExpresaOTacitamente : Bool) : Bool :=
  dentroLimites || ratificadoExpresaOTacitamente

/-- Art. 2065 CC: ejecución parcial prohibida solo obliga al mandante en cuanto le aprovechare. -/
def ejecucionParcialObligaMandanteArt2065 (prohibidaEjecucionParcial aprovechoAlMandante : Bool) : Bool :=
  !prohibidaEjecucionParcial || aprovechoAlMandante

/-- Art. 2066 CC: derecho de retención del mandatario sobre efectos del mandante para seguridad de
    sus prestaciones debidas. -/
def mandatarioPuedeRetenerEfectosArt2066 (prestacionesMandantePendientes : Bool) : Bool :=
  prestacionesMandantePendientes

/-- Art. 2067 CC: verificación de causales taxativas de terminación del mandato. -/
def mandatoTerminadoPorCausalArt2067 (_c : CausalTerminacionMandatoArt2067) : Bool :=
  true

/-- Art. 2068 CC: revocación tácita por encargo a otra persona; subsistencia del mandato general en
    negocios no comprendidos por el especial posterior. -/
def subsisteMandatoGeneralArt2068 (segundoMandatoEsEspecial negocioComprendidoEnEspecial : Bool) : Bool :=
  segundoMandatoEsEspecial && !negocioComprendidoEnEspecial

/-- Art. 2069 CC: revocación surte efecto desde que el mandatario tuvo conocimiento de ella. -/
def revocacionSurteEfectoArt2069 (mandatarioTuvoConocimiento : Bool) : Bool :=
  mandatarioTuvoConocimiento

/-- Art. 2070 CC: derecho de restitución de instrumentos al revocar y obligación de copia justificativa. -/
def debeEntregarCopiaJustificativaArt2070 (mandatarioExigioCopia : Bool) : Bool :=
  mandatarioExigioCopia

/-- Art. 2071 CC: renuncia del mandatario sin responsabilidad exige tiempo razonable o imposibilidad/grave
    perjuicio propio. -/
def renunciaMandatarioSinPerjuiciosArt2071
    (transcurrioTiempoRazonable imposibilidadEnfermedadOGravePerjuicioPropio : Bool) : Bool :=
  transcurrioTiempoRazonable || imposibilidadEnfermedadOGravePerjuicioPropio

/-- Art. 2072 CC: sabida la muerte del mandante cesa el mandatario, salvo perjuicio a herederos. -/
def debeFinalizarGestionTrasMuerteArt2072 (suspenderCausaPerjuicioHerederos : Bool) : Bool :=
  suspenderCausaPerjuicioHerederos

/-- Art. 2073 CC: subsistencia post mortem del mandato destinado a ejecutarse después o mandato para
    pleitos ya empezado a desempeñar. -/
def subsisteMandatoPostMuerteMandanteArt2073
    (destinadoAEjecutarseDespues mandatoPleitosYaEmpezado : Bool) : Bool :=
  destinadoAEjecutarseDespues || mandatoPleitosYaEmpezado

/-- Art. 2074 CC: responsabilidad de herederos hábiles o administradores sucesores por omitir aviso
    inmediato y providencias tras fallecimiento/incapacidad del mandatario. -/
def sucesoresMandatarioResponsablesArt2074 (dieronAvisoInmediatoYProvidencias : Bool) : Bool :=
  !dieronAvisoInmediatoYProvidencias

/-- Art. 2075 CC: mandato conjunto de dos o más mandatarios termina por falta de uno de ellos. -/
def terminaPorFaltaCoMandatarioArt2075 (obligadosAObrarConjuntamente faltoUnoDeEllos : Bool) : Bool :=
  obligadosAObrarConjuntamente && faltoUnoDeEllos

/-- Art. 2076 CC: validez frente a terceros de buena fe tras expiración ignorada o conocida del mandato. -/
def contratoPostExpiracionObligaMandanteArt2076
    (terceroBuenaFe notificadoPublicoOPareceProbableConocimiento : Bool) : Bool :=
  terceroBuenaFe && !notificadoPublicoOPareceProbableConocimiento

/-- Art. 2077 CC: comodato se perfecciona por la tradición gratuita de especie mueble o raíz. -/
def comodatoPerfeccionadoArt2077 (gratuito tradicionRealizada : Bool) : Bool :=
  gratuito && tradicionRealizada

/-- Art. 2078 CC: admisibilidad de prueba testimonial en comodato cualquiera que sea el valor. -/
def admitePruebaTestimonialComodatoArt2078 (_valorCosaCentavos : CentavosUSD) : Bool :=
  true

/-- Art. 2079 CC: ejercicio de derechos del comodante restringido solo en lo incompatible con el uso
    concedido al comodatario. -/
def comodantePuedeEjercerDerechoArt2079 (incompatibleConUsoConcedido : Bool) : Bool :=
  !incompatibleConUsoConcedido

/-- Art. 2080 CC: restitución inmediata e indemnización por empleo fuera del uso convenido u ordinario. -/
def procedeRestitucionInmediataPorUsoIndebidoArt2080 (usoConformeConvenioUOrdinario : Bool) : Bool :=
  !usoConformeConvenioUOrdinario

/-- Art. 2081 CC: responsabilidad del comodatario por caso fortuito en los 4 supuestos legales. -/
def respondeComodatarioCasoFortuitoArt2081
    (usoIndebidoOMoraSinEquivalencia culpaLevisima prefirioCosaPropia pactoCasoFortuito : Bool) : Bool :=
  usoIndebidoOMoraSinEquivalencia || culpaLevisima || prefirioCosaPropia || pactoCasoFortuito

/-- Art. 2082 CC: graduación de culpa del comodatario según en beneficio de quién se pacta el comodato. -/
def culpaExigibleComodatarioArt2082 (ben : BeneficiarioComodatoArt2082) : NivelCulpaCivilArt2033 :=
  match ben with
  | .soloComodatario => .levisima
  | .ambasPartes => .leve
  | .soloComodante => .graveOLata

/-- Art. 2083 CC: restitución anticipada del comodato antes del tiempo estipulado en los 3 casos legales. -/
def exigibleRestitucionAnticipadaArt2083
    (muerteSalvoServicioNoDiferible necesidadImprevistaYUrgenteComodante finOInaplicabilidadServicio : Bool) : Bool :=
  muerteSalvoServicioNoDiferible || necesidadImprevistaYUrgenteComodante || finOInaplicabilidadServicio

/-- Art. 2084 CC: validez de la restitución al comodante, representante o incapaz que prestó con permiso. -/
def restitucionComodatoValidaArt2084
    (aComodanteORepresentante prestadaPorIncapazConPermisoRepresentante : Bool) : Bool :=
  aComodanteORepresentante || prestadaPorIncapazConPermisoRepresentante

/-- Art. 2085 CC: prohibición de retener cosa prestada por deudas del comodante salvo Art. 2096. -/
def retencionComodatarioPermitidaArt2085 (esPorIndemnizacionArt2096 : Bool) : Bool :=
  esPorIndemnizacionArt2096

/-- Art. 2086 CC: deber de suspender restitución y denunciar al dueño cuando cosa es perdida, hurtada,
    robada o embargada judicialmente. -/
def debeSuspenderRestitucionCosaAjenaArt2086
    (perdidaHurtadaORobada embargadaJudicialmente : Bool) : Bool :=
  perdidaHurtadaORobada || embargadaJudicialmente

/-- Art. 2087 CC: obligación de suspender restitución y consignar ante juez armas ofensivas, uso
    delictuoso o comodante que perdió el juicio sin curador. -/
def debePonerADisposicionJuezArt2087
    (armaOfensivaOUsoDelictuoso comodantePerdioJuicioSinCurador : Bool) : Bool :=
  armaOfensivaOUsoDelictuoso || comodantePerdioJuicioSinCurador

/-- Art. 2088 CC: cesación de obligación de restituir si comodatario descubre ser dueño y lo prueba
    breve y sumariamente ante disputa. -/
def cesaObligacionRestituirPorDominioPropioArt2088
    (comodatarioEsDueno comodanteDisputa pruebaBreveYSumaria : Bool) : Bool :=
  comodatarioEsDueno && (!comodanteDisputa || pruebaBreveYSumaria)

/-- Art. 2089 CC: herederos del comodatario no continúan uso salvo servicio particular no diferible. -/
def herederosComodatarioContinuanUsoArt2089 (servicioParticularNoDiferible : Bool) : Bool :=
  servicioParticularNoDiferible

/-- Art. 2090 CC: régimen ante enajenación de cosa prestada por herederos del comodatario. -/
def regimenEnajenacionHerederosArt2090 (conocianPrestamo : Bool) : RegimenEnajenacionHerederosArt2090 :=
  if conocianPrestamo then .resarcimientoTotalYAccionPenal else .justoPrecioOCesionAcciones

/-- Art. 2091 CC: acción de perjuicios contra comodante por cosa ajena reclamada solo si sabía y no advirtió. -/
def comodanteDebePerjuiciosEviccionArt2091 (comodanteSabiaQueEraAjena advirtioAlComodatario : Bool) : Bool :=
  comodanteSabiaQueEraAjena && !advirtioAlComodatario

/-- Art. 2092 CC: solidaridad de todos los comodatarios cuando la cosa se presta a muchos (`≥ 2`). -/
def minComodatariosSolidariosArt2092 : Nat := 2

def solidaridadComodatariosArt2092 (numComodatarios : Nat) : Bool :=
  decide (numComodatarios ≥ minComodatariosSolidariosArt2092)

/-- Art. 2093 CC: el comodato no se extingue por muerte del comodante. -/
def comodatoExtinguidoPorMuerteComodanteArt2093 (_murioComodante : Bool) : Bool :=
  false

/-- Art. 2094 CC: obligación del comodante de reembolsar expensas extraordinarias necesarias y urgentes. -/
def comodanteDebeExpensasArt2094
    (noEsOrdinariaConservacion necesariaYUrgenteSinConsultaPresumible : Bool) : Bool :=
  noEsOrdinariaConservacion && necesariaYUrgenteSinConsultaPresumible

/-- Art. 2095 CC: los 3 requisitos copulativos para indemnizar mala calidad o condición de la cosa. -/
def comodanteIndemnizaMalaCalidadArt2095
    (probablementeOcasionabaPerjuicios conocidaYNoDeclaradaPorComodante noCognoscibleConMedianoCuidado : Bool) : Bool :=
  probablementeOcasionabaPerjuicios && conocidaYNoDeclaradaPorComodante && noCognoscibleConMedianoCuidado

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque19 (110/110 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-1986", categoria := .regla_determinista, resumen := "Aportes en propiedad o usufructo y pertenencia de frutos a la sociedad desde el aporte.", funcionesAsociadas := ["TipoAporteSocialArt1986", "frutosPertenecenASociedadArt1986"] }
  , { unidadId := "art-1987", categoria := .regla_determinista, resumen := "Resarcimiento de perjuicios por retardo aún leve en entrega de aporte o servicio industrial.", funcionesAsociadas := ["respondePerjuiciosRetardoAporteArt1987"] }
  , { unidadId := "art-1988", categoria := .regla_mixta, resumen := "Riesgo y restitución según aporte sea propiedad, usufructo o cosas fungibles/tasadas.", funcionesAsociadas := ["CategoriaBienAportadoArt1988", "RegimenRiesgoAporteArt1988", "riesgoYRestitucionAporteArt1988"] }
  , { unidadId := "art-1989", categoria := .regla_determinista, resumen := "Obligación de pleno saneamiento por evicción de cuerpo cierto aportado.", funcionesAsociadas := ["obligadoSaneamientoEviccionArt1989"] }
  , { unidadId := "art-1990", categoria := .regla_determinista, resumen := "Distinción entre precio fijo por industria (no socio) y cuota eventual de beneficios.", funcionesAsociadas := ["ModalidadSocioIndustrialArt1990", "EfectoSocioIndustrialArt1990", "regimenSocioIndustrialArt1990"] }
  , { unidadId := "art-1991", categoria := .regla_derrotable, resumen := "Límite de aporte exigible y retiro por mutación de circunstancias que exige aumento.", funcionesAsociadas := ["obligadoAumentarAporteORetiroArt1991"] }
  , { unidadId := "art-1992", categoria := .regla_determinista, resumen := "Consentimiento unánime para incorporar tercero a la sociedad versus sociedad particular sobre cuota propia.", funcionesAsociadas := ["incorporacionTerceroValidaArt1992"] }
  , { unidadId := "art-1993", categoria := .regla_determinista, resumen := "Reembolso e indemnización de gestiones sociales legítimas y prorrata con reparto de insolvencia.", funcionesAsociadas := ["derechoReembolsoYProrrataArt1993"] }
  , { unidadId := "art-1994", categoria := .regla_determinista, resumen := "Deber de comunicar cuota cobrada de crédito social ante insolvencia frente a consocios.", funcionesAsociadas := ["debeComunicarCuotaCobradaArt1994"] }
  , { unidadId := "art-1995", categoria := .regla_determinista, resumen := "Pertenencia común de productos de gestiones sin mayor beneficio por gestión más lucrativa.", funcionesAsociadas := ["mayorBeneficioIndividualPorGestionLucrativaArt1995"] }
  , { unidadId := "art-1996", categoria := .regla_determinista, resumen := "Regla de imputación a prorrata en cobros de socio administrador frente a deudor común.", funcionesAsociadas := ["ReglaImputacionDeudaArt1996", "reglaImputacionPagoDeudorComunArt1996"] }
  , { unidadId := "art-1997", categoria := .regla_derrotable, resumen := "Responsabilidad por culpa leve sin compensación salvo emolumentos de industria ajena al fondo.", funcionesAsociadas := ["puedeCompensarPerjuiciosConEmolumentosArt1997"] }
  , { unidadId := "art-1998", categoria := .regla_mixta, resumen := "Obligación frente a terceros por contratos en nombre propio, social con poder o sin poder hasta beneficio.", funcionesAsociadas := ["AlcanceObligacionTercerosArt1998", "obligaSociedadFrenteATercerosArt1998"] }
  , { unidadId := "art-1999", categoria := .regla_determinista, resumen := "División a prorrata en sociedad colectiva y requisitos para solidaridad.", funcionesAsociadas := ["respondeSolidariamenteSocioColectivoArt1999"] }
  , { unidadId := "art-2000", categoria := .regla_derrotable, resumen := "Límites de acción de acreedores personales del socio sobre bienes introducidos a la sociedad.", funcionesAsociadas := ["accionAcreedorPersonalSobreBienesSocialesArt2000"] }
  , { unidadId := "art-2001", categoria := .no_operativa, resumen := "Remisión pura al parágrafo 2o. sobre responsabilidad de socios comanditarios o accionistas.", funcionesAsociadas := [] }
  , { unidadId := "art-2002", categoria := .regla_determinista, resumen := "Disolución por plazo/condición, prórroga unánime y exención de codeudores no adherentes.", funcionesAsociadas := ["codeudorRespondeEnProrrogaArt2002"] }
  , { unidadId := "art-2003", categoria := .regla_determinista, resumen := "Disolución por finalización del negocio o llegada de día cierto prefijado sin prórroga.", funcionesAsociadas := ["sociedadDisueltaPorNegocioOPlazoArt2003"] }
  , { unidadId := "art-2004", categoria := .regla_derrotable, resumen := "Disolución por insolvencia, extinción total o extinción parcial que impide continuar útilmente.", funcionesAsociadas := ["sociedadDisueltaPorInsolvenciaOExtincionArt2004"] }
  , { unidadId := "art-2005", categoria := .regla_determinista, resumen := "Derecho de los consocios a disolver ante incumplimiento culpable del aporte prometido.", funcionesAsociadas := ["facultadDisolverPorFaltaAporteArt2005"] }
  , { unidadId := "art-2006", categoria := .regla_derrotable, resumen := "Efecto de pérdida de cosa aportada en propiedad frente a pérdida de cosa aportada en usufructo.", funcionesAsociadas := ["subsisteSociedadTrasPerecimientoArt2006"] }
  , { unidadId := "art-2007", categoria := .regla_derrotable, resumen := "Disolución por muerte de socio con salvedad de pacto, ley e ignorancia de administradores.", funcionesAsociadas := ["EfectoMuerteSocioArt2007", "efectoMuerteSocioArt2007"] }
  , { unidadId := "art-2008", categoria := .regla_determinista, resumen := "Presunción de continuación con herederos en arrendamiento de inmuebles, minas y anónimas.", funcionesAsociadas := ["ObjetoSociedadContinuacionArt2008", "subentiendeContinuacionHerederosArt2008"] }
  , { unidadId := "art-2009", categoria := .regla_determinista, resumen := "Derechos y concurrencia de herederos en la liquidación o continuación social.", funcionesAsociadas := ["herederoEntraEnSociedadArt2009"] }
  , { unidadId := "art-2010", categoria := .regla_derrotable, resumen := "Expiración por incapacidad superveniente o insolvencia salvo continuación con curador o acreedores.", funcionesAsociadas := ["expiraPorIncapacidadOInsolvenciaArt2010"] }
  , { unidadId := "art-2011", categoria := .regla_determinista, resumen := "Disolución en cualquier tiempo por consentimiento unánime de los socios.", funcionesAsociadas := ["expiraPorConsentimientoUnanimeArt2011"] }
  , { unidadId := "art-2012", categoria := .regla_derrotable, resumen := "Renuncia del socio y restricciones por tiempo fijo o negocio limitado salvo grave motivo.", funcionesAsociadas := ["renunciaSocioEfectivaArt2012"] }
  , { unidadId := "art-2013", categoria := .regla_determinista, resumen := "Requisito de notificación a todos los socios o administrador exclusivo para eficacia de renuncia.", funcionesAsociadas := ["renunciaSurteEfectoPorNotificacionArt2013"] }
  , { unidadId := "art-2014", categoria := .regla_determinista, resumen := "Invalidez de la renuncia de mala fe o intempestiva.", funcionesAsociadas := ["renunciaValidaSinVicioArt2014"] }
  , { unidadId := "art-2015", categoria := .regla_determinista, resumen := "Caracterización y sanciones de la renuncia de mala fe para apropiarse ganancia social.", funcionesAsociadas := ["sancionRenunciaMalaFeArt2015"] }
  , { unidadId := "art-2016", categoria := .regla_determinista, resumen := "Caracterización y efectos de la renuncia intempestiva perjudicial.", funcionesAsociadas := ["sancionYContinuidadIntempestivaArt2016"] }
  , { unidadId := "art-2017", categoria := .regla_determinista, resumen := "Extensión del régimen de renuncia al socio que se retira de hecho.", funcionesAsociadas := ["retiroDeHechoSujetoASancionArt2017"] }
  , { unidadId := "art-2018", categoria := .regla_determinista, resumen := "Oponibilidad de disolución a terceros: día cierto, periódico, carteles en 3 parajes o noticia.", funcionesAsociadas := ["minCartelesParajesCantonArt2018", "disolucionOponibleTercerosArt2018"] }
  , { unidadId := "art-2019", categoria := .regla_determinista, resumen := "Aplicación supletoria de reglas de partición hereditaria a la división del haber social.", funcionesAsociadas := ["aplicaReglasParticionHereditariaArt2019"] }
  , { unidadId := "art-2020", categoria := .definicion, resumen := "Definición del contrato de mandato, mandante y mandatario.", funcionesAsociadas := ["esMandatoDefinidoArt2020"] }
  , { unidadId := "art-2021", categoria := .regla_determinista, resumen := "Carácter gratuito o remunerado del mandato y fuentes de determinación del honorario.", funcionesAsociadas := ["mandatoValidoPorRemuneracionArt2021"] }
  , { unidadId := "art-2022", categoria := .regla_determinista, resumen := "Sujeción de profesiones de largos estudios o representación a las reglas del mandato.", funcionesAsociadas := ["sujetoAReglasMandatoArt2022"] }
  , { unidadId := "art-2023", categoria := .regla_derrotable, resumen := "Mero consejo sin obligación salvo indemnización si es dado maliciosamente.", funcionesAsociadas := ["generaIndemnizacionConsejoArt2023"] }
  , { unidadId := "art-2024", categoria := .regla_determinista, resumen := "Calificación del mandato según interés de partes o terceros y agencia oficiosa sin autorización.", funcionesAsociadas := ["CalificacionMandatoArt2020", "calificarEncargoArt2024"] }
  , { unidadId := "art-2025", categoria := .estandar_abierto { unidadId := "art-2025", conceptoIndeterminado := "Apreciación judicial de si los términos de una recomendación envuelven mandato", motivoAbstencion := "Valoración contextual libre de las circunstancias e intención contractual.", autoridadInterprete := "Juez civil competente" }, resumen := "Criterio judicial para distinguir simple recomendación de mandato.", funcionesAsociadas := [] }
  , { unidadId := "art-2026", categoria := .regla_determinista, resumen := "Conversión en agente oficioso del mandatario de buena fe en mandato nulo o necesidad imperiosa.", funcionesAsociadas := ["convierteEnAgenteOficiosoArt2026"] }
  , { unidadId := "art-2027", categoria := .regla_mixta, resumen := "Libertad formal del encargo y restricciones legales de prueba testimonial o instrumento auténtico.", funcionesAsociadas := ["formaYPruebaMandatoValidaArt2027"] }
  , { unidadId := "art-2028", categoria := .regla_derrotable, resumen := "Perfeccionamiento por aceptación expresa o tácita y retractación antes de perder aptitud.", funcionesAsociadas := ["retractacionMandatarioSinResponsabilidadArt2028"] }
  , { unidadId := "art-2029", categoria := .regla_mixta, resumen := "Aceptación por silencio tras término razonable en profesionales y deber de medidas urgentes.", funcionesAsociadas := ["silencioEquivaleAceptacionYDeberUrgenteArt2029"] }
  , { unidadId := "art-2030", categoria := .regla_determinista, resumen := "Admisión de pluralidad de mandantes y mandatarios (≥ 1).", funcionesAsociadas := ["minPartesMandatoArt2030", "pluralidadMandatoValidaArt2030"] }
  , { unidadId := "art-2031", categoria := .regla_determinista, resumen := "División de gestión entre mandatarios y nulidad de actuación separada si fue prohibida.", funcionesAsociadas := ["actoMandatarioSeparadoValidoArt2031"] }
  , { unidadId := "art-2032", categoria := .regla_determinista, resumen := "Validez frente a terceros de actos del mandatario menor de edad.", funcionesAsociadas := ["actoMandatarioMenorObligaTercerosArt2032"] }
  , { unidadId := "art-2033", categoria := .regla_mixta, resumen := "Responsabilidad por culpa leve del mandatario y su agravación o atenuación.", funcionesAsociadas := ["NivelCulpaCivilArt2033", "nivelCulpaMandatarioArt2033"] }
  , { unidadId := "art-2034", categoria := .definicion, resumen := "Clasificación del mandato en especial y general.", funcionesAsociadas := ["ClasificacionMandatoArt2034", "clasificarMandatoArt2034"] }
  , { unidadId := "art-2035", categoria := .regla_derrotable, resumen := "Sujeción rigurosa a los términos del mandato salvo autorización legal.", funcionesAsociadas := ["actuacionMandatarioLicitaArt2035"] }
  , { unidadId := "art-2036", categoria := .regla_determinista, resumen := "Facultades naturales de administración ordinaria versus exigencia de poder especial.", funcionesAsociadas := ["cubiertoPorAdministracionOrdinariaArt2036"] }
  , { unidadId := "art-2037", categoria := .regla_determinista, resumen := "Límites de la facultad de libre administración y prohibición de alterar sustancia.", funcionesAsociadas := ["autorizadoPorLibreAdministracionArt2037"] }
  , { unidadId := "art-2038", categoria := .regla_derrotable, resumen := "Observancia de sustancia y medios, con uso excepcional de medios equivalentes por necesidad.", funcionesAsociadas := ["mediosEquivalentesPermitidosArt2038"] }
  , { unidadId := "art-2039", categoria := .regla_derrotable, resumen := "Facultad de delegar el encargo y responsabilidad del mandatario por hechos del delegado.", funcionesAsociadas := ["mandatarioRespondePorDelegadoArt2039"] }
  , { unidadId := "art-2040", categoria := .regla_determinista, resumen := "Inoponibilidad frente al mandante de la delegación no autorizada ni ratificada.", funcionesAsociadas := ["terceroTieneAccionContraMandantePorDelegadoArt2040"] }
  , { unidadId := "art-2041", categoria := .regla_determinista, resumen := "Constitución de nuevo mandato directo cuando se autoriza delegación a persona determinada.", funcionesAsociadas := ["nuevoMandatoDirectoPorDelegacionArt2041"] }
  , { unidadId := "art-2042", categoria := .regla_determinista, resumen := "Ejercicio directo por el mandante de las acciones del mandatario contra el delegado.", funcionesAsociadas := ["mandanteEjerceAccionesContraDelegadoArt2042"] }
  , { unidadId := "art-2043", categoria := .regla_derrotable, resumen := "Excepción de ligeras gratificaciones acostumbradas a la inhabilidad para donar.", funcionesAsociadas := ["donacionMandatarioPermitidaArt2043"] }
  , { unidadId := "art-2044", categoria := .regla_determinista, resumen := "Requisitos de designación suficiente y correspondencia para aceptación válida por mandatario.", funcionesAsociadas := ["aceptacionPagoMandatarioValidaArt2044"] }
  , { unidadId := "art-2045", categoria := .regla_determinista, resumen := "Autonomía entre transigir y comprometer, y carácter subsidiario del juramento decisorio.", funcionesAsociadas := ["puedeComprometerYDeferirJuramentoArt2045"] }
  , { unidadId := "art-2046", categoria := .regla_determinista, resumen := "Inclusión de la facultad de recibir el precio en el poder especial para vender.", funcionesAsociadas := ["puedeRecibirPrecioVentaArt2046"] }
  , { unidadId := "art-2047", categoria := .regla_determinista, resumen := "Independencia mutua entre facultad de hipotecar y facultad de vender.", funcionesAsociadas := ["facultadHipotecarOVenderIndependienteArt2047"] }
  , { unidadId := "art-2048", categoria := .regla_derrotable, resumen := "Prohibición de autocontratación en compraventa sin aprobación expresa del mandante.", funcionesAsociadas := ["autocontratoCompraventaPermitidoArt2048"] }
  , { unidadId := "art-2049", categoria := .regla_derrotable, resumen := "Reglas sobre autopréstamo según el encargo sea tomar dinero o colocarlo a interés.", funcionesAsociadas := ["autoprestamoMandatarioPermitidoArt2049"] }
  , { unidadId := "art-2050", categoria := .regla_derrotable, resumen := "Autorización expresa para colocar dineros a interés y abono de mayor interés obtenido.", funcionesAsociadas := ["colocacionYRetencionExcesoArt2050"] }
  , { unidadId := "art-2051", categoria := .regla_determinista, resumen := "Imputación al mandatario de diferencia desfavorable y prohibición de apropiarse excedente.", funcionesAsociadas := ["diferenciaImputableAMandatarioArt2051"] }
  , { unidadId := "art-2052", categoria := .estandar_abierto { unidadId := "art-2052", conceptoIndeterminado := "Interpretación con alguna más latitud ante imposibilidad de consulta", motivoAbstencion := "Estándar hermenéutico cualitativo dependiente de las circunstancias fácticas de incomunicación.", autoridadInterprete := "Juez civil competente" }, resumen := "Criterio interpretativo de mayor latitud por imposibilidad de consultar al mandante.", funcionesAsociadas := [] }
  , { unidadId := "art-2053", categoria := .regla_determinista, resumen := "Deber de abstenerse de ejecutar mandato manifiestamente pernicioso al mandante.", funcionesAsociadas := ["debeAbstenerseMandatarioArt2053"] }
  , { unidadId := "art-2054", categoria := .regla_mixta, resumen := "Actuación ante imposibilidad de cumplir instrucciones y carga probatoria de fuerza mayor.", funcionesAsociadas := ["actuacionAnteImposibilidadArt2054"] }
  , { unidadId := "art-2055", categoria := .regla_determinista, resumen := "Inoponibilidad frente al mandante de contratos celebrados por el mandatario a nombre propio.", funcionesAsociadas := ["obligaMandanteFrenteTercerosArt2055"] }
  , { unidadId := "art-2056", categoria := .regla_determinista, resumen := "Pacto especial de solvencia que constituye principal deudor al mandatario aún por caso fortuito.", funcionesAsociadas := ["respondeCasoFortuitoPorPactoSolvenciaArt2056"] }
  , { unidadId := "art-2057", categoria := .regla_derrotable, resumen := "Riesgo de especies metálicas en poder del mandatario salvo envase sellado o prueba inequívoca.", funcionesAsociadas := ["perecenEspeciesParaMandatarioArt2057"] }
  , { unidadId := "art-2058", categoria := .regla_determinista, resumen := "Responsabilidad frente a terceros del mandatario que excede límites de su mandato.", funcionesAsociadas := ["mandatarioExcedidoRespondeATercerosArt2058"] }
  , { unidadId := "art-2059", categoria := .regla_derrotable, resumen := "Deber de rendición de cuentas documentadas y subsistencia de cargos justificados.", funcionesAsociadas := ["exoneradoDeCargosJustificadosArt2059"] }
  , { unidadId := "art-2060", categoria := .regla_determinista, resumen := "Intereses corrientes por uso propio de dineros del mandante y por mora en saldo.", funcionesAsociadas := ["debeInteresesMandatarioArt2060"] }
  , { unidadId := "art-2061", categoria := .regla_determinista, resumen := "Responsabilidad por lo recibido en razón del mandato y lo dejado de percibir por culpa.", funcionesAsociadas := ["responsablePorCobrosMandatarioArt2061"] }
  , { unidadId := "art-2062", categoria := .regla_derrotable, resumen := "Obligaciones del mandante sin exoneración por mal éxito salvo culpa del mandatario.", funcionesAsociadas := ["mandanteExoneradoPorMalExitoArt2062"] }
  , { unidadId := "art-2063", categoria := .regla_determinista, resumen := "Facultad del mandatario de desistir del encargo ante incumplimiento del mandante.", funcionesAsociadas := ["mandatarioPuedeDesistirArt2063"] }
  , { unidadId := "art-2064", categoria := .regla_determinista, resumen := "Obligación del mandante por actos dentro de límites o ratificados expresa o tácitamente.", funcionesAsociadas := ["mandanteObligadoPorActosArt2064"] }
  , { unidadId := "art-2065", categoria := .regla_determinista, resumen := "Efecto limitado al provecho en ejecuciones parciales prohibidas.", funcionesAsociadas := ["ejecucionParcialObligaMandanteArt2065"] }
  , { unidadId := "art-2066", categoria := .regla_determinista, resumen := "Derecho de retención del mandatario sobre efectos entregados para seguridad de prestaciones.", funcionesAsociadas := ["mandatarioPuedeRetenerEfectosArt2066"] }
  , { unidadId := "art-2067", categoria := .definicion, resumen := "Causales taxativas de terminación del mandato.", funcionesAsociadas := ["CausalTerminacionMandatoArt2067", "mandatoTerminadoPorCausalArt2067"] }
  , { unidadId := "art-2068", categoria := .regla_determinista, resumen := "Revocación expresa o tácita y subsistencia del mandato general fuera del especial posterior.", funcionesAsociadas := ["subsisteMandatoGeneralArt2068"] }
  , { unidadId := "art-2069", categoria := .regla_determinista, resumen := "Revocación ad nutum eficaz desde conocimiento del mandatario.", funcionesAsociadas := ["revocacionSurteEfectoArt2069"] }
  , { unidadId := "art-2070", categoria := .regla_determinista, resumen := "Restitución de instrumentos al revocar y copia firmada o autenticada para descargo.", funcionesAsociadas := ["debeEntregarCopiaJustificativaArt2070"] }
  , { unidadId := "art-2071", categoria := .regla_derrotable, resumen := "Plazo razonable en renuncia del mandatario salvo imposibilidad o grave perjuicio propio.", funcionesAsociadas := ["renunciaMandatarioSinPerjuiciosArt2071"] }
  , { unidadId := "art-2072", categoria := .regla_derrotable, resumen := "Cesación por muerte del mandante salvo deber de concluir gestión para evitar perjuicio.", funcionesAsociadas := ["debeFinalizarGestionTrasMuerteArt2072"] }
  , { unidadId := "art-2073", categoria := .regla_determinista, resumen := "Subsistencia del mandato post mortem y del mandato para pleitos ya empezado.", funcionesAsociadas := ["subsisteMandatoPostMuerteMandanteArt2073"] }
  , { unidadId := "art-2074", categoria := .regla_determinista, resumen := "Deber de aviso inmediato y conservación por herederos y sucesores del mandatario.", funcionesAsociadas := ["sucesoresMandatarioResponsablesArt2074"] }
  , { unidadId := "art-2075", categoria := .regla_determinista, resumen := "Terminación por falta de uno de los mandatarios obligados a obrar conjuntamente.", funcionesAsociadas := ["terminaPorFaltaCoMandatarioArt2075"] }
  , { unidadId := "art-2076", categoria := .regla_mixta, resumen := "Protección de terceros de buena fe tras expiración ignorada o conocida con excepción prudencial.", funcionesAsociadas := ["contratoPostExpiracionObligaMandanteArt2076"] }
  , { unidadId := "art-2077", categoria := .definicion, resumen := "Definición y perfeccionamiento real del comodato o préstamo de uso.", funcionesAsociadas := ["comodatoPerfeccionadoArt2077"] }
  , { unidadId := "art-2078", categoria := .regla_determinista, resumen := "Admisibilidad amplia de prueba testimonial en el comodato sin límite de cuantía.", funcionesAsociadas := ["admitePruebaTestimonialComodatoArt2078"] }
  , { unidadId := "art-2079", categoria := .regla_determinista, resumen := "Conservación de derechos del comodante salvo incompatibilidad con uso concedido.", funcionesAsociadas := ["comodantePuedeEjercerDerechoArt2079"] }
  , { unidadId := "art-2080", categoria := .regla_determinista, resumen := "Límite del uso convenido u ordinario y restitución inmediata por contravención.", funcionesAsociadas := ["procedeRestitucionInmediataPorUsoIndebidoArt2080"] }
  , { unidadId := "art-2081", categoria := .regla_derrotable, resumen := "Cuidado de culpa levísima y excepciones de responsabilidad por caso fortuito.", funcionesAsociadas := ["respondeComodatarioCasoFortuitoArt2081"] }
  , { unidadId := "art-2082", categoria := .regla_determinista, resumen := "Graduación de culpa del comodatario según interés exclusivo o común de las partes.", funcionesAsociadas := ["BeneficiarioComodatoArt2082", "culpaExigibleComodatarioArt2082"] }
  , { unidadId := "art-2083", categoria := .regla_derrotable, resumen := "Tiempo de restitución y tres causales de restitución anticipada.", funcionesAsociadas := ["exigibleRestitucionAnticipadaArt2083"] }
  , { unidadId := "art-2084", categoria := .regla_determinista, resumen := "Legitimación para recibir la restitución del comodato incluso respecto de incapaz autorizado.", funcionesAsociadas := ["restitucionComodatoValidaArt2084"] }
  , { unidadId := "art-2085", categoria := .regla_derrotable, resumen := "Prohibición de retención por deudas del comodante salvo indemnizaciones del Art. 2096.", funcionesAsociadas := ["retencionComodatarioPermitidaArt2085"] }
  , { unidadId := "art-2086", categoria := .regla_derrotable, resumen := "Suspensión de restitución por cosa perdida, hurtada, robada o embargada y aviso al dueño.", funcionesAsociadas := ["debeSuspenderRestitucionCosaAjenaArt2086"] }
  , { unidadId := "art-2087", categoria := .regla_determinista, resumen := "Consignación judicial obligatoria de armas ofensivas, objetos delictuosos o comodante sin curador.", funcionesAsociadas := ["debePonerADisposicionJuezArt2087"] }
  , { unidadId := "art-2088", categoria := .regla_derrotable, resumen := "Cesación del deber de restituir al descubrir dominio propio probado sumariamente.", funcionesAsociadas := ["cesaObligacionRestituirPorDominioPropioArt2088"] }
  , { unidadId := "art-2089", categoria := .regla_derrotable, resumen := "Transmisión hereditaria de obligaciones sin continuación de uso salvo servicio no diferible.", funcionesAsociadas := ["herederosComodatarioContinuanUsoArt2089"] }
  , { unidadId := "art-2090", categoria := .regla_determinista, resumen := "Responsabilidad civil o penal de herederos del comodatario que enajenan la cosa prestada.", funcionesAsociadas := ["RegimenEnajenacionHerederosArt2090", "regimenEnajenacionHerederosArt2090"] }
  , { unidadId := "art-2091", categoria := .regla_derrotable, resumen := "Exclusión de perjuicios contra comodante por cosa ajena salvo conocimiento no advertido.", funcionesAsociadas := ["comodanteDebePerjuiciosEviccionArt2091"] }
  , { unidadId := "art-2092", categoria := .regla_determinista, resumen := "Responsabilidad solidaria cuando la cosa es prestada a pluralidad de comodatarios (≥ 2).", funcionesAsociadas := ["minComodatariosSolidariosArt2092", "solidaridadComodatariosArt2092"] }
  , { unidadId := "art-2093", categoria := .regla_determinista, resumen := "Subsistencia del comodato frente a la muerte del comodante.", funcionesAsociadas := ["comodatoExtinguidoPorMuerteComodanteArt2093"] }
  , { unidadId := "art-2094", categoria := .regla_determinista, resumen := "Reembolso de expensas extraordinarias necesarias y urgentes hechas para conservación.", funcionesAsociadas := ["comodanteDebeExpensasArt2094"] }
  , { unidadId := "art-2095", categoria := .regla_determinista, resumen := "Requisitos copulativos de indemnización por mala calidad o condición de la cosa prestada.", funcionesAsociadas := ["comodanteIndemnizaMalaCalidadArt2095"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cc_b19_gestion_lucrativa_sin_mayor_beneficio_art1995 :
    ∀ (b : Bool), mayorBeneficioIndividualPorGestionLucrativaArt1995 b = ⟨0⟩ := by
  intro b
  rfl

theorem thm_cc_b19_autocontrato_compraventa_exige_aprobacion_art2048 :
    autocontratoCompraventaPermitidoArt2048 false = false := by
  rfl

theorem thm_cc_b19_diferencia_favorable_no_imputable_art2051 :
    ∀ (des obt : CentavosUSD),
      des.valor ≤ obt.valor →
      diferenciaImputableAMandatarioArt2051 des obt = ⟨0⟩ := by
  intro des obt hle
  unfold diferenciaImputableAMandatarioArt2051
  have hf : ¬ (obt.valor < des.valor) := by omega
  simp [hf]

theorem thm_cc_b19_comodato_subsiste_muerte_comodante_art2093 :
    ∀ (m : Bool), comodatoExtinguidoPorMuerteComodanteArt2093 m = false := by
  intro m
  rfl

theorem thm_cc_b19_disolucion_oponible_por_carteles_art2018 :
    ∀ (d p n : Bool) (k : Nat),
      k ≥ 3 →
      disolucionOponibleTercerosArt2018 d p k n = true := by
  intro d p n k hk
  unfold disolucionOponibleTercerosArt2018 minCartelesParajesCantonArt2018
  have hd : decide (k ≥ 3) = true := by
    simp only [decide_eq_true_eq]
    exact hk
  simp [hd]

theorem thm_cc_b19_solidaridad_comodatarios_pluralidad_art2092 :
    ∀ (n : Nat), n ≥ 2 → solidaridadComodatariosArt2092 n = true := by
  intro n hn
  unfold solidaridadComodatariosArt2092 minComodatariosSolidariosArt2092
  simp only [decide_eq_true_eq]
  exact hn

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    frutosPertenecenASociedadArt1986 .propiedad true = true ∧
    frutosPertenecenASociedadArt1986 .usufructo false = false ∧
    respondePerjuiciosRetardoAporteArt1987 true = true ∧
    respondePerjuiciosRetardoAporteArt1987 false = false ∧
    riesgoYRestitucionAporteArt1988 .propiedadGeneral = .riesgoSociedadSinRestitucionEspecie ∧
    riesgoYRestitucionAporteArt1988 .usufructoNoFungible = .riesgoSocioAportante ∧
    riesgoYRestitucionAporteArt1988 .usufructoFungibleODeteriorableOTasado = .propiedadSociedadConRestitucionValor ∧
    obligadoSaneamientoEviccionArt1989 true true = true ∧
    obligadoSaneamientoEviccionArt1989 true false = false ∧
    regimenSocioIndustrialArt1990 .cantidadFijaAunEnPerdida true = .precioIndustriaNoEsSocio ∧
    regimenSocioIndustrialArt1990 .cuotaBeneficioEventual true = .sinDerechoEnPerdida ∧
    regimenSocioIndustrialArt1990 .cuotaBeneficioEventual false = .participaEnBeneficio ∧
    obligadoAumentarAporteORetiroArt1991 true false false = false ∧
    obligadoAumentarAporteORetiroArt1991 true true false = true ∧
    incorporacionTerceroValidaArt1992 true false = false ∧
    incorporacionTerceroValidaArt1992 false false = true ∧
    derechoReembolsoYProrrataArt1993 true true = true ∧
    derechoReembolsoYProrrataArt1993 false true = false ∧
    debeComunicarCuotaCobradaArt1994 true true = true ∧
    debeComunicarCuotaCobradaArt1994 true false = false ∧
    mayorBeneficioIndividualPorGestionLucrativaArt1995 true = ⟨0⟩ ∧
    reglaImputacionPagoDeudorComunArt1996 true true true = .imputacionPorDeudor ∧
    reglaImputacionPagoDeudorComunArt1996 false true true = .prorrataEntreCreditos ∧
    reglaImputacionPagoDeudorComunArt1996 false true false = .cartaDePago ∧
    puedeCompensarPerjuiciosConEmolumentosArt1997 true = false ∧
    puedeCompensarPerjuiciosConEmolumentosArt1997 false = true := by
  decide

example :
    obligaSociedadFrenteATercerosArt1998 true true false = .obligaDirectamenteSociedad ∧
    obligaSociedadFrenteATercerosArt1998 true false true = .obligaSubsidiariamenteHastaBeneficio ∧
    obligaSociedadFrenteATercerosArt1998 false true true = .soloObligaAlSocioConAccionesIndirectas ∧
    respondeSolidariamenteSocioColectivoArt1999 true true = true ∧
    respondeSolidariamenteSocioColectivoArt1999 true false = false ∧
    accionAcreedorPersonalSobreBienesSocialesArt2000 false true = true ∧
    accionAcreedorPersonalSobreBienesSocialesArt2000 false false = false ∧
    codeudorRespondeEnProrrogaArt2002 true true = true ∧
    codeudorRespondeEnProrrogaArt2002 true false = false ∧
    sociedadDisueltaPorNegocioOPlazoArt2003 true false = true ∧
    sociedadDisueltaPorNegocioOPlazoArt2003 false false = false ∧
    sociedadDisueltaPorInsolvenciaOExtincionArt2004 false false true false = true ∧
    sociedadDisueltaPorInsolvenciaOExtincionArt2004 false false true true = false ∧
    facultadDisolverPorFaltaAporteArt2005 true = true ∧
    facultadDisolverPorFaltaAporteArt2005 false = false ∧
    subsisteSociedadTrasPerecimientoArt2006 .propiedad true false false = true ∧
    subsisteSociedadTrasPerecimientoArt2006 .usufructo true false false = false ∧
    efectoMuerteSocioArt2007 true false = .continuaPorPactoOLey ∧
    efectoMuerteSocioArt2007 false false = .continuaPorIgnoranciaAdministradores ∧
    efectoMuerteSocioArt2007 false true = .disuelta ∧
    subentiendeContinuacionHerederosArt2008 .arrendamientoInmueble = true ∧
    subentiendeContinuacionHerederosArt2008 .otroObjeto = false ∧
    herederoEntraEnSociedadArt2009 true false true = true ∧
    herederoEntraEnSociedadArt2009 true true true = false ∧
    expiraPorIncapacidadOInsolvenciaArt2010 true false = true ∧
    expiraPorIncapacidadOInsolvenciaArt2010 true true = false ∧
    expiraPorConsentimientoUnanimeArt2011 true = true ∧
    expiraPorConsentimientoUnanimeArt2011 false = false := by
  decide

example :
    renunciaSocioEfectivaArt2012 true false false = false ∧
    renunciaSocioEfectivaArt2012 true false true = true ∧
    renunciaSurteEfectoPorNotificacionArt2013 false true false = true ∧
    renunciaSurteEfectoPorNotificacionArt2013 false false false = false ∧
    renunciaValidaSinVicioArt2014 false false = true ∧
    renunciaValidaSinVicioArt2014 true false = false ∧
    sancionRenunciaMalaFeArt2015 true = true ∧
    sancionRenunciaMalaFeArt2015 false = false ∧
    sancionYContinuidadIntempestivaArt2016 true true = true ∧
    sancionYContinuidadIntempestivaArt2016 true false = false ∧
    retiroDeHechoSujetoASancionArt2017 true true = true ∧
    retiroDeHechoSujetoASancionArt2017 true false = false ∧
    disolucionOponibleTercerosArt2018 false false 2 false = false ∧
    disolucionOponibleTercerosArt2018 false false 3 false = true ∧
    disolucionOponibleTercerosArt2018 false false 4 false = true ∧
    aplicaReglasParticionHereditariaArt2019 true false = true ∧
    aplicaReglasParticionHereditariaArt2019 true true = false ∧
    esMandatoDefinidoArt2020 true true = true ∧
    esMandatoDefinidoArt2020 true false = false ∧
    mandatoValidoPorRemuneracionArt2021 true false = true ∧
    mandatoValidoPorRemuneracionArt2021 false false = false ∧
    sujetoAReglasMandatoArt2022 true false = true ∧
    sujetoAReglasMandatoArt2022 false false = false ∧
    generaIndemnizacionConsejoArt2023 true true = true ∧
    generaIndemnizacionConsejoArt2023 true false = false ∧
    calificarEncargoArt2024 false true false false = .meroConsejo ∧
    calificarEncargoArt2024 false false true false = .agenciaOficiosa ∧
    calificarEncargoArt2024 true false false false = .mandato := by
  decide

example :
    convierteEnAgenteOficiosoArt2026 true true false = true ∧
    convierteEnAgenteOficiosoArt2026 false true false = false ∧
    formaYPruebaMandatoValidaArt2027 true true false = true ∧
    formaYPruebaMandatoValidaArt2027 true false true = false ∧
    retractacionMandatarioSinResponsabilidadArt2028 true = true ∧
    retractacionMandatarioSinResponsabilidadArt2028 false = false ∧
    silencioEquivaleAceptacionYDeberUrgenteArt2029 true true true true = (true, true) ∧
    silencioEquivaleAceptacionYDeberUrgenteArt2029 false true true true = (false, false) ∧
    pluralidadMandatoValidaArt2030 0 1 = false ∧
    pluralidadMandatoValidaArt2030 1 1 = true ∧
    pluralidadMandatoValidaArt2030 2 2 = true ∧
    pluralidadMandatoValidaArt2030 1 0 = false ∧
    actoMandatarioSeparadoValidoArt2031 false true = false ∧
    actoMandatarioSeparadoValidoArt2031 false false = true ∧
    actoMandatarioMenorObligaTercerosArt2032 true = true ∧
    actoMandatarioMenorObligaTercerosArt2032 false = false ∧
    nivelCulpaMandatarioArt2033 false true = .leveAtenuada ∧
    nivelCulpaMandatarioArt2033 true false = .leve ∧
    clasificarMandatoArt2034 true = .general ∧
    clasificarMandatoArt2034 false = .especial ∧
    actuacionMandatarioLicitaArt2035 false true = true ∧
    actuacionMandatarioLicitaArt2035 false false = false ∧
    cubiertoPorAdministracionOrdinariaArt2036 true false = true ∧
    cubiertoPorAdministracionOrdinariaArt2036 false false = false ∧
    autorizadoPorLibreAdministracionArt2037 false false true = true ∧
    autorizadoPorLibreAdministracionArt2037 true false true = false ∧
    mediosEquivalentesPermitidosArt2038 true true = true ∧
    mediosEquivalentesPermitidosArt2038 true false = false ∧
    mandatarioRespondePorDelegadoArt2039 false false false = true ∧
    mandatarioRespondePorDelegadoArt2039 true false false = false ∧
    terceroTieneAccionContraMandantePorDelegadoArt2040 false true = true ∧
    terceroTieneAccionContraMandantePorDelegadoArt2040 false false = false ∧
    nuevoMandatoDirectoPorDelegacionArt2041 true true = true ∧
    nuevoMandatoDirectoPorDelegacionArt2041 true false = false ∧
    mandanteEjerceAccionesContraDelegadoArt2042 true = true ∧
    mandanteEjerceAccionesContraDelegadoArt2042 false = false := by
  decide

example :
    donacionMandatarioPermitidaArt2043 true = true ∧
    donacionMandatarioPermitidaArt2043 false = false ∧
    aceptacionPagoMandatarioValidaArt2044 true true = true ∧
    aceptacionPagoMandatarioValidaArt2044 true false = false ∧
    puedeComprometerYDeferirJuramentoArt2045 true false = (true, true) ∧
    puedeComprometerYDeferirJuramentoArt2045 false true = (false, false) ∧
    puedeRecibirPrecioVentaArt2046 true = true ∧
    puedeRecibirPrecioVentaArt2046 false = false ∧
    facultadHipotecarOVenderIndependienteArt2047 true = true ∧
    facultadHipotecarOVenderIndependienteArt2047 false = false ∧
    autocontratoCompraventaPermitidoArt2048 true = true ∧
    autoprestamoMandatarioPermitidoArt2049 false true = true ∧
    autoprestamoMandatarioPermitidoArt2049 false false = false ∧
    colocacionYRetencionExcesoArt2050 true false = (true, false) ∧
    colocacionYRetencionExcesoArt2050 false true = (false, false) ∧
    diferenciaImputableAMandatarioArt2051 ⟨1000⟩ ⟨700⟩ = ⟨300⟩ ∧
    diferenciaImputableAMandatarioArt2051 ⟨1000⟩ ⟨1200⟩ = ⟨0⟩ ∧
    debeAbstenerseMandatarioArt2053 true = true ∧
    debeAbstenerseMandatarioArt2053 false = false ∧
    actuacionAnteImposibilidadArt2054 true false = true ∧
    actuacionAnteImposibilidadArt2054 false false = false ∧
    obligaMandanteFrenteTercerosArt2055 true = true ∧
    obligaMandanteFrenteTercerosArt2055 false = false ∧
    respondeCasoFortuitoPorPactoSolvenciaArt2056 true = true ∧
    respondeCasoFortuitoPorPactoSolvenciaArt2056 false = false ∧
    perecenEspeciesParaMandatarioArt2057 false false = true ∧
    perecenEspeciesParaMandatarioArt2057 true false = false ∧
    mandatarioExcedidoRespondeATercerosArt2058 false false = true ∧
    mandatarioExcedidoRespondeATercerosArt2058 true false = false := by
  decide

example :
    exoneradoDeCargosJustificadosArt2059 true true = false ∧
    exoneradoDeCargosJustificadosArt2059 true false = true ∧
    debeInteresesMandatarioArt2060 true false = true ∧
    debeInteresesMandatarioArt2060 false false = false ∧
    responsablePorCobrosMandatarioArt2061 false true = true ∧
    responsablePorCobrosMandatarioArt2061 false false = false ∧
    mandanteExoneradoPorMalExitoArt2062 true = true ∧
    mandanteExoneradoPorMalExitoArt2062 false = false ∧
    mandatarioPuedeDesistirArt2063 true = true ∧
    mandatarioPuedeDesistirArt2063 false = false ∧
    mandanteObligadoPorActosArt2064 false true = true ∧
    mandanteObligadoPorActosArt2064 false false = false ∧
    ejecucionParcialObligaMandanteArt2065 true true = true ∧
    ejecucionParcialObligaMandanteArt2065 true false = false ∧
    mandatarioPuedeRetenerEfectosArt2066 true = true ∧
    mandatarioPuedeRetenerEfectosArt2066 false = false ∧
    mandatoTerminadoPorCausalArt2067 .desempenoNegocio = true ∧
    subsisteMandatoGeneralArt2068 true false = true ∧
    subsisteMandatoGeneralArt2068 true true = false ∧
    revocacionSurteEfectoArt2069 true = true ∧
    revocacionSurteEfectoArt2069 false = false ∧
    debeEntregarCopiaJustificativaArt2070 true = true ∧
    debeEntregarCopiaJustificativaArt2070 false = false ∧
    renunciaMandatarioSinPerjuiciosArt2071 true false = true ∧
    renunciaMandatarioSinPerjuiciosArt2071 false false = false ∧
    debeFinalizarGestionTrasMuerteArt2072 true = true ∧
    debeFinalizarGestionTrasMuerteArt2072 false = false ∧
    subsisteMandatoPostMuerteMandanteArt2073 false true = true ∧
    subsisteMandatoPostMuerteMandanteArt2073 false false = false ∧
    sucesoresMandatarioResponsablesArt2074 false = true ∧
    sucesoresMandatarioResponsablesArt2074 true = false ∧
    terminaPorFaltaCoMandatarioArt2075 true true = true ∧
    terminaPorFaltaCoMandatarioArt2075 true false = false ∧
    contratoPostExpiracionObligaMandanteArt2076 true false = true ∧
    contratoPostExpiracionObligaMandanteArt2076 true true = false := by
  decide

example :
    comodatoPerfeccionadoArt2077 true true = true ∧
    comodatoPerfeccionadoArt2077 false true = false ∧
    admitePruebaTestimonialComodatoArt2078 ⟨500000⟩ = true ∧
    comodantePuedeEjercerDerechoArt2079 false = true ∧
    comodantePuedeEjercerDerechoArt2079 true = false ∧
    procedeRestitucionInmediataPorUsoIndebidoArt2080 false = true ∧
    procedeRestitucionInmediataPorUsoIndebidoArt2080 true = false ∧
    respondeComodatarioCasoFortuitoArt2081 false false true false = true ∧
    respondeComodatarioCasoFortuitoArt2081 false false false false = false ∧
    culpaExigibleComodatarioArt2082 .soloComodatario = .levisima ∧
    culpaExigibleComodatarioArt2082 .ambasPartes = .leve ∧
    culpaExigibleComodatarioArt2082 .soloComodante = .graveOLata ∧
    exigibleRestitucionAnticipadaArt2083 false true false = true ∧
    exigibleRestitucionAnticipadaArt2083 false false false = false ∧
    restitucionComodatoValidaArt2084 false true = true ∧
    restitucionComodatoValidaArt2084 false false = false ∧
    retencionComodatarioPermitidaArt2085 true = true ∧
    retencionComodatarioPermitidaArt2085 false = false ∧
    debeSuspenderRestitucionCosaAjenaArt2086 true false = true ∧
    debeSuspenderRestitucionCosaAjenaArt2086 false false = false ∧
    debePonerADisposicionJuezArt2087 true false = true ∧
    debePonerADisposicionJuezArt2087 false false = false ∧
    cesaObligacionRestituirPorDominioPropioArt2088 true true true = true ∧
    cesaObligacionRestituirPorDominioPropioArt2088 true true false = false ∧
    herederosComodatarioContinuanUsoArt2089 true = true ∧
    herederosComodatarioContinuanUsoArt2089 false = false ∧
    regimenEnajenacionHerederosArt2090 false = .justoPrecioOCesionAcciones ∧
    regimenEnajenacionHerederosArt2090 true = .resarcimientoTotalYAccionPenal ∧
    comodanteDebePerjuiciosEviccionArt2091 true false = true ∧
    comodanteDebePerjuiciosEviccionArt2091 true true = false ∧
    solidaridadComodatariosArt2092 1 = false ∧
    solidaridadComodatariosArt2092 2 = true ∧
    solidaridadComodatariosArt2092 3 = true ∧
    comodatoExtinguidoPorMuerteComodanteArt2093 true = false ∧
    comodanteDebeExpensasArt2094 true true = true ∧
    comodanteDebeExpensasArt2094 true false = false ∧
    comodanteIndemnizaMalaCalidadArt2095 true true true = true ∧
    comodanteIndemnizaMalaCalidadArt2095 true false true = false := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque19
