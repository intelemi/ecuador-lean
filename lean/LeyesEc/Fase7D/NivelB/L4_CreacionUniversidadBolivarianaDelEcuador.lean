import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionUniversidadBolivarianaDelEcuador

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa)
de la **Ley de Creación de la Universidad Bolivariana del Ecuador**
(R.O. 5to. S. No. 452, 14 de mayo de 2021; 9/9 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 1 crea la UBE como institución de educación superior de derecho privado, sin fines de lucro,
    con personería jurídica propia y autonomía.
  - Art. 3 lit. h) ordena incorporar obligatoriamente al presupuesto del ejercicio siguiente los saldos
    comprometidos no devengados para ciencia, tecnología, proyectos académicos y de investigación.
  - Art. 4 fija tres carreras iniciales: Ingeniería en Biomedicina, Licenciatura en Auditoría y Control
    de Gestión, y Licenciatura en Seguridad y Salud Ocupacional.
  - Disposición Transitoria Segunda fija plazo máximo de `90` días desde designación de autoridades para
    iniciar los trámites de aprobación del Estatuto.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionUniversidadBolivarianaDelEcuador

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (9/9 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-de-la-universidad-bolivariana-del-ecuador"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 9
  , fechaVigenciaDesde := 20210514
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
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CarreraInicialUbeArt4 where
  | ingenieriaBiomedicina
  | auditoriaYControlGestion
  | seguridadYSaludOcupacional
  | otraCarreraAprobadaSistema
  deriving DecidableEq, Repr, BEq

inductive FuentePatrimonioUbeArt3 where
  | bienesPropiosYFuturos
  | matriculasDerechosAranceles
  | actividadesProductorasSinLucro
  | herenciasLegadosDonaciones
  | fondosAutogeneradosYPropiedadIntelectual
  | saldosInvestigacionArrastrados
  | cooperacionInternacionalYOtrasLoes
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def estatutoJuridicoUbeArt1 (derechoPrivado sinFinesLucro autonoma promotoresLegales : Bool) : Bool :=
  derechoPrivado && sinFinesLucro && autonoma && promotoresLegales

def sedeAutorizadaUbeArt2 (enCantonDuranGuayas aprobadaPorCESFueraProvincia : Bool) : Bool :=
  enCantonDuranGuayas || aprobadaPorCESFueraProvincia

def fuentePatrimonialUbeValidaArt3
    (f : FuentePatrimonioUbeArt3) (sinFinesLucroEnBeneficioInstitucion : Bool) : Bool :=
  match f with
  | .actividadesProductorasSinLucro => sinFinesLucroEnBeneficioInstitucion
  | _ => true

def saldoInvestigacionIncorporadoSiguienteEjercicioArt3
    (comprometidoCienciaInvestigacion noDevengadoFinEjercicio : Bool) : Bool :=
  comprometidoCienciaInvestigacion && noDevengadoFinEjercicio

def esCarreraInicialUbeArt4 (c : CarreraInicialUbeArt4) : Bool :=
  match c with
  | .otraCarreraAprobadaSistema => false
  | _ => true

def ofertaCarreraUbeValidaDGU (c : CarreraInicialUbeArt4) (tramiteAprobadoOrganosCompetentes : Bool) : Bool :=
  esCarreraInicialUbeArt4 c || tramiteAprobadoOrganosCompetentes

def designacionAutoridadesUbeValidaDT1 (conformeCreLoesYReglamentoCreacion : Bool) : Bool :=
  conformeCreLoesYReglamentoCreacion

def plazoMaxEstatutoUbeDT2 : Dias := ⟨90⟩

def inicioTramiteEstatutoUbeEnPlazoDT2 (diasDesdeDesignacionAutoridades : Dias) : Bool :=
  decide (diasDesdeDesignacionAutoridades.valor ≤ plazoMaxEstatutoUbeDT2.valor)

def transferenciaBienesUbeValidaDT3 (plazosYProcedimientosLoes : Bool) : Bool :=
  plazosYProcedimientosLoes

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaRO fechaActual

-- ============================================================================
-- 4. Clasificación exhaustiva 9/9
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación de la UBE como IES de derecho privado, sin fines de lucro, con personería jurídica y autonomía."
    , funcionesAsociadas := ["estatutoJuridicoUbeArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Sede matriz en Durán (Guayas) y posibilidad de sedes fuera de la provincia aprobadas por el CES."
    , funcionesAsociadas := ["sedeAutorizadaUbeArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Patrimonio, fuentes de financiamiento e incorporación obligatoria de saldos de investigación no devengados."
    , funcionesAsociadas := ["fuentePatrimonialUbeValidaArt3", "saldoInvestigacionIncorporadoSiguienteEjercicioArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Tres carreras iniciales aprobadas por informe favorable del CES."
    , funcionesAsociadas := ["esCarreraInicialUbeArt4"] }
  , { unidadId := "disposicion-general-unica"
    , categoria := .regla_determinista
    , resumen := "Oferta de carreras iniciales, trámite para nuevas carreras y supletoriedad de CRE, LOES y normativa CES."
    , funcionesAsociadas := ["ofertaCarreraUbeValidaDGU"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Designación de órganos colegiados y autoridades conforme CRE, LOES y reglamentos aplicables."
    , funcionesAsociadas := ["designacionAutoridadesUbeValidaDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días desde designación de autoridades para iniciar trámites de aprobación del Estatuto."
    , funcionesAsociadas := ["inicioTramiteEstatutoUbeEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Transferencia de bienes y recursos conforme plazos y procedimientos determinados en la LOES."
    , funcionesAsociadas := ["transferenciaBienesUbeValidaDT3"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_carreras_iniciales_habilitadas_sin_tramite_adicional_dgu :
    ∀ (c : CarreraInicialUbeArt4) (t : Bool),
      c ≠ .otraCarreraAprobadaSistema →
      ofertaCarreraUbeValidaDGU c t = true := by
  intro c t hc
  cases c with
  | otraCarreraAprobadaSistema => exact False.elim (hc rfl)
  | ingenieriaBiomedicina => rfl
  | auditoriaYControlGestion => rfl
  | seguridadYSaludOcupacional => rfl

theorem thm_tramite_estatuto_fuera_90_dias_dt2 :
    ∀ (d : Dias), d.valor > 90 → inicioTramiteEstatutoUbeEnPlazoDT2 d = false := by
  intro d hd
  unfold inicioTramiteEstatutoUbeEnPlazoDT2 plazoMaxEstatutoUbeDT2
  simp only [decide_eq_false_iff_not]
  omega

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    estatutoJuridicoUbeArt1 true true true true = true ∧
    sedeAutorizadaUbeArt2 true false = true ∧
    sedeAutorizadaUbeArt2 false true = true ∧
    fuentePatrimonialUbeValidaArt3 .actividadesProductorasSinLucro true = true ∧
    fuentePatrimonialUbeValidaArt3 .actividadesProductorasSinLucro false = false ∧
    saldoInvestigacionIncorporadoSiguienteEjercicioArt3 true true = true ∧
    esCarreraInicialUbeArt4 .ingenieriaBiomedicina = true ∧
    esCarreraInicialUbeArt4 .otraCarreraAprobadaSistema = false ∧
    ofertaCarreraUbeValidaDGU .seguridadYSaludOcupacional false = true ∧
    ofertaCarreraUbeValidaDGU .otraCarreraAprobadaSistema false = false ∧
    ofertaCarreraUbeValidaDGU .otraCarreraAprobadaSistema true = true ∧
    designacionAutoridadesUbeValidaDT1 true = true ∧
    inicioTramiteEstatutoUbeEnPlazoDT2 ⟨89⟩ = true ∧
    inicioTramiteEstatutoUbeEnPlazoDT2 ⟨90⟩ = true ∧
    inicioTramiteEstatutoUbeEnPlazoDT2 ⟨91⟩ = false ∧
    transferenciaBienesUbeValidaDT3 true = true ∧
    leyVigenteDesdeRO true ⟨2021, 5, 14⟩ ⟨2021, 5, 14⟩ = true ∧
    leyVigenteDesdeRO true ⟨2021, 5, 13⟩ ⟨2021, 5, 14⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionUniversidadBolivarianaDelEcuador
