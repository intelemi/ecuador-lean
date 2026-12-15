import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_ReactivacionEconomicaDeLasProvinciasDe

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para la Reactivación Económica de las Provincias de Esmeraldas y Manabí**
(R.O. 549, Tercer Suplemento, 30-09-2021; 18/18 unidades).
-/

namespace LeyesEc.Fase7B.NivelB.LO_ReactivacionEconomicaDeLasProvinciasDe

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (18/18 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-la-reactivacion-economica-de-las-provincias-de"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 18
  , fechaVigenciaDesde := 20210930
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ProvinciaBeneficiaria where
  | esmeraldas
  | manabi
  | otraProvincia (calamidadODesastreNatural : Bool)
  deriving DecidableEq, Repr, BEq

inductive MateriaCapacitacionArt2 where
  | propiedadIntelectualMipyme
  | comercioExteriorExportaciones
  | produccionAgricolaPesquera
  | serviciosTuristicosMipyme
  | derechosLaboralesYSeguridadOcupacional
  | gestionEconomicaEPSNoFinanciera
  deriving DecidableEq, Repr, BEq

inductive EnteCompetenteReactivacion where
  | senadi
  | proEcuador
  | ministerioAgriculturaPesca
  | ministerioTurismo
  | ministerioTrabajo
  | seps
  | ministerioProduccion
  | ministerioTransporteObrasPublicas
  | ministerioEducacionYSuperior
  deriving DecidableEq, Repr, BEq

inductive ActorUnidadCoordinadoraArt6 where
  | presidenteRepublica
  | ministroProduccion
  | ministroAgricultura
  | ministroTurismo
  | ministroTrabajo
  | ministroEducacion
  | ministroTransporteObras
  | ministroVivienda
  | superintendenteEPS
  | secretarioPlanificaEcuador
  | gobernadoresEsmeraldasManabi
  | prefectosEsmeraldasManabi
  | alcaldesEsmeraldasManabi
  | representanteJuntasParroquiales
  | actorInvitadoPublicoPrivado
  deriving DecidableEq, Repr, BEq

inductive SujetoProductivoBeneficiario where
  | mipyme
  | productorAgricola
  | gestorTurismo
  | gestorViviendaOInmobiliario
  | organizacionEPSNoFinanciera
  | industriaExportadoraOTecnologica
  | artesanoLocal
  | otroNoElegible
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt4CondicionesPreferenciales : FormalisationBoundary :=
  { unidadId := "art-4"
  , conceptoIndeterminado :=
      "Condiciones crediticias preferenciales bajo principios de sostenibilidad, responsabilidad y transparencia"
  , motivoAbstencion :=
      "Las tasas, plazos y montos específicos de cada línea de crédito preferencial se determinan según los estados financieros y planificación aprobada de cada entidad de la Banca Pública."
  , autoridadInterprete := "Entidades de la Banca Pública y Junta de Política y Regulación Financiera"
  }

def fronteraArt7EficaciaEvaluacion : FormalisationBoundary :=
  { unidadId := "art-7"
  , conceptoIndeterminado :=
      "Determinación semestral de si las acciones y programas adoptados han sido eficaces para la reactivación"
  , motivoAbstencion :=
      "La evaluación cualitativa de eficacia económica y productiva depende de indicadores macroeconómicos y territoriales periódicos."
  , autoridadInterprete := "Unidad Coordinadora para la Reactivación de Esmeraldas y Manabí"
  }

def fronteraDG1PorcentajeMinimoContratacion : FormalisationBoundary :=
  { unidadId := "disposicion-general-primera"
  , conceptoIndeterminado :=
      "Porcentaje mínimo presupuestario anual de contratación de empresas públicas con MIPYMES y EPS locales"
  , motivoAbstencion :=
      "La Disposición General Primera remite expresamente la fijación del porcentaje mínimo al Reglamento General de aplicación de la Ley."
  , autoridadInterprete := "Presidente de la República (Reglamento General) y SERCOP"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2 y Art. 3: competencias de capacitación y asesoría por materia
def enteCapacitadorArt2 (m : MateriaCapacitacionArt2) : EnteCompetenteReactivacion :=
  match m with
  | .propiedadIntelectualMipyme => .senadi
  | .comercioExteriorExportaciones => .proEcuador
  | .produccionAgricolaPesquera => .ministerioAgriculturaPesca
  | .serviciosTuristicosMipyme => .ministerioTurismo
  | .derechosLaboralesYSeguridadOcupacional => .ministerioTrabajo
  | .gestionEconomicaEPSNoFinanciera => .seps

def obligadoAsesoriaYCanalElectronicoArt3 (e : EnteCompetenteReactivacion) : Bool :=
  match e with
  | .ministerioEducacionYSuperior => false
  | _ => true

-- Art. 4: elegibilidad para programas de crédito preferencial en Banca Pública
def sujetoElegibleCreditoPreferencialArt4
    (s : SujetoProductivoBeneficiario) (enProvinciaBeneficiaria : Bool) : Bool :=
  enProvinciaBeneficiaria &&
  (match s with
   | .otroNoElegible => false
   | _ => true)

-- Art. 5 y Art. 6: Unidad Coordinadora (14 miembros con voto vs invitados)
def totalMiembrosTitularesArt6 : Nat := 14

def tieneDerechoVotoArt6 (a : ActorUnidadCoordinadoraArt6) : Bool :=
  match a with
  | .actorInvitadoPublicoPrivado => false
  | _ => true

def presideUnidadCoordinadoraArt6 (a : ActorUnidadCoordinadoraArt6) : Bool :=
  a == .presidenteRepublica

def miembrosConVotoArt6 : List ActorUnidadCoordinadoraArt6 :=
  [ .presidenteRepublica
  , .ministroProduccion
  , .ministroAgricultura
  , .ministroTurismo
  , .ministroTrabajo
  , .ministroEducacion
  , .ministroTransporteObras
  , .ministroVivienda
  , .superintendenteEPS
  , .secretarioPlanificaEcuador
  , .gobernadoresEsmeraldasManabi
  , .prefectosEsmeraldasManabi
  , .alcaldesEsmeraldasManabi
  , .representanteJuntasParroquiales
  ]

def quorumNominalCompletoArt6 (presentesConVoto : Nat) : Bool :=
  decide (presentesConVoto == totalMiembrosTitularesArt6)

-- Art. 7: periodicidad de sesiones (2 meses) y evaluación (semestral = 6 meses)
def periodicidadMaximaSesionesMesesArt7 : Meses := ⟨2⟩
def periodicidadEvaluacionMesesArt7 : Meses := ⟨6⟩

def sesionOrdinariaEnPlazoArt7 (mesesDesdeAnterior : Meses) : Bool :=
  decide (mesesDesdeAnterior.valor ≤ periodicidadMaximaSesionesMesesArt7.valor)

def evaluacionSemestralEnPlazoArt7 (mesesDesdeAnterior : Meses) : Bool :=
  decide (mesesDesdeAnterior.valor ≤ periodicidadEvaluacionMesesArt7.valor)

-- Art. 8, Art. 9, Art. 10, Art. 11 y Art. 12: fomento exportador, PI, educación e infraestructura
def prioridadFomentoArt10
    (usaTecnologiaLimpia usaConocimientoAncestral usaCondicionGeografica : Bool) : Bool :=
  usaTecnologiaLimpia || usaConocimientoAncestral || usaCondicionGeografica

def atencionExportadoraArt8y9 (tienePotencialExportador : Bool) (esProvinciaObjetivo : Bool) : Bool :=
  tienePotencialExportador && esProvinciaObjetivo

def coordinaEducacionPrioritariaArt11 (propuestaConPlanificacionNacional : Bool) : Bool :=
  propuestaConPlanificacionNacional

def coordinaInfraestructuraArt12 (participaMTOPyGAD : Bool) : Bool :=
  participaMTOPyGAD

-- Disposición General Primera: contratación preferente en Esmeraldas/Manabí y excepción
def periodicidadEvaluacionPoliticasMesesDG1 : Meses := ⟨12⟩
def periodicidadInformeAsambleaMesesDG1 : Meses := ⟨6⟩

def cumpleContratacionPreferenteDG1
    (operaEnEsmeraldasOManabi : Bool)
    (cumplioPorcentajeMinimo : Bool)
    (existenProveedoresLocales : Bool)
    (reportoNovedadAUnidad : Bool) : Bool :=
  if !operaEnEsmeraldasOManabi then true
  else if existenProveedoresLocales then cumplioPorcentajeMinimo
  else reportoNovedadAUnidad

def reporteDG1EnPlazo (mesesEvaluacionAnual mesesInformeAsamblea : Meses) : Bool :=
  decide (mesesEvaluacionAnual.valor ≤ periodicidadEvaluacionPoliticasMesesDG1.valor) &&
  decide (mesesInformeAsamblea.valor ≤ periodicidadInformeAsambleaMesesDG1.valor)

-- Disposición General Segunda: extensión a otras provincias por calamidad o desastre
def puedeAcogerseALeyDG2 (p : ProvinciaBeneficiaria) : Bool :=
  match p with
  | .esmeraldas => true
  | .manabi => true
  | .otraProvincia calamidad => calamidad

-- Disposiciones Transitorias Primera, Segunda y Tercera
def plazoEvaluacionMIDUVIDT1 : Dias := ⟨90⟩
def fechaCorteTerremotoDT1 : FechaCalendario := ⟨2016, 4, 16⟩
def plazoReglamentosUnidadDT2 : Dias := ⟨90⟩
def periodicidadInformeAsambleaMesesDT3 : Meses := ⟨6⟩

def elegibleEvaluacionRemisionMIDUVIDT1
    (esEsmeraldasOManabi : Bool) (programaAntesTerremoto : FechaCalendario)
    (viviendaAfectadaTerremoto : Bool) (diasDesdePublicacion : Dias) : Bool :=
  esEsmeraldasOManabi &&
  viviendaAfectadaTerremoto &&
  fechaLt programaAntesTerremoto fechaCorteTerremotoDT1 &&
  decide (diasDesdePublicacion.valor ≤ plazoEvaluacionMIDUVIDT1.valor)

def reglamentosUnidadEnPlazoDT2 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoReglamentosUnidadDT2.valor)

def informeAsambleaDT3EnPlazo (meses : Meses) : Bool :=
  decide (meses.valor ≤ periodicidadInformeAsambleaMesesDT3.valor)

-- Disposición Final Única
def leyVigenteDesdeRO (publicadaRO : Bool) (fechaActual fechaPublicacion : FechaCalendario) : Bool :=
  publicadaRO && fechaLe fechaPublicacion fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 18/18
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: generar condiciones para reactivar el sector productivo, vivienda e infraestructura de Esmeraldas y Manabí."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Asignación sectorial de programas de capacitación (SENADI, PRO ECUADOR, MAG/MAP, Turismo, Trabajo y SEPS)."
    , funcionesAsociadas := ["enteCapacitadorArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Obligación de atender consultas, brindar asesoría jurídica y técnica y habilitar canales electrónicos."
    , funcionesAsociadas := ["obligadoAsesoriaYCanalElectronicoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Programas de crédito preferencial en Banca Pública para sujetos productivos de Esmeraldas y Manabí."
    , funcionesAsociadas := ["sujetoElegibleCreditoPreferencialArt4", "fronteraArt4CondicionesPreferenciales"] }
  , { unidadId := "art-5"
    , categoria := .definicion
    , resumen := "Creación y finalidad de la Unidad Coordinadora para la Reactivación de Esmeraldas y Manabí."
    , funcionesAsociadas := ["presideUnidadCoordinadoraArt6"] }
  , { unidadId := "art-6"
    , categoria := .definicion
    , resumen := "Integración de la Unidad Coordinadora (14 miembros titulares con voto e invitados con voz sin voto)."
    , funcionesAsociadas := ["tieneDerechoVotoArt6", "miembrosConVotoArt6", "quorumNominalCompletoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_mixta
    , resumen := "Sesiones ordinarias al menos cada 2 meses, evaluación semestral de eficacia y financiamiento de difusión."
    , funcionesAsociadas := ["sesionOrdinariaEnPlazoArt7", "evaluacionSemestralEnPlazoArt7", "fronteraArt7EficaciaEvaluacion"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Identificación de potencial exportador, mercados y tratados comerciales para asistencia técnica."
    , funcionesAsociadas := ["atencionExportadoraArt8y9"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Priorización comercial internacional y diseño de marca provincial y capacitación en marca país."
    , funcionesAsociadas := ["atencionExportadoraArt8y9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Prioridad a tecnología limpia, conocimientos ancestrales y condiciones geográficas; variedades vegetales, marcas colectivas y denominaciones de origen."
    , funcionesAsociadas := ["prioridadFomentoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Elaboración conjunta de propuestas educativas prioritarias con el ente rector de Educación."
    , funcionesAsociadas := ["coordinaEducacionPrioritariaArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Priorización y planificación de infraestructura pública (carreteras, puertos, aeropuertos, vivienda)."
    , funcionesAsociadas := ["coordinaInfraestructuraArt12"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_derrotable
    , resumen := "Contratación preferente por empresas públicas con MIPYMES y EPS locales, exceptuada por inexistencia de proveedores locales con reporte obligatorio; evaluación anual e informe semestral."
    , funcionesAsociadas := ["cumpleContratacionPreferenteDG1", "reporteDG1EnPlazo", "fronteraDG1PorcentajeMinimoContratacion"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_derrotable
    , resumen := "Extensión de la ley y conformación de Unidades Coordinadoras en otras provincias afectadas por calamidad pública o desastres."
    , funcionesAsociadas := ["puedeAcogerseALeyDG2"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Evaluación por MIDUVI en 90 días para beneficiarios de remisión (programas anteriores al terremoto del 16-04-2016)."
    , funcionesAsociadas := ["elegibleEvaluacionRemisionMIDUVIDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo improrrogable de 90 días para que la Unidad Coordinadora expida su reglamento."
    , funcionesAsociadas := ["reglamentosUnidadEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Informe semestral de las Unidades Coordinadoras a la Asamblea Nacional."
    , funcionesAsociadas := ["informeAsambleaDT3EnPlazo"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia desde su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_integracion_art6_tiene_14_miembros :
    miembrosConVotoArt6.length = 14 ∧
    miembrosConVotoArt6.all tieneDerechoVotoArt6 = true := by
  decide

theorem thm_dg1_excepcion_requiere_reporte_si_no_hay_locales :
    ∀ (cumplioMin reporto : Bool),
      cumpleContratacionPreferenteDG1 true cumplioMin false reporto = reporto := by
  intro cumplioMin reporto
  cases reporto <;> rfl

theorem thm_dg1_con_locales_exige_cumplimiento :
    ∀ (reporto : Bool),
      cumpleContratacionPreferenteDG1 true false true reporto = false := by
  intro reporto
  rfl

theorem thm_otras_provincias_solo_con_calamidad_dg2 :
    ∀ (calamidad : Bool),
      puedeAcogerseALeyDG2 (.otraProvincia calamidad) = calamidad := by
  intro calamidad
  rfl

theorem thm_terremoto_dt1_excluye_posteriores_16_abril_2016 :
    ∀ (f : FechaCalendario) (d : Dias),
      fechaLe fechaCorteTerremotoDT1 f = true →
      elegibleEvaluacionRemisionMIDUVIDT1 true f true d = false := by
  intro f d h
  have hLt : fechaLt f fechaCorteTerremotoDT1 = false := by
    unfold fechaLe fechaLt at *
    simp only [decide_eq_true_eq, decide_eq_false_iff_not] at h ⊢
    omega
  unfold elegibleEvaluacionRemisionMIDUVIDT1
  rw [hLt]
  simp

theorem thm_sesiones_art7_vencidas_fuera_de_plazo :
    ∀ (m : Meses),
      2 < m.valor →
      sesionOrdinariaEnPlazoArt7 m = false := by
  intro m h
  unfold sesionOrdinariaEnPlazoArt7 periodicidadMaximaSesionesMesesArt7
  simp only [decide_eq_false_iff_not]
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2, 3, 4, 6
    enteCapacitadorArt2 .propiedadIntelectualMipyme = .senadi ∧
    obligadoAsesoriaYCanalElectronicoArt3 .seps = true ∧
    obligadoAsesoriaYCanalElectronicoArt3 .ministerioEducacionYSuperior = false ∧
    sujetoElegibleCreditoPreferencialArt4 .mipyme true = true ∧
    sujetoElegibleCreditoPreferencialArt4 .otroNoElegible true = false ∧
    tieneDerechoVotoArt6 .presidenteRepublica = true ∧
    tieneDerechoVotoArt6 .actorInvitadoPublicoPrivado = false ∧
    presideUnidadCoordinadoraArt6 .presidenteRepublica = true ∧
    quorumNominalCompletoArt6 13 = false ∧
    quorumNominalCompletoArt6 14 = true ∧
    quorumNominalCompletoArt6 15 = false ∧
    -- Art. 7: fronteras 1/2/3 meses (sesiones) y 5/6/7 meses (evaluación)
    sesionOrdinariaEnPlazoArt7 ⟨1⟩ = true ∧
    sesionOrdinariaEnPlazoArt7 ⟨2⟩ = true ∧
    sesionOrdinariaEnPlazoArt7 ⟨3⟩ = false ∧
    evaluacionSemestralEnPlazoArt7 ⟨5⟩ = true ∧
    evaluacionSemestralEnPlazoArt7 ⟨6⟩ = true ∧
    evaluacionSemestralEnPlazoArt7 ⟨7⟩ = false ∧
    -- Art. 8-12
    atencionExportadoraArt8y9 true true = true ∧
    prioridadFomentoArt10 true false false = true ∧
    coordinaEducacionPrioritariaArt11 true = true ∧
    coordinaInfraestructuraArt12 true = true := by
  decide

example :
    -- DG1: fronteras 11/12/13 meses y 5/6/7 meses
    cumpleContratacionPreferenteDG1 true true true false = true ∧
    cumpleContratacionPreferenteDG1 true false false true = true ∧
    cumpleContratacionPreferenteDG1 true false true true = false ∧
    reporteDG1EnPlazo ⟨11⟩ ⟨6⟩ = true ∧
    reporteDG1EnPlazo ⟨12⟩ ⟨6⟩ = true ∧
    reporteDG1EnPlazo ⟨13⟩ ⟨6⟩ = false ∧
    reporteDG1EnPlazo ⟨12⟩ ⟨5⟩ = true ∧
    reporteDG1EnPlazo ⟨12⟩ ⟨7⟩ = false ∧
    -- DG2
    puedeAcogerseALeyDG2 .esmeraldas = true ∧
    puedeAcogerseALeyDG2 (.otraProvincia false) = false ∧
    puedeAcogerseALeyDG2 (.otraProvincia true) = true ∧
    -- DT1 (89/90/91d y fecha < 2016-04-16), DT2 (89/90/91d), DT3 (5/6/7m), DFU
    elegibleEvaluacionRemisionMIDUVIDT1 true ⟨2016, 4, 15⟩ true ⟨89⟩ = true ∧
    elegibleEvaluacionRemisionMIDUVIDT1 true ⟨2016, 4, 15⟩ true ⟨90⟩ = true ∧
    elegibleEvaluacionRemisionMIDUVIDT1 true ⟨2016, 4, 15⟩ true ⟨91⟩ = false ∧
    elegibleEvaluacionRemisionMIDUVIDT1 true ⟨2016, 4, 16⟩ true ⟨90⟩ = false ∧
    reglamentosUnidadEnPlazoDT2 ⟨89⟩ = true ∧
    reglamentosUnidadEnPlazoDT2 ⟨90⟩ = true ∧
    reglamentosUnidadEnPlazoDT2 ⟨91⟩ = false ∧
    informeAsambleaDT3EnPlazo ⟨5⟩ = true ∧
    informeAsambleaDT3EnPlazo ⟨6⟩ = true ∧
    informeAsambleaDT3EnPlazo ⟨7⟩ = false ∧
    leyVigenteDesdeRO true ⟨2021, 9, 30⟩ ⟨2021, 9, 30⟩ = true ∧
    leyVigenteDesdeRO true ⟨2021, 9, 29⟩ ⟨2021, 9, 30⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_ReactivacionEconomicaDeLasProvinciasDe
