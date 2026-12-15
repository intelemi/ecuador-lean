-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor

namespace LeyesEc.Ejecutable.A1.Coplafip

open LeyesEc.Ejecutable

def slugCoplafip : String := "codigo-organico-de-planificacion-y-finanzas-publicas"

/-- Causas constitucionales tasadas de excepción a la regla de egresos permanentes (art. 177-innum-2, P1-10). -/
inductive CausaExcepcionEgresoPermanente where
  | ninguna
  | salud
  | educacion
  | justicia
  deriving Repr, DecidableEq, BEq

def cumpleReglaEgresosPermanentes (ingresosPermanentes egresosPermanentes : Nat)
    (causa : CausaExcepcionEgresoPermanente) (calificadaPorAutoridadCompetente : Bool) : Bool :=
  (egresosPermanentes ≤ ingresosPermanentes) ||
  (causa != .ninguna && calificadaPorAutoridadCompetente)

/-- Régimen cerrado de límite de endeudamiento consolidado SPNF y Seguridad Social (P1-09, P2-03).
    DT 26ª fija hitos exactos: 57 % hasta 2025, 45 % hasta 2030, y 40 % desde 2032 en adelante.
    Para el año intermedio 2031 la DT 26ª no fija un techo puntual separado, devolviendo `none`. -/
def limiteDeudaPermanentePB : Nat := 4000

inductive RegimenDeudaSPNF where
  | permanente40
  | transitorioDT26 (anio : Nat)
  deriving Repr, DecidableEq, BEq

def limiteDeudaTransitorioPB (anio : Nat) : Option Nat :=
  if anio ≤ 2025 then some 5700
  else if anio ≤ 2030 then some 4500
  else if anio ≥ 2032 then some 4000
  else none

def limiteDeudaDeRegimen : RegimenDeudaSPNF → Option Nat
  | .permanente40 => some limiteDeudaPermanentePB
  | .transitorioDT26 anio => limiteDeudaTransitorioPB anio

/-- Evalúa cumplimiento de deuda consolidada sobre régimen cerrado; rechaza PIB = 0 o año 2031 indeterminado. -/
def cumpleLimiteDeudaSPNF (deudaCentavos pibCentavos : Nat) (reg : RegimenDeudaSPNF) : Option Bool :=
  if pibCentavos == 0 then none
  else
    (limiteDeudaDeRegimen reg).map (fun limPB => deudaCentavos * 10000 ≤ pibCentavos * limPB)

/-- Freno preventivo de deuda (art. 177 innumerado 25 COPLAFIP, P1-09):
    se activa al superar estrictamente el 95 % del límite o cuando la política de gestión de riesgos lo determine. -/
def activaFrenoDeuda95 (deudaCentavos limiteDeudaCentavos : Nat) (politicaRiesgosActiva : Bool) : Bool :=
  politicaRiesgosActiva || (deudaCentavos * 100 > limiteDeudaCentavos * 95)

def plazoMaxTesoreriaFrenoDias : Nat := 360

def operacionPermitidaBajoFreno (incrementaSaldoNeto esTesoreria : Bool) (plazoDias : Nat) : Bool :=
  (!incrementaSaldoNeto) && esTesoreria && (plazoDias ≤ plazoMaxTesoreriaFrenoDias)

/-- Límites de endeudamiento de GAD (art. 177 innumerado 4 COPLAFIP, P1-10):
    general 200 % saldo / 25 % servicio; ampliación potestativa a 300 % / 40 % solo para agua potable,
    alcantarillado y manejo integral de desechos sólidos con habilitación del proyecto. -/
inductive DestinoDeudaGAD where
  | general
  | aguaAlcantarilladoDesechos (autorizacionAmpliacion : Bool)
  deriving Repr, DecidableEq, BEq

def cumpleLimitesGAD (saldoDeuda servicioAnual ingresosSinDeuda : Nat) (destino : DestinoDeudaGAD) : Bool :=
  let ampliado :=
    match destino with
    | .general => false
    | .aguaAlcantarilladoDesechos aut => aut
  let maxSaldoPct := if ampliado then 300 else 200
  let maxServPct := if ampliado then 40 else 25
  (saldoDeuda * 100 ≤ ingresosSinDeuda * maxSaldoPct) &&
  (servicioAnual * 100 ≤ ingresosSinDeuda * maxServPct)

/-- Modificaciones presupuestarias del PGE por el ente rector (art. 118 COPLAFIP, P1-10):
    tope ACUMULADO del 5 % (salvo manejo de pasivos o estado de excepción decretado), siempre con
    financiamiento, respeto a reglas fiscales y sin modificar el límite de endeudamiento aprobado. -/
inductive CausalExcluidaModPGE where
  | ninguna
  | manejoPasivos
  | estadoExcepcionDecretado
  deriving Repr, DecidableEq, BEq

structure CasoModificacionPGE where
  presupuestoAprobadoCentavos : Nat
  incrementosAcumuladosComputablesCentavos : Nat
  nuevoIncrementoCentavos : Nat
  causalExcluida : CausalExcluidaModPGE := .ninguna
  cuentaConFinanciamiento : Bool := true
  respetaReglasFiscales : Bool := true
  respetaLimiteEndeudamiento : Bool := true
  deriving Repr, DecidableEq, BEq

def limiteModificacionEjecutivoPB : Nat := 500
def plazoInformeAsambleaDias : Nat := 60
def plazoProformaReeleccionDias : Nat := 30
def plazoMedidasCorrectivasDias : Nat := 30

def modificacionEjecutivoPermitida (c : CasoModificacionPGE) : Bool :=
  c.cuentaConFinanciamiento &&
  c.respetaReglasFiscales &&
  c.respetaLimiteEndeudamiento &&
  (c.causalExcluida != .ninguna ||
    ((c.incrementosAcumuladosComputablesCentavos + c.nuevoIncrementoCentavos) * 10000 ≤
     c.presupuestoAprobadoCentavos * limiteModificacionEjecutivoPB))

theorem coplafip_regla_oro_sin_excepcion (ing egr : Nat) (cal : Bool) :
    cumpleReglaEgresosPermanentes ing egr .ninguna cal = true ↔ egr ≤ ing := by
  have hne : (CausaExcepcionEgresoPermanente.ninguna != CausaExcepcionEgresoPermanente.ninguna) = false := by decide
  simp [cumpleReglaEgresosPermanentes, hne]

theorem coplafip_convergencia_deuda_monotona (a1 a2 lim1 lim2 : Nat)
    (h : a1 ≤ a2)
    (h1 : limiteDeudaTransitorioPB a1 = some lim1)
    (h2 : limiteDeudaTransitorioPB a2 = some lim2) :
    lim2 ≤ lim1 := by
  unfold limiteDeudaTransitorioPB at h1 h2
  repeat (first | split at h1 | split at h2 | simp_all | omega)

theorem coplafip_dt26_hitos_y_2031 :
    limiteDeudaTransitorioPB 2030 = some 4500 ∧
    limiteDeudaTransitorioPB 2031 = none ∧
    limiteDeudaTransitorioPB 2032 = some 4000 := by
  decide +kernel

theorem coplafip_pib_cero_indeterminado (d : Nat) (reg : RegimenDeudaSPNF) :
    cumpleLimiteDeudaSPNF d 0 reg = none := by
  simp [cumpleLimiteDeudaSPNF]

theorem coplafip_gad_agua_amplia_general (s sv ing : Nat) :
    cumpleLimitesGAD s sv ing .general = true →
    cumpleLimitesGAD s sv ing (.aguaAlcantarilladoDesechos true) = true := by
  unfold cumpleLimitesGAD
  simp
  omega

theorem coplafip_modificacion_acumulada_excede_5pct :
    modificacionEjecutivoPermitida
      { presupuestoAprobadoCentavos := 1000000,
        incrementosAcumuladosComputablesCentavos := 30000,
        nuevoIncrementoCentavos := 30000 } = false := by
  decide +kernel

theorem coplafip_freno_politica_riesgos (d lim : Nat) :
    activaFrenoDeuda95 d lim true = true := by
  simp [activaFrenoDeuda95]

theorem coplafip_freno_impide_incremento_neto (esTes : Bool) (dias : Nat) :
    operacionPermitidaBajoFreno true esTes dias = false := by
  simp [operacionPermitidaBajoFreno]

end LeyesEc.Ejecutable.A1.Coplafip
