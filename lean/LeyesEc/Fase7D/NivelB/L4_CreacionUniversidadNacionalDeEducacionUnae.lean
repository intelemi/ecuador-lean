import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionUniversidadNacionalDeEducacionUnae

Formalización pura en Lean 4.36.0 (sin Mathlib, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación de la Universidad Nacional de Educación, UNAE**
(R.O. 2do. S. 147, 19-12-2013; reforma 02-08-2018; 12/12 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 2: sede matriz en el cantón Azogues, provincia del Cañar; articulación de institutos pedagógicos.
  - DT1: Comisión Gestora como máxima autoridad hasta el `31 de diciembre de 2020`.
  - DT3 y DT4: plazos máximos de `90` días (inicio de aprobación de Estatuto y oferta inicial) y
    `180` días anteriores a la conclusión de la transición (remisión de ternas y elecciones).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionUniversidadNacionalDeEducacionUnae

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (12/12 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-de-la-universidad-nacional-de-educacion-unae"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 12
  , fechaVigenciaDesde := 20131219
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "disposicion-general-unica"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive SedeCantonUnaeArt2 where
  | azoguesCanar
  | otraProvinciaConAprobacionCES
  | otraSinAprobacionCES
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def naturalezaJuridicaValidaArt1
    (derechoPublico sinFinesLucro autonomia promotorMinEduc : Bool) : Bool :=
  derechoPublico && sinFinesLucro && autonomia && promotorMinEduc

def sedeYArticulacionValidaArt2 (s : SedeCantonUnaeArt2) (institutosArticuladosLOES : Bool) : Bool :=
  institutosArticuladosLOES &&
  (match s with
   | .azoguesCanar => true
   | .otraProvinciaConAprobacionCES => true
   | .otraSinAprobacionCES => false)

def financiamientoValidoArt3 (recursosLOES proyectosInversion rentasEstatalesProporcional : Bool) : Bool :=
  recursosLOES && proyectosInversion && rentasEstatalesProporcional

def cumpleRegimenEspecialDT20Art4 (eleccionDesdeTernasMinEduc planesAprobadosPorMinEduc : Bool) : Bool :=
  eleccionDesdeTernasMinEduc && planesAprobadosPorMinEduc

def aplicaSupletoriedadLOESDGU (noPrevistoEnEstaLey : Bool) : Bool :=
  noPrevistoEnEstaLey

def fechaFinComisionGestoraDT1 : FechaCalendario := ⟨2020, 12, 31⟩

def comisionGestoraEnVigenciaDT1 (fechaActual : FechaCalendario) (incluyeDelegadoMinEduc : Bool) : Bool :=
  incluyeDelegadoMinEduc && fechaLe fechaActual fechaFinComisionGestoraDT1

def convocatoriaRepresentantesOCSValidaDT2 (porcentajesLOES : Bool) : Bool :=
  porcentajesLOES

def plazoEstatutoOfertaDiasDT3 : Dias := ⟨90⟩

def tramiteEstatutoEnPlazoDT3 (diasDesdeConformacion : Dias) : Bool :=
  decide (diasDesdeConformacion.valor ≤ plazoEstatutoOfertaDiasDT3.valor)

def plazoEleccionesAntesFinDiasDT4 : Dias := ⟨180⟩

def eleccionesEnVentanaTransicionDT4 (diasAntesConclusion : Dias) (ternaRemitida : Bool) : Bool :=
  ternaRemitida && decide (diasAntesConclusion.valor ≤ plazoEleccionesAntesFinDiasDT4.valor)

def transferenciaBienesEnReglaDT5 (conformeLOES : Bool) : Bool :=
  conformeLOES

def participaFopedeupoDT6 (conFormulaTransitoriaCES : Bool) : Bool :=
  conFormulaTransitoriaCES

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaPublicacion : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacion.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 12/12
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación de la UNAE como institución pública sin fines de lucro con autonomía y promotoría del Ministerio de Educación."
    , funcionesAsociadas := ["naturalezaJuridicaValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Sede matriz en Azogues (Cañar), creación de sedes por el CES y articulación de institutos superiores pedagógicos."
    , funcionesAsociadas := ["sedeYArticulacionValidaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Patrimonio, financiamiento con cargo a proyectos de inversión y participación proporcional en rentas estatales."
    , funcionesAsociadas := ["financiamientoValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Reglas especiales de la Disposición Transitoria Vigésima CRE sobre ternas y planes institucionales."
    , funcionesAsociadas := ["cumpleRegimenEspecialDT20Art4"] }
  , { unidadId := "disposicion-general-unica"
    , categoria := .regla_determinista
    , resumen := "Remisión supletoria a la LOES, su reglamento general y normativa del CES."
    , funcionesAsociadas := ["aplicaSupletoriedadLOESDGU"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Designación y atribuciones de la Comisión Gestora como máxima autoridad hasta el 31 de diciembre de 2020."
    , funcionesAsociadas := ["comisionGestoraEnVigenciaDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Convocatoria a elecciones de representantes ante el Órgano Colegiado Superior conforme porcentajes LOES."
    , funcionesAsociadas := ["convocatoriaRepresentantesOCSValidaDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días desde la conformación para iniciar la aprobación del Estatuto y oferta académica inicial."
    , funcionesAsociadas := ["tramiteEstatutoEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 180 días previos al fin de la transición para ternas y elección de primeras autoridades."
    , funcionesAsociadas := ["eleccionesEnVentanaTransicionDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Transferencia de bienes y recursos conforme los plazos y procedimientos de la LOES."
    , funcionesAsociadas := ["transferenciaBienesEnReglaDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Participación de la UNAE en el FOPEDEUPO mediante fórmula transitoria del CES."
    , funcionesAsociadas := ["participaFopedeupoDT6"] }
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

theorem thm_sede_fuera_sin_ces_invalida_art2 :
    ∀ (b : Bool), sedeYArticulacionValidaArt2 .otraSinAprobacionCES b = false := by
  intro b
  unfold sedeYArticulacionValidaArt2
  simp

theorem thm_comision_gestora_expira_tras_2020_dt1 :
    ∀ (f : FechaCalendario) (m : Bool),
      fechaAEntero f > 20201231 →
      comisionGestoraEnVigenciaDT1 f m = false := by
  intro f m hf
  unfold comisionGestoraEnVigenciaDT1 fechaLe fechaFinComisionGestoraDT1 fechaAEntero at *
  have hnot : ¬ (f.anio * 10000 + f.mes * 100 + f.dia ≤ 2020 * 10000 + 12 * 100 + 31) := by omega
  simp [hnot]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    naturalezaJuridicaValidaArt1 true true true true = true ∧
    sedeYArticulacionValidaArt2 .azoguesCanar true = true ∧
    sedeYArticulacionValidaArt2 .otraSinAprobacionCES true = false ∧
    financiamientoValidoArt3 true true true = true ∧
    cumpleRegimenEspecialDT20Art4 true true = true ∧
    aplicaSupletoriedadLOESDGU true = true ∧
    -- DT1: fin 2020-12-31
    comisionGestoraEnVigenciaDT1 ⟨2020, 12, 30⟩ true = true ∧
    comisionGestoraEnVigenciaDT1 ⟨2020, 12, 31⟩ true = true ∧
    comisionGestoraEnVigenciaDT1 ⟨2021, 1, 1⟩ true = false ∧
    convocatoriaRepresentantesOCSValidaDT2 true = true ∧
    -- DT3: 90 días (89 / 90 / 91) y DT4: 180 días (179 / 180 / 181)
    tramiteEstatutoEnPlazoDT3 ⟨89⟩ = true ∧
    tramiteEstatutoEnPlazoDT3 ⟨90⟩ = true ∧
    tramiteEstatutoEnPlazoDT3 ⟨91⟩ = false ∧
    eleccionesEnVentanaTransicionDT4 ⟨179⟩ true = true ∧
    eleccionesEnVentanaTransicionDT4 ⟨180⟩ true = true ∧
    eleccionesEnVentanaTransicionDT4 ⟨181⟩ true = false ∧
    transferenciaBienesEnReglaDT5 true = true ∧
    participaFopedeupoDT6 true = true ∧
    leyVigenteDesdeRO true ⟨10⟩ ⟨10⟩ = true ∧
    leyVigenteDesdeRO true ⟨9⟩ ⟨10⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionUniversidadNacionalDeEducacionUnae
