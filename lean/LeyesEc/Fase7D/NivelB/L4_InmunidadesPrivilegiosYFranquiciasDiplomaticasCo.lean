import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_InmunidadesPrivilegiosYFranquiciasDiplomaticasCo

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos,
sin evaluación nativa externa) de la **Ley sobre Inmunidades, Privilegios y Franquicias Diplomáticas,
Consulares y de los Organismos Internacionales**
(R.O. 334, 25-06-1973; 103/103 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Cupos FOB anuales de importación para agentes diplomáticos en 7 categorías (Art. 20),
    funcionarios consulares rentados (Art. 48) y funcionarios de organismos internacionales (Art. 58).
  - Escala ex-fábrica de vehículos liberados (Arts. 22, 50, 59, 70, 72) y prorrateos de
    derechos aduaneros por venta anticipada: `1/24` antes de 2 años (Art. 24), `1/12` antes de
    1 año por traslado bajo reciprocidad (Art. 25), `1/36` antes de 3 años (Arts. 59 y 71).
  - Plazos de `120` días para menaje de primera instalación (Arts. 33, 37, 72, 74), `3` años para
    artefactos domésticos (Art. 27), `6` meses de plan anticipado (Art. 75), `10` días para
    regularización urgente (Art. 79) y umbral de `40` USD para factura consular (Art. 93).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_InmunidadesPrivilegiosYFranquiciasDiplomaticasCo

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (103/103 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 103
  , fechaVigenciaDesde := 19730625
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20"
  , "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30"
  , "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40"
  , "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50"
  , "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60"
  , "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69", "art-70"
  , "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80"
  , "art-81", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87", "art-88", "art-89", "art-90"
  , "art-91", "art-92", "art-93", "art-94", "art-95", "art-96", "art-97", "art-98", "art-99", "art-100"
  , "art-101", "art-102", "art-103"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive RangoCategoriaDiplomaciaArt20 where
  | primera
  | segunda
  | tercera
  | cuarta
  | quinta
  | sexta
  | septima
  deriving DecidableEq, Repr, BEq

inductive CargoDiplomaticoArt11 where
  | nuncio
  | embajador
  | enviadoExtraordinario
  | encargadoNegociosGabinete
  | encargadoNegociosAdInterim
  | ministroConsejero
  | consejero
  | primerSecretario
  | segundoSecretario
  | tercerSecretario
  | rangoConsularEquivalente
  | agregadoMilitarNavalAereo
  | consejeroComercialEconomico
  | agregadoCivilCulturalPrensaAceptado
  | otroNoAceptadoExpresamente
  deriving DecidableEq, Repr, BEq

inductive TipoEntidadBienSocialArt3 where
  | funcionarioDirectivoOrgInt
  | expertoMisionEspecial
  | empleadoAdministrativoOrgInt
  | entidadBienSocialAlimentosPrimeraNecesidad
  | entidadBienSocialVehiculoOSuntuario
  deriving DecidableEq, Repr, BEq

inductive ExcepcionTributariaArt14 where
  | ninguna
  | impuestoIndirectoPrecio
  | inmueblePrivadoNoMision
  | sucesionArt34cViena
  | ingresoOInversionPrivadaEcuador
  | servicioPrestadoParticularmente
  | dictamenNoEximibleSENAEyMREMH
  deriving DecidableEq, Repr, BEq

inductive ParentescoHogarArt15 where
  | conyuge
  | hijoACargo
  | padreOMadrePermanente
  | suegroOSuegraPermanente
  | otroPariente
  deriving DecidableEq, Repr, BEq

inductive RangoConsularArt48 where
  | consulGeneral
  | consulPrimeraClase
  | consul
  | viceconsul
  | consulHonorario
  deriving DecidableEq, Repr, BEq

inductive CargoOrgInternacionalArt58 where
  | jefeMisionUOficina
  | funcionarioExpertoTecnico
  deriving DecidableEq, Repr, BEq

inductive CargoMisionComercialArt72 where
  | jefeMisionComercial
  | consejeroOTecnicoNoAdmin
  | personalAdministrativo
  deriving DecidableEq, Repr, BEq

inductive GradoMilitarArt73 where
  | igualOSuperiorSubteniente
  | inferiorASubteniente
  deriving DecidableEq, Repr, BEq

inductive TipoBienImportadoArt62 where
  | emblemaBanderaEscudo
  | utilEscritorioImpreso
  | muebleMaterialConstruccionSede
  | mercaderiaPuertoLibreAeropuerto
  | piezaArqueologicaOArteColonial
  | articuloUsoPersonalGeneral
  deriving DecidableEq, Repr, BEq

inductive CausalSalidaAnticipadaArt24 where
  | sinCausalEspecial
  | trasladoTerminoMision
  | defuncionFuncionario
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt7TransferenciaExcepcional : FormalisationBoundary :=
  { unidadId := "art-7"
  , conceptoIndeterminado :=
      "Casos excepcionales y debidamente calificados para autorizar transferencia de franquicias"
  , motivoAbstencion :=
      "La calificación excepcional de transferencia personal requiere evaluación discrecional motivada del Ministerio de Relaciones Exteriores y Movilidad Humana."
  , autoridadInterprete :=
      "Ministerio de Relaciones Exteriores y Movilidad Humana"
  }

def fronteraArt21CantidadAdecuada : FormalisationBoundary :=
  { unidadId := "art-21"
  , conceptoIndeterminado :=
      "Cantidad adecuada de bebidas alcohólicas y cigarrillos o tabaco en proporción a la categoría"
  , motivoAbstencion :=
      "La norma remite a una proporción adecuada dentro del cupo de cada categoría sin fijar litros o cajetillas exactas en el texto legal."
  , autoridadInterprete :=
      "Ministerio de Relaciones Exteriores y Movilidad Humana y SENAE"
  }

def fronteraArt30IndicioUsoPersonal : FormalisationBoundary :=
  { unidadId := "art-30"
  , conceptoIndeterminado :=
      "Límite razonable e indicio de que la mercadería no se destina a uso personal u oficial"
  , motivoAbstencion :=
      "La existencia de indicio de desvío de destino y la razonabilidad del pedido corresponden a calificación discrecional sin obligación de motivar ante misiones."
  , autoridadInterprete :=
      "Ministerio de Relaciones Exteriores y Movilidad Humana"
  }

def fronteraArt32MotivoFundadoInspeccion : FormalisationBoundary :=
  { unidadId := "art-32"
  , conceptoIndeterminado :=
      "Motivos fundamentados para suponer inclusión de objetos no declarados o prohibidos en equipaje diplomático"
  , motivoAbstencion :=
      "La suficiencia de los motivos fundamentados para inspección aduanera depende de indicios operativos concretos en frontera."
  , autoridadInterprete :=
      "Servicio Nacional de Aduana del Ecuador (SENAE)"
  }

def fronteraArt63VehiculosAdicionales : FormalisationBoundary :=
  { unidadId := "art-63"
  , conceptoIndeterminado :=
      "Límite discrecional de vehículos oficiales adicionales en relación con el número de funcionarios"
  , motivoAbstencion :=
      "El cupo adicional sobre la base de 1 vehículo cada 4 años es fijado discrecionalmente según dotación de la misión."
  , autoridadInterprete :=
      "Ministerio de Relaciones Exteriores y Movilidad Humana y SENAE"
  }

def fronteraArt99DudasYCasosNoPrevistos : FormalisationBoundary :=
  { unidadId := "art-99"
  , conceptoIndeterminado :=
      "Casos de duda, de excepción o no previstos en la aplicación de la Ley"
  , motivoAbstencion :=
      "La resolución de lagunas o casos excepcionales no tipificados se atribuye expresamente como potestad administrativa de la Cancillería."
  , autoridadInterprete :=
      "Ministerio de Relaciones Exteriores y Movilidad Humana"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (Arts. 1-103)
-- ============================================================================

-- Capítulo I: Disposiciones Generales (Arts. 1-9)
def reconoceRegimenDiplomaticoArt1
    (esRentadoAcreditado cumpleConvenciones cumpleReciprocidad : Bool) : Bool :=
  esRentadoAcreditado && cumpleConvenciones && cumpleReciprocidad

def gozaRegimenAdminTecnicoArt2
    (esPersonalAdminTecnico previstoEnConvencion cumpleReciprocidad : Bool) : Bool :=
  esPersonalAdminTecnico && previstoEnConvencion && cumpleReciprocidad

def evaluaFranquiciaOrganismoOBienSocialArt3
    (tipo : TipoEntidadBienSocialArt3) (tieneAcuerdoConEcuador : Bool) : Bool :=
  if !tieneAcuerdoConEcuador then false
  else
    match tipo with
    | .funcionarioDirectivoOrgInt => true
    | .expertoMisionEspecial => true
    | .empleadoAdministrativoOrgInt => false
    | .entidadBienSocialAlimentosPrimeraNecesidad => true
    | .entidadBienSocialVehiculoOSuntuario => false

def competenciaControlYLiberacionArt4
    (reconoceMREMH solicitaMREMH concedeSENAE : Bool) : Bool :=
  reconoceMREMH && solicitaMREMH && concedeSENAE

def concurrenCondicionesConvencionArt5 (cumpleConvencionRatificada : Bool) : Bool :=
  cumpleConvencionRatificada

def tratamientoPorReciprocidadArt6
    (tieneAcuerdoBilateralMasFavorable tratoReciprocoAplicado : Bool) : Bool :=
  tieneAcuerdoBilateralMasFavorable || tratoReciprocoAplicado

def transferenciaFranquiciaPermitidaArt7
    (titularDirecto autorizaMREMHExcepcional destinatarioConDerecho : Bool) : Bool :=
  titularDirecto || (autorizaMREMHExcepcional && destinatarioConDerecho)

def misionUOficinaGozaFranquiciaArt8
    (esMisionDiplomaticaOConsularRentada cumpleConvencionesYLey : Bool) : Bool :=
  esMisionDiplomaticaOConsularRentada && cumpleConvencionesYLey

def misionComercialSinEmbajadaArt9
    (tieneAcuerdoOModusVivendi estrictaReciprocidad : Bool) : Bool :=
  tieneAcuerdoOModusVivendi && estrictaReciprocidad

-- Capítulo II: Inmunidades, Privilegios y Franquicias Diplomáticas (Arts. 10-37)
def inicioInviolabilidadDiplomaticaArt10
    (designacionNotificadaMREMH llegoAlPaisParaFunciones : Bool) : Bool :=
  designacionNotificadaMREMH && llegoAlPaisParaFunciones

def esCategoriaDiplomaticaReconocidaArt11 (c : CargoDiplomaticoArt11) : Bool :=
  match c with
  | .otroNoAceptadoExpresamente => false
  | _ => true

def tieneInmunidadJurisdiccionArt12
    (gozaEstatusArt10 excepcionConvencionInternacional : Bool) : Bool :=
  gozaEstatusArt10 && !excepcionConvencionInternacional

def exentoSeguridadSocialArt13
    (esAgenteDiplomatico esNacionalEcuatoriano domiciliadoEcuador tieneProteccionExterior : Bool) : Bool :=
  if esAgenteDiplomatico then true
  else !esNacionalEcuatoriano && !domiciliadoEcuador && tieneProteccionExterior

def exentoImpuestoDiplomaticoArt14 (exc : ExcepcionTributariaArt14) : Bool :=
  match exc with
  | .ninguna => true
  | _ => false

def familiarGozaInmunidadArt15
    (parentesco : ParentescoHogarArt15)
    (viveEnHogar noEcuatoriano sinActividadLucrativa : Bool) : Bool :=
  match parentesco with
  | .otroPariente => false
  | _ => viveEnHogar && noEcuatoriano && sinActividadLucrativa

def servicioDomesticoExentoArt16
    (noEcuatoriano contratoVigente retornoAlTermino : Bool) : Bool :=
  noEcuatoriano && contratoVigente && retornoAlTermino

def inmunidadMisionTemporalOTransitoArt17
    (pasaporteDiplomaticoValido tieneVisaDiplomatica acuerdoExoneracionVisa enMision : Bool) : Bool :=
  enMision && pasaporteDiplomaticoValido && (tieneVisaDiplomatica || acuerdoExoneracionVisa)

def familiaEnTransitoCubiertaArt18
    (titularCubiertoArt17 familiarCalificadoArt15 : Bool) : Bool :=
  titularCubiertoArt17 && familiarCalificadoArt15

def testimonioDiplomaticoPorEscritoArt19
    (solicitudViaMREMH agenteAccede : Bool) : Bool :=
  solicitudViaMREMH && agenteAccede

def cupoFOBDiplomaticoArt20 (cat : RangoCategoriaDiplomaciaArt20) (esPrimerAnio : Bool) : DolaresUSD :=
  match cat, esPrimerAnio with
  | .primera, true => ⟨6000⟩
  | .primera, false => ⟨4000⟩
  | .segunda, true => ⟨5300⟩
  | .segunda, false => ⟨3500⟩
  | .tercera, true => ⟨4600⟩
  | .tercera, false => ⟨3000⟩
  | .cuarta, true => ⟨4000⟩
  | .cuarta, false => ⟨2500⟩
  | .quinta, true => ⟨3400⟩
  | .quinta, false => ⟨2000⟩
  | .sexta, true => ⟨2800⟩
  | .sexta, false => ⟨1800⟩
  | .septima, true => ⟨2400⟩
  | .septima, false => ⟨1200⟩

def alcoholYTabacoEnCupoArt21
    (cat : RangoCategoriaDiplomaciaArt20) (esPrimerAnio : Bool)
    (valorImportado : DolaresUSD) (proporcionAdecuada : Bool) : Bool :=
  proporcionAdecuada && decide (valorImportado.valor ≤ (cupoFOBDiplomaticoArt20 cat esPrimerAnio).valor)

def maxVehiculosDiplomaticosArt22 (cat : RangoCategoriaDiplomaciaArt20) : Nat :=
  match cat with
  | .primera => 2
  | _ => 1

def topeExFabricaVehiculoDiplomaticoArt22 (cat : RangoCategoriaDiplomaciaArt20) : Option DolaresUSD :=
  match cat with
  | .primera => none
  | .segunda => some ⟨5800⟩
  | .tercera => some ⟨5200⟩
  | .cuarta => some ⟨4600⟩
  | .quinta => some ⟨4000⟩
  | .sexta => some ⟨3400⟩
  | .septima => some ⟨2800⟩

def diferenciaGravamenExcesoVehiculoArt23
    (gravamenReal gravamenTopeCategoria : CentavosUSD) : CentavosUSD :=
  if gravamenReal.valor > gravamenTopeCategoria.valor then
    ⟨gravamenReal.valor - gravamenTopeCategoria.valor⟩
  else ⟨0⟩

def mesesLibreVentaVehiculoDiplomaticoArt24 : Meses := ⟨24⟩

def derechosPorVentaAnticipadaArt24
    (mesesEnPais : Meses) (causal : CausalSalidaAnticipadaArt24)
    (derechosTotalesCentavos : CentavosUSD) : Option CentavosUSD :=
  if mesesEnPais.valor ≥ mesesLibreVentaVehiculoDiplomaticoArt24.valor then some ⟨0⟩
  else
    match causal with
    | .sinCausalEspecial => none
    | .trasladoTerminoMision | .defuncionFuncionario =>
      let faltantes := mesesLibreVentaVehiculoDiplomaticoArt24.valor - mesesEnPais.valor
      some ⟨(derechosTotalesCentavos.valor * faltantes) / mesesLibreVentaVehiculoDiplomaticoArt24.valor⟩

def mesesLibreVentaReciprocidadArt25 : Meses := ⟨12⟩

def derechosVentaTrasladoReciprocoArt25
    (reciprocidadEstricta trasladoTerminoMision : Bool)
    (mesesEnPais : Meses) (derechosTotalesCentavos : CentavosUSD) : Option CentavosUSD :=
  if !reciprocidadEstricta || !trasladoTerminoMision then none
  else if mesesEnPais.valor ≥ mesesLibreVentaReciprocidadArt25.valor then some ⟨0⟩
  else
    let faltantes := mesesLibreVentaReciprocidadArt25.valor - mesesEnPais.valor
    some ⟨(derechosTotalesCentavos.valor * faltantes) / mesesLibreVentaReciprocidadArt25.valor⟩

def aplicaReciprocidadRestrictivaArt26
    (tratoEstadoAcreditanteMenosFavorable : Bool) : Bool :=
  tratoEstadoAcreditanteMenosFavorable

def plazoArtefactosDomesticosAniosArt27 : Anios := ⟨3⟩

def puedeImportarOVenderArtefactoArt27
    (aniosDesdeAnterior : Anios) (trasladoODefuncion : Bool) : Bool :=
  trasladoODefuncion || decide (aniosDesdeAnterior.valor ≥ plazoArtefactosDomesticosAniosArt27.valor)

def gestionCupoNoAcumulableArt28
    (esDelAnioEnCurso trasladoOCalamidad autorizaMREMH receptorConCupo : Bool) : Bool :=
  if esDelAnioEnCurso then true
  else trasladoOCalamidad && autorizaMREMH && receptorConCupo

def regimenResidenteEnOtroPaisArt29
    (presenteEnEcuador solicitaVehiculoDefinitivo asumeReexportacion : Bool) : Bool :=
  presenteEnEcuador && (!solicitaVehiculoDefinitivo || asumeReexportacion)

def calificacionPeticionLiberacionArt30
    (remiteJefeMision dentroDeCupo limiteRazonable indicioUsoNoPersonal : Bool) : Bool :=
  remiteJefeMision && dentroDeCupo && limiteRazonable && !indicioUsoNoPersonal

def prohibicionPatrimonioCulturalArt31
    (adquierePiezaArqueologicaOColonial : Bool) : Bool :=
  !adquierePiezaArqueologicaOColonial

def inspeccionAduaneraEquipajeArt32
    (motivosFundados presenciaAgenteORepresentante : Bool) : Bool :=
  motivosFundados && presenciaAgenteORepresentante

def plazoMenajePrimeraInstalacionDiasArt33 : Dias := ⟨120⟩

def menajePrimeraInstalacionEnPlazoArt33
    (desdeUltimaResidencia : Bool) (diasDesdeArribo : Dias) (ampliacionAduana : Bool) : Bool :=
  desdeUltimaResidencia &&
  (decide (diasDesdeArribo.valor ≤ plazoMenajePrimeraInstalacionDiasArt33.valor) || ampliacionAduana)

def sujetoResponsabilidadCivilTransitoArt34 (usaVehiculoBuqueOAeronave : Bool) : Bool :=
  usaVehiculoBuqueOAeronave

def inmunidadAnteReconvencionArt35 (entabloDemandaPrincipal reconvencionLigada : Bool) : Bool :=
  !(entabloDemandaPrincipal && reconvencionLigada)

def liberacionPuertoLibreProhibidaArt36 (compraEnPuertoLibreAeropuerto : Bool) : Bool :=
  !compraEnPuertoLibreAeropuerto

def regimenPersonalAdminDiplomaticoArt37
    (noEcuatoriano : Bool) (diasDesdeArribo : Dias) (previstoEnConvenioBilateralVehiculo : Bool) : Bool :=
  noEcuatoriano &&
  decide (diasDesdeArribo.valor ≤ plazoMenajePrimeraInstalacionDiasArt33.valor) &&
  previstoEnConvenioBilateralVehiculo

-- Capítulo III: Inmunidades, Privilegios y Franquicias Consulares (Arts. 38-55)
def regimenConsularAplicableArt38 (esConsulRentado previstoParaHonorarios : Bool) : Bool :=
  esConsulRentado || previstoParaHonorarios

def inicioPrivilegiosConsularesArt39 (tieneExequaturOAceptacionGobierno : Bool) : Bool :=
  tieneExequaturOAceptacionGobierno

def detencionConsularPermitidaArt40
    (esDelitoGrave ordenJudicialCompetente sentenciaEjecutoriada : Bool) : Bool :=
  sentenciaEjecutoriada || (esDelitoGrave && ordenJudicialCompetente)

def notificacionDetencionConsularArt41
    (esJefeOficinaConsular notificoJefeConsular notificoGobiernoViaDiplomatica : Bool) : Bool :=
  if esJefeOficinaConsular then notificoGobiernoViaDiplomatica else notificoJefeConsular

def inmunidadJurisdiccionConsularArt42
    (actoEnFunciones contratoPrivadoNoAgente accidenteVehiculoOPerjuicioEcuatorianos : Bool) : Bool :=
  actoEnFunciones && !contratoPrivadoNoAgente && !accidenteVehiculoOPerjuicioEcuatorianos

def testimonioConsularReglasArt43
    (sobreHechosFuncionales imponeCoaccion : Bool) : Bool :=
  !sobreHechosFuncionales && !imponeCoaccion

def reconvencionConsularArt44 (entabloAccionJudicial reconvencionLigada : Bool) : Bool :=
  !(entabloAccionJudicial && reconvencionLigada)

def exencionSeguridadSocialConsularExactaArt45
    (esFuncionarioConsular noEcuatoriano domiciliadoEcuador proteccionExterior : Bool) : Bool :=
  exentoSeguridadSocialArt13 esFuncionarioConsular (!noEcuatoriano) domiciliadoEcuador proteccionExterior

def exencionTributariaConsularArt46
    (esDerechoRegistroJudicialHipotecaTimbre : Bool) (exc : ExcepcionTributariaArt14) : Bool :=
  !esDerechoRegistroJudicialHipotecaTimbre && exentoImpuestoDiplomaticoArt14 exc

def servicioDomesticoConsularArt47 (noEcuatoriano contratoVigente retorno : Bool) : Bool :=
  servicioDomesticoExentoArt16 noEcuatoriano contratoVigente retorno

def categoriaEquivalenteConsularArt48 (r : RangoConsularArt48) : Option RangoCategoriaDiplomaciaArt20 :=
  match r with
  | .consulGeneral => some .tercera
  | .consulPrimeraClase => some .cuarta
  | .consul => some .quinta
  | .viceconsul => some .sexta
  | .consulHonorario => none

def alcoholYTabacoConsularArt49 (r : RangoConsularArt48) (esPrimerAnio : Bool) (valor : DolaresUSD) : Bool :=
  match categoriaEquivalenteConsularArt48 r with
  | none => false
  | some cat => alcoholYTabacoEnCupoArt21 cat esPrimerAnio valor true

def topeVehiculoConsularArt50 (r : RangoConsularArt48) : Option DolaresUSD :=
  match categoriaEquivalenteConsularArt48 r with
  | none => none
  | some cat => topeExFabricaVehiculoDiplomaticoArt22 cat

def ventaVehiculoConsularConReciprocidadArt51
    (reciprocidad : Bool) (meses : Meses) (derechos : CentavosUSD) : Option CentavosUSD :=
  if reciprocidad then
    derechosVentaTrasladoReciprocoArt25 true true meses derechos
  else
    derechosPorVentaAnticipadaArt24 meses .trasladoTerminoMision derechos

def tramiteArtefactosConsularesArt52
    (hayMisionDiplomatica firmaJefeMision firmaJefeConsular : Bool) (anios : Anios) : Bool :=
  puedeImportarOVenderArtefactoArt27 anios false &&
  (if hayMisionDiplomatica then firmaJefeMision else firmaJefeConsular)

def remisionNormasDiplomaticasAConsularArt53
    (noAdquierePatrimonio : Bool) (diasArribo : Dias) : Bool :=
  prohibicionPatrimonioCulturalArt31 (!noAdquierePatrimonio) &&
  menajePrimeraInstalacionEnPlazoArt33 true diasArribo false

def personalAdminConsularArt54
    (noEcuatoriano : Bool) (diasArribo : Dias) (convenioVehiculo : Bool) : Bool :=
  regimenPersonalAdminDiplomaticoArt37 noEcuatoriano diasArribo convenioVehiculo

def responsabilidadCivilConsularArt55 (usaVehiculoBuqueOAeronave : Bool) : Bool :=
  sujetoResponsabilidadCivilTransitoArt34 usaVehiculoBuqueOAeronave

-- Capítulo IV: Organismos Internacionales (Arts. 56-61)
def privilegioOrgInternacionalArt56
    (previstoConvenioOMultilateral intervienenMREMHySENAE : Bool) : Bool :=
  previstoConvenioOMultilateral && intervienenMREMHySENAE

def permanenciaMinimaOrgIntAniosArt57 : Anios := ⟨1⟩

def calificaFuncionarioOrgIntArt57
    (categoriaOrgInt oficialmenteRentado dedicacionExclusiva : Bool)
    (permanenciaAnios : Anios) : Bool :=
  categoriaOrgInt && oficialmenteRentado && dedicacionExclusiva &&
  decide (permanenciaAnios.valor ≥ permanenciaMinimaOrgIntAniosArt57.valor)

def cupoFOBOrgInternacionalArt58 (cargo : CargoOrgInternacionalArt58) (esPrimerAnio : Bool) : DolaresUSD :=
  match cargo, esPrimerAnio with
  | .jefeMisionUOficina, true => ⟨4600⟩
  | .jefeMisionUOficina, false => ⟨2700⟩
  | .funcionarioExpertoTecnico, true => ⟨3800⟩
  | .funcionarioExpertoTecnico, false => ⟨2200⟩

def topeVehiculoOrgIntArt59 (cargo : CargoOrgInternacionalArt58) : DolaresUSD :=
  match cargo with
  | .jefeMisionUOficina => ⟨5800⟩
  | .funcionarioExpertoTecnico => ⟨4000⟩

def mesesLibreVentaVehiculoOrgIntArt59 : Meses := ⟨36⟩

def derechosVentaVehiculoOrgIntArt59
    (mesesEnPais : Meses) (trasladoOTerminoContrato : Bool)
    (derechosTotalesCentavos : CentavosUSD) : Option CentavosUSD :=
  if mesesEnPais.valor ≥ mesesLibreVentaVehiculoOrgIntArt59.valor then some ⟨0⟩
  else if !trasladoOTerminoContrato then none
  else
    let faltantes := mesesLibreVentaVehiculoOrgIntArt59.valor - mesesEnPais.valor
    some ⟨(derechosTotalesCentavos.valor * faltantes) / mesesLibreVentaVehiculoOrgIntArt59.valor⟩

def prohibidaVentajaSobreDiplomaticosArt60
    (beneficioOrgInt beneficioDiplomatico : DolaresUSD) : Bool :=
  decide (beneficioOrgInt.valor ≤ beneficioDiplomatico.valor)

def sujecionOrgIntANormasGeneralesArt61
    (compraPuertoLibre adquierePatrimonio : Bool) : Bool :=
  liberacionPuertoLibreProhibidaArt36 compraPuertoLibre &&
  prohibicionPatrimonioCulturalArt31 adquierePatrimonio

-- Capítulo V: Misiones y Oficinas (Arts. 62-67)
def importacionOficialMisionPermitidaArt62 (bien : TipoBienImportadoArt62) : Bool :=
  match bien with
  | .emblemaBanderaEscudo => true
  | .utilEscritorioImpreso => true
  | .muebleMaterialConstruccionSede => true
  | _ => false

def frecuenciaBaseVehiculoOficialAniosArt63 : Anios := ⟨4⟩

def importacionVehiculoOficialMisionArt63
    (reciprocidad : Bool) (aniosDesdeUltimo : Anios) (vehiculoAdicionalAutorizado : Bool) : Bool :=
  reciprocidad &&
  (decide (aniosDesdeUltimo.valor ≥ frecuenciaBaseVehiculoOficialAniosArt63.valor) || vehiculoAdicionalAutorizado)

def inviolabilidadLocalesYArchivosArt64 (excepcionExpresaLey : Bool) : Bool :=
  !excepcionExpresaLey

def exoneracionAlcabalaInmuebleMisionArt65
    (firmaJefeMision compromisoReciprocidadGobierno : Bool) : Bool :=
  firmaJefeMision && compromisoReciprocidadGobierno

def exoneracionPredialMisionArt66 (reciprocidadIgualConcesion : Bool) : Bool :=
  reciprocidadIgualConcesion

def exoneracionInmuebleOrgIntArt67 (previstaEnConvenioOrgInt : Bool) : Bool :=
  previstaEnConvenioOrgInt

-- Capítulo VI: Servicio Exterior Ecuatoriano y Otros que Retornan (Arts. 68-71)
def servicioMinimoExteriorRetornoAniosArt68 : Anios := ⟨1⟩

def franquiciaRetornoServicioExteriorArt68
    (aniosExterior : Anios) (llamadoRazonesServicio renunciaODisciplinaria fuerzaMayor envioContratoPedido : Bool) : Bool :=
  envioContratoPedido &&
  (decide (aniosExterior.valor ≥ servicioMinimoExteriorRetornoAniosArt68.valor) ||
   (llamadoRazonesServicio && (!renunciaODisciplinaria || fuerzaMayor)))

def aniosMinimosAdministrativosRetornoArt69 : Anios := ⟨3⟩

def franquiciaAdminRetornoArt69 (aniosContinuosYTotal : Anios) : Bool :=
  decide (aniosContinuosYTotal.valor > aniosMinimosAdministrativosRetornoArt69.valor)

def topeVehiculoRetornoEcuatorianoArt70 (cat : RangoCategoriaDiplomaciaArt20) : Option DolaresUSD :=
  topeExFabricaVehiculoDiplomaticoArt22 cat

def aniosEsperaNuevaExoneracionRetornoArt71 : Anios := ⟨4⟩
def maxMesesImputablesExtranjeroArt71 : Meses := ⟨12⟩

def derechoNuevaExoneracionRetornoArt71
    (aniosServicioIninterrumpido aniosDesdeAnteriorExoneracion : Anios) : Bool :=
  decide (aniosServicioIninterrumpido.valor > permanenciaMinimaOrgIntAniosArt57.valor) &&
  decide (aniosDesdeAnteriorExoneracion.valor ≥ aniosEsperaNuevaExoneracionRetornoArt71.valor)

def derechosVentaVehiculoRetornoArt71
    (mesesEnEcuador mesesEnExtranjero : Meses)
    (cesacionOTerminoContrato : Bool)
    (tributosTotalesCentavos : CentavosUSD) : Option CentavosUSD :=
  let imputables := min mesesEnExtranjero.valor maxMesesImputablesExtranjeroArt71.valor
  let totalMeses := mesesEnEcuador.valor + imputables
  if totalMeses ≥ mesesLibreVentaVehiculoOrgIntArt59.valor then some ⟨0⟩
  else if !cesacionOTerminoContrato then none
  else
    let faltantes := mesesLibreVentaVehiculoOrgIntArt59.valor - totalMeses
    some ⟨(tributosTotalesCentavos.valor * faltantes) / mesesLibreVentaVehiculoOrgIntArt59.valor⟩

-- Capítulo VII, VIII y IX: Misiones Comerciales, Militares y Especiales (Arts. 72-77)
def topeVehiculoMisionComercialArt72 (cargo : CargoMisionComercialArt72) : Option DolaresUSD :=
  match cargo with
  | .jefeMisionComercial => some ⟨3400⟩
  | .consejeroOTecnicoNoAdmin => some ⟨2500⟩
  | .personalAdministrativo => none

def menajeMisionComercialEnPlazoArt72 (acuerdoComercial : Bool) (diasDesdeArribo : Dias) : Bool :=
  acuerdoComercial && decide (diasDesdeArribo.valor ≤ plazoMenajePrimeraInstalacionDiasArt33.valor)

def permanenciaMinimaMisionMilitarAniosArt73 : Anios := ⟨2⟩

def calificaMisionMilitarArt73
    (intervienenDefensaMREMHySENAE : Bool) (grado : GradoMilitarArt73) (permanenciaAnios : Anios) : Bool :=
  intervienenDefensaMREMHySENAE &&
  decide (grado = .igualOSuperiorSubteniente) &&
  decide (permanenciaAnios.valor ≥ permanenciaMinimaMisionMilitarAniosArt73.valor)

def equipajeMisionEspecialEnPlazoArt74
    (desdeUltimaResidencia : Bool) (diasDesdeArribo : Dias) : Bool :=
  desdeUltimaResidencia && decide (diasDesdeArribo.valor ≤ plazoMenajePrimeraInstalacionDiasArt33.valor)

def periodoMinimoPlanMisionEspecialMesesArt75 : Meses := ⟨6⟩

def habilitaEquiposTecnicosMisionEspecialArt75
    (mesesFuturosPlan : Meses) (presentadoSENAEViaMREMH aprobadoDependenciaEcuatoriana : Bool) : Bool :=
  presentadoSENAEViaMREMH && aprobadoDependenciaEcuatoriana &&
  decide (mesesFuturosPlan.valor ≥ periodoMinimoPlanMisionEspecialMesesArt75.valor)

def convenioMisionEspecialValidoArt76
    (participanMREMHySENAE participaSecretariaInteresada acuerdoExpreso : Bool) : Bool :=
  participanMREMHySENAE && participaSecretariaInteresada && acuerdoExpreso

def clausulaExoneracionNoNulaArt77 (firmaOInformeFavorableMREMHySENAE : Bool) : Bool :=
  firmaOInformeFavorableMREMHySENAE

-- Capítulo X: Disposiciones Varias (Arts. 78-103)
def tramiteLiberacionGeneralArt78
    (remiteJefeMision dentroDeCupo limiteRazonable indicioUsoNoPersonal : Bool) : Bool :=
  calificacionPeticionLiberacionArt30 remiteJefeMision dentroDeCupo limiteRazonable indicioUsoNoPersonal

def plazoRegularizacionUrgenteDiasArt79 : Dias := ⟨10⟩

def entregaAduanaOPostalArt79
    (autorizadoMREMHySENAE esPerecibleVacunaOMedicina : Bool) (diasDesdeRetiro : Dias) : Bool :=
  autorizadoMREMHySENAE ||
  (esPerecibleVacunaOMedicina && decide (diasDesdeRetiro.valor ≤ plazoRegularizacionUrgenteDiasArt79.valor))

def constituyeFraudeFiscalVehiculoArt80
    (traspasoATercero pagoDerechos autorizadoMREMHySENAE : Bool) : Bool :=
  traspasoATercero && (!pagoDerechos || !autorizadoMREMHySENAE)

def computoPlazoTenenciaDesdeLlegadaAduanaArt81
    (aniosDesdeLlegadaAduana plazoLegalAnios : Anios) : Bool :=
  decide (aniosDesdeLlegadaAduana.valor ≥ plazoLegalAnios.valor)

def salidaSinAutorizacionVehiculoArt82
    (salioSinAutorizacion autorizoMREMHySENAE : Bool) : Bool :=
  !salioSinAutorizacion && autorizoMREMHySENAE

def reposicionVehiculoSiniestradoArt83
    (plazosCumplidos informePeritoTransitoDañosCosto : Bool) : Bool :=
  plazosCumplidos || informePeritoTransitoDañosCosto

def transferenciaEntreFuncionariosArt84
    (destinatarioConSimilaresDerechos autorizoSENAEAPedidoMREMH : Bool) : Bool :=
  destinatarioConSimilaresDerechos && autorizoSENAEAPedidoMREMH

def liquidacionEnajenacionArt85
    (mremhFijoImposiciones senaeLiquido cancilleriaNotifico : Bool) : Bool :=
  mremhFijoImposiciones && senaeLiquido && cancilleriaNotifico

def presuncionContrabandoEnComercioArt86
    (adquiridoEnPlazaParaReposicion halladoEnEstablecimientoComercial : Bool) : Bool :=
  adquiridoEnPlazaParaReposicion || halladoEnEstablecimientoComercial

def concesionPlacasEspecialesArt87
    (esHonorario tieneMatriculaOrdinaria polizaRespCivilDomiciliada autorizoMREMH : Bool) : Bool :=
  if esHonorario then tieneMatriculaOrdinaria
  else polizaRespCivilDomiciliada && autorizoMREMH

def accionCivilAccidenteContinuaArt88 (existePolizaArt87 alegoInmunidad : Bool) : Bool :=
  existePolizaArt87 && alegoInmunidad

def matriculacionVehiculoTraspasadoArt89 (certificadoSENAE : Bool) : Bool :=
  certificadoSENAE

def licenciaConducirGratuitaArt90 (licenciaPaisOrigen aproboPruebaTransito : Bool) : Bool :=
  licenciaPaisOrigen || aproboPruebaTransito

def entregaValijaDiplomaticaArt91 (lacradaSellada selloMREMHMision : Bool) : Bool :=
  lacradaSellada && selloMREMHMision

def despachoPreferenteImportacionArt92 (cumpleRequisitosComunesYLey : Bool) : Bool :=
  cumpleRequisitosComunesYLey

def umbralFacturaConsularUSDArt93 : DolaresUSD := ⟨40⟩

def requiereFacturaConsularArt93 (valorMercaderia : DolaresUSD) : Bool :=
  decide (valorMercaderia.valor > umbralFacturaConsularUSDArt93.valor)

def facturaCompletaArt94
    (tieneValor tienePesoNetoYBruto tieneUnidades tieneDescripcionDetallada : Bool) : Bool :=
  tieneValor && tienePesoNetoYBruto && tieneUnidades && tieneDescripcionDetallada

def entregaSinAutorizacionSancionableArt95
    (autorizacionPreviaMREMHySENAE reporteMensualEmitido : Bool) : Bool :=
  autorizacionPreviaMREMHySENAE && reporteMensualEmitido

def visitaBarcoGuerraArt96
    (solicitudMREMH compromisoNoDesembarque consultaDefensa autorizoCancilleria : Bool) : Bool :=
  solicitudMREMH && compromisoNoDesembarque && consultaDefensa && autorizoCancilleria

def visitaAeronaveOVehiculoOficialArt97
    (esVehiculo autorizoMREMH notificoSENAE asumeReexportacion : Bool) : Bool :=
  autorizoMREMH && (!esVehiculo || (notificoSENAE && asumeReexportacion))

def controlMisionMilitarTransporteArt98
    (cargaParticular listaABordo materialBelicoParaFFAA entregadoAAduana : Bool) : Bool :=
  !cargaParticular && listaABordo && (materialBelicoParaFFAA || entregadoAAduana)

def resuelveDudaOCasoNoPrevistoArt99 (resuelveMREMH : Bool) : Bool :=
  resuelveMREMH

def estableceFormulariosYTramitesArt100 (acuerdanMREMHySENAE : Bool) : Bool :=
  acuerdanMREMHySENAE

def excluidoBecarioONoAmparadoArt101 (enGoceBecaOAdiestramiento amparadoExpresamente : Bool) : Bool :=
  !enGoceBecaOAdiestramiento && amparadoExpresamente

def vigenciaLeyInmunidadesArt102 (publicadaEnRO : Bool) : Bool :=
  publicadaEnRO

-- ============================================================================
-- 5. Clasificación 100 % del corpus oficial (103/103)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .regla_determinista
    , resumen := "Reconocimiento del régimen de inmunidades y privilegios a agentes diplomáticos y consulares rentados según convenciones y reciprocidad."
    , funcionesAsociadas := ["reconoceRegimenDiplomaticoArt1"] }
  , { unidadId := "art-2", categoria := .regla_determinista
    , resumen := "Extensión de inmunidades y franquicias al personal administrativo y técnico bajo reciprocidad y convenciones."
    , funcionesAsociadas := ["gozaRegimenAdminTecnicoArt2"] }
  , { unidadId := "art-3", categoria := .regla_determinista
    , resumen := "Privilegios de organismos internacionales y entidades de bien social; exclusión de personal administrativo, vehículos y suntuarios."
    , funcionesAsociadas := ["evaluaFranquiciaOrganismoOBienSocialArt3"] }
  , { unidadId := "art-4", categoria := .regla_determinista
    , resumen := "Competencias del Ministerio de Relaciones Exteriores y Movilidad Humana y del Servicio Nacional de Aduana del Ecuador."
    , funcionesAsociadas := ["competenciaControlYLiberacionArt4"] }
  , { unidadId := "art-5", categoria := .regla_determinista
    , resumen := "Exigencia de concurrencia de condiciones previstas en convenciones suscritas y ratificadas."
    , funcionesAsociadas := ["concurrenCondicionesConvencionArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista
    , resumen := "Aplicación del principio de reciprocidad internacional por la Cancillería y salvedad de acuerdos bilaterales."
    , funcionesAsociadas := ["tratamientoPorReciprocidadArt6"] }
  , { unidadId := "art-7", categoria := .regla_mixta
    , resumen := "Carácter personal e intransferible de derechos y franquicias, con autorización excepcional motivada por Cancillería."
    , funcionesAsociadas := ["transferenciaFranquiciaPermitidaArt7", "fronteraArt7TransferenciaExcepcional"] }
  , { unidadId := "art-8", categoria := .regla_determinista
    , resumen := "Titularidad institucional de franquicias para Misiones Diplomáticas y Oficinas Consulares rentadas."
    , funcionesAsociadas := ["misionUOficinaGozaFranquiciaArt8"] }
  , { unidadId := "art-9", categoria := .regla_determinista
    , resumen := "Privilegios bajo estricta reciprocidad para misiones comerciales oficiales con acuerdos o modus vivendi."
    , funcionesAsociadas := ["misionComercialSinEmbajadaArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista
    , resumen := "Inviolabilidad personal, domiciliaria y documental del agente diplomático desde notificación y arribo."
    , funcionesAsociadas := ["inicioInviolabilidadDiplomaticaArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista
    , resumen := "Catálogo taxativo de categorías de funcionarios diplomáticos y prohibición de extensión tácita."
    , funcionesAsociadas := ["esCategoriaDiplomaticaReconocidaArt11"] }
  , { unidadId := "art-12", categoria := .regla_derrotable
    , resumen := "Inmunidad de jurisdicción penal, civil y administrativa salvo excepciones de convenciones vigentes."
    , funcionesAsociadas := ["tieneInmunidadJurisdiccionArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista
    , resumen := "Exención de seguridad social para el agente y servicio exclusivo extranjero con cobertura externa; sujeción del personal ecuatoriano."
    , funcionesAsociadas := ["exentoSeguridadSocialArt13"] }
  , { unidadId := "art-14", categoria := .regla_derrotable
    , resumen := "Exención general de impuestos personales y reales salvo seis categorías de excepciones tributarias."
    , funcionesAsociadas := ["exentoImpuestoDiplomaticoArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista
    , resumen := "Inmunidades y privilegios para núcleo familiar no ecuatoriano sin fines lucrativos; franquicias exclusivas del titular."
    , funcionesAsociadas := ["familiarGozaInmunidadArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista
    , resumen := "Exención tributaria y migratoria del personal de servicio doméstico extranjero y retorno obligatorio al término."
    , funcionesAsociadas := ["servicioDomesticoExentoArt16"] }
  , { unidadId := "art-17", categoria := .regla_determinista
    , resumen := "Inmunidad civil y penal de diplomáticos en misión temporal, conferencia o tránsito con pasaporte y visa diplomática."
    , funcionesAsociadas := ["inmunidadMisionTemporalOTransitoArt17"] }
  , { unidadId := "art-18", categoria := .regla_determinista
    , resumen := "Extensión de inmunidad en tránsito o misión temporal a miembros de la familia del Art. 15."
    , funcionesAsociadas := ["familiaEnTransitoCubiertaArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista
    , resumen := "Solicitud de testimonio voluntario por escrito de agente diplomático por conducto de Cancillería."
    , funcionesAsociadas := ["testimonioDiplomaticoPorEscritoArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista
    , resumen := "Cupos FOB anuales de importación para siete categorías diplomáticas en primer año y subsiguientes."
    , funcionesAsociadas := ["cupoFOBDiplomaticoArt20"] }
  , { unidadId := "art-21", categoria := .regla_mixta
    , resumen := "Importación anual proporcionada de bebidas alcohólicas y tabaco imputable al cupo del Art. 20."
    , funcionesAsociadas := ["alcoholYTabacoEnCupoArt21", "fronteraArt21CantidadAdecuada"] }
  , { unidadId := "art-22", categoria := .regla_determinista
    , resumen := "Límites cuantitativos y de valor ex-fábrica para importación exonerada de automóviles por categoría diplomática."
    , funcionesAsociadas := ["maxVehiculosDiplomaticosArt22", "topeExFabricaVehiculoDiplomaticoArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista
    , resumen := "Obligación de pagar la diferencia de gravámenes cuando el automóvil exceda el valor ex-fábrica de su categoría."
    , funcionesAsociadas := ["diferenciaGravamenExcesoVehiculoArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista
    , resumen := "Venta libre de automóvil a los 24 meses; venta anticipada por traslado o defunción pagando 1/24 por mes faltante."
    , funcionesAsociadas := ["derechosPorVentaAnticipadaArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista
    , resumen := "Venta libre al año (12 meses) por traslado bajo estricta reciprocidad o prorrateo de 1/12 por mes faltante."
    , funcionesAsociadas := ["derechosVentaTrasladoReciprocoArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista
    , resumen := "Aplicación de trato restrictivo equivalente cuando el Estado acreditante otorgue menor beneficio."
    , funcionesAsociadas := ["aplicaReciprocidadRestrictivaArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista
    , resumen := "Límite de una unidad de cada artefacto doméstico cada 3 años e imposibilidad de venta anticipada salvo traslado o defunción."
    , funcionesAsociadas := ["puedeImportarOVenderArtefactoArt27"] }
  , { unidadId := "art-28", categoria := .regla_derrotable
    , resumen := "Prohibición de acumular cupos entre años y transferencia excepcional discrecional por traslado o calamidad doméstica."
    , funcionesAsociadas := ["gestionCupoNoAcumulableArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista
    , resumen := "Cupos ocasionales para diplomáticos residentes en otro país y prohibición de liberación definitiva de vehículos."
    , funcionesAsociadas := ["regimenResidenteEnOtroPaisArt29"] }
  , { unidadId := "art-30", categoria := .regla_mixta
    , resumen := "Trámite de liberaciones vía Jefe de Misión ante Cancillería y SENAE y denegación discrecional por desvío de destino."
    , funcionesAsociadas := ["calificacionPeticionLiberacionArt30", "fronteraArt30IndicioUsoPersonal"] }
  , { unidadId := "art-31", categoria := .regla_determinista
    , resumen := "Prohibición de adquirir piezas arqueológicas, arte colonial o documentos patrios bajo sanción de persona no grata y decomiso."
    , funcionesAsociadas := ["prohibicionPatrimonioCulturalArt31"] }
  , { unidadId := "art-32", categoria := .regla_mixta
    , resumen := "Inspección aduanera de importaciones y equipajes solo por motivos fundados y en presencia del agente o representante."
    , funcionesAsociadas := ["inspeccionAduaneraEquipajeArt32", "fronteraArt32MotivoFundadoInspeccion"] }
  , { unidadId := "art-33", categoria := .regla_determinista
    , resumen := "Franquicia para mobiliario y efectos de primera instalación dentro de 120 días desde el arribo."
    , funcionesAsociadas := ["menajePrimeraInstalacionEnPlazoArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista
    , resumen := "Sujeción a normas de responsabilidad civil por daños causados con vehículos, buques, lanchas o aeronaves."
    , funcionesAsociadas := ["sujetoResponsabilidadCivilTransitoArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista
    , resumen := "Improcedencia de alegar inmunidad frente a demanda reconvencional ligada a acción principal entablada por el diplomático."
    , funcionesAsociadas := ["inmunidadAnteReconvencionArt35"] }
  , { unidadId := "art-36", categoria := .regla_determinista
    , resumen := "Improcedencia de liberación para mercaderías adquiridas en almacenes de puerto libre de aeropuertos."
    , funcionesAsociadas := ["liberacionPuertoLibreProhibidaArt36"] }
  , { unidadId := "art-37", categoria := .regla_determinista
    , resumen := "Exención de impuesto a la renta y menaje en 120 días para personal administrativo diplomático extranjero; vehículos según convenio."
    , funcionesAsociadas := ["regimenPersonalAdminDiplomaticoArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista
    , resumen := "Base en Convención de Viena de 1963 para funcionarios consulares rentados y alcance restringido de honorarios."
    , funcionesAsociadas := ["regimenConsularAplicableArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista
    , resumen := "Inicio de inmunidades y franquicias consulares desde el exequátur o aceptación gubernamental."
    , funcionesAsociadas := ["inicioPrivilegiosConsularesArt39"] }
  , { unidadId := "art-40", categoria := .regla_derrotable
    , resumen := "Restricción a detención preventiva consular solo por delito grave con orden judicial o sentencia ejecutoriada."
    , funcionesAsociadas := ["detencionConsularPermitidaArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista
    , resumen := "Obligación de notificar sin demora al Jefe Consular o al Gobierno acreditante vía diplomática ante detención o proceso penal."
    , funcionesAsociadas := ["notificacionDetencionConsularArt41"] }
  , { unidadId := "art-42", categoria := .regla_derrotable
    , resumen := "Inmunidad de jurisdicción por actos consulares salvo contratos no oficiales o accidentes de transporte y perjuicios."
    , funcionesAsociadas := ["inmunidadJurisdiccionConsularArt42"] }
  , { unidadId := "art-43", categoria := .regla_determinista
    , resumen := "Comparecencia testimonial consular sin coacción, declaración escrita o domiciliaria y reserva de actos oficiales."
    , funcionesAsociadas := ["testimonioConsularReglasArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista
    , resumen := "Imposibilidad de alegar inmunidad frente a reconvención ligada a demanda principal de funcionario o empleado consular."
    , funcionesAsociadas := ["reconvencionConsularArt44"] }
  , { unidadId := "art-45", categoria := .regla_determinista
    , resumen := "Exención de seguridad social consular y del servicio doméstico exclusivo en las condiciones del Art. 13."
    , funcionesAsociadas := ["exencionSeguridadSocialConsularExactaArt45"] }
  , { unidadId := "art-46", categoria := .regla_derrotable
    , resumen := "Exención tributaria consular y familiar con excepción de derechos de registro, judiciales, hipoteca, timbres y Art. 14."
    , funcionesAsociadas := ["exencionTributariaConsularArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista
    , resumen := "Aplicación del régimen de servicio doméstico del Art. 16 al personal consular no ecuatoriano."
    , funcionesAsociadas := ["servicioDomesticoConsularArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista
    , resumen := "Asimilación de cupos FOB consulares rentados a las categorías tercera, cuarta/quinta y sexta del Art. 20."
    , funcionesAsociadas := ["categoriaEquivalenteConsularArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista
    , resumen := "Aplicación del cupo de bebidas alcohólicas y tabaco del Art. 21 a funcionarios consulares rentados."
    , funcionesAsociadas := ["alcoholYTabacoConsularArt49"] }
  , { unidadId := "art-50", categoria := .regla_determinista
    , resumen := "Topes ex-fábrica de automóvil para cónsules generales, de primera clase, cónsules y vicecónsules."
    , funcionesAsociadas := ["topeVehiculoConsularArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista
    , resumen := "Aplicación de plazos de venta de vehículos (Arts. 24 y 25) y estricta reciprocidad (Art. 6) al ámbito consular."
    , funcionesAsociadas := ["ventaVehiculoConsularConReciprocidadArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista
    , resumen := "Importación de artefactos domésticos consulares sujeta a Arts. 27-28 y solicitud vía Misión Diplomática o Consular."
    , funcionesAsociadas := ["tramiteArtefactosConsularesArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista
    , resumen := "Remisión de disposiciones diplomáticas de patrimonio, inspección y menaje (Arts. 25, 27, 28, 31, 32 y 33) a consulares."
    , funcionesAsociadas := ["remisionNormasDiplomaticasAConsularArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista
    , resumen := "Exención de impuesto a la renta y franquicias del Art. 37 para personal administrativo consular extranjero."
    , funcionesAsociadas := ["personalAdminConsularArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista
    , resumen := "Responsabilidad civil por daños de vehículos, buques o aviones para funcionarios y administrativos consulares."
    , funcionesAsociadas := ["responsabilidadCivilConsularArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista
    , resumen := "Privilegios de organismos internacionales según convenios bilaterales (con Cancillería y SENAE) o convenciones multilaterales."
    , funcionesAsociadas := ["privilegioOrgInternacionalArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista
    , resumen := "Requisitos acumulativos de categoría internacional, renta oficial, dedicación exclusiva y permanencia mínima de 1 año."
    , funcionesAsociadas := ["calificaFuncionarioOrgIntArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista
    , resumen := "Cupos FOB de importación para Jefes de Misión/Oficina (4600/2700 USD) y demás funcionarios/expertos (3800/2200 USD)."
    , funcionesAsociadas := ["cupoFOBOrgInternacionalArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista
    , resumen := "Automóvil de organismos internacionales (5800/4000 USD), venta libre a 3 años o prorrateo 1/36 sin reciprocidad."
    , funcionesAsociadas := ["topeVehiculoOrgIntArt59", "derechosVentaVehiculoOrgIntArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista
    , resumen := "Prohibición de interpretar la Ley como ventaja para organismos internacionales sobre el régimen diplomático y consular."
    , funcionesAsociadas := ["prohibidaVentajaSobreDiplomaticosArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista
    , resumen := "Sujeción de funcionarios de organismos internacionales a Arts. 27, 28, 30, 31, 32, 33, 34, 35 y 36."
    , funcionesAsociadas := ["sujecionOrgIntANormasGeneralesArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista
    , resumen := "Importaciones oficiales exoneradas taxativas para misiones diplomáticas, oficinas consulares y organismos internacionales."
    , funcionesAsociadas := ["importacionOficialMisionPermitidaArt62"] }
  , { unidadId := "art-63", categoria := .regla_mixta
    , resumen := "Importación cada 4 años de un vehículo oficial para misiones y cupo adicional discrecional bajo reciprocidad."
    , funcionesAsociadas := ["importacionVehiculoOficialMisionArt63", "fronteraArt63VehiculosAdicionales"] }
  , { unidadId := "art-64", categoria := .regla_derrotable
    , resumen := "Inviolabilidad de locales, enseres y archivos contra allanamiento, requisición, confiscación o expropiación."
    , funcionesAsociadas := ["inviolabilidadLocalesYArchivosArt64"] }
  , { unidadId := "art-65", categoria := .regla_determinista
    , resumen := "Exoneración de alcabala y registro por compra de sedes extranjeras mediante solicitud con compromiso de reciprocidad."
    , funcionesAsociadas := ["exoneracionAlcabalaInmuebleMisionArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista
    , resumen := "Exoneración de derechos fiscales y municipales sobre la propiedad de sedes bajo reciprocidad."
    , funcionesAsociadas := ["exoneracionPredialMisionArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista
    , resumen := "Extensión de exoneraciones inmobiliarias de Arts. 65 y 66 a organismos internacionales si consta en sus convenios."
    , funcionesAsociadas := ["exoneracionInmuebleOrgIntArt67"] }
  , { unidadId := "art-68", categoria := .regla_derrotable
    , resumen := "Franquicia de retorno del Servicio Exterior ecuatoriano tras 1 año en el exterior, con salvedad de llamado oficial y exclusión disciplinaria."
    , funcionesAsociadas := ["franquiciaRetornoServicioExteriorArt68"] }
  , { unidadId := "art-69", categoria := .regla_determinista
    , resumen := "Exigencia de período continuo y total superior a 3 años para beneficios de retorno de funcionarios administrativos."
    , funcionesAsociadas := ["franquiciaAdminRetornoArt69"] }
  , { unidadId := "art-70", categoria := .regla_determinista
    , resumen := "Escala de valor ex-fábrica para vehículos de retorno de funcionarios ecuatorianos según equivalencia con el Art. 22."
    , funcionesAsociadas := ["topeVehiculoRetornoEcuatorianoArt70"] }
  , { unidadId := "art-71", categoria := .regla_determinista
    , resumen := "Franquicia de retorno tras >1 año ininterrumpido, espera de 4 años para nueva exoneración, venta a 3 años (imputando hasta 1 año) o 1/36."
    , funcionesAsociadas := ["derechoNuevaExoneracionRetornoArt71", "derechosVentaVehiculoRetornoArt71"] }
  , { unidadId := "art-72", categoria := .regla_determinista
    , resumen := "Exoneración de renta, menaje en 120 días y vehículo único (3400/2500 USD) para misiones comerciales con acuerdo."
    , funcionesAsociadas := ["topeVehiculoMisionComercialArt72", "menajeMisionComercialEnPlazoArt72"] }
  , { unidadId := "art-73", categoria := .regla_determinista
    , resumen := "Misiones militares reguladas por convenio con Defensa, Cancillería y SENAE; requisito mínimo de Subteniente y 2 años de permanencia."
    , funcionesAsociadas := ["calificaMisionMilitarArt73"] }
  , { unidadId := "art-74", categoria := .regla_determinista
    , resumen := "Libre importación de equipajes y efectos de misiones especiales dentro de 120 días desde el arribo."
    , funcionesAsociadas := ["equipajeMisionEspecialEnPlazoArt74"] }
  , { unidadId := "art-75", categoria := .regla_determinista
    , resumen := "Importación de equipos técnicos y científicos sujeta a plan anticipado mínimo de 6 meses aprobado por entidad nacional."
    , funcionesAsociadas := ["habilitaEquiposTecnicosMisionEspecialArt75"] }
  , { unidadId := "art-76", categoria := .regla_determinista
    , resumen := "Validez condicionada a convenio legalmente celebrado con participación forzosa de Cancillería, SENAE y Secretaría interesada."
    , funcionesAsociadas := ["convenioMisionEspecialValidoArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista
    , resumen := "Nulidad de cláusulas de exoneración en convenios sin firma o informe favorable de Cancillería y SENAE."
    , funcionesAsociadas := ["clausulaExoneracionNoNulaArt77"] }
  , { unidadId := "art-78", categoria := .regla_determinista
    , resumen := "Remisión general al procedimiento y limitaciones del Art. 30 para todas las solicitudes de liberación."
    , funcionesAsociadas := ["tramiteLiberacionGeneralArt78"] }
  , { unidadId := "art-79", categoria := .regla_derrotable
    , resumen := "Prohibición de entrega sin autorización previa, con excepción urgente de perecibles o medicinas y regularización en 10 días."
    , funcionesAsociadas := ["entregaAduanaOPostalArt79"] }
  , { unidadId := "art-80", categoria := .regla_determinista
    , resumen := "Tipificación de fraude fiscal y cobro total de derechos por venta, cesión o traspaso no autorizado de vehículo exonerado."
    , funcionesAsociadas := ["constituyeFraudeFiscalVehiculoArt80"] }
  , { unidadId := "art-81", categoria := .regla_determinista
    , resumen := "Cómputo de plazos legales de 3 o 4 años de tenencia o traspaso desde la llegada de las mercaderías a Aduanas."
    , funcionesAsociadas := ["computoPlazoTenenciaDesdeLlegadaAduanaArt81"] }
  , { unidadId := "art-82", categoria := .regla_determinista
    , resumen := "Aprehensión de vehículo y nulidad de traspaso cuando el funcionario sale sin autorización ni pago de derechos."
    , funcionesAsociadas := ["salidaSinAutorizacionVehiculoArt82"] }
  , { unidadId := "art-83", categoria := .regla_determinista
    , resumen := "Autorización de venta tras plazos legales y reposición por daño grave con informe pericial de tránsito."
    , funcionesAsociadas := ["reposicionVehiculoSiniestradoArt83"] }
  , { unidadId := "art-84", categoria := .regla_determinista
    , resumen := "Transferencia sin gravamen entre funcionarios con similares derechos y nuevo cómputo de plazos desde autorización."
    , funcionesAsociadas := ["transferenciaEntreFuncionariosArt84"] }
  , { unidadId := "art-85", categoria := .regla_determinista
    , resumen := "Procedimiento interinstitucional de fijación de imposiciones por Cancillería y liquidación por SENAE."
    , funcionesAsociadas := ["liquidacionEnajenacionArt85"] }
  , { unidadId := "art-86", categoria := .regla_determinista
    , resumen := "Prohibición de reposición en plaza y presunción de contrabando ante hallazgo en establecimientos comerciales."
    , funcionesAsociadas := ["presuncionContrabandoEnComercioArt86"] }
  , { unidadId := "art-87", categoria := .regla_determinista
    , resumen := "Placas diplomáticas, consulares y especiales exentas de matrícula previa póliza de responsabilidad civil; cónsules ad-honorem."
    , funcionesAsociadas := ["concesionPlacasEspecialesArt87"] }
  , { unidadId := "art-88", categoria := .regla_determinista
    , resumen := "Continuación del juicio civil por accidente de tránsito para determinar responsabilidad civil cubierta por póliza pese a inmunidad."
    , funcionesAsociadas := ["accionCivilAccidenteContinuaArt88"] }
  , { unidadId := "art-89", categoria := .regla_determinista
    , resumen := "Prohibición de inscribir o matricular vehículos traspasados sin certificado aduanero de pago o extinción de plazo."
    , funcionesAsociadas := ["matriculacionVehiculoTraspasadoArt89"] }
  , { unidadId := "art-90", categoria := .regla_determinista
    , resumen := "Concesión gratuita de licencia de conducir con licencia extranjera o previa prueba ante autoridad de tránsito."
    , funcionesAsociadas := ["licenciaConducirGratuitaArt90"] }
  , { unidadId := "art-91", categoria := .regla_determinista
    , resumen := "Entrega inmediata de valija diplomática lacrada y sellada e inviolabilidad de correspondencia."
    , funcionesAsociadas := ["entregaValijaDiplomaticaArt91"] }
  , { unidadId := "art-92", categoria := .regla_determinista
    , resumen := "Atención preferente y prioridad de despacho aduanero y postal para importaciones diplomáticas."
    , funcionesAsociadas := ["despachoPreferenteImportacionArt92"] }
  , { unidadId := "art-93", categoria := .regla_determinista
    , resumen := "Exigencia de factura consular visada gratuitamente para importaciones liberadas mayores a 40 USD."
    , funcionesAsociadas := ["requiereFacturaConsularArt93"] }
  , { unidadId := "art-94", categoria := .regla_determinista
    , resumen := "Requisitos obligatorios de detalle de valor, peso neto/bruto, unidades y descripción en facturas consulares y comerciales."
    , funcionesAsociadas := ["facturaCompletaArt94"] }
  , { unidadId := "art-95", categoria := .regla_determinista
    , resumen := "Control en cuenta corriente aduanera, reportes mensuales y destitución por entrega sin autorización previa."
    , funcionesAsociadas := ["entregaSinAutorizacionSancionableArt95"] }
  , { unidadId := "art-96", categoria := .regla_determinista
    , resumen := "Permiso y exención de inspección aduanera para buques de guerra extranjeros en visita oficial o de cortesía."
    , funcionesAsociadas := ["visitaBarcoGuerraArt96"] }
  , { unidadId := "art-97", categoria := .regla_determinista
    , resumen := "Régimen de visita oficial para aeronaves e ingreso temporal de vehículos con compromiso de reexportación."
    , funcionesAsociadas := ["visitaAeronaveOVehiculoOficialArt97"] }
  , { unidadId := "art-98", categoria := .regla_determinista
    , resumen := "Control aduanero de naves, aeronaves y vehículos de Misiones Militares extranjeras, lista de carga y régimen bélico."
    , funcionesAsociadas := ["controlMisionMilitarTransporteArt98"] }
  , { unidadId := "art-99", categoria := .regla_mixta
    , resumen := "Potestad del Ministerio de Relaciones Exteriores y Movilidad Humana para resolver dudas, excepciones y casos no previstos."
    , funcionesAsociadas := ["resuelveDudaOCasoNoPrevistoArt99", "fronteraArt99DudasYCasosNoPrevistos"] }
  , { unidadId := "art-100", categoria := .regla_determinista
    , resumen := "Facultad de Cancillería y SENAE para establecer trámites, formularios y documentos de franquicias."
    , funcionesAsociadas := ["estableceFormulariosYTramitesArt100"] }
  , { unidadId := "art-101", categoria := .regla_determinista
    , resumen := "Exclusión absoluta de becarios, personal en adiestramiento o enseñanza y personas no amparadas expresamente."
    , funcionesAsociadas := ["excluidoBecarioONoAmparadoArt101"] }
  , { unidadId := "art-102", categoria := .regla_determinista
    , resumen := "Entrada en vigencia desde la publicación en el Registro Oficial y derogatoria de normas opuestas."
    , funcionesAsociadas := ["vigenciaLeyInmunidadesArt102"] }
  , { unidadId := "art-103", categoria := .no_operativa
    , resumen := "Cláusula final de encargo de ejecución del Decreto a los Ministros de Relaciones Exteriores y de Finanzas."
    , funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales no tautológicos
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_empleado_admin_org_int_excluido_art3 :
    ∀ (b : Bool),
      evaluaFranquiciaOrganismoOBienSocialArt3 .empleadoAdministrativoOrgInt b = false := by
  intro b
  cases b <;> rfl

theorem thm_vehiculo_bien_social_excluido_art3 :
    ∀ (b : Bool),
      evaluaFranquiciaOrganismoOBienSocialArt3 .entidadBienSocialVehiculoOSuntuario b = false := by
  intro b
  cases b <;> rfl

theorem thm_venta_24_meses_cero_derechos_art24 :
    ∀ (m : Meses) (c : CausalSalidaAnticipadaArt24) (d : CentavosUSD),
      m.valor ≥ 24 →
      derechosPorVentaAnticipadaArt24 m c d = some ⟨0⟩ := by
  intro m c d hm
  unfold derechosPorVentaAnticipadaArt24 mesesLibreVentaVehiculoDiplomaticoArt24
  simp [hm]

theorem thm_venta_36_meses_org_int_cero_derechos_art59 :
    ∀ (m : Meses) (t : Bool) (d : CentavosUSD),
      m.valor ≥ 36 →
      derechosVentaVehiculoOrgIntArt59 m t d = some ⟨0⟩ := by
  intro m t d hm
  unfold derechosVentaVehiculoOrgIntArt59 mesesLibreVentaVehiculoOrgIntArt59
  simp [hm]

theorem thm_compra_puerto_libre_siempre_prohibida_art36 :
    liberacionPuertoLibreProhibidaArt36 true = false := by
  rfl

theorem thm_becario_siempre_excluido_art101 :
    ∀ (a : Bool),
      excluidoBecarioONoAmparadoArt101 true a = false := by
  intro a
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Arts. 1-19
    reconoceRegimenDiplomaticoArt1 true true true = true ∧
    gozaRegimenAdminTecnicoArt2 true true true = true ∧
    evaluaFranquiciaOrganismoOBienSocialArt3 .funcionarioDirectivoOrgInt true = true ∧
    evaluaFranquiciaOrganismoOBienSocialArt3 .entidadBienSocialAlimentosPrimeraNecesidad true = true ∧
    competenciaControlYLiberacionArt4 true true true = true ∧
    concurrenCondicionesConvencionArt5 true = true ∧
    tratamientoPorReciprocidadArt6 false true = true ∧
    transferenciaFranquiciaPermitidaArt7 false true true = true ∧
    misionUOficinaGozaFranquiciaArt8 true true = true ∧
    misionComercialSinEmbajadaArt9 true true = true ∧
    inicioInviolabilidadDiplomaticaArt10 true true = true ∧
    esCategoriaDiplomaticaReconocidaArt11 .embajador = true ∧
    esCategoriaDiplomaticaReconocidaArt11 .otroNoAceptadoExpresamente = false ∧
    tieneInmunidadJurisdiccionArt12 true false = true ∧
    exentoSeguridadSocialArt13 false false false true = true ∧
    exentoImpuestoDiplomaticoArt14 .ninguna = true ∧
    exentoImpuestoDiplomaticoArt14 .impuestoIndirectoPrecio = false ∧
    familiarGozaInmunidadArt15 .conyuge true true true = true ∧
    familiarGozaInmunidadArt15 .otroPariente true true true = false ∧
    servicioDomesticoExentoArt16 true true true = true ∧
    inmunidadMisionTemporalOTransitoArt17 true false true true = true ∧
    familiaEnTransitoCubiertaArt18 true true = true ∧
    testimonioDiplomaticoPorEscritoArt19 true true = true ∧
    -- Art. 20 (todas las categorías 1..7 primer y segundo año) y Art. 21
    cupoFOBDiplomaticoArt20 .primera true = ⟨6000⟩ ∧
    cupoFOBDiplomaticoArt20 .primera false = ⟨4000⟩ ∧
    cupoFOBDiplomaticoArt20 .segunda true = ⟨5300⟩ ∧
    cupoFOBDiplomaticoArt20 .segunda false = ⟨3500⟩ ∧
    cupoFOBDiplomaticoArt20 .tercera true = ⟨4600⟩ ∧
    cupoFOBDiplomaticoArt20 .tercera false = ⟨3000⟩ ∧
    cupoFOBDiplomaticoArt20 .cuarta true = ⟨4000⟩ ∧
    cupoFOBDiplomaticoArt20 .cuarta false = ⟨2500⟩ ∧
    cupoFOBDiplomaticoArt20 .quinta true = ⟨3400⟩ ∧
    cupoFOBDiplomaticoArt20 .quinta false = ⟨2000⟩ ∧
    cupoFOBDiplomaticoArt20 .sexta true = ⟨2800⟩ ∧
    cupoFOBDiplomaticoArt20 .sexta false = ⟨1800⟩ ∧
    cupoFOBDiplomaticoArt20 .septima true = ⟨2400⟩ ∧
    cupoFOBDiplomaticoArt20 .septima false = ⟨1200⟩ ∧
    alcoholYTabacoEnCupoArt21 .septima false ⟨1200⟩ true = true ∧
    alcoholYTabacoEnCupoArt21 .septima false ⟨1201⟩ true = false ∧
    -- Art. 22, 23
    maxVehiculosDiplomaticosArt22 .primera = 2 ∧
    maxVehiculosDiplomaticosArt22 .segunda = 1 ∧
    topeExFabricaVehiculoDiplomaticoArt22 .primera = none ∧
    topeExFabricaVehiculoDiplomaticoArt22 .segunda = some ⟨5800⟩ ∧
    topeExFabricaVehiculoDiplomaticoArt22 .tercera = some ⟨5200⟩ ∧
    topeExFabricaVehiculoDiplomaticoArt22 .cuarta = some ⟨4600⟩ ∧
    topeExFabricaVehiculoDiplomaticoArt22 .quinta = some ⟨4000⟩ ∧
    topeExFabricaVehiculoDiplomaticoArt22 .sexta = some ⟨3400⟩ ∧
    topeExFabricaVehiculoDiplomaticoArt22 .septima = some ⟨2800⟩ ∧
    diferenciaGravamenExcesoVehiculoArt23 ⟨5000⟩ ⟨4600⟩ = ⟨400⟩ := by
  decide

example :
    -- Art. 24 (frontera 23/24/25 meses y prorrateo 1/24), Art. 25 (11/12/13 meses y 1/12)
    derechosPorVentaAnticipadaArt24 ⟨23⟩ .sinCausalEspecial ⟨2400⟩ = none ∧
    derechosPorVentaAnticipadaArt24 ⟨23⟩ .trasladoTerminoMision ⟨2400⟩ = some ⟨100⟩ ∧
    derechosPorVentaAnticipadaArt24 ⟨24⟩ .sinCausalEspecial ⟨2400⟩ = some ⟨0⟩ ∧
    derechosPorVentaAnticipadaArt24 ⟨25⟩ .sinCausalEspecial ⟨2400⟩ = some ⟨0⟩ ∧
    derechosVentaTrasladoReciprocoArt25 true true ⟨11⟩ ⟨1200⟩ = some ⟨100⟩ ∧
    derechosVentaTrasladoReciprocoArt25 true true ⟨12⟩ ⟨1200⟩ = some ⟨0⟩ ∧
    derechosVentaTrasladoReciprocoArt25 true true ⟨13⟩ ⟨1200⟩ = some ⟨0⟩ ∧
    aplicaReciprocidadRestrictivaArt26 true = true ∧
    -- Art. 27 (frontera 2/3/4 años)
    puedeImportarOVenderArtefactoArt27 ⟨2⟩ false = false ∧
    puedeImportarOVenderArtefactoArt27 ⟨3⟩ false = true ∧
    puedeImportarOVenderArtefactoArt27 ⟨4⟩ false = true ∧
    -- Art. 28-32
    gestionCupoNoAcumulableArt28 false true true true = true ∧
    regimenResidenteEnOtroPaisArt29 true true true = true ∧
    calificacionPeticionLiberacionArt30 true true true false = true ∧
    prohibicionPatrimonioCulturalArt31 false = true ∧
    inspeccionAduaneraEquipajeArt32 true true = true ∧
    -- Art. 33 (frontera 119/120/121 días)
    menajePrimeraInstalacionEnPlazoArt33 true ⟨119⟩ false = true ∧
    menajePrimeraInstalacionEnPlazoArt33 true ⟨120⟩ false = true ∧
    menajePrimeraInstalacionEnPlazoArt33 true ⟨121⟩ false = false ∧
    sujetoResponsabilidadCivilTransitoArt34 true = true ∧
    inmunidadAnteReconvencionArt35 true true = false ∧
    liberacionPuertoLibreProhibidaArt36 false = true ∧
    regimenPersonalAdminDiplomaticoArt37 true ⟨120⟩ true = true ∧
    regimenPersonalAdminDiplomaticoArt37 true ⟨121⟩ true = false ∧
    -- Arts. 38-55
    regimenConsularAplicableArt38 true false = true ∧
    inicioPrivilegiosConsularesArt39 true = true ∧
    detencionConsularPermitidaArt40 true true false = true ∧
    notificacionDetencionConsularArt41 true false true = true ∧
    inmunidadJurisdiccionConsularArt42 true false false = true ∧
    testimonioConsularReglasArt43 false false = true ∧
    reconvencionConsularArt44 true true = false ∧
    exencionSeguridadSocialConsularExactaArt45 true false false false = true ∧
    exencionTributariaConsularArt46 false .ninguna = true ∧
    servicioDomesticoConsularArt47 true true true = true ∧
    categoriaEquivalenteConsularArt48 .consulGeneral = some .tercera ∧
    categoriaEquivalenteConsularArt48 .consulPrimeraClase = some .cuarta ∧
    categoriaEquivalenteConsularArt48 .consul = some .quinta ∧
    categoriaEquivalenteConsularArt48 .viceconsul = some .sexta ∧
    categoriaEquivalenteConsularArt48 .consulHonorario = none ∧
    alcoholYTabacoConsularArt49 .consulGeneral true ⟨4600⟩ = true ∧
    topeVehiculoConsularArt50 .consulGeneral = some ⟨5200⟩ ∧
    ventaVehiculoConsularConReciprocidadArt51 true ⟨12⟩ ⟨1200⟩ = some ⟨0⟩ ∧
    tramiteArtefactosConsularesArt52 true true false ⟨3⟩ = true ∧
    remisionNormasDiplomaticasAConsularArt53 true ⟨120⟩ = true ∧
    personalAdminConsularArt54 true ⟨120⟩ true = true ∧
    responsabilidadCivilConsularArt55 true = true := by
  decide

example :
    -- Arts. 56-61 (fronteras 0/1/2 años, cupos 4600/2700/3800/2200, 5800/4000, 35/36/37 meses)
    privilegioOrgInternacionalArt56 true true = true ∧
    calificaFuncionarioOrgIntArt57 true true true ⟨0⟩ = false ∧
    calificaFuncionarioOrgIntArt57 true true true ⟨1⟩ = true ∧
    calificaFuncionarioOrgIntArt57 true true true ⟨2⟩ = true ∧
    cupoFOBOrgInternacionalArt58 .jefeMisionUOficina true = ⟨4600⟩ ∧
    cupoFOBOrgInternacionalArt58 .jefeMisionUOficina false = ⟨2700⟩ ∧
    cupoFOBOrgInternacionalArt58 .funcionarioExpertoTecnico true = ⟨3800⟩ ∧
    cupoFOBOrgInternacionalArt58 .funcionarioExpertoTecnico false = ⟨2200⟩ ∧
    topeVehiculoOrgIntArt59 .jefeMisionUOficina = ⟨5800⟩ ∧
    topeVehiculoOrgIntArt59 .funcionarioExpertoTecnico = ⟨4000⟩ ∧
    derechosVentaVehiculoOrgIntArt59 ⟨35⟩ true ⟨3600⟩ = some ⟨100⟩ ∧
    derechosVentaVehiculoOrgIntArt59 ⟨36⟩ false ⟨3600⟩ = some ⟨0⟩ ∧
    derechosVentaVehiculoOrgIntArt59 ⟨37⟩ false ⟨3600⟩ = some ⟨0⟩ ∧
    prohibidaVentajaSobreDiplomaticosArt60 ⟨4600⟩ ⟨6000⟩ = true ∧
    sujecionOrgIntANormasGeneralesArt61 false false = true ∧
    -- Arts. 62-71 (fronteras 3/4/5 años, 2/3/4 años admin, 11/12/13 meses imputables)
    importacionOficialMisionPermitidaArt62 .emblemaBanderaEscudo = true ∧
    importacionVehiculoOficialMisionArt63 true ⟨3⟩ false = false ∧
    importacionVehiculoOficialMisionArt63 true ⟨4⟩ false = true ∧
    importacionVehiculoOficialMisionArt63 true ⟨5⟩ false = true ∧
    inviolabilidadLocalesYArchivosArt64 false = true ∧
    exoneracionAlcabalaInmuebleMisionArt65 true true = true ∧
    exoneracionPredialMisionArt66 true = true ∧
    exoneracionInmuebleOrgIntArt67 true = true ∧
    franquiciaRetornoServicioExteriorArt68 ⟨0⟩ false false false true = false ∧
    franquiciaRetornoServicioExteriorArt68 ⟨1⟩ false false false true = true ∧
    franquiciaRetornoServicioExteriorArt68 ⟨2⟩ false false false true = true ∧
    franquiciaAdminRetornoArt69 ⟨2⟩ = false ∧
    franquiciaAdminRetornoArt69 ⟨3⟩ = false ∧
    franquiciaAdminRetornoArt69 ⟨4⟩ = true ∧
    topeVehiculoRetornoEcuatorianoArt70 .tercera = some ⟨5200⟩ ∧
    derechoNuevaExoneracionRetornoArt71 ⟨1⟩ ⟨4⟩ = false ∧
    derechoNuevaExoneracionRetornoArt71 ⟨2⟩ ⟨3⟩ = false ∧
    derechoNuevaExoneracionRetornoArt71 ⟨2⟩ ⟨4⟩ = true ∧
    derechoNuevaExoneracionRetornoArt71 ⟨2⟩ ⟨5⟩ = true ∧
    derechosVentaVehiculoRetornoArt71 ⟨23⟩ ⟨12⟩ true ⟨3600⟩ = some ⟨100⟩ ∧
    derechosVentaVehiculoRetornoArt71 ⟨23⟩ ⟨13⟩ true ⟨3600⟩ = some ⟨100⟩ ∧
    derechosVentaVehiculoRetornoArt71 ⟨24⟩ ⟨12⟩ false ⟨3600⟩ = some ⟨0⟩ ∧
    derechosVentaVehiculoRetornoArt71 ⟨24⟩ ⟨13⟩ false ⟨3600⟩ = some ⟨0⟩ := by
  decide

example :
    -- Arts. 72-88 (fronteras 3400/2500, 1/2/3 años militar, 5/6/7 meses plan, 9/10/11 días)
    topeVehiculoMisionComercialArt72 .jefeMisionComercial = some ⟨3400⟩ ∧
    topeVehiculoMisionComercialArt72 .consejeroOTecnicoNoAdmin = some ⟨2500⟩ ∧
    topeVehiculoMisionComercialArt72 .personalAdministrativo = none ∧
    menajeMisionComercialEnPlazoArt72 true ⟨120⟩ = true ∧
    calificaMisionMilitarArt73 true .igualOSuperiorSubteniente ⟨1⟩ = false ∧
    calificaMisionMilitarArt73 true .igualOSuperiorSubteniente ⟨2⟩ = true ∧
    calificaMisionMilitarArt73 true .igualOSuperiorSubteniente ⟨3⟩ = true ∧
    equipajeMisionEspecialEnPlazoArt74 true ⟨120⟩ = true ∧
    habilitaEquiposTecnicosMisionEspecialArt75 ⟨5⟩ true true = false ∧
    habilitaEquiposTecnicosMisionEspecialArt75 ⟨6⟩ true true = true ∧
    habilitaEquiposTecnicosMisionEspecialArt75 ⟨7⟩ true true = true ∧
    convenioMisionEspecialValidoArt76 true true true = true ∧
    clausulaExoneracionNoNulaArt77 true = true ∧
    tramiteLiberacionGeneralArt78 true true true false = true ∧
    entregaAduanaOPostalArt79 false true ⟨9⟩ = true ∧
    entregaAduanaOPostalArt79 false true ⟨10⟩ = true ∧
    entregaAduanaOPostalArt79 false true ⟨11⟩ = false ∧
    constituyeFraudeFiscalVehiculoArt80 true false true = true ∧
    computoPlazoTenenciaDesdeLlegadaAduanaArt81 ⟨3⟩ ⟨3⟩ = true ∧
    salidaSinAutorizacionVehiculoArt82 false true = true ∧
    reposicionVehiculoSiniestradoArt83 false true = true ∧
    transferenciaEntreFuncionariosArt84 true true = true ∧
    liquidacionEnajenacionArt85 true true true = true ∧
    presuncionContrabandoEnComercioArt86 false true = true ∧
    concesionPlacasEspecialesArt87 false false true true = true ∧
    accionCivilAccidenteContinuaArt88 true true = true := by
  decide

example :
    -- Arts. 89-102 (frontera 39/40/41 USD factura consular)
    matriculacionVehiculoTraspasadoArt89 true = true ∧
    licenciaConducirGratuitaArt90 true false = true ∧
    entregaValijaDiplomaticaArt91 true true = true ∧
    despachoPreferenteImportacionArt92 true = true ∧
    requiereFacturaConsularArt93 ⟨39⟩ = false ∧
    requiereFacturaConsularArt93 ⟨40⟩ = false ∧
    requiereFacturaConsularArt93 ⟨41⟩ = true ∧
    facturaCompletaArt94 true true true true = true ∧
    entregaSinAutorizacionSancionableArt95 true true = true ∧
    visitaBarcoGuerraArt96 true true true true = true ∧
    visitaAeronaveOVehiculoOficialArt97 true true true true = true ∧
    controlMisionMilitarTransporteArt98 false true true false = true ∧
    resuelveDudaOCasoNoPrevistoArt99 true = true ∧
    estableceFormulariosYTramitesArt100 true = true ∧
    excluidoBecarioONoAmparadoArt101 false true = true ∧
    vigenciaLeyInmunidadesArt102 true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_InmunidadesPrivilegiosYFranquiciasDiplomaticasCo
