import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_ConstruccionYMantenimientoDeObrasPublicas

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa)
de la **Ley para la Construcción y Mantenimiento de Obras Públicas como Autopistas, Puentes,
Túneles, Estacionamientos, Similares y la de Transporte Colectivo Urbano, mediante Contrato de
Concesión de Obra Pública**
(R.O. No. 361, 4 de noviembre de 1982; 16/16 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 11 prohíbe ejercer el rescate anticipado antes de transcurrido un período al menos igual
    al de la construcción de la obra hasta su recepción definitiva.
  - Art. 12 regula los cuatro rubros de liquidación por rescate anticipado (extensibles a quiebra Art. 13).
  - Art. 14 fija plazo de `90` días desde la promulgación para expedir el Reglamento.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_ConstruccionYMantenimientoDeObrasPublicas

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (16/16 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-para-la-construccion-y-mantenimiento-de-obras-publicas"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 16
  , fechaVigenciaDesde := 19821104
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
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive OrigenConcesionarioArt2 where
  | nacional
  | extranjeroAsociadoConNacional
  | extranjeroSinAsociacion
  deriving DecidableEq, Repr, BEq

inductive CausalExtincionArt7 where
  | vencimientoPlazo
  | mutuoAcuerdo
  | incumplimientoConcesionario
  | rescateAnticipado
  | quiebraEInsolvencia
  deriving DecidableEq, Repr, BEq

inductive OpcionEstadoExtincionArt8 where
  | nuevoConcesionarioPrevioConcurso
  | recaudacionDirectaYLiquidacionContable
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt5UtilidadRazonable : FormalisationBoundary :=
  { unidadId := "art-5"
  , conceptoIndeterminado := "Utilidad razonable del concesionario determinada en bases de licitación y contrato"
  , motivoAbstencion := "La tasa o monto de utilidad razonable depende de las bases de cada licitación y contrato."
  , autoridadInterprete := "Entidad pública contratante y Contraloría General del Estado"
  }

def fronteraArt11InteresNacional : FormalisationBoundary :=
  { unidadId := "art-11"
  , conceptoIndeterminado := "Conveniencia para los intereses nacionales que justifica el rescate anticipado"
  , motivoAbstencion := "La calificación de conveniencia al interés nacional corresponde a la decisión motivada del Estado."
  , autoridadInterprete := "Estado o entidad pública contratante"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa
-- ============================================================================

def valorInversionArt1
    (expropiaciones reposicionServicios construccion adminInspeccion mantenimientoRecaudacion : CentavosUSD) : CentavosUSD :=
  ⟨expropiaciones.valor + reposicionServicios.valor + construccion.valor +
   adminInspeccion.valor + mantenimientoRecaudacion.valor⟩

def derechoCobroPeajeArt1 (decretoEjecutivoVigente : Bool) : Bool :=
  decretoEjecutivoVigente

def concesionarioHabilitadoArt2 (origen : OrigenConcesionarioArt2) (cumplePorcentajeReglamento : Bool) : Bool :=
  match origen with
  | .nacional => true
  | .extranjeroAsociadoConNacional => cumplePorcentajeReglamento
  | .extranjeroSinAsociacion => false

def licitacionValidaArt3 (huboLicitacion expertoFinancieroContraloriaEnComision : Bool) : Bool :=
  huboLicitacion && expertoFinancieroContraloriaEnComision

def mantenimientoResponsableExclusivoArt4 (esConcesionario contratoVigente : Bool) : Bool :=
  esConcesionario && contratoVigente

def regimenFiscalRecaudacionArt5 (fiscalizaContraloria causaImpuestoRenta : Bool) : Bool :=
  fiscalizaContraloria && causaImpuestoRenta

def garantiaConcesionarioValidaArt6 (consideraFactoresArt1 : Bool) : Bool :=
  consideraFactoresArt1

def requiereLiquidacionOConcursoArt7 (c : CausalExtincionArt7) : Bool :=
  match c with
  | .incumplimientoConcesionario => true
  | .quiebraEInsolvencia => true
  | _ => false

def facultadEstadoExtincionArt8
    (c : CausalExtincionArt7) (opcion : OpcionEstadoExtincionArt8) : Bool :=
  requiereLiquidacionOConcursoArt7 c &&
  (match opcion with
   | .nuevoConcesionarioPrevioConcurso => true
   | .recaudacionDirectaYLiquidacionContable => true)

def reversionGratuitaValidaArt9 (concesionExtinguida sinCostoNiGravamen buenEstado : Bool) : Bool :=
  concesionExtinguida && sinCostoNiGravamen && buenEstado

def procedeTerminacionUnilateralArt10 (causalArt51Licitaciones garantiasEjecutadas : Bool) : Bool :=
  causalArt51Licitaciones && garantiasEjecutadas

def procedeRescateAnticipadoArt11
    (convieneInteresNacional : Bool) (diasTranscurridos diasConstruccionHastaRecepcion : Dias) : Bool :=
  convieneInteresNacional && decide (diasTranscurridos.valor ≥ diasConstruccionHastaRecepcion.valor)

def liquidacionRescateAnticipadoArt12
    (inversionEjecutada amortizacionPercibida bienesAfectados amortizacionAcumulada bienesNoAfectadosAdquiridos utilidadRazonable : CentavosUSD) : CentavosUSD :=
  let saldoInversion := inversionEjecutada.valor - amortizacionPercibida.valor
  let saldoBienes := bienesAfectados.valor - amortizacionAcumulada.valor
  ⟨saldoInversion + saldoBienes + bienesNoAfectadosAdquiridos.valor + utilidadRazonable.valor⟩

def procedeIntervencionQuiebraArt13 (quiebraDeclarada : Bool) : Bool :=
  quiebraDeclarada

def plazoReglamentoArt14 : Dias := ⟨90⟩

def reglamentoEnPlazoArt14 (diasDesdePromulgacion : Dias) : Bool :=
  decide (diasDesdePromulgacion.valor ≤ plazoReglamentoArt14.valor)

def habilitadaPortuariaMantaDTU (convenioConMOP recursosPropios : Bool) : Bool :=
  convenioConMOP && recursosPropios

def leyVigenteDesdePromulgacion (promulgada : Bool) (fechaActual fechaPromulgacion : FechaCalendario) : Bool :=
  promulgada && fechaLe fechaPromulgacion fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 16/16
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Habilitación de concesión de obra pública, cálculo del valor de inversión y derecho a peaje por Decreto Ejecutivo."
    , funcionesAsociadas := ["valorInversionArt1", "derechoCobroPeajeArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Preferencia nacional y obligación de asociación nacional para concesionarios extranjeros."
    , funcionesAsociadas := ["concesionarioHabilitadoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Exigencia de licitación sin excepción y participación obligatoria de experto financiero de Contraloría."
    , funcionesAsociadas := ["licitacionValidaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Mantenimiento exclusivo a cargo del concesionario bajo control de entidad contratante y Contraloría."
    , funcionesAsociadas := ["mantenimientoResponsableExclusivoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_mixta
    , resumen := "Recaudación, fiscalización por Contraloría, tributación de utilidades y utilidad razonable."
    , funcionesAsociadas := ["regimenFiscalRecaudacionArt5", "fronteraArt5UtilidadRazonable"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Garantías del concesionario determinadas conforme a los factores del Art. 1 y reajustables."
    , funcionesAsociadas := ["garantiaConcesionarioValidaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Cinco causales taxativas de extinción de la concesión."
    , funcionesAsociadas := ["requiereLiquidacionOConcursoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Facultades del Estado ante extinción por incumplimiento, quiebra o insolvencia."
    , funcionesAsociadas := ["facultadEstadoExtincionArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Entrega gratuita y sin gravamen de obras y bienes en buen estado tras la extinción."
    , funcionesAsociadas := ["reversionGratuitaValidaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Declaración de terminación unilateral, ejecución de garantías y liquidación conforme Art. 8."
    , funcionesAsociadas := ["procedeTerminacionUnilateralArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_mixta
    , resumen := "Rescate anticipado por interés nacional tras período al menos igual al de construcción hasta recepción."
    , funcionesAsociadas := ["procedeRescateAnticipadoArt11", "fronteraArt11InteresNacional"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Cuatro rubros de liquidación económica a favor de la concesionaria por rescate anticipado."
    , funcionesAsociadas := ["liquidacionRescateAnticipadoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Posesión de activos y asunción del servicio por el Estado ante quiebra o insolvencia."
    , funcionesAsociadas := ["procedeIntervencionQuiebraArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde la promulgación para expedición del Reglamento."
    , funcionesAsociadas := ["reglamentoEnPlazoArt14"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Facultad especial a Autoridad Portuaria de Manta mediante convenio con el Ministerio de Obras Públicas."
    , funcionesAsociadas := ["habilitadaPortuariaMantaDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la Ley a partir de la fecha de su promulgación."
    , funcionesAsociadas := ["leyVigenteDesdePromulgacion"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_extranjero_sin_asociacion_impedido_art2 :
    ∀ (r : Bool), concesionarioHabilitadoArt2 .extranjeroSinAsociacion r = false := by
  intro r
  rfl

theorem thm_rescate_prohibido_antes_periodo_construccion_art11 :
    ∀ (intNac : Bool) (t c : Dias),
      t.valor < c.valor →
      procedeRescateAnticipadoArt11 intNac t c = false := by
  intro intNac t c htc
  unfold procedeRescateAnticipadoArt11
  have hFalse : decide (t.valor ≥ c.valor) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  rw [hFalse, Bool.and_false]

theorem thm_reglamento_fuera_90_dias_art14 :
    ∀ (d : Dias), d.valor > 90 → reglamentoEnPlazoArt14 d = false := by
  intro d hd
  unfold reglamentoEnPlazoArt14 plazoReglamentoArt14
  simp only [decide_eq_false_iff_not]
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    valorInversionArt1 ⟨100⟩ ⟨50⟩ ⟨500⟩ ⟨30⟩ ⟨20⟩ = ⟨700⟩ ∧
    derechoCobroPeajeArt1 true = true ∧
    concesionarioHabilitadoArt2 .nacional false = true ∧
    concesionarioHabilitadoArt2 .extranjeroAsociadoConNacional true = true ∧
    concesionarioHabilitadoArt2 .extranjeroSinAsociacion true = false ∧
    licitacionValidaArt3 true true = true ∧
    mantenimientoResponsableExclusivoArt4 true true = true ∧
    regimenFiscalRecaudacionArt5 true true = true ∧
    garantiaConcesionarioValidaArt6 true = true ∧
    facultadEstadoExtincionArt8 .incumplimientoConcesionario .nuevoConcesionarioPrevioConcurso = true ∧
    facultadEstadoExtincionArt8 .mutuoAcuerdo .nuevoConcesionarioPrevioConcurso = false ∧
    reversionGratuitaValidaArt9 true true true = true ∧
    procedeTerminacionUnilateralArt10 true true = true ∧
    procedeRescateAnticipadoArt11 true ⟨99⟩ ⟨100⟩ = false ∧
    procedeRescateAnticipadoArt11 true ⟨100⟩ ⟨100⟩ = true ∧
    procedeRescateAnticipadoArt11 true ⟨101⟩ ⟨100⟩ = true ∧
    liquidacionRescateAnticipadoArt12 ⟨1000⟩ ⟨400⟩ ⟨500⟩ ⟨200⟩ ⟨100⟩ ⟨50⟩ = ⟨1050⟩ ∧
    procedeIntervencionQuiebraArt13 true = true ∧
    reglamentoEnPlazoArt14 ⟨89⟩ = true ∧
    reglamentoEnPlazoArt14 ⟨90⟩ = true ∧
    reglamentoEnPlazoArt14 ⟨91⟩ = false ∧
    habilitadaPortuariaMantaDTU true true = true ∧
    leyVigenteDesdePromulgacion true ⟨1982, 11, 4⟩ ⟨1982, 11, 4⟩ = true ∧
    leyVigenteDesdePromulgacion true ⟨1982, 11, 3⟩ ⟨1982, 11, 4⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_ConstruccionYMantenimientoDeObrasPublicas
