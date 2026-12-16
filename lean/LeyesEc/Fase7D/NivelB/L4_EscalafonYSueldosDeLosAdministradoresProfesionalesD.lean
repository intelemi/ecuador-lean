import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_EscalafonYSueldosDeLosAdministradoresProfesionalesD

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa)
de la **Ley de Escalafón y Sueldos de los Administradores Profesionales del Ecuador**
(R.O. No. 381, 10 de agosto de 1998; 15/15 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 4 exige voto favorable de al menos `2` de `3` miembros de la Comisión Nacional de Escalafón.
  - Art. 5 lit. g) exige docencia universitaria en el área de administración "por más de un año" (`> 1`).
  - Art. 8 fija sueldo básico de primera categoría en `12` SMVG al 1 de enero de cada año y adición
    del `12 %` (`1200` bps) por cada categoría superior respecto de la inmediata anterior.
  - Disposición Transitoria Primera fija entrada en vigencia de los beneficios el `1999-01-01`.
  - Disposición Transitoria Segunda fija `30` días para constituir la Comisión, `5` días hábiles para
    convocatoria presidencial y `30` días posteriores a la conformación para la primera calificación.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_EscalafonYSueldosDeLosAdministradoresProfesionalesD

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (15/15 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-escalafon-y-sueldos-de-los-administradores-profesionales-d"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 15
  , fechaVigenciaDesde := 19980810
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
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive SectorServicioArt2 where
  | publico
  | privado
  deriving DecidableEq, Repr, BEq

inductive MiembroComisionAdminArt4 where
  | secretarioGeneralAdminPublica
  | delegadoSenda
  | delegadoFedap
  deriving DecidableEq, Repr, BEq

inductive FactorPuntuacionAdminArt5 where
  | titulosAcademicos
  | experienciaProfesional
  | direccionOAsesoriaPorConcurso
  | aportacionesProyectosAdmin
  | publicacionObrasAdmin
  | cursosCapacitacion
  | docenciaUniversitariaAdmin
  | dignidadesClasistas
  deriving DecidableEq, Repr, BEq

inductive VinculacionPublicaArt13 where
  | nombramiento
  | contratoIndefinido
  | contratoTemporal
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt3NumeroCategorias : FormalisationBoundary :=
  { unidadId := "art-3"
  , conceptoIndeterminado := "Número de categorías del Escalafón determinado por la Comisión Nacional previo estudios técnicos"
  , motivoAbstencion := "La cantidad de categorías depende de estudios técnicos propios de la Comisión Nacional de Escalafón."
  , autoridadInterprete := "Comisión Nacional de Escalafón de los Administradores Profesionales"
  }

def fronteraArt5Ponderacion : FormalisationBoundary :=
  { unidadId := "art-5"
  , conceptoIndeterminado := "Ponderación reglamentaria de los ocho factores de calificación"
  , motivoAbstencion := "Los puntajes y procedimientos de ubicación constan en el Reglamento."
  , autoridadInterprete := "Reglamento de la Ley y Comisión Nacional de Escalafón"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa
-- ============================================================================

def aplicaLeyAdminArt2 (amparadoArt1LeyAdmin : Bool) (_sector : SectorServicioArt2) : Bool :=
  amparadoArt1LeyAdmin

def categoriaAdminValidaArt3 (categoria totalCategorias : Nat) : Bool :=
  decide (1 ≤ categoria && categoria ≤ totalCategorias)

def votosMinimosComisionAdminArt4 : Nat := 2

def presideComisionAdminArt4 (m : MiembroComisionAdminArt4) : Bool :=
  match m with
  | .secretarioGeneralAdminPublica => true
  | _ => false

def resolucionComisionAdminValidaArt4 (votosFavorables : Nat) : Bool :=
  decide (votosFavorables ≥ votosMinimosComisionAdminArt4)

def umbralDocenciaExclusivoArt5 : Anios := ⟨1⟩

def factorAdminCalificableArt5
    (f : FactorPuntuacionAdminArt5) (aniosDocencia : Anios) (respaldado : Bool) : Bool :=
  match f with
  | .docenciaUniversitariaAdmin =>
    respaldado && decide (aniosDocencia.valor > umbralDocenciaExclusivoArt5.valor)
  | _ => respaldado

def procedePromocionAdminArt6 (cumpleRequisitosReglamento : Bool) : Bool :=
  cumpleRequisitosReglamento

def remuneracionAdminArt7
    (sueldoBasico asignacionesComplementarias : CentavosUSD) : CentavosUSD :=
  ⟨sueldoBasico.valor + asignacionesComplementarias.valor⟩

def smvgPrimeraCategoriaAdminArt8 : Nat := 12
def incrementoCategoriaBpsAdminArt8 : PuntosBase := ⟨1200⟩

def sueldoBasicoAdminArt8 (categoria : Nat) (smvgCentavos : CentavosUSD) : CentavosUSD :=
  match categoria with
  | 0 => ⟨0⟩
  | 1 => ⟨smvgPrimeraCategoriaAdminArt8 * smvgCentavos.valor⟩
  | n + 1 =>
    let previo := sueldoBasicoAdminArt8 n smvgCentavos
    ⟨previo.valor + aplicarPuntosBase previo.valor incrementoCategoriaBpsAdminArt8⟩

def requiereConcursoAdminArt9 (enSectorPublico libreNombramientoYRemocion : Bool) : Bool :=
  enSectorPublico && !libreNombramientoYRemocion

def tribunalConcursoAdminValidoArt10
    (autoridadNominadora adminSenda adminColegio : Bool) : Bool :=
  autoridadNominadora && adminSenda && adminColegio

def fechaInicioRemuneracionAdminArt11 (anioCalificacion : Nat) : FechaCalendario :=
  ⟨anioCalificacion + 1, 1, 1⟩

def tituloAcreditadoAdminArt12 (tituloNacionalOReconocido : Bool) : Bool :=
  tituloNacionalOReconocido

def estabilidadAdminPublicoArt13 (enSectorPublico : Bool) (v : VinculacionPublicaArt13) : Bool :=
  enSectorPublico &&
  (match v with
   | .nombramiento => true
   | .contratoIndefinido => true
   | .contratoTemporal => false)

def fechaVigenciaBeneficiosDT1 : FechaCalendario := ⟨1999, 1, 1⟩

def beneficiosVigentesDT1 (fechaActual : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaBeneficiosDT1 fechaActual

def diasConstitucionComisionDT2 : Dias := ⟨30⟩
def diasConvocatoriaPresidenteDT2 : Dias := ⟨5⟩
def diasPrimeraCalificacionDT2 : Dias := ⟨30⟩

def plazosComisionYCalificacionDT2
    (diasConstitucion diasConvocatoria diasPrimeraCalificacion : Dias) : Bool :=
  decide (diasConstitucion.valor ≤ diasConstitucionComisionDT2.valor) &&
  decide (diasConvocatoria.valor ≤ diasConvocatoriaPresidenteDT2.valor) &&
  decide (diasPrimeraCalificacion.valor ≤ diasPrimeraCalificacionDT2.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 15/15
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Establecimiento y finalidad declarativa del Sistema de Escalafón para Administradores Profesionales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito subjetivo en el sector público o privado para amparados en el Art. 1 de la Ley profesional."
    , funcionesAsociadas := ["aplicaLeyAdminArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Reconocimiento escalafonario y determinación del número de categorías por la Comisión Nacional."
    , funcionesAsociadas := ["categoriaAdminValidaArt3", "fronteraArt3NumeroCategorias"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Integración de la Comisión Nacional de Escalafón y quórum de al menos 2 votos favorables."
    , funcionesAsociadas := ["presideComisionAdminArt4", "resolucionComisionAdminValidaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_mixta
    , resumen := "Ocho factores de puntuación escalafonaria, exigiendo docencia universitaria por más de 1 año."
    , funcionesAsociadas := ["factorAdminCalificableArt5", "fronteraArt5Ponderacion"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Derecho a calificación para promoción a categorías superiores conforme al Reglamento."
    , funcionesAsociadas := ["procedePromocionAdminArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Derecho a percibir sueldo básico profesional más asignaciones complementarias y beneficios."
    , funcionesAsociadas := ["remuneracionAdminArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Sueldo básico de primera categoría en 12 SMVG más 12 % por cada categoría superior."
    , funcionesAsociadas := ["sueldoBasicoAdminArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_derrotable
    , resumen := "Provisión obligatoria por concurso de merecimiento y oposición, salvo libre nombramiento."
    , funcionesAsociadas := ["requiereConcursoAdminArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Tribunal de concurso integrado por autoridad nominadora, administrador de SENDA y delegado gremial."
    , funcionesAsociadas := ["tribunalConcursoAdminValidoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Inicio del derecho remuneratorio el 1 de enero del año posterior a la calificación."
    , funcionesAsociadas := ["fechaInicioRemuneracionAdminArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Acreditación documental con título universitario otorgado o reconocido en el Ecuador."
    , funcionesAsociadas := ["tituloAcreditadoAdminArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Garantía de estabilidad en el sector público con nombramiento o contrato indefinido."
    , funcionesAsociadas := ["estabilidadAdminPublicoArt13"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de los beneficios desde el 1 de enero de 1999."
    , funcionesAsociadas := ["beneficiosVigentesDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazos de 30 días para constituir Comisión, 5 días hábiles para convocatoria y 30 días para primera calificación."
    , funcionesAsociadas := ["plazosComisionYCalificacionDT2"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_docencia_requiere_mas_de_1_anio_art5 :
    ∀ (a : Anios) (r : Bool),
      a.valor ≤ 1 →
      factorAdminCalificableArt5 .docenciaUniversitariaAdmin a r = false := by
  intro a r ha
  unfold factorAdminCalificableArt5 umbralDocenciaExclusivoArt5
  have hFalse : decide (a.valor > 1) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  rw [hFalse, Bool.and_false]

theorem thm_sueldo_admin_monotono_art8 :
    ∀ (cat : Nat) (smvg : CentavosUSD),
      cat ≥ 1 →
      (sueldoBasicoAdminArt8 cat smvg).valor ≤
      (sueldoBasicoAdminArt8 (cat + 1) smvg).valor := by
  intro cat smvg hcat
  cases cat with
  | zero => omega
  | succ k =>
    cases k with
    | zero => exact Nat.le_add_right _ _
    | succ _ => exact Nat.le_add_right _ _

theorem thm_libre_nombramiento_exceptuado_art9 :
    ∀ (pub : Bool), requiereConcursoAdminArt9 pub true = false := by
  intro pub
  cases pub <;> rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    aplicaLeyAdminArt2 true .publico = true ∧
    aplicaLeyAdminArt2 false .privado = false ∧
    categoriaAdminValidaArt3 0 5 = false ∧
    categoriaAdminValidaArt3 1 5 = true ∧
    categoriaAdminValidaArt3 5 5 = true ∧
    categoriaAdminValidaArt3 6 5 = false ∧
    presideComisionAdminArt4 .secretarioGeneralAdminPublica = true ∧
    presideComisionAdminArt4 .delegadoFedap = false ∧
    resolucionComisionAdminValidaArt4 1 = false ∧
    resolucionComisionAdminValidaArt4 2 = true ∧
    resolucionComisionAdminValidaArt4 3 = true ∧
    factorAdminCalificableArt5 .docenciaUniversitariaAdmin ⟨1⟩ true = false ∧
    factorAdminCalificableArt5 .docenciaUniversitariaAdmin ⟨2⟩ true = true ∧
    factorAdminCalificableArt5 .titulosAcademicos ⟨0⟩ true = true ∧
    procedePromocionAdminArt6 true = true ∧
    remuneracionAdminArt7 ⟨1200⟩ ⟨300⟩ = ⟨1500⟩ ∧
    sueldoBasicoAdminArt8 0 ⟨10000⟩ = ⟨0⟩ ∧
    sueldoBasicoAdminArt8 1 ⟨10000⟩ = ⟨120000⟩ ∧
    sueldoBasicoAdminArt8 2 ⟨10000⟩ = ⟨134400⟩ ∧
    requiereConcursoAdminArt9 true false = true ∧
    requiereConcursoAdminArt9 true true = false ∧
    tribunalConcursoAdminValidoArt10 true true true = true ∧
    fechaInicioRemuneracionAdminArt11 1998 = ⟨1999, 1, 1⟩ ∧
    tituloAcreditadoAdminArt12 true = true ∧
    estabilidadAdminPublicoArt13 true .nombramiento = true ∧
    estabilidadAdminPublicoArt13 true .contratoTemporal = false ∧
    beneficiosVigentesDT1 ⟨1998, 12, 31⟩ = false ∧
    beneficiosVigentesDT1 ⟨1999, 1, 1⟩ = true ∧
    plazosComisionYCalificacionDT2 ⟨29⟩ ⟨5⟩ ⟨30⟩ = true ∧
    plazosComisionYCalificacionDT2 ⟨30⟩ ⟨5⟩ ⟨30⟩ = true ∧
    plazosComisionYCalificacionDT2 ⟨31⟩ ⟨5⟩ ⟨30⟩ = false ∧
    plazosComisionYCalificacionDT2 ⟨30⟩ ⟨4⟩ ⟨30⟩ = true ∧
    plazosComisionYCalificacionDT2 ⟨30⟩ ⟨6⟩ ⟨30⟩ = false ∧
    plazosComisionYCalificacionDT2 ⟨30⟩ ⟨5⟩ ⟨29⟩ = true ∧
    plazosComisionYCalificacionDT2 ⟨30⟩ ⟨5⟩ ⟨31⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_EscalafonYSueldosDeLosAdministradoresProfesionalesD
