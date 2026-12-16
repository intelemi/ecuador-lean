import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_FortalecimientoDeLasFuerzasArmadasYPoliciaNacional

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley para el Fortalecimiento de las Fuerzas Armadas y Policía Nacional**
(R.O. 151, Noveno Suplemento, 24-10-2025; 11/11 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_FortalecimientoDeLasFuerzasArmadasYPoliciaNacional

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (11/11 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-para-el-fortalecimiento-de-las-fuerzas-armadas-y-policia-nacional"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 11
  , fechaVigenciaDesde := 20251024
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "disposicion-reformatoria-unica"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-transitoria-unica"
  , "disposicion-derogatoria-primera"
  , "disposicion-derogatoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive FuerzaBeneficiariaArt4 where
  | policiaNacional
  | fuerzasArmadas
  deriving DecidableEq, Repr, BEq

inductive OrigenDonacionArt4 where
  | contribuyenteNacional
  | organismoOGobiernoInternacional
  deriving DecidableEq, Repr, BEq

inductive TipoBienDonadoDRU where
  | bienMueble
  | bienInmueble
  | equipamientoOSuministro
  | productoPerecible
  deriving DecidableEq, Repr, BEq

inductive EntidadEvaluadoraDG1 where
  | ministerioEconomiaFinanzas
  | secretariaGestionInmobiliaria
  | servicioRentasInternas
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraDRUCondicionesOptimas : FormalisationBoundary :=
  { unidadId := "disposicion-reformatoria-unica"
  , conceptoIndeterminado :=
      "Condiciones óptimas para su uso según el órgano competente y tope global de gasto tributario"
  , motivoAbstencion :=
      "La verificación técnica de operatividad óptima del equipamiento y el cupo agregado de gasto tributario dependen de dictamen técnico y programación fiscal anual."
  , autoridadInterprete :=
      "Órgano competente de las Fuerzas Armadas o Policía Nacional y ente rector de las finanzas públicas"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa
-- ============================================================================

def aplicaEnTodoTerritorioArt2 (enTerritorioEcuatoriano : Bool) : Bool :=
  enTerritorioEcuatoriano

def habilitaRecepcionDonacionArt4
    (_fuerza : FuerzaBeneficiariaArt4) (origen : OrigenDonacionArt4)
    (bienesNuevosOptimos : Bool) (existeConvenioInternacional : Bool) : Bool :=
  bienesNuevosOptimos &&
  (match origen with
   | .contribuyenteNacional => true
   | .organismoOGobiernoInternacional => existeConvenioInternacional)

def bpsLimiteRebajaIRDRU : PuntosBase := ⟨3000⟩

def esBienElegibleDonacionDRU (tipo : TipoBienDonadoDRU) (esNuevoOptimo : Bool)
    (enCatalogoFuerzas : Bool) : Bool :=
  match tipo with
  | .productoPerecible => false
  | .bienMueble => esNuevoOptimo && enCatalogoFuerzas
  | .bienInmueble => enCatalogoFuerzas
  | .equipamientoOSuministro => esNuevoOptimo && enCatalogoFuerzas

def rebajaImpuestoRentaDonacionDRU
    (valorDonacion impuestoCausado cupoGastoTributarioDisponible : CentavosUSD)
    (tipo : TipoBienDonadoDRU) (esNuevoOptimo enCatalogoFuerzas : Bool) : CentavosUSD :=
  if !esBienElegibleDonacionDRU tipo esNuevoOptimo enCatalogoFuerzas then ⟨0⟩
  else
    let topePorcentual := aplicarPuntosBase impuestoCausado.valor bpsLimiteRebajaIRDRU
    let sinDevolucion := Nat.min valorDonacion.valor topePorcentual
    ⟨Nat.min sinDevolucion cupoGastoTributarioDisponible.valor⟩

def participaEvaluacionAnualDG1 (e : EntidadEvaluadoraDG1) : Bool :=
  match e with
  | .ministerioEconomiaFinanzas => true
  | .secretariaGestionInmobiliaria => true
  | .servicioRentasInternas => true

def emiteNormativaCreditoTributarioDG2 (esSRI : Bool) : Bool :=
  esSRI

def ejercicioFiscalAplicableDTU : Nat := 2025

def aplicaBeneficioEjercicioDTU (anioFiscal : Nat) (posteriorAPublicacionRO : Bool) : Bool :=
  posteriorAPublicacionRO && decide (anioFiscal == ejercicioFiscalAplicableDTU)

def prevaleceSobreNormaContrariaDD1 (esMismaOMenorJerarquia : Bool) (publicadaEnRO : Bool) : Bool :=
  esMismaOMenorJerarquia && publicadaEnRO

def literal10Num19LitJDerogadoDD2 : Bool := true

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 11/11
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: establecer un régimen económico de incentivos tributarios y donaciones para Policía Nacional y Fuerzas Armadas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Disposiciones de orden público aplicables en todo el territorio nacional."
    , funcionesAsociadas := ["aplicaEnTodoTerritorioArt2"] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Finalidades programáticas de fortalecimiento operacional, incentivo tributario y transparencia."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Recepción de donaciones nuevas y óptimas de contribuyentes nacionales o entidades internacionales con convenio."
    , funcionesAsociadas := ["habilitaRecepcionDonacionArt4"] }
  , { unidadId := "disposicion-reformatoria-unica"
    , categoria := .regla_mixta
    , resumen := "Reforma a la LRTI: rebaja del impuesto a la renta causado hasta el 30 % sin devolución, excluyendo perecibles y sujeto a catálogo y tope fiscal."
    , funcionesAsociadas := ["bpsLimiteRebajaIRDRU", "esBienElegibleDonacionDRU", "rebajaImpuestoRentaDonacionDRU", "fronteraDRUCondicionesOptimas"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Evaluación anual de impacto económico por MEF, Secretaría Técnica de Gestión Inmobiliaria y SRI."
    , funcionesAsociadas := ["participaEvaluacionAnualDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Facultad normativa del SRI para uso, tratamiento y control del crédito tributario."
    , funcionesAsociadas := ["emiteNormativaCreditoTributarioDG2"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Aplicabilidad del beneficio tributario al ejercicio fiscal 2025 desde el día siguiente a la publicación."
    , funcionesAsociadas := ["ejercicioFiscalAplicableDTU", "aplicaBeneficioEjercicioDTU"] }
  , { unidadId := "disposicion-derogatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Derogatoria de toda norma de igual o menor jerarquía contraria a la ley tras publicación en el R.O."
    , funcionesAsociadas := ["prevaleceSobreNormaContrariaDD1"] }
  , { unidadId := "disposicion-derogatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Derogatoria expresa del literal j del numeral 19 del artículo 10 de la LRTI."
    , funcionesAsociadas := ["literal10Num19LitJDerogadoDD2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_perecibles_sin_beneficio_dru :
    ∀ (val imp cupo : CentavosUSD) (opt cat : Bool),
      rebajaImpuestoRentaDonacionDRU val imp cupo .productoPerecible opt cat = ⟨0⟩ := by
  intro val imp cupo opt cat
  rfl

theorem thm_rebaja_acotada_30_porciento_dru :
    ∀ (val imp cupo : CentavosUSD) (t : TipoBienDonadoDRU) (opt cat : Bool),
      (rebajaImpuestoRentaDonacionDRU val imp cupo t opt cat).valor ≤
        aplicarPuntosBase imp.valor bpsLimiteRebajaIRDRU := by
  intro val imp cupo t opt cat
  unfold rebajaImpuestoRentaDonacionDRU
  cases h : esBienElegibleDonacionDRU t opt cat <;> simp
  exact Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_left _ _)

theorem thm_internacional_sin_convenio_no_habilitada_art4 :
    ∀ (f : FuerzaBeneficiariaArt4) (b : Bool),
      habilitaRecepcionDonacionArt4 f .organismoOGobiernoInternacional b false = false := by
  intro f b
  unfold habilitaRecepcionDonacionArt4
  simp [Bool.and_false]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    aplicaEnTodoTerritorioArt2 true = true ∧
    aplicaEnTodoTerritorioArt2 false = false ∧
    habilitaRecepcionDonacionArt4 .policiaNacional .contribuyenteNacional true false = true ∧
    habilitaRecepcionDonacionArt4 .fuerzasArmadas .organismoOGobiernoInternacional true true = true ∧
    habilitaRecepcionDonacionArt4 .fuerzasArmadas .organismoOGobiernoInternacional true false = false ∧
    -- Frontera exacta 30 % (3000 bps sobre impuestoCausado = 10000 -> tope = 3000)
    rebajaImpuestoRentaDonacionDRU ⟨2999⟩ ⟨10000⟩ ⟨10000⟩ .equipamientoOSuministro true true = ⟨2999⟩ ∧
    rebajaImpuestoRentaDonacionDRU ⟨3000⟩ ⟨10000⟩ ⟨10000⟩ .equipamientoOSuministro true true = ⟨3000⟩ ∧
    rebajaImpuestoRentaDonacionDRU ⟨3001⟩ ⟨10000⟩ ⟨10000⟩ .equipamientoOSuministro true true = ⟨3000⟩ ∧
    rebajaImpuestoRentaDonacionDRU ⟨5000⟩ ⟨10000⟩ ⟨2000⟩ .bienInmueble true true = ⟨2000⟩ ∧
    rebajaImpuestoRentaDonacionDRU ⟨3000⟩ ⟨10000⟩ ⟨10000⟩ .productoPerecible true true = ⟨0⟩ ∧
    participaEvaluacionAnualDG1 .servicioRentasInternas = true ∧
    emiteNormativaCreditoTributarioDG2 true = true ∧
    -- Frontera exacta año fiscal 2025: 2024 / 2025 / 2026
    aplicaBeneficioEjercicioDTU 2024 true = false ∧
    aplicaBeneficioEjercicioDTU 2025 true = true ∧
    aplicaBeneficioEjercicioDTU 2026 true = false ∧
    prevaleceSobreNormaContrariaDD1 true true = true ∧
    literal10Num19LitJDerogadoDD2 = true ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_FortalecimientoDeLasFuerzasArmadasYPoliciaNacional
