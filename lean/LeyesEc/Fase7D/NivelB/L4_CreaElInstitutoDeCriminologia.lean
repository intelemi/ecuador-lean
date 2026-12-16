import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreaElInstitutoDeCriminologia

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley que Crea el Instituto de Criminología**
(R.O. 1202, Suplemento, 20 de agosto de 1960; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreaElInstitutoDeCriminologia

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-que-crea-el-instituto-de-criminologia"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19600820
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive AtribucionInstitutoArt2 where
  | estudioSindicadosPreSentencia
  | estudioReclusosClasificacion
  | controlPsiquiatricoContinuo
  | filiacionEIdentificacion
  | normasRegimenPenados
  | informeConmutacionRebajaOLibertadCondicional
  | estudioEtiologicoClinicoTerapeuticoDelito
  | normasTratamientoEducacionTrabajo
  | normasEdificacionPrisiones
  | informesPericialesPenales
  | preparacionVisitadoresYPersonal
  | cursosEspecialesYMedicosLegistas
  | trabajosPracticosAlumnos
  | direccionEscuelaPoliciaCientifica
  deriving DecidableEq, Repr, BEq

inductive ServicioAnexoArt3 where
  | laboratorioCentralAntropologiaPenitenciaria
  | laboratorioPsicologia
  | laboratorioExamenesBiologicos
  | gabineteIdentificacion
  | laboratorioMedico
  | departamentoJuridico
  | seccionEstadistica
  deriving DecidableEq, Repr, BEq

structure PlantillaPersonalArt4 where
  directorMedicoPrisiones : Nat
  secretario : Nat
  oficialSecretaria : Nat
  amanuense : Nat
  antropologo : Nat
  psicologo : Nat
  medicoInternistaForense : Nat
  penalista : Nat
  psiquiatra : Nat
  jefeLaboratorio : Nat
  visitadorasSociales : Nat
  porteros : Nat
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

-- Art. 1: adscripción a Facultad de Jurisprudencia UC y dependencia del Médico Director General de Prisiones
def adscripcionYDependenciaValidaArt1
    (adscritoFacultadJurisprudenciaUC bajoDependenciaMedicoDirectorPrisiones : Bool) : Bool :=
  adscritoFacultadJurisprudenciaUC && bajoDependenciaMedicoDirectorPrisiones

-- Art. 2: atribuciones y requisito de venia del Ministro Fiscal para libertad condicional / reconsideración
def competenciaInstitutoValidaArt2
    (attr : AtribucionInstitutoArt2) (veniaMinistroFiscalCorteSuprema : Bool) : Bool :=
  match attr with
  | .informeConmutacionRebajaOLibertadCondicional => veniaMinistroFiscalCorteSuprema
  | _ => true

-- Art. 3: 7 servicios anexos obligatorios
def totalServiciosAnexosArt3 : Nat := 7

def servicioAnexoHabilitadoArt3 (srv : ServicioAnexoArt3) (cantidadServiciosActivos : Nat) : Bool :=
  match srv with
  | .laboratorioCentralAntropologiaPenitenciaria
  | .laboratorioPsicologia
  | .laboratorioExamenesBiologicos
  | .gabineteIdentificacion
  | .laboratorioMedico
  | .departamentoJuridico
  | .seccionEstadistica => decide (totalServiciosAnexosArt3 ≤ cantidadServiciosActivos)

-- Art. 4: mínimos obligatorios de personal (1 por cargo unipersonal, 4 visitadoras sociales, 2 porteros)
def minimoCargoUnipersonalArt4 : Nat := 1
def minimoVisitadorasSocialesArt4 : Nat := 4
def minimoPorterosArt4 : Nat := 2

def cumplePersonalMinimoArt4 (p : PlantillaPersonalArt4) : Bool :=
  decide (minimoCargoUnipersonalArt4 ≤ p.directorMedicoPrisiones) &&
  decide (minimoCargoUnipersonalArt4 ≤ p.secretario) &&
  decide (minimoCargoUnipersonalArt4 ≤ p.oficialSecretaria) &&
  decide (minimoCargoUnipersonalArt4 ≤ p.amanuense) &&
  decide (minimoCargoUnipersonalArt4 ≤ p.antropologo) &&
  decide (minimoCargoUnipersonalArt4 ≤ p.psicologo) &&
  decide (minimoCargoUnipersonalArt4 ≤ p.medicoInternistaForense) &&
  decide (minimoCargoUnipersonalArt4 ≤ p.penalista) &&
  decide (minimoCargoUnipersonalArt4 ≤ p.psiquiatra) &&
  decide (minimoCargoUnipersonalArt4 ≤ p.jefeLaboratorio) &&
  decide (minimoVisitadorasSocialesArt4 ≤ p.visitadorasSociales) &&
  decide (minimoPorterosArt4 ≤ p.porteros)

-- Art. 5: protocolo / historia clínica criminológica con 18 rubros obligatorios
def totalRubrosProtocoloArt5 : Nat := 18

def protocoloCriminologicoCompletoArt5 (rubrosPresentes : Nat) : Bool :=
  decide (totalRubrosProtocoloArt5 ≤ rubrosPresentes)

-- Disposición Final Única: codificación Art. 137 Ley de Régimen Administrativo (20-08-1960)
def fechaPublicacionCodificacionDFU : Nat := 19600820

def codificacionVigenteDFU (fechaConsulta : Nat) (usaNuevaEnumeracion : Bool) : Bool :=
  decide (fechaPublicacionCodificacionDFU ≤ fechaConsulta) && usaNuevaEnumeracion

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Establece el Instituto de Criminología adscrito a la Facultad de Jurisprudencia de la Universidad Central y dependiente del Médico Director General de Prisiones."
    , funcionesAsociadas := ["adscripcionYDependenciaValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Enumera las atribuciones criminológicas, penitenciarias, periciales y docentes del Instituto y exige venia del Ministro Fiscal de la Corte Suprema para libertad condicional."
    , funcionesAsociadas := ["competenciaInstitutoValidaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Determina los 7 servicios anexos que funcionan junto al Instituto de Criminología."
    , funcionesAsociadas := ["totalServiciosAnexosArt3", "servicioAnexoHabilitadoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Fija la planta mínima presupuestaria del Instituto, incluyendo 4 visitadoras sociales y 2 porteros."
    , funcionesAsociadas := ["minimoCargoUnipersonalArt4", "minimoVisitadorasSocialesArt4", "minimoPorterosArt4", "cumplePersonalMinimoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Establece los 18 rubros obligatorios del protocolo o historia clínica criminológica de cada penado."
    , funcionesAsociadas := ["totalRubrosProtocoloArt5", "protocoloCriminologicoCompletoArt5"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Dispone la publicación de la codificación en el Registro Oficial conforme al Art. 137 de la Ley de Régimen Administrativo y la cita por su nueva enumeración."
    , funcionesAsociadas := ["fechaPublicacionCodificacionDFU", "codificacionVigenteDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_libertad_condicional_exige_venia_ministro_fiscal_art2 :
    competenciaInstitutoValidaArt2 .informeConmutacionRebajaOLibertadCondicional false = false := by
  rfl

theorem thm_protocolo_incompleto_bajo_18_art5 :
    ∀ (n : Nat), n < 18 → protocoloCriminologicoCompletoArt5 n = false := by
  intro n hn
  unfold protocoloCriminologicoCompletoArt5 totalRubrosProtocoloArt5
  simp [Nat.not_le_of_gt hn]

theorem thm_vigencia_codificacion_dfu :
    ∀ (f : Nat), f < fechaPublicacionCodificacionDFU → codificacionVigenteDFU f true = false := by
  intro f hf
  unfold codificacionVigenteDFU
  simp [Nat.not_le_of_gt hf]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    adscripcionYDependenciaValidaArt1 true true = true ∧
    competenciaInstitutoValidaArt2 .informeConmutacionRebajaOLibertadCondicional true = true ∧
    -- Art. 3 fronteras exactas: 6 / 7 / 8 servicios anexos
    servicioAnexoHabilitadoArt3 .seccionEstadistica 6 = false ∧
    servicioAnexoHabilitadoArt3 .seccionEstadistica 7 = true ∧
    servicioAnexoHabilitadoArt3 .seccionEstadistica 8 = true ∧
    -- Art. 4 fronteras exactas: cargos unipersonales (0/1/2), visitadoras (3/4/5), porteros (1/2/3)
    cumplePersonalMinimoArt4 ⟨1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 2⟩ = true ∧
    cumplePersonalMinimoArt4 ⟨0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 2⟩ = false ∧
    cumplePersonalMinimoArt4 ⟨2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 2⟩ = true ∧
    cumplePersonalMinimoArt4 ⟨1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 2⟩ = false ∧
    cumplePersonalMinimoArt4 ⟨1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 5, 2⟩ = true ∧
    cumplePersonalMinimoArt4 ⟨1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 1⟩ = false ∧
    cumplePersonalMinimoArt4 ⟨1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 3⟩ = true ∧
    -- Art. 5 fronteras exactas: 17 / 18 / 19 rubros
    protocoloCriminologicoCompletoArt5 17 = false ∧
    protocoloCriminologicoCompletoArt5 18 = true ∧
    protocoloCriminologicoCompletoArt5 19 = true ∧
    -- DFU fronteras exactas: 19600819 / 19600820 / 19600821
    codificacionVigenteDFU 19600819 true = false ∧
    codificacionVigenteDFU 19600820 true = true ∧
    codificacionVigenteDFU 19600821 true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreaElInstitutoDeCriminologia
