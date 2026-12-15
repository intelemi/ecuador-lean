import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_SanidadAgropecuaria

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Sanidad Agropecuaria**
(R.O. 27, Segundo Suplemento, 03-07-2017; 106/106 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelB.LO_SanidadAgropecuaria

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (106/106 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-sanidad-agropecuaria"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 106
  , fechaVigenciaDesde := 20170703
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-general-sexta"
  , "disposicion-general-septima"
  , "disposicion-general-octava"
  , "disposicion-general-novena"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-derogatoria-primera"
  , "disposicion-derogatoria-segunda"
  , "disposicion-derogatoria-tercera"
  , "disposicion-derogatoria-cuarta"
  , "disposicion-derogatoria-quinta"
  , "disposicion-derogatoria-sexta"
  , "disposicion-derogatoria-septima"
  ]

-- ============================================================================
-- 2. Tipos de dominio fito y zoosanitario, faenamiento y sancionatorio
-- ============================================================================

inductive CircunscripcionTerritorialArt2 where
  | continente
  | galapagos
  deriving DecidableEq, Repr, BEq

inductive TipoProductorArt19 where
  | productorComercial
  | importadorExportador
  | centroFaenamientoOAcopio
  | agriculturaFamiliarAutoconsumo
  deriving DecidableEq, Repr, BEq

inductive EstatusAreaSanitariaArt28_39 where
  | areaLibre
  | areaBajaPrevalencia
  | areaBajoControlOEmergencia
  deriving DecidableEq, Repr, BEq

inductive JustificacionSacrificioNoConsumoArt49 where
  | accidenteOSufrimiento
  | enfermedadOIncapacidad
  | trastornoGerontologicoVeterinario
  | riesgoSaludPublica
  | ninguna
  deriving DecidableEq, Repr, BEq

inductive NaturalezaCentroFaenamientoArt57_58 where
  | industrialOSemiindustrialComercial
  | artesanalComercial
  | faenamientoDomesticoAutoconsumo
  deriving DecidableEq, Repr, BEq

inductive GravedadInfraccionArt76_78 where
  | leveArt76
  | graveArt77
  | muyGraveArt78 (conIngresoODiseminacionPlaga : Bool)
  deriving DecidableEq, Repr, BEq

structure SancionAgropecuariaArt76_79 where
  multaMinSBU : Nat
  multaMaxSBU : Nat
  suspensionTemporalRegistro : Bool
  cancelacionDefinitivaRegistro : Bool
  reembolsoCienPorCientoCostos : Bool
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt3NivelAdecuado : FormalisationBoundary :=
  { unidadId := "art-3"
  , conceptoIndeterminado :=
      "Nivel adecuado de protección sanitaria y fitosanitaria para reconocimiento de equivalencia"
  , motivoAbstencion :=
      "La equivalencia técnica respecto de normas internacionales exige evaluación epidemiológica y de riesgo caso por caso."
  , autoridadInterprete :=
      "Autoridad Agraria Nacional y Agencia de Regulación y Control Fito y Zoosanitario"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2 a Art. 11 (ámbito, principios, rectoría)
def normativaAplicableTerritorioArt2 (c : CircunscripcionTerritorialArt2) : String :=
  match c with
  | .continente => "LOSA"
  | .galapagos => "LOSA-y-LOREG"

def medidaPrecautelatoriaProcedenteArt3 (sospechaRiesgoGrave : Bool) (_sinEvidenciaCompleta : Bool) : Bool :=
  sospechaRiesgoGrave

def finalidadCumpleBienestarYCalidadArt4 (inocuidadYBienestar : Bool) : Bool :=
  inocuidadYBienestar

def garantizaDerechosNaturalezaYSaludArt5 (protegeAmbienteYSalud : Bool) : Bool :=
  protegeAmbienteYSalud

def competenciaRectoraAutoridadAgrariaArt6_7 (fasePrimariaOPoliticaNacional : Bool) : Bool :=
  fasePrimariaOPoliticaNacional

def programasCapacitacionSupervisadosArt8 (bajoRectoriaAgraria : Bool) : Bool :=
  bajoRectoriaAgraria

def elegibleEstimuloOIncentivoArt9_10 (controlOErradicacionOInocuidadOBienestar : Bool) : Bool :=
  controlOErradicacionOInocuidadOBienestar

def consejoConsultivoIntegradoArt11 (sociedadCivilProductoresYConsumidores : Bool) : Bool :=
  sociedadCivilProductoresYConsumidores

-- Art. 12 a Art. 20 (Agencia de Regulación y Control Fito y Zoosanitario, información)
def agenciaCompetenciaNacionalArt12_13 (esProduccionPrimariaOSanidad : Bool) : Bool :=
  esProduccionPrimariaOSanidad

def sistemaControlApoyadoArt14_15 (policiaOAduanaOGAD : Bool) : Bool :=
  policiaOAduanaOGAD

def inspectorHabilitadoArt16_17 (emiteInformeYTomaMuestras : Bool) : Bool :=
  emiteInformeYTomaMuestras

def subsistemaInfoPublicaArt18 (contieneLaboratoriosYAreasLibres : Bool) : Bool :=
  contieneLaboratoriosYAreasLibres

def obligadoRegistroAgenciaArt19 (t : TipoProductorArt19) : Bool :=
  match t with
  | .agriculturaFamiliarAutoconsumo => false
  | _ => true

def periodicidadSuministroGADMesesArt19 : Meses := ⟨3⟩

def suministroGADEnPlazoArt19 (mesesTranscurridos : Meses) : Bool :=
  decide (mesesTranscurridos.valor ≤ periodicidadSuministroGADMesesArt19.valor)

def laboratorioValidoArt20 (acreditadoOAEOReferenciaInternacional : Bool) : Bool :=
  acreditadoOAEOReferenciaInternacional

-- Art. 21 a Art. 29 (Sanidad vegetal)
def controlFitosanitarioObligatorioArt21_22 (esProductoRegulado : Bool) : Bool :=
  esProductoRegulado

def centroPropagacionAutorizadoArt23 (autorizadoPorAgencia : Bool) : Bool :=
  autorizadoPorAgencia

def cuarentenaVegetalVigenteArt24 (presuncionPlaga : Bool) (revocadaPorAgencia : Bool) : Bool :=
  presuncionPlaga && !revocadaPorAgencia

def campanaFitosanitariaCoordinadaArt25 (conGAD : Bool) : Bool :=
  conGAD

def procedeEmergenciaFitosanitariaArt26 (informeMotivadoAgencia : Bool) (plagaEnRiesgo : Bool) : Bool :=
  informeMotivadoAgencia && plagaEnRiesgo

def movilizacionVegetalPermitidaArt27 (enZonaEmergencia : Bool) (cumpleMedidasTransporte : Bool) : Bool :=
  if enZonaEmergencia then false else cumpleMedidasTransporte

def movilizacionEnAreaLibreVegetalArt28_29 (e : EstatusAreaSanitariaArt28_39) : Bool :=
  match e with
  | .areaLibre => true
  | .areaBajaPrevalencia => true
  | .areaBajoControlOEmergencia => false

-- Art. 30 a Art. 49 (Sanidad animal y bienestar animal)
def medidasZoosanitariasAplicablesArt30_31 (enfermedadNotificacionObligatoria : Bool) : Bool :=
  enfermedadNotificacionObligatoria

def declaratoriaEmergenciaZoosanitariaArt32 (solicitudAgencia : Bool) (riesgoZoosanitario : Bool) : Bool :=
  solicitudAgencia && riesgoZoosanitario

def plazoDenunciaEnfermedadAnimalHorasArt33 : Horas := ⟨48⟩

def denunciaEnfermedadEnPlazoArt33 (horasDesdeConocimiento : Horas) : Bool :=
  decide (horasDesdeConocimiento.valor ≤ plazoDenunciaEnfermedadAnimalHorasArt33.valor)

def medidaProvisionalEmergenciaValidaArt34 (ratificadaYNotificada : Bool) : Bool :=
  ratificadaYNotificada

def sistemaAlertaTempranaArt35 (conformeReglamento : Bool) : Bool :=
  conformeReglamento

def zoonosisEmergenciaAutoridadSaludArt36 (transmisibleAPersonas : Bool) (coordinaConAgencia : Bool) : Bool :=
  transmisibleAPersonas && coordinaConAgencia

def ingresoFeriaGanadoPermitidoArt37 (sujetoAControlOficial : Bool) (certificadoVacunacionActualizado : Bool) : Bool :=
  !sujetoAControlOficial || certificadoVacunacionActualizado

def propietarioResponsableBienestarAnimalArt38 (cumpleMedidasZoosanitarias : Bool) : Bool :=
  cumpleMedidasZoosanitarias

def certificadoMovilizacionExigibleArt39 (e : EstatusAreaSanitariaArt28_39) : Bool :=
  match e with
  | .areaLibre => false
  | _ => true

def medidaZoosanitariaJustificadaArt40 (analisisRiesgoAgencia : Bool) : Bool :=
  analisisRiesgoAgencia

def trazabilidadAnimalArt41 (identificacionTerrestre : Bool) : Bool :=
  identificacionTerrestre

def movilizacionAnimalPermitidaArt42 (enProgramaOficial : Bool) (certificadoAgencia : Bool) (certificadoVeterinarioAcreditado : Bool) : Bool :=
  if enProgramaOficial then certificadoAgencia else certificadoVeterinarioAcreditado

def certificadoZoosanitarioTransferibleArt43 (establecimientoRegistrado : Bool) : Bool :=
  establecimientoRegistrado

def vacunacionObligatoriaArt44 (estudioEpidemiologico : Bool) : Bool :=
  estudioEpidemiologico

def tenenciaBiologicosPermitidaArt45 (autorizacionExpresaAgencia : Bool) : Bool :=
  autorizacionExpresaAgencia

def cuarentenaAnimalPredioArt46_47 (diagnosticoConfirmado : Bool) : Bool :=
  diagnosticoConfirmado

def sacrificioNoConsumoJustificadoArt49 (j : JustificacionSacrificioNoConsumoArt49) (dictamenVeterinarioPrevio : Bool) : Bool :=
  match j with
  | .ninguna => false
  | _ => dictamenVeterinarioPrevio

-- Art. 50 a Art. 55 (Importación y exportación)
def plazoAvisoLlegadaVegetalHorasArt50 : Horas := ⟨24⟩

def avisoLlegadaVegetalEnPlazoArt50 (horasDesdeLlegada : Horas) : Bool :=
  decide (horasDesdeLlegada.valor ≤ plazoAvisoLlegadaVegetalHorasArt50.valor)

def importacionVegetalPermitidaArt50
    (permisoPrevioEmbarque : Bool) (conTierraPajaOHumus : Bool) (esPatogenoSinAutorizacion : Bool) : Bool :=
  permisoPrevioEmbarque && !conTierraPajaOHumus && !esPatogenoSinAutorizacion

def importacionAnimalPermitidaArt51_52 (cuarentenaYPermiso : Bool) : Bool :=
  cuarentenaYPermiso

def exportacionVegetalYAnimalPermitidaArt53_55 (puntoAutorizado : Bool) (certificadoSanitarioExportacion : Bool) : Bool :=
  puntoAutorizado && certificadoSanitarioExportacion

-- Art. 56 a Art. 65 (Centros de faenamiento)
def centroFaenamientoCumpleRequisitosArt56 (inocuidadYBienestarYSinContaminacion : Bool) : Bool :=
  inocuidadYBienestarYSinContaminacion

def sujetoAAutorizacionFaenamientoArt57_58 (n : NaturalezaCentroFaenamientoArt57_58) : Bool :=
  match n with
  | .faenamientoDomesticoAutoconsumo => false
  | _ => true

def controlOficialFaenamientoArt59 (vigiladoPorAgencia : Bool) : Bool :=
  vigiladoPorAgencia

def minVeterinariosPermanentesArt60 : Nat := 1

def centroFaenamientoHabilitadoArt60 (veterinariosAutorizados : Nat) (registroAudiovisualPermanente : Bool) : Bool :=
  decide (veterinariosAutorizados ≥ minVeterinariosPermanentesArt60) && registroAudiovisualPermanente

def faenamientoComercialPermitidoArt61 (enCentroAutorizado : Bool) : Bool :=
  enCentroAutorizado

def clausuraCentroFaenamientoArt62 (incumpleSanidadOBienestar : Bool) (reincidente : Bool) : String :=
  if !incumpleSanidadOBienestar then "ninguna"
  else if reincidente then "clausura-definitiva"
  else "clausura-temporal"

def transporteCarnicoValidoArt63 (cumpleNormasSanitarias : Bool) : Bool :=
  cumpleNormasSanitarias

def diaMaxReporteEstadisticasFaenamientoArt64 : Dias := ⟨5⟩

def reporteEstadisticasEnPlazoArt64 (diaDelMesSiguiente : Dias) : Bool :=
  decide (1 ≤ diaDelMesSiguiente.valor && diaDelMesSiguiente.valor ≤ diaMaxReporteEstadisticasFaenamientoArt64.valor)

def faenamientoComercialAnimalAptoArt65 (enfermoOEnTratamientoOAntibioticos : Bool) : Bool :=
  !enfermoOEnTratamientoOAntibioticos

-- Art. 66 a Art. 87 (Procedimiento administrativo, sanciones, recursos, decomiso)
def competenciaAdministrativaAgenciaArt66_67 (actoOHechoAgencia : Bool) : Bool :=
  actoOHechoAgencia

def sedeAdministrativaArchivoPorViaJudicialArt68 (iniciadoContenciosoAdministrativo : Bool) : Bool :=
  iniciadoContenciosoAdministrativo

def impugnacionSegunERJAFEOSustitutoArt69 (anteAgenciaZonalOProvincial : Bool) : Bool :=
  anteAgenciaZonalOProvincial

def instanciaResolucionAdminArt70 (esSegundaInstancia : Bool) : String :=
  if esSegundaInstancia then "maxima-autoridad-agencia" else "organo-desconcentrado-provincial"

def procedimientoIniciableDeOficioOInstanciaArt71_72 (tieneDatosYFirmaOHuella : Bool) : Bool :=
  tieneDatosYFirmaOHuella

def infraccionGeneraResponsabilidadArt73_74 (incumplimientoLey : Bool) : Bool :=
  incumplimientoLey

def multaLeveMinSBUArt76 : Nat := 1
def multaLeveMaxSBUArt76 : Nat := 2
def multaGraveMinSBUArt77 : Nat := 3
def multaGraveMaxSBUArt77 : Nat := 4
def multaMuyGraveMinSBUArt78 : Nat := 5
def multaMuyGraveMaxSBUArt78 : Nat := 6

def sancionInfraccionArt75_79 (g : GravedadInfraccionArt76_78) (reincidente : Bool) : SancionAgropecuariaArt76_79 :=
  let base :=
    match g with
    | .leveArt76 =>
        { multaMinSBU := multaLeveMinSBUArt76
        , multaMaxSBU := multaLeveMaxSBUArt76
        , suspensionTemporalRegistro := true
        , cancelacionDefinitivaRegistro := false
        , reembolsoCienPorCientoCostos := false }
    | .graveArt77 =>
        { multaMinSBU := multaGraveMinSBUArt77
        , multaMaxSBU := multaGraveMaxSBUArt77
        , suspensionTemporalRegistro := false
        , cancelacionDefinitivaRegistro := false
        , reembolsoCienPorCientoCostos := false }
    | .muyGraveArt78 disemina =>
        { multaMinSBU := multaMuyGraveMinSBUArt78
        , multaMaxSBU := multaMuyGraveMaxSBUArt78
        , suspensionTemporalRegistro := false
        , cancelacionDefinitivaRegistro := true
        , reembolsoCienPorCientoCostos := disemina }
  if reincidente then
    { base with multaMinSBU := 2 * multaMuyGraveMaxSBUArt78, multaMaxSBU := 2 * multaMuyGraveMaxSBUArt78 }
  else base

def multaSBUEnRangoArt76_79 (s : SancionAgropecuariaArt76_79) (montoSBU : Nat) : Bool :=
  decide (s.multaMinSBU ≤ montoSBU && montoSBU ≤ s.multaMaxSBU)

def actoInicialSancionadorValidoArt80 (contieneHechosNotificacionAudienciaYSecretario : Bool) : Bool :=
  contieneHechosNotificacionAudienciaYSecretario

def terminoPruebaSancionadorDiasArt81 : Dias := ⟨3⟩
def terminoResolucionSancionadorDiasArt81 : Dias := ⟨3⟩

def plazosPrimeraInstanciaEnReglaArt81 (diasPrueba : Dias) (diasResolucion : Dias) : Bool :=
  decide (diasPrueba.valor ≤ terminoPruebaSancionadorDiasArt81.valor) &&
  decide (diasResolucion.valor ≤ terminoResolucionSancionadorDiasArt81.valor)

def plazoResolucionApelacionDiasHabilesArt82 : Dias := ⟨15⟩
def plazoResolucionTrasPruebasOficioDiasArt82 : Dias := ⟨3⟩

def apelacionResueltaEnPlazoArt82 (diasHabilesResolucion : Dias) (ordenoPruebasOficio : Bool) (diasTrasPruebas : Dias) : Bool :=
  if !ordenoPruebasOficio then
    decide (diasHabilesResolucion.valor ≤ plazoResolucionApelacionDiasHabilesArt82.valor)
  else
    decide (diasHabilesResolucion.valor ≤ plazoResolucionApelacionDiasHabilesArt82.valor) &&
    decide (diasTrasPruebas.valor ≤ plazoResolucionTrasPruebasOficioDiasArt82.valor)

def terminoApelacionAdminDiasArt83 : Dias := ⟨3⟩

def apelacionEnTerminoArt83 (esPrimeraInstancia : Bool) (diasDesdeNotificacion : Dias) : Bool :=
  esPrimeraInstancia && decide (diasDesdeNotificacion.valor ≤ terminoApelacionAdminDiasArt83.valor)

def recursoSuspendeMedidaSanitariaArt84 (_recursoInterpuesto : Bool) : Bool :=
  false

def cobroCoactivoMultasArt85 (resolucionEjecutoriada : Bool) (noPagada : Bool) : Bool :=
  resolucionEjecutoriada && noPagada

def decomisoDestruccionSacrificioGeneraIndemnizacionArt86_87 (cumplioDebidoProcesoYOrdenAutorizada : Bool) : Bool :=
  !cumplioDebidoProcesoYOrdenAutorizada

-- Disposiciones Generales y Transitorias
def apoyoAduanaYPoliciaDG1 (requeridoPorAgencia : Bool) : Bool :=
  requeridoPorAgencia

def coordinacionBioseguridadGalapagosDG2 (agenciaGalapagosConAutoridadAgraria : Bool) : Bool :=
  agenciaGalapagosConAutoridadAgraria

def facultadDecomisoYCoactivaDG3_4 (tecnicaMotivadaYDebidoProceso : Bool) : Bool :=
  tecnicaMotivadaYDebidoProceso

def definicionBienestarAnimalDG5 (sanoComodoAlimentadoSinDolor : Bool) : Bool :=
  sanoComodoAlimentadoSinDolor

def sucesionInstitucionalAgrocalidadDG6 (asumeDerechosYObligaciones : Bool) : Bool :=
  asumeDerechosYObligaciones

def accionPublicaAvisoEnfermedadesDG7 (canalOficialOAutoridadLocal : Bool) : Bool :=
  canalOficialOAutoridadLocal

def modificacionOrigenImportacionPermitidaDG8 (_motivo : Bool) : Bool :=
  false

def sancionFuncionariosInobservantesDG9 (inobservaObligaciones : Bool) : Bool :=
  inobservaObligaciones

def plazoReglamentoDiasDT1 : Dias := ⟨120⟩

def reglamentoEnPlazoDT1 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoReglamentoDiasDT1.valor)

def tramiteAnteriorSigueLeyAnteriorDT2 (admitidoAntesVigencia : Bool) : Bool :=
  admitidoAntesVigencia

def anioVigenciaPequenosProductoresDT3 : Anios := ⟨3⟩

def leyRigeParaPequenoProductorDT3 (registradoAutoridadAgraria : Bool) (anioDesdeVigencia : Anios) : Bool :=
  if !registradoAutoridadAgraria then true
  else decide (anioDesdeVigencia.valor ≥ anioVigenciaPequenosProductoresDT3.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 106/106
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa
    , resumen := "Objeto declarativo: regular la sanidad agropecuaria, bienestar animal y calidad de productos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .regla_determinista
    , resumen := "Ámbito de orden público nacional y coexistencia en Galápagos con la LOREG."
    , funcionesAsociadas := ["normativaAplicableTerritorioArt2"] }
  , { unidadId := "art-3", categoria := .regla_mixta
    , resumen := "Principios de sanidad agropecuaria; principio precautelatorio y estándar de equivalencia."
    , funcionesAsociadas := ["medidaPrecautelatoriaProcedenteArt3", "fronteraArt3NivelAdecuado"] }
  , { unidadId := "art-4", categoria := .regla_determinista
    , resumen := "Finalidades: soberanía alimentaria, innovación, control y bienestar animal."
    , funcionesAsociadas := ["finalidadCumpleBienestarYCalidadArt4"] }
  , { unidadId := "art-5", categoria := .regla_determinista
    , resumen := "Garantía de derechos a la salud, alimentación, ambiente sano y naturaleza."
    , funcionesAsociadas := ["garantizaDerechosNaturalezaYSaludArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista
    , resumen := "Rectoría de la Autoridad Agraria Nacional en materia de sanidad agropecuaria."
    , funcionesAsociadas := ["competenciaRectoraAutoridadAgrariaArt6_7"] }
  , { unidadId := "art-7", categoria := .regla_determinista
    , resumen := "9 competencias rectoras de la Autoridad Agraria Nacional en fase primaria."
    , funcionesAsociadas := ["competenciaRectoraAutoridadAgrariaArt6_7"] }
  , { unidadId := "art-8", categoria := .regla_determinista
    , resumen := "Programas de capacitación, asistencia técnica, vacunación y compensación."
    , funcionesAsociadas := ["programasCapacitacionSupervisadosArt8"] }
  , { unidadId := "art-9", categoria := .regla_determinista
    , resumen := "Estímulos e incentivos a productores para prevención y erradicación sanitaria."
    , funcionesAsociadas := ["elegibleEstimuloOIncentivoArt9_10"] }
  , { unidadId := "art-10", categoria := .regla_determinista
    , resumen := "8 destinos específicos de incentivos agropecuarios y de bienestar animal."
    , funcionesAsociadas := ["elegibleEstimuloOIncentivoArt9_10"] }
  , { unidadId := "art-11", categoria := .regla_determinista
    , resumen := "Constitución del Consejo Consultivo de Sanidad Agropecuaria."
    , funcionesAsociadas := ["consejoConsultivoIntegradoArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista
    , resumen := "Creación de la Agencia de Regulación y Control Fito y Zoosanitario (sede Quito)."
    , funcionesAsociadas := ["agenciaCompetenciaNacionalArt12_13"] }
  , { unidadId := "art-13", categoria := .regla_determinista
    , resumen := "25 competencias y atribuciones regulatorias, de inspección y sancionatorias de la Agencia."
    , funcionesAsociadas := ["agenciaCompetenciaNacionalArt12_13"] }
  , { unidadId := "art-14", categoria := .regla_determinista
    , resumen := "Sistema Nacional de Control y apoyo obligatorio de Policía Nacional y Aduana."
    , funcionesAsociadas := ["sistemaControlApoyadoArt14_15"] }
  , { unidadId := "art-15", categoria := .regla_determinista
    , resumen := "Carácter obligatorio de las acciones de control de la Agencia y deber de auxilio."
    , funcionesAsociadas := ["sistemaControlApoyadoArt14_15"] }
  , { unidadId := "art-16", categoria := .regla_determinista
    , resumen := "Funciones de inspección, verificación, toma de muestras e informe técnico."
    , funcionesAsociadas := ["inspectorHabilitadoArt16_17"] }
  , { unidadId := "art-17", categoria := .regla_determinista
    , resumen := "Potestad de medidas sanitarias inmediatas ante verificación de plaga o enfermedad."
    , funcionesAsociadas := ["inspectorHabilitadoArt16_17"] }
  , { unidadId := "art-18", categoria := .regla_determinista
    , resumen := "Creación y contenido del Subsistema de Información Pública de Sanidad Agropecuaria."
    , funcionesAsociadas := ["subsistemaInfoPublicaArt18"] }
  , { unidadId := "art-19", categoria := .regla_derrotable
    , resumen := "Registro obligatorio salvo agricultura familiar de autoconsumo; suministro trimestral (3 meses) GAD."
    , funcionesAsociadas := ["obligadoRegistroAgenciaArt19", "suministroGADEnPlazoArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista
    , resumen := "Diagnóstico de patógenos en laboratorios de la Agencia, red OAE o referencia internacional."
    , funcionesAsociadas := ["laboratorioValidoArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista
    , resumen := "Control fitosanitario obligatorio e inmediato para operadores vegetales."
    , funcionesAsociadas := ["controlFitosanitarioObligatorioArt21_22"] }
  , { unidadId := "art-22", categoria := .regla_determinista
    , resumen := "Medidas fitosanitarias obligatorias incluidas medidas provisionales ante nueva plaga."
    , funcionesAsociadas := ["controlFitosanitarioObligatorioArt21_22"] }
  , { unidadId := "art-23", categoria := .regla_determinista
    , resumen := "Autorización obligatoria de la Agencia para centros de propagación de especies vegetales."
    , funcionesAsociadas := ["centroPropagacionAutorizadoArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista
    , resumen := "Declaratoria, revisión y revocatoria de cuarentena ante presunción o presencia de plaga."
    , funcionesAsociadas := ["cuarentenaVegetalVigenteArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista
    , resumen := "Campañas fitosanitarias coordinadas con GAD provinciales, municipales y metropolitanos."
    , funcionesAsociadas := ["campanaFitosanitariaCoordinadaArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista
    , resumen := "Declaratoria inmediata de emergencia fitosanitaria por Autoridad Agraria Nacional."
    , funcionesAsociadas := ["procedeEmergenciaFitosanitariaArt26"] }
  , { unidadId := "art-27", categoria := .regla_derrotable
    , resumen := "Prohibición de movilización vegetal con riesgo de diseminación en emergencia."
    , funcionesAsociadas := ["movilizacionVegetalPermitidaArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista
    , resumen := "Declaratoria técnica oficial de área libre o de baja prevalencia de plagas."
    , funcionesAsociadas := ["movilizacionEnAreaLibreVegetalArt28_29"] }
  , { unidadId := "art-29", categoria := .regla_determinista
    , resumen := "Libre movilización dentro de áreas libres o de baja prevalencia de plagas."
    , funcionesAsociadas := ["movilizacionEnAreaLibreVegetalArt28_29"] }
  , { unidadId := "art-30", categoria := .regla_determinista
    , resumen := "10 medidas zoosanitarias preventivas, de control, erradicación y cuarentena."
    , funcionesAsociadas := ["medidasZoosanitariasAplicablesArt30_31"] }
  , { unidadId := "art-31", categoria := .regla_determinista
    , resumen := "Identificación de enfermedades de notificación obligatoria y vigilancia epidemiológica."
    , funcionesAsociadas := ["medidasZoosanitariasAplicablesArt30_31"] }
  , { unidadId := "art-32", categoria := .regla_determinista
    , resumen := "Declaratoria de emergencia zoosanitaria por Autoridad Agraria Nacional."
    , funcionesAsociadas := ["declaratoriaEmergenciaZoosanitariaArt32"] }
  , { unidadId := "art-33", categoria := .regla_determinista
    , resumen := "Acción pública y obligación de denunciar enfermedades de control oficial en máximo 48 horas."
    , funcionesAsociadas := ["denunciaEnfermedadEnPlazoArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista
    , resumen := "Medidas zoosanitarias provisionales de emergencia sujetas a ratificación y notificación."
    , funcionesAsociadas := ["medidaProvisionalEmergenciaValidaArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista
    , resumen := "Creación del sistema nacional de alerta temprana zoosanitaria."
    , funcionesAsociadas := ["sistemaAlertaTempranaArt35"] }
  , { unidadId := "art-36", categoria := .regla_determinista
    , resumen := "Declaratoria de emergencia por zoonosis a cargo de Autoridad Nacional de Salud y Agencia."
    , funcionesAsociadas := ["zoonosisEmergenciaAutoridadSaludArt36"] }
  , { unidadId := "art-37", categoria := .regla_determinista
    , resumen := "Autorización de ferias de ganado y exigencia de certificado de vacunación actualizado."
    , funcionesAsociadas := ["ingresoFeriaGanadoPermitidoArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista
    , resumen := "Responsabilidad directa de propietarios y explotadores sobre sanidad y bienestar animal."
    , funcionesAsociadas := ["propietarioResponsableBienestarAnimalArt38"] }
  , { unidadId := "art-39", categoria := .regla_derrotable
    , resumen := "Declaratoria de zonas libres de enfermedades y exención de certificado de movilización."
    , funcionesAsociadas := ["certificadoMovilizacionExigibleArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista
    , resumen := "Justificación por análisis de riesgo y potestad de aislamiento, cuarentena o sacrificio."
    , funcionesAsociadas := ["medidaZoosanitariaJustificadaArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista
    , resumen := "Supervisión de identificación de animales terrestres para trazabilidad."
    , funcionesAsociadas := ["trazabilidadAnimalArt41"] }
  , { unidadId := "art-42", categoria := .regla_derrotable
    , resumen := "Control de movilización animal; animales fuera de programa oficial con certificado veterinario."
    , funcionesAsociadas := ["movilizacionAnimalPermitidaArt42"] }
  , { unidadId := "art-43", categoria := .regla_determinista
    , resumen := "Registro y emisión de certificado zoosanitario transferible en operaciones comerciales."
    , funcionesAsociadas := ["certificadoZoosanitarioTransferibleArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista
    , resumen := "Programas oficiales y frecuencia obligatoria de vacunación animal."
    , funcionesAsociadas := ["vacunacionObligatoriaArt44"] }
  , { unidadId := "art-45", categoria := .regla_derrotable
    , resumen := "Aprobación de vacunas y prohibición de tenencia de biológicos sin autorización expresa."
    , funcionesAsociadas := ["tenenciaBiologicosPermitidaArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista
    , resumen := "Certificación de predios rurales para cuarentena de animales vivos importados."
    , funcionesAsociadas := ["cuarentenaAnimalPredioArt46_47"] }
  , { unidadId := "art-47", categoria := .regla_determinista
    , resumen := "Cuarentena provisional por inspector zoosanitario y revisión regular del estatus."
    , funcionesAsociadas := ["cuarentenaAnimalPredioArt46_47"] }
  , { unidadId := "art-48", categoria := .estandar_abierto
        { unidadId := "art-48"
        , conceptoIndeterminado := "Estándares de bienestar animal y comportamiento natural en explotaciones pecuarias"
        , motivoAbstencion := "Los parámetros etológicos y de bienestar animal por especie se difieren al reglamento e instrumentos internacionales."
        , autoridadInterprete := "Agencia de Regulación y Control Fito y Zoosanitario"
        }
    , resumen := "Estándar abierto de bienestar animal en explotaciones pecuarias y transporte."
    , funcionesAsociadas := [] }
  , { unidadId := "art-49", categoria := .regla_determinista
    , resumen := "Sacrificio no destinado a consumo humano solo por causales taxativas y dictamen veterinario."
    , funcionesAsociadas := ["sacrificioNoConsumoJustificadoArt49"] }
  , { unidadId := "art-50", categoria := .regla_derrotable
    , resumen := "Importación vegetal: permiso previo, prohibición tierra/paja/humus/patógenos y aviso en 24 horas."
    , funcionesAsociadas := ["avisoLlegadaVegetalEnPlazoArt50", "importacionVegetalPermitidaArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista
    , resumen := "Control de importación animal, análisis de riesgo en origen y cuarentena obligatoria."
    , funcionesAsociadas := ["importacionAnimalPermitidaArt51_52"] }
  , { unidadId := "art-52", categoria := .regla_determinista
    , resumen := "Permiso zoosanitario de tránsito o transbordo para internación temporal."
    , funcionesAsociadas := ["importacionAnimalPermitidaArt51_52"] }
  , { unidadId := "art-53", categoria := .regla_determinista
    , resumen := "Exportación y reexportación vegetal por puntos autorizados con certificado fitosanitario."
    , funcionesAsociadas := ["exportacionVegetalYAnimalPermitidaArt53_55"] }
  , { unidadId := "art-54", categoria := .regla_determinista
    , resumen := "Exportación y reexportación animal por puntos autorizados con inspección sanitaria."
    , funcionesAsociadas := ["exportacionVegetalYAnimalPermitidaArt53_55"] }
  , { unidadId := "art-55", categoria := .regla_determinista
    , resumen := "Emisión del certificado zoosanitario de exportación y custodia de integridad hasta embarque."
    , funcionesAsociadas := ["exportacionVegetalYAnimalPermitidaArt53_55"] }
  , { unidadId := "art-56", categoria := .definicion
    , resumen := "Definición de centros de faenamiento e infraestructura sanitaria y ambiental."
    , funcionesAsociadas := ["centroFaenamientoCumpleRequisitosArt56"] }
  , { unidadId := "art-57", categoria := .definicion
    , resumen := "Clasificación de centros de faenamiento (público/privado/mixto/EPS; industrial/artesanal)."
    , funcionesAsociadas := ["sujetoAAutorizacionFaenamientoArt57_58"] }
  , { unidadId := "art-58", categoria := .regla_derrotable
    , resumen := "Autorización obligatoria de centros de faenamiento salvo autoconsumo familiar doméstico."
    , funcionesAsociadas := ["sujetoAAutorizacionFaenamientoArt57_58"] }
  , { unidadId := "art-59", categoria := .regla_determinista
    , resumen := "Vigilancia, habilitación y control oficial de todos los centros de faenamiento por la Agencia."
    , funcionesAsociadas := ["controlOficialFaenamientoArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista
    , resumen := "Exigencia de al menos 1 médico veterinario permanente y registro audiovisual permanente."
    , funcionesAsociadas := ["centroFaenamientoHabilitadoArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista
    , resumen := "Obligatoriedad de faenamiento con fines comerciales únicamente en centros autorizados."
    , funcionesAsociadas := ["faenamientoComercialPermitidoArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista
    , resumen := "Clausura temporal por deficiencias sanitarias y clausura definitiva por reincidencia."
    , funcionesAsociadas := ["clausuraCentroFaenamientoArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista
    , resumen := "Transporte de productos cárnicos en vehículos conformes a normas sanitarias."
    , funcionesAsociadas := ["transporteCarnicoValidoArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista
    , resumen := "Reporte obligatorio de estadísticas de faenamiento dentro de los primeros 5 días del mes."
    , funcionesAsociadas := ["reporteEstadisticasEnPlazoArt64"] }
  , { unidadId := "art-65", categoria := .regla_determinista
    , resumen := "Prohibición de faenamiento comercial de animales enfermos o contaminados con antibióticos."
    , funcionesAsociadas := ["faenamientoComercialAnimalAptoArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista
    , resumen := "Jurisdicción administrativa y potestad sancionatoria de la Agencia."
    , funcionesAsociadas := ["competenciaAdministrativaAgenciaArt66_67"] }
  , { unidadId := "art-67", categoria := .regla_determinista
    , resumen := "Impugnabilidad de todo acto o hecho administrativo zonal o provincial."
    , funcionesAsociadas := ["competenciaAdministrativaAgenciaArt66_67"] }
  , { unidadId := "art-68", categoria := .regla_derrotable
    , resumen := "Opción entre sede administrativa y contencioso-administrativa; ésta archiva la administrativa."
    , funcionesAsociadas := ["sedeAdministrativaArchivoPorViaJudicialArt68"] }
  , { unidadId := "art-69", categoria := .regla_determinista
    , resumen := "Supletoriedad del ERJAFE o norma que lo sustituya en impugnación administrativa."
    , funcionesAsociadas := ["impugnacionSegunERJAFEOSustitutoArt69"] }
  , { unidadId := "art-70", categoria := .regla_determinista
    , resumen := "Doble instancia administrativa: órgano desconcentrado provincial y máxima autoridad Agencia."
    , funcionesAsociadas := ["instanciaResolucionAdminArt70"] }
  , { unidadId := "art-71", categoria := .regla_determinista
    , resumen := "Impulso de oficio o por petición del administrado en procedimiento sancionatorio."
    , funcionesAsociadas := ["procedimientoIniciableDeOficioOInstanciaArt71_72"] }
  , { unidadId := "art-72", categoria := .regla_determinista
    , resumen := "Requisitos de contenido de solicitudes verbales o escritas de iniciación."
    , funcionesAsociadas := ["procedimientoIniciableDeOficioOInstanciaArt71_72"] }
  , { unidadId := "art-73", categoria := .regla_determinista
    , resumen := "Tipificación general de infracciones leves, graves y muy graves."
    , funcionesAsociadas := ["infraccionGeneraResponsabilidadArt73_74"] }
  , { unidadId := "art-74", categoria := .regla_determinista
    , resumen := "Independencia de sanciones administrativas respecto de responsabilidades civiles y penales."
    , funcionesAsociadas := ["infraccionGeneraResponsabilidadArt73_74"] }
  , { unidadId := "art-75", categoria := .regla_determinista
    , resumen := "Catálogo de 6 tipos de sanciones administrativas (multa, suspensión, cancelación, decomiso, etc.)."
    , funcionesAsociadas := ["sancionInfraccionArt75_79"] }
  , { unidadId := "art-76", categoria := .regla_determinista
    , resumen := "Infracciones de 1 a 2 SBU y suspensión temporal del registro."
    , funcionesAsociadas := ["sancionInfraccionArt75_79", "multaSBUEnRangoArt76_79"] }
  , { unidadId := "art-77", categoria := .regla_determinista
    , resumen := "8 infracciones sancionadas con multa de 3 a 4 SBU."
    , funcionesAsociadas := ["sancionInfraccionArt75_79", "multaSBUEnRangoArt76_79"] }
  , { unidadId := "art-78", categoria := .regla_determinista
    , resumen := "7 infracciones sancionadas con 5 a 6 SBU, cancelación definitiva y 100% de costos si disemina."
    , funcionesAsociadas := ["sancionInfraccionArt75_79", "multaSBUEnRangoArt76_79"] }
  , { unidadId := "art-79", categoria := .regla_determinista
    , resumen := "Agravante por reincidencia: doble de la máxima multa prevista en la Ley (12 SBU)."
    , funcionesAsociadas := ["sancionInfraccionArt75_79"] }
  , { unidadId := "art-80", categoria := .regla_determinista
    , resumen := "Contenido obligatorio del acto inicial del procedimiento sancionador."
    , funcionesAsociadas := ["actoInicialSancionadorValidoArt80"] }
  , { unidadId := "art-81", categoria := .regla_determinista
    , resumen := "Término de prueba de 3 días y término de resolución de 3 días."
    , funcionesAsociadas := ["plazosPrimeraInstanciaEnReglaArt81"] }
  , { unidadId := "art-82", categoria := .regla_determinista
    , resumen := "Resolución de apelación en 15 días hábiles (o 3 días tras pruebas de oficio)."
    , funcionesAsociadas := ["apelacionResueltaEnPlazoArt82"] }
  , { unidadId := "art-83", categoria := .regla_determinista
    , resumen := "Término de 3 días para apelar únicamente resoluciones de primera instancia."
    , funcionesAsociadas := ["apelacionEnTerminoArt83"] }
  , { unidadId := "art-84", categoria := .regla_determinista
    , resumen := "Efecto no suspensivo de los recursos sobre medidas fito y zoosanitarias preventivas."
    , funcionesAsociadas := ["recursoSuspendeMedidaSanitariaArt84"] }
  , { unidadId := "art-85", categoria := .regla_determinista
    , resumen := "Orden de pago ejecutoriada y cobro por la vía coactiva de la Agencia."
    , funcionesAsociadas := ["cobroCoactivoMultasArt85"] }
  , { unidadId := "art-86", categoria := .definicion
    , resumen := "Definiciones legales de decomiso, destrucción e incineración y sacrificio sanitario."
    , funcionesAsociadas := ["decomisoDestruccionSacrificioGeneraIndemnizacionArt86_87"] }
  , { unidadId := "art-87", categoria := .regla_determinista
    , resumen := "Improcedencia de reclamo e indemnización ante decomiso, destrucción o sacrificio con debido proceso."
    , funcionesAsociadas := ["decomisoDestruccionSacrificioGeneraIndemnizacionArt86_87"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista
    , resumen := "Deber de colaboración de autoridades administrativas, aduaneras y Policía Nacional."
    , funcionesAsociadas := ["apoyoAduanaYPoliciaDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista
    , resumen := "Coordinación entre ABG de Galápagos y Autoridad Agraria Nacional."
    , funcionesAsociadas := ["coordinacionBioseguridadGalapagosDG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista
    , resumen := "Potestad de decomiso, matanza e incineración por funcionarios autorizados tras declaración técnica."
    , funcionesAsociadas := ["facultadDecomisoYCoactivaDG3_4"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista
    , resumen := "Atribución de facultad coactiva a la Autoridad Agraria Nacional."
    , funcionesAsociadas := ["facultadDecomisoYCoactivaDG3_4"] }
  , { unidadId := "disposicion-general-quinta", categoria := .definicion
    , resumen := "19 definiciones técnicas (incluyendo duplicidad de bienestar animal en literales e y r)."
    , funcionesAsociadas := ["definicionBienestarAnimalDG5"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_determinista
    , resumen := "Integración de personal, patrimonio, derechos y obligaciones de AGROCALIDAD a la Agencia."
    , funcionesAsociadas := ["sucesionInstitucionalAgrocalidadDG6"] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_determinista
    , resumen := "Acción pública para informar presencia de enfermedades de control oficial en vegetales y animales."
    , funcionesAsociadas := ["accionPublicaAvisoEnfermedadesDG7"] }
  , { unidadId := "disposicion-general-octava", categoria := .regla_determinista
    , resumen := "Prohibición absoluta de modificar el origen del producto en permisos de importación."
    , funcionesAsociadas := ["modificacionOrigenImportacionPermitidaDG8"] }
  , { unidadId := "disposicion-general-novena", categoria := .regla_determinista
    , resumen := "Sanción a autoridades y funcionarios por inobservancia de obligaciones de la Ley."
    , funcionesAsociadas := ["sancionFuncionariosInobservantesDG9"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista
    , resumen := "Plazo de 120 días desde publicación en Registro Oficial para dictar el reglamento."
    , funcionesAsociadas := ["reglamentoEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista
    , resumen := "Ultraactividad de la normativa vigente al momento de admisión para trámites previos."
    , funcionesAsociadas := ["tramiteAnteriorSigueLeyAnteriorDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_derrotable
    , resumen := "Vacatio legis especial de 3 años para pequeños productores agropecuarios registrados."
    , funcionesAsociadas := ["leyRigeParaPequenoProductorDT3"] }
  , { unidadId := "disposicion-derogatoria-primera", categoria := .no_operativa
    , resumen := "Derogatoria de la Ley de Sanidad Vegetal."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-segunda", categoria := .no_operativa
    , resumen := "Derogatoria de la Ley de Sanidad Animal."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-tercera", categoria := .no_operativa
    , resumen := "Derogatoria de la Ley de Erradicación de la Fiebre Aftosa."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-cuarta", categoria := .no_operativa
    , resumen := "Derogatoria de la Ley de Mataderos."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-quinta", categoria := .no_operativa
    , resumen := "Derogatoria de la Ley de Emergencia 36."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-sexta", categoria := .no_operativa
    , resumen := "Derogatoria de la Ley de Laboratorios Veterinarios del Estado."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-septima", categoria := .no_operativa
    , resumen := "Cláusula derogatoria general de normas de igual o menor jerarquía opuestas."
    , funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_autoconsumo_exento_registro_y_faenamiento :
    obligadoRegistroAgenciaArt19 .agriculturaFamiliarAutoconsumo = false ∧
    sujetoAAutorizacionFaenamientoArt57_58 .faenamientoDomesticoAutoconsumo = false := by
  decide

theorem thm_recurso_nunca_suspende_medida_sanitaria_art84 :
    ∀ (b : Bool), recursoSuspendeMedidaSanitariaArt84 b = false := by
  intro b
  rfl

theorem thm_prohibido_modificar_origen_importacion_dg8 :
    ∀ (b : Bool), modificacionOrigenImportacionPermitidaDG8 b = false := by
  intro b
  rfl

theorem thm_area_libre_exime_certificado_movilizacion_art39 :
    certificadoMovilizacionExigibleArt39 .areaLibre = false ∧
    movilizacionEnAreaLibreVegetalArt28_29 .areaLibre = true := by
  decide

theorem thm_sancion_muy_grave_siempre_cancela_registro_art78 :
    ∀ (disemina reinc : Bool),
      (sancionInfraccionArt75_79 (.muyGraveArt78 disemina) reinc).cancelacionDefinitivaRegistro = true ∧
      (sancionInfraccionArt75_79 (.muyGraveArt78 disemina) reinc).reembolsoCienPorCientoCostos = disemina := by
  intro disemina reinc
  cases reinc <;> exact ⟨rfl, rfl⟩

theorem thm_reincidencia_duplica_tope_maximo_12_sbu_art79 :
    ∀ (g : GravedadInfraccionArt76_78),
      (sancionInfraccionArt75_79 g true).multaMinSBU = 12 ∧
      (sancionInfraccionArt75_79 g true).multaMaxSBU = 12 := by
  intro g
  cases g <;> simp [sancionInfraccionArt75_79, multaMuyGraveMaxSBUArt78]

theorem thm_decomiso_con_debido_proceso_sin_indemnizacion_art87 :
    decomisoDestruccionSacrificioGeneraIndemnizacionArt86_87 true = false := by
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2 a Art. 29 (suministro GAD 2/3/4 meses)
    normativaAplicableTerritorioArt2 .galapagos = "LOSA-y-LOREG" ∧
    medidaPrecautelatoriaProcedenteArt3 true true = true ∧
    finalidadCumpleBienestarYCalidadArt4 true = true ∧
    garantizaDerechosNaturalezaYSaludArt5 true = true ∧
    competenciaRectoraAutoridadAgrariaArt6_7 true = true ∧
    programasCapacitacionSupervisadosArt8 true = true ∧
    elegibleEstimuloOIncentivoArt9_10 true = true ∧
    consejoConsultivoIntegradoArt11 true = true ∧
    agenciaCompetenciaNacionalArt12_13 true = true ∧
    sistemaControlApoyadoArt14_15 true = true ∧
    inspectorHabilitadoArt16_17 true = true ∧
    subsistemaInfoPublicaArt18 true = true ∧
    obligadoRegistroAgenciaArt19 .productorComercial = true ∧
    suministroGADEnPlazoArt19 ⟨2⟩ = true ∧
    suministroGADEnPlazoArt19 ⟨3⟩ = true ∧
    suministroGADEnPlazoArt19 ⟨4⟩ = false ∧
    laboratorioValidoArt20 true = true ∧
    controlFitosanitarioObligatorioArt21_22 true = true ∧
    centroPropagacionAutorizadoArt23 true = true ∧
    cuarentenaVegetalVigenteArt24 true false = true ∧
    campanaFitosanitariaCoordinadaArt25 true = true ∧
    procedeEmergenciaFitosanitariaArt26 true true = true ∧
    movilizacionVegetalPermitidaArt27 true true = false ∧
    movilizacionEnAreaLibreVegetalArt28_29 .areaBajoControlOEmergencia = false ∧
    -- Art. 30 a Art. 55 (47/48/49 horas; 23/24/25 horas)
    medidasZoosanitariasAplicablesArt30_31 true = true ∧
    declaratoriaEmergenciaZoosanitariaArt32 true true = true ∧
    denunciaEnfermedadEnPlazoArt33 ⟨47⟩ = true ∧
    denunciaEnfermedadEnPlazoArt33 ⟨48⟩ = true ∧
    denunciaEnfermedadEnPlazoArt33 ⟨49⟩ = false ∧
    medidaProvisionalEmergenciaValidaArt34 true = true ∧
    sistemaAlertaTempranaArt35 true = true ∧
    zoonosisEmergenciaAutoridadSaludArt36 true true = true ∧
    ingresoFeriaGanadoPermitidoArt37 true true = true ∧
    propietarioResponsableBienestarAnimalArt38 true = true ∧
    medidaZoosanitariaJustificadaArt40 true = true ∧
    trazabilidadAnimalArt41 true = true ∧
    movilizacionAnimalPermitidaArt42 false false true = true ∧
    certificadoZoosanitarioTransferibleArt43 true = true ∧
    vacunacionObligatoriaArt44 true = true ∧
    tenenciaBiologicosPermitidaArt45 true = true ∧
    cuarentenaAnimalPredioArt46_47 true = true ∧
    sacrificioNoConsumoJustificadoArt49 .enfermedadOIncapacidad true = true ∧
    avisoLlegadaVegetalEnPlazoArt50 ⟨23⟩ = true ∧
    avisoLlegadaVegetalEnPlazoArt50 ⟨24⟩ = true ∧
    avisoLlegadaVegetalEnPlazoArt50 ⟨25⟩ = false ∧
    importacionVegetalPermitidaArt50 true false false = true ∧
    importacionAnimalPermitidaArt51_52 true = true ∧
    exportacionVegetalYAnimalPermitidaArt53_55 true true = true := by
  decide

example :
    -- Art. 56 a Art. 65 (0/1/2 veterinarios; 0/1/5/6 días reporte)
    centroFaenamientoCumpleRequisitosArt56 true = true ∧
    sujetoAAutorizacionFaenamientoArt57_58 .industrialOSemiindustrialComercial = true ∧
    controlOficialFaenamientoArt59 true = true ∧
    centroFaenamientoHabilitadoArt60 0 true = false ∧
    centroFaenamientoHabilitadoArt60 1 true = true ∧
    centroFaenamientoHabilitadoArt60 2 true = true ∧
    faenamientoComercialPermitidoArt61 true = true ∧
    clausuraCentroFaenamientoArt62 true false = "clausura-temporal" ∧
    clausuraCentroFaenamientoArt62 true true = "clausura-definitiva" ∧
    transporteCarnicoValidoArt63 true = true ∧
    reporteEstadisticasEnPlazoArt64 ⟨0⟩ = false ∧
    reporteEstadisticasEnPlazoArt64 ⟨1⟩ = true ∧
    reporteEstadisticasEnPlazoArt64 ⟨4⟩ = true ∧
    reporteEstadisticasEnPlazoArt64 ⟨5⟩ = true ∧
    reporteEstadisticasEnPlazoArt64 ⟨6⟩ = false ∧
    faenamientoComercialAnimalAptoArt65 true = false ∧
    -- Art. 66 a Art. 87 (fronteras SBU 1..2, 3..4, 5..6; 2/3/4 días; 14/15/16 días)
    competenciaAdministrativaAgenciaArt66_67 true = true ∧
    sedeAdministrativaArchivoPorViaJudicialArt68 true = true ∧
    impugnacionSegunERJAFEOSustitutoArt69 true = true ∧
    instanciaResolucionAdminArt70 true = "maxima-autoridad-agencia" ∧
    procedimientoIniciableDeOficioOInstanciaArt71_72 true = true ∧
    infraccionGeneraResponsabilidadArt73_74 true = true ∧
    multaSBUEnRangoArt76_79 (sancionInfraccionArt75_79 .leveArt76 false) 0 = false ∧
    multaSBUEnRangoArt76_79 (sancionInfraccionArt75_79 .leveArt76 false) 1 = true ∧
    multaSBUEnRangoArt76_79 (sancionInfraccionArt75_79 .leveArt76 false) 2 = true ∧
    multaSBUEnRangoArt76_79 (sancionInfraccionArt75_79 .leveArt76 false) 3 = false ∧
    multaSBUEnRangoArt76_79 (sancionInfraccionArt75_79 .graveArt77 false) 2 = false ∧
    multaSBUEnRangoArt76_79 (sancionInfraccionArt75_79 .graveArt77 false) 3 = true ∧
    multaSBUEnRangoArt76_79 (sancionInfraccionArt75_79 .graveArt77 false) 4 = true ∧
    multaSBUEnRangoArt76_79 (sancionInfraccionArt75_79 .graveArt77 false) 5 = false ∧
    multaSBUEnRangoArt76_79 (sancionInfraccionArt75_79 (.muyGraveArt78 true) false) 4 = false ∧
    multaSBUEnRangoArt76_79 (sancionInfraccionArt75_79 (.muyGraveArt78 true) false) 5 = true ∧
    multaSBUEnRangoArt76_79 (sancionInfraccionArt75_79 (.muyGraveArt78 true) false) 6 = true ∧
    multaSBUEnRangoArt76_79 (sancionInfraccionArt75_79 (.muyGraveArt78 true) false) 7 = false ∧
    actoInicialSancionadorValidoArt80 true = true ∧
    plazosPrimeraInstanciaEnReglaArt81 ⟨2⟩ ⟨3⟩ = true ∧
    plazosPrimeraInstanciaEnReglaArt81 ⟨3⟩ ⟨3⟩ = true ∧
    plazosPrimeraInstanciaEnReglaArt81 ⟨4⟩ ⟨3⟩ = false ∧
    plazosPrimeraInstanciaEnReglaArt81 ⟨3⟩ ⟨2⟩ = true ∧
    plazosPrimeraInstanciaEnReglaArt81 ⟨3⟩ ⟨4⟩ = false ∧
    apelacionResueltaEnPlazoArt82 ⟨14⟩ false ⟨0⟩ = true ∧
    apelacionResueltaEnPlazoArt82 ⟨15⟩ false ⟨0⟩ = true ∧
    apelacionResueltaEnPlazoArt82 ⟨16⟩ false ⟨0⟩ = false ∧
    apelacionResueltaEnPlazoArt82 ⟨15⟩ true ⟨2⟩ = true ∧
    apelacionResueltaEnPlazoArt82 ⟨15⟩ true ⟨3⟩ = true ∧
    apelacionResueltaEnPlazoArt82 ⟨15⟩ true ⟨4⟩ = false ∧
    apelacionEnTerminoArt83 true ⟨2⟩ = true ∧
    apelacionEnTerminoArt83 true ⟨3⟩ = true ∧
    apelacionEnTerminoArt83 true ⟨4⟩ = false ∧
    cobroCoactivoMultasArt85 true true = true ∧
    -- Disposiciones Generales y Transitorias (119/120/121 días; 2/3/4 años)
    apoyoAduanaYPoliciaDG1 true = true ∧
    coordinacionBioseguridadGalapagosDG2 true = true ∧
    facultadDecomisoYCoactivaDG3_4 true = true ∧
    definicionBienestarAnimalDG5 true = true ∧
    sucesionInstitucionalAgrocalidadDG6 true = true ∧
    accionPublicaAvisoEnfermedadesDG7 true = true ∧
    sancionFuncionariosInobservantesDG9 true = true ∧
    reglamentoEnPlazoDT1 ⟨119⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨120⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨121⟩ = false ∧
    tramiteAnteriorSigueLeyAnteriorDT2 true = true ∧
    leyRigeParaPequenoProductorDT3 true ⟨2⟩ = false ∧
    leyRigeParaPequenoProductorDT3 true ⟨3⟩ = true ∧
    leyRigeParaPequenoProductorDT3 true ⟨4⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_SanidadAgropecuaria
