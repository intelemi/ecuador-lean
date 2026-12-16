import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_ConstitucionDeGravamenesYDerechosTendientesAOb

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos)
de la **Ley para la Constitución de Gravámenes y Derechos Tendientes a Obras de Electrificación**
(R.O. 472, 28-11-1977; 19/19 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 3 prohíbe imponer ocupación de suelo sobre edificios urbanos y sus jardines o huertos,
    admitiendo únicamente el tendido por espacio aéreo conforme a requerimientos técnicos.
  - Art. 8 fija multas de `1.000` a `20.000` sucres sancionadas por el Gerente General de INECEL.
  - Art. 13 fija términos procesales de `3` días para conformarse o designar perito y `8` días
    para el informe pericial, prorrogables por otros `8` días por una sola vez (`16` días máximo).
  - Art. 14 concede término de `3` días para apelar ante el Tribunal de lo Contencioso Administrativo.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_ConstitucionDeGravamenesYDerechosTendientesAOb

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (19/19 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-para-la-constitucion-de-gravamenes-y-derechos-tendientes-a-ob"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 19
  , fechaVigenciaDesde := 19771128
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
  , "art-17"
  , "art-18"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ModalidadInstalacionArt2 where
  | postesTorresTransformadores
  | lineasSubterraneas
  | fajaLineasAereas
  deriving DecidableEq, Repr, BEq

inductive TipoPredioArt3 where
  | ruralOTerrenoAbierto
  | edificioUrbanoJardinOHuerto
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Frontera explícita de abstención
-- ============================================================================

def fronteraArt8GravedadDano : FormalisationBoundary :=
  { unidadId := "art-8"
  , conceptoIndeterminado := "Gravedad del hecho y daños causados para graduar multa entre S/. 1.000 y S/. 20.000"
  , motivoAbstencion :=
      "La dosimetría administrativa dentro del rango de 1.000 a 20.000 sucres depende de la apreciación fáctica de la gravedad y daño causado."
  , autoridadInterprete := "Gerente General del ente eléctrico competente (INECEL)"
  }

-- ============================================================================
-- 4. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1, Art. 2 y Art. 3
def gozaDerechoTendidoArt1 (esINECELoEmpresaElectrica dentroCircunscripcion : Bool) : Bool :=
  esINECELoEmpresaElectrica && dentroCircunscripcion

def puedeOcuparTerrenoArt2 (necesarioParaObra : Bool) (_m : ModalidadInstalacionArt2) : Bool :=
  necesarioParaObra

def modalidadPermitidaEnPredioArt3 (predio : TipoPredioArt3) (soloEspacioAereo cumpleReqTecnicos : Bool) : Bool :=
  match predio with
  | .ruralOTerrenoAbierto => true
  | .edificioUrbanoJardinOHuerto => soloEspacioAereo && cumpleReqTecnicos

-- Art. 4, Art. 5 y Art. 6
def caracterForzosoLimitaAIndemnizacionArt4 (declaradoPorEntidad : Bool) : Bool :=
  declaradoPorEntidad

def propietarioCumpleFacilidadesArt5 (permiteIngresoPersonalYMateriales : Bool) : Bool :=
  permiteIngresoPersonalYMateriales

def cruceInfraestructuraValidoArt6 (programadoINECEL aprobadoMinObrasPublicas : Bool) : Bool :=
  programadoINECEL && aprobadoMinObrasPublicas

-- Art. 7, Art. 8 y Art. 9
def constituyeInfraccionPredioArt7
    (obstaculizaOcupacionOTendido impideIngresoOMantenimiento danaInstalaciones desviaUsoTerreno : Bool) : Bool :=
  obstaculizaOcupacionOTendido || impideIngresoOMantenimiento || danaInstalaciones || desviaUsoTerreno

def multaMinSucresArt8 : Nat := 1000
def multaMaxSucresArt8 : Nat := 20000

def multaValidaSucresArt8 (impuestaPorGerenteGeneral : Bool) (montoSucres : Nat) : Bool :=
  impuestaPorGerenteGeneral &&
    decide (multaMinSucresArt8 ≤ montoSucres && montoSucres ≤ multaMaxSucresArt8)

def ingresoMultaCuentaGeneralArt9 (ingresaACuentaGeneralINECEL : Bool) : Bool :=
  ingresaACuentaGeneralINECEL

-- Art. 10, Art. 11 y Art. 12
def procedeResolucionDeclaratoriaArt10 (estudiosAprobados necesidadComprobada : Bool) : Bool :=
  estudiosAprobados && necesidadComprobada

def habilitadaOcupacionInmediataArt11 (existeDeclaratoria : Bool) (oposicionDuenoDetiene : Bool) : Bool :=
  existeDeclaratoria && !oposicionDuenoDetiene

def resolucionIrrecurribleEInscribibleArt12 (esImpugnable : Bool) (inscritaRegistroPropiedad : Bool) : Bool :=
  !esImpugnable && inscritaRegistroPropiedad

-- Art. 13: 3 días nombramiento perito; 8 días informe (prorrogables 1 vez por 8 días -> 16 máx)
def terminoNombramientoPeritoDiasArt13 : Dias := ⟨3⟩
def terminoInformePericialDiasArt13 : Dias := ⟨8⟩
def maxProrrogasInformeArt13 : Nat := 1

def nombramientoPeritoEnTerminoArt13 (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ terminoNombramientoPeritoDiasArt13.valor)

def informePericialEnTerminoArt13 (diasDesdeInspeccion : Dias) (prorrogado : Bool) : Bool :=
  let limite := if prorrogado then terminoInformePericialDiasArt13.valor * (1 + maxProrrogasInformeArt13)
                else terminoInformePericialDiasArt13.valor
  decide (diasDesdeInspeccion.valor ≤ limite)

def requierePeritoDirimenteArt13 (informesContradictorios designadoPorMinistro : Bool) : Bool :=
  informesContradictorios && designadoPorMinistro

-- Art. 14: 3 días para apelar ante Tribunal de lo Contencioso Administrativo
def terminoApelacionDiasArt14 : Dias := ⟨3⟩

def apelacionEnTerminoArt14 (diasDesdeNotificacion : Dias) (anteContenciosoAdmin : Bool) : Bool :=
  anteContenciosoAdmin && decide (diasDesdeNotificacion.valor ≤ terminoApelacionDiasArt14.valor)

-- Art. 15, Art. 16, Art. 17, Art. 18 y Disposición Final Única
def procedimientoJuzgamientoValidoArt15 (aplicaCodigoProcedimientoPenal : Bool) : Bool :=
  aplicaCodigoProcedimientoPenal

def coactivaMultasHabilitadaArt16 (ejercidaPorGerenteGeneral : Bool) : Bool :=
  ejercidaPorGerenteGeneral

def delegacionSustanciacionValidaArt17 (porEscrito aJefaturaNacionalOLocal soloSustanciacion : Bool) : Bool :=
  porEscrito && aJefaturaNacionalOLocal && soloSustanciacion

def planificacionCoordinadaArt18 (coordinaMOPconINECEL : Bool) : Bool :=
  coordinaMOPconINECEL

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaConsulta fechaRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaRO fechaConsulta

-- ============================================================================
-- 5. Clasificación exhaustiva 19/19
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Derecho de INECEL y Empresas Eléctricas a tender líneas e instalaciones en su circunscripción."
    , funcionesAsociadas := ["gozaDerechoTendidoArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Derecho a ocupar el área necesaria para postes/torres, líneas subterráneas o faja de líneas aéreas."
    , funcionesAsociadas := ["puedeOcuparTerrenoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_derrotable
    , resumen := "Exclusión de ocupación en edificios urbanos y jardines, limitándose al tendido por espacio aéreo según requisitos técnicos."
    , funcionesAsociadas := ["modalidadPermitidaEnPredioArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Carácter forzoso de los derechos declarados, limitando al propietario al reclamo y cobro indemnizatorio."
    , funcionesAsociadas := ["caracterForzosoLimitaAIndemnizacionArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Deber del propietario afectado de prestar facilidades y permitir ingreso de personal, equipos y materiales."
    , funcionesAsociadas := ["propietarioCumpleFacilidadesArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Autorización de cruce sobre ríos, canales, vías férreas, puentes y calles según programación aprobada por el MOP."
    , funcionesAsociadas := ["cruceInfraestructuraValidoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Tipificación de siete conductas infractoras de obstaculización, daño o desvío de uso por propietario o dependientes."
    , funcionesAsociadas := ["constituyeInfraccionPredioArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_mixta
    , resumen := "Sanción de multa de S/. 1.000 a S/. 20.000 por el Gerente General según gravedad del hecho y daños."
    , funcionesAsociadas := ["multaMinSucresArt8", "multaMaxSucresArt8", "multaValidaSucresArt8", "fronteraArt8GravedadDano"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Destino del producto de multas a la cuenta general del ente eléctrico competente."
    , funcionesAsociadas := ["ingresoMultaCuentaGeneralArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Resolución declaratoria previa aprobación de estudios de obras y comprobación técnica de necesidad."
    , funcionesAsociadas := ["procedeResolucionDeclaratoriaArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Derecho de ocupación inmediata tras la declaratoria sin posibilidad de oposición del dueño del predio."
    , funcionesAsociadas := ["habilitadaOcupacionInmediataArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Irrecurribilidad de la resolución declaratoria e inscripción directa en el Registro de Gravámenes."
    , funcionesAsociadas := ["resolucionIrrecurribleEInscribibleArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Obligación indemnizatoria pericial: 3 días para designar perito, 8 días para informe (prorrogable 1 vez por 8 días) y dirimente ministerial."
    , funcionesAsociadas := ["terminoNombramientoPeritoDiasArt13", "terminoInformePericialDiasArt13", "maxProrrogasInformeArt13", "nombramientoPeritoEnTerminoArt13", "informePericialEnTerminoArt13", "requierePeritoDirimenteArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Recurso de apelación sobre la resolución de pago indemnizatorio en el término de 3 días ante el Tribunal Contencioso Administrativo."
    , funcionesAsociadas := ["terminoApelacionDiasArt14", "apelacionEnTerminoArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Remisión procesal para juzgamiento de infracciones al procedimiento del Código de Procedimiento Penal."
    , funcionesAsociadas := ["procedimientoJuzgamientoValidoArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Recaudación de multas impuestas por la vía coactiva ejercida por el Gerente General."
    , funcionesAsociadas := ["coactivaMultasHabilitadaArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Facultad de delegación escrita de diligencias de sustanciación a jefaturas nacionales o locales."
    , funcionesAsociadas := ["delegacionSustanciacionValidaArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Coordinación obligatoria de planificación previa entre el Ministerio de Obras Públicas e INECEL."
    , funcionesAsociadas := ["planificacionCoordinadaArt18"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia desde la publicación en el Registro Oficial y encargo de ejecución ministerial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_edificio_urbano_solo_espacio_aereo_art3 :
    ∀ (req : Bool),
      modalidadPermitidaEnPredioArt3 .edificioUrbanoJardinOHuerto false req = false := by
  intro req
  rfl

theorem thm_multa_fuera_rango_invalida_art8 :
    ∀ (ger : Bool) (m : Nat),
      (m < 1000 ∨ m > 20000) →
      multaValidaSucresArt8 ger m = false := by
  intro ger m hm
  unfold multaValidaSucresArt8 multaMinSucresArt8 multaMaxSucresArt8
  have hdec : decide (1000 ≤ m ∧ m ≤ 20000) = false := decide_eq_false (by omega)
  simp [hdec]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    gozaDerechoTendidoArt1 true true = true ∧
    puedeOcuparTerrenoArt2 true .fajaLineasAereas = true ∧
    modalidadPermitidaEnPredioArt3 .edificioUrbanoJardinOHuerto true true = true ∧
    caracterForzosoLimitaAIndemnizacionArt4 true = true ∧
    propietarioCumpleFacilidadesArt5 true = true ∧
    cruceInfraestructuraValidoArt6 true true = true ∧
    constituyeInfraccionPredioArt7 false false true false = true ∧
    -- Art. 8 fronteras 999/1000/1001 y 19999/20000/20001 sucres
    multaValidaSucresArt8 true 999 = false ∧
    multaValidaSucresArt8 true 1000 = true ∧
    multaValidaSucresArt8 true 1001 = true ∧
    multaValidaSucresArt8 true 19999 = true ∧
    multaValidaSucresArt8 true 20000 = true ∧
    multaValidaSucresArt8 true 20001 = false ∧
    ingresoMultaCuentaGeneralArt9 true = true ∧
    procedeResolucionDeclaratoriaArt10 true true = true ∧
    habilitadaOcupacionInmediataArt11 true false = true ∧
    resolucionIrrecurribleEInscribibleArt12 false true = true ∧
    -- Art. 13 fronteras 2/3/4 días, 7/8/9 días (sin prórroga), 15/16/17 días (con prórroga)
    nombramientoPeritoEnTerminoArt13 ⟨2⟩ = true ∧
    nombramientoPeritoEnTerminoArt13 ⟨3⟩ = true ∧
    nombramientoPeritoEnTerminoArt13 ⟨4⟩ = false ∧
    informePericialEnTerminoArt13 ⟨7⟩ false = true ∧
    informePericialEnTerminoArt13 ⟨8⟩ false = true ∧
    informePericialEnTerminoArt13 ⟨9⟩ false = false ∧
    informePericialEnTerminoArt13 ⟨15⟩ true = true ∧
    informePericialEnTerminoArt13 ⟨16⟩ true = true ∧
    informePericialEnTerminoArt13 ⟨17⟩ true = false ∧
    requierePeritoDirimenteArt13 true true = true ∧
    -- Art. 14 fronteras 2/3/4 días
    apelacionEnTerminoArt14 ⟨2⟩ true = true ∧
    apelacionEnTerminoArt14 ⟨3⟩ true = true ∧
    apelacionEnTerminoArt14 ⟨4⟩ true = false ∧
    -- Art. 15 - 18 y Disposición Final
    procedimientoJuzgamientoValidoArt15 true = true ∧
    coactivaMultasHabilitadaArt16 true = true ∧
    delegacionSustanciacionValidaArt17 true true true = true ∧
    planificacionCoordinadaArt18 true = true ∧
    leyVigenteDesdeRO true ⟨1977, 11, 28⟩ ⟨1977, 11, 28⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_ConstitucionDeGravamenesYDerechosTendientesAOb
