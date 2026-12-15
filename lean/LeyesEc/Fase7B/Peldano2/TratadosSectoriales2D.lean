import LeyesEc.Fase7B.Peldano2.Inventario2A

/-!
# LeyesEc.Fase7B.Peldano2.TratadosSectoriales2D — Sub-catálogo 2D (Tratados Sectoriales)

`tier`: `artesanal-neon`.
Formaliza reglas jurídicas ejecutables de tratados multilaterales prioritarios vigentes para
Ecuador: Convención de Viena sobre el Derecho de los Tratados (1969, Arts. 26 y 27 *pacta sunt
servanda*), Convención de Nueva York (1958, reconocimiento de laudos arbitrales extranjeros
armonizado con Art. 422 CRE), Acuerdo de Escazú (acceso a información y participación ambiental
en plazo máximo de 30 días hábiles + prórroga excepcional de 10 días hábiles), ADPIC/OMC y
Convención de Mérida contra la Corrupción.
-/

namespace LeyesEc.Fase7B.Peldano2.TratadosSectoriales2D

open LeyesEc.Fase7B

-- ============================================================================
-- 1. Convención de Viena 1969 (Arts. 26 y 27)
-- ============================================================================

/-- Art. 27 CVDT: un Estado parte no puede invocar disposiciones de su derecho interno como
    justificación del incumplimiento de un tratado vigente (salvo nulidad manifiesta Art. 46). -/
def puedeAlegarDerechoInternoParaIncumplirCVDT (tratadoVigente violacionManifiestaArt46 : Bool) : Bool :=
  !tratadoVigente || violacionManifiestaArt46

-- ============================================================================
-- 2. Convención de Nueva York 1958 + Límite Constitucional Art. 422 CRE
-- ============================================================================

structure SolicitudReconocimientoLaudoNY58 where
  convenioArbitralValido : Bool
  debidoProcesoNotificacion : Bool
  dentroAlcanceCompromiso : Bool
  materiaArbitrableYOrdenPublicoEC : Bool
  esArbitrajeComercialPrivado : Bool
  cederiaJurisdiccionSoberanaArt422 : Bool
  deriving DecidableEq, Repr, BEq

/-- Armonización Convención de Nueva York Art. V + Art. 422 CRE: procede homologación del
    laudo arbitral extranjero comercial cuando no concurren causales del Art. V ni prohibición
    constitucional de cesión soberana del Art. 422 CRE. -/
def procedeReconocimientoLaudoNY58 (s : SolicitudReconocimientoLaudoNY58) : Bool :=
  s.convenioArbitralValido &&
  s.debidoProcesoNotificacion &&
  s.dentroAlcanceCompromiso &&
  s.materiaArbitrableYOrdenPublicoEC &&
  (s.esArbitrajeComercialPrivado || !s.cederiaJurisdiccionSoberanaArt422)

-- ============================================================================
-- 3. Acuerdo de Escazú (Art. 5 nums. 12–13: acceso a información ambiental)
-- ============================================================================

def plazoEntregaInfoAmbientalEscazu : Dias := ⟨30⟩
def prorrogaExcepcionalEscazu : Dias := ⟨10⟩

/-- Art. 5 nums. 12–13 Acuerdo de Escazú: entrega de información ambiental en máximo 30 días
    hábiles, prorrogable excepcionalmente por hasta 10 días hábiles adicionales notificando motivo. -/
def entregaInfoAmbientalEnPlazoEscazu (diasHabiles : Dias) (prorrogaNotificada : Bool) : Bool :=
  let limite := if prorrogaNotificada then
    plazoEntregaInfoAmbientalEscazu.valor + prorrogaExcepcionalEscazu.valor
  else
    plazoEntregaInfoAmbientalEscazu.valor
  decide (diasHabiles.valor ≤ limite)

-- ============================================================================
-- 4. ADPIC/OMC (Art. 33), Convención de Mérida (UNCAC) y Acuerdo de París
-- ============================================================================

def plazoMinimoPatenteADPIC : Anios := ⟨20⟩

def leyInternaCumplePisoPatenteADPIC (plazoAniosLeyInterna : Anios) : Bool :=
  decide (plazoAniosLeyInterna.valor ≥ plazoMinimoPatenteADPIC.valor)

/-- Arts. 15–17 y 46 Convención de Mérida (UNCAC): cooperación penal y asistencia judicial
    recíproca contra la corrupción no puede denegarse invocando secreto bancario (Art. 46.8). -/
def asistenciaJudicialMeridaAdmisible (solicitudValida unicaObjecionSecretoBancario : Bool) : Bool :=
  let _ := unicaObjecionSecretoBancario
  solicitudValida

/-- Art. 4.9 Acuerdo de París sobre Cambio Climático: ciclo obligatorio de comunicación y
    actualización de Contribuciones Determinadas a Nivel Nacional (NDC) cada `5` años. -/
def cicloActualizacionNDCAniosParis : Anios := ⟨5⟩

def ndcActualizadaEnCicloParis (aniosDesdeUltimaNDC : Anios) : Bool :=
  decide (aniosDesdeUltimaNDC.valor ≤ cicloActualizacionNDCAniosParis.valor)

-- ============================================================================
-- Teoremas kernel (Peldaño 2D)
-- ============================================================================

theorem thm_cvdt_art27_impide_excusa_interna :
    puedeAlegarDerechoInternoParaIncumplirCVDT true false = false ∧
    puedeAlegarDerechoInternoParaIncumplirCVDT true true = true := by
  decide

theorem thm_escazu_limites_30_y_40_dias :
    entregaInfoAmbientalEnPlazoEscazu ⟨30⟩ false = true ∧
    entregaInfoAmbientalEnPlazoEscazu ⟨31⟩ false = false ∧
    entregaInfoAmbientalEnPlazoEscazu ⟨40⟩ true = true ∧
    entregaInfoAmbientalEnPlazoEscazu ⟨41⟩ true = false := by
  decide

theorem thm_ny58_falta_debido_proceso_deniega_reconocimiento :
    ∀ (s : SolicitudReconocimientoLaudoNY58),
      s.debidoProcesoNotificacion = false →
      procedeReconocimientoLaudoNY58 s = false := by
  intro s h
  simp [procedeReconocimientoLaudoNY58, h]

theorem thm_adpic_piso_20_anios :
    leyInternaCumplePisoPatenteADPIC ⟨19⟩ = false ∧
    leyInternaCumplePisoPatenteADPIC ⟨20⟩ = true := by
  decide

theorem thm_merida_secreto_bancario_no_bloquea_asistencia :
    ∀ (obj : Bool), asistenciaJudicialMeridaAdmisible true obj = true := by
  intro obj; rfl

theorem thm_paris_ciclo_ndc_5_anios :
    ndcActualizadaEnCicloParis ⟨5⟩ = true ∧
    ndcActualizadaEnCicloParis ⟨6⟩ = false := by
  decide

end LeyesEc.Fase7B.Peldano2.TratadosSectoriales2D
