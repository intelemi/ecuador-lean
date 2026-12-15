import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_DefensaYDesarrolloDeLaEconomia

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para la Defensa y Desarrollo de la Economía Familiar**
(R.O. 222, Suplemento, 04-01-2023; 34/34 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cobertura exacta del 100 % de las 34 unidades (`art-1` a `art-27`,
  `disposicion-reformatoria-primera` a `cuarta`, `disposicion-transitoria-primera` a `segunda`,
  `disposicion-final-unica`).
-/

namespace LeyesEc.Fase7B.NivelB.LO_DefensaYDesarrolloDeLaEconomia

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (34/34 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-la-defensa-y-desarrollo-de-la-economia-familiar"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 34
  , fechaVigenciaDesde := 20230104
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
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-cuarta"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive SujetoBeneficiario where
  | agricultorFamiliar
  | comunaComunidadPuebloNacionalidad
  | otroSujeto
  deriving DecidableEq, Repr, BEq

inductive ActividadProductiva where
  | agricola
  | pecuaria
  | forestal
  | acuicola
  | pesca
  | caza
  | artesanal
  | turistica
  | cultural
  | ecoProductiva
  | otraActividad
  deriving DecidableEq, Repr, BEq

inductive EntePublicoCompetente where
  | enteRectorAgricultura
  | enteRectorProduccionComercioPesca
  | juntaPoliticaRegulacionFinanciera
  | asambleaNacional
  | presidenteRepublica
  | gad
  | otraInstitucion
  deriving DecidableEq, Repr, BEq

inductive TipoSemillaArt5 where
  | originaria
  | certificadaAltoRendimiento
  | transgenica
  | otraSemilla
  deriving DecidableEq, Repr, BEq

inductive ModalidadRegistroURENEF where
  | individual
  | asociativa
  | familiar
  deriving DecidableEq, Repr, BEq

inductive TituloTenenciaArt11 where
  | escrituraPublicaPropiedad
  | contratoArriendo
  | posesionSinTitulo
  | otroTitulo
  deriving DecidableEq, Repr, BEq

structure SolicitudRegistroFamiliaArt11 where
  tieneCedula : Bool
  esRepresentanteHogar : Bool
  tenencia : TituloTenenciaArt11
  actividad : ActividadProductiva
  produccionAutoconsumoDiversificadaAgroecologica : Bool
  deriving DecidableEq, Repr, BEq

structure EvaluacionFactoresArt15 where
  autoconsumoMarginalSubsistencia : Bool
  nivelesYDestinoProduccion : Bool
  zonaProduccion : Bool
  ingresosNetosYExtraPrediales : Bool
  nivelCapitalizacion : Bool
  manoDeObraFamiliarYComplementaria : Bool
  deriving DecidableEq, Repr, BEq

inductive TipoBeneficiarioCreditoArt19 where
  | pequenoProductorAgricola
  | pequenoProductorPecuario
  | artesano
  | otroSolicitante
  deriving DecidableEq, Repr, BEq

structure ProgramaIncentivoArt19 where
  disenadoPorMAG : Bool
  esServicioAmbientalOAgroecologicoOProductivoOCredito : Bool
  respetaFinanciamientoPublico : Bool
  respetaSostenibilidadFiscal : Bool
  deriving DecidableEq, Repr, BEq

inductive DestinoCompraDirectaArt21 where
  | hospital
  | escuela
  | comedorComunitario
  | sistemaPenitenciario
  | fuerzasArmadas
  | otraInstitucionPublica
  | entidadPrivada
  deriving DecidableEq, Repr, BEq

inductive TipoProductorReformaLORSA where
  | pequenoProductorAgricola
  | pequenoGanadero
  | otroProductor
  deriving DecidableEq, Repr, BEq

inductive InsumoEstatalLORSA where
  | semillasCertificadasYPlantulas
  | materialMejoramientoGeneticoBovinoYPecuario
  | otroInsumo
  deriving DecidableEq, Repr, BEq

inductive TipoBancaDR3 where
  | bancaPublica
  | bancaPrivada
  deriving DecidableEq, Repr, BEq

structure CasoDelitoComercioJustoDR4 where
  actuaDeManeraHabitual : Bool
  practicasDolosasContraComercioJusto : Bool
  perjudicaPequenoProductor : Bool
  producto : ActividadProductiva
  esProductoPerecible : Bool
  tienePrecioSustentacionAprobado : Bool
  desvalorizaTrabajoYAprovechaVulnerabilidad : Bool
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt5Definiciones : FormalisationBoundary :=
  { unidadId := "art-5"
  , conceptoIndeterminado :=
      "Uso principal de fuerza de trabajo familiar y prohibición de uso indiscriminado de fertilizantes"
  , motivoAbstencion :=
      "La ley no fija un umbral porcentual de horas/jornales familiares ni dosis máximas numéricas de fertilizantes, remitiendo a la ley de la materia."
  , autoridadInterprete :=
      "Ente rector de agricultura (URENEF) y autoridad agraria competente conforme a la ley de la materia"
  }

def fronteraArt11Agroecologia : FormalisationBoundary :=
  { unidadId := "art-11"
  , conceptoIndeterminado :=
      "Producción de autoconsumo originada preferentemente en actividades diversificadas y con base agroecológica"
  , motivoAbstencion :=
      "Los términos 'preferentemente', 'en forma diversificada' y 'con base agroecológica' carecen de métrica numérica legal en el artículo y dependen de calificación técnica en reglamento."
  , autoridadInterprete :=
      "Ente rector de agricultura a través de la URENEF y el Reglamento de la Ley"
  }

def fronteraArt15PonderacionFactores : FormalisationBoundary :=
  { unidadId := "art-15"
  , conceptoIndeterminado :=
      "Ponderación de los seis factores socioeconómicos y productivos para determinar a los productores de la economía familiar campesina"
  , motivoAbstencion :=
      "La norma enumera seis factores obligatorios sin asignar pesos ni umbrales monetarios de ingresos netos, capitalización o superficie."
  , autoridadInterprete :=
      "Ente rector de agricultura mediante normativa secundaria y registro URENEF"
  }

def fronteraArt19TasasPreferenciales : FormalisationBoundary :=
  { unidadId := "art-19"
  , conceptoIndeterminado :=
      "Nivel numérico de tasas de interés preferenciales, segmentos crediticios y reglas de sostenibilidad fiscal"
  , motivoAbstencion :=
      "La ley delega la fijación de segmentos y tasas preferenciales a la Junta de Política y Regulación Financiera acorde al código monetario y financiero."
  , autoridadInterprete :=
      "Junta de Política y Regulación Financiera y ente rector de las finanzas públicas"
  }

def fronteraArt21PorcentajeComprasPublicas : FormalisationBoundary :=
  { unidadId := "art-21"
  , conceptoIndeterminado :=
      "Porcentaje de adquisición en compras públicas y condiciones equitativas uniformes"
  , motivoAbstencion :=
      "El literal e) exige garantizar 'un porcentaje de la producción a precios de mercado' sin fijar una cuota porcentual numérica en el texto legal."
  , autoridadInterprete :=
      "Ente rector de agricultura, SERCOP y entes contratantes mediante convenios y reglamento"
  }

def fronteraArt27EstandaresTecnicos : FormalisationBoundary :=
  { unidadId := "art-27"
  , conceptoIndeterminado :=
      "Adecuación de frecuencias, costos de transporte y mejor servicio TIC disponible en cada territorio"
  , motivoAbstencion :=
      "Estándares técnicos territoriales y tarifarios sujetos a planificación sectorial en cada zona."
  , autoridadInterprete :=
      "Autoridad de aplicación en coordinación con entes rectores de energía, transporte y telecomunicaciones"
  }

def fronteraDR3TasasYPlazosJPRF : FormalisationBoundary :=
  { unidadId := "disposicion-reformatoria-tercera"
  , conceptoIndeterminado :=
      "Plazo mínimo de 'largo plazo' y cuantía de tasas de interés preferenciales para productores artesanales"
  , motivoAbstencion :=
      "La disposición reformatoria delega expresamente la fijación de tasas preferenciales para líneas artesanales a la Junta de Política y Regulación Financiera."
  , autoridadInterprete :=
      "Junta de Política y Regulación Financiera"
  }

def fronteraDR4HabitualidadYVulnerabilidad : FormalisationBoundary :=
  { unidadId := "disposicion-reformatoria-cuarta"
  , conceptoIndeterminado :=
      "Conducta 'de manera habitual', 'prácticas dolosas' y aprovechamiento de 'vulnerabilidad económica'"
  , motivoAbstencion :=
      "Elementos normativos y subjetivos del tipo penal que exigen valoración probatoria y subsunción judicial caso por caso."
  , autoridadInterprete :=
      "Juez penal competente conforme al Código Orgánico Integral Penal"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 3: Ámbito de aplicación
def sujetoCubiertoArt3 (s : SujetoBeneficiario) : Bool :=
  match s with
  | .agricultorFamiliar => true
  | .comunaComunidadPuebloNacionalidad => true
  | .otroSujeto => false

def actividadCubiertaArt3 (a : ActividadProductiva) : Bool :=
  match a with
  | .agricola => true
  | .pecuaria => true
  | .forestal => true
  | .acuicola => true
  | _ => false

def aplicaLeyArt3 (s : SujetoBeneficiario) (a : ActividadProductiva) : Bool :=
  sujetoCubiertoArt3 s && actividadCubiertaArt3 a

-- Art. 5: Definiciones y prohibición de semillas transgénicas
def usoSemillaPermitidoArt5 (s : TipoSemillaArt5) : Bool :=
  match s with
  | .transgenica => false
  | _ => true

def esEconomiaFamiliarCampesinaArt5
    (actividadRural usoPrincipalTrabajoFamiliar finAlimentarioYCadena : Bool) : Bool :=
  actividadRural && usoPrincipalTrabajoFamiliar && finAlimentarioYCadena

def actividadDesarrolloRuralArt5 (a : ActividadProductiva) : Bool :=
  match a with
  | .agricola => true
  | .pecuaria => true
  | .forestal => true
  | .acuicola => true
  | .artesanal => true
  | .turistica => true
  | .cultural => true
  | .ecoProductiva => true
  | _ => false

-- Art. 6: Sistema de Defensa, Restauración y Promoción de la Economía Familiar Campesina
def directorSistemaArt6 : EntePublicoCompetente := .enteRectorAgricultura

def dirigeSistemaArt6 (e : EntePublicoCompetente) : Bool :=
  decide (e == directorSistemaArt6)

-- Art. 7: Conformación del Sistema (17 numerales, 21 integrantes, elección 13..17)
def numInstitucionesSistemaArt7 : Nat := 17

def cuposPorNumeralArt7 (numeral : Nat) : Nat :=
  if numeral == 0 || numeral > numInstitucionesSistemaArt7 then 0
  else if numeral == 15 || numeral == 17 then 3
  else 1

def totalMiembrosSistemaArt7 : Nat :=
  (List.range 18).foldl (fun acc n => acc + cuposPorNumeralArt7 n) 0

def esConformacionCompletaSistemaArt7 (integrantesPresentes : Nat) : Bool :=
  decide (integrantesPresentes == totalMiembrosSistemaArt7)

def esElectoPorConsejoCiudadanoArt7 (numeral : Nat) : Bool :=
  decide (numeral ≥ 13 && numeral ≤ numInstitucionesSistemaArt7)

-- Art. 8: Unidad Coordinadora
def gestorUnidadCoordinadoraArt8 : EntePublicoCompetente := .enteRectorAgricultura

def unidadCoordinaPlanesArt8 (e : EntePublicoCompetente) (articulaConSistema : Bool) : Bool :=
  decide (e == gestorUnidadCoordinadoraArt8) && articulaConSistema

-- Art. 9: Emisión de criterios técnicos por la Unidad Coordinadora
def responsableUnidadCoordinadoraArt9 : EntePublicoCompetente := .enteRectorAgricultura

def procedeCriterioTecnicoArt9
    (e : EntePublicoCompetente) (sobreNormativaOProyectos coordinaConMinisterios : Bool) : Bool :=
  decide (e == responsableUnidadCoordinadoraArt9) && sobreNormativaOProyectos && coordinaConMinisterios

-- Art. 10: URENEF, prohibición de nueva institución y modalidades de registro
def prohibidaNuevaInstitucionArt10 (creaNuevaDependenciaNivelGobierno : Bool) : Bool :=
  !creaNuevaDependenciaNivelGobierno

def puedeOperarRegistroArt10
    (s : SujetoBeneficiario) (_m : ModalidadRegistroURENEF) (creaNuevaDependenciaNivelGobierno : Bool) : Bool :=
  sujetoCubiertoArt3 s && prohibidaNuevaInstitucionArt10 creaNuevaDependenciaNivelGobierno

def emiteCertificadoURENEFArt10 (registroAprobado : Bool) : Bool :=
  registroAprobado

-- Art. 11: Requisitos para registro de familias productoras
def cumpleTenenciaArt11 (t : TituloTenenciaArt11) : Bool :=
  match t with
  | .escrituraPublicaPropiedad => true
  | .contratoArriendo => true
  | .posesionSinTitulo => false
  | .otroTitulo => false

def actividadAutoconsumoArt11 (a : ActividadProductiva) : Bool :=
  match a with
  | .agricola => true
  | .pecuaria => true
  | .forestal => true
  | .pesca => true
  | .caza => true
  | _ => false

def cumpleRequisitosRegistroArt11 (s : SolicitudRegistroFamiliaArt11) : Bool :=
  s.tieneCedula &&
  s.esRepresentanteHogar &&
  cumpleTenenciaArt11 s.tenencia &&
  actividadAutoconsumoArt11 s.actividad &&
  s.produccionAutoconsumoDiversificadaAgroecologica

-- Art. 13: Transversalización de género y prioridad para mujeres rurales
def esBeneficiariaPrioritariaArt13 (esMujer residaEnZonaRural : Bool) : Bool :=
  esMujer && residaEnZonaRural

-- Art. 14: Difusión e informe semestral a la Asamblea Nacional
def periodicidadInformeMesesArt14 : Meses := ⟨6⟩

def destinatarioInformeArt14 : EntePublicoCompetente := .asambleaNacional

def informeDifusionEnPlazoArt14
    (destinatario : EntePublicoCompetente) (mesesTranscurridos : Meses) : Bool :=
  decide (destinatario == destinatarioInformeArt14) &&
  decide (mesesTranscurridos.valor ≤ periodicidadInformeMesesArt14.valor)

-- Art. 15: Inclusión de EFC y consideración de los 6 factores
def politicaIncluyeEFCArt15 (favoreceAgroProduccionIndustrializacionComercio contemplaEFC : Bool) : Bool :=
  !favoreceAgroProduccionIndustrializacionComercio || contemplaEFC

def consideraTodosFactoresArt15 (f : EvaluacionFactoresArt15) : Bool :=
  f.autoconsumoMarginalSubsistencia &&
  f.nivelesYDestinoProduccion &&
  f.zonaProduccion &&
  f.ingresosNetosYExtraPrediales &&
  f.nivelCapitalizacion &&
  f.manoDeObraFamiliarYComplementaria

-- Art. 18: Prioridad en acceso y titularidad de tierra
def tienePrioridadAccesoTierraArt18 (esBeneficiarioLey esComunidadCampesina : Bool) : Bool :=
  esBeneficiarioLey && esComunidadCampesina

-- Art. 19: Incentivos, créditos preferenciales JPRF y sostenibilidad fiscal
def elegibleCreditoPreferencialArt19 (t : TipoBeneficiarioCreditoArt19) (fijadaPorJPRF : Bool) : Bool :=
  fijadaPorJPRF &&
  match t with
  | .pequenoProductorAgricola => true
  | .pequenoProductorPecuario => true
  | .artesano => true
  | .otroSolicitante => false

def incentivoValidoArt19 (p : ProgramaIncentivoArt19) : Bool :=
  p.disenadoPorMAG &&
  p.esServicioAmbientalOAgroecologicoOProductivoOCredito &&
  p.respetaFinanciamientoPublico &&
  p.respetaSostenibilidadFiscal

-- Art. 21: Comercialización, contratos uniformes y compras públicas directas
def procedeContratacionDirectaArt21 (destino : DestinoCompraDirectaArt21) (suscribeConvenioGestion : Bool) : Bool :=
  suscribeConvenioGestion &&
  match destino with
  | .entidadPrivada => false
  | _ => true

def contratoComercializacionCumpleArt21
    (condicionesUniformes pagaPrecioSustentacion : Bool) : Bool :=
  condicionesUniformes && pagaPrecioSustentacion

-- Art. 27: Infraestructura energética, transporte y TIC
def planTerritorialServiciosCumpleArt27
    (sinDeficitEnergetico priorizaTransportePublicoOCooperativo sinAislamientoTIC : Bool) : Bool :=
  sinDeficitEnergetico && priorizaTransportePublicoOCooperativo && sinAislamientoTIC

-- Disposición Reformatoria Primera: Art. 3 lit. g) LORSA
def insumoCorrespondienteDR1 (p : TipoProductorReformaLORSA) : Option InsumoEstatalLORSA :=
  match p with
  | .pequenoProductorAgricola => some .semillasCertificadasYPlantulas
  | .pequenoGanadero => some .materialMejoramientoGeneticoBovinoYPecuario
  | .otroProductor => none

def cumpleEntregaPoliticaPermanenteDR1
    (p : TipoProductorReformaLORSA) (i : InsumoEstatalLORSA) : Bool :=
  match insumoCorrespondienteDR1 p with
  | some esperado => decide (i == esperado)
  | none => false

-- Disposición Reformatoria Segunda: Art. 9 LORSA
def beneficiarioExtensionDR2 (esPequenoProductor esMedianoProductor : Bool) : Bool :=
  esPequenoProductor || esMedianoProductor

def apropiacionSaberesPermitidaDR2
    (asociadoBiodiversidadNacional esConocimientoColectivoOAncestral : Bool) : Bool :=
  !(asociadoBiodiversidadNacional && esConocimientoColectivoOAncestral)

-- Disposición Reformatoria Tercera: Art. 17 lit. d) Ley de Defensa del Artesano
def lineaCreditoArtesanalValidaDR3
    (banca : TipoBancaDR3) (esProductorArtesanal largoPlazo tasaFijadaPorJPRF tasaPreferencial : Bool) : Bool :=
  let bancaHabilitada :=
    match banca with
    | .bancaPublica => true
    | .bancaPrivada => true
  bancaHabilitada && esProductorArtesanal && largoPlazo && tasaFijadaPorJPRF && tasaPreferencial

-- Disposición Reformatoria Cuarta: Art. 308 numeral 4 COIP
def productoProtegidoCOIP308_4 (p : ActividadProductiva) : Bool :=
  match p with
  | .agricola => true
  | .acuicola => true
  | .pesca => true
  | .pecuaria => true
  | _ => false

def configuraDelitoCOIP308_4 (c : CasoDelitoComercioJustoDR4) : Bool :=
  c.actuaDeManeraHabitual &&
  c.practicasDolosasContraComercioJusto &&
  c.perjudicaPequenoProductor &&
  productoProtegidoCOIP308_4 c.producto &&
  c.esProductoPerecible &&
  !c.tienePrecioSustentacionAprobado &&
  c.desvalorizaTrabajoYAprovechaVulnerabilidad

def penaMinimaAniosDR4 : Anios := ⟨1⟩
def penaMaximaAniosDR4 : Anios := ⟨3⟩

def penaDentroRangoCOIP308_4 (pena : Anios) : Bool :=
  decide (pena.valor ≥ penaMinimaAniosDR4.valor && pena.valor ≤ penaMaximaAniosDR4.valor)

-- Disposición Transitoria Primera: Reglamento en 180 días
def terminoReglamentoDT1 : Dias := ⟨180⟩

def reglamentoEnTerminoDT1 (emitidoPorPresidente : Bool) (diasTranscurridos : Dias) : Bool :=
  emitidoPorPresidente && decide (diasTranscurridos.valor ≤ terminoReglamentoDT1.valor)

-- Disposición Transitoria Segunda: Socialización y registro en 180 días
def terminoSocializacionRegistroDT2 : Dias := ⟨180⟩

def socializacionYRegistroEnTerminoDT2
    (socializadoYRegistradoComoAFC : Bool) (diasTranscurridos : Dias) : Bool :=
  socializadoYRegistradoComoAFC &&
  decide (diasTranscurridos.valor ≤ terminoSocializacionRegistroDT2.valor)

-- Disposición Final Única: Vigencia desde publicación en Registro Oficial
def fechaPublicacionRO : FechaCalendario := ⟨2023, 1, 4⟩

def leyVigenteEnFechaDFU (publicadaEnRO : Bool) (fechaActual : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacionRO fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 34/34
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: garantizar el desarrollo de la economía familiar campesina para la soberanía alimentaria."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Finalidades programáticas (literales a–n) de preservación de biodiversidad, enfoque territorial, género, asociatividad y zonas de frontera."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Ámbito subjetivo (agricultores familiares y comunas/comunidades/pueblos/nacionalidades) y material (agrícola, pecuaria, forestal, acuícola)."
    , funcionesAsociadas := ["sujetoCubiertoArt3", "actividadCubiertaArt3", "aplicaLeyArt3"] }
  , { unidadId := "art-4"
    , categoria := .no_operativa
    , resumen := "Principios rectores de la economía familiar campesina (literales a–g)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-5"
    , categoria := .regla_mixta
    , resumen := "Definiciones legales de economía familiar campesina y desarrollo rural, garantía de semillas originarias, prohibición de semillas transgénicas y estándar abierto sobre fertilizantes."
    , funcionesAsociadas := ["usoSemillaPermitidoArt5", "esEconomiaFamiliarCampesinaArt5", "actividadDesarrolloRuralArt5", "fronteraArt5Definiciones"] }
  , { unidadId := "art-6"
    , categoria := .definicion
    , resumen := "Creación del Sistema de Defensa, Restauración y Promoción de la Economía Familiar Campesina y asignación de su dirección al ente rector de agricultura."
    , funcionesAsociadas := ["directorSistemaArt6", "dirigeSistemaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Conformación institucional del Sistema en 17 numerales (21 integrantes totales) y regla de elección vía consejos ciudadanos sectoriales para los numerales 13 a 17."
    , funcionesAsociadas := ["numInstitucionesSistemaArt7", "cuposPorNumeralArt7", "totalMiembrosSistemaArt7", "esConformacionCompletaSistemaArt7", "esElectoPorConsejoCiudadanoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Creación de la Unidad Coordinadora a cargo del ente rector de agricultura en articulación con el Sistema."
    , funcionesAsociadas := ["gestorUnidadCoordinadoraArt8", "unidadCoordinaPlanesArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Competencia de la Unidad Coordinadora para emitir criterios técnicos en normativa y proyectos conjuntos con ministerios."
    , funcionesAsociadas := ["responsableUnidadCoordinadoraArt9", "procedeCriterioTecnicoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "URENEF como instrumento técnico único, prohibición absoluta de crear otra dependencia en niveles de gobierno y derecho de registro individual/asociativo/familiar."
    , funcionesAsociadas := ["prohibidaNuevaInstitucionArt10", "puedeOperarRegistroArt10", "emiteCertificadoURENEFArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_mixta
    , resumen := "Cuatro requisitos copulativos para registro de familias productoras (cédula, representante, escritura o arriendo, y autoconsumo preferente diversificado/agroecológico)."
    , funcionesAsociadas := ["cumpleTenenciaArt11", "actividadAutoconsumoArt11", "cumpleRequisitosRegistroArt11", "fronteraArt11Agroecologia"] }
  , { unidadId := "art-12"
    , categoria := .no_operativa
    , resumen := "Mandato general al ente rector de agricultura para promover condiciones de desarrollo rural integral y sustentable."
    , funcionesAsociadas := [] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Prioridad obligatoria de mujeres residentes de zonas rurales como beneficiarias de programas de inversión, capacitación y beneficios."
    , funcionesAsociadas := ["esBeneficiariaPrioritariaArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Deber de difusión del ente rector de agricultura y presentación de informe semestral (cada 6 meses) ante la Asamblea Nacional."
    , funcionesAsociadas := ["periodicidadInformeMesesArt14", "destinatarioInformeArt14", "informeDifusionEnPlazoArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_mixta
    , resumen := "Inclusión obligatoria de la economía familiar campesina en políticas agropecuarias y determinación ministerial según seis factores sin ponderación numérica legal."
    , funcionesAsociadas := ["politicaIncluyeEFCArt15", "consideraTodosFactoresArt15", "fronteraArt15PonderacionFactores"] }
  , { unidadId := "art-16"
    , categoria := .no_operativa
    , resumen := "Mandato programático de programas de apertura de mercados, estabilización de precios y ferias nacionales e internacionales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-17"
    , categoria := .no_operativa
    , resumen := "Mandato programático de promoción del asociativismo, cooperativismo y reducción de intermediación."
    , funcionesAsociadas := [] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Regularización de propiedad rural y prioridad en acceso y titularidad de derechos sobre la tierra para beneficiarios."
    , funcionesAsociadas := ["tienePrioridadAccesoTierraArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_mixta
    , resumen := "Programas de incentivos, créditos con segmentos y tasas preferenciales fijadas por la JPRF (para agrícolas, pecuarios y artesanos) y regla de sostenibilidad fiscal."
    , funcionesAsociadas := ["elegibleCreditoPreferencialArt19", "incentivoValidoArt19", "fronteraArt19TasasPreferenciales"] }
  , { unidadId := "art-20"
    , categoria := .no_operativa
    , resumen := "Orientación programática de planes y proyectos hacia conservación de suelos, semillas nativas y acompañamiento productivo."
    , funcionesAsociadas := [] }
  , { unidadId := "art-21"
    , categoria := .regla_mixta
    , resumen := "Incentivos de comercialización: contratos uniformes con precios de sustentación, contratación pública directa en entidades estatales y porcentaje no cuantificado de compras públicas."
    , funcionesAsociadas := ["procedeContratacionDirectaArt21", "contratoComercializacionCumpleArt21", "fronteraArt21PorcentajeComprasPublicas"] }
  , { unidadId := "art-22"
    , categoria := .no_operativa
    , resumen := "Mandato programático de investigación y transferencia tecnológica para biodiversidad, agroecología y adaptación climática."
    , funcionesAsociadas := [] }
  , { unidadId := "art-23"
    , categoria := .no_operativa
    , resumen := "Mandato programático de vinculación investigativa entre el ente rector de agricultura y las instituciones académicas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-24"
    , categoria := .no_operativa
    , resumen := "Mandato programático de elaboración de propuestas sobre educación rural junto al ente rector de educación."
    , funcionesAsociadas := [] }
  , { unidadId := "art-25"
    , categoria := .no_operativa
    , resumen := "Mandato programático de incentivo a la educación alimentaria nutricional con educación y salud pública."
    , funcionesAsociadas := [] }
  , { unidadId := "art-26"
    , categoria := .no_operativa
    , resumen := "Mandato programático de coordinación interinstitucional para mejorar la infraestructura rural con obras públicas y GADs."
    , funcionesAsociadas := [] }
  , { unidadId := "art-27"
    , categoria := .regla_mixta
    , resumen := "Obligación territorial de cobertura sin déficit energético, prioridad de transporte público/cooperativo y plan permanente de TIC sin aislamiento."
    , funcionesAsociadas := ["planTerritorialServiciosCumpleArt27", "fronteraArt27EstandaresTecnicos"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 3 LORSA (lit. g): política estatal permanente de semillas certificadas y plántulas para pequeños agricultores y material genético bovino y pecuario para pequeños ganaderos."
    , funcionesAsociadas := ["insumoCorrespondienteDR1", "cumpleEntregaPoliticaPermanenteDR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Sustitución Art. 9 LORSA: investigación y extensión para pequeños y medianos productores y prohibición absoluta de apropiación de saberes ancestrales y conocimiento colectivo asociado a la biodiversidad."
    , funcionesAsociadas := ["beneficiarioExtensionDR2", "apropiacionSaberesPermitidaDR2"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_mixta
    , resumen := "Sustitución Art. 17 lit. d) Ley de Defensa del Artesano: préstamos a largo plazo con tasas preferenciales en banca pública y privada fijadas por la JPRF."
    , funcionesAsociadas := ["lineaCreditoArtesanalValidaDR3", "fronteraDR3TasasYPlazosJPRF"] }
  , { unidadId := "disposicion-reformatoria-cuarta"
    , categoria := .regla_mixta
    , resumen := "Incorporación Art. 308 numeral 4 COIP: tipo penal por prácticas dolosas habituales contra el comercio justo en productos perecibles sin precios de sustentación aprobados, con pena de 1 a 3 años."
    , funcionesAsociadas := ["productoProtegidoCOIP308_4", "configuraDelitoCOIP308_4", "penaDentroRangoCOIP308_4", "fronteraDR4HabitualidadYVulnerabilidad"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Término de 180 días para que el Presidente de la República expida el Reglamento de la Ley."
    , funcionesAsociadas := ["terminoReglamentoDT1", "reglamentoEnTerminoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Término de 180 días para la socialización y registro de beneficiarios como agricultores familiares campesinos."
    , funcionesAsociadas := ["terminoSocializacionRegistroDT2", "socializacionYRegistroEnTerminoDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la Ley a partir de su publicación en el Registro Oficial (R.O. 222, Suplemento, 04-01-2023)."
    , funcionesAsociadas := ["fechaPublicacionRO", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_semillas_transgenicas_prohibidas_art5 :
    ∀ (s : TipoSemillaArt5),
      usoSemillaPermitidoArt5 s = false ↔ s = .transgenica := by
  intro s
  cases s <;> simp [usoSemillaPermitidoArt5]

theorem thm_cupos_sistema_art7_acotados :
    ∀ (n : Nat),
      1 ≤ n → n ≤ numInstitucionesSistemaArt7 →
      1 ≤ cuposPorNumeralArt7 n ∧ cuposPorNumeralArt7 n ≤ 3 := by
  intro n h1 h2
  unfold cuposPorNumeralArt7 numInstitucionesSistemaArt7 at *
  split <;> simp_all <;> try omega
  split <;> omega

theorem thm_registro_ur_prohibe_nueva_institucion_art10 :
    ∀ (s : SujetoBeneficiario) (m : ModalidadRegistroURENEF) (crea : Bool),
      puedeOperarRegistroArt10 s m crea = true →
      crea = false ∧ sujetoCubiertoArt3 s = true := by
  intro s m crea h
  unfold puedeOperarRegistroArt10 prohibidaNuevaInstitucionArt10 at h
  cases crea <;> simp at h ⊢
  exact h

theorem thm_posesion_sin_titulo_excluye_registro_art11 :
    ∀ (s : SolicitudRegistroFamiliaArt11),
      s.tenencia = .posesionSinTitulo →
      cumpleRequisitosRegistroArt11 s = false := by
  intro s h
  unfold cumpleRequisitosRegistroArt11 cumpleTenenciaArt11
  simp [h]

theorem thm_brecha_ambito_art3_vs_registro_art11 :
    ∀ (act : ActividadProductiva),
      (act = .pesca ∨ act = .caza) →
      actividadAutoconsumoArt11 act = true ∧ actividadCubiertaArt3 act = false := by
  intro act h
  rcases h with rfl | rfl <;> decide

theorem thm_factores_art15_todos_obligatorios :
    ∀ (f : EvaluacionFactoresArt15),
      consideraTodosFactoresArt15 f = true →
      f.autoconsumoMarginalSubsistencia = true ∧
      f.nivelesYDestinoProduccion = true ∧
      f.zonaProduccion = true ∧
      f.ingresosNetosYExtraPrediales = true ∧
      f.nivelCapitalizacion = true ∧
      f.manoDeObraFamiliarYComplementaria = true := by
  intro f h
  unfold consideraTodosFactoresArt15 at h
  simp only [Bool.and_eq_true] at h
  exact ⟨h.1.1.1.1.1, h.1.1.1.1.2, h.1.1.1.2, h.1.1.2, h.1.2, h.2⟩

theorem thm_incentivo_art19_requiere_sostenibilidad_fiscal :
    ∀ (p : ProgramaIncentivoArt19),
      incentivoValidoArt19 p = true →
      p.respetaFinanciamientoPublico = true ∧ p.respetaSostenibilidadFiscal = true := by
  intro p h
  unfold incentivoValidoArt19 at h
  simp only [Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

theorem thm_prohibicion_absoluta_apropiacion_saberes_dr2 :
    ∀ (bio col : Bool),
      bio = true → col = true →
      apropiacionSaberesPermitidaDR2 bio col = false := by
  intro bio col hbio hcol
  subst hbio hcol
  rfl

theorem thm_coip_308_4_excluye_con_precio_sustentacion :
    ∀ (c : CasoDelitoComercioJustoDR4),
      c.tienePrecioSustentacionAprobado = true →
      configuraDelitoCOIP308_4 c = false := by
  intro c h
  unfold configuraDelitoCOIP308_4
  simp [h]

theorem thm_brecha_forestal_art3_vs_coip_dr4 :
    ∀ (c : CasoDelitoComercioJustoDR4),
      c.producto = .forestal →
      actividadCubiertaArt3 c.producto = true ∧ configuraDelitoCOIP308_4 c = false := by
  intro c h
  unfold configuraDelitoCOIP308_4 productoProtegidoCOIP308_4 actividadCubiertaArt3
  simp [h]

theorem thm_pena_coip_308_4_acotada :
    ∀ (p : Anios),
      penaDentroRangoCOIP308_4 p = true →
      1 ≤ p.valor ∧ p.valor ≤ 3 := by
  intro p h
  unfold penaDentroRangoCOIP308_4 penaMinimaAniosDR4 penaMaximaAniosDR4 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 3 y Art. 5
    aplicaLeyArt3 .agricultorFamiliar .agricola = true ∧
    aplicaLeyArt3 .agricultorFamiliar .pesca = false ∧
    aplicaLeyArt3 .otroSujeto .agricola = false ∧
    usoSemillaPermitidoArt5 .originaria = true ∧
    usoSemillaPermitidoArt5 .transgenica = false ∧
    esEconomiaFamiliarCampesinaArt5 true true true = true ∧
    actividadDesarrolloRuralArt5 .ecoProductiva = true ∧
    -- Art. 6, Art. 7 (fronteras 0/1, 12/13/14, 14/15/16, 16/17/18, total 21), Art. 8, Art. 9
    dirigeSistemaArt6 .enteRectorAgricultura = true ∧
    cuposPorNumeralArt7 0 = 0 ∧
    cuposPorNumeralArt7 1 = 1 ∧
    cuposPorNumeralArt7 14 = 1 ∧
    cuposPorNumeralArt7 15 = 3 ∧
    cuposPorNumeralArt7 16 = 1 ∧
    cuposPorNumeralArt7 17 = 3 ∧
    cuposPorNumeralArt7 18 = 0 ∧
    esConformacionCompletaSistemaArt7 20 = false ∧
    esConformacionCompletaSistemaArt7 21 = true ∧
    esConformacionCompletaSistemaArt7 22 = false ∧
    esElectoPorConsejoCiudadanoArt7 12 = false ∧
    esElectoPorConsejoCiudadanoArt7 13 = true ∧
    esElectoPorConsejoCiudadanoArt7 14 = true ∧
    esElectoPorConsejoCiudadanoArt7 17 = true ∧
    esElectoPorConsejoCiudadanoArt7 18 = false ∧
    unidadCoordinaPlanesArt8 .enteRectorAgricultura true = true ∧
    procedeCriterioTecnicoArt9 .enteRectorAgricultura true true = true := by
  decide

example :
    -- Art. 10 y Art. 11
    puedeOperarRegistroArt10 .comunaComunidadPuebloNacionalidad .asociativa false = true ∧
    puedeOperarRegistroArt10 .comunaComunidadPuebloNacionalidad .asociativa true = false ∧
    emiteCertificadoURENEFArt10 true = true ∧
    cumpleRequisitosRegistroArt11 ⟨true, true, .contratoArriendo, .pesca, true⟩ = true ∧
    cumpleRequisitosRegistroArt11 ⟨true, true, .posesionSinTitulo, .agricola, true⟩ = false ∧
    -- Art. 13 y Art. 14 (frontera exacta 5/6/7 meses)
    esBeneficiariaPrioritariaArt13 true true = true ∧
    esBeneficiariaPrioritariaArt13 true false = false ∧
    informeDifusionEnPlazoArt14 .asambleaNacional ⟨5⟩ = true ∧
    informeDifusionEnPlazoArt14 .asambleaNacional ⟨6⟩ = true ∧
    informeDifusionEnPlazoArt14 .asambleaNacional ⟨7⟩ = false ∧
    -- Art. 15, Art. 18, Art. 19, Art. 21, Art. 27
    politicaIncluyeEFCArt15 true true = true ∧
    politicaIncluyeEFCArt15 true false = false ∧
    consideraTodosFactoresArt15 ⟨true, true, true, true, true, true⟩ = true ∧
    tienePrioridadAccesoTierraArt18 true true = true ∧
    elegibleCreditoPreferencialArt19 .artesano true = true ∧
    elegibleCreditoPreferencialArt19 .otroSolicitante true = false ∧
    incentivoValidoArt19 ⟨true, true, true, true⟩ = true ∧
    procedeContratacionDirectaArt21 .hospital true = true ∧
    procedeContratacionDirectaArt21 .entidadPrivada true = false ∧
    contratoComercializacionCumpleArt21 true true = true ∧
    planTerritorialServiciosCumpleArt27 true true true = true := by
  decide

example :
    -- Disposiciones Reformatorias 1, 2, 3, 4 (pena 0/1/2/3/4 años)
    cumpleEntregaPoliticaPermanenteDR1 .pequenoProductorAgricola .semillasCertificadasYPlantulas = true ∧
    cumpleEntregaPoliticaPermanenteDR1 .pequenoGanadero .materialMejoramientoGeneticoBovinoYPecuario = true ∧
    cumpleEntregaPoliticaPermanenteDR1 .otroProductor .semillasCertificadasYPlantulas = false ∧
    beneficiarioExtensionDR2 false true = true ∧
    apropiacionSaberesPermitidaDR2 true true = false ∧
    lineaCreditoArtesanalValidaDR3 .bancaPrivada true true true true = true ∧
    configuraDelitoCOIP308_4 ⟨true, true, true, .pesca, true, false, true⟩ = true ∧
    configuraDelitoCOIP308_4 ⟨true, true, true, .pesca, true, true, true⟩ = false ∧
    penaDentroRangoCOIP308_4 ⟨0⟩ = false ∧
    penaDentroRangoCOIP308_4 ⟨1⟩ = true ∧
    penaDentroRangoCOIP308_4 ⟨2⟩ = true ∧
    penaDentroRangoCOIP308_4 ⟨3⟩ = true ∧
    penaDentroRangoCOIP308_4 ⟨4⟩ = false ∧
    -- Disposiciones Transitorias 1 y 2 (fronteras exactas 179/180/181 días) y Final Única
    reglamentoEnTerminoDT1 true ⟨179⟩ = true ∧
    reglamentoEnTerminoDT1 true ⟨180⟩ = true ∧
    reglamentoEnTerminoDT1 true ⟨181⟩ = false ∧
    socializacionYRegistroEnTerminoDT2 true ⟨179⟩ = true ∧
    socializacionYRegistroEnTerminoDT2 true ⟨180⟩ = true ∧
    socializacionYRegistroEnTerminoDT2 true ⟨181⟩ = false ∧
    leyVigenteEnFechaDFU true ⟨2023, 1, 3⟩ = false ∧
    leyVigenteEnFechaDFU true ⟨2023, 1, 4⟩ = true ∧
    leyVigenteEnFechaDFU true ⟨2023, 1, 5⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_DefensaYDesarrolloDeLaEconomia
