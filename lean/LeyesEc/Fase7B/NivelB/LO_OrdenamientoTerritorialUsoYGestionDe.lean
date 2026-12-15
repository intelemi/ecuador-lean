import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_OrdenamientoTerritorialUsoYGestionDe

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Ordenamiento Territorial, Uso y Gestión de Suelo**
(R.O. 790, Suplemento, 05-07-2016; 160/160 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cubre el 100 % de las 160 unidades oficiales:
  - Título I–II (Arts. 1–15): principios, derechos, seguridad jurídica urbanística (Arts. 9-1, 26-1, 26-2), instrumentos de ordenamiento territorial y nulidad de actos contrarios al PUGS (Art. 15).
  - Título III (Arts. 16–43): clasificación/subclasificación de suelo urbano y rural, compatibilidad de tratamientos (Art. 42), vigencia de 12 años del componente estructurante (Art. 30), trámites en 30 días (Art. 36-2), protección de derechos consolidados (Arts. 39–39-5).
  - Título IV (Arts. 44–89; Arts. 85–89 derogados): unidades de actuación urbanística (silencio positivo 6 meses Art. 52; mayoría 51 % Art. 53), adquisición preferente (20 años, 30 días, 3 meses, 6 meses), desarrollo prioritario (≥ 3 años), anuncio de proyecto (≤ 3 años), afectaciones (1 año resolución), derecho de superficie (≤ 99 años), bancos de suelo (> 50.000 habitantes), concesión onerosa de derechos (Arts. 72–73), regularización prioritaria (2 años / 4 años), habilitación (≥ 3 años permiso, ≤ 3 meses notificación), vicios ocultos consultoría (5 años) y responsabilidad constructiva (10 años).
  - Título V–VI (Arts. 90–115): Consejo Técnico, SOT (Superintendente 5 años, 1 reelección, ≥ 5 años experiencia), Catastro y registros nacionales, procedimiento y régimen sancionador SOT (1 mes inicio, 5 años prescripción, 60 días registro, 12 meses remediación; 1–20 / 20–50 / 50–100 SBU o 3 % presupuesto GAD) y GAD (10 % de 1 SBU–50 SBU / 50–100 SBU).
  - Disposiciones Generales (5, DG1 derogada), Transitorias (13), Reformatorias (6 en corpus: COOTAD 15 %/50 %/35 % y 3.000 m², COPLAFIP 90/10 días, LOGIDC 30 días hábiles y 1/1000 SBU diario hasta 1 SBU, 180 días, 1 año, 2018), Derogatorias (2) y Final Única.
-/

namespace LeyesEc.Fase7B.NivelB.LO_OrdenamientoTerritorialUsoYGestionDe

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (160/160 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 160
  , fechaVigenciaDesde := 20160705
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-9-1"
  , "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19"
  , "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-26-1", "art-26-2", "art-27"
  , "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-36-1"
  , "art-36-2", "art-37", "art-38", "art-39", "art-39-1", "art-39-2", "art-39-3", "art-39-4", "art-39-5", "art-40"
  , "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50"
  , "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60"
  , "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69", "art-70"
  , "art-71", "art-72", "art-72-1", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79"
  , "art-80", "art-81", "art-82", "art-83", "art-84", "art-84-1", "art-84-2", "art-85", "art-86", "art-87"
  , "art-88", "art-89", "art-90", "art-91", "art-92", "art-93", "art-94", "art-95", "art-95-1", "art-96"
  , "art-96-1", "art-97", "art-98", "art-99", "art-100", "art-100-1", "art-100-2", "art-100-3", "art-101", "art-102"
  , "art-103", "art-104", "art-105", "art-106", "art-107", "art-108", "art-109", "art-110", "art-111", "art-112"
  , "art-113", "art-114", "art-115"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima", "disposicion-transitoria-decimo-primera", "disposicion-transitoria-decimo-segunda"
  , "disposicion-transitoria-decimo-tercera"
  , "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-sexta", "disposicion-reformatoria-septima", "disposicion-reformatoria-octava"
  , "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico territorial y urbanístico
-- ============================================================================

/-- Milésimos de SBU (`1000` = 1 SBU; `100` = 10 % de 1 SBU; `1` = 1‰ SBU). -/
structure MilesimosSBU where
  cantidad : Nat
  deriving DecidableEq, Repr, BEq, Ord

inductive SubclasificacionSuelo where
  | urbanoConsolidado
  | urbanoNoConsolidado
  | urbanoProteccion
  | ruralProduccion
  | ruralAprovechamientoExtractivo
  | ruralExpansionUrbana
  | ruralProteccion
  deriving DecidableEq, Repr, BEq

inductive TratamientoUrbanistico where
  | conservacion
  | consolidacion
  | desarrollo
  | mejoramientoIntegral
  | renovacion
  | sostenimiento
  | recuperacion
  | mitigacion
  | promocionProductiva
  deriving DecidableEq, Repr, BEq

inductive CategoriaUsoEspecificoArt23 where
  | principal
  | complementario
  | restringido
  | prohibido
  deriving DecidableEq, Repr, BEq

inductive CausalModificacionEstructuranteArt30 where
  | proyectoNacionalEstrategico
  | fuerzaMayor
  | transformacionRuralConCOD
  | viviendaInteresSocialConExoneracionCOD
  | otraSinCausalLegal
  deriving DecidableEq, Repr, BEq

inductive CausalRetiroDerechoArt26_2 where
  | planificacionInteresPublico
  | riesgoNoMitigableOFuerzaMayor
  deriving DecidableEq, Repr, BEq

inductive HechoGeneradorCODArt72 where
  | transformacionRuralAUrbanoOExpansion
  | modificacionUsoSuelo
  | incrementoEdificabilidad
  | compatibilidadActividadEconomica
  deriving DecidableEq, Repr, BEq

inductive FormaPagoCargaOCOD where
  | dinero
  | sueloUrbanizado
  | viviendaInteresSocial
  | equipamientoOInfraestructura
  deriving DecidableEq, Repr, BEq

inductive NivelGobiernoLOOTUGS where
  | gobiernoCentral
  | regional
  | provincial
  | municipalOMetropolitano
  | parroquialRural
  deriving DecidableEq, Repr, BEq

inductive GravedadInfraccionSOT where
  | leve
  | grave
  | muyGraveGeneral
  | muyGravePresupuestariaArt108Num2_4_5_9_10_11
  deriving DecidableEq, Repr, BEq

inductive GravedadInfraccionGAD where
  | leve
  | grave
  deriving DecidableEq, Repr, BEq

structure ViviendaCondicionesArt4 where
  aguaYSaneamiento : Bool
  electricidadPublica : Bool
  gestionDesechos : Bool
  condicionesMateriales : Bool
  espacioSuficiente : Bool
  zonaSegura : Bool
  accesibilidad : Bool
  seguridadTenencia : Bool
  asequibleYCultural : Bool
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt9_1MotivacionReforzada : FormalisationBoundary :=
  { unidadId := "art-9-1"
  , conceptoIndeterminado :=
      "Motivación reforzada y proporcionalidad estricta para afectar situaciones jurídicas urbanísticas consolidadas"
  , motivoAbstencion :=
      "El escrutinio de proporcionalidad y motivación reforzada exige ponderación jurídica casuística."
  , autoridadInterprete :=
      "Concejo municipal/metropolitano bajo control judicial contencioso-administrativo"
  }

def fronteraArt39_1ConsolidacionMetodologia : FormalisationBoundary :=
  { unidadId := "art-39-1"
  , conceptoIndeterminado :=
      "Niveles verificables de consolidación propia y ausencia de fin especulativo en derechos urbanísticos adquiridos"
  , motivoAbstencion :=
      "La ponderación de variables de consolidación física/jurídica se remite a la metodología del Consejo Técnico."
  , autoridadInterprete :=
      "Consejo Técnico de Uso y Gestión del Suelo / GAD competente"
  }

def fronteraArt65CapacidadPagoVIS : FormalisationBoundary :=
  { unidadId := "art-65"
  , conceptoIndeterminado :=
      "Real capacidad de pago y condición socioeconómica de beneficiarios de zonas especiales de interés social"
  , motivoAbstencion :=
      "La evaluación socioeconómica individual de los beneficiarios depende de catastros sociales y normativa reglamentaria."
  , autoridadInterprete :=
      "GAD municipal o metropolitano / Ente rector de hábitat y vivienda"
  }

def fronteraArt109ReparacionProporcional : FormalisationBoundary :=
  { unidadId := "art-109"
  , conceptoIndeterminado :=
      "Proporcionalidad de multas compulsorias y alcance concreto de medidas reparatorias sin afectar autonomía"
  , motivoAbstencion :=
      "La dosificación progresiva de multas compulsorias y medidas reparatorias depende de la entidad técnica del daño territorial."
  , autoridadInterprete :=
      "Superintendencia de Ordenamiento Territorial, Uso y Gestión del Suelo (SOT)"
  }

-- ============================================================================
-- 4. Funciones ejecutables y constantes cableadas (0 constantes muertas)
-- ============================================================================

-- Título I y II (Arts. 2–15)
def aplicaLOOTUGS_Art2 (incidenciaOTerritorio : Bool) : Bool :=
  incidenciaOTerritorio

def cumpleViviendaAdecuadaArt4 (v : ViviendaCondicionesArt4) : Bool :=
  v.aguaYSaneamiento && v.electricidadPublica && v.gestionDesechos &&
  v.condicionesMateriales && v.espacioSuficiente && v.zonaSegura &&
  v.accesibilidad && v.seguridadTenencia && v.asequibleYCultural

def esSueloUrbanoArt18 (s : SubclasificacionSuelo) : Bool :=
  match s with
  | .urbanoConsolidado | .urbanoNoConsolidado | .urbanoProteccion => true
  | _ => false

def tratamientoCompatibleArt42 (s : SubclasificacionSuelo) (t : TratamientoUrbanistico) : Bool :=
  match s with
  | .urbanoConsolidado =>
      t == .conservacion || t == .sostenimiento || t == .renovacion
  | .urbanoNoConsolidado =>
      t == .mejoramientoIntegral || t == .consolidacion || t == .desarrollo
  | .ruralExpansionUrbana =>
      t == .desarrollo
  | .urbanoProteccion | .ruralProteccion =>
      t == .conservacion || t == .recuperacion
  | .ruralProduccion | .ruralAprovechamientoExtractivo =>
      t == .promocionProductiva || t == .recuperacion || t == .mitigacion

def derechoEdificarVigenteArt8 (permisoDefinitivoAprobado plazoVencido cumpleNormasRiesgo : Bool) : Bool :=
  permisoDefinitivoAprobado && !plazoVencido && cumpleNormasRiesgo

def actoContrarioAPUGS_ValidoArt15 (contrarioAPUGS_o_PlanComplementario : Bool) : Bool :=
  !contrarioAPUGS_o_PlanComplementario

def planComplementarioValidoArt13_31 (modificaPDOT_o_EstructurantePUGS : Bool) : Bool :=
  !modificaPDOT_o_EstructurantePUGS

-- Título III: Clasificación, Usos, Derechos Adquiridos, PUGS y Planes (Arts. 17–43)
def transformacionExpansionUrbanaLicitaArt19
    (colindanteUrbanoOExcepcion altoValorAgroproductivo autorizacionAgraria colindanteRedVial autorizacionVial : Bool) : Bool :=
  colindanteUrbanoOExcepcion &&
  (!altoValorAgroproductivo || autorizacionAgraria) &&
  (!colindanteRedVial || autorizacionVial)

def usoEspecificoPermitidoArt23 (previstoComoPrincipalComplementarioORestringido : Bool) (c : CategoriaUsoEspecificoArt23) : Bool :=
  previstoComoPrincipalComplementarioORestringido && (c != .prohibido)

def generaIndemnizacionRetiroArt26_2
    (causal : CausalRetiroDerechoArt26_2) (esLucroCesante : Bool) : Bool :=
  match causal with
  | .planificacionInteresPublico => !esLucroCesante
  | .riesgoNoMitigableOFuerzaMayor => false

def vigenciaComponenteEstructuranteAniosArt30 : Anios := ⟨12⟩

def componenteEstructuranteVigenteArt30 (aniosTranscurridos : Anios) : Bool :=
  decide (aniosTranscurridos.valor ≤ vigenciaComponenteEstructuranteAniosArt30.valor)

def modificacionEstructurantePermitidaArt30
    (causal : CausalModificacionEstructuranteArt30) (esSueloAgrario autorizacionAgraria : Bool) : Bool :=
  (!esSueloAgrario || autorizacionAgraria) &&
  match causal with
  | .otraSinCausalLegal => false
  | _ => true

def capturaPlusvaliaPlanParcialValidaArt32
    (tieneUAU montoCOD valorResidualSuelo : CentavosUSD) (usaUAU : Bool) : Bool :=
  let _ := tieneUAU
  if usaUAU then true
  else decide (valorResidualSuelo.valor ≤ montoCOD.valor)

def planParcialObligatorioArt34
    (reajusteOIntegracionOCooperacion cambioUsoMayorAprovechamiento : Bool) : Bool :=
  reajusteOIntegracionOCooperacion || cambioUsoMayorAprovechamiento

def plazoMaximoTramiteProyectoViviendaDiasArt36_2 : Dias := ⟨30⟩

def tramiteProyectoViviendaEnPlazoArt36_2 (diasDesdeSolicitud : Dias) : Bool :=
  decide (diasDesdeSolicitud.valor ≤ plazoMaximoTramiteProyectoViviendaDiasArt36_2.valor)

def derechoUrbanisticoAdquiridoProtegidoArt39_1
    (finesEspeculativos compatibleConRiesgoNoMitigable : Bool) : Bool :=
  !finesEspeculativos && compatibleConRiesgoNoMitigable

-- Título IV: Cargas, UAU, Mercado de Suelo, COD, Asentamientos y Habilitación (Arts. 45–84-2)
def pagoEnEspecieSupleCesionArt45_73 : Bool := false

def plazoSilencioPositivoUAU_MesesArt52 : Meses := ⟨6⟩

def operaSilencioPositivoUAU_Art52 (mesesSinNotificacion : Meses) (incluyeProyectoUrbanizacionYReparto : Bool) : Bool :=
  incluyeProyectoUrbanizacionYReparto &&
  decide (plazoSilencioPositivoUAU_MesesArt52.valor < mesesSinNotificacion.valor)

def porcentajeMinimoConformidadUAU_Art53 : Nat := 51

def iniciativaUAU_MayoritariaArt53 (porcentajeSuperficieConforme : Nat) : Bool :=
  decide (porcentajeMinimoConformidadUAU_Art53 ≤ porcentajeSuperficieConforme)

def exentoAlcabalaPlusvaliaArt59 (traspasoADistintoDeOriginales : Bool) : Bool :=
  !traspasoADistintoDeOriginales

def aniosProhibicionDesafectarPreferenteArt61 : Anios := ⟨20⟩
def terminoNotificacionAdquisicionPreferenteDiasArt62 : Dias := ⟨30⟩
def plazoPagoAdquisicionPreferenteMesesArt62 : Meses := ⟨3⟩
def plazoExpropiacionPorOmisionAvisoMesesArt63 : Meses := ⟨6⟩

def puedeDesafectarBienPreferenteArt61 (aniosDesdeAdquisicion : Anios) : Bool :=
  decide (aniosProhibicionDesafectarPreferenteArt61.valor < aniosDesdeAdquisicion.valor)

def ejercicioAdquisicionPreferenteEnTerminoArt62 (diasDesdeComunicacion : Dias) : Bool :=
  decide (diasDesdeComunicacion.valor ≤ terminoNotificacionAdquisicionPreferenteDiasArt62.valor)

def pagoAdquisicionPreferenteEnPlazoArt62 (mesesSiguienteEjercicio : Meses) : Bool :=
  decide (mesesSiguienteEjercicio.valor ≤ plazoPagoAdquisicionPreferenteMesesArt62.valor)

def compraventaPreferenteValidaArt63 (comunicoPrecioYCondiciones precioIgualAlComunicado : Bool) : Bool :=
  comunicoPrecioYCondiciones && precioIgualAlComunicado

def expropiacionSancionPreferenteEnPlazoArt63 (mesesDesdePerfeccionamiento : Meses) : Bool :=
  decide (mesesDesdePerfeccionamiento.valor ≤ plazoExpropiacionPorOmisionAvisoMesesArt63.valor)

def plazoMinimoConstruccionPrioritariaAniosArt64 : Anios := ⟨3⟩

def plazoConstruccionPrioritariaValidoArt64 (plazoFijadoAnios : Anios) : Bool :=
  decide (plazoMinimoConstruccionPrioritariaAniosArt64.valor ≤ plazoFijadoAnios.valor)

def plazoMaximoInicioAnuncioProyectoAniosArt66 : Anios := ⟨3⟩

def anuncioProyectoVigenteArt66 (aniosDesdeNotificacion : Anios) (proyectoConcretado : Bool) : Bool :=
  proyectoConcretado || decide (aniosDesdeNotificacion.valor ≤ plazoMaximoInicioAnuncioProyectoAniosArt66.valor)

def plazoResolucionAfectacionAniosArt68 : Anios := ⟨1⟩

def enajenacionAfectadaCumplePrecioArt68 (precioPactado avaluoCatastral : CentavosUSD) (constaEnTitulo : Bool) : Bool :=
  constaEnTitulo && decide (precioPactado.valor ≤ avaluoCatastral.valor)

def adquirentePuedeResolverAfectacionArt68 (aniosDesdeOtorgamiento : Anios) (huboInfraccion : Bool) : Bool :=
  huboInfraccion && decide (aniosDesdeOtorgamiento.valor ≤ plazoResolucionAfectacionAniosArt68.valor)

def duracionMaximaSuperficieAniosArt69 : Anios := ⟨99⟩

def derechoSuperficieValidoArt69 (duracionAnios : Anios) (escrituraPublicaInscrita : Bool) : Bool :=
  escrituraPublicaInscrita && decide (duracionAnios.valor ≤ duracionMaximaSuperficieAniosArt69.valor)

def umbralHabitantesObligatorioBancoYHabilitacionArt70_77 : Nat := 50000

def municipioObligadoBancoYHabilitacionArt70_77 (esDistritoMetropolitano : Bool) (habitantes : Nat) : Bool :=
  esDistritoMetropolitano || decide (umbralHabitantesObligatorioBancoYHabilitacionArt70_77 < habitantes)

def procedeCobroCOD_Art72_72_1 (hecho : HechoGeneradorCODArt72) (esSueloRuralProteccion : Bool) : Bool :=
  if esSueloRuralProteccion then false
  else
    match hecho with
    | .compatibilidadActividadEconomica => false
    | _ => true

def plazoGADRegularizacionPrioritariaAniosArt76 : Anios := ⟨2⟩
def plazoConclusionRegularizacionAniosArt76 : Anios := ⟨4⟩

def regularizacionPrioritariaEnPlazoArt76 (aniosDesdePUGS : Anios) : Bool :=
  decide (aniosDesdePUGS.valor ≤ plazoGADRegularizacionPrioritariaAniosArt76.valor)

def conclusionRegularizacionSinIntervencionArt76 (aniosDesdeDeclaratoria : Anios) : Bool :=
  decide (aniosDesdeDeclaratoria.valor ≤ plazoConclusionRegularizacionAniosArt76.valor)

def plazoMinimoPermisoEdificacionAniosArt79 : Anios := ⟨3⟩
def plazoMaximoNotificacionPermisoMesesArt79 : Meses := ⟨3⟩

def permisoEdificacionCumplePlazosArt79 (plazoObraAnios : Anios) (mesesNotificacion : Meses) : Bool :=
  decide (plazoMinimoPermisoEdificacionAniosArt79.valor ≤ plazoObraAnios.valor) &&
  decide (mesesNotificacion.valor ≤ plazoMaximoNotificacionPermisoMesesArt79.valor)

def requierePermisoHabitabilidadEscrituraArt80 : Bool := false

def maxGradoConsanguinidadDelegadoArt84 : Nat := 4
def maxGradoAfinidadDelegadoArt84 : Nat := 2

def profesionalCalificadoSinImpedimentoArt84
    (participoEnPlanosOObra : Bool) (gradoConsanguinidad gradoAfinidad : Nat) (delegaAprobacionDefinitiva : Bool) : Bool :=
  !participoEnPlanosOObra && !delegaAprobacionDefinitiva &&
  decide (maxGradoConsanguinidadDelegadoArt84 < gradoConsanguinidad) &&
  decide (maxGradoAfinidadDelegadoArt84 < gradoAfinidad)

def plazoViciosOcultosConsultoriaAniosArt84_1 : Anios := ⟨5⟩
def plazoResponsabilidadConstructorAniosArt84_2 : Anios := ⟨10⟩

def consultorResponsableViciosOcultosArt84_1 (aniosDesdeActaDefinitiva : Anios) : Bool :=
  decide (aniosDesdeActaDefinitiva.valor ≤ plazoViciosOcultosConsultoriaAniosArt84_1.valor)

def constructorResponsableRuinaArt84_2 (aniosDesdeEntregaDefinitiva : Anios) : Bool :=
  decide (aniosDesdeEntregaDefinitiva.valor ≤ plazoResponsabilidadConstructorAniosArt84_2.valor)

-- Título V y VI: Institucionalidad, SOT, Prescripción y Sanciones (Arts. 90–115)
def ordenanzaLocalValidaArt91 (disminuyeNivelMinimoNacional : Bool) : Bool :=
  !disminuyeNivelMinimoNacional

def periodoSuperintendenteAniosArt97 : Anios := ⟨5⟩
def maxReeleccionesSuperintendenteArt97 : Nat := 1
def experienciaMinimaSuperintendenteAniosArt97 : Anios := ⟨5⟩

def designacionSuperintendenteValidaArt97
    (periodoAnios experienciaAnios : Anios) (reeleccionesPrevias : Nat) (sinConflictoInteres : Bool) : Bool :=
  sinConflictoInteres &&
  decide (periodoAnios.valor ≤ periodoSuperintendenteAniosArt97.valor) &&
  decide (experienciaMinimaSuperintendenteAniosArt97.valor ≤ experienciaAnios.valor) &&
  decide (reeleccionesPrevias ≤ maxReeleccionesSuperintendenteArt97)

def plazoInicioAccionSOT_MesesArt102 : Meses := ⟨1⟩

def inicioAccionSOTEnPlazoArt102 (mesesDesdeInforme : Meses) : Bool :=
  decide (mesesDesdeInforme.valor ≤ plazoInicioAccionSOT_MesesArt102.valor)

def plazoPrescripcionSancionAniosArt103 : Anios := ⟨5⟩
def plazoPrescripcionCoactivaAniosArt104 : Anios := ⟨5⟩

def accionSancionPrescritaArt103 (aniosTranscurridos : Anios) : Bool :=
  decide (plazoPrescripcionSancionAniosArt103.valor ≤ aniosTranscurridos.valor)

def accionCoactivaPrescritaArt104 (aniosTranscurridos : Anios) : Bool :=
  decide (plazoPrescripcionCoactivaAniosArt104.valor ≤ aniosTranscurridos.valor)

def terminoRegistroInstrumentosDiasArt106 : Dias := ⟨60⟩

def registroInstrumentoOTEnTerminoArt106 (diasDesdePublicacionRO : Dias) : Bool :=
  decide (diasDesdePublicacionRO.valor ≤ terminoRegistroInstrumentosDiasArt106.valor)

def porcentajeMultaPresupuestariaGAD_BpsArt109 : PuntosBase := ⟨300⟩
def plazoReincidenciaAniosArt109 : Anios := ⟨5⟩

def multaSOTDentroDeRangoSBU_Art109 (g : GravedadInfraccionSOT) (multa : SBU) : Bool :=
  match g with
  | .leve => decide (1 ≤ multa.cantidad && multa.cantidad ≤ 20)
  | .grave => decide (20 ≤ multa.cantidad && multa.cantidad ≤ 50)
  | .muyGraveGeneral => decide (50 ≤ multa.cantidad && multa.cantidad ≤ 100)
  | .muyGravePresupuestariaArt108Num2_4_5_9_10_11 => false

def multaPresupuestariaGADCentavosArt109 (asignacionAnualGAD : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase asignacionAnualGAD.valor porcentajeMultaPresupuestariaGAD_BpsArt109⟩

def esReincidenteSOTArt109 (aniosDesdeResolucionFirme : Anios) : Bool :=
  decide (aniosDesdeResolucionFirme.valor ≤ plazoReincidenciaAniosArt109.valor)

def plazoMaximoRemediacionMesesArt110 : Meses := ⟨12⟩

def compromisoRemediacionEnPlazoArt110 (mesesFijados : Meses) : Bool :=
  decide (mesesFijados.valor ≤ plazoMaximoRemediacionMesesArt110.valor)

def multaGADDentroDeRangoMilesimosArt114 (g : GravedadInfraccionGAD) (multa : MilesimosSBU) : Bool :=
  match g with
  | .leve => decide (100 ≤ multa.cantidad && multa.cantidad ≤ 50000)
  | .grave => decide (50000 ≤ multa.cantidad && multa.cantidad ≤ 100000)

-- Disposiciones Generales, Transitorias, Reformatorias y Final
def plazoConsejoTecnicoDiasDT1 : Dias := ⟨60⟩
def plazoNombramientoSupDiasDT2 : Dias := ⟨120⟩
def plazoConformacionSOTDiasDT2 : Dias := ⟨180⟩
def plazoRegulacionCatastroDiasDT3 : Dias := ⟨30⟩
def plazoRegulacionesNacionalesDiasDT4 : Dias := ⟨90⟩
def fechaTopeAdecuacionPDOT_DT5 : FechaCalendario := ⟨2022, 12, 15⟩
def plazoReglamentoDiasDT7 : Dias := ⟨180⟩
def fechaCorteAsentamientosDT8 : FechaCalendario := ⟨2010, 12, 28⟩
def plazoRegularizacionAsentamientosAniosDT8 : Anios := ⟨2⟩
def plazoSistemasSoporteAsentamientosAniosDT8 : Anios := ⟨4⟩
def plazoPrimerLevantamientoCatastralAniosDT9 : Anios := ⟨2⟩
def plazoEvaluacionInfraestructurasAniosDT11 : Anios := ⟨1⟩
def plazoServiciosAsentamientosConsolidadosAniosDT13 : Anios := ⟨5⟩

def consejoTecnicoEnPlazoDT1 (d : Dias) : Bool := decide (d.valor ≤ plazoConsejoTecnicoDiasDT1.valor)
def nombramientoSupEnPlazoDT2 (d : Dias) : Bool := decide (d.valor ≤ plazoNombramientoSupDiasDT2.valor)
def conformacionSOTEnPlazoDT2 (d : Dias) : Bool := decide (d.valor ≤ plazoConformacionSOTDiasDT2.valor)
def regulacionCatastroEnPlazoDT3 (d : Dias) : Bool := decide (d.valor ≤ plazoRegulacionCatastroDiasDT3.valor)
def regulacionesNacionalesEnPlazoDT4 (d : Dias) : Bool := decide (d.valor ≤ plazoRegulacionesNacionalesDiasDT4.valor)
def adecuacionPDOTEnPlazoDT5 (f : FechaCalendario) : Bool := fechaLe f fechaTopeAdecuacionPDOT_DT5
def reglamentoLOOTUGSEnPlazoDT7 (d : Dias) : Bool := decide (d.valor ≤ plazoReglamentoDiasDT7.valor)

def asentamientoElegibleDT8 (fConstitucion : FechaCalendario) (aniosReg aniosSoporte : Anios) : Bool :=
  fechaLt fConstitucion fechaCorteAsentamientosDT8 &&
  decide (aniosReg.valor ≤ plazoRegularizacionAsentamientosAniosDT8.valor) &&
  decide (aniosSoporte.valor ≤ plazoSistemasSoporteAsentamientosAniosDT8.valor)

def levantamientoCatastralEnPlazoDT9 (a : Anios) : Bool :=
  decide (a.valor ≤ plazoPrimerLevantamientoCatastralAniosDT9.valor)

def evaluacionInfraestructuraEnPlazoDT11 (a : Anios) : Bool :=
  decide (a.valor ≤ plazoEvaluacionInfraestructurasAniosDT11.valor)

def dotacionSistemasConsolidadosEnPlazoDT13 (a : Anios) : Bool :=
  decide (a.valor ≤ plazoServiciosAsentamientosConsolidadosAniosDT13.valor)

def cesionMinimaAreaVerdeComunalBpsDR1 : PuntosBase := ⟨1500⟩
def proporcionMinimaAreaVerdeBpsDR1 : PuntosBase := ⟨5000⟩
def topeMaximoCesionTotalBpsDR1 : PuntosBase := ⟨3500⟩
def umbralPredioCompensacionM2DR1 : Nat := 3000

def cesionUrbanizacionValidaDR1
    (areaUtilM2 cesionVerdeComunalM2 soloAreaVerdeM2 cesionTotalInclViasM2 : Nat) : Bool :=
  decide (aplicarPuntosBase areaUtilM2 cesionMinimaAreaVerdeComunalBpsDR1 ≤ cesionVerdeComunalM2) &&
  decide (aplicarPuntosBase cesionVerdeComunalM2 proporcionMinimaAreaVerdeBpsDR1 ≤ soloAreaVerdeM2) &&
  decide (cesionTotalInclViasM2 ≤ aplicarPuntosBase areaUtilM2 topeMaximoCesionTotalBpsDR1)

def admiteCompensacionDineroCesionDR1 (superficiePredioM2 : Nat) : Bool :=
  decide (superficiePredioM2 < umbralPredioCompensacionM2DR1)

def plazoVigenciaAutomaticaETN_DiasDR2 : Dias := ⟨90⟩
def plazoModificacionETN_DiasDR2 : Dias := ⟨10⟩

def etnVigentePorMinisterioLeyDR2 (diasSinAprobacion : Dias) : Bool :=
  decide (plazoVigenciaAutomaticaETN_DiasDR2.valor ≤ diasSinAprobacion.valor)

def modificacionETNEnPlazoDR2 (diasResolucion : Dias) : Bool :=
  decide (diasResolucion.valor ≤ plazoModificacionETN_DiasDR2.valor)

def plazoRegistroResidenciaDiasHabilesDR3 : Dias := ⟨30⟩
def plazoHerramientasResidenciaDiasDR3 : Dias := ⟨180⟩
def topeMultaResidenciaMilesimosSBU_DR3 : MilesimosSBU := ⟨1000⟩
def plazoVigenciaSancionResidenciaAniosDR7 : Anios := ⟨1⟩
def anioAplicacionPadronResidenciaDR8 : Nat := 2018

def multaRetardoResidenciaMilesimosDR3 (diasRetardo : Dias) (herramientasEnPlazoDias : Dias) : MilesimosSBU :=
  let _ := herramientasEnPlazoDias
  ⟨min diasRetardo.valor topeMultaResidenciaMilesimosSBU_DR3.cantidad⟩

def registroResidenciaEnPlazoDR3 (diasHabiles : Dias) : Bool :=
  decide (diasHabiles.valor ≤ plazoRegistroResidenciaDiasHabilesDR3.valor)

def herramientasResidenciaEnPlazoDR3_6 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ plazoHerramientasResidenciaDiasDR3.valor)

def sancionResidenciaVigenteDR7 (aniosDesdeRO : Anios) : Bool :=
  decide (plazoVigenciaSancionResidenciaAniosDR7.valor ≤ aniosDesdeRO.valor)

def padronResidenciaAplicableDR8 (anio : Nat) : Bool :=
  decide (anioAplicacionPadronResidenciaDR8 ≤ anio)

def leyVigenteDesdeRO (publicadaEnRO : Bool) : Bool :=
  publicadaEnRO

-- ============================================================================
-- 5. Clasificación exhaustiva 160/160
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa
    , resumen := "Objeto declarativo de la Ley Orgánica de Ordenamiento Territorial, Uso y Gestión de Suelo."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .regla_determinista
    , resumen := "Ámbito subjetivo y material aplicable a todos los niveles de gobierno y particulares que incidan en el territorio."
    , funcionesAsociadas := ["aplicaLOOTUGS_Art2"] }
  , { unidadId := "art-3", categoria := .no_operativa
    , resumen := "Once fines programáticos de la Ley."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .definicion
    , resumen := "Glosario de 17 definiciones territoriales y urbanísticas (nótese anomalía de dos numerales 3: Barrio y Ciudad)."
    , funcionesAsociadas := ["cumpleViviendaAdecuadaArt4"] }
  , { unidadId := "art-5", categoria := .no_operativa
    , resumen := "Principios rectores: sustentabilidad, equidad territorial, autonomía, coherencia, concordancia y derecho a la ciudad."
    , funcionesAsociadas := [] }
  , { unidadId := "art-6", categoria := .no_operativa
    , resumen := "Orientación de competencias hacia los 5 derechos constitucionales territoriales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-7", categoria := .no_operativa
    , resumen := "Contenido de la función social y ambiental de la propiedad en suelo urbano y rural de expansión."
    , funcionesAsociadas := [] }
  , { unidadId := "art-8", categoria := .regla_derrotable
    , resumen := "Adquisición del derecho a edificar mediante permiso definitivo y extinción al vencimiento del plazo."
    , funcionesAsociadas := ["derechoEdificarVigenteArt8"] }
  , { unidadId := "art-9", categoria := .definicion
    , resumen := "Definición de ordenamiento territorial, obligatoriedad del PDOT y rectoría nacional estratégica."
    , funcionesAsociadas := ["aplicaLOOTUGS_Art2"] }
  , { unidadId := "art-9-1", categoria := .regla_mixta
    , resumen := "Seguridad jurídica, confianza legítima y protección de situaciones urbanísticas consolidadas salvo motivación reforzada."
    , funcionesAsociadas := ["derechoUrbanisticoAdquiridoProtegidoArt39_1", "fronteraArt9_1MotivacionReforzada"] }
  , { unidadId := "art-10", categoria := .no_operativa
    , resumen := "Objeto del ordenamiento territorial en utilización racional, patrimonio y regulación."
    , funcionesAsociadas := [] }
  , { unidadId := "art-11", categoria := .regla_determinista
    , resumen := "Criterios obligatorios de ordenamiento territorial por nivel de gobierno (regional, provincial, municipal, parroquial)."
    , funcionesAsociadas := ["aplicaLOOTUGS_Art2"] }
  , { unidadId := "art-12", categoria := .definicion
    , resumen := "Catálogo de instrumentos de ordenamiento territorial supranacionales, nacionales y subnacionales."
    , funcionesAsociadas := ["planComplementarioValidoArt13_31"] }
  , { unidadId := "art-13", categoria := .regla_determinista
    , resumen := "Planes complementarios: detallan el PDOT sin poder modificarlo."
    , funcionesAsociadas := ["planComplementarioValidoArt13_31"] }
  , { unidadId := "art-14", categoria := .no_operativa
    , resumen := "Remisión a norma técnica del Consejo Técnico para formulación y actualización de PDOT."
    , funcionesAsociadas := [] }
  , { unidadId := "art-15", categoria := .regla_determinista
    , resumen := "Carácter vinculante del PUGS y nulidad de pleno derecho de actos contrarios al PUGS y planes complementarios."
    , funcionesAsociadas := ["actoContrarioAPUGS_ValidoArt15"] }
  , { unidadId := "art-16", categoria := .no_operativa
    , resumen := "Concepto general del suelo como soporte físico territorial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-17", categoria := .regla_determinista
    , resumen := "Clasificación obligatoria de todo el suelo en urbano y rural independiente de la parroquia administrativa."
    , funcionesAsociadas := ["esSueloUrbanoArt18"] }
  , { unidadId := "art-18", categoria := .definicion
    , resumen := "Subclasificación del suelo urbano: consolidado, no consolidado y de protección."
    , funcionesAsociadas := ["esSueloUrbanoArt18"] }
  , { unidadId := "art-19", categoria := .regla_derrotable
    , resumen := "Subclasificación del suelo rural y prohibición de expandir sobre suelo agroproductivo alto o vías sin autorización."
    , funcionesAsociadas := ["transformacionExpansionUrbanaLicitaArt19"] }
  , { unidadId := "art-20", categoria := .definicion
    , resumen := "Definición de aprovechamiento urbanístico o del suelo."
    , funcionesAsociadas := ["usoEspecificoPermitidoArt23"] }
  , { unidadId := "art-21", categoria := .definicion
    , resumen := "Definición de uso del suelo según clasificación y subclasificación."
    , funcionesAsociadas := ["usoEspecificoPermitidoArt23"] }
  , { unidadId := "art-22", categoria := .definicion
    , resumen := "Definición de uso general dominante."
    , funcionesAsociadas := ["usoEspecificoPermitidoArt23"] }
  , { unidadId := "art-23", categoria := .regla_determinista
    , resumen := "Categorías de uso específico (principal, complementario, restringido, prohibido) con regla de clausura prohibitiva."
    , funcionesAsociadas := ["usoEspecificoPermitidoArt23"] }
  , { unidadId := "art-24", categoria := .definicion
    , resumen := "Definición de ocupación del suelo y parámetros mínimos de normativa urbanística municipal."
    , funcionesAsociadas := ["derechoEdificarVigenteArt8"] }
  , { unidadId := "art-25", categoria := .definicion
    , resumen := "Definición de edificabilidad general máxima y edificabilidad específica máxima."
    , funcionesAsociadas := ["procedeCobroCOD_Art72_72_1"] }
  , { unidadId := "art-26", categoria := .regla_determinista
    , resumen := "Edificabilidad básica gratuita frente a concesión onerosa del aprovechamiento superior al básico."
    , funcionesAsociadas := ["procedeCobroCOD_Art72_72_1"] }
  , { unidadId := "art-26-1", categoria := .regla_determinista
    , resumen := "Protección jurídica expresa de usos, lotes mínimos y edificabilidades conferidos por actos firmes."
    , funcionesAsociadas := ["derechoUrbanisticoAdquiridoProtegidoArt39_1"] }
  , { unidadId := "art-26-2", categoria := .regla_determinista
    , resumen := "Retiro por planificación indemnizando solo daño emergente vs. extinción por riesgo no mitigable sin indemnización."
    , funcionesAsociadas := ["generaIndemnizacionRetiroArt26_2"] }
  , { unidadId := "art-27", categoria := .regla_determinista
    , resumen := "Incorporación obligatoria del PUGS con componentes estructurante y urbanístico dentro del PDOT cantonal."
    , funcionesAsociadas := ["componenteEstructuranteVigenteArt30"] }
  , { unidadId := "art-28", categoria := .definicion
    , resumen := "Definición del componente estructurante de largo plazo del PUGS."
    , funcionesAsociadas := ["componenteEstructuranteVigenteArt30"] }
  , { unidadId := "art-29", categoria := .definicion
    , resumen := "Definición del componente urbanístico del PUGS."
    , funcionesAsociadas := ["planComplementarioValidoArt13_31"] }
  , { unidadId := "art-30", categoria := .regla_derrotable
    , resumen := "Vigencia de 12 años del componente estructurante del PUGS y 4 causales taxativas de modificación."
    , funcionesAsociadas := ["vigenciaComponenteEstructuranteAniosArt30", "componenteEstructuranteVigenteArt30", "modificacionEstructurantePermitidaArt30"] }
  , { unidadId := "art-31", categoria := .regla_determinista
    , resumen := "Planes urbanísticos complementarios subordinados que no pueden modificar el componente estructurante del PUGS."
    , funcionesAsociadas := ["planComplementarioValidoArt13_31"] }
  , { unidadId := "art-32", categoria := .regla_determinista
    , resumen := "Planes parciales: contenido obligatorio y piso mínimo del método residual del suelo para COD sin UAU."
    , funcionesAsociadas := ["capturaPlusvaliaPlanParcialValidaArt32"] }
  , { unidadId := "art-33", categoria := .regla_determinista
    , resumen := "Exigencia de justificación legal si un plan parcial modifica el componente urbanístico del PUGS."
    , funcionesAsociadas := ["planComplementarioValidoArt13_31"] }
  , { unidadId := "art-34", categoria := .regla_determinista
    , resumen := "Obligatoriedad de plan parcial para reajuste, integración, cooperación, cambio de uso o mayor aprovechamiento."
    , funcionesAsociadas := ["planParcialObligatorioArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista
    , resumen := "Iniciativa pública o mixta de planes parciales y vigencia independiente de la del PUGS."
    , funcionesAsociadas := ["planParcialObligatorioArt34"] }
  , { unidadId := "art-36", categoria := .definicion
    , resumen := "Planes maestros sectoriales y proyectos nacionales estratégicos de vivienda declarados por el Presidente."
    , funcionesAsociadas := ["plazoMaximoTramiteProyectoViviendaDiasArt36_2"] }
  , { unidadId := "art-36-1", categoria := .regla_determinista
    , resumen := "Competencia del Presidente para declarar Proyectos Nacionales de Carácter Estratégico de Construcción de Vivienda."
    , funcionesAsociadas := ["tramiteProyectoViviendaEnPlazoArt36_2"] }
  , { unidadId := "art-36-2", categoria := .regla_determinista
    , resumen := "Plazo máximo de 30 días para emitir permisos e informes en proyectos estratégicos y principio in dubio pro administrado."
    , funcionesAsociadas := ["plazoMaximoTramiteProyectoViviendaDiasArt36_2", "tramiteProyectoViviendaEnPlazoArt36_2"] }
  , { unidadId := "art-37", categoria := .regla_determinista
    , resumen := "Otros instrumentos de planeamiento urbanístico subordinados al PUGS."
    , funcionesAsociadas := ["planComplementarioValidoArt13_31"] }
  , { unidadId := "art-38", categoria := .regla_determinista
    , resumen := "Aprobación legislativa municipal/metropolitana de planes complementarios con participación y consulta."
    , funcionesAsociadas := ["planComplementarioValidoArt13_31"] }
  , { unidadId := "art-39", categoria := .regla_derrotable
    , resumen := "Ausencia general de indemnización por planeamiento salvo derechos urbanísticos consolidados adquiridos."
    , funcionesAsociadas := ["derechoUrbanisticoAdquiridoProtegidoArt39_1"] }
  , { unidadId := "art-39-1", categoria := .regla_mixta
    , resumen := "Reconocimiento de derechos adquiridos excluyendo fines especulativos y zonas de riesgo no mitigable."
    , funcionesAsociadas := ["derechoUrbanisticoAdquiridoProtegidoArt39_1", "fronteraArt39_1ConsolidacionMetodologia"] }
  , { unidadId := "art-39-2", categoria := .regla_determinista
    , resumen := "Derechos urbanísticos adquiridos por consolidación propia en proyectos aprobados de urbanización."
    , funcionesAsociadas := ["derechoUrbanisticoAdquiridoProtegidoArt39_1"] }
  , { unidadId := "art-39-3", categoria := .regla_determinista
    , resumen := "Derechos urbanísticos adquiridos por inserción en entorno urbano homogéneamente consolidado."
    , funcionesAsociadas := ["derechoUrbanisticoAdquiridoProtegidoArt39_1"] }
  , { unidadId := "art-39-4", categoria := .regla_determinista
    , resumen := "Compensación urbanística proporcional (transferencia, reasignación o indemnización) ante afectación de derechos."
    , funcionesAsociadas := ["generaIndemnizacionRetiroArt26_2"] }
  , { unidadId := "art-39-5", categoria := .regla_determinista
    , resumen := "Condiciones taxativas para transferencia de aprovechamiento urbanístico entre áreas emisoras y receptoras."
    , funcionesAsociadas := ["derechoUrbanisticoAdquiridoProtegidoArt39_1"] }
  , { unidadId := "art-40", categoria := .definicion
    , resumen := "Instrumentos de planeamiento: polígonos de intervención territorial, tratamientos y estándares."
    , funcionesAsociadas := ["tratamientoCompatibleArt42"] }
  , { unidadId := "art-41", categoria := .definicion
    , resumen := "Definición de polígonos de intervención territorial."
    , funcionesAsociadas := ["tratamientoCompatibleArt42"] }
  , { unidadId := "art-42", categoria := .regla_determinista
    , resumen := "Matriz obligatoria de compatibilidad entre subclasificación del suelo y tratamientos urbanísticos."
    , funcionesAsociadas := ["tratamientoCompatibleArt42"] }
  , { unidadId := "art-43", categoria := .no_operativa
    , resumen := "Potestad municipal/metropolitana para fijar estándares urbanísticos de calidad y espacio público."
    , funcionesAsociadas := [] }
  , { unidadId := "art-44", categoria := .definicion
    , resumen := "Definición de gestión del suelo conforme al reparto equitativo de cargas y beneficios."
    , funcionesAsociadas := ["pagoEnEspecieSupleCesionArt45_73"] }
  , { unidadId := "art-45", categoria := .regla_determinista
    , resumen := "Definición de cargas urbanísticas; pagos en especie nunca suplen cesiones obligatorias."
    , funcionesAsociadas := ["pagoEnEspecieSupleCesionArt45_73"] }
  , { unidadId := "art-46", categoria := .definicion
    , resumen := "Definición de beneficios urbanísticos derivados del aprovechamiento del suelo."
    , funcionesAsociadas := ["procedeCobroCOD_Art72_72_1"] }
  , { unidadId := "art-47", categoria := .definicion
    , resumen := "Cinco categorías de instrumentos de gestión del suelo sujetos al PUGS."
    , funcionesAsociadas := ["tratamientoCompatibleArt42"] }
  , { unidadId := "art-48", categoria := .definicion
    , resumen := "Unidad de actuación urbanística como instrumento de reparto equitativo de cargas y beneficios."
    , funcionesAsociadas := ["iniciativaUAU_MayoritariaArt53"] }
  , { unidadId := "art-49", categoria := .definicion
    , resumen := "Delimitación y contenido funcional de las unidades de actuación urbanística."
    , funcionesAsociadas := ["iniciativaUAU_MayoritariaArt53"] }
  , { unidadId := "art-50", categoria := .regla_determinista
    , resumen := "Deberes de propietarios en UAU: cesión gratuita de suelo, financiamiento de urbanización y afección registral."
    , funcionesAsociadas := ["pagoEnEspecieSupleCesionArt45_73"] }
  , { unidadId := "art-51", categoria := .regla_determinista
    , resumen := "Derechos de propietarios en UAU a beneficios proporcionales y compensación por cargas desiguales."
    , funcionesAsociadas := ["iniciativaUAU_MayoritariaArt53"] }
  , { unidadId := "art-52", categoria := .regla_determinista
    , resumen := "Aprobación de UAU con proyecto de urbanización y silencio administrativo positivo tras 6 meses sin notificación."
    , funcionesAsociadas := ["plazoSilencioPositivoUAU_MesesArt52", "operaSilencioPositivoUAU_Art52"] }
  , { unidadId := "art-53", categoria := .regla_determinista
    , resumen := "Iniciativa de UAU con conformidad de titulares de al menos el 51 % de la superficie y enajenación forzosa de renuentes."
    , funcionesAsociadas := ["porcentajeMinimoConformidadUAU_Art53", "iniciativaUAU_MayoritariaArt53"] }
  , { unidadId := "art-54", categoria := .definicion
    , resumen := "Instrumentos de intervención morfológica: reajuste, integración inmobiliaria y cooperación."
    , funcionesAsociadas := ["planParcialObligatorioArt34"] }
  , { unidadId := "art-55", categoria := .definicion
    , resumen := "Definición y función del reajuste de terrenos."
    , funcionesAsociadas := ["planParcialObligatorioArt34"] }
  , { unidadId := "art-56", categoria := .definicion
    , resumen := "Definición de integración inmobiliaria e incentivos municipales."
    , funcionesAsociadas := ["planParcialObligatorioArt34"] }
  , { unidadId := "art-57", categoria := .definicion
    , resumen := "Definición de fraccionamiento, partición o subdivisión predial."
    , funcionesAsociadas := ["planParcialObligatorioArt34"] }
  , { unidadId := "art-58", categoria := .definicion
    , resumen := "Definición de cooperación entre partícipes sin nueva configuración predial."
    , funcionesAsociadas := ["planParcialObligatorioArt34"] }
  , { unidadId := "art-59", categoria := .regla_derrotable
    , resumen := "Inscripción registral de proyectos de modificación y exención de alcabala/plusvalía salvo traspaso a terceros."
    , funcionesAsociadas := ["exentoAlcabalaPlusvaliaArt59"] }
  , { unidadId := "art-60", categoria := .definicion
    , resumen := "Catálogo de siete instrumentos para regular el mercado del suelo."
    , funcionesAsociadas := ["puedeDesafectarBienPreferenteArt61"] }
  , { unidadId := "art-61", categoria := .regla_determinista
    , resumen := "Derecho de adquisición preferente e imposibilidad de desafectar los bienes durante los 20 años posteriores."
    , funcionesAsociadas := ["aniosProhibicionDesafectarPreferenteArt61", "puedeDesafectarBienPreferenteArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista
    , resumen := "Término de 30 días para notificar ejercicio de adquisición preferente y pago dentro de 3 meses del ejercicio fiscal siguiente."
    , funcionesAsociadas := ["terminoNotificacionAdquisicionPreferenteDiasArt62", "plazoPagoAdquisicionPreferenteMesesArt62", "ejercicioAdquisicionPreferenteEnTerminoArt62", "pagoAdquisicionPreferenteEnPlazoArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista
    , resumen := "Nulidad de compraventa por omisión de aviso o alteración de precio y facultad expropiatoria en 6 meses."
    , funcionesAsociadas := ["plazoExpropiacionPorOmisionAvisoMesesArt63", "compraventaPreferenteValidaArt63", "expropiacionSancionPreferenteEnPlazoArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista
    , resumen := "Declaración de desarrollo y construcción prioritaria con plazo mínimo no inferior a 3 años."
    , funcionesAsociadas := ["plazoMinimoConstruccionPrioritariaAniosArt64", "plazoConstruccionPrioritariaValidoArt64"] }
  , { unidadId := "art-65", categoria := .regla_mixta
    , resumen := "Declaración de zonas especiales de interés social y expropiación considerando capacidad de pago."
    , funcionesAsociadas := ["aplicaLOOTUGS_Art2", "fronteraArt65CapacidadPagoVIS"] }
  , { unidadId := "art-66", categoria := .regla_determinista
    , resumen := "Anuncio del proyecto fija avalúo inicial y caduca de oficio si no inicia en plazo máximo de 3 años."
    , funcionesAsociadas := ["plazoMaximoInicioAnuncioProyectoAniosArt66", "anuncioProyectoVigenteArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista
    , resumen := "Afectaciones urbanísticas inscritas excluyen del avalúo las edificaciones posteriores."
    , funcionesAsociadas := ["enajenacionAfectadaCumplePrecioArt68"] }
  , { unidadId := "art-68", categoria := .regla_determinista
    , resumen := "Tope de precio igual al avalúo catastral en predios afectados y facultad de resolver en 1 año."
    , funcionesAsociadas := ["plazoResolucionAfectacionAniosArt68", "enajenacionAfectadaCumplePrecioArt68", "adquirentePuedeResolverAfectacionArt68"] }
  , { unidadId := "art-69", categoria := .regla_determinista
    , resumen := "Derecho real autónomo de superficie por escritura pública inscrita con duración máxima de 99 años."
    , funcionesAsociadas := ["duracionMaximaSuperficieAniosArt69", "derechoSuperficieValidoArt69"] }
  , { unidadId := "art-70", categoria := .regla_determinista
    , resumen := "Bancos de suelo imprescriptibles obligatorios para distritos metropolitanos y municipios con > 50.000 habitantes."
    , funcionesAsociadas := ["umbralHabitantesObligatorioBancoYHabilitacionArt70_77", "municipioObligadoBancoYHabilitacionArt70_77"] }
  , { unidadId := "art-71", categoria := .definicion
    , resumen := "Cuatro supuestos generales de financiamiento del desarrollo urbano por captura de beneficios."
    , funcionesAsociadas := ["procedeCobroCOD_Art72_72_1"] }
  , { unidadId := "art-72", categoria := .regla_derrotable
    , resumen := "Concesión Onerosa de Derechos (COD) por cambio de suelo o edificabilidad, excluyendo compatibilidad económica."
    , funcionesAsociadas := ["procedeCobroCOD_Art72_72_1"] }
  , { unidadId := "art-72-1", categoria := .regla_derrotable
    , resumen := "Obligatoriedad de COD en transformación rural a expansión/urbano, inaplicable en suelo rural de protección."
    , funcionesAsociadas := ["procedeCobroCOD_Art72_72_1"] }
  , { unidadId := "art-73", categoria := .regla_determinista
    , resumen := "Pagos de COD en dinero o especie (sin suplir cesiones) destinados exclusivamente a infraestructura, VIS y saneamiento."
    , funcionesAsociadas := ["pagoEnEspecieSupleCesionArt45_73"] }
  , { unidadId := "art-74", categoria := .definicion
    , resumen := "Definición de asentamiento de hecho."
    , funcionesAsociadas := ["regularizacionPrioritariaEnPlazoArt76"] }
  , { unidadId := "art-75", categoria := .regla_determinista
    , resumen := "Levantamiento periódico obligatorio de asentamientos de hecho y remisión al ente rector."
    , funcionesAsociadas := ["regularizacionPrioritariaEnPlazoArt76"] }
  , { unidadId := "art-76", categoria := .regla_determinista
    , resumen := "Plazo de 2 años para declarar regularización prioritaria y de 4 años para concluirla antes de intervención."
    , funcionesAsociadas := ["plazoGADRegularizacionPrioritariaAniosArt76", "plazoConclusionRegularizacionAniosArt76", "regularizacionPrioritariaEnPlazoArt76", "conclusionRegularizacionSinIntervencionArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista
    , resumen := "Habilitación obligatoria del suelo previa a edificar y exigibilidad de UAU/morfología en municipios > 50.000 habitantes."
    , funcionesAsociadas := ["municipioObligadoBancoYHabilitacionArt70_77"] }
  , { unidadId := "art-78", categoria := .regla_determinista
    , resumen := "Edificación autorizada únicamente sobre suelos previamente habilitados conforme al PUGS."
    , funcionesAsociadas := ["derechoEdificarVigenteArt8"] }
  , { unidadId := "art-79", categoria := .regla_determinista
    , resumen := "Permiso de edificación con plazo mínimo de 3 años para terminar y máximo de 3 meses para notificar resolución."
    , funcionesAsociadas := ["plazoMinimoPermisoEdificacionAniosArt79", "plazoMaximoNotificacionPermisoMesesArt79", "permisoEdificacionCumplePlazosArt79"] }
  , { unidadId := "art-80", categoria := .regla_determinista
    , resumen := "Control de habitabilidad durante construcción y eliminación de permiso adicional de habitabilidad al escriturar."
    , funcionesAsociadas := ["requierePermisoHabitabilidadEscrituraArt80"] }
  , { unidadId := "art-81", categoria := .regla_determinista
    , resumen := "Autorización administrativa previa para obras de conservación, rehabilitación o mejora."
    , funcionesAsociadas := ["derechoEdificarVigenteArt8"] }
  , { unidadId := "art-82", categoria := .regla_derrotable
    , resumen := "Declaratoria técnica de ruina, apuntalamiento y derrocamiento extraordinario en inmuebles protegidos."
    , funcionesAsociadas := ["constructorResponsableRuinaArt84_2"] }
  , { unidadId := "art-83", categoria := .regla_derrotable
    , resumen := "Régimen de edificaciones anteriores incompatibles con el PUGS, obras menores excepcionales e inindemnizabilidad."
    , funcionesAsociadas := ["derechoUrbanisticoAdquiridoProtegidoArt39_1"] }
  , { unidadId := "art-84", categoria := .regla_determinista
    , resumen := "Delegación de informes técnicos vinculantes prohibiendo parientes hasta 4.º consanguinidad / 2.º afinidad y delegación decisoria."
    , funcionesAsociadas := ["maxGradoConsanguinidadDelegadoArt84", "maxGradoAfinidadDelegadoArt84", "profesionalCalificadoSinImpedimentoArt84"] }
  , { unidadId := "art-84-1", categoria := .regla_determinista
    , resumen := "Responsabilidad ulterior del consultor por vicios ocultos en instrumentos OT/PUGS hasta por 5 años."
    , funcionesAsociadas := ["plazoViciosOcultosConsultoriaAniosArt84_1", "consultorResponsableViciosOcultosArt84_1"] }
  , { unidadId := "art-84-2", categoria := .regla_determinista
    , resumen := "Responsabilidad decenal (10 años) del constructor por vicios de construcción, suelo o materiales que amenacen ruina."
    , funcionesAsociadas := ["plazoResponsabilidadConstructorAniosArt84_2", "constructorResponsableRuinaArt84_2"] }
  , { unidadId := "art-85", categoria := .no_operativa
    , resumen := "Artículo derogado por Disp. Derogatoria Primera Ley s/n (R.O. 29-2S, 25-03-2022), aunque etiquetado vigente en JSONL."
    , funcionesAsociadas := [] }
  , { unidadId := "art-86", categoria := .no_operativa
    , resumen := "Artículo derogado por Disp. Derogatoria Primera Ley s/n (R.O. 29-2S, 25-03-2022)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-87", categoria := .no_operativa
    , resumen := "Artículo derogado por Disp. Derogatoria Primera Ley s/n (R.O. 29-2S, 25-03-2022)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-88", categoria := .no_operativa
    , resumen := "Artículo derogado por Disp. Derogatoria Primera Ley s/n (R.O. 29-2S, 25-03-2022)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-89", categoria := .no_operativa
    , resumen := "Artículo derogado por Disp. Derogatoria Primera Ley s/n (R.O. 29-2S, 25-03-2022)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-90", categoria := .regla_determinista
    , resumen := "Rectoría nacional del ente de hábitat y vivienda y potestad de políticas locales de los GAD."
    , funcionesAsociadas := ["ordenanzaLocalValidaArt91"] }
  , { unidadId := "art-91", categoria := .regla_determinista
    , resumen := "Atribuciones municipales/metropolitanas y prohibición de disminuir estándares mínimos nacionales."
    , funcionesAsociadas := ["ordenanzaLocalValidaArt91"] }
  , { unidadId := "art-92", categoria := .regla_determinista
    , resumen := "Facultad reguladora nacional obligatoria del Consejo Técnico de Uso y Gestión del Suelo."
    , funcionesAsociadas := ["ordenanzaLocalValidaArt91"] }
  , { unidadId := "art-93", categoria := .regla_determinista
    , resumen := "Conformación del Consejo Técnico (4 miembros con voz y voto y Secretaría Técnica)."
    , funcionesAsociadas := ["consejoTecnicoEnPlazoDT1"] }
  , { unidadId := "art-94", categoria := .no_operativa
    , resumen := "Atribuciones de apoyo administrativo y técnico de la Secretaría Técnica del Consejo."
    , funcionesAsociadas := [] }
  , { unidadId := "art-95", categoria := .definicion
    , resumen := "Creación de la Superintendencia de Ordenamiento Territorial (SOT) en la Función de Transparencia."
    , funcionesAsociadas := ["designacionSuperintendenteValidaArt97"] }
  , { unidadId := "art-95-1", categoria := .no_operativa
    , resumen := "Fuentes de financiamiento presupuestario de la SOT."
    , funcionesAsociadas := [] }
  , { unidadId := "art-96", categoria := .no_operativa
    , resumen := "Atribuciones de vigilancia, control y registro de la SOT."
    , funcionesAsociadas := [] }
  , { unidadId := "art-96-1", categoria := .no_operativa
    , resumen := "Procedimientos abreviados de la SOT para resolver retrasos injustificados en trámites."
    , funcionesAsociadas := [] }
  , { unidadId := "art-97", categoria := .regla_determinista
    , resumen := "Superintendente SOT: período de 5 años, 1 reelección, ≥ 5 años de experiencia y ausencia de conflictos de interés."
    , funcionesAsociadas := ["periodoSuperintendenteAniosArt97", "maxReeleccionesSuperintendenteArt97", "experienciaMinimaSuperintendenteAniosArt97", "designacionSuperintendenteValidaArt97"] }
  , { unidadId := "art-98", categoria := .no_operativa
    , resumen := "Atribuciones administrativas y coactivas del Superintendente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-99", categoria := .no_operativa
    , resumen := "Deber de remisión de políticas y directrices nacionales a la SOT."
    , funcionesAsociadas := [] }
  , { unidadId := "art-100", categoria := .regla_determinista
    , resumen := "Administración del Catastro Nacional Integrado Georreferenciado por la SOT y acceso garantizado."
    , funcionesAsociadas := ["levantamientoCatastralEnPlazoDT9"] }
  , { unidadId := "art-100-1", categoria := .regla_determinista
    , resumen := "Sistema Integrado de Información Geográfica para la Planificación Territorial con 4 componentes obligatorios."
    , funcionesAsociadas := ["registroInstrumentoOTEnTerminoArt106"] }
  , { unidadId := "art-100-2", categoria := .no_operativa
    , resumen := "Repositorio Nacional de Información del Registro de la Propiedad administrado por la SOT."
    , funcionesAsociadas := [] }
  , { unidadId := "art-100-3", categoria := .no_operativa
    , resumen := "Sistema Nacional de Registro de Autorizaciones de Habilitación del Suelo y Licencias Urbanísticas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-101", categoria := .no_operativa
    , resumen := "Deber de interoperabilidad y entrega de datos catastrales al sistema nacional."
    , funcionesAsociadas := [] }
  , { unidadId := "art-102", categoria := .regla_determinista
    , resumen := "Potestad sancionadora de la SOT y plazo improrrogable de 1 mes para iniciar acciones tras informe."
    , funcionesAsociadas := ["plazoInicioAccionSOT_MesesArt102", "inicioAccionSOTEnPlazoArt102"] }
  , { unidadId := "art-103", categoria := .regla_determinista
    , resumen := "Prescripción de 5 años de acciones sancionadoras desde infracción, cese o conocimiento."
    , funcionesAsociadas := ["plazoPrescripcionSancionAniosArt103", "accionSancionPrescritaArt103"] }
  , { unidadId := "art-104", categoria := .regla_determinista
    , resumen := "Potestad coactiva de la SOT y prescripción de 5 años de la acción coactiva."
    , funcionesAsociadas := ["plazoPrescripcionCoactivaAniosArt104", "accionCoactivaPrescritaArt104"] }
  , { unidadId := "art-105", categoria := .regla_determinista
    , resumen := "Determinación de responsabilidad administrativa de entidades públicas por la SOT con debido proceso."
    , funcionesAsociadas := ["multaSOTDentroDeRangoSBU_Art109"] }
  , { unidadId := "art-106", categoria := .regla_determinista
    , resumen := "Siete infracciones leves ante la SOT, incluyendo no registrar instrumentos OT en término de 60 días."
    , funcionesAsociadas := ["terminoRegistroInstrumentosDiasArt106", "registroInstrumentoOTEnTerminoArt106", "multaSOTDentroDeRangoSBU_Art109"] }
  , { unidadId := "art-107", categoria := .regla_determinista
    , resumen := "Catorce infracciones graves ante la SOT sobre estándares, participación, regularización y registros."
    , funcionesAsociadas := ["multaSOTDentroDeRangoSBU_Art109"] }
  , { unidadId := "art-108", categoria := .regla_determinista
    , resumen := "Once infracciones muy graves ante la SOT, con destitución en riesgo no mitigable y remisión a multa presupuestaria."
    , funcionesAsociadas := ["multaSOTDentroDeRangoSBU_Art109", "multaPresupuestariaGADCentavosArt109"] }
  , { unidadId := "art-109", categoria := .regla_mixta
    , resumen := "Multas SOT (1–20, 20–50, 50–100 SBU o 3 % presupuesto GAD en nums. 2/4/5/9/10/11) y reincidencia en 5 años."
    , funcionesAsociadas := ["porcentajeMultaPresupuestariaGAD_BpsArt109", "plazoReincidenciaAniosArt109", "multaSOTDentroDeRangoSBU_Art109", "multaPresupuestariaGADCentavosArt109", "esReincidenteSOTArt109", "fronteraArt109ReparacionProporcional"] }
  , { unidadId := "art-110", categoria := .regla_derrotable
    , resumen := "Compromiso de remediación ante la SOT con plazo de hasta 12 meses sin imputarse a prescripción ni caducidad."
    , funcionesAsociadas := ["plazoMaximoRemediacionMesesArt110", "compromisoRemediacionEnPlazoArt110"] }
  , { unidadId := "art-111", categoria := .regla_determinista
    , resumen := "Competencia sancionadora de los GAD municipales/metropolitanos frente a infracciones leves y graves."
    , funcionesAsociadas := ["multaGADDentroDeRangoMilesimosArt114"] }
  , { unidadId := "art-112", categoria := .regla_determinista
    , resumen := "Cuatro infracciones leves de particulares/entidades ante los GAD (obras sin permiso, cesiones, fraccionamientos)."
    , funcionesAsociadas := ["multaGADDentroDeRangoMilesimosArt114"] }
  , { unidadId := "art-113", categoria := .regla_determinista
    , resumen := "Seis infracciones graves de gestión del suelo ante GAD (riesgo, NEC, supervisión técnica, señalización)."
    , funcionesAsociadas := ["multaGADDentroDeRangoMilesimosArt114"] }
  , { unidadId := "art-114", categoria := .regla_determinista
    , resumen := "Multas GAD: leves entre 10 % de 1 SBU y 50 SBU; graves entre 50 y 100 SBU; máximo en reincidencia."
    , funcionesAsociadas := ["multaGADDentroDeRangoMilesimosArt114"] }
  , { unidadId := "art-115", categoria := .no_operativa
    , resumen := "Remisión procedimental y recursiva al COOTAD para sanciones municipales y metropolitanas."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-primera", categoria := .no_operativa
    , resumen := "Disposición derogada por Disp. Derogatoria Primera Ley s/n (R.O. 29-2S, 25-03-2022)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda", categoria := .no_operativa
    , resumen := "Habilitación a otros niveles de gobierno para anuncio, superficie, afectaciones y banco de suelos."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera", categoria := .no_operativa
    , resumen := "Facultad de conformar mancomunidades o consorcios conforme al COOTAD."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta", categoria := .no_operativa
    , resumen := "Juzgamiento de notarios por el Consejo de la Judicatura como error inexcusable ante infracciones a la Ley."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista
    , resumen := "Obligación de firma de profesional de tercer nivel en arquitectura, ingeniería civil o afines en instrumentos."
    , funcionesAsociadas := ["profesionalCalificadoSinImpedimentoArt84"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista
    , resumen := "Conformación del Consejo Técnico de Uso y Gestión del Suelo en 60 días desde la publicación."
    , funcionesAsociadas := ["plazoConsejoTecnicoDiasDT1", "consejoTecnicoEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista
    , resumen := "Nombramiento del Superintendente en 120 días y conformación de la SOT en 180 días adicionales."
    , funcionesAsociadas := ["plazoNombramientoSupDiasDT2", "plazoConformacionSOTDiasDT2", "nombramientoSupEnPlazoDT2", "conformacionSOTEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista
    , resumen := "Expedición de regulaciones del Catastro Nacional Integrado Georreferenciado en 30 días."
    , funcionesAsociadas := ["plazoRegulacionCatastroDiasDT3", "regulacionCatastroEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista
    , resumen := "Presentación al Consejo Técnico de regulaciones nacionales de uso y gestión del suelo en 90 días."
    , funcionesAsociadas := ["plazoRegulacionesNacionalesDiasDT4", "regulacionesNacionalesEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista
    , resumen := "Plazo hasta el 15 de diciembre de 2022 para adecuar PDOT, presentar alcances y subsanar errores sin sanción."
    , funcionesAsociadas := ["fechaTopeAdecuacionPDOT_DT5", "adecuacionPDOTEnPlazoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .no_operativa
    , resumen := "Ultraactividad de licencias y permisos concedidos o en trámite con anterioridad a la Ley."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista
    , resumen := "Plazo máximo de 180 días para que el Presidente expida el Reglamento a la Ley."
    , funcionesAsociadas := ["plazoReglamentoDiasDT7", "reglamentoLOOTUGSEnPlazoDT7"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista
    , resumen := "Regularización de asentamientos previos al 28-12-2010 en 2 años y sistemas de soporte en 4 años."
    , funcionesAsociadas := ["fechaCorteAsentamientosDT8", "plazoRegularizacionAsentamientosAniosDT8", "plazoSistemasSoporteAsentamientosAniosDT8", "asentamientoElegibleDT8"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista
    , resumen := "Primer levantamiento catastral municipal en hasta 2 años bajo sanción del Art. 107 numeral 7."
    , funcionesAsociadas := ["plazoPrimerLevantamientoCatastralAniosDT9", "levantamientoCatastralEnPlazoDT9"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .no_operativa
    , resumen := "Aplicación transitoria de parámetros técnicos en ordenanzas que no se contrapongan a la Ley."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decimo-primera", categoria := .regla_determinista
    , resumen := "Evaluación de infraestructuras y edificaciones de alta concurrencia en plazo de 1 año."
    , funcionesAsociadas := ["plazoEvaluacionInfraestructurasAniosDT11", "evaluacionInfraestructuraEnPlazoDT11"] }
  , { unidadId := "disposicion-transitoria-decimo-segunda", categoria := .no_operativa
    , resumen := "Ejercicio temporal por el Gobierno Central de competencias regionales hasta constitución de GAD regionales."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decimo-tercera", categoria := .regla_determinista
    , resumen := "Dotación de sistemas públicos de soporte en asentamientos consolidados existentes en plazo de 5 años."
    , funcionesAsociadas := ["plazoServiciosAsentamientosConsolidadosAniosDT13", "dotacionSistemasConsolidadosEnPlazoDT13"] }
  , { unidadId := "disposicion-reformatoria-primera", categoria := .regla_determinista
    , resumen := "Reforma COOTAD Art. 424: cesión mínima 15 % (50 % áreas verdes), tope total 35 % y compensación en < 3.000 m²."
    , funcionesAsociadas := ["cesionMinimaAreaVerdeComunalBpsDR1", "proporcionMinimaAreaVerdeBpsDR1", "topeMaximoCesionTotalBpsDR1", "umbralPredioCompensacionM2DR1", "cesionUrbanizacionValidaDR1", "admiteCompensacionDineroCesionDR1"] }
  , { unidadId := "disposicion-reformatoria-segunda", categoria := .regla_determinista
    , resumen := "Reforma COPLAFIP: vigencia de oficio de ETN tras 90 días y aprobación de correctivos en 10 días."
    , funcionesAsociadas := ["plazoVigenciaAutomaticaETN_DiasDR2", "plazoModificacionETN_DiasDR2", "etnVigentePorMinisterioLeyDR2", "modificacionETNEnPlazoDR2"] }
  , { unidadId := "disposicion-reformatoria-tercera", categoria := .regla_determinista
    , resumen := "Reforma LOGIDC: registro único de residencia en 30 días hábiles, multa 1‰ SBU/día hasta 1 SBU y plataforma en 180 días."
    , funcionesAsociadas := ["plazoRegistroResidenciaDiasHabilesDR3", "plazoHerramientasResidenciaDiasDR3", "topeMultaResidenciaMilesimosSBU_DR3", "multaRetardoResidenciaMilesimosDR3", "registroResidenciaEnPlazoDR3"] }
  , { unidadId := "disposicion-reformatoria-sexta", categoria := .regla_determinista
    , resumen := "Entrada en vigencia de obligación de registrar residencia tras el plazo de 180 días (anomalía de numeración en corpus)."
    , funcionesAsociadas := ["herramientasResidenciaEnPlazoDR3_6"] }
  , { unidadId := "disposicion-reformatoria-septima", categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la sanción del Art. 75.8 LOGIDC al plazo de 1 año desde publicación."
    , funcionesAsociadas := ["plazoVigenciaSancionResidenciaAniosDR7", "sancionResidenciaVigenteDR7"] }
  , { unidadId := "disposicion-reformatoria-octava", categoria := .regla_determinista
    , resumen := "Aplicabilidad del padrón electoral basado en registro único de residencia a partir del año 2018."
    , funcionesAsociadas := ["anioAplicacionPadronResidenciaDR8", "padronResidenciaAplicableDR8"] }
  , { unidadId := "disposicion-derogatoria-primera", categoria := .no_operativa
    , resumen := "Derogatoria expresa de Arts. 295–299 y 466–469 del COOTAD."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-segunda", categoria := .no_operativa
    , resumen := "Derogatoria expresa de Arts. 43, 53 e inciso 2.º Art. 45 del COPLAFIP."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales no tautológicos
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_suelo_proteccion_nunca_genera_cod_art72_1 :
    ∀ (h : HechoGeneradorCODArt72),
      procedeCobroCOD_Art72_72_1 h true = false := by
  intro h
  rfl

theorem thm_riesgo_no_mitigable_nunca_indemnizable_art26_2 :
    ∀ (esLucro : Bool),
      generaIndemnizacionRetiroArt26_2 .riesgoNoMitigableOFuerzaMayor esLucro = false := by
  intro esLucro
  rfl

theorem thm_lucro_cesante_excluido_en_retiro_licito_art26_2 :
    ∀ (c : CausalRetiroDerechoArt26_2),
      generaIndemnizacionRetiroArt26_2 c true = false := by
  intro c
  cases c <;> rfl

theorem thm_multa_residencia_acotada_un_sbu_dr3 :
    ∀ (d h : Dias),
      (multaRetardoResidenciaMilesimosDR3 d h).cantidad ≤ 1000 := by
  intro d h
  unfold multaRetardoResidenciaMilesimosDR3 topeMultaResidenciaMilesimosSBU_DR3
  dsimp
  exact Nat.min_le_right _ _

theorem thm_multa_presupuestaria_gad_monotona_art109 :
    ∀ (p1 p2 : CentavosUSD),
      p1.valor ≤ p2.valor →
      (multaPresupuestariaGADCentavosArt109 p1).valor ≤
        (multaPresupuestariaGADCentavosArt109 p2).valor := by
  intro p1 p2 hle
  unfold multaPresupuestariaGADCentavosArt109
  exact aplicarPuntosBase_monotono p1.valor p2.valor porcentajeMultaPresupuestariaGAD_BpsArt109 hle

theorem thm_tratamientos_urbanos_y_rurales_disjuntos_en_desarrollo :
    ∀ (s : SubclasificacionSuelo),
      tratamientoCompatibleArt42 s .desarrollo = true →
      s = .urbanoNoConsolidado ∨ s = .ruralExpansionUrbana := by
  intro s hs
  cases s with
  | urbanoNoConsolidado => exact Or.inl rfl
  | ruralExpansionUrbana => exact Or.inr rfl
  | _ => contradiction

theorem thm_silencio_uau_requiere_proyecto_completo_art52 :
    ∀ (m : Meses),
      operaSilencioPositivoUAU_Art52 m false = false := by
  intro m
  rfl

theorem thm_cesion_maxima_acota_cesion_minima_dr1 :
    ∀ (area verdeComunal soloVerde total : Nat),
      cesionUrbanizacionValidaDR1 area verdeComunal soloVerde total = true →
      total ≤ (area * 3500) / 10000 ∧
      (area * 1500) / 10000 ≤ verdeComunal := by
  intro area verdeComunal soloVerde total h
  unfold cesionUrbanizacionValidaDR1 aplicarPuntosBase
    cesionMinimaAreaVerdeComunalBpsDR1 topeMaximoCesionTotalBpsDR1 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.2, h.1.1⟩

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Títulos I–III (12 años PUGS, 30 días proyectos estratégicos, matriz tratamientos)
    aplicaLOOTUGS_Art2 true = true ∧
    cumpleViviendaAdecuadaArt4 ⟨true, true, true, true, true, true, true, true, true⟩ = true ∧
    esSueloUrbanoArt18 .urbanoConsolidado = true ∧
    tratamientoCompatibleArt42 .urbanoConsolidado .renovacion = true ∧
    tratamientoCompatibleArt42 .ruralProteccion .desarrollo = false ∧
    derechoEdificarVigenteArt8 true false true = true ∧
    actoContrarioAPUGS_ValidoArt15 false = true ∧
    planComplementarioValidoArt13_31 false = true ∧
    transformacionExpansionUrbanaLicitaArt19 true true true true true = true ∧
    usoEspecificoPermitidoArt23 true .principal = true ∧
    generaIndemnizacionRetiroArt26_2 .planificacionInteresPublico false = true ∧
    componenteEstructuranteVigenteArt30 ⟨11⟩ = true ∧
    componenteEstructuranteVigenteArt30 ⟨12⟩ = true ∧
    componenteEstructuranteVigenteArt30 ⟨13⟩ = false ∧
    modificacionEstructurantePermitidaArt30 .fuerzaMayor false false = true ∧
    capturaPlusvaliaPlanParcialValidaArt32 ⟨0⟩ ⟨1000⟩ ⟨1000⟩ false = true ∧
    planParcialObligatorioArt34 true false = true ∧
    tramiteProyectoViviendaEnPlazoArt36_2 ⟨29⟩ = true ∧
    tramiteProyectoViviendaEnPlazoArt36_2 ⟨30⟩ = true ∧
    tramiteProyectoViviendaEnPlazoArt36_2 ⟨31⟩ = false ∧
    derechoUrbanisticoAdquiridoProtegidoArt39_1 false true = true := by
  decide

example :
    -- Título IV: UAU (6m, 51%), Adq. Preferente (20a, 30d, 3m, 6m), Prioritario (3a), Anuncio (3a), Afectación (1a), Superficie (99a), Bancos (>50000)
    pagoEnEspecieSupleCesionArt45_73 = false ∧
    operaSilencioPositivoUAU_Art52 ⟨5⟩ true = false ∧
    operaSilencioPositivoUAU_Art52 ⟨6⟩ true = false ∧
    operaSilencioPositivoUAU_Art52 ⟨7⟩ true = true ∧
    iniciativaUAU_MayoritariaArt53 50 = false ∧
    iniciativaUAU_MayoritariaArt53 51 = true ∧
    iniciativaUAU_MayoritariaArt53 52 = true ∧
    exentoAlcabalaPlusvaliaArt59 false = true ∧
    puedeDesafectarBienPreferenteArt61 ⟨19⟩ = false ∧
    puedeDesafectarBienPreferenteArt61 ⟨20⟩ = false ∧
    puedeDesafectarBienPreferenteArt61 ⟨21⟩ = true ∧
    ejercicioAdquisicionPreferenteEnTerminoArt62 ⟨29⟩ = true ∧
    ejercicioAdquisicionPreferenteEnTerminoArt62 ⟨30⟩ = true ∧
    ejercicioAdquisicionPreferenteEnTerminoArt62 ⟨31⟩ = false ∧
    pagoAdquisicionPreferenteEnPlazoArt62 ⟨2⟩ = true ∧
    pagoAdquisicionPreferenteEnPlazoArt62 ⟨3⟩ = true ∧
    pagoAdquisicionPreferenteEnPlazoArt62 ⟨4⟩ = false ∧
    compraventaPreferenteValidaArt63 true true = true ∧
    expropiacionSancionPreferenteEnPlazoArt63 ⟨5⟩ = true ∧
    expropiacionSancionPreferenteEnPlazoArt63 ⟨6⟩ = true ∧
    expropiacionSancionPreferenteEnPlazoArt63 ⟨7⟩ = false ∧
    plazoConstruccionPrioritariaValidoArt64 ⟨2⟩ = false ∧
    plazoConstruccionPrioritariaValidoArt64 ⟨3⟩ = true ∧
    plazoConstruccionPrioritariaValidoArt64 ⟨4⟩ = true ∧
    anuncioProyectoVigenteArt66 ⟨2⟩ false = true ∧
    anuncioProyectoVigenteArt66 ⟨3⟩ false = true ∧
    anuncioProyectoVigenteArt66 ⟨4⟩ false = false ∧
    enajenacionAfectadaCumplePrecioArt68 ⟨1000⟩ ⟨1000⟩ true = true ∧
    adquirentePuedeResolverAfectacionArt68 ⟨0⟩ true = true ∧
    adquirentePuedeResolverAfectacionArt68 ⟨1⟩ true = true ∧
    adquirentePuedeResolverAfectacionArt68 ⟨2⟩ true = false ∧
    derechoSuperficieValidoArt69 ⟨98⟩ true = true ∧
    derechoSuperficieValidoArt69 ⟨99⟩ true = true ∧
    derechoSuperficieValidoArt69 ⟨100⟩ true = false ∧
    municipioObligadoBancoYHabilitacionArt70_77 false 49999 = false ∧
    municipioObligadoBancoYHabilitacionArt70_77 false 50000 = false ∧
    municipioObligadoBancoYHabilitacionArt70_77 false 50001 = true := by
  decide

example :
    -- Título IV cont. y V: COD, Regularización (2a/4a), Edificación (3a/3m), Delegados (4/2), Vicios (5a/10a), Superintendente (5a/1r/5a)
    procedeCobroCOD_Art72_72_1 .transformacionRuralAUrbanoOExpansion false = true ∧
    regularizacionPrioritariaEnPlazoArt76 ⟨1⟩ = true ∧
    regularizacionPrioritariaEnPlazoArt76 ⟨2⟩ = true ∧
    regularizacionPrioritariaEnPlazoArt76 ⟨3⟩ = false ∧
    conclusionRegularizacionSinIntervencionArt76 ⟨3⟩ = true ∧
    conclusionRegularizacionSinIntervencionArt76 ⟨4⟩ = true ∧
    conclusionRegularizacionSinIntervencionArt76 ⟨5⟩ = false ∧
    permisoEdificacionCumplePlazosArt79 ⟨2⟩ ⟨3⟩ = false ∧
    permisoEdificacionCumplePlazosArt79 ⟨3⟩ ⟨3⟩ = true ∧
    permisoEdificacionCumplePlazosArt79 ⟨4⟩ ⟨3⟩ = true ∧
    permisoEdificacionCumplePlazosArt79 ⟨3⟩ ⟨2⟩ = true ∧
    permisoEdificacionCumplePlazosArt79 ⟨3⟩ ⟨4⟩ = false ∧
    requierePermisoHabitabilidadEscrituraArt80 = false ∧
    profesionalCalificadoSinImpedimentoArt84 false 4 3 false = false ∧
    profesionalCalificadoSinImpedimentoArt84 false 5 3 false = true ∧
    profesionalCalificadoSinImpedimentoArt84 false 5 2 false = false ∧
    consultorResponsableViciosOcultosArt84_1 ⟨4⟩ = true ∧
    consultorResponsableViciosOcultosArt84_1 ⟨5⟩ = true ∧
    consultorResponsableViciosOcultosArt84_1 ⟨6⟩ = false ∧
    constructorResponsableRuinaArt84_2 ⟨9⟩ = true ∧
    constructorResponsableRuinaArt84_2 ⟨10⟩ = true ∧
    constructorResponsableRuinaArt84_2 ⟨11⟩ = false ∧
    ordenanzaLocalValidaArt91 false = true ∧
    designacionSuperintendenteValidaArt97 ⟨4⟩ ⟨5⟩ 1 true = true ∧
    designacionSuperintendenteValidaArt97 ⟨5⟩ ⟨5⟩ 1 true = true ∧
    designacionSuperintendenteValidaArt97 ⟨6⟩ ⟨5⟩ 1 true = false ∧
    designacionSuperintendenteValidaArt97 ⟨5⟩ ⟨4⟩ 1 true = false ∧
    designacionSuperintendenteValidaArt97 ⟨5⟩ ⟨6⟩ 1 true = true ∧
    designacionSuperintendenteValidaArt97 ⟨5⟩ ⟨5⟩ 0 true = true ∧
    designacionSuperintendenteValidaArt97 ⟨5⟩ ⟨5⟩ 2 true = false := by
  decide

example :
    -- Título VI: SOT (1m, 5a, 5a, 60d, 1-20/20-50/50-100 SBU, 3%, 5a reinc, 12m rem) y GAD (100-50000 / 50000-100000 milésimos)
    inicioAccionSOTEnPlazoArt102 ⟨1⟩ = true ∧
    inicioAccionSOTEnPlazoArt102 ⟨2⟩ = false ∧
    accionSancionPrescritaArt103 ⟨4⟩ = false ∧
    accionSancionPrescritaArt103 ⟨5⟩ = true ∧
    accionSancionPrescritaArt103 ⟨6⟩ = true ∧
    accionCoactivaPrescritaArt104 ⟨4⟩ = false ∧
    accionCoactivaPrescritaArt104 ⟨5⟩ = true ∧
    accionCoactivaPrescritaArt104 ⟨6⟩ = true ∧
    registroInstrumentoOTEnTerminoArt106 ⟨59⟩ = true ∧
    registroInstrumentoOTEnTerminoArt106 ⟨60⟩ = true ∧
    registroInstrumentoOTEnTerminoArt106 ⟨61⟩ = false ∧
    multaSOTDentroDeRangoSBU_Art109 .leve ⟨0⟩ = false ∧
    multaSOTDentroDeRangoSBU_Art109 .leve ⟨1⟩ = true ∧
    multaSOTDentroDeRangoSBU_Art109 .leve ⟨2⟩ = true ∧
    multaSOTDentroDeRangoSBU_Art109 .leve ⟨20⟩ = true ∧
    multaSOTDentroDeRangoSBU_Art109 .leve ⟨21⟩ = false ∧
    multaSOTDentroDeRangoSBU_Art109 .grave ⟨19⟩ = false ∧
    multaSOTDentroDeRangoSBU_Art109 .grave ⟨20⟩ = true ∧
    multaSOTDentroDeRangoSBU_Art109 .grave ⟨50⟩ = true ∧
    multaSOTDentroDeRangoSBU_Art109 .grave ⟨51⟩ = false ∧
    multaSOTDentroDeRangoSBU_Art109 .muyGraveGeneral ⟨49⟩ = false ∧
    multaSOTDentroDeRangoSBU_Art109 .muyGraveGeneral ⟨50⟩ = true ∧
    multaSOTDentroDeRangoSBU_Art109 .muyGraveGeneral ⟨100⟩ = true ∧
    multaSOTDentroDeRangoSBU_Art109 .muyGraveGeneral ⟨101⟩ = false ∧
    multaPresupuestariaGADCentavosArt109 ⟨10000⟩ = ⟨300⟩ ∧
    esReincidenteSOTArt109 ⟨4⟩ = true ∧
    esReincidenteSOTArt109 ⟨5⟩ = true ∧
    esReincidenteSOTArt109 ⟨6⟩ = false ∧
    compromisoRemediacionEnPlazoArt110 ⟨11⟩ = true ∧
    compromisoRemediacionEnPlazoArt110 ⟨12⟩ = true ∧
    compromisoRemediacionEnPlazoArt110 ⟨13⟩ = false ∧
    multaGADDentroDeRangoMilesimosArt114 .leve ⟨99⟩ = false ∧
    multaGADDentroDeRangoMilesimosArt114 .leve ⟨100⟩ = true ∧
    multaGADDentroDeRangoMilesimosArt114 .leve ⟨101⟩ = true ∧
    multaGADDentroDeRangoMilesimosArt114 .leve ⟨49999⟩ = true ∧
    multaGADDentroDeRangoMilesimosArt114 .leve ⟨50000⟩ = true ∧
    multaGADDentroDeRangoMilesimosArt114 .leve ⟨50001⟩ = false ∧
    multaGADDentroDeRangoMilesimosArt114 .grave ⟨49999⟩ = false ∧
    multaGADDentroDeRangoMilesimosArt114 .grave ⟨50000⟩ = true ∧
    multaGADDentroDeRangoMilesimosArt114 .grave ⟨99999⟩ = true ∧
    multaGADDentroDeRangoMilesimosArt114 .grave ⟨100000⟩ = true ∧
    multaGADDentroDeRangoMilesimosArt114 .grave ⟨100001⟩ = false := by
  decide

example :
    -- Disposiciones Transitorias (60d, 120d, 180d, 30d, 90d, 2022-12-15, 180d, 2010-12-28, 2a, 4a, 2a, 1a, 5a) y Reformatorias
    consejoTecnicoEnPlazoDT1 ⟨59⟩ = true ∧
    consejoTecnicoEnPlazoDT1 ⟨60⟩ = true ∧
    consejoTecnicoEnPlazoDT1 ⟨61⟩ = false ∧
    nombramientoSupEnPlazoDT2 ⟨119⟩ = true ∧
    nombramientoSupEnPlazoDT2 ⟨120⟩ = true ∧
    nombramientoSupEnPlazoDT2 ⟨121⟩ = false ∧
    conformacionSOTEnPlazoDT2 ⟨179⟩ = true ∧
    conformacionSOTEnPlazoDT2 ⟨180⟩ = true ∧
    conformacionSOTEnPlazoDT2 ⟨181⟩ = false ∧
    regulacionCatastroEnPlazoDT3 ⟨29⟩ = true ∧
    regulacionCatastroEnPlazoDT3 ⟨30⟩ = true ∧
    regulacionCatastroEnPlazoDT3 ⟨31⟩ = false ∧
    regulacionesNacionalesEnPlazoDT4 ⟨89⟩ = true ∧
    regulacionesNacionalesEnPlazoDT4 ⟨90⟩ = true ∧
    regulacionesNacionalesEnPlazoDT4 ⟨91⟩ = false ∧
    adecuacionPDOTEnPlazoDT5 ⟨2022, 12, 15⟩ = true ∧
    adecuacionPDOTEnPlazoDT5 ⟨2022, 12, 16⟩ = false ∧
    reglamentoLOOTUGSEnPlazoDT7 ⟨179⟩ = true ∧
    reglamentoLOOTUGSEnPlazoDT7 ⟨180⟩ = true ∧
    reglamentoLOOTUGSEnPlazoDT7 ⟨181⟩ = false ∧
    asentamientoElegibleDT8 ⟨2010, 12, 27⟩ ⟨1⟩ ⟨3⟩ = true ∧
    asentamientoElegibleDT8 ⟨2010, 12, 28⟩ ⟨2⟩ ⟨4⟩ = false ∧
    asentamientoElegibleDT8 ⟨2010, 12, 27⟩ ⟨2⟩ ⟨4⟩ = true ∧
    asentamientoElegibleDT8 ⟨2010, 12, 27⟩ ⟨3⟩ ⟨4⟩ = false ∧
    asentamientoElegibleDT8 ⟨2010, 12, 27⟩ ⟨2⟩ ⟨5⟩ = false ∧
    levantamientoCatastralEnPlazoDT9 ⟨1⟩ = true ∧
    levantamientoCatastralEnPlazoDT9 ⟨2⟩ = true ∧
    levantamientoCatastralEnPlazoDT9 ⟨3⟩ = false ∧
    evaluacionInfraestructuraEnPlazoDT11 ⟨0⟩ = true ∧
    evaluacionInfraestructuraEnPlazoDT11 ⟨1⟩ = true ∧
    evaluacionInfraestructuraEnPlazoDT11 ⟨2⟩ = false ∧
    dotacionSistemasConsolidadosEnPlazoDT13 ⟨4⟩ = true ∧
    dotacionSistemasConsolidadosEnPlazoDT13 ⟨5⟩ = true ∧
    dotacionSistemasConsolidadosEnPlazoDT13 ⟨6⟩ = false := by
  decide

example :
    -- Reformatorias: COOTAD (1500/5000/3500 bps, 3000 m2), COPLAFIP (90d/10d), LOGIDC (30d/180d/1000/1a/2018)
    cesionUrbanizacionValidaDR1 10000 1499 750 3500 = false ∧
    cesionUrbanizacionValidaDR1 10000 1500 749 3500 = false ∧
    cesionUrbanizacionValidaDR1 10000 1500 750 3500 = true ∧
    cesionUrbanizacionValidaDR1 10000 1500 750 3501 = false ∧
    cesionUrbanizacionValidaDR1 50000 10000 4999 17500 = false ∧
    cesionUrbanizacionValidaDR1 50000 10000 5000 17500 = true ∧
    admiteCompensacionDineroCesionDR1 2999 = true ∧
    admiteCompensacionDineroCesionDR1 3000 = false ∧
    admiteCompensacionDineroCesionDR1 3001 = false ∧
    etnVigentePorMinisterioLeyDR2 ⟨89⟩ = false ∧
    etnVigentePorMinisterioLeyDR2 ⟨90⟩ = true ∧
    etnVigentePorMinisterioLeyDR2 ⟨91⟩ = true ∧
    modificacionETNEnPlazoDR2 ⟨9⟩ = true ∧
    modificacionETNEnPlazoDR2 ⟨10⟩ = true ∧
    modificacionETNEnPlazoDR2 ⟨11⟩ = false ∧
    registroResidenciaEnPlazoDR3 ⟨29⟩ = true ∧
    registroResidenciaEnPlazoDR3 ⟨30⟩ = true ∧
    registroResidenciaEnPlazoDR3 ⟨31⟩ = false ∧
    herramientasResidenciaEnPlazoDR3_6 ⟨179⟩ = true ∧
    herramientasResidenciaEnPlazoDR3_6 ⟨180⟩ = true ∧
    herramientasResidenciaEnPlazoDR3_6 ⟨181⟩ = false ∧
    multaRetardoResidenciaMilesimosDR3 ⟨999⟩ ⟨180⟩ = ⟨999⟩ ∧
    multaRetardoResidenciaMilesimosDR3 ⟨1000⟩ ⟨180⟩ = ⟨1000⟩ ∧
    multaRetardoResidenciaMilesimosDR3 ⟨1001⟩ ⟨180⟩ = ⟨1000⟩ ∧
    sancionResidenciaVigenteDR7 ⟨0⟩ = false ∧
    sancionResidenciaVigenteDR7 ⟨1⟩ = true ∧
    sancionResidenciaVigenteDR7 ⟨2⟩ = true ∧
    padronResidenciaAplicableDR8 2017 = false ∧
    padronResidenciaAplicableDR8 2018 = true ∧
    padronResidenciaAplicableDR8 2019 = true ∧
    leyVigenteDesdeRO true = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_OrdenamientoTerritorialUsoYGestionDe
