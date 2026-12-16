import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CartografiaNacional

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos)
de la **Ley de la Cartografía Nacional**
(R.O. 643, 04-08-1978; 36/36 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldaño`: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 2: exención del requisito de Licitación para la cartografía contratada y ejecutada por el Instituto Geográfico Militar (IGM).
  - Art. 26 y Art. 29: multas de `10.000` a `200.000` sucres por publicaciones no aprobadas o incumplimiento de los Arts. 19 y 20.
  - Art. 27: apelación ante el Ministro de Defensa Nacional en el plazo de `15` días.
  - Art. 30: sanción por alteración o destrucción de hitos/marcas de `30` a `365` días (`1` año) de prisión o multa de `10` a `50.000` sucres más restauración, con `25 %` de la multa para el denunciante.
  - Art. 33: término de `60` días para elaborar el Reglamento de Aplicación.
  - Art. 36: vigencia desde la fecha de expedición (`1978-07-17`) sin perjuicio de su publicación en el R.O.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CartografiaNacional

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (36/36 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-la-cartografia-nacional"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 36
  , fechaVigenciaDesde := 19780804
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
  , "art-21"
  , "art-22"
  , "art-23"
  , "art-24"
  , "art-25"
  , "art-26"
  , "art-27"
  , "art-28"
  , "art-29"
  , "art-30"
  , "art-31"
  , "art-32"
  , "art-33"
  , "art-34"
  , "art-35"
  , "art-36"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive DependenciaIGMArt11 where
  | direccion
  | subdireccion
  | divisionODepartamentoReglamentario
  deriving DecidableEq, Repr, BEq

inductive SolicitanteCartografiaArt19 where
  | ingenieroGeografoNacional
  | personaJuridicaConIngenieroGeografo
  | extranjeroConDictamenCCFFAA
  | otroSinCalificacion
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1 a Art. 10
def naturalezaYMisionIGMArt1
    (derechoPublicoAutonomo sedeQuito ejecutaYControlaCartografiaNacional : Bool) : Bool :=
  derechoPublicoAutonomo && sedeQuito && ejecutaYControlaCartografiaNacional

def exentoLicitacionCartografiaIGMArt2 (contratadaYEjecutadaPorIGM : Bool) : Bool :=
  contratadaYEjecutadaPorIGM

def competenciaMinisterioDefensaArt3
    (conoceProformaIGM incluyePartidaPresupuesto resuelveApelacionSancion : Bool) : Bool :=
  conoceProformaIGM && incluyePartidaPresupuesto && resuelveApelacionSancion

def calificacionSeguridadCCFFAAArt4
    (determinaSeguridadCartografica calificaPersonalExtranjero : Bool) : Bool :=
  determinaSeguridadCartografica && calificaPersonalExtranjero

def trazadoLimitesInternacionalesArt5
    (coordinaRREEyIGM conformeConstitucionYTratados : Bool) : Bool :=
  coordinaRREEyIGM && conformeConstitucionYTratados

def aprobacionPublicacionLimitesArt6
    (aprobadoRREE aprobadoIGM esTextoEducativo aprobadoMinEducacion : Bool) : Bool :=
  aprobadoRREE && aprobadoIGM && (!esTextoEducativo || aprobadoMinEducacion)

def convenioEspecialFronteraArt7
    (laborConjuntaEstadoLimitrofe intervienenRREEYDefensa : Bool) : Bool :=
  !laborConjuntaEstadoLimitrofe || intervienenRREEYDefensa

def delimitacionPoliticoAdminArt8 (competenciaMinisterioGobierno : Bool) : Bool :=
  competenciaMinisterioGobierno

def aprobacionTextoEducativoGeograficoArt9 (aprobadoMinisterioEducacion : Bool) : Bool :=
  aprobadoMinisterioEducacion

def atribucionComandanciaEjercitoArt10
    (conocePlanesYContratosSuperioresConcurso : Bool) : Bool :=
  conocePlanesYContratosSuperioresConcurso

-- Art. 11 a Art. 18
def esDependenciaIGMArt11 (d : DependenciaIGMArt11) : Bool :=
  match d with
  | .direccion | .subdireccion | .divisionODepartamentoReglamentario => true

def atribucionDirectorIGMArt12
    (representacionLegal contratosOTecnicosExtranjerosPrevioCCFFAA : Bool) : Bool :=
  representacionLegal && contratosOTecnicosExtranjerosPrevioCCFFAA

def accesoPropiedadConCredencialArt13 (presentaCredencialIGM : Bool) : Bool :=
  presentaCredencialIGM

def esObraUtilidadPublicaArt14 (marcaHitoOSeñalIGM : Bool) : Bool :=
  marcaHitoOSeñalIGM

def obraCercaHitoAutorizadaArt15
    (afectaEstabilidadHito avisoPrevioIGM autorizacionIGM : Bool) : Bool :=
  !afectaEstabilidadHito || (avisoPrevioIGM && autorizacionIGM)

def integraPatrimonioIGMArt16 (recursoOPartidaPGEOMultaOLegado : Bool) : Bool :=
  recursoOPartidaPGEOMultaOLegado

def usoFondosPatrimonialesValidoArt17 (destinadoExclusivamenteMisionIGM : Bool) : Bool :=
  destinadoExclusivamenteMisionIGM

def importacionIGMExentaArt18 (esEquipoOInsumoNecesarioIGM : Bool) : Bool :=
  esEquipoOInsumoNecesarioIGM

-- Art. 19 a Art. 24
def autorizacionTerceroCartografiaArt19
    (s : SolicitanteCartografiaArt19) (cumpleReglamento : Bool) (solvenciaEconomica : Bool) : Bool :=
  cumpleReglamento &&
  match s with
  | .ingenieroGeografoNacional | .personaJuridicaConIngenieroGeografo => true
  | .extranjeroConDictamenCCFFAA => solvenciaEconomica
  | .otroSinCalificacion => false

def autorizacionImportacionCamarasRadarArt20
    (autorizacionMinDefensa opinionFavorableIGM : Bool) : Bool :=
  autorizacionMinDefensa && opinionFavorableIGM

def usaCartografiaBasicaIGMArt21 (cartografiaBasicaIGM : Bool) : Bool :=
  cartografiaBasicaIGM

def publicacionConDocumentosIGMValidaArt22
    (autorizacionIGM pagoDerechosAutorReglamento : Bool) : Bool :=
  autorizacionIGM && pagoDerechosAutorReglamento

def trabajoTerceroFiscalizadoIGMArt23 (autorizadoArt19 supervisadoYAprobadoIGM : Bool) : Bool :=
  autorizadoArt19 && supervisadoYAprobadoIGM

def entregaInsumosTecnicosAlIGMArt24
    (entregoNegativosOCopiaAerofotogrametricaYDatos : Bool) : Bool :=
  entregoNegativosOCopiaAerofotogrametricaYDatos

-- Art. 25 a Art. 31: sanciones, apelación y acción popular
def procedeIncautacionPublicacionArt25 (circulaSinAprobacionLegal : Bool) : Bool :=
  circulaSinAprobacionLegal

def multaMinSucresArt26 : Nat := 10000
def multaMaxSucresArt26 : Nat := 200000

def multaPublicacionEnRangoArt26 (decomisoAplicado : Bool) (multaSucres : Nat) : Bool :=
  decomisoAplicado &&
  decide (multaSucres ≥ multaMinSucresArt26 && multaSucres ≤ multaMaxSucresArt26)

def plazoApelacionDiasArt27 : Dias := ⟨15⟩

def apelacionSancionEnPlazoArt27 (denunciaPresentada : Bool) (diasDesdeNotificacion : Dias) : Bool :=
  denunciaPresentada && decide (diasDesdeNotificacion.valor ≤ plazoApelacionDiasArt27.valor)

def cobroYEjecucionMultaArt28 (tituloCreditoMinFinanzas concursoFuerzaPublica : Bool) : Bool :=
  tituloCreditoMinFinanzas && concursoFuerzaPublica

def sancionIncumplimientoArt19y20Art29
    (decomisoCamaras : Bool) (multaSucres : Nat) : Bool :=
  decomisoCamaras &&
  decide (multaSucres ≥ multaMinSucresArt26 && multaSucres ≤ multaMaxSucresArt26)

def prisionMinDiasArt30 : Dias := ⟨30⟩
def prisionMaxDiasArt30 : Dias := ⟨365⟩
def multaHitoMinSucresArt30 : Nat := 10
def multaHitoMaxSucresArt30 : Nat := 50000
def pctDenuncianteBpsArt30 : PuntosBase := ⟨2500⟩

def prisionHitoEnRangoDiasArt30 (diasPrision : Dias) : Bool :=
  decide (diasPrision.valor ≥ prisionMinDiasArt30.valor &&
          diasPrision.valor ≤ prisionMaxDiasArt30.valor)

def multaHitoEnRangoSucresArt30 (multaSucres : Nat) (pagaRestauracion : Bool) : Bool :=
  pagaRestauracion &&
  decide (multaSucres ≥ multaHitoMinSucresArt30 && multaSucres ≤ multaHitoMaxSucresArt30)

def premioDenuncianteHitoArt30 (multaImpuestaSucres : Nat) : Nat :=
  aplicarPuntosBase multaImpuestaSucres pctDenuncianteBpsArt30

def competenciaJuezPenalArt31 (juezPenalJurisdiccionCompetente : Bool) : Bool :=
  juezPenalJurisdiccionCompetente

-- Art. 32 a Art. 36
def administracionPlanetarioIGMArt32 (gestionCulturalAstronomiaIGM : Bool) : Bool :=
  gestionCulturalAstronomiaIGM

def plazoReglamentoDiasArt33 : Dias := ⟨60⟩

def reglamentoEnPlazoArt33 (diasElaboracion : Dias) (aprobadoAcuerdoMinDefensa : Bool) : Bool :=
  aprobadoAcuerdoMinDefensa && decide (diasElaboracion.valor ≤ plazoReglamentoDiasArt33.valor)

def autorizadoPersonalIAGSArt34 (convenioVigenteEcuadorEEUU : Bool) : Bool :=
  convenioVigenteEcuadorEEUU

def decretoDerogadoArt35 (esDecreto1581Co27o59oNormaOpuesta : Bool) : Bool :=
  esDecreto1581Co27o59oNormaOpuesta

def fechaExpedicionCartografiaArt36 : FechaCalendario := ⟨1978, 7, 17⟩

def leyVigenteDesdeExpedicionArt36 (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaExpedicionCartografiaArt36 fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 36/36
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Naturaleza jurídica del IGM como entidad de derecho público subordinada a la Comandancia General del Ejército y rectoría cartográfica nacional."
    , funcionesAsociadas := ["naturalezaYMisionIGMArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_derrotable
    , resumen := "Competencia oficial del IGM para mapas y levantamientos nacionales y exención del requisito de licitación."
    , funcionesAsociadas := ["exentoLicitacionCartografiaIGMArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del Ministerio de Defensa Nacional sobre proforma presupuestaria del IGM y órgano de apelación sancionatoria."
    , funcionesAsociadas := ["competenciaMinisterioDefensaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Atribución del Comando Conjunto de las FF.AA. en medidas de seguridad cartográfica y calificación de personal extranjero."
    , funcionesAsociadas := ["calificacionSeguridadCCFFAAArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Trazado de límites internacionales en cartas por Relaciones Exteriores en coordinación con el IGM."
    , funcionesAsociadas := ["trazadoLimitesInternacionalesArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Estudio y aprobación previa por Relaciones Exteriores e IGM de publicaciones con límites internacionales y textos escolares."
    , funcionesAsociadas := ["aprobacionPublicacionLimitesArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Exigencia de Convenios Especiales con intervención de RR.EE. y Defensa Nacional para trabajos conjuntos fronterizos."
    , funcionesAsociadas := ["convenioEspecialFronteraArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Competencia del Ministerio de Gobierno en delimitación jurisdiccional político-administrativa interna."
    , funcionesAsociadas := ["delimitacionPoliticoAdminArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Aprobación de textos de enseñanzas geográficas por el Ministerio de Educación Pública."
    , funcionesAsociadas := ["aprobacionTextoEducativoGeograficoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de la Comandancia General del Ejército sobre planes, contratos y convenios internacionales del IGM."
    , funcionesAsociadas := ["atribucionComandanciaEjercitoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Estructura orgánica del IGM: Dirección, Subdirección, Divisiones y Departamentos reglamentarios."
    , funcionesAsociadas := ["esDependenciaIGMArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Funciones de representación legal, contratación y potestad sancionadora del Director del IGM."
    , funcionesAsociadas := ["atribucionDirectorIGMArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Libre acceso de personal del levantamiento cartográfico a propiedades públicas y privadas previa credencial del IGM."
    , funcionesAsociadas := ["accesoPropiedadConCredencialArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Declaratoria de utilidad pública de marcas, hitos y señales construidos por el IGM y colaboradores."
    , funcionesAsociadas := ["esObraUtilidadPublicaArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Obligación de aviso previo y autorización del IGM para obras que afecten estabilidad de marcas o hitos."
    , funcionesAsociadas := ["obraCercaHitoAutorizadaArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Fuentes integrantes del patrimonio y recursos del IGM."
    , funcionesAsociadas := ["integraPatrimonioIGMArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Destinación exclusiva de los fondos patrimoniales del IGM a su misión legal."
    , funcionesAsociadas := ["usoFondosPatrimonialesValidoArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Exoneración arancelaria, portuaria y tributaria para importación de equipos e insumos del IGM."
    , funcionesAsociadas := ["importacionIGMExentaArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Requisitos de titulación en Ingeniería Geográfica, solvencia y dictamen CC.FF.AA. para autorización de trabajos por terceros."
    , funcionesAsociadas := ["autorizacionTerceroCartografiaArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Autorización del Ministerio de Defensa Nacional previa opinión favorable del IGM para importar cámaras aerofotogramétricas y radar."
    , funcionesAsociadas := ["autorizacionImportacionCamarasRadarArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Obligación de utilizar cartografía básica del IGM para elaborar cartas especiales o temáticas."
    , funcionesAsociadas := ["usaCartografiaBasicaIGMArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Autorización previa del IGM y pago de derechos de autor para publicaciones que utilicen sus documentos."
    , funcionesAsociadas := ["publicacionConDocumentosIGMValidaArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Supervisión, fiscalización y aprobación obligatoria del IGM sobre trabajos autorizados a terceros."
    , funcionesAsociadas := ["trabajoTerceroFiscalizadoIGMArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Deber de entrega al IGM de negativos fotográficos, copias aerofotogramétricas y datos técnicos al concluir los trabajos."
    , funcionesAsociadas := ["entregaInsumosTecnicosAlIGMArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Incautación de publicaciones geográficas o cartográficas que circulen sin aprobación legal."
    , funcionesAsociadas := ["procedeIncautacionPublicacionArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Sanción de decomiso y multa de 10.000 a 200.000 sucres para publicaciones irregulares."
    , funcionesAsociadas := ["multaPublicacionEnRangoArt26", "multaMinSucresArt26", "multaMaxSucresArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Acción popular de denuncia, potestad sancionadora del Director del IGM y apelación ante Ministro de Defensa en 15 días."
    , funcionesAsociadas := ["apelacionSancionEnPlazoArt27", "plazoApelacionDiasArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Emisión de títulos de crédito por Ministerio de Finanzas y ejecución sancionatoria con Fuerza Pública."
    , funcionesAsociadas := ["cobroYEjecucionMultaArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Decomiso de cámaras fotográficas y multa de 10.000 a 200.000 sucres por incumplimiento de los Arts. 19 y 20."
    , funcionesAsociadas := ["sancionIncumplimientoArt19y20Art29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Acción popular por alteración/destrucción de hitos: 30 días a 1 año de prisión o multa de 10 a 50.000 sucres más restauración, con 25 % al denunciante."
    , funcionesAsociadas := ["prisionHitoEnRangoDiasArt30", "multaHitoEnRangoSucresArt30", "premioDenuncianteHitoArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Competencia jurisdiccional de juezas y jueces penales para infracciones del Art. 30."
    , funcionesAsociadas := ["competenciaJuezPenalArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Encargo de organización, operación y administración del Planetario Universal al IGM."
    , funcionesAsociadas := ["administracionPlanetarioIGMArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Término de 60 días para elaboración del Reglamento de Aplicación por el IGM y aprobación por Ministro de Defensa."
    , funcionesAsociadas := ["reglamentoEnPlazoArt33", "plazoReglamentoDiasArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_derrotable
    , resumen := "Autorización transitoria al personal del Servicio Geodésico Interamericano (IAGS) mientras subsista convenio bilateral."
    , funcionesAsociadas := ["autorizadoPersonalIAGSArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Derogatoria expresa de Decretos 1581-C, 27 y 59 y demás disposiciones contrarias."
    , funcionesAsociadas := ["decretoDerogadoArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia desde la fecha de su expedición (17-07-1978) sin perjuicio de publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeExpedicionArt36", "fechaExpedicionCartografiaArt36"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_art15_obra_que_afecta_hito_requiere_autorizacion :
    ∀ (aviso : Bool),
      obraCercaHitoAutorizadaArt15 true aviso false = false := by
  intro aviso
  unfold obraCercaHitoAutorizadaArt15
  simp

theorem thm_art26_multa_fuera_10k_200k_invalida :
    ∀ (dec : Bool) (m : Nat),
      (m < 10000 ∨ m > 200000) →
      multaPublicacionEnRangoArt26 dec m = false := by
  intro dec m hm
  unfold multaPublicacionEnRangoArt26 multaMinSucresArt26 multaMaxSucresArt26
  cases dec with
  | false => rfl
  | true =>
    simp only [Bool.true_and, decide_eq_false_iff_not, Bool.and_eq_true, decide_eq_true_eq]
    omega

theorem thm_art30_premio_denunciante_es_cuarta_parte :
    ∀ (m : Nat),
      premioDenuncianteHitoArt30 m = m * 2500 / 10000 := by
  intro m
  unfold premioDenuncianteHitoArt30 pctDenuncianteBpsArt30 aplicarPuntosBase
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1 - 18
    naturalezaYMisionIGMArt1 true true true = true ∧
    exentoLicitacionCartografiaIGMArt2 true = true ∧
    competenciaMinisterioDefensaArt3 true true true = true ∧
    calificacionSeguridadCCFFAAArt4 true true = true ∧
    trazadoLimitesInternacionalesArt5 true true = true ∧
    aprobacionPublicacionLimitesArt6 true true true true = true ∧
    convenioEspecialFronteraArt7 true true = true ∧
    delimitacionPoliticoAdminArt8 true = true ∧
    aprobacionTextoEducativoGeograficoArt9 true = true ∧
    atribucionComandanciaEjercitoArt10 true = true ∧
    esDependenciaIGMArt11 .direccion = true ∧
    atribucionDirectorIGMArt12 true true = true ∧
    accesoPropiedadConCredencialArt13 true = true ∧
    esObraUtilidadPublicaArt14 true = true ∧
    obraCercaHitoAutorizadaArt15 true true true = true ∧
    integraPatrimonioIGMArt16 true = true ∧
    usoFondosPatrimonialesValidoArt17 true = true ∧
    importacionIGMExentaArt18 true = true ∧
    -- Art. 19 - 25
    autorizacionTerceroCartografiaArt19 .extranjeroConDictamenCCFFAA true true = true ∧
    autorizacionTerceroCartografiaArt19 .otroSinCalificacion true true = false ∧
    autorizacionImportacionCamarasRadarArt20 true true = true ∧
    usaCartografiaBasicaIGMArt21 true = true ∧
    publicacionConDocumentosIGMValidaArt22 true true = true ∧
    trabajoTerceroFiscalizadoIGMArt23 true true = true ∧
    entregaInsumosTecnicosAlIGMArt24 true = true ∧
    procedeIncautacionPublicacionArt25 true = true := by
  decide

example :
    -- Art. 26 y 29 fronteras 9999/10000/10001 y 199999/200000/200001
    multaPublicacionEnRangoArt26 true 9999 = false ∧
    multaPublicacionEnRangoArt26 true 10000 = true ∧
    multaPublicacionEnRangoArt26 true 10001 = true ∧
    multaPublicacionEnRangoArt26 true 199999 = true ∧
    multaPublicacionEnRangoArt26 true 200000 = true ∧
    multaPublicacionEnRangoArt26 true 200001 = false ∧
    sancionIncumplimientoArt19y20Art29 true 10000 = true ∧
    sancionIncumplimientoArt19y20Art29 true 200000 = true ∧
    -- Art. 27 frontera 14/15/16 días y Art. 28
    apelacionSancionEnPlazoArt27 true ⟨14⟩ = true ∧
    apelacionSancionEnPlazoArt27 true ⟨15⟩ = true ∧
    apelacionSancionEnPlazoArt27 true ⟨16⟩ = false ∧
    cobroYEjecucionMultaArt28 true true = true ∧
    -- Art. 30 fronteras: prisión 29/30/31 y 364/365/366; multa 9/10/11 y 49999/50000/50001; 2500 bps
    prisionHitoEnRangoDiasArt30 ⟨29⟩ = false ∧
    prisionHitoEnRangoDiasArt30 ⟨30⟩ = true ∧
    prisionHitoEnRangoDiasArt30 ⟨31⟩ = true ∧
    prisionHitoEnRangoDiasArt30 ⟨364⟩ = true ∧
    prisionHitoEnRangoDiasArt30 ⟨365⟩ = true ∧
    prisionHitoEnRangoDiasArt30 ⟨366⟩ = false ∧
    multaHitoEnRangoSucresArt30 9 true = false ∧
    multaHitoEnRangoSucresArt30 10 true = true ∧
    multaHitoEnRangoSucresArt30 11 true = true ∧
    multaHitoEnRangoSucresArt30 49999 true = true ∧
    multaHitoEnRangoSucresArt30 50000 true = true ∧
    multaHitoEnRangoSucresArt30 50001 true = false ∧
    premioDenuncianteHitoArt30 10000 = 2500 ∧
    -- Art. 31 - 36 (frontera 59/60/61 días; fecha expedición 1978-07-17)
    competenciaJuezPenalArt31 true = true ∧
    administracionPlanetarioIGMArt32 true = true ∧
    reglamentoEnPlazoArt33 ⟨59⟩ true = true ∧
    reglamentoEnPlazoArt33 ⟨60⟩ true = true ∧
    reglamentoEnPlazoArt33 ⟨61⟩ true = false ∧
    autorizadoPersonalIAGSArt34 true = true ∧
    decretoDerogadoArt35 true = true ∧
    leyVigenteDesdeExpedicionArt36 ⟨1978, 7, 17⟩ = true ∧
    leyVigenteDesdeExpedicionArt36 ⟨1978, 7, 16⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CartografiaNacional
