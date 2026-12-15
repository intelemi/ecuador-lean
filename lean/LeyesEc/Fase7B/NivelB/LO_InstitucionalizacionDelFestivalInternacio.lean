import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_InstitucionalizacionDelFestivalInternacio

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para la Institucionalización del Festival Internacional de Artes Vivas de Loja y Programa Nacional Camino a Loja**
(R.O. 405, Suplemento, 14-01-2019; 12/12 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 12 unidades oficiales (Arts. 1–10, Disposición Transitoria Única y Disposición Final Única).
- Modela el ámbito subjetivo y material (Art. 1), periodicidad anual obligatoria en noviembre en Loja (Art. 2),
  despliegue permanente de 12 meses de "Camino a Loja" en territorio nacional (Art. 3), competencias de la CCE y
  su planificación presupuestaria anual (Art. 4), rectoría y lineamientos del MCyP (Art. 5), sedes logísticas y actos
  contractuales/APP (Art. 6), regla de neutralidad fiscal sin aumento del gasto público (Art. 7), convenios con
  Turismo y MTOP y promoción conjunta (Art. 8), declaratoria de Loja como Capital Cultural y Musical (Art. 9),
  línea de fondos concursables no reembolsables con frontera abierta sobre el porcentaje reglamentario (Art. 10),
  plazo reglamentario de 90 días (DT Única) y vigencia desde el R.O. (DF Única).
-/

namespace LeyesEc.Fase7B.NivelB.LO_InstitucionalizacionDelFestivalInternacio

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (12/12 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-la-institucionalizacion-del-festival-internacio"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 12
  , fechaVigenciaDesde := 20190114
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
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio cultural e institucional del FIAVL
-- ============================================================================

inductive EventoInstitucionalizado where
  | festivalInternacionalArtesVivasLoja
  | programaNacionalCaminoALoja
  deriving DecidableEq, Repr, BEq

inductive CiudadSede where
  | loja
  | otraCiudadNacional
  | exterior
  deriving DecidableEq, Repr, BEq

inductive ActorCulturalFIAVL where
  | gestorOActorCultural
  | institucionPublica
  | institucionPrivada
  | actorNoVinculadoAlFIAVL
  deriving DecidableEq, Repr, BEq

inductive EntidadSistemaFIAVL where
  | ministerioCulturaYPatrimonio
  | unidadDesconcentradaMCyP
  | casaCulturaEcuatoriana
  | nucleoProvincialCCE
  | gadMunicipalLoja
  | ministerioTurismo
  | ministerioTransporteObrasPublicas
  | enteRectorFomentoArtesIFAIC
  deriving DecidableEq, Repr, BEq

inductive TituloHonorificoCiudad where
  | capitalCulturalYMusicalDelEcuador
  | ninguno
  deriving DecidableEq, Repr, BEq

inductive ModalidadFondoConcursable where
  | noReembolsable
  | reembolsable
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Frontera explícita de abstención (estándar abierto genuino)
-- ============================================================================

def fronteraArt10PorcentajeFondo : FormalisationBoundary :=
  { unidadId := "art-10"
  , conceptoIndeterminado :=
      "Porcentaje de la Línea de Financiamiento de las Artes y la Creatividad y ponderación cualitativa de criterios de calidad, diversidad, equidad territorial e interculturalidad"
  , motivoAbstencion :=
      "El Art. 10 ordena asignar un porcentaje del Fondo de Fomento sin fijar un guarismo mínimo o máximo en la Ley, difiriéndolo a la normativa que emita el ente rector del Fomento de las Artes, Innovación y Creatividad."
  , autoridadInterprete :=
      "Ente rector del Fomento de las Artes, Innovación y Creatividad (administrador de la Línea de Financiamiento de las Artes y la Creatividad)"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Ámbito subjetivo y material
def aplicaLeyFIAVL_Art1
    (actor : ActorCulturalFIAVL) (vinculadoEtapasFIAVL : Bool) : Bool :=
  match actor with
  | .actorNoVinculadoAlFIAVL => false
  | _ => vinculadoEtapasFIAVL

-- Art. 2: Periodicidad anual obligatoria en noviembre en Loja
def mesDesarrolloFIAVL_Art2 : Meses := ⟨11⟩

def desarrolloFIAVLValidoArt2
    (mesEjecucion : Meses) (ciudad : CiudadSede) (anualIninterrumpido : Bool) : Bool :=
  decide (mesEjecucion.valor = mesDesarrolloFIAVL_Art2.valor) &&
  decide (ciudad = .loja) &&
  anualIninterrumpido

-- Art. 3: Programa Nacional "Camino a Loja" durante los 12 meses del año
def mesesCoberturaAnualCaminoALojaArt3 : Meses := ⟨12⟩

def programaCaminoALojaValidoArt3
    (mesesEjecucionAnual : Meses)
    (enDistintasCiudadesNacionales culminaEnFIAVL : Bool) : Bool :=
  decide (mesesEjecucionAnual.valor = mesesCoberturaAnualCaminoALojaArt3.valor) &&
  enDistintasCiudadesNacionales &&
  culminaEnFIAVL

-- Art. 4: Competencia de ejecución de "Camino a Loja" y asignación presupuestaria
def esEjecutorCaminoALojaArt4 (ent : EntidadSistemaFIAVL) : Bool :=
  match ent with
  | .casaCulturaEcuatoriana => true
  | .nucleoProvincialCCE => true
  | _ => false

def asignacionPresupuestoCaminoALojaArt4
    (entAsignante : EntidadSistemaFIAVL) (enPlanAnual : Bool) : Bool :=
  (entAsignante == .ministerioCulturaYPatrimonio) && enPlanAnual

-- Art. 5: Rectoría, directrices y coordinación participativa
def puedeEmitirPoliticasYDirectricesArt5 (ent : EntidadSistemaFIAVL) : Bool :=
  ent == .ministerioCulturaYPatrimonio

def coordinacionRectoraValidaArt5
    (coordinaCCE coordinaGADLoja garantizaParticipacionCiudadana : Bool) : Bool :=
  coordinaCCE && coordinaGADLoja && garantizaParticipacionCiudadana

-- Art. 6: Sedes logísticas, operativas y protocolarias + actos habilitantes
def esSedeLogisticaOperativaProtocolariaArt6 (ent : EntidadSistemaFIAVL) : Bool :=
  match ent with
  | .unidadDesconcentradaMCyP => true
  | .casaCulturaEcuatoriana => true
  | .gadMunicipalLoja => true
  | _ => false

def actoEjecucionFIAVLCompetenteArt6
    (ent : EntidadSistemaFIAVL) (dentroDeCompetencias : Bool) : Bool :=
  match ent with
  | .ministerioCulturaYPatrimonio => dentroDeCompetencias
  | .gadMunicipalLoja => dentroDeCompetencias
  | _ => false

-- Art. 7: Presupuesto institucional sin aumento del gasto público
def institucionObligadaPresupuestarArt7 (ent : EntidadSistemaFIAVL) : Bool :=
  match ent with
  | .ministerioCulturaYPatrimonio => true
  | .gadMunicipalLoja => true
  | _ => false

def financiamientoSinAumentoGastoPublicoArt7
    (presupuestoInstitucionalBase nuevoTechoConFIAVL : CentavosUSD)
    (contempladoEnPlanAnual : Bool) : Bool :=
  contempladoEnPlanAnual &&
  decide (nuevoTechoConFIAVL.valor ≤ presupuestoInstitucionalBase.valor)

-- Art. 8: Convenios interinstitucionales, APP y promoción
def contraparteConvenioArriboYTurismoArt8 (ent : EntidadSistemaFIAVL) : Bool :=
  match ent with
  | .ministerioTurismo => true
  | .ministerioTransporteObrasPublicas => true
  | _ => false

def promocionConjuntaObligatoriaArt8 (ent : EntidadSistemaFIAVL) : Bool :=
  match ent with
  | .ministerioCulturaYPatrimonio => true
  | .ministerioTurismo => true
  | _ => false

def convenioFIAVLValidoArt8
    (suscriptor : EntidadSistemaFIAVL)
    (contraparte : EntidadSistemaFIAVL)
    (esAlianzaPublicoPrivada : Bool) : Bool :=
  institucionObligadaPresupuestarArt7 suscriptor &&
  (contraparteConvenioArriboYTurismoArt8 contraparte || esAlianzaPublicoPrivada)

-- Art. 9: Declaratoria de Loja como Capital Cultural y Musical del Ecuador
def tituloHonorificoCiudadArt9 (ciudad : CiudadSede) : TituloHonorificoCiudad :=
  match ciudad with
  | .loja => .capitalCulturalYMusicalDelEcuador
  | _ => .ninguno

-- Art. 10: Fondos concursables no reembolsables del Fondo de Fomento
def esAdministradorLineaFondoArt10 (ent : EntidadSistemaFIAVL) : Bool :=
  ent == .enteRectorFomentoArtesIFAIC

def montoAsignadoFondoFIAVLArt10
    (montoLineaArtesCreatividad : CentavosUSD) (porcentajeBpsFijado : PuntosBase) : CentavosUSD :=
  ⟨aplicarPuntosBase montoLineaArtesCreatividad.valor porcentajeBpsFijado⟩

def fondoConcursableFIAVLValidoArt10
    (modalidad : ModalidadFondoConcursable)
    (cumpleCalidad cumpleDiversidad cumpleEquidadTerritorial cumpleInterculturalidad : Bool)
    (porcentajeBpsFijado : PuntosBase) : Bool :=
  (modalidad == .noReembolsable) &&
  cumpleCalidad &&
  cumpleDiversidad &&
  cumpleEquidadTerritorial &&
  cumpleInterculturalidad &&
  decide (0 < porcentajeBpsFijado.valor && porcentajeBpsFijado.valor ≤ 10000)

-- Disposición Transitoria Única: Reglamento en 90 días
def plazoReglamentoDTU : Dias := ⟨90⟩

def reglamentoExpedidoEnPlazoDTU
    (porPresidenteRepublica : Bool) (diasDesdeVigencia : Dias) : Bool :=
  porPresidenteRepublica && decide (diasDesdeVigencia.valor ≤ plazoReglamentoDTU.valor)

-- Disposición Final Única: Vigencia desde publicación en el Registro Oficial
def leyVigenteDesdeRO_DFU
    (publicadaEnRO : Bool) (fechaActual fechaPublicacionRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacionRO fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 12/12
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Objeto de institucionalización del FIAVL y Camino a Loja, y ámbito sobre actividades y actores vinculados."
    , funcionesAsociadas := ["aplicaLeyFIAVL_Art1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Eventos prioritarios con desarrollo anual ininterrumpido, permanente y obligatorio en noviembre en Loja."
    , funcionesAsociadas := ["mesDesarrolloFIAVL_Art2", "desarrolloFIAVLValidoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Programa Nacional Camino a Loja permanente durante todo el año (12 meses) en el país hasta culminar en FIAVL."
    , funcionesAsociadas := ["mesesCoberturaAnualCaminoALojaArt3", "programaCaminoALojaValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Ejecución de Camino a Loja a cargo de la CCE y núcleos provinciales con asignación presupuestaria anual del ente rector."
    , funcionesAsociadas := ["esEjecutorCaminoALojaArt4", "asignacionPresupuestoCaminoALojaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Rectoría del Ministerio de Cultura y Patrimonio para emitir directrices y coordinar con CCE, GAD Loja y ciudadanía."
    , funcionesAsociadas := ["puedeEmitirPoliticasYDirectricesArt5", "coordinacionRectoraValidaArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Sedes logísticas, operativas y protocolarias (MCyP desconcentrado, CCE, GAD Loja) y habilitación contractual/APP."
    , funcionesAsociadas := ["esSedeLogisticaOperativaProtocolariaArt6", "actoEjecucionFIAVLCompetenteArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Planificación presupuestaria anual en MCyP y GAD Municipal de Loja sin implicar aumento del gasto público."
    , funcionesAsociadas := ["institucionObligadaPresupuestarArt7", "financiamientoSinAumentoGastoPublicoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Convenios interinstitucionales con Turismo y MTOP, APP y deber de promoción conjunta MCyP y Turismo."
    , funcionesAsociadas := ["contraparteConvenioArriboYTurismoArt8", "promocionConjuntaObligatoriaArt8", "convenioFIAVLValidoArt8"] }
  , { unidadId := "art-9"
    , categoria := .definicion
    , resumen := "Reconocimiento y declaratoria de la ciudad de Loja como Capital Cultural y Musical del Ecuador."
    , funcionesAsociadas := ["tituloHonorificoCiudadArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_mixta
    , resumen := "Porcentaje del Fondo de Fomento para FIAVL/Camino a Loja mediante fondos concursables no reembolsables y criterios cualitativos."
    , funcionesAsociadas := ["esAdministradorLineaFondoArt10", "montoAsignadoFondoFIAVLArt10", "fondoConcursableFIAVLValidoArt10", "fronteraArt10PorcentajeFondo"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para que el Presidente de la República expida el Reglamento de la Ley."
    , funcionesAsociadas := ["plazoReglamentoDTU", "reglamentoExpedidoEnPlazoDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la Ley Orgánica a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO_DFU"] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales no tautológicos
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_fiavl_solo_noviembre_y_loja_art2 :
    ∀ (m : Meses) (c : CiudadSede) (anual : Bool),
      desarrolloFIAVLValidoArt2 m c anual = true →
      m.valor = 11 ∧ c = .loja ∧ anual = true := by
  intro m c anual h
  unfold desarrolloFIAVLValidoArt2 mesDesarrolloFIAVL_Art2 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

theorem thm_camino_a_loja_requiere_doce_meses_art3 :
    ∀ (m : Meses) (nac culm : Bool),
      programaCaminoALojaValidoArt3 m nac culm = true →
      m.valor = 12 ∧ nac = true ∧ culm = true := by
  intro m nac culm h
  unfold programaCaminoALojaValidoArt3 mesesCoberturaAnualCaminoALojaArt3 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

theorem thm_neutralidad_fiscal_no_permite_exceder_techo_art7 :
    ∀ (base techo : CentavosUSD) (enPlan : Bool),
      financiamientoSinAumentoGastoPublicoArt7 base techo enPlan = true →
      techo.valor ≤ base.valor ∧ enPlan = true := by
  intro base techo enPlan h
  unfold financiamientoSinAumentoGastoPublicoArt7 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.2, h.1⟩

theorem thm_fondo_fiavl_monotono_y_acotado_art10 :
    ∀ (m1 m2 : CentavosUSD) (bps : PuntosBase),
      m1.valor ≤ m2.valor →
      bps.valor ≤ 10000 →
      (montoAsignadoFondoFIAVLArt10 m1 bps).valor ≤ (montoAsignadoFondoFIAVLArt10 m2 bps).valor ∧
      (montoAsignadoFondoFIAVLArt10 m2 bps).valor ≤ m2.valor := by
  intro m1 m2 bps hm hbps
  refine ⟨aplicarPuntosBase_monotono m1.valor m2.valor bps hm, ?_⟩
  unfold montoAsignadoFondoFIAVLArt10 aplicarPuntosBase
  have hmul : m2.valor * bps.valor ≤ m2.valor * 10000 := Nat.mul_le_mul_left m2.valor hbps
  exact Nat.div_le_of_le_mul (by omega)

theorem thm_fondo_reembolsable_nunca_admisible_art10 :
    ∀ (c1 c2 c3 c4 : Bool) (bps : PuntosBase),
      fondoConcursableFIAVLValidoArt10 .reembolsable c1 c2 c3 c4 bps = false := by
  intro c1 c2 c3 c4 bps
  rfl

theorem thm_reglamento_fuera_de_plazo_dtu :
    ∀ (pres : Bool) (d : Dias),
      d.valor > 90 →
      reglamentoExpedidoEnPlazoDTU pres d = false := by
  intro pres d hd
  unfold reglamentoExpedidoEnPlazoDTU plazoReglamentoDTU
  cases pres with
  | false => rfl
  | true =>
    simp only [Bool.true_and, decide_eq_false_iff_not, Nat.not_le]
    exact hd

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1
    aplicaLeyFIAVL_Art1 .gestorOActorCultural true = true ∧
    aplicaLeyFIAVL_Art1 .actorNoVinculadoAlFIAVL true = false ∧
    -- Art. 2 (mes 10 / 11 / 12)
    desarrolloFIAVLValidoArt2 ⟨10⟩ .loja true = false ∧
    desarrolloFIAVLValidoArt2 ⟨11⟩ .loja true = true ∧
    desarrolloFIAVLValidoArt2 ⟨12⟩ .loja true = false ∧
    desarrolloFIAVLValidoArt2 ⟨11⟩ .otraCiudadNacional true = false ∧
    -- Art. 3 (11 / 12 / 13 meses)
    programaCaminoALojaValidoArt3 ⟨11⟩ true true = false ∧
    programaCaminoALojaValidoArt3 ⟨12⟩ true true = true ∧
    programaCaminoALojaValidoArt3 ⟨13⟩ true true = false ∧
    -- Art. 4, 5, 6
    esEjecutorCaminoALojaArt4 .casaCulturaEcuatoriana = true ∧
    asignacionPresupuestoCaminoALojaArt4 .ministerioCulturaYPatrimonio true = true ∧
    puedeEmitirPoliticasYDirectricesArt5 .ministerioCulturaYPatrimonio = true ∧
    coordinacionRectoraValidaArt5 true true true = true ∧
    esSedeLogisticaOperativaProtocolariaArt6 .unidadDesconcentradaMCyP = true ∧
    actoEjecucionFIAVLCompetenteArt6 .gadMunicipalLoja true = true ∧
    -- Art. 7 (neutralidad fiscal)
    financiamientoSinAumentoGastoPublicoArt7 ⟨100000⟩ ⟨99999⟩ true = true ∧
    financiamientoSinAumentoGastoPublicoArt7 ⟨100000⟩ ⟨100000⟩ true = true ∧
    financiamientoSinAumentoGastoPublicoArt7 ⟨100000⟩ ⟨100001⟩ true = false ∧
    -- Art. 8, 9
    convenioFIAVLValidoArt8 .ministerioCulturaYPatrimonio .ministerioTurismo false = true ∧
    promocionConjuntaObligatoriaArt8 .ministerioTurismo = true ∧
    tituloHonorificoCiudadArt9 .loja = .capitalCulturalYMusicalDelEcuador ∧
    -- Art. 10 (fronteras 0 / 1 / 10000 / 10001 bps)
    esAdministradorLineaFondoArt10 .enteRectorFomentoArtesIFAIC = true ∧
    montoAsignadoFondoFIAVLArt10 ⟨100000⟩ ⟨1500⟩ = ⟨15000⟩ ∧
    fondoConcursableFIAVLValidoArt10 .noReembolsable true true true true ⟨0⟩ = false ∧
    fondoConcursableFIAVLValidoArt10 .noReembolsable true true true true ⟨1⟩ = true ∧
    fondoConcursableFIAVLValidoArt10 .noReembolsable true true true true ⟨9999⟩ = true ∧
    fondoConcursableFIAVLValidoArt10 .noReembolsable true true true true ⟨10000⟩ = true ∧
    fondoConcursableFIAVLValidoArt10 .noReembolsable true true true true ⟨10001⟩ = false ∧
    -- DT Única (89 / 90 / 91 días) y DF Única
    reglamentoExpedidoEnPlazoDTU true ⟨89⟩ = true ∧
    reglamentoExpedidoEnPlazoDTU true ⟨90⟩ = true ∧
    reglamentoExpedidoEnPlazoDTU true ⟨91⟩ = false ∧
    leyVigenteDesdeRO_DFU true ⟨2019, 1, 14⟩ ⟨2019, 1, 14⟩ = true ∧
    leyVigenteDesdeRO_DFU true ⟨2019, 1, 13⟩ ⟨2019, 1, 14⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_InstitucionalizacionDelFestivalInternacio
