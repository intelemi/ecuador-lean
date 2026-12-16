import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_FomentoDelLibro

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos,
sin evaluación nativa) de la **Ley de Fomento del Libro**
(R.O. 757, 26-08-1987; 23/23 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Arts. 1–5, 13–14, 16, 18, 20–22 y Disposición Final Única tienen `estado = "derogado"` en el
    corpus y se clasifican como `.no_operativa` con `funcionesAsociadas := []`.
  - Art. 12 exige objeto social principal de edición/coedición para personas jurídicas y al menos
    `2` años de dedicación para personas naturales.
  - Art. 15 otorga exoneración de Impuesto a la Renta por `10` años desde el inicio de producción
    e impresión en Ecuador para editoriales exclusivas o en coedición.
  - Art. 17 exonera importación de materia prima e insumos no producidos en el país destinados
    exclusivamente a la producción de libros.
  - Art. 19 exonera del Impuesto a la Renta los ingresos por derechos de autor y traducción de
    libros editados en el Ecuador para nacionales y extranjeros domiciliados legalmente.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_FomentoDelLibro

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (23/23 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-fomento-del-libro"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 23
  , fechaVigenciaDesde := 19870826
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
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive SolicitanteBeneficioLibroArt12 where
  | personaJuridicaObjetoPrincipalEdicion
  | personaJuridicaOtroObjetoPrincipal
  | personaNatural
  deriving DecidableEq, Repr, BEq

inductive DestinatarioRegaliasArt19 where
  | autorOTraductorEcuatoriano
  | autorOTraductorExtranjeroDomiciliado
  | extranjeroNoDomiciliado
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt10CantidadEjemplares : FormalisationBoundary :=
  { unidadId := "art-10"
  , conceptoIndeterminado := "Cantidad de ejemplares de primera edición a adquirir por el Ministerio de Educación"
  , motivoAbstencion :=
      "El número concreto de ejemplares para dotación de bibliotecas públicas depende del informe previo de la Comisión Nacional del Libro."
  , autoridadInterprete := "Comisión Nacional del Libro y Ministerio de Educación y Cultura"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def gozaTarifaPreferenteLibroArt6
    (editadoCoeditadoEImpresoEnEcuador compatibleConvenios : Bool) : Bool :=
  editadoCoeditadoEImpresoEnEcuador && compatibleConvenios

def exportacionLibroExentaArt7
    (producidoEnEcuador tieneRegistroISBN afiliadoCamaraYAsocGraficos permisoExportacion : Bool) : Bool :=
  producidoEnEcuador && tieneRegistroISBN && afiliadoCamaraYAsocGraficos && permisoExportacion

def importacionLibroExentaYEntregaInmediataArt8
    (presentaDocumentos certificadoAfiliacionCamara verificadaCarga : Bool) : Bool :=
  presentaDocumentos && certificadoAfiliacionCamara && verificadaCarga

def prohibidaIncautacionImportacionLibroArt9 (afectaLibreCirculacionOIncauta : Bool) : Bool :=
  !afectaLibreCirculacionOIncauta

def procedeAdquisicionBibliotecasArt10
    (primeraEdicionAutorEcuatoriano impresoEnEcuador informeComision destinoBibliotecasPublicas : Bool) : Bool :=
  primeraEdicionAutorEcuatoriano && impresoEnEcuador && informeComision && destinoBibliotecasPublicas

def auspicioFeriaLibroArt11 (feriaAnualOCooperacionExterior librosEditadosEnEcuador : Bool) : Bool :=
  feriaAnualOCooperacionExterior && librosEditadosEnEcuador

-- Art. 12 (al menos 2 años para persona natural)
def aniosMinimosPersonaNaturalArt12 : Anios := ⟨2⟩

def habilitadoBeneficiosLibroArt12
    (s : SolicitanteBeneficioLibroArt12) (aniosActividad : Anios) : Bool :=
  match s with
  | .personaJuridicaObjetoPrincipalEdicion => true
  | .personaJuridicaOtroObjetoPrincipal => false
  | .personaNatural => decide (aniosActividad.valor ≥ aniosMinimosPersonaNaturalArt12.valor)

-- Art. 15 (10 años de exoneración IR desde inicio producción e impresión en Ecuador)
def aniosExoneracionIRArt15 : Anios := ⟨10⟩

def exoneradoIREditorialArt15
    (finalidadExclusivaOCoedicion producidoImpresoEnEcuador : Bool) (aniosDesdeInicio : Anios) : Bool :=
  finalidadExclusivaOCoedicion && producidoImpresoEnEcuador &&
  decide (aniosDesdeInicio.valor < aniosExoneracionIRArt15.valor)

-- Art. 17
def exentaImportacionInsumosArt17
    (realizadaPorEditor producidoEnEcuador destinoExclusivoLibros : Bool) : Bool :=
  realizadaPorEditor && !producidoEnEcuador && destinoExclusivoLibros

-- Art. 19
def exentoIRRegaliasLibroArt19
    (d : DestinatarioRegaliasArt19) (libroEditadoEnEcuador : Bool) : Bool :=
  libroEditadoEnEcuador &&
  (match d with
   | .autorOTraductorEcuatoriano => true
   | .autorOTraductorExtranjeroDomiciliado => true
   | .extranjeroNoDomiciliado => false)

-- ============================================================================
-- 5. Clasificación exhaustiva 23/23
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa, resumen := "Artículo derogado.", funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .no_operativa, resumen := "Artículo derogado.", funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .no_operativa, resumen := "Artículo derogado.", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .no_operativa, resumen := "Artículo derogado.", funcionesAsociadas := [] }
  , { unidadId := "art-5", categoria := .no_operativa, resumen := "Artículo derogado.", funcionesAsociadas := [] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Tarifa postal y de transporte preferente y mínima compatible con convenios para libros producidos en Ecuador."
    , funcionesAsociadas := ["gozaTarifaPreferenteLibroArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Exención total de gravámenes en exportación de libros con ISBN y afiliación gremial."
    , funcionesAsociadas := ["exportacionLibroExentaArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Exención tributaria y de censura en importación de libros y entrega aduanera inmediata."
    , funcionesAsociadas := ["importacionLibroExentaYEntregaInmediataArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Prohibición de incautación parcial o total o restricción a libre circulación de libros importados."
    , funcionesAsociadas := ["prohibidaIncautacionImportacionLibroArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_mixta
    , resumen := "Adquisición estatal de ejemplares de primera edición de autor ecuatoriano para bibliotecas públicas estatales."
    , funcionesAsociadas := ["procedeAdquisicionBibliotecasArt10", "fronteraArt10CantidadEjemplares"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Auspicio de Feria Internacional del Libro anual y participación en ferias en el exterior."
    , funcionesAsociadas := ["auspicioFeriaLibroArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Requisitos de objeto social principal en personas jurídicas y mínimo de 2 años de actividad en personas naturales."
    , funcionesAsociadas := ["habilitadoBeneficiosLibroArt12"] }
  , { unidadId := "art-13", categoria := .no_operativa, resumen := "Artículo derogado.", funcionesAsociadas := [] }
  , { unidadId := "art-14", categoria := .no_operativa, resumen := "Artículo derogado.", funcionesAsociadas := [] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Exoneración del Impuesto a la Renta por 10 años desde inicio de producción e impresión en Ecuador."
    , funcionesAsociadas := ["exoneradoIREditorialArt15"] }
  , { unidadId := "art-16", categoria := .no_operativa, resumen := "Artículo derogado.", funcionesAsociadas := [] }
  , { unidadId := "art-17"
    , categoria := .regla_derrotable
    , resumen := "Exención de impuestos aduaneros para materia prima e insumos importados no producidos en Ecuador."
    , funcionesAsociadas := ["exentaImportacionInsumosArt17"] }
  , { unidadId := "art-18", categoria := .no_operativa, resumen := "Artículo derogado.", funcionesAsociadas := [] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Exención de Impuesto a la Renta sobre derechos de autor y traducción de libros editados en Ecuador."
    , funcionesAsociadas := ["exentoIRRegaliasLibroArt19"] }
  , { unidadId := "art-20", categoria := .no_operativa, resumen := "Artículo derogado.", funcionesAsociadas := [] }
  , { unidadId := "art-21", categoria := .no_operativa, resumen := "Artículo derogado.", funcionesAsociadas := [] }
  , { unidadId := "art-22", categoria := .no_operativa, resumen := "Artículo derogado.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica", categoria := .no_operativa, resumen := "Disposición final derogada.", funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_exoneracion_ir_editorial_acotada_10_anios_art15 :
    ∀ (ex prod : Bool) (a : Anios),
      a.valor ≥ 10 → exoneradoIREditorialArt15 ex prod a = false := by
  intro ex prod a ha
  unfold exoneradoIREditorialArt15 aniosExoneracionIRArt15
  cases ex <;> cases prod <;> simp [Nat.not_lt.mpr ha]

theorem thm_extranjero_no_domiciliado_sin_exencion_art19 :
    ∀ (editEc : Bool),
      exentoIRRegaliasLibroArt19 .extranjeroNoDomiciliado editEc = false := by
  intro editEc
  cases editEc <;> rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    gozaTarifaPreferenteLibroArt6 true true = true ∧
    exportacionLibroExentaArt7 true true true true = true ∧
    importacionLibroExentaYEntregaInmediataArt8 true true true = true ∧
    prohibidaIncautacionImportacionLibroArt9 false = true ∧
    procedeAdquisicionBibliotecasArt10 true true true true = true ∧
    auspicioFeriaLibroArt11 true true = true ∧
    -- Art. 12: fronteras 1/2/3 años
    habilitadoBeneficiosLibroArt12 .personaJuridicaObjetoPrincipalEdicion ⟨0⟩ = true ∧
    habilitadoBeneficiosLibroArt12 .personaJuridicaOtroObjetoPrincipal ⟨5⟩ = false ∧
    habilitadoBeneficiosLibroArt12 .personaNatural ⟨1⟩ = false ∧
    habilitadoBeneficiosLibroArt12 .personaNatural ⟨2⟩ = true ∧
    habilitadoBeneficiosLibroArt12 .personaNatural ⟨3⟩ = true ∧
    -- Art. 15: fronteras 9/10/11 años
    exoneradoIREditorialArt15 true true ⟨9⟩ = true ∧
    exoneradoIREditorialArt15 true true ⟨10⟩ = false ∧
    exoneradoIREditorialArt15 true true ⟨11⟩ = false ∧
    -- Art. 17 y 19
    exentaImportacionInsumosArt17 true false true = true ∧
    exentaImportacionInsumosArt17 true true true = false ∧
    exentoIRRegaliasLibroArt19 .autorOTraductorEcuatoriano true = true ∧
    exentoIRRegaliasLibroArt19 .autorOTraductorExtranjeroDomiciliado true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_FomentoDelLibro
