import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_EspecialDeGratitudYReconocimientoNacionalALosCombati

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos)
de la **Ley Especial de Gratitud y Reconocimiento Nacional a los Combatientes del Conflicto Bélico de 1995**
(R.O. 666, 31-03-1995; 18/18 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 3 fija indemnizaciones únicas de `400` SMV generales para deudos de fallecidos e
    inválidos total-permanentes, y un piso mínimo de `200` SMV para invalidez parcial-permanente.
  - Arts. 4 y 6 fijan pensiones mensuales de montepío e invalidez total-permanente equivalentes a
    la remuneración completa del grado/cargo (o ascenso post mortem/grado), nunca inferior a la de soldado.
  - Art. 7 fija el Bono de Guerra por una sola vez en `20` SMV generales.
  - Art. 8 obliga a cada plantel educativo particular a otorgar `2` becas completas.
  - Art. 15 distribuye desde `1996` los recursos del Fondo hasta `40 %` (`4000` bps) para
    rutas ferroviarias Ibarra–San Lorenzo / Riobamba–Durán y el `60 %` (`6000` bps) para esta Ley.
  - Disposición Transitoria Única fija un plazo máximo de `60` días para liquidar y pagar los beneficios.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_EspecialDeGratitudYReconocimientoNacionalALosCombati

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (18/18 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-especial-de-gratitud-y-reconocimiento-nacional-a-los-combatie"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 18
  , fechaVigenciaDesde := 19950331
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
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CondicionBeneficiarioArt3 where
  | deudosFallecido
  | invalidezTotalPermanente
  | invalidezParcialPermanente
  deriving DecidableEq, Repr, BEq

inductive DestinoBecaArt8 where
  | estatalMinisterioEducacion
  | plantelParticular
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1 y Art. 2
def esHeroeNacional1995Art1 (caidoEnAccion1995 enNominaDecretoEjecutivo : Bool) : Bool :=
  caidoEnAccion1995 && enNominaDecretoEjecutivo

def acreedorBeneficiosConflictoArt2
    (apoyoEnCenepaOFronteBatalla desminadoLimitrofe : Bool)
    (lesionInvalidezOFallecimiento : Bool) : Bool :=
  (apoyoEnCenepaOFronteBatalla || desminadoLimitrofe) && lesionInvalidezOFallecimiento

-- Art. 3: 400 SMV (fallecidos / invalidez total) y mínimo 200 SMV (invalidez parcial)
def indemnizacionFallecidosSMVArt3 : Nat := 400
def indemnizacionInvalidezTotalSMVArt3 : Nat := 400
def pisoInvalidezParcialSMVArt3 : Nat := 200

def indemnizacionMinimaSMVArt3 (cond : CondicionBeneficiarioArt3) (valoracionCuadroISSFA_SMV : Nat) : Nat :=
  match cond with
  | .deudosFallecido => indemnizacionFallecidosSMVArt3
  | .invalidezTotalPermanente => indemnizacionInvalidezTotalSMVArt3
  | .invalidezParcialPermanente => max valoracionCuadroISSFA_SMV pisoInvalidezParcialSMVArt3

-- Art. 4, Art. 5 y Art. 6
def pensionMensualMontepioArt4
    (remuneracionGrado remuneracionPostMortem remuneracionSoldado : Nat) (ascendidoPostMortem : Bool) : Nat :=
  let base := if ascendidoPostMortem then remuneracionPostMortem else remuneracionGrado
  max base remuneracionSoldado

def calidadDeudoValidaArt5 (conformeCodigoCivilYSupletorias : Bool) : Bool :=
  conformeCodigoCivilYSupletorias

def pensionMensualInvalidezArt6
    (remuneracionCargo remuneracionAscenso remuneracionSoldado : Nat) (ascendido : Bool) : Nat :=
  let base := if ascendido then remuneracionAscenso else remuneracionCargo
  max base remuneracionSoldado

-- Art. 7: Bono de Guerra = 20 SMV
def bonoGuerraSMVArt7 : Nat := 20

def calcularBonoGuerraArt7 (combateEfectivoCenepa enListadoComandoConjunto : Bool) (smvGeneral : Nat) : Nat :=
  if combateEfectivoCenepa && enListadoComandoConjunto then smvGeneral * bonoGuerraSMVArt7 else 0

-- Art. 8: 2 becas completas por plantel particular
def becasMinimasPlantelParticularArt8 : Nat := 2

def cumpleCupoBecasArt8 (destino : DestinoBecaArt8) (esHijoCombatienteArt8 : Bool) (becasOtorgadas : Nat) : Bool :=
  if !esHijoCombatienteArt8 then false
  else
    match destino with
    | .estatalMinisterioEducacion => becasOtorgadas > 0
    | .plantelParticular => decide (becasOtorgadas ≥ becasMinimasPlantelParticularArt8)

-- Art. 9 y Art. 10
def procedeViviendaGratuitaArt9 (esConyugeOHerederoFallecido oInvalido : Bool) : Bool :=
  esConyugeOHerederoFallecido || oInvalido

def procedeCondonacionDeudaArt10 (fallecidoOInvalidoPermanente entidadSectorPublico bancoPrivadoAcepta : Bool) : Bool :=
  fallecidoOInvalidoPermanente && (entidadSectorPublico || bancoPrivadoAcepta)

-- Art. 11, Art. 12, Art. 13 y Art. 14
def recibePensionArt6EnCarreraMilitarArt11
    (continuaEnServicioActivo bajaAntesDeTiempoLegal : Bool) : Bool :=
  if continuaEnServicioActivo then false
  else bajaAntesDeTiempoLegal

def acumulableConOtrosBeneficiosArt12 (tieneBeneficiosGeneralesOEspeciales : Bool) : Bool :=
  tieneBeneficiosGeneralesOEspeciales

def interpretacionFavorableISSFAArt13 (calificaYPagaISSFA aplicaNormaMasFavorable : Bool) : Bool :=
  calificaYPagaISSFA && aplicaNormaMasFavorable

def homenajeLocalValidoArt14 (designaLugarPublicoOErigeMonumento : Bool) : Bool :=
  designaLugarPublicoOErigeMonumento

-- Art. 15: desde 1996, tope 40 % (4000 bps) ferrocarriles y 60 % (6000 bps) Ley Gratitud
def topeFerrocarrilesBpsArt15 : PuntosBase := ⟨4000⟩
def cuotaLeyCombatientesBpsArt15 : PuntosBase := ⟨6000⟩

def asignacionFondoLeyDesde1996Art15 (anio : Nat) (recaudacionTotal : Nat) : Nat :=
  if anio ≥ 1996 then aplicarPuntosBase recaudacionTotal cuotaLeyCombatientesBpsArt15
  else 0

def asignacionMaxFerrocarrilesArt15 (anio : Nat) (recaudacionTotal : Nat) : Nat :=
  if anio ≥ 1996 then aplicarPuntosBase recaudacionTotal topeFerrocarrilesBpsArt15
  else 0

-- Art. 16, Disposición Transitoria Única (60 días) y Disposición Final
def financiamientoPanteonNacionalArt16 (creditoBancoEstadoACargoDeudaInterna : Bool) : Bool :=
  creditoBancoEstadoACargoDeudaInterna

def plazoPagoBeneficiosDiasDTU : Dias := ⟨60⟩

def liquidacionYPagoEnPlazoDTU (diasDesdePromulgacion : Dias) : Bool :=
  decide (diasDesdePromulgacion.valor ≤ plazoPagoBeneficiosDiasDTU.valor)

def leyVigenteYPrevalenteDFU (publicadaEnRO prevaleceSobreOposicion : Bool) : Bool :=
  publicadaEnRO && prevaleceSobreOposicion

-- ============================================================================
-- 4. Clasificación exhaustiva 18/18
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Declaratoria de Héroes Nacionales a caídos en enero–marzo de 1995 según nómina de Decreto Ejecutivo."
    , funcionesAsociadas := ["esHeroeNacional1995Art1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Amparo a personal militar, policial, civil, movilizado en combate y desminado limítrofe con invalidez o fallecimiento."
    , funcionesAsociadas := ["acreedorBeneficiosConflictoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Indemnizaciones únicas: 400 SMV a deudos e invalidez total-permanente, y mínimo 200 SMV a invalidez parcial-permanente."
    , funcionesAsociadas := ["indemnizacionFallecidosSMVArt3", "indemnizacionInvalidezTotalSMVArt3", "pisoInvalidezParcialSMVArt3", "indemnizacionMinimaSMVArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Pensión vitalicia mensual de montepío equivalente a remuneración completa o ascenso post mortem, con piso de soldado."
    , funcionesAsociadas := ["pensionMensualMontepioArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Remisión al Código Civil y normas supletorias para determinar la calidad de los deudos."
    , funcionesAsociadas := ["calidadDeudoValidaArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Pensión mensual de invalidez total permanente equivalente a remuneración completa o ascenso, con piso de soldado."
    , funcionesAsociadas := ["pensionMensualInvalidezArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Bono de Guerra único de 20 SMV generales a combatientes efectivos en el Alto Cenepa según listado del Comando Conjunto."
    , funcionesAsociadas := ["bonoGuerraSMVArt7", "calcularBonoGuerraArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Becas educativas del Ministerio de Educación y 2 becas completas obligatorias por cada plantel particular."
    , funcionesAsociadas := ["becasMinimasPlantelParticularArt8", "cumpleCupoBecasArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Provisión de vivienda gratuita por el MIDUVI a cónyuge, herederos de fallecidos y combatientes con invalidez."
    , funcionesAsociadas := ["procedeViviendaGratuitaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Condonación obligatoria de deudas e intereses en sector público y facultativa en banca privada."
    , funcionesAsociadas := ["procedeCondonacionDeudaArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_derrotable
    , resumen := "Opción de permanencia en servicio activo sin pensión de Art. 6, recuperándola si ocurre baja anticipada."
    , funcionesAsociadas := ["recibePensionArt6EnCarreraMilitarArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Compatibilidad y no exclusión respecto de otros beneficios de leyes generales o especiales."
    , funcionesAsociadas := ["acumulableConOtrosBeneficiosArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Competencia de calificación y pago del ISSFA y regla de interpretación supletoria más favorable al beneficiario."
    , funcionesAsociadas := ["interpretacionFavorableISSFAArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Nominación de lugares públicos y erección de monumentos a Héroes Nacionales por consejos provinciales y municipios."
    , funcionesAsociadas := ["homenajeLocalValidoArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Financiamiento desde 1996 con el 60 % del Fondo de Modernización Ferroviaria (hasta 40 % para operación ferroviaria)."
    , funcionesAsociadas := ["topeFerrocarrilesBpsArt15", "cuotaLeyCombatientesBpsArt15", "asignacionFondoLeyDesde1996Art15", "asignacionMaxFerrocarrilesArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Creación del Panteón Nacional de los Héroes de la Patria financiado mediante crédito del Banco del Estado."
    , funcionesAsociadas := ["financiamientoPanteonNacionalArt16"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 60 días desde promulgación para liquidar y pagar los beneficios económicos."
    , funcionesAsociadas := ["plazoPagoBeneficiosDiasDTU", "liquidacionYPagoEnPlazoDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Carácter especial de la ley, prevalencia normativa y vigencia desde publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteYPrevalenteDFU"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_invalidez_parcial_nunca_inferior_200_smv_art3 :
    ∀ (val : Nat),
      indemnizacionMinimaSMVArt3 .invalidezParcialPermanente val ≥ 200 := by
  intro val
  unfold indemnizacionMinimaSMVArt3 pisoInvalidezParcialSMVArt3
  exact Nat.le_max_right val 200

theorem thm_pension_nunca_inferior_soldado_art4_y_6 :
    ∀ (rem asc sold : Nat) (b : Bool),
      pensionMensualMontepioArt4 rem asc sold b ≥ sold ∧
      pensionMensualInvalidezArt6 rem asc sold b ≥ sold := by
  intro rem asc sold b
  unfold pensionMensualMontepioArt4 pensionMensualInvalidezArt6
  exact ⟨Nat.le_max_right _ sold, Nat.le_max_right _ sold⟩

theorem thm_continuar_servicio_activo_excluye_art6_art11 :
    ∀ (baja : Bool),
      recibePensionArt6EnCarreraMilitarArt11 true baja = false := by
  intro baja
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    esHeroeNacional1995Art1 true true = true ∧
    acreedorBeneficiosConflictoArt2 true false true = true ∧
    -- Art. 3 fronteras 199/200/201 y 400 SMV
    indemnizacionMinimaSMVArt3 .deudosFallecido 0 = 400 ∧
    indemnizacionMinimaSMVArt3 .invalidezTotalPermanente 0 = 400 ∧
    indemnizacionMinimaSMVArt3 .invalidezParcialPermanente 199 = 200 ∧
    indemnizacionMinimaSMVArt3 .invalidezParcialPermanente 200 = 200 ∧
    indemnizacionMinimaSMVArt3 .invalidezParcialPermanente 201 = 201 ∧
    -- Art. 4 - 7 (Bono 20 SMV)
    pensionMensualMontepioArt4 300 500 400 true = 500 ∧
    pensionMensualMontepioArt4 300 500 400 false = 400 ∧
    calidadDeudoValidaArt5 true = true ∧
    pensionMensualInvalidezArt6 350 450 400 false = 400 ∧
    calcularBonoGuerraArt7 true true 100 = 2000 ∧
    -- Art. 8 fronteras 1/2/3 becas
    cumpleCupoBecasArt8 .plantelParticular true 1 = false ∧
    cumpleCupoBecasArt8 .plantelParticular true 2 = true ∧
    cumpleCupoBecasArt8 .plantelParticular true 3 = true ∧
    -- Art. 9 - 14
    procedeViviendaGratuitaArt9 true false = true ∧
    procedeCondonacionDeudaArt10 true true false = true ∧
    recibePensionArt6EnCarreraMilitarArt11 false true = true ∧
    acumulableConOtrosBeneficiosArt12 true = true ∧
    interpretacionFavorableISSFAArt13 true true = true ∧
    homenajeLocalValidoArt14 true = true ∧
    -- Art. 15 fronteras 1995/1996/1997 y tasas 6000/4000 bps
    asignacionFondoLeyDesde1996Art15 1995 10000 = 0 ∧
    asignacionFondoLeyDesde1996Art15 1996 10000 = 6000 ∧
    asignacionFondoLeyDesde1996Art15 1997 10000 = 6000 ∧
    asignacionMaxFerrocarrilesArt15 1995 10000 = 0 ∧
    asignacionMaxFerrocarrilesArt15 1996 10000 = 4000 ∧
    -- Art. 16 y Disposiciones (frontera 59/60/61 días)
    financiamientoPanteonNacionalArt16 true = true ∧
    liquidacionYPagoEnPlazoDTU ⟨59⟩ = true ∧
    liquidacionYPagoEnPlazoDTU ⟨60⟩ = true ∧
    liquidacionYPagoEnPlazoDTU ⟨61⟩ = false ∧
    leyVigenteYPrevalenteDFU true true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_EspecialDeGratitudYReconocimientoNacionalALosCombati
