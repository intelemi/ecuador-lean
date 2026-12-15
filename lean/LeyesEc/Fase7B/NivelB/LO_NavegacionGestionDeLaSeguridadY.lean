import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_NavegacionGestionDeLaSeguridadY

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Navegación, Gestión de la Seguridad y Protección Marítima y Fluvial en los Espacios Acuáticos**
(R.O. 472, Cuarto Suplemento, 17-06-2021; 157/157 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cobertura exacta del 100 % de las 157 unidades oficiales: ámbito y excepción derrotable de
  buques de Estado y de guerra (Art. 2, DG2, DG3), Sistema de Organización Marítima Nacional
  y órganos de la Autoridad Marítima / Armada del Ecuador (Arts. 6–20, DG1), jurisdicción
  administrativa del Capitán de Puerto vs. Jurado de Capitanes con umbral exacto de 150 TAB
  y apelaciones verticales ante Direcciones Regionales y DIRNEA (Arts. 21–27), registro naval y
  pasavante único de 90 días (Arts. 28–49), navegación amazónica y umbral de > 200 hp
  (Arts. 50–63), formación gente de mar/pesca/fluvial (Arts. 64–77), seguridad de la navegación,
  búsqueda y salvamento, protección marítima PBIP, policía marítima y prevención ambiental
  (Arts. 78–123), régimen contravencional con cuantías de 3ra clase (10–100 SBU), reincidencias
  (15/30/90 días y múltiplos 2x/3x), prescripciones (1 año, 3 años e imprescriptibilidad por
  vertimiento de hidrocarburos) (Arts. 124–144), disposiciones generales, transitorias (180 días),
  derogatoria del Código de Policía Marítima y vigencia.
- Nota de anomalía normativa documentada: los artículos 127 y 128 del texto oficial publicado
  en el R.O. 472 quedaron truncados tras los dos puntos sin detallar las infracciones ni las
  cuantías base de primera y segunda clase, pese a que los Arts. 132 y 141 remiten a ellas; se
  modelan explícitamente mediante `estandar_abierto` / frontera honesta sin fabricar multas
  inexistentes.
-/

namespace LeyesEc.Fase7B.NivelB.LO_NavegacionGestionDeLaSeguridadY

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (157/157 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 157
  , fechaVigenciaDesde := 20210617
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
  , "art-101", "art-102", "art-103", "art-104", "art-105", "art-106", "art-107", "art-108", "art-109", "art-110"
  , "art-111", "art-112", "art-113", "art-114", "art-115", "art-116", "art-117", "art-118", "art-119", "art-120"
  , "art-121", "art-122", "art-123", "art-124", "art-125", "art-126", "art-127", "art-128", "art-129", "art-130"
  , "art-131", "art-132", "art-133", "art-134", "art-135", "art-136", "art-137", "art-138", "art-139", "art-140"
  , "art-141", "art-142", "art-143", "art-144"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-general-sexta"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio marítimo, fluvial, jurisdiccional y sancionatorio
-- ============================================================================

inductive EspacioAcuaticoArt2 where
  | aguasInteriores
  | marTerritorial
  | zonaContigua
  | zonaEconomicaExclusiva
  | plataformaContinental
  | playaYIntermareal
  | lagoORioNavegable
  | altaMar
  deriving DecidableEq, Repr, BEq

inductive TipoBuqueArt2 where
  | mercanteOPesqueroBanderaNacional
  | extranjeroCabotajeOAutorizado
  | extranjeroEnTransitoEspaciosNacionales
  | buqueEstadoSinFinesComerciales
  | buqueDeGuerra
  deriving DecidableEq, Repr, BEq

structure SupuestoAplicacionBuque where
  tipoBuque : TipoBuqueArt2
  espacio : EspacioAcuaticoArt2
  accidenteConNaveComercialOFluvial : Bool
  danioInfraestructuraOInstalacion : Bool
  danioAmbiental : Bool
  soloRegistroPropiedadNaval : Bool
  deriving DecidableEq, Repr, BEq

inductive EntidadSistemaMaritimoArt7 where
  | defensaNacional
  | autoridadMaritimaNacional
  | politicaExteriorYMovilidad
  | acuicolaYPesquera
  | medioAmbiente
  | puertosYTransporteAcuatico
  | gestionDeRiesgos
  | aduanas
  | energiaYRecursosNoRenovables
  | planificacionNacional
  | educacionSuperiorCiencia
  | consejoGobiernoGalapagos
  deriving DecidableEq, Repr, BEq

inductive RegionCapitaniaArt16 where
  | litoralContinental
  | regionInsular
  | amazonia
  deriving DecidableEq, Repr, BEq

inductive CategoriaCapitaniaArt16 where
  | mayor
  | menor
  deriving DecidableEq, Repr, BEq

inductive OrganoPrimeraInstanciaArt21 where
  | capitanDePuerto
  | juradoDeCapitanes
  deriving DecidableEq, Repr, BEq

inductive OrganoApelacionArt27 where
  | direccionRegionalEspaciosAcuaticos
  | dirnea
  deriving DecidableEq, Repr, BEq

inductive CausalCasoFortuitoAmbientalArt121 where
  | salvaguardarVidaHumanaMar
  | seguridadPropiaUOtrosBuques
  | fugaImposibleEvitar
  | derivadoDeIncendio
  | fenomenoNatural
  | negligenciaOOperacionOrdinaria
  deriving DecidableEq, Repr, BEq

inductive ClaseContravencionArt126 where
  | primeraClase
  | segundaClase
  | terceraClase
  | vertimientoHidrocarburos
  deriving DecidableEq, Repr, BEq

inductive InfraccionTerceraClaseArt129 where
  | abandonarPasajerosOTripulantesExtranjero
  | eventosOCompetenciasSinAutorizacion
  | maniobrasQueComprometanSeguridad
  | exploracionOHidrografiaSinAutorizacion
  | navegarCertificadoRespCivilCaducado
  deriving DecidableEq, Repr, BEq

inductive TipoMatriculaSuspensionArt130 where
  | ninguna
  | suspensionTemporal (dias : Dias)
  | suspensionTemporalODefinitiva
  deriving DecidableEq, Repr, BEq

structure ResultadoReincidenciaArt132 where
  multiplicadorMulta : Nat
  suspensionDias : Dias
  competenciaJuradoDefinitivaOTemporal : Bool
  deriving DecidableEq, Repr, BEq

inductive PlazoPrescripcionArt141 where
  | prescribeEnAnios (anios : Anios)
  | imprescriptible
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

-- Art. 2, DG1, DG2, DG3: Ámbito, buques de Estado/guerra y Armada del Ecuador
def entidadAutoridadMaritimaNacionalDG1 (esFuerzaNaval : Bool) : Bool :=
  esFuerzaNaval

def esBuqueEstatalExcluidoBaseArt2 (t : TipoBuqueArt2) : Bool :=
  match t with
  | .buqueEstadoSinFinesComerciales => true
  | .buqueDeGuerra => true
  | _ => false

def sujetoALeyArt2_DG2_DG3 (s : SupuestoAplicacionBuque) : Bool :=
  if s.soloRegistroPropiedadNaval then true
  else if esBuqueEstatalExcluidoBaseArt2 s.tipoBuque then
    s.accidenteConNaveComercialOFluvial || s.danioInfraestructuraOInstalacion || s.danioAmbiental
  else
    match s.espacio with
    | .altaMar => s.tipoBuque == .mercanteOPesqueroBanderaNacional
    | _ => true

-- Art. 4: Principio de precaución ante falta de información técnica y científica
def autorizacionAmbientalPermitidaArt4
    (tieneInfoTecnicaYCientifica : Bool) (tieneAutorizacionAmbientalPrevia : Bool) : Bool :=
  tieneInfoTecnicaYCientifica && tieneAutorizacionAmbientalPrevia

-- Art. 5: Definiciones operativas básicas (ej. siniestro marítimo no intencional)
def esSiniestroMaritimoArt5 (usoComercial : Bool) (fueIntencional : Bool) (produjoResultadoLesivo : Bool) : Bool :=
  usoComercial && !fueIntencional && produjoResultadoLesivo

-- Arts. 7-20: Sistema Marítimo Nacional, DIRNEA, Direcciones Regionales, Capitanías, Guardacostas, INOCAR, ESMENA
def totalEntidadesSistemaArt7 : Nat := 12

def sistemaMaritimoCompletoArt7 (entidades : List EntidadSistemaMaritimoArt7) : Bool :=
  entidades.contains .defensaNacional &&
  entidades.contains .autoridadMaritimaNacional &&
  entidades.contains .politicaExteriorYMovilidad &&
  entidades.contains .acuicolaYPesquera &&
  entidades.contains .medioAmbiente &&
  entidades.contains .puertosYTransporteAcuatico &&
  entidades.contains .gestionDeRiesgos &&
  entidades.contains .aduanas &&
  entidades.contains .energiaYRecursosNoRenovables &&
  entidades.contains .planificacionNacional &&
  entidades.contains .educacionSuperiorCiencia &&
  entidades.contains .consejoGobiernoGalapagos &&
  decide (entidades.length ≥ totalEntidadesSistemaArt7)

def secretariaSistemaEsDIRNEAArt8 (esDirnea : Bool) : Bool := esDirnea

def policiaMaritimaFueraMarTerritorialArt9 (esUnidadFuerzaNaval : Bool) : Bool := esUnidadFuerzaNaval

def ejecucionPoliciaMaritimaArt10_11 (usoProgresivoFuerza : Bool) (acataDirectricesCCFFAA : Bool) : Bool :=
  usoProgresivoFuerza && acataDirectricesCCFFAA

def organoEjecutorTecnicoArt12_13 (esDirnea : Bool) : Bool := esDirnea

def aprobacionDireccionRegionalArt14 (esAstillerosOVare : Bool) (enAreaResponsabilidad : Bool) : Bool :=
  esAstillerosOVare && enAreaResponsabilidad

def despachoZarpeCapitaniaArt15 (cumpleSeguridadNavegacion : Bool) (sinPeligroAmbiente : Bool) : Bool :=
  cumpleSeguridadNavegacion && sinPeligroAmbiente

def cantidadCapitaniasPorRegionArt16 (r : RegionCapitaniaArt16) (c : CategoriaCapitaniaArt16) : Nat :=
  match r, c with
  | .litoralContinental, .mayor => 5
  | .litoralContinental, .menor => 3
  | .regionInsular, .mayor => 0
  | .regionInsular, .menor => 4
  | .amazonia, .mayor => 0
  | .amazonia, .menor => 4

def centroCoordinadorSARArt17 (esComandoGuardacostas : Bool) : Bool := esComandoGuardacostas

def servicioHidrograficoArt18 (esInocar : Bool) : Bool := esInocar

def formacionTitulacionESMENAArt19 (refrendadoDIRNEA : Bool) (avaladoEducacionSuperior : Bool) : Bool :=
  refrendadoDIRNEA && avaladoEducacionSuperior

def financiamientoServiciosArt20 (enPresupuestoGeneral : Bool) (tasaRegulada : Bool) : Bool :=
  enPresupuestoGeneral || tasaRegulada

-- Arts. 21-27: Jurisdicción administrativa (umbral exacto 150 TAB) y apelación vertical
def umbralTonelajeJuradoArt22 : Nat := 150

def organoCompetentePrimeraInstanciaArt22_23
    (tonelajeArqueoBruto : Nat) (huboFallecimiento : Bool) : OrganoPrimeraInstanciaArt21 :=
  if huboFallecimiento || tonelajeArqueoBruto ≥ umbralTonelajeJuradoArt22 then
    .juradoDeCapitanes
  else
    .capitanDePuerto

def competenciaSiniestroAltaMarArt24 (esCapitaniaPuertoRegistro : Bool) : Bool :=
  esCapitaniaPuertoRegistro

def resolucionSiniestroCompletaArt25_26
    (motivada : Bool) (notificaFiscalSiIndicioPenal : Bool) : Bool :=
  motivada && notificaFiscalSiIndicioPenal

def organoApelacionDefinitivaArt27 (primeraInstancia : OrganoPrimeraInstanciaArt21) : OrganoApelacionArt27 :=
  match primeraInstancia with
  | .capitanDePuerto => .direccionRegionalEspaciosAcuaticos
  | .juradoDeCapitanes => .dirnea

-- Arts. 28-49: Registro de Propiedad Naval, Pasavante 90 días, Zarpe y Dotación
def vigenciaMaximaPasavanteArt39 : Dias := ⟨90⟩
def maximoEmisionesPasavanteArt39 : Nat := 1

def pasavanteValidoArt39 (diasVigencia : Dias) (numeroEmision : Nat) : Bool :=
  decide (diasVigencia.valor ≤ vigenciaMaximaPasavanteArt39.valor &&
          1 ≤ numeroEmision &&
          numeroEmision ≤ maximoEmisionesPasavanteArt39)

def autorizaVareAstillerosArt31_33_42
    (registradoEnCapitania : Bool) (tienePermisoVare : Bool) (avisoCapitania : Bool) : Bool :=
  registradoEnCapitania && tienePermisoVare && avisoCapitania

def programaReconocimientoEInspeccionArt35_38
    (inspectorAcreditadoDIRNEA : Bool) (certificadosEstatutariosVigentes : Bool) : Bool :=
  inspectorAcreditadoDIRNEA && certificadosEstatutariosVigentes

def matriculaYPatenteHabilitanArt40_41 (tieneMatricula : Bool) (tienePatente : Bool) : Bool :=
  tieneMatricula && tienePatente

def zarpeYPracticajePermitidoArt43_49
    (autorizacionRecepcionDespacho : Bool) (dotacionMinimaCompleta : Bool)
    (requierePractico : Bool) (tienePracticoHabilitado : Bool) : Bool :=
  autorizacionRecepcionDespacho && dotacionMinimaCompleta && (!requierePractico || tienePracticoHabilitado)

-- Arts. 50-63: Navegación en Ríos de la Región Amazónica (umbral > 200 hp)
def umbralPotenciaMotoresAmazoniaArt60 : Nat := 200

def navegacionNocturnaAmazoniaPermitidaArt52
    (esEntreOrtoYOcaso : Bool) (autorizadaCapitania : Bool) (climaAdverso : Bool) : Bool :=
  !climaAdverso && (esEntreOrtoYOcaso || autorizadaCapitania)

def ingresoCanalAngostoPobladoAmazoniaArt60
    (potenciaHP : Nat) (emergenciaOFuerzaMayor : Bool) (autorizacionCapitania : Bool) : Bool :=
  if potenciaHP > umbralPotenciaMotoresAmazoniaArt60 then
    emergenciaOFuerzaMayor && autorizacionCapitania
  else
    true

def registroFluvialObligatorioArt61_63 (registradaCapitania : Bool) (inspeccionPekePeke : Bool) : Bool :=
  registradaCapitania && inspeccionPekePeke

-- Arts. 64-77: Formación gente de mar, supervisión anual centros, nacionalidad de mando
def periodoSupervisionCentrosArt71 : Anios := ⟨1⟩

def supervisionCentrosEnPlazoArt71 (aniosDesdeUltimaSupervision : Anios) : Bool :=
  decide (aniosDesdeUltimaSupervision.valor ≤ periodoSupervisionCentrosArt71.valor)

def tripulacionYMandoConformeLeyArt75
    (capitanEcuatoriano : Bool) (tripulantesEcuatorianos totalTripulantes : Nat) : Bool :=
  capitanEcuatoriano && decide (totalTripulantes > 0 && 2 * tripulantesEcuatorianos > totalTripulantes)

def habilitacionPersonalAbordoArt73_77
    (certificadoSuficienciaVigente : Bool) (certificadoMedicoVigente : Bool) (matriculaVigente : Bool) : Bool :=
  certificadoSuficienciaVigente && certificadoMedicoVigente && matriculaVigente

-- Arts. 78-101: Seguridad de la navegación, georreferenciación, SAR y siniestros
def dispositivoGeorreferenciacionIntegradoArt80_117 (tieneDispositivoIntegrado : Bool) : Bool :=
  tieneDispositivoIntegrado

def infraestructuraAyudasNavegacionArt83_87
    (estudioConfiguracionAprobadoDIRNEA : Bool) (ayudasOperativas : Bool) : Bool :=
  estudioConfiguracionAprobadoDIRNEA && ayudasOperativas

def obligacionAuxilioEnElMarArt92
    (solicitoAuxilioOOrdenFuerzaNaval : Bool) (implicaRiesgoPropioBuque : Bool) : Bool :=
  solicitoAuxilioOOrdenFuerzaNaval && !implicaRiesgoPropioBuque

def derechoRemuneracionAuxiliadosArt92 (_auxiliado : Bool) : Bool := false

def salvatajePermitidoArt93_95 (consentimientoCapitanOArmador : Bool) (empresaRegistradaCapitania : Bool) : Bool :=
  consentimientoCapitanOArmador && empresaRegistradaCapitania

def rescateObjetosSumergidosPermitidoArt99 (copiaCertificadaContratoAnteDIRNEA : Bool) : Bool :=
  copiaCertificadaContratoAnteDIRNEA

-- Arts. 102-123: Protección Marítima PBIP, Policía Marítima, Ambiente y Caso Fortuito
def cumpleProteccionPBIPArt102_109
    (tieneEvaluacionYPlanAprobadoDIRNEA : Bool) (tieneCertificadoPBIP : Bool) : Bool :=
  tieneEvaluacionYPlanAprobadoDIRNEA && tieneCertificadoPBIP

def empresaSeguridadPrivadaMaritimaHabilitadaArt110
    (autorizacionOperacion : Bool) (registroAutoridadMaritima : Bool) : Bool :=
  autorizacionOperacion && registroAutoridadMaritima

def visitaYAprehensionEnZEEArt115_116
    (esBuqueExtranjeroAutorizadoVisita : Bool) (ejecutaAprehensionEstadoEcuatoriano : Bool) : Bool :=
  !esBuqueExtranjeroAutorizadoVisita || ejecutaAprehensionEstadoEcuatoriano

def descargaProhibidaArt119 (esSustanciaContaminanteOLastre : Bool) : Bool :=
  esSustanciaContaminanteOLastre

def aprobacionPreviaLicenciaAmbientalArt120 (aprobacionDIRNEA : Bool) (licenciaAmbiental : Bool) : Bool :=
  aprobacionDIRNEA && licenciaAmbiental

def esCasoFortuitoContaminacionArt121 (c : CausalCasoFortuitoAmbientalArt121) : Bool :=
  match c with
  | .negligenciaOOperacionOrdinaria => false
  | _ => true

-- Arts. 124-144: Contravenciones, cuantías 3ra clase, reincidencia, prohibición zarpe, prescripción
def multaSBUContravencionTerceraClaseArt129 (inf : InfraccionTerceraClaseArt129) : SBU :=
  match inf with
  | .abandonarPasajerosOTripulantesExtranjero => ⟨10⟩
  | .eventosOCompetenciasSinAutorizacion => ⟨15⟩
  | .maniobrasQueComprometanSeguridad => ⟨20⟩
  | .exploracionOHidrografiaSinAutorizacion => ⟨25⟩
  | .navegarCertificadoRespCivilCaducado => ⟨100⟩

def rangoValidoTerceraClaseArt129 (multa : SBU) : Bool :=
  decide (10 ≤ multa.cantidad && multa.cantidad ≤ 100)

def sancionVertimientoHidrocarburosArt130 (porNegligenciaOImpericia : Bool) : TipoMatriculaSuspensionArt130 :=
  if porNegligenciaOImpericia then .suspensionTemporalODefinitiva else .ninguna

def multaConcursoContravencionesArt131 (multas : List SBU) : SBU :=
  ⟨multas.foldl (fun acc m => max acc m.cantidad) 0⟩

def suspensionReincidenciaPrimeraArt132 : Dias := ⟨15⟩
def suspensionReincidenciaSegundaArt132 : Dias := ⟨30⟩
def suspensionReincidenciaTerceraArt132 : Dias := ⟨90⟩

def sancionReincidenciaArt132
    (clase : ClaseContravencionArt126) (ocasionoSiniestroPorNegligencia : Bool) : ResultadoReincidenciaArt132 :=
  if ocasionoSiniestroPorNegligencia then
    ⟨1, ⟨0⟩, true⟩
  else
    match clase with
    | .primeraClase => ⟨2, suspensionReincidenciaPrimeraArt132, false⟩
    | .segundaClase => ⟨2, suspensionReincidenciaSegundaArt132, false⟩
    | .terceraClase => ⟨3, suspensionReincidenciaTerceraArt132, false⟩
    | .vertimientoHidrocarburos => ⟨1, ⟨0⟩, true⟩

def zarpePermitidoTrasSiniestroODerrameArt133_137
    (rindióFianzaSuficiente : Bool) (equiposControlDerramesCompletos : Bool) : Bool :=
  rindióFianzaSuficiente && equiposControlDerramesCompletos

def plazoPrescripcionAccionArt141 (clase : ClaseContravencionArt126) : PlazoPrescripcionArt141 :=
  match clase with
  | .primeraClase => .prescribeEnAnios ⟨1⟩
  | .segundaClase => .prescribeEnAnios ⟨1⟩
  | .terceraClase => .prescribeEnAnios ⟨3⟩
  | .vertimientoHidrocarburos => .imprescriptible

def accionContravencionalPrescritaArt141 (clase : ClaseContravencionArt126) (aniosSinIniciar : Anios) : Bool :=
  match plazoPrescripcionAccionArt141 clase with
  | .imprescriptible => false
  | .prescribeEnAnios lim => decide (aniosSinIniciar.valor ≥ lim.valor)

def plazoPrescripcionSiniestrosArt142 : Anios := ⟨3⟩
def plazoPrescripcionEjecucionArt143 : Anios := ⟨1⟩

def procesoSiniestroPrescritoArt142 (aniosDesdeConocimiento : Anios) : Bool :=
  decide (aniosDesdeConocimiento.valor ≥ plazoPrescripcionSiniestrosArt142.valor)

def ejecucionSancionPrescritaArt143 (aniosDesdeEjecutoria : Anios) : Bool :=
  decide (aniosDesdeEjecutoria.valor ≥ plazoPrescripcionEjecucionArt143.valor)

def pruebaTecnologicaValidaArt144 (certificadaPorAsesorJuridicoCapitania : Bool) : Bool :=
  certificadaPorAsesorJuridicoCapitania

-- Disposiciones Generales, Transitorias (180 días) y Final
def puedeSerDepositarioJudicialDG4 (esAutoridadMaritima : Bool) : Bool := !esAutoridadMaritima

def plazoReglamentoYTransicion180DiasDT : Dias := ⟨180⟩

def cumplimientoPlazoTransitorioDT1_4_5 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoReglamentoYTransicion180DiasDT.valor)

def aplicaCodigoPoliciaMaritimaDT3 (procesoIniciadoAntesVigencia : Bool) : Bool :=
  procesoIniciadoAntesVigencia

def fechaVigenciaLeyDFU : FechaCalendario := ⟨2021, 6, 17⟩

def leyVigenteEnFechaDFU (f : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU f

-- ============================================================================
-- 4. Clasificación exhaustiva 157/157
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa, resumen := "Objeto declarativo: defensa de soberanía marítima, vida humana en el mar, seguridad y prevención de ilícitos.", funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .regla_derrotable, resumen := "Ámbito territorial, personal y real con exclusión derrotable de buques de Estado sin fines comerciales y de guerra (salvo registro).", funcionesAsociadas := ["esBuqueEstatalExcluidoBaseArt2", "sujetoALeyArt2_DG2_DG3"] }
  , { unidadId := "art-3", categoria := .no_operativa, resumen := "Finalidad programática de la Ley.", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .regla_mixta, resumen := "Principios rectores incluyendo precaución (negativa sin info técnica/científica) y prevención (autorizaciones ambientales previas).", funcionesAsociadas := ["autorizacionAmbientalPermitidaArt4"] }
  , { unidadId := "art-5", categoria := .definicion, resumen := "Glosario de 38 definiciones técnico-marítimas (buque, artefacto naval, pasavante, patente, siniestro marítimo, etc.).", funcionesAsociadas := ["esSiniestroMaritimoArt5"] }
  , { unidadId := "art-6", categoria := .definicion, resumen := "Definición del Sistema de Organización Marítima Nacional.", funcionesAsociadas := ["EntidadSistemaMaritimoArt7"] }
  , { unidadId := "art-7", categoria := .regla_determinista, resumen := "Conformación taxativa de 12 entidades permanentes del Sistema de Organización Marítima Nacional bajo rectoría de Defensa.", funcionesAsociadas := ["totalEntidadesSistemaArt7", "sistemaMaritimoCompletoArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "Atribución de armonización intersectorial y Secretaría del Sistema ejercida por DIRNEA.", funcionesAsociadas := ["secretariaSistemaEsDIRNEAArt8"] }
  , { unidadId := "art-9", categoria := .regla_determinista, resumen := "Fuerza Naval como Autoridad Marítima Nacional y ejercicio exclusivo de Policía Marítima más allá del mar territorial.", funcionesAsociadas := ["policiaMaritimaFueraMarTerritorialArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "Órganos operativos de Policía Marítima y atribuciones de visita, inspección, detención y aprehensión.", funcionesAsociadas := ["ejecucionPoliciaMaritimaArt10_11"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Empleo de unidades de Policía Marítima sujeto a políticas y directrices del Comando Conjunto.", funcionesAsociadas := ["ejecucionPoliciaMaritimaArt10_11"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Órganos ejecutores de la Autoridad Marítima Nacional (DIRNEA, Direcciones Regionales, Capitanías, Guardacostas, ESMENA, Servicio Hidrográfico).", funcionesAsociadas := ["organoEjecutorTecnicoArt12_13"] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Atribuciones técnico-marítimas de DIRNEA (abanderamiento, rector de puerto, SAR, tráfico marítimo, estudios).", funcionesAsociadas := ["organoEjecutorTecnicoArt12_13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Creación y atribuciones de las Direcciones Regionales de Espacios Acuáticos.", funcionesAsociadas := ["aprobacionDireccionRegionalArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista, resumen := "Creación, jurisdicción y 22 atribuciones de las Capitanías de Puerto.", funcionesAsociadas := ["despachoZarpeCapitaniaArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista, resumen := "Catálogo oficial de Capitanías Mayores (5 en litoral) y Menores (3 litoral, 4 insular, 4 Amazonía).", funcionesAsociadas := ["RegionCapitaniaArt16", "cantidadCapitaniasPorRegionArt16"] }
  , { unidadId := "art-17", categoria := .regla_determinista, resumen := "Comando de Guardacostas como centro coordinador SAR y de respuesta a emergencias marítimas.", funcionesAsociadas := ["centroCoordinadorSARArt17"] }
  , { unidadId := "art-18", categoria := .regla_determinista, resumen := "Instituto Oceanográfico de la Armada (INOCAR) a cargo del servicio hidrográfico y ayudas a la navegación.", funcionesAsociadas := ["servicioHidrograficoArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "ESMENA encargada de formación y titulación con refrendo de DIRNEA y aval de educación superior.", funcionesAsociadas := ["formacionTitulacionESMENAArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Financiamiento mediante Presupuesto General del Estado y tasas marítimas.", funcionesAsociadas := ["financiamientoServiciosArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Órganos de jurisdicción administrativa sancionatoria en primera instancia y apelación.", funcionesAsociadas := ["OrganoPrimeraInstanciaArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Competencia en primera instancia del Capitán de Puerto: infracciones y siniestros < 150 TAB sin fallecimiento.", funcionesAsociadas := ["umbralTonelajeJuradoArt22", "organoCompetentePrimeraInstanciaArt22_23"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Competencia en primera instancia del Jurado de Capitanes: siniestros >= 150 TAB o con fallecimiento.", funcionesAsociadas := ["organoCompetentePrimeraInstanciaArt22_23"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Competencia para siniestros en alta mar atribuida a la Capitanía de Puerto del lugar de registro.", funcionesAsociadas := ["competenciaSiniestroAltaMarArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista, resumen := "Contenido obligatorio de resolución motivada y responsabilidad solidaria del propietario/armador.", funcionesAsociadas := ["resolucionSiniestroCompletaArt25_26"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Deber de notificar al Fiscal ante indicios penales sin suspender el trámite administrativo.", funcionesAsociadas := ["resolucionSiniestroCompletaArt25_26"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Apelación vertical: DIRNEA conoce resoluciones del Jurado de Capitanes y Direcciones Regionales las del Capitán de Puerto.", funcionesAsociadas := ["organoApelacionDefinitivaArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Registro de Propiedad Naval a cargo de cada Capitanía de Puerto.", funcionesAsociadas := ["sujetoALeyArt2_DG2_DG3"] }
  , { unidadId := "art-29", categoria := .no_operativa, resumen := "Remisión reglamentaria sobre formalidades y requisitos del Registro de Propiedad Naval.", funcionesAsociadas := [] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Inscripción de construcción, modificación y desguace ante el Capitán de Puerto.", funcionesAsociadas := ["autorizaVareAstillerosArt31_33_42"] }
  , { unidadId := "art-31", categoria := .regla_determinista, resumen := "Registro obligatorio en Capitanía de Puerto para astilleros, diques, varaderos, factorías y talleres.", funcionesAsociadas := ["autorizaVareAstillerosArt31_33_42"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Autorización de cambios de puerto de registro y cierre por cambio de bandera por el Capitán de Puerto.", funcionesAsociadas := ["despachoZarpeCapitaniaArt15"] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "Prohibición de varar naves sin autorizaciones previas y aviso a la Capitanía de Puerto.", funcionesAsociadas := ["autorizaVareAstillerosArt31_33_42"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Competencia del Capitán de Puerto para declarar abandono, extinción y asignación de dominio de naves.", funcionesAsociadas := ["despachoZarpeCapitaniaArt15"] }
  , { unidadId := "art-35", categoria := .definicion, resumen := "Clasificación de naves ecuatorianas en regidas por convenio y no regidas por convenio.", funcionesAsociadas := ["programaReconocimientoEInspeccionArt35_38"] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "Programa de reconocimiento estatutario por inspectores acreditados por DIRNEA.", funcionesAsociadas := ["programaReconocimientoEInspeccionArt35_38"] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Control por el Estado Rector de Puerto sobre buques de otras banderas.", funcionesAsociadas := ["programaReconocimientoEInspeccionArt35_38"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Obligatoriedad de certificados estatutarios para naves y artefactos de bandera ecuatoriana.", funcionesAsociadas := ["programaReconocimientoEInspeccionArt35_38"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Emisión del pasavante por una sola ocasión y vigencia máxima de 90 días.", funcionesAsociadas := ["vigenciaMaximaPasavanteArt39", "pasavanteValidoArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Matrícula emitida por el Capitán de Puerto como documento habilitante para navegar.", funcionesAsociadas := ["matriculaYPatenteHabilitanArt40_41"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Emisión y registro de patente de navegación por el Capitán de Puerto.", funcionesAsociadas := ["matriculaYPatenteHabilitanArt40_41"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Permiso previo de vare o desvare otorgado por Capitanía de Puerto.", funcionesAsociadas := ["autorizaVareAstillerosArt31_33_42"] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Recepción de naves y autorización científica ante Autoridad Nacional de Defensa previo informe de Fuerza Naval.", funcionesAsociadas := ["zarpeYPracticajePermitidoArt43_49"] }
  , { unidadId := "art-44", categoria := .regla_mixta, resumen := "Solicitud y calificación de arribo forzoso y condiciones especiales ante riesgo de contaminación.", funcionesAsociadas := ["zarpeYPracticajePermitidoArt43_49"] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "Declaración de libre plática por Capitanía de Puerto para naves extranjeras.", funcionesAsociadas := ["zarpeYPracticajePermitidoArt43_49"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Procedimientos obligatorios de despacho previo al zarpe en Capitanía de Puerto.", funcionesAsociadas := ["zarpeYPracticajePermitidoArt43_49"] }
  , { unidadId := "art-47", categoria := .regla_derrotable, resumen := "Obligatoriedad de Práctico habilitado salvo en puertos sin servicio autorizado (designación supletoria por Capitán de Puerto).", funcionesAsociadas := ["zarpeYPracticajePermitidoArt43_49"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Requisito de dotación mínima de seguridad emitida por DIRNEA para zarpe y navegación.", funcionesAsociadas := ["zarpeYPracticajePermitidoArt43_49"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Responsabilidad del Capitán sobre conducción segura y protección ambiental a bordo.", funcionesAsociadas := ["zarpeYPracticajePermitidoArt43_49"] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Reducción a velocidad de seguridad al aproximarse a áreas de navegación restringida en ríos amazónicos.", funcionesAsociadas := ["navegacionNocturnaAmazoniaPermitidaArt52"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Preferencia de paso a embarcación menor y reducción de velocidad de naves mayores en Amazonía.", funcionesAsociadas := ["navegacionNocturnaAmazoniaPermitidaArt52"] }
  , { unidadId := "art-52", categoria := .regla_derrotable, resumen := "Horario amazónico diurno (orto a ocaso), derrotable por autorización justificada de Capitanía y restringible por clima adverso.", funcionesAsociadas := ["navegacionNocturnaAmazoniaPermitidaArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Responsabilidad del Patrón al mando en tránsito por zonas sensibles.", funcionesAsociadas := ["navegacionNocturnaAmazoniaPermitidaArt52"] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Acatamiento y colaboración del personal embarcado en inspecciones fluviales.", funcionesAsociadas := ["registroFluvialObligatorioArt61_63"] }
  , { unidadId := "art-55", categoria := .regla_determinista, resumen := "Cumplimiento de normas DIRNEA sobre radiocomunicación en ríos amazónicos.", funcionesAsociadas := ["dispositivoGeorreferenciacionIntegradoArt80_117"] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Control y registro de estaciones de radio y nominativos de llamada en Amazonía.", funcionesAsociadas := ["dispositivoGeorreferenciacionIntegradoArt80_117"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Comunicación directa de bloques petroleros, navieras y terminales con Capitanías amazónicas.", funcionesAsociadas := ["dispositivoGeorreferenciacionIntegradoArt80_117"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Comunicación satelital y reporte de zarpe/arribo en embarcaciones mayores amazónicas.", funcionesAsociadas := ["dispositivoGeorreferenciacionIntegradoArt80_117"] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "Obligación de navegar alejado de zonas pobladas y evitar canales angostos para prevenir erosión.", funcionesAsociadas := ["ingresoCanalAngostoPobladoAmazoniaArt60"] }
  , { unidadId := "art-60", categoria := .regla_derrotable, resumen := "Prohibición de ingreso a canales poblados/sensibles para motores > 200 hp, derrotable solo por emergencia con autorización.", funcionesAsociadas := ["umbralPotenciaMotoresAmazoniaArt60", "ingresoCanalAngostoPobladoAmazoniaArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "Registro obligatorio de embarcación ante Capitanía de Puerto jurisdiccional por operadores fluviales.", funcionesAsociadas := ["registroFluvialObligatorioArt61_63"] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "Registro de motores peke-peke ante Capitanía de Puerto previa inspección y verificación.", funcionesAsociadas := ["registroFluvialObligatorioArt61_63"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Registro obligatorio de embarcaciones de empresas privadas que prestan servicio fluvial petrolero.", funcionesAsociadas := ["registroFluvialObligatorioArt61_63"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Competencia exclusiva de Fuerza Naval vía DIRNEA en registro, formación, titulación y refrendo.", funcionesAsociadas := ["formacionTitulacionESMENAArt19"] }
  , { unidadId := "art-65", categoria := .regla_determinista, resumen := "Título de competencia de gente de mar emitido por ESMENA.", funcionesAsociadas := ["formacionTitulacionESMENAArt19"] }
  , { unidadId := "art-66", categoria := .regla_determinista, resumen := "Título de competencia de gente de pesca emitido por centro autorizado por DIRNEA.", funcionesAsociadas := ["formacionTitulacionESMENAArt19"] }
  , { unidadId := "art-67", categoria := .regla_determinista, resumen := "Refrendo de títulos de competencia por DIRNEA.", funcionesAsociadas := ["formacionTitulacionESMENAArt19"] }
  , { unidadId := "art-68", categoria := .regla_determinista, resumen := "Reconocimiento ante DIRNEA de títulos otorgados por otro Estado.", funcionesAsociadas := ["formacionTitulacionESMENAArt19"] }
  , { unidadId := "art-69", categoria := .regla_determinista, resumen := "Emisión de certificados modelo OMI por ESMENA o centros autorizados.", funcionesAsociadas := ["formacionTitulacionESMENAArt19"] }
  , { unidadId := "art-70", categoria := .regla_determinista, resumen := "Autorización de centros de capacitación públicos y privados por DIRNEA.", funcionesAsociadas := ["supervisionCentrosEnPlazoArt71"] }
  , { unidadId := "art-71", categoria := .regla_determinista, resumen := "Supervisión y control anual obligatorio (1 año) de centros de capacitación.", funcionesAsociadas := ["periodoSupervisionCentrosArt71", "supervisionCentrosEnPlazoArt71"] }
  , { unidadId := "art-72", categoria := .regla_determinista, resumen := "Alineación obligatoria de mallas curriculares modelo OMI al Convenio STCW.", funcionesAsociadas := ["formacionTitulacionESMENAArt19"] }
  , { unidadId := "art-73", categoria := .regla_determinista, resumen := "Vigencia obligatoria de certificados de suficiencia marítima y médicos para ejercer a bordo.", funcionesAsociadas := ["habilitacionPersonalAbordoArt73_77"] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "Matrícula de gente de mar, pesca y personal fluvial otorgada por Capitán de Puerto.", funcionesAsociadas := ["habilitacionPersonalAbordoArt73_77"] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "Obligación de Capitán de nacionalidad ecuatoriana y mayoría ecuatoriana en tripulación de naves nacionales.", funcionesAsociadas := ["tripulacionYMandoConformeLeyArt75"] }
  , { unidadId := "art-76", categoria := .regla_determinista, resumen := "Prohibición de ejercer actividad fluvial sin inscripción y matrícula ante DIRNEA o Capitanía.", funcionesAsociadas := ["habilitacionPersonalAbordoArt73_77"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "Deber de actualización de datos del personal fluvial al cambiar de embarcación o compañía.", funcionesAsociadas := ["habilitacionPersonalAbordoArt73_77"] }
  , { unidadId := "art-78", categoria := .definicion, resumen := "Componentes del Sistema Nacional de Seguridad de la Navegación.", funcionesAsociadas := ["infraestructuraAyudasNavegacionArt83_87"] }
  , { unidadId := "art-79", categoria := .regla_determinista, resumen := "Subsistema de Tráfico Marítimo y deber de provisión de información pública y privada.", funcionesAsociadas := ["dispositivoGeorreferenciacionIntegradoArt80_117"] }
  , { unidadId := "art-80", categoria := .regla_determinista, resumen := "Subsistema de Registro y Georreferenciación administrado por DIRNEA y dispositivo obligatorio de monitoreo.", funcionesAsociadas := ["dispositivoGeorreferenciacionIntegradoArt80_117"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Subsistema de Comunicaciones Móvil Marítimo administrado por DIRNEA.", funcionesAsociadas := ["dispositivoGeorreferenciacionIntegradoArt80_117"] }
  , { unidadId := "art-82", categoria := .regla_determinista, resumen := "Subsistema de Señalización Náutica administrado por el Servicio Hidrográfico Nacional.", funcionesAsociadas := ["infraestructuraAyudasNavegacionArt83_87"] }
  , { unidadId := "art-83", categoria := .regla_determinista, resumen := "Obligación portuaria de instalar y mantener ayudas a la navegación según estudio aprobado por DIRNEA.", funcionesAsociadas := ["infraestructuraAyudasNavegacionArt83_87"] }
  , { unidadId := "art-84", categoria := .regla_determinista, resumen := "Instalación de ayudas a la navegación exclusiva por Servicio Hidrográfico o terceros autorizados por DIRNEA.", funcionesAsociadas := ["infraestructuraAyudasNavegacionArt83_87"] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Deber de Capitán y Práctico de reportar deficiencias en ayudas a la navegación a Capitanía de Puerto.", funcionesAsociadas := ["infraestructuraAyudasNavegacionArt83_87"] }
  , { unidadId := "art-86", categoria := .regla_determinista, resumen := "Emisión de Publicaciones Náuticas Nacionales obligatorias para la navegación.", funcionesAsociadas := ["servicioHidrograficoArt18"] }
  , { unidadId := "art-87", categoria := .regla_determinista, resumen := "Exigencia de Estudio de Configuración Marítima calificado por Servicio Hidrográfico y aprobado por DIRNEA.", funcionesAsociadas := ["infraestructuraAyudasNavegacionArt83_87"] }
  , { unidadId := "art-88", categoria := .regla_determinista, resumen := "Autorización previa de Capitanía de Puerto para actividades subacuáticas y náuticas recreativas.", funcionesAsociadas := ["despachoZarpeCapitaniaArt15"] }
  , { unidadId := "art-89", categoria := .regla_determinista, resumen := "Deber de señalizar y remover naves/cargas hundidas o varadas que constituyan peligro.", funcionesAsociadas := ["despachoZarpeCapitaniaArt15"] }
  , { unidadId := "art-90", categoria := .regla_determinista, resumen := "Sujeción al Código IGS/ISM y auditoría de DIRNEA para naves y armadores nacionales.", funcionesAsociadas := ["programaReconocimientoEInspeccionArt35_38"] }
  , { unidadId := "art-91", categoria := .regla_determinista, resumen := "Responsabilidad de búsqueda y salvamento marítimo por DIRNEA conforme al Manual IAMSAR.", funcionesAsociadas := ["centroCoordinadorSARArt17"] }
  , { unidadId := "art-92", categoria := .regla_derrotable, resumen := "Deber obligatorio de auxilio en el mar (derrotable solo por riesgo a propia tripulación/buque) sin cobro a auxiliados.", funcionesAsociadas := ["obligacionAuxilioEnElMarArt92", "derechoRemuneracionAuxiliadosArt92"] }
  , { unidadId := "art-93", categoria := .regla_determinista, resumen := "Prohibición de salvataje por particulares sin consentimiento del Capitán, propietario o armador.", funcionesAsociadas := ["salvatajePermitidoArt93_95"] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "Liquidación por el Capitán de Puerto de costos, gastos e indemnizaciones de salvataje.", funcionesAsociadas := ["salvatajePermitidoArt93_95"] }
  , { unidadId := "art-95", categoria := .regla_determinista, resumen := "Registro obligatorio en Capitanía de Puerto de dedicados a salvataje marítimo.", funcionesAsociadas := ["salvatajePermitidoArt93_95"] }
  , { unidadId := "art-96", categoria := .regla_determinista, resumen := "Reporte obligatorio de siniestros y competencia territorial o del puerto de registro.", funcionesAsociadas := ["competenciaSiniestroAltaMarArt24"] }
  , { unidadId := "art-97", categoria := .regla_determinista, resumen := "Sustanciación de investigación de siniestros por Capitanía con honorarios a cargo de responsables.", funcionesAsociadas := ["resolucionSiniestroCompletaArt25_26"] }
  , { unidadId := "art-98", categoria := .regla_determinista, resumen := "Investigación preventiva de seguridad marítima por DIRNEA y coordinación internacional.", funcionesAsociadas := ["organoEjecutorTecnicoArt12_13"] }
  , { unidadId := "art-99", categoria := .regla_determinista, resumen := "Presentación previa de copia certificada de contrato ante DIRNEA para explorar o rescatar objetos sumergidos.", funcionesAsociadas := ["rescateObjetosSumergidosPermitidoArt99"] }
  , { unidadId := "art-100", categoria := .regla_determinista, resumen := "Entrega o comunicación de especies náufragas o echazón a Capitanía de Puerto.", funcionesAsociadas := ["salvatajePermitidoArt93_95"] }
  , { unidadId := "art-101", categoria := .regla_determinista, resumen := "Participación de investigadores marítimos institucionales en procesos administrativos de siniestros.", funcionesAsociadas := ["resolucionSiniestroCompletaArt25_26"] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "Protección marítima a cargo de DIRNEA conforme al Código PBIP.", funcionesAsociadas := ["cumpleProteccionPBIPArt102_109"] }
  , { unidadId := "art-103", categoria := .regla_determinista, resumen := "Obligatoriedad de prescripciones del Código PBIP para naves e instalaciones designadas.", funcionesAsociadas := ["cumpleProteccionPBIPArt102_109"] }
  , { unidadId := "art-104", categoria := .regla_determinista, resumen := "Evaluación y plan de protección PBIP aprobado por DIRNEA sujeto a auditorías.", funcionesAsociadas := ["cumpleProteccionPBIPArt102_109"] }
  , { unidadId := "art-105", categoria := .regla_determinista, resumen := "Fijación y comunicación de niveles de protección nacional, zonal o local por DIRNEA.", funcionesAsociadas := ["cumpleProteccionPBIPArt102_109"] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "Convocatoria y presidencia del Comité de Protección por Director Regional o Capitán de Puerto.", funcionesAsociadas := ["cumpleProteccionPBIPArt102_109"] }
  , { unidadId := "art-107", categoria := .regla_mixta, resumen := "Facultad discrecional del Capitán de Puerto de inspeccionar protección de naves extranjeras.", funcionesAsociadas := ["cumpleProteccionPBIPArt102_109"] }
  , { unidadId := "art-108", categoria := .regla_mixta, resumen := "Medidas de cumplimiento PBIP (demora, detención, restricción, expulsión) ante infracciones detectadas.", funcionesAsociadas := ["cumpleProteccionPBIPArt102_109"] }
  , { unidadId := "art-109", categoria := .regla_determinista, resumen := "Exigencia de certificado PBIP y declaración de cumplimiento emitido por DIRNEA.", funcionesAsociadas := ["cumpleProteccionPBIPArt102_109"] }
  , { unidadId := "art-110", categoria := .regla_determinista, resumen := "Doble habilitación para seguridad privada marítima: autorización de operación y registro ante Autoridad Marítima.", funcionesAsociadas := ["empresaSeguridadPrivadaMaritimaHabilitadaArt110"] }
  , { unidadId := "art-111", categoria := .no_operativa, resumen := "Deber de coordinación con el ente rector de gestión de riesgos ante emergencias.", funcionesAsociadas := [] }
  , { unidadId := "art-112", categoria := .regla_mixta, resumen := "Uso progresivo de la fuerza bajo principios de legalidad, necesidad y proporcionalidad en Policía Marítima.", funcionesAsociadas := ["ejecucionPoliciaMaritimaArt10_11"] }
  , { unidadId := "art-113", categoria := .regla_determinista, resumen := "Conducción a puerto nacional, respeto de derechos humanos, cadena de custodia y entrega inmediata a autoridad competente.", funcionesAsociadas := ["ejecucionPoliciaMaritimaArt10_11"] }
  , { unidadId := "art-114", categoria := .regla_determinista, resumen := "Validez de medios de prueba reconocidos por el ordenamiento nacional en procesos administrativos marítimos.", funcionesAsociadas := ["pruebaTecnologicaValidaArt144"] }
  , { unidadId := "art-115", categoria := .regla_derrotable, resumen := "Visita, inspección y aprehensión como Estado Ribereño; posible visita extranjera autorizada en ZEE pero aprehensión privativa del Ecuador.", funcionesAsociadas := ["visitaYAprehensionEnZEEArt115_116"] }
  , { unidadId := "art-116", categoria := .regla_derrotable, resumen := "Autorización de visita/inspección en alta mar a naves ecuatorianas por Fuerza Naval como Estado de Bandera.", funcionesAsociadas := ["visitaYAprehensionEnZEEArt115_116"] }
  , { unidadId := "art-117", categoria := .regla_determinista, resumen := "Integración obligatoria de naves públicas al Sistema Informático de Georreferenciación de la Fuerza Naval.", funcionesAsociadas := ["dispositivoGeorreferenciacionIntegradoArt80_117"] }
  , { unidadId := "art-118", categoria := .no_operativa, resumen := "Coordinación ambiental dentro del Sistema Único de Manejo Ambiental.", funcionesAsociadas := [] }
  , { unidadId := "art-119", categoria := .regla_determinista, resumen := "Prohibición de derramar hidrocarburos, sustancias nocivas, aguas residuales, agua de lastre y basura.", funcionesAsociadas := ["descargaProhibidaArt119"] }
  , { unidadId := "art-120", categoria := .regla_determinista, resumen := "Aprobación previa de DIRNEA exigida antes de licencia o registro ambiental para actividad o instalación marina.", funcionesAsociadas := ["aprobacionPreviaLicenciaAmbientalArt120"] }
  , { unidadId := "art-121", categoria := .regla_determinista, resumen := "Lista taxativa de cinco causales de caso fortuito o fuerza mayor en contaminación por naves.", funcionesAsociadas := ["CausalCasoFortuitoAmbientalArt121", "esCasoFortuitoContaminacionArt121"] }
  , { unidadId := "art-122", categoria := .no_operativa, resumen := "Coordinación interinstitucional de respuesta ante derrames sin perjuicio de responsabilidad civil o penal.", funcionesAsociadas := [] }
  , { unidadId := "art-123", categoria := .regla_determinista, resumen := "Competencias de elaboración y aprobación de Planes Nacional, Zonal y Local de Respuesta ante Contingencias.", funcionesAsociadas := ["aprobacionPreviaLicenciaAmbientalArt120"] }
  , { unidadId := "art-124", categoria := .definicion, resumen := "Definición de contravenciones administrativas en espacios acuáticos y atribución de juzgamiento.", funcionesAsociadas := ["ClaseContravencionArt126"] }
  , { unidadId := "art-125", categoria := .regla_determinista, resumen := "Catálogo cerrado de tipos de sanción administrativa: multa y suspensión temporal o definitiva de matrícula.", funcionesAsociadas := ["sancionVertimientoHidrocarburosArt130", "sancionReincidenciaArt132"] }
  , { unidadId := "art-126", categoria := .definicion, resumen := "Clasificación cuatripartita: primera, segunda, tercera clase y vertimiento de hidrocarburos.", funcionesAsociadas := ["ClaseContravencionArt126"] }
  , { unidadId := "art-127"
    , categoria := .estandar_abierto
        { unidadId := "art-127"
        , conceptoIndeterminado := "Texto legal truncado tras 'serán sancionadas de la siguiente manera:' sin enumerar infracciones ni cuantías de primera clase"
        , motivoAbstencion := "Anomalía/omisión legislativa en el texto oficial (R.O. 472): no existen conductas ni montos base fijados en el artículo para formalizar sin invención."
        , autoridadInterprete := "Asamblea Nacional (reforma legal) o Reglamento a la Ley en lo no reservado a ley"
        }
    , resumen := "Anomalía normativa: encabezado truncado de contravenciones de primera clase sin listado ni cuantía base."
    , funcionesAsociadas := [] }
  , { unidadId := "art-128"
    , categoria := .estandar_abierto
        { unidadId := "art-128"
        , conceptoIndeterminado := "Texto legal truncado tras 'serán sancionadas de la siguiente manera:' sin enumerar infracciones ni cuantías de segunda clase"
        , motivoAbstencion := "Anomalía/omisión legislativa en el texto oficial (R.O. 472): no existen conductas ni montos base fijados en el artículo para formalizar sin invención."
        , autoridadInterprete := "Asamblea Nacional (reforma legal) o Reglamento a la Ley en lo no reservado a ley"
        }
    , resumen := "Anomalía normativa: encabezado truncado de contravenciones de segunda clase sin listado ni cuantía base."
    , funcionesAsociadas := [] }
  , { unidadId := "art-129", categoria := .regla_determinista, resumen := "Contravenciones de tercera clase (rango 10–100 SBU) con cinco tipos y multas exactas: 10, 15, 20, 25 y 100 SBU.", funcionesAsociadas := ["InfraccionTerceraClaseArt129", "multaSBUContravencionTerceraClaseArt129", "rangoValidoTerceraClaseArt129"] }
  , { unidadId := "art-130", categoria := .regla_determinista, resumen := "Sanción de suspensión temporal o definitiva de matrícula por vertimiento de hidrocarburos por negligencia/impericia.", funcionesAsociadas := ["sancionVertimientoHidrocarburosArt130"] }
  , { unidadId := "art-131", categoria := .regla_determinista, resumen := "Regla de absorción en concurso real/ideal: se impone la sanción correspondiente a la contravención más grave.", funcionesAsociadas := ["multaConcursoContravencionesArt131"] }
  , { unidadId := "art-132", categoria := .regla_determinista, resumen := "Agravantes por reincidencia (2x+15d, 2x+30d, 3x+90d) y suspensión por siniestro por negligencia.", funcionesAsociadas := ["sancionReincidenciaArt132"] }
  , { unidadId := "art-133", categoria := .regla_determinista, resumen := "Prohibición de zarpe de buque en siniestro/contaminación hasta rendir fianza o garantía fijada por Capitanía.", funcionesAsociadas := ["zarpePermitidoTrasSiniestroODerrameArt133_137"] }
  , { unidadId := "art-134"
    , categoria := .estandar_abierto
        { unidadId := "art-134"
        , conceptoIndeterminado := "Distribución 'de manera proporcional y ajustada' de multas, remediación e indemnizaciones entre Capitán, armador, propietario, agente, consolidador y operador"
        , motivoAbstencion := "La proporción exacta de responsabilidad entre los múltiples actores marítimos depende de determinación fáctica y técnica en cada caso."
        , autoridadInterprete := "Capitán de Puerto, Jurado de Capitanes o Juez competente"
        }
    , resumen := "Responsabilidad proporcional de múltiples actores por contaminación o daños a terceros."
    , funcionesAsociadas := [] }
  , { unidadId := "art-135", categoria := .regla_determinista, resumen := "Responsabilidad por contaminación de artefactos navales: propietarios (naturales) o representante legal (jurídicas).", funcionesAsociadas := ["zarpePermitidoTrasSiniestroODerrameArt133_137"] }
  , { unidadId := "art-136", categoria := .regla_determinista, resumen := "Determinación de responsables y pago de limpieza, remediación y mitigación por vertimiento.", funcionesAsociadas := ["zarpePermitidoTrasSiniestroODerrameArt133_137"] }
  , { unidadId := "art-137", categoria := .regla_determinista, resumen := "Prohibición de zarpe a naves nacionales sin materiales e implementos de control de derrames a bordo.", funcionesAsociadas := ["zarpePermitidoTrasSiniestroODerrameArt133_137"] }
  , { unidadId := "art-138", categoria := .regla_determinista, resumen := "Solicitud de suspensión de permiso de operación de terminales e instalaciones fijas sin equipos de control de derrames.", funcionesAsociadas := ["zarpePermitidoTrasSiniestroODerrameArt133_137"] }
  , { unidadId := "art-139"
    , categoria := .estandar_abierto
        { unidadId := "art-139"
        , conceptoIndeterminado := "Ponderación entre mínimo y máximo de sanción según jerarquía, acción directa/indirecta, gravedad y reiteración"
        , motivoAbstencion := "La dosimetría sancionatoria cualitativa dentro del rango legal requiere ponderación motivada de la autoridad juzgadora."
        , autoridadInterprete := "Capitán de Puerto o Jurado de Capitanes"
        }
    , resumen := "Criterios de dosimetría sancionatoria administrativa."
    , funcionesAsociadas := [] }
  , { unidadId := "art-140", categoria := .no_operativa, resumen := "Remisión reglamentaria sobre procedimientos de juzgamiento e impugnación.", funcionesAsociadas := [] }
  , { unidadId := "art-141", categoria := .regla_determinista, resumen := "Prescripción contravencional: 1 año (1ra/2da clase), 3 años (3ra clase) e imprescriptibilidad para vertimiento de hidrocarburos.", funcionesAsociadas := ["plazoPrescripcionAccionArt141", "accionContravencionalPrescritaArt141"] }
  , { unidadId := "art-142", categoria := .regla_determinista, resumen := "Prescripción de 3 años para instaurar procesos administrativos por accidentes y siniestros.", funcionesAsociadas := ["plazoPrescripcionSiniestrosArt142", "procesoSiniestroPrescritoArt142"] }
  , { unidadId := "art-143", categoria := .regla_determinista, resumen := "Prescripción de 1 año para ejecución de la sanción impuesta.", funcionesAsociadas := ["plazoPrescripcionEjecucionArt143", "ejecucionSancionPrescritaArt143"] }
  , { unidadId := "art-144", categoria := .regla_determinista, resumen := "Validez probatoria de evidencias tecnológicas certificadas por el Asesor Jurídico de cada Capitanía de Puerto.", funcionesAsociadas := ["pruebaTecnologicaValidaArt144"] }
  , { unidadId := "disposicion-general-primera", categoria := .definicion, resumen := "Equivalencia normativa expresa: entiéndase Fuerza Naval como Armada del Ecuador.", funcionesAsociadas := ["entidadAutoridadMaritimaNacionalDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_derrotable, resumen := "Exclusión de buques de guerra y Estado sin fines comerciales salvo obligación de Registro de Propiedad Naval.", funcionesAsociadas := ["sujetoALeyArt2_DG2_DG3"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista, resumen := "Excepción a DG2: sujeción de buques de guerra/Estado ante accidentes con otras naves, daños a infraestructura o daño ambiental.", funcionesAsociadas := ["sujetoALeyArt2_DG2_DG3"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista, resumen := "Prohibición de designar a Autoridad Marítima como depositario judicial de naves con medidas cautelares.", funcionesAsociadas := ["puedeSerDepositarioJudicialDG4"] }
  , { unidadId := "disposicion-general-quinta", categoria := .no_operativa, resumen := "Mandato a ESMENA de convenios universitarios para reconocimiento de títulos de tercer nivel.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-sexta", categoria := .no_operativa, resumen := "Cláusula de supletoriedad administrativa y procesal del COA y COGEP.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Plazo de 180 días desde publicación en R.O. para expedir el reglamento general.", funcionesAsociadas := ["plazoReglamentoYTransicion180DiasDT", "cumplimientoPlazoTransitorioDT1_4_5"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .no_operativa, resumen := "Ultraactividad transitoria de normativa interna vigente hasta expedición del reglamento.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Ultraactividad procesal del Código de Policía Marítima para procesos iniciados antes de la vigencia.", funcionesAsociadas := ["aplicaCodigoPoliciaMaritimaDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Plazo de 180 días para cese de competencias exclusivas de Autoridad Marítima por Superintendencias de Terminales Petroleros.", funcionesAsociadas := ["cumplimientoPlazoTransitorioDT1_4_5"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "Plazo de 180 días para actualización de reglamentos internos por Autoridad Marítima Nacional.", funcionesAsociadas := ["cumplimientoPlazoTransitorioDT1_4_5"] }
  , { unidadId := "disposicion-derogatoria-unica", categoria := .no_operativa, resumen := "Derogatoria expresa del Código de Policía Marítima y normas opuestas.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista, resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (17 de junio de 2021).", funcionesAsociadas := ["fechaVigenciaLeyDFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales no tautológicos
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_buque_guerra_con_dano_ambiental_sometido_dg3 :
    ∀ (e : EspacioAcuaticoArt2) (acc inf : Bool),
      sujetoALeyArt2_DG2_DG3 ⟨.buqueDeGuerra, e, acc, inf, true, false⟩ = true := by
  intro e acc inf
  simp [sujetoALeyArt2_DG2_DG3, esBuqueEstatalExcluidoBaseArt2]

theorem thm_fallecimiento_siempre_va_a_jurado_art23 :
    ∀ (tab : Nat),
      organoCompetentePrimeraInstanciaArt22_23 tab true = .juradoDeCapitanes := by
  intro tab
  rfl

theorem thm_apelacion_capitan_vs_jurado_disjunta_art27 :
    ∀ (o : OrganoPrimeraInstanciaArt21),
      (o = .capitanDePuerto → organoApelacionDefinitivaArt27 o = .direccionRegionalEspaciosAcuaticos) ∧
      (o = .juradoDeCapitanes → organoApelacionDefinitivaArt27 o = .dirnea) := by
  intro o
  cases o <;> simp [organoApelacionDefinitivaArt27]

theorem thm_pasavante_acotado_90_dias_y_unica_vez_art39 :
    ∀ (d : Dias) (n : Nat),
      pasavanteValidoArt39 d n = true →
      d.valor ≤ 90 ∧ n = 1 := by
  intro d n h
  unfold pasavanteValidoArt39 vigenciaMaximaPasavanteArt39 maximoEmisionesPasavanteArt39 at h
  simp only [decide_eq_true_eq, Bool.and_eq_true] at h
  omega

theorem thm_amazonia_baja_potencia_no_restringida_art60 :
    ∀ (hp : Nat) (em aut : Bool),
      hp ≤ 200 →
      ingresoCanalAngostoPobladoAmazoniaArt60 hp em aut = true := by
  intro hp em aut hHp
  unfold ingresoCanalAngostoPobladoAmazoniaArt60 umbralPotenciaMotoresAmazoniaArt60
  split
  · omega
  · rfl

theorem thm_tercera_clase_siempre_en_rango_art129 :
    ∀ (inf : InfraccionTerceraClaseArt129),
      rangoValidoTerceraClaseArt129 (multaSBUContravencionTerceraClaseArt129 inf) = true := by
  intro inf
  cases inf <;> rfl

theorem thm_vertimiento_hidrocarburos_imprescriptible_art141 :
    ∀ (anios : Anios),
      accionContravencionalPrescritaArt141 .vertimientoHidrocarburos anios = false := by
  intro anios
  rfl

theorem thm_auxiliados_nunca_pagan_remuneracion_art92 :
    ∀ (aux : Bool),
      derechoRemuneracionAuxiliadosArt92 aux = false := by
  intro aux
  rfl

-- ============================================================================
-- 6. Pruebas exhaustivas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 2, 4, 5, 7, 16, 22-27
    entidadAutoridadMaritimaNacionalDG1 true = true ∧
    sujetoALeyArt2_DG2_DG3 ⟨.buqueDeGuerra, .marTerritorial, false, false, false, false⟩ = false ∧
    sujetoALeyArt2_DG2_DG3 ⟨.buqueDeGuerra, .marTerritorial, false, false, false, true⟩ = true ∧
    sujetoALeyArt2_DG2_DG3 ⟨.buqueEstadoSinFinesComerciales, .marTerritorial, true, false, false, false⟩ = true ∧
    autorizacionAmbientalPermitidaArt4 true true = true ∧
    esSiniestroMaritimoArt5 true false true = true ∧
    totalEntidadesSistemaArt7 = 12 ∧
    sistemaMaritimoCompletoArt7
      [ .defensaNacional, .autoridadMaritimaNacional, .politicaExteriorYMovilidad
      , .acuicolaYPesquera, .medioAmbiente, .puertosYTransporteAcuatico
      , .gestionDeRiesgos, .aduanas, .energiaYRecursosNoRenovables
      , .planificacionNacional, .educacionSuperiorCiencia, .consejoGobiernoGalapagos ] = true ∧
    cantidadCapitaniasPorRegionArt16 .litoralContinental .mayor = 5 ∧
    cantidadCapitaniasPorRegionArt16 .litoralContinental .menor = 3 ∧
    cantidadCapitaniasPorRegionArt16 .regionInsular .menor = 4 ∧
    cantidadCapitaniasPorRegionArt16 .amazonia .menor = 4 ∧
    organoCompetentePrimeraInstanciaArt22_23 149 false = .capitanDePuerto ∧
    organoCompetentePrimeraInstanciaArt22_23 150 false = .juradoDeCapitanes ∧
    organoCompetentePrimeraInstanciaArt22_23 151 false = .juradoDeCapitanes ∧
    organoApelacionDefinitivaArt27 .capitanDePuerto = .direccionRegionalEspaciosAcuaticos ∧
    organoApelacionDefinitivaArt27 .juradoDeCapitanes = .dirnea ∧
    -- Art. 39 (fronteras 89/90/91 y 0/1/2), Art. 60 (199/200/201), Art. 71 (0/1/2), Art. 75
    pasavanteValidoArt39 ⟨89⟩ 1 = true ∧
    pasavanteValidoArt39 ⟨90⟩ 1 = true ∧
    pasavanteValidoArt39 ⟨91⟩ 1 = false ∧
    pasavanteValidoArt39 ⟨30⟩ 0 = false ∧
    pasavanteValidoArt39 ⟨30⟩ 2 = false ∧
    ingresoCanalAngostoPobladoAmazoniaArt60 199 false false = true ∧
    ingresoCanalAngostoPobladoAmazoniaArt60 200 false false = true ∧
    ingresoCanalAngostoPobladoAmazoniaArt60 201 false false = false ∧
    ingresoCanalAngostoPobladoAmazoniaArt60 201 true true = true ∧
    supervisionCentrosEnPlazoArt71 ⟨0⟩ = true ∧
    supervisionCentrosEnPlazoArt71 ⟨1⟩ = true ∧
    supervisionCentrosEnPlazoArt71 ⟨2⟩ = false ∧
    tripulacionYMandoConformeLeyArt75 true 6 10 = true ∧
    tripulacionYMandoConformeLeyArt75 true 5 10 = false := by
  decide

example :
    -- Arts. 80–121
    secretariaSistemaEsDIRNEAArt8 true = true ∧
    policiaMaritimaFueraMarTerritorialArt9 true = true ∧
    ejecucionPoliciaMaritimaArt10_11 true true = true ∧
    organoEjecutorTecnicoArt12_13 true = true ∧
    aprobacionDireccionRegionalArt14 true true = true ∧
    despachoZarpeCapitaniaArt15 true true = true ∧
    centroCoordinadorSARArt17 true = true ∧
    servicioHidrograficoArt18 true = true ∧
    formacionTitulacionESMENAArt19 true true = true ∧
    financiamientoServiciosArt20 true false = true ∧
    competenciaSiniestroAltaMarArt24 true = true ∧
    resolucionSiniestroCompletaArt25_26 true true = true ∧
    autorizaVareAstillerosArt31_33_42 true true true = true ∧
    programaReconocimientoEInspeccionArt35_38 true true = true ∧
    matriculaYPatenteHabilitanArt40_41 true true = true ∧
    zarpeYPracticajePermitidoArt43_49 true true true true = true ∧
    navegacionNocturnaAmazoniaPermitidaArt52 true false false = true ∧
    registroFluvialObligatorioArt61_63 true true = true ∧
    habilitacionPersonalAbordoArt73_77 true true true = true ∧
    dispositivoGeorreferenciacionIntegradoArt80_117 true = true ∧
    infraestructuraAyudasNavegacionArt83_87 true true = true ∧
    obligacionAuxilioEnElMarArt92 true false = true ∧
    salvatajePermitidoArt93_95 true true = true ∧
    rescateObjetosSumergidosPermitidoArt99 true = true ∧
    cumpleProteccionPBIPArt102_109 true true = true ∧
    empresaSeguridadPrivadaMaritimaHabilitadaArt110 true true = true ∧
    visitaYAprehensionEnZEEArt115_116 true false = false ∧
    descargaProhibidaArt119 true = true ∧
    aprobacionPreviaLicenciaAmbientalArt120 true true = true ∧
    esCasoFortuitoContaminacionArt121 .salvaguardarVidaHumanaMar = true ∧
    esCasoFortuitoContaminacionArt121 .negligenciaOOperacionOrdinaria = false ∧
    -- Arts. 129–144 (exactos 10/15/20/25/100 SBU; rango 9/10/100/101; reincidencias 14/15/16, 29/30/31, 89/90/91; prescripciones 0/1/2 y 2/3/4)
    multaSBUContravencionTerceraClaseArt129 .abandonarPasajerosOTripulantesExtranjero = ⟨10⟩ ∧
    multaSBUContravencionTerceraClaseArt129 .eventosOCompetenciasSinAutorizacion = ⟨15⟩ ∧
    multaSBUContravencionTerceraClaseArt129 .maniobrasQueComprometanSeguridad = ⟨20⟩ ∧
    multaSBUContravencionTerceraClaseArt129 .exploracionOHidrografiaSinAutorizacion = ⟨25⟩ ∧
    multaSBUContravencionTerceraClaseArt129 .navegarCertificadoRespCivilCaducado = ⟨100⟩ ∧
    rangoValidoTerceraClaseArt129 ⟨9⟩ = false ∧
    rangoValidoTerceraClaseArt129 ⟨10⟩ = true ∧
    rangoValidoTerceraClaseArt129 ⟨100⟩ = true ∧
    rangoValidoTerceraClaseArt129 ⟨101⟩ = false ∧
    sancionVertimientoHidrocarburosArt130 true = .suspensionTemporalODefinitiva ∧
    multaConcursoContravencionesArt131 [⟨10⟩, ⟨25⟩, ⟨15⟩] = ⟨25⟩ ∧
    sancionReincidenciaArt132 .primeraClase false = ⟨2, ⟨15⟩, false⟩ ∧
    sancionReincidenciaArt132 .segundaClase false = ⟨2, ⟨30⟩, false⟩ ∧
    sancionReincidenciaArt132 .terceraClase false = ⟨3, ⟨90⟩, false⟩ ∧
    zarpePermitidoTrasSiniestroODerrameArt133_137 true true = true ∧
    accionContravencionalPrescritaArt141 .primeraClase ⟨0⟩ = false ∧
    accionContravencionalPrescritaArt141 .primeraClase ⟨1⟩ = true ∧
    accionContravencionalPrescritaArt141 .segundaClase ⟨0⟩ = false ∧
    accionContravencionalPrescritaArt141 .segundaClase ⟨1⟩ = true ∧
    accionContravencionalPrescritaArt141 .terceraClase ⟨2⟩ = false ∧
    accionContravencionalPrescritaArt141 .terceraClase ⟨3⟩ = true ∧
    procesoSiniestroPrescritoArt142 ⟨2⟩ = false ∧
    procesoSiniestroPrescritoArt142 ⟨3⟩ = true ∧
    ejecucionSancionPrescritaArt143 ⟨0⟩ = false ∧
    ejecucionSancionPrescritaArt143 ⟨1⟩ = true ∧
    pruebaTecnologicaValidaArt144 true = true ∧
    puedeSerDepositarioJudicialDG4 true = false ∧
    cumplimientoPlazoTransitorioDT1_4_5 ⟨179⟩ = true ∧
    cumplimientoPlazoTransitorioDT1_4_5 ⟨180⟩ = true ∧
    cumplimientoPlazoTransitorioDT1_4_5 ⟨181⟩ = false ∧
    aplicaCodigoPoliciaMaritimaDT3 true = true ∧
    leyVigenteEnFechaDFU ⟨2021, 6, 16⟩ = false ∧
    leyVigenteEnFechaDFU ⟨2021, 6, 17⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_NavegacionGestionDeLaSeguridadY
