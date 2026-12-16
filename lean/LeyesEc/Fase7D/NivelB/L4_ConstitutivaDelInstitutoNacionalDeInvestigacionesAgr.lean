import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_ConstitutivaDelInstitutoNacionalDeInvestigacionesAgr

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos)
de la **Ley Constitutiva del Instituto Nacional de Investigaciones Agropecuarias**
(R.O. S. 315, 16-04-2004; última reforma 26-02-2015; 17/17 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 6 regula el Directorio tripartito (con voto dirimente de la Presidencia), quórum de
    decisión por mayoría (`≥ 2` de `3` miembros) y periodicidad mínima de sesiones de al menos
    una vez cada `3` meses.
  - Arts. 7 y 15 constan como derogados (`estado = "derogado"`), clasificados como
    `.no_operativa` con `funcionesAsociadas := []`.
  - Art. 9 exige nacionalidad ecuatoriana, título de postgrado (maestría) en ciencias
    agropecuarias y al menos `10` años de experiencia en Investigación Agropecuaria.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_ConstitutivaDelInstitutoNacionalDeInvestigacionesAgr

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (17/17 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-constitutiva-del-instituto-nacional-de-investigaciones-agrope"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 17
  , fechaVigenciaDesde := 20040416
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
  , "disposicion-final-primera"
  , "disposicion-final-segunda"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive OrganoINIAPArt5 where
  | juntaDirectiva
  | direccionGeneral
  | subdireccionGeneral
  | direccionEstacionExperimental
  | instanciaTecnicaOAdministrativa
  deriving DecidableEq, Repr, BEq

inductive ClaseSemillaArt4 where
  | basica
  | registrada
  | pieDeCria
  | materialVegetativoMejorado
  | certificada
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Frontera explícita de abstención
-- ============================================================================

def fronteraArt12ExperienciaEstaciones : FormalisationBoundary :=
  { unidadId := "art-12"
  , conceptoIndeterminado := "Reconocida experiencia en materia de investigación agropecuaria"
  , motivoAbstencion :=
      "La suficiencia cualitativa de la 'reconocida experiencia' para dirigir estaciones experimentales se evalúa reglamentariamente en el proceso de designación."
  , autoridadInterprete := "Directorio / Dirección Ejecutiva del INIAP conforme al Reglamento Orgánico Funcional"
  }

-- ============================================================================
-- 4. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1, Art. 2 y Art. 3
def naturalezaJuridicaINIAPArt1
    (entidadPublica patrimonioPropio autonomiaAdscritaAgraria : Bool) : Bool :=
  entidadPublica && patrimonioPropio && autonomiaAdscritaAgraria

def sedeYDependenciasValidasArt2 (sedePrincipalEnQuito dentroTerritorioNacional : Bool) : Bool :=
  sedePrincipalEnQuito && dentroTerritorioNacional

def cumpleObjetivoINIAPArt3 (investigacionYConservacion incrementoProductividad : Bool) : Bool :=
  investigacionYConservacion || incrementoProductividad

-- Art. 4 y Art. 5
def produccionSemillasAutorizadaArt4 (clase : ClaseSemillaArt4) (autorizacionMinistroAgrariaEInforme : Bool) : Bool :=
  match clase with
  | .certificada => autorizacionMinistroAgrariaEInforme
  | _ => true

def esOrganoEstructuraArt5 (_o : OrganoINIAPArt5) : Bool :=
  true

-- Art. 6: 3 miembros con voto, mayoría ≥ 2 votos, sesión al menos cada 3 meses
def totalMiembrosDirectorioArt6 : Nat := 3
def quorumDecisionDirectorioArt6 : Nat := 2
def maxMesesEntreSesionesArt6 : Meses := ⟨3⟩

def decisionDirectorioValidaArt6
    (votosFavorables : Nat) (empateConVotoPresidente : Bool) (mesesDesdeUltimaSesion : Meses) : Bool :=
  let mayoria := decide (quorumDecisionDirectorioArt6 ≤ votosFavorables &&
                         votosFavorables ≤ totalMiembrosDirectorioArt6) || empateConVotoPresidente
  mayoria && decide (mesesDesdeUltimaSesion.valor ≤ maxMesesEntreSesionesArt6.valor)

-- Art. 8
def atribucionDirectorioValidaArt8 (organoMaximo apruebaPlanPresupuestoONombraDirector : Bool) : Bool :=
  organoMaximo && apruebaPlanPresupuestoONombraDirector

-- Art. 9: ecuatoriano, maestría, ≥ 10 años experiencia, conocimiento administración investigación
def minAniosExperienciaDirectorArt9 : Anios := ⟨10⟩

def calificaDirectorOSubdirectorArt9
    (esEcuatoriano tieneMaestriaAgropecuaria tieneConocimientoAdmin : Bool)
    (aniosExperiencia : Anios) : Bool :=
  esEcuatoriano && tieneMaestriaAgropecuaria && tieneConocimientoAdmin &&
    decide (aniosExperiencia.valor ≥ minAniosExperienciaDirectorArt9.valor)

-- Art. 10, Art. 11 y Art. 12
def representacionYActosDirectorArt10 (ejerceRepresentacionLegal someteADirectorio : Bool) : Bool :=
  ejerceRepresentacionLegal && someteADirectorio

def subrogacionValidaArt11 (ausenciaDirectorGeneral esSubdirectorGeneral : Bool) : Bool :=
  ausenciaDirectorGeneral && esSubdirectorGeneral

def calificaDirectorEstacionArt12 (esEcuatoriano postgradoAgropecuario experienciaReconocida : Bool) : Bool :=
  esEcuatoriano && postgradoAgropecuario && experienciaReconocida

-- Art. 13 y Art. 14
def integraPatrimonioINIAPArt13 (tituloLegitimoOPresupuesto : Bool) : Bool :=
  tituloLegitimoOPresupuesto

def propiedadIntelectualINIAPArt14 (producidoPorInvestigacionINIAP facilitaAResultadosProductores : Bool) : Bool :=
  producidoPorInvestigacionINIAP && facilitaAResultadosProductores

-- Disposiciones Finales Primera y Segunda
def normaPreviaDerogadaDF1 (esDecretoListado1959a1970 : Bool) : Bool :=
  !esDecretoListado1959a1970

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaConsulta fechaRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaRO fechaConsulta

-- ============================================================================
-- 5. Clasificación exhaustiva 17/17
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Naturaleza del INIAP: entidad pública con personalidad jurídica, patrimonio propio, autonomía y adscripción agraria."
    , funcionesAsociadas := ["naturalezaJuridicaINIAPArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Domicilio principal en Quito y facultad de establecer oficinas y estaciones en el territorio nacional."
    , funcionesAsociadas := ["sedeYDependenciasValidasArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Objetivos de investigación, conservación de recursos e incremento sostenido de la productividad agropecuaria."
    , funcionesAsociadas := ["cumpleObjetivoINIAPArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_derrotable
    , resumen := "Funciones de investigación, transferencia y comercialización de semillas; semilla certificada requiere autorización ministerial."
    , funcionesAsociadas := ["produccionSemillasAutorizadaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Estructura orgánica: Junta Directiva, Dirección General, Subdirección General y direcciones de estaciones experimentales."
    , funcionesAsociadas := ["esOrganoEstructuraArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Conformación tripartita del Directorio, voto dirimente presidencial, mayoría de decisiones y sesiones al menos cada 3 meses."
    , funcionesAsociadas := ["totalMiembrosDirectorioArt6", "quorumDecisionDirectorioArt6", "maxMesesEntreSesionesArt6", "decisionDirectorioValidaArt6"] }
  , { unidadId := "art-7"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del Directorio como órgano máximo de administración, presupuesto, nombramiento y enajenación."
    , funcionesAsociadas := ["atribucionDirectorioValidaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Requisitos para Director y Subdirector General: ecuatoriano, maestría agropecuaria y ≥ 10 años de experiencia."
    , funcionesAsociadas := ["minAniosExperienciaDirectorArt9", "calificaDirectorOSubdirectorArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Deberes y atribuciones del Director Ejecutivo, incluida la representación legal, judicial y extrajudicial."
    , funcionesAsociadas := ["representacionYActosDirectorArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Subrogación del Director General por el Subdirector General durante su ausencia."
    , funcionesAsociadas := ["subrogacionValidaArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_mixta
    , resumen := "Requisitos para directores de estaciones experimentales: ecuatorianos, postgrado agropecuario y experiencia reconocida."
    , funcionesAsociadas := ["calificaDirectorEstacionArt12", "fronteraArt12ExperienciaEstaciones"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Integración de recursos y patrimonio del INIAP (bienes, ingresos propios, cooperación, legados y PGE)."
    , funcionesAsociadas := ["integraPatrimonioINIAPArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Titularidad del INIAP sobre material genético, variedades e información científica conforme Ley de Propiedad Intelectual."
    , funcionesAsociadas := ["propiedadIntelectualINIAPArt14"] }
  , { unidadId := "art-15"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-primera"
    , categoria := .regla_determinista
    , resumen := "Derogatorias expresas de decretos constitutivos previos de 1959 a 1970."
    , funcionesAsociadas := ["normaPreviaDerogadaDF1"] }
  , { unidadId := "disposicion-final-segunda"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la ley y sus reformas desde la publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_semilla_certificada_requiere_autorizacion_art4 :
    produccionSemillasAutorizadaArt4 .certificada false = false := by
  rfl

theorem thm_menos_10_anios_impide_direccion_art9 :
    ∀ (ec mae adm : Bool) (exp : Anios),
      exp.valor < 10 →
      calificaDirectorOSubdirectorArt9 ec mae adm exp = false := by
  intro ec mae adm exp hlt
  unfold calificaDirectorOSubdirectorArt9 minAniosExperienciaDirectorArt9
  have hdec : decide (exp.valor ≥ 10) = false := decide_eq_false (by omega)
  simp [hdec]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    naturalezaJuridicaINIAPArt1 true true true = true ∧
    sedeYDependenciasValidasArt2 true true = true ∧
    cumpleObjetivoINIAPArt3 true false = true ∧
    produccionSemillasAutorizadaArt4 .basica false = true ∧
    produccionSemillasAutorizadaArt4 .certificada true = true ∧
    esOrganoEstructuraArt5 .juntaDirectiva = true ∧
    -- Art. 6 fronteras 1/2/3/4 votos y 2/3/4 meses
    decisionDirectorioValidaArt6 1 false ⟨3⟩ = false ∧
    decisionDirectorioValidaArt6 2 false ⟨3⟩ = true ∧
    decisionDirectorioValidaArt6 3 false ⟨3⟩ = true ∧
    decisionDirectorioValidaArt6 4 false ⟨3⟩ = false ∧
    decisionDirectorioValidaArt6 2 false ⟨2⟩ = true ∧
    decisionDirectorioValidaArt6 2 false ⟨4⟩ = false ∧
    atribucionDirectorioValidaArt8 true true = true ∧
    -- Art. 9 fronteras 9/10/11 años de experiencia
    calificaDirectorOSubdirectorArt9 true true true ⟨9⟩ = false ∧
    calificaDirectorOSubdirectorArt9 true true true ⟨10⟩ = true ∧
    calificaDirectorOSubdirectorArt9 true true true ⟨11⟩ = true ∧
    -- Art. 10 - 14 y Disposiciones Finales
    representacionYActosDirectorArt10 true true = true ∧
    subrogacionValidaArt11 true true = true ∧
    calificaDirectorEstacionArt12 true true true = true ∧
    integraPatrimonioINIAPArt13 true = true ∧
    propiedadIntelectualINIAPArt14 true true = true ∧
    normaPreviaDerogadaDF1 true = false ∧
    leyVigenteDesdeRO true ⟨2004, 4, 16⟩ ⟨2004, 4, 16⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_ConstitutivaDelInstitutoNacionalDeInvestigacionesAgr
