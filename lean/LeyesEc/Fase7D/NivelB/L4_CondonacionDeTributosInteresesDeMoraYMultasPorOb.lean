import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CondonacionDeTributosInteresesDeMoraYMultasPorOb

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos)
de la **Ley de Condonación de Tributos, Intereses de Mora y Multas por Obligaciones con la Municipalidad de Cuenca**
(R.O. S. 181, 01-10-2007; 9/9 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldaño`: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 1: condonación hasta 100 % para entidades del régimen seccional autónomo, educación pública/fiscomisional cofinanciada y salud pública/semipública.
  - Art. 2: remisión total de obligaciones con mora `> 5` años cuyo principal sea `≤ 100` USD.
  - Art. 4: escala progresiva de remisión de intereses y multas por pago total del principal dentro de `1..60` días hábiles (`100 %`), `61..90` (`75 %`), `91..120` (`50 %`) y `121..150` (`25 %`).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CondonacionDeTributosInteresesDeMoraYMultasPorOb

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (9/9 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-condonacion-de-tributos-intereses-de-mora-y-multas-por-ob"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 9
  , fechaVigenciaDesde := 20071001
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
  , "disposicion-general-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CategoriaDeudorSectorPublicoArt1 where
  | regimenSeccionalAutonomoOEmpresa
  | educacionPublicaOFiscomisionalCofinanciada
  | saludPublicaOSemipublica
  | otraEntidadSectorPublico
  | sujetoPrivado
  deriving DecidableEq, Repr, BEq

inductive AutoridadEmisoraCuencaArt3 where
  | alcaldeCuenca
  | gerenteEmpresaMunicipalCuenca
  | otraAutoridad
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: condonación del sector público hasta 100 % para entidades previstas
def porcentajeCondonacionPreferenteArt1Bps : PuntosBase := ⟨10000⟩

def montoCondonadoSectorPublicoArt1
    (emisorMunicipalCuenca : Bool) (vencidaHastaPromulgacion : Bool)
    (cat : CategoriaDeudorSectorPublicoArt1) (montoObligacion : CentavosUSD) : CentavosUSD :=
  if !emisorMunicipalCuenca || !vencidaHastaPromulgacion then
    ⟨0⟩
  else
    match cat with
    | .regimenSeccionalAutonomoOEmpresa
    | .educacionPublicaOFiscomisionalCofinanciada
    | .saludPublicaOSemipublica =>
        ⟨aplicarPuntosBase montoObligacion.valor porcentajeCondonacionPreferenteArt1Bps⟩
    | .otraEntidadSectorPublico => montoObligacion
    | .sujetoPrivado => ⟨0⟩

-- Art. 2: remisión total de obligaciones con mora > 5 años y principal ≤ USD 100
def aniosMoraMinArt2 : Anios := ⟨5⟩
def principalMaxUSDArt2 : DolaresUSD := ⟨100⟩

def procedeRemisionDeudaAntiguaArt2
    (emisorMunicipalCuenca : Bool) (aniosMora : Anios) (principal : DolaresUSD) : Bool :=
  emisorMunicipalCuenca &&
  decide (aniosMora.valor > aniosMoraMinArt2.valor) &&
  decide (principal.valor ≤ principalMaxUSDArt2.valor)

-- Art. 3: competencia resolutoria del Alcalde y gerentes de empresas municipales
def habilitaResolucionCondonacionArt3
    (autoridad : AutoridadEmisoraCuencaArt3) (vencidaHastaPromulgacion : Bool)
    (casoArt1O2 : Bool) (pagoPrincipalArt4 : Bool) : Bool :=
  match autoridad with
  | .alcaldeCuenca | .gerenteEmpresaMunicipalCuenca =>
      vencidaHastaPromulgacion && (casoArt1O2 || pagoPrincipalArt4)
  | .otraAutoridad => false

-- Art. 4: escala por tramos de días hábiles siguientes a la publicación en el R.O.
def tramo1MaxDiasArt4 : Dias := ⟨60⟩
def tramo2MaxDiasArt4 : Dias := ⟨90⟩
def tramo3MaxDiasArt4 : Dias := ⟨120⟩
def tramo4MaxDiasArt4 : Dias := ⟨150⟩

def pctRemisionTramo1Art4Bps : PuntosBase := ⟨10000⟩
def pctRemisionTramo2Art4Bps : PuntosBase := ⟨7500⟩
def pctRemisionTramo3Art4Bps : PuntosBase := ⟨5000⟩
def pctRemisionTramo4Art4Bps : PuntosBase := ⟨2500⟩

def porcentajeRemisionInteresMultaArt4
    (pagoTotalPrincipal : Bool) (diasHabilesPago : Dias) : PuntosBase :=
  if !pagoTotalPrincipal || diasHabilesPago.valor == 0 then
    ⟨0⟩
  else if diasHabilesPago.valor ≤ tramo1MaxDiasArt4.valor then
    pctRemisionTramo1Art4Bps
  else if diasHabilesPago.valor ≤ tramo2MaxDiasArt4.valor then
    pctRemisionTramo2Art4Bps
  else if diasHabilesPago.valor ≤ tramo3MaxDiasArt4.valor then
    pctRemisionTramo3Art4Bps
  else if diasHabilesPago.valor ≤ tramo4MaxDiasArt4.valor then
    pctRemisionTramo4Art4Bps
  else
    ⟨0⟩

def montoRemitidoInteresMultaArt4
    (pagoTotalPrincipal : Bool) (diasHabilesPago : Dias) (interesYMulta : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase interesYMulta.valor (porcentajeRemisionInteresMultaArt4 pagoTotalPrincipal diasHabilesPago)⟩

-- Art. 5: contribuyentes con reclamos administrativos o procesos contencioso tributarios
def porcentajeRemisionConLitigioArt5
    (deudaMunicipalCuenca : Bool) (desistioYDesistimientoAceptado : Bool)
    (pagoTotalPrincipal : Bool) (diasHabilesPago : Dias) : PuntosBase :=
  if deudaMunicipalCuenca && desistioYDesistimientoAceptado then
    porcentajeRemisionInteresMultaArt4 pagoTotalPrincipal diasHabilesPago
  else
    ⟨0⟩

-- Art. 6: sujetos pasivos con convenios de facilidades de pago vigentes
def porcentajeRemisionConConvenioArt6
    (tieneConvenioVencido : Bool) (pagoTotalPrincipal : Bool) (diasHabilesPago : Dias) : PuntosBase :=
  if tieneConvenioVencido then
    porcentajeRemisionInteresMultaArt4 pagoTotalPrincipal diasHabilesPago
  else
    ⟨0⟩

-- Art. 7: condonación específica a entidades educativas y de salud
def condonaEntidadEducacionSaludArt7
    (emisorMunicipalCuenca : Bool) (dedicadaEducacionOSalud : Bool)
    (publicaSemipublicaOFiscomisionalCofinanciada : Bool) : Bool :=
  emisorMunicipalCuenca && dedicadaEducacionOSalud && publicaSemipublicaOFiscomisionalCofinanciada

-- Disposición General Única: aplicación facultativa por otras municipalidades del país
def aplicacionMunicipalFacultativaDGU
    (esMunicipalidadDelPais : Bool) (convenienteASusIntereses : Bool) : Bool :=
  esMunicipalidadDelPais && convenienteASusIntereses

-- Disposición Final Única: vigencia desde publicación en el Registro Oficial
def leyVigenteDesdeRO_DFU
    (publicadaEnRO : Bool) (fechaConsulta fechaPublicacion : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacion fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 9/9
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Condonación de obligaciones tributarias municipales en Cuenca a entidades del sector público, hasta 100 % para régimen seccional, educación y salud."
    , funcionesAsociadas := ["montoCondonadoSectorPublicoArt1", "porcentajeCondonacionPreferenteArt1Bps"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Remisión total de obligaciones con mora mayor a 5 años cuyo principal no exceda de USD 100."
    , funcionesAsociadas := ["procedeRemisionDeudaAntiguaArt2", "aniosMoraMinArt2", "principalMaxUSDArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Facultad resolutoria del Alcalde de Cuenca y gerentes de empresas municipales para ejecutar la condonación de intereses y multas."
    , funcionesAsociadas := ["habilitaResolucionCondonacionArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Escala temporal de remisión de intereses y multas: 100 % (1–60 días hábiles), 75 % (61–90), 50 % (91–120) y 25 % (121–150)."
    , funcionesAsociadas := ["porcentajeRemisionInteresMultaArt4", "montoRemitidoInteresMultaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Extensión del beneficio a contribuyentes con reclamos administrativos o procesos contencioso tributarios previo desistimiento aceptado y pago en plazo."
    , funcionesAsociadas := ["porcentajeRemisionConLitigioArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Acceso a la remisión para sujetos pasivos con convenios de facilidades de pago mediante cancelación total del principal en los plazos del Art. 4."
    , funcionesAsociadas := ["porcentajeRemisionConConvenioArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Condonación expresa de tributos, intereses y multas a entidades públicas, semipúblicas o fiscomisionales de educación y salud."
    , funcionesAsociadas := ["condonaEntidadEducacionSaludArt7"] }
  , { unidadId := "disposicion-general-unica"
    , categoria := .regla_derrotable
    , resumen := "Habilitación facultativa a las municipalidades del país para aplicar la ley en los mismos términos cuando sea conveniente a sus intereses."
    , funcionesAsociadas := ["aplicacionMunicipalFacultativaDGU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO_DFU"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_art2_requiere_mas_de_5_anios_y_max_100_usd :
    ∀ (m : Bool) (a : Anios) (p : DolaresUSD),
      procedeRemisionDeudaAntiguaArt2 m a p = true →
      a.valor > 5 ∧ p.valor ≤ 100 := by
  intro m a p h
  unfold procedeRemisionDeudaAntiguaArt2 aniosMoraMinArt2 principalMaxUSDArt2 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.2, h.2⟩

theorem thm_art4_fuera_de_150_dias_remision_cero :
    ∀ (pago : Bool) (d : Dias),
      d.valor > 150 →
      porcentajeRemisionInteresMultaArt4 pago d = ⟨0⟩ := by
  intro pago d hd
  unfold porcentajeRemisionInteresMultaArt4
  unfold tramo1MaxDiasArt4 tramo2MaxDiasArt4 tramo3MaxDiasArt4 tramo4MaxDiasArt4
  cases pago with
  | false => rfl
  | true =>
    have h1 : ¬ (d.valor ≤ 60) := by omega
    have h2 : ¬ (d.valor ≤ 90) := by omega
    have h3 : ¬ (d.valor ≤ 120) := by omega
    have h4 : ¬ (d.valor ≤ 150) := by omega
    have h0 : (d.valor == 0) = false := by
      cases hv : d.valor with
      | zero => omega
      | succ _ => rfl
    simp [h0, h1, h2, h3, h4]

theorem thm_art5_sin_desistimiento_remision_cero :
    ∀ (cuenca pago : Bool) (d : Dias),
      porcentajeRemisionConLitigioArt5 cuenca false pago d = ⟨0⟩ := by
  intro cuenca pago d
  unfold porcentajeRemisionConLitigioArt5
  simp

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1 (pct 10000 bps)
    montoCondonadoSectorPublicoArt1 true true .educacionPublicaOFiscomisionalCofinanciada ⟨10000⟩ = ⟨10000⟩ ∧
    montoCondonadoSectorPublicoArt1 true true .otraEntidadSectorPublico ⟨5000⟩ = ⟨5000⟩ ∧
    montoCondonadoSectorPublicoArt1 true true .sujetoPrivado ⟨5000⟩ = ⟨0⟩ ∧
    -- Art. 2 (mora > 5 años: 5/6; principal ≤ 100 USD: 99/100/101)
    procedeRemisionDeudaAntiguaArt2 true ⟨5⟩ ⟨100⟩ = false ∧
    procedeRemisionDeudaAntiguaArt2 true ⟨6⟩ ⟨99⟩ = true ∧
    procedeRemisionDeudaAntiguaArt2 true ⟨6⟩ ⟨100⟩ = true ∧
    procedeRemisionDeudaAntiguaArt2 true ⟨6⟩ ⟨101⟩ = false ∧
    -- Art. 3
    habilitaResolucionCondonacionArt3 .alcaldeCuenca true false true = true ∧
    habilitaResolucionCondonacionArt3 .gerenteEmpresaMunicipalCuenca true true false = true ∧
    habilitaResolucionCondonacionArt3 .otraAutoridad true true true = false ∧
    -- Art. 4 fronteras exactas: 59/60/61, 89/90/91, 119/120/121, 149/150/151 y bps 10000/7500/5000/2500
    montoRemitidoInteresMultaArt4 true ⟨0⟩ ⟨10000⟩ = ⟨0⟩ ∧
    montoRemitidoInteresMultaArt4 true ⟨1⟩ ⟨10000⟩ = ⟨10000⟩ ∧
    montoRemitidoInteresMultaArt4 true ⟨59⟩ ⟨10000⟩ = ⟨10000⟩ ∧
    montoRemitidoInteresMultaArt4 true ⟨60⟩ ⟨10000⟩ = ⟨10000⟩ ∧
    montoRemitidoInteresMultaArt4 true ⟨61⟩ ⟨10000⟩ = ⟨7500⟩ ∧
    montoRemitidoInteresMultaArt4 true ⟨89⟩ ⟨10000⟩ = ⟨7500⟩ ∧
    montoRemitidoInteresMultaArt4 true ⟨90⟩ ⟨10000⟩ = ⟨7500⟩ ∧
    montoRemitidoInteresMultaArt4 true ⟨91⟩ ⟨10000⟩ = ⟨5000⟩ ∧
    montoRemitidoInteresMultaArt4 true ⟨119⟩ ⟨10000⟩ = ⟨5000⟩ ∧
    montoRemitidoInteresMultaArt4 true ⟨120⟩ ⟨10000⟩ = ⟨5000⟩ ∧
    montoRemitidoInteresMultaArt4 true ⟨121⟩ ⟨10000⟩ = ⟨2500⟩ ∧
    montoRemitidoInteresMultaArt4 true ⟨149⟩ ⟨10000⟩ = ⟨2500⟩ ∧
    montoRemitidoInteresMultaArt4 true ⟨150⟩ ⟨10000⟩ = ⟨2500⟩ ∧
    montoRemitidoInteresMultaArt4 true ⟨151⟩ ⟨10000⟩ = ⟨0⟩ ∧
    -- Art. 5, 6, 7, DGU, DFU
    porcentajeRemisionConLitigioArt5 true true true ⟨60⟩ = ⟨10000⟩ ∧
    porcentajeRemisionConConvenioArt6 true true ⟨90⟩ = ⟨7500⟩ ∧
    porcentajeRemisionConConvenioArt6 false true ⟨90⟩ = ⟨0⟩ ∧
    condonaEntidadEducacionSaludArt7 true true true = true ∧
    aplicacionMunicipalFacultativaDGU true true = true ∧
    leyVigenteDesdeRO_DFU true ⟨2007, 10, 1⟩ ⟨2007, 10, 1⟩ = true ∧
    leyVigenteDesdeRO_DFU true ⟨2007, 9, 30⟩ ⟨2007, 10, 1⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CondonacionDeTributosInteresesDeMoraYMultasPorOb
