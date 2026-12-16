import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_InstitutoNacionalDeMeteorologiaEHidrologia

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley del Instituto Nacional de Meteorología e Hidrología**
(R.O. 839, 25-05-1979; 26/26 unidades).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 4: Consejo Directivo integrado por `5` miembros con voz y voto y el Director General como secretario con voz pero sin voto.
  - Art. 5: reunión ordinaria obligatoria cada `3` meses; quórum mínimo de `3` miembros más el Secretario; acuerdos por simple mayoría y voto dirimente del Presidente en empate.
  - DT3: plazo de `90` días contados desde la expedición para dictar el Reglamento Orgánico-Funcional mediante Acuerdo Ministerial.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_InstitutoNacionalDeMeteorologiaEHidrologia

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (26/26 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-del-instituto-nacional-de-meteorologia-e-hidrologia"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 26
  , fechaVigenciaDesde := 19790525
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
  , "art-19"
  , "art-20"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-final-primera"
  , "disposicion-final-segunda"
  , "disposicion-final-tercera"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive OrganoINAMHIArt3 where
  | consejoDirectivo
  | direccionGeneral
  | direccionTecnica
  | unidadesAdministrativasYTecnicas
  deriving DecidableEq, Repr, BEq

inductive MiembroConsejoINAMHIArt4 where
  | ministroRecursosNaturales
  | directorINOCAR
  | directorINERHI
  | directorAviacionCivil
  | gerenteINECEL
  | directorGeneralSecretario
  deriving DecidableEq, Repr, BEq

inductive FuenteRecursoINAMHIArt13 where
  | asignacionFiscalPresupuesto
  | recaudacionServiciosTecnicos
  | contribucionesDonacionesLegados
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt20EmergenciaNacional : FormalisationBoundary :=
  { unidadId := "art-20"
  , conceptoIndeterminado := "Casos que se considere emergencia nacional y acción pertinente para salvaguardar intereses del país"
  , motivoAbstencion :=
      "La calificación de emergencia nacional hidrometeorológica y la selección de la acción pertinente dependen de la apreciación discrecional de la autoridad ministerial a pedido del Director General."
  , autoridadInterprete := "Ministro del ramo a solicitud del Director General del INAMHI"
  }

-- ============================================================================
-- 4. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1, 2, 3, 4
def entidadRectoraHidrometeorologiaArt1 (autonomaTecnicaYAdmin : Bool) : Bool :=
  autonomaTecnicaYAdmin

def integraRedNacionalEstacionesArt2 (esEstatalOCalificadaINAMHI : Bool) : Bool :=
  esEstatalOCalificadaINAMHI

def esOrganoEstructuraINAMHIArt3 (o : OrganoINAMHIArt3) : Bool :=
  match o with
  | .consejoDirectivo | .direccionGeneral | .direccionTecnica | .unidadesAdministrativasYTecnicas => true

def tieneDerechoVotoConsejoArt4 (m : MiembroConsejoINAMHIArt4) : Bool :=
  match m with
  | .directorGeneralSecretario => false
  | _ => true

-- Art. 5 y 6
def periodicidadMesesOrdinariaArt5 : Meses := ⟨3⟩
def quorumMinimoMiembrosArt5 : Nat := 3

def sesionOrdinariaConsejoValidaArt5
    (mesesDesdeUltima : Meses) (miembrosPresentes : Nat) (secretarioPresente : Bool) : Bool :=
  decide (mesesDesdeUltima.valor ≤ periodicidadMesesOrdinariaArt5.valor) &&
  decide (miembrosPresentes ≥ quorumMinimoMiembrosArt5) &&
  secretarioPresente

def acuerdoConsejoAprobadoArt5
    (votosAFavor votosEnContra : Nat) (votoPresidenteAFavor : Bool) : Bool :=
  if votosAFavor > votosEnContra then true
  else if votosAFavor == votosEnContra then votoPresidenteAFavor
  else false

def competenciaConsejoDirectivoArt6 (nombraDeTernaMinisterial : Bool) : Bool :=
  nombraDeTernaMinisterial

-- Art. 7, 8, 9, 10, 11, 12
def requisitosDirectorGeneralArt7
    (ecuatoriano goceCiudadania tituloLegalizado experienciaTecnicaAdmin nombradoDeTerna : Bool) : Bool :=
  ecuatoriano && goceCiudadania && tituloLegalizado && experienciaTecnicaAdmin && nombradoDeTerna

def atribucionRepresentacionDirectorArt8 (representaJudicialYExtrajudicial : Bool) : Bool :=
  representaJudicialYExtrajudicial

def requisitosDirectorTecnicoArt9
    (ecuatoriano goceCiudadania tituloLegalizado nombradoPorDirectorGeneral : Bool) : Bool :=
  ecuatoriano && goceCiudadania && tituloLegalizado && nombradoPorDirectorGeneral

def subrogacionDirectorTecnicoArt10 (casosLegalesOReglamentarios : Bool) : Bool :=
  casosLegalesOReglamentarios

def comiteCoordinadorPresididoArt11 (presideDirectorGeneralODelegado : Bool) : Bool :=
  presideDirectorGeneralODelegado

def sujecionNormativaINAMHIArt12 (cumpleLeyYReglamentoOrganico : Bool) : Bool :=
  cumpleLeyYReglamentoOrganico

-- Art. 13..20
def esRecursoINAMHIArt13 (f : FuenteRecursoINAMHIArt13) : Bool :=
  match f with
  | .asignacionFiscalPresupuesto | .recaudacionServiciosTecnicos | .contribucionesDonacionesLegados => true

def manejoRecursosConformeLeyArt14 (depositoYMovilizacionLegal : Bool) : Bool :=
  depositoYMovilizacionLegal

def gozaFranquiciaPostalTelegraficaArt15 (esEstacionObservacionINAMHI : Bool) : Bool :=
  esEstacionObservacionINAMHI

def cooperacionInternacionalValidaArt16 (medianteConvenioOAcuerdo : Bool) : Bool :=
  medianteConvenioOAcuerdo

def declaratoriaUtilidadPublicaProcedenteArt17 (paraEstacionUObraComplementaria : Bool) : Bool :=
  paraEstacionUObraComplementaria

def exoneradoArancelImportacionArt18
    (paraEstacionesYLaboratorios sujetoALicitacion : Bool) : Bool :=
  paraEstacionesYLaboratorios && sujetoALicitacion

def obligacionRemisionDatosArt19
    (cumpleNormasINAMHI remiteResultadosConPeriodicidad : Bool) : Bool :=
  cumpleNormasINAMHI && remiteResultadosConPeriodicidad

def procedeAccionEmergenciaArt20 (solicitudDirectorGeneral enEmergenciaNacional : Bool) : Bool :=
  solicitudDirectorGeneral && enEmergenciaNacional

-- Disposiciones
def reorganizacionPersonalDT1 (procedeRedistribucion : Bool) : Bool :=
  procedeRedistribucion

def procedeIndemnizacionCesanteDT2 (noReubicado cesantePorReestructuracion : Bool) : Bool :=
  noReubicado && cesantePorReestructuracion

def plazoReglamentoOrganicoDiasDT3 : Dias := ⟨90⟩

def reglamentoOrganicoEnPlazoDT3 (medianteAcuerdoMinisterial : Bool) (diasDesdeExpedicion : Dias) : Bool :=
  medianteAcuerdoMinisterial && decide (diasDesdeExpedicion.valor ≤ plazoReglamentoOrganicoDiasDT3.valor)

def derogaDecreto1232DF1 (esDisposicionOpuesta : Bool) : Bool :=
  esDisposicionOpuesta

def prevalenciaLeyEspecialDF2 (publicadaRO : Bool) : Bool :=
  publicadaRO

def ejecucionMinisterialConjuntaDF3 (finanzas recursosNaturales : Bool) : Bool :=
  finanzas && recursosNaturales

-- ============================================================================
-- 5. Clasificación exhaustiva 26/26
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Naturaleza pública autónoma, jurisdicción nacional y siete funciones rectoras del INAMHI."
    , funcionesAsociadas := ["entidadRectoraHidrometeorologiaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Conformación de la Red Nacional de Estaciones con estaciones estatales y particulares calificadas."
    , funcionesAsociadas := ["integraRedNacionalEstacionesArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Estructura orgánica básica: Consejo Directivo, Dirección General, Dirección Técnica y unidades."
    , funcionesAsociadas := ["esOrganoEstructuraINAMHIArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Integración de 5 miembros con voz y voto en el Consejo Directivo y Director General como secretario sin voto."
    , funcionesAsociadas := ["tieneDerechoVotoConsejoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Sesión ordinaria cada 3 meses, quórum de 3 miembros y Secretario, simple mayoría y voto dirimente presidencial."
    , funcionesAsociadas := ["sesionOrdinariaConsejoValidaArt5", "acuerdoConsejoAprobadoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del Consejo Directivo, incluida la designación del Director General de terna ministerial."
    , funcionesAsociadas := ["competenciaConsejoDirectivoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Requisitos legales y nombramiento del Director General del INAMHI."
    , funcionesAsociadas := ["requisitosDirectorGeneralArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Atribuciones y representación legal, judicial y extrajudicial del Director General."
    , funcionesAsociadas := ["atribucionRepresentacionDirectorArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Requisitos y nombramiento/remoción del Director Técnico por el Director General."
    , funcionesAsociadas := ["requisitosDirectorTecnicoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Atribuciones operativas del Director Técnico y subrogación al Director General."
    , funcionesAsociadas := ["subrogacionDirectorTecnicoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Comité Coordinador presidido por el Director General o su delegado."
    , funcionesAsociadas := ["comiteCoordinadorPresididoArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Régimen normativo institucional sujeto a la Ley y al Reglamento Orgánico-Funcional."
    , funcionesAsociadas := ["sujecionNormativaINAMHIArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Fuentes de recursos y fondos propios del INAMHI."
    , funcionesAsociadas := ["esRecursoINAMHIArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Depósito y movilización legal de recursos económicos."
    , funcionesAsociadas := ["manejoRecursosConformeLeyArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Franquicia postal, telegráfica y uso de servicios de comunicación para transmisión de observaciones."
    , funcionesAsociadas := ["gozaFranquiciaPostalTelegraficaArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Facultad de gestionar cooperación técnica y económica nacional e internacional vía convenios."
    , funcionesAsociadas := ["cooperacionInternacionalValidaArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Solicitud de declaratoria de utilidad pública para instalación de estaciones."
    , funcionesAsociadas := ["declaratoriaUtilidadPublicaProcedenteArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Exoneración arancelaria para importación de equipos e instrumentos sujeta a normativa de contratación."
    , funcionesAsociadas := ["exoneradoArancelImportacionArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Sujeción técnica a normas INAMHI y remisión obligatoria de resultados por entidades públicas o privadas."
    , funcionesAsociadas := ["obligacionRemisionDatosArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_mixta
    , resumen := "Facultad ministerial extraordinaria ante emergencia nacional a solicitud del Director General."
    , funcionesAsociadas := ["procedeAccionEmergenciaArt20", "fronteraArt20EmergenciaNacional"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Reorganización institucional y redistribución/reubicación de personal."
    , funcionesAsociadas := ["reorganizacionPersonalDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Indemnización legal a funcionarios y empleados cesantes no reubicados."
    , funcionesAsociadas := ["procedeIndemnizacionCesanteDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para expedir mediante Acuerdo el Reglamento Orgánico-Funcional."
    , funcionesAsociadas := ["reglamentoOrganicoEnPlazoDT3"] }
  , { unidadId := "disposicion-final-primera"
    , categoria := .regla_determinista
    , resumen := "Derogatoria de normas opuestas y en particular del Decreto No. 1232."
    , funcionesAsociadas := ["derogaDecreto1232DF1"] }
  , { unidadId := "disposicion-final-segunda"
    , categoria := .regla_determinista
    , resumen := "Carácter especial prevalente y vigencia desde publicación en Registro Oficial."
    , funcionesAsociadas := ["prevalenciaLeyEspecialDF2"] }
  , { unidadId := "disposicion-final-tercera"
    , categoria := .regla_determinista
    , resumen := "Encargo de ejecución a los Ministros de Finanzas y Recursos Naturales y Energéticos."
    , funcionesAsociadas := ["ejecucionMinisterialConjuntaDF3"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_director_general_secretario_sin_voto_art4 :
    tieneDerechoVotoConsejoArt4 .directorGeneralSecretario = false := by
  rfl

theorem thm_empate_dirimido_por_presidente_art5 :
    ∀ (v : Nat) (vp : Bool),
      acuerdoConsejoAprobadoArt5 v v vp = vp := by
  intro v vp
  unfold acuerdoConsejoAprobadoArt5
  simp

theorem thm_quorum_menor_3_invalido_art5 :
    ∀ (m : Meses) (p : Nat) (s : Bool),
      p < 3 →
      sesionOrdinariaConsejoValidaArt5 m p s = false := by
  intro m p s hp
  unfold sesionOrdinariaConsejoValidaArt5 quorumMinimoMiembrosArt5
  have h : ¬ (p ≥ 3) := by omega
  simp [h]

theorem thm_reglamento_sobre_90_dias_fuera_plazo_dt3 :
    ∀ (ac : Bool) (d : Dias),
      d.valor > 90 →
      reglamentoOrganicoEnPlazoDT3 ac d = false := by
  intro ac d hd
  unfold reglamentoOrganicoEnPlazoDT3 plazoReglamentoOrganicoDiasDT3
  have h : ¬ (d.valor ≤ 90) := by omega
  simp [h]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    entidadRectoraHidrometeorologiaArt1 true = true ∧
    integraRedNacionalEstacionesArt2 true = true ∧
    esOrganoEstructuraINAMHIArt3 .consejoDirectivo = true ∧
    tieneDerechoVotoConsejoArt4 .ministroRecursosNaturales = true ∧
    tieneDerechoVotoConsejoArt4 .directorGeneralSecretario = false ∧
    -- Art. 5 fronteras: 2/3/4 meses y 2/3/4 miembros
    sesionOrdinariaConsejoValidaArt5 ⟨2⟩ 3 true = true ∧
    sesionOrdinariaConsejoValidaArt5 ⟨3⟩ 3 true = true ∧
    sesionOrdinariaConsejoValidaArt5 ⟨4⟩ 3 true = false ∧
    sesionOrdinariaConsejoValidaArt5 ⟨3⟩ 2 true = false ∧
    sesionOrdinariaConsejoValidaArt5 ⟨3⟩ 4 true = true ∧
    acuerdoConsejoAprobadoArt5 3 2 false = true ∧
    acuerdoConsejoAprobadoArt5 2 2 true = true ∧
    acuerdoConsejoAprobadoArt5 2 2 false = false ∧
    -- Art. 6 - 20
    competenciaConsejoDirectivoArt6 true = true ∧
    requisitosDirectorGeneralArt7 true true true true true = true ∧
    atribucionRepresentacionDirectorArt8 true = true ∧
    requisitosDirectorTecnicoArt9 true true true true = true ∧
    subrogacionDirectorTecnicoArt10 true = true ∧
    comiteCoordinadorPresididoArt11 true = true ∧
    sujecionNormativaINAMHIArt12 true = true ∧
    esRecursoINAMHIArt13 .asignacionFiscalPresupuesto = true ∧
    manejoRecursosConformeLeyArt14 true = true ∧
    gozaFranquiciaPostalTelegraficaArt15 true = true ∧
    cooperacionInternacionalValidaArt16 true = true ∧
    declaratoriaUtilidadPublicaProcedenteArt17 true = true ∧
    exoneradoArancelImportacionArt18 true true = true ∧
    obligacionRemisionDatosArt19 true true = true ∧
    procedeAccionEmergenciaArt20 true true = true ∧
    -- Disposiciones: DT3 frontera 89/90/91 días
    reorganizacionPersonalDT1 true = true ∧
    procedeIndemnizacionCesanteDT2 true true = true ∧
    reglamentoOrganicoEnPlazoDT3 true ⟨89⟩ = true ∧
    reglamentoOrganicoEnPlazoDT3 true ⟨90⟩ = true ∧
    reglamentoOrganicoEnPlazoDT3 true ⟨91⟩ = false ∧
    derogaDecreto1232DF1 true = true ∧
    prevalenciaLeyEspecialDF2 true = true ∧
    ejecucionMinisterialConjuntaDF3 true true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_InstitutoNacionalDeMeteorologiaEHidrologia
