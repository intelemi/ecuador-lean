import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_LasCamarasDeLaConstruccion

Formalización pura en Lean 4.36.0 (sin Mathlib, sin postulados externos, sin evaluación nativa externa)
de la **Ley de las Cámaras de la Construcción**
(R.O. 4, 05-09-1968; reforma 14-05-2008; 13/13 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Arts. 1, 6 y 9: declarados inconstitucionales (`estado = "inconstitucional"`), clasificados como `.no_operativa`.
  - Art. 4: derogado (`estado = "derogado"`), clasificado como `.no_operativa`.
  - Art. 5: directorio resuelve dentro de `8` días; recurso ante el Ministro de Obras Públicas
    en `15` días con silencio administrativo positivo si no dicta resolución.
  - Art. 8: publicación anual de la nómina de afiliados en el mes de abril (`mes = 4`).
  - DT1 y DT2: plazos transitorios de `180` días y `1` año respectivamente.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_LasCamarasDeLaConstruccion

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (13/13 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-las-camaras-de-la-construccion"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 13
  , fechaVigenciaDesde := 19680905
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
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive SolicitanteConstructorArt2 where
  | ingenieroOArquitecto
  | personaJuridicaConDirectorTecnico
  | otroSinRespaldoTecnico
  deriving DecidableEq, Repr, BEq

inductive CausalCancelacionArt7 where
  | condenaActosFraudulentos
  | incumplimientoReiteradoContratos
  | quiebraOInsolvenciaJudicial
  | ninguna
  deriving DecidableEq, Repr, BEq

inductive ResultadoRecursoArt5 where
  | sesionDirectorioEnPlazo
  | resueltoPorMinistro
  | aprobadoPorSilencioAdministrativo
  | negadoPorIncumplimientoRequisitos
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def esConstructorAfiliableArt2 (s : SolicitanteConstructorArt2)
    (cumpleLeyDefensaProfesional : Bool) : Bool :=
  match s with
  | .ingenieroOArquitecto => cumpleLeyDefensaProfesional
  | .personaJuridicaConDirectorTecnico => cumpleLeyDefensaProfesional
  | .otroSinRespaldoTecnico => false

def finalidadCamaraValidaArt3
    (desarrolloYDefensa fielCumplimiento fomentoYFerias analisisSuelo cooperacionPublica : Bool) : Bool :=
  desarrolloYDefensa || fielCumplimiento || fomentoYFerias || analisisSuelo || cooperacionPublica

def plazoSesionDirectorioDiasArt5 : Dias := ⟨8⟩
def plazoResolucionMinistroDiasArt5 : Dias := ⟨15⟩

def evaluarTramiteAfiliacionArt5 (cumpleRequisitos : Bool)
    (diasSesion diasResolucionMinistro : Dias) (ministroResolvio : Bool) : ResultadoRecursoArt5 :=
  if cumpleRequisitos && diasSesion.valor ≤ plazoSesionDirectorioDiasArt5.valor then
    .sesionDirectorioEnPlazo
  else if !cumpleRequisitos then
    .negadoPorIncumplimientoRequisitos
  else if ministroResolvio && diasResolucionMinistro.valor ≤ plazoResolucionMinistroDiasArt5.valor then
    .resueltoPorMinistro
  else if diasResolucionMinistro.valor > plazoResolucionMinistroDiasArt5.valor && !ministroResolvio then
    .aprobadoPorSilencioAdministrativo
  else
    .negadoPorIncumplimientoRequisitos

def procedeCancelacionYBloqueoArt7 (c : CausalCancelacionArt7) (rehabilitadoLegalmente : Bool) : Bool :=
  match c with
  | .ninguna => false
  | .condenaActosFraudulentos => !rehabilitadoLegalmente
  | .incumplimientoReiteradoContratos => !rehabilitadoLegalmente
  | .quiebraOInsolvenciaJudicial => !rehabilitadoLegalmente

def mesPublicacionNominaArt8 : Nat := 4

def nominaPublicadaEnMesLegalArt8 (mes : Nat) (contieneDatosCompletos : Bool) : Bool :=
  contieneDatosCompletos && decide (mes == mesPublicacionNominaArt8)

def plazoReformaEstatutosDiasDT1 : Dias := ⟨180⟩

def reformaEstatutosEnPlazoDT1 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoReformaEstatutosDiasDT1.valor)

def plazoLegalizacionAniosDT2 : Anios := ⟨1⟩

def legalizacionEnPlazoDT2 (aniosDesdeVigencia : Anios) : Bool :=
  decide (aniosDesdeVigencia.valor ≤ plazoLegalizacionAniosDT2.valor)

def contratoPrevioValidoHastaTerminacionDT3 (celebradoAntesVigencia : Bool) : Bool :=
  celebradoAntesVigencia

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaPublicacion : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacion.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 13/13
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Artículo declarado inconstitucional en el corpus oficial; sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Calificación de constructores (Ingenieros, Arquitectos y personas jurídicas bajo su dirección técnica) conforme Ley de Defensa Profesional."
    , funcionesAsociadas := ["esConstructorAfiliableArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Finalidades gremiales, contractuales, de fomento, estudio de suelos y cooperación pública."
    , funcionesAsociadas := ["finalidadCamaraValidaArt3"] }
  , { unidadId := "art-4"
    , categoria := .no_operativa
    , resumen := "Artículo derogado en el corpus oficial; sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-5"
    , categoria := .regla_derrotable
    , resumen := "Trámite de afiliación (sesión en 8 días) y recurso ante el Ministro de Obras Públicas (15 días con silencio administrativo positivo)."
    , funcionesAsociadas := ["evaluarTramiteAfiliacionArt5"] }
  , { unidadId := "art-6"
    , categoria := .no_operativa
    , resumen := "Artículo declarado inconstitucional en el corpus oficial; sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Causales taxativas de cancelación de matrícula y prohibición de reincorporación mientras no medie rehabilitación legal."
    , funcionesAsociadas := ["procedeCancelacionYBloqueoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Deber anual de publicar en abril la nómina completa de afiliados con especialidad, personal y domicilio."
    , funcionesAsociadas := ["nominaPublicadaEnMesLegalArt8"] }
  , { unidadId := "art-9"
    , categoria := .no_operativa
    , resumen := "Artículo declarado inconstitucional en el corpus oficial; sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para reforma estatutaria de cámaras preexistentes."
    , funcionesAsociadas := ["reformaEstatutosEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 1 año para legalización de personas naturales dedicadas a la construcción."
    , funcionesAsociadas := ["legalizacionEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Validez y ejecución hasta su terminación de contratos celebrados con personas naturales antes de la ley."
    , funcionesAsociadas := ["contratoPrevioValidoHastaTerminacionDT3"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia desde la publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_sin_respaldo_tecnico_no_es_constructor_art2 :
    ∀ (b : Bool), esConstructorAfiliableArt2 .otroSinRespaldoTecnico b = false := by
  intro b
  rfl

theorem thm_rehabilitado_levanta_cancelacion_art7 :
    ∀ (c : CausalCancelacionArt7), procedeCancelacionYBloqueoArt7 c true = false := by
  intro c
  cases c <;> rfl

theorem thm_silencio_administrativo_positivo_art5 :
    ∀ (ds dr : Dias),
      ds.valor > 8 → dr.valor > 15 →
      evaluarTramiteAfiliacionArt5 true ds dr false = .aprobadoPorSilencioAdministrativo := by
  intro ds dr hds hdr
  unfold evaluarTramiteAfiliacionArt5 plazoSesionDirectorioDiasArt5 plazoResolucionMinistroDiasArt5
  have h1 : ¬ (ds.valor ≤ 8) := by omega
  simp [h1, hdr]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    esConstructorAfiliableArt2 .ingenieroOArquitecto true = true ∧
    esConstructorAfiliableArt2 .otroSinRespaldoTecnico true = false ∧
    finalidadCamaraValidaArt3 true false false false false = true ∧
    -- Art. 5: 8 días sesión (7/8/9) y 15 días ministro (14/15/16)
    evaluarTramiteAfiliacionArt5 true ⟨7⟩ ⟨1⟩ false = .sesionDirectorioEnPlazo ∧
    evaluarTramiteAfiliacionArt5 true ⟨8⟩ ⟨1⟩ false = .sesionDirectorioEnPlazo ∧
    evaluarTramiteAfiliacionArt5 true ⟨9⟩ ⟨14⟩ true = .resueltoPorMinistro ∧
    evaluarTramiteAfiliacionArt5 true ⟨9⟩ ⟨15⟩ true = .resueltoPorMinistro ∧
    evaluarTramiteAfiliacionArt5 true ⟨9⟩ ⟨16⟩ true = .negadoPorIncumplimientoRequisitos ∧
    evaluarTramiteAfiliacionArt5 true ⟨9⟩ ⟨15⟩ false = .negadoPorIncumplimientoRequisitos ∧
    evaluarTramiteAfiliacionArt5 true ⟨9⟩ ⟨16⟩ false = .aprobadoPorSilencioAdministrativo ∧
    -- Art. 7 y Art. 8: mes = 4 (3 / 4 / 5)
    procedeCancelacionYBloqueoArt7 .quiebraOInsolvenciaJudicial false = true ∧
    nominaPublicadaEnMesLegalArt8 3 true = false ∧
    nominaPublicadaEnMesLegalArt8 4 true = true ∧
    nominaPublicadaEnMesLegalArt8 5 true = false ∧
    -- DT1: 180 días (179/180/181), DT2: 1 año (0/1/2), DT3 y DFU
    reformaEstatutosEnPlazoDT1 ⟨179⟩ = true ∧
    reformaEstatutosEnPlazoDT1 ⟨180⟩ = true ∧
    reformaEstatutosEnPlazoDT1 ⟨181⟩ = false ∧
    legalizacionEnPlazoDT2 ⟨0⟩ = true ∧
    legalizacionEnPlazoDT2 ⟨1⟩ = true ∧
    legalizacionEnPlazoDT2 ⟨2⟩ = false ∧
    contratoPrevioValidoHastaTerminacionDT3 true = true ∧
    leyVigenteDesdeRO true ⟨10⟩ ⟨10⟩ = true ∧
    leyVigenteDesdeRO true ⟨9⟩ ⟨10⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_LasCamarasDeLaConstruccion
