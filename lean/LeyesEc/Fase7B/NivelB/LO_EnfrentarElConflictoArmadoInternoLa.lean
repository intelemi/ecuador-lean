import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_EnfrentarElConflictoArmadoInternoLa

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para Enfrentar el Conflicto Armado Interno, la Crisis Social y Económica**
(R.O. 516, Suplemento, 12-03-2024; 22/22 unidades).
-/

namespace LeyesEc.Fase7B.NivelB.LO_EnfrentarElConflictoArmadoInternoLa

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (22/22 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 22
  , fechaVigenciaDesde := 20240312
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
  , "art-15"
  , "art-16"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-transitoria-unica"
  , "disposicion-general-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TipoEntidadArt3 where
  | sociedadGeneralArt98
  | establecimientoPermanente
  | microOPequenaEmpresa
  | bancoOCooperativa
  | personaNaturalNoSociedad
  deriving DecidableEq, Repr, BEq

inductive DestinoRecursoCTSArt2 where
  | fortalecimientoPoliciaFFAA
  | centroInteligenciaEstrategica
  | coordinacionFuncionJudicial24h
  | finalidadConexaPresidencial
  | gastoNoRelacionado
  deriving DecidableEq, Repr, BEq

inductive TipoEntidadFinancieraArt11 where
  | bancoResidente
  | cooperativaAhorroCreditoResidente
  | sucursalBancoExtranjero
  | sucursalCooperativaExtranjera
  | otraSociedadNoFinanciera
  deriving DecidableEq, Repr, BEq

inductive GrupoTarifarioBancosArt13 where
  | grupo1
  | grupo2
  | grupo3
  | grupo4
  | grupo5
  deriving DecidableEq, Repr, BEq

inductive SujetoActivoTributo where
  | estadoViaSRI
  | otroEnte
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraDisposicionReformatoria1IVA : FormalisationBoundary :=
  { unidadId := "disposicion-reformatoria-primera"
  , conceptoIndeterminado :=
      "Condiciones de las finanzas públicas y de balanzas de pago para modificar la tarifa general del IVA entre 13% y 15%"
  , motivoAbstencion :=
      "La evaluación macroeconómica que habilita variar la tarifa dentro del rango legal [13%, 15%] requiere dictamen discrecional de finanzas públicas; el piso (13%), tope (15%) y tarifa 5% en materiales de construcción sí son deterministas."
  , autoridadInterprete :=
      "Presidente de la República previo dictamen favorable del ente rector de las finanzas públicas"
  }

def fronteraDisposicionReformatoria2ISD : FormalisationBoundary :=
  { unidadId := "disposicion-reformatoria-segunda"
  , conceptoIndeterminado :=
      "Condiciones de las finanzas públicas y de balanza de pagos para graduar la tarifa del ISD hasta el tope del Art. 162 LRET"
  , motivoAbstencion :=
      "La diferenciación por sectores o variables macroeconómicas depende de política fiscal ejecutiva; únicamente el techo máximo del 5% es determinista."
  , autoridadInterprete :=
      "Presidente de la República previo dictamen favorable del ente rector de las finanzas públicas"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2: CTS ejercicios fiscales 2024 y 2025, destino preferente y turnos 24h
def pctEjecucionBaseComplementoArt2 : Nat := 100
def horasTurnoJudicialArt2 : Horas := ⟨24⟩

def aplicaEjercicioFiscalCTSArt2 (anioFiscal : Nat) : Bool :=
  decide (anioFiscal == 2024) || decide (anioFiscal == 2025)

def destinoAutorizadoCTSArt2 (d : DestinoRecursoCTSArt2) (autorizaPresidente : Bool) : Bool :=
  match d with
  | .fortalecimientoPoliciaFFAA => true
  | .centroInteligenciaEstrategica => true
  | .coordinacionFuncionJudicial24h => true
  | .finalidadConexaPresidencial => autorizaPresidente
  | .gastoNoRelacionado => false

def complementoMovilizacionRanchoProcedeArt2 (pctEjecucionPresupuestoSeguridad : Nat) : Bool :=
  decide (pctEjecucionPresupuestoSeguridad ≥ pctEjecucionBaseComplementoArt2)

def turnoLegalizacionDetencionActivoArt2 (horasCobertura : Horas) : Bool :=
  decide (horasCobertura.valor ≥ horasTurnoJudicialArt2.valor)

-- Art. 3: Sujetos pasivos CTS (ingresos gravados 2022; exclusión MYPEs, Bancos y Cooperativas)
def esSujetoPasivoCTSArt3 (tipo : TipoEntidadArt3) (tuvoIngresosGravados2022 : Bool) : Bool :=
  if !tuvoIngresosGravados2022 then false
  else
    match tipo with
    | .sociedadGeneralArt98 => true
    | .establecimientoPermanente => true
    | .microOPequenaEmpresa => false
    | .bancoOCooperativa => false
    | .personaNaturalNoSociedad => false

-- Art. 4 y Art. 12: Sujeto activo
def sujetoActivoEsSRI (s : SujetoActivoTributo) : Bool :=
  match s with
  | .estadoViaSRI => true
  | .otroEnte => false

-- Art. 5, 6, 7, 8: Tarifa 3,25% (325 bps), base utilidades 2022, plazos 31-03-2024 / 31-03-2025, no facilidades, no deducible
def tarifaCTSbpsArt5 : PuntosBase := ⟨325⟩
def fechaLimiteCTS2024Art7 : FechaCalendario := ⟨2024, 3, 31⟩
def fechaLimiteCTS2025Art7 : FechaCalendario := ⟨2025, 3, 31⟩

def contribucionCTSArt5y6 (sujetoPasivo : Bool) (utilidadGravadaIR2022 : CentavosUSD) : CentavosUSD :=
  if sujetoPasivo then ⟨aplicarPuntosBase utilidadGravadaIR2022.valor tarifaCTSbpsArt5⟩
  else ⟨0⟩

def pagoCTSEnPlazoMaxArt7 (anioFiscal : Nat) (fechaPago : FechaCalendario) (solicitaFacilidadesPago : Bool) : Bool :=
  if solicitaFacilidadesPago then false
  else if anioFiscal == 2024 then fechaLe fechaPago fechaLimiteCTS2024Art7
  else if anioFiscal == 2025 then fechaLe fechaPago fechaLimiteCTS2025Art7
  else false

def esDeducibleIR_CTSArt8 (solicitadaDeduccion : Bool) : Bool :=
  let _ := solicitadaDeduccion
  false

-- Art. 9: Multa automática 3% por cada mes o fracción de mes de retraso
def bpsMultaMensualRetrasoArt9 : PuntosBase := ⟨300⟩

def mesesOFraccionRetrasoArt9 (diasRetraso : Dias) : Nat :=
  if diasRetraso.valor == 0 then 0
  else (diasRetraso.valor + 29) / 30

def multaRetrasoCTSArt9 (obligacion : CentavosUSD) (mesesOFraccion : Nat) : CentavosUSD :=
  ⟨aplicarPuntosBase obligacion.valor ⟨mesesOFraccion * bpsMultaMensualRetrasoArt9.valor⟩⟩

-- Art. 10, 11, 13, 14, 15, 16: Contribución sobre utilidades de Bancos y Cooperativas (2023)
def umbralGrupo1DolaresArt13 : DolaresUSD := ⟨5000000⟩
def umbralGrupo2DolaresArt13 : DolaresUSD := ⟨10000000⟩
def umbralGrupo3DolaresArt13 : DolaresUSD := ⟨50000000⟩
def umbralGrupo4DolaresArt13 : DolaresUSD := ⟨100000000⟩

def tarifaGrupo1bpsArt13 : PuntosBase := ⟨500⟩
def tarifaGrupo2bpsArt13 : PuntosBase := ⟨1000⟩
def tarifaGrupo3bpsArt13 : PuntosBase := ⟨1500⟩
def tarifaGrupo4bpsArt13 : PuntosBase := ⟨2000⟩
def tarifaGrupo5bpsArt13 : PuntosBase := ⟨2500⟩

def fechaLimiteBancosArt15 : FechaCalendario := ⟨2024, 5, 31⟩

def esSujetoPasivoBancosArt11 (tipo : TipoEntidadFinancieraArt11) (tuvoUtilidadGravada2023 : Bool) : Bool :=
  if !tuvoUtilidadGravada2023 then false
  else
    match tipo with
    | .otraSociedadNoFinanciera => false
    | _ => true

/-- Clasificación literal estricta según la tabla del Art. 13 (`<` 5M y `>` 5M).
    Nótese la anomalía normativa: exactamente `5000000` USD queda sin tramo (`none`). -/
def grupoLiteralArt13 (utilidadUSD : DolaresUSD) : Option GrupoTarifarioBancosArt13 :=
  if utilidadUSD.valor < umbralGrupo1DolaresArt13.valor then some .grupo1
  else if utilidadUSD.valor > umbralGrupo1DolaresArt13.valor && utilidadUSD.valor ≤ umbralGrupo2DolaresArt13.valor then some .grupo2
  else if utilidadUSD.valor > umbralGrupo2DolaresArt13.valor && utilidadUSD.valor ≤ umbralGrupo3DolaresArt13.valor then some .grupo3
  else if utilidadUSD.valor > umbralGrupo3DolaresArt13.valor && utilidadUSD.valor ≤ umbralGrupo4DolaresArt13.valor then some .grupo4
  else if utilidadUSD.valor > umbralGrupo4DolaresArt13.valor then some .grupo5
  else none

def tarifaGrupoArt13 (g : GrupoTarifarioBancosArt13) : PuntosBase :=
  match g with
  | .grupo1 => tarifaGrupo1bpsArt13
  | .grupo2 => tarifaGrupo2bpsArt13
  | .grupo3 => tarifaGrupo3bpsArt13
  | .grupo4 => tarifaGrupo4bpsArt13
  | .grupo5 => tarifaGrupo5bpsArt13

def contribucionBancosArt13y14 (sujetoPasivo : Bool) (utilidadGravada2023USD : DolaresUSD) : Option DolaresUSD :=
  if !sujetoPasivo then some ⟨0⟩
  else
    match grupoLiteralArt13 utilidadGravada2023USD with
    | none => none
    | some g => some ⟨aplicarPuntosBase utilidadGravada2023USD.valor (tarifaGrupoArt13 g)⟩

def pagoBancosEnPlazoMaxArt15 (fechaPago : FechaCalendario) (solicitaFacilidades : Bool) : Bool :=
  !solicitaFacilidades && fechaLe fechaPago fechaLimiteBancosArt15

def esDeducibleIR_BancosArt16 (solicitadaDeduccion : Bool) : Bool :=
  let _ := solicitadaDeduccion
  false

-- Disposición Reformatoria Primera: IVA materiales construcción 5%, IVA general [13%, 15%]
def tarifaIVAConstruccionBpsDR1 : PuntosBase := ⟨500⟩
def tarifaIVAGeneralBaseBpsDR1 : PuntosBase := ⟨1300⟩
def tarifaIVAGeneralTopeBpsDR1 : PuntosBase := ⟨1500⟩

def tarifaIVAMaterialesConstruccionDR1 (esTransferenciaLocalMaterialConstruccion : Bool) : PuntosBase :=
  if esTransferenciaLocalMaterialConstruccion then tarifaIVAConstruccionBpsDR1 else tarifaIVAGeneralBaseBpsDR1

def tarifaIVAGeneralValidaDR1 (tarifaPropuesta : PuntosBase) (dictamenFavorableFinanzas : Bool) : Bool :=
  if tarifaPropuesta.valor == tarifaIVAGeneralBaseBpsDR1.valor then true
  else
    dictamenFavorableFinanzas &&
    decide (tarifaIVAGeneralBaseBpsDR1.valor ≤ tarifaPropuesta.valor) &&
    decide (tarifaPropuesta.valor ≤ tarifaIVAGeneralTopeBpsDR1.valor)

-- Disposición Reformatoria Segunda, Tercera y Disposición General Única: ISD 5% (500 bps) tope
def tarifaBaseISDBpsDR3 : PuntosBase := ⟨500⟩

def tarifaISDModificadaValidaDR2 (tarifaPropuesta : PuntosBase) (dictamenFavorableFinanzas : Bool) : Bool :=
  dictamenFavorableFinanzas && decide (tarifaPropuesta.valor ≤ tarifaBaseISDBpsDR3.valor)

def decretosISDDerogadosDGU (esDecretoEjecutivoRelacionado : Bool) : Bool :=
  esDecretoEjecutivoRelacionado

-- Disposición Transitoria Única: reglamento en plazo <= 30 días
def plazoReglamentoDTU : Dias := ⟨30⟩

def reglamentoEnPlazoDTU (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoReglamentoDTU.valor)

-- Disposición Final Única: vigencia desde publicación R.O. (2024-03-12)
def fechaVigenciaLeyDFU : FechaCalendario := ⟨2024, 3, 12⟩

def leyVigenteEnFechaDFU (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU fechaConsulta

-- ============================================================================
-- 5. Clasificación exhaustiva 22/22
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: enfrentar el conflicto armado interno, crisis social y económica y situación fiscal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_mixta
    , resumen := "Contribución Temporal de Seguridad (2024 y 2025), destino preferente (FFAA/Policía, Inteligencia, Función Judicial 24h) y facultad presidencial conexa."
    , funcionesAsociadas := ["aplicaEjercicioFiscalCTSArt2", "destinoAutorizadoCTSArt2", "complementoMovilizacionRanchoProcedeArt2", "turnoLegalizacionDetencionActivoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_derrotable
    , resumen := "Sujetos pasivos CTS: sociedades Art. 98 LRTI y EP con ingresos gravados 2022, excluyendo MYPEs, Bancos y Cooperativas."
    , funcionesAsociadas := ["esSujetoPasivoCTSArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Sujeto activo de la CTS: el Estado administrado a través del Servicio de Rentas Internas."
    , funcionesAsociadas := ["sujetoActivoEsSRI"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Tarifa fija de la CTS equivalente al 3,25%."
    , funcionesAsociadas := ["tarifaCTSbpsArt5", "contribucionCTSArt5y6"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Base imponible de la CTS: utilidades gravadas con Impuesto a la Renta del ejercicio fiscal 2022."
    , funcionesAsociadas := ["contribucionCTSArt5y6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Declaración y pago único por año no posterior al 31 de marzo de 2024 y 2025, sin facilidades de pago."
    , funcionesAsociadas := ["pagoCTSEnPlazoMaxArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Prohibición de deducir la CTS del Impuesto a la Renta."
    , funcionesAsociadas := ["esDeducibleIR_CTSArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Sanción automática sin resolución administrativa: multa del 3% por mes o fracción de mes de retraso."
    , funcionesAsociadas := ["mesesOFraccionRetrasoArt9", "multaRetrasoCTSArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Creación temporal de la contribución sobre la utilidad de Bancos y Cooperativas de Ahorro y Crédito."
    , funcionesAsociadas := ["esSujetoPasivoBancosArt11", "contribucionBancosArt13y14"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Sujetos pasivos: Bancos y Cooperativas residentes y sucursales extranjeras con utilidad gravada en 2023."
    , funcionesAsociadas := ["esSujetoPasivoBancosArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Sujeto activo de la contribución bancaria/cooperativa: el Estado vía SRI."
    , funcionesAsociadas := ["sujetoActivoEsSRI"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Tabla progresiva de 5 tramos (5%, 10%, 15%, 20%, 25%) sobre utilidad gravada (con anomalía literal en USD 5'000.000,00 exactos)."
    , funcionesAsociadas := ["grupoLiteralArt13", "tarifaGrupoArt13", "contribucionBancosArt13y14"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Base imponible: utilidad gravada con el Impuesto a la Renta del ejercicio fiscal 2023."
    , funcionesAsociadas := ["contribucionBancosArt13y14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Pago único no posterior al 31 de mayo de 2024, sin facilidades de pago."
    , funcionesAsociadas := ["pagoBancosEnPlazoMaxArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "No deducibilidad de la contribución de Bancos y Cooperativas en el Impuesto a la Renta."
    , funcionesAsociadas := ["esDeducibleIR_BancosArt16"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_mixta
    , resumen := "Reformas LRTI: IVA 5% materiales de construcción e IVA general 13% modificable entre 13% y 15% previo dictamen favorable."
    , funcionesAsociadas := ["tarifaIVAMaterialesConstruccionDR1", "tarifaIVAGeneralValidaDR1", "fronteraDisposicionReformatoria1IVA"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_mixta
    , resumen := "Facultad presidencial de modificar tarifa ISD previo dictamen favorable sin superar el tope del Art. 162 LRET."
    , funcionesAsociadas := ["tarifaISDModificadaValidaDR2", "fronteraDisposicionReformatoria2ISD"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 162 LRET fijando la tarifa del Impuesto a la Salida de Divisas en 5%."
    , funcionesAsociadas := ["tarifaBaseISDBpsDR3"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Plazo no mayor a 30 días desde publicación en R.O. para que el Presidente dicte el reglamento."
    , funcionesAsociadas := ["reglamentoEnPlazoDTU"] }
  , { unidadId := "disposicion-general-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de tarifa ISD del 5% y derogatoria de Decretos Ejecutivos relacionados."
    , funcionesAsociadas := ["tarifaBaseISDBpsDR3", "decretosISDDerogadosDGU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia desde la publicación de la Ley en el Registro Oficial (12-03-2024)."
    , funcionesAsociadas := ["leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_exclusiones_cts_art3 :
    ∀ (ing : Bool),
      esSujetoPasivoCTSArt3 .microOPequenaEmpresa ing = false ∧
      esSujetoPasivoCTSArt3 .bancoOCooperativa ing = false := by
  intro ing
  cases ing <;> decide

theorem thm_facilidades_pago_siempre_prohibidas_art7_y_15 :
    ∀ (anio : Nat) (f : FechaCalendario),
      pagoCTSEnPlazoMaxArt7 anio f true = false ∧
      pagoBancosEnPlazoMaxArt15 f true = false := by
  intro anio f
  simp [pagoCTSEnPlazoMaxArt7, pagoBancosEnPlazoMaxArt15]

theorem thm_contribucion_cts_monotona_utilidad :
    ∀ (u1 u2 : CentavosUSD) (sp : Bool),
      u1.valor ≤ u2.valor →
      (contribucionCTSArt5y6 sp u1).valor ≤ (contribucionCTSArt5y6 sp u2).valor := by
  intro u1 u2 sp h
  unfold contribucionCTSArt5y6
  cases sp
  · simp
  · exact aplicarPuntosBase_monotono u1.valor u2.valor tarifaCTSbpsArt5 h

theorem thm_multa_art9_monotona_meses :
    ∀ (ob : CentavosUSD) (m1 m2 : Nat),
      m1 ≤ m2 →
      (multaRetrasoCTSArt9 ob m1).valor ≤ (multaRetrasoCTSArt9 ob m2).valor := by
  intro ob m1 m2 h
  unfold multaRetrasoCTSArt9 aplicarPuntosBase
  exact Nat.div_le_div_right (Nat.mul_le_mul_left ob.valor (Nat.mul_le_mul_right _ h))

/-- Anomalía normativa formalizada (Art. 13): la tabla usa `< 5'000.000` para Grupo 1
    y `> 5'000.000` para Grupo 2, dejando sin cobertura literal a exactamente USD 5'000.000. -/
theorem thm_anomalia_art13_cinco_millones_sin_tramo :
    grupoLiteralArt13 ⟨5000000⟩ = none ∧
    contribucionBancosArt13y14 true ⟨5000000⟩ = none := by
  decide

theorem thm_iva_general_acotado_13_15_dr1 :
    ∀ (t : PuntosBase) (dict : Bool),
      tarifaIVAGeneralValidaDR1 t dict = true →
      1300 ≤ t.valor ∧ t.valor ≤ 1500 := by
  intro t dict h
  unfold tarifaIVAGeneralValidaDR1 tarifaIVAGeneralBaseBpsDR1 tarifaIVAGeneralTopeBpsDR1 at h
  split at h
  · rename_i heq
    have hval : t.valor = 1300 := by
      simpa using heq
    omega
  · simp only [Bool.and_eq_true, decide_eq_true_eq] at h
    omega

theorem thm_isd_modificado_no_supera_tope_dr2 :
    ∀ (t : PuntosBase) (dict : Bool),
      tarifaISDModificadaValidaDR2 t dict = true →
      t.valor ≤ 500 := by
  intro t dict h
  unfold tarifaISDModificadaValidaDR2 tarifaBaseISDBpsDR3 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2 (2024/2025, 99/100/101%, 23/24/25 horas)
    aplicaEjercicioFiscalCTSArt2 2023 = false ∧
    aplicaEjercicioFiscalCTSArt2 2024 = true ∧
    aplicaEjercicioFiscalCTSArt2 2025 = true ∧
    aplicaEjercicioFiscalCTSArt2 2026 = false ∧
    destinoAutorizadoCTSArt2 .fortalecimientoPoliciaFFAA false = true ∧
    destinoAutorizadoCTSArt2 .finalidadConexaPresidencial true = true ∧
    destinoAutorizadoCTSArt2 .gastoNoRelacionado true = false ∧
    complementoMovilizacionRanchoProcedeArt2 99 = false ∧
    complementoMovilizacionRanchoProcedeArt2 100 = true ∧
    complementoMovilizacionRanchoProcedeArt2 101 = true ∧
    turnoLegalizacionDetencionActivoArt2 ⟨23⟩ = false ∧
    turnoLegalizacionDetencionActivoArt2 ⟨24⟩ = true ∧
    turnoLegalizacionDetencionActivoArt2 ⟨25⟩ = true ∧
    -- Art. 3, 4, 5, 6, 7, 8, 9
    esSujetoPasivoCTSArt3 .sociedadGeneralArt98 true = true ∧
    esSujetoPasivoCTSArt3 .microOPequenaEmpresa true = false ∧
    sujetoActivoEsSRI .estadoViaSRI = true ∧
    contribucionCTSArt5y6 true ⟨100000⟩ = ⟨3250⟩ ∧
    pagoCTSEnPlazoMaxArt7 2024 ⟨2024, 3, 31⟩ false = true ∧
    pagoCTSEnPlazoMaxArt7 2024 ⟨2024, 4, 1⟩ false = false ∧
    pagoCTSEnPlazoMaxArt7 2025 ⟨2025, 3, 31⟩ false = true ∧
    pagoCTSEnPlazoMaxArt7 2025 ⟨2025, 4, 1⟩ false = false ∧
    esDeducibleIR_CTSArt8 true = false ∧
    mesesOFraccionRetrasoArt9 ⟨0⟩ = 0 ∧
    mesesOFraccionRetrasoArt9 ⟨1⟩ = 1 ∧
    mesesOFraccionRetrasoArt9 ⟨30⟩ = 1 ∧
    mesesOFraccionRetrasoArt9 ⟨31⟩ = 2 ∧
    multaRetrasoCTSArt9 ⟨10000⟩ 2 = ⟨600⟩ := by
  decide

example :
    -- Art. 11, 13 (fronteras 5M-1/5M/5M+1, 10M-1/10M/10M+1, 50M-1/50M/50M+1, 100M-1/100M/100M+1), 15, 16
    esSujetoPasivoBancosArt11 .bancoResidente true = true ∧
    esSujetoPasivoBancosArt11 .otraSociedadNoFinanciera true = false ∧
    grupoLiteralArt13 ⟨4999999⟩ = some .grupo1 ∧
    grupoLiteralArt13 ⟨5000000⟩ = none ∧
    grupoLiteralArt13 ⟨5000001⟩ = some .grupo2 ∧
    grupoLiteralArt13 ⟨9999999⟩ = some .grupo2 ∧
    grupoLiteralArt13 ⟨10000000⟩ = some .grupo2 ∧
    grupoLiteralArt13 ⟨10000001⟩ = some .grupo3 ∧
    grupoLiteralArt13 ⟨49999999⟩ = some .grupo3 ∧
    grupoLiteralArt13 ⟨50000000⟩ = some .grupo3 ∧
    grupoLiteralArt13 ⟨50000001⟩ = some .grupo4 ∧
    grupoLiteralArt13 ⟨99999999⟩ = some .grupo4 ∧
    grupoLiteralArt13 ⟨100000000⟩ = some .grupo4 ∧
    grupoLiteralArt13 ⟨100000001⟩ = some .grupo5 ∧
    contribucionBancosArt13y14 true ⟨1000000⟩ = some ⟨50000⟩ ∧
    contribucionBancosArt13y14 true ⟨10000000⟩ = some ⟨1000000⟩ ∧
    contribucionBancosArt13y14 true ⟨50000000⟩ = some ⟨7500000⟩ ∧
    contribucionBancosArt13y14 true ⟨100000000⟩ = some ⟨20000000⟩ ∧
    contribucionBancosArt13y14 true ⟨100000001⟩ = some ⟨25000000⟩ ∧
    pagoBancosEnPlazoMaxArt15 ⟨2024, 5, 31⟩ false = true ∧
    pagoBancosEnPlazoMaxArt15 ⟨2024, 6, 1⟩ false = false ∧
    esDeducibleIR_BancosArt16 true = false ∧
    -- Reformatorias, DTU (29/30/31 días), DGU, DFU
    tarifaIVAMaterialesConstruccionDR1 true = ⟨500⟩ ∧
    tarifaIVAMaterialesConstruccionDR1 false = ⟨1300⟩ ∧
    tarifaIVAGeneralValidaDR1 ⟨1299⟩ true = false ∧
    tarifaIVAGeneralValidaDR1 ⟨1300⟩ false = true ∧
    tarifaIVAGeneralValidaDR1 ⟨1500⟩ true = true ∧
    tarifaIVAGeneralValidaDR1 ⟨1501⟩ true = false ∧
    tarifaISDModificadaValidaDR2 ⟨499⟩ true = true ∧
    tarifaISDModificadaValidaDR2 ⟨500⟩ true = true ∧
    tarifaISDModificadaValidaDR2 ⟨501⟩ true = false ∧
    decretosISDDerogadosDGU true = true ∧
    reglamentoEnPlazoDTU ⟨29⟩ = true ∧
    reglamentoEnPlazoDTU ⟨30⟩ = true ∧
    reglamentoEnPlazoDTU ⟨31⟩ = false ∧
    leyVigenteEnFechaDFU ⟨2024, 3, 11⟩ = false ∧
    leyVigenteEnFechaDFU ⟨2024, 3, 12⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_EnfrentarElConflictoArmadoInternoLa
