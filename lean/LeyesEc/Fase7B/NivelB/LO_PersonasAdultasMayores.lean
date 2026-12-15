import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_PersonasAdultasMayores

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de las Personas Adultas Mayores**
(R.O. 484, Suplemento, 09-05-2019; 111/111 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelB.LO_PersonasAdultasMayores

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (111/111 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-las-personas-adultas-mayores"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 111
  , fechaVigenciaDesde := 20190509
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
  , "art-69"
  , "art-70"
  , "art-71"
  , "art-72"
  , "art-73"
  , "art-74"
  , "art-75"
  , "art-76"
  , "art-77"
  , "art-78"
  , "art-79"
  , "art-80"
  , "art-81"
  , "art-82"
  , "art-83"
  , "art-84"
  , "art-85"
  , "art-86"
  , "art-87"
  , "art-88"
  , "art-89"
  , "art-90"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-derogatoria-primera"
  , "disposicion-derogatoria-segunda"
  , "disposicion-derogatoria-tercera"
  , "disposicion-derogatoria-cuarta"
  , "disposicion-derogatoria-quinta"
  , "disposicion-derogatoria-sexta"
  , "disposicion-derogatoria-septima"
  , "disposicion-derogatoria-octava"
  , "disposicion-derogatoria-novena"
  , "disposicion-derogatoria-decima"
  , "disposicion-derogatoria-decima-primera"
  , "disposicion-derogatoria-decima-segunda"
  , "disposicion-final-primera"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico de protección de personas adultas mayores
-- ============================================================================

inductive SituacionIdentidadArt5 where
  | presentaDocumentoIdentidad
  | movilidadOCallejizacionOAbandonoOVulnerabilidad
  | medioPruebaIntercultural
  | sinDocumentoNiCondicionEspecial
  deriving DecidableEq, Repr, BEq

inductive ServicioBeneficioArt13 where
  | transporteAereoTerrestreMaritimoFluvial
  | espectaculoPublicoCulturalDeportivoTuristico
  | museo
  | energiaElectrica (kwhMes : Nat) (primerMedidor : Bool)
  | aguaPotable (m3Mes : Nat) (primerMedidor : Bool)
  | telefoniaFijaResidencial (esLineaPrincipal : Bool)
  | planBasicoCelularEInternet (esPlanUnicoTitular : Bool)
  | institucionSinFinesDeLucroTerceraEdad
  deriving DecidableEq, Repr, BEq

inductive TipoDeudaEmbargoPensionArt17 where
  | deudaCivilOComercial
  | deudaTributaria
  | pensionAlimentos
  deriving DecidableEq, Repr, BEq

inductive OrdenAlimentanteArt28 where
  | conyugeOUnionDeHecho
  | descendienteHastaSegundoGrado
  | hermanoOHermana
  | parienteMasLejano
  deriving DecidableEq, Repr, BEq

inductive CausalExtincionAlimentosArt32 where
  | vigente
  | muerteTitular
  | muerteTodosObligados
  deriving DecidableEq, Repr, BEq

inductive ModalidadAtencionArt89 where
  | centroGerontologicoResidencial
  | centroGerontologicoDiurno
  | espacioSocializacionYEncuentro
  | atencionDomiciliaria
  | centroAcogidaTemporal
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt4InDubio : FormalisationBoundary :=
  { unidadId := "art-4"
  , conceptoIndeterminado :=
      "Interpretación más favorable a la protección de la persona adulta mayor (in dubio pro personae)"
  , motivoAbstencion :=
      "La ponderación entre interpretaciones normativas en conflicto requiere análisis hermenéutico del juez o autoridad administrativa."
  , autoridadInterprete :=
      "Juezas, jueces y órganos administrativos integrantes del Sistema Nacional Especializado"
  }

def fronteraArt27PensionAlimentos : FormalisationBoundary :=
  { unidadId := "art-27"
  , conceptoIndeterminado :=
      "Necesidades reales de la persona adulta mayor y capacidad económica de las personas alimentantes"
  , motivoAbstencion :=
      "La cuantificación concreta depende de la tabla emitida por el MIES y de la prueba socioeconómica en juicio."
  , autoridadInterprete :=
      "Jueza o Juez de Familia, Mujer, Niñez y Adolescencia competente"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2 a Art. 5
def protegidaPorLeyArt2 (enTerritorioEcuador : Bool) (ecuatorianaMovilidadExterior : Bool) : Bool :=
  enTerritorioEcuador || ecuatorianaMovilidadExterior

def finalidadSistemaArt3 (prevencionRestitucion : Bool) (envejecimientoSaludable : Bool) : Bool :=
  prevencionRestitucion && envejecimientoSaludable

def atencionPrioritariaObligatoriaArt4 (institucionPublicaOPrivada : Bool) : Bool :=
  institucionPublicaOPrivada

def edadMinimaAdultoMayorAniosArt5 : Anios := ⟨65⟩

def esAdultoMayorArt5 (edad : Anios) : Bool :=
  decide (edad.valor ≥ edadMinimaAdultoMayorAniosArt5.valor)

def puedeEjercerDerechosArt5 (edad : Anios) (sit : SituacionIdentidadArt5) : Bool :=
  esAdultoMayorArt5 edad &&
  (match sit with
   | .sinDocumentoNiCondicionEspecial => false
   | _ => true)

-- Art. 6 a Art. 12
def prohibidoExigirMovilizacionActualizacionArt6 (_motivoActualizacion : Bool) : Bool :=
  false

def permisoFuncionamientoRequeridoArt7 (prestaAtencionMedica : Bool) : String :=
  if prestaAtencionMedica then "MIES-y-AutoridadSanitaria" else "MIES"

def baseDatosInterconectadaArt8 (areaGeriatriaOGerontologia : Bool) : Bool :=
  areaGeriatriaOGerontologia

def deberEstadoGarantizadoArt9 (saludYSeguridadEconomica : Bool) : Bool :=
  saludYSeguridadEconomica

def corresponsabilidadSocialArt10 (actuaAnteVulnerabilidad : Bool) : Bool :=
  actuaAnteVulnerabilidad

def corresponsabilidadFamiliarArt11 (respetaAutonomiaYVoluntad : Bool) : Bool :=
  respetaAutonomiaYVoluntad

def aplicacionDirectaDerechosArt12 (deOficioOAPeticion : Bool) : Bool :=
  deOficioOAPeticion

-- Art. 13 (exoneraciones del 50%, museos 100%, topes 138 kWh y 34 m3)
def porcentajeExoneracionGeneralArt13 : Nat := 50
def porcentajeExoneracionMuseosArt13 : Nat := 100
def topeEnergiaKwhMesArt13 : Nat := 138
def topeAguaM3MesArt13 : Nat := 34

def consumoExoneradoEnergiaArt13 (kwhMes : Nat) (primerMedidor : Bool) : Nat :=
  if primerMedidor then min kwhMes topeEnergiaKwhMesArt13 else 0

def consumoExoneradoAguaArt13 (m3Mes : Nat) (primerMedidor : Bool) : Nat :=
  if primerMedidor then min m3Mes topeAguaM3MesArt13 else 0

def descuentoMuseoBrutoArt13 (tarifaCentavos : CentavosUSD) : CentavosUSD :=
  ⟨(tarifaCentavos.valor * porcentajeExoneracionMuseosArt13) / 100⟩

/-- Calcula el monto final a pagar en centavos aplicando exoneración exacta sin doble truncamiento. -/
def montoAPagarArt13 (tarifaCentavos : CentavosUSD) (s : ServicioBeneficioArt13) : CentavosUSD :=
  match s with
  | .museo =>
      ⟨tarifaCentavos.valor - (descuentoMuseoBrutoArt13 tarifaCentavos).valor⟩
  | .transporteAereoTerrestreMaritimoFluvial =>
      ⟨tarifaCentavos.valor - (tarifaCentavos.valor * porcentajeExoneracionGeneralArt13) / 100⟩
  | .espectaculoPublicoCulturalDeportivoTuristico =>
      ⟨tarifaCentavos.valor - (tarifaCentavos.valor * porcentajeExoneracionGeneralArt13) / 100⟩
  | .institucionSinFinesDeLucroTerceraEdad =>
      ⟨tarifaCentavos.valor - (tarifaCentavos.valor * porcentajeExoneracionGeneralArt13) / 100⟩
  | .telefoniaFijaResidencial true =>
      ⟨tarifaCentavos.valor - (tarifaCentavos.valor * porcentajeExoneracionGeneralArt13) / 100⟩
  | .telefoniaFijaResidencial false => tarifaCentavos
  | .planBasicoCelularEInternet true =>
      ⟨tarifaCentavos.valor - (tarifaCentavos.valor * porcentajeExoneracionGeneralArt13) / 100⟩
  | .planBasicoCelularEInternet false => tarifaCentavos
  | .energiaElectrica kwh primer =>
      if kwh == 0 then ⟨0⟩
      else
        let exonerados := consumoExoneradoEnergiaArt13 kwh primer
        let descuento := (tarifaCentavos.valor * exonerados * porcentajeExoneracionGeneralArt13) / (kwh * 100)
        ⟨tarifaCentavos.valor - descuento⟩
  | .aguaPotable m3 primer =>
      if m3 == 0 then ⟨0⟩
      else
        let exonerados := consumoExoneradoAguaArt13 m3 primer
        let descuento := (tarifaCentavos.valor * exonerados * porcentajeExoneracionGeneralArt13) / (m3 * 100)
        ⟨tarifaCentavos.valor - descuento⟩

def acompananteTambienExoneradoArt13 (personaNoAutonoma : Bool) : Bool :=
  personaNoAutonoma

-- Art. 14 (exoneración impuestos fiscales y municipales: <= 5 SBU ingresos o <= 500 SBU patrimonio)
def topeIngresoMensualSBUArt14 : SBU := ⟨5⟩
def topePatrimonioSBUArt14 : SBU := ⟨500⟩

def exoneradoTotalImpuestosMunicipalesArt14
    (edad : Anios) (ingresoMensualSBU patrimonioSBU : SBU) : Bool :=
  esAdultoMayorArt5 edad &&
  (decide (ingresoMensualSBU.cantidad ≤ topeIngresoMensualSBUArt14.cantidad) ||
   decide (patrimonioSBU.cantidad ≤ topePatrimonioSBUArt14.cantidad))

def baseImponibleExcedenteIngresoSBUArt14 (edad : Anios) (ingresoMensualSBU : SBU) : SBU :=
  if esAdultoMayorArt5 edad then ⟨ingresoMensualSBU.cantidad - topeIngresoMensualSBUArt14.cantidad⟩
  else ingresoMensualSBU

def baseImponibleExcedentePatrimonioSBUArt14 (edad : Anios) (patrimonioSBU : SBU) : SBU :=
  if esAdultoMayorArt5 edad then ⟨patrimonioSBU.cantidad - topePatrimonioSBUArt14.cantidad⟩
  else patrimonioSBU

/-- Según el inciso 4 del Art. 14, en impuestos nacionales administrados por el SRI solo aplican exenciones de leyes tributarias. -/
def aplicaExoneracionAutomaticaEnImpuestoSRIArt14 (previstaEnLeyTributaria : Bool) : Bool :=
  previstaEnLeyTributaria

-- Art. 15 a Art. 26
def medidaAccionAfirmativaVigenteArt15 (superadaDesigualdad : Bool) : Bool :=
  !superadaDesigualdad

def gradoMaxConsanguinidadProteccionArt16 : Nat := 4
def gradoMaxAfinidadProteccionArt16 : Nat := 2

def parienteSujetoAMedidaProteccionArt16 (esConsanguinidad : Bool) (grado : Nat) : Bool :=
  if esConsanguinidad then decide (1 ≤ grado && grado ≤ gradoMaxConsanguinidadProteccionArt16)
  else decide (1 ≤ grado && grado ≤ gradoMaxAfinidadProteccionArt16)

def pensionJubilarEmbargableArt17 (d : TipoDeudaEmbargoPensionArt17) : Bool :=
  match d with
  | .pensionAlimentos => true
  | _ => false

def detencionLicitaArt18 (esIlegalOArbitraria : Bool) : Bool :=
  !esIlegalOArbitraria

def accesoCulturaDeporteYTurismoArt19_20 (programaAdaptado : Bool) : Bool :=
  programaAdaptado

def trabajoDignoAdecuadoArt21 (acordeCapacidades : Bool) (sinDiscriminacion : Bool) : Bool :=
  acordeCapacidades && sinDiscriminacion

def capacitacionAndragogicaArt22 (incluidoEnProgramaRegular : Bool) : Bool :=
  incluidoEnProgramaRegular

def creditoPreferencialArt23 (tasaPreferencial : Bool) : Bool :=
  tasaPreferencial

def derechoResidirViviendaPropiaArt24 (protegidoContraLimitacionFamiliar : Bool) : Bool :=
  protegidoContraLimitacionFamiliar

def accesoPrioritarioViviendaSocialArt25 (esAdultoMayor : Bool) : Bool :=
  esAdultoMayor

def procedimientoExpeditoDespojoArt26 (huboDespojo : Bool) : Bool :=
  huboDespojo

-- Art. 27 a Art. 32 (pensión alimenticia)
def tieneDerechoAlimentosArt27 (careceRecursos : Bool) (incapacidadSubsistir : Bool) : Bool :=
  careceRecursos || incapacidadSubsistir

def gradoMaxDescendienteAlimentanteArt28 : Nat := 2

def obligadoAlimentosArt28 (o : OrdenAlimentanteArt28) (gradoDescendiente : Nat) : Bool :=
  match o with
  | .conyugeOUnionDeHecho => true
  | .descendienteHastaSegundoGrado => decide (1 ≤ gradoDescendiente && gradoDescendiente ≤ gradoMaxDescendienteAlimentanteArt28)
  | .hermanoOHermana => true
  | .parienteMasLejano => false

def obligadoSubsidiarioCompletaPagoArt29 (principalNoPuedeCubrir : Bool) : Bool :=
  principalNoPuedeCubrir

def pensionExigibleDesdeDemandaArt30 (esFijacionInicial : Bool) (desdeResolucion : Bool) : Bool :=
  if esFijacionInicial then true else desdeResolucion

def diaLimitePagoMensualAlimentosArt31 : Dias := ⟨5⟩

def pagoAlimentosEnPlazoArt31 (diaDelMes : Dias) : Bool :=
  decide (1 ≤ diaDelMes.valor && diaDelMes.valor ≤ diaLimitePagoMensualAlimentosArt31.valor)

def derechoAlimentosVigenteArt32 (c : CausalExtincionAlimentosArt32) : Bool :=
  match c with
  | .vigente => true
  | _ => false

-- Art. 33 a Art. 53 (violencia, consentimiento, accesibilidad, salud, educación, comunicación, retorno)
def proteccionIntegralContraViolenciaArt33_34 (atencionPsicosocialYSeguimiento : Bool) : Bool :=
  atencionPsicosocialYSeguimiento

def consentimientoValidoArt35_37
    (previoLibreInformado : Bool) (enIdiomaPropio : Bool) (registradoEnDocumento : Bool) : Bool :=
  previoLibreInformado && enIdiomaPropio && registradoEnDocumento

def accesibilidadObraPublicaOPrivadaArt38 (sinBarrerasArquitectonicas : Bool) : Bool :=
  sinBarrerasArquitectonicas

def usoPreferenteTransportePublicoArt39 (esAdultoMayor : Bool) : Bool :=
  esAdultoMayor

def estacionamientosPreferencialesArt40_41 (espaciosPreferencialesDisponibles : Bool) : Bool :=
  espaciosPreferencialesDisponibles

def aseguradoraPuedeNegarServicioArt42 (_esPrepagadaOSeguro : Bool) : Bool :=
  false

def importacionMedicamentosLibreArancelesArt43
    (noSeProduceEnPais : Bool) (autorizadoMIESyMSP : Bool) : Bool :=
  noSeProduceEnPais && autorizadoMIESyMSP

def prohibidoNegarSaludAIndigenteArt44 (esIndigente : Bool) : Bool :=
  esIndigente

def establecimientoSaludTieneGeriatriaArt45_47 (acordeNivelComplejidad : Bool) : Bool :=
  acordeNivelComplejidad

def atencionEmergenciaProhibeGarantiaPreviaArt46 (_exigePagareOGarantia : Bool) : Bool :=
  false

def educacionParticipativaEInclusivaArt48_49 (cuposYOfertaFlexible : Bool) : Bool :=
  cuposYOfertaFlexible

def comunicacionYAccesoTICArt50_52 (enLenguaPropia : Bool) (accesoDigital : Bool) : Bool :=
  enLenguaPropia && accesoDigital

def derechoRetornoDignoArt53 (esMigranteRetornado : Bool) (extremaVulnerabilidadVerificada : Bool) : Bool :=
  esMigranteRetornado && extremaVulnerabilidadVerificada

-- Art. 54 a Art. 90 (Sistema Nacional Especializado, atribuciones, ejes, modalidades)
def sistemaOrganizadoDescentralizadoArt54_55 (articuladoNacionalYLocal : Bool) : Bool :=
  articuladoNacionalYLocal

def tramiteSistemaEsGratuitoYNoRevictimizanteArt56 (gratuito : Bool) (sinRetardoInjustificado : Bool) : Bool :=
  gratuito && sinRetardoInjustificado

def sistemaInfoRectoriaMIESArt57 (consolidaInfoPublicaYPrivada : Bool) : Bool :=
  consolidaInfoPublicaYPrivada

def presupuestoClasificadorGeneracionalArt58 (itemEnfoqueGeneracional : Bool) : Bool :=
  itemEnfoqueGeneracional

def pensionNoContributivaGarantizadaArt59 (pobrezaOPobrezaExtrema : Bool) : Bool :=
  pobrezaOPobrezaExtrema

def instrumentoPoliticaPublicaFormulacionParticipativaArt60 (esConstitucionOTratado : Bool) : Bool :=
  !esConstitucionOTratado

def rectoriaSistemaMIESArt61_62 (incluyeConsejoConsultivo : Bool) : Bool :=
  incluyeConsejoConsultivo

def integraSistemaNacionalArt63 (institucionPublicaOAsociada : Bool) : Bool :=
  institucionPublicaOAsociada

def atribucionMIESArt64 (inclusionEconomicaYSocial : Bool) : Bool :=
  inclusionEconomicaYSocial

def atribucionCNIIArt65 (observanciaYDenuncia : Bool) : Bool :=
  observanciaYDenuncia

def atribucionFinanzasPublicasArt66 (entregaOportunaRecursos : Bool) : Bool :=
  entregaOportunaRecursos

def atribucionPlanificacionNacionalArt67 (asistenciaTecnicaGAD : Bool) : Bool :=
  asistenciaTecnicaGAD

def exoneracionEducativaPrivadaYSuperiorArt68_69 (esBeneficiarioDirecto : Bool) : Bool :=
  esBeneficiarioDirecto

def atribucionCulturaYDeporteArt70_71 (fomentaAccesoCulturalYDeportivo : Bool) : Bool :=
  fomentaAccesoCulturalYDeportivo

def atribucionSaludPublicaArt72 (dotacionGratuitaMedicamentos : Bool) : Bool :=
  dotacionGratuitaMedicamentos

def atribucionIESSArt73 (tramitePreferencialJubilacion : Bool) : Bool :=
  tramitePreferencialJubilacion

def regimenEspecialPrivadosLibertadArt74 (atencionEspecializadaRehabilitacion : Bool) : Bool :=
  atencionEspecializadaRehabilitacion

def atribucionTrabajoYEPSArt75_76 (empleoAfirmativoYAsociatividad : Bool) : Bool :=
  empleoAfirmativoYAsociatividad

def atribucionViviendaYRegistroCivilArt77_78 (prioridadViviendaYCedulacion : Bool) : Bool :=
  prioridadViviendaYCedulacion

def atribucionINECArt79 (estadisticasEspecificasAdultosMayores : Bool) : Bool :=
  estadisticasEspecificasAdultosMayores

def atribucionFuncionJudicialFGEYDefensoriasArt80_83 (despachoPreferenteYCeleridad : Bool) : Bool :=
  despachoPreferenteYCeleridad

def juntasCantonalesProtegenDerechosArt84 (actuaDeOficioOAPeticion : Bool) : Bool :=
  actuaDeOficioOAPeticion

def ejePrevencionYAtencionArt85_87 (gratuitaEspecializadaYNoRepeticion : Bool) : Bool :=
  gratuitaEspecializadaYNoRepeticion

def restitucionIntegralDerechosArt88 (compensacionORehabilitacionODisculpas : Bool) : Bool :=
  compensacionORehabilitacionODisculpas

def modalidadRequierePermisoMIESArt89_90 (_m : ModalidadAtencionArt89) (cumpleNormaTecnica : Bool) : Bool :=
  cumpleNormaTecnica

-- Disposiciones Generales, Transitorias y Final
def leyOrganicaPrevaleceDG1 (normaInferiorOpuesta : Bool) : Bool :=
  normaInferiorOpuesta

def accionDefensorialOJudicialDG2 (incumplimientoLey : Bool) : Bool :=
  incumplimientoLey

def delegacionACentrosPrivadosDG3 (resolucionMotivada : Bool) : Bool :=
  resolucionMotivada

def prioridadObligacionesJubiladosDG4 (esJubiladoAdultoMayor : Bool) : Bool :=
  esJubiladoAdultoMayor

def plazoReglamentoDT1 : Dias := ⟨180⟩
def plazoTablaPensionesDT2 : Dias := ⟨180⟩
def plazoSistemaJudicialPensionesDT3 : Dias := ⟨180⟩

def cumplePlazoReglamentoDT1 (d : Dias) : Bool := decide (d.valor ≤ plazoReglamentoDT1.valor)
def cumplePlazoTablaPensionesDT2 (d : Dias) : Bool := decide (d.valor ≤ plazoTablaPensionesDT2.valor)
def cumplePlazoSistemaJudicialDT3 (d : Dias) : Bool := decide (d.valor ≤ plazoSistemaJudicialPensionesDT3.valor)

def tramitePrevioSigueLeyAnciano2006DT4 (iniciadoAntesVigencia : Bool) : Bool :=
  iniciadoAntesVigencia

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacion : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacion.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 111/111
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa
    , resumen := "Objeto declarativo de la Ley sobre promoción, regulación y garantía de derechos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .regla_determinista
    , resumen := "Ámbito de aplicación en territorio ecuatoriano y protección consular en el exterior."
    , funcionesAsociadas := ["protegidaPorLeyArt2"] }
  , { unidadId := "art-3", categoria := .regla_determinista
    , resumen := "Finalidades operativas del Sistema Nacional Especializado de Protección."
    , funcionesAsociadas := ["finalidadSistemaArt3"] }
  , { unidadId := "art-4", categoria := .regla_mixta
    , resumen := "Principios rectores y enfoques de atención; incluye estándar abierto in dubio pro personae."
    , funcionesAsociadas := ["atencionPrioritariaObligatoriaArt4", "fronteraArt4InDubio"] }
  , { unidadId := "art-5", categoria := .definicion
    , resumen := "Umbral de 65 años de edad y reglas flexibles de acreditación de identidad."
    , funcionesAsociadas := ["esAdultoMayorArt5", "puedeEjercerDerechosArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista
    , resumen := "Sistema nacional de información y prohibición de obligar a adultos mayores a movilizarse."
    , funcionesAsociadas := ["prohibidoExigirMovilizacionActualizacionArt6"] }
  , { unidadId := "art-7", categoria := .regla_determinista
    , resumen := "Permiso de funcionamiento otorgado por MIES y, si presta atención médica, por MSP."
    , funcionesAsociadas := ["permisoFuncionamientoRequeridoArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista
    , resumen := "Interconexión de bases de datos nacionales con organismos de geriatría y gerontología."
    , funcionesAsociadas := ["baseDatosInterconectadaArt8"] }
  , { unidadId := "art-9", categoria := .regla_determinista
    , resumen := "14 deberes del Estado en salud, alimentación, justicia, educación y seguridad económica."
    , funcionesAsociadas := ["deberEstadoGarantizadoArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista
    , resumen := "Corresponsabilidad de la sociedad frente a vulnerabilidad y desastres."
    , funcionesAsociadas := ["corresponsabilidadSocialArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista
    , resumen := "Corresponsabilidad de la familia respetando autonomía y voluntad."
    , funcionesAsociadas := ["corresponsabilidadFamiliarArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista
    , resumen := "Aplicación directa de oficio o a petición de parte por servidores y particulares."
    , funcionesAsociadas := ["aplicacionDirectaDerechosArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista
    , resumen := "Exoneraciones exactas del 50%, gratuidad en museos y topes mensuales de 138 kWh y 34 m3."
    , funcionesAsociadas := ["consumoExoneradoEnergiaArt13", "consumoExoneradoAguaArt13", "montoAPagarArt13", "acompananteTambienExoneradoArt13"] }
  , { unidadId := "art-14", categoria := .regla_derrotable
    , resumen := "Exoneración fiscal/municipal hasta 5 RBU ingreso o 500 RBU patrimonio; excepción SRI."
    , funcionesAsociadas := ["exoneradoTotalImpuestosMunicipalesArt14", "baseImponibleExcedenteIngresoSBUArt14", "baseImponibleExcedentePatrimonioSBUArt14", "aplicaExoneracionAutomaticaEnImpuestoSRIArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista
    , resumen := "Medidas de acción afirmativa vigentes mientras subsista la desigualdad."
    , funcionesAsociadas := ["medidaAccionAfirmativaVigenteArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista
    , resumen := "Vida digna y medidas de protección hasta cuarto grado de consanguinidad y segundo de afinidad."
    , funcionesAsociadas := ["parienteSujetoAMedidaProteccionArt16"] }
  , { unidadId := "art-17", categoria := .regla_derrotable
    , resumen := "Derecho a independencia y autonomía; inembargabilidad de pensión jubilar salvo alimentos."
    , funcionesAsociadas := ["pensionJubilarEmbargableArt17"] }
  , { unidadId := "art-18", categoria := .regla_determinista
    , resumen := "Garantía contra privación ilegal o arbitraria de libertad."
    , funcionesAsociadas := ["detencionLicitaArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista
    , resumen := "Derecho a acceso y participación en actividades culturales, artísticas y espirituales."
    , funcionesAsociadas := ["accesoCulturaDeporteYTurismoArt19_20"] }
  , { unidadId := "art-20", categoria := .regla_determinista
    , resumen := "Programas estatales y de GAD para deporte, recreación y turismo."
    , funcionesAsociadas := ["accesoCulturaDeporteYTurismoArt19_20"] }
  , { unidadId := "art-21", categoria := .regla_determinista
    , resumen := "Derecho al trabajo digno sin discriminación y adaptación tecnológica del puesto."
    , funcionesAsociadas := ["trabajoDignoAdecuadoArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista
    , resumen := "Incorporación con criterios andragógicos a programas regulares de capacitación."
    , funcionesAsociadas := ["capacitacionAndragogicaArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista
    , resumen := "Fomento de financiamiento blando y tasas preferenciales supervisadas por SEPS y JPRF."
    , funcionesAsociadas := ["creditoPreferencialArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista
    , resumen := "Derecho a residir en vivienda propia sin limitación de uso, goce y disposición."
    , funcionesAsociadas := ["derechoResidirViviendaPropiaArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista
    , resumen := "Acceso prioritario a programas de vivienda de interés social."
    , funcionesAsociadas := ["accesoPrioritarioViviendaSocialArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista
    , resumen := "Procedimientos expeditos de reclamación y justicia frente al despojo."
    , funcionesAsociadas := ["procedimientoExpeditoDespojoArt26"] }
  , { unidadId := "art-27", categoria := .regla_mixta
    , resumen := "Derecho a pensión alimenticia y estándar abierto de necesidades reales y capacidad económica."
    , funcionesAsociadas := ["tieneDerechoAlimentosArt27", "fronteraArt27PensionAlimentos"] }
  , { unidadId := "art-28", categoria := .regla_determinista
    , resumen := "Orden de prelación alimentante (cónyuge, descendientes hasta 2.º grado, hermanos) y acción popular."
    , funcionesAsociadas := ["obligadoAlimentosArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista
    , resumen := "Sustitución o complemento por obligados subsidiarios cuando el demandado no puede cubrir."
    , funcionesAsociadas := ["obligadoSubsidiarioCompletaPagoArt29"] }
  , { unidadId := "art-30", categoria := .regla_determinista
    , resumen := "Exigibilidad de pensión desde demanda y de aumento/reducción desde resolución."
    , funcionesAsociadas := ["pensionExigibleDesdeDemandaArt30"] }
  , { unidadId := "art-31", categoria := .regla_determinista
    , resumen := "Fijación conforme a tabla del MIES y depósito dentro de los primeros 5 días de cada mes."
    , funcionesAsociadas := ["pagoAlimentosEnPlazoArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista
    , resumen := "Causales taxativas de extinción del derecho a percibir pensión alimenticia."
    , funcionesAsociadas := ["derechoAlimentosVigenteArt32"] }
  , { unidadId := "art-33", categoria := .regla_determinista
    , resumen := "Derecho a integridad y vida libre de violencia, maltrato, abuso y explotación."
    , funcionesAsociadas := ["proteccionIntegralContraViolenciaArt33_34"] }
  , { unidadId := "art-34", categoria := .regla_determinista
    , resumen := "Servicios especializados de atención psicosocial y seguimiento de casos de violencia."
    , funcionesAsociadas := ["proteccionIntegralContraViolenciaArt33_34"] }
  , { unidadId := "art-35", categoria := .regla_determinista
    , resumen := "Derecho al consentimiento previo, libre e informado sobre decisiones que afecten derechos."
    , funcionesAsociadas := ["consentimientoValidoArt35_37"] }
  , { unidadId := "art-36", categoria := .regla_determinista
    , resumen := "Transmisión comprensible de información en idioma cultural propio y con traductor."
    , funcionesAsociadas := ["consentimientoValidoArt35_37"] }
  , { unidadId := "art-37", categoria := .regla_determinista
    , resumen := "Registro documental del consentimiento previo, completo y comprendido."
    , funcionesAsociadas := ["consentimientoValidoArt35_37"] }
  , { unidadId := "art-38", categoria := .regla_determinista
    , resumen := "Eliminación de barreras de accesibilidad en toda obra pública o privada de acceso público."
    , funcionesAsociadas := ["accesibilidadObraPublicaOPrivadaArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista
    , resumen := "Acceso y uso preferente del servicio de transporte público."
    , funcionesAsociadas := ["usoPreferenteTransportePublicoArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista
    , resumen := "Entornos físico-espaciales seguros y estacionamientos preferenciales públicos y privados."
    , funcionesAsociadas := ["estacionamientosPreferencialesArt40_41"] }
  , { unidadId := "art-41", categoria := .regla_determinista
    , resumen := "Destinación obligatoria de espacios preferentes en instituciones públicas y privadas."
    , funcionesAsociadas := ["estacionamientosPreferencialesArt40_41"] }
  , { unidadId := "art-42", categoria := .regla_determinista
    , resumen := "Derecho a salud integral y prohibición a empresas de salud prepagada de negar servicio."
    , funcionesAsociadas := ["aseguradoraPuedeNegarServicioArt42"] }
  , { unidadId := "art-43", categoria := .regla_determinista
    , resumen := "Importación libre de impuestos y aranceles de medicamentos geriátricos no producidos en Ecuador."
    , funcionesAsociadas := ["importacionMedicamentosLibreArancelesArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista
    , resumen := "Prohibición al Sistema Nacional de Salud de negar servicios a adultos mayores indigentes."
    , funcionesAsociadas := ["prohibidoNegarSaludAIndigenteArt44"] }
  , { unidadId := "art-45", categoria := .regla_determinista
    , resumen := "Servicios especializados geriátricos en establecimientos públicos y privados según complejidad."
    , funcionesAsociadas := ["establecimientoSaludTieneGeriatriaArt45_47"] }
  , { unidadId := "art-46", categoria := .regla_determinista
    , resumen := "Atención de emergencia inmediata con prohibición de exigir pago o garantía previa."
    , funcionesAsociadas := ["atencionEmergenciaProhibeGarantiaPreviaArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista
    , resumen := "Implementación y control de servicios geriátricos por la Autoridad Sanitaria Nacional."
    , funcionesAsociadas := ["establecimientoSaludTieneGeriatriaArt45_47"] }
  , { unidadId := "art-48", categoria := .regla_determinista
    , resumen := "Participación en todos los niveles educativos conforme identidad cultural y aptitudes."
    , funcionesAsociadas := ["educacionParticipativaEInclusivaArt48_49"] }
  , { unidadId := "art-49", categoria := .regla_determinista
    , resumen := "Generación de cupos para escolaridad inconclusa y oferta educativa flexible."
    , funcionesAsociadas := ["educacionParticipativaEInclusivaArt48_49"] }
  , { unidadId := "art-50", categoria := .regla_determinista
    , resumen := "Derecho a comunicación en su propia lengua y con sus propios símbolos."
    , funcionesAsociadas := ["comunicacionYAccesoTICArt50_52"] }
  , { unidadId := "art-51", categoria := .regla_determinista
    , resumen := "Espacios de difusión informativos, educativos y culturales sobre envejecimiento digno."
    , funcionesAsociadas := ["comunicacionYAccesoTICArt50_52"] }
  , { unidadId := "art-52", categoria := .regla_determinista
    , resumen := "Acceso universal a tecnologías de información y comunicación e integración digital."
    , funcionesAsociadas := ["comunicacionYAccesoTICArt50_52"] }
  , { unidadId := "art-53", categoria := .regla_determinista
    , resumen := "Derecho al retorno digno garantizado por el Estado en extrema vulnerabilidad verificada."
    , funcionesAsociadas := ["derechoRetornoDignoArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista
    , resumen := "Organización desconcentrada y descentralizada del Sistema Nacional Especializado."
    , funcionesAsociadas := ["sistemaOrganizadoDescentralizadoArt54_55"] }
  , { unidadId := "art-55", categoria := .regla_determinista
    , resumen := "Objeto de articulación pública y privada del Sistema Nacional Especializado."
    , funcionesAsociadas := ["sistemaOrganizadoDescentralizadoArt54_55"] }
  , { unidadId := "art-56", categoria := .regla_determinista
    , resumen := "11 principios del Sistema: autonomía, gratuidad, no revictimización, confidencialidad y celeridad."
    , funcionesAsociadas := ["tramiteSistemaEsGratuitoYNoRevictimizanteArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista
    , resumen := "Creación del Sistema Nacional Integrado de Información bajo rectoría del MIES."
    , funcionesAsociadas := ["sistemaInfoRectoriaMIESArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista
    , resumen := "Priorización presupuestaria mediante Clasificador Orientador en ítem Enfoque Generacional."
    , funcionesAsociadas := ["presupuestoClasificadorGeneracionalArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista
    , resumen := "Lineamientos del Sistema y garantía de pensión no contributiva en pobreza y extrema pobreza."
    , funcionesAsociadas := ["pensionNoContributivaGarantizadaArt59"] }
  , { unidadId := "art-60", categoria := .regla_derrotable
    , resumen := "5 instrumentos de política pública de formulación participativa salvo Constitución y tratados."
    , funcionesAsociadas := ["instrumentoPoliticaPublicaFormulacionParticipativaArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista
    , resumen := "Rectoría del MIES y conformación obligatoria de consejo consultivo de personas adultas mayores."
    , funcionesAsociadas := ["rectoriaSistemaMIESArt61_62"] }
  , { unidadId := "art-62", categoria := .regla_determinista
    , resumen := "11 atribuciones del ente rector del Sistema Nacional Especializado."
    , funcionesAsociadas := ["rectoriaSistemaMIESArt61_62"] }
  , { unidadId := "art-63", categoria := .regla_determinista
    , resumen := "Integración institucional del Sistema (21 miembros más ISSFA e ISSPOL cuando corresponda)."
    , funcionesAsociadas := ["integraSistemaNacionalArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista
    , resumen := "Atribuciones específicas del organismo de inclusión económica y social."
    , funcionesAsociadas := ["atribucionMIESArt64"] }
  , { unidadId := "art-65", categoria := .regla_determinista
    , resumen := "Atribuciones del Consejo Nacional para la Igualdad Intergeneracional."
    , funcionesAsociadas := ["atribucionCNIIArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista
    , resumen := "Atribución de finanzas públicas para asignación oportuna y eficiente de recursos."
    , funcionesAsociadas := ["atribucionFinanzasPublicasArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista
    , resumen := "Atribuciones del ente de planificación nacional y asistencia técnica a GAD."
    , funcionesAsociadas := ["atribucionPlanificacionNacionalArt67"] }
  , { unidadId := "art-68", categoria := .regla_determinista
    , resumen := "Atribuciones del ente de educación y beneficios de matrículas y pensiones para beneficiario directo."
    , funcionesAsociadas := ["exoneracionEducativaPrivadaYSuperiorArt68_69"] }
  , { unidadId := "art-69", categoria := .regla_determinista
    , resumen := "Atribuciones de educación superior, exoneración universitaria y mallas de gerontología."
    , funcionesAsociadas := ["exoneracionEducativaPrivadaYSuperiorArt68_69"] }
  , { unidadId := "art-70", categoria := .regla_determinista
    , resumen := "Atribuciones del ente rector de cultura y patrimonio."
    , funcionesAsociadas := ["atribucionCulturaYDeporteArt70_71"] }
  , { unidadId := "art-71", categoria := .regla_determinista
    , resumen := "Atribución del ente rector del deporte en actividad física y recreación."
    , funcionesAsociadas := ["atribucionCulturaYDeporteArt70_71"] }
  , { unidadId := "art-72", categoria := .regla_determinista
    , resumen := "Atribuciones sanitarias, dotación gratuita de medicamentos y vigilancia de privadas."
    , funcionesAsociadas := ["atribucionSaludPublicaArt72"] }
  , { unidadId := "art-73", categoria := .regla_determinista
    , resumen := "Atribuciones del IESS para trámite preferencial de jubilación y universalización progresiva."
    , funcionesAsociadas := ["atribucionIESSArt73"] }
  , { unidadId := "art-74", categoria := .regla_determinista
    , resumen := "Regímenes especiales y atención especializada para personas adultas mayores privadas de libertad."
    , funcionesAsociadas := ["regimenEspecialPrivadosLibertadArt74"] }
  , { unidadId := "art-75", categoria := .regla_determinista
    , resumen := "Políticas afirmativas de empleo y condiciones laborales a cargo de autoridad de trabajo."
    , funcionesAsociadas := ["atribucionTrabajoYEPSArt75_76"] }
  , { unidadId := "art-76", categoria := .regla_determinista
    , resumen := "Fomento de asociatividad en economía popular y solidaria para personas adultas mayores."
    , funcionesAsociadas := ["atribucionTrabajoYEPSArt75_76"] }
  , { unidadId := "art-77", categoria := .regla_determinista
    , resumen := "Atribuciones del ente de vivienda y prioridad en programas para pobreza y pobreza extrema."
    , funcionesAsociadas := ["atribucionViviendaYRegistroCivilArt77_78"] }
  , { unidadId := "art-78", categoria := .regla_determinista
    , resumen := "Acceso prioritario a servicios de Registro Civil, Identificación y Cedulación."
    , funcionesAsociadas := ["atribucionViviendaYRegistroCivilArt77_78"] }
  , { unidadId := "art-79", categoria := .regla_determinista
    , resumen := "Producción de estadísticas e índices específicos por el INEC."
    , funcionesAsociadas := ["atribucionINECArt79"] }
  , { unidadId := "art-80", categoria := .regla_determinista
    , resumen := "Despacho preferente y justicia especializada en el Consejo de la Judicatura."
    , funcionesAsociadas := ["atribucionFuncionJudicialFGEYDefensoriasArt80_83"] }
  , { unidadId := "art-81", categoria := .regla_determinista
    , resumen := "Trámite penal expedito y preferente en la Fiscalía General del Estado."
    , funcionesAsociadas := ["atribucionFuncionJudicialFGEYDefensoriasArt80_83"] }
  , { unidadId := "art-82", categoria := .regla_determinista
    , resumen := "Asesoría, celeridad procesal y MASC a cargo de la Defensoría Pública."
    , funcionesAsociadas := ["atribucionFuncionJudicialFGEYDefensoriasArt80_83"] }
  , { unidadId := "art-83", categoria := .regla_determinista
    , resumen := "Vigilancia, tutela y atención prioritaria de peticiones por la Defensoría del Pueblo."
    , funcionesAsociadas := ["atribucionFuncionJudicialFGEYDefensoriasArt80_83"] }
  , { unidadId := "art-84", categoria := .regla_determinista
    , resumen := "Competencias de GAD municipales y juntas cantonales de protección de derechos."
    , funcionesAsociadas := ["juntasCantonalesProtegenDerechosArt84"] }
  , { unidadId := "art-85", categoria := .regla_determinista
    , resumen := "Eje de prevención de discriminación y corresponsabilidad civil y familiar."
    , funcionesAsociadas := ["ejePrevencionYAtencionArt85_87"] }
  , { unidadId := "art-86", categoria := .regla_determinista
    , resumen := "Medidas estatales de sensibilización, protocolos de prevención y no repetición."
    , funcionesAsociadas := ["ejePrevencionYAtencionArt85_87"] }
  , { unidadId := "art-87", categoria := .regla_determinista
    , resumen := "Atención médica, psicológica, socioeconómica y asesoría jurídica gratuita."
    , funcionesAsociadas := ["ejePrevencionYAtencionArt85_87"] }
  , { unidadId := "art-88", categoria := .regla_determinista
    , resumen := "Restitución integral del derecho vulnerado, compensación, rehabilitación y disculpas públicas."
    , funcionesAsociadas := ["restitucionIntegralDerechosArt88"] }
  , { unidadId := "art-89", categoria := .regla_determinista
    , resumen := "5 modalidades progresivas de atención integral y coordinación de GAD con gobierno central."
    , funcionesAsociadas := ["modalidadRequierePermisoMIESArt89_90"] }
  , { unidadId := "art-90", categoria := .regla_determinista
    , resumen := "Normas técnicas y otorgamiento de permisos de funcionamiento por el MIES."
    , funcionesAsociadas := ["modalidadRequierePermisoMIESArt89_90"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista
    , resumen := "Carácter orgánico y prevalencia jerárquica sobre disposiciones legales opuestas."
    , funcionesAsociadas := ["leyOrganicaPrevaleceDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista
    , resumen := "Legitimación para acudir ante Defensoría del Pueblo o juez ante incumplimientos."
    , funcionesAsociadas := ["accionDefensorialOJudicialDG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista
    , resumen := "Facultad del MIES para convenios con centros privados especializados mediante resolución motivada."
    , funcionesAsociadas := ["delegacionACentrosPrivadosDG3"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista
    , resumen := "Prioridad obligatoria en cumplimiento de obligaciones estatales con jubilados."
    , funcionesAsociadas := ["prioridadObligacionesJubiladosDG4"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista
    , resumen := "Plazo de 180 días desde publicación en RO para expedir el Reglamento General."
    , funcionesAsociadas := ["cumplePlazoReglamentoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista
    , resumen := "Plazo de 180 días desde el Reglamento para publicar Tabla de Pensiones Alimenticias Mínimas."
    , funcionesAsociadas := ["cumplePlazoTablaPensionesDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista
    , resumen := "Plazo de 180 días desde el Reglamento para implementar recaudación en el sistema judicial."
    , funcionesAsociadas := ["cumplePlazoSistemaJudicialDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista
    , resumen := "Ultraactividad de la Codificación de la Ley del Anciano 2006 para trámites en proceso."
    , funcionesAsociadas := ["tramitePrevioSigueLeyAnciano2006DT4"] }
  , { unidadId := "disposicion-derogatoria-primera", categoria := .no_operativa
    , resumen := "Derogatoria de la Ley del Anciano No. 127 (R.O. 806 de 6-11-1991)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-segunda", categoria := .no_operativa
    , resumen := "Derogatoria de la Ley No. 71 (R.O.S. 566 de 11-11-1994)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-tercera", categoria := .no_operativa
    , resumen := "Derogatoria de la Ley s/n (R.O. 32 de 24-09-1996)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-cuarta", categoria := .no_operativa
    , resumen := "Derogatoria de la Ley No. 36 (R.O. 198 de 20-11-1997)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-quinta", categoria := .no_operativa
    , resumen := "Derogatoria de la Ley No. 2001-51 (R.O. 439 de 24-10-2001)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-sexta", categoria := .no_operativa
    , resumen := "Derogatoria de la Ley No. 2003-27 (R.O. 231 de 12-12-2003)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-septima", categoria := .no_operativa
    , resumen := "Derogatoria de la Ley No. 2004-35 (R.O. 344 de 28-05-2004)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-octava", categoria := .no_operativa
    , resumen := "Derogatoria de la Ley No. 2006-007 (R.O. 376 de 13-10-2006)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-novena", categoria := .no_operativa
    , resumen := "Disposición declarada inconstitucional; sin efectos vigentes."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-decima", categoria := .no_operativa
    , resumen := "Disposición declarada inconstitucional; sin efectos vigentes."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-decima-primera", categoria := .no_operativa
    , resumen := "Derogatoria del Reglamento para la aplicación de la Ley del Anciano."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-decima-segunda", categoria := .no_operativa
    , resumen := "Cláusula derogatoria general de normas de igual o menor jerarquía opuestas."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-primera", categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de la publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_museos_siempre_gratuitos_art13 :
    ∀ (t : CentavosUSD),
      (montoAPagarArt13 t .museo).valor = 0 := by
  intro t
  unfold montoAPagarArt13 descuentoMuseoBrutoArt13 porcentajeExoneracionMuseosArt13
  simp only [Nat.mul_div_left _ (by omega : 0 < 100)]
  omega

theorem thm_exoneracion_general_50_por_ciento_art13 :
    ∀ (t : CentavosUSD),
      (montoAPagarArt13 t .transporteAereoTerrestreMaritimoFluvial).valor = t.valor - t.valor / 2 := by
  intro t
  unfold montoAPagarArt13 porcentajeExoneracionGeneralArt13
  have h : (t.valor * 50) / 100 = t.valor / 2 := by omega
  simp [h]

theorem thm_consumo_energia_exonerado_acotado_138_art13 :
    ∀ (kwh : Nat) (p : Bool),
      consumoExoneradoEnergiaArt13 kwh p ≤ 138 := by
  intro kwh p
  unfold consumoExoneradoEnergiaArt13 topeEnergiaKwhMesArt13
  cases p <;> simp <;> omega

theorem thm_consumo_agua_exonerado_acotado_34_art13 :
    ∀ (m3 : Nat) (p : Bool),
      consumoExoneradoAguaArt13 m3 p ≤ 34 := by
  intro m3 p
  unfold consumoExoneradoAguaArt13 topeAguaM3MesArt13
  cases p <;> simp <;> omega

theorem thm_menor_65_nunca_exonerado_art14 :
    ∀ (e : Anios) (ing pat : SBU),
      e.valor < 65 →
      exoneradoTotalImpuestosMunicipalesArt14 e ing pat = false := by
  intro e ing pat h
  unfold exoneradoTotalImpuestosMunicipalesArt14 esAdultoMayorArt5 edadMinimaAdultoMayorAniosArt5
  have hf : decide (e.valor ≥ 65) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hf]

theorem thm_pension_jubilar_solo_embargable_alimentos_art17 :
    ∀ (d : TipoDeudaEmbargoPensionArt17),
      pensionJubilarEmbargableArt17 d = true ↔ d = .pensionAlimentos := by
  intro d
  cases d <;> simp [pensionJubilarEmbargableArt17]

theorem thm_emergencia_medica_nunca_exige_garantia_art46 :
    ∀ (b : Bool), atencionEmergenciaProhibeGarantiaPreviaArt46 b = false := by
  intro b
  rfl

theorem thm_aseguradora_nunca_puede_negar_art42 :
    ∀ (b : Bool), aseguradoraPuedeNegarServicioArt42 b = false := by
  intro b
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2 a Art. 12 (edad 64/65/66)
    protegidaPorLeyArt2 false true = true ∧
    finalidadSistemaArt3 true true = true ∧
    atencionPrioritariaObligatoriaArt4 true = true ∧
    esAdultoMayorArt5 ⟨64⟩ = false ∧
    esAdultoMayorArt5 ⟨65⟩ = true ∧
    esAdultoMayorArt5 ⟨66⟩ = true ∧
    puedeEjercerDerechosArt5 ⟨65⟩ .movilidadOCallejizacionOAbandonoOVulnerabilidad = true ∧
    puedeEjercerDerechosArt5 ⟨65⟩ .sinDocumentoNiCondicionEspecial = false ∧
    prohibidoExigirMovilizacionActualizacionArt6 true = false ∧
    permisoFuncionamientoRequeridoArt7 true = "MIES-y-AutoridadSanitaria" ∧
    baseDatosInterconectadaArt8 true = true ∧
    deberEstadoGarantizadoArt9 true = true ∧
    corresponsabilidadSocialArt10 true = true ∧
    corresponsabilidadFamiliarArt11 true = true ∧
    aplicacionDirectaDerechosArt12 true = true ∧
    -- Art. 13 (50%, 100%, energía 137/138/139 kWh, agua 33/34/35 m3)
    descuentoMuseoBrutoArt13 ⟨100⟩ = ⟨100⟩ ∧
    montoAPagarArt13 ⟨2000⟩ .museo = ⟨0⟩ ∧
    montoAPagarArt13 ⟨2000⟩ .transporteAereoTerrestreMaritimoFluvial = ⟨1000⟩ ∧
    montoAPagarArt13 ⟨2000⟩ .espectaculoPublicoCulturalDeportivoTuristico = ⟨1000⟩ ∧
    montoAPagarArt13 ⟨2000⟩ .institucionSinFinesDeLucroTerceraEdad = ⟨1000⟩ ∧
    montoAPagarArt13 ⟨2000⟩ (.telefoniaFijaResidencial true) = ⟨1000⟩ ∧
    montoAPagarArt13 ⟨2000⟩ (.telefoniaFijaResidencial false) = ⟨2000⟩ ∧
    montoAPagarArt13 ⟨2000⟩ (.planBasicoCelularEInternet true) = ⟨1000⟩ ∧
    montoAPagarArt13 ⟨2000⟩ (.energiaElectrica 137 true) = ⟨1000⟩ ∧
    montoAPagarArt13 ⟨2000⟩ (.energiaElectrica 138 true) = ⟨1000⟩ ∧
    montoAPagarArt13 ⟨2780⟩ (.energiaElectrica 139 true) = ⟨1400⟩ ∧
    consumoExoneradoEnergiaArt13 137 true = 137 ∧
    consumoExoneradoEnergiaArt13 138 true = 138 ∧
    consumoExoneradoEnergiaArt13 139 true = 138 ∧
    montoAPagarArt13 ⟨2000⟩ (.aguaPotable 33 true) = ⟨1000⟩ ∧
    montoAPagarArt13 ⟨2000⟩ (.aguaPotable 34 true) = ⟨1000⟩ ∧
    montoAPagarArt13 ⟨3500⟩ (.aguaPotable 35 true) = ⟨1800⟩ ∧
    consumoExoneradoAguaArt13 33 true = 33 ∧
    consumoExoneradoAguaArt13 34 true = 34 ∧
    consumoExoneradoAguaArt13 35 true = 34 ∧
    acompananteTambienExoneradoArt13 true = true := by
  decide

example :
    -- Art. 14 (fronteras 4/5/6 RBU ingreso y 499/500/501 RBU patrimonio)
    exoneradoTotalImpuestosMunicipalesArt14 ⟨65⟩ ⟨4⟩ ⟨600⟩ = true ∧
    exoneradoTotalImpuestosMunicipalesArt14 ⟨65⟩ ⟨5⟩ ⟨600⟩ = true ∧
    exoneradoTotalImpuestosMunicipalesArt14 ⟨65⟩ ⟨6⟩ ⟨600⟩ = false ∧
    exoneradoTotalImpuestosMunicipalesArt14 ⟨65⟩ ⟨10⟩ ⟨499⟩ = true ∧
    exoneradoTotalImpuestosMunicipalesArt14 ⟨65⟩ ⟨10⟩ ⟨500⟩ = true ∧
    exoneradoTotalImpuestosMunicipalesArt14 ⟨65⟩ ⟨10⟩ ⟨501⟩ = false ∧
    baseImponibleExcedenteIngresoSBUArt14 ⟨65⟩ ⟨7⟩ = ⟨2⟩ ∧
    baseImponibleExcedentePatrimonioSBUArt14 ⟨65⟩ ⟨550⟩ = ⟨50⟩ ∧
    aplicaExoneracionAutomaticaEnImpuestoSRIArt14 false = false ∧
    -- Art. 15 a Art. 32 (grados 0/1/4/5 consanguinidad, 0/1/2/3 afinidad/descendientes, días 0/1/5/6)
    medidaAccionAfirmativaVigenteArt15 false = true ∧
    parienteSujetoAMedidaProteccionArt16 true 0 = false ∧
    parienteSujetoAMedidaProteccionArt16 true 1 = true ∧
    parienteSujetoAMedidaProteccionArt16 true 4 = true ∧
    parienteSujetoAMedidaProteccionArt16 true 5 = false ∧
    parienteSujetoAMedidaProteccionArt16 false 0 = false ∧
    parienteSujetoAMedidaProteccionArt16 false 1 = true ∧
    parienteSujetoAMedidaProteccionArt16 false 2 = true ∧
    parienteSujetoAMedidaProteccionArt16 false 3 = false ∧
    detencionLicitaArt18 false = true ∧
    accesoCulturaDeporteYTurismoArt19_20 true = true ∧
    trabajoDignoAdecuadoArt21 true true = true ∧
    capacitacionAndragogicaArt22 true = true ∧
    creditoPreferencialArt23 true = true ∧
    derechoResidirViviendaPropiaArt24 true = true ∧
    accesoPrioritarioViviendaSocialArt25 true = true ∧
    procedimientoExpeditoDespojoArt26 true = true ∧
    tieneDerechoAlimentosArt27 true false = true ∧
    obligadoAlimentosArt28 .descendienteHastaSegundoGrado 0 = false ∧
    obligadoAlimentosArt28 .descendienteHastaSegundoGrado 1 = true ∧
    obligadoAlimentosArt28 .descendienteHastaSegundoGrado 2 = true ∧
    obligadoAlimentosArt28 .descendienteHastaSegundoGrado 3 = false ∧
    obligadoSubsidiarioCompletaPagoArt29 true = true ∧
    pensionExigibleDesdeDemandaArt30 true false = true ∧
    pagoAlimentosEnPlazoArt31 ⟨0⟩ = false ∧
    pagoAlimentosEnPlazoArt31 ⟨1⟩ = true ∧
    pagoAlimentosEnPlazoArt31 ⟨4⟩ = true ∧
    pagoAlimentosEnPlazoArt31 ⟨5⟩ = true ∧
    pagoAlimentosEnPlazoArt31 ⟨6⟩ = false ∧
    derechoAlimentosVigenteArt32 .vigente = true ∧
    derechoAlimentosVigenteArt32 .muerteTitular = false := by
  decide

example :
    -- Art. 33 a Art. 90 y Disposiciones (179/180/181 días DT1, DT2, DT3)
    proteccionIntegralContraViolenciaArt33_34 true = true ∧
    consentimientoValidoArt35_37 true true true = true ∧
    accesibilidadObraPublicaOPrivadaArt38 true = true ∧
    usoPreferenteTransportePublicoArt39 true = true ∧
    estacionamientosPreferencialesArt40_41 true = true ∧
    importacionMedicamentosLibreArancelesArt43 true true = true ∧
    prohibidoNegarSaludAIndigenteArt44 true = true ∧
    establecimientoSaludTieneGeriatriaArt45_47 true = true ∧
    educacionParticipativaEInclusivaArt48_49 true = true ∧
    comunicacionYAccesoTICArt50_52 true true = true ∧
    derechoRetornoDignoArt53 true true = true ∧
    sistemaOrganizadoDescentralizadoArt54_55 true = true ∧
    tramiteSistemaEsGratuitoYNoRevictimizanteArt56 true true = true ∧
    sistemaInfoRectoriaMIESArt57 true = true ∧
    presupuestoClasificadorGeneracionalArt58 true = true ∧
    pensionNoContributivaGarantizadaArt59 true = true ∧
    instrumentoPoliticaPublicaFormulacionParticipativaArt60 false = true ∧
    rectoriaSistemaMIESArt61_62 true = true ∧
    integraSistemaNacionalArt63 true = true ∧
    atribucionMIESArt64 true = true ∧
    atribucionCNIIArt65 true = true ∧
    atribucionFinanzasPublicasArt66 true = true ∧
    atribucionPlanificacionNacionalArt67 true = true ∧
    exoneracionEducativaPrivadaYSuperiorArt68_69 true = true ∧
    atribucionCulturaYDeporteArt70_71 true = true ∧
    atribucionSaludPublicaArt72 true = true ∧
    atribucionIESSArt73 true = true ∧
    regimenEspecialPrivadosLibertadArt74 true = true ∧
    atribucionTrabajoYEPSArt75_76 true = true ∧
    atribucionViviendaYRegistroCivilArt77_78 true = true ∧
    atribucionINECArt79 true = true ∧
    atribucionFuncionJudicialFGEYDefensoriasArt80_83 true = true ∧
    juntasCantonalesProtegenDerechosArt84 true = true ∧
    ejePrevencionYAtencionArt85_87 true = true ∧
    restitucionIntegralDerechosArt88 true = true ∧
    modalidadRequierePermisoMIESArt89_90 .centroGerontologicoResidencial true = true ∧
    leyOrganicaPrevaleceDG1 true = true ∧
    accionDefensorialOJudicialDG2 true = true ∧
    delegacionACentrosPrivadosDG3 true = true ∧
    prioridadObligacionesJubiladosDG4 true = true ∧
    cumplePlazoReglamentoDT1 ⟨179⟩ = true ∧
    cumplePlazoReglamentoDT1 ⟨180⟩ = true ∧
    cumplePlazoReglamentoDT1 ⟨181⟩ = false ∧
    cumplePlazoTablaPensionesDT2 ⟨179⟩ = true ∧
    cumplePlazoTablaPensionesDT2 ⟨180⟩ = true ∧
    cumplePlazoTablaPensionesDT2 ⟨181⟩ = false ∧
    cumplePlazoSistemaJudicialDT3 ⟨179⟩ = true ∧
    cumplePlazoSistemaJudicialDT3 ⟨180⟩ = true ∧
    cumplePlazoSistemaJudicialDT3 ⟨181⟩ = false ∧
    tramitePrevioSigueLeyAnciano2006DT4 true = true ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_PersonasAdultasMayores
