import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionUniversidadDeInvestigacionDeTecnologia

Formalización pura en Lean 4.36.0 (sin Mathlib, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación de la Universidad de Investigación de Tecnología Experimental YACHAY**
(R.O. S. 899, 09-12-2016; reforma 02-08-2018; 11/11 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 2: sede matriz en el cantón Urcuquí, provincia de Imbabura.
  - DT1: Comisión Gestora como máxima autoridad hasta el `31 de diciembre de 2020`.
  - DT3 y DT4: plazos máximos de `90` días (Estatuto y oferta inicial) y `180` días previos
    a la conclusión del período de transición (elección de primeras autoridades).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionUniversidadDeInvestigacionDeTecnologia

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (11/11 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-de-la-universidad-de-investigacion-de-tecnologia"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 11
  , fechaVigenciaDesde := 20161209
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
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

inductive SedeCantonYachayArt2 where
  | urcuquiImbabura
  | otraProvinciaConAprobacionCES
  | otraSinAprobacionCES
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def naturalezaYPromotorValidosArt1
    (derechoPublico sinFinesLucro autonomia promotorSenescytYachayEP : Bool) : Bool :=
  derechoPublico && sinFinesLucro && autonomia && promotorSenescytYachayEP

def sedeAutorizadaYachayArt2 (s : SedeCantonYachayArt2) : Bool :=
  match s with
  | .urcuquiImbabura => true
  | .otraProvinciaConAprobacionCES => true
  | .otraSinAprobacionCES => false

def patrimonioYRentasValidosArt3 (recursosLOES proyectosInversion rentasEstatales : Bool) : Bool :=
  recursosLOES && proyectosInversion && rentasEstatales

def supletoriedadLoesDGU (noPrevistoEnEstaLey : Bool) : Bool :=
  noPrevistoEnEstaLey

def fechaFinComisionGestoraDT1 : FechaCalendario := ⟨2020, 12, 31⟩

def comisionGestoraVigenteDT1 (fechaActual : FechaCalendario) (incluyeDelegadoMinEduc : Bool) : Bool :=
  incluyeDelegadoMinEduc && fechaLe fechaActual fechaFinComisionGestoraDT1

def convocatoriaEleccionOCSDT2 (porcentajesLOES : Bool) : Bool :=
  porcentajesLOES

def plazoEstatutoDiasDT3 : Dias := ⟨90⟩

def tramiteEstatutoEnPlazoDT3 (diasDesdeConformacion : Dias) : Bool :=
  decide (diasDesdeConformacion.valor ≤ plazoEstatutoDiasDT3.valor)

def plazoEleccionesAntesFinDiasDT4 : Dias := ⟨180⟩

def eleccionesEnPlazoTransicionDT4 (diasAntesConclusion : Dias) : Bool :=
  decide (diasAntesConclusion.valor ≤ plazoEleccionesAntesFinDiasDT4.valor)

def transferenciaBienesValidaDT5 (conformeLOES : Bool) : Bool :=
  conformeLOES

def participaFopedeupoDT6 (formulaTransitoriaCES : Bool) : Bool :=
  formulaTransitoriaCES

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaPublicacion : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacion.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 11/11
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación de YACHAY como IES pública sin fines de lucro con autonomía y promotoría de SENESCYT y YACHAY EP."
    , funcionesAsociadas := ["naturalezaYPromotorValidosArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Sede matriz en el cantón Urcuquí (Imbabura) y requisito de aprobación del CES para sedes externas."
    , funcionesAsociadas := ["sedeAutorizadaYachayArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Patrimonio, financiamiento con proyectos de inversión y participación proporcional en rentas estatales."
    , funcionesAsociadas := ["patrimonioYRentasValidosArt3"] }
  , { unidadId := "disposicion-general-unica"
    , categoria := .regla_determinista
    , resumen := "Aplicación supletoria de la LOES, su reglamento general y resoluciones del CES."
    , funcionesAsociadas := ["supletoriedadLoesDGU"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Comisión Gestora como máxima autoridad universitaria hasta el 31 de diciembre de 2020."
    , funcionesAsociadas := ["comisionGestoraVigenteDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Convocatoria a elección de representantes ante el Órgano Colegiado Superior según porcentajes LOES."
    , funcionesAsociadas := ["convocatoriaEleccionOCSDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días para iniciar la aprobación del Estatuto y oferta académica inicial."
    , funcionesAsociadas := ["tramiteEstatutoEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 180 días anteriores al fin de transición para elegir primeras autoridades."
    , funcionesAsociadas := ["eleccionesEnPlazoTransicionDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Transferencia de bienes y recursos conforme plazos y procedimientos de la LOES."
    , funcionesAsociadas := ["transferenciaBienesValidaDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Participación en la distribución del FOPEDEUPO bajo fórmula transitoria del CES."
    , funcionesAsociadas := ["participaFopedeupoDT6"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_sede_sin_ces_invalida_art2 :
    sedeAutorizadaYachayArt2 .otraSinAprobacionCES = false := by
  rfl

theorem thm_comision_gestora_expira_tras_2020_dt1 :
    ∀ (f : FechaCalendario) (m : Bool),
      fechaAEntero f > 20201231 →
      comisionGestoraVigenteDT1 f m = false := by
  intro f m hf
  unfold comisionGestoraVigenteDT1 fechaLe fechaFinComisionGestoraDT1 fechaAEntero at *
  have hnot : ¬ (f.anio * 10000 + f.mes * 100 + f.dia ≤ 2020 * 10000 + 12 * 100 + 31) := by omega
  simp [hnot]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    naturalezaYPromotorValidosArt1 true true true true = true ∧
    sedeAutorizadaYachayArt2 .urcuquiImbabura = true ∧
    sedeAutorizadaYachayArt2 .otraSinAprobacionCES = false ∧
    patrimonioYRentasValidosArt3 true true true = true ∧
    supletoriedadLoesDGU true = true ∧
    -- DT1: 2020-12-31
    comisionGestoraVigenteDT1 ⟨2020, 12, 30⟩ true = true ∧
    comisionGestoraVigenteDT1 ⟨2020, 12, 31⟩ true = true ∧
    comisionGestoraVigenteDT1 ⟨2021, 1, 1⟩ true = false ∧
    convocatoriaEleccionOCSDT2 true = true ∧
    -- DT3: 90 días (89/90/91) y DT4: 180 días (179/180/181)
    tramiteEstatutoEnPlazoDT3 ⟨89⟩ = true ∧
    tramiteEstatutoEnPlazoDT3 ⟨90⟩ = true ∧
    tramiteEstatutoEnPlazoDT3 ⟨91⟩ = false ∧
    eleccionesEnPlazoTransicionDT4 ⟨179⟩ = true ∧
    eleccionesEnPlazoTransicionDT4 ⟨180⟩ = true ∧
    eleccionesEnPlazoTransicionDT4 ⟨181⟩ = false ∧
    transferenciaBienesValidaDT5 true = true ∧
    participaFopedeupoDT6 true = true ∧
    leyVigenteDesdeRO true ⟨10⟩ ⟨10⟩ = true ∧
    leyVigenteDesdeRO true ⟨9⟩ ⟨10⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionUniversidadDeInvestigacionDeTecnologia
