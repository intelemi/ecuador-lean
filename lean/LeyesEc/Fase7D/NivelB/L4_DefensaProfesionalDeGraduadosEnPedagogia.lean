import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_DefensaProfesionalDeGraduadosEnPedagogia

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley de Defensa Profesional de Graduados en Pedagogía**
(R.O. S. 356, 06 de noviembre de 1961; 8/8 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_DefensaProfesionalDeGraduadosEnPedagogia

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (8/8 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-defensa-profesional-de-graduados-en-pedagogia"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 8
  , fechaVigenciaDesde := 19611106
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
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TituloPedagogiaArt1 where
  | profesorSecundariaFacultadPedagogia
  | doctorEspecializacionPedagogia
  deriving DecidableEq, Repr, BEq

inductive TituloDocenciaSecundariaArt3 where
  | profesorSegundaEducacion
  | doctorOLicenciadoCienciasEducacion
  | otroTituloUniversitarioNacionalOExtranjero
  | maestroSegundaEducacionExtranjeroInscrito
  | sinTituloNiInscripcion
  deriving DecidableEq, Repr, BEq

inductive PerfilCatedraPsicologiaArt6 where
  | graduadoEscuelaPsicologia
  | egresadoEscuelaPsicologia
  | notoriaPreparacionCientifica
  | otroSinPreparacion
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt4BuenCredito : FormalisationBoundary :=
  { unidadId := "art-4"
  , conceptoIndeterminado :=
      "Ejercicio de la docencia con buen crédito durante ocho años para suplir falta de profesores titulados"
  , motivoAbstencion :=
      "La calificación de buen crédito profesional requiere valoración administrativa de antecedentes docentes."
  , autoridadInterprete :=
      "Ministerio de Educación"
  }

def fronteraArt6NotoriaPreparacion : FormalisationBoundary :=
  { unidadId := "art-6"
  , conceptoIndeterminado :=
      "Notoria preparación científica en psicología cuando falten graduados o egresados de Escuelas de Psicología"
  , motivoAbstencion :=
      "La acreditación subsidiaria de notoria preparación científica requiere evaluación académica del ministerio o autoridad educativa."
  , autoridadInterprete :=
      "Ministerio de Educación y autoridades de colegios secundarios oficiales"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa
-- ============================================================================

def categoriaInicialSextaArt1 : Nat := 6
def categoriaInicialSeptimaArt1 : Nat := 7
def categoriaMaximaAscensoArt2 : Nat := 10

def categoriaInicialEscalafonArt1 (t : TituloPedagogiaArt1) : Nat :=
  match t with
  | .profesorSecundariaFacultadPedagogia => categoriaInicialSextaArt1
  | .doctorEspecializacionPedagogia => categoriaInicialSeptimaArt1

def ascensoEscalafonValidoArt2 (categoriaActual categoriaDestino : Nat)
    (cumpleReglamentoEscalafon : Bool) : Bool :=
  cumpleReglamentoEscalafon &&
  decide (categoriaActual ≤ categoriaDestino) &&
  decide (categoriaDestino ≤ categoriaMaximaAscensoArt2)

def habilitadoDocenciaSecundariaArt3 (t : TituloDocenciaSecundariaArt3) : Bool :=
  match t with
  | .sinTituloNiInscripcion => false
  | _ => true

def aniosMinimosSupletoriosArt4 : Anios := ⟨8⟩

def puedeEjercerOLlenarVacanteArt4
    (enEjercicioAl21Dic1960 : Bool) (cumpleArt3 existenProfesoresArt3 : Bool)
    (esBachillerONormalistaUrbano : Bool) (aniosDocenciaConBuenCredito : Anios) : Bool :=
  enEjercicioAl21Dic1960 ||
  cumpleArt3 ||
  (!existenProfesoresArt3 && esBachillerONormalistaUrbano &&
    decide (aniosDocenciaConBuenCredito.valor ≥ aniosMinimosSupletoriosArt4.valor))

def bpsCuotaMinimaColegioParticularArt5 : PuntosBase := ⟨2000⟩

def cumpleCuotaProfesoresParticularArt5 (profesoresArts3y4 totalProfesores : Nat) : Bool :=
  totalProfesores > 0 &&
  decide (profesoresArts3y4 * 10000 ≥ totalProfesores * bpsCuotaMinimaColegioParticularArt5.valor)

def sujetoARemuneracionCategorialArt5 (esColegioParticular : Bool) : Bool :=
  !esColegioParticular

def habilitadoCatedraPsicologiaOficialArt6 (perfil : PerfilCatedraPsicologiaArt6)
    (existenGraduadosOEgresados : Bool) : Bool :=
  match perfil with
  | .graduadoEscuelaPsicologia => true
  | .egresadoEscuelaPsicologia => true
  | .notoriaPreparacionCientifica => !existenGraduadosOEgresados
  | .otroSinPreparacion => false

def habilitadoInvestigacionPsicologicaOficialArt6 (perfil : PerfilCatedraPsicologiaArt6) : Bool :=
  match perfil with
  | .graduadoEscuelaPsicologia => true
  | _ => false

def decretoSupremo1119ADerogadoArt7 : Bool := true

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 8/8
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Ubicación inicial en categorías sexta (graduados en Pedagogía) y séptima (Doctores en Pedagogía) del Escalafón."
    , funcionesAsociadas := ["categoriaInicialSextaArt1", "categoriaInicialSeptimaArt1", "categoriaInicialEscalafonArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ubicación inmediata por el Ministerio y ascensos posteriores hasta la décima categoría según Reglamento."
    , funcionesAsociadas := ["categoriaMaximaAscensoArt2", "ascensoEscalafonValidoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Títulos habilitantes para docencia secundaria, incluyendo extranjeros con título inscrito."
    , funcionesAsociadas := ["habilitadoDocenciaSecundariaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Estabilidad de docentes en funciones al 21-12-1960 y cobertura subsidiaria de vacantes con bachilleres o normalistas con 8 años de docencia."
    , funcionesAsociadas := ["aniosMinimosSupletoriosArt4", "puedeEjercerOLlenarVacanteArt4", "fronteraArt4BuenCredito"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Obligación de colegios particulares de completar al menos el 20 % de profesorado de Arts. 3 y 4, sin obligación de remuneración categorial."
    , funcionesAsociadas := ["bpsCuotaMinimaColegioParticularArt5", "cumpleCuotaProfesoresParticularArt5", "sujetoARemuneracionCategorialArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_mixta
    , resumen := "Exclusividad de graduados/egresados de Psicología para cátedra secundaria oficial (subsidiariamente notoria preparación) y exclusividad de graduados para investigaciones."
    , funcionesAsociadas := ["habilitadoCatedraPsicologiaOficialArt6", "habilitadoInvestigacionPsicologicaOficialArt6", "fronteraArt6NotoriaPreparacion"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Derogatoria del Decreto Supremo No. 1119-A de 19 de junio de 1946."
    , funcionesAsociadas := ["decretoSupremo1119ADerogadoArt7"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Publicación de la Codificación en el Registro Oficial conforme al Art. 137 de la Ley de Régimen Administrativo."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_colegios_particulares_exentos_remuneracion_categorial_art5 :
    sujetoARemuneracionCategorialArt5 true = false := by
  rfl

theorem thm_investigaciones_psicologicas_solo_graduados_art6 :
    ∀ (p : PerfilCatedraPsicologiaArt6),
      p ≠ .graduadoEscuelaPsicologia →
      habilitadoInvestigacionPsicologicaOficialArt6 p = false := by
  intro p hp
  cases p with
  | graduadoEscuelaPsicologia => exact False.elim (hp rfl)
  | egresadoEscuelaPsicologia => rfl
  | notoriaPreparacionCientifica => rfl
  | otroSinPreparacion => rfl

theorem thm_ascenso_no_supera_decima_categoria_art2 :
    ∀ (act dest : Nat) (reg : Bool),
      dest > 10 →
      ascensoEscalafonValidoArt2 act dest reg = false := by
  intro act dest reg hd
  unfold ascensoEscalafonValidoArt2 categoriaMaximaAscensoArt2
  cases reg <;> simp
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Categorías 6, 7 y tope 10 (9/10/11)
    categoriaInicialEscalafonArt1 .profesorSecundariaFacultadPedagogia = 6 ∧
    categoriaInicialEscalafonArt1 .doctorEspecializacionPedagogia = 7 ∧
    ascensoEscalafonValidoArt2 6 9 true = true ∧
    ascensoEscalafonValidoArt2 6 10 true = true ∧
    ascensoEscalafonValidoArt2 6 11 true = false ∧
    habilitadoDocenciaSecundariaArt3 .maestroSegundaEducacionExtranjeroInscrito = true ∧
    habilitadoDocenciaSecundariaArt3 .sinTituloNiInscripcion = false ∧
    -- Frontera exacta 8 años docencia Art. 4: 7 / 8 / 9
    puedeEjercerOLlenarVacanteArt4 false false false true ⟨7⟩ = false ∧
    puedeEjercerOLlenarVacanteArt4 false false false true ⟨8⟩ = true ∧
    puedeEjercerOLlenarVacanteArt4 false false false true ⟨9⟩ = true ∧
    -- Frontera exacta 20 % (2000 bps) sobre 10000 profesores: 1999 / 2000 / 2001
    cumpleCuotaProfesoresParticularArt5 1999 10000 = false ∧
    cumpleCuotaProfesoresParticularArt5 2000 10000 = true ∧
    cumpleCuotaProfesoresParticularArt5 2001 10000 = true ∧
    sujetoARemuneracionCategorialArt5 true = false ∧
    habilitadoCatedraPsicologiaOficialArt6 .notoriaPreparacionCientifica true = false ∧
    habilitadoCatedraPsicologiaOficialArt6 .notoriaPreparacionCientifica false = true ∧
    habilitadoInvestigacionPsicologicaOficialArt6 .graduadoEscuelaPsicologia = true ∧
    decretoSupremo1119ADerogadoArt7 = true ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_DefensaProfesionalDeGraduadosEnPedagogia
