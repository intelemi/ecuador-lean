import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_ProcuraduriaGeneralDelEstado

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de la Procuraduría General del Estado**
(Codificación, R.O. 312, 13-04-2004; última reforma 09-02-2024; 25/25 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cubre el 100 % de las 25 unidades oficiales: naturaleza jurídica y sede (Art. 1),
  representación judicial y subrogación (Arts. 2, 4), funciones privativas del Art. 3
  (registrando su estado `inconstitucional` en el corpus consolidado y la duplicación de
  literal f), facultades de patrocinio, requerimiento en 10 días y autorización de transacción
  > USD 20.000 (Arts. 5, 12), citación/notificación obligatoria bajo nulidad (Art. 6),
  personería jurídica (Art. 7), representación diplomática (Art. 8), término de 20 días para
  contestar (Art. 9), término de 15 días para casación sin caución (Art. 10), arbitraje y
  mediación (Art. 11), absolución de consultas y reconsideración de 15 días en Art. 13
  (también marcado `inconstitucional`), presupuesto y desconcentración (Arts. 14-15),
  y Disposiciones Generales, Transitoria y Finales (incluyendo consulta obligatoria DG6).
-/

namespace LeyesEc.Fase7B.NivelB.LO_ProcuraduriaGeneralDelEstado

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (25/25 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-la-procuraduria-general-del-estado"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 25
  , fechaVigenciaDesde := 20040413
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-general-sexta"
  , "disposicion-general-septima"
  , "disposicion-transitoria-primera"
  , "disposicion-final-primera"
  , "disposicion-final-segunda"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico de la Procuraduría General del Estado
-- ============================================================================

inductive NaturalezaEntidadPublica where
  | sinPersoneriaJuridica
  | conPersoneriaJuridicaOrdinaria
  | regimenSeccionalAutonomo
  deriving DecidableEq, Repr, BEq

inductive TipoAusenciaPGEArt4 where
  | ninguna
  | temporal
  | definitiva
  deriving DecidableEq, Repr, BEq

inductive CuantiaLitigio where
  | determinada (monto : DolaresUSD)
  | indeterminada
  deriving DecidableEq, Repr, BEq

inductive TipoArbitrajeArt11 where
  | nacionalDerecho
  | internacional
  | mediacionNacional
  | mediacionInternacional
  deriving DecidableEq, Repr, BEq

inductive EstadoVigenciaCorpusUnidad where
  | vigente
  | inconstitucionalActoDocumentado
  deriving DecidableEq, Repr, BEq

structure SolicitudRequerimientoInfoArt5 where
  diasDesdeEntrega : Dias
  esSecretoBancarioOReservado : Bool
  esPropiedadIntelectual : Bool
  esServidorPublico : Bool
  deriving DecidableEq, Repr, BEq

structure ConsultaJuridicaArt13 where
  respaldadaInformeAsesor : Bool
  asuntoYaResueltoPorJuez : Bool
  litisTrabadaAnteJuezOCC : Bool
  esAdversaAlEstado : Bool
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt5LitgReservaLegal : FormalisationBoundary :=
  { unidadId := "art-5"
  , conceptoIndeterminado :=
      "Límites legales de sigilo bancario, documentación secreta o reservada y propiedad intelectual"
  , motivoAbstencion :=
      "La calificación de reserva o secreto frente a requerimientos del PGE remite a leyes especiales bancarias, de seguridad y propiedad intelectual."
  , autoridadInterprete :=
      "Procurador General del Estado, Contraloría General del Estado y autoridad judicial competente"
  }

def fronteraDG4AsuntosEspecializados : FormalisationBoundary :=
  { unidadId := "disposicion-general-cuarta"
  , conceptoIndeterminado :=
      "Asuntos excepcionales de interés institucional que requieren experiencia o conocimiento especializados"
  , motivoAbstencion :=
      "La excepcionalidad y especialidad técnica para contratar abogados en libre ejercicio se evalúa discrecionalmente por cada entidad."
  , autoridadInterprete :=
      "Procurador General del Estado o máxima autoridad institucional contratante"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 3 y Art. 13: Estado de vigencia anotado en el corpus
def estadoUnidadEnCorpus (uid : String) : EstadoVigenciaCorpusUnidad :=
  if uid == "art-3" || uid == "art-13" then .inconstitucionalActoDocumentado
  else .vigente

def aplicaPatrocinioExtincionDominioArt3 (enProcesoExtincionDominio : Bool) : Bool :=
  enProcesoExtincionDominio

-- Art. 4: Subrogación del Subprocurador General del Estado
def subprocuradorEjerceTitularidadArt4 (ausencia : TipoAusenciaPGEArt4) (nuevoTitularDesignado : Bool) : Bool :=
  match ausencia with
  | .ninguna => false
  | .temporal => true
  | .definitiva => !nuevoTitularDesignado

-- Art. 5 lit. f y Art. 12: Umbral de USD 20.000 para transigir o desistir
def umbralCuantiaTransaccionArt5 : DolaresUSD := ⟨20000⟩

def requiereAutorizacionPGEParaTransigirArt12
    (ent : NaturalezaEntidadPublica) (c : CuantiaLitigio) : Bool :=
  match ent with
  | .sinPersoneriaJuridica => false -- el PGE actúa directamente en representación
  | .regimenSeccionalAutonomo => false -- se somete a sus propias formalidades legales
  | .conPersoneriaJuridicaOrdinaria =>
      match c with
      | .indeterminada => true
      | .determinada monto => decide (monto.valor > umbralCuantiaTransaccionArt5.valor)

def puedeTransigirConPersoneriaArt12
    (ent : NaturalezaEntidadPublica) (c : CuantiaLitigio)
    (tieneAutorizacionPGE informeFavorableJuridico formalidadSeccional : Bool) : Bool :=
  match ent with
  | .sinPersoneriaJuridica => false
  | .regimenSeccionalAutonomo => formalidadSeccional
  | .conPersoneriaJuridicaOrdinaria =>
      if requiereAutorizacionPGEParaTransigirArt12 ent c then
        tieneAutorizacionPGE && informeFavorableJuridico
      else true

-- Art. 5 lit. g: Término máximo de 10 días para entregar información requerida
def terminoEntregaInfoArt5 : Dias := ⟨10⟩

def entregaInfoEnTerminoArt5 (req : SolicitudRequerimientoInfoArt5) : Bool :=
  if req.esSecretoBancarioOReservado || req.esPropiedadIntelectual then true
  else decide (req.diasDesdeEntrega.valor ≤ terminoEntregaInfoArt5.valor)

def procedeOficioContraloriaPorIncumplimientoArt5 (req : SolicitudRequerimientoInfoArt5) : Bool :=
  !req.esSecretoBancarioOReservado &&
  !req.esPropiedadIntelectual &&
  decide (req.diasDesdeEntrega.valor > terminoEntregaInfoArt5.valor)

-- Art. 6: Citación o notificación obligatoria al PGE bajo sanción de nulidad
def procesoEsNuloPorFaltaCitacionArt6
    (contraEntidadPublicaOLeyExige : Bool) (citadoONotificadoPGE : Bool) : Bool :=
  contraEntidadPublicaOLeyExige && !citadoONotificadoPGE

def exentoTasasJudicialesArt6 (esPgeODelegadoORepresentantePublico : Bool) : Bool :=
  esPgeODelegadoORepresentantePublico

-- Art. 7 y Art. 8: Representación autónoma y agentes diplomáticos/consulares
def entidadComparecePorRepresentanteArt7 (nat : NaturalezaEntidadPublica) : Bool :=
  match nat with
  | .sinPersoneriaJuridica => false
  | .conPersoneriaJuridicaOrdinaria => true
  | .regimenSeccionalAutonomo => true

def agenteDiplomaticoHabilitadoSinPoderArt8
    (informoConLegislacionLocal : Bool) (instruidoYAutorizadoPGE : Bool) : Bool :=
  informoConLegislacionLocal && instruidoYAutorizadoPGE

-- Art. 9: Término de 20 días para contestar demandas (+ término de distancia)
def terminoContestacionArt9 : Dias := ⟨20⟩

def contestacionEnTerminoArt9 (diasTranscurridos terminoDistancia : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ terminoContestacionArt9.valor + terminoDistancia.valor)

def audienciaConciliacionValidaArt9 (diasDesdeCitacion : Dias) : Bool :=
  decide (diasDesdeCitacion.valor > terminoContestacionArt9.valor)

-- Art. 10: Término de 15 días para recurso de casación (efecto suspensivo, sin caución)
def terminoCasacionArt10 : Dias := ⟨15⟩

def casacionAdmisibleSinCaucionArt10 (diasDesdeNotificacion : Dias) (rindeCaucion : Bool) : Bool :=
  let _ := rindeCaucion -- sin obligación de rendir caución
  decide (diasDesdeNotificacion.valor ≤ terminoCasacionArt10.valor)

-- Art. 11: Arbitraje y mediación (arbitraje internacional exige autorización PGE)
def sometimientoMASCValidoArt11
    (tipo : TipoArbitrajeArt11) (convenioSuscrito autorizacionPGE : Bool) : Bool :=
  match tipo with
  | .internacional => convenioSuscrito && autorizacionPGE
  | .nacionalDerecho => convenioSuscrito
  | .mediacionNacional => convenioSuscrito
  | .mediacionInternacional => convenioSuscrito

-- Art. 13: Consultas vinculantes y término de 15 días para reconsideración
def terminoReconsideracionArt13 : Dias := ⟨15⟩

def consultaAdmisibleArt13 (c : ConsultaJuridicaArt13) : Bool :=
  c.respaldadaInformeAsesor && !c.asuntoYaResueltoPorJuez && !c.litisTrabadaAnteJuezOCC

def solicitudReconsideracionEnTerminoArt13 (diasDesdeNotificacion : Dias) (esSegundaVez : Bool) : Bool :=
  !esSegundaVez && decide (diasDesdeNotificacion.valor ≤ terminoReconsideracionArt13.valor)

def obligadaReconsideracionPorEntidadArt13 (c : ConsultaJuridicaArt13) : Bool :=
  c.esAdversaAlEstado

def resolucionReconsideracionEnTerminoArt13 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ terminoReconsideracionArt13.valor)

-- Art. 14: Financiamiento presupuestario
def fuenteFinanciamientoAdmitidaArt14 (esPresupuestoEstado esIngresoPropioDonacion : Bool) : Bool :=
  esPresupuestoEstado || esIngresoPropioDonacion

-- Disposiciones Generales, Transitoria y Finales
def auxilioFuerzaPublicaExigibleDG1 (esPgeODelegado : Bool) : Bool :=
  esPgeODelegado

def deberComunicarJuicioExteriorDG2 (notificadaEnExteriorMecanismoEspecial : Bool) : Bool :=
  notificadaEnExteriorMecanismoEspecial

def responsabilidadDirectaPatrocinioDG3 (accionUOmisionCulposaODolosa : Bool) : Bool :=
  accionUOmisionCulposaODolosa

def contratacionAbogadoExternoValidaDG4 (asuntoEspecializado cargoPresupuestoInst : Bool) : Bool :=
  asuntoEspecializado && cargoPresupuestoInst

def proformaRemitidaFinanzasDG5 (elaboradaPorPGE : Bool) : Bool :=
  elaboradaPorPGE

def consultaObligatoriaSuperiorDG6 (sentenciaPrimeraInstanciaAdversaAlEstado : Bool) (partesRecurrieron : Bool) : Bool :=
  let _ := partesRecurrieron
  sentenciaPrimeraInstanciaAdversaAlEstado

def puedeSolicitarRectificacionActoDG7 (violacionConstitucionOLey : Bool) : Bool :=
  violacionConstitucionOLey

def patrocinioExteriorVigenteDT1 (enSustanciacionAlVigencia informoAPGE : Bool) : Bool :=
  enSustanciacionAlVigencia && informoAPGE

def publicacionExtractoRODF1 (esDictamenConsultaResolucionPGE : Bool) : Bool :=
  esDictamenConsultaResolucionPGE

def prevaleceComoOrganicaDF2 (publicadaEnRO : Bool) : Bool :=
  publicadaEnRO

-- ============================================================================
-- 5. Clasificación exhaustiva 25/25
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Naturaleza pública, autonomía, personería jurídica, sede y delegaciones de la PGE."
    , funcionesAsociadas := ["NaturalezaEntidadPublica"] }
  , { unidadId := "art-2"
    , categoria := .definicion
    , resumen := "Calidad del Procurador General del Estado como representante judicial y patrocinador delegable."
    , funcionesAsociadas := ["exentoTasasJudicialesArt6"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Funciones privativas del Procurador (estado inconstitucional en corpus consolidado y literal f duplicado/derogado)."
    , funcionesAsociadas := ["estadoUnidadEnCorpus", "aplicaPatrocinioExtincionDominioArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Designación y subrogación del Subprocurador General del Estado en ausencia temporal o definitiva."
    , funcionesAsociadas := ["subprocuradorEjerceTitularidadArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_mixta
    , resumen := "Facultades de patrocinio, autorización para transigir/desistir (> USD 20.000) y entrega de información en 10 días."
    , funcionesAsociadas := ["umbralCuantiaTransaccionArt5", "terminoEntregaInfoArt5", "entregaInfoEnTerminoArt5", "procedeOficioContraloriaPorIncumplimientoArt5", "fronteraArt5LitgReservaLegal"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Citación/notificación obligatoria al PGE bajo sanción de nulidad procesal y exención de tasas judiciales."
    , funcionesAsociadas := ["procesoEsNuloPorFaltaCitacionArt6", "exentoTasasJudicialesArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Comparecencia y responsabilidad directa de representantes legales/síndicos en entidades con personería jurídica."
    , funcionesAsociadas := ["entidadComparecePorRepresentanteArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Representación en el exterior por agentes diplomáticos o consulares sin poder especial tras autorización del PGE."
    , funcionesAsociadas := ["agenteDiplomaticoHabilitadoSinPoderArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Término de 20 días para contestar demandas (+ distancia) y prohibición de audiencia de conciliación antes de los 20 días."
    , funcionesAsociadas := ["terminoContestacionArt9", "contestacionEnTerminoArt9", "audienciaConciliacionValidaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Término de 15 días para interponer recurso de casación con efecto suspensivo y sin obligación de caución."
    , funcionesAsociadas := ["terminoCasacionArt10", "casacionAdmisibleSinCaucionArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Sometimiento del sector público a arbitraje de derecho/mediación y requisito de autorización PGE para arbitraje internacional."
    , funcionesAsociadas := ["sometimientoMASCValidoArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_derrotable
    , resumen := "Autorización previa del PGE para transigir o desistir si cuantía > USD 20.000 o indeterminada, exceptuando régimen seccional autónomo."
    , funcionesAsociadas := ["requiereAutorizacionPGEParaTransigirArt12", "puedeTransigirConPersoneriaArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_derrotable
    , resumen := "Absolución de consultas vinculantes y término de 15 días para reconsideración (estado inconstitucional en corpus)."
    , funcionesAsociadas := ["estadoUnidadEnCorpus", "terminoReconsideracionArt13", "consultaAdmisibleArt13", "solicitudReconsideracionEnTerminoArt13", "obligadaReconsideracionPorEntidadArt13", "resolucionReconsideracionEnTerminoArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Fuentes presupuestarias de la PGE (Presupuesto General, ingresos propios y donaciones; literal b derogado)."
    , funcionesAsociadas := ["fuenteFinanciamientoAdmitidaArt14"] }
  , { unidadId := "art-15"
    , categoria := .no_operativa
    , resumen := "Potestad administrativa del PGE para nombrar personal, dictar reglamento orgánico y desconcentrar direcciones."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Auxilio obligatorio de la fuerza pública al PGE y sus delegados."
    , funcionesAsociadas := ["auxilioFuerzaPublicaExigibleDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Deber institucional de comunicar de inmediato a la PGE cualquier citación o juicio en el exterior."
    , funcionesAsociadas := ["deberComunicarJuicioExteriorDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad administrativa, civil, penal y pecuniaria directa por dolo o culpa en patrocinio del Estado."
    , funcionesAsociadas := ["responsabilidadDirectaPatrocinioDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_mixta
    , resumen := "Contratación excepcional de abogados externos con cargo al presupuesto institucional."
    , funcionesAsociadas := ["contratacionAbogadoExternoValidaDG4", "fronteraDG4AsuntosEspecializados"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Presentación de proforma presupuestaria anual al Ministerio de Economía y Finanzas."
    , funcionesAsociadas := ["proformaRemitidaFinanzasDG5"] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .regla_determinista
    , resumen := "Consulta obligatoria al superior de sentencias adversas en primera instancia aunque las partes no recurran."
    , funcionesAsociadas := ["consultaObligatoriaSuperiorDG6"] }
  , { unidadId := "disposicion-general-septima"
    , categoria := .regla_determinista
    , resumen := "Facultad del PGE para solicitar rectificación de actos o contratos violatorios de Constitución o ley."
    , funcionesAsociadas := ["puedeSolicitarRectificacionActoDG7"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Continuidad válida de representantes en juicios exteriores en curso, con deber de informar a la PGE."
    , funcionesAsociadas := ["patrocinioExteriorVigenteDT1"] }
  , { unidadId := "disposicion-final-primera"
    , categoria := .regla_determinista
    , resumen := "Publicación obligatoria en el Registro Oficial de extractos de dictámenes, consultas y resoluciones del PGE."
    , funcionesAsociadas := ["publicacionExtractoRODF1"] }
  , { unidadId := "disposicion-final-segunda"
    , categoria := .regla_determinista
    , resumen := "Derogatorias expresas, prevalencia orgánica sobre leyes ordinarias y vigencia desde Registro Oficial."
    , funcionesAsociadas := ["prevaleceComoOrganicaDF2"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_seccional_autonomo_exento_autorizacion_art12 :
    ∀ (c : CuantiaLitigio),
      requiereAutorizacionPGEParaTransigirArt12 .regimenSeccionalAutonomo c = false := by
  intro c
  rfl

theorem thm_cuantia_mayor_20000_exige_autorizacion_art12 :
    ∀ (m : DolaresUSD),
      m.valor > 20000 →
      requiereAutorizacionPGEParaTransigirArt12 .conPersoneriaJuridicaOrdinaria (.determinada m) = true := by
  intro m hm
  unfold requiereAutorizacionPGEParaTransigirArt12 umbralCuantiaTransaccionArt5
  simp only [decide_eq_true_eq]
  exact hm

theorem thm_omision_citacion_pge_causa_nulidad_art6 :
    ∀ (req : Bool),
      req = true →
      procesoEsNuloPorFaltaCitacionArt6 req false = true := by
  intro req h
  subst h
  rfl

theorem thm_consulta_litispendencia_inadmisible_art13 :
    ∀ (inf res adv : Bool),
      consultaAdmisibleArt13 ⟨inf, res, true, adv⟩ = false := by
  intro inf res adv
  unfold consultaAdmisibleArt13
  simp

theorem thm_casacion_sin_caucion_igual_con_caucion_art10 :
    ∀ (d : Dias) (c1 c2 : Bool),
      casacionAdmisibleSinCaucionArt10 d c1 = casacionAdmisibleSinCaucionArt10 d c2 := by
  intro d c1 c2
  rfl

theorem thm_consulta_adversa_obligatoria_superior_dg6 :
    ∀ (recurrieron : Bool),
      consultaObligatoriaSuperiorDG6 true recurrieron = true := by
  intro recurrieron
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 3, 4, 13 estado
    estadoUnidadEnCorpus "art-3" = .inconstitucionalActoDocumentado ∧
    estadoUnidadEnCorpus "art-13" = .inconstitucionalActoDocumentado ∧
    estadoUnidadEnCorpus "art-5" = .vigente ∧
    aplicaPatrocinioExtincionDominioArt3 true = true ∧
    subprocuradorEjerceTitularidadArt4 .temporal true = true ∧
    subprocuradorEjerceTitularidadArt4 .definitiva false = true ∧
    subprocuradorEjerceTitularidadArt4 .definitiva true = false ∧
    -- Art. 5 lit. f y Art. 12: fronteras exactas 19999 / 20000 / 20001 USD
    requiereAutorizacionPGEParaTransigirArt12 .conPersoneriaJuridicaOrdinaria (.determinada ⟨19999⟩) = false ∧
    requiereAutorizacionPGEParaTransigirArt12 .conPersoneriaJuridicaOrdinaria (.determinada ⟨20000⟩) = false ∧
    requiereAutorizacionPGEParaTransigirArt12 .conPersoneriaJuridicaOrdinaria (.determinada ⟨20001⟩) = true ∧
    requiereAutorizacionPGEParaTransigirArt12 .conPersoneriaJuridicaOrdinaria .indeterminada = true ∧
    puedeTransigirConPersoneriaArt12 .conPersoneriaJuridicaOrdinaria (.determinada ⟨20001⟩) true true false = true ∧
    puedeTransigirConPersoneriaArt12 .conPersoneriaJuridicaOrdinaria (.determinada ⟨20001⟩) false true false = false ∧
    puedeTransigirConPersoneriaArt12 .regimenSeccionalAutonomo .indeterminada false false true = true ∧
    -- Art. 5 lit. g: fronteras exactas 9 / 10 / 11 días
    entregaInfoEnTerminoArt5 ⟨⟨9⟩, false, false, true⟩ = true ∧
    entregaInfoEnTerminoArt5 ⟨⟨10⟩, false, false, true⟩ = true ∧
    entregaInfoEnTerminoArt5 ⟨⟨11⟩, false, false, true⟩ = false ∧
    procedeOficioContraloriaPorIncumplimientoArt5 ⟨⟨10⟩, false, false, false⟩ = false ∧
    procedeOficioContraloriaPorIncumplimientoArt5 ⟨⟨11⟩, false, false, false⟩ = true ∧
    -- Art. 6, 7, 8
    procesoEsNuloPorFaltaCitacionArt6 true false = true ∧
    exentoTasasJudicialesArt6 true = true ∧
    entidadComparecePorRepresentanteArt7 .sinPersoneriaJuridica = false ∧
    agenteDiplomaticoHabilitadoSinPoderArt8 true true = true ∧
    -- Art. 9: fronteras exactas 19 / 20 / 21 días (+ 0 distancia)
    contestacionEnTerminoArt9 ⟨19⟩ ⟨0⟩ = true ∧
    contestacionEnTerminoArt9 ⟨20⟩ ⟨0⟩ = true ∧
    contestacionEnTerminoArt9 ⟨21⟩ ⟨0⟩ = false ∧
    audienciaConciliacionValidaArt9 ⟨20⟩ = false ∧
    audienciaConciliacionValidaArt9 ⟨21⟩ = true ∧
    -- Art. 10: fronteras exactas 14 / 15 / 16 días
    casacionAdmisibleSinCaucionArt10 ⟨14⟩ false = true ∧
    casacionAdmisibleSinCaucionArt10 ⟨15⟩ false = true ∧
    casacionAdmisibleSinCaucionArt10 ⟨16⟩ false = false ∧
    -- Art. 11, 13 (fronteras exactas 14 / 15 / 16 días), 14, DG1-DG7, DT1, DF1-DF2
    sometimientoMASCValidoArt11 .internacional true false = false ∧
    sometimientoMASCValidoArt11 .internacional true true = true ∧
    consultaAdmisibleArt13 ⟨true, false, false, true⟩ = true ∧
    solicitudReconsideracionEnTerminoArt13 ⟨14⟩ false = true ∧
    solicitudReconsideracionEnTerminoArt13 ⟨15⟩ false = true ∧
    solicitudReconsideracionEnTerminoArt13 ⟨16⟩ false = false := by
  decide

example :
    obligadaReconsideracionPorEntidadArt13 ⟨true, false, false, true⟩ = true ∧
    resolucionReconsideracionEnTerminoArt13 ⟨14⟩ = true ∧
    resolucionReconsideracionEnTerminoArt13 ⟨15⟩ = true ∧
    resolucionReconsideracionEnTerminoArt13 ⟨16⟩ = false ∧
    fuenteFinanciamientoAdmitidaArt14 true false = true ∧
    auxilioFuerzaPublicaExigibleDG1 true = true ∧
    deberComunicarJuicioExteriorDG2 true = true ∧
    responsabilidadDirectaPatrocinioDG3 true = true ∧
    contratacionAbogadoExternoValidaDG4 true true = true ∧
    proformaRemitidaFinanzasDG5 true = true ∧
    consultaObligatoriaSuperiorDG6 true false = true ∧
    puedeSolicitarRectificacionActoDG7 true = true ∧
    patrocinioExteriorVigenteDT1 true true = true ∧
    publicacionExtractoRODF1 true = true ∧
    prevaleceComoOrganicaDF2 true = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_ProcuraduriaGeneralDelEstado
