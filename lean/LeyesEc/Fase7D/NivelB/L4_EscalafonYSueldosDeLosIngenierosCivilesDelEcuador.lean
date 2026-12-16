import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_EscalafonYSueldosDeLosIngenierosCivilesDelEcuador

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos,
sin evaluación nativa) de la **Ley de Escalafón y Sueldos de los Ingenieros Civiles del Ecuador**
(R.O. 143, 02-09-1997; 24/24 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 5 integra la Comisión con 3 delegados (SENADA, Ministerio de Trabajo y Colegio de Ingenieros Civiles).
  - Art. 8 fija incremento especial del `50 %` (`5000` bps) para investigadores avalados por universidad o SENACYT.
  - Art. 11 fija sueldo mínimo de la primera categoría equivalente a `12` salarios mínimos vitales generales
    y diferencia intercategoría del `12 %` (`1200` bps).
  - Art. 15 e innumerado establecen impuesto del `1 %` (`100` bps) sobre contratos públicos de ingeniería civil
    y depósito dentro de `5` días hábiles siguientes a la recaudación.
  - Disposiciones transitorias fijan plazos de `90` días para reglamento general, `60` días para determinación
    de categorías y `10` categorías iniciales vigentes mientras tanto.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_EscalafonYSueldosDeLosIngenierosCivilesDelEcuador

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (24/24 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 24
  , fechaVigenciaDesde := 19970902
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
  , "art-15-innum-1"
  , "art-16"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-final-unica"
  , "disposicion-transitoria-primera-2"
  , "disposicion-transitoria-segunda-2"
  , "disposicion-final-unica-2"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive SectorEjercicioIngArt3 where
  | publico
  | privadoConRelacionDependencia
  | privadoSinRelacionDependencia
  deriving DecidableEq, Repr, BEq

inductive TipoPuestoPublicoIngArt12 where
  | puestoVacanteCarrera
  | libreNombramientoYRemocion
  | excepcionReglamentaria
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt6EstudiosTecnicos : FormalisationBoundary :=
  { unidadId := "art-6"
  , conceptoIndeterminado := "Número definitivo de categorías escalafonarias según estudios técnicos"
  , motivoAbstencion :=
      "La determinación técnica del número definitivo de categorías corresponde a la Comisión Nacional de Escalafón conforme al reglamento."
  , autoridadInterprete := "Comisión Nacional de Escalafón"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def categoriaSujetaALeyArt2 (determinadaSegunLeyYReglamento : Bool) : Bool :=
  determinadaSegunLeyYReglamento

def aplicaObligatoriamenteArt3 (s : SectorEjercicioIngArt3) : Bool :=
  match s with
  | .publico => true
  | .privadoConRelacionDependencia => true
  | .privadoSinRelacionDependencia => false

def nivelCargoCorrespondeCategoriaArt4 (nivelAcordeACategoria : Bool) : Bool :=
  nivelAcordeACategoria

def numeroMiembrosComisionArt5 : Nat := 3

def comisionIntegradaCorrectamenteArt5
    (delSenada delTrabajo delColegioIng : Bool) (totalMiembros : Nat) : Bool :=
  delSenada && delTrabajo && delColegioIng && decide (totalMiembros = numeroMiembrosComisionArt5)

def comisionDeterminaCategoriasArt6 (previoEstudiosTecnicos : Bool) : Bool :=
  previoEstudiosTecnicos

def procedePromocionCategoriaArt7 (alcanzoPuntosMinimos presentoSolicitud : Bool) : Bool :=
  alcanzoPuntosMinimos && presentoSolicitud

-- Art. 8 (incremento 50 % = 5000 bps para investigación avalada)
def bpsIncrementoInvestigacionArt8 : PuntosBase := ⟨5000⟩

def incrementoInvestigacionCentavosArt8
    (sueldoCategoriaCentavos : CentavosUSD) (dedicadoInvestigacion avalado : Bool) : CentavosUSD :=
  if dedicadoInvestigacion && avalado then
    ⟨aplicarPuntosBase sueldoCategoriaCentavos.valor bpsIncrementoInvestigacionArt8⟩
  else ⟨0⟩

def tramitaUbicacionAnteColegioProvincialArt9 (solicitadoPorInteresado : Bool) : Bool :=
  solicitadoPorInteresado

def remuneracionTotalIngArt10
    (sueldoMinimoCategoriaCentavos asignacionesComplementariasCentavos : CentavosUSD) : CentavosUSD :=
  ⟨sueldoMinimoCategoriaCentavos.valor + asignacionesComplementariasCentavos.valor⟩

-- Art. 11 (12 SMVG primera categoría; diferencia 12 % = 1200 bps entre categorías)
def factorSMVGPrimeraCategoriaArt11 : Nat := 12
def bpsDiferenciaCategoriaArt11 : PuntosBase := ⟨1200⟩

def sueldoPrimeraCategoriaCentavosArt11 (smvgCentavos : CentavosUSD) : CentavosUSD :=
  ⟨smvgCentavos.valor * factorSMVGPrimeraCategoriaArt11⟩

def diferenciaEntreCategoriasCentavosArt11 (sueldoBaseCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase sueldoBaseCentavos.valor bpsDiferenciaCategoriaArt11⟩

-- Art. 12, 13, 14
def requiereConcursoPublicoArt12 (t : TipoPuestoPublicoIngArt12) : Bool :=
  match t with
  | .puestoVacanteCarrera => true
  | .libreNombramientoYRemocion => false
  | .excepcionReglamentaria => false

def tribunalConcursoValidoArt13
    (ingSenada ingColegioProvincial directorOAccionante : Bool) : Bool :=
  ingSenada && ingColegioProvincial && directorOAccionante

def convocatoriaValidaArt14
    (esPublica firmaAutoridadNominadora firmaPresidenteColegio : Bool) : Bool :=
  esPublica && firmaAutoridadNominadora && firmaPresidenteColegio

-- Art. 15 e innumerado (1 % = 100 bps; depósito ≤ 5 días hábiles)
def bpsImpuestoEscalafonIngArt15 : PuntosBase := ⟨100⟩
def plazoDepositoDiasHabilesArt15 : Dias := ⟨5⟩

def impuestoContratoIngCentavosArt15
    (montoContratoCentavos : CentavosUSD) (esInstitucionPublica : Bool) : CentavosUSD :=
  if esInstitucionPublica then
    ⟨aplicarPuntosBase montoContratoCentavos.valor bpsImpuestoEscalafonIngArt15⟩
  else ⟨0⟩

def depositoEnPlazoArt15Innum1 (diasHabiles : Dias) (consignaDatosCuentaEspecial : Bool) : Bool :=
  consignaDatosCuentaEspecial && decide (diasHabiles.valor ≤ plazoDepositoDiasHabilesArt15.valor)

-- Art. 16 y Disposiciones
def aplicaPagoDesdeEneroSiguienteArt16
    (evaluadoUltimoTrimestre notificadoOportunamente : Bool) : Bool :=
  evaluadoUltimoTrimestre && notificadoOportunamente

def respetaDerechosAdquiridosDT1 (desempenaDocenciaODireccion : Bool) : Bool :=
  desempenaDocenciaODireccion

def requiereConcursoPorReclasificacionDT2 (esPuestoVacante : Bool) (ocupanteEsIngCivil : Bool) : Bool :=
  esPuestoVacante && !ocupanteEsIngCivil

def plazoReglamentoDT3 : Dias := ⟨90⟩

def reglamentoEnPlazoDT3 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ plazoReglamentoDT3.valor)

def vigenteDesdeFechaArt4DT12 (fechaActual : FechaCalendario) : Bool :=
  fechaLe ⟨1998, 1, 1⟩ fechaActual

def plazoDeterminarCategoriasDT22 : Dias := ⟨60⟩
def categoriasInicialesVigentesDT22 : Nat := 10

def categoriasTransitoriasAplicablesDT22
    (diasDesdePromulgacion : Dias) (categoriasDefinidas : Bool) (numCategorias : Nat) : Bool :=
  if categoriasDefinidas then decide (diasDesdePromulgacion.valor ≤ plazoDeterminarCategoriasDT22.valor)
  else decide (numCategorias = categoriasInicialesVigentesDT22)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaRO : Dias) : Bool :=
  publicadaEnRO && decide (diaRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 24/24
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Establecimiento declarativo del Sistema Escalafonario para ingenieros civiles."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Categoría escalafonaria como reconocimiento legal de méritos sujeta a la Ley y Reglamento."
    , funcionesAsociadas := ["categoriaSujetaALeyArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_derrotable
    , resumen := "Ámbito obligatorio en sector público y sector privado cuando exista relación de dependencia."
    , funcionesAsociadas := ["aplicaObligatoriamenteArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Correspondencia del nivel del cargo con la categoría ubicada por la Comisión Nacional de Escalafón."
    , funcionesAsociadas := ["nivelCargoCorrespondeCategoriaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Integración tripartita de la Comisión calificadora (SENADA, Ministerio de Trabajo y Colegio de Ingenieros Civiles)."
    , funcionesAsociadas := ["comisionIntegradaCorrectamenteArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_mixta
    , resumen := "Atribución de la Comisión Nacional de Escalafón para fijar el número de categorías previos estudios técnicos."
    , funcionesAsociadas := ["comisionDeterminaCategoriasArt6", "fronteraArt6EstudiosTecnicos"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Derecho de promoción a categoría inmediata superior al alcanzar puntos mínimos y solicitarlo."
    , funcionesAsociadas := ["procedePromocionCategoriaArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Factores de calificación e incremento especial del 50 % para investigación avalada por universidad o SENACYT."
    , funcionesAsociadas := ["incrementoInvestigacionCentavosArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Solicitud de ubicación escalafonaria ante el Colegio Provincial para trámite ante la Comisión Nacional."
    , funcionesAsociadas := ["tramitaUbicacionAnteColegioProvincialArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Integración de la remuneración con sueldo mínimo por categoría más asignaciones complementarias."
    , funcionesAsociadas := ["remuneracionTotalIngArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Sueldo mínimo de primera categoría equivalente a 12 SMVG y diferencia del 12 % entre categorías."
    , funcionesAsociadas := ["sueldoPrimeraCategoriaCentavosArt11", "diferenciaEntreCategoriasCentavosArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_derrotable
    , resumen := "Obligación de concurso de merecimientos y oposición en vacantes del sector público salvo libre remoción o reglamento."
    , funcionesAsociadas := ["requiereConcursoPublicoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Composición del Tribunal administrador de concursos públicos de ingenieros civiles."
    , funcionesAsociadas := ["tribunalConcursoValidoArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Publicidad y firmas obligatorias de la convocatoria del concurso."
    , funcionesAsociadas := ["convocatoriaValidaArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Impuesto del 1 % sobre contratos, reajustes y modificatorios del sector público de ingeniería civil."
    , funcionesAsociadas := ["impuestoContratoIngCentavosArt15"] }
  , { unidadId := "art-15-innum-1"
    , categoria := .regla_determinista
    , resumen := "Depósito obligatorio dentro de 5 días hábiles siguientes a la recaudación en cuenta especial."
    , funcionesAsociadas := ["depositoEnPlazoArt15Innum1"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Vigencia del pago escalafonario desde enero siguiente a la evaluación del último trimestre."
    , funcionesAsociadas := ["aplicaPagoDesdeEneroSiguienteArt16"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Respeto de derechos adquiridos de profesionales en funciones docentes, directivas o técnico-administrativas."
    , funcionesAsociadas := ["respetaDerechosAdquiridosDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_derrotable
    , resumen := "Exclusión de concurso para puestos ocupados y reclasificados cuando el servidor sea ingeniero civil."
    , funcionesAsociadas := ["requiereConcursoPorReclasificacionDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días para que el Presidente de la República dicte el Reglamento General."
    , funcionesAsociadas := ["reglamentoEnPlazoDT3"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia desde publicación en R.O. y prevalencia sobre normas opuestas."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  , { unidadId := "disposicion-transitoria-primera-2"
    , categoria := .regla_determinista
    , resumen := "Aplicación del artículo 4 a partir del 1 de enero de 1998."
    , funcionesAsociadas := ["vigenteDesdeFechaArt4DT12"] }
  , { unidadId := "disposicion-transitoria-segunda-2"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 60 días para determinar número de categorías y vigencia transitoria de 10 categorías."
    , funcionesAsociadas := ["categoriasTransitoriasAplicablesDT22"] }
  , { unidadId := "disposicion-final-unica-2"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la reforma desde publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_incremento_investigacion_sin_aval_es_cero_art8 :
    ∀ (s : CentavosUSD) (ded : Bool),
      incrementoInvestigacionCentavosArt8 s ded false = ⟨0⟩ := by
  intro s ded
  cases ded <;> rfl

theorem thm_impuesto_privado_no_publico_es_cero_art15 :
    ∀ (m : CentavosUSD), impuestoContratoIngCentavosArt15 m false = ⟨0⟩ := by
  intro m
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 2 - 7 (frontera 2/3/4 miembros)
    categoriaSujetaALeyArt2 true = true ∧
    aplicaObligatoriamenteArt3 .publico = true ∧
    aplicaObligatoriamenteArt3 .privadoSinRelacionDependencia = false ∧
    nivelCargoCorrespondeCategoriaArt4 true = true ∧
    comisionIntegradaCorrectamenteArt5 true true true 2 = false ∧
    comisionIntegradaCorrectamenteArt5 true true true 3 = true ∧
    comisionIntegradaCorrectamenteArt5 true true true 4 = false ∧
    comisionDeterminaCategoriasArt6 true = true ∧
    procedePromocionCategoriaArt7 true true = true ∧
    -- Art. 8 - 11 (50 % = 5000 bps, 12 SMVG, 12 % = 1200 bps)
    incrementoInvestigacionCentavosArt8 ⟨10000⟩ true true = ⟨5000⟩ ∧
    tramitaUbicacionAnteColegioProvincialArt9 true = true ∧
    remuneracionTotalIngArt10 ⟨1000⟩ ⟨200⟩ = ⟨1200⟩ ∧
    sueldoPrimeraCategoriaCentavosArt11 ⟨100⟩ = ⟨1200⟩ ∧
    diferenciaEntreCategoriasCentavosArt11 ⟨10000⟩ = ⟨1200⟩ ∧
    -- Art. 12 - 15-innum-1 (1 % = 100 bps, frontera 4/5/6 días)
    requiereConcursoPublicoArt12 .puestoVacanteCarrera = true ∧
    requiereConcursoPublicoArt12 .libreNombramientoYRemocion = false ∧
    tribunalConcursoValidoArt13 true true true = true ∧
    convocatoriaValidaArt14 true true true = true ∧
    impuestoContratoIngCentavosArt15 ⟨10000⟩ true = ⟨100⟩ ∧
    depositoEnPlazoArt15Innum1 ⟨4⟩ true = true ∧
    depositoEnPlazoArt15Innum1 ⟨5⟩ true = true ∧
    depositoEnPlazoArt15Innum1 ⟨6⟩ true = false ∧
    -- Art. 16 y Disposiciones (fronteras 89/90/91, 59/60/61, 9/10/11)
    aplicaPagoDesdeEneroSiguienteArt16 true true = true ∧
    respetaDerechosAdquiridosDT1 true = true ∧
    requiereConcursoPorReclasificacionDT2 true true = false ∧
    reglamentoEnPlazoDT3 ⟨89⟩ = true ∧
    reglamentoEnPlazoDT3 ⟨90⟩ = true ∧
    reglamentoEnPlazoDT3 ⟨91⟩ = false ∧
    vigenteDesdeFechaArt4DT12 ⟨1997, 12, 31⟩ = false ∧
    vigenteDesdeFechaArt4DT12 ⟨1998, 1, 1⟩ = true ∧
    categoriasTransitoriasAplicablesDT22 ⟨59⟩ true 0 = true ∧
    categoriasTransitoriasAplicablesDT22 ⟨60⟩ true 0 = true ∧
    categoriasTransitoriasAplicablesDT22 ⟨61⟩ true 0 = false ∧
    categoriasTransitoriasAplicablesDT22 ⟨0⟩ false 9 = false ∧
    categoriasTransitoriasAplicablesDT22 ⟨0⟩ false 10 = true ∧
    categoriasTransitoriasAplicablesDT22 ⟨0⟩ false 11 = false ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_EscalafonYSueldosDeLosIngenierosCivilesDelEcuador
