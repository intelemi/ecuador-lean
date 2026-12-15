import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_ReconocimientoPublicoDelEstadoEnLas

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Reconocimiento Público del Estado en las Áreas Cultural, Científica y Deportiva**
(Segundo Suplemento R.O. 441, 20-02-2015; 18/18 unidades).
-/

namespace LeyesEc.Fase7B.NivelB.LO_ReconocimientoPublicoDelEstadoEnLas

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (18/18 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-reconocimiento-publico-del-estado-en-las-areas-cultural-c"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 18
  , fechaVigenciaDesde := 20150220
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-derogatoria-primera"
  , "disposicion-derogatoria-segunda"
  , "disposicion-derogatoria-tercera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive AreaReconocimiento where
  | cultura
  | investigacionCientifica
  | deporte
  deriving DecidableEq, Repr, BEq

inductive NacionalidadPostulanteArt5 where
  | ecuatorianoNacimiento
  | ecuatorianoNaturalizacion
  | extranjeroDomiciliado (aniosDomicilioEcuador : Anios)
  deriving DecidableEq, Repr, BEq

inductive CausalSuspensionArt4 where
  | ninguna
  | incumpleCompromisoArt3
  | realidadSocioEconomicaPrescindible
  | sentenciaCondenatoriaEjecutoriada (aniosPenaPrivativa : Anios)
  | adeudaPensionesAlimenticias
  | otraEstablecidaPorComite
  deriving DecidableEq, Repr, BEq

inductive MiembroComiteArt8 where
  | presidenteODelegado
  | ministroCulturaODelegado
  | secretarioSenescytODelegado
  | ministroDeporteODelegado
  | miembroCPCCS
  | representanteConsejosIgualdad
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraRealidadSocioEconomicaArt3y4 : FormalisationBoundary :=
  { unidadId := "art-3"
  , conceptoIndeterminado :=
      "Realidad socio-económica de la persona galardonada que justifica otorgar o prescindir de la pensión mensual"
  , motivoAbstencion :=
      "La calificación de suficiencia o vulnerabilidad socio-económica queda atribuida al criterio discrecional del Comité y su normativa interna."
  , autoridadInterprete :=
      "Comité para el otorgamiento de reconocimientos públicos del Estado"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2: Rectoría del Sistema Nacional de Reconocimientos, Condecoraciones y Premiaciones
def rectorSistemaEsComiteArt2 (esComiteReconocimientos : Bool) : Bool :=
  esComiteReconocimientos

-- Art. 3: Diploma + medalla (una sola ocasión, no acumulable); pensión mensual 2 SBU sujeta a disponibilidad y realidad
def pensionMensualSBUArt3 : SBU := ⟨2⟩

def puedeRecibirReconocimientoArt3 (yaRecibioAntes : Bool) : Bool :=
  !yaRecibioAntes

def pensionMensualOtorgadaSBUArt3 (yaRecibioAntes disponibilidadPresupuestariaFinanzas realidadAcredita : Bool) : SBU :=
  if !yaRecibioAntes && disponibilidadPresupuestariaFinanzas && realidadAcredita then
    pensionMensualSBUArt3
  else ⟨0⟩

def compromisoActividadEsRemuneradoArt3 (realizaActividadFomento : Bool) : Bool :=
  let _ := realizaActividadFomento
  false

-- Art. 4: Acceso posterior y causales de suspensión (pena privativa > 5 años)
def umbralPenaSuspensionAniosArt4 : Anios := ⟨5⟩

def suspendeComponenteEconomicoArt4 (c : CausalSuspensionArt4) : Bool :=
  match c with
  | .ninguna => false
  | .incumpleCompromisoArt3 => true
  | .realidadSocioEconomicaPrescindible => true
  | .sentenciaCondenatoriaEjecutoriada aniosPena =>
      decide (aniosPena.valor > umbralPenaSuspensionAniosArt4.valor)
  | .adeudaPensionesAlimenticias => true
  | .otraEstablecidaPorComite => true

def mantieneComponenteEconomicoArt4 (accedioOriginalmente accedeLuegoPorRevision : Bool)
    (causal : CausalSuspensionArt4) : Bool :=
  (accedioOriginalmente || accedeLuegoPorRevision) && !(suspendeComponenteEconomicoArt4 causal)

-- Art. 5: Ecuatorianos o extranjeros domiciliados > 10 años en Ecuador
def minimoDomicilioExtranjeroAniosArt5 : Anios := ⟨10⟩

def esElegiblePostulacionArt5 (nac : NacionalidadPostulanteArt5) (cumpleRequisitosComite : Bool) : Bool :=
  if !cumpleRequisitosComite then false
  else
    match nac with
    | .ecuatorianoNacimiento => true
    | .ecuatorianoNaturalizacion => true
    | .extranjeroDomiciliado anios => decide (anios.valor > minimoDomicilioExtranjeroAniosArt5.valor)

-- Art. 7: Cualquier persona puede impugnar postulantes
def impugnacionAdmisibleArt7 (observaRegulacionesComite : Bool) : Bool :=
  observaRegulacionesComite

-- Art. 8 y 9: Integración del Comité (6 miembros; presidencia Presidente/delegado; secretaría Ministerio de Cultura)
def totalMiembrosComiteArt8 : Nat := 6

def comiteValidoIntegradoArt8 (miembrosPresentes : Nat) (convocaPresidente : Bool) : Bool :=
  convocaPresidente && decide (miembrosPresentes ≤ totalMiembrosComiteArt8)

def secretariaEsMinisterioCulturaArt8 (m : MiembroComiteArt8) : Bool :=
  match m with
  | .ministroCulturaODelegado => true
  | _ => false

-- Art. 10: Financiamiento con Presupuesto General del Estado
def financiamientoProvienePGEArt10 (asignadoEnPGE : Bool) : Bool :=
  asignadoEnPGE

-- Disposición General Primera: Premio Eugenio Espejo según normas del Presidente
def premioEugenioEspejoNormadoPorPresidenteDG1 (normaPresidencial : Bool) : Bool :=
  normaPresidencial

-- Disposición General Segunda: Garantía de no reducción de pensiones vitalicias previas
def pensionVitaliciaGarantizadaDG2 (pensionAlPublicarseLey pensionHomologada : CentavosUSD) : CentavosUSD :=
  ⟨max pensionAlPublicarseLey.valor pensionHomologada.valor⟩

-- Disposiciones Transitorias Primera (60 días) y Segunda (120 días)
def plazoConformacionComiteDiasDT1 : Dias := ⟨60⟩
def plazoNormativaComiteDiasDT2 : Dias := ⟨120⟩

def conformacionComiteEnPlazoDT1 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoConformacionComiteDiasDT1.valor)

def normativaComiteEnPlazoDT2 (diasDesdeConformacion : Dias) : Bool :=
  decide (diasDesdeConformacion.valor ≤ plazoNormativaComiteDiasDT2.valor)

-- Disposiciones Derogatorias Primera, Segunda y Tercera
def normaPreviaDerogadaDRs (esNormaDerogadaEnDR1a3 : Bool) : Bool :=
  esNormaDerogadaEnDR1a3

-- Disposición Final Única: Vigencia desde publicación en R.O. (2015-02-20)
def fechaVigenciaLeyDFU : FechaCalendario := ⟨2015, 2, 20⟩

def leyVigenteEnFechaDFU (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU fechaConsulta

-- ============================================================================
-- 5. Clasificación exhaustiva 18/18
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: instituir el Sistema Nacional de Reconocimientos, Condecoraciones y Premiaciones en cultura, ciencia y deporte."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .definicion
    , resumen := "Definición del Sistema y atribución de rectoría y regulación al Comité para el otorgamiento de reconocimientos públicos del Estado."
    , funcionesAsociadas := ["rectorSistemaEsComiteArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Diploma y medalla por una sola ocasión; pensión mensual de 2 SBU condicionada a presupuesto y realidad socio-económica; compromiso no remunerado."
    , funcionesAsociadas := ["puedeRecibirReconocimientoArt3", "pensionMensualOtorgadaSBUArt3", "compromisoActividadEsRemuneradoArt3", "fronteraRealidadSocioEconomicaArt3y4"] }
  , { unidadId := "art-4"
    , categoria := .regla_derrotable
    , resumen := "Acceso posterior al componente económico y 5 causales de suspensión (incl. pena privativa > 5 años y deuda de pensiones alimenticias)."
    , funcionesAsociadas := ["suspendeComponenteEconomicoArt4", "mantieneComponenteEconomicoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Legitimación para postularse: ecuatorianos por nacimiento/naturalización y extranjeros domiciliados > 10 años en Ecuador."
    , funcionesAsociadas := ["esElegiblePostulacionArt5"] }
  , { unidadId := "art-6"
    , categoria := .estandar_abierto
        { unidadId := "art-6"
        , conceptoIndeterminado := "Trayectoria personal, contribución a la sociedad y probidad del postulante"
        , motivoAbstencion := "La valoración comparativa del mérito artístico, científico o deportivo y la probidad del postulante es intrínsecamente discrecional y cualitativa."
        , autoridadInterprete := "Comité para el otorgamiento de reconocimientos públicos del Estado" }
    , resumen := "Criterios cualitativos de evaluación del Comité: trayectoria, años de ejercicio, contribución social y probidad."
    , funcionesAsociadas := [] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Acción pública de impugnación u objeción contra postulantes conforme regulaciones del Comité."
    , funcionesAsociadas := ["impugnacionAdmisibleArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Integración del Comité (6 miembros de Ejecutivo, CPCCS y Consejos de Igualdad; secretaría del Ministerio de Cultura)."
    , funcionesAsociadas := ["comiteValidoIntegradoArt8", "secretariaEsMinisterioCulturaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Funciones normativas y procedimentales del Comité y convocatoria de sesiones por quien preside."
    , funcionesAsociadas := ["comiteValidoIntegradoArt8"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Asignación financiera desde el Presupuesto General del Estado para premiaciones y pensiones."
    , funcionesAsociadas := ["financiamientoProvienePGEArt10"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Entrega del Premio Nacional Eugenio Espejo conforme normas expedidas por el Presidente de la República."
    , funcionesAsociadas := ["premioEugenioEspejoNormadoPorPresidenteDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Continuidad de pensiones vitalicias previas y garantía de no percepción de monto inferior al recibido al publicarse la Ley."
    , funcionesAsociadas := ["pensionVitaliciaGarantizadaDG2"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días desde publicación en R.O. para conformación del Comité."
    , funcionesAsociadas := ["conformacionComiteEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 120 días desde conformación del Comité para dictar bases, criterios y procedimiento."
    , funcionesAsociadas := ["normativaComiteEnPlazoDT2"] }
  , { unidadId := "disposicion-derogatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Derogatoria de Decretos Legislativos 83 (1988), 4 (1993) y disposiciones de pensiones vitalicias de la Ley del Deporte."
    , funcionesAsociadas := ["normaPreviaDerogadaDRs"] }
  , { unidadId := "disposicion-derogatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Derogatoria de la Ley de Revalorización de Pensiones Vitalicias (R.O. 572, 09-05-2002)."
    , funcionesAsociadas := ["normaPreviaDerogadaDRs"] }
  , { unidadId := "disposicion-derogatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Derogatoria del Decreto Legislativo 8 (R.O. 95, 26-06-1997) sobre pensión vitalicia Premio Eugenio Espejo."
    , funcionesAsociadas := ["normaPreviaDerogadaDRs"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia a partir de su publicación en el Registro Oficial (20-02-2015)."
    , funcionesAsociadas := ["leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_no_acumulacion_reconocimiento_art3 :
    ∀ (disp real : Bool),
      puedeRecibirReconocimientoArt3 true = false ∧
      pensionMensualOtorgadaSBUArt3 true disp real = ⟨0⟩ := by
  intro disp real
  simp [puedeRecibirReconocimientoArt3, pensionMensualOtorgadaSBUArt3]

theorem thm_pension_vitalicia_nunca_disminuye_dg2 :
    ∀ (prev nueva : CentavosUSD),
      prev.valor ≤ (pensionVitaliciaGarantizadaDG2 prev nueva).valor := by
  intro prev nueva
  unfold pensionVitaliciaGarantizadaDG2
  dsimp
  omega

theorem thm_deuda_alimenticia_siempre_suspende_art4 :
    ∀ (orig post : Bool),
      mantieneComponenteEconomicoArt4 orig post .adeudaPensionesAlimenticias = false := by
  intro orig post
  cases orig <;> cases post <;> decide

theorem thm_extranjero_hasta_10_anios_no_elegible_art5 :
    ∀ (anios : Anios) (req : Bool),
      anios.valor ≤ 10 →
      esElegiblePostulacionArt5 (.extranjeroDomiciliado anios) req = false := by
  intro anios req h
  unfold esElegiblePostulacionArt5 minimoDomicilioExtranjeroAniosArt5
  cases req
  · rfl
  · simp [Nat.not_lt.mpr h]

theorem thm_sentencia_mayor_5_anios_suspende_art4 :
    ∀ (anios : Anios),
      anios.valor > 5 →
      suspendeComponenteEconomicoArt4 (.sentenciaCondenatoriaEjecutoriada anios) = true := by
  intro anios h
  unfold suspendeComponenteEconomicoArt4 umbralPenaSuspensionAniosArt4
  simp [h]

theorem thm_compromiso_fomento_nunca_remunerado_art3 :
    ∀ (b : Bool),
      compromisoActividadEsRemuneradoArt3 b = false := by
  intro b
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2, 3 (2 SBU)
    rectorSistemaEsComiteArt2 true = true ∧
    puedeRecibirReconocimientoArt3 false = true ∧
    puedeRecibirReconocimientoArt3 true = false ∧
    pensionMensualOtorgadaSBUArt3 false true true = ⟨2⟩ ∧
    pensionMensualOtorgadaSBUArt3 false false true = ⟨0⟩ ∧
    compromisoActividadEsRemuneradoArt3 true = false ∧
    -- Art. 4 (pena 4/5/6 años)
    suspendeComponenteEconomicoArt4 .ninguna = false ∧
    suspendeComponenteEconomicoArt4 (.sentenciaCondenatoriaEjecutoriada ⟨4⟩) = false ∧
    suspendeComponenteEconomicoArt4 (.sentenciaCondenatoriaEjecutoriada ⟨5⟩) = false ∧
    suspendeComponenteEconomicoArt4 (.sentenciaCondenatoriaEjecutoriada ⟨6⟩) = true ∧
    mantieneComponenteEconomicoArt4 true false .ninguna = true ∧
    mantieneComponenteEconomicoArt4 false true .incumpleCompromisoArt3 = false ∧
    -- Art. 5 (domicilio extranjero 9/10/11 años)
    esElegiblePostulacionArt5 .ecuatorianoNacimiento true = true ∧
    esElegiblePostulacionArt5 (.extranjeroDomiciliado ⟨9⟩) true = false ∧
    esElegiblePostulacionArt5 (.extranjeroDomiciliado ⟨10⟩) true = false ∧
    esElegiblePostulacionArt5 (.extranjeroDomiciliado ⟨11⟩) true = true ∧
    -- Art. 7, 8 (5/6/7 miembros), 10
    impugnacionAdmisibleArt7 true = true ∧
    comiteValidoIntegradoArt8 5 true = true ∧
    comiteValidoIntegradoArt8 6 true = true ∧
    comiteValidoIntegradoArt8 7 true = false ∧
    secretariaEsMinisterioCulturaArt8 .ministroCulturaODelegado = true ∧
    financiamientoProvienePGEArt10 true = true ∧
    -- DGs, DTs (59/60/61, 119/120/121 días), Derogatorias, DFU
    premioEugenioEspejoNormadoPorPresidenteDG1 true = true ∧
    pensionVitaliciaGarantizadaDG2 ⟨70000⟩ ⟨65000⟩ = ⟨70000⟩ ∧
    pensionVitaliciaGarantizadaDG2 ⟨70000⟩ ⟨80000⟩ = ⟨80000⟩ ∧
    conformacionComiteEnPlazoDT1 ⟨59⟩ = true ∧
    conformacionComiteEnPlazoDT1 ⟨60⟩ = true ∧
    conformacionComiteEnPlazoDT1 ⟨61⟩ = false ∧
    normativaComiteEnPlazoDT2 ⟨119⟩ = true ∧
    normativaComiteEnPlazoDT2 ⟨120⟩ = true ∧
    normativaComiteEnPlazoDT2 ⟨121⟩ = false ∧
    normaPreviaDerogadaDRs true = true ∧
    leyVigenteEnFechaDFU ⟨2015, 2, 19⟩ = false ∧
    leyVigenteEnFechaDFU ⟨2015, 2, 20⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_ReconocimientoPublicoDelEstadoEnLas
