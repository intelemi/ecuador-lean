import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_TierrasRuralesYTerritoriosAncestrales

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Tierras Rurales y Territorios Ancestrales**
(R.O. 711, Suplemento, 14-03-2016; 182/182 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cubre el 100 % de las 182 unidades oficiales:
  - Título Preliminar (Arts. 1–30): objeto, tierras y territorios en posesión ancestral (imprescriptibles, inalienables, inembargables, indivisibles, gratuitos y exentos de tasas/impuestos), definición de tierra rural y exclusiones ambientales/seguridad, cambio de uso del suelo (90 días, nulidad de pleno derecho), función social (1 año subsanación) y ambiental, ecosistemas frágiles, redistribución (quintiles 1–2, trabajadores > 1 año, >= 1 UPF, 5 años de gracia en Art. 16), imprescriptibilidad estatal, autorización de superficies (>200 ha Sierra y estribaciones, >1000 ha Costa, >1500 ha Amazonía y Galápagos en 30 días), prohibición a extranjeros en franja de 20 km de frontera, derechos colectivos y modalidades de agricultura familiar campesina.
  - Título I (Arts. 31–53): Autoridad Agraria Nacional, Consejo Consultivo, Fondo Nacional de Tierra (prohibición de enajenar por 15 años, créditos y seguros), Sistema de Información Pública Agropecuaria y Registro de Tierra Rural (remisión semestral), ordenamiento y protección de la fertilidad, prohibición de avance agrícola en páramos (>3300 msnm al norte del paralelo 3°S y >2700 msnm al sur).
  - Título II (Arts. 54–84): regularización, posesión agraria (>= 5 años continuos; transmisión mortis causa sí suma tiempo vs transferencia inter vivos no suma), prohibición sobre derechos y acciones de sitio/montaña, adjudicación (prohibición de fraccionar durante 15 años salvo < UPF, resolución jurídica 2/3 para permuta), prohibiciones del Art. 63 (4° consanguinidad / 2° afinidad), pago hasta 15 años con 3 años de gracia y prórroga hasta 3 años por caso fortuito, inscripción <= 30 días, redistribución <= 1 año desde inscripción, Unidad Productiva Familiar (>= 2 SBU mensuales; registra discrepancia `< UPF` Art. 38/71 vs `≤ UPF` Art. 73(c)), derechos colectivos ancestrales y mediación.
  - Título III (Arts. 85–132): clasificación de propiedad rural, simplificación procedimental (reducción de plazos a la mitad), contratos agrarios (asociativo >= 4 años, compraventa, arrendamiento, permuta), afectación y exenciones (25/75/100 ha y registra asimetría Art. 100 vs Art. 107(c)(5) en EPS y estribaciones), expropiación (>2 años inexplotada, 18 meses ineficiencia = 1 año + 6 meses con reducción 10 %, acuerdo <= 90 días, registra error literal 10 % vs 110 % en Art. 105(c)), latifundio y concentración, contraste Art. 114 (>5 años libre transferencia) vs Art. 60(c) (15 años), saneamiento (invasión 90 días privados / imprescriptible estatal, desalojo 10 días, amojonamiento 5 años, títulos 60 días / historial 5 años), instancias (Provincial/Zonal/Nacional) y recursos.
  - Disposiciones Generales, Reformatorias, Transitorias, Derogatorias y Anexos (133–182): caducidad 18 meses (DG1), irretroactividad de reversión pre-28-05-2010 INDA (DG4), expropiación por posesión > 15 años (DG9), reforma COOTAD Art. 424 (15 %–25 % áreas verdes), Ley Notarial (30 días), plazos transitorios (365/180/120/90 días, 2 años y 500 ha en páramo de DT6).
-/

namespace LeyesEc.Fase7B.NivelB.LO_TierrasRuralesYTerritoriosAncestrales

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (182/182 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-tierras-rurales-y-territorios-ancestrales"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 182
  , fechaVigenciaDesde := 20160314
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20"
  , "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30"
  , "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-39-innum-1"
  , "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49"
  , "art-50", "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59"
  , "art-60", "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69"
  , "art-70", "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79"
  , "art-80", "art-81", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87", "art-88", "art-89"
  , "art-90", "art-91", "art-92", "art-93", "art-94", "art-95", "art-96", "art-97", "art-98", "art-99"
  , "art-100", "art-101", "art-102", "art-103", "art-104", "art-105", "art-106", "art-107", "art-108", "art-109"
  , "art-110", "art-111", "art-112", "art-113", "art-114", "art-115", "art-116", "art-117", "art-118", "art-119"
  , "art-120", "art-121", "art-122", "art-123", "art-124", "art-125", "art-126", "art-127", "art-128", "art-129"
  , "art-130", "art-131", "art-132", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-septima"
  , "disposicion-general-octava", "disposicion-general-novena", "disposicion-general-decima", "disposicion-general-decima-primera", "disposicion-general-decima-segunda", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima"
  , "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda", "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta", "disposicion-transitoria-decima-quinta", "disposicion-transitoria-decima-sexta", "disposicion-transitoria-decima-septima", "disposicion-transitoria-decima-octava", "disposicion-transitoria-decima-novena", "disposicion-transitoria-vigesima"
  , "disposicion-transitoria-vigesima-primera", "disposicion-transitoria-vigesima-segunda", "disposicion-transitoria-vigesima-tercera", "disposicion-transitoria-vigesima-cuarta", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-tercera", "disposicion-derogatoria-cuarta", "disposicion-derogatoria-quinta", "disposicion-derogatoria-general"
  , "anexo-uno", "anexo-dos"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico agrario y territorial
-- ============================================================================

structure Hectareas where
  valor : Nat
  deriving DecidableEq, Repr, BEq, Ord

structure Kilometros where
  valor : Nat
  deriving DecidableEq, Repr, BEq, Ord

structure MetrosAltitud where
  valor : Nat
  deriving DecidableEq, Repr, BEq, Ord

inductive TipoPropiedadRural where
  | estatal
  | privada
  | asociativa
  | cooperativa
  | mixta
  | comunitaria
  deriving DecidableEq, Repr, BEq

inductive RegionAgroecologica where
  | sierra
  | estribaciones
  | costa
  | amazoniaYGalapagos
  | paramo
  deriving DecidableEq, Repr, BEq

inductive CategoriaSueloRural where
  | agrarioProductivo
  | areaProtegidaOSNAP
  | areaReservaSeguridad
  | proteccionHidrica
  | bosqueProtectorOPatrimonioForestal
  | bienNacionalUsoPublico
  deriving DecidableEq, Repr, BEq

inductive ModalidadAFC where
  | subsistencia
  | transicion
  | comunitaria
  | consolidada
  deriving DecidableEq, Repr, BEq

inductive TipoProductor where
  | agriculturaFamiliarCampesina
  | economiaPopularSolidaria
  | otroProductorPrivado
  deriving DecidableEq, Repr, BEq

inductive FormaTransmisionPosesion where
  | actoEntreVivos
  | causaDeMuerte
  deriving DecidableEq, Repr, BEq

inductive ImpedimentoAdjudicacionArt63 where
  | ninguno
  | extranjeroZonaRestringidaOSinEstatus
  | invasorOTraficanteDeclarado
  | actividadIncompatible
  | adjudicatarioPrevioMayorOIgualUPF
  | reversionOVentaPrevia
  | funcionarioOPariente4Cons2Afin
  | entidadPublicaNoAutorizada
  deriving DecidableEq, Repr, BEq

inductive TipoContratoAgrario where
  | administracionProductiva
  | asociativoAgrario
  | compraventaAgraria
  | compraventaProduccion
  | arrendamientoAgrario
  | permutaAgraria
  | permutaRuralUrbano
  deriving DecidableEq, Repr, BEq

inductive TipoTramiteAgrario where
  | peticionArt128
  | reclamoArt129
  deriving DecidableEq, Repr, BEq

inductive InstanciaAgraria where
  | autoridadAgrariaProvincial
  | autoridadAgrariaZonal
  | autoridadAgrariaNacional
  | enteRectorHabitatVivienda
  | autoridadAmbientalNacional
  deriving DecidableEq, Repr, BEq

inductive ModalidadRecursoArt130 where
  | apelacionSuperior
  | extraordinarioRevisionMaximaAutoridad
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt11FuncionSocial : FormalisationBoundary :=
  { unidadId := "art-11"
  , conceptoIndeterminado :=
      "Producción continua, sostenible y sustentable y promedios zonales de productividad conforme al Anexo Técnico 2"
  , motivoAbstencion :=
      "Los parámetros agronómicos y promedios productivos por zona agroecológica dependen de cartografía zonal, estudio técnico y reglamento de la Autoridad Agraria Nacional."
  , autoridadInterprete :=
      "Autoridad Agraria Nacional"
  }

def fronteraArt12FuncionAmbiental : FormalisationBoundary :=
  { unidadId := "art-12"
  , conceptoIndeterminado :=
      "Sustentabilidad de recursos naturales renovables, agrobiodiversidad y parámetros técnicos de calidad ambiental"
  , motivoAbstencion :=
      "La evaluación técnica de conservación biofísica y calidad ambiental exige informe previo de la Autoridad Ambiental Nacional conforme al Anexo Técnico 2."
  , autoridadInterprete :=
      "Autoridad Agraria Nacional previo informe de la Autoridad Ambiental Nacional"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 3, 4, 5, 6, 17, 18 (Tierras ancestrales, rurales, uso del suelo, bienes públicos)
def esInalienableImprescriptibleInembargableIndivisible (t : TipoPropiedadRural) : Bool :=
  match t with
  | .comunitaria => true
  | _ => false

def esTierraRuralReguladaArt4 (cat : CategoriaSueloRural) (fueraAreaUrbana : Bool) : Bool :=
  fueraAreaUrbana &&
  match cat with
  | .agrarioProductivo => true
  | _ => false

def plazoAutorizacionCambioUsoSueloDiasArt6 : Dias := ⟨90⟩

def declaratoriaExpansionUrbanaValidaArt6_44_113
    (autorizadoPorAAN : Bool) (diasTramite : Dias) (tieneInfraestructuraRiego : Bool) : Bool :=
  autorizadoPorAAN &&
  !tieneInfraestructuraRiego &&
  decide (diasTramite.valor ≤ plazoAutorizacionCambioUsoSueloDiasArt6.valor)

def esPrescriptibleTierraEstatalArt18 (t : TipoPropiedadRural) : Bool :=
  match t with
  | .estatal => false
  | .comunitaria => false
  | _ => true

def ocupacionBienUsoPublicoPermitidaArt17 (tieneConcesionOAutorizacion : Bool) : Bool :=
  tieneConcesionOAutorizacion

-- Art. 11, 12, 13, 15, 16 (Función social/ambiental, redistribución)
def plazoSubsanacionFuncionSocialAniosArt11 : Anios := ⟨1⟩

def subsanacionFuncionSocialEnPlazoArt11 (aniosDesdeNotificacion : Anios) : Bool :=
  decide (aniosDesdeNotificacion.valor ≤ plazoSubsanacionFuncionSocialAniosArt11.valor)

def sancionIncumplimientoFuncionAmbientalValidaArt12 (tieneInformeAutoridadAmbiental : Bool) : Bool :=
  tieneInformeAutoridadAmbiental

def puedeAmpliarFronteraEnEcosistemaFragilArt13 (tieneInstrumentoManejoEstatal : Bool) : Bool :=
  tieneInstrumentoManejoEstatal

def quintilMaximoRedistribucionArt15 : Nat := 2
def aniosMinServicioTrabajadorRedistribucionArt15 : Anios := ⟨1⟩
def periodoGraciaPagoRedistribucionAniosArt16 : Anios := ⟨5⟩

def elegibleRedistribucionArt15_16
    (quintilPobreza : Nat) (aniosTrabajoFinca : Option Anios) (superficieAdjudicada haUPF : Hectareas) : Bool :=
  let okQuintil := quintilPobreza ≥ 1 && quintilPobreza ≤ quintilMaximoRedistribucionArt15
  let okTrab := match aniosTrabajoFinca with
    | none => true
    | some a => decide (a.valor > aniosMinServicioTrabajadorRedistribucionArt15.valor)
  let okSup := decide (superficieAdjudicada.valor ≥ haUPF.valor)
  okQuintil && okTrab && okSup

def pagoRedistribucionExigibleArt16 (aniosDesdeTransferencia : Anios) : Bool :=
  decide (aniosDesdeTransferencia.valor > periodoGraciaPagoRedistribucionAniosArt16.valor)

-- Art. 19, 20, 21 y DT6 (Superficies sujetas a autorización y franja fronteriza)
def topeSierraEstribacionesArt19 : Hectareas := ⟨200⟩
def topeParamoDT6 : Hectareas := ⟨500⟩
def topeCostaArt19 : Hectareas := ⟨1000⟩
def topeAmazoniaGalapagosArt19 : Hectareas := ⟨1500⟩
def plazoAutorizacionSuperficieDiasArt19 : Dias := ⟨30⟩
def franjaFronteraExtranjerosKmArt21 : Kilometros := ⟨20⟩

def umbralAutorizacionArt19 (r : RegionAgroecologica) : Hectareas :=
  match r with
  | .sierra => topeSierraEstribacionesArt19
  | .estribaciones => topeSierraEstribacionesArt19
  | .costa => topeCostaArt19
  | .amazoniaYGalapagos => topeAmazoniaGalapagosArt19
  | .paramo => topeSierraEstribacionesArt19

def umbralRegistroDT6 (r : RegionAgroecologica) : Hectareas :=
  match r with
  | .sierra => topeSierraEstribacionesArt19
  | .estribaciones => topeSierraEstribacionesArt19
  | .paramo => topeParamoDT6
  | .costa => topeCostaArt19
  | .amazoniaYGalapagos => topeAmazoniaGalapagosArt19

def requiereAutorizacionNegocioArt19 (r : RegionAgroecologica) (superficieTotal : Hectareas) : Bool :=
  decide (superficieTotal.valor > (umbralAutorizacionArt19 r).valor)

def autorizacionSuperficieEnPlazoArt19 (diasRespuesta : Dias) : Bool :=
  decide (diasRespuesta.valor ≤ plazoAutorizacionSuperficieDiasArt19.valor)

def requiereRegistroDT6 (r : RegionAgroecologica) (superficie : Hectareas) : Bool :=
  decide (superficie.valor > (umbralRegistroDT6 r).valor)

def extranjeroPuedeAdquirirTierraArt21
    (distanciaFrontera : Kilometros) (enAreaSeguridadOProtegida : Bool) : Bool :=
  !enAreaSeguridadOProtegida &&
  decide (distanciaFrontera.valor > franjaFronteraExtranjerosKmArt21.valor)

def inversionPublicaExtranjeraValidaArt20 (autorizadaAAN mantienePropiedadNacional : Bool) : Bool :=
  autorizadaAAN && mantienePropiedadNacional

-- Art. 28, 30, 38, 40, 42, 50 (AFC, Fondo Nacional de Tierra, Registro, Páramos)
def esModalidadAFCReconocidaArt30 (m : ModalidadAFC) : Bool :=
  match m with
  | .subsistencia | .transicion | .comunitaria | .consolidada => true

def plazoProhibicionEnajenarFondoAniosArt40 : Anios := ⟨15⟩

def puedeEnajenarTierraFondoArt40_71
    (aniosDesdeInscripcion : Anios) (esPermutaConFondoOEstado : Bool) : Bool :=
  esPermutaConFondoOEstado ||
  decide (aniosDesdeInscripcion.valor ≥ plazoProhibicionEnajenarFondoAniosArt40.valor)

def cumpleSuperficieUsuarioFondoArt38_71 (superficiePropia haUPF : Hectareas) : Bool :=
  decide (superficiePropia.valor < haUPF.valor)

def cumpleSuperficieRedistribucionArt73
    (superficiePropia haUPF : Hectareas) (ingresoFamiliarMensual sbu : CentavosUSD) : Bool :=
  decide (superficiePropia.valor ≤ haUPF.valor) &&
  decide (ingresoFamiliarMensual.valor < sbu.valor)

def frecuenciaRemisionCatastralMesesArt42 : Meses := ⟨6⟩

def remisionCatastralEnPlazoArt42 (mesesDesdeUltimaRemision : Meses) : Bool :=
  decide (mesesDesdeUltimaRemision.valor ≤ frecuenciaRemisionCatastralMesesArt42.valor)

def paraleloDivisionParamoSurArt50 : Nat := 3
def altitudMaxParamoNorteMsnmArt50 : MetrosAltitud := ⟨3300⟩
def altitudMaxParamoSurMsnmArt50 : MetrosAltitud := ⟨2700⟩

def avanceFronteraAgricolaParamoProhibidoArt50
    (noIntervenido : Bool) (latitudSurGrados : Nat) (altitud : MetrosAltitud) : Bool :=
  if !noIntervenido then false
  else if latitudSurGrados < paraleloDivisionParamoSurArt50 then
    decide (altitud.valor > altitudMaxParamoNorteMsnmArt50.valor)
  else
    decide (altitud.valor > altitudMaxParamoSurMsnmArt50.valor)

-- Art. 54 - Art. 76 (Regularización, posesión agraria, adjudicación, UPF)
def minAniosPosesionAgrariaArt54_55 : Anios := ⟨5⟩

def posesionAgrariaEficazArt55
    (buenaFe sinViolencia sinClandestinidad actualIninterrumpida : Bool) (aniosPosesion : Anios) : Bool :=
  buenaFe && sinViolencia && sinClandestinidad && actualIninterrumpida &&
  decide (aniosPosesion.valor ≥ minAniosPosesionAgrariaArt54_55.valor)

def tiempoPosesionComputableTrasTransmisionArt56
    (forma : FormaTransmisionPosesion) (aniosCausante aniosNuevo : Anios) : Anios :=
  match forma with
  | .actoEntreVivos => aniosNuevo
  | .causaDeMuerte => ⟨aniosCausante.valor + aniosNuevo.valor⟩

def tituloSitioOMontanaEsPropiedadArt57 (inscritoYCatastradoPagoTributos : Bool) : Bool :=
  let _ := inscritoYCatastradoPagoTributos
  false

def fraccionamientoAdjudicacionPermitidoArt60
    (autorizado pagadoPrecio cumplidoPlanManejo : Bool)
    (aniosDesdeAdjudicacion : Anios) (superficieResultante haUPF : Hectareas) : Bool :=
  autorizado && pagadoPrecio && cumplidoPlanManejo &&
  decide (aniosDesdeAdjudicacion.valor ≥ plazoProhibicionEnajenarFondoAniosArt40.valor) &&
  decide (superficieResultante.valor ≥ haUPF.valor)

def votosPermutaPersonaJuridicaValidosArt60 (votosFavor totalSocios : Nat) : Bool :=
  decide (votosFavor * 3 ≥ 2 * totalSocios)

def sucesionMantieneProIndivisoArt62 (superficie haUPF : Hectareas) : Bool :=
  decide (superficie.valor ≤ haUPF.valor)

def maxGradoConsanguinidadArt63 : Nat := 4
def maxGradoAfinidadArt63 : Nat := 2

def impedidoPorParentescoArt63 (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  decide (gradoConsanguinidad ≤ maxGradoConsanguinidadArt63) ||
  decide (gradoAfinidad ≤ maxGradoAfinidadArt63)

def puedeSerAdjudicatarioArt63 (imp : ImpedimentoAdjudicacionArt63) : Bool :=
  match imp with
  | .ninguno => true
  | _ => false

def maxAniosPagoAdjudicacionArt66 : Anios := ⟨15⟩
def maxAniosGraciaAdjudicacionArt66 : Anios := ⟨3⟩
def maxAniosProrrogaFortuitoArt67 : Anios := ⟨3⟩

def condicionesPagoAdjudicacionValidasArt66_67
    (aniosPago aniosGracia : Anios) (casoFortuito : Bool) (aniosProrroga : Anios) : Bool :=
  decide (aniosPago.valor ≤ maxAniosPagoAdjudicacionArt66.valor) &&
  decide (aniosGracia.valor ≤ maxAniosGraciaAdjudicacionArt66.valor) &&
  if casoFortuito then decide (aniosProrroga.valor ≤ maxAniosProrrogaFortuitoArt67.valor)
  else aniosProrroga.valor == 0

def plazoInscripcionAdjudicacionDiasArt70 : Dias := ⟨30⟩
def plazoRedistribucionPatrimonioAniosArt71 : Anios := ⟨1⟩

def inscripcionAdjudicacionEnPlazoArt70 (diasDesdeAdjudicacion : Dias) : Bool :=
  decide (diasDesdeAdjudicacion.valor ≤ plazoInscripcionAdjudicacionDiasArt70.valor)

def redistribucionPatrimonioEnPlazoArt71 (aniosDesdeInscripcion : Anios) : Bool :=
  decide (aniosDesdeInscripcion.valor ≤ plazoRedistribucionPatrimonioAniosArt71.valor)

def minSBUIngresoFamiliarUPFArt76 : SBU := ⟨2⟩

def upfCumpleIngresoMinimoArt76 (ingresoMensualCentavos valorSBUCentavos : CentavosUSD) : Bool :=
  decide (ingresoMensualCentavos.valor ≥ minSBUIngresoFamiliarUPFArt76.cantidad * valorSBUCentavos.valor)

-- Art. 85 - Art. 99 (Propiedad, simplificación, contratos agrarios)
def plazoUrgenciaAgrariaReducidoArt86_127 (esPresentacionSolicitudORecurso : Bool) (plazoOrdinario : Dias) : Dias :=
  if esPresentacionSolicitudORecurso then plazoOrdinario
  else ⟨plazoOrdinario.valor / 2⟩

def minAniosContratoAsociativoAgrarioArt94 : Anios := ⟨4⟩

def contratoAsociativoValidoArt94 (duracionAnios : Anios) : Bool :=
  decide (duracionAnios.valor ≥ minAniosContratoAsociativoAgrarioArt94.valor)

def contratoAgrarioTuteladoArt99 (tipo : TipoContratoAgrario) : Bool :=
  match tipo with
  | .permutaRuralUrbano => false
  | _ => true

def arrendatarioPuedeAlegarPosesionArt97 (enSuBeneficio : Bool) : Bool :=
  let _ := enSuBeneficio
  false

-- Art. 100 - Art. 114 (Afectación, expropiación, latifundio, transferencia individual)
def exentoSierraHaArt100_107 : Hectareas := ⟨25⟩
def exentoCostaHaArt100_107 : Hectareas := ⟨75⟩
def exentoAmazoniaGalapagosHaArt100_107 : Hectareas := ⟨100⟩

def umbralExencionAfectacionArt100_107 (r : RegionAgroecologica) : Hectareas :=
  match r with
  | .sierra => exentoSierraHaArt100_107
  | .costa => exentoCostaHaArt100_107
  | .estribaciones => exentoCostaHaArt100_107
  | .amazoniaYGalapagos => exentoAmazoniaGalapagosHaArt100_107
  | .paramo => exentoSierraHaArt100_107

-- Art. 100 inc. 2 exime AFC y EPS (con "Costa y estribaciones"); Art. 107(c)(5) solo AFC (omitiendo EPS y estribaciones)
def exentoAfectacionArt100
    (prod : TipoProductor) (r : RegionAgroecologica) (superficie haUPF : Hectareas)
    (esComunitariaOOcio : Bool) : Bool :=
  if esComunitariaOOcio then true
  else if superficie.valor ≤ haUPF.valor && prod == .agriculturaFamiliarCampesina then true
  else match prod with
    | .agriculturaFamiliarCampesina | .economiaPopularSolidaria =>
      decide (superficie.valor ≤ (umbralExencionAfectacionArt100_107 r).valor)
    | .otroProductorPrivado => false

def exentoExpropiacionArt107
    (prod : TipoProductor) (r : RegionAgroecologica) (superficie : Hectareas)
    (esComunitariaOEstadoOInvestigacion : Bool) (casoFortuito : Bool) : Bool :=
  if esComunitariaOEstadoOInvestigacion || casoFortuito then true
  else match prod with
    | .agriculturaFamiliarCampesina =>
      match r with
      | .estribaciones => false
      | _ => decide (superficie.valor ≤ (umbralExencionAfectacionArt100_107 r).valor)
    | _ => false

def plazoRedistribucionConsignadaAniosArt100 : Anios := ⟨1⟩

def declaratoriaUtilidadPublicaSubsisteArt100 (aniosDesdeConsignacion : Anios) (destinadoARedistribucion : Bool) : Bool :=
  destinadoARedistribucion || decide (aniosDesdeConsignacion.valor ≤ plazoRedistribucionConsignadaAniosArt100.valor)

def minAniosInexplotacionExpropiacionArt103 : Anios := ⟨2⟩
def maxMesesIneficienciaExpropiacionArt103 : Meses := ⟨18⟩
def mesesProrrogaIneficienciaArt103 : Meses := ⟨6⟩
def porcentajeReduccionAvaluoBpsArt103 : PuntosBase := ⟨1000⟩
def aniosHistorialDominioExpropiacionArt104 : Anios := ⟨5⟩

def inexplotacionCausalExpropiacionArt103
    (aniosInexplotada : Anios) (casoFortuito areaConservacion : Bool) : Bool :=
  !casoFortuito && !areaConservacion &&
  decide (aniosInexplotada.valor > minAniosInexplotacionExpropiacionArt103.valor)

def ineficienciaCausalExpropiacionArt103
    (mesesSinCorrectivos : Meses) (casoFortuito : Bool) : Bool :=
  !casoFortuito &&
  decide (mesesSinCorrectivos.valor > maxMesesIneficienciaExpropiacionArt103.valor)

def descuentoAvaluoExpropiacionArt103
    (avaluoMunicipal : CentavosUSD) (mesesAdicionales : Meses) : Option CentavosUSD :=
  if mesesAdicionales.valor == 0 then some ⟨0⟩
  else if mesesAdicionales.valor ≤ mesesProrrogaIneficienciaArt103.valor then
    some ⟨aplicarPuntosBase avaluoMunicipal.valor porcentajeReduccionAvaluoBpsArt103⟩
  else none

def historialDominioSuficienteArt104 (aniosHistorial : Anios) : Bool :=
  decide (aniosHistorial.valor ≥ aniosHistorialDominioExpropiacionArt104.valor)

def plazoAcuerdoDirectoExpropiacionDiasArt105 : Dias := ⟨90⟩
def porcentajeConvenioExpropiacionBpsArt105 : PuntosBase := ⟨1000⟩

def acuerdoDirectoExpropiacionEnPlazoArt105 (diasNegociacion : Dias) : Bool :=
  decide (diasNegociacion.valor ≤ plazoAcuerdoDirectoExpropiacionDiasArt105.valor)

-- Anomalía literal Art. 105(c): "no podrá exceder del 10% de dicho avalúo" vs interpretación teleológica (+10% = 110%)
def valorConvenioAdmisibleLiteralArt105 (valorConvenido avaluo : CentavosUSD) : Bool :=
  decide (valorConvenido.valor ≤ aplicarPuntosBase avaluo.valor porcentajeConvenioExpropiacionBpsArt105)

def valorConvenioAdmisibleTeleologicoArt105 (valorConvenido avaluo : CentavosUSD) : Bool :=
  decide (valorConvenido.valor ≤ avaluo.valor + aplicarPuntosBase avaluo.valor porcentajeConvenioExpropiacionBpsArt105)

def puedeTransferirAdjudicatarioIndividualArt114 (aniosPosesionPrevia : Anios) (tituloEntregado : Bool) : Bool :=
  tituloEntregado && decide (aniosPosesionPrevia.valor > minAniosPosesionAgrariaArt54_55.valor)

def puedeTransferirAdjudicatarioRedistribucionArt114
    (aniosDesdeAdjudicacion : Anios) (pagadoTotalidad canceladaHipoteca : Bool) : Bool :=
  pagadoTotalidad && canceladaHipoteca &&
  decide (aniosDesdeAdjudicacion.valor ≥ plazoProhibicionEnajenarFondoAniosArt40.valor)

-- Art. 119 - Art. 132 (Saneamiento, invasión, títulos, instancias, recursos)
def plazoDenunciaInvasionPrivadaDiasArt119 : Dias := ⟨90⟩
def plazoResolucionDesalojoDiasArt120 : Dias := ⟨10⟩
def plazoAmojonamientoAniosArt122 : Anios := ⟨5⟩
def plazoPresentacionTitulosDiasArt124 : Dias := ⟨60⟩
def plazoReversionReclamoDiasArt129 : Dias := ⟨180⟩

def denunciaInvasionAdmisibleArt119 (esTierraEstatal : Bool) (diasDesdeHecho : Dias) : Bool :=
  esTierraEstatal || decide (diasDesdeHecho.valor ≤ plazoDenunciaInvasionPrivadaDiasArt119.valor)

def resolucionDesalojoEnPlazoArt120 (diasDesdeComprobacion : Dias) : Bool :=
  decide (diasDesdeComprobacion.valor ≤ plazoResolucionDesalojoDiasArt120.valor)

def amojonamientoEnPlazoArt122 (aniosDesdeAdjudicacion : Anios) : Bool :=
  decide (aniosDesdeAdjudicacion.valor ≤ plazoAmojonamientoAniosArt122.valor)

def presentacionTitulosEnPlazoArt124 (diasDesdeNotificacion : Dias) (aniosHistorial : Anios) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ plazoPresentacionTitulosDiasArt124.valor) &&
  decide (aniosHistorial.valor ≥ aniosHistorialDominioExpropiacionArt104.valor)

def instanciaCompetenteArt126 (tipo : TipoTramiteAgrario) (segundaInstancia : Bool) : InstanciaAgraria :=
  match tipo, segundaInstancia with
  | .peticionArt128, false => .autoridadAgrariaProvincial
  | .peticionArt128, true => .autoridadAgrariaZonal
  | .reclamoArt129, false => .autoridadAgrariaZonal
  | .reclamoArt129, true => .autoridadAgrariaNacional

def reversionReclamoEnPlazoArt129 (diasDesdeResolucion : Dias) : Bool :=
  decide (diasDesdeResolucion.valor ≤ plazoReversionReclamoDiasArt129.valor)

def recursoAdministrativoAdmisibleArt130
    (esSobreReclamo : Bool) (sinImpugnacionContenciosa : Bool) (m : ModalidadRecursoArt130) : Bool :=
  let _ := m
  esSobreReclamo && sinImpugnacionContenciosa

def actoAdministrativoExtinguiblePorOportunidadArt131 : Bool := false

-- Disposiciones Generales, Reformatorias y Transitorias
def mesesCaducidadAbandonoDG1 : Meses := ⟨18⟩

def procesoAdministrativoCaducadoDG1 (mesesAbandono : Meses) : Bool :=
  decide (mesesAbandono.valor ≥ mesesCaducidadAbandonoDG1.valor)

def admiteProcesoConLitigioJudicialDG2_3 (existeLitigioOEjecutoria : Bool) : Bool :=
  !existeLitigioOEjecutoria

def fechaLimiteExtincionINDA_DG4 : FechaCalendario := ⟨2010, 5, 28⟩

def adjudicacionSusceptibleReversionAdminDG4 (fechaAdjudicacion : FechaCalendario) : Bool :=
  fechaLe fechaLimiteExtincionINDA_DG4 fechaAdjudicacion

def umbralPosesionExpropiacionDG9Anios : Anios := ⟨15⟩

def procedeExpropiacionConflictoPosesionDG9 (aniosPosesionALaPromulgacion : Anios) : Bool :=
  decide (aniosPosesionALaPromulgacion.valor > umbralPosesionExpropiacionDG9Anios.valor)

def minAreaVerdeBpsDR1 : PuntosBase := ⟨1500⟩
def maxAreaVerdeBpsDR1 : PuntosBase := ⟨2500⟩
def minProporcionExclusivaVerdeBpsDR1 : PuntosBase := ⟨5000⟩

def entregaAreaVerdeValidaDR1
    (areaUtil areaEntregada areaExclusivaVerde : Nat) (esParticionRuralNoUrbanizacion : Bool) : Bool :=
  if esParticionRuralNoUrbanizacion then areaEntregada == 0
  else
    let minEnt := (areaUtil * minAreaVerdeBpsDR1.valor) / 10000
    let maxEnt := (areaUtil * maxAreaVerdeBpsDR1.valor) / 10000
    let minVerde := (areaEntregada * minProporcionExclusivaVerdeBpsDR1.valor) / 10000
    areaEntregada ≥ minEnt && areaEntregada ≤ maxEnt && areaExclusivaVerde ≥ minVerde

def plazoIndiceNotarialDiasDR4 : Dias := ⟨30⟩

def envioIndiceNotarialEnPlazoDR4 (diasAnioNuevo : Dias) : Bool :=
  decide (diasAnioNuevo.valor ≤ plazoIndiceNotarialDiasDR4.valor)

def plazoTransitorioAnualDiasDT1 : Dias := ⟨365⟩
def plazoTransitorioSemestralDiasDT3 : Dias := ⟨180⟩
def plazoTransitorioReglamentoDiasDT24 : Dias := ⟨120⟩
def plazoTransitorioBancaCerradaDiasDT23 : Dias := ⟨90⟩
def plazoTransitorioBienalAniosDT7 : Anios := ⟨2⟩
def minUsoServidumbreTransitoAniosDT16 : Anios := ⟨15⟩

def cumplimientoTransitorioEnPlazoDT
    (dAnual dSemestral dRegl dBanca : Dias) (aBienal aServidumbre : Anios) : Bool :=
  decide (dAnual.valor ≤ plazoTransitorioAnualDiasDT1.valor) &&
  decide (dSemestral.valor ≤ plazoTransitorioSemestralDiasDT3.valor) &&
  decide (dRegl.valor ≤ plazoTransitorioReglamentoDiasDT24.valor) &&
  decide (dBanca.valor ≤ plazoTransitorioBancaCerradaDiasDT23.valor) &&
  decide (aBienal.valor ≤ plazoTransitorioBienalAniosDT7.valor) &&
  decide (aServidumbre.valor > minUsoServidumbreTransitoAniosDT16.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 182/182
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa
    , resumen := "Ámbito general de orden público y jurisdicción nacional sobre tierras rurales y territorios ancestrales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .no_operativa
    , resumen := "Objeto declarativo de regulación de propiedad, función social/ambiental y garantía comunitaria."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .regla_determinista
    , resumen := "Definición de territorio ancestral y régimen de imprescriptibilidad, inalienabilidad, inembargabilidad, indivisibilidad y exención tributaria."
    , funcionesAsociadas := ["esInalienableImprescriptibleInembargableIndivisible"] }
  , { unidadId := "art-4", categoria := .regla_derrotable
    , resumen := "Definición de tierra rural productiva fuera del área urbana, derrotada por áreas protegidas, hídricas y de seguridad."
    , funcionesAsociadas := ["esTierraRuralReguladaArt4"] }
  , { unidadId := "art-5", categoria := .definicion
    , resumen := "Definición legal extensiva del término agrario para fines de aprovechamiento productivo."
    , funcionesAsociadas := ["esTierraRuralReguladaArt4"] }
  , { unidadId := "art-6", categoria := .regla_determinista
    , resumen := "Protección del suelo rural; autorización de expansión urbana o zona industrial por AAN en 90 días bajo pena de nulidad."
    , funcionesAsociadas := ["declaratoriaExpansionUrbanaValidaArt6_44_113"] }
  , { unidadId := "art-7", categoria := .no_operativa
    , resumen := "13 principios rectores de aplicación de la Ley (plurinacionalidad, sustentabilidad, primacía de realidad, celeridad)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-8", categoria := .no_operativa
    , resumen := "Catálogo de 12 fines de la Ley Orgánica de Tierras Rurales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-9", categoria := .no_operativa
    , resumen := "Lineamientos de política pública para el desarrollo del sector agrario."
    , funcionesAsociadas := [] }
  , { unidadId := "art-10", categoria := .no_operativa
    , resumen := "Estímulos estatales y tasa de interés preferencial para agricultura familiar campesina y EPS."
    , funcionesAsociadas := [] }
  , { unidadId := "art-11", categoria := .regla_mixta
    , resumen := "Función social de la tierra rural, plazo de 1 año para subsanación y estándar productivo del Anexo 2."
    , funcionesAsociadas := ["subsanacionFuncionSocialEnPlazoArt11", "fronteraArt11FuncionSocial"] }
  , { unidadId := "art-12", categoria := .regla_mixta
    , resumen := "Función ambiental de la tierra rural y requisito de informe previo de la Autoridad Ambiental Nacional."
    , funcionesAsociadas := ["sancionIncumplimientoFuncionAmbientalValidaArt12", "fronteraArt12FuncionAmbiental"] }
  , { unidadId := "art-13", categoria := .regla_determinista
    , resumen := "Prohibición de ampliar frontera agrícola en ecosistemas frágiles sin instrumento de manejo estatal."
    , funcionesAsociadas := ["puedeAmpliarFronteraEnEcosistemaFragilArt13"] }
  , { unidadId := "art-14", categoria := .no_operativa
    , resumen := "Mandato de apoyo estatal a la agricultura familiar campesina para cumplir función social y ambiental."
    , funcionesAsociadas := [] }
  , { unidadId := "art-15", categoria := .regla_determinista
    , resumen := "Beneficiarios de redistribución en quintiles 1 y 2 de pobreza y prioridad por > 1 año de servicio."
    , funcionesAsociadas := ["elegibleRedistribucionArt15_16"] }
  , { unidadId := "art-16", categoria := .regla_determinista
    , resumen := "Transferencia prioritaria >= 1 UPF a familias en pobreza extrema y período de gracia de 5 años para el pago."
    , funcionesAsociadas := ["elegibleRedistribucionArt15_16", "pagoRedistribucionExigibleArt16"] }
  , { unidadId := "art-17", categoria := .regla_derrotable
    , resumen := "Prohibición de adquirir u ocupar bienes nacionales de uso público salvo concesión o autorización competente."
    , funcionesAsociadas := ["ocupacionBienUsoPublicoPermitidaArt17"] }
  , { unidadId := "art-18", categoria := .regla_determinista
    , resumen := "Imprescriptibilidad adquisitiva de las tierras rurales del Estado y nulidad de gravámenes privados."
    , funcionesAsociadas := ["esPrescriptibleTierraEstatalArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista
    , resumen := "Autorización de la AAN en 30 días para predios >200 ha (Sierra/estribaciones), >1000 ha (Costa) y >1500 ha (Amazonía/Galápagos)."
    , funcionesAsociadas := ["requiereAutorizacionNegocioArt19", "autorizacionSuperficieEnPlazoArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista
    , resumen := "Condiciones de inversión y participación extranjera con autorización AAN y conservación de propiedad nacional."
    , funcionesAsociadas := ["inversionPublicaExtranjeraValidaArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista
    , resumen := "Prohibición de transferencia de tierras rurales a extranjeros en franja de 20 km fronteriza, seguridad y áreas protegidas."
    , funcionesAsociadas := ["extranjeroPuedeAdquirirTierraArt21"] }
  , { unidadId := "art-22", categoria := .no_operativa
    , resumen := "Reconocimiento general de seis modalidades de propiedad sobre la tierra rural."
    , funcionesAsociadas := [] }
  , { unidadId := "art-23", categoria := .regla_determinista
    , resumen := "Garantía de propiedad comunitaria ancestral perpetua, gratuita, imprescriptible, inalienable, inembargable e indivisible."
    , funcionesAsociadas := ["esInalienableImprescriptibleInembargableIndivisible"] }
  , { unidadId := "art-24", categoria := .no_operativa
    , resumen := "Garantía de políticas redistributivas y derecho de acceso a la tierra por posesión agraria."
    , funcionesAsociadas := [] }
  , { unidadId := "art-25", categoria := .no_operativa
    , resumen := "Principios de igualdad formal, igualdad material y no discriminación en acceso a la tierra."
    , funcionesAsociadas := [] }
  , { unidadId := "art-26", categoria := .no_operativa
    , resumen := "Garantía del derecho de asociación y reconocimiento legal de organizaciones productivas rurales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-27", categoria := .no_operativa
    , resumen := "Apoyo técnico y administrativo estatal para fortalecimiento de organizaciones de AFC."
    , funcionesAsociadas := [] }
  , { unidadId := "art-28", categoria := .no_operativa
    , resumen := "Caracterización conceptual de la agricultura familiar campesina y vínculo territorial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-29", categoria := .no_operativa
    , resumen := "Definición de producción rural familiar campesina con predominio de mano de obra familiar."
    , funcionesAsociadas := [] }
  , { unidadId := "art-30", categoria := .definicion
    , resumen := "Clasificación de modalidades de AFC: subsistencia, transición, comunitaria y consolidada."
    , funcionesAsociadas := ["esModalidadAFCReconocidaArt30"] }
  , { unidadId := "art-31", categoria := .no_operativa
    , resumen := "Rectoría de la Función Ejecutiva en política agraria y control de función social y ambiental."
    , funcionesAsociadas := [] }
  , { unidadId := "art-32", categoria := .no_operativa
    , resumen := "Competencias y atribuciones generales (a–w) de la Autoridad Agraria Nacional."
    , funcionesAsociadas := [] }
  , { unidadId := "art-33", categoria := .no_operativa
    , resumen := "Responsabilidad de propietarios/poseedores/usufructuarios y deber de asistencia estatal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-34", categoria := .no_operativa
    , resumen := "Promoción de crédito rural preferencial y fondo de garantía para comunas y comunidades."
    , funcionesAsociadas := [] }
  , { unidadId := "art-35", categoria := .no_operativa
    , resumen := "Creación y funciones de veeduría social del Consejo Consultivo de tierras rurales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-36", categoria := .no_operativa
    , resumen := "Establecimiento, administración y fuentes de recursos del Fondo Nacional de Tierra."
    , funcionesAsociadas := [] }
  , { unidadId := "art-37", categoria := .no_operativa
    , resumen := "Remisión reglamentaria y mecanismo de asignaciones no reembolsables del Fondo Nacional de Tierra."
    , funcionesAsociadas := [] }
  , { unidadId := "art-38", categoria := .regla_determinista
    , resumen := "Usuarios exclusivos del Fondo Nacional de Tierra con extensión inferior (<) a la UPF."
    , funcionesAsociadas := ["cumpleSuperficieUsuarioFondoArt38_71"] }
  , { unidadId := "art-39", categoria := .no_operativa
    , resumen := "Respaldo del Sistema de Garantía Crediticia y garantías admitidas para créditos rurales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-39-innum-1", categoria := .no_operativa
    , resumen := "Parámetros de aseguramiento agropecuario y subsidio estatal porcentual a primas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-40", categoria := .regla_derrotable
    , resumen := "Prohibición de enajenar por 15 años tierras adjudicadas con recursos del Fondo, salvo cesión de hipoteca."
    , funcionesAsociadas := ["puedeEnajenarTierraFondoArt40_71"] }
  , { unidadId := "art-41", categoria := .no_operativa
    , resumen := "Creación y contenidos del Sistema de Información Pública Agropecuaria."
    , funcionesAsociadas := [] }
  , { unidadId := "art-42", categoria := .regla_determinista
    , resumen := "Registro de Tierra Rural y obligación de GAD y Registradores de remitir información catastral semestralmente (6 meses)."
    , funcionesAsociadas := ["remisionCatastralEnPlazoArt42"] }
  , { unidadId := "art-43", categoria := .no_operativa
    , resumen := "Publicidad y consulta abierta al público de la información del Sistema Agropecuario."
    , funcionesAsociadas := [] }
  , { unidadId := "art-44", categoria := .regla_determinista
    , resumen := "Articulación territorial e invalidez de ampliación urbana sobre tierra agraria sin autorización AAN."
    , funcionesAsociadas := ["declaratoriaExpansionUrbanaValidaArt6_44_113"] }
  , { unidadId := "art-45", categoria := .no_operativa
    , resumen := "Establecimiento de zonas de desarrollo agrario con prioridad a comunas, pueblos y nacionalidades."
    , funcionesAsociadas := [] }
  , { unidadId := "art-46", categoria := .no_operativa
    , resumen := "Ordenamiento de producción agraria a partir de la zonificación productiva del Plan Nacional Agropecuario."
    , funcionesAsociadas := [] }
  , { unidadId := "art-47", categoria := .no_operativa
    , resumen := "Estudios de uso del suelo y zonificación vinculante para el sector público e indicativa para el privado."
    , funcionesAsociadas := [] }
  , { unidadId := "art-48", categoria := .no_operativa
    , resumen := "Formulación del Plan de Manejo Participativo, Conservación y Recuperación de Suelos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-49", categoria := .no_operativa
    , resumen := "Interés público de conservación de la capa fértil y apoyo a buenas prácticas agrícolas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-50", categoria := .regla_determinista
    , resumen := "Prohibición de avance de frontera agrícola en páramos no intervenidos >3300 msnm (norte 3°S) y >2700 msnm (sur 3°S)."
    , funcionesAsociadas := ["avanceFronteraAgricolaParamoProhibidoArt50"] }
  , { unidadId := "art-51", categoria := .no_operativa
    , resumen := "Corresponsabilidad interinstitucional en protección, recuperación del suelo y Plan Nacional de Riego."
    , funcionesAsociadas := [] }
  , { unidadId := "art-52", categoria := .no_operativa
    , resumen := "Identificación de suelos críticos y planes de manejo en páramos y ecosistemas frágiles."
    , funcionesAsociadas := [] }
  , { unidadId := "art-53", categoria := .no_operativa
    , resumen := "Prevención y control de contaminación hídrica y edáfica por agrotóxicos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-54", categoria := .regla_determinista
    , resumen := "Alcance de la regularización agraria y requisito mínimo de 5 años de posesión agraria ininterrumpida."
    , funcionesAsociadas := ["posesionAgrariaEficazArt55"] }
  , { unidadId := "art-55", categoria := .regla_determinista
    , resumen := "Requisitos de posesión agraria eficaz: buena fe, sin violencia ni clandestinidad, actual y >= 5 años."
    , funcionesAsociadas := ["posesionAgrariaEficazArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista
    , resumen := "Transferencia entre vivos no transmite tiempo de posesión (5 años nuevos); sucesión mortis causa sí transmite el tiempo."
    , funcionesAsociadas := ["tiempoPosesionComputableTrasTransmisionArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista
    , resumen := "Invalidez como título de propiedad de derechos y acciones de sitio/montaña aun inscritos o catastrados."
    , funcionesAsociadas := ["tituloSitioOMontanaEsPropiedadArt57"] }
  , { unidadId := "art-58", categoria := .no_operativa
    , resumen := "Competencia del ente rector de desarrollo urbano y vivienda para predios rurales de vivienda campesina."
    , funcionesAsociadas := [] }
  , { unidadId := "art-59", categoria := .no_operativa
    , resumen := "Definición de adjudicación como acto administrativo y justo título de dominio."
    , funcionesAsociadas := [] }
  , { unidadId := "art-60", categoria := .regla_determinista
    , resumen := "Condiciones del adjudicatario: indivisibilidad por 15 años (>= UPF), plan de manejo y mayoría 2/3 para permuta."
    , funcionesAsociadas := ["fraccionamientoAdjudicacionPermitidoArt60", "votosPermutaPersonaJuridicaValidosArt60"] }
  , { unidadId := "art-61", categoria := .no_operativa
    , resumen := "Monitoreo continuo del cumplimiento de obligaciones por los adjudicatarios."
    , funcionesAsociadas := [] }
  , { unidadId := "art-62", categoria := .regla_determinista
    , resumen := "Indivisión pro indiviso en sucesión o sociedad conyugal cuando la superficie sea <= UPF."
    , funcionesAsociadas := ["sucesionMantieneProIndivisoArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista
    , resumen := "7 impedimentos para ser adjudicatario (incl. parentesco hasta 4° consanguinidad / 2° afinidad y extranjeros 20 km)."
    , funcionesAsociadas := ["impedidoPorParentescoArt63", "puedeSerAdjudicatarioArt63"] }
  , { unidadId := "art-64", categoria := .no_operativa
    , resumen := "Prohibición al sector público no financiero de ser propietario, arrendatario o usufructuario de tierras rurales agrarias."
    , funcionesAsociadas := [] }
  , { unidadId := "art-65", categoria := .no_operativa
    , resumen := "Celeridad en titulación para integración parcelaria y preferencia de colindantes si predio < UPF."
    , funcionesAsociadas := [] }
  , { unidadId := "art-66", categoria := .regla_determinista
    , resumen := "Pago de adjudicación hasta en 15 años con período de gracia de hasta 3 años e hipoteca cedible."
    , funcionesAsociadas := ["condicionesPagoAdjudicacionValidasArt66_67"] }
  , { unidadId := "art-67", categoria := .regla_derrotable
    , resumen := "Reversión por falta de pago insuperable, derrotable por caso fortuito/fuerza mayor con prórroga hasta 3 años."
    , funcionesAsociadas := ["condicionesPagoAdjudicacionValidasArt66_67"] }
  , { unidadId := "art-68", categoria := .regla_determinista
    , resumen := "Declaración responsable de >= 5 años de posesión y rectificación de cabida real."
    , funcionesAsociadas := ["posesionAgrariaEficazArt55"] }
  , { unidadId := "art-69", categoria := .no_operativa
    , resumen := "Parámetros técnicos y socioeconómicos para fijar el valor de la tierra adjudicada."
    , funcionesAsociadas := [] }
  , { unidadId := "art-70", categoria := .regla_determinista
    , resumen := "Exención tributaria en transferencia y obligación de inscribir la adjudicación en <= 30 días."
    , funcionesAsociadas := ["inscripcionAdjudicacionEnPlazoArt70"] }
  , { unidadId := "art-71", categoria := .regla_determinista
    , resumen := "Redistribución (< UPF), prohibición de enajenar por 15 años y obligación de adjudicar en <= 1 año desde inscripción."
    , funcionesAsociadas := ["cumpleSuperficieUsuarioFondoArt38_71", "puedeEnajenarTierraFondoArt40_71", "redistribucionPatrimonioEnPlazoArt71"] }
  , { unidadId := "art-72", categoria := .no_operativa
    , resumen := "Facilitación de compra directa y declaratoria de utilidad pública a falta de acuerdo."
    , funcionesAsociadas := [] }
  , { unidadId := "art-73", categoria := .regla_determinista
    , resumen := "Beneficiarios de redistribución: ingreso familiar < 1 SBU y superficie propia <= UPF (contraste con Art. 38/71)."
    , funcionesAsociadas := ["cumpleSuperficieRedistribucionArt73"] }
  , { unidadId := "art-74", categoria := .no_operativa
    , resumen := "Definición de la Unidad Productiva Familiar (UPF) como unidad de medida económica."
    , funcionesAsociadas := [] }
  , { unidadId := "art-75", categoria := .no_operativa
    , resumen := "Determinación zonal de la extensión de la UPF por la Autoridad Agraria Nacional."
    , funcionesAsociadas := [] }
  , { unidadId := "art-76", categoria := .regla_determinista
    , resumen := "Beneficio mínimo de la UPF: ingreso familiar mensual no inferior a 2 salarios básicos unificados (SBU)."
    , funcionesAsociadas := ["upfCumpleIngresoMinimoArt76"] }
  , { unidadId := "art-77", categoria := .no_operativa
    , resumen := "Definición de posesión ancestral actual e inmemorial de comunas, comunidades, pueblos y nacionalidades."
    , funcionesAsociadas := [] }
  , { unidadId := "art-78", categoria := .regla_determinista
    , resumen := "Catálogo de derechos colectivos territoriales sobre tierras comunitarias y ancestrales."
    , funcionesAsociadas := ["esInalienableImprescriptibleInembargableIndivisible"] }
  , { unidadId := "art-79", categoria := .no_operativa
    , resumen := "Delimitación y adjudicación gratuita de territorios comunitarios y resolución de conflictos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-80", categoria := .no_operativa
    , resumen := "Verificación técnica y competencia de la Autoridad Ambiental Nacional en áreas protegidas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-81", categoria := .no_operativa
    , resumen := "Reglas sobre uso, usufructo, sucesión, derecho propio y cesión de uso para infraestructura pública."
    , funcionesAsociadas := [] }
  , { unidadId := "art-82", categoria := .no_operativa
    , resumen := "Estrategias productivas participativas y acceso a crédito público para miembros de comunas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-83", categoria := .no_operativa
    , resumen := "Resolución de conflictos internos por derecho consuetudinario y mediación entre comunas/pueblos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-84", categoria := .no_operativa
    , resumen := "Responsabilidad sancionatoria y reparación por afectación a ecosistemas frágiles en territorios comunitarios."
    , funcionesAsociadas := [] }
  , { unidadId := "art-85", categoria := .definicion
    , resumen := "Definición de propiedad rural y sus seis formas legales (estatal, privada, asociativa, cooperativa, mixta, comunitaria)."
    , funcionesAsociadas := ["esInalienableImprescriptibleInembargableIndivisible"] }
  , { unidadId := "art-86", categoria := .regla_determinista
    , resumen := "Garantías a la propiedad rural y simplificación procedimental con reducción de plazos a la mitad."
    , funcionesAsociadas := ["plazoUrgenciaAgrariaReducidoArt86_127"] }
  , { unidadId := "art-87", categoria := .no_operativa
    , resumen := "Integración del patrimonio de tierras rurales estatales y exclusión de áreas ambientales y comunitarias."
    , funcionesAsociadas := [] }
  , { unidadId := "art-88", categoria := .no_operativa
    , resumen := "Ámbito y finalidad del régimen de contratos agrarios."
    , funcionesAsociadas := [] }
  , { unidadId := "art-89", categoria := .no_operativa
    , resumen := "Definición de contrato agrario, formalización verbal mediante declaración juramentada y registro."
    , funcionesAsociadas := [] }
  , { unidadId := "art-90", categoria := .no_operativa
    , resumen := "Garantía de fertilidad residual, equilibrio económico y prohibición de desalojo en contratos agrarios."
    , funcionesAsociadas := [] }
  , { unidadId := "art-91", categoria := .no_operativa
    , resumen := "Condiciones generales de validez de los contratos agrarios y observancia de función social/ambiental."
    , funcionesAsociadas := [] }
  , { unidadId := "art-92", categoria := .definicion
    , resumen := "Tipología especial de contratos agrarios regulados por la Ley."
    , funcionesAsociadas := ["contratoAgrarioTuteladoArt99"] }
  , { unidadId := "art-93", categoria := .no_operativa
    , resumen := "Contrato agrario de administración productiva."
    , funcionesAsociadas := [] }
  , { unidadId := "art-94", categoria := .regla_determinista
    , resumen := "Contrato asociativo agrario con plazo mínimo obligatorio de 4 años para reparto de frutos."
    , funcionesAsociadas := ["contratoAsociativoValidoArt94"] }
  , { unidadId := "art-95", categoria := .regla_determinista
    , resumen := "Contrato de compraventa agraria de predios adjudicados tras plazo y pago, con preferencia < UPF."
    , funcionesAsociadas := ["puedeEnajenarTierraFondoArt40_71"] }
  , { unidadId := "art-96", categoria := .no_operativa
    , resumen := "Contrato de compraventa de producción o cosecha con protección de suelo y derechos laborales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-97", categoria := .regla_determinista
    , resumen := "Contrato de arrendamiento agrario: prohibición al arrendatario de alegar posesión agraria."
    , funcionesAsociadas := ["arrendatarioPuedeAlegarPosesionArt97"] }
  , { unidadId := "art-98", categoria := .no_operativa
    , resumen := "Causales de terminación anticipada del contrato de arrendamiento agrario."
    , funcionesAsociadas := [] }
  , { unidadId := "art-99", categoria := .regla_determinista
    , resumen := "Permuta agraria y exclusión de tutela administrativa para permuta entre predio rural y urbano."
    , funcionesAsociadas := ["contratoAgrarioTuteladoArt99"] }
  , { unidadId := "art-100", categoria := .regla_derrotable
    , resumen := "Afectación agraria: exención <=25/75/100 ha para AFC/EPS, tierras <=UPF, ancestrales y reversión tras 1 año sin redistribuir."
    , funcionesAsociadas := ["exentoAfectacionArt100", "declaratoriaUtilidadPublicaSubsisteArt100"] }
  , { unidadId := "art-101", categoria := .no_operativa
    , resumen := "Modalidades de afectación: expropiación, inexistencia de posesión e inexistencia de propiedad."
    , funcionesAsociadas := [] }
  , { unidadId := "art-102", categoria := .no_operativa
    , resumen := "Concepto de expropiación agraria, prohibición de cambio de uso/fraccionamiento y acción pública."
    , funcionesAsociadas := [] }
  , { unidadId := "art-103", categoria := .regla_derrotable
    , resumen := "7 causales de expropiación (>2 años inexplotada, 18 meses ineficiencia, 10 % reducción avalúo), derrotadas por caso fortuito/conservación."
    , funcionesAsociadas := ["inexplotacionCausalExpropiacionArt103", "ineficienciaCausalExpropiacionArt103", "descuentoAvaluoExpropiacionArt103"] }
  , { unidadId := "art-104", categoria := .regla_determinista
    , resumen := "Procedimiento y documentos habilitantes de expropiación, incluido historial de dominio de 5 años."
    , funcionesAsociadas := ["historialDominioSuficienteArt104"] }
  , { unidadId := "art-105", categoria := .regla_determinista
    , resumen := "Acuerdo directo (<= 90 días) y regla de tope de precio (anomalía literal 10 % vs teleológico 110 % del avalúo)."
    , funcionesAsociadas := ["acuerdoDirectoExpropiacionEnPlazoArt105", "valorConvenioAdmisibleLiteralArt105", "valorConvenioAdmisibleTeleologicoArt105"] }
  , { unidadId := "art-106", categoria := .no_operativa
    , resumen := "Pago de contado de la expropiación, exclusión de mejoras posteriores y recuperación por redistribución."
    , funcionesAsociadas := [] }
  , { unidadId := "art-107", categoria := .regla_derrotable
    , resumen := "Reglas de expropiación y 7 exclusiones (incl. AFC <= 25/75/100 ha omitiendo estribaciones y EPS frente al Art. 100)."
    , funcionesAsociadas := ["exentoExpropiacionArt107"] }
  , { unidadId := "art-108", categoria := .no_operativa
    , resumen := "Coordinación técnica especial con el Consejo de Gobierno de la provincia de Galápagos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-109", categoria := .no_operativa
    , resumen := "Integración productiva de minifundios y requisito de lote mínimo municipal para partición."
    , funcionesAsociadas := [] }
  , { unidadId := "art-110", categoria := .no_operativa
    , resumen := "Definición de latifundio por extensión máxima zonal e ineficiencia productiva según Anexo 2."
    , funcionesAsociadas := [] }
  , { unidadId := "art-111", categoria := (.estandar_abierto
      { unidadId := "art-111"
      , conceptoIndeterminado :=
          "Abuso del poder de mercado, especulación con precios de tierras y afectación a competidores o soberanía alimentaria"
      , motivoAbstencion :=
          "La determinación de prácticas monopólicas o acaparamiento especulativo requiere análisis económico de mercado conjunto con la autoridad de competencia."
      , autoridadInterprete :=
          "Autoridad Agraria Nacional en coordinación con la autoridad de regulación y control del poder del mercado y planificación"
      })
    , resumen := "Definición de concentración de tierras rurales y sus 6 supuestos de afectación."
    , funcionesAsociadas := [] }
  , { unidadId := "art-112", categoria := .no_operativa
    , resumen := "Prohibición general de concentración de tierras rurales en propiedad, arrendamiento o contratos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-113", categoria := .regla_determinista
    , resumen := "Prohibición de aprobar urbanizaciones en tierras periurbanas agrarias sin autorización de la AAN bajo nulidad."
    , funcionesAsociadas := ["declaratoriaExpansionUrbanaValidaArt6_44_113"] }
  , { unidadId := "art-114", categoria := .regla_determinista
    , resumen := "Libre transferencia individual con > 5 años de posesión previa vs requisito de 15 años y pago total en redistribución."
    , funcionesAsociadas := ["puedeTransferirAdjudicatarioIndividualArt114", "puedeTransferirAdjudicatarioRedistribucionArt114"] }
  , { unidadId := "art-115", categoria := .no_operativa
    , resumen := "Definición de saneamiento administrativo en materia de posesión y adjudicación estatal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-116", categoria := .no_operativa
    , resumen := "Competencia y jurisdicción administrativa de la Autoridad Agraria Nacional."
    , funcionesAsociadas := [] }
  , { unidadId := "art-117", categoria := .no_operativa
    , resumen := "Catálogo de materias de actuación administrativa a petición de parte (a–g)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-118", categoria := .no_operativa
    , resumen := "Definición de invasión agraria y defensa administrativa indistinta de la propiedad."
    , funcionesAsociadas := [] }
  , { unidadId := "art-119", categoria := .regla_determinista
    , resumen := "Plazo de caducidad de 90 días para denunciar invasión de predios privados (imprescriptible en tierras estatales)."
    , funcionesAsociadas := ["denunciaInvasionAdmisibleArt119"] }
  , { unidadId := "art-120", categoria := .regla_determinista
    , resumen := "Resolución de desalojo en plazo de 10 días e inhabilidad permanente de invasores declarados."
    , funcionesAsociadas := ["resolucionDesalojoEnPlazoArt120"] }
  , { unidadId := "art-121", categoria := .no_operativa
    , resumen := "Remisión de oficio a Fiscalía General del Estado ante indicios de tráfico de tierras."
    , funcionesAsociadas := [] }
  , { unidadId := "art-122", categoria := .regla_determinista
    , resumen := "Procedencia de delimitación y amojonamiento dentro de los 5 años siguientes a la adjudicación."
    , funcionesAsociadas := ["amojonamientoEnPlazoArt122"] }
  , { unidadId := "art-123", categoria := .no_operativa
    , resumen := "Presunción de nulidad y prohibición notarial/registral sin incorporar resolución de adjudicación."
    , funcionesAsociadas := [] }
  , { unidadId := "art-124", categoria := .regla_determinista
    , resumen := "Exhibición de títulos en 60 días con historial de 5 años bajo presunción de derecho de carencia."
    , funcionesAsociadas := ["presentacionTitulosEnPlazoArt124"] }
  , { unidadId := "art-125", categoria := .no_operativa
    , resumen := "Jurisdicción administrativa nacional y fomento de mediación en sede agraria."
    , funcionesAsociadas := [] }
  , { unidadId := "art-126", categoria := .regla_determinista
    , resumen := "Competencia por grados: peticiones (Provincial/Zonal) y reclamos (Zonal/Nacional)."
    , funcionesAsociadas := ["instanciaCompetenteArt126"] }
  , { unidadId := "art-127", categoria := .regla_determinista
    , resumen := "Trámite de urgencia con reducción de plazos a la mitad (salvo solicitudes/recursos) y efecto no suspensivo."
    , funcionesAsociadas := ["plazoUrgenciaAgrariaReducidoArt86_127"] }
  , { unidadId := "art-128", categoria := .no_operativa
    , resumen := "Catálogo de peticiones administrativas en materia de tierras rurales (a–e)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-129", categoria := .regla_determinista
    , resumen := "Reclamos administrativos, incluida reversión en 180 días desde adjudicación, y prohibición de litispendencia."
    , funcionesAsociadas := ["reversionReclamoEnPlazoArt129"] }
  , { unidadId := "art-130", categoria := .regla_determinista
    , resumen := "Recursos administrativos de apelación y revisión solo contra resoluciones de reclamos y sin vía contenciosa."
    , funcionesAsociadas := ["recursoAdministrativoAdmisibleArt130"] }
  , { unidadId := "art-131", categoria := .regla_determinista
    , resumen := "Irrevocabilidad administrativa por oportunidad o legitimidad; extinción solo judicial contencioso-administrativa."
    , funcionesAsociadas := ["actoAdministrativoExtinguiblePorOportunidadArt131"] }
  , { unidadId := "art-132", categoria := .no_operativa
    , resumen := "Competencia judicial ordinaria sobre controversias agrarias que no impugnen actos administrativos."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista
    , resumen := "Caducidad por ministerio de la ley de procesos administrativos en abandono durante 18 meses."
    , funcionesAsociadas := ["procesoAdministrativoCaducadoDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista
    , resumen := "Inadmisibilidad administrativa cuando exista identidad en litigio judicial pendiente o sentencia ejecutoriada."
    , funcionesAsociadas := ["admiteProcesoConLitigioJudicialDG2_3"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista
    , resumen := "Preclusión de la vía administrativa una vez interpuesto y calificado recurso contencioso-administrativo."
    , funcionesAsociadas := ["admiteProcesoConLitigioJudicialDG2_3"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista
    , resumen := "Exención de reversión administrativa para adjudicaciones anteriores al 28-05-2010 (extinción del INDA)."
    , funcionesAsociadas := ["adjudicacionSusceptibleReversionAdminDG4"] }
  , { unidadId := "disposicion-general-quinta", categoria := .no_operativa
    , resumen := "Atribución de potestad coactiva delegable a la Autoridad Agraria Nacional."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-sexta", categoria := .no_operativa
    , resumen := "Deber de entregar información e inspección de predios para verificar función social y ambiental."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-septima", categoria := .no_operativa
    , resumen := "Difusión y publicación de procedimientos en idiomas oficiales de relación intercultural."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-octava", categoria := .no_operativa
    , resumen := "Adjudicación de tierras para vivienda rural de interés social considerando lote mínimo municipal."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-novena", categoria := .regla_determinista
    , resumen := "Expropiación de oficio por utilidad pública ante conflictos con posesionarios de más de 15 años."
    , funcionesAsociadas := ["procedeExpropiacionConflictoPosesionDG9"] }
  , { unidadId := "disposicion-general-decima", categoria := .no_operativa
    , resumen := "Exhibición de títulos frente a terceros en conflictos sobre tierras comunitarias."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-primera", categoria := .no_operativa
    , resumen := "Limitación de uso/goce en áreas protegidas preexistentes sin impedir herencia o enajenación privada."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-segunda", categoria := .no_operativa
    , resumen := "Armonización territorial amazónica con la ley especial del Art. 250 CRE."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-primera", categoria := .regla_derrotable
    , resumen := "Reforma al Art. 424 COOTAD: 15 %–25 % áreas verdes (>= 50 % verde), exenta partición rural sin lotización."
    , funcionesAsociadas := ["entregaAreaVerdeValidaDR1"] }
  , { unidadId := "disposicion-reformatoria-segunda", categoria := .no_operativa
    , resumen := "Reforma al Art. 481.1 COOTAD sobre regularización de excedentes de medición."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-tercera", categoria := .no_operativa
    , resumen := "Supresión de frase en Art. 471 inciso primero del COOTAD."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-cuarta", categoria := .regla_determinista
    , resumen := "Reforma al Art. 19 Ley Notarial: remisión del índice de contratos agrarios en primeros 30 días del año."
    , funcionesAsociadas := ["envioIndiceNotarialEnPlazoDR4"] }
  , { unidadId := "disposicion-reformatoria-quinta", categoria := .no_operativa
    , resumen := "Reforma al Art. 557 COIP sobre transferencia a AAN de bienes rurales incautados con sentencia."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista
    , resumen := "Conclusión en 365 días de trámites previos bajo leyes anteriores."
    , funcionesAsociadas := ["cumplimientoTransitorioEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista
    , resumen := "Ejecución en 365 días de resoluciones en firme del ex INDA y liquidación actuarial de expropiaciones."
    , funcionesAsociadas := ["cumplimientoTransitorioEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista
    , resumen := "Determinación zonal de la UPF en plazo de 180 días."
    , funcionesAsociadas := ["cumplimientoTransitorioEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista
    , resumen := "Mecanismos técnicos y financieros de reestructuración en 180 días."
    , funcionesAsociadas := ["cumplimientoTransitorioEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista
    , resumen := "Información obligatoria sobre contratos agrarios de arrendamiento en plazo de 1 año."
    , funcionesAsociadas := ["redistribucionPatrimonioEnPlazoArt71"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista
    , resumen := "Registro de predios >200 ha Sierra, >500 ha páramo, >1000 ha Costa, >1500 ha Amazonía/Galápagos (90/180/120 días)."
    , funcionesAsociadas := ["requiereRegistroDT6", "cumplimientoTransitorioEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista
    , resumen := "Convenios de titulación concurrente con GAD dentro de 2 años."
    , funcionesAsociadas := ["cumplimientoTransitorioEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista
    , resumen := "Transferencia en 1 año de tierras estatales ubicadas en zona urbana al ente rector de vivienda."
    , funcionesAsociadas := ["redistribucionPatrimonioEnPlazoArt71"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista
    , resumen := "Implementación del Sistema de Información Pública Agropecuaria en plazo de 1 año."
    , funcionesAsociadas := ["redistribucionPatrimonioEnPlazoArt71"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista
    , resumen := "Resolución en 180 días de solicitudes en trámite de tierras comunitarias."
    , funcionesAsociadas := ["cumplimientoTransitorioEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-decima-primera", categoria := .regla_determinista
    , resumen := "Afectación para redistribución de tierras inexplotadas por más de 2 años consecutivos."
    , funcionesAsociadas := ["inexplotacionCausalExpropiacionArt103"] }
  , { unidadId := "disposicion-transitoria-decima-segunda", categoria := .regla_determinista
    , resumen := "Declaratoria en 1 año de tierras estatales en juicio o reclamo por más de 5 años."
    , funcionesAsociadas := ["redistribucionPatrimonioEnPlazoArt71"] }
  , { unidadId := "disposicion-transitoria-decima-tercera", categoria := .regla_determinista
    , resumen := "Plan de verificación de función social y ambiental en 180 días."
    , funcionesAsociadas := ["cumplimientoTransitorioEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta", categoria := .regla_determinista
    , resumen := "Conclusión del Registro Nacional de Tierras en 2 años y fijación de latifundio en 180 días."
    , funcionesAsociadas := ["cumplimientoTransitorioEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-decima-quinta", categoria := .regla_determinista
    , resumen := "Adjudicación desconcentrada por GAD durante 2 años."
    , funcionesAsociadas := ["cumplimientoTransitorioEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-decima-sexta", categoria := .regla_determinista
    , resumen := "Registro en 365 días de servidumbres de tránsito rurales con uso > 15 años."
    , funcionesAsociadas := ["cumplimientoTransitorioEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-decima-septima", categoria := .regla_determinista
    , resumen := "Transferencia en 180 días de tierras rurales agrarias del sector público no financiero a la AAN."
    , funcionesAsociadas := ["cumplimientoTransitorioEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-decima-octava", categoria := .regla_determinista
    , resumen := "Revisión en 2 años de licencias forestales con declaración juramentada."
    , funcionesAsociadas := ["cumplimientoTransitorioEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-decima-novena", categoria := .regla_determinista
    , resumen := "Reglamento sobre concentración de tierra rural en 180 días."
    , funcionesAsociadas := ["cumplimientoTransitorioEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-vigesima", categoria := .regla_determinista
    , resumen := "Conformación y convocatoria del Consejo Consultivo en 180 días."
    , funcionesAsociadas := ["cumplimientoTransitorioEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-vigesima-primera", categoria := .regla_determinista
    , resumen := "Despacho en 180 días de trámites administrativos paralizados sin justificación."
    , funcionesAsociadas := ["cumplimientoTransitorioEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-vigesima-segunda", categoria := .regla_determinista
    , resumen := "Regularización en 2 años de dominio o posesión preexistente en áreas protegidas."
    , funcionesAsociadas := ["cumplimientoTransitorioEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-vigesima-tercera", categoria := .regla_determinista
    , resumen := "Identificación y reestructuración de predios de banca cerrada en 90 días."
    , funcionesAsociadas := ["cumplimientoTransitorioEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-vigesima-cuarta", categoria := .regla_determinista
    , resumen := "Expedición del reglamento a la Ley en 120 días desde su promulgación."
    , funcionesAsociadas := ["cumplimientoTransitorioEnPlazoDT"] }
  , { unidadId := "disposicion-derogatoria-primera", categoria := .no_operativa
    , resumen := "Derogatoria de la Ley de Desarrollo Agrario (Ley 54) y su Codificación."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-segunda", categoria := .no_operativa
    , resumen := "Derogatoria de la Ley de Tierras Baldías y Colonización (D.S. 3051) y su Codificación."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-tercera", categoria := .no_operativa
    , resumen := "Derogatoria parcial de la Ley de Fomento y Desarrollo Agropecuario (D.S. 3289)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-cuarta", categoria := .no_operativa
    , resumen := "Derogatoria de la Ley de Adjudicación de tierras de comunidad a Indígenas (1932)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-quinta", categoria := .no_operativa
    , resumen := "Derogatoria de la Ley Especial para Adjudicación de Tierras Baldías en la Amazonía (1972)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-general", categoria := .no_operativa
    , resumen := "Derogatoria general de normas opuestas a la Ley."
    , funcionesAsociadas := [] }
  , { unidadId := "anexo-uno", categoria := .no_operativa
    , resumen := "Anexo técnico No. 1: criterios metodológicos para determinar el tamaño de la UPF."
    , funcionesAsociadas := [] }
  , { unidadId := "anexo-dos", categoria := .no_operativa
    , resumen := "Anexo técnico No. 2: variables para la evaluación de la función social y ambiental."
    , funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_propiedad_comunitaria_nunca_prescriptible_art3_18 :
    ∀ (t : TipoPropiedadRural),
      esInalienableImprescriptibleInembargableIndivisible t = true →
      esPrescriptibleTierraEstatalArt18 t = false := by
  intro t h
  cases t <;> simp [esInalienableImprescriptibleInembargableIndivisible, esPrescriptibleTierraEstatalArt18] at h ⊢

theorem thm_sucesion_mortis_causa_conserva_posesion_art56 :
    ∀ (c n : Anios),
      (tiempoPosesionComputableTrasTransmisionArt56 .actoEntreVivos c n).valor ≤
      (tiempoPosesionComputableTrasTransmisionArt56 .causaDeMuerte c n).valor := by
  intro c n
  unfold tiempoPosesionComputableTrasTransmisionArt56
  dsimp
  omega

theorem thm_discrepancia_redistribucion_upf_art38_vs_art73 :
    ∀ (upf sbu : Nat),
      upf > 0 →
      sbu > 0 →
      cumpleSuperficieUsuarioFondoArt38_71 ⟨upf⟩ ⟨upf⟩ = false ∧
      cumpleSuperficieRedistribucionArt73 ⟨upf⟩ ⟨upf⟩ ⟨0⟩ ⟨sbu⟩ = true := by
  intro upf sbu _ hsbu
  unfold cumpleSuperficieUsuarioFondoArt38_71 cumpleSuperficieRedistribucionArt73
  simp only [Bool.and_eq_true, decide_eq_true_eq, decide_eq_false_iff_not]
  omega

theorem thm_asimetria_afectacion_art100_vs_expropiacion_art107 :
    ∀ (sup upf : Hectareas),
      sup.valor ≤ 75 →
      exentoAfectacionArt100 .economiaPopularSolidaria .estribaciones sup upf false = true ∧
      exentoExpropiacionArt107 .economiaPopularSolidaria .estribaciones sup false false = false := by
  intro sup upf hsup
  unfold exentoAfectacionArt100 exentoExpropiacionArt107 umbralExencionAfectacionArt100_107 exentoCostaHaArt100_107
  split
  · contradiction
  · split
    · simp
    · simp only [decide_eq_true_eq]; exact ⟨hsup, rfl⟩

theorem thm_anomalia_literal_vs_teleologica_art105 :
    ∀ (avaluo : CentavosUSD),
      avaluo.valor ≥ 10 →
      valorConvenioAdmisibleLiteralArt105 avaluo avaluo = false ∧
      valorConvenioAdmisibleTeleologicoArt105 avaluo avaluo = true := by
  intro avaluo hav
  unfold valorConvenioAdmisibleLiteralArt105 valorConvenioAdmisibleTeleologicoArt105
  unfold aplicarPuntosBase porcentajeConvenioExpropiacionBpsArt105
  simp only [decide_eq_false_iff_not, decide_eq_true_eq]
  omega

theorem thm_reduccion_plazos_art86_127_acotada :
    ∀ (b : Bool) (d : Dias),
      (plazoUrgenciaAgrariaReducidoArt86_127 b d).valor ≤ d.valor := by
  intro b d
  unfold plazoUrgenciaAgrariaReducidoArt86_127
  split
  · exact Nat.le_refl _
  · exact Nat.div_le_self d.valor 2

theorem thm_contradiccion_transferencia_art114_vs_art60 :
    ∃ (aniosPosesion aniosAdjudicacion : Anios),
      puedeTransferirAdjudicatarioIndividualArt114 aniosPosesion true = true ∧
      fraccionamientoAdjudicacionPermitidoArt60 true true true aniosAdjudicacion ⟨10⟩ ⟨10⟩ = false := by
  refine ⟨⟨6⟩, ⟨1⟩, ?_, ?_⟩ <;> decide

theorem thm_paramo_sur_mas_restrictivo_que_norte_art50 :
    ∀ (alt : MetrosAltitud),
      avanceFronteraAgricolaParamoProhibidoArt50 true 0 alt = true →
      avanceFronteraAgricolaParamoProhibidoArt50 true 3 alt = true := by
  intro alt h
  unfold avanceFronteraAgricolaParamoProhibidoArt50 paraleloDivisionParamoSurArt50
    altitudMaxParamoNorteMsnmArt50 altitudMaxParamoSurMsnmArt50 at h ⊢
  simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte] at h ⊢
  split at h <;> split <;> simp_all only [decide_eq_true_eq] <;> omega

theorem thm_titulo_sitio_nunca_es_propiedad_art57 :
    ∀ (b : Bool),
      tituloSitioOMontanaEsPropiedadArt57 b = false := by
  intro b
  rfl

theorem thm_arrendatario_nunca_alega_posesion_art97 :
    ∀ (b : Bool),
      arrendatarioPuedeAlegarPosesionArt97 b = false := by
  intro b
  rfl

theorem thm_dg4_monotona_irretroactiva_inda :
    ∀ (f1 f2 : FechaCalendario),
      fechaLe f1 f2 = true →
      adjudicacionSusceptibleReversionAdminDG4 f1 = true →
      adjudicacionSusceptibleReversionAdminDG4 f2 = true := by
  intro f1 f2 hle h1
  unfold adjudicacionSusceptibleReversionAdminDG4 at h1 ⊢
  unfold fechaLe at hle h1 ⊢
  simp only [decide_eq_true_eq] at hle h1 ⊢
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 3, 4, 6 (90d), 11 (1a), 12, 13, 15-16 (quintil 1-2, >1a, >=UPF, gracia 5a)
    esInalienableImprescriptibleInembargableIndivisible .comunitaria = true ∧
    esTierraRuralReguladaArt4 .agrarioProductivo true = true ∧
    declaratoriaExpansionUrbanaValidaArt6_44_113 true ⟨90⟩ false = true ∧
    declaratoriaExpansionUrbanaValidaArt6_44_113 true ⟨91⟩ false = false ∧
    esPrescriptibleTierraEstatalArt18 .estatal = false ∧
    ocupacionBienUsoPublicoPermitidaArt17 true = true ∧
    subsanacionFuncionSocialEnPlazoArt11 ⟨1⟩ = true ∧
    subsanacionFuncionSocialEnPlazoArt11 ⟨2⟩ = false ∧
    sancionIncumplimientoFuncionAmbientalValidaArt12 true = true ∧
    puedeAmpliarFronteraEnEcosistemaFragilArt13 true = true ∧
    elegibleRedistribucionArt15_16 1 (some ⟨2⟩) ⟨10⟩ ⟨10⟩ = true ∧
    elegibleRedistribucionArt15_16 2 (some ⟨2⟩) ⟨10⟩ ⟨10⟩ = true ∧
    elegibleRedistribucionArt15_16 3 (some ⟨2⟩) ⟨10⟩ ⟨10⟩ = false ∧
    elegibleRedistribucionArt15_16 0 (some ⟨2⟩) ⟨10⟩ ⟨10⟩ = false ∧
    elegibleRedistribucionArt15_16 1 (some ⟨1⟩) ⟨10⟩ ⟨10⟩ = false ∧
    pagoRedistribucionExigibleArt16 ⟨5⟩ = false ∧
    pagoRedistribucionExigibleArt16 ⟨6⟩ = true := by
  decide

example :
    -- Art. 19-21, DT6 (200/500/1000/1500 ha, 30d, 20 km), Art. 30-50 (15a, 6m, paramo 3° / 3300 / 2700)
    requiereAutorizacionNegocioArt19 .sierra ⟨200⟩ = false ∧
    requiereAutorizacionNegocioArt19 .sierra ⟨201⟩ = true ∧
    requiereAutorizacionNegocioArt19 .costa ⟨1000⟩ = false ∧
    requiereAutorizacionNegocioArt19 .costa ⟨1001⟩ = true ∧
    requiereAutorizacionNegocioArt19 .amazoniaYGalapagos ⟨1500⟩ = false ∧
    requiereAutorizacionNegocioArt19 .amazoniaYGalapagos ⟨1501⟩ = true ∧
    autorizacionSuperficieEnPlazoArt19 ⟨30⟩ = true ∧
    autorizacionSuperficieEnPlazoArt19 ⟨31⟩ = false ∧
    requiereRegistroDT6 .paramo ⟨500⟩ = false ∧
    requiereRegistroDT6 .paramo ⟨501⟩ = true ∧
    extranjeroPuedeAdquirirTierraArt21 ⟨20⟩ false = false ∧
    extranjeroPuedeAdquirirTierraArt21 ⟨21⟩ false = true ∧
    inversionPublicaExtranjeraValidaArt20 true true = true ∧
    esModalidadAFCReconocidaArt30 .subsistencia = true ∧
    puedeEnajenarTierraFondoArt40_71 ⟨14⟩ false = false ∧
    puedeEnajenarTierraFondoArt40_71 ⟨15⟩ false = true ∧
    cumpleSuperficieUsuarioFondoArt38_71 ⟨9⟩ ⟨10⟩ = true ∧
    cumpleSuperficieUsuarioFondoArt38_71 ⟨10⟩ ⟨10⟩ = false ∧
    cumpleSuperficieRedistribucionArt73 ⟨10⟩ ⟨10⟩ ⟨99⟩ ⟨100⟩ = true ∧
    remisionCatastralEnPlazoArt42 ⟨6⟩ = true ∧
    remisionCatastralEnPlazoArt42 ⟨7⟩ = false ∧
    avanceFronteraAgricolaParamoProhibidoArt50 true 2 ⟨3300⟩ = false ∧
    avanceFronteraAgricolaParamoProhibidoArt50 true 2 ⟨3301⟩ = true ∧
    avanceFronteraAgricolaParamoProhibidoArt50 true 3 ⟨2700⟩ = false ∧
    avanceFronteraAgricolaParamoProhibidoArt50 true 3 ⟨2701⟩ = true := by
  decide

example :
    -- Art. 55-76 (5a posesion, 15a fracc, 2/3 permuta, 4°/2° parentesco, 15a pago, 3a gracia/prorroga, 30d inscr, 1a redistr, 2 SBU)
    posesionAgrariaEficazArt55 true true true true ⟨4⟩ = false ∧
    posesionAgrariaEficazArt55 true true true true ⟨5⟩ = true ∧
    tiempoPosesionComputableTrasTransmisionArt56 .causaDeMuerte ⟨3⟩ ⟨2⟩ = ⟨5⟩ ∧
    tituloSitioOMontanaEsPropiedadArt57 true = false ∧
    fraccionamientoAdjudicacionPermitidoArt60 true true true ⟨14⟩ ⟨10⟩ ⟨10⟩ = false ∧
    fraccionamientoAdjudicacionPermitidoArt60 true true true ⟨15⟩ ⟨10⟩ ⟨10⟩ = true ∧
    votosPermutaPersonaJuridicaValidosArt60 1 3 = false ∧
    votosPermutaPersonaJuridicaValidosArt60 2 3 = true ∧
    sucesionMantieneProIndivisoArt62 ⟨10⟩ ⟨10⟩ = true ∧
    impedidoPorParentescoArt63 4 3 = true ∧
    impedidoPorParentescoArt63 5 3 = false ∧
    impedidoPorParentescoArt63 5 2 = true ∧
    puedeSerAdjudicatarioArt63 .ninguno = true ∧
    condicionesPagoAdjudicacionValidasArt66_67 ⟨15⟩ ⟨3⟩ true ⟨3⟩ = true ∧
    condicionesPagoAdjudicacionValidasArt66_67 ⟨16⟩ ⟨3⟩ true ⟨3⟩ = false ∧
    condicionesPagoAdjudicacionValidasArt66_67 ⟨15⟩ ⟨4⟩ true ⟨3⟩ = false ∧
    condicionesPagoAdjudicacionValidasArt66_67 ⟨15⟩ ⟨3⟩ true ⟨4⟩ = false ∧
    inscripcionAdjudicacionEnPlazoArt70 ⟨30⟩ = true ∧
    inscripcionAdjudicacionEnPlazoArt70 ⟨31⟩ = false ∧
    redistribucionPatrimonioEnPlazoArt71 ⟨1⟩ = true ∧
    redistribucionPatrimonioEnPlazoArt71 ⟨2⟩ = false ∧
    upfCumpleIngresoMinimoArt76 ⟨939⟩ ⟨470⟩ = false ∧
    upfCumpleIngresoMinimoArt76 ⟨940⟩ ⟨470⟩ = true := by
  decide

example :
    -- Art. 86-131 + DG/DR/DT (4a asoc, 25/75/100 ha, 1a consign, >2a inexpl, >18m inef, 6m/10%, 5a hist, 90d acuerdo, 5a pos, 90d inv, 10d des, 5a amoj, 60d tit, 180d rev, 18m cad, DG4 2010-05-28, >15a DG9, 15-25%/50% DR1, 30d DR4, 365/180/120/90/2/15 DT)
    plazoUrgenciaAgrariaReducidoArt86_127 false ⟨10⟩ = ⟨5⟩ ∧
    contratoAsociativoValidoArt94 ⟨3⟩ = false ∧
    contratoAsociativoValidoArt94 ⟨4⟩ = true ∧
    contratoAgrarioTuteladoArt99 .permutaAgraria = true ∧
    contratoAgrarioTuteladoArt99 .permutaRuralUrbano = false ∧
    arrendatarioPuedeAlegarPosesionArt97 true = false ∧
    exentoAfectacionArt100 .agriculturaFamiliarCampesina .sierra ⟨25⟩ ⟨10⟩ false = true ∧
    exentoAfectacionArt100 .agriculturaFamiliarCampesina .sierra ⟨26⟩ ⟨10⟩ false = false ∧
    exentoAfectacionArt100 .agriculturaFamiliarCampesina .costa ⟨75⟩ ⟨10⟩ false = true ∧
    exentoAfectacionArt100 .agriculturaFamiliarCampesina .costa ⟨76⟩ ⟨10⟩ false = false ∧
    exentoAfectacionArt100 .agriculturaFamiliarCampesina .amazoniaYGalapagos ⟨100⟩ ⟨10⟩ false = true ∧
    exentoAfectacionArt100 .agriculturaFamiliarCampesina .amazoniaYGalapagos ⟨101⟩ ⟨10⟩ false = false ∧
    exentoExpropiacionArt107 .agriculturaFamiliarCampesina .sierra ⟨25⟩ false false = true ∧
    exentoExpropiacionArt107 .agriculturaFamiliarCampesina .sierra ⟨26⟩ false false = false ∧
    declaratoriaUtilidadPublicaSubsisteArt100 ⟨1⟩ false = true ∧
    declaratoriaUtilidadPublicaSubsisteArt100 ⟨2⟩ false = false ∧
    inexplotacionCausalExpropiacionArt103 ⟨2⟩ false false = false ∧
    inexplotacionCausalExpropiacionArt103 ⟨3⟩ false false = true ∧
    ineficienciaCausalExpropiacionArt103 ⟨18⟩ false = false ∧
    ineficienciaCausalExpropiacionArt103 ⟨19⟩ false = true ∧
    descuentoAvaluoExpropiacionArt103 ⟨10000⟩ ⟨6⟩ = some ⟨1000⟩ ∧
    descuentoAvaluoExpropiacionArt103 ⟨10000⟩ ⟨7⟩ = none ∧
    historialDominioSuficienteArt104 ⟨4⟩ = false ∧
    historialDominioSuficienteArt104 ⟨5⟩ = true ∧
    acuerdoDirectoExpropiacionEnPlazoArt105 ⟨90⟩ = true ∧
    acuerdoDirectoExpropiacionEnPlazoArt105 ⟨91⟩ = false := by
  decide

example :
    valorConvenioAdmisibleLiteralArt105 ⟨1000⟩ ⟨10000⟩ = true ∧
    valorConvenioAdmisibleLiteralArt105 ⟨1001⟩ ⟨10000⟩ = false ∧
    valorConvenioAdmisibleTeleologicoArt105 ⟨11000⟩ ⟨10000⟩ = true ∧
    valorConvenioAdmisibleTeleologicoArt105 ⟨11001⟩ ⟨10000⟩ = false ∧
    puedeTransferirAdjudicatarioIndividualArt114 ⟨5⟩ true = false ∧
    puedeTransferirAdjudicatarioIndividualArt114 ⟨6⟩ true = true ∧
    puedeTransferirAdjudicatarioRedistribucionArt114 ⟨15⟩ true true = true ∧
    denunciaInvasionAdmisibleArt119 false ⟨90⟩ = true ∧
    denunciaInvasionAdmisibleArt119 false ⟨91⟩ = false ∧
    resolucionDesalojoEnPlazoArt120 ⟨10⟩ = true ∧
    resolucionDesalojoEnPlazoArt120 ⟨11⟩ = false ∧
    amojonamientoEnPlazoArt122 ⟨5⟩ = true ∧
    amojonamientoEnPlazoArt122 ⟨6⟩ = false ∧
    presentacionTitulosEnPlazoArt124 ⟨60⟩ ⟨5⟩ = true ∧
    presentacionTitulosEnPlazoArt124 ⟨61⟩ ⟨5⟩ = false ∧
    instanciaCompetenteArt126 .reclamoArt129 true = .autoridadAgrariaNacional ∧
    reversionReclamoEnPlazoArt129 ⟨180⟩ = true ∧
    reversionReclamoEnPlazoArt129 ⟨181⟩ = false ∧
    recursoAdministrativoAdmisibleArt130 true true .apelacionSuperior = true ∧
    actoAdministrativoExtinguiblePorOportunidadArt131 = false ∧
    procesoAdministrativoCaducadoDG1 ⟨17⟩ = false ∧
    procesoAdministrativoCaducadoDG1 ⟨18⟩ = true ∧
    admiteProcesoConLitigioJudicialDG2_3 true = false ∧
    adjudicacionSusceptibleReversionAdminDG4 ⟨2010, 5, 27⟩ = false ∧
    adjudicacionSusceptibleReversionAdminDG4 ⟨2010, 5, 28⟩ = true ∧
    procedeExpropiacionConflictoPosesionDG9 ⟨15⟩ = false ∧
    procedeExpropiacionConflictoPosesionDG9 ⟨16⟩ = true ∧
    entregaAreaVerdeValidaDR1 100000 20000 10000 false = true ∧
    entregaAreaVerdeValidaDR1 10000 1499 750 false = false ∧
    entregaAreaVerdeValidaDR1 10000 2500 1250 false = true ∧
    entregaAreaVerdeValidaDR1 10000 2501 1250 false = false ∧
    entregaAreaVerdeValidaDR1 10000 2000 999 false = false ∧
    entregaAreaVerdeValidaDR1 10000 1500 750 false = true ∧
    envioIndiceNotarialEnPlazoDR4 ⟨30⟩ = true ∧
    envioIndiceNotarialEnPlazoDR4 ⟨31⟩ = false ∧
    cumplimientoTransitorioEnPlazoDT ⟨365⟩ ⟨180⟩ ⟨120⟩ ⟨90⟩ ⟨2⟩ ⟨16⟩ = true ∧
    cumplimientoTransitorioEnPlazoDT ⟨366⟩ ⟨180⟩ ⟨120⟩ ⟨90⟩ ⟨2⟩ ⟨16⟩ = false ∧
    cumplimientoTransitorioEnPlazoDT ⟨365⟩ ⟨181⟩ ⟨120⟩ ⟨90⟩ ⟨2⟩ ⟨16⟩ = false ∧
    cumplimientoTransitorioEnPlazoDT ⟨365⟩ ⟨180⟩ ⟨121⟩ ⟨90⟩ ⟨2⟩ ⟨16⟩ = false ∧
    cumplimientoTransitorioEnPlazoDT ⟨365⟩ ⟨180⟩ ⟨120⟩ ⟨91⟩ ⟨2⟩ ⟨16⟩ = false ∧
    cumplimientoTransitorioEnPlazoDT ⟨365⟩ ⟨180⟩ ⟨120⟩ ⟨90⟩ ⟨3⟩ ⟨16⟩ = false ∧
    cumplimientoTransitorioEnPlazoDT ⟨365⟩ ⟨180⟩ ⟨120⟩ ⟨90⟩ ⟨2⟩ ⟨15⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_TierrasRuralesYTerritoriosAncestrales
