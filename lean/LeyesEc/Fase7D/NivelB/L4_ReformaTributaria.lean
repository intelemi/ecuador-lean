import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_ReformaTributaria

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Reforma Tributaria**
(R.O. S. 325, 14-05-2001; última reforma 14-07-2025; 28/28 unidades).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 4, Disposición General Segunda y Disposición Transitoria Cuarta tienen estado `inconstitucional` / `derogado` en el corpus, por lo que se clasifican como `.no_operativa` con `funcionesAsociadas := []`.
  - Art. 6: permanencia turística o tránsito aduanero `≤ 3` meses; exención de 1 vehículo por chofer profesional; vehículos 100 % eléctricos de uso particular (excluye motos).
  - Art. 7: rebaja del `80 %` (`8000` bps) del impuesto causado para servicio público restante y carga/transporte productivo de `≥ 1` tonelada.
  - Art. 9: rebaja en base imponible del `70 %` (`7000` bps) de 1 fracción básica para adultos mayores (1 vehículo/titular) y `100 %` (`10000` bps) de 1 fracción básica para personas con discapacidad (1 vehículo/titular).
  - Art. 10: pago proporcional por meses restantes si adquisición de vehículo nuevo ocurre desde el segundo trimestre (mes `≥ 4`).
  - Art. 13: transferencia del SRI a la Cuenta Corriente Única en máximo `24` horas.
  - Art. 13-2: bloqueo de catastro tras `3` años sin registro/matriculación y baja tras `3` años continuos de bloqueo.
  - Art. 62: compensación presupuestaria hasta `110 %` (`11000` bps) de lo percibido en `2001` (con exclusiones enumeradas).
  - DG1: cuantía inferior a USD `20` (`2000` centavos) habilita mecanismos especiales de cobro.
  - DG3: reporte de motorización hasta el `30` de noviembre de cada año.
  - DT3: prórroga de `1` año al plazo de la Ley 99-41.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_ReformaTributaria

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (28/28 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-reforma-tributaria"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 28
  , fechaVigenciaDesde := 20010514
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
  , "art-13-1"
  , "art-13-2"
  , "art-13-3"
  , "art-60"
  , "art-61"
  , "art-62"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-final-unica"
  , "disposicion-reformatoria-ley-2006-66-art-2"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CategoriaExencionVehicularArt6 where
  | entidadPublicaNoEmpresa
  | turismoOTransitoAduanero
  | choferProfesionalUOperadora
  | cruzRojaSolcaBeneficencia
  | electricoParticularCeroEmisiones
  | otroGravado
  deriving DecidableEq, Repr, BEq

inductive CausalNoSujecionArt13_1 where
  | ninguna
  | incautadoEntreEmbargoYRemate
  | eliminadoRegistroUnicoVehicular
  deriving DecidableEq, Repr, BEq

inductive EstadoCatastroVehicularArt13_2 where
  | activo
  | bloqueadoTemporalmente
  | dadoDeBaja
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt5TablaTarifas : FormalisationBoundary :=
  { unidadId := "art-5"
  , conceptoIndeterminado := "Tabla progresiva de tarifa sobre la base imponible vehicular"
  , motivoAbstencion :=
      "La unidad consolidada remite a la tabla tarifaria no transcrita en el cuerpo textual de la unidad y vinculada al avalúo del Art. 4 declarado inconstitucional."
  , autoridadInterprete := "Servicio de Rentas Internas y legislador tributario"
  }

-- ============================================================================
-- 4. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1, 2, 3
def esObjetoImpuestoVehicularArt1 (motorizado transporteTerrestre : Bool) : Bool :=
  motorizado && transporteTerrestre

def sujetoActivoEsEstadoPorSRIArt2 (administraSRI : Bool) : Bool :=
  administraSRI

def esSujetoPasivoArt3 (propietarioVehiculo : Bool) (motorizado transporteTerrestre : Bool) : Bool :=
  propietarioVehiculo && esObjetoImpuestoVehicularArt1 motorizado transporteTerrestre

-- Art. 5 (función estructural de aplicación tarifaria)
def impuestoCausadoTarifaArt5 (baseImponible tarifaBps : Nat) : Nat :=
  (baseImponible * tarifaBps) / 10000

-- Art. 6
def maxMesesPermanenciaTurismoArt6 : Meses := ⟨3⟩
def maxVehiculosExentosPorTitularArt6 : Nat := 1

def estaExentoImpuestoVehicularArt6
    (cat : CategoriaExencionVehicularArt6)
    (esEmpresaPublica : Bool)
    (mesesPermanencia : Meses)
    (cantidadVehiculosTitular : Nat)
    (tieneAutogeneracionCombustion esMoto : Bool) : Bool :=
  match cat with
  | .entidadPublicaNoEmpresa => !esEmpresaPublica
  | .turismoOTransitoAduanero => decide (mesesPermanencia.valor ≤ maxMesesPermanenciaTurismoArt6.valor)
  | .choferProfesionalUOperadora => decide (cantidadVehiculosTitular ≤ maxVehiculosExentosPorTitularArt6)
  | .cruzRojaSolcaBeneficencia => true
  | .electricoParticularCeroEmisiones => !tieneAutogeneracionCombustion && !esMoto
  | .otroGravado => false

-- Art. 7 y 8
def porcentajeRebajaVehicularBpsArt7 : PuntosBase := ⟨8000⟩
def tonelajeMinimoCargaProductivaArt7 : Nat := 1

def impuestoConRebajaArt7
    (impuestoCausado : Nat)
    (esServicioPublicoNoExento : Bool)
    (usoExclusivoProductivoComercial : Bool)
    (toneladasCapacidad : Nat) : Nat :=
  let aplica := esServicioPublicoNoExento ||
    (usoExclusivoProductivoComercial && decide (toneladasCapacidad ≥ tonelajeMinimoCargaProductivaArt7))
  if aplica then
    let rebaja := aplicarPuntosBase impuestoCausado porcentajeRebajaVehicularBpsArt7
    impuestoCausado - rebaja
  else
    impuestoCausado

def esServicioPublicoArt8 (prestaTransportePasajerosOCarga percibeContraprestacion : Bool) : Bool :=
  prestaTransportePasajerosOCarga && percibeContraprestacion

-- Art. 9
def rebajaAdultoMayorBpsArt9 : PuntosBase := ⟨7000⟩
def maxVehiculosRebajaEspecialArt9 : Nat := 1

def rebajaBaseImponibleAdultoMayorArt9
    (fraccionBasicaCero : Nat) (vehiculosAplicados : Nat) : Nat :=
  if decide (vehiculosAplicados ≤ maxVehiculosRebajaEspecialArt9) then
    aplicarPuntosBase fraccionBasicaCero rebajaAdultoMayorBpsArt9
  else 0

def rebajaBaseImponibleDiscapacidadArt9
    (fraccionBasicaCero : Nat) (vehiculosAplicados : Nat) : Nat :=
  if decide (vehiculosAplicados ≤ maxVehiculosRebajaEspecialArt9) then
    fraccionBasicaCero
  else 0

-- Art. 10, 11, 12, 13
def mesInicioSegundoTrimestreArt10 : Nat := 4
def mesesDelAnioArt10 : Nat := 12

def impuestoProporcionalVehiculoNuevoArt10 (impuestoAnual mesAdquisicion : Nat) : Nat :=
  if decide (mesAdquisicion ≥ mesInicioSegundoTrimestreArt10) && decide (mesAdquisicion ≤ mesesDelAnioArt10) then
    let mesesRestantes := mesesDelAnioArt10 + 1 - mesAdquisicion
    (impuestoAnual * mesesRestantes) / mesesDelAnioArt10
  else
    impuestoAnual

def generaInteresMoraArt11 (pagoOportuno : Bool) : Bool :=
  !pagoOportuno

def baseDatosAdministradaPorSRIArt12 (elaboraSRI : Bool) : Bool :=
  elaboraSRI

def maxHorasTransferenciaCuentaUnicaArt13 : Horas := ⟨24⟩

def transferenciaOportunaTesoroArt13 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ maxHorasTransferenciaCuentaUnicaArt13.valor)

-- Art. 13-1, 13-2, 13-3
def sujetoAPagoPeriodoArt13_1
    (causal : CausalNoSujecionArt13_1) (notificadoAlSRI : Bool) : Bool :=
  match causal with
  | .ninguna => true
  | .incautadoEntreEmbargoYRemate => !notificadoAlSRI
  | .eliminadoRegistroUnicoVehicular => !notificadoAlSRI

def aniosSinMovimientoBloqueoArt13_2 : Anios := ⟨3⟩
def aniosBloqueoParaBajaArt13_2 : Anios := ⟨3⟩

def evaluarEstadoCatastroArt13_2
    (perdidaDefinitiva : Bool)
    (aniosSinTransaccion aniosBloqueadoContinuo : Anios) : EstadoCatastroVehicularArt13_2 :=
  if perdidaDefinitiva || decide (aniosBloqueadoContinuo.valor ≥ aniosBloqueoParaBajaArt13_2.valor) then
    .dadoDeBaja
  else if decide (aniosSinTransaccion.valor ≥ aniosSinMovimientoBloqueoArt13_2.valor) then
    .bloqueadoTemporalmente
  else
    .activo

def prescripcionSuspendidaArt13_3 (elementosVerificables : Bool) : Bool :=
  !elementosVerificables

-- Art. 60, 61, 62
def aplicaReformaLegalArt60 (vigente : Bool) : Bool :=
  vigente

def impuestoDerogadoArt61 (incluidoEnListado : Bool) : Bool :=
  incluidoEnListado

def topeCompensacionBpsArt62 : PuntosBase := ⟨11000⟩

def montoMaximoCompensacionArt62 (valorPercibido2001 : Nat) (esExcepcionArt62 : Bool) : Nat :=
  if esExcepcionArt62 then 0
  else aplicarPuntosBase valorPercibido2001 topeCompensacionBpsArt62

-- Disposiciones
def topeCuantiaMecanismoEspecialCentavosDG1 : CentavosUSD := ⟨2000⟩

def habilitaMecanismoCobroEspecialDG1 (cuantia : CentavosUSD) : Bool :=
  decide (cuantia.valor < topeCuantiaMecanismoEspecialCentavosDG1.valor)

def fechaLimiteReporteMotorizacionDG3 (anio : Nat) : FechaCalendario :=
  ⟨anio, 11, 30⟩

def reporteMotorizacionEnPlazoDG3 (anio : Nat) (fechaReporte : FechaCalendario) : Bool :=
  fechaLe fechaReporte (fechaLimiteReporteMotorizacionDG3 anio)

def puedeDarDeBajaActasSinSoporteDT1 (cuentaConInformeFirmaAuditora : Bool) : Bool :=
  cuentaConInformeFirmaAuditora

def mantieneRegimenAnteriorDT2 (fechaPresentacion fechaPublicacion : FechaCalendario) : Bool :=
  fechaLt fechaPresentacion fechaPublicacion

def aniosProrrogaDT3 : Anios := ⟨1⟩

def plazoProrrogadoAniosDT3 (aniosOriginales : Anios) : Anios :=
  ⟨aniosOriginales.valor + aniosProrrogaDT3.valor⟩

def fechaInicioAplicacionRentaDFU : FechaCalendario := ⟨2001, 1, 1⟩

def aplicaRegimenImpuestoRentaDFU (fechaIngreso : FechaCalendario) : Bool :=
  fechaLe fechaInicioAplicacionRentaDFU fechaIngreso

def sujetaAControlYPrevalenciaDR2006 (controlCGE : Bool) : Bool :=
  controlCGE

-- ============================================================================
-- 5. Clasificación exhaustiva 28/28
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del impuesto anual sobre la propiedad de vehículos motorizados de transporte terrestre."
    , funcionesAsociadas := ["esObjetoImpuestoVehicularArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Designación del Estado como sujeto activo y administración por el SRI."
    , funcionesAsociadas := ["sujetoActivoEsEstadoPorSRIArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Definición de propietarios de vehículos gravados como sujetos pasivos."
    , funcionesAsociadas := ["esSujetoPasivoArt3"] }
  , { unidadId := "art-4"
    , categoria := .no_operativa
    , resumen := "Base imponible declarada inconstitucional (Resolución 0023-04-TC) sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-5"
    , categoria := .regla_mixta
    , resumen := "Aplicación de tabla tarifaria sobre la base imponible."
    , funcionesAsociadas := ["impuestoCausadoTarifaArt5", "fronteraArt5TablaTarifas"] }
  , { unidadId := "art-6"
    , categoria := .regla_derrotable
    , resumen := "Exenciones objetivas y subjetivas: sector público no empresarial, turismo ≤3 meses, choferes (1 vehículo), entidades benéficas y eléctricos 100%."
    , funcionesAsociadas := ["estaExentoImpuestoVehicularArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Rebaja del 80% del impuesto causado para servicio público no exento y transporte productivo de ≥1 tonelada."
    , funcionesAsociadas := ["impuestoConRebajaArt7"] }
  , { unidadId := "art-8"
    , categoria := .definicion
    , resumen := "Definición de vehículo destinado al servicio público por contraprestación de pasaje o flete."
    , funcionesAsociadas := ["esServicioPublicoArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Rebaja especial del 70% de fracción básica para adultos mayores y de 1 fracción básica para personas con discapacidad (1 vehículo)."
    , funcionesAsociadas := ["rebajaBaseImponibleAdultoMayorArt9", "rebajaBaseImponibleDiscapacidadArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Oportunidad de pago previo a matriculación o desaduanización y prorrateo mensual desde el segundo trimestre."
    , funcionesAsociadas := ["impuestoProporcionalVehiculoNuevoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Devengo de intereses de mora del Código Tributario por pago extemporáneo."
    , funcionesAsociadas := ["generaInteresMoraArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Atribución del SRI para elaborar y alimentar la base de datos vehicular."
    , funcionesAsociadas := ["baseDatosAdministradaPorSRIArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Depósito en cuenta del SRI en BCE y transferencia a Cuenta Corriente Única en máximo 24 horas."
    , funcionesAsociadas := ["transferenciaOportunaTesoroArt13"] }
  , { unidadId := "art-13-1"
    , categoria := .regla_derrotable
    , resumen := "No sujeción durante incautación entre embargo y remate o eliminación del Registro Único Vehicular notificada al SRI."
    , funcionesAsociadas := ["sujetoAPagoPeriodoArt13_1"] }
  , { unidadId := "art-13-2"
    , categoria := .regla_determinista
    , resumen := "Bloqueo temporal tras 3 años sin movimiento y baja definitiva tras 3 años continuos bloqueado o pérdida definitiva."
    , funcionesAsociadas := ["evaluarEstadoCatastroArt13_2"] }
  , { unidadId := "art-13-3"
    , categoria := .regla_determinista
    , resumen := "Suspensión de prescripción mientras no puedan verificarse los elementos de la obligación tributaria."
    , funcionesAsociadas := ["prescripcionSuspendidaArt13_3"] }
  , { unidadId := "art-60"
    , categoria := .regla_determinista
    , resumen := "Reformas puntuales a la Ley 56 y al Decreto Ley 05."
    , funcionesAsociadas := ["aplicaReformaLegalArt60"] }
  , { unidadId := "art-61"
    , categoria := .regla_determinista
    , resumen := "Derogatoria expresa de doce tributos y leyes precedentes."
    , funcionesAsociadas := ["impuestoDerogadoArt61"] }
  , { unidadId := "art-62"
    , categoria := .regla_derrotable
    , resumen := "Compensación presupuestaria hasta por el 110% de valores de 2001 y regla municipal."
    , funcionesAsociadas := ["montoMaximoCompensacionArt62"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Mecanismos especiales de cobro para obligaciones tributarias inferiores a USD 20."
    , funcionesAsociadas := ["habilitaMecanismoCobroEspecialDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .no_operativa
    , resumen := "Disposición general segunda derogada en 2007."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Deber anual de fabricantes e importadores de reportar motorización al SRI hasta el 30 de noviembre."
    , funcionesAsociadas := ["reporteMotorizacionEnPlazoDG3"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Baja de obligaciones sin soporte de ex-Dirección General de Rentas previo informe de firma auditora."
    , funcionesAsociadas := ["puedeDarDeBajaActasSinSoporteDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Ultraactividad procesal de peticiones y recursos presentados antes de la publicación de la ley."
    , funcionesAsociadas := ["mantieneRegimenAnteriorDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Prórroga por un año adicional al plazo de la Disposición Transitoria Cuarta de la Ley 99-41."
    , funcionesAsociadas := ["plazoProrrogadoAniosDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .no_operativa
    , resumen := "Disposición transitoria cuarta derogada en 2007."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia desde publicación en Registro Oficial y aplicación de Impuesto a la Renta desde 1 de enero de 2001."
    , funcionesAsociadas := ["aplicaRegimenImpuestoRentaDFU"] }
  , { unidadId := "disposicion-reformatoria-ley-2006-66-art-2"
    , categoria := .regla_determinista
    , resumen := "Control externo de la Contraloría General del Estado y prevalencia jerárquica especial."
    , funcionesAsociadas := ["sujetaAControlYPrevalenciaDR2006"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_moto_electrica_no_exenta_art6 :
    ∀ (meses veh : Nat),
      estaExentoImpuestoVehicularArt6 .electricoParticularCeroEmisiones false ⟨meses⟩ veh false true = false := by
  intro meses veh
  rfl

theorem thm_rebaja_80_reduce_impuesto_art7 :
    ∀ (imp ton : Nat) (pub prod : Bool),
      impuestoConRebajaArt7 imp pub prod ton ≤ imp := by
  intro imp ton pub prod
  unfold impuestoConRebajaArt7
  dsimp only
  split
  · exact Nat.sub_le _ _
  · exact Nat.le_refl _

theorem thm_rebaja_discapacidad_mayor_o_igual_adulto_mayor_art9 :
    ∀ (fb veh : Nat),
      rebajaBaseImponibleAdultoMayorArt9 fb veh ≤ rebajaBaseImponibleDiscapacidadArt9 fb veh := by
  intro fb veh
  unfold rebajaBaseImponibleAdultoMayorArt9 rebajaBaseImponibleDiscapacidadArt9
  split
  · unfold aplicarPuntosBase rebajaAdultoMayorBpsArt9
    have hmul : fb * 7000 ≤ 10000 * fb := by omega
    exact Nat.div_le_of_le_mul hmul
  · exact Nat.le_refl 0

theorem thm_perdida_definitiva_siempre_baja_art13_2 :
    ∀ (a1 a2 : Anios),
      evaluarEstadoCatastroArt13_2 true a1 a2 = .dadoDeBaja := by
  intro a1 a2
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    esObjetoImpuestoVehicularArt1 true true = true ∧
    sujetoActivoEsEstadoPorSRIArt2 true = true ∧
    esSujetoPasivoArt3 true true true = true ∧
    impuestoCausadoTarifaArt5 10000 150 = 150 ∧
    -- Art. 6 fronteras: meses turismo 2/3/4, chofer vehículos 0/1/2
    estaExentoImpuestoVehicularArt6 .turismoOTransitoAduanero false ⟨2⟩ 1 false false = true ∧
    estaExentoImpuestoVehicularArt6 .turismoOTransitoAduanero false ⟨3⟩ 1 false false = true ∧
    estaExentoImpuestoVehicularArt6 .turismoOTransitoAduanero false ⟨4⟩ 1 false false = false ∧
    estaExentoImpuestoVehicularArt6 .choferProfesionalUOperadora false ⟨1⟩ 0 false false = true ∧
    estaExentoImpuestoVehicularArt6 .choferProfesionalUOperadora false ⟨1⟩ 1 false false = true ∧
    estaExentoImpuestoVehicularArt6 .choferProfesionalUOperadora false ⟨1⟩ 2 false false = false ∧
    estaExentoImpuestoVehicularArt6 .electricoParticularCeroEmisiones false ⟨1⟩ 1 false false = true ∧
    -- Art. 7 y 8 fronteras: rebaja 8000 bps (10000 -> 2000), tonelaje 0/1/2
    impuestoConRebajaArt7 10000 false true 0 = 10000 ∧
    impuestoConRebajaArt7 10000 false true 1 = 2000 ∧
    impuestoConRebajaArt7 10000 false true 2 = 2000 ∧
    esServicioPublicoArt8 true true = true ∧
    -- Art. 9 fronteras: 7000 bps sobre 10000 = 7000, vehículos 0/1/2
    rebajaBaseImponibleAdultoMayorArt9 10000 1 = 7000 ∧
    rebajaBaseImponibleAdultoMayorArt9 10000 2 = 0 ∧
    rebajaBaseImponibleDiscapacidadArt9 10000 1 = 10000 ∧
    rebajaBaseImponibleDiscapacidadArt9 10000 2 = 0 ∧
    -- Art. 10 fronteras: mes 3/4/5 y mes 11/12/13
    impuestoProporcionalVehiculoNuevoArt10 1200 3 = 1200 ∧
    impuestoProporcionalVehiculoNuevoArt10 1200 4 = 900 ∧
    impuestoProporcionalVehiculoNuevoArt10 1200 5 = 800 ∧
    impuestoProporcionalVehiculoNuevoArt10 1200 11 = 200 ∧
    impuestoProporcionalVehiculoNuevoArt10 1200 12 = 100 ∧
    impuestoProporcionalVehiculoNuevoArt10 1200 13 = 1200 ∧
    -- Art. 11, 12, 13 (23/24/25 horas)
    generaInteresMoraArt11 false = true ∧
    baseDatosAdministradaPorSRIArt12 true = true ∧
    transferenciaOportunaTesoroArt13 ⟨23⟩ = true ∧
    transferenciaOportunaTesoroArt13 ⟨24⟩ = true ∧
    transferenciaOportunaTesoroArt13 ⟨25⟩ = false ∧
    -- Art. 13-1, 13-2 (2/3/4 años sin transacción y 2/3/4 años bloqueo), 13-3
    sujetoAPagoPeriodoArt13_1 .incautadoEntreEmbargoYRemate true = false ∧
    evaluarEstadoCatastroArt13_2 false ⟨2⟩ ⟨0⟩ = .activo ∧
    evaluarEstadoCatastroArt13_2 false ⟨3⟩ ⟨0⟩ = .bloqueadoTemporalmente ∧
    evaluarEstadoCatastroArt13_2 false ⟨4⟩ ⟨0⟩ = .bloqueadoTemporalmente ∧
    evaluarEstadoCatastroArt13_2 false ⟨0⟩ ⟨2⟩ = .activo ∧
    evaluarEstadoCatastroArt13_2 false ⟨0⟩ ⟨3⟩ = .dadoDeBaja ∧
    evaluarEstadoCatastroArt13_2 false ⟨0⟩ ⟨4⟩ = .dadoDeBaja ∧
    prescripcionSuspendidaArt13_3 false = true ∧
    -- Art. 60, 61, 62 (11000 bps sobre 10000 = 11000)
    aplicaReformaLegalArt60 true = true ∧
    impuestoDerogadoArt61 true = true ∧
    montoMaximoCompensacionArt62 10000 false = 11000 ∧
    -- Disposiciones: DG1 (1999/2000/2001), DG3 (11/30), DT1, DT2, DT3 (1 año), DFU, DR2006
    habilitaMecanismoCobroEspecialDG1 ⟨1999⟩ = true ∧
    habilitaMecanismoCobroEspecialDG1 ⟨2000⟩ = false ∧
    habilitaMecanismoCobroEspecialDG1 ⟨2001⟩ = false ∧
    reporteMotorizacionEnPlazoDG3 2025 ⟨2025, 11, 30⟩ = true ∧
    reporteMotorizacionEnPlazoDG3 2025 ⟨2025, 12, 1⟩ = false ∧
    puedeDarDeBajaActasSinSoporteDT1 true = true ∧
    mantieneRegimenAnteriorDT2 ⟨2001, 5, 13⟩ ⟨2001, 5, 14⟩ = true ∧
    plazoProrrogadoAniosDT3 ⟨2⟩ = ⟨3⟩ ∧
    aplicaRegimenImpuestoRentaDFU ⟨2001, 1, 1⟩ = true ∧
    aplicaRegimenImpuestoRentaDFU ⟨2000, 12, 31⟩ = false ∧
    sujetaAControlYPrevalenciaDR2006 true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_ReformaTributaria
