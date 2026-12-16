import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionUniversidadDeSeguridadCiudadanaYCienci

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa)
de la **Ley de Creación de la Universidad de Seguridad Ciudadana y Ciencias Policiales**
(R.O. S. No. 495, 8 de febrero de 2024; última reforma 03-10-2025; 14/14 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - `disposicion-general-cuarta` figura con `estado = "inconstitucional"` en el corpus oficial y se
    clasifica como `.no_operativa` con `funcionesAsociadas := []`.
  - Disposición General Segunda habilita participación en FOPEDEUPO a partir del `5to` año de creación.
  - Disposiciones Transitorias fijan `180` días desde promulgación para transferir bienes, `90` días
    desde designación de autoridades para aprobar estatutos y `180` días para programa de formación docente.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionUniversidadDeSeguridadCiudadanaYCienci

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (14/14 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-de-la-universidad-de-seguridad-ciudadana-y-cienci"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 14
  , fechaVigenciaDesde := 20240208
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CarreraInicialUsecipolArt4 where
  | investigacionCriminalYForense
  | gestionSeguridadCiudadana
  | inteligenciaEstrategicaYProspectiva
  | otraAmpliadaSegunLoes
  deriving DecidableEq, Repr, BEq

inductive OrigenPersonalDG3 where
  | policiaServicioActivo
  | policiaServicioPasivo
  | sociedadCivil
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def estatutoJuridicoUsecipolArt1
    (derechoPublico sinFinesLucro autonoma promotoresInteriorYPolicia : Bool) : Bool :=
  derechoPublico && sinFinesLucro && autonoma && promotoresInteriorYPolicia

def sedeAutorizadaUsecipolArt2 (enQuitoPichincha aprobadaPorCESFueraProvincia : Bool) : Bool :=
  enQuitoPichincha || aprobadaPorCESFueraProvincia

def fuenteFinanciamientoUsecipolArt3 (fuenteLoes proyectosInversion autogestion : Bool) : Bool :=
  fuenteLoes || proyectosInversion || autogestion

def carreraAutorizadaUsecipolArt4 (c : CarreraInicialUsecipolArt4) (aprobadaLoes : Bool) : Bool :=
  match c with
  | .otraAmpliadaSegunLoes => aprobadaLoes
  | _ => true

def designacionAutoridadesValidaArt5
    (competenciaComandoGeneralPolicia cumpleLoesYEstatuto : Bool) : Bool :=
  competenciaComandoGeneralPolicia && cumpleLoesYEstatuto

def adscripcionInstitutoPolicialDG1 (articuladoEnObservanciaLoes : Bool) : Bool :=
  articuladoEnObservanciaLoes

def anioInicioFopedeupoDG2 : Anios := ⟨5⟩

def habilitadaFopedeupoDG2 (aniosDesdeCreacion : Anios) : Bool :=
  decide (aniosDesdeCreacion.valor ≥ anioInicioFopedeupoDG2.valor)

def plantaDocenteValidaDG3 (_orig : OrigenPersonalDG3) (cumpleRequisitosAplicables : Bool) : Bool :=
  cumpleRequisitosAplicables

def plazoTransferenciaBienesDT1 : Dias := ⟨180⟩

def transferenciaBienesEnPlazoDT1 (diasDesdePromulgacion conformeLoes : Bool) (dias : Dias) : Bool :=
  diasDesdePromulgacion && conformeLoes && decide (dias.valor ≤ plazoTransferenciaBienesDT1.valor)

def plazoEstatutosUsecipolDT2 : Dias := ⟨90⟩

def estatutosAprobadosEnPlazoDT2 (diasDesdeDesignacionAutoridades : Dias) (tramiteAnteCES : Bool) : Bool :=
  tramiteAnteCES && decide (diasDesdeDesignacionAutoridades.valor ≤ plazoEstatutosUsecipolDT2.valor)

def asignacionPersonalPolicialDT3 (asignadoPorPoliciaNacional necesarioFuncionamiento : Bool) : Bool :=
  asignadoPorPoliciaNacional && necesarioFuncionamiento

def plazoProgramaDocenteDT4 : Dias := ⟨180⟩

def programaFormacionDocenteEnPlazoDT4 (diasDesdeDesignacion : Dias) (cumpleLoes : Bool) : Bool :=
  cumpleLoes && decide (diasDesdeDesignacion.valor ≤ plazoProgramaDocenteDT4.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaRO fechaActual

-- ============================================================================
-- 4. Clasificación exhaustiva 14/14
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación de USECIPOL como institución pública sin fines de lucro con autonomía y promotores definidos."
    , funcionesAsociadas := ["estatutoJuridicoUsecipolArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Sede matriz en Quito (Pichincha) y creación de sedes externas previa aprobación del CES."
    , funcionesAsociadas := ["sedeAutorizadaUsecipolArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Patrimonio y financiamiento conforme a la LOES, proyectos de inversión y autogestión."
    , funcionesAsociadas := ["fuenteFinanciamientoUsecipolArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Tres carreras iniciales de seguridad e inteligencia y ampliación conforme a la LOES."
    , funcionesAsociadas := ["carreraAutorizadaUsecipolArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Designación de rector y vicerrectores por el Comando General de la Policía Nacional."
    , funcionesAsociadas := ["designacionAutoridadesValidaArt5"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Adscripción académica del Instituto Superior Universitario Policía Nacional a USECIPOL."
    , funcionesAsociadas := ["adscripcionInstitutoPolicialDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Participación de USECIPOL en el FOPEDEUPO a partir del quinto año de su creación."
    , funcionesAsociadas := ["habilitadaFopedeupoDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Conformación mixta de planta docente y administrativa con personal policial y de la sociedad civil."
    , funcionesAsociadas := ["plantaDocenteValidaDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .no_operativa
    , resumen := "Disposición declarada inconstitucional sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días desde promulgación para transferir bienes y recursos por promotores."
    , funcionesAsociadas := ["transferenciaBienesEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde designación de autoridades para aprobar estatutos ante OCS y CES."
    , funcionesAsociadas := ["estatutosAprobadosEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Facultad de la Policía Nacional de asignar el personal policial necesario para el funcionamiento."
    , funcionesAsociadas := ["asignacionPersonalPolicialDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 180 días desde designación de autoridades para iniciar programa de formación docente."
    , funcionesAsociadas := ["programaFormacionDocenteEnPlazoDT4"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigor a partir de la publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_fopedeupo_solo_desde_quinto_anio_dg2 :
    ∀ (a : Anios), a.valor < 5 → habilitadaFopedeupoDG2 a = false := by
  intro a ha
  unfold habilitadaFopedeupoDG2 anioInicioFopedeupoDG2
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_estatutos_fuera_90_dias_dt2 :
    ∀ (d : Dias) (ces : Bool),
      d.valor > 90 → estatutosAprobadosEnPlazoDT2 d ces = false := by
  intro d ces hd
  unfold estatutosAprobadosEnPlazoDT2 plazoEstatutosUsecipolDT2
  have hFalse : decide (d.valor ≤ 90) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  rw [hFalse, Bool.and_false]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    estatutoJuridicoUsecipolArt1 true true true true = true ∧
    sedeAutorizadaUsecipolArt2 true false = true ∧
    sedeAutorizadaUsecipolArt2 false true = true ∧
    fuenteFinanciamientoUsecipolArt3 false true false = true ∧
    carreraAutorizadaUsecipolArt4 .investigacionCriminalYForense false = true ∧
    carreraAutorizadaUsecipolArt4 .otraAmpliadaSegunLoes false = false ∧
    designacionAutoridadesValidaArt5 true true = true ∧
    adscripcionInstitutoPolicialDG1 true = true ∧
    habilitadaFopedeupoDG2 ⟨4⟩ = false ∧
    habilitadaFopedeupoDG2 ⟨5⟩ = true ∧
    habilitadaFopedeupoDG2 ⟨6⟩ = true ∧
    plantaDocenteValidaDG3 .sociedadCivil true = true ∧
    transferenciaBienesEnPlazoDT1 true true ⟨179⟩ = true ∧
    transferenciaBienesEnPlazoDT1 true true ⟨180⟩ = true ∧
    transferenciaBienesEnPlazoDT1 true true ⟨181⟩ = false ∧
    estatutosAprobadosEnPlazoDT2 ⟨89⟩ true = true ∧
    estatutosAprobadosEnPlazoDT2 ⟨90⟩ true = true ∧
    estatutosAprobadosEnPlazoDT2 ⟨91⟩ true = false ∧
    asignacionPersonalPolicialDT3 true true = true ∧
    programaFormacionDocenteEnPlazoDT4 ⟨179⟩ true = true ∧
    programaFormacionDocenteEnPlazoDT4 ⟨180⟩ true = true ∧
    programaFormacionDocenteEnPlazoDT4 ⟨181⟩ true = false ∧
    leyVigenteDesdeRO true ⟨2024, 2, 8⟩ ⟨2024, 2, 8⟩ = true ∧
    leyVigenteDesdeRO true ⟨2024, 2, 7⟩ ⟨2024, 2, 8⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionUniversidadDeSeguridadCiudadanaYCienci
