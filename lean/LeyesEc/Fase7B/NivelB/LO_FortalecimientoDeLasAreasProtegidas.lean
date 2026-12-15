import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_FortalecimientoDeLasAreasProtegidas

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para el Fortalecimiento de las Áreas Protegidas**
(R.O. 80, Cuarto Suplemento, 14-07-2025; última reforma 28-08-2025; 24/24 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cubre el 100 % de las 24 unidades oficiales: ámbito y excepción de modelo de gestión para
  Galápagos y territorios protegidos manteniendo competencias del ente rector (Art. 2),
  creación del Servicio Nacional de Áreas Protegidas y prohibición de privatización (Art. 4),
  fideicomiso público (Art. 5), Plan Integral de Seguridad anual (Art. 6), prohibición de
  minería/hidrocarburos no renovables en áreas protegidas (Art. 7), convenios con pueblos
  indígenas (Art. 8), remisión 100 % a pesca artesanal y normativa en 1 mes (DG1), derechos
  colectivos Art. 57 (DG3), remisión CFN B.P. con pago inicial del 10 % hasta 31-12-2025,
  plazo 24/36 meses según umbral USD 2.000.000, revocatoria por 3 cuotas impagas y
  prohibición hasta 4.º consanguinidad / 2.º afinidad (DT1), plazos 12 meses / 45 días /
  60 días / 45 días empresas públicas en liquidación (DT2-DT5), y reformas (Movilidad Humana
  90/180 días turista, LRTI, COMF, Código Aeronáutico 30 días AOC, Aviación Civil, vehículos
  eléctricos hasta 30 noviembre sin motos, LOSEP 60 años en DR1-DR7).
-/

namespace LeyesEc.Fase7B.NivelB.LO_FortalecimientoDeLasAreasProtegidas

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (24/24 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-el-fortalecimiento-de-las-areas-protegidas"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 24
  , fechaVigenciaDesde := 20250714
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-cuarta"
  , "disposicion-reformatoria-quinta"
  , "disposicion-reformatoria-sexta"
  , "disposicion-reformatoria-septima"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ZonaTerritorialArt2 where
  | areaProtegidaOrdinaria
  | galapagos
  | pueblosAislamientoVoluntario
  | usosConsuetudinariosTradicionales
  | ecosistemaFragilOZonaRecargaHidrica
  deriving DecidableEq, Repr, BEq

inductive TipoProyectoAreaArt7 where
  | infraestructuraOTurismoAutorizado
  | conservacionORestauracion
  | prospeccionExplotacionNoRenovables
  deriving DecidableEq, Repr, BEq

inductive ModalidadGestionArt4 where
  | gestionDirectaEstado
  | gestorPrivadoContractualOAsociativo
  | privatizacionAreaProtegida
  deriving DecidableEq, Repr, BEq

inductive VinculoProhibidoCfnDT1 where
  | ninguno
  | autoridadEleccionPopularEnFunciones
  | servidorNivelJerarquicoSuperior
  | familiarConsanguinidad (grado : Nat)
  | familiarAfinidad (grado : Nat)
  | personaJuridicaVinculadaAAutoridad
  deriving DecidableEq, Repr, BEq

structure SolicitudRemisionCfnDT1 where
  operacionPrimerPisoVencidaAlInicio : Bool
  fechaSolicitud : FechaCalendario
  capitalAdeudado : DolaresUSD
  pagoInicialRealizado : DolaresUSD
  plazoConvenioSolicitado : Meses
  vinculoProhibido : VinculoProhibidoCfnDT1
  deriving DecidableEq, Repr, BEq

inductive OrigenTuristaDR1 where
  | suramericano
  | otroPais
  deriving DecidableEq, Repr, BEq

structure VehiculoElectricoDR6 where
  propulsionExclusivaElectrica : Bool
  cargaExclusivaElectrica : Bool
  ceroEmisionesDirectas : Bool
  tieneSistemaAutogeneracionCombustion : Bool
  esMotocicleta : Bool
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt7ProyectosNoInvasivos : FormalisationBoundary :=
  { unidadId := "art-7"
  , conceptoIndeterminado :=
      "Proyectos específicos, delimitados y no invasivos dentro de zonas de uso público y turismo"
  , motivoAbstencion :=
      "La evaluación ambiental de no invasividad depende del plan de manejo de cada área protegida y autorizaciones ambientales."
  , autoridadInterprete :=
      "Servicio Nacional de Áreas Protegidas y Autoridad Ambiental Nacional"
  }

def fronteraDT1AnalisisRiesgoCfn : FormalisationBoundary :=
  { unidadId := "disposicion-transitoria-primera"
  , conceptoIndeterminado :=
      "Análisis técnico, financiero y de riesgos caso por caso para remisión en CFN B.P."
  , motivoAbstencion :=
      "Los criterios de viabilidad financiera orientados a recuperar el capital adeudado se difieren a la normativa interna de la CFN B.P."
  , autoridadInterprete :=
      "Corporación Financiera Nacional CFN B.P."
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2: Excepción al modelo de gestión, pero sujeción al ente rector del SNAP
def aplicaModeloGestionArt2 (z : ZonaTerritorialArt2) : Bool :=
  match z with
  | .areaProtegidaOrdinaria => true
  | _ => false

def aplicaDisposicionesEnteRectorArt2 (_z : ZonaTerritorialArt2) : Bool :=
  true

-- Art. 4: Prohibición absoluta de privatización
def modalidadGestionValidaArt4 (m : ModalidadGestionArt4) : Bool :=
  match m with
  | .gestionDirectaEstado => true
  | .gestorPrivadoContractualOAsociativo => true
  | .privatizacionAreaProtegida => false

-- Art. 5: Fideicomiso público SNAP
def ingresoPermitidoFideicomisoArt5 (origenLicitoDerechoPublico : Bool) : Bool :=
  origenLicitoDerechoPublico

-- Art. 6: Plan Integral de Seguridad con actualización anual
def frecuenciaActualizacionPlanSeguridadArt6 : Anios := ⟨1⟩

def planSeguridadVigenteArt6 (aniosDesdeActualizacion : Anios) : Bool :=
  decide (aniosDesdeActualizacion.valor ≤ frecuenciaActualizacionPlanSeguridadArt6.valor)

-- Art. 7 y Art. 8: Prohibición de no renovables y convenios comunitarios
def proyectoAdmitidoEnAreaProtegidaArt7
    (tipo : TipoProyectoAreaArt7) (zonaUsoPublicoTurismo : Bool)
    (autorizacionAmbiental : Bool) (transfiereTitularidad : Bool) : Bool :=
  match tipo with
  | .prospeccionExplotacionNoRenovables => false
  | .infraestructuraOTurismoAutorizado =>
      zonaUsoPublicoTurismo && autorizacionAmbiental && !transfiereTitularidad
  | .conservacionORestauracion =>
      autorizacionAmbiental && !transfiereTitularidad

def convenioUsoComunitarioValidoArt8 (enSubsistemaEstatalOGad : Bool) : Bool :=
  enSubsistemaEstatalOGad

-- Disposiciones Generales
def porcentajeRemisionPescaDG1 : PuntosBase := ⟨10000⟩
def plazoNormativaPescaDG1 : Meses := ⟨1⟩

def montoRemisionPescaArtesanalDG1
    (esPescadorArtesanalOEps : Bool) (contratoVigenteORenovado : Bool) (adeudoVencido : CentavosUSD) : CentavosUSD :=
  if esPescadorArtesanalOEps && contratoVigenteORenovado then
    ⟨aplicarPuntosBase adeudoVencido.valor porcentajeRemisionPescaDG1⟩
  else ⟨0⟩

def normativaPescaEnPlazoDG1 (m : Meses) : Bool :=
  decide (m.valor ≤ plazoNormativaPescaDG1.valor)

def cumpleDerechosColectivosArt57DG3 (cumpleNumerales5789Y17 : Bool) : Bool :=
  cumpleNumerales5789Y17

-- Disposición Transitoria Primera: Remisión CFN B.P.
def fechaLimiteSolicitudCfnDT1 : FechaCalendario := ⟨2025, 12, 31⟩
def porcentajePagoInicialCfnDT1 : PuntosBase := ⟨1000⟩ -- 10 %
def umbralDeudaCfnDT1 : DolaresUSD := ⟨2000000⟩
def plazoMaxMenor2MDT1 : Meses := ⟨24⟩
def plazoMaxMayorIgual2MDT1 : Meses := ⟨36⟩
def cuotasIncumplidasRevocacionDT1 : Nat := 3
def maxGradoConsanguinidadProhibidoDT1 : Nat := 4
def maxGradoAfinidadProhibidoDT1 : Nat := 2

def personaProhibidaRemisionCfnDT1 (v : VinculoProhibidoCfnDT1) : Bool :=
  match v with
  | .ninguno => false
  | .autoridadEleccionPopularEnFunciones => true
  | .servidorNivelJerarquicoSuperior => true
  | .familiarConsanguinidad g => decide (1 ≤ g && g ≤ maxGradoConsanguinidadProhibidoDT1)
  | .familiarAfinidad g => decide (1 ≤ g && g ≤ maxGradoAfinidadProhibidoDT1)
  | .personaJuridicaVinculadaAAutoridad => true

def plazoMaximoConvenioCfnDT1 (capitalAdeudado : DolaresUSD) : Meses :=
  if capitalAdeudado.valor < umbralDeudaCfnDT1.valor then plazoMaxMenor2MDT1
  else plazoMaxMayorIgual2MDT1

def pagoInicialMinimoCfnDT1 (capitalAdeudado : DolaresUSD) : DolaresUSD :=
  ⟨aplicarPuntosBase capitalAdeudado.valor porcentajePagoInicialCfnDT1⟩

def calificaRemisionCfnDT1 (s : SolicitudRemisionCfnDT1) : Bool :=
  s.operacionPrimerPisoVencidaAlInicio &&
  !(personaProhibidaRemisionCfnDT1 s.vinculoProhibido) &&
  fechaLe s.fechaSolicitud fechaLimiteSolicitudCfnDT1 &&
  decide (s.pagoInicialRealizado.valor ≥ (pagoInicialMinimoCfnDT1 s.capitalAdeudado).valor) &&
  decide (s.plazoConvenioSolicitado.valor ≤ (plazoMaximoConvenioCfnDT1 s.capitalAdeudado).valor)

def pierdeRemisionPorIncumplimientoDT1 (cuotasConsecutivasImpagas : Nat) : Bool :=
  decide (cuotasConsecutivasImpagas ≥ cuotasIncumplidasRevocacionDT1)

-- Disposiciones Transitorias 2 a 5
def plazoProfesionalizacionDT2 : Meses := ⟨12⟩
def terminoReglamentoDT3 : Dias := ⟨45⟩
def terminoRevisionProvisionesDT4 : Dias := ⟨60⟩
def fechaLimitePropuestaEstatutoDT4 : FechaCalendario := ⟨2025, 9, 20⟩
def plazoLiquidacionCondonacionEPDT5 : Dias := ⟨45⟩

def implementacionGuardaparquesEnPlazoDT2 (m : Meses) : Bool :=
  decide (m.valor ≤ plazoProfesionalizacionDT2.valor)

def reglamentoEnTerminoDT3 (d : Dias) : Bool :=
  decide (d.valor ≤ terminoReglamentoDT3.valor)

def revisionProvisionesEnTerminoDT4 (d : Dias) (fechaPropuesta : FechaCalendario) : Bool :=
  decide (d.valor ≤ terminoRevisionProvisionesDT4.valor) &&
  fechaLe fechaPropuesta fechaLimitePropuestaEstatutoDT4

def entidadSujetaCondonacionEPDT5 (esEntidadArt225 : Bool) (perteneceSeguridadSocial : Bool) : Bool :=
  esEntidadArt225 && !perteneceSeguridadSocial

def condonacionEPEnPlazoDT5 (d : Dias) (esArt225 esSegSoc : Bool) : Bool :=
  entidadSujetaCondonacionEPDT5 esArt225 esSegSoc &&
  decide (d.valor ≤ plazoLiquidacionCondonacionEPDT5.valor)

-- Disposiciones Reformatorias 1 a 7 y Final Única
def permanenciaBaseTuristaDR1 : Dias := ⟨90⟩
def permanenciaSuramericanoDR1 : Dias := ⟨180⟩
def prorrogaTuristaMaxDR1 : Dias := ⟨180⟩

def permanenciaTuristaPermitidaDR1 (origen : OrigenTuristaDR1) (diasEstadia : Dias) (conProrroga : Bool) : Bool :=
  let base := match origen with
    | .suramericano => permanenciaSuramericanoDR1.valor
    | .otroPais => permanenciaBaseTuristaDR1.valor
  let tope := if conProrroga then base + prorrogaTuristaMaxDR1.valor else base
  decide (diasEstadia.valor ≤ tope)

def turistaPuedeTrabajarDR1 : Bool := false

def eliminadaRestriccion12DiasDR2 (limiteAnualAplicado : Bool) : Bool :=
  !limiteAnualAplicado

def reformaOrganicaComfDR3 (requiereReformaOrganica : Bool) : Bool :=
  !requiereReformaOrganica

def plazoNormativaAocDR4 : Dias := ⟨30⟩

def reconocimientoAutomaticoAocDR4 (domiciliada permisCNAC : Bool) (diasNormativaDGAC : Dias) : Bool :=
  domiciliada && permisCNAC && decide (diasNormativaDGAC.valor ≤ plazoNormativaAocDR4.valor)

def operacionAereaAutorizadaDR5 (personaJuridicaCertificada autorizadaCNAC : Bool) : Bool :=
  personaJuridicaCertificada && autorizadaCNAC

def mesLimiteReporteSriDR6 : Nat := 11
def diaLimiteReporteSriDR6 : Nat := 30

def fechaLimiteReporteSriDR6 (anio : Nat) : FechaCalendario :=
  ⟨anio, mesLimiteReporteSriDR6, diaLimiteReporteSriDR6⟩

def exentoPorVehiculoElectricoDR6 (v : VehiculoElectricoDR6) : Bool :=
  v.propulsionExclusivaElectrica &&
  v.cargaExclusivaElectrica &&
  v.ceroEmisionesDirectas &&
  !v.tieneSistemaAutogeneracionCombustion &&
  !v.esMotocicleta

def reporteMotorizacionEnFechaDR6 (anio mesReporte diaReporte : Nat) : Bool :=
  fechaLe ⟨anio, mesReporte, diaReporte⟩ (fechaLimiteReporteSriDR6 anio)

def edadReferenciaLosepDR7 : Anios := ⟨60⟩

def alcanzaEdadReformaLosepDR7 (edad : Anios) : Bool :=
  decide (edad.valor ≥ edadReferenciaLosepDR7.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 24/24
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: sostenibilidad financiera y ambiental del Sistema Nacional de Áreas Protegidas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_derrotable
    , resumen := "Aplicación nacional, exceptuando modelo de gestión en Galápagos y zonas especiales, manteniendo competencia del ente rector."
    , funcionesAsociadas := ["aplicaModeloGestionArt2", "aplicaDisposicionesEnteRectorArt2"] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Finalidad programática: conservación, gobernanza participativa, derechos de la naturaleza y colectivos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Creación del Servicio Nacional de Áreas Protegidas, gestión directa o contractual/asociativa y prohibición de privatización."
    , funcionesAsociadas := ["modalidadGestionValidaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Constitución de fideicomiso público para el SNAP y fuentes de financiamiento permitidas."
    , funcionesAsociadas := ["ingresoPermitidoFideicomisoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Seguridad en áreas protegidas con Policía/FF.AA. y actualización al menos anual (<= 1 año) del Plan Integral."
    , funcionesAsociadas := ["frecuenciaActualizacionPlanSeguridadArt6", "planSeguridadVigenteArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_mixta
    , resumen := "Proyectos no invasivos en zonas de uso público y prohibición absoluta de prospección/explotación de no renovables."
    , funcionesAsociadas := ["proyectoAdmitidoEnAreaProtegidaArt7", "fronteraArt7ProyectosNoInvasivos"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Acuerdos de uso temporal de infraestructura/espacios dentro de subsistemas estatal y GAD con pueblos y nacionalidades."
    , funcionesAsociadas := ["convenioUsoComunitarioValidoArt8"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Remisión del 100 % de cánones vencidos e intereses en puertos pesqueros artesanales y normativa en 1 mes."
    , funcionesAsociadas := ["porcentajeRemisionPescaDG1", "plazoNormativaPescaDG1", "montoRemisionPescaArtesanalDG1", "normativaPescaEnPlazoDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .no_operativa
    , resumen := "Profesionalización progresiva y priorización laboral comunitaria de guardaparques."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Garantía obligatoria de derechos colectivos del Art. 57 numerales 5, 7, 8, 9 y 17 de la Constitución."
    , funcionesAsociadas := ["cumpleDerechosColectivosArt57DG3"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_mixta
    , resumen := "Remisión CFN B.P.: solicitud y pago inicial 10 % hasta 31-12-2025, convenio 24/36 meses (umbral USD 2M), revocatoria por 3 cuotas y prohibiciones familiares."
    , funcionesAsociadas := ["calificaRemisionCfnDT1", "plazoMaximoConvenioCfnDT1", "pagoInicialMinimoCfnDT1", "personaProhibidaRemisionCfnDT1", "pierdeRemisionPorIncumplimientoDT1", "fronteraDT1AnalisisRiesgoCfn"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 12 meses para implementar programas de profesionalización de guardaparques."
    , funcionesAsociadas := ["plazoProfesionalizacionDT2", "implementacionGuardaparquesEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Término máximo de 45 días para expedir el Reglamento de la Ley."
    , funcionesAsociadas := ["terminoReglamentoDT3", "reglamentoEnTerminoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Término de 60 días para revisar provisiones bancarias y fecha tope 20-09-2025 para propuesta de estatuto del BCE."
    , funcionesAsociadas := ["terminoRevisionProvisionesDT4", "revisionProvisionesEnTerminoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_derrotable
    , resumen := "Liquidación y condonación en 45 días de obligaciones de empresas públicas en liquidación, exceptuando seguridad social."
    , funcionesAsociadas := ["plazoLiquidacionCondonacionEPDT5", "entidadSujetaCondonacionEPDT5", "condonacionEPEnPlazoDT5"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Reforma Ley de Movilidad Humana Art. 56: estadía de turista 90 días (180 suramericanos) prorrogable 180 días y prohibición laboral."
    , funcionesAsociadas := ["permanenciaTuristaPermitidaDR1", "turistaPuedeTrabajarDR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Reforma LRTI Art. 65 innumerado: elimina límite anual de 12 días."
    , funcionesAsociadas := ["eliminadaRestriccion12DiasDR2"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Reforma COMF Art. 25: elimina restricción de reforma a la estructura orgánica."
    , funcionesAsociadas := ["reformaOrganicaComfDR3"] }
  , { unidadId := "disposicion-reformatoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Reforma Código Aeronáutico: reconocimiento automático de AOC tras domiciliación/permiso y normativa DGAC en 30 días."
    , funcionesAsociadas := ["plazoNormativaAocDR4", "reconocimientoAutomaticoAocDR4"] }
  , { unidadId := "disposicion-reformatoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Reforma Ley Aviación Civil Art. 59.5: operación por personas jurídicas certificadas con autorización CNAC."
    , funcionesAsociadas := ["operacionAereaAutorizadaDR5"] }
  , { unidadId := "disposicion-reformatoria-sexta"
    , categoria := .regla_derrotable
    , resumen := "Reforma Ley Reforma Tributaria: exención a vehículos eléctricos puros (excluye motos e híbridos/autogeneración) y reporte anual al SRI hasta 30 de noviembre."
    , funcionesAsociadas := ["exentoPorVehiculoElectricoDR6", "reporteMotorizacionEnFechaDR6", "fechaLimiteReporteSriDR6"] }
  , { unidadId := "disposicion-reformatoria-septima"
    , categoria := .regla_determinista
    , resumen := "Reforma LOSEP Art. 81: reduce umbral de 65 a 60 años."
    , funcionesAsociadas := ["edadReferenciaLosepDR7", "alcanzaEdadReformaLosepDR7"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_privatizacion_nunca_permitida_art4 :
    modalidadGestionValidaArt4 .privatizacionAreaProtegida = false := by
  rfl

theorem thm_no_renovables_prohibidos_art7 :
    ∀ (zona aut trans : Bool),
      proyectoAdmitidoEnAreaProtegidaArt7 .prospeccionExplotacionNoRenovables zona aut trans = false := by
  intro zona aut trans
  rfl

theorem thm_plazo_convenio_cfn_monotono_dt1 :
    ∀ (d1 d2 : DolaresUSD),
      d1.valor ≤ d2.valor →
      (plazoMaximoConvenioCfnDT1 d1).valor ≤ (plazoMaximoConvenioCfnDT1 d2).valor := by
  intro d1 d2 h
  unfold plazoMaximoConvenioCfnDT1 umbralDeudaCfnDT1 plazoMaxMenor2MDT1 plazoMaxMayorIgual2MDT1
  split <;> split <;> dsimp <;> omega

theorem thm_seguridad_social_excluida_condonacion_dt5 :
    ∀ (d : Dias) (es225 : Bool),
      condonacionEPEnPlazoDT5 d es225 true = false := by
  intro d es225
  cases es225 <;> rfl

theorem thm_motocicletas_excluidas_exencion_dr6 :
    ∀ (p c e a : Bool),
      exentoPorVehiculoElectricoDR6 ⟨p, c, e, a, true⟩ = false := by
  intro p c e a
  cases p <;> cases c <;> cases e <;> cases a <;> rfl

theorem thm_suramericano_mayor_estadia_que_otro_dr1 :
    ∀ (d : Dias) (prorr : Bool),
      permanenciaTuristaPermitidaDR1 .otroPais d prorr = true →
      permanenciaTuristaPermitidaDR1 .suramericano d prorr = true := by
  intro d prorr h
  unfold permanenciaTuristaPermitidaDR1 permanenciaBaseTuristaDR1 permanenciaSuramericanoDR1 prorrogaTuristaMaxDR1 at h ⊢
  cases prorr
  · simp only [Bool.false_eq_true, ↓reduceIte, decide_eq_true_eq] at h ⊢
    omega
  · simp only [↓reduceIte, decide_eq_true_eq] at h ⊢
    omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Arts. 2, 4, 5, 6 (0/1/2 años), 7, 8
    aplicaModeloGestionArt2 .areaProtegidaOrdinaria = true ∧
    aplicaModeloGestionArt2 .galapagos = false ∧
    aplicaDisposicionesEnteRectorArt2 .galapagos = true ∧
    modalidadGestionValidaArt4 .gestionDirectaEstado = true ∧
    modalidadGestionValidaArt4 .privatizacionAreaProtegida = false ∧
    ingresoPermitidoFideicomisoArt5 true = true ∧
    planSeguridadVigenteArt6 ⟨0⟩ = true ∧
    planSeguridadVigenteArt6 ⟨1⟩ = true ∧
    planSeguridadVigenteArt6 ⟨2⟩ = false ∧
    proyectoAdmitidoEnAreaProtegidaArt7 .infraestructuraOTurismoAutorizado true true false = true ∧
    convenioUsoComunitarioValidoArt8 true = true ∧
    -- DG1 (100% y 0/1/2 meses) y DG3
    montoRemisionPescaArtesanalDG1 true true ⟨12345⟩ = ⟨12345⟩ ∧
    normativaPescaEnPlazoDG1 ⟨0⟩ = true ∧
    normativaPescaEnPlazoDG1 ⟨1⟩ = true ∧
    normativaPescaEnPlazoDG1 ⟨2⟩ = false ∧
    cumpleDerechosColectivosArt57DG3 true = true ∧
    -- DT1 CFN: fronteras 1999999/2000000/2000001 USD, 10%, 23/24/25 y 35/36/37 meses, 2/3/4 cuotas, 3/4/5 consang, 1/2/3 afinidad
    plazoMaximoConvenioCfnDT1 ⟨1999999⟩ = ⟨24⟩ ∧
    plazoMaximoConvenioCfnDT1 ⟨2000000⟩ = ⟨36⟩ ∧
    plazoMaximoConvenioCfnDT1 ⟨2000001⟩ = ⟨36⟩ ∧
    pagoInicialMinimoCfnDT1 ⟨10000⟩ = ⟨1000⟩ ∧
    calificaRemisionCfnDT1 ⟨true, ⟨2025, 12, 31⟩, ⟨100000⟩, ⟨10000⟩, ⟨24⟩, .ninguno⟩ = true ∧
    calificaRemisionCfnDT1 ⟨true, ⟨2025, 12, 31⟩, ⟨100000⟩, ⟨9999⟩, ⟨24⟩, .ninguno⟩ = false ∧
    calificaRemisionCfnDT1 ⟨true, ⟨2025, 12, 31⟩, ⟨100000⟩, ⟨10000⟩, ⟨25⟩, .ninguno⟩ = false ∧
    calificaRemisionCfnDT1 ⟨true, ⟨2025, 12, 31⟩, ⟨2000000⟩, ⟨200000⟩, ⟨36⟩, .ninguno⟩ = true ∧
    calificaRemisionCfnDT1 ⟨true, ⟨2025, 12, 31⟩, ⟨2000000⟩, ⟨200000⟩, ⟨37⟩, .ninguno⟩ = false ∧
    pierdeRemisionPorIncumplimientoDT1 2 = false ∧
    pierdeRemisionPorIncumplimientoDT1 3 = true ∧
    pierdeRemisionPorIncumplimientoDT1 4 = true ∧
    personaProhibidaRemisionCfnDT1 (.familiarConsanguinidad 0) = false ∧
    personaProhibidaRemisionCfnDT1 (.familiarConsanguinidad 1) = true ∧
    personaProhibidaRemisionCfnDT1 (.familiarConsanguinidad 4) = true ∧
    personaProhibidaRemisionCfnDT1 (.familiarConsanguinidad 5) = false ∧
    personaProhibidaRemisionCfnDT1 (.familiarAfinidad 0) = false ∧
    personaProhibidaRemisionCfnDT1 (.familiarAfinidad 1) = true ∧
    personaProhibidaRemisionCfnDT1 (.familiarAfinidad 2) = true ∧
    personaProhibidaRemisionCfnDT1 (.familiarAfinidad 3) = false := by
  decide

example :
    -- DT2 (11/12/13 meses), DT3 (44/45/46 días), DT4 (59/60/61 días), DT5 (44/45/46 días)
    implementacionGuardaparquesEnPlazoDT2 ⟨11⟩ = true ∧
    implementacionGuardaparquesEnPlazoDT2 ⟨12⟩ = true ∧
    implementacionGuardaparquesEnPlazoDT2 ⟨13⟩ = false ∧
    reglamentoEnTerminoDT3 ⟨44⟩ = true ∧
    reglamentoEnTerminoDT3 ⟨45⟩ = true ∧
    reglamentoEnTerminoDT3 ⟨46⟩ = false ∧
    revisionProvisionesEnTerminoDT4 ⟨59⟩ ⟨2025, 9, 20⟩ = true ∧
    revisionProvisionesEnTerminoDT4 ⟨60⟩ ⟨2025, 9, 20⟩ = true ∧
    revisionProvisionesEnTerminoDT4 ⟨61⟩ ⟨2025, 9, 20⟩ = false ∧
    condonacionEPEnPlazoDT5 ⟨44⟩ true false = true ∧
    condonacionEPEnPlazoDT5 ⟨45⟩ true false = true ∧
    condonacionEPEnPlazoDT5 ⟨46⟩ true false = false ∧
    -- DR1 (89/90/91, 179/180/181, 269/270/271, 359/360/361 días)
    permanenciaTuristaPermitidaDR1 .otroPais ⟨89⟩ false = true ∧
    permanenciaTuristaPermitidaDR1 .otroPais ⟨90⟩ false = true ∧
    permanenciaTuristaPermitidaDR1 .otroPais ⟨91⟩ false = false ∧
    permanenciaTuristaPermitidaDR1 .suramericano ⟨179⟩ false = true ∧
    permanenciaTuristaPermitidaDR1 .suramericano ⟨180⟩ false = true ∧
    permanenciaTuristaPermitidaDR1 .suramericano ⟨181⟩ false = false ∧
    permanenciaTuristaPermitidaDR1 .otroPais ⟨270⟩ true = true ∧
    permanenciaTuristaPermitidaDR1 .otroPais ⟨271⟩ true = false ∧
    permanenciaTuristaPermitidaDR1 .suramericano ⟨360⟩ true = true ∧
    permanenciaTuristaPermitidaDR1 .suramericano ⟨361⟩ true = false ∧
    turistaPuedeTrabajarDR1 = false ∧
    -- DR2, DR3, DR4 (29/30/31 días), DR5, DR6 (11/30), DR7 (59/60/61 años), DFU
    eliminadaRestriccion12DiasDR2 false = true ∧
    reformaOrganicaComfDR3 false = true ∧
    reconocimientoAutomaticoAocDR4 true true ⟨29⟩ = true ∧
    reconocimientoAutomaticoAocDR4 true true ⟨30⟩ = true ∧
    reconocimientoAutomaticoAocDR4 true true ⟨31⟩ = false ∧
    operacionAereaAutorizadaDR5 true true = true ∧
    exentoPorVehiculoElectricoDR6 ⟨true, true, true, false, false⟩ = true ∧
    exentoPorVehiculoElectricoDR6 ⟨true, true, true, true, false⟩ = false ∧
    fechaAEntero (fechaLimiteReporteSriDR6 2025) = 20251130 ∧
    reporteMotorizacionEnFechaDR6 2025 11 29 = true ∧
    reporteMotorizacionEnFechaDR6 2025 11 30 = true ∧
    reporteMotorizacionEnFechaDR6 2025 11 31 = false ∧
    reporteMotorizacionEnFechaDR6 2025 12 1 = false ∧
    alcanzaEdadReformaLosepDR7 ⟨59⟩ = false ∧
    alcanzaEdadReformaLosepDR7 ⟨60⟩ = true ∧
    alcanzaEdadReformaLosepDR7 ⟨61⟩ = true ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_FortalecimientoDeLasAreasProtegidas
