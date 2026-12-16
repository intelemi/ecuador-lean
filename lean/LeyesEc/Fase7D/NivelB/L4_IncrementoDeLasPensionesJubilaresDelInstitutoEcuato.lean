import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_IncrementoDeLasPensionesJubilaresDelInstitutoEcuato

Formalización pura en Lean 4.36.0 (sin Mathlib, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Incremento de las Pensiones Jubilares del Instituto Ecuatoriano de Seguridad Social - IESS**
(R.O. Suplemento No. 387, 28-07-2004; 11/11 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 1: incremento para pensiones en curso de pago al `31 de diciembre de 2003`; tabla por
    tramos (`≤ USD 200.00` → `+USD 30.00`, `200.01..300.00` → `+USD 25.00`, `> 300.00` → `+USD 20.00`);
    servicio doméstico, operarios y maestros artesanos reciben `50%` (`5000` bps) del incremento.
  - Art. 3: interés de Bonos AGD `3.9%` (`390` bps), Fondo de Solidaridad `USD 25.000.000`,
    ICE cigarrillos rubios `98%` (`9800` bps) y alcohol `32%` (`3200` bps).
  - DG1: prohibición de comodatos a no-estatales salvo salud/educación, con excepción para
    asociaciones/federaciones de jubilados con contratos celebrados hasta `28-07-2004`.
  - DG2, DT1, DT2, DT3: plazos de `90` días, ventana FEIREP `01-08-2004..31-12-2004`, `60` días
    coactiva y `5` días perentorios Bonos AGD.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_IncrementoDeLasPensionesJubilaresDelInstitutoEcuato

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (11/11 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-incremento-de-las-pensiones-jubilares-del-instituto-ecuato"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 11
  , fechaVigenciaDesde := 20040728
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CategoriaPensionadoArt1 where
  | seguroGeneralInvalidezVejezORiesgosTotal
  | domesticoArtesaniaOMaestroArtesano
  | montepioViudedadOrfandad
  | incapacidadParcialPermanente
  | mejoraCivilRetiroMilitarPolicialFerroviario
  deriving DecidableEq, Repr, BEq

inductive DestinatarioComodatoIessDG1 where
  | institucionEstadoSaludOEducacion
  | institucionEstadoOtroFin
  | asociacionJubiladosReconocida
  | entidadPrivadaComercialOPolitica
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def fechaCortePensionesArt1 : FechaCalendario := ⟨2003, 12, 31⟩
def topeTramo1CentavosArt1 : CentavosUSD := ⟨20000⟩
def topeTramo2CentavosArt1 : CentavosUSD := ⟨30000⟩
def incTramo1CentavosArt1 : CentavosUSD := ⟨3000⟩
def incTramo2CentavosArt1 : CentavosUSD := ⟨2500⟩
def incTramo3CentavosArt1 : CentavosUSD := ⟨2000⟩
def factorDomesticoArtesaniaBpsArt1 : PuntosBase := ⟨5000⟩

def incrementoTablaGeneralArt1 (pensionMensualCentavos : CentavosUSD) : CentavosUSD :=
  if pensionMensualCentavos.valor ≤ topeTramo1CentavosArt1.valor then incTramo1CentavosArt1
  else if pensionMensualCentavos.valor ≤ topeTramo2CentavosArt1.valor then incTramo2CentavosArt1
  else incTramo3CentavosArt1

def incrementoPensionElegibleArt1 (fechaInicioPago : FechaCalendario)
    (cat : CategoriaPensionadoArt1) (pensionMensualCentavos : CentavosUSD) : CentavosUSD :=
  if !fechaLe fechaInicioPago fechaCortePensionesArt1 then ⟨0⟩
  else
    let base := incrementoTablaGeneralArt1 pensionMensualCentavos
    match cat with
    | .seguroGeneralInvalidezVejezORiesgosTotal => base
    | .domesticoArtesaniaOMaestroArtesano =>
      ⟨aplicarPuntosBase base.valor factorDomesticoArtesaniaBpsArt1⟩
    | .montepioViudedadOrfandad => base
    | .incapacidadParcialPermanente => base
    | .mejoraCivilRetiroMilitarPolicialFerroviario => base

def responsablePagoSiFaltaTransferenciaArt2 (transferenciaBceRecibida : Bool) : Bool :=
  transferenciaBceRecibida

def tasaInteresBonosAgdBpsArt3 : PuntosBase := ⟨390⟩
def aporteFondoSolidaridadUsdArt3 : DolaresUSD := ⟨25000000⟩
def tarifaIceCigarrillosRubiosBpsArt3 : PuntosBase := ⟨9800⟩
def tarifaIceAlcoholBpsArt3 : PuntosBase := ⟨3200⟩

def cumpleParametrosFinanciamientoArt3
    (interesAgdBps iceCigarrillosBps iceAlcoholBps : PuntosBase)
    (aporteFondoSolidaridad : DolaresUSD) : Bool :=
  decide (interesAgdBps.valor == tasaInteresBonosAgdBpsArt3.valor) &&
  decide (aporteFondoSolidaridad.valor ≥ aporteFondoSolidaridadUsdArt3.valor) &&
  decide (iceCigarrillosBps.valor == tarifaIceCigarrillosRubiosBpsArt3.valor) &&
  decide (iceAlcoholBps.valor == tarifaIceAlcoholBpsArt3.valor)

def afectacionExclusivaIceYRemanenteArt4
    (participeRecibeRentaAdicional remanenteAFondoPensiones : Bool) : Bool :=
  !participeRecibeRentaAdicional && remanenteAFondoPensiones

def fechaLimiteContratosJubiladosDG1 : FechaCalendario := ⟨2004, 7, 28⟩

def comodatoInmuebleIessValidoDG1 (dest : DestinatarioComodatoIessDG1)
    (fechaContrato : FechaCalendario) (finesComercialesOPoliticos : Bool) : Bool :=
  match dest with
  | .institucionEstadoSaludOEducacion => true
  | .institucionEstadoOtroFin => false
  | .asociacionJubiladosReconocida =>
    !finesComercialesOPoliticos && fechaLe fechaContrato fechaLimiteContratosJubiladosDG1
  | .entidadPrivadaComercialOPolitica => false

def plazoRevisionContratosDiasDG2 : Dias := ⟨90⟩

def revisionContratosEnPlazoDG2 (diasDesdeExpedicion : Dias) (subastaAFondoPensiones : Bool) : Bool :=
  subastaAFondoPensiones && decide (diasDesdeExpedicion.valor ≤ plazoRevisionContratosDiasDG2.valor)

def pagoDeudaEstadoSegunLoretfDG3 (cumpleLoretf : Bool) : Bool :=
  cumpleLoretf

def fechaInicioFeirepDT1 : FechaCalendario := ⟨2004, 8, 1⟩
def fechaFinFeirepDT1 : FechaCalendario := ⟨2004, 12, 31⟩

def financiamientoFeirepEnVentanaDT1 (fechaPago : FechaCalendario) : Bool :=
  fechaEnVentana fechaPago fechaInicioFeirepDT1 fechaFinFeirepDT1

def plazoJuiciosCoactivosDiasDT2 : Dias := ⟨60⟩

def inicioCoactivasEnPlazoDT2 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoJuiciosCoactivosDiasDT2.valor)

def terminoReestructuracionAgdDiasDT3 : Dias := ⟨5⟩

def reestructuracionAgdEnTerminoDT3 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ terminoReestructuracionAgdDiasDT3.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaPublicacion : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacion.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 11/11
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Incremento de pensiones en curso al 31-12-2003 con tabla de tres tramos ($30/$25/$20) y 50 % para doméstico y artesanía."
    , funcionesAsociadas := ["incrementoTablaGeneralArt1", "incrementoPensionElegibleArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Pago conjunto mediante cuenta en BCE y responsabilidad subsidiaria del Ministerio de Economía y Finanzas."
    , funcionesAsociadas := ["responsablePagoSiFaltaTransferenciaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Financiamiento: Bonos AGD al 3.9 %, USD 25.000.000 del Fondo de Solidaridad e ICE 98 % cigarrillos rubios / 32 % alcohol."
    , funcionesAsociadas := ["cumpleParametrosFinanciamientoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Afectación exclusiva del incremento del ICE al IESS sin rentas adicionales a partícipes y capitalización del remanente."
    , funcionesAsociadas := ["afectacionExclusivaIceYRemanenteArt4"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_derrotable
    , resumen := "Restricción de comodatos a salud/educación estatal, con excepción de asociaciones de jubilados hasta 28-07-2004 sin fines políticos ni comerciales."
    , funcionesAsociadas := ["comodatoInmuebleIessValidoDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Subasta de activos improductivos para capitalizar el Fondo de Pensiones y plazo de 90 días para revisar contratos de inmuebles."
    , funcionesAsociadas := ["revisionContratosEnPlazoDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Obligación de pago estricto de la deuda estatal al IESS conforme a la LORETF."
    , funcionesAsociadas := ["pagoDeudaEstadoSegunLoretfDG3"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Financiamiento complementario con cargo al FEIREP del 1 de agosto al 31 de diciembre de 2004."
    , funcionesAsociadas := ["financiamientoFeirepEnVentanaDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días para iniciar juicios coactivos por mora de aportes bajo destitución automática."
    , funcionesAsociadas := ["inicioCoactivasEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Término perentorio de 5 días para reestructurar los Bonos del Estado AGD en poder del BCE."
    , funcionesAsociadas := ["reestructuracionAgdEnTerminoDT3"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia a partir de su promulgación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_incremento_general_acotado_art1 :
    ∀ (p : CentavosUSD),
      2000 ≤ (incrementoTablaGeneralArt1 p).valor ∧
      (incrementoTablaGeneralArt1 p).valor ≤ 3000 := by
  intro p
  unfold incrementoTablaGeneralArt1 incTramo1CentavosArt1 incTramo2CentavosArt1 incTramo3CentavosArt1
  split
  · decide
  · split <;> decide

theorem thm_pension_posterior_2003_sin_incremento_art1 :
    ∀ (f : FechaCalendario) (c : CategoriaPensionadoArt1) (p : CentavosUSD),
      fechaAEntero f > 20031231 →
      incrementoPensionElegibleArt1 f c p = ⟨0⟩ := by
  intro f c p hf
  unfold incrementoPensionElegibleArt1 fechaLe fechaCortePensionesArt1 fechaAEntero at *
  have hnot : ¬ (f.anio * 10000 + f.mes * 100 + f.dia ≤ 2003 * 10000 + 12 * 100 + 31) := by omega
  simp [hnot]

theorem thm_comodato_privado_prohibido_dg1 :
    ∀ (f : FechaCalendario) (cp : Bool),
      comodatoInmuebleIessValidoDG1 .entidadPrivadaComercialOPolitica f cp = false := by
  intro f cp
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 1: fecha corte 2003-12-31, tramos 20000 / 30000 centavos, incrementos 3000/2500/2000 y 50 %
    incrementoPensionElegibleArt1 ⟨2003, 12, 31⟩ .seguroGeneralInvalidezVejezORiesgosTotal ⟨19999⟩ = ⟨3000⟩ ∧
    incrementoPensionElegibleArt1 ⟨2003, 12, 31⟩ .seguroGeneralInvalidezVejezORiesgosTotal ⟨20000⟩ = ⟨3000⟩ ∧
    incrementoPensionElegibleArt1 ⟨2003, 12, 31⟩ .seguroGeneralInvalidezVejezORiesgosTotal ⟨20001⟩ = ⟨2500⟩ ∧
    incrementoPensionElegibleArt1 ⟨2003, 12, 31⟩ .seguroGeneralInvalidezVejezORiesgosTotal ⟨29999⟩ = ⟨2500⟩ ∧
    incrementoPensionElegibleArt1 ⟨2003, 12, 31⟩ .seguroGeneralInvalidezVejezORiesgosTotal ⟨30000⟩ = ⟨2500⟩ ∧
    incrementoPensionElegibleArt1 ⟨2003, 12, 31⟩ .seguroGeneralInvalidezVejezORiesgosTotal ⟨30001⟩ = ⟨2000⟩ ∧
    incrementoPensionElegibleArt1 ⟨2003, 12, 31⟩ .domesticoArtesaniaOMaestroArtesano ⟨20000⟩ = ⟨1500⟩ ∧
    incrementoPensionElegibleArt1 ⟨2003, 12, 31⟩ .domesticoArtesaniaOMaestroArtesano ⟨25000⟩ = ⟨1250⟩ ∧
    incrementoPensionElegibleArt1 ⟨2003, 12, 31⟩ .domesticoArtesaniaOMaestroArtesano ⟨35000⟩ = ⟨1000⟩ ∧
    aplicarPuntosBase 10000 factorDomesticoArtesaniaBpsArt1 = 5000 ∧
    incrementoPensionElegibleArt1 ⟨2004, 1, 1⟩ .seguroGeneralInvalidezVejezORiesgosTotal ⟨15000⟩ = ⟨0⟩ ∧
    -- Art. 2 y Art. 3: 390 bps, 25000000 USD, 9800 bps, 3200 bps
    responsablePagoSiFaltaTransferenciaArt2 true = true ∧
    cumpleParametrosFinanciamientoArt3 ⟨389⟩ ⟨9800⟩ ⟨3200⟩ ⟨25000000⟩ = false ∧
    cumpleParametrosFinanciamientoArt3 ⟨390⟩ ⟨9800⟩ ⟨3200⟩ ⟨25000000⟩ = true ∧
    cumpleParametrosFinanciamientoArt3 ⟨391⟩ ⟨9800⟩ ⟨3200⟩ ⟨25000000⟩ = false ∧
    cumpleParametrosFinanciamientoArt3 ⟨390⟩ ⟨9799⟩ ⟨3200⟩ ⟨25000000⟩ = false ∧
    cumpleParametrosFinanciamientoArt3 ⟨390⟩ ⟨9801⟩ ⟨3200⟩ ⟨25000000⟩ = false ∧
    cumpleParametrosFinanciamientoArt3 ⟨390⟩ ⟨9800⟩ ⟨3199⟩ ⟨25000000⟩ = false ∧
    cumpleParametrosFinanciamientoArt3 ⟨390⟩ ⟨9800⟩ ⟨3201⟩ ⟨25000000⟩ = false ∧
    cumpleParametrosFinanciamientoArt3 ⟨390⟩ ⟨9800⟩ ⟨3200⟩ ⟨24999999⟩ = false ∧
    cumpleParametrosFinanciamientoArt3 ⟨390⟩ ⟨9800⟩ ⟨3200⟩ ⟨25000001⟩ = true ∧
    afectacionExclusivaIceYRemanenteArt4 false true = true ∧
    -- DG1: 2004-07-28, DG2: 90 días (89/90/91), DG3
    comodatoInmuebleIessValidoDG1 .institucionEstadoSaludOEducacion ⟨2005, 1, 1⟩ false = true ∧
    comodatoInmuebleIessValidoDG1 .asociacionJubiladosReconocida ⟨2004, 7, 28⟩ false = true ∧
    comodatoInmuebleIessValidoDG1 .asociacionJubiladosReconocida ⟨2004, 7, 29⟩ false = false ∧
    revisionContratosEnPlazoDG2 ⟨89⟩ true = true ∧
    revisionContratosEnPlazoDG2 ⟨90⟩ true = true ∧
    revisionContratosEnPlazoDG2 ⟨91⟩ true = false ∧
    pagoDeudaEstadoSegunLoretfDG3 true = true ∧
    -- DT1: 2004-08-01..2004-12-31, DT2: 60d (59/60/61), DT3: 5d (4/5/6), DFU
    financiamientoFeirepEnVentanaDT1 ⟨2004, 7, 31⟩ = false ∧
    financiamientoFeirepEnVentanaDT1 ⟨2004, 8, 1⟩ = true ∧
    financiamientoFeirepEnVentanaDT1 ⟨2004, 12, 31⟩ = true ∧
    financiamientoFeirepEnVentanaDT1 ⟨2005, 1, 1⟩ = false ∧
    inicioCoactivasEnPlazoDT2 ⟨59⟩ = true ∧
    inicioCoactivasEnPlazoDT2 ⟨60⟩ = true ∧
    inicioCoactivasEnPlazoDT2 ⟨61⟩ = false ∧
    reestructuracionAgdEnTerminoDT3 ⟨4⟩ = true ∧
    reestructuracionAgdEnTerminoDT3 ⟨5⟩ = true ∧
    reestructuracionAgdEnTerminoDT3 ⟨6⟩ = false ∧
    leyVigenteDesdeRO true ⟨10⟩ ⟨10⟩ = true ∧
    leyVigenteDesdeRO true ⟨9⟩ ⟨10⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_IncrementoDeLasPensionesJubilaresDelInstitutoEcuato
