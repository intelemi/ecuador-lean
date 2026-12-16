import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_EscalafonYSueldosDelPeriodistaProfesional

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa)
de la **Ley de Escalafón y Sueldos del Periodista Profesional**
(R.O. No. 264, 26 de febrero de 1998; 16/16 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 4 exige voto favorable de al menos `2` de los `3` miembros de la Comisión Nacional de Escalafón.
  - Art. 5 lit. h) exige docencia universitaria en Comunicación Social no menor a `1` año ininterrumpido.
  - Art. 7 fija sueldo básico de primera categoría en `12` SMVG y adición del `12 %` (`1200` bps)
    por cada categoría superior respecto de la inmediata anterior.
  - Disposiciones Transitorias fijan `90` días para reglamento, `10` días tras el reglamento para constituir
    la Comisión y `30` días desde la publicación en el RO para la primera calificación.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_EscalafonYSueldosDelPeriodistaProfesional

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (16/16 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-escalafon-y-sueldos-del-periodista-profesional"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 16
  , fechaVigenciaDesde := 19980226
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
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive SectorEmpleoArt2 where
  | publico
  | privado
  deriving DecidableEq, Repr, BEq

inductive MiembroComisionPeriodistaArt4 where
  | delegadoSenda
  | delegadoFacultadesComunicacion
  | delegadoFederacionNacionalPeriodistas
  deriving DecidableEq, Repr, BEq

inductive ParametroCalificacionArt5 where
  | titulosAcademicos
  | experienciaProfesional
  | funcionesDireccion
  | aportesCientificosComunicacion
  | textosObrasPeriodisticas
  | cursosAvaladosUniversidad
  | dignidadesClasistas
  | docenciaUniversitariaComunicacion
  deriving DecidableEq, Repr, BEq

inductive TipoVinculacionArt12 where
  | nombramiento
  | contratoIndefinido
  | contratoTemporal
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt3CategoriasEscalafon : FormalisationBoundary :=
  { unidadId := "art-3"
  , conceptoIndeterminado := "Número de categorías escalafonarias determinado tras estudios técnicos y administrativos"
  , motivoAbstencion := "El número exacto de categorías se delega a la Comisión Nacional de Escalafón."
  , autoridadInterprete := "Comisión Nacional de Escalafón del Periodista Profesional"
  }

def fronteraArt5PuntuacionParametros : FormalisationBoundary :=
  { unidadId := "art-5"
  , conceptoIndeterminado := "Baremo cuantitativo de calificación sobre los ocho parámetros del escalafón"
  , motivoAbstencion := "Las normas y puntajes específicos de ubicación constan en el Reglamento respectivo."
  , autoridadInterprete := "Reglamento de la Ley y Comisión Nacional de Escalafón"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa
-- ============================================================================

def aplicaLeyPeriodistaArt2 (amparadoLey1975 : Bool) (_sector : SectorEmpleoArt2) : Bool :=
  amparadoLey1975

def asignacionCargoValidaArt3 (categoria totalCategorias : Nat) : Bool :=
  decide (1 ≤ categoria && categoria ≤ totalCategorias)

def votosMinimosComisionArt4 : Nat := 2

def presideComisionPeriodistaArt4 (m : MiembroComisionPeriodistaArt4) : Bool :=
  match m with
  | .delegadoSenda => true
  | _ => false

def resolucionComisionPeriodistaValidaArt4 (votosFavorables : Nat) : Bool :=
  decide (votosFavorables ≥ votosMinimosComisionArt4)

def aniosMinDocenciaPeriodismoArt5 : Anios := ⟨1⟩

def parametroCalificableArt5
    (p : ParametroCalificacionArt5) (aniosDocencia : Anios) (avalado : Bool) : Bool :=
  match p with
  | .docenciaUniversitariaComunicacion =>
    avalado && decide (aniosDocencia.valor ≥ aniosMinDocenciaPeriodismoArt5.valor)
  | _ => avalado

def procedePromocionPeriodistaArt6 (cumpleRequisitosReglamento : Bool) : Bool :=
  cumpleRequisitosReglamento

def smvgPrimeraCatPeriodistaArt7 : Nat := 12
def incrementoCategoriaBpsArt7 : PuntosBase := ⟨1200⟩

def sueldoBasicoPeriodistaArt7 (categoria : Nat) (smvgCentavos : CentavosUSD) : CentavosUSD :=
  match categoria with
  | 0 => ⟨0⟩
  | 1 => ⟨smvgPrimeraCatPeriodistaArt7 * smvgCentavos.valor⟩
  | n + 1 =>
    let previo := sueldoBasicoPeriodistaArt7 n smvgCentavos
    ⟨previo.valor + aplicarPuntosBase previo.valor incrementoCategoriaBpsArt7⟩

def remuneracionPeriodistaArt8
    (sueldoBasico asignacionesComplementarias gastosFuncionales : CentavosUSD) : CentavosUSD :=
  ⟨sueldoBasico.valor + asignacionesComplementarias.valor + gastosFuncionales.valor⟩

def fechaInicioPagoCategoriaArt8 (anioCalificacion : Nat) : FechaCalendario :=
  ⟨anioCalificacion + 1, 1, 1⟩

def requiereConcursoPeriodistaArt9 (enSectorPublico libreNombramientoYRemocion : Bool) : Bool :=
  enSectorPublico && !libreNombramientoYRemocion

def tribunalConcursoPeriodistaValidoArt10
    (autoridadEntidad periodistaSenda periodistaFederacion : Bool) : Bool :=
  autoridadEntidad && periodistaSenda && periodistaFederacion

def acreditaDerechoEscalafonArt11 (cumpleArt1LeyEjercicio cumpleReglamento : Bool) : Bool :=
  cumpleArt1LeyEjercicio && cumpleReglamento

def estabilidadPeriodistaPublicoArt12 (enSectorPublico : Bool) (v : TipoVinculacionArt12) : Bool :=
  enSectorPublico &&
  (match v with
   | .nombramiento => true
   | .contratoIndefinido => true
   | .contratoTemporal => false)

def plazoReglamentoDT1 : Dias := ⟨90⟩

def reglamentoEnPlazoDT1 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ plazoReglamentoDT1.valor)

def vigenciaSectorPublicoDT2 (publicadaEnRO asignacionPresupuestaria : Bool) : Bool :=
  publicadaEnRO && asignacionPresupuestaria

def plazoConstitucionComisionDT3 : Dias := ⟨10⟩

def comisionConstituidaEnPlazoDT3 (diasDesdeReglamento : Dias) : Bool :=
  decide (diasDesdeReglamento.valor ≤ plazoConstitucionComisionDT3.valor)

def plazoPrimeraCalificacionDT4 : Dias := ⟨30⟩

def primeraCalificacionEnPlazoDT4 (diasDesdeRO : Dias) (comunicadaAutoridades : Bool) : Bool :=
  comunicadaAutoridades && decide (diasDesdeRO.valor ≤ plazoPrimeraCalificacionDT4.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 16/16
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Establecimiento y finalidad declarativa del Sistema de Escalafón para Periodistas Profesionales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito sobre periodistas amparados en la Ley de Ejercicio Profesional (R.O. 900) en sector público o privado."
    , funcionesAsociadas := ["aplicaLeyPeriodistaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Asignación de cargos por categorías escalafonarias y determinación de su número por la Comisión."
    , funcionesAsociadas := ["asignacionCargoValidaArt3", "fronteraArt3CategoriasEscalafon"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Creación de la Comisión Nacional de Escalafón permanente y quórum de al menos 2 votos."
    , funcionesAsociadas := ["presideComisionPeriodistaArt4", "resolucionComisionPeriodistaValidaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_mixta
    , resumen := "Ocho parámetros de calificación escalafonaria, exigiendo al menos 1 año de docencia en Comunicación Social."
    , funcionesAsociadas := ["parametroCalificableArt5", "fronteraArt5PuntuacionParametros"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Derecho a calificación para promoción a categorías superiores conforme al Reglamento."
    , funcionesAsociadas := ["procedePromocionPeriodistaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Sueldo básico de primera categoría de 12 SMVG más 12 % por cada categoría superior."
    , funcionesAsociadas := ["sueldoBasicoPeriodistaArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Remuneración integral e inicio de pago el 1 de enero del año posterior a la calificación."
    , funcionesAsociadas := ["remuneracionPeriodistaArt8", "fechaInicioPagoCategoriaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_derrotable
    , resumen := "Concurso de merecimientos y oposición en vacantes públicas, salvo cargos de libre nombramiento."
    , funcionesAsociadas := ["requiereConcursoPeriodistaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Tribunal tripartito de concurso (entidad, SENDA y Federación Nacional de Periodistas)."
    , funcionesAsociadas := ["tribunalConcursoPeriodistaValidoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Acreditación de derecho según Art. 1 de la Ley de Ejercicio Profesional y Reglamento."
    , funcionesAsociadas := ["acreditaDerechoEscalafonArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Estabilidad en el sector público con nombramiento o contrato indefinido."
    , funcionesAsociadas := ["estabilidadPeriodistaPublicoArt12"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde publicación en R.O. para dictar el Reglamento."
    , funcionesAsociadas := ["reglamentoEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Vigencia en el sector público desde publicación en R.O. con asignaciones presupuestarias."
    , funcionesAsociadas := ["vigenciaSectorPublicoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Constitución de la Comisión Nacional en 10 días subsiguientes a la expedición del Reglamento."
    , funcionesAsociadas := ["comisionConstituidaEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 30 días desde publicación en R.O. para la primera calificación escalafonaria."
    , funcionesAsociadas := ["primeraCalificacionEnPlazoDT4"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_comision_periodista_min_2_votos_art4 :
    ∀ (v : Nat), v < 2 → resolucionComisionPeriodistaValidaArt4 v = false := by
  intro v hv
  unfold resolucionComisionPeriodistaValidaArt4 votosMinimosComisionArt4
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_sueldo_periodista_monotono_art7 :
    ∀ (cat : Nat) (smvg : CentavosUSD),
      cat ≥ 1 →
      (sueldoBasicoPeriodistaArt7 cat smvg).valor ≤
      (sueldoBasicoPeriodistaArt7 (cat + 1) smvg).valor := by
  intro cat smvg hcat
  cases cat with
  | zero => omega
  | succ k =>
    cases k with
    | zero => exact Nat.le_add_right _ _
    | succ _ => exact Nat.le_add_right _ _

theorem thm_libre_nombramiento_sin_concurso_art9 :
    ∀ (pub : Bool), requiereConcursoPeriodistaArt9 pub true = false := by
  intro pub
  cases pub <;> rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    aplicaLeyPeriodistaArt2 true .publico = true ∧
    aplicaLeyPeriodistaArt2 false .privado = false ∧
    asignacionCargoValidaArt3 0 4 = false ∧
    asignacionCargoValidaArt3 1 4 = true ∧
    asignacionCargoValidaArt3 4 4 = true ∧
    asignacionCargoValidaArt3 5 4 = false ∧
    presideComisionPeriodistaArt4 .delegadoSenda = true ∧
    presideComisionPeriodistaArt4 .delegadoFederacionNacionalPeriodistas = false ∧
    resolucionComisionPeriodistaValidaArt4 1 = false ∧
    resolucionComisionPeriodistaValidaArt4 2 = true ∧
    resolucionComisionPeriodistaValidaArt4 3 = true ∧
    parametroCalificableArt5 .docenciaUniversitariaComunicacion ⟨0⟩ true = false ∧
    parametroCalificableArt5 .docenciaUniversitariaComunicacion ⟨1⟩ true = true ∧
    parametroCalificableArt5 .docenciaUniversitariaComunicacion ⟨2⟩ true = true ∧
    parametroCalificableArt5 .titulosAcademicos ⟨0⟩ true = true ∧
    procedePromocionPeriodistaArt6 true = true ∧
    sueldoBasicoPeriodistaArt7 0 ⟨10000⟩ = ⟨0⟩ ∧
    sueldoBasicoPeriodistaArt7 1 ⟨10000⟩ = ⟨120000⟩ ∧
    sueldoBasicoPeriodistaArt7 2 ⟨10000⟩ = ⟨134400⟩ ∧
    remuneracionPeriodistaArt8 ⟨1200⟩ ⟨300⟩ ⟨100⟩ = ⟨1600⟩ ∧
    fechaInicioPagoCategoriaArt8 1998 = ⟨1999, 1, 1⟩ ∧
    requiereConcursoPeriodistaArt9 true false = true ∧
    requiereConcursoPeriodistaArt9 true true = false ∧
    tribunalConcursoPeriodistaValidoArt10 true true true = true ∧
    acreditaDerechoEscalafonArt11 true true = true ∧
    estabilidadPeriodistaPublicoArt12 true .nombramiento = true ∧
    estabilidadPeriodistaPublicoArt12 true .contratoTemporal = false ∧
    reglamentoEnPlazoDT1 ⟨89⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨90⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨91⟩ = false ∧
    vigenciaSectorPublicoDT2 true true = true ∧
    comisionConstituidaEnPlazoDT3 ⟨9⟩ = true ∧
    comisionConstituidaEnPlazoDT3 ⟨10⟩ = true ∧
    comisionConstituidaEnPlazoDT3 ⟨11⟩ = false ∧
    primeraCalificacionEnPlazoDT4 ⟨29⟩ true = true ∧
    primeraCalificacionEnPlazoDT4 ⟨30⟩ true = true ∧
    primeraCalificacionEnPlazoDT4 ⟨31⟩ true = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_EscalafonYSueldosDelPeriodistaProfesional
