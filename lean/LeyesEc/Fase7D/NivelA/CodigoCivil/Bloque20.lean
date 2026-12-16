import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque20

Formalización granular integral de las 110 unidades del Bloque20 del **Código Civil**
(`codigo-civil`, Arts. 2096–2205):
- Libro IV, Título XXVIII (Del Comodato, cierre): retención y precario (Arts. 2096–2098)
- Libro IV, Título XXIX (Del Mutuo o Préstamo de Consumo): término de 10 días, intereses, anatocismo y sanción de 20 % por usura (Arts. 2099–2115)
- Libro IV, Título XXX (Del Depósito y del Secuestro): depósito voluntario, necesario, hospedaje y secuestro (Arts. 2116–2162)
- Libro IV, Título XXXI (De los Contratos Aleatorios): juego, apuesta y renta vitalicia (30 días enfermedad, 15 años prescripción) (Arts. 2163–2183)
- Libro IV, Título XXXII (De los Cuasicontratos): agencia oficiosa, pago de lo no debido y comunidad (Arts. 2184–2205)

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque20

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-civil"
def codigoPadre : String := "CodigoCivil"
def bloqueId : String := "Bloque20"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2096", "art-2097", "art-2098", "art-2099", "art-2100", "art-2101", "art-2102", "art-2103", "art-2104", "art-2105"
  , "art-2106", "art-2107", "art-2108", "art-2109", "art-2110", "art-2111", "art-2112", "art-2113", "art-2114", "art-2115"
  , "art-2116", "art-2117", "art-2118", "art-2119", "art-2120", "art-2121", "art-2122", "art-2123", "art-2124", "art-2125"
  , "art-2126", "art-2127", "art-2128", "art-2129", "art-2130", "art-2131", "art-2132", "art-2133", "art-2134", "art-2135"
  , "art-2136", "art-2137", "art-2138", "art-2139", "art-2140", "art-2141", "art-2142", "art-2143", "art-2144", "art-2145"
  , "art-2146", "art-2147", "art-2148", "art-2149", "art-2150", "art-2151", "art-2152", "art-2153", "art-2154", "art-2155"
  , "art-2156", "art-2157", "art-2158", "art-2159", "art-2160", "art-2161", "art-2162", "art-2163", "art-2164", "art-2165"
  , "art-2166", "art-2167", "art-2168", "art-2169", "art-2170", "art-2171", "art-2172", "art-2173", "art-2174", "art-2175"
  , "art-2176", "art-2177", "art-2178", "art-2179", "art-2180", "art-2181", "art-2182", "art-2183", "art-2184", "art-2185"
  , "art-2186", "art-2187", "art-2188", "art-2189", "art-2190", "art-2191", "art-2192", "art-2193", "art-2194", "art-2195"
  , "art-2196", "art-2197", "art-2198", "art-2199", "art-2200", "art-2201", "art-2202", "art-2203", "art-2204", "art-2205"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive ClaseDepositoArt2119 where
  | depositoPropiamenteDicho
  | secuestro
  deriving DecidableEq, Repr, BEq

inductive NivelCulpaDepositoArt2127 where
  | todaCulpaPorPacto
  | culpaLeve
  | culpaGrave
  deriving DecidableEq, Repr, BEq

inductive TipoSecuestroArt2157 where
  | convencional
  | judicial
  deriving DecidableEq, Repr, BEq

inductive ContratoAleatorioArt2163 where
  | seguro
  | prestamoGruesaVentura
  | juego
  | apuesta
  | rentaVitalicia
  deriving DecidableEq, Repr, BEq

inductive FormaPrecioRentaArt2172 where
  | dinero
  | cosaRaiz
  | cosaMueble
  deriving DecidableEq, Repr, BEq

inductive FuenteObligacionSinConvencionArt2184 where
  | ley
  | cuasicontrato
  | delito
  | cuasidelito
  deriving DecidableEq, Repr, BEq

inductive CuasicontratoPrincipalArt2185 where
  | agenciaOficiosa
  | pagoDeLoNoDebido
  | comunidad
  deriving DecidableEq, Repr, BEq

inductive NivelCulpaGerenteArt2188 where
  | doloOCulpaGrave
  | culpaLeve
  | todaCulpa
  deriving DecidableEq, Repr, BEq

inductive ReglaCargaPruebaIndebidoArt2198 where
  | demandantePruebaQueNoEraDebido
  | demandantePruebaPagoYPresumeIndebido
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales (Arts. 2096–2205)
-- ============================================================================

/-- Art. 2096 CC: retención del comodatario mientras no se efectúa la indemnización, salvo que el
    comodante caucione el pago de la condena. -/
def retencionComodatarioPorIndemnizacionArt2096
    (indemnizacionPendiente comodanteCaucionoPago : Bool) : Bool :=
  indemnizacionPendiente && !comodanteCaucionoPago

/-- Art. 2097 CC: el comodato toma el título de precario cuando el comodante se reserva pedir la
    restitución en cualquier tiempo. -/
def esPrecarioPorReservaArt2097 (reservaRestitucionEnCualquierTiempo : Bool) : Bool :=
  reservaRestitucionEnCualquierTiempo

/-- Art. 2098 CC: precario tácito (sin servicio particular ni plazo) o tenencia de cosa ajena sin
    contrato previo por ignorancia o mera tolerancia del dueño. -/
def constituyePrecarioArt2098
    (sinServicioNiTiempoFijado tenenciaSinContratoPorIgnoranciaOTolerancia : Bool) : Bool :=
  sinServicioNiTiempoFijado || tenenciaSinContratoPorIgnoranciaOTolerancia

/-- Art. 2099 CC: definición de mutuo como entrega de cosas fungibles con cargo de restituir otras
    tantas del mismo género y calidad. -/
def esMutuoDefinidoArt2099 (cosasFungibles cargoRestituirMismoGeneroYCalidad : Bool) : Bool :=
  cosasFungibles && cargoRestituirMismoGeneroYCalidad

/-- Art. 2100 CC: perfeccionamiento real del mutuo por la tradición y transferencia del dominio. -/
def mutuoPerfectoYTransfiereDominioArt2100 (tradicionRealizada : Bool) : Bool :=
  tradicionRealizada

/-- Art. 2101 CC: restitución de fungibles no dinero en igual cantidad, género y calidad, o su
    valor al tiempo y lugar del pago si no es posible o no lo exige el acreedor. -/
def admitePagoValorEnMutuoFungibleArt2101
    (posibleRestituirEspecie acreedorExigeEspecie : Bool) : Bool :=
  !posibleRestituirEspecie || !acreedorExigeEspecie

/-- Art. 2102 CC: en mutuo de dinero solo se debe la suma numérica enunciada (nominalismo),
    admitiéndose otra moneda según equivalencia legal. -/
def montoNominalMutuoDineroArt2102
    (sumaEnunciada : CentavosUSD) (cumpleEquivalenciaMonedaLegal : Bool) : CentavosUSD :=
  if cumpleEquivalenciaMonedaLegal then sumaEnunciada else ⟨0⟩

/-- Art. 2103 CC: sin término fijado para el pago, no es exigible sino después de transcurridos `10`
    días subsiguientes a la entrega. -/
def plazoLegalMutuoDiasArt2103 : Dias := ⟨10⟩

def mutuoExigibleSinTerminoArt2103 (diasDesdeEntrega : Dias) : Bool :=
  decide (diasDesdeEntrega.valor > plazoLegalMutuoDiasArt2103.valor)

/-- Art. 2105 CC: préstamo por no propietario: reivindicación si hay identidad; si no, mala fe paga
    inmediatamente con máximo interés y buena fe goza del plazo legal de `10` días. -/
def exigiblePagoMutuoCosaAjenaArt2105
    (identidadSubsiste recibioDeMalaFe : Bool) (diasDesdeEntrega : Dias) : Bool :=
  if identidadSubsiste then false
  else if recibioDeMalaFe then true
  else mutuoExigibleSinTerminoArt2103 diasDesdeEntrega

/-- Art. 2106 CC: responsabilidad del mutuante por vicios ocultos o mala calidad y derecho de
    rescisión si conocidos no se hubiera celebrado el contrato. -/
def puedeRescindirMutuoPorViciosArt2106
    (viciosOcultosConocidosPorMutuanteSinAviso determinantesParaContratar : Bool) : Bool :=
  viciosOcultosConocidosPorMutuanteSinAviso && determinantesParaContratar

/-- Art. 2107 CC: facultad del mutuario de pagar anticipadamente salvo que se hayan pactado intereses. -/
def pagoAnticipadoMutuoPermitidoArt2107 (interesesPactados : Bool) : Bool :=
  !interesesPactados

/-- Art. 2108 CC: licitud de estipular intereses en dinero o cosas fungibles. -/
def interesMutuoPermitidoArt2108 (enDineroOCosasFungibles : Bool) : Bool :=
  enDineroOCosasFungibles

/-- Art. 2109 CC: tope del interés convencional frente al máximo legal (reducción de oficio del
    exceso) y validación de interés corriente/reajustable/mora. -/
def interesConvencionalAjustadoBpsArt2109 (interesPactadoBps maximoLegalBps : PuntosBase) : PuntosBase :=
  ⟨Nat.min interesPactadoBps.valor maximoLegalBps.valor⟩

/-- Art. 2110 CC: aplicación del interés legal a intereses pactados sin cuota, precio impago de
    fundos o retención indebida de fundos. -/
def aplicaInteresLegalArt2110
    (estipuladoSinCuota precioFundoImpago retencionIndebidaFundo : Bool) : Bool :=
  estipuladoSinCuota || precioFundoImpago || retencionIndebidaFundo

/-- Art. 2111 CC: derecho a repetir o imputar al capital los intereses pagados no estipulados. -/
def puedeRepetirOImputarInteresesArt2111 (interesesPagadosFueronEstipulados : Bool) : Bool :=
  !interesesPagadosFueronEstipulados

/-- Art. 2112 CC: presunción de pago de intereses por carta de pago del capital sin reserva expresa. -/
def presumeInteresesPagadosArt2112
    (cartaPagoCapital reservaExpresaIntereses : Bool) : Bool :=
  cartaPagoCapital && !reservaExpresaIntereses

/-- Art. 2113 CC: prohibición absoluta de estipular intereses de intereses (anatocismo). -/
def anatocismoPermitidoArt2113 (_estipulacionInteresesSobreIntereses : Bool) : Bool :=
  false

/-- Art. 2114 CC: en préstamos pagaderos en especies o cantidad prefijada, la acción por mora se
    limita al capital prestado más intereses legales sin excederse bajo cláusula penal. -/
def topeReclamoMoraEspeciesArt2114 (capitalMasIntereses montoReclamado : CentavosUSD) : CentavosUSD :=
  ⟨Nat.min capitalMasIntereses.valor montoReclamado.valor⟩

/-- Art. 2115 CC: sanción por usura: pérdida del `20 %` (`2000` bps) del crédito en favor del IESS
    (Seguro Social Campesino); presunción de usura por recibos sin monto concreto. -/
def tasaSancionUsuraBpsArt2115 : PuntosBase := ⟨2000⟩

def sancionUsuraIESSArt2115 (credito : CentavosUSD) (esUsura : Bool) : CentavosUSD :=
  if esUsura then ⟨aplicarPuntosBase credito.valor tasaSancionUsuraBpsArt2115⟩
  else ⟨0⟩

def presuncionUsuraPorReciboIndeterminadoArt2115
    (otorgoReciboOAnotacion determinoMontoConcreto : Bool) : Bool :=
  otorgoReciboOAnotacion && !determinoMontoConcreto

/-- Art. 2116 CC: definición general de depósito (cosa corporal, guardar y restituir en especie). -/
def esDepositoGeneralArt2116 (cosaCorporal encargoGuardarYRestituirEnEspecie : Bool) : Bool :=
  cosaCorporal && encargoGuardarYRestituirEnEspecie

/-- Art. 2117 CC: perfección real del depósito por la entrega de la cosa. -/
def depositoPerfeccionadoArt2117 (entregaRealizada : Bool) : Bool :=
  entregaRealizada

/-- Art. 2118 CC: entrega por transferencia de tenencia o convención de retener como depósito. -/
def entregaDepositoValidaArt2118 (transfiereTenencia convenioRetenerComoDeposito : Bool) : Bool :=
  transfiereTenencia || convenioRetenerComoDeposito

/-- Art. 2119 CC: clasificación bipartita del depósito en propiamente dicho y secuestro. -/
def esModalidadDepositoArt2119 (_c : ClaseDepositoArt2119) : Bool :=
  true

/-- Art. 2120 CC: depósito propiamente dicho recae sobre cosa corporal y mueble para restituir a voluntad. -/
def esDepositoPropiamenteDichoArt2120 (cosaCorporalYMueble restitucionAVoluntadDepositante : Bool) : Bool :=
  cosaCorporalYMueble && restitucionAVoluntadDepositante

/-- Art. 2121 CC: error sobre identidad/sustancia/calidad/cantidad no invalida; error sobre persona o
    peligro autoriza restitución inmediata. -/
def puedeRestituirInmediatamenteDepositoArt2121
    (errorSobrePersonaDepositante guardaAcarreaPeligro : Bool) : Bool :=
  errorSobrePersonaDepositante || guardaAcarreaPeligro

/-- Art. 2122 CC: ante omisión de forma escrita exigible, prevalece la palabra del depositario. -/
def prevalecePalabraDepositarioArt2122 (debioOtorgarsePorEscrito omitidaFormalidadEscrita : Bool) : Bool :=
  debioOtorgarsePorEscrito && omitidaFormalidadEscrita

/-- Art. 2123 CC: efectos según capacidad de depositante y depositario (acción personal hasta
    enriquecimiento si depositario incapaz ya no tiene la cosa). -/
def alcanceAccionContraDepositarioIncapazArt2123
    (cosaEnPoderDepositario valorEnriquecimiento valorCosa : CentavosUSD) (enPoder : Bool) : CentavosUSD :=
  let _ := cosaEnPoderDepositario
  if enPoder then valorCosa else valorEnriquecimiento

/-- Art. 2124 CC: gratuidad del depósito propiamente dicho; remuneración lo convierte en arrendamiento
    de servicio sujeto a culpa leve. -/
def degeneraEnArrendamientoServicioArt2124 (estipulaRemuneracionPorCustodia : Bool) : Bool :=
  estipulaRemuneracionPorCustodia

/-- Art. 2126 CC: depósito de dinero sin contenedor cerrado/llave ni precaución contra toma sin
    fractura presume permiso de uso y obligación de restituir otro tanto. -/
def presumePermisoEmplearDineroArt2126 (enContenedorCerradoConPrecaucion : Bool) : Bool :=
  !enContenedorCerradoConPrecaucion

/-- Art. 2127 CC: nivel de culpa exigible al depositario según pacto, ofrecimiento espontáneo o interés. -/
def culpaDepositarioArt2127
    (pactoTodaCulpa ofrecioOPretendioPreferencia interesPersonalUsoORemuneracion : Bool) : NivelCulpaDepositoArt2127 :=
  if pactoTodaCulpa then .todaCulpaPorPacto
  else if ofrecioOPretendioPreferencia || interesPersonalUsoORemuneracion then .culpaLeve
  else .culpaGrave

/-- Art. 2128 CC: deber de guardar incluye respetar sellos y cerraduras del bulto. -/
def cumpleDeberSellosYCerradurasArt2128 (respetoSellosYCerraduras : Bool) : Bool :=
  respetoSellosYCerraduras

/-- Art. 2129 CC: fractura de sellos/cerraduras presume culpa del depositario y da fe al depositante
    salvo prueba en contrario de ausencia de culpa. -/
def seEstaADeclaracionDepositanteArt2129 (huboFracturaOCerraduraForzada proboAusenciaCulpa : Bool) : Bool :=
  huboFracturaOCerraduraForzada && !proboAusenciaCulpa

/-- Art. 2130 CC: prohibición de violar o ser obligado a revelar el secreto de un depósito de confianza. -/
def obligadoARevelarSecretoDepositoArt2130 (_esDepositoDeConfianza : Bool) : Bool :=
  false

/-- Art. 2131 CC: devolución antes del tiempo fijado prohibida al depositario salvo excepción legal. -/
def depositarioPuedeDevolverAntesPlazoArt2131
    (plazoFijado existeExcepcionLegal : Bool) : Bool :=
  !plazoFijado || existeExcepcionLegal

/-- Art. 2132 CC: facultad del depositario de exigir retiro y consignar al vencer término o por peligro/perjuicio. -/
def depositarioPuedeExigirDisposicionArt2132
    (terminoCumplido peligraOCausaPerjuicio : Bool) : Bool :=
  terminoCumplido || peligraOCausaPerjuicio

/-- Art. 2133 CC: deber de restituir las mismas cosas individuales salvo depósito irregular de dinero. -/
def debeRestituirMismaCosaIndividualArt2133 (esDineroConPermisoEmpleo : Bool) : Bool :=
  !esDineroConPermisoEmpleo

/-- Art. 2134 CC: restitución de la cosa depositada comprende todas sus accesiones y frutos. -/
def restitucionIncluyeAccesionesYFrutosArt2134 (incluyeAccesionesYFrutos : Bool) : Bool :=
  incluyeAccesionesYFrutos

/-- Art. 2135 CC: exención por caso fortuito sin mora, con obligación de restituir precio o subrogado. -/
def debeRestituirSubrogadoCasoFortuitoArt2135
    (enMora recibioPrecioUOtraCosaPorAccidente : Bool) : Bool :=
  !enMora && recibioPrecioUOtraCosaPorAccidente

/-- Art. 2136 CC: venta de buena fe por herederos ignorantes del depósito: restitución del precio o
    cesión de acciones cuando reivindicación no procede o no se ejerce. -/
def puedeExigirPrecioOCesionHerederosArt2136
    (herederosIgnorabanDeposito usaReivindicacionEficaz : Bool) : Bool :=
  herederosIgnorabanDeposito && !usaReivindicacionEficaz

/-- Art. 2137 CC: costos de transporte necesarios para la restitución son de cargo del depositante. -/
def transporteRestitucionCargoDepositanteArt2137 (necesarioParaRestitucion : Bool) : Bool :=
  necesarioParaRestitucion

/-- Art. 2139 CC: prohibición de retener depósito por compensación o crédito ajeno, salvo expensas y
    perjuicios del Art. 2140. -/
def retencionDepositarioPermitidaArt2139
    (consentimientoDepositante esPorExpensasConservacionOPerjuiciosArt2140 : Bool) : Bool :=
  consentimientoDepositante || esPorExpensasConservacionOPerjuiciosArt2140

/-- Art. 2140 CC: reembolso de expensas necesarias de conservación e indemnización de perjuicios sin culpa. -/
def depositanteDebeExpensasYPerjuiciosArt2140
    (expensasConservacionProbables perjuiciosSinCulpaDepositario : Bool) : Bool :=
  expensasConservacionProbables || perjuiciosSinCulpaDepositario

/-- Art. 2141 CC: definición de depósito necesario por calamidad sin libre elección de depositario. -/
def esDepositoNecesarioArt2141 (eleccionForzadaPorCalamidad : Bool) : Bool :=
  eleccionForzadaPorCalamidad

/-- Art. 2142 CC: admisibilidad de toda especie de prueba en el depósito necesario. -/
def admiteTodaPruebaDepositoNecesarioArt2142 (esDepositoNecesario : Bool) : Bool :=
  esDepositoNecesario

/-- Art. 2143 CC: depósito necesario recibido por adulto sin libre administración pero en sana razón
    obliga como cuasicontrato sin autorización de representante legal. -/
def obligaIncapazSanaRazonDepositoNecesarioArt2143 (esAdultoEnSanaRazon : Bool) : Bool :=
  esAdultoEnSanaRazon

/-- Art. 2144 CC: extensión de la responsabilidad del depositario necesario hasta la culpa leve. -/
def respondeCulpaLeveDepositoNecesarioArt2144 (esDepositoNecesario : Bool) : Bool :=
  esDepositoNecesario

/-- Art. 2146 CC: equiparación a depósito necesario de efectos entregados en hotel o establecimiento. -/
def asimiladoADepositoNecesarioHotelArt2146 (entregadosAPropietarioOAdminHotel : Bool) : Bool :=
  entregadosAPropietarioOAdminHotel

/-- Art. 2147 CC: responsabilidad hotelera por daños, hurtos y robos salvo fuerza mayor sin culpa/dolo. -/
def hotelRespondeEfectosEntregadosArt2147
    (danoOHurtoPorDependientesOVisitantes fuerzaMayorNoImputable : Bool) : Bool :=
  danoOHurtoPorDependientesOVisitantes && !fuerzaMayorNoImputable

/-- Art. 2148 CC: responsabilidad hotelera sobre efectos alrededor del alojado respecto de empleados o
    extraños que no sean familiares o visitantes del alojado. -/
def hotelRespondeEfectosAlrededorArt2148
    (causadoPorEmpleadoOExtrano esFamiliarOVisitanteDelAlojado : Bool) : Bool :=
  causadoPorEmpleadoOExtrano && !esFamiliarOVisitanteDelAlojado

/-- Art. 2150 CC: pérdida de acción sobre efectos de gran valor no ordinarios si el viajero omitió avisar. -/
def reclamoEfectosGranValorAdmisibleArt2150
    (esDeGranValorNoOrdinario avisoYMostroSiSeExigio : Bool) : Bool :=
  !esDeGranValorNoOrdinario || avisoYMostroSiSeExigio

/-- Art. 2151 CC: absolución del propietario/administrador por negligencia del alojado. -/
def hotelAbsueltoPorNegligenciaAlojadoArt2151 (imputableANegligenciaAlojado : Bool) : Bool :=
  imputableANegligenciaAlojado

/-- Art. 2152 CC: cesación de responsabilidad hotelera por convenio de exoneración. -/
def hotelExoneradoPorConvenioArt2152 (existeConvenioExoneracion : Bool) : Bool :=
  existeConvenioExoneracion

/-- Art. 2154 CC: definición de secuestro como depósito de cosa disputada para restituir al vencedor. -/
def esSecuestroDefinidoArt2154 (cosaDisputadaPorDosOMas cargoRestituirAlVencedor : Bool) : Bool :=
  cosaDisputadaPorDosOMas && cargoRestituirAlVencedor

/-- Art. 2156 CC: admisibilidad de muebles e inmuebles como objeto de secuestro. -/
def objetoSecuestrableValidoArt2156 (esMuebleOInmueble : Bool) : Bool :=
  esMuebleOInmueble

/-- Art. 2157 CC: constitución de secuestro convencional (consentimiento) o judicial (decreto judicial). -/
def constitucionSecuestroValidaArt2157
    (tipo : TipoSecuestroArt2157) (consentimientoDisputantes decretoJuez : Bool) : Bool :=
  match tipo with
  | .convencional => consentimientoDisputantes
  | .judicial => decretoJuez

/-- Art. 2158 CC: obligación de los depositantes frente al secuestre por gastos y daños del secuestro. -/
def depositantesDebenGastosSecuestreArt2158 (gastosODanosCausadosPorSecuestro : Bool) : Bool :=
  gastosODanosCausadosPorSecuestro

/-- Art. 2159 CC: reivindicación de tenencia por el secuestre contra cualquiera, salvo entrega consentida
    por todos o decretada por el juez. -/
def secuestrePuedeReclamarTenenciaArt2159
    (tomadaSinConsentimientoTotalSinDecretoJudicial : Bool) : Bool :=
  tomadaSinConsentimientoTotalSinDecretoJudicial

/-- Art. 2160 CC: secuestre de inmueble tiene facultades y deberes de mandatario y rinde cuentas. -/
def secuestreInmuebleRindeCuentasArt2160 (esSecuestreDeInmueble : Bool) : Bool :=
  esSecuestreDeInmueble

/-- Art. 2161 CC: exoneración o cesación del secuestre antes de sentencia firme ejecutoriada. -/
def puedeCesarSecuestreAntesSentenciaArt2161
    (tipo : TipoSecuestroArt2157)
    (necesidadImperiosaConAviso voluntadUnanimePartes decretoJuez : Bool) : Bool :=
  if necesidadImperiosaConAviso then true
  else match tipo with
  | .convencional => voluntadUnanimePartes
  | .judicial => decretoJuez

/-- Art. 2162 CC: deber de restitución del secuestre al adjudicatario una vez ejecutoriada la sentencia. -/
def secuestreDebeRestituirArt2162 (sentenciaAdjudicacionEjecutoriada : Bool) : Bool :=
  sentenciaAdjudicacionEjecutoriada

/-- Art. 2163 CC: clasificación de los 5 contratos aleatorios y su pertenencia al Código Civil vs Comercio. -/
def reguladoEnCodigoCivilAleatorioArt2163 (c : ContratoAleatorioArt2163) : Bool :=
  match c with
  | .seguro => false
  | .prestamoGruesaVentura => false
  | .juego => true
  | .apuesta => true
  | .rentaVitalicia => true

/-- Art. 2165 CC: juego y apuesta no dan acción sino excepción; irrepetibilidad de lo pagado salvo dolo. -/
def puedeExigirORepetirJuegoApuestaArt2165 (ganadorExigePago perdedorPagoConDoloDelGanador : Bool) : Bool :=
  !ganadorExigePago && perdedorPagoConDoloDelGanador

/-- Art. 2166 CC: configuración de dolo en apuesta por conocimiento cierto del resultado. -/
def existeDoloEnApuestaArt2166 (sabiaDeCiertoVerificacionHecho : Bool) : Bool :=
  sabiaDeCiertoVerificacionHecho

/-- Art. 2167 CC: repetición absoluta por representantes legales de lo pagado por incapaz. -/
def repetiblePagoIncapazJuegoArt2167 (pagadoPorQuienNoTieneLibreAdmin : Bool) : Bool :=
  pagadoPorQuienNoTieneLibreAdmin

/-- Art. 2168 CC: acción judicial en juegos de fuerza o destreza corporal sin contravención legal/policial. -/
def juegoDestrezaProduceAccionArt2168
    (esFuerzaODestrezaCorporal contravieneLeyOReglamentoPolicia : Bool) : Bool :=
  esFuerzaODestrezaCorporal && !contravieneLeyOReglamentoPolicia

/-- Art. 2169 CC: definición de constitución de renta vitalicia onerosa durante la vida de parte o tercero. -/
def esRentaVitaliciaArt2169 (tituloOneroso pensionPeriodicaDuranteVida : Bool) : Bool :=
  tituloOneroso && pensionPeriodicaDuranteVida

/-- Art. 2170 CC: validez de pluralidad simultánea o sucesiva de beneficiarios existentes al contratar. -/
def beneficiariosRentaValidosArt2170 (todosExistenAlTiempoContrato : Bool) : Bool :=
  todosExistenAlTiempoContrato

/-- Art. 2171 CC: validez de varios individuos designados para duración, existentes al tiempo del contrato. -/
def vidasDesignadasValidasArt2171 (todasExistenAlTiempoContrato : Bool) : Bool :=
  todasExistenAlTiempoContrato

/-- Art. 2172 CC: precio libre (dinero/raíz/mueble) y exigencia de que la pensión sea únicamente en dinero. -/
def prestacionesRentaValidasArt2172
    (_precio : FormaPrecioRentaArt2172) (pensionEnDinero : Bool) : Bool :=
  pensionEnDinero

/-- Art. 2173 CC: libertad de proporción entre pensión y precio de la renta vitalicia. -/
def proporcionRentaPermitidaArt2173 (precioCentavos pensionCentavos : CentavosUSD) : Bool :=
  precioCentavos.valor > 0 && pensionCentavos.valor > 0

/-- Art. 2174 CC: solemnidad de escritura pública y perfección real por entrega del precio. -/
def rentaVitaliciaPerfectaArt2174 (otorgadaEscrituraPublica entregadoPrecio : Bool) : Bool :=
  otorgadaEscrituraPublica && entregadoPrecio

/-- Art. 2175 CC: nulidad por muerte previa a perfección o enfermedad preexistente mortal dentro de `30` días. -/
def plazoEnfermedadMortalRentaDiasArt2175 : Dias := ⟨30⟩

def rentaVitaliciaNulaPorMuerteArt2175
    (murioAntesPerfeccionarse enfermedadPreexistenteMortal : Bool) (diasHastaMuerte : Dias) : Bool :=
  murioAntesPerfeccionarse ||
  (enfermedadPreexistenteMortal && decide (diasHastaMuerte.valor ≤ plazoEnfermedadMortalRentaDiasArt2175.valor))

/-- Art. 2176 CC: irrescindibilidad de renta vitalicia por mora o devolución salvo estipulación expresa. -/
def puedePedirRescisionRentaArt2176 (estipuladaEnContrato : Bool) : Bool :=
  estipuladaEnContrato

/-- Art. 2177 CC: derecho de ejecución por pensiones atrasadas y exigencia de seguridades futuras. -/
def puedeEjecutarYExigirSeguridadesArt2177 (impagoPensiones : Bool) : Bool :=
  impagoPensiones

/-- Art. 2178 CC: facultad del acreedor de pedir anulación si deudor no presta seguridades estipuladas. -/
def puedeAnularPorFaltaSeguridadesArt2178
    (seguridadesEstipuladas deudorPrestoSeguridades : Bool) : Bool :=
  seguridadesEstipuladas && !deudorPrestoSeguridades

/-- Art. 2179 CC: transmisibilidad hereditaria cuando el tercero referencia sobrevive al beneficiario. -/
def rentaTransmisibleASucesoresArt2179 (terceroReferenciaSobreviveABeneficiario : Bool) : Bool :=
  terceroReferenciaSobreviveABeneficiario

/-- Art. 2180 CC: exigibilidad del pago condicionada a prueba de existencia de la persona referencia. -/
def exigiblePagoRentaArt2180 (probadaExistenciaPersonaReferencia : Bool) : Bool :=
  probadaExistenciaPersonaReferencia

/-- Art. 2181 CC: cómputo de la pensión del año de fallecimiento según estipulación de pago anticipado
    o prorrata de días corridos. -/
def pensionAnoFallecimientoCentavosArt2181
    (pagoAnticipadoEstipulado : Bool) (pensionAnual : CentavosUSD) (diasCorridos : Dias) : CentavosUSD :=
  if pagoAnticipadoEstipulado then pensionAnual
  else ⟨(pensionAnual.valor * diasCorridos.valor) / 365⟩

/-- Art. 2182 CC: prescripción de la renta vitalicia solo tras más de `15` años continuos sin percibirse
    ni demandarse. -/
def plazoPrescripcionRentaAniosArt2182 : Anios := ⟨15⟩

def rentaVitaliciaPrescritaArt2182 (aniosSinPercibirNiDemandar : Anios) : Bool :=
  decide (aniosSinPercibirNiDemandar.valor > plazoPrescripcionRentaAniosArt2182.valor)

/-- Art. 2183 CC: renta vitalicia constituida gratuitamente no es aleatoria y se rige por donaciones/legados. -/
def esContratoAleatorioRentaArt2183 (esGratuita : Bool) : Bool :=
  !esGratuita

/-- Art. 2184 CC: clasificación de hechos voluntarios sin convención en cuasicontrato, delito o cuasidelito. -/
def calificarHechoSinConvencionArt2184
    (nacidaDeLey hechoLicito intencionDeDanar : Bool) : FuenteObligacionSinConvencionArt2184 :=
  if nacidaDeLey then .ley
  else if hechoLicito then .cuasicontrato
  else if intencionDeDanar then .delito
  else .cuasidelito

/-- Art. 2185 CC: los tres principales cuasicontratos del Código Civil. -/
def esCuasicontratoPrincipalArt2185 (_c : CuasicontratoPrincipalArt2185) : Bool :=
  true

/-- Art. 2186 CC: definición de agencia oficiosa (administración de negocios ajenos sin mandato). -/
def esAgenciaOficiosaArt2186 (administraNegociosAjenos sinMandato : Bool) : Bool :=
  administraNegociosAjenos && sinMandato

/-- Art. 2188 CC: graduación de responsabilidad del agente oficioso según las circunstancias. -/
def culpaExigibleGerenteArt2188
    (salvoDePeligroInminente ofrecioImpidiendoAOtros : Bool) : NivelCulpaGerenteArt2188 :=
  if salvoDePeligroInminente then .doloOCulpaGrave
  else if ofrecioImpidiendoAOtros then .todaCulpa
  else .culpaLeve

/-- Art. 2189 CC: deber de continuidad en la gestión hasta que interesado o herederos puedan disponer. -/
def gerenteDebeContinuarGestionArt2189 (interesadoOHerederosDispusieron : Bool) : Bool :=
  !interesadoOHerederosDispusieron

/-- Art. 2190 CC: buen manejo obliga a reembolsar expensas útiles/necesarias (sin salario); mal manejo
    genera responsabilidad de perjuicios. -/
def reembolsoYSalarioGerenteArt2190 (bienAdministrado : Bool) : Bool × Bool :=
  (bienAdministrado, false)

/-- Art. 2191 CC: gestión contra expresa prohibición solo da acción por utilidad efectiva existente al
    tiempo de la demanda. -/
def accionContraProhibicionExpresaArt2191
    (utilidadEfectiva existenteAlTiempoDemanda : Bool) : Bool :=
  utilidadEfectiva && existenteAlTiempoDemanda

/-- Art. 2192 CC: reembolso hasta utilidad efectiva existente al tiempo de demanda en negocio propio putativo. -/
def reembolsoNegocioPropioPutativoArt2192
    (creyoHacerPropio utilidadEfectivaExistenteAlDemandar : Bool) : Bool :=
  creyoHacerPropio && utilidadEfectivaExistenteAlDemandar

/-- Art. 2193 CC: gestión creyendo servir a otra persona obliga y da derechos frente al verdadero interesado. -/
def vinculaConVerdaderoInteresadoArt2193 (creyoServirAOtraPersona : Bool) : Bool :=
  creyoServirAOtraPersona

/-- Art. 2194 CC: requisito de cuenta regular justificada previa para que el gerente pueda accionar. -/
def gerentePuedeAccionarArt2194 (presentoCuentaRegularConJustificativos : Bool) : Bool :=
  presentoCuentaRegularConJustificativos

/-- Art. 2195 CC: repetición por pago indebido por error, salvo supresión/cancelación de título por el
    acreedor en pago de deuda ajena (subrogación contra deudor). -/
def puedeRepetirContraReceptorArt2195
    (pagoPorError noDebia acreedorSuprimioTituloDeudaAjena : Bool) : Bool :=
  pagoPorError && noDebia && !acreedorSuprimioTituloDeudaAjena

/-- Art. 2196 CC: irrepetibilidad absoluta de lo pagado por obligación puramente natural (Art. 1486). -/
def repetibleObligacionNaturalArt2196 (_esObligacionNatural : Bool) : Bool :=
  false

/-- Art. 2197 CC: repetición de lo pagado por error de derecho sin fundamento ni siquiera natural. -/
def repetibleErrorDerechoArt2197 (fundamentoNaturalOCivil : Bool) : Bool :=
  !fundamentoNaturalOCivil

/-- Art. 2198 CC: distribución de carga probatoria según confesión o negativa del pago. -/
def cargaPruebaPagoIndebidoArt2198 (demandadoConfiesaPago : Bool) : ReglaCargaPruebaIndebidoArt2198 :=
  if demandadoConfiesaPago then .demandantePruebaQueNoEraDebido
  else .demandantePruebaPagoYPresumeIndebido

/-- Art. 2199 CC: no se presume donación en pago de lo no debido salvo prueba de conocimiento perfecto
    de hecho y de derecho. -/
def sePresumeDonacionIndebidoArt2199 (probadoConocimientoPerfectoHechoYDerecho : Bool) : Bool :=
  probadoConocimientoPerfectoHechoYDerecho

/-- Art. 2200 CC: restitución de dinero o fungibles indebidos y abono de intereses corrientes si hay mala fe. -/
def debeInteresesRestitucionIndebidoArt2200 (recibioDeMalaFe : Bool) : Bool :=
  recibioDeMalaFe

/-- Art. 2201 CC: exención de deterioros/pérdidas para receptor de buena fe (salvo enriquecimiento)
    versus responsabilidad de poseedor de mala fe desde el conocimiento. -/
def respondeDeterioroPorNegligenciaArt2201
    (conocePagoIndebido seHizoMasRico : Bool) : Bool :=
  conocePagoIndebido || seHizoMasRico

/-- Art. 2202 CC: venta de especie indebida: buena fe restituye precio y cede acciones; mala fe responde
    como poseedor que dolosamente dejó de poseer. -/
def limitadoAPrecioVentaIndebidoArt2202 (vendioDeBuenaFe : Bool) : Bool :=
  vendioDeBuenaFe

/-- Art. 2203 CC: persecución contra terceros: prohibida contra tercero de buena fe a título oneroso,
    procedente contra tercero a título lucrativo si la especie existe y es reivindicable. -/
def perseguibleContraTerceroArt2203
    (terceroBuenaFeATituloOneroso especieExisteYReivindicable : Bool) : Bool :=
  !terceroBuenaFeATituloOneroso && especieExisteYReivindicable

/-- Art. 2204 CC: cuasicontrato de comunidad entre dos o más (`≥ 2`) personas sin contrato societario
    ni otra convención sobre la cosa. -/
def minComunerosArt2204 : Nat := 2

def esCuasicontratoComunidadArt2204 (numComuneros : Nat) (sinSociedadNiConvencion : Bool) : Bool :=
  decide (numComuneros ≥ minComunerosArt2204) && sinSociedadNiConvencion

/-- Art. 2205 CC: equiparación del derecho de cada comunero sobre la cosa común al de los socios en
    el haber social. -/
def derechoComuneroEquivalenteASocioArt2205 (esComunero : Bool) : Bool :=
  esComunero

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque20 (110/110 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2096", categoria := .regla_derrotable, resumen := "Derecho de retención del comodatario por indemnizaciones salvo caución del comodante.", funcionesAsociadas := ["retencionComodatarioPorIndemnizacionArt2096"] }
  , { unidadId := "art-2097", categoria := .definicion, resumen := "Definición de comodato precario por reserva de pedir restitución en cualquier tiempo.", funcionesAsociadas := ["esPrecarioPorReservaArt2097"] }
  , { unidadId := "art-2098", categoria := .regla_determinista, resumen := "Precario tácito y tenencia de cosa ajena por ignorancia o mera tolerancia del dueño.", funcionesAsociadas := ["constituyePrecarioArt2098"] }
  , { unidadId := "art-2099", categoria := .definicion, resumen := "Definición del contrato de mutuo o préstamo de consumo sobre cosas fungibles.", funcionesAsociadas := ["esMutuoDefinidoArt2099"] }
  , { unidadId := "art-2100", categoria := .regla_determinista, resumen := "Perfeccionamiento del mutuo por tradición y transferencia del dominio.", funcionesAsociadas := ["mutuoPerfectoYTransfiereDominioArt2100"] }
  , { unidadId := "art-2101", categoria := .regla_derrotable, resumen := "Restitución de cosas fungibles distintas del dinero en igual género y calidad o su valor.", funcionesAsociadas := ["admitePagoValorEnMutuoFungibleArt2101"] }
  , { unidadId := "art-2102", categoria := .regla_determinista, resumen := "Principio nominalista en mutuo de dinero y equivalencia legal entre monedas.", funcionesAsociadas := ["montoNominalMutuoDineroArt2102"] }
  , { unidadId := "art-2103", categoria := .regla_determinista, resumen := "Exigibilidad del mutuo sin término fijado solo después de los 10 días subsiguientes.", funcionesAsociadas := ["plazoLegalMutuoDiasArt2103", "mutuoExigibleSinTerminoArt2103"] }
  , { unidadId := "art-2104", categoria := .estandar_abierto { unidadId := "art-2104", conceptoIndeterminado := "Término fijado por el juez atendidas las circunstancias cuando se pactó pagar cuando sea posible", motivoAbstencion := "Plazo discrecional equitativo determinado judicialmente caso a caso.", autoridadInterprete := "Juez civil competente" }, resumen := "Fijación judicial de plazo cuando el mutuario pactó pagar cuando le sea posible.", funcionesAsociadas := [] }
  , { unidadId := "art-2105", categoria := .regla_mixta, resumen := "Mutuo de cosa ajena: reivindicación, pago inmediato en mala fe o plazo de 10 días en buena fe.", funcionesAsociadas := ["exigiblePagoMutuoCosaAjenaArt2105"] }
  , { unidadId := "art-2106", categoria := .regla_derrotable, resumen := "Responsabilidad del mutuante por vicios ocultos o mala calidad y acción rescisoria.", funcionesAsociadas := ["puedeRescindirMutuoPorViciosArt2106"] }
  , { unidadId := "art-2107", categoria := .regla_derrotable, resumen := "Pago anticipado del mutuario salvo estipulación de intereses.", funcionesAsociadas := ["pagoAnticipadoMutuoPermitidoArt2107"] }
  , { unidadId := "art-2108", categoria := .regla_determinista, resumen := "Estipulación válida de intereses en dinero o cosas fungibles.", funcionesAsociadas := ["interesMutuoPermitidoArt2108"] }
  , { unidadId := "art-2109", categoria := .regla_determinista, resumen := "Tope del interés convencional, reducción judicial de exceso, interés corriente, reajustable y mora.", funcionesAsociadas := ["interesConvencionalAjustadoBpsArt2109"] }
  , { unidadId := "art-2110", categoria := .regla_determinista, resumen := "Aplicación del interés legal por falta de determinación, saldo impago o retención de fundos.", funcionesAsociadas := ["aplicaInteresLegalArt2110"] }
  , { unidadId := "art-2111", categoria := .regla_determinista, resumen := "Repetición o imputación al capital de intereses pagados sin estipulación.", funcionesAsociadas := ["puedeRepetirOImputarInteresesArt2111"] }
  , { unidadId := "art-2112", categoria := .regla_derrotable, resumen := "Presunción de pago de intereses por carta de pago del capital sin reserva expresa.", funcionesAsociadas := ["presumeInteresesPagadosArt2112"] }
  , { unidadId := "art-2113", categoria := .regla_determinista, resumen := "Prohibición absoluta de estipular intereses de intereses (anatocismo).", funcionesAsociadas := ["anatocismoPermitidoArt2113"] }
  , { unidadId := "art-2114", categoria := .regla_determinista, resumen := "Límite de reclamo por mora en préstamos pagaderos en especies sin exceso bajo cláusula penal.", funcionesAsociadas := ["topeReclamoMoraEspeciesArt2114"] }
  , { unidadId := "art-2115", categoria := .regla_determinista, resumen := "Sanción por usura del 20 % del crédito para el IESS (Seguro Social Campesino) y presunción.", funcionesAsociadas := ["tasaSancionUsuraBpsArt2115", "sancionUsuraIESSArt2115", "presuncionUsuraPorReciboIndeterminadoArt2115"] }
  , { unidadId := "art-2116", categoria := .definicion, resumen := "Definición general de depósito como guarda y restitución en especie de cosa corporal.", funcionesAsociadas := ["esDepositoGeneralArt2116"] }
  , { unidadId := "art-2117", categoria := .regla_determinista, resumen := "Perfeccionamiento del contrato de depósito por la entrega de la cosa.", funcionesAsociadas := ["depositoPerfeccionadoArt2117"] }
  , { unidadId := "art-2118", categoria := .regla_determinista, resumen := "Modalidades de entrega por transferencia de tenencia o retención convenida.", funcionesAsociadas := ["entregaDepositoValidaArt2118"] }
  , { unidadId := "art-2119", categoria := .definicion, resumen := "División del depósito en depósito propiamente dicho y secuestro.", funcionesAsociadas := ["ClaseDepositoArt2119", "esModalidadDepositoArt2119"] }
  , { unidadId := "art-2120", categoria := .definicion, resumen := "Definición del depósito propiamente dicho sobre cosa corporal mueble.", funcionesAsociadas := ["esDepositoPropiamenteDichoArt2120"] }
  , { unidadId := "art-2121", categoria := .regla_derrotable, resumen := "Irrelevancia invalidante del error y facultad de restitución inmediata por persona o peligro.", funcionesAsociadas := ["puedeRestituirInmediatamenteDepositoArt2121"] }
  , { unidadId := "art-2122", categoria := .regla_determinista, resumen := "Valor probatorio de la palabra del depositario ante omisión de forma escrita exigible.", funcionesAsociadas := ["prevalecePalabraDepositarioArt2122"] }
  , { unidadId := "art-2123", categoria := .regla_mixta, resumen := "Efectos de la incapacidad de depositante o depositario y acción hasta enriquecimiento.", funcionesAsociadas := ["alcanceAccionContraDepositarioIncapazArt2123"] }
  , { unidadId := "art-2124", categoria := .regla_determinista, resumen := "Gratuidad del depósito y degeneración en arrendamiento de servicio si hay remuneración.", funcionesAsociadas := ["degeneraEnArrendamientoServicioArt2124"] }
  , { unidadId := "art-2125", categoria := .estandar_abierto { unidadId := "art-2125", conceptoIndeterminado := "Calificación judicial de las circunstancias que justifican permiso presunto de uso del depósito", motivoAbstencion := "Valoración discrecional judicial sobre amistad, confianza y deterioro sensible.", autoridadInterprete := "Juez civil competente" }, resumen := "Prohibición de usar la cosa depositada salvo permiso presunto calificado por el juez.", funcionesAsociadas := [] }
  , { unidadId := "art-2126", categoria := .regla_determinista, resumen := "Presunción de permiso de uso en depósito abierto de dinero sin cerradura ni sello.", funcionesAsociadas := ["presumePermisoEmplearDineroArt2126"] }
  , { unidadId := "art-2127", categoria := .regla_determinista, resumen := "Régimen de culpa del depositario: culpa grave por defecto o leve por ofrecimiento/interés.", funcionesAsociadas := ["NivelCulpaDepositoArt2127", "culpaDepositarioArt2127"] }
  , { unidadId := "art-2128", categoria := .regla_determinista, resumen := "Deber de custodia respecto de sellos y cerraduras del bulto depositado.", funcionesAsociadas := ["cumpleDeberSellosYCerradurasArt2128"] }
  , { unidadId := "art-2129", categoria := .regla_derrotable, resumen := "Presunción de culpa por fractura de sellos/cerraduras y fe de la declaración del depositante.", funcionesAsociadas := ["seEstaADeclaracionDepositanteArt2129"] }
  , { unidadId := "art-2130", categoria := .regla_determinista, resumen := "Inviolabilidad y prohibición de revelar el secreto de un depósito de confianza.", funcionesAsociadas := ["obligadoARevelarSecretoDepositoArt2130"] }
  , { unidadId := "art-2131", categoria := .regla_derrotable, resumen := "Restitución a voluntad del depositante y obligatoriedad del plazo solo para el depositario.", funcionesAsociadas := ["depositarioPuedeDevolverAntesPlazoArt2131"] }
  , { unidadId := "art-2132", categoria := .regla_determinista, resumen := "Duración de la guarda y facultad de exigir retiro o consignar por plazo vencido o peligro.", funcionesAsociadas := ["depositarioPuedeExigirDisposicionArt2132"] }
  , { unidadId := "art-2133", categoria := .regla_determinista, resumen := "Obligación de restituir la misma cosa individual salvo depósito irregular de dinero.", funcionesAsociadas := ["debeRestituirMismaCosaIndividualArt2133"] }
  , { unidadId := "art-2134", categoria := .regla_determinista, resumen := "Extensión de la restitución del depósito a todas sus accesiones y frutos.", funcionesAsociadas := ["restitucionIncluyeAccesionesYFrutosArt2134"] }
  , { unidadId := "art-2135", categoria := .regla_derrotable, resumen := "Exoneración por caso fortuito sin mora y restitución del precio o bien subrogado.", funcionesAsociadas := ["debeRestituirSubrogadoCasoFortuitoArt2135"] }
  , { unidadId := "art-2136", categoria := .regla_determinista, resumen := "Obligación de herederos que vendieron sin noticia del depósito de restituir precio o ceder acciones.", funcionesAsociadas := ["puedeExigirPrecioOCesionHerederosArt2136"] }
  , { unidadId := "art-2137", categoria := .regla_determinista, resumen := "Imputación al depositante de los costos de transporte necesarios para la restitución.", funcionesAsociadas := ["transporteRestitucionCargoDepositanteArt2137"] }
  , { unidadId := "art-2138", categoria := .no_operativa, resumen := "Remisión normativa pura a las reglas de restitución del comodato (Arts. 2084–2088).", funcionesAsociadas := [] }
  , { unidadId := "art-2139", categoria := .regla_derrotable, resumen := "Prohibición de retención por compensación o deuda salvo expensas y perjuicios del Art. 2140.", funcionesAsociadas := ["retencionDepositarioPermitidaArt2139"] }
  , { unidadId := "art-2140", categoria := .regla_determinista, resumen := "Reembolso de expensas necesarias de conservación e indemnización de perjuicios sin culpa.", funcionesAsociadas := ["depositanteDebeExpensasYPerjuiciosArt2140"] }
  , { unidadId := "art-2141", categoria := .definicion, resumen := "Definición de depósito necesario motivado por calamidad sin libre elección.", funcionesAsociadas := ["esDepositoNecesarioArt2141"] }
  , { unidadId := "art-2142", categoria := .regla_determinista, resumen := "Admisibilidad amplia de toda especie de prueba respecto del depósito necesario.", funcionesAsociadas := ["admiteTodaPruebaDepositoNecesarioArt2142"] }
  , { unidadId := "art-2143", categoria := .regla_determinista, resumen := "Cuasicontrato válido en depósito necesario recibido por adulto incapaz en su sana razón.", funcionesAsociadas := ["obligaIncapazSanaRazonDepositoNecesarioArt2143"] }
  , { unidadId := "art-2144", categoria := .regla_determinista, resumen := "Extensión de la responsabilidad del depositario necesario hasta la culpa leve.", funcionesAsociadas := ["respondeCulpaLeveDepositoNecesarioArt2144"] }
  , { unidadId := "art-2145", categoria := .no_operativa, resumen := "Remisión al depósito voluntario e inciso segundo sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-2146", categoria := .regla_determinista, resumen := "Asimilación al depósito necesario de los efectos entregados en hoteles o posadas.", funcionesAsociadas := ["asimiladoADepositoNecesarioHotelArt2146"] }
  , { unidadId := "art-2147", categoria := .regla_derrotable, resumen := "Responsabilidad hotelera por daño, hurto o robo salvo fuerza mayor no imputable.", funcionesAsociadas := ["hotelRespondeEfectosEntregadosArt2147"] }
  , { unidadId := "art-2148", categoria := .regla_derrotable, resumen := "Responsabilidad por efectos alrededor del alojado respecto de empleados o extraños no invitados.", funcionesAsociadas := ["hotelRespondeEfectosAlrededorArt2148"] }
  , { unidadId := "art-2149", categoria := .estandar_abierto { unidadId := "art-2149", conceptoIndeterminado := "Facultad judicial de rechazar prueba testimonial cuando el demandante no inspire confianza o las circunstancias parezcan sospechosas", motivoAbstencion := "Valoración probatoria subjetiva reservada a la sana crítica del juez.", autoridadInterprete := "Juez civil competente" }, resumen := "Carga probatoria del alojado y facultad judicial discrecional ante testimonial sospechosa.", funcionesAsociadas := [] }
  , { unidadId := "art-2150", categoria := .regla_derrotable, resumen := "Deber de declarar y mostrar efectos de gran valor no ordinarios al posadero.", funcionesAsociadas := ["reclamoEfectosGranValorAdmisibleArt2150"] }
  , { unidadId := "art-2151", categoria := .regla_determinista, resumen := "Absolución del propietario o administrador cuando el daño es imputable a negligencia del alojado.", funcionesAsociadas := ["hotelAbsueltoPorNegligenciaAlojadoArt2151"] }
  , { unidadId := "art-2152", categoria := .regla_determinista, resumen := "Cesación de responsabilidad hotelera por convenio expreso de exoneración.", funcionesAsociadas := ["hotelExoneradoPorConvenioArt2152"] }
  , { unidadId := "art-2153", categoria := .no_operativa, resumen := "Extensión supletoria a fondas, cafés, casas de billar, baños y establecimientos semejantes.", funcionesAsociadas := [] }
  , { unidadId := "art-2154", categoria := .definicion, resumen := "Definición del secuestro como depósito de cosa disputada y denominación de secuestre.", funcionesAsociadas := ["esSecuestroDefinidoArt2154"] }
  , { unidadId := "art-2155", categoria := .no_operativa, resumen := "Remisión supletoria a reglas del depósito propiamente dicho y COGEP.", funcionesAsociadas := [] }
  , { unidadId := "art-2156", categoria := .regla_determinista, resumen := "Admisibilidad de muebles e inmuebles como objeto del secuestro.", funcionesAsociadas := ["objetoSecuestrableValidoArt2156"] }
  , { unidadId := "art-2157", categoria := .definicion, resumen := "Distinción y forma de constitución del secuestro convencional y judicial.", funcionesAsociadas := ["TipoSecuestroArt2157", "constitucionSecuestroValidaArt2157"] }
  , { unidadId := "art-2158", categoria := .regla_determinista, resumen := "Obligación de los depositantes de indemnizar gastos y daños al secuestre.", funcionesAsociadas := ["depositantesDebenGastosSecuestreArt2158"] }
  , { unidadId := "art-2159", categoria := .regla_derrotable, resumen := "Acción del secuestre para recuperar tenencia perdida contra todo detentador no legitimado.", funcionesAsociadas := ["secuestrePuedeReclamarTenenciaArt2159"] }
  , { unidadId := "art-2160", categoria := .regla_determinista, resumen := "Facultades de mandatario y obligación de rendir cuentas del secuestre de inmueble.", funcionesAsociadas := ["secuestreInmuebleRindeCuentasArt2160"] }
  , { unidadId := "art-2161", categoria := .regla_derrotable, resumen := "Reglas estrictas de exoneración o cesación anticipada del secuestre antes de sentencia firme.", funcionesAsociadas := ["puedeCesarSecuestreAntesSentenciaArt2161"] }
  , { unidadId := "art-2162", categoria := .regla_determinista, resumen := "Deber de restitución del secuestre al adjudicatario tras ejecutoria de la sentencia.", funcionesAsociadas := ["secuestreDebeRestituirArt2162"] }
  , { unidadId := "art-2163", categoria := .definicion, resumen := "Enumeración de los cinco principales contratos aleatorios y deslinde con el Código de Comercio.", funcionesAsociadas := ["ContratoAleatorioArt2163", "reguladoEnCodigoCivilAleatorioArt2163"] }
  , { unidadId := "art-2164", categoria := .no_operativa, resumen := "Remisión normativa al Art. 1482 sobre juegos de azar y artículos siguientes.", funcionesAsociadas := [] }
  , { unidadId := "art-2165", categoria := .regla_derrotable, resumen := "Ausencia de acción en juego y apuesta (solo excepción) e irrepetibilidad salvo dolo.", funcionesAsociadas := ["puedeExigirORepetirJuegoApuestaArt2165"] }
  , { unidadId := "art-2166", categoria := .definicion, resumen := "Caracterización del dolo en la apuesta por certeza previa del acaecimiento del hecho.", funcionesAsociadas := ["existeDoloEnApuestaArt2166"] }
  , { unidadId := "art-2167", categoria := .regla_determinista, resumen := "Repetición en todo caso por representantes legales de lo pagado por incapaces en juego o apuesta.", funcionesAsociadas := ["repetiblePagoIncapazJuegoArt2167"] }
  , { unidadId := "art-2168", categoria := .regla_derrotable, resumen := "Exigibilidad judicial en juegos de fuerza o destreza corporal lícitos.", funcionesAsociadas := ["juegoDestrezaProduceAccionArt2168"] }
  , { unidadId := "art-2169", categoria := .definicion, resumen := "Definición del contrato aleatorio de constitución onerosa de renta vitalicia.", funcionesAsociadas := ["esRentaVitaliciaArt2169"] }
  , { unidadId := "art-2170", categoria := .regla_determinista, resumen := "Pluralidad simultánea o sucesiva de beneficiarios existentes al tiempo del contrato.", funcionesAsociadas := ["beneficiariosRentaValidosArt2170"] }
  , { unidadId := "art-2171", categoria := .regla_determinista, resumen := "Designación de múltiples personas cuya existencia determina la duración, existentes al contratar.", funcionesAsociadas := ["vidasDesignadasValidasArt2171"] }
  , { unidadId := "art-2172", categoria := .regla_determinista, resumen := "Amplitud del precio (dinero, mueble o raíz) y exigencia de pensión exclusivamente en dinero.", funcionesAsociadas := ["FormaPrecioRentaArt2172", "prestacionesRentaValidasArt2172"] }
  , { unidadId := "art-2173", categoria := .regla_determinista, resumen := "Libertad contractual de proporción entre pensión vitalicia y precio entregado.", funcionesAsociadas := ["proporcionRentaPermitidaArt2173"] }
  , { unidadId := "art-2174", categoria := .regla_determinista, resumen := "Solemnidad de escritura pública y perfección real por entrega del precio.", funcionesAsociadas := ["rentaVitaliciaPerfectaArt2174"] }
  , { unidadId := "art-2175", categoria := .regla_determinista, resumen := "Nulidad por muerte previa a perfección o enfermedad preexistente mortal dentro de 30 días.", funcionesAsociadas := ["plazoEnfermedadMortalRentaDiasArt2175", "rentaVitaliciaNulaPorMuerteArt2175"] }
  , { unidadId := "art-2176", categoria := .regla_derrotable, resumen := "Irrescindibilidad por impago de pensión o devolución del precio salvo pacto en contrario.", funcionesAsociadas := ["puedePedirRescisionRentaArt2176"] }
  , { unidadId := "art-2177", categoria := .regla_determinista, resumen := "Ejecución por pensiones atrasadas y exigencia de seguridades para pagos futuros.", funcionesAsociadas := ["puedeEjecutarYExigirSeguridadesArt2177"] }
  , { unidadId := "art-2178", categoria := .regla_determinista, resumen := "Anulación del contrato por incumplimiento de prestar las seguridades estipuladas.", funcionesAsociadas := ["puedeAnularPorFaltaSeguridadesArt2178"] }
  , { unidadId := "art-2179", categoria := .regla_determinista, resumen := "Transmisión hereditaria del derecho cuando el tercero referencia sobrevive al beneficiario.", funcionesAsociadas := ["rentaTransmisibleASucesoresArt2179"] }
  , { unidadId := "art-2180", categoria := .regla_determinista, resumen := "Requisito de acreditar la existencia de la persona referencia para exigir la pensión.", funcionesAsociadas := ["exigiblePagoRentaArt2180"] }
  , { unidadId := "art-2181", categoria := .regla_determinista, resumen := "Liquidación de pensión anual o proporcional a días corridos al fallecer la persona referencia.", funcionesAsociadas := ["pensionAnoFallecimientoCentavosArt2181"] }
  , { unidadId := "art-2182", categoria := .regla_determinista, resumen := "Imprescriptibilidad de la renta vitalicia salvo falta de percepción y demanda por más de 15 años.", funcionesAsociadas := ["plazoPrescripcionRentaAniosArt2182", "rentaVitaliciaPrescritaArt2182"] }
  , { unidadId := "art-2183", categoria := .regla_determinista, resumen := "Sujeción de renta vitalicia gratuita a las reglas de donaciones y legados.", funcionesAsociadas := ["esContratoAleatorioRentaArt2183"] }
  , { unidadId := "art-2184", categoria := .definicion, resumen := "Fuentes de obligaciones sin convención: ley, cuasicontrato, delito y cuasidelito.", funcionesAsociadas := ["FuenteObligacionSinConvencionArt2184", "calificarHechoSinConvencionArt2184"] }
  , { unidadId := "art-2185", categoria := .definicion, resumen := "Enumeración de los tres principales cuasicontratos (agencia oficiosa, pago no debido, comunidad).", funcionesAsociadas := ["CuasicontratoPrincipalArt2185", "esCuasicontratoPrincipalArt2185"] }
  , { unidadId := "art-2186", categoria := .definicion, resumen := "Definición del cuasicontrato de agencia oficiosa o gestión de negocios ajenos.", funcionesAsociadas := ["esAgenciaOficiosaArt2186"] }
  , { unidadId := "art-2187", categoria := .no_operativa, resumen := "Remisión pura de las obligaciones del agente oficioso a las del mandatario.", funcionesAsociadas := [] }
  , { unidadId := "art-2188", categoria := .regla_determinista, resumen := "Graduación de culpa del gerente según peligro inminente, voluntariedad u ofrecimiento excluyente.", funcionesAsociadas := ["NivelCulpaGerenteArt2188", "culpaExigibleGerenteArt2188"] }
  , { unidadId := "art-2189", categoria := .regla_determinista, resumen := "Deber de continuidad en la gestión hasta disposición del interesado o sus herederos.", funcionesAsociadas := ["gerenteDebeContinuarGestionArt2189"] }
  , { unidadId := "art-2190", categoria := .regla_determinista, resumen := "Reembolso de expensas sin salario por buena gestión y responsabilidad por mala gestión.", funcionesAsociadas := ["reembolsoYSalarioGerenteArt2190"] }
  , { unidadId := "art-2191", categoria := .regla_derrotable, resumen := "Acción restringida a utilidad efectiva existente en gestión contra prohibición expresa.", funcionesAsociadas := ["accionContraProhibicionExpresaArt2191"] }
  , { unidadId := "art-2192", categoria := .regla_determinista, resumen := "Reembolso por utilidad efectiva existente cuando se gestionó negocio ajeno creyéndolo propio.", funcionesAsociadas := ["reembolsoNegocioPropioPutativoArt2192"] }
  , { unidadId := "art-2193", categoria := .regla_determinista, resumen := "Efectos frente al verdadero interesado cuando el gerente erró sobre su identidad.", funcionesAsociadas := ["vinculaConVerdaderoInteresadoArt2193"] }
  , { unidadId := "art-2194", categoria := .regla_determinista, resumen := "Requisito previo de cuenta regular justificada para accionar contra el interesado.", funcionesAsociadas := ["gerentePuedeAccionarArt2194"] }
  , { unidadId := "art-2195", categoria := .regla_derrotable, resumen := "Repetición por pago indebido por error y excepción por cancelación de título de deuda ajena.", funcionesAsociadas := ["puedeRepetirContraReceptorArt2195"] }
  , { unidadId := "art-2196", categoria := .regla_determinista, resumen := "Irrepetibilidad del pago efectuado en cumplimiento de obligación puramente natural.", funcionesAsociadas := ["repetibleObligacionNaturalArt2196"] }
  , { unidadId := "art-2197", categoria := .regla_determinista, resumen := "Procedencia de repetición por error de derecho sin base ni aún natural.", funcionesAsociadas := ["repetibleErrorDerechoArt2197"] }
  , { unidadId := "art-2198", categoria := .regla_determinista, resumen := "Carga probatoria del carácter indebido ante confesión o negativa del demandado.", funcionesAsociadas := ["ReglaCargaPruebaIndebidoArt2198", "cargaPruebaPagoIndebidoArt2198"] }
  , { unidadId := "art-2199", categoria := .regla_derrotable, resumen := "Exclusión de presunción de donación salvo prueba de perfecto conocimiento de hecho y derecho.", funcionesAsociadas := ["sePresumeDonacionIndebidoArt2199"] }
  , { unidadId := "art-2200", categoria := .regla_determinista, resumen := "Restitución de otro tanto de dinero o fungible indebido más intereses en mala fe.", funcionesAsociadas := ["debeInteresesRestitucionIndebidoArt2200"] }
  , { unidadId := "art-2201", categoria := .regla_derrotable, resumen := "Exoneración de deterioros en buena fe salvo enriquecimiento y agravación tras conocimiento.", funcionesAsociadas := ["respondeDeterioroPorNegligenciaArt2201"] }
  , { unidadId := "art-2202", categoria := .regla_determinista, resumen := "Obligación de restituir precio y ceder acciones en venta de buena fe versus dolo.", funcionesAsociadas := ["limitadoAPrecioVentaIndebidoArt2202"] }
  , { unidadId := "art-2203", categoria := .regla_derrotable, resumen := "Límites de persecución contra terceros adquirentes a título oneroso versus lucrativo.", funcionesAsociadas := ["perseguibleContraTerceroArt2203"] }
  , { unidadId := "art-2204", categoria := .definicion, resumen := "Definición del cuasicontrato de comunidad entre dos o más personas sin convención.", funcionesAsociadas := ["minComunerosArt2204", "esCuasicontratoComunidadArt2204"] }
  , { unidadId := "art-2205", categoria := .regla_determinista, resumen := "Equiparación del derecho de los comuneros al de los socios en el haber social.", funcionesAsociadas := ["derechoComuneroEquivalenteASocioArt2205"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cc_b20_anatocismo_prohibido_art2113 :
    ∀ (b : Bool), anatocismoPermitidoArt2113 b = false := by
  intro b
  rfl

theorem thm_cc_b20_secreto_deposito_protegido_art2130 :
    ∀ (b : Bool), obligadoARevelarSecretoDepositoArt2130 b = false := by
  intro b
  rfl

theorem thm_cc_b20_obligacion_natural_irrepetible_art2196 :
    ∀ (b : Bool), repetibleObligacionNaturalArt2196 b = false := by
  intro b
  rfl

theorem thm_cc_b20_mutuo_sin_terminos_no_exigible_en_10_dias_art2103 :
    ∀ (d : Dias), d.valor ≤ 10 → mutuoExigibleSinTerminoArt2103 d = false := by
  intro d hd
  unfold mutuoExigibleSinTerminoArt2103 plazoLegalMutuoDiasArt2103
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_cc_b20_usura_pierde_20_por_ciento_art2115 :
    ∀ (c : CentavosUSD),
      (sancionUsuraIESSArt2115 c true).valor = (c.valor * 2000) / 10000 := by
  intro c
  rfl

theorem thm_cc_b20_renta_vitalicia_prescribe_sobre_15_anios_art2182 :
    ∀ (a : Anios), a.valor > 15 → rentaVitaliciaPrescritaArt2182 a = true := by
  intro a ha
  unfold rentaVitaliciaPrescritaArt2182 plazoPrescripcionRentaAniosArt2182
  simp only [decide_eq_true_eq]
  exact ha

theorem thm_cc_b20_agencia_oficiosa_sin_salario_art2190 :
    ∀ (b : Bool), (reembolsoYSalarioGerenteArt2190 b).2 = false := by
  intro b
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    retencionComodatarioPorIndemnizacionArt2096 true false = true ∧
    retencionComodatarioPorIndemnizacionArt2096 true true = false ∧
    esPrecarioPorReservaArt2097 true = true ∧
    esPrecarioPorReservaArt2097 false = false ∧
    constituyePrecarioArt2098 false true = true ∧
    constituyePrecarioArt2098 false false = false ∧
    esMutuoDefinidoArt2099 true true = true ∧
    esMutuoDefinidoArt2099 true false = false ∧
    mutuoPerfectoYTransfiereDominioArt2100 true = true ∧
    mutuoPerfectoYTransfiereDominioArt2100 false = false ∧
    admitePagoValorEnMutuoFungibleArt2101 false true = true ∧
    admitePagoValorEnMutuoFungibleArt2101 true true = false ∧
    montoNominalMutuoDineroArt2102 ⟨5000⟩ true = ⟨5000⟩ ∧
    montoNominalMutuoDineroArt2102 ⟨5000⟩ false = ⟨0⟩ ∧
    mutuoExigibleSinTerminoArt2103 ⟨9⟩ = false ∧
    mutuoExigibleSinTerminoArt2103 ⟨10⟩ = false ∧
    mutuoExigibleSinTerminoArt2103 ⟨11⟩ = true ∧
    exigiblePagoMutuoCosaAjenaArt2105 true true ⟨1⟩ = false ∧
    exigiblePagoMutuoCosaAjenaArt2105 false true ⟨1⟩ = true ∧
    exigiblePagoMutuoCosaAjenaArt2105 false false ⟨10⟩ = false ∧
    exigiblePagoMutuoCosaAjenaArt2105 false false ⟨11⟩ = true ∧
    puedeRescindirMutuoPorViciosArt2106 true true = true ∧
    puedeRescindirMutuoPorViciosArt2106 true false = false ∧
    pagoAnticipadoMutuoPermitidoArt2107 false = true ∧
    pagoAnticipadoMutuoPermitidoArt2107 true = false ∧
    interesMutuoPermitidoArt2108 true = true ∧
    interesMutuoPermitidoArt2108 false = false ∧
    interesConvencionalAjustadoBpsArt2109 ⟨1200⟩ ⟨850⟩ = ⟨850⟩ ∧
    aplicaInteresLegalArt2110 false true false = true ∧
    aplicaInteresLegalArt2110 false false false = false ∧
    puedeRepetirOImputarInteresesArt2111 false = true ∧
    puedeRepetirOImputarInteresesArt2111 true = false ∧
    presumeInteresesPagadosArt2112 true false = true ∧
    presumeInteresesPagadosArt2112 true true = false ∧
    anatocismoPermitidoArt2113 true = false ∧
    topeReclamoMoraEspeciesArt2114 ⟨1000⟩ ⟨1500⟩ = ⟨1000⟩ ∧
    sancionUsuraIESSArt2115 ⟨10000⟩ true = ⟨2000⟩ ∧
    sancionUsuraIESSArt2115 ⟨10000⟩ false = ⟨0⟩ ∧
    presuncionUsuraPorReciboIndeterminadoArt2115 true false = true ∧
    presuncionUsuraPorReciboIndeterminadoArt2115 true true = false := by
  decide

example :
    esDepositoGeneralArt2116 true true = true ∧
    esDepositoGeneralArt2116 false true = false ∧
    depositoPerfeccionadoArt2117 true = true ∧
    depositoPerfeccionadoArt2117 false = false ∧
    entregaDepositoValidaArt2118 false true = true ∧
    entregaDepositoValidaArt2118 false false = false ∧
    esModalidadDepositoArt2119 .secuestro = true ∧
    esDepositoPropiamenteDichoArt2120 true true = true ∧
    esDepositoPropiamenteDichoArt2120 true false = false ∧
    puedeRestituirInmediatamenteDepositoArt2121 false true = true ∧
    puedeRestituirInmediatamenteDepositoArt2121 false false = false ∧
    prevalecePalabraDepositarioArt2122 true true = true ∧
    prevalecePalabraDepositarioArt2122 true false = false ∧
    alcanceAccionContraDepositarioIncapazArt2123 ⟨100⟩ ⟨300⟩ ⟨500⟩ false = ⟨300⟩ ∧
    alcanceAccionContraDepositarioIncapazArt2123 ⟨100⟩ ⟨300⟩ ⟨500⟩ true = ⟨500⟩ ∧
    degeneraEnArrendamientoServicioArt2124 true = true ∧
    degeneraEnArrendamientoServicioArt2124 false = false ∧
    presumePermisoEmplearDineroArt2126 false = true ∧
    presumePermisoEmplearDineroArt2126 true = false ∧
    culpaDepositarioArt2127 true false false = .todaCulpaPorPacto ∧
    culpaDepositarioArt2127 false true false = .culpaLeve ∧
    culpaDepositarioArt2127 false false false = .culpaGrave ∧
    cumpleDeberSellosYCerradurasArt2128 true = true ∧
    cumpleDeberSellosYCerradurasArt2128 false = false ∧
    seEstaADeclaracionDepositanteArt2129 true false = true ∧
    seEstaADeclaracionDepositanteArt2129 true true = false ∧
    obligadoARevelarSecretoDepositoArt2130 true = false ∧
    depositarioPuedeDevolverAntesPlazoArt2131 true false = false ∧
    depositarioPuedeDevolverAntesPlazoArt2131 true true = true ∧
    depositarioPuedeExigirDisposicionArt2132 true false = true ∧
    depositarioPuedeExigirDisposicionArt2132 false false = false ∧
    debeRestituirMismaCosaIndividualArt2133 false = true ∧
    debeRestituirMismaCosaIndividualArt2133 true = false ∧
    restitucionIncluyeAccesionesYFrutosArt2134 true = true ∧
    restitucionIncluyeAccesionesYFrutosArt2134 false = false ∧
    debeRestituirSubrogadoCasoFortuitoArt2135 false true = true ∧
    debeRestituirSubrogadoCasoFortuitoArt2135 true true = false := by
  decide

example :
    puedeExigirPrecioOCesionHerederosArt2136 true false = true ∧
    puedeExigirPrecioOCesionHerederosArt2136 true true = false ∧
    transporteRestitucionCargoDepositanteArt2137 true = true ∧
    transporteRestitucionCargoDepositanteArt2137 false = false ∧
    retencionDepositarioPermitidaArt2139 false true = true ∧
    retencionDepositarioPermitidaArt2139 false false = false ∧
    depositanteDebeExpensasYPerjuiciosArt2140 true false = true ∧
    depositanteDebeExpensasYPerjuiciosArt2140 false false = false ∧
    esDepositoNecesarioArt2141 true = true ∧
    esDepositoNecesarioArt2141 false = false ∧
    admiteTodaPruebaDepositoNecesarioArt2142 true = true ∧
    admiteTodaPruebaDepositoNecesarioArt2142 false = false ∧
    obligaIncapazSanaRazonDepositoNecesarioArt2143 true = true ∧
    obligaIncapazSanaRazonDepositoNecesarioArt2143 false = false ∧
    respondeCulpaLeveDepositoNecesarioArt2144 true = true ∧
    respondeCulpaLeveDepositoNecesarioArt2144 false = false ∧
    asimiladoADepositoNecesarioHotelArt2146 true = true ∧
    asimiladoADepositoNecesarioHotelArt2146 false = false ∧
    hotelRespondeEfectosEntregadosArt2147 true false = true ∧
    hotelRespondeEfectosEntregadosArt2147 true true = false ∧
    hotelRespondeEfectosAlrededorArt2148 true false = true ∧
    hotelRespondeEfectosAlrededorArt2148 true true = false ∧
    reclamoEfectosGranValorAdmisibleArt2150 true false = false ∧
    reclamoEfectosGranValorAdmisibleArt2150 true true = true ∧
    hotelAbsueltoPorNegligenciaAlojadoArt2151 true = true ∧
    hotelAbsueltoPorNegligenciaAlojadoArt2151 false = false ∧
    hotelExoneradoPorConvenioArt2152 true = true ∧
    hotelExoneradoPorConvenioArt2152 false = false := by
  decide

example :
    esSecuestroDefinidoArt2154 true true = true ∧
    esSecuestroDefinidoArt2154 true false = false ∧
    objetoSecuestrableValidoArt2156 true = true ∧
    objetoSecuestrableValidoArt2156 false = false ∧
    constitucionSecuestroValidaArt2157 .convencional true false = true ∧
    constitucionSecuestroValidaArt2157 .judicial false true = true ∧
    constitucionSecuestroValidaArt2157 .judicial true false = false ∧
    depositantesDebenGastosSecuestreArt2158 true = true ∧
    depositantesDebenGastosSecuestreArt2158 false = false ∧
    secuestrePuedeReclamarTenenciaArt2159 true = true ∧
    secuestrePuedeReclamarTenenciaArt2159 false = false ∧
    secuestreInmuebleRindeCuentasArt2160 true = true ∧
    secuestreInmuebleRindeCuentasArt2160 false = false ∧
    puedeCesarSecuestreAntesSentenciaArt2161 .convencional false true false = true ∧
    puedeCesarSecuestreAntesSentenciaArt2161 .judicial false true false = false ∧
    secuestreDebeRestituirArt2162 true = true ∧
    secuestreDebeRestituirArt2162 false = false ∧
    reguladoEnCodigoCivilAleatorioArt2163 .seguro = false ∧
    reguladoEnCodigoCivilAleatorioArt2163 .rentaVitalicia = true ∧
    puedeExigirORepetirJuegoApuestaArt2165 false true = true ∧
    puedeExigirORepetirJuegoApuestaArt2165 true true = false ∧
    existeDoloEnApuestaArt2166 true = true ∧
    existeDoloEnApuestaArt2166 false = false ∧
    repetiblePagoIncapazJuegoArt2167 true = true ∧
    repetiblePagoIncapazJuegoArt2167 false = false ∧
    juegoDestrezaProduceAccionArt2168 true false = true ∧
    juegoDestrezaProduceAccionArt2168 true true = false := by
  decide

example :
    esRentaVitaliciaArt2169 true true = true ∧
    esRentaVitaliciaArt2169 false true = false ∧
    beneficiariosRentaValidosArt2170 true = true ∧
    beneficiariosRentaValidosArt2170 false = false ∧
    vidasDesignadasValidasArt2171 true = true ∧
    vidasDesignadasValidasArt2171 false = false ∧
    prestacionesRentaValidasArt2172 .cosaRaiz true = true ∧
    prestacionesRentaValidasArt2172 .dinero false = false ∧
    proporcionRentaPermitidaArt2173 ⟨1000⟩ ⟨50⟩ = true ∧
    proporcionRentaPermitidaArt2173 ⟨0⟩ ⟨50⟩ = false ∧
    rentaVitaliciaPerfectaArt2174 true true = true ∧
    rentaVitaliciaPerfectaArt2174 true false = false ∧
    rentaVitaliciaNulaPorMuerteArt2175 false true ⟨29⟩ = true ∧
    rentaVitaliciaNulaPorMuerteArt2175 false true ⟨30⟩ = true ∧
    rentaVitaliciaNulaPorMuerteArt2175 false true ⟨31⟩ = false ∧
    puedePedirRescisionRentaArt2176 true = true ∧
    puedePedirRescisionRentaArt2176 false = false ∧
    puedeEjecutarYExigirSeguridadesArt2177 true = true ∧
    puedeEjecutarYExigirSeguridadesArt2177 false = false ∧
    puedeAnularPorFaltaSeguridadesArt2178 true false = true ∧
    puedeAnularPorFaltaSeguridadesArt2178 true true = false ∧
    rentaTransmisibleASucesoresArt2179 true = true ∧
    rentaTransmisibleASucesoresArt2179 false = false ∧
    exigiblePagoRentaArt2180 true = true ∧
    exigiblePagoRentaArt2180 false = false ∧
    pensionAnoFallecimientoCentavosArt2181 true ⟨36500⟩ ⟨100⟩ = ⟨36500⟩ ∧
    pensionAnoFallecimientoCentavosArt2181 false ⟨36500⟩ ⟨100⟩ = ⟨10000⟩ ∧
    rentaVitaliciaPrescritaArt2182 ⟨14⟩ = false ∧
    rentaVitaliciaPrescritaArt2182 ⟨15⟩ = false ∧
    rentaVitaliciaPrescritaArt2182 ⟨16⟩ = true ∧
    esContratoAleatorioRentaArt2183 false = true ∧
    esContratoAleatorioRentaArt2183 true = false := by
  decide

example :
    calificarHechoSinConvencionArt2184 false true false = .cuasicontrato ∧
    calificarHechoSinConvencionArt2184 false false true = .delito ∧
    calificarHechoSinConvencionArt2184 false false false = .cuasidelito ∧
    esCuasicontratoPrincipalArt2185 .agenciaOficiosa = true ∧
    esAgenciaOficiosaArt2186 true true = true ∧
    esAgenciaOficiosaArt2186 true false = false ∧
    culpaExigibleGerenteArt2188 true false = .doloOCulpaGrave ∧
    culpaExigibleGerenteArt2188 false true = .todaCulpa ∧
    culpaExigibleGerenteArt2188 false false = .culpaLeve ∧
    gerenteDebeContinuarGestionArt2189 false = true ∧
    gerenteDebeContinuarGestionArt2189 true = false ∧
    reembolsoYSalarioGerenteArt2190 true = (true, false) ∧
    accionContraProhibicionExpresaArt2191 true true = true ∧
    accionContraProhibicionExpresaArt2191 true false = false ∧
    reembolsoNegocioPropioPutativoArt2192 true true = true ∧
    reembolsoNegocioPropioPutativoArt2192 false true = false ∧
    vinculaConVerdaderoInteresadoArt2193 true = true ∧
    vinculaConVerdaderoInteresadoArt2193 false = false ∧
    gerentePuedeAccionarArt2194 true = true ∧
    gerentePuedeAccionarArt2194 false = false ∧
    puedeRepetirContraReceptorArt2195 true true false = true ∧
    puedeRepetirContraReceptorArt2195 true true true = false ∧
    repetibleObligacionNaturalArt2196 true = false ∧
    repetibleErrorDerechoArt2197 false = true ∧
    repetibleErrorDerechoArt2197 true = false ∧
    cargaPruebaPagoIndebidoArt2198 true = .demandantePruebaQueNoEraDebido ∧
    cargaPruebaPagoIndebidoArt2198 false = .demandantePruebaPagoYPresumeIndebido ∧
    sePresumeDonacionIndebidoArt2199 true = true ∧
    sePresumeDonacionIndebidoArt2199 false = false ∧
    debeInteresesRestitucionIndebidoArt2200 true = true ∧
    debeInteresesRestitucionIndebidoArt2200 false = false ∧
    respondeDeterioroPorNegligenciaArt2201 false true = true ∧
    respondeDeterioroPorNegligenciaArt2201 false false = false ∧
    limitadoAPrecioVentaIndebidoArt2202 true = true ∧
    limitadoAPrecioVentaIndebidoArt2202 false = false ∧
    perseguibleContraTerceroArt2203 false true = true ∧
    perseguibleContraTerceroArt2203 true true = false ∧
    esCuasicontratoComunidadArt2204 1 true = false ∧
    esCuasicontratoComunidadArt2204 2 true = true ∧
    esCuasicontratoComunidadArt2204 3 true = true ∧
    derechoComuneroEquivalenteASocioArt2205 true = true ∧
    derechoComuneroEquivalenteASocioArt2205 false = false := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque20
