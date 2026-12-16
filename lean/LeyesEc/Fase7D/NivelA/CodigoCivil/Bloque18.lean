import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque18

Formalización granular integral de las 110 unidades del Bloque18 del
**Código Civil** (`codigo-civil`, Arts. 1876–1985):
- Arrendamiento de cosas: obligaciones del arrendatario, reparaciones locativas, retención, restitución y expiración (Arts. 1876–1910)
- Reglas particulares relativas al arrendamiento de casas, almacenes y edificios (Arts. 1911–1919; desahucio, mora rural 2 reconvenciones / 4 días / 30 días)
- Arrendamiento de predios rústicos (desahucio de 1 año, ganados, bosques) (Arts. 1920–1929)
- Confección de obra material (responsabilidad decenal de 10 años), servicios inmateriales (medio período) y transporte (pena de 50 %) (Arts. 1930–1956)
- Contrato de sociedad: formación, tipos, repartición de beneficios/pérdidas (impugnación 3 meses) y administración (cuentas anuales 12 meses) (Arts. 1957–1985)

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque18

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-civil"
def codigoPadre : String := "CodigoCivil"
def bloqueId : String := "Bloque18"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-1876", "art-1877", "art-1878", "art-1879", "art-1880", "art-1881", "art-1882", "art-1883", "art-1884", "art-1885"
  , "art-1886", "art-1887", "art-1888", "art-1889", "art-1890", "art-1891", "art-1892", "art-1893", "art-1894", "art-1895"
  , "art-1896", "art-1897", "art-1898", "art-1899", "art-1900", "art-1901", "art-1902", "art-1903", "art-1904", "art-1905"
  , "art-1906", "art-1907", "art-1908", "art-1909", "art-1910", "art-1911", "art-1912", "art-1913", "art-1914", "art-1915"
  , "art-1916", "art-1917", "art-1918", "art-1919", "art-1920", "art-1921", "art-1922", "art-1923", "art-1924", "art-1925"
  , "art-1926", "art-1927", "art-1928", "art-1929", "art-1930", "art-1931", "art-1932", "art-1933", "art-1934", "art-1935"
  , "art-1936", "art-1937", "art-1938", "art-1939", "art-1940", "art-1941", "art-1942", "art-1943", "art-1944", "art-1945"
  , "art-1946", "art-1947", "art-1948", "art-1949", "art-1950", "art-1951", "art-1952", "art-1953", "art-1954", "art-1955"
  , "art-1956", "art-1957", "art-1958", "art-1959", "art-1960", "art-1961", "art-1962", "art-1963", "art-1964", "art-1965"
  , "art-1966", "art-1967", "art-1968", "art-1969", "art-1970", "art-1971", "art-1972", "art-1973", "art-1974", "art-1975"
  , "art-1976", "art-1977", "art-1978", "art-1979", "art-1980", "art-1981", "art-1982", "art-1983", "art-1984", "art-1985"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive PeriodicidadPagoRentaArt1885 where
  | periodosEstipuladosOCostumbre
  | mensualPredioUrbano
  | anualPredioRustico
  | alExpirarPeriodoMueble
  | sumaUnicaAlTerminar
  deriving DecidableEq, Repr, BEq

inductive CausalExpiracionArriendoArt1891 where
  | destruccionTotalCosa
  | expiracionTiempoEstipulado
  | extincionDerechoArrendador
  | decisionJudicialLegal
  deriving DecidableEq, Repr, BEq

inductive TipoAdquirenteArriendoArt1903 where
  | tituloLucrativo
  | tituloOnerosoConEscrituraPublica
  | tituloOnerosoSinEscrituraPublica
  | acreedorHipotecarioConEscrituraInscritaAntes
  | acreedorHipotecarioSinInscripcionPrevia
  deriving DecidableEq, Repr, BEq

inductive NaturalezaContratoObraArt1930 where
  | compraventaPendienteAprobacion
  | arrendamientoDeObra
  deriving DecidableEq, Repr, BEq

inductive RolTransporteArt1948 where
  | acarreador
  | empresarioDeTransportes
  | consignante
  | consignatario
  deriving DecidableEq, Repr, BEq

inductive NaturalezaSociedadArt1963 where
  | comercial
  | civil
  deriving DecidableEq, Repr, BEq

inductive TipoSocietarioArt1965 where
  | colectiva
  | enComandita
  | anonima
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales (Arts. 1876–1985)
-- ============================================================================

/-- Art. 1876 CC: reembolso de reparaciones indispensables no locativas hechas por el arrendatario. -/
def reembolsoReparacionIndispensableArt1876
    (noLocativaEIndispensable culpaArrendatario avisoProntoOImposibleODemoraArrendador : Bool) : Bool :=
  noLocativaEIndispensable && !culpaArrendatario && avisoProntoOImposibleODemoraArrendador

/-- Art. 1877 CC: mejoras útiles sin consentimiento expreso de pago facultan retirar materiales
    sin detrimento salvo que arrendador abone su valor separados. -/
def regimenMejorasUtilesSinConsentimientoArt1877
    (consentimientoExpresoAbono arrendadorAbonaMaterialesSeparados sinDetrimentoCosa : Bool) : Bool × Bool :=
  (consentimientoExpresoAbono, !consentimientoExpresoAbono && !arrendadorAbonaMaterialesSeparados && sinDetrimentoCosa)

/-- Art. 1878 CC: derecho de retención del arrendatario por indemnizaciones debidas, salvo extinción
    involuntaria del derecho del arrendador. -/
def gozaDerechoRetencionArrendatarioArt1878
    (existeIndemnizacionDebida pagadaOAsegurada extincionInvoluntariaDerechoArrendador : Bool) : Bool :=
  existeIndemnizacionDebida && !pagadaOAsegurada && !extincionInvoluntariaDerechoArrendador

/-- Art. 1879 CC: uso conforme al contrato o destino natural; contravención habilita terminación/perjuicios. -/
def usoConformeContratoArriendoArt1879
    (conformeTerminosODestinoNatural : Bool) : Bool :=
  conformeTerminosODestinoNatural

/-- Art. 1880 CC: cuidado de buen padre de familia; falta da perjuicios y deterioro grave/culpable da terminación. -/
def efectoFaltaCuidadoArrendatarioArt1880
    (empleoCuidadoBuenPadre deterioroGraveYCulpable : Bool) : Bool × Bool :=
  (!empleoCuidadoBuenPadre, !empleoCuidadoBuenPadre && deterioroGraveYCulpable)

/-- Art. 1881 CC: calificación de reparaciones locativas ordinarias de cargo del arrendatario. -/
def esReparacionLocativaArt1881
    (deterioroOrdinarioPorCulpaArrendatarioODependientes : Bool) : Bool :=
  deterioroOrdinarioPorCulpaArrendatarioODependientes

/-- Art. 1882 CC: responsabilidad del arrendatario por culpa propia, de familia, huéspedes y dependientes. -/
def responsableCulpaPropiaYEntornoArt1882
    (culpaPropia culpaFamiliaHuespedesODependientes : Bool) : Bool :=
  culpaPropia || culpaFamiliaHuespedesODependientes

/-- Art. 1883 CC: derecho de retención del arrendador sobre frutos y muebles del arrendatario. -/
def arrendadorPuedeRetenerBienesArt1883
    (esFrutoOMuebleProvisto pruebaPropiedadAjena : Bool) : Bool :=
  esFrutoOMuebleProvisto && !pruebaPropiedadAjena

/-- Art. 1884 CC: disputa de renta sin prueba legal se resuelve por peritos con costo dividido por
    partes iguales (`5000` bps cada parte). -/
def cuotaCostoPeritajeArriendoBpsArt1884 : PuntosBase := ⟨5000⟩

def cuotaCostoPeritajeArriendoArt1884 (costoTotalPeritaje : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase costoTotalPeritaje.valor cuotaCostoPeritajeArriendoBpsArt1884⟩

def requiereJustiprecioPeritosRentaArt1884
    (cosaEntregada existePruebaLegalEstipulacion : Bool) : Bool :=
  cosaEntregada && !existePruebaLegalEstipulacion

/-- Art. 1885 CC: periodicidad supletoria de pago según tipo de bien arrendado. -/
def periodicidadPagoPorDefectoArt1885
    (hayPactoOCostumbre esPredioUrbano esPredioRustico esSumaUnica : Bool) :
    PeriodicidadPagoRentaArt1885 :=
  if hayPactoOCostumbre then .periodosEstipuladosOCostumbre
  else if esSumaUnica then .sumaUnicaAlTerminar
  else if esPredioUrbano then .mensualPredioUrbano
  else if esPredioRustico then .anualPredioRustico
  else .alExpirarPeriodoMueble

/-- Art. 1886 CC: exención de pago de renta futura en terminación culpable si propone sustituto idóneo afianzado. -/
def eximePagoRentaRestanteArt1886
    (propusoSustitutoIdoneo prestoFianzaOSeguridadSuficiente : Bool) : Bool :=
  propusoSustitutoIdoneo && prestoFianzaOSeguridadSuficiente

/-- Art. 1887 CC: prohibición de ceder o subarrendar sin facultad expresa; sujeción a términos directos. -/
def subarriendoOCesionValidaArt1887
    (facultadExpresaConcedida respetaTerminosContratoDirecto : Bool) : Bool :=
  facultadExpresaConcedida && respetaTerminosContratoDirecto

/-- Art. 1888 CC: responsabilidad por daños/pérdidas al restituir salvo prueba de ausencia de culpa. -/
def responsableDaniosAlRestituirArt1888
    (esDeterioroUsoLegitimo proboAusenciaCulpaPropiaYEntorno : Bool) : Bool :=
  !esDeterioroUsoLegitimo && !proboAusenciaCulpaPropiaYEntorno

/-- Art. 1889 CC: restitución de cosa raíz exige desocupación entera, puesta a disposición y entrega de llaves. -/
def restitucionRaizCumplidaArt1889
    (desocupadaEnteramente puestaADisposicion entregoLlaves : Bool) : Bool :=
  desocupadaEnteramente && puestaADisposicion && entregoLlaves

/-- Art. 1890 CC: mora en restituir requiere requerimiento expreso del arrendador aunque medie desahucio. -/
def arrendatarioEnMoraRestitucionArt1890
    (terminoArriendo huboRequerimientoArrendador restituyo : Bool) : Bool :=
  terminoArriendo && huboRequerimientoArrendador && !restituyo

/-- Art. 1891 CC: configuración de las causales especiales de expiración del arrendamiento de cosas. -/
def expiraArriendoPorCausalArt1891 (c : CausalExpiracionArriendoArt1891) : Bool :=
  match c with
  | .destruccionTotalCosa => true
  | .expiracionTiempoEstipulado => true
  | .extincionDerechoArrendador => true
  | .decisionJudicialLegal => true

/-- Art. 1892 CC: necesidad de desahucio anticipado cuando no hay plazo fijo ni determinado (salvo inmuebles §§5-6). -/
def requiereDesahucioYPlazoArt1892
    (tienePlazoFijoODeterminado esInmuebleParrafos5y6 : Bool) : Bool :=
  !tienePlazoFijoODeterminado && !esInmuebleParrafos5y6

/-- Art. 1893 CC: irrevocabilidad de la noticia de cesación sin consentimiento de la otra parte. -/
def revocacionDesahucioValidaArt1893 (consentimientoOtraParte : Bool) : Bool :=
  consentimientoOtraParte

/-- Art. 1894 CC: tiempo forzoso para una parte y voluntario para otra exige noticia anticipada de ésta. -/
def cesacionTiempoVoluntarioValidaArt1894
    (esParteConTiempoVoluntario dioNoticiaAnticipada : Bool) : Bool :=
  esParteConTiempoVoluntario && dioNoticiaAnticipada

/-- Art. 1895 CC: dispensa de desahucio cuando duración es fija o determinada por servicio o costumbre. -/
def requiereDesahucioEnPlazoFijoArt1895 (duracionFijaODeterminada : Bool) : Bool :=
  !duracionFijaODeterminada

/-- Art. 1896 CC: obligación de pagar renta hasta el día de cesación aun con restitución anticipada. -/
def debePagarRentaHastaUltimoDiaArt1896 (cesacionPorDesahucioOPlazoFijo : Bool) : Bool :=
  cesacionPorDesahucioOPlazoFijo

/-- Art. 1897 CC: no hay tácita reconducción por mera retención; renovación en cosa raíz hasta `3` meses
    en predios urbanos (salvo Ley de Inquilinato) o tiempo de cosecha en rústicos. -/
def maxMesesRenovacionTacitaUrbanaArt1897 : Meses := ⟨3⟩

def renovacionTacitaArriendoValidaArt1897
    (esCosaRaiz pagoAceptadoOHechoInequivoco esPredioUrbano : Bool)
    (mesesRenovados : Meses) : Bool :=
  esCosaRaiz && pagoAceptadoOHechoInequivoco &&
  (!esPredioUrbano || decide (mesesRenovados.valor ≤ maxMesesRenovacionTacitaUrbanaArt1897.valor))

/-- Art. 1898 CC: garantías de terceros no se extienden a las obligaciones de la renovación. -/
def garantiaTerceroSeExtiendeARenovacionArt1898 (esGarantiaDeTercero : Bool) : Bool :=
  !esGarantiaDeTercero

/-- Art. 1899 CC: extinción involuntaria del derecho del arrendador extingue el arriendo antes del plazo. -/
def expiraArriendoPorExtincionDerechoArt1899
    (extincionIndependienteVoluntadArrendador excepcionArt808Inc2 : Bool) : Bool :=
  extincionIndependienteVoluntadArrendador && !excepcionArt808Inc2

/-- Art. 1900 CC: indemnización si arrendador con calidad incierta arrendó como propietario absoluto
    sin que el arrendatario lo supiera. -/
def indemnizacionResolucionDerechoArrendadorArt1900
    (arrendoComoPropietarioAbsoluto arrendatarioSabiaIncertidumbre : Bool) : Bool :=
  arrendoComoPropietarioAbsoluto && !arrendatarioSabiaIncertidumbre

/-- Art. 1901 CC: expropiación por utilidad pública: tiempo para frutos pendientes e indemnización si
    urgencia o plazo pendiente en escritura pública. -/
def reglaExpropiacionArriendoArt1901
    (urgenciaImpideCosecha plazoPendienteEnEscrituraPublica : Bool) : Bool :=
  urgenciaImpideCosecha || plazoPendienteEnEscrituraPublica

/-- Art. 1902 CC: extinción del derecho por hecho o culpa del arrendador obliga a indemnizar si sucesor
    no debe respetar el arriendo. -/
def indemnizacionExtincionPorCulpaArrendadorArt1902
    (extincionPorCulpaArrendador sucesorObligadoARespetar : Bool) : Bool :=
  extincionPorCulpaArrendador && !sucesorObligadoARespetar

/-- Art. 1903 CC: terceros sucesores obligados a respetar el arrendamiento. -/
def sucesorDebeRespetarArriendoArt1903 (t : TipoAdquirenteArriendoArt1903) : Bool :=
  match t with
  | .tituloLucrativo => true
  | .tituloOnerosoConEscrituraPublica => true
  | .acreedorHipotecarioConEscrituraInscritaAntes => true
  | .tituloOnerosoSinEscrituraPublica => false
  | .acreedorHipotecarioSinInscripcionPrevia => false

/-- Art. 1904 CC: protección de perjuicios y reembolso de pensiones anticipadas al subarrendatario. -/
def proteccionSubarrendatarioPorExtincionArt1904
    (arrendadorDebeResarcir pagoPensionesAnticipadas : Bool) : Bool × Bool :=
  (arrendadorDebeResarcir, pagoPensionesAnticipadas)

/-- Art. 1905 CC: pacto de no enajenar sólo otorga derecho a permanecer hasta terminación natural. -/
def efectoPactoNoEnajenarArriendoArt1905 (permitePermanenciaHastaTerminacion : Bool) : Bool :=
  permitePermanenciaHastaTerminacion

/-- Art. 1906 CC: embargo y ejecución por acreedores del arrendador no extingue el arriendo. -/
def subsisteArriendoEnEmbargoArt1906 (_embargadoPorAcreedores : Bool) : Bool :=
  true

/-- Art. 1907 CC: cesación del arriendo por necesidad de reparaciones que impiden goce (reglas Art. 1866). -/
def cesacionArriendoPorReparacionesArt1907 (reparacionesImpidenGoceTotalOParcial : Bool) : Bool :=
  reparacionesImpidenGoceTotalOParcial

/-- Art. 1908 CC: prohibición de hacer cesar arriendo por necesidad propia del arrendador salvo pacto. -/
def puedeCesarPorNecesidadPropiaArt1908 (existeEstipulacionContraria : Bool) : Bool :=
  existeEstipulacionContraria

/-- Art. 1909 CC: insolvencia declarada del arrendatario permite sustitución de acreedores con fianza. -/
def terminaArriendoPorInsolvenciaArt1909 (acreedoresSustituyenConFianzaSatisfactoria : Bool) : Bool :=
  !acreedoresSustituyenConFianzaSatisfactoria

/-- Art. 1911 CC: exención del inquilino por deterioros de uso legítimo, fuerza mayor o vicio/vetustez. -/
def inquilinoRespondeDeterioroEdificioArt1911
    (porTiempoOUsoLegitimo fuerzaMayorOCasoFortuito malaCalidadVetustezSueloOConstruccion : Bool) : Bool :=
  !porTiempoOUsoLegitimo && !fuerzaMayorOCasoFortuito && !malaCalidadVetustezSueloOConstruccion

/-- Art. 1912 CC: obligaciones locativas específicas del inquilino y presunción de buen estado salvo prueba. -/
def presuncionYAlcanceLocativoInquilinoArt1912
    (proboMalEstadoAlRecibir : Bool) : Bool :=
  !proboMalEstadoAlRecibir

/-- Art. 1913 CC: negligencia grave en aseo, pozos, acequias y chimeneas da perjuicios y cesación en casos graves. -/
def sancionNegligenciaAseoInquilinoArt1913
    (negligenciaGraveAseo esCasoGrave : Bool) : Bool × Bool :=
  (negligenciaGraveAseo, negligenciaGraveAseo && esCasoGrave)

/-- Art. 1914 CC: expulsión por destino ilícito o subarriendo a personas de notoria mala conducta. -/
def procedeExpulsionInquilinoArt1914
    (objetoIlicito subarriendaANotoriaMalaConductaConFacultad : Bool) : Bool :=
  objetoIlicito || subarriendaANotoriaMalaConductaConFacultad

/-- Art. 1915 CC: duración del arriendo de muebles igual al edificio salvo estipulación contraria. -/
def duracionArriendoMueblesIgualEdificioArt1915 (pactoContrario : Bool) : Bool :=
  !pactoContrario

/-- Art. 1916 CC: responsabilidad del arrendador de almacén/tienda por mercaderías y mal estado del edificio. -/
def responsabilidadArrendadorAlmacenArt1916
    (perdidaPorCulpaArrendador malEstadoNoManifiestoNiConocido : Bool) : Bool × Bool :=
  (perdidaPorCulpaArrendador, malEstadoNoManifiestoNiConocido)

/-- Art. 1917 CC: desahucio de casas/almacenes requiere anticipación mínima de `1` período entero. -/
def periodosAnticipacionDesahucioCasaArt1917 : Nat := 1

def desahucioCasaEnPlazoArt1917 (periodosAnticipacion : Nat) : Bool :=
  decide (periodosAnticipacion ≥ periodosAnticipacionDesahucioCasaArt1917)

/-- Art. 1918 CC: mora de `1` período entero en locales no urbanos, `2` reconvenciones con al menos
    `4` días de intervalo y falta de seguridad de pago dentro de plazo no menor a `30` días. -/
def minPeriodosMoraLocalRuralArt1918 : Nat := 1
def minReconvencionesMoraRuralArt1918 : Nat := 2
def minDiasEntreReconvencionesArt1918 : Dias := ⟨4⟩
def minDiasPlazoPagoSeguridadArt1918 : Dias := ⟨30⟩

def procedeTerminacionMoraLocalNoUrbanoArt1918
    (periodosMora reconvenciones : Nat)
    (diasEntreReconvenciones diasPlazoSeguridadOfrecida : Dias)
    (prestaSeguridadSuficiente : Bool) : Bool :=
  let moraSuficiente :=
    periodosMora ≥ minPeriodosMoraLocalRuralArt1918 &&
    reconvenciones ≥ minReconvencionesMoraRuralArt1918 &&
    diasEntreReconvenciones.valor ≥ minDiasEntreReconvencionesArt1918.valor
  let seguridadValida :=
    prestaSeguridadSuficiente &&
    diasPlazoSeguridadOfrecida.valor ≥ minDiasPlazoPagoSeguridadArt1918.valor
  moraSuficiente && !seguridadValida

/-- Art. 1920 CC: obligación de entregar predio rústico en términos estipulados y aplicación de cabida. -/
def entregaPredioRusticoYCabidaArt1920 (cabidaDiferenteAEstipulada : Bool) : Bool :=
  cabidaDiferenteAEstipulada

/-- Art. 1921 CC: medida contra mal uso del colono (fianza/seguridad, o cesación inmediata en casos graves). -/
def medidaContraMalUsoColonoArt1921
    (gozaComoBuenPadre esCasoGrave : Bool) : Bool × Bool :=
  (!gozaComoBuenPadre, !gozaComoBuenPadre && esCasoGrave)

/-- Art. 1922 CC: conservación de árboles/bosques: sin estipulación prohibido cortar para venta. -/
def corteBosquePermitidoColonoArt1922
    (autorizadoEnContrato paraCultivoYBeneficioFundo paraVentaMaderaLenaOCarbon : Bool) : Bool :=
  autorizadoEnContrato || (paraCultivoYBeneficioFundo && !paraVentaMaderaLenaOCarbon)

/-- Art. 1923 CC: facultad de sembrar/plantar no incluye derribar árboles salvo estipulación expresa. -/
def puedeDerribarArbolesParaSembrarArt1923 (expresadoEnContrato : Bool) : Bool :=
  expresadoEnContrato

/-- Art. 1924 CC: responsabilidad del colono por omitir aviso de usurpación si conocía linderos. -/
def colonoResponsableOmisionAvisoUsurpacionArt1924
    (conociaExtensionYLinderos omitioAvisarArrendador : Bool) : Bool :=
  conociaExtensionYLinderos && omitioAvisarArrendador

/-- Art. 1925 CC: colono no tiene derecho a rebaja de renta por casos fortuitos extraordinarios sobre cosecha. -/
def colonoTieneRebajaPorCasoFortuitoArt1925 (_esCasoFortuitoExtraordinario : Bool) : Bool :=
  false

/-- Art. 1926 CC: restitución de ganados de iguales edades/calidades, aquerenciados o diferencia en dinero. -/
def restitucionGanadoArriendoValidaArt1926
    (igualCantidadEdadesYCalidades todosAquerenciados pagoDiferenciaDinero : Bool) : Bool :=
  (igualCantidadEdadesYCalidades && todosAquerenciados) || pagoDiferenciaDinero

/-- Art. 1927 CC: desahucio de predio rústico sin plazo fijo requiere anticipación de `1` año desde día inicial. -/
def aniosAnticipacionDesahucioRusticoArt1927 : Anios := ⟨1⟩

def desahucioRusticoValidoArt1927 (aniosAnticipacion : Anios) (pactoDistinto : Bool) : Bool :=
  pactoDistinto || decide (aniosAnticipacion.valor ≥ aniosAnticipacionDesahucioRusticoArt1927.valor)

/-- Art. 1930 CC: calificación de confección de obra material como venta o arrendamiento según quien
    suministra la materia principal. -/
def clasificarContratoObraArt1930
    (artificeSuministraMateriaPrincipal : Bool) : NaturalezaContratoObraArt1930 :=
  if artificeSuministraMateriaPrincipal then .compraventaPendienteAprobacion
  else .arrendamientoDeObra

/-- Art. 1932 CC: muerte del tercero fijador del precio antes de ejecutar anula contrato; tras iniciar,
    fijan precio los peritos. -/
def efectoMuerteTerceroFijadorPrecioArt1932
    (murioAntesDeEjecucion : Bool) : Bool :=
  !murioAntesDeEjecucion

/-- Art. 1933 CC: derecho del comitente a hacer cesar la obra pagando costos, trabajo hecho y utilidad. -/
def puedeHacerCesarObraArt1933 (pagaCostosTrabajoYUtilidadEsperada : Bool) : Bool :=
  pagaCostosTrabajoYUtilidadEsperada

/-- Art. 1934 CC: derecho del artífice a reclamar precio si la materia perece sin culpa suya. -/
def artificeReclamaPrecioTrasPerdidaArt1934
    (culpaArtificeODependientes obraAprobada moraComitenteEnAprobar vicioMateriaNoCognosciblePorOficio : Bool) : Bool :=
  !culpaArtificeODependientes && (obraAprobada || moraComitenteEnAprobar || vicioMateriaNoCognosciblePorOficio)

/-- Art. 1935 CC: reconocimiento parcial de la obra cuando se convino aprobación por partes. -/
def procedeReconocimientoParcialArt1935 (convenidoAprobacionPorPartes : Bool) : Bool :=
  convenidoAprobacionPorPartes

/-- Art. 1936 CC: objeción fundada por ejecución indebida faculta elegir rehacer obra o indemnización. -/
def remedioEjecucionIndebidaObraArt1936 (alegacionFundadaSegunPeritos : Bool) : Bool :=
  alegacionFundadaSegunPeritos

/-- Art. 1937 CC: responsabilidad decenal (`10` años desde entrega) del empresario constructor por vicios
    de construcción, suelo o materiales. -/
def aniosResponsabilidadDecenalEdificioArt1937 : Anios := ⟨10⟩

def responsableDecenalEdificioArt1937
    (aniosDesdeEntrega : Anios)
    (vicioConstruccionOSueloDebioConocer vicioMaterialesSuministradosPorDuenoNoCognoscible : Bool) : Bool :=
  decide (aniosDesdeEntrega.valor ≤ aniosResponsabilidadDecenalEdificioArt1937.valor) &&
  vicioConstruccionOSueloDebioConocer && !vicioMaterialesSuministradosPorDuenoNoCognoscible

/-- Art. 1938 CC: extensión de la responsabilidad decenal y reglas 3a-5a a los arquitectos. -/
def arquitectoSujetoAReglasDecenalesArt1938 (encargadoComoArquitecto : Bool) : Bool :=
  encargadoComoArquitecto

/-- Art. 1939 CC: muerte del artífice o empresario resuelve el contrato de obra; muerte del comitente no. -/
def contratoObraSeResuelvePorMuerteArt1939 (murioArtificeOEmpresario : Bool) : Bool :=
  murioArtificeOEmpresario

/-- Art. 1943 CC: terminación de servicios inmateriales con pensiones periódicas requiere anticipación
    mínima de medio período (`5000` bps). -/
def anticipacionMinimaServicioPeriodicoBpsArt1943 : PuntosBase := ⟨5000⟩

def terminacionServicioInmaterialValidaArt1943
    (retribucionPeriodica : Bool) (diasPeriodo diasAnticipacion : Dias) : Bool :=
  !retribucionPeriodica ||
  decide (diasAnticipacion.valor * 10000 ≥ diasPeriodo.valor * anticipacionMinimaServicioPeriodicoBpsArt1943.valor)

/-- Art. 1944 CC: abono de gastos razonables de ida y vuelta cuando servicio exigió cambio de residencia. -/
def correspondeGastosViajeServicioArt1944 (hizoMudarDeResidencia : Bool) : Bool :=
  hizoMudarDeResidencia

/-- Art. 1945 CC: retiro intempestivo o despido por mala conducta extingue derecho a desahucio y viaje. -/
def pierdeDesahucioYGastosPorMalaConductaArt1945
    (retiroIntempestivo despidoPorMalaConducta : Bool) : Bool :=
  retiroIntempestivo || despidoPorMalaConducta

/-- Art. 1949 CC: responsabilidad del empresario de transportes por idoneidad y conducta de empleados. -/
def empresarioRespondePorEmpleadosArt1949 (empleadoEnServicioTransporte : Bool) : Bool :=
  empleadoEnServicioTransporte

/-- Art. 1950 CC: responsabilidad del acarreador por seguridad del vehículo, carga y agentes, salvo
    pacto contrario, vicio de carga, fuerza mayor o caso fortuito. -/
def acarreadorResponsableTransporteArt1950
    (esDanoAPersonaPorVehiculo pactoExoneracionCarga vicioCarga fuerzaMayorOCasoFortuito : Bool) : Bool :=
  if esDanoAPersonaPorVehiculo then true
  else !pactoExoneracionCarga && !vicioCarga && !fuerzaMayorOCasoFortuito

/-- Art. 1951 CC: exención de retardo en transporte sólo por fuerza mayor inevitable con mediana prudencia. -/
def eximeRetardoTransportePorFuerzaMayorArt1951
    (esFuerzaMayorOCasoFortuito evitableConMedianaPrudencia : Bool) : Bool :=
  esFuerzaMayorOCasoFortuito && !evitableConMedianaPrudencia

/-- Art. 1952 CC: prohibición de aumentar el precio de conducción de una mujer por parto durante el viaje. -/
def aumentaPrecioTransportePorPartoArt1952 (_dioALuzEnViaje : Bool) : Bool :=
  false

/-- Art. 1953 CC: obligación del contratante de pagar flete y resarcir daños imputables o vicio de carga. -/
def obligacionContratanteTransporteArt1953
    (pagoFlete resarcimientoPorCulpaPasajeroOVicioCarga : Bool) : Bool :=
  pagoFlete && resarcimientoPorCulpaPasajeroOVicioCarga

/-- Art. 1954 CC: pena recíproca de la mitad (`5000` bps) del precio o flete por incomparecencia oportuna. -/
def porcentajePenaIncomparecenciaTransporteBpsArt1954 : PuntosBase := ⟨5000⟩

def penaIncomparecenciaTransporteArt1954
    (incomparecioEnTiempo : Bool) (precioOFlete : CentavosUSD) : CentavosUSD :=
  if incomparecioEnTiempo then
    ⟨aplicarPuntosBase precioOFlete.valor porcentajePenaIncomparecenciaTransporteBpsArt1954⟩
  else ⟨0⟩

/-- Art. 1955 CC: muerte del acarreador o pasajero no extingue contrato, salvo fuerza mayor o caso fortuito. -/
def contratoTransporteTerminaPorMuerteArt1955 (configuraFuerzaMayorOCasoFortuito : Bool) : Bool :=
  configuraFuerzaMayorOCasoFortuito

/-- Art. 1957 CC: sociedad forma persona jurídica distinta de los socios individualmente considerados. -/
def esSociedadConPersonalidadDistintaArt1957 (dosOMasPersonas ponenEnComun paraDividirBeneficios : Bool) : Bool :=
  dosOMasPersonas && ponenEnComun && paraDividirBeneficios

/-- Art. 1958 CC: deliberaciones sociales por mayoría (contractual o numérica) y unanimidad para
    modificación sustancial salvo pacto distinto. -/
def decisionSociosAprobadaArt1958
    (esModificacionSustancial existePactoMayoriaParaModificacion : Bool)
    (votosAFavor totalSocios : Nat) : Bool :=
  if esModificacionSustancial && !existePactoMayoriaParaModificacion then
    decide (totalSocios > 0 && votosAFavor == totalSocios)
  else
    decide (votosAFavor * 2 > totalSocios)

/-- Art. 1959 CC: requisitos esenciales de existencia de sociedad (aporte apreciable en dinero y
    participación en beneficios no puramente morales). -/
def sociedadTieneElementosEsencialesArt1959
    (cadaSocioAportaBienOIndustriaApreciable participacionBeneficiosPecuniarios : Bool) : Bool :=
  cadaSocioAportaBienOIndustriaApreciable && participacionBeneficiosPecuniarios

/-- Art. 1960 CC: prohibición de sociedad a título universal salvo ganancias entre cónyuges o bienes especificados. -/
def sociedadPermitidaRespectoUniversalidadArt1960
    (esUniversalBienes esUniversalGanancias entreConyuges bienesEspecificados : Bool) : Bool :=
  if esUniversalBienes then bienesEspecificados
  else if esUniversalGanancias then entreConyuges
  else true

/-- Art. 1961 CC: facultad de liquidar operaciones y retirar aportes en sociedad de hecho, salvo causa/objeto ilícito. -/
def puedeLiquidarSociedadDeHechoArt1961 (causaUObjetoIlicito : Bool) : Bool :=
  !causaUObjetoIlicito

/-- Art. 1962 CC: nulidad societaria no perjudica acciones de terceros de buena fe contra asociados de hecho. -/
def terceroBuenaFeConservaAccionSociedadNulaArt1962
    (terceroDeBuenaFe existioSociedadDeHecho : Bool) : Bool :=
  terceroDeBuenaFe && existioSociedadDeHecho

/-- Art. 1963 CC: clasificación entre sociedad comercial y sociedad civil según su objeto. -/
def clasificarSociedadArt1963 (objetoSonActosDeComercio : Bool) : NaturalezaSociedadArt1963 :=
  if objetoSonActosDeComercio then .comercial else .civil

/-- Art. 1964 CC: facultad de sujetar sociedad civil por naturaleza a reglas de sociedad comercial. -/
def puedeSujetarseAReglasComercialesArt1964 (estipuladoEnContrato : Bool) : Bool :=
  estipuladoEnContrato

/-- Art. 1966 CC: socio comanditario que incluye su nombre en razón social o administra asume
    responsabilidad de socio colectivo. -/
def comanditarioAdquiereResponsabilidadColectivaArt1966
    (incluyoNombreEnRazonSocial tomoParteEnAdministracion : Bool) : Bool :=
  incluyoNombreEnRazonSocial || tomoParteEnAdministracion

/-- Art. 1967 CC: sociedad colectiva con comanditarios aplica régimen dual a cada clase de socio. -/
def regimenSocioEnColectivaMixtaArt1967 (esSocioComanditario : Bool) : TipoSocietarioArt1965 :=
  if esSocioComanditario then .enComandita else .colectiva

/-- Art. 1969 CC: vigencia inicial y duración supletoria de la sociedad a falta de plazo o condición. -/
def duracionSociedadPorDefectoArt1969
    (expresoPlazoOCondicion negocioDeDuracionLimitada : Bool) : Bool :=
  expresoPlazoOCondicion || negocioDeDuracionLimitada

/-- Art. 1970 CC: libertad contractual de los socios para estipular reglas de división de ganancias y pérdidas. -/
def reglaDivisionPactadaValidaArt1970 (acordadaPorContratantes : Bool) : Bool :=
  acordadaPorContratantes

/-- Art. 1971 CC: impugnación de arbitrio de tercero no socio por iniquidad manifiesta dentro de `3` meses
    desde conocimiento y sin inicio de ejecución. -/
def maxMesesImpugnarArbitrioSociedadArt1971 : Meses := ⟨3⟩

def impugnacionArbitrioSociedadAdmisibleArt1971
    (arbitroEsSocio manifiestamenteInicuo empezoEjecucionPorReclamante : Bool)
    (mesesDesdeConocimiento : Meses) : Bool :=
  !arbitroEsSocio && manifiestamenteInicuo && !empezoEjecucionPorReclamante &&
  decide (mesesDesdeConocimiento.valor ≤ maxMesesImpugnarArbitrioSociedadArt1971.valor)

/-- Art. 1972 CC: división supletoria a prorrata de aportes de capital en ausencia de estipulación. -/
def cuotaBeneficioSupletoriaArt1972 (aporteSocio totalFondoSocial beneficioTotal : Nat) : Nat :=
  if totalFondoSocial == 0 then 0
  else (beneficioTotal * aporteSocio) / totalFondoSocial

/-- Art. 1973 CC: pérdida máxima del socio industrial sin pacto expreso se limita a su industria o trabajo. -/
def perdidaSocioIndustrialSinPactoArt1973 (tienePactoPerdidasCapital : Bool) : Bool :=
  !tienePactoPerdidasCapital

/-- Art. 1974 CC: compensación de pérdidas y ganancias; comanditarios/anónimos no colacionan dividendos de buena fe. -/
def debeColacionarDividendoArt1974
    (esComanditarioOAnonimo recibidoDeBuenaFe : Bool) : Bool :=
  !(esComanditarioOAnonimo && recibidoDeBuenaFe)

/-- Art. 1975 CC: facultades del administrador designado en contrato social son condición esencial salvo pacto. -/
def administracionEsCondicionEsencialArt1975
    (designadoEnContratoSocial pactoEnContrario : Bool) : Bool :=
  designadoEnContratoSocial && !pactoEnContrario

/-- Art. 1976 CC: renuncia o remoción del administrador constitutivo sin causa prevista/grave o unanimidad
    da fin a la sociedad. -/
def administradorConstitutivoFinSociedadArt1976
    (esRenuncia causaPrevista aceptadaUnanimemente causaGrave : Bool) : Bool :=
  if esRenuncia then !(causaPrevista || aceptadaUnanimemente)
  else !(causaPrevista || causaGrave)

/-- Art. 1977 CC: continuidad de la sociedad tras justa renuncia o remoción exige acuerdo unánime. -/
def sociedadContinuaTrasJustaSalidaAdminArt1977 (acuerdoUnanimeSocios : Bool) : Bool :=
  acuerdoUnanimeSocios

/-- Art. 1978 CC: administración por acto posterior al contrato es revocable por mayoría de consocios. -/
def revocacionAdminPosteriorValidaArt1978
    (conferidaPorActoPosterior votosRevocacion totalSocios : Nat) : Bool :=
  conferidaPorActoPosterior == 1 && decide (votosRevocacion * 2 > totalSocios)

/-- Art. 1979 CC: facultad de oposición mayoritaria frente a actos administrativos sin efectos legales aún. -/
def mayoriaPuedeOponerseAActoAdminArt1979
    (mayoriaConsociosSeOpone actoYaSurtioEfectosLegales : Bool) : Bool :=
  mayoriaConsociosSeOpone && !actoYaSurtioEfectosLegales

/-- Art. 1980 CC: coadministradores actúan separadamente salvo prohibición expresa (ni por urgencia). -/
def coadministradorActuaSoloArt1980 (prohibidoObrarSeparadamente : Bool) : Bool :=
  !prohibidoObrarSeparadamente

/-- Art. 1981 CC: silencio del mandato limita actuación del administrador al giro ordinario de la sociedad. -/
def actoDentroMandatoOGiroOrdinarioArt1981
    (autorizadoExpresamenteEnMandato perteneceAlGiroOrdinario : Bool) : Bool :=
  autorizadoExpresamenteEnMandato || perteneceAlGiroOrdinario

/-- Art. 1982 CC: prohibición de empeñar, hipotecar o alterar forma del capital fijo, salvo alteración urgente. -/
def actoSobreCapitalFijoPermitidoArt1982
    (esEmpenoOHipoteca alteracionUrgenteSinTiempoConsultar : Bool) : Bool :=
  !esEmpenoOHipoteca && alteracionUrgenteSinTiempoConsultar

/-- Art. 1983 CC: acto dentro de límites legales o poder especial obliga a la sociedad, no sólo al socio. -/
def actoAdminObligaASociedadArt1983
    (dentroLimitesLegales conPoderEspecialConsocios : Bool) : Bool :=
  dentroLimitesLegales || conPoderEspecialConsocios

/-- Art. 1984 CC: rendición de cuentas del administrador en período designado o anualmente (`12` meses). -/
def periodicidadDefectoCuentasMesesArt1984 : Meses := ⟨12⟩

def rendicionCuentasEnPlazoArt1984 (mesesTranscurridos : Meses) (tienePeriodoDesignadoEnPlazo : Bool) : Bool :=
  tienePeriodoDesignadoEnPlazo || decide (mesesTranscurridos.valor ≤ periodicidadDefectoCuentasMesesArt1984.valor)

/-- Art. 1985 CC: facultades y límites de cada socio cuando no se confirió administración. -/
def actuacionSocioSinAdminDesignadoValidaArt1985
    (oposicionPendienteDeOtro esInnovacionInmuebleSinConsentimiento usaSegunDestinoSinPerjuicio : Bool) : Bool :=
  !oposicionPendienteDeOtro && !esInnovacionInmuebleSinConsentimiento && usaSegunDestinoSinPerjuicio

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque18 (110/110 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-1876", categoria := .regla_determinista, resumen := "Reembolso al arrendatario de reparaciones indispensables no locativas sin culpa tras aviso oportuno.", funcionesAsociadas := ["reembolsoReparacionIndispensableArt1876"] }
  , { unidadId := "art-1877", categoria := .regla_derrotable, resumen := "Mejoras útiles no consentidas: facultad de retirar materiales sin detrimento salvo abono de su valor.", funcionesAsociadas := ["regimenMejorasUtilesSinConsentimientoArt1877"] }
  , { unidadId := "art-1878", categoria := .regla_derrotable, resumen := "Derecho de retención por indemnizaciones debidas salvo extinción involuntaria del derecho del arrendador.", funcionesAsociadas := ["gozaDerechoRetencionArrendatarioArt1878"] }
  , { unidadId := "art-1879", categoria := .regla_determinista, resumen := "Obligación de usar la cosa conforme al contrato o destino natural y efectos de la contravención.", funcionesAsociadas := ["usoConformeContratoArriendoArt1879"] }
  , { unidadId := "art-1880", categoria := .regla_mixta, resumen := "Deber de cuidado de buen padre de familia y terminación por deterioro grave y culpable.", funcionesAsociadas := ["efectoFaltaCuidadoArrendatarioArt1880"] }
  , { unidadId := "art-1881", categoria := .definicion, resumen := "Obligación y definición general de las reparaciones locativas a cargo del arrendatario.", funcionesAsociadas := ["esReparacionLocativaArt1881"] }
  , { unidadId := "art-1882", categoria := .regla_determinista, resumen := "Responsabilidad del arrendatario por culpa propia y de su familia, huéspedes y dependientes.", funcionesAsociadas := ["responsableCulpaPropiaYEntornoArt1882"] }
  , { unidadId := "art-1883", categoria := .regla_derrotable, resumen := "Obligación de pago de renta y privilegio de retención del arrendador con presunción de propiedad.", funcionesAsociadas := ["arrendadorPuedeRetenerBienesArt1883"] }
  , { unidadId := "art-1884", categoria := .regla_determinista, resumen := "Justiprecio por peritos y división por mitad (50 %) de costos ante disputa de renta sin prueba legal.", funcionesAsociadas := ["cuotaCostoPeritajeArriendoBpsArt1884", "cuotaCostoPeritajeArriendoArt1884", "requiereJustiprecioPeritosRentaArt1884"] }
  , { unidadId := "art-1885", categoria := .regla_derrotable, resumen := "Reglas supletorias de periodicidad del pago de renta para predios urbanos, rústicos y muebles.", funcionesAsociadas := ["PeriodicidadPagoRentaArt1885", "periodicidadPagoPorDefectoArt1885"] }
  , { unidadId := "art-1886", categoria := .regla_derrotable, resumen := "Indemnización y pago de renta futura por terminación culpable salvo sustituto idóneo afianzado.", funcionesAsociadas := ["eximePagoRentaRestanteArt1886"] }
  , { unidadId := "art-1887", categoria := .regla_derrotable, resumen := "Prohibición de cesión o subarriendo salvo facultad expresa y sujeción a términos directos.", funcionesAsociadas := ["subarriendoOCesionValidaArt1887"] }
  , { unidadId := "art-1888", categoria := .regla_derrotable, resumen := "Obligación de restitución, presunción de regular estado y carga de prueba de ausencia de culpa.", funcionesAsociadas := ["responsableDaniosAlRestituirArt1888"] }
  , { unidadId := "art-1889", categoria := .regla_determinista, resumen := "Formalidades de restitución de cosa raíz: desocupación total, disponibilidad y entrega de llaves.", funcionesAsociadas := ["restitucionRaizCumplidaArt1889"] }
  , { unidadId := "art-1890", categoria := .regla_determinista, resumen := "Necesidad de requerimiento para constituir en mora de restituir aun tras desahucio.", funcionesAsociadas := ["arrendatarioEnMoraRestitucionArt1890"] }
  , { unidadId := "art-1891", categoria := .definicion, resumen := "Enumeración de las cuatro causales especiales de expiración del arrendamiento de cosas.", funcionesAsociadas := ["CausalExpiracionArriendoArt1891", "expiraArriendoPorCausalArt1891"] }
  , { unidadId := "art-1892", categoria := .regla_determinista, resumen := "Desahucio en arriendos sin plazo fijo o determinado con anticipación igual al período de pago.", funcionesAsociadas := ["requiereDesahucioYPlazoArt1892"] }
  , { unidadId := "art-1893", categoria := .regla_determinista, resumen := "Irrevocabilidad unilateral del desahucio sin consentimiento de la contraparte.", funcionesAsociadas := ["revocacionDesahucioValidaArt1893"] }
  , { unidadId := "art-1894", categoria := .regla_determinista, resumen := "Deber de noticia anticipada cuando el plazo es forzoso para una parte y voluntario para la otra.", funcionesAsociadas := ["cesacionTiempoVoluntarioValidaArt1894"] }
  , { unidadId := "art-1895", categoria := .regla_determinista, resumen := "Innecesariedad de desahucio cuando la duración es fija o determinada por servicio o costumbre.", funcionesAsociadas := ["requiereDesahucioEnPlazoFijoArt1895"] }
  , { unidadId := "art-1896", categoria := .regla_determinista, resumen := "Obligación de pagar renta hasta el último día del plazo o desahucio aun con entrega anticipada.", funcionesAsociadas := ["debePagarRentaHastaUltimoDiaArt1896"] }
  , { unidadId := "art-1897", categoria := .regla_derrotable, resumen := "Exclusión de tácita reconducción salvo pago aceptado o hecho inequívoco hasta 3 meses en urbanos.", funcionesAsociadas := ["maxMesesRenovacionTacitaUrbanaArt1897", "renovacionTacitaArriendoValidaArt1897"] }
  , { unidadId := "art-1898", categoria := .regla_determinista, resumen := "Extinción de fianzas, prendas e hipotecas de terceros respecto de obligaciones del arriendo renovado.", funcionesAsociadas := ["garantiaTerceroSeExtiendeARenovacionArt1898"] }
  , { unidadId := "art-1899", categoria := .regla_derrotable, resumen := "Expiración anticipada del arriendo por extinción involuntaria del derecho del arrendador.", funcionesAsociadas := ["expiraArriendoPorExtincionDerechoArt1899"] }
  , { unidadId := "art-1900", categoria := .regla_derrotable, resumen := "Régimen indemnizatorio cuando el arrendador de derecho incierto ocultó esa calidad.", funcionesAsociadas := ["indemnizacionResolucionDerechoArrendadorArt1900"] }
  , { unidadId := "art-1901", categoria := .regla_mixta, resumen := "Reglas sobre frutos pendientes e indemnización estatal por expropiación de cosa arrendada.", funcionesAsociadas := ["reglaExpropiacionArriendoArt1901"] }
  , { unidadId := "art-1902", categoria := .regla_determinista, resumen := "Indemnización por extinción culpable del derecho del arrendador cuando sucesor no respeta arriendo.", funcionesAsociadas := ["indemnizacionExtincionPorCulpaArrendadorArt1902"] }
  , { unidadId := "art-1903", categoria := .regla_determinista, resumen := "Casos taxativos en que adquirentes y acreedores hipotecarios deben respetar el arrendamiento.", funcionesAsociadas := ["TipoAdquirenteArriendoArt1903", "sucesorDebeRespetarArriendoArt1903"] }
  , { unidadId := "art-1904", categoria := .regla_determinista, resumen := "Protección de perjuicios y reembolso de rentas anticipadas del subarrendatario ante extinción.", funcionesAsociadas := ["proteccionSubarrendatarioPorExtincionArt1904"] }
  , { unidadId := "art-1905", categoria := .regla_determinista, resumen := "Efecto del pacto de no enajenar limitado a permanencia en el arriendo hasta su fin natural.", funcionesAsociadas := ["efectoPactoNoEnajenarArriendoArt1905"] }
  , { unidadId := "art-1906", categoria := .regla_determinista, resumen := "Subsistencia del arriendo ante embargo y ejecución por acreedores del arrendador.", funcionesAsociadas := ["subsisteArriendoEnEmbargoArt1906"] }
  , { unidadId := "art-1907", categoria := .regla_determinista, resumen := "Cesación del arriendo por reparaciones necesarias impeditivas del goce.", funcionesAsociadas := ["cesacionArriendoPorReparacionesArt1907"] }
  , { unidadId := "art-1908", categoria := .regla_derrotable, resumen := "Prohibición de terminar arriendo por necesidad propia del arrendador salvo pacto contrario.", funcionesAsociadas := ["puedeCesarPorNecesidadPropiaArt1908"] }
  , { unidadId := "art-1909", categoria := .regla_derrotable, resumen := "Efectos de la insolvencia del arrendatario y facultad de sustitución de acreedores con fianza.", funcionesAsociadas := ["terminaArriendoPorInsolvenciaArt1909"] }
  , { unidadId := "art-1910", categoria := .no_operativa, resumen := "Remisión normativa al Art. 432 para duración de arriendos celebrados por tutores o padres.", funcionesAsociadas := [] }
  , { unidadId := "art-1911", categoria := .regla_derrotable, resumen := "Alcance de reparaciones locativas del inquilino y exención por uso legítimo, fuerza mayor o vetustez.", funcionesAsociadas := ["inquilinoRespondeDeterioroEdificioArt1911"] }
  , { unidadId := "art-1912", categoria := .regla_derrotable, resumen := "Obligaciones locativas específicas sobre paredes, cristales y cerraduras y presunción iuris tantum.", funcionesAsociadas := ["presuncionYAlcanceLocativoInquilinoArt1912"] }
  , { unidadId := "art-1913", categoria := .regla_mixta, resumen := "Deberes de aseo, pozos y chimeneas; perjuicios por negligencia grave y cesación en casos graves.", funcionesAsociadas := ["sancionNegligenciaAseoInquilinoArt1913"] }
  , { unidadId := "art-1914", categoria := .regla_determinista, resumen := "Expulsión del inquilino por objeto ilícito o subarriendo a personas de notoria mala conducta.", funcionesAsociadas := ["procedeExpulsionInquilinoArt1914"] }
  , { unidadId := "art-1915", categoria := .regla_derrotable, resumen := "Equiparación de duración del arriendo de muebles al del edificio salvo pacto contrario.", funcionesAsociadas := ["duracionArriendoMueblesIgualEdificioArt1915"] }
  , { unidadId := "art-1916", categoria := .regla_derrotable, resumen := "Responsabilidad en tiendas y almacenes por culpa sobre mercaderías y vicios no manifiestos.", funcionesAsociadas := ["responsabilidadArrendadorAlmacenArt1916"] }
  , { unidadId := "art-1917", categoria := .regla_determinista, resumen := "Anticipación mínima de 1 período entero de pago para el desahucio de casas o almacenes.", funcionesAsociadas := ["periodosAnticipacionDesahucioCasaArt1917", "desahucioCasaEnPlazoArt1917"] }
  , { unidadId := "art-1918", categoria := .regla_mixta, resumen := "Mora de 1 período en locales no urbanos: 2 reconvenciones con 4 días y seguridad a 30 días.", funcionesAsociadas := ["minPeriodosMoraLocalRuralArt1918", "minReconvencionesMoraRuralArt1918", "minDiasEntreReconvencionesArt1918", "minDiasPlazoPagoSeguridadArt1918", "procedeTerminacionMoraLocalNoUrbanoArt1918"] }
  , { unidadId := "art-1919", categoria := .no_operativa, resumen := "Cláusula de prevalencia de la Ley de Inquilinato para locales dentro del perímetro urbano.", funcionesAsociadas := [] }
  , { unidadId := "art-1920", categoria := .regla_determinista, resumen := "Entrega de predio rústico y remisión a las reglas de cabida de la compraventa.", funcionesAsociadas := ["entregaPredioRusticoYCabidaArt1920"] }
  , { unidadId := "art-1921", categoria := .regla_mixta, resumen := "Deber del colono de gozar como buen padre de familia, fianza y cesación en casos graves.", funcionesAsociadas := ["medidaContraMalUsoColonoArt1921"] }
  , { unidadId := "art-1922", categoria := .regla_derrotable, resumen := "Conservación de bosques por el colono y prohibición de tala comercial sin estipulación.", funcionesAsociadas := ["corteBosquePermitidoColonoArt1922"] }
  , { unidadId := "art-1923", categoria := .regla_derrotable, resumen := "Prohibición de derribar árboles para sembrar o plantar salvo autorización expresa contractual.", funcionesAsociadas := ["puedeDerribarArbolesParaSembrarArt1923"] }
  , { unidadId := "art-1924", categoria := .regla_determinista, resumen := "Deber del colono de vigilar usurpaciones y responsabilidad por omitir aviso conociendo linderos.", funcionesAsociadas := ["colonoResponsableOmisionAvisoUsurpacionArt1924"] }
  , { unidadId := "art-1925", categoria := .regla_determinista, resumen := "Improcedencia de rebaja de renta al colono por casos fortuitos extraordinarios sobre cosechas.", funcionesAsociadas := ["colonoTieneRebajaPorCasoFortuitoArt1925"] }
  , { unidadId := "art-1926", categoria := .regla_derrotable, resumen := "Régimen de predio arrendado con ganados y restitución por cabezas aquerenciadas o en dinero.", funcionesAsociadas := ["restitucionGanadoArriendoValidaArt1926"] }
  , { unidadId := "art-1927", categoria := .regla_derrotable, resumen := "Desahucio de predio rústico sin plazo fijo con 1 año de anticipación desde el día inicial anual.", funcionesAsociadas := ["aniosAnticipacionDesahucioRusticoArt1927", "desahucioRusticoValidoArt1927"] }
  , { unidadId := "art-1928", categoria := .estandar_abierto { unidadId := "art-1928", conceptoIndeterminado := "Costumbre del lugar sobre el tiempo de pago de la renta en predios rústicos", motivoAbstencion := "Estándar consuetudinario local variable no fijado por el Código a falta de estipulación.", autoridadInterprete := "Juez civil competente conforme a prueba de la costumbre local" }, resumen := "Estándar abierto de remisión a la costumbre del lugar sobre la época de pago en predios rústicos.", funcionesAsociadas := [] }
  , { unidadId := "art-1929", categoria := .no_operativa, resumen := "Cláusula de aplicabilidad sujeta a las leyes agrarias vigentes.", funcionesAsociadas := [] }
  , { unidadId := "art-1930", categoria := .definicion, resumen := "Criterio de distinción entre compraventa y arrendamiento en confección de obra material.", funcionesAsociadas := ["NaturalezaContratoObraArt1930", "clasificarContratoObraArt1930"] }
  , { unidadId := "art-1931", categoria := .estandar_abierto { unidadId := "art-1931", conceptoIndeterminado := "Precio ordinario de la obra o estimación equitativa a juicio de peritos", motivoAbstencion := "Valoración pericial de equidad y precio corriente de mercado no reducible a tarifa fija.", autoridadInterprete := "Peritos designados y juez competente" }, resumen := "Estándar abierto para determinación supletoria del precio en confección de obra por peritos.", funcionesAsociadas := [] }
  , { unidadId := "art-1932", categoria := .regla_determinista, resumen := "Efectos de la muerte del tercero fijador del precio según haya iniciado o no la ejecución.", funcionesAsociadas := ["efectoMuerteTerceroFijadorPrecioArt1932"] }
  , { unidadId := "art-1933", categoria := .regla_determinista, resumen := "Perjuicios por incumplimiento y facultad de hacer cesar la obra pagando costos, labor y lucro.", funcionesAsociadas := ["puedeHacerCesarObraArt1933"] }
  , { unidadId := "art-1934", categoria := .regla_derrotable, resumen := "Riesgo de pérdida de la materia a cargo del dueño y tres excepciones de cobro del precio.", funcionesAsociadas := ["artificeReclamaPrecioTrasPerdidaArt1934"] }
  , { unidadId := "art-1935", categoria := .regla_determinista, resumen := "Reconocimiento parcial cuando se convino aprobación de la obra por partes.", funcionesAsociadas := ["procedeReconocimientoParcialArt1935"] }
  , { unidadId := "art-1936", categoria := .regla_determinista, resumen := "Peritaje por ejecución indebida y opción de rehacer la obra o exigir indemnización.", funcionesAsociadas := ["remedioEjecucionIndebidaObraArt1936"] }
  , { unidadId := "art-1937", categoria := .regla_derrotable, resumen := "Construcción por precio único y responsabilidad decenal (10 años) del empresario por ruina o vicios.", funcionesAsociadas := ["aniosResponsabilidadDecenalEdificioArt1937", "responsableDecenalEdificioArt1937"] }
  , { unidadId := "art-1938", categoria := .regla_determinista, resumen := "Extensión de las reglas 3a, 4a y 5a del Art. 1937 a los arquitectos constructores.", funcionesAsociadas := ["arquitectoSujetoAReglasDecenalesArt1938"] }
  , { unidadId := "art-1939", categoria := .regla_determinista, resumen := "Resolución del contrato de obra por muerte del artífice o empresario y subsistencia si muere comitente.", funcionesAsociadas := ["contratoObraSeResuelvePorMuerteArt1939"] }
  , { unidadId := "art-1940", categoria := .no_operativa, resumen := "Cláusula de supletoriedad frente al Código del Trabajo y leyes especiales de construcción.", funcionesAsociadas := [] }
  , { unidadId := "art-1941", categoria := .no_operativa, resumen := "Remisión normativa de obras inmateriales a los Arts. 1931, 1932, 1933 y 1936.", funcionesAsociadas := [] }
  , { unidadId := "art-1942", categoria := .no_operativa, resumen := "Remisión aplicativa de las reglas anteriores a cada una de las obras parciales del servicio.", funcionesAsociadas := [] }
  , { unidadId := "art-1943", categoria := .regla_determinista, resumen := "Terminación de servicios inmateriales y aviso anticipado mínimo de medio período (50 %) en pensiones.", funcionesAsociadas := ["anticipacionMinimaServicioPeriodicoBpsArt1943", "terminacionServicioInmaterialValidaArt1943"] }
  , { unidadId := "art-1944", categoria := .regla_determinista, resumen := "Abono de gastos razonables de ida y vuelta cuando la prestación exigió cambio de residencia.", funcionesAsociadas := ["correspondeGastosViajeServicioArt1944"] }
  , { unidadId := "art-1945", categoria := .regla_determinista, resumen := "Pérdida de desahucio y gastos de viaje por retiro intempestivo o despido por mala conducta.", funcionesAsociadas := ["pierdeDesahucioYGastosPorMalaConductaArt1945"] }
  , { unidadId := "art-1946", categoria := .no_operativa, resumen := "Remisión de compatibilidad respecto de servicios sujetos a las reglas del mandato (Art. 2022).", funcionesAsociadas := [] }
  , { unidadId := "art-1947", categoria := .no_operativa, resumen := "Remisión de servicios inmateriales continuos asalariados al Código del Trabajo y leyes especiales.", funcionesAsociadas := [] }
  , { unidadId := "art-1948", categoria := .definicion, resumen := "Definición del arrendamiento de transporte y roles de acarreador, empresario, consignante y consignatario.", funcionesAsociadas := ["RolTransporteArt1948"] }
  , { unidadId := "art-1949", categoria := .regla_determinista, resumen := "Extensión de obligaciones al empresario de transportes por idoneidad y conducta de su personal.", funcionesAsociadas := ["empresarioRespondePorEmpleadosArt1949"] }
  , { unidadId := "art-1950", categoria := .regla_derrotable, resumen := "Responsabilidad del acarreador por daños a pasajeros y pérdida/deterioro de carga con excepciones.", funcionesAsociadas := ["acarreadorResponsableTransporteArt1950"] }
  , { unidadId := "art-1951", categoria := .regla_derrotable, resumen := "Entrega oportuna en destino salvo fuerza mayor o caso fortuito inevitable con mediana prudencia.", funcionesAsociadas := ["eximeRetardoTransportePorFuerzaMayorArt1951"] }
  , { unidadId := "art-1952", categoria := .regla_determinista, resumen := "Prohibición de incrementar el precio del transporte de una mujer por parto durante el viaje.", funcionesAsociadas := ["aumentaPrecioTransportePorPartoArt1952"] }
  , { unidadId := "art-1953", categoria := .regla_determinista, resumen := "Obligación de pago del flete y resarcimiento de daños imputables al pasajero o vicio de carga.", funcionesAsociadas := ["obligacionContratanteTransporteArt1953"] }
  , { unidadId := "art-1954", categoria := .regla_determinista, resumen := "Pena recíproca de la mitad (50 %) del precio o flete por incomparecencia oportuna en el transporte.", funcionesAsociadas := ["porcentajePenaIncomparecenciaTransporteBpsArt1954", "penaIncomparecenciaTransporteArt1954"] }
  , { unidadId := "art-1955", categoria := .regla_derrotable, resumen := "Transmisión hereditaria del contrato de transporte tras muerte de acarreador o pasajero salvo fuerza mayor.", funcionesAsociadas := ["contratoTransporteTerminaPorMuerteArt1955"] }
  , { unidadId := "art-1956", categoria := .no_operativa, resumen := "Remisión sin perjuicio de las ordenanzas especiales de tráfico y del Código de Comercio.", funcionesAsociadas := [] }
  , { unidadId := "art-1957", categoria := .definicion, resumen := "Definición de sociedad o compañía y atribución de personalidad jurídica distinta a la de los socios.", funcionesAsociadas := ["esSociedadConPersonalidadDistintaArt1957"] }
  , { unidadId := "art-1958", categoria := .regla_derrotable, resumen := "Regla de mayoría en deliberaciones sociales y unanimidad para modificación sustancial salvo pacto.", funcionesAsociadas := ["decisionSociosAprobadaArt1958"] }
  , { unidadId := "art-1959", categoria := .regla_determinista, resumen := "Requisitos esenciales de aporte pecuniariamente apreciable y participación en beneficios económicos.", funcionesAsociadas := ["sociedadTieneElementosEsencialesArt1959"] }
  , { unidadId := "art-1960", categoria := .regla_derrotable, resumen := "Prohibición de sociedad universal de bienes o ganancias, salvo ganancias entre cónyuges.", funcionesAsociadas := ["sociedadPermitidaRespectoUniversalidadArt1960"] }
  , { unidadId := "art-1961", categoria := .regla_derrotable, resumen := "Liquidación y retiro de aportes en sociedad de hecho nula, excluida causa u objeto ilícito.", funcionesAsociadas := ["puedeLiquidarSociedadDeHechoArt1961"] }
  , { unidadId := "art-1962", categoria := .regla_determinista, resumen := "Protección de acciones de terceros de buena fe frente a la nulidad de una sociedad de hecho.", funcionesAsociadas := ["terceroBuenaFeConservaAccionSociedadNulaArt1962"] }
  , { unidadId := "art-1963", categoria := .definicion, resumen := "Distinción entre sociedad comercial (actos de comercio) y sociedad civil.", funcionesAsociadas := ["NaturalezaSociedadArt1963", "clasificarSociedadArt1963"] }
  , { unidadId := "art-1964", categoria := .regla_determinista, resumen := "Facultad de someter una sociedad civil por naturaleza a las reglas de la sociedad comercial.", funcionesAsociadas := ["puedeSujetarseAReglasComercialesArt1964"] }
  , { unidadId := "art-1965", categoria := .definicion, resumen := "Tipología societaria en colectiva, en comandita y anónima.", funcionesAsociadas := ["TipoSocietarioArt1965"] }
  , { unidadId := "art-1966", categoria := .regla_determinista, resumen := "Prohibición a comanditarios de figurar en razón social o administrar bajo sanción de solidaridad colectiva.", funcionesAsociadas := ["comanditarioAdquiereResponsabilidadColectivaArt1966"] }
  , { unidadId := "art-1967", categoria := .regla_determinista, resumen := "Régimen dual aplicable a sociedades colectivas que incluyen socios comanditarios.", funcionesAsociadas := ["regimenSocioEnColectivaMixtaArt1967"] }
  , { unidadId := "art-1968", categoria := .no_operativa, resumen := "Remisión normativa de las sociedades civiles anónimas al régimen comercial de sociedades anónimas.", funcionesAsociadas := [] }
  , { unidadId := "art-1969", categoria := .regla_determinista, resumen := "Reglas supletorias de inicio contractual y duración vitalicia o por tiempo del negocio limitado.", funcionesAsociadas := ["duracionSociedadPorDefectoArt1969"] }
  , { unidadId := "art-1970", categoria := .regla_determinista, resumen := "Libertad contractual para estipular la distribución de ganancias y pérdidas entre socios.", funcionesAsociadas := ["reglaDivisionPactadaValidaArt1970"] }
  , { unidadId := "art-1971", categoria := .regla_mixta, resumen := "Arbitrio de tercero no socio en división de beneficios y plazo de caducidad de 3 meses para impugnar.", funcionesAsociadas := ["maxMesesImpugnarArbitrioSociedadArt1971", "impugnacionArbitrioSociedadAdmisibleArt1971"] }
  , { unidadId := "art-1972", categoria := .regla_determinista, resumen := "Distribución supletoria de beneficios y pérdidas a prorrata de los aportes en el fondo social.", funcionesAsociadas := ["cuotaBeneficioSupletoriaArt1972"] }
  , { unidadId := "art-1973", categoria := .regla_mixta, resumen := "Fijación judicial para socio industrial y limitación de su pérdida a la industria o trabajo.", funcionesAsociadas := ["perdidaSocioIndustrialSinPactoArt1973"] }
  , { unidadId := "art-1974", categoria := .regla_derrotable, resumen := "Compensación global sobre resultado definitivo y exención de colación de dividendos de buena fe.", funcionesAsociadas := ["debeColacionarDividendoArt1974"] }
  , { unidadId := "art-1975", categoria := .regla_determinista, resumen := "Concesión de administración colectiva y carácter esencial cuando consta en contrato social.", funcionesAsociadas := ["administracionEsCondicionEsencialArt1975"] }
  , { unidadId := "art-1976", categoria := .regla_derrotable, resumen := "Restricciones de renuncia y remoción del administrador constitutivo cuya infracción disuelve sociedad.", funcionesAsociadas := ["administradorConstitutivoFinSociedadArt1976"] }
  , { unidadId := "art-1977", categoria := .regla_determinista, resumen := "Acuerdo unánime necesario para continuar sociedad tras justa renuncia o remoción del administrador.", funcionesAsociadas := ["sociedadContinuaTrasJustaSalidaAdminArt1977"] }
  , { unidadId := "art-1978", categoria := .regla_determinista, resumen := "Renuncia y revocación por mayoría de la administración conferida por acto posterior al contrato.", funcionesAsociadas := ["revocacionAdminPosteriorValidaArt1978"] }
  , { unidadId := "art-1979", categoria := .regla_derrotable, resumen := "Autonomía del administrador sujeta a oposición de la mayoría mientras el acto no surta efectos.", funcionesAsociadas := ["mayoriaPuedeOponerseAActoAdminArt1979"] }
  , { unidadId := "art-1980", categoria := .regla_derrotable, resumen := "Actuación separada de múltiples administradores salvo prohibición expresa que veda incluso urgencia.", funcionesAsociadas := ["coadministradorActuaSoloArt1980"] }
  , { unidadId := "art-1981", categoria := .regla_determinista, resumen := "Sujeción estricta al mandato del administrador y límite supletorio al giro ordinario social.", funcionesAsociadas := ["actoDentroMandatoOGiroOrdinarioArt1981"] }
  , { unidadId := "art-1982", categoria := .regla_derrotable, resumen := "Conservación del capital fijo, prohibición de gravamen/alteración y excepción de urgencia.", funcionesAsociadas := ["actoSobreCapitalFijoPermitidoArt1982"] }
  , { unidadId := "art-1983", categoria := .regla_determinista, resumen := "Vinculación de la sociedad dentro de límites legales o poder especial y responsabilidad personal fuera.", funcionesAsociadas := ["actoAdminObligaASociedadArt1983"] }
  , { unidadId := "art-1984", categoria := .regla_determinista, resumen := "Obligación del administrador de rendir cuentas periódicamente o al menos cada 12 meses (anual).", funcionesAsociadas := ["periodicidadDefectoCuentasMesesArt1984", "rendicionCuentasEnPlazoArt1984"] }
  , { unidadId := "art-1985", categoria := .regla_determinista, resumen := "Poder tácito de administrar entre todos los socios y sus cuatro reglas regulatorias.", funcionesAsociadas := ["actuacionSocioSinAdminDesignadoValidaArt1985"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cc_b18_colono_sin_rebaja_por_caso_fortuito_art1925 :
    ∀ (cf : Bool), colonoTieneRebajaPorCasoFortuitoArt1925 cf = false := by
  intro cf
  cases cf <;> rfl

theorem thm_cc_b18_parto_en_viaje_no_aumenta_tarifa_art1952 :
    ∀ (p : Bool), aumentaPrecioTransportePorPartoArt1952 p = false := by
  intro p
  cases p <;> rfl

theorem thm_cc_b18_pena_incomparecencia_mitad_flete_art1954 :
    ∀ (flete : CentavosUSD),
      (penaIncomparecenciaTransporteArt1954 true flete).valor =
        (flete.valor * 5000) / 10000 := by
  intro flete
  rfl

theorem thm_cc_b18_incomparecencia_oportuna_sin_pena_art1954 :
    ∀ (flete : CentavosUSD),
      penaIncomparecenciaTransporteArt1954 false flete = ⟨0⟩ := by
  intro flete
  rfl

theorem thm_cc_b18_garantia_tercero_no_extiende_a_renovacion_art1898 :
    garantiaTerceroSeExtiendeARenovacionArt1898 true = false := by
  rfl

theorem thm_cc_b18_necesidad_propia_sin_pacto_no_cesa_arriendo_art1908 :
    puedeCesarPorNecesidadPropiaArt1908 false = false := by
  rfl

theorem thm_cc_b18_sociedad_ilicita_no_liquidable_civilmente_art1961 :
    puedeLiquidarSociedadDeHechoArt1961 true = false := by
  rfl

theorem thm_cc_b18_cuota_supletoria_cero_sin_fondo_art1972 :
    ∀ (a b : Nat), cuotaBeneficioSupletoriaArt1972 a 0 b = 0 := by
  intro a b
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    reembolsoReparacionIndispensableArt1876 true false true = true ∧
    regimenMejorasUtilesSinConsentimientoArt1877 false false true = (false, true) ∧
    gozaDerechoRetencionArrendatarioArt1878 true false false = true ∧
    usoConformeContratoArriendoArt1879 true = true ∧
    efectoFaltaCuidadoArrendatarioArt1880 false true = (true, true) ∧
    esReparacionLocativaArt1881 true = true ∧
    responsableCulpaPropiaYEntornoArt1882 false true = true ∧
    arrendadorPuedeRetenerBienesArt1883 true false = true ∧
    cuotaCostoPeritajeArriendoArt1884 ⟨10000⟩ = ⟨5000⟩ ∧
    requiereJustiprecioPeritosRentaArt1884 true false = true ∧
    periodicidadPagoPorDefectoArt1885 false true false false = .mensualPredioUrbano ∧
    eximePagoRentaRestanteArt1886 true true = true ∧
    subarriendoOCesionValidaArt1887 true true = true ∧
    responsableDaniosAlRestituirArt1888 false false = true ∧
    restitucionRaizCumplidaArt1889 true true true = true ∧
    arrendatarioEnMoraRestitucionArt1890 true true false = true ∧
    expiraArriendoPorCausalArt1891 .destruccionTotalCosa = true ∧
    requiereDesahucioYPlazoArt1892 false false = true ∧
    revocacionDesahucioValidaArt1893 false = false ∧
    cesacionTiempoVoluntarioValidaArt1894 true true = true ∧
    requiereDesahucioEnPlazoFijoArt1895 true = false ∧
    debePagarRentaHastaUltimoDiaArt1896 true = true ∧
    renovacionTacitaArriendoValidaArt1897 true true true ⟨2⟩ = true ∧
    renovacionTacitaArriendoValidaArt1897 true true true ⟨3⟩ = true ∧
    renovacionTacitaArriendoValidaArt1897 true true true ⟨4⟩ = false ∧
    garantiaTerceroSeExtiendeARenovacionArt1898 false = true ∧
    expiraArriendoPorExtincionDerechoArt1899 true false = true ∧
    indemnizacionResolucionDerechoArrendadorArt1900 true false = true ∧
    reglaExpropiacionArriendoArt1901 false true = true ∧
    indemnizacionExtincionPorCulpaArrendadorArt1902 true false = true := by
  decide

example :
    sucesorDebeRespetarArriendoArt1903 .tituloLucrativo = true ∧
    sucesorDebeRespetarArriendoArt1903 .tituloOnerosoSinEscrituraPublica = false ∧
    proteccionSubarrendatarioPorExtincionArt1904 true true = (true, true) ∧
    efectoPactoNoEnajenarArriendoArt1905 true = true ∧
    subsisteArriendoEnEmbargoArt1906 true = true ∧
    cesacionArriendoPorReparacionesArt1907 true = true ∧
    puedeCesarPorNecesidadPropiaArt1908 true = true ∧
    terminaArriendoPorInsolvenciaArt1909 false = true ∧
    inquilinoRespondeDeterioroEdificioArt1911 false false false = true ∧
    presuncionYAlcanceLocativoInquilinoArt1912 false = true ∧
    sancionNegligenciaAseoInquilinoArt1913 true true = (true, true) ∧
    procedeExpulsionInquilinoArt1914 true false = true ∧
    duracionArriendoMueblesIgualEdificioArt1915 false = true ∧
    responsabilidadArrendadorAlmacenArt1916 true false = (true, false) ∧
    desahucioCasaEnPlazoArt1917 0 = false ∧
    desahucioCasaEnPlazoArt1917 1 = true ∧
    desahucioCasaEnPlazoArt1917 2 = true ∧
    procedeTerminacionMoraLocalNoUrbanoArt1918 0 2 ⟨4⟩ ⟨30⟩ false = false ∧
    procedeTerminacionMoraLocalNoUrbanoArt1918 1 2 ⟨4⟩ ⟨30⟩ false = true ∧
    procedeTerminacionMoraLocalNoUrbanoArt1918 2 2 ⟨4⟩ ⟨30⟩ false = true ∧
    procedeTerminacionMoraLocalNoUrbanoArt1918 1 1 ⟨4⟩ ⟨30⟩ false = false ∧
    procedeTerminacionMoraLocalNoUrbanoArt1918 1 3 ⟨4⟩ ⟨30⟩ false = true ∧
    procedeTerminacionMoraLocalNoUrbanoArt1918 1 2 ⟨3⟩ ⟨30⟩ false = false ∧
    procedeTerminacionMoraLocalNoUrbanoArt1918 1 2 ⟨5⟩ ⟨30⟩ false = true ∧
    procedeTerminacionMoraLocalNoUrbanoArt1918 1 2 ⟨4⟩ ⟨29⟩ true = true ∧
    procedeTerminacionMoraLocalNoUrbanoArt1918 1 2 ⟨4⟩ ⟨30⟩ true = false ∧
    procedeTerminacionMoraLocalNoUrbanoArt1918 1 2 ⟨4⟩ ⟨31⟩ true = false := by
  decide

example :
    entregaPredioRusticoYCabidaArt1920 true = true ∧
    medidaContraMalUsoColonoArt1921 false true = (true, true) ∧
    corteBosquePermitidoColonoArt1922 false true false = true ∧
    corteBosquePermitidoColonoArt1922 false true true = false ∧
    puedeDerribarArbolesParaSembrarArt1923 false = false ∧
    colonoResponsableOmisionAvisoUsurpacionArt1924 true true = true ∧
    restitucionGanadoArriendoValidaArt1926 true true false = true ∧
    desahucioRusticoValidoArt1927 ⟨0⟩ false = false ∧
    desahucioRusticoValidoArt1927 ⟨1⟩ false = true ∧
    desahucioRusticoValidoArt1927 ⟨2⟩ false = true ∧
    clasificarContratoObraArt1930 true = .compraventaPendienteAprobacion ∧
    clasificarContratoObraArt1930 false = .arrendamientoDeObra ∧
    efectoMuerteTerceroFijadorPrecioArt1932 true = false ∧
    puedeHacerCesarObraArt1933 true = true ∧
    artificeReclamaPrecioTrasPerdidaArt1934 false true false false = true ∧
    procedeReconocimientoParcialArt1935 true = true ∧
    remedioEjecucionIndebidaObraArt1936 true = true ∧
    responsableDecenalEdificioArt1937 ⟨9⟩ true false = true ∧
    responsableDecenalEdificioArt1937 ⟨10⟩ true false = true ∧
    responsableDecenalEdificioArt1937 ⟨11⟩ true false = false ∧
    arquitectoSujetoAReglasDecenalesArt1938 true = true ∧
    contratoObraSeResuelvePorMuerteArt1939 true = true ∧
    terminacionServicioInmaterialValidaArt1943 true ⟨10000⟩ ⟨4999⟩ = false ∧
    terminacionServicioInmaterialValidaArt1943 true ⟨10000⟩ ⟨5000⟩ = true ∧
    terminacionServicioInmaterialValidaArt1943 true ⟨10000⟩ ⟨5001⟩ = true ∧
    correspondeGastosViajeServicioArt1944 true = true ∧
    pierdeDesahucioYGastosPorMalaConductaArt1945 true false = true := by
  decide

example :
    empresarioRespondePorEmpleadosArt1949 true = true ∧
    acarreadorResponsableTransporteArt1950 false false false false = true ∧
    eximeRetardoTransportePorFuerzaMayorArt1951 true false = true ∧
    obligacionContratanteTransporteArt1953 true true = true ∧
    penaIncomparecenciaTransporteArt1954 true ⟨10000⟩ = ⟨5000⟩ ∧
    contratoTransporteTerminaPorMuerteArt1955 false = false ∧
    esSociedadConPersonalidadDistintaArt1957 true true true = true ∧
    decisionSociosAprobadaArt1958 false false 3 5 = true ∧
    decisionSociosAprobadaArt1958 false false 2 5 = false ∧
    sociedadTieneElementosEsencialesArt1959 true true = true ∧
    sociedadPermitidaRespectoUniversalidadArt1960 false true true false = true ∧
    puedeLiquidarSociedadDeHechoArt1961 false = true ∧
    terceroBuenaFeConservaAccionSociedadNulaArt1962 true true = true ∧
    clasificarSociedadArt1963 true = .comercial ∧
    puedeSujetarseAReglasComercialesArt1964 true = true ∧
    comanditarioAdquiereResponsabilidadColectivaArt1966 false true = true ∧
    regimenSocioEnColectivaMixtaArt1967 true = .enComandita ∧
    duracionSociedadPorDefectoArt1969 false true = true ∧
    reglaDivisionPactadaValidaArt1970 true = true ∧
    impugnacionArbitrioSociedadAdmisibleArt1971 false true false ⟨2⟩ = true ∧
    impugnacionArbitrioSociedadAdmisibleArt1971 false true false ⟨3⟩ = true ∧
    impugnacionArbitrioSociedadAdmisibleArt1971 false true false ⟨4⟩ = false ∧
    cuotaBeneficioSupletoriaArt1972 25 100 400 = 100 ∧
    perdidaSocioIndustrialSinPactoArt1973 false = true ∧
    debeColacionarDividendoArt1974 true true = false ∧
    administracionEsCondicionEsencialArt1975 true false = true ∧
    administradorConstitutivoFinSociedadArt1976 true false false false = true ∧
    sociedadContinuaTrasJustaSalidaAdminArt1977 true = true ∧
    revocacionAdminPosteriorValidaArt1978 1 3 5 = true ∧
    mayoriaPuedeOponerseAActoAdminArt1979 true false = true ∧
    coadministradorActuaSoloArt1980 false = true ∧
    actoDentroMandatoOGiroOrdinarioArt1981 false true = true ∧
    actoSobreCapitalFijoPermitidoArt1982 false true = true ∧
    actoAdminObligaASociedadArt1983 true false = true ∧
    rendicionCuentasEnPlazoArt1984 ⟨11⟩ false = true ∧
    rendicionCuentasEnPlazoArt1984 ⟨12⟩ false = true ∧
    rendicionCuentasEnPlazoArt1984 ⟨13⟩ false = false ∧
    actuacionSocioSinAdminDesignadoValidaArt1985 false false true = true := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque18
