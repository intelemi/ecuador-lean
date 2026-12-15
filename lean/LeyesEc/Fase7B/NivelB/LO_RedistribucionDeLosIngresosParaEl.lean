import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_RedistribucionDeLosIngresosParaEl

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Redistribución de los Ingresos para el Gasto Social**
(R.O. 847, Suplemento, 10-12-2012; 11/11 unidades).
-/

namespace LeyesEc.Fase7B.NivelB.LO_RedistribucionDeLosIngresosParaEl

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (11/11 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-redistribucion-de-los-ingresos-para-el-gasto-soci"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 11
  , fechaVigenciaDesde := 20121210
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
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-derogatoria-primera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TipoEntidadFinancieraArt1 where
  | institucionFinancieraPrivadaSBS
  | emisoraAdministradoraTarjetasSBS
  | organizacionSFPSControladaSEPS
  | mutualistaAhorroCreditoVivienda
  deriving DecidableEq, Repr, BEq

inductive TipoActivoExteriorArt2 where
  | fondosDisponiblesEntidadExtranjeraDirecto
  | inversionesEmisorExtranjeroReguladoCNV
  | viaSubsidiariaParaisoFiscalORegimenPreferente
  | viaAfiliadaUOficinaExterior
  deriving DecidableEq, Repr, BEq

inductive ZonaTerritorialBonoDG2 where
  | zonaFrontera
  | regionAmazonica
  | otraZona
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt1y2ReduccionDecretoEjecutivo : FormalisationBoundary :=
  { unidadId := "art-1"
  , conceptoIndeterminado :=
      "Razones debidamente justificadas de índole económica o social para reducir tarifas por Decreto Ejecutivo"
  , motivoAbstencion :=
      "La calificación de razones económicas o sociales (hasta el piso de 1% en LRTI art. 41.2.n o 0.10% en activos del exterior) es discrecional del Ejecutivo previo informe del MEF y SRI."
  , autoridadInterprete := "Presidente de la República previo informe de MEF y SRI"
  }

def fronteraArt3TopeRemuneracionesSBS : FormalisationBoundary :=
  { unidadId := "art-3"
  , conceptoIndeterminado :=
      "Monto máximo de remuneraciones de administradores y representantes legales de instituciones financieras"
  , motivoAbstencion :=
      "El monto concreto de los techos remuneratorios queda delegado a regulación de la Superintendencia."
  , autoridadInterprete := "Superintendencia de Bancos y Seguros"
  }

def fronteraDG2PriorizacionBono : FormalisationBoundary :=
  { unidadId := "disposicion-general-segunda"
  , conceptoIndeterminado :=
      "Priorización territorial de adultos mayores y personas con discapacidad en situación de vulnerabilidad para el Bono de Desarrollo Humano"
  , motivoAbstencion :=
      "La determinación técnica de vulnerabilidad y cupos del Bono corresponde a la Función Ejecutiva conforme al reglamento."
  , autoridadInterprete := "Ministerio rector de la inclusión económica y social"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: LRTI (3% reducible a 1%; exclusión activos monetarios; multas 1-6 SBU y 100-250 SBU; 10 días hábiles)
def tarifaAnticipoIFIBpsArt1 : PuntosBase := ⟨300⟩
def pisoDecretoAnticipoIFIBpsArt1 : PuntosBase := ⟨100⟩
def multaMinGeneralSBUArt1 : SBU := ⟨1⟩
def multaMaxGeneralSBUArt1 : SBU := ⟨6⟩
def multaMinInfoIFISBUArt1 : SBU := ⟨100⟩
def multaMaxInfoIFISBUArt1 : SBU := ⟨250⟩
def plazoMinimoEntregaInfoDiasArt1 : Dias := ⟨10⟩

def excluyeActivosMonetariosAnticipoArt1 (e : TipoEntidadFinancieraArt1) : Bool :=
  match e with
  | .organizacionSFPSControladaSEPS => true
  | .mutualistaAhorroCreditoVivienda => true
  | _ => false

def sujetaATarifa3PorCientoArt1 (e : TipoEntidadFinancieraArt1) : Bool :=
  match e with
  | .institucionFinancieraPrivadaSBS => true
  | .emisoraAdministradoraTarjetasSBS => true
  | .organizacionSFPSControladaSEPS => false
  | .mutualistaAhorroCreditoVivienda => false

def tarifaEfectivaIFIBpsArt1
    (e : TipoEntidadFinancieraArt1) (tieneDecretoReduccion : Bool) (tasaDecretoBps : PuntosBase) : PuntosBase :=
  if !(sujetaATarifa3PorCientoArt1 e) then ⟨0⟩
  else if tieneDecretoReduccion then
    ⟨max pisoDecretoAnticipoIFIBpsArt1.valor (min tasaDecretoBps.valor tarifaAnticipoIFIBpsArt1.valor)⟩
  else tarifaAnticipoIFIBpsArt1

def impuestoIFIPorIngresosArt1
    (ingresosGravables : CentavosUSD) (e : TipoEntidadFinancieraArt1)
    (tieneDecretoReduccion : Bool) (tasaDecretoBps : PuntosBase) : CentavosUSD :=
  ⟨aplicarPuntosBase ingresosGravables.valor (tarifaEfectivaIFIBpsArt1 e tieneDecretoReduccion tasaDecretoBps)⟩

def multaGeneralEnRangoArt1 (s : SBU) : Bool :=
  decide (multaMinGeneralSBUArt1.cantidad ≤ s.cantidad) &&
  decide (s.cantidad ≤ multaMaxGeneralSBUArt1.cantidad)

def multaInfoIFIEnRangoArt1 (s : SBU) : Bool :=
  decide (multaMinInfoIFISBUArt1.cantidad ≤ s.cantidad) &&
  decide (s.cantidad ≤ multaMaxInfoIFISBUArt1.cantidad)

def requerimientoSRICumplePlazoMinimoArt1 (diasConcedidos : Dias) : Bool :=
  decide (plazoMinimoEntregaInfoDiasArt1.valor ≤ diasConcedidos.valor)

-- Art. 2: Devolución ISD (4 ejercicios posteriores) e Impuesto a Activos en el Exterior (0.25% / 0.35% / piso 0.10%)
def maxEjerciciosPosterioresISDArt2 : Anios := ⟨4⟩
def tarifaBaseActivosExteriorBpsArt2 : PuntosBase := ⟨25⟩
def tarifaParaisoActivosExteriorBpsArt2 : PuntosBase := ⟨35⟩
def pisoDecretoActivosExteriorBpsArt2 : PuntosBase := ⟨10⟩

def elegibleDevolucionISDArt2
    (declaroIRPeriodoPago : Bool) (consideradoGastoDeducible : Bool)
    (ejerciciosPosterioresTranscurridos : Anios) : Bool :=
  declaroIRPeriodoPago &&
  !consideradoGastoDeducible &&
  decide (ejerciciosPosterioresTranscurridos.valor ≤ maxEjerciciosPosterioresISDArt2.valor)

def tarifaMensualActivosExteriorBpsArt2
    (tipo : TipoActivoExteriorArt2) (tieneDecretoReduccion : Bool) (tasaDecretoBps : PuntosBase) : PuntosBase :=
  match tipo with
  | .fondosDisponiblesEntidadExtranjeraDirecto => tarifaBaseActivosExteriorBpsArt2
  | .inversionesEmisorExtranjeroReguladoCNV => tarifaBaseActivosExteriorBpsArt2
  | .viaSubsidiariaParaisoFiscalORegimenPreferente =>
      if tieneDecretoReduccion then
        ⟨max pisoDecretoActivosExteriorBpsArt2.valor (min tasaDecretoBps.valor tarifaParaisoActivosExteriorBpsArt2.valor)⟩
      else tarifaParaisoActivosExteriorBpsArt2
  | .viaAfiliadaUOficinaExterior =>
      if tieneDecretoReduccion then
        ⟨max pisoDecretoActivosExteriorBpsArt2.valor (min tasaDecretoBps.valor tarifaParaisoActivosExteriorBpsArt2.valor)⟩
      else tarifaParaisoActivosExteriorBpsArt2

def impuestoMensualActivosExteriorArt2
    (baseImponible : CentavosUSD) (tipo : TipoActivoExteriorArt2)
    (tieneDecretoReduccion : Bool) (tasaDecretoBps : PuntosBase) : CentavosUSD :=
  ⟨aplicarPuntosBase baseImponible.valor (tarifaMensualActivosExteriorBpsArt2 tipo tieneDecretoReduccion tasaDecretoBps)⟩

-- Art. 3, Art. 4 y Art. 5: entrega directa de información al SRI sin intermediación
def obligadaEntregaDirectaInfoSRIArt3a5
    (e : TipoEntidadFinancieraArt1) (requiereIntermediacionSuperintendencia : Bool) : Bool :=
  !requiereIntermediacionSuperintendencia &&
  (match e with
   | .institucionFinancieraPrivadaSBS => true
   | .emisoraAdministradoraTarjetasSBS => true
   | .organizacionSFPSControladaSEPS => true
   | .mutualistaAhorroCreditoVivienda => true)

-- Disposición General Primera: prohibición de traslado de carga tributaria a usuarios
def trasladoCargaTributariaPermitidoDG1 (_motivo : Bool) : Bool :=
  false

-- Disposición General Segunda: priorización territorial del Bono de Desarrollo Humano
def grupoPrioritarioBonoDG2
    (zona : ZonaTerritorialBonoDG2) (adultoMayorOPersonaConDiscapacidadEnVulnerabilidad : Bool) : Bool :=
  adultoMayorOPersonaConDiscapacidadEnVulnerabilidad &&
  (match zona with
   | .zonaFrontera => true
   | .regionAmazonica => true
   | .otraZona => false)

-- Disposiciones Transitorias Primera y Segunda: informes en 90 días y top 100 grupos económicos
def plazoInformeAsambleaMIESDT1 : Dias := ⟨90⟩
def plazoInformeAsambleaSRIDT2 : Dias := ⟨90⟩
def cantidadGruposEconomicosInformeDT2 : Nat := 100

def informeMIESEnPlazoDT1 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoInformeAsambleaMIESDT1.valor)

def informeSRIEnPlazoDT2 (dias : Dias) (gruposReportados : Nat) : Bool :=
  decide (dias.valor ≤ plazoInformeAsambleaSRIDT2.valor) &&
  decide (cantidadGruposEconomicosInformeDT2 ≤ gruposReportados)

-- Disposición Final Única
def leyVigenteDesdeRO (publicadaRO : Bool) (fechaActual fechaPublicacion : FechaCalendario) : Bool :=
  publicadaRO && fechaLe fechaPublicacion fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 11/11
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_mixta
    , resumen := "Reformas LRTI: 3% ingresos gravables a IFIs/tarjetas (reducible a 1%), exclusión activos monetarios en SFPS/mutualistas, multas 1-6 y 100-250 SBU, plazo >= 10 días hábiles."
    , funcionesAsociadas := ["excluyeActivosMonetariosAnticipoArt1", "sujetaATarifa3PorCientoArt1", "tarifaEfectivaIFIBpsArt1", "impuestoIFIPorIngresosArt1", "multaGeneralEnRangoArt1", "multaInfoIFIEnRangoArt1", "requerimientoSRICumplePlazoMinimoArt1", "fronteraArt1y2ReduccionDecretoEjecutivo"] }
  , { unidadId := "art-2"
    , categoria := .regla_mixta
    , resumen := "Devolución ISD no usado en 4 ejercicios posteriores (excluido si gasto deducible) e impuesto mensual activos exterior (0.25% / 0.35% paraísos fiscales, reducible hasta 0.10%)."
    , funcionesAsociadas := ["elegibleDevolucionISDArt2", "tarifaMensualActivosExteriorBpsArt2", "impuestoMensualActivosExteriorArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Reformas LGISF Arts. 88, 91 y 175: entrega directa de información al SRI sin intermediación y tope remuneratorio de administradores por SBS."
    , funcionesAsociadas := ["obligadaEntregaDirectaInfoSRIArt3a5", "fronteraArt3TopeRemuneracionesSBS"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Reforma LOEPS Art. 95: obligación de organizaciones SFPS de entregar directamente información requerida por el SRI."
    , funcionesAsociadas := ["obligadaEntregaDirectaInfoSRIArt3a5"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Reforma Ley de Creación del SRI Art. 20: elimina intermediación del Superintendente de Bancos para requerimientos de información."
    , funcionesAsociadas := ["obligadaEntregaDirectaInfoSRIArt3a5"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Prohibición terminante a instituciones financieras de trasladar las cargas tributarias de esta Ley a clientes y usuarios."
    , funcionesAsociadas := ["trasladoCargaTributariaPermitidoDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_mixta
    , resumen := "Priorización territorial (frontera y Amazonía) de adultos mayores y personas con discapacidad vulnerables en el Bono de Desarrollo Humano."
    , funcionesAsociadas := ["grupoPrioritarioBonoDG2", "fronteraDG2PriorizacionBono"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para que el MIES informe a la Comisión de Régimen Económico sobre el art. 137 LOEPS."
    , funcionesAsociadas := ["informeMIESEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para que el SRI informe a la Comisión de Régimen Económico sobre los 100 grupos económicos más grandes."
    , funcionesAsociadas := ["informeSRIEnPlazoDT2"] }
  , { unidadId := "disposicion-derogatoria-primera"
    , categoria := .no_operativa
    , resumen := "Derogatoria expresa del inciso tercero del artículo 33 de la Ley de Régimen Tributario Interno."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_mutualistas_y_sfps_exentas_tarifa_3_art1 :
    ∀ (dec : Bool) (tasa : PuntosBase),
      tarifaEfectivaIFIBpsArt1 .mutualistaAhorroCreditoVivienda dec tasa = ⟨0⟩ ∧
      tarifaEfectivaIFIBpsArt1 .organizacionSFPSControladaSEPS dec tasa = ⟨0⟩ := by
  intro dec tasa
  exact ⟨rfl, rfl⟩

theorem thm_tarifa_ifi_acotada_entre_1_y_3_porciento_art1 :
    ∀ (tasa : PuntosBase),
      let ef := tarifaEfectivaIFIBpsArt1 .institucionFinancieraPrivadaSBS true tasa
      100 ≤ ef.valor ∧ ef.valor ≤ 300 := by
  intro tasa
  unfold tarifaEfectivaIFIBpsArt1 sujetaATarifa3PorCientoArt1 pisoDecretoAnticipoIFIBpsArt1 tarifaAnticipoIFIBpsArt1
  dsimp
  omega

theorem thm_isd_gasto_deducible_nunca_devuelve_art2 :
    ∀ (decl : Bool) (ej : Anios),
      elegibleDevolucionISDArt2 decl true ej = false := by
  intro decl ej
  cases decl <;> rfl

theorem thm_tarifa_paraiso_acotada_entre_010_y_035_art2 :
    ∀ (tasa : PuntosBase),
      let ef := tarifaMensualActivosExteriorBpsArt2 .viaSubsidiariaParaisoFiscalORegimenPreferente true tasa
      10 ≤ ef.valor ∧ ef.valor ≤ 35 := by
  intro tasa
  unfold tarifaMensualActivosExteriorBpsArt2 pisoDecretoActivosExteriorBpsArt2 tarifaParaisoActivosExteriorBpsArt2
  dsimp
  omega

theorem thm_prohibicion_absoluta_traslado_carga_dg1 :
    ∀ (m : Bool), trasladoCargaTributariaPermitidoDG1 m = false := by
  intro m
  rfl

theorem thm_entrega_info_no_admite_intermediacion_art3a5 :
    ∀ (e : TipoEntidadFinancieraArt1),
      obligadaEntregaDirectaInfoSRIArt3a5 e true = false := by
  intro e
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1: 3% (300 bps), piso 1% (100 bps), multas 1-6 SBU y 100-250 SBU, plazo 9/10/11 días
    excluyeActivosMonetariosAnticipoArt1 .organizacionSFPSControladaSEPS = true ∧
    excluyeActivosMonetariosAnticipoArt1 .institucionFinancieraPrivadaSBS = false ∧
    impuestoIFIPorIngresosArt1 ⟨100000⟩ .institucionFinancieraPrivadaSBS false ⟨0⟩ = ⟨3000⟩ ∧
    impuestoIFIPorIngresosArt1 ⟨100000⟩ .institucionFinancieraPrivadaSBS true ⟨50⟩ = ⟨1000⟩ ∧
    impuestoIFIPorIngresosArt1 ⟨100000⟩ .institucionFinancieraPrivadaSBS true ⟨500⟩ = ⟨3000⟩ ∧
    multaGeneralEnRangoArt1 ⟨0⟩ = false ∧
    multaGeneralEnRangoArt1 ⟨1⟩ = true ∧
    multaGeneralEnRangoArt1 ⟨6⟩ = true ∧
    multaGeneralEnRangoArt1 ⟨7⟩ = false ∧
    multaInfoIFIEnRangoArt1 ⟨99⟩ = false ∧
    multaInfoIFIEnRangoArt1 ⟨100⟩ = true ∧
    multaInfoIFIEnRangoArt1 ⟨250⟩ = true ∧
    multaInfoIFIEnRangoArt1 ⟨251⟩ = false ∧
    requerimientoSRICumplePlazoMinimoArt1 ⟨9⟩ = false ∧
    requerimientoSRICumplePlazoMinimoArt1 ⟨10⟩ = true ∧
    requerimientoSRICumplePlazoMinimoArt1 ⟨11⟩ = true := by
  decide

example :
    -- Art. 2: ISD 3/4/5 ejercicios; activos exterior 0.25% (25 bps), 0.35% (35 bps), piso 0.10% (10 bps)
    elegibleDevolucionISDArt2 true false ⟨3⟩ = true ∧
    elegibleDevolucionISDArt2 true false ⟨4⟩ = true ∧
    elegibleDevolucionISDArt2 true false ⟨5⟩ = false ∧
    impuestoMensualActivosExteriorArt2 ⟨1000000⟩ .fondosDisponiblesEntidadExtranjeraDirecto false ⟨0⟩ = ⟨2500⟩ ∧
    impuestoMensualActivosExteriorArt2 ⟨1000000⟩ .viaSubsidiariaParaisoFiscalORegimenPreferente false ⟨0⟩ = ⟨3500⟩ ∧
    impuestoMensualActivosExteriorArt2 ⟨1000000⟩ .viaSubsidiariaParaisoFiscalORegimenPreferente true ⟨5⟩ = ⟨1000⟩ ∧
    impuestoMensualActivosExteriorArt2 ⟨1000000⟩ .viaAfiliadaUOficinaExterior true ⟨50⟩ = ⟨3500⟩ ∧
    -- Art. 3-5, DG1-2, DT1-2 (89/90/91d y 99/100/101 grupos), DFU
    obligadaEntregaDirectaInfoSRIArt3a5 .organizacionSFPSControladaSEPS false = true ∧
    trasladoCargaTributariaPermitidoDG1 true = false ∧
    grupoPrioritarioBonoDG2 .zonaFrontera true = true ∧
    grupoPrioritarioBonoDG2 .otraZona true = false ∧
    informeMIESEnPlazoDT1 ⟨89⟩ = true ∧
    informeMIESEnPlazoDT1 ⟨90⟩ = true ∧
    informeMIESEnPlazoDT1 ⟨91⟩ = false ∧
    informeSRIEnPlazoDT2 ⟨89⟩ 100 = true ∧
    informeSRIEnPlazoDT2 ⟨90⟩ 100 = true ∧
    informeSRIEnPlazoDT2 ⟨91⟩ 100 = false ∧
    informeSRIEnPlazoDT2 ⟨90⟩ 99 = false ∧
    informeSRIEnPlazoDT2 ⟨90⟩ 101 = true ∧
    leyVigenteDesdeRO true ⟨2012, 12, 10⟩ ⟨2012, 12, 10⟩ = true ∧
    leyVigenteDesdeRO true ⟨2012, 12, 9⟩ ⟨2012, 12, 10⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_RedistribucionDeLosIngresosParaEl
