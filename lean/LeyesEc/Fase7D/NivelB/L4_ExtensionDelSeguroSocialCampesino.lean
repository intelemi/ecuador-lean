import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_ExtensionDelSeguroSocialCampesino

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos)
de la **Ley de Extensión del Seguro Social Campesino**
(R.O. 124, 20-11-1981; última reforma 16-07-1987; 19/19 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 3 fija el auxilio para funerales en `25 %` (`2500` bps) del SMV agrícola y la pensión
    de invalidez total y permanente del jefe de familia en `75 %` (`7500` bps) por `12` meses/año.
  - Art. 4 establece la escala decreciente edad/años de aportes para pensión de vejez:
    `65–70` años → `10` años; `71` → `9`; `72` → `8`; `73` → `7`; `74` → `6`; `≥ 75` → `5` años.
  - Art. 5 exige mínimo `60` imposiciones mensuales para pensión de invalidez.
  - Art. 6 eleva aportes en `1 %` (`100` bps) prorrateado en `0.30 %` (`30` bps) Estado,
    `0.35 %` (`35` bps) asalariados, `0.35 %` (`35` bps) empleadores; aporte jefe de familia `1 %` (`100` bps).
  - Art. 12 consta en el corpus con `estado = "inconstitucional"`, por lo que se clasifica
    como `.no_operativa` con `funcionesAsociadas := []`.
  - Disposiciones Transitorias Primera (`50 %` en `1982`, `62.5 %` en `1983–1986`) y Tercera
    (`180` días para contabilidad propia) se modelan con sus umbrales exactos.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_ExtensionDelSeguroSocialCampesino

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (19/19 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-extension-del-seguro-social-campesino"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 19
  , fechaVigenciaDesde := 19811120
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
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive VinculoCampesinoArt1 where
  | miembroOrganizacionCampesina
  | familiaCampesinoAfiliado
  | campesinoVoluntarioIndependiente
  deriving DecidableEq, Repr, BEq

inductive PrestacionSaludArt2 where
  | enfermedad
  | maternidad
  | atencionOdontologica
  deriving DecidableEq, Repr, BEq

inductive SistemaFinancieroArt9 where
  | reparto
  | capitalizacion
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1 y Art. 2
def protegidoSeguroCampesinoArt1 (vinculo : VinculoCampesinoArt1) (manifestoVoluntadSiIndep : Bool) : Bool :=
  match vinculo with
  | .miembroOrganizacionCampesina => true
  | .familiaCampesinoAfiliado => true
  | .campesinoVoluntarioIndependiente => manifestoVoluntadSiIndep

def cubrePrestacionFamiliarArt2 (familiaAfiliada : Bool) (_p : PrestacionSaludArt2) : Bool :=
  familiaAfiliada

-- Art. 3: 25 % funeral (2500 bps), 75 % invalidez total permanente (7500 bps), 12 mensualidades
def tasaAuxilioFuneralesBpsArt3 : PuntosBase := ⟨2500⟩
def tasaPensionInvalidezBpsArt3 : PuntosBase := ⟨7500⟩
def mensualidadesAnualesArt3 : Nat := 12

def calcularAuxilioFuneralesArt3 (miembroAfiliado : Bool) (smvAgricola : Nat) : Nat :=
  if miembroAfiliado then aplicarPuntosBase smvAgricola tasaAuxilioFuneralesBpsArt3 else 0

def calcularPensionInvalidezMensualArt3 (esJefeFamilia invalidezTotalPermanente : Bool) (smvAgricola : Nat) : Nat :=
  if esJefeFamilia && invalidezTotalPermanente then
    aplicarPuntosBase smvAgricola tasaPensionInvalidezBpsArt3
  else 0

def calcularPensionInvalidezAnualArt3 (esJefeFamilia invalidezTotalPermanente : Bool) (smvAgricola : Nat) : Nat :=
  calcularPensionInvalidezMensualArt3 esJefeFamilia invalidezTotalPermanente smvAgricola * mensualidadesAnualesArt3

-- Art. 4: escala vejez 65-70/10, 71/9, 72/8, 73/7, 74/6, >=75/5
def aniosAporteRequeridosVejezArt4 (edad : Anios) : Option Anios :=
  if edad.valor < 65 then none
  else if edad.valor ≤ 70 then some ⟨10⟩
  else if edad.valor == 71 then some ⟨9⟩
  else if edad.valor == 72 then some ⟨8⟩
  else if edad.valor == 73 then some ⟨7⟩
  else if edad.valor == 74 then some ⟨6⟩
  else some ⟨5⟩

def tieneDerechoPensionVejezArt4
    (esJefeFamilia : Bool) (edad aniosAportesCampesino : Anios) : Bool :=
  if !esJefeFamilia then false
  else
    match aniosAporteRequeridosVejezArt4 edad with
    | none => false
    | some req => decide (aniosAportesCampesino.valor ≥ req.valor)

-- Art. 5: mínimo 60 imposiciones mensuales
def minimoImposicionesInvalidezArt5 : Meses := ⟨60⟩

def cumpleImposicionesInvalidezArt5 (imposicionesMensuales : Meses) : Bool :=
  decide (imposicionesMensuales.valor ≥ minimoImposicionesInvalidezArt5.valor)

-- Art. 6 y Art. 7: 0.30 % Estado + 0.35 % asalariados + 0.35 % empleadores = 1.00 %; jefe familia 1.00 %
def tasaAporteEstadoBpsArt6 : PuntosBase := ⟨30⟩
def tasaAporteAsalariadosBpsArt6 : PuntosBase := ⟨35⟩
def tasaAporteEmpleadoresBpsArt6 : PuntosBase := ⟨35⟩
def tasaAporteJefeFamiliaBpsArt6 : PuntosBase := ⟨100⟩

def sumaAporteAdicionalIESSBpsArt6 : PuntosBase :=
  ⟨tasaAporteEstadoBpsArt6.valor + tasaAporteAsalariadosBpsArt6.valor + tasaAporteEmpleadoresBpsArt6.valor⟩

def calcularAporteJefeFamiliaArt6 (smvGeneral : Nat) : Nat :=
  aplicarPuntosBase smvGeneral tasaAporteJefeFamiliaBpsArt6

def pagoEstadoValidoArt7 (enEfectivo dentroEjercicioPresupuestario consolidaDeuda : Bool) : Bool :=
  enEfectivo && dentroEjercicioPresupuestario && !consolidaDeuda

-- Art. 8, Art. 9 y Art. 10
def administracionContabilidadPropiaArt8 (administraComisionNacional contabilidadSeparada : Bool) : Bool :=
  administraComisionNacional && contabilidadSeparada

def sistemaFinancieroPorPrestacionArt9 (esPensionInvalidezOVejez : Bool) : SistemaFinancieroArt9 :=
  if esPensionInvalidezOVejez then .capitalizacion else .reparto

def aportesComputablesArt10 (_sonSimultaneos : Bool) (aportesRegimenCampesino : Nat) : Nat :=
  aportesRegimenCampesino

-- Art. 11, Art. 13, Art. 14, Art. 15 y Art. 16
def designacionDirectorValidaArt11 (designadoPorConsejoSuperiorIESS : Bool) : Bool :=
  designadoPorConsejoSuperiorIESS

def resolucionComisionValidaArt13 (aprobadaComision sometidaConsejoSuperiorIESS : Bool) : Bool :=
  aprobadaComision && sometidaConsejoSuperiorIESS

def adquisicionPrioritariaValidaArt14 (independienteOtrosProgramas conCargoPresupuestoCampesino : Bool) : Bool :=
  independienteOtrosProgramas && conCargoPresupuestoCampesino

def tasaRendimientoTransferibleArt15 (indiceOperacion indiceMasAltoIESS : PuntosBase) : Bool :=
  decide (indiceOperacion.valor == indiceMasAltoIESS.valor)

def consideraAportacionesPreviasArt16 (aportesModalidadAnterior : Nat) : Bool :=
  aportesModalidadAnterior > 0

-- Disposiciones Transitorias
def porcentajeTransitorio1982BpsDT1 : PuntosBase := ⟨5000⟩
def porcentajeTransitorio1983a1986BpsDT1 : PuntosBase := ⟨6250⟩

def pensionTransitoriaDT1 (anio : Nat) (pensionBase : Nat) : Nat :=
  if anio < 1982 then pensionBase
  else if anio == 1982 then aplicarPuntosBase pensionBase porcentajeTransitorio1982BpsDT1
  else if anio ≤ 1986 then aplicarPuntosBase pensionBase porcentajeTransitorio1983a1986BpsDT1
  else pensionBase

def reservaInicialSucresDT2 : Nat := 100000000

def reservaInicialValidaDT2 (montoAsignadoSucres : Nat) (deUtilidades1981 : Bool) : Bool :=
  deUtilidades1981 && decide (montoAsignadoSucres ≥ reservaInicialSucresDT2)

def plazoContabilidadPropiaDiasDT3 : Dias := ⟨180⟩

def contabilidadOrganizadaEnPlazoDT3 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoContabilidadPropiaDiasDT3.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 19/19
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Cobertura del Seguro Social Campesino a miembros de organizaciones campesinas, sus familias y campesinos voluntarios."
    , funcionesAsociadas := ["protegidoSeguroCampesinoArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Extensión de prestaciones de enfermedad, maternidad y atención odontológica a toda la familia campesina afiliada."
    , funcionesAsociadas := ["cubrePrestacionFamiliarArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Auxilio para funerales (25 % SMV agrícola) y pensión de invalidez total permanente del jefe de familia (75 % SMV agrícola × 12)."
    , funcionesAsociadas := ["tasaAuxilioFuneralesBpsArt3", "tasaPensionInvalidezBpsArt3", "mensualidadesAnualesArt3", "calcularAuxilioFuneralesArt3", "calcularPensionInvalidezMensualArt3", "calcularPensionInvalidezAnualArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Escala de pensión por vejez del jefe de familia (65–70 años: 10 aportes; 71: 9; 72: 8; 73: 7; 74: 6; ≥75: 5) sin suma con otros regímenes."
    , funcionesAsociadas := ["aniosAporteRequeridosVejezArt4", "tieneDerechoPensionVejezArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Requisito mínimo de 60 imposiciones mensuales en el sistema para acceder a pensión de invalidez."
    , funcionesAsociadas := ["minimoImposicionesInvalidezArt5", "cumpleImposicionesInvalidezArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Incremento de 1 % al IESS (0.30 % Estado, 0.35 % asalariados, 0.35 % empleadores) y aporte de 1 % SMV por jefe de familia."
    , funcionesAsociadas := ["tasaAporteEstadoBpsArt6", "tasaAporteAsalariadosBpsArt6", "tasaAporteEmpleadoresBpsArt6", "tasaAporteJefeFamiliaBpsArt6", "sumaAporteAdicionalIESSBpsArt6", "calcularAporteJefeFamiliaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Pago en efectivo de la contribución estatal dentro del ejercicio presupuestario con prohibición de consolidar obligaciones pendientes."
    , funcionesAsociadas := ["pagoEstadoValidoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Administración de fondos y organización de contabilidad propia por la Comisión Nacional del Seguro Social Campesino."
    , funcionesAsociadas := ["administracionContabilidadPropiaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Sistema de reparto para salud y funerales, y sistema de capitalización para pensiones de invalidez y vejez."
    , funcionesAsociadas := ["sistemaFinancieroPorPrestacionArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Prohibición de sumar aportaciones simultáneas para el otorgamiento de las prestaciones."
    , funcionesAsociadas := ["aportesComputablesArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Creación de la Dirección Nacional del Seguro Social Campesino y designación de su titular por el Consejo Superior del IESS."
    , funcionesAsociadas := ["designacionDirectorValidaArt11"] }
  , { unidadId := "art-12"
    , categoria := .no_operativa
    , resumen := "Disposición declarada inconstitucional (integración original de la Comisión Nacional del Seguro Social Campesino)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de política, plan anual, presupuesto y convenios sujetas a aprobación final del Consejo Superior del IESS."
    , funcionesAsociadas := ["resolucionComisionValidaArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Autorización de adquisiciones prioritarias e independientes del programa con cargo al presupuesto del Seguro Social Campesino."
    , funcionesAsociadas := ["adquisicionPrioritariaValidaArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Transferencia de rendimiento de reservas conforme al más alto índice de rentabilidad logrado por el IESS."
    , funcionesAsociadas := ["tasaRendimientoTransferibleArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Reconocimiento de aportaciones previas efectuadas bajo la modalidad anterior del Seguro Social Campesino."
    , funcionesAsociadas := ["consideraAportacionesPreviasArt16"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Gradualidad de pago de pensiones: 50 % en 1982 y 62.5 % en el período 1983–1986."
    , funcionesAsociadas := ["porcentajeTransitorio1982BpsDT1", "porcentajeTransitorio1983a1986BpsDT1", "pensionTransitoriaDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Aportación inicial de S/. 100,000,000 de utilidades de 1981 para reservas matemáticas del programa."
    , funcionesAsociadas := ["reservaInicialSucresDT2", "reservaInicialValidaDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 180 días para organizar la contabilidad propia del Seguro Social Campesino."
    , funcionesAsociadas := ["plazoContabilidadPropiaDiasDT3", "contabilidadOrganizadaEnPlazoDT3"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_menor_65_sin_pension_vejez_art4 :
    ∀ (jefe : Bool) (edad ap : Anios),
      edad.valor < 65 →
      tieneDerechoPensionVejezArt4 jefe edad ap = false := by
  intro jefe edad ap h65
  unfold tieneDerechoPensionVejezArt4 aniosAporteRequeridosVejezArt4
  cases jefe with
  | false => rfl
  | true => simp [h65]

theorem thm_menos_60_imposiciones_sin_invalidez_art5 :
    ∀ (m : Meses),
      m.valor < 60 →
      cumpleImposicionesInvalidezArt5 m = false := by
  intro m hlt
  unfold cumpleImposicionesInvalidezArt5 minimoImposicionesInvalidezArt5
  dsimp
  exact decide_eq_false (by omega)

theorem thm_suma_aportes_art6_100_bps :
    sumaAporteAdicionalIESSBpsArt6.valor = 100 := by
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    protegidoSeguroCampesinoArt1 .miembroOrganizacionCampesina false = true ∧
    cubrePrestacionFamiliarArt2 true .maternidad = true ∧
    -- Art. 3: tasas exactas 2500 bps, 7500 bps, 12 mensualidades
    calcularAuxilioFuneralesArt3 true 10000 = 2500 ∧
    calcularPensionInvalidezMensualArt3 true true 10000 = 7500 ∧
    calcularPensionInvalidezAnualArt3 true true 10000 = 90000 ∧
    -- Art. 4 fronteras exactas: 64/65, 70/71, 71/72, 72/73, 73/74, 74/75 y aportes x-1/x/x+1
    tieneDerechoPensionVejezArt4 true ⟨64⟩ ⟨10⟩ = false ∧
    tieneDerechoPensionVejezArt4 true ⟨65⟩ ⟨9⟩ = false ∧
    tieneDerechoPensionVejezArt4 true ⟨65⟩ ⟨10⟩ = true ∧
    tieneDerechoPensionVejezArt4 true ⟨70⟩ ⟨9⟩ = false ∧
    tieneDerechoPensionVejezArt4 true ⟨70⟩ ⟨10⟩ = true ∧
    tieneDerechoPensionVejezArt4 true ⟨71⟩ ⟨8⟩ = false ∧
    tieneDerechoPensionVejezArt4 true ⟨71⟩ ⟨9⟩ = true ∧
    tieneDerechoPensionVejezArt4 true ⟨72⟩ ⟨7⟩ = false ∧
    tieneDerechoPensionVejezArt4 true ⟨72⟩ ⟨8⟩ = true ∧
    tieneDerechoPensionVejezArt4 true ⟨73⟩ ⟨6⟩ = false ∧
    tieneDerechoPensionVejezArt4 true ⟨73⟩ ⟨7⟩ = true ∧
    tieneDerechoPensionVejezArt4 true ⟨74⟩ ⟨5⟩ = false ∧
    tieneDerechoPensionVejezArt4 true ⟨74⟩ ⟨6⟩ = true ∧
    tieneDerechoPensionVejezArt4 true ⟨75⟩ ⟨4⟩ = false ∧
    tieneDerechoPensionVejezArt4 true ⟨75⟩ ⟨5⟩ = true ∧
    tieneDerechoPensionVejezArt4 true ⟨76⟩ ⟨5⟩ = true ∧
    -- Art. 5 frontera 59/60/61 imposiciones
    cumpleImposicionesInvalidezArt5 ⟨59⟩ = false ∧
    cumpleImposicionesInvalidezArt5 ⟨60⟩ = true ∧
    cumpleImposicionesInvalidezArt5 ⟨61⟩ = true ∧
    -- Art. 6 tasas exactas 30 + 35 + 35 = 100 bps, jefe familia 100 bps
    tasaAporteEstadoBpsArt6.valor = 30 ∧
    tasaAporteAsalariadosBpsArt6.valor = 35 ∧
    tasaAporteEmpleadoresBpsArt6.valor = 35 ∧
    calcularAporteJefeFamiliaArt6 10000 = 100 ∧
    -- Art. 7 - 16
    pagoEstadoValidoArt7 true true false = true ∧
    administracionContabilidadPropiaArt8 true true = true ∧
    sistemaFinancieroPorPrestacionArt9 true = .capitalizacion ∧
    aportesComputablesArt10 true 12 = 12 ∧
    designacionDirectorValidaArt11 true = true ∧
    resolucionComisionValidaArt13 true true = true ∧
    adquisicionPrioritariaValidaArt14 true true = true ∧
    tasaRendimientoTransferibleArt15 ⟨1200⟩ ⟨1200⟩ = true ∧
    consideraAportacionesPreviasArt16 1 = true ∧
    -- DT1 fronteras 1981/1982/1983/1986/1987 y tasas 5000/6250 bps
    pensionTransitoriaDT1 1981 10000 = 10000 ∧
    pensionTransitoriaDT1 1982 10000 = 5000 ∧
    pensionTransitoriaDT1 1983 10000 = 6250 ∧
    pensionTransitoriaDT1 1986 10000 = 6250 ∧
    pensionTransitoriaDT1 1987 10000 = 10000 ∧
    -- DT2 y DT3 fronteras 179/180/181 días
    reservaInicialValidaDT2 99999999 true = false ∧
    reservaInicialValidaDT2 100000000 true = true ∧
    contabilidadOrganizadaEnPlazoDT3 ⟨179⟩ = true ∧
    contabilidadOrganizadaEnPlazoDT3 ⟨180⟩ = true ∧
    contabilidadOrganizadaEnPlazoDT3 ⟨181⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_ExtensionDelSeguroSocialCampesino
