import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_PagoMensualDelFondoDeReservaYRegimenSolidario

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley para el Pago Mensual del Fondo de Reserva y Régimen Solidario de Cesantía por Parte del Estado**
(R.O. 644, Suplemento, 29-07-2009; 10/10 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_PagoMensualDelFondoDeReservaYRegimenSolidario

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (10/10 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-para-el-pago-mensual-del-fondo-de-reserva-y-regimen-solidario"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 10
  , fechaVigenciaDesde := 20090729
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
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive SectorLaboralArt2 where
  | privadoDespedido
  | privadoRenunciaOVistoBueno
  | publicoTerminacionUnilateralNoDisciplinaria
  | publicoSeparacionDisciplinaria
  deriving DecidableEq, Repr, BEq

inductive CausalEspecialCesantiaArt2 where
  | ninguna
  | jubilacionOMejoraVejez
  | pensionInvalidezORiesgosTrabajo
  | fallecimientoAfiliado
  deriving DecidableEq, Repr, BEq

structure ResultadoCesantiaArt2 where
  elegible : Bool
  pagoTotalCentavos : CentavosUSD
  subsidioEstadoCentavos : CentavosUSD
  deriving DecidableEq, Repr, BEq

inductive ModalidadFondoReservaArt4 where
  | pagoMensualDirectoEmpleador
  | depositoMensualIESSPorSolicitudEscrita
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def puedeRequerirCesantiaArt1 (enDesempleo : Bool) (cumpleRequisitos : Bool) : Bool :=
  enDesempleo && cumpleRequisitos

def aportacionesMinimasCesantiaArt2 : Meses := ⟨24⟩
def diasCesanteMinimosArt2 : Dias := ⟨60⟩
def multiplicadorRemuneracionArt2 : Nat := 2
def multiplicadorCanastaBasicaArt2 : Nat := 2
def terminoCertificacionInspectorArt2 : Dias := ⟨8⟩

def elegibleRegimenSolidarioArt2 (sector : SectorLaboralArt2)
    (certificadoOTerminacion : Bool) (diasEmisionInspector : Dias) : Bool :=
  certificadoOTerminacion &&
  (match sector with
   | .privadoDespedido =>
       decide (diasEmisionInspector.valor ≤ terminoCertificacionInspectorArt2.valor)
   | .privadoRenunciaOVistoBueno => false
   | .publicoTerminacionUnilateralNoDisciplinaria => true
   | .publicoSeparacionDisciplinaria => false)

def evaluarCesantiaArt2
    (aportaciones : Meses) (diasCesante : Dias)
    (fondoAcumulado ultimaRemuneracion canastaBasica : CentavosUSD)
    (sector : SectorLaboralArt2) (certificadoOTerminacion : Bool) (diasInspector : Dias)
    (causalEspecial : CausalEspecialCesantiaArt2) : ResultadoCesantiaArt2 :=
  match causalEspecial with
  | .jubilacionOMejoraVejez | .pensionInvalidezORiesgosTrabajo | .fallecimientoAfiliado =>
      { elegible := true, pagoTotalCentavos := fondoAcumulado, subsidioEstadoCentavos := ⟨0⟩ }
  | .ninguna =>
      if aportaciones.valor < aportacionesMinimasCesantiaArt2.valor ||
         diasCesante.valor < diasCesanteMinimosArt2.valor then
        { elegible := false, pagoTotalCentavos := ⟨0⟩, subsidioEstadoCentavos := ⟨0⟩ }
      else
        let dobleRem := multiplicadorRemuneracionArt2 * ultimaRemuneracion.valor
        if fondoAcumulado.valor > dobleRem then
          { elegible := true, pagoTotalCentavos := fondoAcumulado, subsidioEstadoCentavos := ⟨0⟩ }
        else if elegibleRegimenSolidarioArt2 sector certificadoOTerminacion diasInspector then
          let diferencia := dobleRem - fondoAcumulado.valor
          let topeSubsidio := multiplicadorCanastaBasicaArt2 * canastaBasica.valor
          let subsidio := Nat.min diferencia topeSubsidio
          { elegible := true
          , pagoTotalCentavos := ⟨fondoAcumulado.valor + subsidio⟩
          , subsidioEstadoCentavos := ⟨subsidio⟩ }
        else
          { elegible := true, pagoTotalCentavos := fondoAcumulado, subsidioEstadoCentavos := ⟨0⟩ }

def devolucionMensualConstruccionArt3 (trabajadorConstruccion : Bool)
    (_numeroAportaciones : Meses) : Bool :=
  trabajadorConstruccion

def modalidadFondoReservaArt4 (solicitoNoRecibirMensual : Bool) : ModalidadFondoReservaArt4 :=
  if solicitoNoRecibirMensual then .depositoMensualIESSPorSolicitudEscrita
  else .pagoMensualDirectoEmpleador

def requierePublicacionSemestralIESSDGU (mesesPeriodo : Meses) : Bool :=
  decide (mesesPeriodo.valor == 6)

def bpsFondoReservaMensualDT1 : PuntosBase := ⟨833⟩

def montoFondoReservaMensualDT1 (remuneracionAportacion : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase remuneracionAportacion.valor bpsFondoReservaMensualDT1⟩

def exentoTributosYAportesDT1 : Bool := true

def duracionRetiroTransitorioAniosDT2 : Anios := ⟨2⟩
def aportacionesMinimasRetiroDT2 : Meses := ⟨24⟩
def plazoReglamentoIESSDT2 : Dias := ⟨30⟩

def procedeRetiroTransitorioDT2 (aniosDesdePromulgacion : Anios) (aportacionesMensuales : Meses)
    (porcentajeSolicitado : PuntosBase) : Bool :=
  decide (aniosDesdePromulgacion.valor ≤ duracionRetiroTransitorioAniosDT2.valor) &&
  decide (aportacionesMensuales.valor ≥ aportacionesMinimasRetiroDT2.valor) &&
  decide (porcentajeSolicitado.valor ≤ 10000)

def reglamentoIESSDentroPlazoDT2 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoReglamentoIESSDT2.valor)

def plazoTransferenciaIFIDiasDT3 : Dias := ⟨3⟩
def plazoPagoCesantiaSinSolidarioDiasDT3 : Dias := ⟨30⟩

def transferenciaIFIOportunaDT3 (diasHabiles : Dias) : Bool :=
  decide (diasHabiles.valor ≤ plazoTransferenciaIFIDiasDT3.valor)

def pagoCesantiaOportunoDT3 (conSubsidioSolidario : Bool) (diasDesdeEvento : Dias) : Bool :=
  if conSubsidioSolidario then
    decide (diasDesdeEvento.valor ≤ plazoTransferenciaIFIDiasDT3.valor)
  else
    decide (diasDesdeEvento.valor ≤ plazoPagoCesantiaSinSolidarioDiasDT3.valor)

def rehabilitaTramiteSuspensoDT3 (aportaciones : Meses) (diasCese : Dias) : Bool :=
  decide (aportaciones.valor ≥ aportacionesMinimasCesantiaArt2.valor) &&
  decide (diasCese.valor ≥ diasCesanteMinimosArt2.valor)

def obligaDepositoCausadoConMultasDT4 (pagadoEnTotalidad : Bool) : Bool :=
  !pagadoEnTotalidad

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 10/10
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Sustitución del Art. 283 LSS: prestación por cesantía equivalente al fondo acumulado en cuenta individual por desempleo."
    , funcionesAsociadas := ["puedeRequerirCesantiaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Requisitos de cesantía (24 aportaciones y 60 días cesante), Régimen Solidario hasta 2 remuneraciones con tope de 2 canastas básicas y retiro sin espera por pensión o muerte."
    , funcionesAsociadas := ["aportacionesMinimasCesantiaArt2", "diasCesanteMinimosArt2", "multiplicadorRemuneracionArt2", "multiplicadorCanastaBasicaArt2", "terminoCertificacionInspectorArt2", "elegibleRegimenSolidarioArt2", "evaluarCesantiaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Devolución mensual automática de fondos de reserva a trabajadores de la construcción sin mínimo de aportaciones."
    , funcionesAsociadas := ["devolucionMensualConstruccionArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Reformas a los Arts. 95 y 201 del Código del Trabajo incorporando el pago mensual directo del fondo de reserva."
    , funcionesAsociadas := ["modalidadFondoReservaArt4"] }
  , { unidadId := "disposicion-general-unica"
    , categoria := .regla_determinista
    , resumen := "Publicación semestral por el IESS de informe sobre fondos, inversiones y rentabilidad."
    , funcionesAsociadas := ["requierePublicacionSemestralIESSDGU"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Pago mensual directo del 8,33 % de la remuneración de aportación exento de aportes, impuestos o retenciones."
    , funcionesAsociadas := ["bpsFondoReservaMensualDT1", "montoFondoReservaMensualDT1", "exentoTributosYAportesDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Ventana de 2 años para retiro de hasta 100 % con 24 aportaciones y plazo de 30 días para reglamento del IESS."
    , funcionesAsociadas := ["duracionRetiroTransitorioAniosDT2", "aportacionesMinimasRetiroDT2", "plazoReglamentoIESSDT2", "procedeRetiroTransitorioDT2", "reglamentoIESSDentroPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazos de 3 días laborables (IFI / subsidio estatal) o 30 días sin subsidio, y rehabilitación de trámites con 24 aportes y 60 días."
    , funcionesAsociadas := ["plazoTransferenciaIFIDiasDT3", "plazoPagoCesantiaSinSolidarioDiasDT3", "transferenciaIFIOportunaDT3", "pagoCesantiaOportunoDT3", "rehabilitaTramiteSuspensoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Depósito obligatorio en el IESS de fondos causados hasta la aprobación, bajo multas e intereses."
    , funcionesAsociadas := ["obligaDepositoCausadoConMultasDT4"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia desde su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_disciplinario_sin_subsidio_solidario_art2 :
    ∀ (cert : Bool) (d : Dias),
      elegibleRegimenSolidarioArt2 .publicoSeparacionDisciplinaria cert d = false := by
  intro cert d
  unfold elegibleRegimenSolidarioArt2
  cases cert <;> rfl

theorem thm_subsidio_acotado_dos_canastas_art2 :
    ∀ (ap : Meses) (dc di : Dias) (f r c : CentavosUSD)
      (sec : SectorLaboralArt2) (cert : Bool),
      (evaluarCesantiaArt2 ap dc f r c sec cert di .ninguna).subsidioEstadoCentavos.valor ≤
        2 * c.valor := by
  intro ap dc di f r c sec cert
  unfold evaluarCesantiaArt2 multiplicadorCanastaBasicaArt2
  dsimp
  split
  · exact Nat.zero_le _
  · split
    · exact Nat.zero_le _
    · split
      · exact Nat.min_le_right _ _
      · exact Nat.zero_le _

theorem thm_fallecimiento_retiro_total_sin_espera_art2 :
    ∀ (ap : Meses) (dc di : Dias) (f r c : CentavosUSD)
      (sec : SectorLaboralArt2) (cert : Bool),
      (evaluarCesantiaArt2 ap dc f r c sec cert di .fallecimientoAfiliado).pagoTotalCentavos = f := by
  intro ap dc di f r c sec cert
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    puedeRequerirCesantiaArt1 true true = true ∧
    -- Fronteras Art. 2: 23/24/25 meses, 59/60/61 días, 7/8/9 días inspector, tope 2x remuneración y 2x canasta
    (evaluarCesantiaArt2 ⟨23⟩ ⟨60⟩ ⟨50000⟩ ⟨50000⟩ ⟨80000⟩ .privadoDespedido true ⟨8⟩ .ninguna).elegible = false ∧
    (evaluarCesantiaArt2 ⟨24⟩ ⟨59⟩ ⟨50000⟩ ⟨50000⟩ ⟨80000⟩ .privadoDespedido true ⟨8⟩ .ninguna).elegible = false ∧
    evaluarCesantiaArt2 ⟨24⟩ ⟨60⟩ ⟨50000⟩ ⟨50000⟩ ⟨80000⟩ .privadoDespedido true ⟨7⟩ .ninguna =
      { elegible := true, pagoTotalCentavos := ⟨100000⟩, subsidioEstadoCentavos := ⟨50000⟩ } ∧
    evaluarCesantiaArt2 ⟨24⟩ ⟨60⟩ ⟨50000⟩ ⟨50000⟩ ⟨80000⟩ .privadoDespedido true ⟨8⟩ .ninguna =
      { elegible := true, pagoTotalCentavos := ⟨100000⟩, subsidioEstadoCentavos := ⟨50000⟩ } ∧
    evaluarCesantiaArt2 ⟨24⟩ ⟨60⟩ ⟨50000⟩ ⟨50000⟩ ⟨80000⟩ .privadoDespedido true ⟨9⟩ .ninguna =
      { elegible := true, pagoTotalCentavos := ⟨50000⟩, subsidioEstadoCentavos := ⟨0⟩ } ∧
    -- Tope de 2 canastas (canasta = 20000 -> tope = 40000 < diferencia 50000)
    evaluarCesantiaArt2 ⟨25⟩ ⟨61⟩ ⟨50000⟩ ⟨50000⟩ ⟨20000⟩ .publicoTerminacionUnilateralNoDisciplinaria true ⟨0⟩ .ninguna =
      { elegible := true, pagoTotalCentavos := ⟨90000⟩, subsidioEstadoCentavos := ⟨40000⟩ } ∧
    -- Fondo > 2x remuneración (100001 > 100000)
    evaluarCesantiaArt2 ⟨24⟩ ⟨60⟩ ⟨100001⟩ ⟨50000⟩ ⟨80000⟩ .privadoDespedido true ⟨8⟩ .ninguna =
      { elegible := true, pagoTotalCentavos := ⟨100001⟩, subsidioEstadoCentavos := ⟨0⟩ } ∧
    evaluarCesantiaArt2 ⟨24⟩ ⟨60⟩ ⟨99999⟩ ⟨50000⟩ ⟨80000⟩ .privadoDespedido true ⟨8⟩ .ninguna =
      { elegible := true, pagoTotalCentavos := ⟨100000⟩, subsidioEstadoCentavos := ⟨1⟩ } ∧
    devolucionMensualConstruccionArt3 true ⟨1⟩ = true ∧
    modalidadFondoReservaArt4 false = .pagoMensualDirectoEmpleador ∧
    modalidadFondoReservaArt4 true = .depositoMensualIESSPorSolicitudEscrita ∧
    -- Frontera semestral DGU: 5 / 6 / 7
    requierePublicacionSemestralIESSDGU ⟨5⟩ = false ∧
    requierePublicacionSemestralIESSDGU ⟨6⟩ = true ∧
    requierePublicacionSemestralIESSDGU ⟨7⟩ = false ∧
    -- DT1 8.33 % (833 bps sobre 10000 = 833)
    montoFondoReservaMensualDT1 ⟨10000⟩ = ⟨833⟩ ∧
    exentoTributosYAportesDT1 = true ∧
    -- DT2 fronteras: 1/2/3 años, 23/24/25 meses, 9999/10000/10001 bps, 29/30/31 días
    procedeRetiroTransitorioDT2 ⟨1⟩ ⟨24⟩ ⟨10000⟩ = true ∧
    procedeRetiroTransitorioDT2 ⟨2⟩ ⟨24⟩ ⟨10000⟩ = true ∧
    procedeRetiroTransitorioDT2 ⟨3⟩ ⟨24⟩ ⟨10000⟩ = false ∧
    procedeRetiroTransitorioDT2 ⟨2⟩ ⟨23⟩ ⟨10000⟩ = false ∧
    procedeRetiroTransitorioDT2 ⟨2⟩ ⟨25⟩ ⟨10000⟩ = true ∧
    procedeRetiroTransitorioDT2 ⟨2⟩ ⟨24⟩ ⟨10001⟩ = false ∧
    reglamentoIESSDentroPlazoDT2 ⟨29⟩ = true ∧
    reglamentoIESSDentroPlazoDT2 ⟨30⟩ = true ∧
    reglamentoIESSDentroPlazoDT2 ⟨31⟩ = false ∧
    -- DT3 fronteras: 2/3/4 días y 29/30/31 días
    transferenciaIFIOportunaDT3 ⟨2⟩ = true ∧
    transferenciaIFIOportunaDT3 ⟨3⟩ = true ∧
    transferenciaIFIOportunaDT3 ⟨4⟩ = false ∧
    pagoCesantiaOportunoDT3 true ⟨3⟩ = true ∧
    pagoCesantiaOportunoDT3 true ⟨4⟩ = false ∧
    pagoCesantiaOportunoDT3 false ⟨29⟩ = true ∧
    pagoCesantiaOportunoDT3 false ⟨30⟩ = true ∧
    pagoCesantiaOportunoDT3 false ⟨31⟩ = false ∧
    rehabilitaTramiteSuspensoDT3 ⟨24⟩ ⟨60⟩ = true ∧
    obligaDepositoCausadoConMultasDT4 false = true ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_PagoMensualDelFondoDeReservaYRegimenSolidario
