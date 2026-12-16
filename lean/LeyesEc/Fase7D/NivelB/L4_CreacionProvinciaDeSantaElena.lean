import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionProvinciaDeSantaElena

Formalización pura en Lean 4.36.0 (sin Mathlib, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación de la Provincia de Santa Elena**
(R.O. Suplemento 206, 07-11-2007; 12/12 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 1 y Art. 3: integración por los cantones Santa Elena, Salinas y La Libertad; capital:
    ciudad de Santa Elena.
  - Art. 2: delimitación por 4 puntos cardinales con `71` puntos geográficos.
  - DT1: Comisión Interinstitucional provisional de `7` integrantes (3 concejos, 3 ciudadanía, Rector UPSE).
  - DT2 y DT3: Gobernador en `10` días y convocatoria electoral en `90` días.
  - DT5–DT8: transferencia proporcional de asignaciones (15% y FONDEPRO), sucesión de activos/pasivos
    y estabilidad laboral frente al Consejo Provincial del Guayas.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionProvinciaDeSantaElena

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (12/12 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-de-la-provincia-de-santa-elena"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 12
  , fechaVigenciaDesde := 20071107
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima"
  , "disposicion-transitoria-octava"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CantonSantaElenaArt1 where
  | santaElena
  | salinas
  | laLibertad
  | otroCanton
  deriving DecidableEq, Repr, BEq

inductive LinderoCardinalArt2 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def integraProvinciaSantaElenaArt1 (c : CantonSantaElenaArt1) : Bool :=
  match c with
  | .santaElena => true
  | .salinas => true
  | .laLibertad => true
  | .otroCanton => false

def totalPuntosDelimitacionArt2 : Nat := 71

def hitoGeograficoEnRangoArt2 (_lindero : LinderoCardinalArt2) (puntoNumero : Nat) : Bool :=
  decide (1 ≤ puntoNumero && puntoNumero ≤ totalPuntosDelimitacionArt2)

def esCapitalProvinciaArt3 (c : CantonSantaElenaArt1) : Bool :=
  c == .santaElena

def miembrosComisionProvisionalDT1 : Nat := 7

def comisionProvisionalCompletaDT1 (integrantesPresentes : Nat) (autoridadesPosesionadas : Bool) : Bool :=
  !autoridadesPosesionadas && decide (integrantesPresentes == miembrosComisionProvisionalDT1)

def plazoNombramientoGobernadorDiasDT2 : Dias := ⟨10⟩

def nombramientoGobernadorEnPlazoDT2 (diasDesdePromulgacion : Dias) : Bool :=
  decide (diasDesdePromulgacion.valor ≤ plazoNombramientoGobernadorDiasDT2.valor)

def plazoConvocatoriaEleccionesDiasDT3 : Dias := ⟨90⟩

def convocatoriaEleccionesEnPlazoDT3 (diasDesdePromulgacion : Dias) : Bool :=
  decide (diasDesdePromulgacion.valor ≤ plazoConvocatoriaEleccionesDiasDT3.valor)

def mandatoDignidadesHastaFinPeriodoNacionalDT4 (concluyoPeriodoNacional : Bool) : Bool :=
  !concluyoPeriodoNacional

def transferenciaRecursosProporcionalDT5 (desdePromulgacion ley15PorCiento fondepro : Bool) : Bool :=
  desdePromulgacion && ley15PorCiento && fondepro

def respetaActivosPasivosContratosGuayasDT6 (legalmenteReconocidos : Bool) : Bool :=
  legalmenteReconocidos

def estabilidadLaboralPersonalDT7 (laboraEnCantonesSantaElena : Bool) : Bool :=
  laboraEnCantonesSantaElena

def traspasoViasYOrganismosDT8 (enCircunscripcionProvincial incluyeActivosYPasivos : Bool) : Bool :=
  enCircunscripcionProvincial && incluyeActivosYPasivos

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaPublicacion : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacion.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 12/12
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación de la provincia de Santa Elena integrada por los cantones Santa Elena, Salinas y La Libertad."
    , funcionesAsociadas := ["integraProvinciaSantaElenaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Linderación geográfica exacta por los cuatro puntos cardinales en 71 puntos geodésicos."
    , funcionesAsociadas := ["hitoGeograficoEnRangoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Designación de la ciudad de Santa Elena como capital provincial."
    , funcionesAsociadas := ["esCapitalProvinciaArt3"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Comisión Interinstitucional de 7 miembros a cargo de la administración provisional hasta posesión de autoridades electas."
    , funcionesAsociadas := ["comisionProvisionalCompletaDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 10 días para que el Presidente nombre al Gobernador de la nueva provincia."
    , funcionesAsociadas := ["nombramientoGobernadorEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para convocatoria electoral por el TSE y cese de la Comisión tras posesión."
    , funcionesAsociadas := ["convocatoriaEleccionesEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Duración del mandato de las dignidades electas hasta el fin del período nacional en curso."
    , funcionesAsociadas := ["mandatoDignidadesHastaFinPeriodoNacionalDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Transferencia proporcional de recursos de la Ley del 15 % y FONDEPRO desde la promulgación."
    , funcionesAsociadas := ["transferenciaRecursosProporcionalDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Respeto y subrogación de activos, pasivos y contratos del Consejo Provincial del Guayas en la jurisdicción."
    , funcionesAsociadas := ["respetaActivosPasivosContratosGuayasDT6"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_determinista
    , resumen := "Reconocimiento de derechos, obligaciones y estabilidad laboral del personal de la jurisdicción."
    , funcionesAsociadas := ["estabilidadLaboralPersonalDT7"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_determinista
    , resumen := "Traspaso de vías, establecimientos educativos, de salud y otros organismos con activos y pasivos."
    , funcionesAsociadas := ["traspasoViasYOrganismosDT8"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia a partir de la publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_otro_canton_no_integra_art1 :
    integraProvinciaSantaElenaArt1 .otroCanton = false := by
  rfl

theorem thm_comision_cesa_al_posesionarse_autoridades_dt1 :
    ∀ (n : Nat), comisionProvisionalCompletaDT1 n true = false := by
  intro n
  rfl

theorem thm_hito_mayor_71_fuera_de_rango_art2 :
    ∀ (l : LinderoCardinalArt2) (p : Nat),
      p > 71 → hitoGeograficoEnRangoArt2 l p = false := by
  intro l p hp
  unfold hitoGeograficoEnRangoArt2 totalPuntosDelimitacionArt2
  have hle : ¬ (p ≤ 71) := by omega
  simp [hle]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    integraProvinciaSantaElenaArt1 .santaElena = true ∧
    integraProvinciaSantaElenaArt1 .salinas = true ∧
    integraProvinciaSantaElenaArt1 .laLibertad = true ∧
    integraProvinciaSantaElenaArt1 .otroCanton = false ∧
    -- Art. 2: hitos 1..71 (0 / 1 / 70 / 71 / 72)
    hitoGeograficoEnRangoArt2 .norte 0 = false ∧
    hitoGeograficoEnRangoArt2 .norte 1 = true ∧
    hitoGeograficoEnRangoArt2 .sur 70 = true ∧
    hitoGeograficoEnRangoArt2 .oeste 71 = true ∧
    hitoGeograficoEnRangoArt2 .oeste 72 = false ∧
    esCapitalProvinciaArt3 .santaElena = true ∧
    esCapitalProvinciaArt3 .salinas = false ∧
    -- DT1: 7 miembros (6 / 7 / 8)
    comisionProvisionalCompletaDT1 6 false = false ∧
    comisionProvisionalCompletaDT1 7 false = true ∧
    comisionProvisionalCompletaDT1 8 false = false ∧
    -- DT2: 10 días (9 / 10 / 11) y DT3: 90 días (89 / 90 / 91)
    nombramientoGobernadorEnPlazoDT2 ⟨9⟩ = true ∧
    nombramientoGobernadorEnPlazoDT2 ⟨10⟩ = true ∧
    nombramientoGobernadorEnPlazoDT2 ⟨11⟩ = false ∧
    convocatoriaEleccionesEnPlazoDT3 ⟨89⟩ = true ∧
    convocatoriaEleccionesEnPlazoDT3 ⟨90⟩ = true ∧
    convocatoriaEleccionesEnPlazoDT3 ⟨91⟩ = false ∧
    mandatoDignidadesHastaFinPeriodoNacionalDT4 false = true ∧
    transferenciaRecursosProporcionalDT5 true true true = true ∧
    respetaActivosPasivosContratosGuayasDT6 true = true ∧
    estabilidadLaboralPersonalDT7 true = true ∧
    traspasoViasYOrganismosDT8 true true = true ∧
    leyVigenteDesdeRO true ⟨10⟩ ⟨10⟩ = true ∧
    leyVigenteDesdeRO true ⟨9⟩ ⟨10⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionProvinciaDeSantaElena
