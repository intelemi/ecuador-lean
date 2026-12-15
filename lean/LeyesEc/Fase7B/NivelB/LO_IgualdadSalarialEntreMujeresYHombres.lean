import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_IgualdadSalarialEntreMujeresYHombres

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para la Igualdad Salarial entre Mujeres y Hombres**
(R.O. 481, Suplemento, 19-01-2024; 21/21 unidades).
-/

namespace LeyesEc.Fase7B.NivelB.LO_IgualdadSalarialEntreMujeresYHombres

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (21/21 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-la-igualdad-salarial-entre-mujeres-y-hombres"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 21
  , fechaVigenciaDesde := 20240119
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive SectorEmpleadorArt4 where
  | publico
  | privado
  deriving DecidableEq, Repr, BEq

inductive GeneroPersonaTrabajadora where
  | mujer
  | hombre
  deriving DecidableEq, Repr, BEq

structure EvaluacionIgualValorArt5 where
  competenciasYCalificacionesEquiv : Bool
  condicionesLaboralesEquiv : Bool
  esfuerzoEquiv : Bool
  responsabilidadEquiv : Bool
  deriving DecidableEq, Repr, BEq

inductive AutoridadReceptoraDenunciaArt11 where
  | unidadTalentoHumanoPublica
  | enteRectorPoliticaLaboral
  deriving DecidableEq, Repr, BEq

inductive RegimenSancionArt14 where
  | losepYNormativaPublica
  | codigoDelTrabajo
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraTrabajoIgualValorArt5yDT1 : FormalisationBoundary :=
  { unidadId := "disposicion-transitoria-primera"
  , conceptoIndeterminado :=
      "Metodologías, parámetros y ponderación técnica para evaluar puestos de trabajo de igual valor"
  , motivoAbstencion :=
      "La ponderación analítica concreta de competencias, condiciones, esfuerzo y responsabilidad entre puestos heterogéneos se difiere a las metodologías de la mesa sectorial del ente rector laboral."
  , autoridadInterprete :=
      "Órgano rector de la política laboral y mesa sectorial"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 4: Ámbito obligatorio en todo el territorio nacional (público y privado)
def esObligatoriaEnTerritorioArt4 (enTerritorioNacional : Bool) (sector : SectorEmpleadorArt4) : Bool :=
  let _ := sector
  enTerritorioNacional

-- Art. 5: Brecha de género en remuneración (en puntos base respecto a remuneración hombres) y trabajo de igual valor
def brechaGeneroBpsArt5 (remHombres remMujeres : CentavosUSD) : Int :=
  if remHombres.valor == 0 then 0
  else
    let diff : Int := (remHombres.valor : Int) - (remMujeres.valor : Int)
    (diff * 10000) / (remHombres.valor : Int)

def esTrabajoIgualValorArt5 (e : EvaluacionIgualValorArt5) : Bool :=
  e.competenciasYCalificacionesEquiv &&
  e.condicionesLaboralesEquiv &&
  e.esfuerzoEquiv &&
  e.responsabilidadEquiv

-- Art. 6: Obligación de remuneración igualitaria por mismo trabajo o trabajo de igual valor
def cumpleIgualdadRemuneracionArt6 (mismoOTraIgualValor : Bool)
    (remHombres remMujeres : CentavosUSD) : Bool :=
  if !mismoOTraIgualValor then true
  else decide (remHombres.valor == remMujeres.valor)

-- Art. 7, 8, 9, 10: Capacitación continua, sensibilización, reporte anual y certificación
structure CumplimientoPreventivoEmpleador where
  capacitacionContinuaRegistrada : Bool
  sensibilizacionSinDiscriminacion : Bool
  reporteAnualEntregado : Bool
  igualdadSalarialVerificada : Bool
  deriving DecidableEq, Repr, BEq

def cumpleCapacitacionArt7 (c : CumplimientoPreventivoEmpleador) : Bool :=
  c.capacitacionContinuaRegistrada

def cumpleSensibilizacionArt8 (c : CumplimientoPreventivoEmpleador) : Bool :=
  c.sensibilizacionSinDiscriminacion

def cumpleReporteAnualArt9 (c : CumplimientoPreventivoEmpleador) : Bool :=
  c.reporteAnualEntregado

def otorgaCertificacionYPublicacionArt10 (c : CumplimientoPreventivoEmpleador) : Bool :=
  c.capacitacionContinuaRegistrada &&
  c.sensibilizacionSinDiscriminacion &&
  c.reporteAnualEntregado &&
  c.igualdadSalarialVerificada

-- Art. 11: Autoridad receptora de denuncia según sector
def autoridadCompetenteDenunciaArt11 (sector : SectorEmpleadorArt4) : AutoridadReceptoraDenunciaArt11 :=
  match sector with
  | .publico => .unidadTalentoHumanoPublica
  | .privado => .enteRectorPoliticaLaboral

-- Art. 12: Término máximo de respuesta escrita y justificada = 15 días; impugnación ante ente rector
def plazoRespuestaDenunciaDiasArt12 : Dias := ⟨15⟩

def respuestaDenunciaEnTerminoArt12 (diasTranscurridos : Dias) (porEscritoJustificada : Bool) : Bool :=
  porEscritoJustificada && decide (diasTranscurridos.valor ≤ plazoRespuestaDenunciaDiasArt12.valor)

/-- Anomalía literal en Art. 12 inc. 2: remite la segunda instancia a "la trabajadora o servidora pública",
    mientras el Art. 11 legitima a "la o el trabajador, obrero y servidor público". -/
def puedeAcudirEnteRectorLiteralArt12 (genero : GeneroPersonaTrabajadora) (insatisfecha : Bool) : Bool :=
  match genero with
  | .mujer => insatisfecha
  | .hombre => false

-- Art. 13: Reparación retroactiva de la diferencia salarial + ajuste a igual valor
def diferenciaRetroactivaMensualArt13 (remReferenciaIgualValor remPercibida : CentavosUSD) : CentavosUSD :=
  ⟨remReferenciaIgualValor.valor - remPercibida.valor⟩

def pagoRetroactivoTotalArt13 (remReferenciaIgualValor remPercibida : CentavosUSD) (mesesVulneracion : Meses) : CentavosUSD :=
  ⟨(diferenciaRetroactivaMensualArt13 remReferenciaIgualValor remPercibida).valor * mesesVulneracion.valor⟩

-- Art. 14: Régimen sancionatorio según relación contractual
def regimenSancionatorioAplicableArt14 (incumplimientoComprobado : Bool)
    (sector : SectorEmpleadorArt4) : Option RegimenSancionArt14 :=
  if !incumplimientoComprobado then none
  else
    match sector with
    | .publico => some .losepYNormativaPublica
    | .privado => some .codigoDelTrabajo

-- Disposiciones Generales Primera, Segunda y Tercera
def mesDiaIgualdadRemuneracionDG2 : Nat := 9
def diaIgualdadRemuneracionDG2 : Nat := 18

def esDiaIgualdadRemuneracionDG2 (f : FechaCalendario) : Bool :=
  decide (f.mes == mesDiaIgualdadRemuneracionDG2) &&
  decide (f.dia == diaIgualdadRemuneracionDG2)

def tieneCompetenciaObservanciaDGs (esDefensoriaPuebloOEnteRectorLaboral : Bool) : Bool :=
  esDefensoriaPuebloOEnteRectorLaboral

-- Disposición Transitoria Segunda: Reglamento en 60 días desde publicación en R.O.
def plazoReglamentoDiasDT2 : Dias := ⟨60⟩

def reglamentoCertificacionEnPlazoDT2 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoReglamentoDiasDT2.valor)

-- Disposición Derogatoria Única: Derogatoria de normas de igual o menor jerarquía que limiten el objeto
def normaInferiorOIgualDerogadaDDU (p : Peldano425) (limitaObjetoIgualdad : Bool) : Bool :=
  limitaObjetoIgualdad && peldanoSuperiorOIgual .leyOrganica p

-- Disposición Final Única: Vigencia desde publicación en R.O. (2024-01-19)
def fechaVigenciaLeyDFU : FechaCalendario := ⟨2024, 1, 19⟩

def leyVigenteEnFechaDFU (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU fechaConsulta

-- ============================================================================
-- 5. Clasificación exhaustiva 21/21
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: garantizar la igualdad de remuneración por mismo trabajo o trabajo de igual valor."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Finalidad declarativo-teleológica: erradicar prácticas discriminatorias y eliminar la brecha salarial de género."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Cláusula de aplicación directa de principios constitucionales e instrumentos internacionales ratificados."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Ámbito territorial nacional y observancia obligatoria en sector público y sector privado."
    , funcionesAsociadas := ["esObligatoriaEnTerritorioArt4"] }
  , { unidadId := "art-5"
    , categoria := .definicion
    , resumen := "Definiciones legales: brecha de género en remuneración, remuneración y los 4 criterios de trabajo de igual valor."
    , funcionesAsociadas := ["brechaGeneroBpsArt5", "esTrabajoIgualValorArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Obligación de todo empleador público y privado de remunerar igualitariamente por mismo trabajo o igual valor."
    , funcionesAsociadas := ["cumpleIgualdadRemuneracionArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Capacitación continua obligatoria sobre derechos laborales, igualdad y no discriminación con registro por ente rector."
    , funcionesAsociadas := ["cumpleCapacitacionArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Obligación del empleador de promover acciones de sensibilización y visibilización del valor del trabajo."
    , funcionesAsociadas := ["cumpleSensibilizacionArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Obligación de presentar reporte anual de acciones y cumplimiento ante el órgano rector de la política laboral."
    , funcionesAsociadas := ["cumpleReporteAnualArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Otorgamiento de certificación de cumplimiento por el ente rector y difusión pública en medios masivos."
    , funcionesAsociadas := ["otorgaCertificacionYPublicacionArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Vía de denuncia: Unidad de Talento Humano en sector público y órgano rector laboral en sector privado."
    , funcionesAsociadas := ["autoridadCompetenteDenunciaArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Término máximo de 15 días para respuesta escrita justificada e impugnación ante el ente rector del trabajo."
    , funcionesAsociadas := ["respuestaDenunciaEnTerminoArt12", "puedeAcudirEnteRectorLiteralArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Reparación ante vulneración verificada: pago retroactivo de la diferencia salarial y fijación de nueva remuneración."
    , funcionesAsociadas := ["diferenciaRetroactivaMensualArt13", "pagoRetroactivoTotalArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Sanción por incumplimiento según el régimen jurídico laboral aplicable a la relación contractual."
    , funcionesAsociadas := ["regimenSancionatorioAplicableArt14"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Atribución a la Defensoría del Pueblo de procesos de observancia, seguimiento y defensa de la Ley."
    , funcionesAsociadas := ["tieneCompetenciaObservanciaDGs"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Declaración del 18 de septiembre de cada año como Día de la Igualdad de Remuneración."
    , funcionesAsociadas := ["esDiaIgualdadRemuneracionDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Atribución al órgano rector de la política laboral de procesos de observancia, seguimiento y defensa."
    , funcionesAsociadas := ["tieneCompetenciaObservanciaDGs"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_mixta
    , resumen := "Mesa sectorial, metodologías de evaluación de igual valor (frontera abierta) y prohibición de discriminación por maternidad/lactancia."
    , funcionesAsociadas := ["esTrabajoIgualValorArt5", "fronteraTrabajoIgualValorArt5yDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días desde publicación en R.O. para emitir el Reglamento de certificación y publicación."
    , funcionesAsociadas := ["reglamentoCertificacionEnPlazoDT2"] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .regla_determinista
    , resumen := "Derogatoria expresa de normas de igual o menor jerarquía (peldaño >= 3) que limiten el objeto de la Ley."
    , funcionesAsociadas := ["normaInferiorOIgualDerogadaDDU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia inmediata a partir de su publicación en el Registro Oficial (19-01-2024)."
    , funcionesAsociadas := ["leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_brecha_cero_si_igual_remuneracion_art5 :
    ∀ (r : CentavosUSD),
      brechaGeneroBpsArt5 r r = 0 := by
  intro r
  unfold brechaGeneroBpsArt5
  split
  · rfl
  · simp

theorem thm_igualdad_cumplida_implica_brecha_cero_art5y6 :
    ∀ (rH rM : CentavosUSD),
      cumpleIgualdadRemuneracionArt6 true rH rM = true →
      brechaGeneroBpsArt5 rH rM = 0 := by
  intro rH rM h
  unfold cumpleIgualdadRemuneracionArt6 at h
  simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte, decide_eq_true_eq] at h
  have hEq : rH = rM := by
    cases rH; cases rM; simp_all
  rw [hEq]
  exact thm_brecha_cero_si_igual_remuneracion_art5 rM

theorem thm_certificacion_art10_requiere_cuatro_deberes :
    ∀ (c : CumplimientoPreventivoEmpleador),
      otorgaCertificacionYPublicacionArt10 c = true →
      cumpleCapacitacionArt7 c = true ∧
      cumpleSensibilizacionArt8 c = true ∧
      cumpleReporteAnualArt9 c = true ∧
      c.igualdadSalarialVerificada = true := by
  intro c h
  unfold otorgaCertificacionYPublicacionArt10 at h
  unfold cumpleCapacitacionArt7 cumpleSensibilizacionArt8 cumpleReporteAnualArt9
  simp only [Bool.and_eq_true] at h
  exact ⟨h.1.1.1, h.1.1.2, h.1.2, h.2⟩

theorem thm_pago_retroactivo_monotono_en_meses_art13 :
    ∀ (ref perc : CentavosUSD) (m1 m2 : Meses),
      m1.valor ≤ m2.valor →
      (pagoRetroactivoTotalArt13 ref perc m1).valor ≤
      (pagoRetroactivoTotalArt13 ref perc m2).valor := by
  intro ref perc m1 m2 h
  unfold pagoRetroactivoTotalArt13
  exact Nat.mul_le_mul_left _ h

theorem thm_derogatoria_respeta_jerarquia_constitucional :
    ∀ (lim : Bool),
      normaInferiorOIgualDerogadaDDU .constitucion lim = false ∧
      normaInferiorOIgualDerogadaDDU .tratadoConvenioInternacional lim = false := by
  intro lim
  cases lim <;> decide

theorem thm_respuesta_sin_escrito_no_cumple_art12 :
    ∀ (d : Dias),
      respuestaDenunciaEnTerminoArt12 d false = false := by
  intro d
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 4, 5, 6
    esObligatoriaEnTerritorioArt4 true .publico = true ∧
    esObligatoriaEnTerritorioArt4 false .privado = false ∧
    brechaGeneroBpsArt5 ⟨10000⟩ ⟨8000⟩ = 2000 ∧
    brechaGeneroBpsArt5 ⟨10000⟩ ⟨10000⟩ = 0 ∧
    esTrabajoIgualValorArt5 ⟨true, true, true, true⟩ = true ∧
    esTrabajoIgualValorArt5 ⟨true, true, false, true⟩ = false ∧
    cumpleIgualdadRemuneracionArt6 true ⟨50000⟩ ⟨50000⟩ = true ∧
    cumpleIgualdadRemuneracionArt6 true ⟨50000⟩ ⟨49999⟩ = false ∧
    -- Art. 7, 8, 9, 10, 11
    cumpleCapacitacionArt7 ⟨true, false, false, false⟩ = true ∧
    cumpleSensibilizacionArt8 ⟨false, true, false, false⟩ = true ∧
    cumpleReporteAnualArt9 ⟨false, false, true, false⟩ = true ∧
    otorgaCertificacionYPublicacionArt10 ⟨true, true, true, true⟩ = true ∧
    otorgaCertificacionYPublicacionArt10 ⟨true, true, false, true⟩ = false ∧
    autoridadCompetenteDenunciaArt11 .publico = .unidadTalentoHumanoPublica ∧
    autoridadCompetenteDenunciaArt11 .privado = .enteRectorPoliticaLaboral ∧
    -- Art. 12 (14/15/16 días), 13, 14
    respuestaDenunciaEnTerminoArt12 ⟨14⟩ true = true ∧
    respuestaDenunciaEnTerminoArt12 ⟨15⟩ true = true ∧
    respuestaDenunciaEnTerminoArt12 ⟨16⟩ true = false ∧
    puedeAcudirEnteRectorLiteralArt12 .mujer true = true ∧
    puedeAcudirEnteRectorLiteralArt12 .hombre true = false ∧
    diferenciaRetroactivaMensualArt13 ⟨80000⟩ ⟨65000⟩ = ⟨15000⟩ ∧
    pagoRetroactivoTotalArt13 ⟨80000⟩ ⟨65000⟩ ⟨6⟩ = ⟨90000⟩ ∧
    regimenSancionatorioAplicableArt14 true .publico = some .losepYNormativaPublica ∧
    regimenSancionatorioAplicableArt14 true .privado = some .codigoDelTrabajo ∧
    -- DGs (18-09: mes 8/9/10, día 17/18/19), DT2 (59/60/61 días), DDU, DFU
    tieneCompetenciaObservanciaDGs true = true ∧
    esDiaIgualdadRemuneracionDG2 ⟨2025, 8, 18⟩ = false ∧
    esDiaIgualdadRemuneracionDG2 ⟨2025, 9, 17⟩ = false ∧
    esDiaIgualdadRemuneracionDG2 ⟨2025, 9, 18⟩ = true ∧
    esDiaIgualdadRemuneracionDG2 ⟨2025, 9, 19⟩ = false ∧
    esDiaIgualdadRemuneracionDG2 ⟨2025, 10, 18⟩ = false ∧
    reglamentoCertificacionEnPlazoDT2 ⟨59⟩ = true ∧
    reglamentoCertificacionEnPlazoDT2 ⟨60⟩ = true ∧
    reglamentoCertificacionEnPlazoDT2 ⟨61⟩ = false ∧
    normaInferiorOIgualDerogadaDDU .decretoReglamento true = true ∧
    normaInferiorOIgualDerogadaDDU .constitucion true = false ∧
    leyVigenteEnFechaDFU ⟨2024, 1, 18⟩ = false ∧
    leyVigenteEnFechaDFU ⟨2024, 1, 19⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_IgualdadSalarialEntreMujeresYHombres
