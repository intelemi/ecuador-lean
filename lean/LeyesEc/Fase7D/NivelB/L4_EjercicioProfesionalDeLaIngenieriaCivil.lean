import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_EjercicioProfesionalDeLaIngenieriaCivil

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa)
de la **Ley de Ejercicio Profesional de la Ingeniería Civil**
(R.O. No. 590, 30 de septiembre de 1983; 15/15 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 4 sanciona la usurpación profesional con `6` a `12` meses de prisión y multa de `1` SMV.
  - Art. 9 exige `80 %` (`8000` bps) de ingenieros civiles ecuatorianos hasta el año `5` de vigencia,
    incrementando `4 %` (`400` bps) anual a partir del año `6` hasta completar `92 %` (`9200` bps).
  - Art. 10 regula la contribución del `1 por mil` (`10` bps) proporcional a la rama de Ingeniería Civil.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_EjercicioProfesionalDeLaIngenieriaCivil

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (15/15 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-ejercicio-profesional-de-la-ingenieria-civil"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 15
  , fechaVigenciaDesde := 19830930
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
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CompetenciaIngCivilArt5 where
  | estudiosAnteproyectosDisenos
  | avaluosYConstrucciones
  | planificacionSupervisionFiscalizacionAsesoria
  deriving DecidableEq, Repr, BEq

inductive LaborExtranjeroArt13 where
  | asesoria
  | supervision
  | capacitacion
  | ejecucionDirectaSinAutorizacion
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt9FaltaEspecialistasNacionales : FormalisationBoundary :=
  { unidadId := "art-9"
  , conceptoIndeterminado := "Inexistencia de ingenieros civiles nacionales especializados en el país"
  , motivoAbstencion := "La constatación técnica de disponibilidad de especialistas nacionales depende de verificación fáctica del mercado profesional."
  , autoridadInterprete := "Dirección de Empleo y Recursos Humanos / Colegio de Ingenieros Civiles"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa
-- ============================================================================

def esMiembroColegioArt2 (esIngenieroCivil expresoVoluntadEscritaContraria : Bool) : Bool :=
  esIngenieroCivil && !expresoVoluntadEscritaContraria

def esIngenieroCivilArt3 (tituloNacional tituloExteriorRevalidado : Bool) : Bool :=
  tituloNacional || tituloExteriorRevalidado

def prisionMinMesesArt4 : Meses := ⟨6⟩
def prisionMaxMesesArt4 : Meses := ⟨12⟩
def multaSmvArt4 : Nat := 1

def sancionUsurpacionEnRangoArt4 (prision : Meses) (multaSmv : Nat) : Bool :=
  decide (prisionMinMesesArt4.valor ≤ prision.valor &&
          prision.valor ≤ prisionMaxMesesArt4.valor &&
          multaSmv == multaSmvArt4)

def competenciaReservadaArt5 (esIngCivil : Bool) (_c : CompetenciaIngCivilArt5) : Bool :=
  esIngCivil

def usoDocumentoTecnicoPermitidoArt6 (consentimientoAutor adquirioDerechos : Bool) : Bool :=
  consentimientoAutor || adquirioDerechos

def documentoAptoSectorPublicoArt7
    (firmaIngenieroCivil reciboPagoContribucion : Bool) : Bool :=
  firmaIngenieroCivil && reciboPagoContribucion

def procedeComisionServiciosArt8 (enviadoBecadoExteriorPorEmpleador : Bool) : Bool :=
  enviadoBecadoExteriorPorEmpleador

def aniosUmbralCuotaBaseArt9 : Anios := ⟨5⟩
def cuotaBaseNacionalesBpsArt9 : PuntosBase := ⟨8000⟩
def incrementoAnualNacionalesBpsArt9 : PuntosBase := ⟨400⟩
def cuotaTopeNacionalesBpsArt9 : PuntosBase := ⟨9200⟩

def porcentajeMinimoNacionalesBpsArt9 (anioVigencia : Anios) : PuntosBase :=
  if anioVigencia.valor ≤ aniosUmbralCuotaBaseArt9.valor then
    cuotaBaseNacionalesBpsArt9
  else
    let extra := (anioVigencia.valor - aniosUmbralCuotaBaseArt9.valor) * incrementoAnualNacionalesBpsArt9.valor
    ⟨min (cuotaBaseNacionalesBpsArt9.valor + extra) cuotaTopeNacionalesBpsArt9.valor⟩

def cumpleCuotaNacionalArt9
    (anioVigencia : Anios) (totalIngCiviles ingEcuatorianos : Nat)
    (jefeProyectoEcuatoriano hayEspecialistasNacionales ejecutaCapacitacion : Bool) : Bool :=
  if !jefeProyectoEcuatoriano then false
  else if !hayEspecialistasNacionales then ejecutaCapacitacion
  else
    let reqBps := (porcentajeMinimoNacionalesBpsArt9 anioVigencia).valor
    decide (ingEcuatorianos * 10000 ≥ totalIngCiviles * reqBps)

def tasaContribucionBpsArt10 : PuntosBase := ⟨10⟩

def contribucionObraCivilArt10 (montoObraCivilCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase montoObraCivilCentavos.valor tasaContribucionBpsArt10⟩

def asesoriaGratuitaObligatoriaArt12 (requeridaPorEstadoInteresGeneral : Bool) : Bool :=
  requeridaPorEstadoInteresGeneral

def laborExtranjeroPermitidaArt13 (l : LaborExtranjeroArt13) (necesidadDeterminadaMinTrabajo : Bool) : Bool :=
  necesidadDeterminadaMinTrabajo &&
  (match l with
   | .ejecucionDirectaSinAutorizacion => false
   | _ => true)

def arancelVigenteValidoArt14 (presentadoPorCICE aprobadoPorMinTrabajo : Bool) : Bool :=
  presentadoPorCICE && aprobadoPorMinTrabajo

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaRO fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 15/15
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Declaración general de garantía del ejercicio de derechos profesionales de los Ingenieros Civiles."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_derrotable
    , resumen := "Naturaleza privada del CICE y colegios provinciales; afiliación derrotada por voluntad escrita en contrario."
    , funcionesAsociadas := ["esMiembroColegioArt2"] }
  , { unidadId := "art-3"
    , categoria := .definicion
    , resumen := "Definición de ingeniero civil por título nacional o extranjero revalidado/equiparado."
    , funcionesAsociadas := ["esIngenieroCivilArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Sanción por usurpación profesional: prisión de 6 meses a 1 año y multa de 1 SMV."
    , funcionesAsociadas := ["sancionUsurpacionEnRangoArt4"] }
  , { unidadId := "art-5"
    , categoria := .definicion
    , resumen := "Ámbito de competencias profesionales en estudios, proyectos, construcciones, fiscalización y avalúos."
    , funcionesAsociadas := ["competenciaReservadaArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Propiedad intelectual de documentos técnicos y exigencia de consentimiento o adquisición de derechos."
    , funcionesAsociadas := ["usoDocumentoTecnicoPermitidoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Exigencia de firma profesional, comprobante de contribución y suscripción de propuestas de licitación."
    , funcionesAsociadas := ["documentoAptoSectorPublicoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Derecho a comisión de servicios durante becas de estudio en el exterior enviadas por el empleador."
    , funcionesAsociadas := ["procedeComisionServiciosArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_mixta
    , resumen := "Jefatura ecuatoriana, cuota progresiva 80 % a 92 % de ingenieros nacionales y excepción con capacitación."
    , funcionesAsociadas := ["porcentajeMinimoNacionalesBpsArt9", "cumpleCuotaNacionalArt9", "fronteraArt9FaltaEspecialistasNacionales"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Contribución del 1 por mil proporcional a la rama de Ingeniería Civil y distribución entre colegios."
    , funcionesAsociadas := ["contribucionObraCivilArt10"] }
  , { unidadId := "art-11"
    , categoria := .no_operativa
    , resumen := "Remisión general al Reglamento y estatutos del CICE para relaciones institucionales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Deber de asesoría técnica gratuita al Estado para interés general y responsabilidad de dignatarios."
    , funcionesAsociadas := ["asesoriaGratuitaObligatoriaArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Limitación de contratados extranjeros temporales a asesoría, supervisión y capacitación según necesidad."
    , funcionesAsociadas := ["laborExtranjeroPermitidaArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Presentación de aranceles por el CICE y aprobación por el Ministerio de Trabajo."
    , funcionesAsociadas := ["arancelVigenteValidoArt14"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_cuota_nacionales_entre_80_y_92_pct_art9 :
    ∀ (a : Anios),
      8000 ≤ (porcentajeMinimoNacionalesBpsArt9 a).valor ∧
      (porcentajeMinimoNacionalesBpsArt9 a).valor ≤ 9200 := by
  intro a
  unfold porcentajeMinimoNacionalesBpsArt9 aniosUmbralCuotaBaseArt9
    cuotaBaseNacionalesBpsArt9 incrementoAnualNacionalesBpsArt9 cuotaTopeNacionalesBpsArt9
  simp only []
  split
  · constructor <;> decide
  · constructor
    · exact Nat.le_min.mpr ⟨Nat.le_add_right _ _, by decide⟩
    · exact Nat.min_le_right _ _

theorem thm_contribucion_1_por_mil_art10 :
    ∀ (m : CentavosUSD), (contribucionObraCivilArt10 m).valor = m.valor / 1000 := by
  intro m
  unfold contribucionObraCivilArt10 aplicarPuntosBase tasaContribucionBpsArt10
  dsimp only
  omega

theorem thm_sin_voluntad_contraria_es_miembro_art2 :
    esMiembroColegioArt2 true true = false ∧ esMiembroColegioArt2 true false = true := by
  decide

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    esMiembroColegioArt2 true false = true ∧
    esMiembroColegioArt2 true true = false ∧
    esIngenieroCivilArt3 true false = true ∧
    esIngenieroCivilArt3 false false = false ∧
    sancionUsurpacionEnRangoArt4 ⟨5⟩ 1 = false ∧
    sancionUsurpacionEnRangoArt4 ⟨6⟩ 1 = true ∧
    sancionUsurpacionEnRangoArt4 ⟨12⟩ 1 = true ∧
    sancionUsurpacionEnRangoArt4 ⟨13⟩ 1 = false ∧
    sancionUsurpacionEnRangoArt4 ⟨6⟩ 0 = false ∧
    sancionUsurpacionEnRangoArt4 ⟨6⟩ 2 = false ∧
    competenciaReservadaArt5 true .estudiosAnteproyectosDisenos = true ∧
    usoDocumentoTecnicoPermitidoArt6 true false = true ∧
    documentoAptoSectorPublicoArt7 true true = true ∧
    procedeComisionServiciosArt8 true = true ∧
    -- Art. 9 fronteras exactas: año 5 (80%), año 6 (84%), año 7 (88%), año 8 (92%), año 9 (92%)
    porcentajeMinimoNacionalesBpsArt9 ⟨5⟩ = ⟨8000⟩ ∧
    porcentajeMinimoNacionalesBpsArt9 ⟨6⟩ = ⟨8400⟩ ∧
    porcentajeMinimoNacionalesBpsArt9 ⟨7⟩ = ⟨8800⟩ ∧
    porcentajeMinimoNacionalesBpsArt9 ⟨8⟩ = ⟨9200⟩ ∧
    porcentajeMinimoNacionalesBpsArt9 ⟨9⟩ = ⟨9200⟩ ∧
    cumpleCuotaNacionalArt9 ⟨5⟩ 100 79 true true false = false ∧
    cumpleCuotaNacionalArt9 ⟨5⟩ 100 80 true true false = true ∧
    cumpleCuotaNacionalArt9 ⟨6⟩ 100 83 true true false = false ∧
    cumpleCuotaNacionalArt9 ⟨6⟩ 100 84 true true false = true ∧
    cumpleCuotaNacionalArt9 ⟨8⟩ 100 91 true true false = false ∧
    cumpleCuotaNacionalArt9 ⟨8⟩ 100 92 true true false = true ∧
    cumpleCuotaNacionalArt9 ⟨8⟩ 100 10 true false true = true ∧
    -- Art. 10 contribución 1 por mil (999 -> 0, 1000 -> 1, 10000 -> 10)
    contribucionObraCivilArt10 ⟨999⟩ = ⟨0⟩ ∧
    contribucionObraCivilArt10 ⟨1000⟩ = ⟨1⟩ ∧
    contribucionObraCivilArt10 ⟨10000⟩ = ⟨10⟩ ∧
    asesoriaGratuitaObligatoriaArt12 true = true ∧
    laborExtranjeroPermitidaArt13 .asesoria true = true ∧
    laborExtranjeroPermitidaArt13 .ejecucionDirectaSinAutorizacion true = false ∧
    arancelVigenteValidoArt14 true true = true ∧
    leyVigenteDesdeRO true ⟨1983, 9, 30⟩ ⟨1983, 9, 30⟩ = true ∧
    leyVigenteDesdeRO true ⟨1983, 9, 29⟩ ⟨1983, 9, 30⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_EjercicioProfesionalDeLaIngenieriaCivil
