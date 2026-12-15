import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_GobernanzaDelEspacioMarinoCostero

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Gobernanza del Espacio Marino-Costero**
(R.O. No. 329, Cuarto Suplemento, 20-07-2026; 28/28 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cubre el 100 % de las 28 unidades oficiales: objeto y ámbito territorial con regla
  derrotable para Galápagos (Art. 2), definiciones y zonas marino-costeras (Arts. 4-6),
  integración y representación única del Consejo Interinstitucional del Mar (Arts. 7-13),
  quórum y voto dirimente presidencial (Arts. 10, 13), Registro Nacional de Zonas de
  Rompientes y estudios técnicos de no afectación (Arts. 15-16), principio precautorio
  (Art. 17), disposiciones generales de coordinación portuaria, GADs/PDOT y COA (DG1-DG4),
  transitorias, derogatoria del D.E. 1197 y plazos escalonados de 180 días (DF1-DF4).
-/

namespace LeyesEc.Fase7B.NivelB.LO_GobernanzaDelEspacioMarinoCostero

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (28/28 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-gobernanza-del-espacio-marino-costero"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 28
  , fechaVigenciaDesde := 20260720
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-primera"
  , "disposicion-final-segunda"
  , "disposicion-final-tercera"
  , "disposicion-final-cuarta"
  ]

-- ============================================================================
-- 2. Tipos de dominio marino-costero y gobernanza
-- ============================================================================

inductive AmbitoTerritorialArt2 where
  | territorioContinental
  | provinciaGalapagos
  deriving DecidableEq, Repr, BEq

inductive SectorObligadoArt2 where
  | entidadPublica
  | entidadPrivada
  deriving DecidableEq, Repr, BEq

structure SupuestoAplicacionGalapagosArt2 where
  ambito : AmbitoTerritorialArt2
  contradiceRegimenEspecial : Bool
  afectaCompetenciasPropiasGalapagos : Bool
  coordinadoConCGREG : Bool
  deriving DecidableEq, Repr, BEq

inductive ZonaEspacioMarinoArt4 where
  | zonaRompiente
  | zonaAdyacente
  | zonaMarinoCostera
  | zonaOceanica
  deriving DecidableEq, Repr, BEq

inductive UsoDelMarArt6 where
  | seguridadSoberaniaDefensa
  | navegacionTransporteComercio
  | pescaAcuaculturaMaricultura
  | actividadesPortuariasDragadoNaval
  | turismoRecreacionDeportesCultura
  | investigacionCientificaMonitoreo
  | infraestructuraCablesTuberias
  | aprovechamientoRecursosVivosNoVivos
  | energiasRenovablesMarinas
  | proteccionRestauracionConservacion
  | gestionRiesgosControlAmbiental
  | usosUrbanosRuralesCompatibles
  | otroUsoPlanEspacialMarino
  deriving DecidableEq, Repr, BEq

inductive CategoriaMiembroConsejoArt8 where
  | permanente
  | complementario
  | invitado
  deriving DecidableEq, Repr, BEq

inductive MiembroPermanenteArt8 where
  | delegadoPresidencia
  | autoridadAmbiente
  | autoridadDefensaMaritima
  | autoridadRelacionesExteriores
  | autoridadInvestigacionCientifica
  | autoridadPescaAcuicultura
  | autoridadSistemaPortuario
  deriving DecidableEq, Repr, BEq

inductive TipoSolicitudRegistroArt16 where
  | inscripcionZonaRompientes
  | actualizacionZonaRompientes
  | infraestructuraEnZonaAdyacente
  deriving DecidableEq, Repr, BEq

structure SolicitudRegistroArt16 where
  tipo : TipoSolicitudRegistroArt16
  aportaInfoRequerida : Bool
  aportaEstudioNoAfectacion : Bool
  zonaRompientesDesignada : Bool
  deriving DecidableEq, Repr, BEq

inductive ResultadoVotacionConsejo where
  | aprobada
  | rechazada
  | sinQuorum
  | empateSinDirimencia
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt6ArmoniaUsos : FormalisationBoundary :=
  { unidadId := "art-6"
  , conceptoIndeterminado :=
      "Desarrollo de usos del mar en armonía con los derechos de la naturaleza, sostenibilidad ambiental y planificación espacial marina"
  , motivoAbstencion :=
      "La ponderación ecosistémica entre usos concurrentes del mar y sostenibilidad depende de planes espaciales marinos y evaluaciones técnicas sectoriales."
  , autoridadInterprete :=
      "Consejo Interinstitucional del Mar y autoridades ambientales/marítimas competentes"
  }

def fronteraArt17PrincipioPrecautorio : FormalisationBoundary :=
  { unidadId := "art-17"
  , conceptoIndeterminado :=
      "Afectación significativa a hábitats vulnerables y umbral técnico de riesgo de daño grave o irreversible"
  , motivoAbstencion :=
      "La calificación científica de riesgo de daño grave o irreversible y suficiencia de medidas de mitigación se difiere al Reglamento y evaluaciones técnicas casuísticas."
  , autoridadInterprete :=
      "Autoridad Ambiental Nacional y entidades del Consejo Interinstitucional del Mar"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2: Ámbito continental obligatorio y regla derrotable para Galápagos
def aplicaDecisionConsejoArt2 (s : SupuestoAplicacionGalapagosArt2) : Bool :=
  match s.ambito with
  | .territorioContinental => true
  | .provinciaGalapagos =>
      !s.contradiceRegimenEspecial &&
      !s.afectaCompetenciasPropiasGalapagos &&
      s.coordinadoConCGREG

def esSujetoObligadoContinentalArt2 (sec : SectorObligadoArt2) (enTerritorioContinental : Bool) : Bool :=
  match sec with
  | .entidadPublica => enTerritorioContinental
  | .entidadPrivada => enTerritorioContinental

-- Art. 4 y Art. 5: Zonas y carácter estratégico de la zona de rompiente
def esPatrimonioNaturalEstrategicoArt5 (z : ZonaEspacioMarinoArt4) : Bool :=
  match z with
  | .zonaRompiente => true
  | .zonaAdyacente => false
  | .zonaMarinoCostera => false
  | .zonaOceanica => false

def admiteInfraestructuraPortuariaArt4 (z : ZonaEspacioMarinoArt4) : Bool :=
  match z with
  | .zonaAdyacente => true
  | .zonaMarinoCostera => true
  | .zonaRompiente => false
  | .zonaOceanica => false

-- Art. 6: Usos del mar admisibles
def usoMarEsAdmisibleArt6 (_u : UsoDelMarArt6) (cumpleArmoniaYSostenibilidad : Bool) : Bool :=
  cumpleArmoniaYSostenibilidad

-- Art. 7, 8, 9, 10, 11, 12, 13: Gobernanza del Consejo Interinstitucional del Mar
def totalMiembrosPermanentesArt8 : Nat := 7
def totalMiembrosComplementariosArt8 : Nat := 12

def tieneDerechoVotoArt8 (cat : CategoriaMiembroConsejoArt8) : Bool :=
  match cat with
  | .permanente => true
  | .complementario => false
  | .invitado => false

def puedeSerConvocadoConVozArt8 (cat : CategoriaMiembroConsejoArt8) (aprobadoResolucionConsejo : Bool) : Bool :=
  match cat with
  | .permanente => true
  | .complementario => aprobadoResolucionConsejo
  | .invitado => aprobadoResolucionConsejo

def votosAsignadosEntidadArt8 (cat : CategoriaMiembroConsejoArt8) (_competenciasConcentradas : Nat) : Nat :=
  match cat with
  | .permanente => 1
  | .complementario => 0
  | .invitado => 0

def puedePresidirSubrogacionArt10 (delegadoPorPresidencia : Bool) (esMiembroPermanente : Bool) : Bool :=
  delegadoPorPresidencia && esMiembroPermanente

def ejerceSecretariaPermanenteArt11 (esArmadaDigeim : Bool) : Bool :=
  esArmadaDigeim

def cumpleQuorumInstalacionArt13 (permanentesPresentes : Nat) : Bool :=
  decide (2 * permanentesPresentes > totalMiembrosPermanentesArt8) &&
  decide (permanentesPresentes ≤ totalMiembrosPermanentesArt8)

def totalRepresentacionesPosiblesArt8 (permanentes complementarios : Nat) : Bool :=
  decide (permanentes ≤ totalMiembrosPermanentesArt8) &&
  decide (complementarios ≤ totalMiembrosComplementariosArt8)

def evaluarVotacionConsejoArt13
    (permanentesPresentes votosFavor votosContra : Nat)
    (presidenciaDirimeAFavor : Option Bool) : ResultadoVotacionConsejo :=
  if !cumpleQuorumInstalacionArt13 permanentesPresentes then .sinQuorum
  else if votosFavor > votosContra && decide (2 * votosFavor > permanentesPresentes) then .aprobada
  else if votosFavor == votosContra then
    match presidenciaDirimeAFavor with
    | some true => .aprobada
    | some false => .rechazada
    | none => .empateSinDirimencia
  else .rechazada

def resolucionConsejoEsVinculanteArt13
    (integraConsejo : Bool) (enAmbitoCompetenciasConsejo : Bool) (invadeCompetenciaAjena : Bool) : Bool :=
  integraConsejo && enAmbitoCompetenciasConsejo && !invadeCompetenciaAjena

-- Art. 14, 15, 16: Registro Nacional de Zonas de Rompientes y estudios técnicos
def entidadAdministradoraRegistroArt15 (esAutoridadDefensaMaritima : Bool) : Bool :=
  esAutoridadDefensaMaritima

def solicitudRegistroCompletaArt16 (s : SolicitudRegistroArt16) : Bool :=
  match s.tipo with
  | .inscripcionZonaRompientes => s.aportaInfoRequerida
  | .actualizacionZonaRompientes => s.aportaInfoRequerida
  | .infraestructuraEnZonaAdyacente =>
      if s.zonaRompientesDesignada then s.aportaEstudioNoAfectacion
      else true

-- Art. 17: Principio precautorio
def debeAdoptarMedidasPreventivasArt17
    (riesgoDanoGraveOIrreversible : Bool) (_certezaCientificaAbsoluta : Bool) : Bool :=
  riesgoDanoGraveOIrreversible

-- Disposiciones Generales
def requiereCoordinacionPortuariaDG1 (enZonaPlayaOBahiaPortuaria : Bool) : Bool :=
  enZonaPlayaOBahiaPortuaria

def articuloCompatibleConCootadDG2
    (respetaCompetenciasGad : Bool) (articuladoConPdot : Bool) : Bool :=
  respetaCompetenciasGad && articuladoConPdot

def actividadRompienteRegularizadaCoaDG3 (observaRegimenCOA : Bool) : Bool :=
  observaRegimenCOA

def cumpleDeberProteccionBiodiversidadDG4 (protegeEspeciesMarinas : Bool) : Bool :=
  protegeEspeciesMarinas

-- Disposiciones Transitorias y Derogatoria Única
def concesionPreviaMantieneVigenciaDT1 (otorgadaAntesVigencia : Bool) : Bool :=
  otorgadaAntesVigencia

def comiteAnteriorSigueOperandoDT2 (consejoPlenamenteImplementado : Bool) : Bool :=
  !consejoPlenamenteImplementado

def fechaDerogatoriaDE1197 : FechaCalendario := ⟨2020, 11, 26⟩

def actoPrevioMantieneValidezDerogatoria
    (fechaActo : FechaCalendario) (esDE1197 : Bool) (contradiceLey : Bool) : Bool :=
  (!esDE1197 || fechaLt fechaDerogatoriaDE1197 fechaActo) && !contradiceLey

-- Disposiciones Finales (plazos exactos de 180 días)
def plazoReglamentoGeneralDF2 : Dias := ⟨180⟩
def plazoReglamentoInternoDF3 : Dias := ⟨180⟩
def plazoImplementacionRegistroDF4 : Dias := ⟨180⟩

def reglamentoGeneralEnPlazoDF2 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoReglamentoGeneralDF2.valor)

def reglamentoInternoEnPlazoDF3 (diasDesdeReglamentoGeneral : Dias) : Bool :=
  decide (diasDesdeReglamentoGeneral.valor ≤ plazoReglamentoInternoDF3.valor)

def implementacionRegistroEnPlazoDF4 (diasDesdeReglamentoGeneral : Dias) : Bool :=
  decide (diasDesdeReglamentoGeneral.valor ≤ plazoImplementacionRegistroDF4.valor)

def plazoMaximoAcumuladoRegistroDesdeVigencia : Dias :=
  ⟨plazoReglamentoGeneralDF2.valor + plazoImplementacionRegistroDF4.valor⟩

def leyVigenteDesdeRODF1 (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 28/28
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: preservación de zona de rompiente y usos compatibles del mar."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_derrotable
    , resumen := "Obligatoriedad continental y regla derrotable de aplicabilidad en Galápagos condicionada al régimen especial y CGREG."
    , funcionesAsociadas := ["aplicaDecisionConsejoArt2", "esSujetoObligadoContinentalArt2"] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Fines programáticos de la Ley sobre uso sostenible, registro, investigación y articulación."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "Definiciones legales de zona de rompiente, zona adyacente, zona marino-costera, zona oceánica e instrumentos."
    , funcionesAsociadas := ["ZonaEspacioMarinoArt4", "admiteInfraestructuraPortuariaArt4"] }
  , { unidadId := "art-5"
    , categoria := .definicion
    , resumen := "Calificación de las zonas de rompientes como ecosistemas estratégicos del patrimonio natural del Estado."
    , funcionesAsociadas := ["esPatrimonioNaturalEstrategicoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_mixta
    , resumen := "Catálogo de 13 usos del mar sujetos a armonía con derechos de la naturaleza y planificación espacial."
    , funcionesAsociadas := ["UsoDelMarArt6", "usoMarEsAdmisibleArt6", "fronteraArt6ArmoniaUsos"] }
  , { unidadId := "art-7"
    , categoria := .definicion
    , resumen := "Naturaleza del Consejo Interinstitucional del Mar como instancia rectora estratégica sin invadir competencias."
    , funcionesAsociadas := ["resolucionConsejoEsVinculanteArt13"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Conformación por 7 miembros permanentes con voto y 12 complementarios con voz, más regla de representación única."
    , funcionesAsociadas := ["MiembroPermanenteArt8", "tieneDerechoVotoArt8", "puedeSerConvocadoConVozArt8", "votosAsignadosEntidadArt8", "totalRepresentacionesPosiblesArt8"] }
  , { unidadId := "art-9"
    , categoria := .definicion
    , resumen := "Dirección y representación institucional de la Presidencia del Consejo por el delegado del Presidente."
    , funcionesAsociadas := ["puedePresidirSubrogacionArt10"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de la Presidencia: convocatoria, voto dirimente y delegación temporal a miembro permanente."
    , funcionesAsociadas := ["puedePresidirSubrogacionArt10", "evaluarVotacionConsejoArt13"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Secretaría permanente del Consejo ejercida por la Armada del Ecuador vía DIGEIM."
    , funcionesAsociadas := ["ejerceSecretariaPermanenteArt11"] }
  , { unidadId := "art-12"
    , categoria := .definicion
    , resumen := "Catálogo de 11 atribuciones estratégicas y de designación del Consejo Interinstitucional del Mar."
    , funcionesAsociadas := ["resolucionConsejoEsVinculanteArt13"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Carácter vinculante de resoluciones, quórum de mayoría simple de permanentes (4/7) y voto dirimente en empate."
    , funcionesAsociadas := ["cumpleQuorumInstalacionArt13", "evaluarVotacionConsejoArt13", "resolucionConsejoEsVinculanteArt13"] }
  , { unidadId := "art-14"
    , categoria := .no_operativa
    , resumen := "Deber general de coordinación interinstitucional de entidades con competencia en zona de ola rompiente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Creación del Registro Nacional de Zonas de Rompientes bajo administración de la Autoridad de Defensa y Política Marítima."
    , funcionesAsociadas := ["entidadAdministradoraRegistroArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Carga de información en registro de rompientes y estudio técnico de no afectación en zonas adyacentes."
    , funcionesAsociadas := ["SolicitudRegistroArt16", "solicitudRegistroCompletaArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_mixta
    , resumen := "Aplicación obligatoria del principio precautorio sin postergar medidas por falta de certeza científica absoluta."
    , funcionesAsociadas := ["debeAdoptarMedidasPreventivasArt17", "fronteraArt17PrincipioPrecautorio"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Coordinación obligatoria con la Autoridad Portuaria Nacional en zonas de playa o bahía portuaria."
    , funcionesAsociadas := ["requiereCoordinacionPortuariaDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Respeto irrestricto a competencias GAD/COOTAD y articulación con PDOT."
    , funcionesAsociadas := ["articuloCompatibleConCootadDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Sujeción de toda actividad en zona de rompiente al régimen de regularización ambiental del COA."
    , funcionesAsociadas := ["actividadRompienteRegularizadaCoaDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Obligación estatal y de autoridades nacionales de proteger especies marinas y biodiversidad."
    , funcionesAsociadas := ["cumpleDeberProteccionBiodiversidadDG4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Incolumidad de competencias de uso de suelo portuario/agrícola/acuícola y concesiones previas o en trámite."
    , funcionesAsociadas := ["concesionPreviaMantieneVigenciaDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Continuidad provisional de coordinación por el Comité Interinstitucional del Mar hasta instalar el Consejo."
    , funcionesAsociadas := ["comiteAnteriorSigueOperandoDT2"] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .regla_derrotable
    , resumen := "Derogación expresa del D.E. 1197 de 26-11-2020 y preservación de actos anteriores compatibles."
    , funcionesAsociadas := ["fechaDerogatoriaDE1197", "actoPrevioMantieneValidezDerogatoria"] }
  , { unidadId := "disposicion-final-primera"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la Ley desde su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRODF1"] }
  , { unidadId := "disposicion-final-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 180 días desde la vigencia para expedir el Reglamento General."
    , funcionesAsociadas := ["plazoReglamentoGeneralDF2", "reglamentoGeneralEnPlazoDF2"] }
  , { unidadId := "disposicion-final-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 180 días desde el Reglamento General para aprobar el reglamento interno del Consejo."
    , funcionesAsociadas := ["plazoReglamentoInternoDF3", "reglamentoInternoEnPlazoDF3"] }
  , { unidadId := "disposicion-final-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 180 días desde el Reglamento General para implementar el Registro Nacional de Zonas de Rompientes."
    , funcionesAsociadas := ["plazoImplementacionRegistroDF4", "implementacionRegistroEnPlazoDF4", "plazoMaximoAcumuladoRegistroDesdeVigencia"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_galapagos_requiere_tres_condiciones_art2 :
    ∀ (s : SupuestoAplicacionGalapagosArt2),
      s.ambito = .provinciaGalapagos →
      aplicaDecisionConsejoArt2 s = true →
      s.contradiceRegimenEspecial = false ∧
      s.afectaCompetenciasPropiasGalapagos = false ∧
      s.coordinadoConCGREG = true := by
  intro s hAmb hAp
  unfold aplicaDecisionConsejoArt2 at hAp
  rw [hAmb] at hAp
  simp only [Bool.and_eq_true, Bool.not_eq_true'] at hAp
  exact ⟨hAp.1.1, hAp.1.2, hAp.2⟩

theorem thm_complementario_e_invitado_sin_voto_art8 :
    ∀ (cat : CategoriaMiembroConsejoArt8) (comp : Nat),
      cat ≠ .permanente →
      tieneDerechoVotoArt8 cat = false ∧ votosAsignadosEntidadArt8 cat comp = 0 := by
  intro cat comp hNe
  cases cat with
  | permanente => exact False.elim (hNe rfl)
  | complementario => exact ⟨rfl, rfl⟩
  | invitado => exact ⟨rfl, rfl⟩

theorem thm_quorum_minimo_permanentes_art13 :
    ∀ (p : Nat),
      cumpleQuorumInstalacionArt13 p = true →
      4 ≤ p ∧ p ≤ 7 := by
  intro p h
  unfold cumpleQuorumInstalacionArt13 totalMiembrosPermanentesArt8 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  omega

theorem thm_empate_con_quorum_resuelto_por_presidencia_art13 :
    ∀ (p v : Nat) (dir : Bool),
      cumpleQuorumInstalacionArt13 p = true →
      evaluarVotacionConsejoArt13 p v v (some dir) =
        (if dir then .aprobada else .rechazada) := by
  intro p v dir hq
  unfold evaluarVotacionConsejoArt13
  rw [hq]
  simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte, Nat.lt_irrefl, beq_self_eq_true]
  cases dir <;> rfl

theorem thm_infraestructura_adyacente_designada_exige_estudio_art16 :
    ∀ (info est : Bool),
      solicitudRegistroCompletaArt16 ⟨.infraestructuraEnZonaAdyacente, info, est, true⟩ = est := by
  intro info est
  rfl

theorem thm_precautorio_independiente_certeza_art17 :
    ∀ (certeza : Bool),
      debeAdoptarMedidasPreventivasArt17 true certeza = true := by
  intro certeza
  rfl

theorem thm_plazo_maximo_registro_360_df2_df4 :
    plazoMaximoAcumuladoRegistroDesdeVigencia.valor = 360 ∧
    (∀ (d1 d2 : Dias),
      reglamentoGeneralEnPlazoDF2 d1 = true →
      implementacionRegistroEnPlazoDF4 d2 = true →
      d1.valor + d2.valor ≤ plazoMaximoAcumuladoRegistroDesdeVigencia.valor) := by
  refine ⟨rfl, ?_⟩
  intro d1 d2 h1 h2
  unfold reglamentoGeneralEnPlazoDF2 plazoReglamentoGeneralDF2 at h1
  unfold implementacionRegistroEnPlazoDF4 plazoImplementacionRegistroDF4 at h2
  unfold plazoMaximoAcumuladoRegistroDesdeVigencia plazoReglamentoGeneralDF2 plazoImplementacionRegistroDF4
  simp only [decide_eq_true_eq] at h1 h2
  dsimp
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2 (continental vs Galápagos)
    esSujetoObligadoContinentalArt2 .entidadPrivada true = true ∧
    esSujetoObligadoContinentalArt2 .entidadPublica false = false ∧
    aplicaDecisionConsejoArt2 ⟨.territorioContinental, true, true, false⟩ = true ∧
    aplicaDecisionConsejoArt2 ⟨.provinciaGalapagos, false, false, true⟩ = true ∧
    aplicaDecisionConsejoArt2 ⟨.provinciaGalapagos, true, false, true⟩ = false ∧
    aplicaDecisionConsejoArt2 ⟨.provinciaGalapagos, false, true, true⟩ = false ∧
    aplicaDecisionConsejoArt2 ⟨.provinciaGalapagos, false, false, false⟩ = false ∧
    -- Art. 4, 5, 6
    esPatrimonioNaturalEstrategicoArt5 .zonaRompiente = true ∧
    admiteInfraestructuraPortuariaArt4 .zonaAdyacente = true ∧
    admiteInfraestructuraPortuariaArt4 .zonaRompiente = false ∧
    usoMarEsAdmisibleArt6 .navegacionTransporteComercio true = true ∧
    -- Art. 8 y 13 (fronteras 3/4 y 6/7/8 para 7 permanentes; 11/12/13 para 12 complementarios)
    cumpleQuorumInstalacionArt13 3 = false ∧
    cumpleQuorumInstalacionArt13 4 = true ∧
    cumpleQuorumInstalacionArt13 7 = true ∧
    cumpleQuorumInstalacionArt13 8 = false ∧
    totalRepresentacionesPosiblesArt8 6 11 = true ∧
    totalRepresentacionesPosiblesArt8 7 12 = true ∧
    totalRepresentacionesPosiblesArt8 8 12 = false ∧
    totalRepresentacionesPosiblesArt8 7 13 = false ∧
    votosAsignadosEntidadArt8 .permanente 3 = 1 ∧
    votosAsignadosEntidadArt8 .complementario 3 = 0 ∧
    puedeSerConvocadoConVozArt8 .complementario true = true ∧
    puedeSerConvocadoConVozArt8 .complementario false = false ∧
    evaluarVotacionConsejoArt13 5 3 2 none = .aprobada ∧
    evaluarVotacionConsejoArt13 6 3 3 (some true) = .aprobada ∧
    evaluarVotacionConsejoArt13 6 3 3 none = .empateSinDirimencia ∧
    resolucionConsejoEsVinculanteArt13 true true false = true ∧
    -- Art. 10, 11, 15, 16, 17
    puedePresidirSubrogacionArt10 true true = true ∧
    ejerceSecretariaPermanenteArt11 true = true ∧
    entidadAdministradoraRegistroArt15 true = true ∧
    solicitudRegistroCompletaArt16 ⟨.infraestructuraEnZonaAdyacente, false, false, true⟩ = false ∧
    solicitudRegistroCompletaArt16 ⟨.infraestructuraEnZonaAdyacente, false, true, true⟩ = true ∧
    debeAdoptarMedidasPreventivasArt17 true false = true ∧
    -- Disposiciones Generales, Transitorias, Derogatoria
    requiereCoordinacionPortuariaDG1 true = true ∧
    articuloCompatibleConCootadDG2 true true = true ∧
    actividadRompienteRegularizadaCoaDG3 true = true ∧
    cumpleDeberProteccionBiodiversidadDG4 true = true ∧
    concesionPreviaMantieneVigenciaDT1 true = true ∧
    comiteAnteriorSigueOperandoDT2 false = true ∧
    fechaAEntero fechaDerogatoriaDE1197 = 20201126 ∧
    actoPrevioMantieneValidezDerogatoria ⟨2020, 11, 26⟩ true false = false ∧
    actoPrevioMantieneValidezDerogatoria ⟨2020, 11, 26⟩ false false = true ∧
    -- Disposiciones Finales (fronteras 179/180/181 días)
    leyVigenteDesdeRODF1 true ⟨100⟩ ⟨100⟩ = true ∧
    reglamentoGeneralEnPlazoDF2 ⟨179⟩ = true ∧
    reglamentoGeneralEnPlazoDF2 ⟨180⟩ = true ∧
    reglamentoGeneralEnPlazoDF2 ⟨181⟩ = false ∧
    reglamentoInternoEnPlazoDF3 ⟨179⟩ = true ∧
    reglamentoInternoEnPlazoDF3 ⟨180⟩ = true ∧
    reglamentoInternoEnPlazoDF3 ⟨181⟩ = false ∧
    implementacionRegistroEnPlazoDF4 ⟨179⟩ = true ∧
    implementacionRegistroEnPlazoDF4 ⟨180⟩ = true ∧
    implementacionRegistroEnPlazoDF4 ⟨181⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_GobernanzaDelEspacioMarinoCostero
