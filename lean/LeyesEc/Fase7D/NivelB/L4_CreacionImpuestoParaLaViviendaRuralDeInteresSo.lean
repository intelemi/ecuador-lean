import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionImpuestoParaLaViviendaRuralDeInteresSo

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Impuesto para la Vivienda Rural de Interés Social**
(R.O. 183, 10-05-1985; 5/5 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 5 unidades oficiales (`art-1` a `art-4`, `disposicion-final-unica`).
- Modela la tabla progresiva en salarios mínimos vitales (0 hasta 200 SMV; 1 x mil de 201 a 500; 2 x mil de 501 a 1000;
  3 x mil sobre 1001) (Art. 1), el depósito municipal en 30 días al MIDUVI y la sanción de 10 SMV / destitución por reincidencia
  (Art. 2), los topes de USD 500 de crédito no reembolsable y USD 1.500 de costo total de vivienda rural (Art. 3),
  la excepción agregada al Art. 335 (330) de la Ley de Régimen Municipal (Art. 4) y la cláusula de expedición (DF Única).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionImpuestoParaLaViviendaRuralDeInteresSo

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (5/5 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-impuesto-para-la-vivienda-rural-de-interes-so"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 5
  , fechaVigenciaDesde := 19850510
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio tributario municipal y habitacional
-- ============================================================================

inductive SancionFuncionarioMunicipal where
  | sinSancion
  | multaDiezSalariosMinimosVitales (smv : Nat)
  | destitucionPorReincidencia
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Escala impositiva según valor del inmueble en SMV (0, 1‰, 2‰, 3‰)
def limiteExentoSMVArt1 : Nat := 200
def limiteTramo1SMVArt1 : Nat := 500
def limiteTramo2SMVArt1 : Nat := 1000
def tasaTramo1BpsArt1 : PuntosBase := ⟨10⟩ -- 1 por mil
def tasaTramo2BpsArt1 : PuntosBase := ⟨20⟩ -- 2 por mil
def tasaTramo3BpsArt1 : PuntosBase := ⟨30⟩ -- 3 por mil

def tasaImpuestoBpsPorSMVArt1 (valorInmuebleEnSMV : Nat) : PuntosBase :=
  if valorInmuebleEnSMV ≤ limiteExentoSMVArt1 then ⟨0⟩
  else if valorInmuebleEnSMV ≤ limiteTramo1SMVArt1 then tasaTramo1BpsArt1
  else if valorInmuebleEnSMV ≤ limiteTramo2SMVArt1 then tasaTramo2BpsArt1
  else tasaTramo3BpsArt1

def calcularImpuestoViviendaRuralArt1
    (avaluoComercialCentavos : CentavosUSD) (valorInmuebleEnSMV : Nat) : CentavosUSD :=
  ⟨aplicarPuntosBase avaluoComercialCentavos.valor (tasaImpuestoBpsPorSMVArt1 valorInmuebleEnSMV)⟩

-- Art. 2: Depósito en 30 días al MIDUVI y sanción de 10 SMV / destitución por reincidencia
def plazoDepositoDiasArt2 : Dias := ⟨30⟩
def multaIncumplimientoSMVArt2 : Nat := 10

def evaluarDepositoMunicipalArt2
    (depositadoEnMIDUVI : Bool) (diasDesdeRecaudacion : Dias) (esReincidente : Bool) :
    SancionFuncionarioMunicipal :=
  if depositadoEnMIDUVI && diasDesdeRecaudacion.valor ≤ plazoDepositoDiasArt2.valor then
    .sinSancion
  else if esReincidente then
    .destitucionPorReincidencia
  else
    .multaDiezSalariosMinimosVitales multaIncumplimientoSMVArt2

-- Art. 3: Destino rural y topes USD 500 (crédito no reembolsable) y USD 1500 (costo total vivienda)
def topeCreditoNoReembolsableUSDArt3 : DolaresUSD := ⟨500⟩
def topeCostoTotalViviendaUSDArt3 : DolaresUSD := ⟨1500⟩

def proyectoViviendaRuralElegibleArt3
    (enSectorRural : Bool) (creditoNoReembolsableUSD costoTotalViviendaUSD : DolaresUSD) : Bool :=
  enSectorRural &&
  decide (creditoNoReembolsableUSD.valor ≤ topeCreditoNoReembolsableUSDArt3.valor) &&
  decide (costoTotalViviendaUSD.valor ≤ topeCostoTotalViviendaUSDArt3.valor)

-- Art. 4: Excepción agregada al Art. 335 (330) de la Ley de Régimen Municipal
def exceptuadoDeProhibicionArt335MunicipalArt4 (destinadoAViviendaRuralInteresSocial : Bool) : Bool :=
  destinadoAViviendaRuralInteresSocial

-- ============================================================================
-- 4. Clasificación exhaustiva 5/5
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Tarifa progresiva del impuesto sobre avalúo comercial municipal: exento hasta 200 SMV, 1‰ de 201–500, 2‰ de 501–1000 y 3‰ desde 1001 SMV."
    , funcionesAsociadas := ["limiteExentoSMVArt1", "limiteTramo1SMVArt1", "limiteTramo2SMVArt1", "tasaTramo1BpsArt1", "tasaTramo2BpsArt1", "tasaTramo3BpsArt1", "tasaImpuestoBpsPorSMVArt1", "calcularImpuestoViviendaRuralArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Cobro municipal con carta predial, depósito en 30 días en Cuenta Especial MIDUVI y multa de 10 SMV o destitución por reincidencia."
    , funcionesAsociadas := ["plazoDepositoDiasArt2", "multaIncumplimientoSMVArt2", "evaluarDepositoMunicipalArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Destino a vivienda rural y servicios básicos con topes de USD 500 por crédito no reembolsable y USD 1.500 de costo total."
    , funcionesAsociadas := ["topeCreditoNoReembolsableUSDArt3", "topeCostoTotalViviendaUSDArt3", "proyectoViviendaRuralElegibleArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Adición al Art. 335 (330) de la Ley de Régimen Municipal exceptuando impuestos destinados a Vivienda Rural de Interés Social."
    , funcionesAsociadas := ["exceptuadoDeProhibicionArt335MunicipalArt4"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .no_operativa
    , resumen := "Cláusula formal de data y expedición legislativa en Quito (10 de abril de 1985)."
    , funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_exencion_hasta_200_smv_art1 :
    ∀ (avaluo : CentavosUSD) (smv : Nat),
      smv ≤ 200 →
      calcularImpuestoViviendaRuralArt1 avaluo smv = ⟨0⟩ := by
  intro avaluo smv h
  unfold calcularImpuestoViviendaRuralArt1 tasaImpuestoBpsPorSMVArt1 limiteExentoSMVArt1 aplicarPuntosBase
  simp [h]

theorem thm_impuesto_rural_monotono_en_avaluo :
    ∀ (a1 a2 : CentavosUSD) (smv : Nat),
      a1.valor ≤ a2.valor →
      (calcularImpuestoViviendaRuralArt1 a1 smv).valor ≤
      (calcularImpuestoViviendaRuralArt1 a2 smv).valor := by
  intro a1 a2 smv h
  exact aplicarPuntosBase_monotono a1.valor a2.valor (tasaImpuestoBpsPorSMVArt1 smv) h

theorem thm_reincidencia_conlleva_destitucion_art2 :
    ∀ (d : Dias),
      30 < d.valor →
      evaluarDepositoMunicipalArt2 true d true = .destitucionPorReincidencia := by
  intro d hd
  unfold evaluarDepositoMunicipalArt2 plazoDepositoDiasArt2
  have hn : ¬(d.valor ≤ 30) := Nat.not_le.mpr hd
  simp [hn]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Fronteras Art. 1: 199/200/201, 499/500/501, 999/1000/1001 y tasas 10/20/30 bps
    tasaImpuestoBpsPorSMVArt1 199 = ⟨0⟩ ∧
    tasaImpuestoBpsPorSMVArt1 200 = ⟨0⟩ ∧
    tasaImpuestoBpsPorSMVArt1 201 = ⟨10⟩ ∧
    tasaImpuestoBpsPorSMVArt1 500 = ⟨10⟩ ∧
    tasaImpuestoBpsPorSMVArt1 501 = ⟨20⟩ ∧
    tasaImpuestoBpsPorSMVArt1 1000 = ⟨20⟩ ∧
    tasaImpuestoBpsPorSMVArt1 1001 = ⟨30⟩ ∧
    calcularImpuestoViviendaRuralArt1 ⟨100000⟩ 201 = ⟨100⟩ ∧
    calcularImpuestoViviendaRuralArt1 ⟨100000⟩ 501 = ⟨200⟩ ∧
    calcularImpuestoViviendaRuralArt1 ⟨100000⟩ 1001 = ⟨300⟩ ∧
    -- Fronteras Art. 2: 29/30/31 días y multa 10 SMV
    evaluarDepositoMunicipalArt2 true ⟨29⟩ false = .sinSancion ∧
    evaluarDepositoMunicipalArt2 true ⟨30⟩ false = .sinSancion ∧
    evaluarDepositoMunicipalArt2 true ⟨31⟩ false = .multaDiezSalariosMinimosVitales 10 ∧
    evaluarDepositoMunicipalArt2 true ⟨31⟩ true = .destitucionPorReincidencia ∧
    -- Fronteras Art. 3: 499/500/501 USD y 1499/1500/1501 USD
    proyectoViviendaRuralElegibleArt3 true ⟨499⟩ ⟨1499⟩ = true ∧
    proyectoViviendaRuralElegibleArt3 true ⟨500⟩ ⟨1500⟩ = true ∧
    proyectoViviendaRuralElegibleArt3 true ⟨501⟩ ⟨1500⟩ = false ∧
    proyectoViviendaRuralElegibleArt3 true ⟨500⟩ ⟨1501⟩ = false ∧
    -- Art. 4
    exceptuadoDeProhibicionArt335MunicipalArt4 true = true ∧
    exceptuadoDeProhibicionArt335MunicipalArt4 false = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionImpuestoParaLaViviendaRuralDeInteresSo
