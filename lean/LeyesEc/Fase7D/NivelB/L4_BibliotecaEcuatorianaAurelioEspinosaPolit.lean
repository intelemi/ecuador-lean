import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_BibliotecaEcuatorianaAurelioEspinosaPolit

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de la Biblioteca Ecuatoriana Aurelio Espinosa Pólit**
(R.O. S. 618, 24-01-1995; 5/5 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 5 unidades oficiales (`art-1` a `art-5`).
- Modela la declaratoria de Institución de Interés Nacional (Art. 1), el depósito legal obligatorio de 2 ejemplares
  de libros, folletos y periódicos (Art. 2), la prosecución del Diccionario Bibliográfico Ecuatoriano y boletines (Art. 3),
  el piso presupuestario anual mínimo de 1.500 salarios mínimos vitales generales desde 1995 (Art. 4)
  y la vigencia desde la publicación en el R.O. (Art. 5).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_BibliotecaEcuatorianaAurelioEspinosaPolit

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (5/5 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-la-biblioteca-ecuatoriana-aurelio-espinosa-polit"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 5
  , fechaVigenciaDesde := 19950124
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  ]

-- ============================================================================
-- 2. Tipos de dominio cultural y presupuestario
-- ============================================================================

inductive TipoPublicacionEcuatoriana where
  | libro
  | folleto
  | periodico
  | otroImpresoNoEditorial
  deriving DecidableEq, Repr, BEq

inductive ActividadEditorialBiblioteca where
  | diccionarioBibliograficoEcuatoriano
  | boletinesPeriodicosActualizacion
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Declaratoria como Institución de Interés Nacional
def esInstitucionInteresNacionalArt1 (esBibliotecaAurelioEspinosaPolit : Bool) : Bool :=
  esBibliotecaAurelioEspinosaPolit

-- Art. 2: Depósito Legal del Libro y Publicación ecuatorianos (2 ejemplares obligatorios)
def ejemplaresDepositoLegalMinimoArt2 : Nat := 2

def cumpleDepositoLegalArt2
    (esEditorNacional : Bool) (tipoPub : TipoPublicacionEcuatoriana) (ejemplaresEntregados : Nat) : Bool :=
  if !esEditorNacional then
    true
  else
    match tipoPub with
    | .otroImpresoNoEditorial => true
    | _ => decide (ejemplaresDepositoLegalMinimoArt2 ≤ ejemplaresEntregados)

-- Art. 3: Publicación del Diccionario Bibliográfico Ecuatoriano y boletines periódicos
def debeEjecutarPublicacionBibliograficaArt3
    (act : ActividadEditorialBiblioteca) (diccionarioCulminado : Bool) : Bool :=
  match act with
  | .diccionarioBibliograficoEcuatoriano => !diccionarioCulminado
  | .boletinesPeriodicosActualizacion => true

-- Art. 4: Partida en PGE a partir de 1995 no inferior a 1.500 salarios mínimos vitales generales
def anioInicioPartidaPGEArt4 : Nat := 1995
def minimoSalariosVitalesPGEArt4 : Nat := 1500

def cumpleAsignacionPresupuestariaArt4
    (anioFiscal : Nat) (partidaEnSalariosMinimosVitales : Nat) : Bool :=
  if anioFiscal < anioInicioPartidaPGEArt4 then
    true
  else
    decide (minimoSalariosVitalesPGEArt4 ≤ partidaEnSalariosMinimosVitales)

-- Art. 5: Vigencia a partir de su publicación en el Registro Oficial
def leyVigenteDesdeROArt5 (publicadaEnRO : Bool) (fechaActual fechaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRO.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 5/5
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Declaratoria de la Biblioteca Ecuatoriana Aurelio Espinosa Pólit como Institución de Interés Nacional."
    , funcionesAsociadas := ["esInstitucionInteresNacionalArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Constitución en Biblioteca Archivo del Depósito Legal y obligación de editores de entregar 2 ejemplares de libros, folletos y periódicos."
    , funcionesAsociadas := ["ejemplaresDepositoLegalMinimoArt2", "cumpleDepositoLegalArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Deber de proseguir el Diccionario Bibliográfico Ecuatoriano hasta su culminación y publicar boletines periódicos."
    , funcionesAsociadas := ["debeEjecutarPublicacionBibliograficaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Asignación anual en el Presupuesto General del Estado desde 1995 no inferior a 1.500 salarios mínimos vitales generales."
    , funcionesAsociadas := ["anioInicioPartidaPGEArt4", "minimoSalariosVitalesPGEArt4", "cumpleAsignacionPresupuestariaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeROArt5"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_deposito_legal_exige_dos_ejemplares :
    ∀ (e : Nat),
      cumpleDepositoLegalArt2 true .libro e = true ↔ 2 ≤ e := by
  intro e
  unfold cumpleDepositoLegalArt2 ejemplaresDepositoLegalMinimoArt2
  simp

theorem thm_partida_desde_1995_exige_1500_smv :
    ∀ (anio smv : Nat),
      1995 ≤ anio →
      (cumpleAsignacionPresupuestariaArt4 anio smv = true ↔ 1500 ≤ smv) := by
  intro anio smv hanio
  unfold cumpleAsignacionPresupuestariaArt4 anioInicioPartidaPGEArt4 minimoSalariosVitalesPGEArt4
  have hn : ¬(anio < 1995) := Nat.not_lt.mpr hanio
  simp [hn]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    esInstitucionInteresNacionalArt1 true = true ∧
    cumpleDepositoLegalArt2 true .libro 1 = false ∧
    cumpleDepositoLegalArt2 true .libro 2 = true ∧
    cumpleDepositoLegalArt2 true .folleto 2 = true ∧
    cumpleDepositoLegalArt2 true .periodico 3 = true ∧
    debeEjecutarPublicacionBibliograficaArt3 .diccionarioBibliograficoEcuatoriano false = true ∧
    debeEjecutarPublicacionBibliograficaArt3 .diccionarioBibliograficoEcuatoriano true = false ∧
    debeEjecutarPublicacionBibliograficaArt3 .boletinesPeriodicosActualizacion true = true ∧
    cumpleAsignacionPresupuestariaArt4 1994 0 = true ∧
    cumpleAsignacionPresupuestariaArt4 1995 1499 = false ∧
    cumpleAsignacionPresupuestariaArt4 1995 1500 = true ∧
    cumpleAsignacionPresupuestariaArt4 1996 1501 = true ∧
    leyVigenteDesdeROArt5 true ⟨9⟩ ⟨10⟩ = false ∧
    leyVigenteDesdeROArt5 true ⟨10⟩ ⟨10⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_BibliotecaEcuatorianaAurelioEspinosaPolit
