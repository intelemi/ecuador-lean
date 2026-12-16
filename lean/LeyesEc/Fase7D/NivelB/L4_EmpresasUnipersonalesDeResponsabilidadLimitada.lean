import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_EmpresasUnipersonalesDeResponsabilidadLimitada

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa)
de la **Ley de Empresas Unipersonales de Responsabilidad Limitada (EURL)**
(R.O. 196, 26-01-2006; última reforma 15-03-2023; 72/72 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Disposición Transitoria Única consta en el corpus como derogada (R.O. 269-S, 15-03-2023)
    y se clasifica como `.no_operativa`.
  - Art. 21 fija capital asignado mínimo equivalente a `10` RBU/SBU y plazo de `6` meses
    para reponer e inscribir aumento bajo sanción de liquidación inmediata.
  - Arts. 47 y 48 fijan cierre anual en `90` días, reserva legal mínima del `10 %` (`1000` bps)
    hasta alcanzar el `50 %` (`5000` bps) del capital empresarial, y protocolización en el
    primer semestre (`6` meses / `90` días desde el acta del primer trimestre).
  - Arts. 62–66 distinguen prescripción ordinaria (`3` años) y por quiebra, fondos indivisos
    y levantamiento del velo por fraude (`5` años).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_EmpresasUnipersonalesDeResponsabilidadLimitada

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (72/72 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-empresas-unipersonales-de-responsabilidad-limitada"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 72
  , fechaVigenciaDesde := 20060126
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "art-6"
  , "art-7"
  , "art-8"
  , "art-9"
  , "art-10"
  , "art-11"
  , "art-12"
  , "art-13"
  , "art-14"
  , "art-15"
  , "art-16"
  , "art-17"
  , "art-18"
  , "art-19"
  , "art-20"
  , "art-21"
  , "art-22"
  , "art-23"
  , "art-24"
  , "art-25"
  , "art-26"
  , "art-27"
  , "art-28"
  , "art-29"
  , "art-30"
  , "art-31"
  , "art-32"
  , "art-33"
  , "art-34"
  , "art-35"
  , "art-36"
  , "art-37"
  , "art-38"
  , "art-39"
  , "art-40"
  , "art-41"
  , "art-42"
  , "art-43"
  , "art-44"
  , "art-45"
  , "art-46"
  , "art-47"
  , "art-48"
  , "art-49"
  , "art-50"
  , "art-51"
  , "art-52"
  , "art-53"
  , "art-54"
  , "art-55"
  , "art-56"
  , "art-57"
  , "art-58"
  , "art-59"
  , "art-60"
  , "art-61"
  , "art-62"
  , "art-63"
  , "art-64"
  , "art-65"
  , "art-66"
  , "art-67"
  , "art-68"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CausalResponsabilidadPersonalArt2 where
  | ninguna
  | disposicionIndebidaBienesOFondos
  | actividadProhibidaOAjenaObjeto
  | aporteNoIngresadoEfectivamente
  | quiebraFraudulenta
  | omisionActuarANombreEURL
  | operacionPreviaSinDeclararFormacion
  | declaracionCapitalSuperiorAlReal
  | otraCausalLegal
  deriving DecidableEq, Repr, BEq

inductive ActividadProhibidaEURLArt16 where
  | actividadOrdinariaPermitida
  | bancaria
  | seguros
  | capitalizacionYAhorro
  | mutualismo
  | cambioMonedaExtranjera
  | intermediacionFinanciera
  | tarjetasCreditoGeneral
  | chequesViajeros
  | financiacionOCompraCartera
  | arrendamientoMercantil
  | fideicomisoMercantil
  | afianzamientoObligacionesAjenas
  | captacionDinerosTerceros
  | reservadaLeyMercadoValoresOSeguros
  deriving DecidableEq, Repr, BEq

inductive ExcepcionAutocontratoArt45 where
  | mutuoODepositoSinInteresesFavorEURL
  | comodatoOGratuitoBeneficioExclusivoEURL
  | prestacionServiciosPersonales
  | otroContratoOnerosoConGerenteOPariente
  deriving DecidableEq, Repr, BEq

inductive CausalDisolucionForzosaArt55 where
  | plazoVencidoOQuiebraOTrasladoExterior
  | conclusionOImposibilidadObjeto
  | perdidaReservasOMasMitadCapital
  | peticionParteInteresada
  | pluralidadSucesoresSinTransformacionArt37
  | otraCausalLegal
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt17IndeterminacionObjeto : FormalisationBoundary :=
  { unidadId := "art-17"
  , conceptoIndeterminado :=
      "Concreción clara y precisa del objeto empresarial frente a enunciación indeterminada"
  , motivoAbstencion :=
      "La suficiencia descriptiva del objeto empresarial único depende del texto concreto de la escritura constitutiva."
  , autoridadInterprete :=
      "Juez de lo Civil en aprobación constitutiva y Registrador Mercantil"
  }

def fronteraArt66EncubrimientoFraude : FormalisationBoundary :=
  { unidadId := "art-66"
  , conceptoIndeterminado :=
      "Utilización fraudulenta o abusiva de la EURL para violar la ley, el orden público o la buena fe"
  , motivoAbstencion :=
      "La acreditación de fraude, abuso o simulación para levantar el velo societario requiere valoración probatoria judicial."
  , autoridadInterprete :=
      "Juez competente en acción civil o penal"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Sección I: Generalidades y Naturaleza Jurídica (Arts. 1 - 7)
def constitucionHabilitadaArt1 (personaNaturalCapazComercio actividadNoProhibida : Bool) : Bool :=
  personaNaturalCapazComercio && actividadNoProhibida

def patrimonioSeparadoOResponsabilidadPersonalArt2
    (causal : CausalResponsabilidadPersonalArt2) : Bool :=
  match causal with
  | .ninguna => true
  | _ => false

def principioExistenciaEURLArt3 (inscritoEnRegistroMercantilDomicilio : Bool) : Bool :=
  inscritoEnRegistroMercantilDomicilio

def aniosPagoGanancialesArt4 : Anios := ⟨1⟩

def propiedadUnipersonalArt4 (unSoloPropietario esSucesionArt37 : Bool) : Bool :=
  unSoloPropietario || esSucesionArt37

def creditoGanancialesConyugeEnPlazoArt4
    (sociedadConyugalDisuelta : Bool) (aniosDesdeDisolucion : Anios) : Bool :=
  sociedadConyugalDisuelta && decide (aniosDesdeDisolucion.valor ≤ aniosPagoGanancialesArt4.valor)

def capacidadConstituirEURLArt5 (esPersonaNatural capazEjercerComercio : Bool) : Bool :=
  esPersonaNatural && capazEjercerComercio

def gradoMaxConsanguinidadArt6 : Nat := 4
def gradoMaxAfinidadArt6 : Nat := 2

def multiplesEURLEsPermitidoArt6 (objetosDistintos denominacionesNoConfunden : Bool) : Bool :=
  objetosDistintos && denominacionesNoConfunden

def contratacionLibreParentescoArt6
    (entreEURLsMismoGerente : Bool)
    (gradoConsanguinidad gradoAfinidad : Nat) (hayParentesco : Bool) : Bool :=
  if entreEURLsMismoGerente then false
  else if !hayParentesco then true
  else decide (gradoConsanguinidad > gradoMaxConsanguinidadArt6 &&
               gradoAfinidad > gradoMaxAfinidadArt6)

def caracterMercantilEURLArt7 (esEURL : Bool) : Bool := esEURL

-- Sección II: Denominación (Arts. 8 - 12)
def denominacionEURLValidaArt8 (incluyeNombreOIniciales incluyeExpresionEURL : Bool) : Bool :=
  incluyeNombreOIniciales && incluyeExpresionEURL

def denominacionInalienableArt9 (enajenadaEnLiquidacion : Bool) : Bool :=
  !enajenadaEnLiquidacion

def denominacionDistintaPermitidaArt10
    (esIgualOSemejante : Bool) (esHomonimoOMismoGerente : Bool) : Bool :=
  !esIgualOSemejante || esHomonimoOMismoGerente

def defensaJudicialDenominacionArt11 (viaJudicial : Bool) : Bool := viaJudicial

def documentoEmpresaSinResponsabilidadPersonalArt12
    (esTituloValorCambiario : Bool)
    (indicaDenominacionDomicilioPlazoCapital : Bool) : Bool :=
  esTituloValorCambiario || indicaDenominacionDomicilioPlazoCapital

-- Sección III: Nacionalidad y Domicilio (Arts. 13 - 14)
def nacionalidadYDomicilioEURLArt13 (constituidaInscritaEcuador domicilioEnCantonNacional : Bool) : Bool :=
  constituidaInscritaEcuador && domicilioEnCantonNacional

def domicilioSucursalAplicableArt14 (administradaPorFactor derivadoDeActosSucursal : Bool) : Bool :=
  administradaPorFactor && derivadoDeActosSucursal

-- Sección IV: Objeto (Arts. 15 - 18)
def maxActividadesObjetoArt15 : Nat := 1

def objetoUnicoEmpresarialArt15 (numActividadesObjeto : Nat) : Bool :=
  decide (numActividadesObjeto == maxActividadesObjetoArt15)

def actividadPermitidaEURLArt16 (act : ActividadProhibidaEURLArt16) : Bool :=
  match act with
  | .actividadOrdinariaPermitida => true
  | _ => false

def clausulaObjetoEficazArt17 (enunciadaClaraYPrecisa actividadPermitida : Bool) : Bool :=
  enunciadaClaraYPrecisa && actividadPermitida

def actoYCaucionEURLValidaArt18
    (relacionadoObjetoOInversionOcasional esCaptacionPublico esCaucionObligacionAjena : Bool) : Bool :=
  relacionadoObjetoOInversionOcasional && !esCaptacionPublico && !esCaucionObligacionAjena

-- Sección V: Plazo (Art. 19)
def mesesInscripcionProrrogaArt19 : Meses := ⟨12⟩

def prorrogaPlazoVigenteArt19
    (escrituraAnteriorAVencimiento inscritaEnRM : Bool)
    (mesesDesdeOtorgamiento : Meses) : Bool :=
  escrituraAnteriorAVencimiento && inscritaEnRM &&
  decide (mesesDesdeOtorgamiento.valor ≤ mesesInscripcionProrrogaArt19.valor)

-- Sección VI: Capital (Arts. 20 - 29)
def capitalAsignadoEnEfectivoArt20 (enMonedaCursoLegal soloEfectivoNumerario : Bool) : Bool :=
  enMonedaCursoLegal && soloEfectivoNumerario

def factorCapitalMinimoSBUArt21 : Nat := 10
def mesesReposicionCapitalArt21 : Meses := ⟨6⟩

def capitalMinimoDiezSBUArt21 (capitalAsignadoCentavos sbuVigenteCentavos : CentavosUSD) : Bool :=
  decide (capitalAsignadoCentavos.valor ≥ sbuVigenteCentavos.valor * factorCapitalMinimoSBUArt21)

def reposicionCapitalEnPlazoArt21 (inscritaEscrituraAumento : Bool) (mesesDesdeDeficit : Meses) : Bool :=
  inscritaEscrituraAumento && decide (mesesDesdeDeficit.valor ≤ mesesReposicionCapitalArt21.valor)

def medioAumentoCapitalValidoArt22 (nuevoAporteDineroOCapitalizacion : Bool) : Bool :=
  nuevoAporteDineroOCapitalizacion

def disminucionCapitalPermitidaArt23
    (capitalResultanteCentavos sbuCentavos activoCentavos pasivoCentavos : CentavosUSD) : Bool :=
  capitalMinimoDiezSBUArt21 capitalResultanteCentavos sbuCentavos &&
  decide (activoCentavos.valor ≥ pasivoCentavos.valor)

def entregaTotalAporteArt24 (aporteIntegroEntregado : Bool) : Bool := aporteIntegroEntregado

def pctEntregaAporteEscrituraBpsArt25 : PuntosBase := ⟨10000⟩

def aporteCienPorCientoEscrituraArt25 (aporteEntregadoCentavos capitalSuscritoCentavos : CentavosUSD) : Bool :=
  decide (aporteEntregadoCentavos.valor ≥ aplicarPuntosBase capitalSuscritoCentavos.valor pctEntregaAporteEscrituraBpsArt25)

def aporteTraslaticioDominioArt26 (aporteEnDineroAFavorEURL : Bool) : Bool := aporteEnDineroAFavorEURL

def entregaPlenoDerechoInscripcionArt27 (inscritoActoConstitutivoRM : Bool) : Bool := inscritoActoConstitutivoRM

def entregaAumentoCapitalValidaArt28 (numerarioOChequeEfectivoODepositoPrevio : Bool) : Bool :=
  numerarioOChequeEfectivoODepositoPrevio

def cuentaIntegracionRequeridaArt29 (esConstitucion tieneCertificadoIntegracion : Bool) : Bool :=
  if esConstitucion then tieneCertificadoIntegracion else true

-- Sección VII: Constitución, Aprobación e Inscripción (Arts. 30 - 37)
def escrituraConstitutivaCompletaArt30
    (nueveRequisitosConyugeSiCasado : Bool) (regimenLaboralObrero : Bool) : Bool :=
  nueveRequisitosConyugeSiCasado && !regimenLaboralObrero

def tramiteAprobacionJudicialArt31 (sorteoJuezCivil extractoPublicadoUnaVez agregadaFoja : Bool) : Bool :=
  sorteoJuezCivil && extractoPublicadoUnaVez && agregadaFoja

def plazoOposicionDiasArt32 : Dias := ⟨20⟩

def oposicionEnPlazoTramiteArt32
    (diasDesdePublicacion : Dias) (fundamentada acreedorPagado : Bool) : Bool :=
  fundamentada && !acreedorPagado &&
  decide (diasDesdePublicacion.valor ≤ plazoOposicionDiasArt32.valor)

def aprobacionEInscripcionRMArt33
    (sinOposicionODesechada inscritaCantonPrincipalYSucursales : Bool) : Bool :=
  sinOposicionODesechada && inscritaCantonPrincipalYSucursales

def devolucionAporteOposicionFundadaArt34 (sentenciaEstimaOposicion : Bool) : Bool :=
  sentenciaEstimaOposicion

def terminoApelacionCorteDiasArt35 : Dias := ⟨10⟩

def resolucionApelacionEnTerminoArt35 (diasResolucionCorte : Dias) : Bool :=
  decide (diasResolucionCorte.valor ≤ terminoApelacionCorteDiasArt35.valor)

def reformaYTransformacionPermitidaArt36
    (esTransformacionSociedad esSucesionArt37 porEscrituraYTramiteArt31_35 : Bool) : Bool :=
  if esTransformacionSociedad then esSucesionArt37 else porEscrituraYTramiteArt31_35

def plazoTransformacionSucesoresDiasArt37 : Dias := ⟨90⟩

def sucesionEURLValidaArt37
    (unicoSucesorConPrefijo : Bool) (variosTransformanOCedenEnPlazo : Bool)
    (diasDesdeMuerte : Dias) : Bool :=
  unicoSucesorConPrefijo ||
  (variosTransformanOCedenEnPlazo && decide (diasDesdeMuerte.valor ≤ plazoTransformacionSucesoresDiasArt37.valor))

-- Sección VIII: Administración y Representación Legal (Arts. 38 - 45)
def vigenciaCertificacionDiasArt38 : Dias := ⟨90⟩

def certificacionPersoneriaVigenteArt38 (diasDesdeExpedicion : Dias) (copiaOCertificadoRM : Bool) : Bool :=
  copiaOCertificadoRM && decide (diasDesdeExpedicion.valor ≤ vigenciaCertificacionDiasArt38.valor)

def actoRepresentanteEnObjetoArt39 (directamenteRelacionadoObjetoArt18 : Bool) : Bool :=
  directamenteRelacionadoObjetoArt18

def poderGeneralValidoArt40 (escrituraPublica inscritaRMPrincipalYSucursales : Bool) : Bool :=
  escrituraPublica && inscritaRMPrincipalYSucursales

def poderEspecialValidoArt41 (otorgadoPorGerentePropietario : Bool) : Bool :=
  otorgadoPorGerentePropietario

def libreDeCompetenciaProhibidaArt42 (realizaMismaActividadEmpresa : Bool) : Bool :=
  !realizaMismaActividadEmpresa

def caucionPropiaPorDeudaEURLValidaArt43 (caucionGerenteApoderadoConyugeOAscDesc : Bool) : Bool :=
  !caucionGerenteApoderadoConyugeOAscDesc

def gradoPresuncionAutocontratoArt44 : Nat := 2

def autocontratacionPermitidaArt44
    (conConyuge : Bool) (gradoConsanguinidad : Nat) (conParienteConsanguineo : Bool) : Bool :=
  !conConyuge && !(conParienteConsanguineo && decide (gradoConsanguinidad ≤ gradoPresuncionAutocontratoArt44))

def excepcionAutocontratoValidaArt45 (ex : ExcepcionAutocontratoArt45) : Bool :=
  match ex with
  | .otroContratoOnerosoConGerenteOPariente => false
  | _ => true

-- Sección IX: Contabilidad y Resultados (Arts. 46 - 53)
def contabilidadConformeLeyArt46 (cumpleLeyYReglamentos : Bool) : Bool := cumpleLeyYReglamentos

def diasCierreAnualArt47 : Dias := ⟨90⟩
def pctMinReservaLegalBpsArt47 : PuntosBase := ⟨1000⟩
def topeReservaLegalCapitalBpsArt47 : PuntosBase := ⟨5000⟩

def cierreAnualEnPlazoYReservaArt47
    (diasTrasEjercicio : Dias)
    (asignacionReservaCentavos utilidadesCentavos reservaAcumuladaCentavos capitalCentavos : CentavosUSD) : Bool :=
  decide (diasTrasEjercicio.valor ≤ diasCierreAnualArt47.valor) &&
  (decide (reservaAcumuladaCentavos.valor ≥ aplicarPuntosBase capitalCentavos.valor topeReservaLegalCapitalBpsArt47) ||
   decide (asignacionReservaCentavos.valor ≥ aplicarPuntosBase utilidadesCentavos.valor pctMinReservaLegalBpsArt47))

def diasProtocolizacionActaArt48 : Dias := ⟨90⟩
def mesLimitePrimerSemestreArt48 : Meses := ⟨6⟩

def protocolizacionEstadosFinancierosEnPlazoArt48
    (firmadaGerenteYContador : Bool) (diasDesdeActa : Dias) (mesProtocolizacion : Meses) : Bool :=
  firmadaGerenteYContador &&
  decide (diasDesdeActa.valor ≤ diasProtocolizacionActaArt48.valor) &&
  decide (mesProtocolizacion.valor ≤ mesLimitePrimerSemestreArt48.valor)

def retiroUtilidadesPermitidoArt49 (perdidasAnterioresAmortizadas : Bool) : Bool :=
  perdidasAnterioresAmortizadas

def amortizacionPerdidasValidaArt50 (conReservasUtilidadesOAporteFondoPerdido : Bool) : Bool :=
  conReservasUtilidadesOAporteFondoPerdido

def responsabilidadHastaCulpaLeveArt51 (actuoConCulpaLeveOMayor : Bool) : Bool :=
  actuoConCulpaLeveOMayor

def accionAcreedorPersonalArt52
    (sobreBienesEmpresa embargoUtilidadesRetiradas gerentePagoCreditoYCostas : Bool) : Bool :=
  !sobreBienesEmpresa && embargoUtilidadesRetiradas && !gerentePagoCreditoYCostas

def extensionQuiebraFraudulentaArt53 (quiebraDeclaradaFraudulenta : Bool) : Bool :=
  quiebraDeclaradaFraudulenta

-- Sección X: Disolución y Liquidación (Arts. 54 - 61)
def disolucionVoluntariaValidaArt54 (escrituraPublica tramitadaSegunLey : Bool) : Bool :=
  escrituraPublica && tramitadaSegunLey

def umbralPerdidaCapitalBpsArt55 : PuntosBase := ⟨5000⟩

def causalDisolucionForzosaArt55
    (causal : CausalDisolucionForzosaArt55)
    (perdidaCapitalCentavos capitalAsignadoCentavos : CentavosUSD)
    (subsanadaAntesDeConcluir : Bool) : Bool :=
  match causal with
  | .perdidaReservasOMasMitadCapital =>
      !subsanadaAntesDeConcluir &&
      decide (perdidaCapitalCentavos.valor > aplicarPuntosBase capitalAsignadoCentavos.valor umbralPerdidaCapitalBpsArt55)
  | _ => true

def decretoDisolucionYNombLiquidadorArt56 (porJuezCivil inscritoEnRM : Bool) : Bool :=
  porJuezCivil && inscritoEnRM

def apelacionDisolucionEjecutoriaArt57 (falloCorteSuperior : Bool) : Bool := falloCorteSuperior

def terminoPublicacionDisolucionDiasArt58 : Dias := ⟨8⟩

def publicacionDisolucionEnTerminoArt58
    (anotadaMargenRM : Bool) (diasDesdeDecreto : Dias) : Bool :=
  anotadaMargenRM && decide (diasDesdeDecreto.valor ≤ terminoPublicacionDisolucionDiasArt58.valor)

def creditosPlazoVencidoArt59 (disolucionInscritaRM : Bool) : Bool := disolucionInscritaRM

def regimenLiquidacionValidoArt60
    (agregaEnLiquidacion liquidadorInscrito notificaAdminTributaria : Bool) : Bool :=
  agregaEnLiquidacion && liquidadorInscrito && notificaAdminTributaria

def cancelacionInscripcionLiquidadaArt61 (pasivoSatisfecho operacionesTerminadas : Bool) : Bool :=
  pasivoSatisfecho && operacionesTerminadas

-- Sección XI: Prescripción y Tributario (Arts. 62 - 67)
def aniosPrescripcionOrdinariaArt62 : Anios := ⟨3⟩

def prescripcionResponsabilidad3AniosArt62
    (aniosDesdeInscripcionRM : Anios) (esCasoArt66 : Bool) : Bool :=
  !esCasoArt66 && decide (aniosDesdeInscripcionRM.valor ≥ aniosPrescripcionOrdinariaArt62.valor)

def aniosPrescripcionQuiebraArt63 : Anios := ⟨5⟩

def prescripcionQuiebra5AniosArt63 (aniosDesdeInscripcionAutoQuiebra : Anios) : Bool :=
  decide (aniosDesdeInscripcionAutoQuiebra.valor ≥ aniosPrescripcionQuiebraArt63.valor)

def aniosPrescripcionFondosIndivisosArt64 : Anios := ⟨5⟩

def prescripcionFondosIndivisos5AniosArt64 (aniosDesdeUltimoAviso : Anios) : Bool :=
  decide (aniosDesdeUltimoAviso.valor ≥ aniosPrescripcionFondosIndivisosArt64.valor)

def derechoSubrogacionLiquidadorArt65 (montoReclamadoCentavos pagadoPorLiquidadorCentavos : CentavosUSD) : Bool :=
  decide (montoReclamadoCentavos.valor ≤ pagadoPorLiquidadorCentavos.valor)

def aniosPrescripcionFraudeArt66 : Anios := ⟨5⟩

def levantamientoVeloYPrescripcionArt66
    (encubrimientoOFraude : Bool) (aniosDesdeHechoOLiquidacion : Anios) : Bool :=
  encubrimientoOFraude && decide (aniosDesdeHechoOLiquidacion.valor < aniosPrescripcionFraudeArt66.valor)

def tratamientoTributarioUtilidadesArt67 (equiparadoACompaniaAnonimaYDividendos : Bool) : Bool :=
  equiparadoACompaniaAnonimaYDividendos

-- Sección XII: Reformas a Ley de Compañías (Art. 68) y Disposiciones
def minSociosCompaniaArt68 : Nat := 2
def pctMinCapitalPagadoCABpsArt68 : PuntosBase := ⟨2500⟩
def plazoReposicionSociosDiasArt68 : Dias := ⟨180⟩
def terminoInscripcionLiquidacionCiaDiasArt68 : Dias := ⟨8⟩

def reformaCompaniasCapitalMinimoArt68
    (numSocios : Nat) (esSectorPublico : Bool)
    (capitalPagadoCentavos capitalSuscritoCentavos : CentavosUSD) : Bool :=
  (esSectorPublico || decide (numSocios ≥ minSociosCompaniaArt68)) &&
  decide (capitalPagadoCentavos.valor ≥ aplicarPuntosBase capitalSuscritoCentavos.valor pctMinCapitalPagadoCABpsArt68)

def disolucionCompaniaMinimoSociosArt68
    (diasSinMinimoSocios diasDesdeNotificacionSupercias : Dias) : Bool :=
  decide (diasSinMinimoSocios.valor > plazoReposicionSociosDiasArt68.valor) &&
  decide (diasDesdeNotificacionSupercias.valor ≤ terminoInscripcionLiquidacionCiaDiasArt68.valor)

def afiliacionGremialPermitidaDG1 (esEURL : Bool) : Bool := esEURL

def exoneracionTributariaActosEURLDG2 (esConstitucionReformaOTransformacionEURL : Bool) : Bool :=
  esConstitucionReformaOTransformacionEURL

def fechaPublicacionRO : Nat := 20060126
def leyVigenteDesdeRO (publicadaEnRO : Bool) (fecha : FechaCalendario) : Bool :=
  publicadaEnRO && decide (fechaAEntero fecha ≥ fechaPublicacionRO)

-- ============================================================================
-- 5. Clasificación exhaustiva 72/72
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Habilitación de persona natural capaz para desarrollar actividad lícita vía EURL con responsabilidad limitada al capital."
    , funcionesAsociadas := ["constitucionHabilitadaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_derrotable
    , resumen := "Separación patrimonial de la EURL derrotada por 8 causales de responsabilidad personal del gerente-propietario."
    , funcionesAsociadas := ["patrimonioSeparadoOResponsabilidadPersonalArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Principio de existencia desde inscripción en el Registro Mercantil con efectos de matrícula de comercio."
    , funcionesAsociadas := ["principioExistenciaEURLArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_derrotable
    , resumen := "Unipersonalidad (salvo sucesión Art. 37) y crédito por gananciales pagadero en 1 año tras disolución conyugal."
    , funcionesAsociadas := ["aniosPagoGanancialesArt4", "propiedadUnipersonalArt4", "creditoGanancialesConyugeEnPlazoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Incapacidad de personas jurídicas y personas naturales inhábiles para constituir EURL."
    , funcionesAsociadas := ["capacidadConstituirEURLArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Pluralidad de EURL con objeto distinto y prohibición de contratar entre sí o hasta 4to consanguinidad / 2do afinidad."
    , funcionesAsociadas := ["gradoMaxConsanguinidadArt6", "gradoMaxAfinidadArt6", "multiplesEURLEsPermitidoArt6", "contratacionLibreParentescoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Carácter siempre mercantil de la EURL y calidad de comerciante del gerente-propietario."
    , funcionesAsociadas := ["caracterMercantilEURLArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Composición obligatoria de la denominación específica con nombre/iniciales y expresión E.U.R.L."
    , funcionesAsociadas := ["denominacionEURLValidaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Propiedad exclusiva e inalienable de la denominación de la EURL aún en liquidación."
    , funcionesAsociadas := ["denominacionInalienableArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de denominación igual o semejante a preexistente, salvo homónimos o mismo gerente-propietario."
    , funcionesAsociadas := ["denominacionDistintaPermitidaArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Protección y defensa exclusivamente judicial de la denominación de la EURL."
    , funcionesAsociadas := ["defensaJudicialDenominacionArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_derrotable
    , resumen := "Menciones obligatorias en documentos (salvo títulos cambiarios) bajo responsabilidad personal."
    , funcionesAsociadas := ["documentoEmpresaSinResponsabilidadPersonalArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Nacionalidad ecuatoriana y domicilio principal en cantón del territorio nacional."
    , funcionesAsociadas := ["nacionalidadYDomicilioEURLArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Domicilio principal único y domicilio especial de sucursal administrada por factor."
    , funcionesAsociadas := ["domicilioSucursalAplicableArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Exclusividad de una sola actividad empresarial en el objeto de la EURL."
    , funcionesAsociadas := ["maxActividadesObjetoArt15", "objetoUnicoEmpresarialArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Catálogo de 14 actividades financieras, aseguradoras y fiduciarias prohibidas a la EURL."
    , funcionesAsociadas := ["actividadPermitidaEURLArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_mixta
    , resumen := "Concreción clara del objeto e ineficacia de enunciaciones indeterminadas o prohibidas."
    , funcionesAsociadas := ["clausulaObjetoEficazArt17", "fronteraArt17IndeterminacionObjeto"] }
  , { unidadId := "art-18"
    , categoria := .regla_derrotable
    , resumen := "Capacidad contractual vinculada al objeto, prohibición de captación pública y nulidad de cauciones ajenas."
    , funcionesAsociadas := ["actoYCaucionEURLValidaArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_derrotable
    , resumen := "Plazo determinado expreso y prórroga inscrita en RM dentro de 12 meses de otorgada la escritura."
    , funcionesAsociadas := ["mesesInscripcionProrrogaArt19", "prorrogaPlazoVigenteArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Capital asignado en moneda de curso legal integrado exclusivamente mediante efectivo o numerario."
    , funcionesAsociadas := ["capitalAsignadoEnEfectivoArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Capital asignado mínimo de 10 RBU/SBU y reposición en 6 meses bajo pena de liquidación."
    , funcionesAsociadas := ["factorCapitalMinimoSBUArt21", "mesesReposicionCapitalArt21", "capitalMinimoDiezSBUArt21", "reposicionCapitalEnPlazoArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Medios permitidos de aumento de capital: nuevo aporte dinerario o capitalización de reservas/utilidades."
    , funcionesAsociadas := ["medioAumentoCapitalValidoArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Prohibición de disminuir capital bajo el mínimo legal o cuando determine activo inferior al pasivo."
    , funcionesAsociadas := ["disminucionCapitalPermitidaArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Obligación de entrega total del aporte dinerario constitutivo."
    , funcionesAsociadas := ["entregaTotalAporteArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Entrega o disponibilidad del 100 % del aporte al otorgarse la escritura constitutiva o de aumento."
    , funcionesAsociadas := ["pctEntregaAporteEscrituraBpsArt25", "aporteCienPorCientoEscrituraArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Efecto traslaticio de dominio de todo aporte dinerario a favor de la EURL."
    , funcionesAsociadas := ["aporteTraslaticioDominioArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Operación de pleno derecho de la entrega del aporte al inscribirse la constitución en el RM."
    , funcionesAsociadas := ["entregaPlenoDerechoInscripcionArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Forma de entrega del aporte dinerario en aumentos de capital antes de la escritura."
    , funcionesAsociadas := ["entregaAumentoCapitalValidaArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_derrotable
    , resumen := "Cuenta de Integración de Capital obligatoria en constitución y no exigida en aumentos."
    , funcionesAsociadas := ["cuentaIntegracionRequeridaArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Contenido de escritura constitutiva, consentimiento conyugal y exclusión de régimen laboral."
    , funcionesAsociadas := ["escrituraConstitutivaCompletaArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Trámite ante Juez de lo Civil, sorteo, publicación única de extracto y agregación al expediente."
    , funcionesAsociadas := ["tramiteAprobacionJudicialArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_derrotable
    , resumen := "Plazo de 20 días para oposición fundamentada de acreedores o perjudicados y terminación ipso-facto por pago."
    , funcionesAsociadas := ["plazoOposicionDiasArt32", "oposicionEnPlazoTramiteArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Aprobación judicial e inscripción en el Registro Mercantil del domicilio principal y sucursales."
    , funcionesAsociadas := ["aprobacionEInscripcionRMArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Denegación de aprobación y devolución del aporte bancario cuando la oposición sea fundada."
    , funcionesAsociadas := ["devolucionAporteOposicionFundadaArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Apelación ante Corte Superior resuelta por méritos en término improrrogable de 10 días."
    , funcionesAsociadas := ["terminoApelacionCorteDiasArt35", "resolucionApelacionEnTerminoArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_derrotable
    , resumen := "Sometimiento de reformas al trámite Arts. 31–35 y prohibición de transformación societaria salvo Art. 37."
    , funcionesAsociadas := ["reformaYTransformacionPermitidaArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Sucesión por muerte: prefijo sucesor de para único heredero o transformación/cesión en 90 días para varios."
    , funcionesAsociadas := ["plazoTransformacionSucesoresDiasArt37", "sucesionEURLValidaArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Administración y representación legal por gerente-propietario con certificación actualizada ≤ 90 días."
    , funcionesAsociadas := ["vigenciaCertificacionDiasArt38", "certificacionPersoneriaVigenteArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Extensión ilimitada de la representación dentro del objeto y responsabilidad personal fuera de él."
    , funcionesAsociadas := ["actoRepresentanteEnObjetoArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Designación de apoderados generales por escritura pública inscrita en RM principal y sucursales."
    , funcionesAsociadas := ["poderGeneralValidoArt40"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Delegación mediante poder especial sin las formalidades registrales del Art. 40."
    , funcionesAsociadas := ["poderEspecialValidoArt41"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "Prohibición de competencia del gerente-propietario y apoderados en la actividad del objeto."
    , funcionesAsociadas := ["libreDeCompetenciaProhibidaArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Nulidad de cauciones personales o fideicomisos de garantía de administradores y familiares por deudas EURL."
    , funcionesAsociadas := ["caucionPropiaPorDeudaEURLValidaArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Prohibición de autocontratación directa o con cónyuge o parientes hasta 2do grado de consanguinidad."
    , funcionesAsociadas := ["gradoPresuncionAutocontratoArt44", "autocontratacionPermitidaArt44"] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Excepciones permitidas: mutuo/depósito sin intereses, comodato gratuito exclusivo y servicios personales."
    , funcionesAsociadas := ["excepcionAutocontratoValidaArt45"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Deber de llevar contabilidad conforme a la ley y reglamentos aplicables."
    , funcionesAsociadas := ["contabilidadConformeLeyArt46"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Cierre anual en 90 días y fondo de reserva legal del 10 % de utilidades hasta el 50 % del capital."
    , funcionesAsociadas := ["diasCierreAnualArt47", "pctMinReservaLegalBpsArt47", "topeReservaLegalCapitalBpsArt47", "cierreAnualEnPlazoYReservaArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Acta anual y protocolización notarial dentro de 90 días / primer semestre bajo responsabilidad solidaria."
    , funcionesAsociadas := ["diasProtocolizacionActaArt48", "mesLimitePrimerSemestreArt48", "protocolizacionEstadosFinancierosEnPlazoArt48"] }
  , { unidadId := "art-49"
    , categoria := .regla_determinista
    , resumen := "Prohibición de retirar utilidades sin previa amortización o compensación total de pérdidas."
    , funcionesAsociadas := ["retiroUtilidadesPermitidoArt49"] }
  , { unidadId := "art-50"
    , categoria := .regla_determinista
    , resumen := "Fuentes admitidas para amortización o compensación de pérdidas acumuladas."
    , funcionesAsociadas := ["amortizacionPerdidasValidaArt50"] }
  , { unidadId := "art-51"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad personal y solidaria de gerentes-propietarios y apoderados hasta por culpa leve."
    , funcionesAsociadas := ["responsabilidadHastaCulpaLeveArt51"] }
  , { unidadId := "art-52"
    , categoria := .regla_derrotable
    , resumen := "Inembargabilidad de bienes de la EURL por acreedores personales, embargo de utilidades y pago impeditivo."
    , funcionesAsociadas := ["accionAcreedorPersonalArt52"] }
  , { unidadId := "art-53"
    , categoria := .regla_derrotable
    , resumen := "Independencia concursal del gerente-propietario, derrotada por quiebra declarada fraudulenta."
    , funcionesAsociadas := ["extensionQuiebraFraudulentaArt53"] }
  , { unidadId := "art-54"
    , categoria := .regla_determinista
    , resumen := "Disolución voluntaria de la EURL por escritura pública sometida al trámite legal."
    , funcionesAsociadas := ["disolucionVoluntariaValidaArt54"] }
  , { unidadId := "art-55"
    , categoria := .regla_derrotable
    , resumen := "Causales de disolución forzosa incluida pérdida > 50 % del capital asignado salvo absorción previa."
    , funcionesAsociadas := ["umbralPerdidaCapitalBpsArt55", "causalDisolucionForzosaArt55"] }
  , { unidadId := "art-56"
    , categoria := .regla_determinista
    , resumen := "Decreto judicial de disolución y liquidación, nombramiento de liquidador e inscripción registral."
    , funcionesAsociadas := ["decretoDisolucionYNombLiquidadorArt56"] }
  , { unidadId := "art-57"
    , categoria := .regla_determinista
    , resumen := "Recurso de apelación contra sentencia de disolución ante Corte Superior con fallo ejecutoriado."
    , funcionesAsociadas := ["apelacionDisolucionEjecutoriaArt57"] }
  , { unidadId := "art-58"
    , categoria := .regla_determinista
    , resumen := "Marginación registral y publicación única de disolución forzosa en término de 8 días."
    , funcionesAsociadas := ["terminoPublicacionDisolucionDiasArt58", "publicacionDisolucionEnTerminoArt58"] }
  , { unidadId := "art-59"
    , categoria := .regla_determinista
    , resumen := "Exigibilidad inmediata (plazo vencido) de todos los créditos contra la EURL al inscribir disolución."
    , funcionesAsociadas := ["creditosPlazoVencidoArt59"] }
  , { unidadId := "art-60"
    , categoria := .regla_determinista
    , resumen := "Régimen de liquidación, personería subsistente, denominación en liquidación y aviso tributario."
    , funcionesAsociadas := ["regimenLiquidacionValidoArt60"] }
  , { unidadId := "art-61"
    , categoria := .regla_determinista
    , resumen := "Cancelación de la inscripción en el Registro Mercantil tras satisfacer pasivo y concluir liquidación."
    , funcionesAsociadas := ["cancelacionInscripcionLiquidadaArt61"] }
  , { unidadId := "art-62"
    , categoria := .regla_derrotable
    , resumen := "Prescripción ordinaria de 3 años de la responsabilidad del gerente-propietario salvo Art. 66."
    , funcionesAsociadas := ["aniosPrescripcionOrdinariaArt62", "prescripcionResponsabilidad3AniosArt62"] }
  , { unidadId := "art-63"
    , categoria := .regla_determinista
    , resumen := "Prescripción especial de 5 años en disolución por quiebra desde inscripción del auto."
    , funcionesAsociadas := ["aniosPrescripcionQuiebraArt63", "prescripcionQuiebra5AniosArt63"] }
  , { unidadId := "art-64"
    , categoria := .regla_determinista
    , resumen := "Acción contra fondos indivisos en liquidación con prescripción de 5 años desde último aviso."
    , funcionesAsociadas := ["aniosPrescripcionFondosIndivisosArt64", "prescripcionFondosIndivisos5AniosArt64"] }
  , { unidadId := "art-65"
    , categoria := .regla_determinista
    , resumen := "Límite de subrogación del liquidador que paga deudas sociales con dinero propio."
    , funcionesAsociadas := ["derechoSubrogacionLiquidadorArt65"] }
  , { unidadId := "art-66"
    , categoria := .regla_mixta
    , resumen := "Responsabilidad personal solidaria por fraude o abuso y prescripción de acción civil en 5 años."
    , funcionesAsociadas := ["aniosPrescripcionFraudeArt66", "levantamientoVeloYPrescripcionArt66", "fronteraArt66EncubrimientoFraude"] }
  , { unidadId := "art-67"
    , categoria := .regla_determinista
    , resumen := "Equiparación tributaria de utilidades y retiros de EURL a compañías anónimas y dividendos."
    , funcionesAsociadas := ["tratamientoTributarioUtilidadesArt67"] }
  , { unidadId := "art-68"
    , categoria := .regla_derrotable
    , resumen := "Reformas a Ley de Compañías: mínimo 2 socios, 25 % capital pagado, 6 meses/180 días y 8 días inscripción."
    , funcionesAsociadas := ["reformaCompaniasCapitalMinimoArt68", "disolucionCompaniaMinimoSociosArt68"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Facultad de afiliación gremial o cameral de las EURL según su rama de actividad."
    , funcionesAsociadas := ["afiliacionGremialPermitidaDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Exoneración de todo impuesto fiscal, provincial, municipal o especial en actos constitutivos y reformas EURL."
    , funcionesAsociadas := ["exoneracionTributariaActosEURLDG2"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .no_operativa
    , resumen := "Disposición transitoria única derogada por R.O. 269-S de 15-03-2023."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de la publicación en el Registro Oficial (26-01-2006)."
    , funcionesAsociadas := ["fechaPublicacionRO", "leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_art5_persona_juridica_no_puede_constituir :
    ∀ (capaz : Bool),
      capacidadConstituirEURLArt5 false capaz = false := by
  intro capaz
  rfl

theorem thm_art15_objeto_unico :
    ∀ (n : Nat),
      objetoUnicoEmpresarialArt15 n = true → n = 1 := by
  intro n h
  unfold objetoUnicoEmpresarialArt15 maxActividadesObjetoArt15 at h
  simp only [decide_eq_true_eq, beq_iff_eq] at h
  exact h

theorem thm_art16_actividades_prohibidas_excluidas :
    ∀ (act : ActividadProhibidaEURLArt16),
      act ≠ .actividadOrdinariaPermitida →
      actividadPermitidaEURLArt16 act = false := by
  intro act hne
  cases act <;> first | exact False.elim (hne rfl) | rfl

theorem thm_art43_caucion_personal_prohibida_siempre_nula :
    caucionPropiaPorDeudaEURLValidaArt43 true = false := by
  rfl

theorem thm_art62_caso_art66_no_prescribe_en_3_anios :
    ∀ (a : Anios),
      prescripcionResponsabilidad3AniosArt62 a true = false := by
  intro a
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Sección I - V (fronteras 1 año, 4 consanguinidad / 2 afinidad, 1 actividad, 12 meses)
    constitucionHabilitadaArt1 true true = true ∧
    patrimonioSeparadoOResponsabilidadPersonalArt2 .ninguna = true ∧
    principioExistenciaEURLArt3 true = true ∧
    propiedadUnipersonalArt4 true false = true ∧
    creditoGanancialesConyugeEnPlazoArt4 true ⟨0⟩ = true ∧
    creditoGanancialesConyugeEnPlazoArt4 true ⟨1⟩ = true ∧
    creditoGanancialesConyugeEnPlazoArt4 true ⟨2⟩ = false ∧
    capacidadConstituirEURLArt5 true true = true ∧
    multiplesEURLEsPermitidoArt6 true true = true ∧
    contratacionLibreParentescoArt6 false 4 3 true = false ∧
    contratacionLibreParentescoArt6 false 5 2 true = false ∧
    contratacionLibreParentescoArt6 false 5 3 true = true ∧
    caracterMercantilEURLArt7 true = true ∧
    denominacionEURLValidaArt8 true true = true ∧
    denominacionInalienableArt9 false = true ∧
    denominacionDistintaPermitidaArt10 false false = true ∧
    defensaJudicialDenominacionArt11 true = true ∧
    documentoEmpresaSinResponsabilidadPersonalArt12 false true = true ∧
    nacionalidadYDomicilioEURLArt13 true true = true ∧
    domicilioSucursalAplicableArt14 true true = true ∧
    objetoUnicoEmpresarialArt15 0 = false ∧
    objetoUnicoEmpresarialArt15 1 = true ∧
    objetoUnicoEmpresarialArt15 2 = false ∧
    actividadPermitidaEURLArt16 .actividadOrdinariaPermitida = true ∧
    clausulaObjetoEficazArt17 true true = true ∧
    actoYCaucionEURLValidaArt18 true false false = true ∧
    prorrogaPlazoVigenteArt19 true true ⟨11⟩ = true ∧
    prorrogaPlazoVigenteArt19 true true ⟨12⟩ = true ∧
    prorrogaPlazoVigenteArt19 true true ⟨13⟩ = false := by
  decide

example :
    -- Sección VI - VIII (fronteras 10 SBU, 6 meses, 10000 bps, 20 días, 10 días, 90 días, 2 grado)
    capitalAsignadoEnEfectivoArt20 true true = true ∧
    capitalMinimoDiezSBUArt21 ⟨459999⟩ ⟨46000⟩ = false ∧
    capitalMinimoDiezSBUArt21 ⟨460000⟩ ⟨46000⟩ = true ∧
    capitalMinimoDiezSBUArt21 ⟨460001⟩ ⟨46000⟩ = true ∧
    reposicionCapitalEnPlazoArt21 true ⟨5⟩ = true ∧
    reposicionCapitalEnPlazoArt21 true ⟨6⟩ = true ∧
    reposicionCapitalEnPlazoArt21 true ⟨7⟩ = false ∧
    medioAumentoCapitalValidoArt22 true = true ∧
    disminucionCapitalPermitidaArt23 ⟨460000⟩ ⟨46000⟩ ⟨100⟩ ⟨100⟩ = true ∧
    entregaTotalAporteArt24 true = true ∧
    aporteCienPorCientoEscrituraArt25 ⟨9999⟩ ⟨10000⟩ = false ∧
    aporteCienPorCientoEscrituraArt25 ⟨10000⟩ ⟨10000⟩ = true ∧
    aporteTraslaticioDominioArt26 true = true ∧
    entregaPlenoDerechoInscripcionArt27 true = true ∧
    entregaAumentoCapitalValidaArt28 true = true ∧
    cuentaIntegracionRequeridaArt29 true true = true ∧
    escrituraConstitutivaCompletaArt30 true false = true ∧
    tramiteAprobacionJudicialArt31 true true true = true ∧
    oposicionEnPlazoTramiteArt32 ⟨19⟩ true false = true ∧
    oposicionEnPlazoTramiteArt32 ⟨20⟩ true false = true ∧
    oposicionEnPlazoTramiteArt32 ⟨21⟩ true false = false ∧
    aprobacionEInscripcionRMArt33 true true = true ∧
    devolucionAporteOposicionFundadaArt34 true = true ∧
    resolucionApelacionEnTerminoArt35 ⟨9⟩ = true ∧
    resolucionApelacionEnTerminoArt35 ⟨10⟩ = true ∧
    resolucionApelacionEnTerminoArt35 ⟨11⟩ = false ∧
    reformaYTransformacionPermitidaArt36 false false true = true ∧
    sucesionEURLValidaArt37 false true ⟨89⟩ = true ∧
    sucesionEURLValidaArt37 false true ⟨90⟩ = true ∧
    sucesionEURLValidaArt37 false true ⟨91⟩ = false ∧
    certificacionPersoneriaVigenteArt38 ⟨89⟩ true = true ∧
    certificacionPersoneriaVigenteArt38 ⟨90⟩ true = true ∧
    certificacionPersoneriaVigenteArt38 ⟨91⟩ true = false ∧
    actoRepresentanteEnObjetoArt39 true = true ∧
    poderGeneralValidoArt40 true true = true ∧
    poderEspecialValidoArt41 true = true ∧
    libreDeCompetenciaProhibidaArt42 false = true ∧
    caucionPropiaPorDeudaEURLValidaArt43 false = true ∧
    autocontratacionPermitidaArt44 false 1 true = false ∧
    autocontratacionPermitidaArt44 false 2 true = false ∧
    autocontratacionPermitidaArt44 false 3 true = true ∧
    excepcionAutocontratoValidaArt45 .mutuoODepositoSinInteresesFavorEURL = true := by
  decide

example :
    -- Sección IX - XII y Disposiciones (fronteras 90d, 1000/5000 bps, 6m, 8d, 3/5 años, 2 socios, 2500 bps, 180d, 20060126)
    contabilidadConformeLeyArt46 true = true ∧
    cierreAnualEnPlazoYReservaArt47 ⟨89⟩ ⟨1000⟩ ⟨10000⟩ ⟨0⟩ ⟨10000⟩ = true ∧
    cierreAnualEnPlazoYReservaArt47 ⟨90⟩ ⟨1000⟩ ⟨10000⟩ ⟨0⟩ ⟨10000⟩ = true ∧
    cierreAnualEnPlazoYReservaArt47 ⟨91⟩ ⟨1000⟩ ⟨10000⟩ ⟨0⟩ ⟨10000⟩ = false ∧
    cierreAnualEnPlazoYReservaArt47 ⟨90⟩ ⟨999⟩ ⟨10000⟩ ⟨4999⟩ ⟨10000⟩ = false ∧
    cierreAnualEnPlazoYReservaArt47 ⟨90⟩ ⟨0⟩ ⟨10000⟩ ⟨5000⟩ ⟨10000⟩ = true ∧
    protocolizacionEstadosFinancierosEnPlazoArt48 true ⟨89⟩ ⟨6⟩ = true ∧
    protocolizacionEstadosFinancierosEnPlazoArt48 true ⟨90⟩ ⟨6⟩ = true ∧
    protocolizacionEstadosFinancierosEnPlazoArt48 true ⟨91⟩ ⟨6⟩ = false ∧
    protocolizacionEstadosFinancierosEnPlazoArt48 true ⟨90⟩ ⟨5⟩ = true ∧
    protocolizacionEstadosFinancierosEnPlazoArt48 true ⟨90⟩ ⟨7⟩ = false ∧
    retiroUtilidadesPermitidoArt49 true = true ∧
    amortizacionPerdidasValidaArt50 true = true ∧
    responsabilidadHastaCulpaLeveArt51 true = true ∧
    accionAcreedorPersonalArt52 false true false = true ∧
    extensionQuiebraFraudulentaArt53 true = true ∧
    disolucionVoluntariaValidaArt54 true true = true ∧
    causalDisolucionForzosaArt55 .perdidaReservasOMasMitadCapital ⟨5000⟩ ⟨10000⟩ false = false ∧
    causalDisolucionForzosaArt55 .perdidaReservasOMasMitadCapital ⟨5001⟩ ⟨10000⟩ false = true ∧
    decretoDisolucionYNombLiquidadorArt56 true true = true ∧
    apelacionDisolucionEjecutoriaArt57 true = true ∧
    publicacionDisolucionEnTerminoArt58 true ⟨7⟩ = true ∧
    publicacionDisolucionEnTerminoArt58 true ⟨8⟩ = true ∧
    publicacionDisolucionEnTerminoArt58 true ⟨9⟩ = false ∧
    creditosPlazoVencidoArt59 true = true ∧
    regimenLiquidacionValidoArt60 true true true = true ∧
    cancelacionInscripcionLiquidadaArt61 true true = true := by
  decide

example :
    -- Sección XI - XII y Disposiciones (3/5 años, 2 socios, 2500 bps, 180d, 8d, 20060126)
    prescripcionResponsabilidad3AniosArt62 ⟨2⟩ false = false ∧
    prescripcionResponsabilidad3AniosArt62 ⟨3⟩ false = true ∧
    prescripcionResponsabilidad3AniosArt62 ⟨4⟩ false = true ∧
    prescripcionQuiebra5AniosArt63 ⟨4⟩ = false ∧
    prescripcionQuiebra5AniosArt63 ⟨5⟩ = true ∧
    prescripcionQuiebra5AniosArt63 ⟨6⟩ = true ∧
    prescripcionFondosIndivisos5AniosArt64 ⟨4⟩ = false ∧
    prescripcionFondosIndivisos5AniosArt64 ⟨5⟩ = true ∧
    prescripcionFondosIndivisos5AniosArt64 ⟨6⟩ = true ∧
    derechoSubrogacionLiquidadorArt65 ⟨100⟩ ⟨100⟩ = true ∧
    levantamientoVeloYPrescripcionArt66 true ⟨4⟩ = true ∧
    levantamientoVeloYPrescripcionArt66 true ⟨5⟩ = false ∧
    levantamientoVeloYPrescripcionArt66 true ⟨6⟩ = false ∧
    tratamientoTributarioUtilidadesArt67 true = true ∧
    reformaCompaniasCapitalMinimoArt68 1 false ⟨2500⟩ ⟨10000⟩ = false ∧
    reformaCompaniasCapitalMinimoArt68 2 false ⟨2500⟩ ⟨10000⟩ = true ∧
    reformaCompaniasCapitalMinimoArt68 3 false ⟨2500⟩ ⟨10000⟩ = true ∧
    reformaCompaniasCapitalMinimoArt68 2 false ⟨2499⟩ ⟨10000⟩ = false ∧
    disolucionCompaniaMinimoSociosArt68 ⟨180⟩ ⟨8⟩ = false ∧
    disolucionCompaniaMinimoSociosArt68 ⟨181⟩ ⟨8⟩ = true ∧
    disolucionCompaniaMinimoSociosArt68 ⟨181⟩ ⟨7⟩ = true ∧
    disolucionCompaniaMinimoSociosArt68 ⟨181⟩ ⟨9⟩ = false ∧
    afiliacionGremialPermitidaDG1 true = true ∧
    exoneracionTributariaActosEURLDG2 true = true ∧
    leyVigenteDesdeRO true ⟨2006, 1, 25⟩ = false ∧
    leyVigenteDesdeRO true ⟨2006, 1, 26⟩ = true ∧
    leyVigenteDesdeRO true ⟨2006, 1, 27⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_EmpresasUnipersonalesDeResponsabilidadLimitada
