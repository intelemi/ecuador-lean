import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque02

Formalización granular integral de las 110 unidades del Bloque02 del
**Código Civil del Ecuador** (`codigo-civil`, Arts. 117–226):
- Libro I, Título III–IV: competencia, trámite, nulidad y prescripción (1 año) en
  juicios de divorcio; protección de cónyuge con discapacidad (Art. 126 modulado
  por Sentencia CC 37-23-CN/25); inventario solemne y curador especial (Arts. 117–135)
- Libro I, Título V: deberes recíprocos entre cónyuges, sociedad conyugal, administración
  ordinaria y extraordinaria (3 años ausencia), capitulaciones matrimoniales, haber social
  y propio, subrogación real (límite 50 % saldo), recompensas, pasivo social, uso y
  habitación de vivienda familiar (18/21 años), liquidación por mitades, ocultación
  dolosa (2x), renuncia de gananciales (4 años), donaciones por causa de matrimonio
  (tope 25 %) y separación parcial (Arts. 136–221)
- Libro I, Título VI: unión de hecho (mayores de 18 años, presunción 2 años, régimen
  económico, patrimonio familiar y terminación) (Arts. 222–226).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque02

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-civil"
def codigoPadre : String := "CodigoCivil"
def bloqueId : String := "Bloque02"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-117", "art-118", "art-119", "art-120", "art-121", "art-122", "art-123", "art-124"
  , "art-125", "art-126", "art-127", "art-128", "art-129", "art-130", "art-131", "art-132"
  , "art-133", "art-134", "art-135", "art-136", "art-137", "art-138", "art-139", "art-140"
  , "art-141", "art-142", "art-143", "art-144", "art-145", "art-146", "art-147", "art-148"
  , "art-149", "art-150", "art-151", "art-152", "art-153", "art-154", "art-155", "art-156"
  , "art-157", "art-158", "art-159", "art-160", "art-161", "art-162", "art-163", "art-164"
  , "art-165", "art-166", "art-167", "art-168", "art-169", "art-170", "art-171", "art-172"
  , "art-173", "art-174", "art-175", "art-176", "art-177", "art-178", "art-179", "art-180"
  , "art-181", "art-182", "art-183", "art-184", "art-185", "art-186", "art-187", "art-188"
  , "art-189", "art-190", "art-191", "art-192", "art-193", "art-194", "art-195", "art-196"
  , "art-197", "art-198", "art-199", "art-200", "art-201", "art-202", "art-203", "art-204"
  , "art-205", "art-206", "art-207", "art-208", "art-209", "art-210", "art-211", "art-212"
  , "art-213", "art-214", "art-215", "art-216", "art-217", "art-218", "art-219", "art-220"
  , "art-221", "art-222", "art-223", "art-224", "art-225", "art-226"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive DerechoMatrimonialIrrenunciableArt123 where
  | accionNulidadMatrimonio
  | accionDivorcio
  | quintaParteBienesArt112
  deriving DecidableEq, Repr, BEq

inductive TipoAutorizacionConyugalArt142 where
  | general
  | especialClaseNegocios
  | especialNegocioDeterminado
  deriving DecidableEq, Repr, BEq

inductive ActuacionPatrimonialConyugalArt147 where
  | bienesPropiosIndividual
  | conjuntaOAutorizadaSobreSociales
  | judicialPorImpedimentoOtroConyuge
  | judicialContraVoluntadOtroConyuge
  | bienesPropiosConBeneficioSocial
  deriving DecidableEq, Repr, BEq

inductive MomentoCapitulacionArt150 where
  | antesMatrimonio
  | alMomentoCelebracion
  | duranteMatrimonio
  deriving DecidableEq, Repr, BEq

inductive ContenidoCapitulacionArt152 where
  | bienesAportadosYValor
  | enumeracionDeudas
  | ingresoBienesASociedad
  | exclusionBienesPropios
  | modificacionAdministracionSinPerjuicioTerceros
  deriving DecidableEq, Repr, BEq

inductive RubroHaberSocialArt157 where
  | salariosYEmolumentos
  | frutosReditosIntereses
  | dineroAportadoOAdquirido
  | fungiblesYMueblesConRestitucion
  | bienesAdquiridosTituloOneroso
  deriving DecidableEq, Repr, BEq

inductive CausalDisolucionSociedadArt189 where
  | terminacionMatrimonio
  | posesionDefinitivaDesaparecido
  | sentenciaJudicialAPedidoConyuge
  | declaracionNulidadMatrimonio
  deriving DecidableEq, Repr, BEq

inductive TipoContratoConyugesArt218 where
  | mandato
  | administracionSociedadArt142
  | capitulacionesMatrimoniales
  | comunidadEnSeparacionBienes
  | otroContrato
  deriving DecidableEq, Repr, BEq

inductive CausalTerminacionUnionHechoArt226 where
  | mutuoConsentimientoInstrumentoOJuez
  | voluntadUnilateralPorEscritoAnteJuez
  | matrimonioConTerceraPersona
  | muerteConviviente
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras (Divorcio procesal e inventario: Arts. 117–135)
-- ============================================================================

/-- Art. 117 CC: competencia del juez de familia del domicilio del demandado o último en Ecuador. -/
def juezCompetenteDivorcioArt117
    (esJuezFMNA domicilioDemandadoEnEcuador ultimoDomicilioEnEcuador : Bool) : Bool :=
  esJuezFMNA && (domicilioDemandadoEnEcuador || ultimoDomicilioEnEcuador)

/-- Art. 118 CC: toda demanda contenciosa de divorcio se tramita en procedimiento sumario. -/
def tramiteDivorcioContenciosoValidoArt118 (esProcedimientoSumario : Bool) : Bool :=
  esProcedimientoSumario

/-- Art. 120 CC: acción de nulidad de sentencia de divorcio por falso domicilio dentro de `1` año
    desde medianoche de ejecutoria; prohibición de segundas nupcias durante ese año. -/
def plazoNulidadSentenciaDivorcioAniosArt120 : Anios := ⟨1⟩

def accionNulidadFalsoDomicilioEnPlazoArt120
    (alegaFalsoDomicilio : Bool) (aniosDesdeEjecutoria : Anios) : Bool :=
  alegaFalsoDomicilio &&
  decide (aniosDesdeEjecutoria.valor ≤ plazoNulidadSentenciaDivorcioAniosArt120.valor)

def habilitadoSegundasNupciasTrasEjecutoriaArt120 (aniosDesdeEjecutoria : Anios) : Bool :=
  decide (aniosDesdeEjecutoria.valor ≥ plazoNulidadSentenciaDivorcioAniosArt120.valor)

/-- Art. 122 CC: causas de validez o nulidad del matrimonio tienen siempre `2` instancias. -/
def instanciasMinimasValidezMatrimonioArt122 : Nat := 2

def cumpleInstanciasValidezMatrimonioArt122 (instanciasDisponibles : Nat) : Bool :=
  decide (instanciasDisponibles ≥ instanciasMinimasValidezMatrimonioArt122)

/-- Art. 123 CC: irrenunciabilidad absoluta de nulidad, divorcio y quinta parte del Art. 112. -/
def derechoMatrimonialEsRenunciableArt123 (der : DerechoMatrimonialIrrenunciableArt123) : Bool :=
  match der with
  | .accionNulidadMatrimonio => false
  | .accionDivorcio => false
  | .quintaParteBienesArt112 => false

/-- Art. 124 CC: prescripción de la acción de divorcio por causales del Art. 110 en `1` año. -/
def plazoPrescripcionDivorcioAniosArt124 : Anios := ⟨1⟩

def accionDivorcioEnPlazoArt124 (aniosDesdeConocimientoHechoOEjecutoria : Anios) : Bool :=
  decide (aniosDesdeConocimientoHechoOEjecutoria.valor ≤ plazoPrescripcionDivorcioAniosArt124.valor)

/-- Art. 126 CC (modulado por Sentencia CC 37-23-CN/25): protección matrimonial frente a
    discapacidad intelectual o sordera sin comunicación, modulada por interpretación constitucional. -/
def divorcioProcedeConyugeDiscapacidadModuladoArt126
    (tieneDiscapacidadOImposibilidadComunicacion modulacionConstitucionalHabilita : Bool) : Bool :=
  !tieneDiscapacidadOImposibilidadComunicacion || modulacionConstitucionalHabilita

/-- Art. 127 CC: extinción automática de toda acción de divorcio por muerte de un cónyuge. -/
def accionDivorcioExtinguidaPorMuerteArt127 (fallecioUnoDeLosConyuges : Bool) : Bool :=
  fallecioUnoDeLosConyuges

/-- Art. 128 CC: la sentencia de divorcio solo surte efecto una vez inscrita en Registro Civil. -/
def sentenciaDivorcioSurteEfectoArt128
    (inscritaEnRegistroCivil marginadaEnActaMatrimonio : Bool) : Bool :=
  inscritaEnRegistroCivil && marginadaEnActaMatrimonio

/-- Art. 129 CC: reserva exclusiva a jueces ecuatorianos cuando matrimonio fue en Ecuador,
    un cónyuge es ecuatoriano y existen hijos menores o dependientes residentes en Ecuador. -/
def requiereSentenciaJuezEcuatorianoArt129
    (matrimonioEnEcuador conyugeEcuatoriano hijosMenoresODependientesEnEcuador
     sentenciaDeJuezEcuatoriano : Bool) : Bool :=
  if matrimonioEnEcuador && conyugeEcuatoriano && hijosMenoresODependientesEnEcuador then
    sentenciaDeJuezEcuatoriano
  else true

/-- Art. 130 CC: procedencia de providencias judiciales de seguridad de bienes durante el juicio. -/
def procedeProvidenciaSeguridadBienesArt130
    (juicioEnTramite peticionConyugeOCurador : Bool) : Bool :=
  juicioEnTramite && peticionConyugeOCurador

/-- Art. 131 CC: deber de inventario solemne previo para progenitor con hijos bajo patria
    potestad o curaduría que desea casarse o volver a casarse. -/
def cumpleInventarioPrevioNuevasNupciasArt131
    (tieneHijosBajoPatriaPotestadOCuraduria inventarioSolemneConCuradorEspecial : Bool) : Bool :=
  !tieneHijosBajoPatriaPotestadOCuraduria || inventarioSolemneConCuradorEspecial

/-- Art. 132 CC: nombramiento de curador especial procede incluso si los hijos carecen de bienes. -/
def procedeCuradorEspecialArt132 (_hijosTienenBienesPropios : Bool) : Bool :=
  true

/-- Art. 133 CC: prohibición a la autoridad de permitir matrimonio sin certificado o información sumaria. -/
def autoridadPuedePermitirMatrimonioProgenitorArt133
    (certificadoCuradorEspecial informacionSumariaSinHijosEnCondicion : Bool) : Bool :=
  certificadoCuradorEspecial || informacionSumariaSinHijosEnCondicion

/-- Art. 134 CC: pérdida del derecho sucesorio legitimario y abintestato por negligencia en inventario. -/
def pierdeDerechoSucesorioSobreHijoArt134 (negligenciaEnInventarioOportunoArt131 : Bool) : Bool :=
  negligenciaEnInventarioOportunoArt131

-- ============================================================================
-- 3. Reglas ejecutables puras (Obligaciones, Capitulaciones y Sociedad Conyugal: Arts. 136–221)
-- ============================================================================

/-- Art. 136 CC: fe, socorro, ayuda mutua e igualdad de derechos y deberes conyugales. -/
def deberesIgualdadConyugalCumplidosArt136 (feSocorroAyudaMutua igualdadDerechosYDeberes : Bool) : Bool :=
  feSocorroAyudaMutua && igualdadDerechosYDeberes

/-- Art. 137 CC: fijación de residencia de común acuerdo entre los cónyuges. -/
def residenciaConyugalValidaArt137 (fijadaDeComunAcuerdo : Bool) : Bool :=
  fijadaDeComunAcuerdo

/-- Art. 138 CC: contribución proporcional al hogar común y auxilio judicial mientras dure el vínculo. -/
def subsisteDeberAuxilioConyugalArt138 (matrimonioDisueltoLegalmente _noMantienenHogarComun : Bool) : Bool :=
  !matrimonioDisueltoLegalmente

/-- Art. 139 CC: nacimiento automático de sociedad de bienes salvo pacto válido o matrimonio
    extranjero sin sociedad de bienes. -/
def naceSociedadDeBienesArt139
    (casadoEnEcuador casadoExtranjeroSinSociedad pactoInicioAntesODespues : Bool) : Bool :=
  !pactoInicioAntesODespues && (casadoEnEcuador || !casadoExtranjeroSinSociedad)

/-- Art. 140 CC: administración ordinaria por acuerdo y autorización al otro sin presunción salvo ley. -/
def autorizacionAdministracionOrdinariaValidaArt140
    (acuerdoPrevioAdmin autorizacionExpresa casoPrevistoPorLey : Bool) : Bool :=
  acuerdoPrevioAdmin && (autorizacionExpresa || casoPrevistoPorLey)

/-- Art. 141 CC: plena capacidad de cada cónyuge sobre bienes propios y negocios ajenos. -/
def disponeBienesPropiosSinAutorizacionArt141 (esBienPropio : Bool) : Bool :=
  esBienPropio

/-- Art. 142 CC: alcance general o especial de la autorización conyugal. -/
def esAutorizacionConyugalValidaArt142 (tipo : TipoAutorizacionConyugalArt142) : Bool :=
  match tipo with
  | .general => true
  | .especialClaseNegocios => true
  | .especialNegocioDeterminado => true

/-- Art. 143 CC: revocación discrecional de la autorización sin efecto retroactivo. -/
def revocacionAutorizacionValidaArt143
    (revocadaPorAdministrador pretendeEfectoRetroactivo : Bool) : Bool :=
  revocadaPorAdministrador && !pretendeEfectoRetroactivo

/-- Art. 144 CC: ratificación expresa (general/especial) o tácita inequívoca por el administrador. -/
def ratificacionConyugalValidaArt144 (ratificacionExpresa actosInequivocosAquiescencia : Bool) : Bool :=
  ratificacionExpresa || actosInequivocosAquiescencia

/-- Art. 145 CC: autorización judicial supletoria en procedimiento voluntario por negativa injusta
    o impedimento con perjuicio. -/
def procedeAutorizacionJudicialSupletoriaArt145
    (negativaSinJustoMotivo impedimentoConPerjuicioPorDemora procedimientoVoluntario : Bool) : Bool :=
  procedimientoVoluntario && (negativaSinJustoMotivo || impedimentoConPerjuicioPorDemora)

/-- Art. 146 CC: consentimiento judicial supletorio ante interdicción o caso del Art. 494. -/
def supleConsentimientoPorInterdiccionArt146
    (interdiccionOArt494 comprobacionUtilidad procedimientoVoluntario : Bool) : Bool :=
  interdiccionOArt494 && comprobacionUtilidad && procedimientoVoluntario

/-- Art. 147 CC: imputación de responsabilidad patrimonial según quién actúa y autoriza. -/
def obligaPatrimonioSocialArt147 (act : ActuacionPatrimonialConyugalArt147) (huboBeneficioSocial : Bool) : Bool :=
  match act with
  | .bienesPropiosIndividual => false
  | .conjuntaOAutorizadaSobreSociales => true
  | .judicialPorImpedimentoOtroConyuge => true
  | .judicialContraVoluntadOtroConyuge => huboBeneficioSocial
  | .bienesPropiosConBeneficioSocial => huboBeneficioSocial

/-- Art. 148 CC: legitimación exclusiva de cónyuges o herederos para nulidad por falta de autorización. -/
def legitimadoNulidadFaltaAutorizacionArt148 (esConyugeOHeredero : Bool) : Bool :=
  esConyugeOHeredero

/-- Art. 150 CC: capitulaciones matrimoniales antes, al celebrarse o durante el matrimonio. -/
def esCapitulacionMatrimonialOportunaArt150 (momento : MomentoCapitulacionArt150) : Bool :=
  match momento with
  | .antesMatrimonio => true
  | .alMomentoCelebracion => true
  | .duranteMatrimonio => true

/-- Art. 151 CC: otorgamiento por escritura pública o acta, inscripción registral si inmuebles y marginación. -/
def capitulacionFormalmenteValidaArt151
    (escrituraPublicaOActa incluyeInmuebles inscritaRegistroPropiedad marginadaEnPartida : Bool) : Bool :=
  escrituraPublicaOActa && marginadaEnPartida && (!incluyeInmuebles || inscritaRegistroPropiedad)

/-- Art. 152 CC: objeto lícito de las capitulaciones matrimoniales sin perjuicio de terceros. -/
def contenidoCapitulacionValidoArt152 (cont : ContenidoCapitulacionArt152) (perjudicaTerceros : Bool) : Bool :=
  match cont with
  | .modificacionAdministracionSinPerjuicioTerceros => !perjudicaTerceros
  | _ => true

/-- Art. 153 CC: régimen supletorio de sociedad conyugal a falta de pacto escrito. -/
def rigeSociedadConyugalSupletoriaArt153 (existePactoEscritoDistinto : Bool) : Bool :=
  !existePactoEscritoDistinto

/-- Art. 155 CC: modificabilidad de capitulaciones antes o durante el matrimonio de común acuerdo. -/
def modificacionCapitulacionesValidaArt155 (comunAcuerdoConyuges : Bool) : Bool :=
  comunAcuerdoConyuges

/-- Art. 156 CC: oponibilidad de adiciones/alteraciones a terceros y respeto a acreedores anteriores. -/
def alteracionCapitulacionOponibleATerceroArt156
    (extractoMarginadoEnProtocoloOActa acreedorAnterior : Bool) : Bool :=
  extractoMarginadoEnProtocoloOActa && !acreedorAnterior

/-- Art. 157 CC: rubros que integran el haber de la sociedad conyugal salvo capitulación contraria. -/
def ingresaAHaberSocialArt157 (rubro : RubroHaberSocialArt157) (modificadoEnCapitulaciones : Bool) : Bool :=
  match rubro with
  | .salariosYEmolumentos => !modificadoEnCapitulaciones
  | .frutosReditosIntereses => !modificadoEnCapitulaciones
  | .dineroAportadoOAdquirido => !modificadoEnCapitulaciones
  | .fungiblesYMueblesConRestitucion => !modificadoEnCapitulaciones
  | .bienesAdquiridosTituloOneroso => !modificadoEnCapitulaciones

/-- Art. 158 CC: exclusión del haber social de adquisiciones por donación, herencia o legado. -/
def adquisicionGratuitaEsPropiaArt158 (esDonacionHerenciaOLegado _simultaneaParaAmbos : Bool) : Bool :=
  esDonacionHerenciaOLegado

/-- Art. 159 CC: bienes excluidos del haber social (subrogado, valores propios destinados, accesión). -/
def excluidoDelHaberSocialArt159
    (inmuebleSubrogado compradoConValoresDestinados aumentoMaterialMismoCuerpo : Bool) : Bool :=
  inmuebleSubrogado || compradoConValoresDestinados || aumentoMaterialMismoCuerpo

/-- Art. 160 CC: terreno contiguo a finca propia (social salvo unidad indivisible -> condominio). -/
def terrenoContiguoEsCondominioProrrataArt160
    (adquiridoTituloComunicable inseparableSinDanoDeFincaPropia : Bool) : Bool :=
  adquiridoTituloComunicable && inseparableSinDanoDeFincaPropia

/-- Art. 161 CC: adquisición onerosa de cuota restante de cosa poseída proindiviso -> condominio prorrata. -/
def cosaProindivisoGeneraCondominioProrrataArt161
    (poseiaCuotaAntesMatrimonio adquirioRestoTituloOneroso : Bool) : Bool :=
  poseiaCuotaAntesMatrimonio && adquirioRestoTituloOneroso

/-- Art. 162 CC: usufructo de minas denunciadas se agrega al haber social. -/
def usufructoMinasEsSocialArt162 (denunciadaPorUnoOAmbosConyuges : Bool) : Bool :=
  denunciadaPorUnoOAmbosConyuges

/-- Art. 163 CC: distribución del tesoro (descubridor al cónyuge; propietario del terreno según dominio). -/
def parteDuenoTerrenoTesoroEsSocialArt163 (terrenoPerteneceASociedad : Bool) : Bool :=
  terrenoPerteneceASociedad

/-- Art. 164 CC: donaciones y asignaciones gratuitas son propias aunque hechas en consideración al otro. -/
def donacionPorConsideracionAlOtroEsPropiaArt164 (tituloGratuito : Bool) : Bool :=
  tituloGratuito

/-- Art. 165 CC: requisitos formales de subrogación real de inmueble a inmueble o a valores propios. -/
def subrogacionInmuebleValidaArt165
    (permutaOVentaYCompraConPrecio valoresDestinadosArt159n2 animoSubrogarExpresoEnEscrituras : Bool) : Bool :=
  animoSubrogarExpresoEnEscrituras && (permutaOVentaYCompraConPrecio || valoresDestinadosArt159n2)

/-- Art. 166 CC: límite de la mitad (`50 %` = `5000` bps) del precio de la finca recibida para que
    subsista la subrogación real frente a saldos en dinero. -/
def maxProporcionSaldoSubrogacionBpsArt166 : PuntosBase := ⟨5000⟩

def haySubrogacionSegunSaldoArt166
    (saldoEnFavorOContra precioFincaRecibida : CentavosUSD) : Bool :=
  precioFincaRecibida.valor > 0 &&
  decide (saldoEnFavorOContra.valor * 10000 ≤ precioFincaRecibida.valor * maxProporcionSaldoSubrogacionBpsArt166.valor)

/-- Art. 167 CC: especie adquirida con causa o título precedente pertenece al cónyuge (salvo frutos). -/
def especieConTituloPrecedenteEsPropiaArt167 (causaOTituloPrecedioASociedad : Bool) : Bool :=
  causaOTituloPrecedioASociedad

/-- Art. 168 CC: bienes que debieron adquirirse durante la sociedad y se adquirieron después
    por ignorancia o embarazo injusto se reputan sociales. -/
def reputadoAdquiridoDuranteSociedadArt168
    (debioAdquirirseEnSociedad retrasadoPorIgnoranciaOEmbarazoInjusto : Bool) : Bool :=
  debioAdquirirseEnSociedad && retrasadoPorIgnoranciaOEmbarazoInjusto

/-- Art. 169 CC: donaciones remuneratorias (solo sociales hasta valor exigible por servicios en sociedad). -/
def donacionRemuneratoriaAumentaHaberSocialArt169
    (dabaAccionContraServida serviciosDuranteSociedad : Bool) : Bool :=
  dabaAccionContraServida && serviciosDuranteSociedad

/-- Art. 170 CC: presunción de ganancialidad al disolverse, insuficiencia de confesión y exclusión
    de vestidos y muebles de uso personal necesario. -/
def presumeBienSocialAlDisolverseArt170
    (vestidoOMuebleUsoPersonalNecesario pruebaContrariaDistintaAConfesion : Bool) : Bool :=
  !vestidoOMuebleUsoPersonalNecesario && !pruebaContrariaDistintaAConfesion

/-- Art. 171 CC: obligaciones del pasivo de la sociedad conyugal (con derecho de recompensa si personal). -/
def sociedadObligadaAlPagoArt171
    (esPensionInteresOCargaFamilia esDeudaPersonalConCompensacion : Bool) : Bool :=
  esPensionInteresOCargaFamilia || esDeudaPersonalConCompensacion

/-- Art. 172 CC: recompensa debida por la sociedad por el precio de bien propio vendido no invertido
    en subrogación ni en negocio personal del cónyuge. -/
def sociedadDebePrecioBienPropioVendidoArt172
    (invertidoEnSubrogacionArt165 invertidoEnNegocioPersonal : Bool) : Bool :=
  !invertidoEnSubrogacionArt165 && !invertidoEnNegocioPersonal

/-- Art. 173 CC: recompensa por donación de bienes sociales salvo poca monta o eminente piedad/beneficencia. -/
def debeRecompensaPorDonacionSocialArt173
    (dePocaMonta eminentePiedadYSinGraveMenoscabo : Bool) : Bool :=
  !dePocaMonta && !eminentePiedadYSinGraveMenoscabo

/-- Art. 174 CC: legado de especie social (especie si adjudicada a herederos del testador; si no, precio). -/
def asignatarioPersigueEspecieEnNaturaArt174 (adjudicadaAHerederosDelTestador : Bool) : Bool :=
  adjudicadaAHerederosDelTestador

/-- Art. 175 CC: expensas de educación/establecimiento de descendiente común. -/
def expensaDescendienteImputadaAGanancialesArt175
    (esExtraordinaria hijoTieneBienesPropiosYUtil constanciaAutenticaGastoPropio : Bool) : Bool :=
  !constanciaAutenticaGastoPropio && (!esExtraordinaria || !hijoTieneBienesPropiosYUtil)

/-- Art. 176 CC: presunción de erogación social en adquisición de bienes o cargas hereditarias. -/
def debeRecompensaPorExpensaAdquisicionArt176 (pruebaPagoConBienesPropiosOHereditarios : Bool) : Bool :=
  !pruebaPagoConBienesPropiosOHereditarios

/-- Art. 177 CC: recompensa por mejoras en bien propio limitada al menor entre aumento subsistente y expensas. -/
def recompensaMejorasBienPropioArt177 (aumentoSubsistente importeExpensas : CentavosUSD) : CentavosUSD :=
  ⟨Nat.min aumentoSubsistente.valor importeExpensas.valor⟩

/-- Art. 178 CC: recompensa por erogación gratuita y cuantiosa a favor de tercero no descendiente común. -/
def debeRecompensaErogacionTerceroArt178
    (gratuitaYCuantiosa beneficiarioEsDescendienteComun : Bool) : Bool :=
  gratuitaYCuantiosa && !beneficiarioEsDescendienteComun

/-- Art. 179 CC: recompensa por dolo, culpa grave o pago social de multas/reparaciones por delito o cuasidelito. -/
def debeRecompensaPorDoloOMultaArt179 (doloOCulpaGrave multaOReparacionDelitoCuasidelito : Bool) : Bool :=
  doloOCulpaGrave || multaOReparacionDelitoCuasidelito

/-- Art. 180 CC: administración ordinaria por el cónyuge designado en acta o capitulaciones. -/
def administracionOrdinariaValidaArt180
    (designadoEnActaOCapitulaciones sujetaALeyYCapitulaciones : Bool) : Bool :=
  designadoEnActaOCapitulaciones && sujetaALeyYCapitulaciones

/-- Art. 181 CC: autorización expresa del otro cónyuge o judicial en procedimiento voluntario para
    disposición/gravamen de inmuebles, vehículos a motor y acciones/participaciones mercantiles. -/
def actoDisposicionBienesSocialesValidoArt181
    (esInmuebleVehiculoOAcciones autorizacionExpresaOtroConyuge otroImposibilitado autorizacionJudicial : Bool) : Bool :=
  !esInmuebleVehiculoOAcciones ||
  autorizacionExpresaOtroConyuge ||
  (otroImposibilitado && autorizacionJudicial)

/-- Art. 182 CC: persecución de acreedores sobre bienes sociales y bienes propios subsidiariamente. -/
def acreedorPuedePerseguirBienesSocialesArt182
    (obligacionConjunta obligacionPersonalConBeneficioSocial : Bool) : Bool :=
  obligacionConjunta || obligacionPersonalConBeneficioSocial

/-- Art. 183 CC: renuncia a gananciales no faculta percibir frutos de bienes propios salvo separación. -/
def renuncianteGanancialesPercibeFrutosPropiosArt183 (separadoDeBienes : Bool) : Bool :=
  separadoDeBienes

/-- Art. 184 CC: reivindicación, cancelación de gravamen o indemnización por enajenación ilegal. -/
def procedeAccionPorEnajenacionIlegalArt184 (enajenadoSinRequisitosArt181 : Bool) : Bool :=
  enajenadoSinRequisitosArt181

/-- Art. 185 CC: administración extraordinaria al otro cónyuge por interdicción o ausencia de `3` años o más. -/
def aniosMinAusenciaAdminExtraordinariaArt185 : Anios := ⟨3⟩

def procedeAdminExtraordinariaArt185
    (otroEnInterdiccion sinComunicacion : Bool) (aniosAusencia : Anios) : Bool :=
  otroEnInterdiccion ||
  (sinComunicacion && decide (aniosAusencia.valor ≥ aniosMinAusenciaAdminExtraordinariaArt185.valor))

/-- Art. 186 CC: facultad del administrador extraordinario de ejecutar por sí solo actos que requerían consentimiento. -/
def adminExtraordinarioActuaPorSiSoloArt186 (enAdministracionExtraordinariaArt185 : Bool) : Bool :=
  enAdministracionExtraordinariaArt185

/-- Art. 187 CC: obligación de la sociedad por actos del administrador y subsidiariedad por beneficio. -/
def actosAdminObliganSociedadArt187 (esAdministradorConyugal : Bool) : Bool :=
  esAdministradorConyugal

/-- Art. 188 CC: restablecimiento de la administración ordinaria al cesar la causa extraordinaria. -/
def restableceAdminOrdinariaArt188 (terminoCausaAdminExtraordinaria : Bool) : Bool :=
  terminoCausaAdminExtraordinaria

/-- Art. 189 CC: causales de disolución de la sociedad conyugal. -/
def disuelveSociedadConyugalArt189 (causal : CausalDisolucionSociedadArt189) : Bool :=
  match causal with
  | .terminacionMatrimonio => true
  | .posesionDefinitivaDesaparecido => true
  | .sentenciaJudicialAPedidoConyuge => true
  | .declaracionNulidadMatrimonio => true

/-- Art. 190 CC: derecho real de uso y habitación sobre único bien social de vivienda para cónyuge
    cuidador de hijos menores de `18` años, estudiantes hasta `21` años sin recursos o personas con discapacidad. -/
def edadLimiteHijoMenorArt190 : Anios := ⟨18⟩
def edadLimiteHijoEstudianteArt190 : Anios := ⟨21⟩

def tieneDerechoUsoHabitacionViviendaArt190
    (unicoBienSocialVivienda cuidadoHijosConyuge : Bool)
    (edadHijo : Anios) (cursaEstudiosSinRecursos tieneDiscapacidadIncapacitante : Bool) : Bool :=
  unicoBienSocialVivienda && cuidadoHijosConyuge &&
  (decide (edadHijo.valor < edadLimiteHijoMenorArt190.valor) ||
   (cursaEstudiosSinRecursos && decide (edadHijo.valor ≤ edadLimiteHijoEstudianteArt190.valor)) ||
   tieneDiscapacidadIncapacitante)

/-- Art. 191 CC: deber inmediato de inventario y tasación al disolverse la sociedad conyugal. -/
def debeFormarInventarioDisolucionArt191 (sociedadDisuelta : Bool) : Bool :=
  sociedadDisuelta

/-- Art. 193 CC: sanción por ocultación o distracción dolosa: pérdida de porción y restitución doblada (`2`x). -/
def factorRestitucionDobladaArt193 : Nat := 2

def montoRestitucionOcultacionDolosaArt193
    (valorCosa : CentavosUSD) (ocultacionDolosa : Bool) : CentavosUSD :=
  if ocultacionDolosa then ⟨valorCosa.valor * factorRestitucionDobladaArt193⟩
  else ⟨0⟩

/-- Art. 194 CC: acumulación imaginaria al haber social de recompensas e indemnizaciones debidas por cónyuges. -/
def haberSocialAcumuladoArt194 (haberBruto recompensasDebidasPorConyuges : CentavosUSD) : CentavosUSD :=
  ⟨haberBruto.valor + recompensasDebidasPorConyuges.valor⟩

/-- Art. 195 CC: restitución de especies y pago del resto del haber dentro de `1` año (ampliable por juez). -/
def plazoPagoRestoHaberAniosArt195 : Anios := ⟨1⟩

def pagoRestoHaberEnPlazoLegalArt195
    (aniosDesdeInventarioYAvaluo : Anios) (plazoAmpliadoPorJuez : Bool) : Bool :=
  plazoAmpliadoPorJuez || decide (aniosDesdeInventarioYAvaluo.valor ≤ plazoPagoRestoHaberAniosArt195.valor)

/-- Art. 196 CC: riesgos de deterioro en especies propias salvo dolo o culpa grave del otro cónyuge. -/
def otroConyugeResarceDeterioroArt196 (doloOCulpaGraveOtroConyuge : Bool) : Bool :=
  doloOCulpaGraveOtroConyuge

/-- Art. 197 CC: frutos desde disolución de bienes sociales acrecen al haber social (propios al dueño). -/
def frutosDesdeDisolucionAlHaberSocialArt197 (provieneDeBienSocial : Bool) : Bool :=
  provieneDeBienSocial

/-- Art. 198 CC: división por mitades (`÷ 2`) del residuo líquido de gananciales. -/
def divisorMitadesGanancialesArt198 : Nat := 2

def cuotaMitadGanancialesArt198 (residuoLiquido : CentavosUSD) : CentavosUSD :=
  ⟨residuoLiquido.valor / divisorMitadesGanancialesArt198⟩

/-- Art. 199 CC: no imputación de asignaciones testamentarias a mitad de gananciales salvo orden expresa. -/
def imputaAsignacionAMitadGanancialesArt199
    (testadorOrdenoImputacion conyugeSobrevivienteRepudio : Bool) : Bool :=
  testadorOrdenoImputacion && !conyugeSobrevivienteRepudio

/-- Art. 201 CC: reintegro de deuda hipotecaria/prendaria pagada por cónyuge adjudicatario (mitad si
    deuda social, total si deuda personal del otro cónyuge). -/
def divisorDeudaSocialArt201 : Nat := 2

def reintegroPagoDeudaHipotecariaArt201
    (montoPagado : CentavosUSD) (esDeudaSocial : Bool) : CentavosUSD :=
  if esDeudaSocial then ⟨montoPagado.valor / divisorDeudaSocialArt201⟩
  else montoPagado

/-- Art. 202 CC: igualdad de derechos y acciones de herederos frente al cónyuge que representan. -/
def herederosTienenMismosDerechosConyugeArt202 (esHerederoDelConyuge : Bool) : Bool :=
  esHerederoDelConyuge

/-- Art. 203 CC: facultad de renunciar gananciales tras disolución (aprobación judicial si menor). -/
def puedeRenunciarGanancialesArt203
    (sociedadDisuelta esMayorDeEdad aprobacionJudicial : Bool) : Bool :=
  sociedadDisuelta && (esMayorDeEdad || aprobacionJudicial)

/-- Art. 204 CC: oportunidad de renuncia y prescripción de acción rescisoria en `4` años desde disolución. -/
def plazoRescisionRenunciaAniosArt204 : Anios := ⟨4⟩

def puedeRenunciarOportunamenteArt204 (entroEnPoderGananciales : Bool) : Bool :=
  !entroEnPoderGananciales

def rescisionRenunciaEnPlazoArt204
    (enganoOErrorJustificable : Bool) (aniosDesdeDisolucion : Anios) : Bool :=
  enganoOErrorJustificable &&
  decide (aniosDesdeDisolucion.valor ≤ plazoRescisionRenunciaAniosArt204.valor)

/-- Art. 205 CC: confusión de derechos de la sociedad y del otro cónyuge tras renuncia de gananciales. -/
def confundeDerechosPorRenunciaArt205 (renuncioGananciales : Bool) : Bool :=
  renuncioGananciales

/-- Art. 206 CC: subsistencia de recompensas e indemnizaciones pese a renuncia de gananciales. -/
def conservaRecompensasTrasRenunciaArt206 (_renuncioGananciales : Bool) : Bool :=
  true

/-- Art. 207 CC: acrecimiento de porciones renunciadas entre herederos no renunciantes. -/
def porcionRenunciadaAcreceAOtrosHerederosArt207 (parteHerederosRenuncio : Bool) : Bool :=
  parteHerederosRenuncio

/-- Art. 208 CC: calificación de donaciones por causa de matrimonio. -/
def esDonacionPorCausaMatrimonioArt208
    (entreEspososAntesMatrimonio deTerceroEnConsideracionAlMatrimonio : Bool) : Bool :=
  entreEspososAntesMatrimonio || deTerceroEnConsideracionAlMatrimonio

/-- Art. 209 CC: promesas matrimoniales requieren escritura pública o confesión del tercero. -/
def promesaMatrimonialValidaArt209 (escrituraPublica confesionDelTercero : Bool) : Bool :=
  escrituraPublica || confesionDelTercero

/-- Art. 210 CC: tope de donaciones entre esposos por causa de matrimonio hasta la cuarta parte
    (`25 %` = `2500` bps) de los bienes propios aportados. -/
def topeDonacionEspososBpsArt210 : PuntosBase := ⟨2500⟩

def donacionEspososDentroTopeArt210 (donacion bienesPropiosAportados : CentavosUSD) : Bool :=
  decide (donacion.valor ≤ aplicarPuntosBase bienesPropiosAportados.valor topeDonacionEspososBpsArt210)

/-- Art. 211 CC: condición legal implícita de celebrarse o haberse celebrado el matrimonio. -/
def condicionMatrimonioCumplidaArt211 (matrimonioCelebrado : Bool) : Bool :=
  matrimonioCelebrado

/-- Art. 212 CC: revocación de donaciones al contrayente de mala fe tras nulidad, salvo mala fe del donante. -/
def puedeRevocarDonacionPorNulidadArt212
    (constanciaEscrituraPublica donatarioMalaFe donanteMalaFe : Bool) : Bool :=
  constanciaEscrituraPublica && donatarioMalaFe && !donanteMalaFe

/-- Art. 213 CC: improcedencia de condición resolutoria tácita por falta de sucesión salvo pacto o ley. -/
def operaCondicionResolutoriaSinSucesionArt213 (expresaEnInstrumentoOPrescritaPorLey : Bool) : Bool :=
  expresaEnInstrumentoOPrescritaPorLey

/-- Art. 214 CC: revocación por disolución antes de consumarse, salvo respecto del causante. -/
def puedeRevocarPorDisolucionPreviaConsumacionArt214
    (disueltoAntesConsumarse causanteDeLaDisolucion : Bool) : Bool :=
  disueltoAntesConsumarse && !causanteDeLaDisolucion

/-- Art. 215 CC: donación/herencia/legado con exclusión de administración del otro cónyuge. -/
def ingresaAPatrimonioPersonalExclusivoArt215
    (condicionNoAdminOtroConyuge aceptadaPorBeneficiario : Bool) : Bool :=
  condicionNoAdminOtroConyuge && aceptadaPorBeneficiario

/-- Art. 216 CC: aplicación del Art. 215 a la separación parcial estipulada en capitulaciones. -/
def aplicaReglasSeparacionParcialArt216 (estipuladaEnCapitulaciones : Bool) : Bool :=
  estipuladaEnCapitulaciones

/-- Art. 217 CC: facultad unilateral o de consuno (juez o notario) para disolver sociedad conyugal. -/
def puedeDemandarDisolucionSociedadArt217 (esConyugeDeConsunoOUnilateral : Bool) : Bool :=
  esConyugeDeConsunoOUnilateral

/-- Art. 218 CC: prohibición de contratos entre cónyuges salvo mandato, administración, capitulaciones
    y comunidad en separación de bienes. -/
def contratoEntreConyugesPermitidoArt218
    (tipo : TipoContratoConyugesArt218) (separadosDeBienes : Bool) : Bool :=
  match tipo with
  | .mandato => true
  | .administracionSociedadArt142 => true
  | .capitulacionesMatrimoniales => true
  | .comunidadEnSeparacionBienes => separadosDeBienes
  | .otroContrato => false

/-- Art. 219 CC: inoponibilidad a terceros de acuerdos sobre haberes sin prueba de prelación de créditos. -/
def acuerdoHaberesOponibleATercerosArt219 (comprobadoSegunPrelacionCreditos : Bool) : Bool :=
  comprobadoSegunPrelacionCreditos

/-- Art. 220 CC: contribución proporcional de ambos cónyuges a las necesidades de la familia común. -/
def contribucionFamiliarProporcionalArt220 (conformeSusFacultades : Bool) : Bool :=
  conformeSusFacultades

/-- Art. 221 CC: terminación de separación conyugal por mutuo acuerdo y restablecimiento de sociedad. -/
def terminaSeparacionConyugalMutuoAcuerdoArt221
    (voluntadConjuntaPorEscrito firmasReconocidas : Bool) : Bool :=
  voluntadConjuntaPorEscrito && firmasReconocidas

-- ============================================================================
-- 4. Reglas ejecutables puras (Unión de Hecho: Arts. 222–226)
-- ============================================================================

/-- Art. 222 CC: unión de hecho estable y monogámica entre dos personas libres de vínculo
    matrimonial y mayores de `18` años. -/
def edadMinimaUnionHechoAniosArt222 : Anios := ⟨18⟩

def constituyeUnionDeHechoValidaArt222
    (estableYMonogamica libresDeVinculoMatrimonial : Bool)
    (edadConviviente1 edadConviviente2 : Anios) : Bool :=
  estableYMonogamica && libresDeVinculoMatrimonial &&
  decide (edadConviviente1.valor ≥ edadMinimaUnionHechoAniosArt222.valor) &&
  decide (edadConviviente2.valor ≥ edadMinimaUnionHechoAniosArt222.valor)

/-- Art. 223 CC: presunción probatoria de estabilidad y monogamia tras al menos `2` años de unión,
    sin incurrir en causales del Art. 95. -/
def aniosMinPresuncionUnionHechoArt223 : Anios := ⟨2⟩

def presumeUnionHechoEstableArt223
    (aniosConvivencia : Anios) (incurreEnCausalArt95 : Bool) : Bool :=
  !incurreEnCausalArt95 &&
  decide (aniosConvivencia.valor ≥ aniosMinPresuncionUnionHechoArt223.valor)

/-- Art. 224 CC: estipulación de régimen económico distinto al de sociedad de bienes exige escritura pública. -/
def regimenEconomicoDistintoUnionValidoArt224 (constaEnEscrituraPublica : Bool) : Bool :=
  constaEnEscrituraPublica

/-- Art. 225 CC: constitución de patrimonio familiar en unión de hecho y subsistencia de sociedad de bienes. -/
def subsisteSociedadBienesTrasPatrimonioFamiliarArt225 (bienesRestantesEnSociedad : Bool) : Bool :=
  bienesRestantesEnSociedad

/-- Art. 226 CC: causales taxativas de terminación de la unión de hecho. -/
def terminaUnionDeHechoArt226 (causal : CausalTerminacionUnionHechoArt226) : Bool :=
  match causal with
  | .mutuoConsentimientoInstrumentoOJuez => true
  | .voluntadUnilateralPorEscritoAnteJuez => true
  | .matrimonioConTerceraPersona => true
  | .muerteConviviente => true

-- ============================================================================
-- 5. Clasificación 100 % exhaustiva del Bloque02 (110/110 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-117", categoria := .regla_determinista, resumen := "Competencia territorial del juez de familia del domicilio del demandado en divorcio.", funcionesAsociadas := ["juezCompetenteDivorcioArt117"] }
  , { unidadId := "art-118", categoria := .regla_determinista, resumen := "Sustanciación de toda demanda de divorcio contencioso en procedimiento sumario.", funcionesAsociadas := ["tramiteDivorcioContenciosoValidoArt118"] }
  , { unidadId := "art-119", categoria := .no_operativa, resumen := "Remisión procesal pura al Código Orgánico General de Procesos para citación de divorcio.", funcionesAsociadas := [] }
  , { unidadId := "art-120", categoria := .regla_determinista, resumen := "Nulidad de sentencia de divorcio por falso domicilio en 1 año y veda temporal de nupcias.", funcionesAsociadas := ["plazoNulidadSentenciaDivorcioAniosArt120", "accionNulidadFalsoDomicilioEnPlazoArt120", "habilitadoSegundasNupciasTrasEjecutoriaArt120"] }
  , { unidadId := "art-121", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-122", categoria := .regla_determinista, resumen := "Garantía de dos instancias en causas sobre validez o nulidad del matrimonio.", funcionesAsociadas := ["instanciasMinimasValidezMatrimonioArt122", "cumpleInstanciasValidezMatrimonioArt122"] }
  , { unidadId := "art-123", categoria := .regla_determinista, resumen := "Irrenunciabilidad de acciones de nulidad, divorcio y derecho a la quinta parte.", funcionesAsociadas := ["DerechoMatrimonialIrrenunciableArt123", "derechoMatrimonialEsRenunciableArt123"] }
  , { unidadId := "art-124", categoria := .regla_determinista, resumen := "Prescripción anual (1 año) de la acción de divorcio por causales del Art. 110.", funcionesAsociadas := ["plazoPrescripcionDivorcioAniosArt124", "accionDivorcioEnPlazoArt124"] }
  , { unidadId := "art-125", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-126", categoria := .regla_derrotable, resumen := "Límite al divorcio por discapacidad o imposibilidad de comunicación (modulado por Sentencia CC 37-23-CN/25).", funcionesAsociadas := ["divorcioProcedeConyugeDiscapacidadModuladoArt126"] }
  , { unidadId := "art-127", categoria := .regla_determinista, resumen := "Extinción de la acción de divorcio por muerte de uno de los cónyuges.", funcionesAsociadas := ["accionDivorcioExtinguidaPorMuerteArt127"] }
  , { unidadId := "art-128", categoria := .regla_determinista, resumen := "Ineficacia de sentencia de divorcio hasta inscripción en Registro Civil y marginación.", funcionesAsociadas := ["sentenciaDivorcioSurteEfectoArt128"] }
  , { unidadId := "art-129", categoria := .regla_determinista, resumen := "Competencia exclusiva de jueces ecuatorianos cuando existen hijos dependientes en Ecuador.", funcionesAsociadas := ["requiereSentenciaJuezEcuatorianoArt129"] }
  , { unidadId := "art-130", categoria := .regla_determinista, resumen := "Providencias judiciales de seguridad de bienes durante juicios matrimoniales.", funcionesAsociadas := ["procedeProvidenciaSeguridadBienesArt130"] }
  , { unidadId := "art-131", categoria := .regla_determinista, resumen := "Obligación de inventario solemne y curador especial previo a nuevas nupcias del progenitor.", funcionesAsociadas := ["cumpleInventarioPrevioNuevasNupciasArt131"] }
  , { unidadId := "art-132", categoria := .regla_determinista, resumen := "Procedencia de curador especial aunque los hijos no posean bienes propios.", funcionesAsociadas := ["procedeCuradorEspecialArt132"] }
  , { unidadId := "art-133", categoria := .regla_determinista, resumen := "Control previo de autoridad antes de permitir matrimonio de progenitor con hijos.", funcionesAsociadas := ["autoridadPuedePermitirMatrimonioProgenitorArt133"] }
  , { unidadId := "art-134", categoria := .regla_determinista, resumen := "Pérdida de derechos sucesorios legitimarios y abintestato por omisión de inventario.", funcionesAsociadas := ["pierdeDerechoSucesorioSobreHijoArt134"] }
  , { unidadId := "art-135", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-136", categoria := .regla_determinista, resumen := "Obligaciones recíprocas de fe, socorro, ayuda mutua e igualdad de cónyuges.", funcionesAsociadas := ["deberesIgualdadConyugalCumplidosArt136"] }
  , { unidadId := "art-137", categoria := .regla_determinista, resumen := "Fijación de la residencia conyugal de común acuerdo.", funcionesAsociadas := ["residenciaConyugalValidaArt137"] }
  , { unidadId := "art-138", categoria := .regla_determinista, resumen := "Deber de contribución mutua al hogar común y auxilio judicial mientras dure el vínculo.", funcionesAsociadas := ["subsisteDeberAuxilioConyugalArt138"] }
  , { unidadId := "art-139", categoria := .regla_determinista, resumen := "Constitución legal de sociedad de bienes por el matrimonio y régimen extranjero.", funcionesAsociadas := ["naceSociedadDeBienesArt139"] }
  , { unidadId := "art-140", categoria := .regla_derrotable, resumen := "Administración ordinaria por acuerdo y prohibición de presumir autorización salvo ley.", funcionesAsociadas := ["autorizacionAdministracionOrdinariaValidaArt140"] }
  , { unidadId := "art-141", categoria := .regla_determinista, resumen := "Libre disposición de bienes propios y capacidad plena de cada cónyuge.", funcionesAsociadas := ["disponeBienesPropiosSinAutorizacionArt141"] }
  , { unidadId := "art-142", categoria := .definicion, resumen := "Clasificación de la autorización conyugal en general o especial.", funcionesAsociadas := ["TipoAutorizacionConyugalArt142", "esAutorizacionConyugalValidaArt142"] }
  , { unidadId := "art-143", categoria := .regla_determinista, resumen := "Revocación unilateral de autorización conyugal sin efecto retroactivo.", funcionesAsociadas := ["revocacionAutorizacionValidaArt143"] }
  , { unidadId := "art-144", categoria := .regla_determinista, resumen := "Ratificación general, especial o tácita de actos del otro cónyuge.", funcionesAsociadas := ["ratificacionConyugalValidaArt144"] }
  , { unidadId := "art-145", categoria := .regla_derrotable, resumen := "Autorización judicial supletoria por negativa injustificada o impedimento con perjuicio.", funcionesAsociadas := ["procedeAutorizacionJudicialSupletoriaArt145"] }
  , { unidadId := "art-146", categoria := .regla_determinista, resumen := "Suplencia judicial del consentimiento por interdicción o caso del Art. 494.", funcionesAsociadas := ["supleConsentimientoPorInterdiccionArt146"] }
  , { unidadId := "art-147", categoria := .regla_determinista, resumen := "Régimen de responsabilidad patrimonial propia, social y subsidiaria por beneficio.", funcionesAsociadas := ["ActuacionPatrimonialConyugalArt147", "obligaPatrimonioSocialArt147"] }
  , { unidadId := "art-148", categoria := .regla_determinista, resumen := "Legitimación exclusiva de cónyuges o herederos para nulidad por falta de autorización.", funcionesAsociadas := ["legitimadoNulidadFaltaAutorizacionArt148"] }
  , { unidadId := "art-149", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-150", categoria := .definicion, resumen := "Definición y oportunidad de las capitulaciones matrimoniales.", funcionesAsociadas := ["MomentoCapitulacionArt150", "esCapitulacionMatrimonialOportunaArt150"] }
  , { unidadId := "art-151", categoria := .regla_determinista, resumen := "Solemnidades formales, inscripción registral y marginación de capitulaciones.", funcionesAsociadas := ["capitulacionFormalmenteValidaArt151"] }
  , { unidadId := "art-152", categoria := .regla_determinista, resumen := "Contenido permitido de las capitulaciones y límite frente a terceros.", funcionesAsociadas := ["ContenidoCapitulacionArt152", "contenidoCapitulacionValidoArt152"] }
  , { unidadId := "art-153", categoria := .regla_determinista, resumen := "Régimen supletorio de sociedad conyugal a falta de pacto escrito.", funcionesAsociadas := ["rigeSociedadConyugalSupletoriaArt153"] }
  , { unidadId := "art-154", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-155", categoria := .regla_determinista, resumen := "Modificabilidad de las capitulaciones matrimoniales de común acuerdo.", funcionesAsociadas := ["modificacionCapitulacionesValidaArt155"] }
  , { unidadId := "art-156", categoria := .regla_determinista, resumen := "Oponibilidad a terceros de alteraciones de capitulaciones y tutela de acreedores previos.", funcionesAsociadas := ["alteracionCapitulacionOponibleATerceroArt156"] }
  , { unidadId := "art-157", categoria := .definicion, resumen := "Composición ordinaria del haber de la sociedad conyugal (numerales 1o a 5o).", funcionesAsociadas := ["RubroHaberSocialArt157", "ingresaAHaberSocialArt157"] }
  , { unidadId := "art-158", categoria := .regla_determinista, resumen := "Agregación al patrimonio propio de donaciones, herencias y legados.", funcionesAsociadas := ["adquisicionGratuitaEsPropiaArt158"] }
  , { unidadId := "art-159", categoria := .regla_determinista, resumen := "Exclusiones del haber social: subrogación, compra con valores propios y accesión.", funcionesAsociadas := ["excluidoDelHaberSocialArt159"] }
  , { unidadId := "art-160", categoria := .regla_determinista, resumen := "Régimen de terreno contiguo a finca propia y condominio a prorrata por indivisibilidad.", funcionesAsociadas := ["terrenoContiguoEsCondominioProrrataArt160"] }
  , { unidadId := "art-161", categoria := .regla_determinista, resumen := "Condominio a prorrata en adquisición onerosa de resto de cosa proindiviso.", funcionesAsociadas := ["cosaProindivisoGeneraCondominioProrrataArt161"] }
  , { unidadId := "art-162", categoria := .regla_determinista, resumen := "Incorporación al haber social del usufructo de minas denunciadas.", funcionesAsociadas := ["usufructoMinasEsSocialArt162"] }
  , { unidadId := "art-163", categoria := .regla_determinista, resumen := "Reglas de atribución propia o social del tesoro hallado.", funcionesAsociadas := ["parteDuenoTerrenoTesoroEsSocialArt163"] }
  , { unidadId := "art-164", categoria := .regla_determinista, resumen := "Carácter propio de donaciones gratuitas aun hechas por consideración al otro cónyuge.", funcionesAsociadas := ["donacionPorConsideracionAlOtroEsPropiaArt164"] }
  , { unidadId := "art-165", categoria := .regla_determinista, resumen := "Requisitos de la subrogación real de inmueble a inmueble o a valores propios.", funcionesAsociadas := ["subrogacionInmuebleValidaArt165"] }
  , { unidadId := "art-166", categoria := .regla_determinista, resumen := "Compensación de saldos en subrogación y límite del 50 % del precio de la finca recibida.", funcionesAsociadas := ["maxProporcionSaldoSubrogacionBpsArt166", "haySubrogacionSegunSaldoArt166"] }
  , { unidadId := "art-167", categoria := .regla_determinista, resumen := "Carácter propio de bienes adquiridos con causa o título anterior a la sociedad.", funcionesAsociadas := ["especieConTituloPrecedenteEsPropiaArt167"] }
  , { unidadId := "art-168", categoria := .regla_determinista, resumen := "Reputación social de bienes retrasados por ignorancia o embarazo injusto.", funcionesAsociadas := ["reputadoAdquiridoDuranteSociedadArt168"] }
  , { unidadId := "art-169", categoria := .regla_determinista, resumen := "Tratamiento propio o social de donaciones remuneratorias según exigibilidad.", funcionesAsociadas := ["donacionRemuneratoriaAumentaHaberSocialArt169"] }
  , { unidadId := "art-170", categoria := .regla_derrotable, resumen := "Presunción de pertenencia social al disolverse e insuficiencia probatoria de confesión.", funcionesAsociadas := ["presumeBienSocialAlDisolverseArt170"] }
  , { unidadId := "art-171", categoria := .regla_mixta, resumen := "Obligaciones pasivas de la sociedad conyugal, cargas de familia y compensaciones.", funcionesAsociadas := ["sociedadObligadaAlPagoArt171"] }
  , { unidadId := "art-172", categoria := .regla_determinista, resumen := "Recompensa por precio de venta de bien propio no invertido en subrogación o negocio propio.", funcionesAsociadas := ["sociedadDebePrecioBienPropioVendidoArt172"] }
  , { unidadId := "art-173", categoria := .regla_derrotable, resumen := "Recompensa por donación de bienes sociales salvo poca monta o eminente piedad.", funcionesAsociadas := ["debeRecompensaPorDonacionSocialArt173"] }
  , { unidadId := "art-174", categoria := .regla_determinista, resumen := "Efectos del legado testamentario de especie perteneciente a la sociedad conyugal.", funcionesAsociadas := ["asignatarioPersigueEspecieEnNaturaArt174"] }
  , { unidadId := "art-175", categoria := .regla_derrotable, resumen := "Imputación de expensas de educación y establecimiento de descendientes comunes.", funcionesAsociadas := ["expensaDescendienteImputadaAGanancialesArt175"] }
  , { unidadId := "art-176", categoria := .regla_derrotable, resumen := "Presunción de erogación social en adquisición de bienes y pago de cargas hereditarias.", funcionesAsociadas := ["debeRecompensaPorExpensaAdquisicionArt176"] }
  , { unidadId := "art-177", categoria := .regla_determinista, resumen := "Cálculo de recompensa por mejoras en bienes propios al menor entre aumento y gasto.", funcionesAsociadas := ["recompensaMejorasBienPropioArt177"] }
  , { unidadId := "art-178", categoria := .regla_determinista, resumen := "Recompensa debida por erogación gratuita y cuantiosa a tercero no descendiente común.", funcionesAsociadas := ["debeRecompensaErogacionTerceroArt178"] }
  , { unidadId := "art-179", categoria := .regla_determinista, resumen := "Recompensa por dolo, culpa grave o pago social de multas/reparaciones ilícitas.", funcionesAsociadas := ["debeRecompensaPorDoloOMultaArt179"] }
  , { unidadId := "art-180", categoria := .regla_determinista, resumen := "Titularidad y obligaciones de la administración ordinaria según acta o capitulaciones.", funcionesAsociadas := ["administracionOrdinariaValidaArt180"] }
  , { unidadId := "art-181", categoria := .regla_determinista, resumen := "Autorización expresa o judicial para disponer o gravar inmuebles, vehículos y acciones.", funcionesAsociadas := ["actoDisposicionBienesSocialesValidoArt181"] }
  , { unidadId := "art-182", categoria := .regla_determinista, resumen := "Persecución de acreedores sobre patrimonio social y responsabilidad subsidiaria.", funcionesAsociadas := ["acreedorPuedePerseguirBienesSocialesArt182"] }
  , { unidadId := "art-183", categoria := .regla_derrotable, resumen := "Afectación de frutos de bienes propios a cargas matrimoniales pese a renuncia de gananciales.", funcionesAsociadas := ["renuncianteGanancialesPercibeFrutosPropiosArt183"] }
  , { unidadId := "art-184", categoria := .regla_determinista, resumen := "Reivindicación, cancelación de gravámenes e indemnización por enajenación ilegal.", funcionesAsociadas := ["procedeAccionPorEnajenacionIlegalArt184"] }
  , { unidadId := "art-185", categoria := .regla_determinista, resumen := "Administración extraordinaria por interdicción o ausencia incomunicada de 3 años o más.", funcionesAsociadas := ["aniosMinAusenciaAdminExtraordinariaArt185", "procedeAdminExtraordinariaArt185"] }
  , { unidadId := "art-186", categoria := .regla_determinista, resumen := "Atribuciones autónomas del administrador extraordinario de la sociedad conyugal.", funcionesAsociadas := ["adminExtraordinarioActuaPorSiSoloArt186"] }
  , { unidadId := "art-187", categoria := .regla_determinista, resumen := "Vinculación de la sociedad conyugal por actos y contratos del administrador.", funcionesAsociadas := ["actosAdminObliganSociedadArt187"] }
  , { unidadId := "art-188", categoria := .regla_determinista, resumen := "Restablecimiento de la administración ordinaria al terminar la causa extraordinaria.", funcionesAsociadas := ["restableceAdminOrdinariaArt188"] }
  , { unidadId := "art-189", categoria := .definicion, resumen := "Causales taxativas de disolución total o parcial de la sociedad conyugal.", funcionesAsociadas := ["CausalDisolucionSociedadArt189", "disuelveSociedadConyugalArt189"] }
  , { unidadId := "art-190", categoria := .regla_determinista, resumen := "Derecho real de uso y habitación sobre única vivienda social (hijos <18, estudiantes <=21 o discapacidad).", funcionesAsociadas := ["edadLimiteHijoMenorArt190", "edadLimiteHijoEstudianteArt190", "tieneDerechoUsoHabitacionViviendaArt190"] }
  , { unidadId := "art-191", categoria := .regla_determinista, resumen := "Obligación inmediata de inventario y tasación al disolverse la sociedad.", funcionesAsociadas := ["debeFormarInventarioDisolucionArt191"] }
  , { unidadId := "art-192", categoria := .no_operativa, resumen := "Declarado inconstitucional por Sentencia CC 10-24-IN/25 (R.O. Ed. Const. 529, 2025).", funcionesAsociadas := [] }
  , { unidadId := "art-193", categoria := .regla_determinista, resumen := "Pérdida de porción y restitución doblada (2x) por ocultación o distracción dolosa.", funcionesAsociadas := ["factorRestitucionDobladaArt193", "montoRestitucionOcultacionDolosaArt193"] }
  , { unidadId := "art-194", categoria := .regla_determinista, resumen := "Acumulación imaginaria al haber social de deudas de recompensas e indemnizaciones.", funcionesAsociadas := ["haberSocialAcumuladoArt194"] }
  , { unidadId := "art-195", categoria := .regla_derrotable, resumen := "Deducción de especies ciertas y plazo de 1 año para pago de saldos salvo ampliación judicial.", funcionesAsociadas := ["plazoPagoRestoHaberAniosArt195", "pagoRestoHaberEnPlazoLegalArt195"] }
  , { unidadId := "art-196", categoria := .regla_derrotable, resumen := "Riesgos de especies propias del dueño salvo dolo o culpa grave del otro cónyuge.", funcionesAsociadas := ["otroConyugeResarceDeterioroArt196"] }
  , { unidadId := "art-197", categoria := .regla_determinista, resumen := "Atribución de frutos pendientes y percibidos desde disolución según propiedad del bien.", funcionesAsociadas := ["frutosDesdeDisolucionAlHaberSocialArt197"] }
  , { unidadId := "art-198", categoria := .regla_determinista, resumen := "División por mitades del residuo líquido de gananciales entre los cónyuges.", funcionesAsociadas := ["divisorMitadesGanancialesArt198", "cuotaMitadGanancialesArt198"] }
  , { unidadId := "art-199", categoria := .regla_derrotable, resumen := "No imputación de asignaciones testamentarias a gananciales salvo orden del testador.", funcionesAsociadas := ["imputaAsignacionAMitadGanancialesArt199"] }
  , { unidadId := "art-200", categoria := .no_operativa, resumen := "Remisión normativa pura a las reglas de partición hereditaria.", funcionesAsociadas := [] }
  , { unidadId := "art-201", categoria := .regla_determinista, resumen := "Reintegro de mitad o totalidad por pago de deuda hipotecaria o prendaria adjudicada.", funcionesAsociadas := ["divisorDeudaSocialArt201", "reintegroPagoDeudaHipotecariaArt201"] }
  , { unidadId := "art-202", categoria := .regla_determinista, resumen := "Subrogación de herederos en los mismos derechos y acciones del cónyuge.", funcionesAsociadas := ["herederosTienenMismosDerechosConyugeArt202"] }
  , { unidadId := "art-203", categoria := .regla_determinista, resumen := "Facultad de renunciar gananciales tras disolución y aprobación judicial para menores.", funcionesAsociadas := ["puedeRenunciarGanancialesArt203"] }
  , { unidadId := "art-204", categoria := .regla_derrotable, resumen := "Oportunidad de renuncia, irrevocabilidad y prescripción rescisoria en 4 años.", funcionesAsociadas := ["plazoRescisionRenunciaAniosArt204", "puedeRenunciarOportunamenteArt204", "rescisionRenunciaEnPlazoArt204"] }
  , { unidadId := "art-205", categoria := .regla_determinista, resumen := "Confusión e identificación patrimonial tras la renuncia de gananciales.", funcionesAsociadas := ["confundeDerechosPorRenunciaArt205"] }
  , { unidadId := "art-206", categoria := .regla_determinista, resumen := "Conservación de recompensas e indemnizaciones pese a renuncia de gananciales.", funcionesAsociadas := ["conservaRecompensasTrasRenunciaArt206"] }
  , { unidadId := "art-207", categoria := .regla_determinista, resumen := "Acrecimiento a otros herederos por renuncia parcial de gananciales.", funcionesAsociadas := ["porcionRenunciadaAcreceAOtrosHerederosArt207"] }
  , { unidadId := "art-208", categoria := .definicion, resumen := "Definición de donaciones por causa de matrimonio entre esposos o por terceros.", funcionesAsociadas := ["esDonacionPorCausaMatrimonioArt208"] }
  , { unidadId := "art-209", categoria := .regla_determinista, resumen := "Solemnidad de escritura pública o confesión de tercero en promesas matrimoniales.", funcionesAsociadas := ["promesaMatrimonialValidaArt209"] }
  , { unidadId := "art-210", categoria := .regla_determinista, resumen := "Tope máximo de la cuarta parte (25 %) de bienes propios aportados en donaciones entre esposos.", funcionesAsociadas := ["topeDonacionEspososBpsArt210", "donacionEspososDentroTopeArt210"] }
  , { unidadId := "art-211", categoria := .regla_determinista, resumen := "Estipulaciones lícitas y condición legal implícita de celebración del matrimonio.", funcionesAsociadas := ["condicionMatrimonioCumplidaArt211"] }
  , { unidadId := "art-212", categoria := .regla_determinista, resumen := "Revocación de donaciones al cónyuge de mala fe tras declaración de nulidad matrimonial.", funcionesAsociadas := ["puedeRevocarDonacionPorNulidadArt212"] }
  , { unidadId := "art-213", categoria := .regla_derrotable, resumen := "Exclusión de condición resolutoria implícita por falta de sucesión salvo pacto o ley.", funcionesAsociadas := ["operaCondicionResolutoriaSinSucesionArt213"] }
  , { unidadId := "art-214", categoria := .regla_determinista, resumen := "Revocación por disolución matrimonial previa a la consumación imputable al donatario.", funcionesAsociadas := ["puedeRevocarPorDisolucionPreviaConsumacionArt214"] }
  , { unidadId := "art-215", categoria := .regla_determinista, resumen := "Ingreso a patrimonio personal y frutos propios bajo condición de no administración.", funcionesAsociadas := ["ingresaAPatrimonioPersonalExclusivoArt215"] }
  , { unidadId := "art-216", categoria := .regla_determinista, resumen := "Aplicación de reglas de patrimonio separado a separación parcial en capitulaciones.", funcionesAsociadas := ["aplicaReglasSeparacionParcialArt216"] }
  , { unidadId := "art-217", categoria := .regla_determinista, resumen := "Legitimación en todo tiempo para demandar o solicitar disolución de sociedad conyugal.", funcionesAsociadas := ["puedeDemandarDisolucionSociedadArt217"] }
  , { unidadId := "art-218", categoria := .regla_derrotable, resumen := "Prohibición contractual entre cónyuges salvo mandato, administración, capitulaciones y comunidad.", funcionesAsociadas := ["TipoContratoConyugesArt218", "contratoEntreConyugesPermitidoArt218"] }
  , { unidadId := "art-219", categoria := .regla_determinista, resumen := "Inoponibilidad a terceros de acuerdos sobre haberes sin prueba de prelación.", funcionesAsociadas := ["acuerdoHaberesOponibleATercerosArt219"] }
  , { unidadId := "art-220", categoria := .regla_determinista, resumen := "Deber proporcional de ambos cónyuges de proveer a necesidades de la familia común.", funcionesAsociadas := ["contribucionFamiliarProporcionalArt220"] }
  , { unidadId := "art-221", categoria := .regla_determinista, resumen := "Terminación de separación conyugal por mutuo acuerdo y restablecimiento de sociedad.", funcionesAsociadas := ["terminaSeparacionConyugalMutuoAcuerdoArt221"] }
  , { unidadId := "art-222", categoria := .regla_determinista, resumen := "Constitución de unión de hecho estable, monogámica, sin vínculo y mayores de 18 años.", funcionesAsociadas := ["edadMinimaUnionHechoAniosArt222", "constituyeUnionDeHechoValidaArt222"] }
  , { unidadId := "art-223", categoria := .regla_determinista, resumen := "Presunción probatoria tras 2 años de unión y verificación de ausencia de causales Art. 95.", funcionesAsociadas := ["aniosMinPresuncionUnionHechoArt223", "presumeUnionHechoEstableArt223"] }
  , { unidadId := "art-224", categoria := .regla_determinista, resumen := "Exigencia de escritura pública para estipular régimen económico distinto en unión de hecho.", funcionesAsociadas := ["regimenEconomicoDistintoUnionValidoArt224"] }
  , { unidadId := "art-225", categoria := .regla_determinista, resumen := "Patrimonio familiar en unión de hecho y subsistencia de sociedad de bienes en restantes.", funcionesAsociadas := ["subsisteSociedadBienesTrasPatrimonioFamiliarArt225"] }
  , { unidadId := "art-226", categoria := .definicion, resumen := "Causales taxativas de terminación de la unión de hecho.", funcionesAsociadas := ["CausalTerminacionUnionHechoArt226", "terminaUnionDeHechoArt226"] }
  ]

-- ============================================================================
-- 6. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cc_b2_derechos_matrimoniales_irrenunciables_art123 :
    ∀ (d : DerechoMatrimonialIrrenunciableArt123),
      derechoMatrimonialEsRenunciableArt123 d = false := by
  intro d
  cases d <;> rfl

theorem thm_cc_b2_sentencia_divorcio_sin_inscripcion_ineficaz_art128 :
    ∀ (m : Bool), sentenciaDivorcioSurteEfectoArt128 false m = false := by
  intro m
  rfl

theorem thm_cc_b2_recompensa_mejoras_acotada_art177 :
    ∀ (a e : CentavosUSD),
      (recompensaMejorasBienPropioArt177 a e).valor ≤ a.valor ∧
      (recompensaMejorasBienPropioArt177 a e).valor ≤ e.valor := by
  intro a e
  exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

theorem thm_cc_b2_ocultacion_dolosa_dobla_valor_art193 :
    ∀ (v : CentavosUSD),
      (montoRestitucionOcultacionDolosaArt193 v true).valor = 2 * v.valor := by
  intro v
  unfold montoRestitucionOcultacionDolosaArt193 factorRestitucionDobladaArt193
  simp [Nat.mul_comm]

theorem thm_cc_b2_donacion_esposos_acotada_cuarta_parte_art210 :
    ∀ (d b : CentavosUSD),
      donacionEspososDentroTopeArt210 d b = true →
      d.valor ≤ aplicarPuntosBase b.valor topeDonacionEspososBpsArt210 := by
  intro d b hd
  unfold donacionEspososDentroTopeArt210 at hd
  exact of_decide_eq_true hd

theorem thm_cc_b2_union_hecho_exige_mayoria_edad_art222 :
    ∀ (e1 e2 : Anios) (em lv : Bool),
      e1.valor < 18 →
      constituyeUnionDeHechoValidaArt222 em lv e1 e2 = false := by
  intro e1 e2 em lv he
  unfold constituyeUnionDeHechoValidaArt222 edadMinimaUnionHechoAniosArt222
  have hf : decide (e1.valor ≥ 18) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hf]

theorem thm_cc_b2_mitad_gananciales_no_excede_residuo_art198 :
    ∀ (r : CentavosUSD),
      (cuotaMitadGanancialesArt198 r).valor ≤ r.valor := by
  intro r
  unfold cuotaMitadGanancialesArt198 divisorMitadesGanancialesArt198
  exact Nat.div_le_self _ _

-- ============================================================================
-- 7. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    juezCompetenteDivorcioArt117 true true false = true ∧
    tramiteDivorcioContenciosoValidoArt118 true = true ∧
    accionNulidadFalsoDomicilioEnPlazoArt120 true ⟨0⟩ = true ∧
    accionNulidadFalsoDomicilioEnPlazoArt120 true ⟨1⟩ = true ∧
    accionNulidadFalsoDomicilioEnPlazoArt120 true ⟨2⟩ = false ∧
    habilitadoSegundasNupciasTrasEjecutoriaArt120 ⟨0⟩ = false ∧
    habilitadoSegundasNupciasTrasEjecutoriaArt120 ⟨1⟩ = true ∧
    habilitadoSegundasNupciasTrasEjecutoriaArt120 ⟨2⟩ = true ∧
    cumpleInstanciasValidezMatrimonioArt122 1 = false ∧
    cumpleInstanciasValidezMatrimonioArt122 2 = true ∧
    cumpleInstanciasValidezMatrimonioArt122 3 = true ∧
    derechoMatrimonialEsRenunciableArt123 .accionDivorcio = false ∧
    accionDivorcioEnPlazoArt124 ⟨0⟩ = true ∧
    accionDivorcioEnPlazoArt124 ⟨1⟩ = true ∧
    accionDivorcioEnPlazoArt124 ⟨2⟩ = false ∧
    divorcioProcedeConyugeDiscapacidadModuladoArt126 true true = true ∧
    accionDivorcioExtinguidaPorMuerteArt127 true = true ∧
    sentenciaDivorcioSurteEfectoArt128 true true = true ∧
    requiereSentenciaJuezEcuatorianoArt129 true true true false = false ∧
    procedeProvidenciaSeguridadBienesArt130 true true = true ∧
    cumpleInventarioPrevioNuevasNupciasArt131 true true = true ∧
    procedeCuradorEspecialArt132 false = true ∧
    autoridadPuedePermitirMatrimonioProgenitorArt133 true false = true ∧
    pierdeDerechoSucesorioSobreHijoArt134 true = true := by
  decide

example :
    deberesIgualdadConyugalCumplidosArt136 true true = true ∧
    residenciaConyugalValidaArt137 true = true ∧
    subsisteDeberAuxilioConyugalArt138 false true = true ∧
    naceSociedadDeBienesArt139 true false false = true ∧
    autorizacionAdministracionOrdinariaValidaArt140 true true false = true ∧
    disponeBienesPropiosSinAutorizacionArt141 true = true ∧
    esAutorizacionConyugalValidaArt142 .general = true ∧
    revocacionAutorizacionValidaArt143 true false = true ∧
    ratificacionConyugalValidaArt144 false true = true ∧
    procedeAutorizacionJudicialSupletoriaArt145 true false true = true ∧
    supleConsentimientoPorInterdiccionArt146 true true true = true ∧
    obligaPatrimonioSocialArt147 .conjuntaOAutorizadaSobreSociales false = true ∧
    legitimadoNulidadFaltaAutorizacionArt148 true = true ∧
    esCapitulacionMatrimonialOportunaArt150 .antesMatrimonio = true ∧
    capitulacionFormalmenteValidaArt151 true true true true = true ∧
    contenidoCapitulacionValidoArt152 .bienesAportadosYValor false = true ∧
    rigeSociedadConyugalSupletoriaArt153 false = true ∧
    modificacionCapitulacionesValidaArt155 true = true ∧
    alteracionCapitulacionOponibleATerceroArt156 true false = true ∧
    ingresaAHaberSocialArt157 .salariosYEmolumentos false = true ∧
    adquisicionGratuitaEsPropiaArt158 true true = true ∧
    excluidoDelHaberSocialArt159 true false false = true ∧
    terrenoContiguoEsCondominioProrrataArt160 true true = true ∧
    cosaProindivisoGeneraCondominioProrrataArt161 true true = true ∧
    usufructoMinasEsSocialArt162 true = true ∧
    parteDuenoTerrenoTesoroEsSocialArt163 true = true ∧
    donacionPorConsideracionAlOtroEsPropiaArt164 true = true := by
  decide

example :
    subrogacionInmuebleValidaArt165 true false true = true ∧
    haySubrogacionSegunSaldoArt166 ⟨4999⟩ ⟨10000⟩ = true ∧
    haySubrogacionSegunSaldoArt166 ⟨5000⟩ ⟨10000⟩ = true ∧
    haySubrogacionSegunSaldoArt166 ⟨5001⟩ ⟨10000⟩ = false ∧
    especieConTituloPrecedenteEsPropiaArt167 true = true ∧
    reputadoAdquiridoDuranteSociedadArt168 true true = true ∧
    donacionRemuneratoriaAumentaHaberSocialArt169 true true = true ∧
    presumeBienSocialAlDisolverseArt170 false false = true ∧
    sociedadObligadaAlPagoArt171 true false = true ∧
    sociedadDebePrecioBienPropioVendidoArt172 false false = true ∧
    debeRecompensaPorDonacionSocialArt173 false false = true ∧
    asignatarioPersigueEspecieEnNaturaArt174 true = true ∧
    expensaDescendienteImputadaAGanancialesArt175 false false false = true ∧
    debeRecompensaPorExpensaAdquisicionArt176 false = true ∧
    recompensaMejorasBienPropioArt177 ⟨500⟩ ⟨300⟩ = ⟨300⟩ ∧
    debeRecompensaErogacionTerceroArt178 true false = true ∧
    debeRecompensaPorDoloOMultaArt179 true false = true ∧
    administracionOrdinariaValidaArt180 true true = true ∧
    actoDisposicionBienesSocialesValidoArt181 true true false false = true ∧
    acreedorPuedePerseguirBienesSocialesArt182 true false = true ∧
    renuncianteGanancialesPercibeFrutosPropiosArt183 false = false ∧
    procedeAccionPorEnajenacionIlegalArt184 true = true := by
  decide

example :
    procedeAdminExtraordinariaArt185 false true ⟨2⟩ = false ∧
    procedeAdminExtraordinariaArt185 false true ⟨3⟩ = true ∧
    procedeAdminExtraordinariaArt185 false true ⟨4⟩ = true ∧
    adminExtraordinarioActuaPorSiSoloArt186 true = true ∧
    actosAdminObliganSociedadArt187 true = true ∧
    restableceAdminOrdinariaArt188 true = true ∧
    disuelveSociedadConyugalArt189 .terminacionMatrimonio = true ∧
    tieneDerechoUsoHabitacionViviendaArt190 true true ⟨17⟩ false false = true ∧
    tieneDerechoUsoHabitacionViviendaArt190 true true ⟨18⟩ false false = false ∧
    tieneDerechoUsoHabitacionViviendaArt190 true true ⟨19⟩ false false = false ∧
    tieneDerechoUsoHabitacionViviendaArt190 true true ⟨20⟩ true false = true ∧
    tieneDerechoUsoHabitacionViviendaArt190 true true ⟨21⟩ true false = true ∧
    tieneDerechoUsoHabitacionViviendaArt190 true true ⟨22⟩ true false = false ∧
    debeFormarInventarioDisolucionArt191 true = true ∧
    montoRestitucionOcultacionDolosaArt193 ⟨100⟩ true = ⟨200⟩ ∧
    haberSocialAcumuladoArt194 ⟨500⟩ ⟨200⟩ = ⟨700⟩ ∧
    pagoRestoHaberEnPlazoLegalArt195 ⟨0⟩ false = true ∧
    pagoRestoHaberEnPlazoLegalArt195 ⟨1⟩ false = true ∧
    pagoRestoHaberEnPlazoLegalArt195 ⟨2⟩ false = false ∧
    otroConyugeResarceDeterioroArt196 true = true ∧
    frutosDesdeDisolucionAlHaberSocialArt197 true = true ∧
    cuotaMitadGanancialesArt198 ⟨1000⟩ = ⟨500⟩ ∧
    imputaAsignacionAMitadGanancialesArt199 true false = true ∧
    reintegroPagoDeudaHipotecariaArt201 ⟨1000⟩ true = ⟨500⟩ ∧
    herederosTienenMismosDerechosConyugeArt202 true = true := by
  decide

example :
    puedeRenunciarGanancialesArt203 true true false = true ∧
    puedeRenunciarOportunamenteArt204 false = true ∧
    rescisionRenunciaEnPlazoArt204 true ⟨3⟩ = true ∧
    rescisionRenunciaEnPlazoArt204 true ⟨4⟩ = true ∧
    rescisionRenunciaEnPlazoArt204 true ⟨5⟩ = false ∧
    confundeDerechosPorRenunciaArt205 true = true ∧
    conservaRecompensasTrasRenunciaArt206 true = true ∧
    porcionRenunciadaAcreceAOtrosHerederosArt207 true = true ∧
    esDonacionPorCausaMatrimonioArt208 true false = true ∧
    promesaMatrimonialValidaArt209 true false = true ∧
    donacionEspososDentroTopeArt210 ⟨2499⟩ ⟨10000⟩ = true ∧
    donacionEspososDentroTopeArt210 ⟨2500⟩ ⟨10000⟩ = true ∧
    donacionEspososDentroTopeArt210 ⟨2501⟩ ⟨10000⟩ = false ∧
    condicionMatrimonioCumplidaArt211 true = true ∧
    puedeRevocarDonacionPorNulidadArt212 true true false = true ∧
    operaCondicionResolutoriaSinSucesionArt213 false = false ∧
    puedeRevocarPorDisolucionPreviaConsumacionArt214 true false = true ∧
    ingresaAPatrimonioPersonalExclusivoArt215 true true = true ∧
    aplicaReglasSeparacionParcialArt216 true = true ∧
    puedeDemandarDisolucionSociedadArt217 true = true ∧
    contratoEntreConyugesPermitidoArt218 .mandato false = true ∧
    acuerdoHaberesOponibleATercerosArt219 true = true ∧
    contribucionFamiliarProporcionalArt220 true = true ∧
    terminaSeparacionConyugalMutuoAcuerdoArt221 true true = true ∧
    constituyeUnionDeHechoValidaArt222 true true ⟨17⟩ ⟨20⟩ = false ∧
    constituyeUnionDeHechoValidaArt222 true true ⟨18⟩ ⟨20⟩ = true ∧
    constituyeUnionDeHechoValidaArt222 true true ⟨19⟩ ⟨20⟩ = true ∧
    constituyeUnionDeHechoValidaArt222 true true ⟨20⟩ ⟨17⟩ = false ∧
    constituyeUnionDeHechoValidaArt222 true true ⟨20⟩ ⟨18⟩ = true ∧
    constituyeUnionDeHechoValidaArt222 true true ⟨20⟩ ⟨19⟩ = true ∧
    presumeUnionHechoEstableArt223 ⟨1⟩ false = false ∧
    presumeUnionHechoEstableArt223 ⟨2⟩ false = true ∧
    presumeUnionHechoEstableArt223 ⟨3⟩ false = true ∧
    regimenEconomicoDistintoUnionValidoArt224 true = true ∧
    subsisteSociedadBienesTrasPatrimonioFamiliarArt225 true = true ∧
    terminaUnionDeHechoArt226 .mutuoConsentimientoInstrumentoOJuez = true := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque02
