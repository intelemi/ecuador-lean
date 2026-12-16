import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_BienalInternacionalDePintura

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de la Bienal Internacional de Pintura**
(R.O. Suplemento 697, 17-05-1995; 4/4 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 4 unidades oficiales (`art-1` a `art-4`).
- Modela la institución de la Bienal Internacional de Pintura con sede permanente en Cuenca (Art. 1),
  la competencia exclusiva del Ilustre Municipio de Cuenca para organizarla y realizarla mediante ordenanza (Art. 2),
  la obligación del Ministerio de Finanzas de entregar anualmente los recursos económicos necesarios (Art. 3)
  y la vigencia desde la publicación en el Registro Oficial (Art. 4).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_BienalInternacionalDePintura

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (4/4 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-la-bienal-internacional-de-pintura"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 4
  , fechaVigenciaDesde := 19950517
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  ]

-- ============================================================================
-- 2. Tipos de dominio cultural y presupuestario
-- ============================================================================

inductive CiudadSedeBienal where
  | cuenca
  | otraCiudad
  deriving DecidableEq, Repr, BEq

inductive EntidadPublicaBienal where
  | municipioDeCuenca
  | ministerioDeFinanzas
  | otraEntidad
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Sede permanente en la ciudad de Cuenca
def esSedePermanenteBienalArt1 (ciudad : CiudadSedeBienal) : Bool :=
  ciudad == .cuenca

-- Art. 2: Organización, coordinación y realización por el Municipio de Cuenca mediante ordenanza
def puedeOrganizarBienalArt2 (ent : EntidadPublicaBienal) (medianteOrdenanza : Bool) : Bool :=
  (ent == .municipioDeCuenca) && medianteOrdenanza

-- Art. 3: Entrega anual de recursos económicos necesarios por el Ministerio de Finanzas
def procedeEntregaAnualRecursosArt3
    (ent : EntidadPublicaBienal) (recursosNecesariosAnuales : CentavosUSD) : Bool :=
  (ent == .ministerioDeFinanzas) && decide (0 < recursosNecesariosAnuales.valor)

-- Art. 4: Vigencia a partir de su publicación en el Registro Oficial
def leyVigenteDesdeROArt4 (publicadaEnRO : Bool) (fechaActual fechaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRO.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 4/4
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Institución de la Bienal Internacional de Pintura con sede permanente en la ciudad de Cuenca."
    , funcionesAsociadas := ["esSedePermanenteBienalArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Asignación al Ilustre Municipio de Cuenca de organizar, coordinar y realizar la Bienal mediante ordenanza."
    , funcionesAsociadas := ["puedeOrganizarBienalArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Obligación anual del Ministerio de Finanzas de entregar los recursos económicos necesarios para la Bienal."
    , funcionesAsociadas := ["procedeEntregaAnualRecursosArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeROArt4"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_solo_cuenca_es_sede_permanente :
    ∀ (c : CiudadSedeBienal),
      esSedePermanenteBienalArt1 c = true ↔ c = .cuenca := by
  intro c
  cases c <;> decide

theorem thm_solo_municipio_cuenca_organiza_con_ordenanza :
    ∀ (e : EntidadPublicaBienal) (ord : Bool),
      puedeOrganizarBienalArt2 e ord = true →
      e = .municipioDeCuenca ∧ ord = true := by
  intro e ord h
  cases e <;> cases ord <;> simp [puedeOrganizarBienalArt2] at h ⊢ <;> exact absurd h (by decide)

theorem thm_financiamiento_anual_corresponde_min_finanzas :
    ∀ (e : EntidadPublicaBienal) (m : CentavosUSD),
      procedeEntregaAnualRecursosArt3 e m = true →
      e = .ministerioDeFinanzas ∧ 0 < m.valor := by
  intro e m h
  cases e with
  | ministerioDeFinanzas =>
    unfold procedeEntregaAnualRecursosArt3 at h
    have h1 : (EntidadPublicaBienal.ministerioDeFinanzas == EntidadPublicaBienal.ministerioDeFinanzas) = true := rfl
    simp [h1] at h
    exact ⟨rfl, h⟩
  | municipioDeCuenca =>
    unfold procedeEntregaAnualRecursosArt3 at h
    have h1 : (EntidadPublicaBienal.municipioDeCuenca == EntidadPublicaBienal.ministerioDeFinanzas) = false := rfl
    simp [h1] at h
  | otraEntidad =>
    unfold procedeEntregaAnualRecursosArt3 at h
    have h1 : (EntidadPublicaBienal.otraEntidad == EntidadPublicaBienal.ministerioDeFinanzas) = false := rfl
    simp [h1] at h

-- ============================================================================
-- 6. Pruebas de fronteras exactas
-- ============================================================================

example :
    esSedePermanenteBienalArt1 .cuenca = true ∧
    esSedePermanenteBienalArt1 .otraCiudad = false ∧
    puedeOrganizarBienalArt2 .municipioDeCuenca true = true ∧
    puedeOrganizarBienalArt2 .municipioDeCuenca false = false ∧
    puedeOrganizarBienalArt2 .ministerioDeFinanzas true = false ∧
    procedeEntregaAnualRecursosArt3 .ministerioDeFinanzas ⟨0⟩ = false ∧
    procedeEntregaAnualRecursosArt3 .ministerioDeFinanzas ⟨1⟩ = true ∧
    procedeEntregaAnualRecursosArt3 .municipioDeCuenca ⟨100⟩ = false ∧
    leyVigenteDesdeROArt4 true ⟨9⟩ ⟨10⟩ = false ∧
    leyVigenteDesdeROArt4 true ⟨10⟩ ⟨10⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_BienalInternacionalDePintura
