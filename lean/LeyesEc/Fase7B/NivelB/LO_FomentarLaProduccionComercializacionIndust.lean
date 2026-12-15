import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_FomentarLaProduccionComercializacionIndust

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para Fomentar la Producción, Comercialización, Industrialización, Consumo y Fijación del Precio de la Leche y sus Derivados**
(R.O. 128, Segundo Suplemento, 17-08-2022; 61/61 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cubre el 100 % de las 61 unidades oficiales en orden exacto del corpus:
  - Título I (Arts. 1–5): objeto, principios, finalidades, ámbito obligatorio (especies bovina, bufalina, caprina y ovina) y 13 definiciones legales.
  - Título II (Arts. 6–16): rectoría agropecuaria (MAG), AGROCALIDAD, MPCEIP, MSP/ARCSA, INIAP, INEN, Consejo Nacional de la Leche y sus Derivados (17 representaciones / 20 integrantes, mayoría absoluta, voto dirimente, 2 sesiones ordinarias anuales), articulación territorial y SCPM.
  - Título III (Arts. 17–22): ordeño en recipientes de grado alimenticio con muestra de trazabilidad, transporte con RUC y contramuestras, centros de acopio, excepción de leche pasteurizada al granel, registro mensual obligatorio en Sistema de Información e interoperabilidad MAG–SRI.
  - Título IV (Arts. 23–27): precio mínimo de sustentación en finca indexado al 52,4 % (`5240` bps) del PVP del litro (`1000` ml) de leche UHT en funda, componentes de calidad higiénica/sanitaria, margen de sostenibilidad para centros de acopio sin traslado al productor primario, proporcionalidad por volumen respecto a `1000` ml, informes trimestrales y notificación a Fiscalía.
  - Título V (Arts. 28–34): fomento al consumo, programas estatales gratuitos, prohibición de suero de leche líquido sin planta BPM, compra pública territorializada, asociatividad, créditos preferenciales (Art. 130 COMF) con atención preferente en franja fronteriza de `40` km y fomento industrial/exportador.
  - Título VI (Arts. 35–49): prohibiciones expresas (adulteración, publicidad engañosa, leche cruda con aditivos, alimentos con suero sin BPM), etiquetado nutricional y precio, procedimiento sancionatorio supletorio COA, faltas leves (10 % y 20 % SBU; LOSEP), graves (2, 3, 5 SBU; incluye anomalía normativa en Art. 46.3), muy graves (5 y 10 SBU + decomiso/destrucción sin vertimiento en aguas; incluye anomalía de remisión en Art. 47.2), agravantes (+1/3), reincidencia (doble), control de contrabando y coordinación MINTEL.
  - Disposiciones Generales (4), Transitorias (5: plazos de 180, 60, 90, 120 días y prohibición de importación de leche en polvo por 10 años), Reformatoria Primera (Art. 26 LORCPM), Derogatoria Única y Final Única.
-/

namespace LeyesEc.Fase7B.NivelB.LO_FomentarLaProduccionComercializacionIndust

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (61/61 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-fomentar-la-produccion-comercializacion-indust"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 61
  , fechaVigenciaDesde := 20220817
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
  , "art-37"
  , "art-38"
  , "art-39"
  , "art-40"
  , "art-41"
  , "art-42"
  , "art-43"
  , "art-44"
  , "art-45"
  , "art-46"
  , "art-47"
  , "art-48"
  , "art-49"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-reformatoria-primera"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico de la cadena láctea
-- ============================================================================

/-- Especies animales cuya leche cruda queda amparada por la Ley (Arts. 4 y 17). -/
inductive EspecieLechera where
  | bovina
  | bufalina
  | caprina
  | ovina
  | otraEspecie
  deriving DecidableEq, Repr, BEq

/-- Entidades públicas con competencias expresas en la Ley (Arts. 6–16, 22, 26, 33, 48–49, DG3–DG4). -/
inductive EntidadCadenaLactea where
  | mag
  | agrocalidad
  | mpceip
  | msp
  | arcsa
  | iniap
  | inen
  | scpm
  | sri
  | senae
  | defensaNacional
  | seguridadCiudadana
  | policiaNacional
  | mintel
  | jprf
  | fiscaliaGeneral
  | sercop
  deriving DecidableEq, Repr, BEq

/-- Actores de la cadena láctea según la Ley (Arts. 5, 17–21). -/
inductive ActorCadenaLactea where
  | productorPrimario
  | transportista
  | centroAcopio
  | industriaLactea
  | comercializadorExpendio
  | consumidorFinal
  deriving DecidableEq, Repr, BEq

/-- Miembros del Consejo Nacional de la Leche y sus Derivados (Art. 13). -/
inductive RepresentacionConsejoArt13 where
  | magPresidencia
  | msp
  | mpceip
  | defensaNacional
  | seguridadCiudadana
  | senae
  | scpm
  | gadProvincial
  | gadParroquial
  | agrocalidad
  | arcsa
  | iniap
  | inen
  | facultadCienciasAgricolas
  | productorPrimario
  | sectorIndustrial
  | centroAcopio
  deriving DecidableEq, Repr, BEq

/-- Términos legales definidos en el Art. 5. -/
inductive ConceptoLegalArt5 where
  | codexAlimentarius
  | industriaLactea
  | produccionPrimaria
  | lecheCruda
  | cuartoOrdeno
  | centroAcopioOSilo
  | consumidorFinal
  | etiquetadoRotulado
  | lecheEnPolvo
  | productoLacteo
  | productoLacteoCompuesto
  | sistemaInformacionLactea
  | sueroDeLeche
  deriving DecidableEq, Repr, BEq

/-- Tipo de producto en el mercado lácteo (Arts. 17, 20, 24, 25, 29, 35, DT5). -/
inductive TipoProductoLacteo where
  | lecheCruda (conAditivos : Bool)
  | lecheUHTFunda1000ml
  | lecheOtraPresentacion (volumenMl : Nat)
  | lechePasteurizadaGranel (envaseDistintoFundaCarton : Bool) (cumpleHigiene : Bool)
  | alimentoConSueroLiquido (plantaConBPMVigente : Bool)
  | productoEtiquetadoEnganoso
  | lecheEnPolvoImportada
  deriving DecidableEq, Repr, BEq

/-- Destino del crédito preferencial para productores primarios (Art. 33). -/
inductive DestinoCreditoArt33 where
  | mejoramientoGeneticoAnimalesYPastos
  | maquinariaEquiposImplementosPrimarios
  | otroDestinoNoPrimario
  deriving DecidableEq, Repr, BEq

/-- Gravedad de faltas administrativas (Art. 38). -/
inductive GravedadFalta where
  | leve
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

/-- Sanciones administrativas catalogadas en el Art. 44. -/
inductive TipoSancionArt44 where
  | multa
  | suspensionTemporalRecepcion
  | suspensionTransporte (definitiva : Bool)
  | suspensionAcopio (definitiva : Bool)
  | suspensionIndustria (definitiva : Bool)
  | decomiso
  | destruccion (porVertimientoEnAgua : Bool)
  deriving DecidableEq, Repr, BEq

/-- Faltas leves del Art. 45. -/
inductive InfraccionArt45 where
  | num1IncumplirConvocatoriaConsejo
  | num2IncumplirProcesamientoGradoAlimenticioOMuestra
  | num3ContaminacionOAdulteracionPrimariaPersonaNatural
  deriving DecidableEq, Repr, BEq

/-- Faltas graves del Art. 46. -/
inductive InfraccionArt46 where
  | num1TransportistaSinRegistroTributario
  | num2IncumplirSanidadInocuidadArt8
  | num3OmitirRegistroHatoCantidadOContramuestra
  | num4IncumplirProporcionalidadPrecioPresentacion
  deriving DecidableEq, Repr, BEq

/-- Faltas muy graves del Art. 47. -/
inductive InfraccionArt47 where
  | num1InfoEnganosaOFalsaSistema
  | num2SinNotificacionSanitariaOPermiso
  | num3IncumplirVigilanciaControlIndustrial
  | num4IncumplirNormaFitoZoosanitariaAcopio
  | num5IncumplirNormaSanitariaGranel
  | num6OmitirRegistroMensualPagoAcopioArt21
  | num7IncumplirPrecioMinimoSustentacion
  | num8OmitirRegistroMensualVolumenPagoArt27
  | num9ComercializarSueroLiquidoSinBPM
  | num10EtiquetadoOPublicidadEnganosaOSueroIlegal
  deriving DecidableEq, Repr, BEq

/-- Régimen sancionatorio aplicable (Art. 45–47). -/
structure ResultadoSancionLactea where
  gravedadNominal : GravedadFalta
  etiquetaTextoLegal : GravedadFalta
  aplicaLOSEP : Bool
  multaPorcentajeSBU : PuntosBase  -- 10000 = 1 SBU
  porCadaProductoDistribuido : Bool
  admiteDecomisoODestruccion : Bool
  deriving DecidableEq, Repr, BEq

/-- Atenuantes (Art. 41) y agravantes (Art. 42). -/
structure CircunstanciasInfraccion where
  sinSancionPreviaArt41 : Bool
  evidencioVoluntariamenteArt41 : Bool
  plenoConocimientoDaninoArt42 : Bool
  infringioVariasDisposicionesArt42 : Bool
  realizoDeliberadamenteArt42 : Bool
  reincidenteArt43 : Bool
  deriving DecidableEq, Repr, BEq

/-- Normas supletorias de la Disposición General Primera. -/
inductive NormaSupletoriaDG1 where
  | loComunicacion
  | cootad
  | copci
  | leySistemaCalidad
  | loSanidadAgropecuaria
  | lorcpm
  | loAlimentacionEscolar
  | losncp
  | coa
  | loDefensaConsumidor
  | coip
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt17MuestraInocuidad : FormalisationBoundary :=
  { unidadId := "art-17"
  , conceptoIndeterminado :=
      "Condiciones adecuadas para evitar descomposición y reducción de contaminación en la mayor medida viable"
  , motivoAbstencion :=
      "Los umbrales microbiológicos, físico-químicos y protocolos técnicos de temperatura se remiten al Reglamento y a la reglamentación técnica de INEN/AGROCALIDAD/ARCSA."
  , autoridadInterprete :=
      "AGROCALIDAD, ARCSA e INEN mediante reglamentación técnica"
  }

def fronteraArt35PublicidadEnganosa : FormalisationBoundary :=
  { unidadId := "art-35"
  , conceptoIndeterminado :=
      "Publicidad o etiquetado que induzca al error en la elección de la leche"
  , motivoAbstencion :=
      "La calificación de aptitud engañosa de una pieza publicitaria o empaque requiere valoración semiótica y probatoria caso por caso."
  , autoridadInterprete :=
      "Superintendencia de Control del Poder de Mercado y ARCSA"
  }

def fronteraArt39Proporcionalidad : FormalisationBoundary :=
  { unidadId := "art-39"
  , conceptoIndeterminado :=
      "Principio de proporcionalidad y reducciones por reconocimiento voluntario en sede administrativa"
  , motivoAbstencion :=
      "La graduación discrecional entre mínimo y máximo o reducción procedimental remite al Código Orgánico Administrativo y valoración de responsabilidad."
  , autoridadInterprete :=
      "Autoridad Agraria Nacional (MAG) conforme al COA"
  }

-- ============================================================================
-- 4. Funciones ejecutables y constantes cableadas (0 constantes muertas)
-- ============================================================================

-- Art. 2, 4, 5
def especieAmparadaArt4 (e : EspecieLechera) : Bool :=
  match e with
  | .bovina => true
  | .bufalina => true
  | .caprina => true
  | .ovina => true
  | .otraEspecie => false

def aplicacionTerritorialObligatoriaArt4 (enTerritorioEcuatoriano enCadenaLactea : Bool) : Bool :=
  enTerritorioEcuatoriano && enCadenaLactea

def conceptoDefinidoArt5 (c : ConceptoLegalArt5) : ActorCadenaLactea :=
  match c with
  | .produccionPrimaria | .lecheCruda | .cuartoOrdeno => .productorPrimario
  | .centroAcopioOSilo | .sistemaInformacionLactea => .centroAcopio
  | .industriaLactea | .lecheEnPolvo | .productoLacteo | .productoLacteoCompuesto | .sueroDeLeche => .industriaLactea
  | .etiquetadoRotulado | .codexAlimentarius => .comercializadorExpendio
  | .consumidorFinal => .consumidorFinal

-- Arts. 6–12, 15, 16, 22, 28, 30, 31, 32, 34, 48, 49
def entidadRectoraProduccionPrimariaArt6_7 (e : EntidadCadenaLactea) : Bool :=
  e == .mag

def entidadInocuidadPrimariaYAcopioArt8 (e : EntidadCadenaLactea) : Bool :=
  e == .agrocalidad

def entidadDesarrolloIndustrialArt9_34 (e : EntidadCadenaLactea) : Bool :=
  e == .mpceip

def entidadNotificacionSanitariaArt10 (e : EntidadCadenaLactea) : Bool :=
  e == .arcsa || e == .msp

def entidadInvestigacionArt11 (e : EntidadCadenaLactea) : Bool :=
  e == .iniap

def entidadCalidadNormalizacionArt12 (e : EntidadCadenaLactea) : Bool :=
  e == .inen

def entidadCompetenciaMercadoArt16 (e : EntidadCadenaLactea) : Bool :=
  e == .scpm

def entidadCooperacionTributariaArt22 (e : EntidadCadenaLactea) : Bool :=
  e == .sri

-- Arts. 13 y 14: Consejo Nacional de la Leche y sus Derivados
def cuposRepresentacionArt13 (r : RepresentacionConsejoArt13) : Nat :=
  match r with
  | .productorPrimario => 2
  | .sectorIndustrial => 2
  | .centroAcopio => 2
  | _ => 1

def totalMiembrosConsejoArt13 : Nat := 20
def mayoriaAbsolutaConsejoArt13 : Nat := 11
def sesionesOrdinariasAnualesArt14 : Nat := 2

def decisionConsejoAprobadaArt13 (votosFavor : Nat) (empateConVotoPresidente : Bool) : Bool :=
  decide (mayoriaAbsolutaConsejoArt13 ≤ votosFavor) ||
  (decide (votosFavor * 2 == totalMiembrosConsejoArt13) && empateConVotoPresidente)

def cumpleSesionesOrdinariasAnualesArt14 (realizadasEnAnio : Nat) : Bool :=
  decide (sesionesOrdinariasAnualesArt14 ≤ realizadasEnAnio)

def requiereEleccionConsejoCiudadanoDG2 (r : RepresentacionConsejoArt13) : Bool :=
  match r with
  | .gadProvincial | .gadParroquial | .facultadCienciasAgricolas
  | .productorPrimario | .sectorIndustrial | .centroAcopio => true
  | _ => false

-- Arts. 17–21: Trazabilidad en ordeño, transporte y acopio
def cumpleRecoleccionPrimariaArt17
    (especie : EspecieLechera) (recipienteGradoAlimenticio sinAdicionSinCalostro muestraIdentificada : Bool) : Bool :=
  especieAmparadaArt4 especie && recipienteGradoAlimenticio && sinAdicionSinCalostro && muestraIdentificada

def transporteHabilitadoArt18_19
    (tieneRUC registroMAG hatoVerificado llevaRegistroCantidad tomaContramuestra : Bool) : Bool :=
  tieneRUC && registroMAG && hatoVerificado && llevaRegistroCantidad && tomaContramuestra

def ventaLechePasteurizadaGranelPermitidaArt20 (p : TipoProductoLacteo) : Bool :=
  match p with
  | .lechePasteurizadaGranel _ cumpleHigiene => cumpleHigiene
  | _ => false

def centroAcopioCumpleMensualArt21_27
    (registroMensualVolumenPago nominaProveedores : Bool) : Bool :=
  registroMensualVolumenPago && nominaProveedores

-- Arts. 23–27: Fijación del precio mínimo de sustentación y proporcionalidad
def indexacionPrecioSustentacionBpsArt24 : PuntosBase := ⟨5240⟩
def volumenReferenciaUHTMlArt24_25 : Nat := 1000

/-- Precio mínimo base en centavos de USD por litro de leche cruda pagada en finca (52,4 % del PVP UHT funda 1000 ml). -/
def precioMinimoSustentacionBaseCentavosArt24 (pvpLitroUHTFundaCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase pvpLitroUHTFundaCentavos.valor indexacionPrecioSustentacionBpsArt24⟩

/-- Precio mínimo final en finca sumando bonificación por calidad higiénica y sanitaria (Art. 24 num. 2). -/
def precioMinimoEnFincaConCalidadArt24
    (pvpLitroUHTFundaCentavos bonificacionCalidadCentavos : CentavosUSD) : CentavosUSD :=
  ⟨(precioMinimoSustentacionBaseCentavosArt24 pvpLitroUHTFundaCentavos).valor + bonificacionCalidadCentavos.valor⟩

/-- Verifica pago legal en finca (precio pagado ≥ mínimo indexado + calidad) y prohibición de trasladar el margen de acopio al productor. -/
def cumplePagoSustentacionArt23_24
    (pvpUHT bonificacionCalidad precioPagadoFinca : CentavosUSD)
    (cargoMargenAcopioAlProductor : Bool) : Bool :=
  !cargoMargenAcopioAlProductor &&
  decide ((precioMinimoEnFincaConCalidadArt24 pvpUHT bonificacionCalidad).valor ≤ precioPagadoFinca.valor)

/-- Precio proporcional máximo de referencia para presentaciones distintas a `1000` ml (Art. 25, división única). -/
def precioProporcionalPresentacionCentavosArt25
    (precioUHT1000mlCentavos : CentavosUSD) (volumenPresentacionMl : Nat) : CentavosUSD :=
  ⟨(precioUHT1000mlCentavos.valor * volumenPresentacionMl) / volumenReferenciaUHTMlArt24_25⟩

def cumpleProporcionalidadPresentacionArt25
    (precioUHT1000mlCentavos precioPresentacionCentavos : CentavosUSD) (volumenPresentacionMl : Nat) : Bool :=
  decide (precioPresentacionCentavos.valor ≤
    (precioProporcionalPresentacionCentavosArt25 precioUHT1000mlCentavos volumenPresentacionMl).valor)

def periodicidadInformeDenunciasMesesArt26 : Meses := ⟨3⟩

def informeDenunciasEnPlazoArt26 (mesesTranscurridos : Meses) : Bool :=
  decide (mesesTranscurridos.valor ≤ periodicidadInformeDenunciasMesesArt26.valor)

def procedeNotificarFiscaliaArt26 (incumplimientoPagoSustentacion : Bool) : Bool :=
  incumplimientoPagoSustentacion

-- Arts. 28–34: Fomento, suero líquido, compra pública y créditos fronterizos
def comercializacionSueroLiquidoValidaArt29 (p : TipoProductoLacteo) : Bool :=
  match p with
  | .alimentoConSueroLiquido plantaBPM => plantaBPM
  | _ => true

def productoAdmitidoArt35 (p : TipoProductoLacteo) : Bool :=
  match p with
  | .lecheCruda conAditivos => !conAditivos
  | .alimentoConSueroLiquido plantaBPM => plantaBPM
  | .productoEtiquetadoEnganoso => false
  | _ => true

def compraPublicaAlimentariaPrioritariaArt31
    (productorNacional cumpleTerritorialidadLocal : Bool) : Bool :=
  productorNacional && cumpleTerritorialidadLocal

def franjaFronterizaPreferenteKmArt33 : Nat := 40

def calificaCreditoPreferencialFronterizoArt33
    (esProductorPrimario : Bool) (destino : DestinoCreditoArt33) (distanciaFronteraKm : Nat) : Bool :=
  esProductorPrimario &&
  (match destino with
   | .otroDestinoNoPrimario => false
   | _ => true) &&
  decide (distanciaFronteraKm ≤ franjaFronterizaPreferenteKmArt33)

def cumpleEtiquetadoArt36 (indicaContenido indicaValorNutricional indicaPrecio : Bool) : Bool :=
  indicaContenido && indicaValorNutricional && indicaPrecio

-- Arts. 37–47: Régimen administrativo sancionador, atenuantes, agravantes y reincidencia
def multaPorcentajeSBUArt45_2 : PuntosBase := ⟨1000⟩  -- 10 % de 1 SBU
def multaPorcentajeSBUArt45_3 : PuntosBase := ⟨2000⟩  -- 20 % de 1 SBU
def multaPorcentajeSBUArt46_1 : PuntosBase := ⟨20000⟩ -- 2 SBU
def multaPorcentajeSBUArt46_2 : PuntosBase := ⟨30000⟩ -- 3 SBU
def multaPorcentajeSBUArt46_3 : PuntosBase := ⟨30000⟩ -- 3 SBU (anomalía: texto dice "infracción leve")
def multaPorcentajeSBUArt46_4 : PuntosBase := ⟨50000⟩ -- 5 SBU por producto distribuido
def multaPorcentajeSBUArt47_2 : PuntosBase := ⟨50000⟩ -- 5 SBU (remite erróneamente a Art. 8)
def multaPorcentajeSBUArt47_Resto : PuntosBase := ⟨100000⟩ -- 10 SBU

def sancionFaltaLeveArt45 (inf : InfraccionArt45) : ResultadoSancionLactea :=
  match inf with
  | .num1IncumplirConvocatoriaConsejo =>
    { gravedadNominal := .leve, etiquetaTextoLegal := .leve, aplicaLOSEP := true
    , multaPorcentajeSBU := ⟨0⟩, porCadaProductoDistribuido := false, admiteDecomisoODestruccion := false }
  | .num2IncumplirProcesamientoGradoAlimenticioOMuestra =>
    { gravedadNominal := .leve, etiquetaTextoLegal := .leve, aplicaLOSEP := false
    , multaPorcentajeSBU := multaPorcentajeSBUArt45_2, porCadaProductoDistribuido := false, admiteDecomisoODestruccion := false }
  | .num3ContaminacionOAdulteracionPrimariaPersonaNatural =>
    { gravedadNominal := .leve, etiquetaTextoLegal := .leve, aplicaLOSEP := false
    , multaPorcentajeSBU := multaPorcentajeSBUArt45_3, porCadaProductoDistribuido := false, admiteDecomisoODestruccion := false }

def sancionFaltaGraveArt46 (inf : InfraccionArt46) : ResultadoSancionLactea :=
  match inf with
  | .num1TransportistaSinRegistroTributario =>
    { gravedadNominal := .grave, etiquetaTextoLegal := .grave, aplicaLOSEP := false
    , multaPorcentajeSBU := multaPorcentajeSBUArt46_1, porCadaProductoDistribuido := false, admiteDecomisoODestruccion := false }
  | .num2IncumplirSanidadInocuidadArt8 =>
    { gravedadNominal := .grave, etiquetaTextoLegal := .grave, aplicaLOSEP := false
    , multaPorcentajeSBU := multaPorcentajeSBUArt46_2, porCadaProductoDistribuido := false, admiteDecomisoODestruccion := false }
  | .num3OmitirRegistroHatoCantidadOContramuestra =>
    -- Anomalía textual: ubicado en Art. 46 (faltas graves) con multa de 3 SBU, pero el texto dice "infracción leve"
    { gravedadNominal := .grave, etiquetaTextoLegal := .leve, aplicaLOSEP := false
    , multaPorcentajeSBU := multaPorcentajeSBUArt46_3, porCadaProductoDistribuido := false, admiteDecomisoODestruccion := false }
  | .num4IncumplirProporcionalidadPrecioPresentacion =>
    { gravedadNominal := .grave, etiquetaTextoLegal := .grave, aplicaLOSEP := false
    , multaPorcentajeSBU := multaPorcentajeSBUArt46_4, porCadaProductoDistribuido := true, admiteDecomisoODestruccion := false }

def sancionFaltaMuyGraveArt47 (inf : InfraccionArt47) : ResultadoSancionLactea :=
  match inf with
  | .num2SinNotificacionSanitariaOPermiso =>
    { gravedadNominal := .muyGrave, etiquetaTextoLegal := .muyGrave, aplicaLOSEP := false
    , multaPorcentajeSBU := multaPorcentajeSBUArt47_2, porCadaProductoDistribuido := false, admiteDecomisoODestruccion := true }
  | .num3IncumplirVigilanciaControlIndustrial
  | .num4IncumplirNormaFitoZoosanitariaAcopio
  | .num5IncumplirNormaSanitariaGranel
  | .num9ComercializarSueroLiquidoSinBPM
  | .num10EtiquetadoOPublicidadEnganosaOSueroIlegal =>
    { gravedadNominal := .muyGrave, etiquetaTextoLegal := .muyGrave, aplicaLOSEP := false
    , multaPorcentajeSBU := multaPorcentajeSBUArt47_Resto, porCadaProductoDistribuido := false, admiteDecomisoODestruccion := true }
  | .num1InfoEnganosaOFalsaSistema
  | .num6OmitirRegistroMensualPagoAcopioArt21
  | .num7IncumplirPrecioMinimoSustentacion
  | .num8OmitirRegistroMensualVolumenPagoArt27 =>
    { gravedadNominal := .muyGrave, etiquetaTextoLegal := .muyGrave, aplicaLOSEP := false
    , multaPorcentajeSBU := multaPorcentajeSBUArt47_Resto, porCadaProductoDistribuido := false, admiteDecomisoODestruccion := false }

def tieneAtenuanteArt41 (c : CircunstanciasInfraccion) : Bool :=
  c.sinSancionPreviaArt41 || c.evidencioVoluntariamenteArt41

def tieneAgravanteArt42 (c : CircunstanciasInfraccion) : Bool :=
  c.plenoConocimientoDaninoArt42 || c.infringioVariasDisposicionesArt42 || c.realizoDeliberadamenteArt42

def numeradorAgravanteArt42 : Nat := 4
def denominadorAgravanteArt42 : Nat := 3
def factorReincidenciaArt43 : Nat := 2

/-- Multa agravada del Art. 42: máxima prevista incrementada en un tercio (`4/3` en división única). -/
def multaConAgravanteArt42 (multaMaximaBps : PuntosBase) (agravada : Bool) : PuntosBase :=
  if agravada then ⟨(multaMaximaBps.valor * numeradorAgravanteArt42) / denominadorAgravanteArt42⟩
  else multaMaximaBps

/-- Sanción en caso de reincidencia del Art. 43: doble de la última sanción impuesta. -/
def multaPorReincidenciaArt43 (ultimaMultaBps : PuntosBase) (reincidente : Bool) : PuntosBase :=
  if reincidente then ⟨factorReincidenciaArt43 * ultimaMultaBps.valor⟩ else ultimaMultaBps

/-- Concurrencia de faltas del Art. 43: prevalece la falta más grave. -/
def gravedadPorConcurrenciaArt43 (g1 g2 : GravedadFalta) : GravedadFalta :=
  match g1, g2 with
  | .muyGrave, _ | _, .muyGrave => .muyGrave
  | .grave, _ | _, .grave => .grave
  | .leve, .leve => .leve

def destruccionPermitidaArt44 (s : TipoSancionArt44) : Bool :=
  match s with
  | .destruccion porVertimientoEnAgua => !porVertimientoEnAgua
  | _ => true

def destinoMultasCuentaUnicaTesoroArt40 (depositadaEnCuentaUnicaTesoro : Bool) : Bool :=
  depositadaEnCuentaUnicaTesoro

def esEntidadControlContrabandoYTicArt48_49 (e : EntidadCadenaLactea) : Bool :=
  match e with
  | .defensaNacional | .seguridadCiudadana | .policiaNacional | .senae | .mintel => true
  | _ => false

def procedeNormaSupletoriaDG1 (_ : NormaSupletoriaDG1) (vacioEnLeyEspecial : Bool) : Bool :=
  vacioEnLeyEspecial

-- Disposiciones Transitorias y Final
def plazoReglamentoDiasDT1 : Dias := ⟨180⟩
def plazoSocializacionRegistroDiasDT2 : Dias := ⟨60⟩
def plazoInicioRegistroDiasDT3 : Dias := ⟨90⟩
def plazoNormativaSueroEtiquetadoDiasDT4 : Dias := ⟨120⟩
def plazoProhibicionLechePolvoAniosDT5 : Anios := ⟨10⟩

def reglamentoEnPlazoDT1 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoReglamentoDiasDT1.valor)

def socializacionEnPlazoDT2 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoSocializacionRegistroDiasDT2.valor)

def inicioRegistroEnPlazoDT3 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoInicioRegistroDiasDT3.valor)

def normativaSueroEnPlazoDT4 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoNormativaSueroEtiquetadoDiasDT4.valor)

def importacionLechePolvoProhibidaDT5 (aniosDesdeVigencia : Anios) : Bool :=
  decide (aniosDesdeVigencia.valor < plazoProhibicionLechePolvoAniosDT5.valor)

def competenciaDeslealMasivaDR1 (afectacionMasivaOGen : Bool) : Bool :=
  afectacionMasivaOGen

def normativaAnteriorVigenteHastaDT1DD1 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoReglamentoDiasDT1.valor)

def leyVigenteDesdeRO_DFU (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 61/61 en orden exacto del corpus
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa
    , resumen := "Objeto declarativo: régimen legal para producción primaria, procesamiento, inocuidad y trazabilidad de la cadena láctea."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .no_operativa
    , resumen := "Principios y criterios constitucionales rectores (inclusión, precaución, gradualidad, trazabilidad)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .no_operativa
    , resumen := "Finalidades programáticas de fomento, inclusión, contratación pública preferencial y régimen sancionatorio."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .regla_determinista
    , resumen := "Orden público, obligatoriedad territorial y fomento de leche cruda de especies bovina, bufalina, caprina y ovina."
    , funcionesAsociadas := ["especieAmparadaArt4", "aplicacionTerritorialObligatoriaArt4"] }
  , { unidadId := "art-5", categoria := .definicion
    , resumen := "Glosario legal de 13 conceptos: Codex Alimentarius, leche cruda, cuarto de ordeño, centros de acopio, suero de leche, etc."
    , funcionesAsociadas := ["conceptoDefinidoArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista
    , resumen := "Autoridad Agraria Nacional (MAG) como rectora, reguladora, vigilante y sancionadora de la cadena láctea."
    , funcionesAsociadas := ["entidadRectoraProduccionPrimariaArt6_7"] }
  , { unidadId := "art-7", categoria := .regla_determinista
    , resumen := "Competencias del ente rector de Agricultura y Ganadería sobre políticas, registro informático y vigilancia del precio mínimo."
    , funcionesAsociadas := ["entidadRectoraProduccionPrimariaArt6_7"] }
  , { unidadId := "art-8", categoria := .regla_determinista
    , resumen := "Competencia técnica de AGROCALIDAD en sanidad animal e inocuidad primaria hasta la recepción industrial."
    , funcionesAsociadas := ["entidadInocuidadPrimariaYAcopioArt8"] }
  , { unidadId := "art-9", categoria := .regla_determinista
    , resumen := "Competencia del ente rector de Producción (MPCEIP) en desarrollo industrial y vigilancia de mercado."
    , funcionesAsociadas := ["entidadDesarrolloIndustrialArt9_34"] }
  , { unidadId := "art-10", categoria := .regla_determinista
    , resumen := "Competencia de Autoridad Sanitaria Nacional (MSP/ARCSA) en nutrición, notificación sanitaria y permisos de funcionamiento."
    , funcionesAsociadas := ["entidadNotificacionSanitariaArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista
    , resumen := "Competencia técnica del INIAP en investigación científica e innovación para el sector lechero."
    , funcionesAsociadas := ["entidadInvestigacionArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista
    , resumen := "Competencia del INEN en normalización, reglamentación técnica y metrología en el Sistema Ecuatoriano de la Calidad."
    , funcionesAsociadas := ["entidadCalidadNormalizacionArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista
    , resumen := "Creación del Consejo Nacional de la Leche (17 representaciones / 20 miembros), mayoría absoluta y voto dirimente."
    , funcionesAsociadas := ["cuposRepresentacionArt13", "totalMiembrosConsejoArt13", "mayoriaAbsolutaConsejoArt13", "decisionConsejoAprobadaArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista
    , resumen := "Atribuciones del Consejo Nacional de la Leche, secretaría en el MAG y 2 sesiones ordinarias anuales."
    , funcionesAsociadas := ["sesionesOrdinariasAnualesArt14", "cumpleSesionesOrdinariasAnualesArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista
    , resumen := "Coordinación interministerial y designación de representante territorial del sector primario."
    , funcionesAsociadas := ["entidadRectoraProduccionPrimariaArt6_7"] }
  , { unidadId := "art-16", categoria := .regla_mixta
    , resumen := "Competencias de la SCPM contra abuso de poder de mercado y engaño al consumidor en lácteos."
    , funcionesAsociadas := ["entidadCompetenciaMercadoArt16", "fronteraArt35PublicidadEnganosa"] }
  , { unidadId := "art-17", categoria := .regla_mixta
    , resumen := "Requisitos de ordeño higiénico, recipientes grado alimenticio y muestra de trazabilidad."
    , funcionesAsociadas := ["cumpleRecoleccionPrimariaArt17", "fronteraArt17MuestraInocuidad"] }
  , { unidadId := "art-18", categoria := .regla_determinista
    , resumen := "Requisitos del transporte de leche cruda: RUC tributario y registro en Sistema de Información MAG."
    , funcionesAsociadas := ["transporteHabilitadoArt18_19"] }
  , { unidadId := "art-19", categoria := .regla_determinista
    , resumen := "Obligaciones del transportista: verificar hato, registrar volumen transportado y tomar contramuestras."
    , funcionesAsociadas := ["transporteHabilitadoArt18_19"] }
  , { unidadId := "art-20", categoria := .regla_derrotable
    , resumen := "Centros de acopio bajo vigilancia fitozoosanitaria y autorización excepcional de leche pasteurizada al granel."
    , funcionesAsociadas := ["ventaLechePasteurizadaGranelPermitidaArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista
    , resumen := "Registro mensual obligatorio en el Sistema de Información sobre pago en finca y nómina de proveedores."
    , funcionesAsociadas := ["centroAcopioCumpleMensualArt21_27"] }
  , { unidadId := "art-22", categoria := .regla_determinista
    , resumen := "Cooperación entre MAG y Administración Tributaria (SRI) y verificación del sistema informático."
    , funcionesAsociadas := ["entidadCooperacionTributariaArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista
    , resumen := "Informe técnico de sustentación y obligatoriedad nacional de respetar el precio mínimo en finca."
    , funcionesAsociadas := ["cumplePagoSustentacionArt23_24"] }
  , { unidadId := "art-24", categoria := .regla_determinista
    , resumen := "Fórmula de indexación al 52,4 % del PVP de leche UHT funda 1000 ml, más calidad y prohibición de trasladar margen de acopio."
    , funcionesAsociadas := ["indexacionPrecioSustentacionBpsArt24", "precioMinimoSustentacionBaseCentavosArt24", "precioMinimoEnFincaConCalidadArt24", "cumplePagoSustentacionArt23_24"] }
  , { unidadId := "art-25", categoria := .regla_determinista
    , resumen := "Proporcionalidad directa de precios en presentaciones distintas a 1000 ml de leche UHT en funda."
    , funcionesAsociadas := ["volumenReferenciaUHTMlArt24_25", "precioProporcionalPresentacionCentavosArt25", "cumpleProporcionalidadPresentacionArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista
    , resumen := "Informes trimestrales (cada 3 meses) sobre denuncias de no pago y notificación a Fiscalía General del Estado."
    , funcionesAsociadas := ["periodicidadInformeDenunciasMesesArt26", "informeDenunciasEnPlazoArt26", "procedeNotificarFiscaliaArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista
    , resumen := "Registro mensual en centros de acopio (proveedor, volumen, pago) y sujeción a sanción penal/administrativa."
    , funcionesAsociadas := ["centroAcopioCumpleMensualArt21_27"] }
  , { unidadId := "art-28", categoria := .no_operativa
    , resumen := "Fomento programático al consumo de leche e inclusión de actores de economía popular y solidaria."
    , funcionesAsociadas := [] }
  , { unidadId := "art-29", categoria := .regla_determinista
    , resumen := "Control nutricional en programas gratuitos y exigencia de planta con BPM vigente para usar suero líquido."
    , funcionesAsociadas := ["comercializacionSueroLiquidoValidaArt29"] }
  , { unidadId := "art-30", categoria := .no_operativa
    , resumen := "Campañas de información, educación y comunicación nutricional con GADs y medios públicos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-31", categoria := .regla_determinista
    , resumen := "Prioridad en compra pública alimentaria a productores nacionales con criterio territorial."
    , funcionesAsociadas := ["compraPublicaAlimentariaPrioritariaArt31"] }
  , { unidadId := "art-32", categoria := .no_operativa
    , resumen := "Fomento programático a pequeños y medianos productores y asociatividad."
    , funcionesAsociadas := [] }
  , { unidadId := "art-33", categoria := .regla_determinista
    , resumen := "Créditos preferenciales (Art. 130 COMF / JPRF) para fines productivos primarios y preferencia en franja fronteriza de 40 km."
    , funcionesAsociadas := ["franjaFronterizaPreferenteKmArt33", "calificaCreditoPreferencialFronterizoArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista
    , resumen := "Coordinación MPCEIP–MAG para industrialización y exportación láctea."
    , funcionesAsociadas := ["entidadDesarrolloIndustrialArt9_34"] }
  , { unidadId := "art-35", categoria := .regla_mixta
    , resumen := "Prohibiciones expresas de adulteración primaria, etiquetado engañoso, leche cruda con aditivos y suero sin BPM."
    , funcionesAsociadas := ["productoAdmitidoArt35", "fronteraArt35PublicidadEnganosa"] }
  , { unidadId := "art-36", categoria := .regla_determinista
    , resumen := "Obligación de etiqueta/rótulo con especificación clara de contenido, valor nutricional y precio."
    , funcionesAsociadas := ["cumpleEtiquetadoArt36"] }
  , { unidadId := "art-37", categoria := .regla_determinista
    , resumen := "Remisión procedimental al régimen administrativo general (COA) para sustanciación, caducidad y prescripción."
    , funcionesAsociadas := ["procedeNormaSupletoriaDG1"] }
  , { unidadId := "art-38", categoria := .definicion
    , resumen := "Clasificación tripartita de faltas administrativas en leves, graves y muy graves."
    , funcionesAsociadas := ["gravedadPorConcurrenciaArt43"] }
  , { unidadId := "art-39", categoria := .regla_mixta
    , resumen := "Competencia sancionatoria del MAG con proporcionalidad, debido proceso y reducciones por reconocimiento."
    , funcionesAsociadas := ["entidadRectoraProduccionPrimariaArt6_7", "fronteraArt39Proporcionalidad"] }
  , { unidadId := "art-40", categoria := .regla_determinista
    , resumen := "Ingreso obligatorio de multas recaudadas a la Cuenta Única del Tesoro Nacional."
    , funcionesAsociadas := ["destinoMultasCuentaUnicaTesoroArt40"] }
  , { unidadId := "art-41", categoria := .definicion
    , resumen := "Catálogo de atenuantes: ausencia de sanción previa y evidencia voluntaria antes de daño mayor."
    , funcionesAsociadas := ["tieneAtenuanteArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista
    , resumen := "Agravantes (pleno conocimiento, pluralidad, deliberación) que incrementan la máxima sanción en un tercio."
    , funcionesAsociadas := ["tieneAgravanteArt42", "multaConAgravanteArt42"] }
  , { unidadId := "art-43", categoria := .regla_determinista
    , resumen := "Concurrencia (falta más grave) y reincidencia sancionada con el doble de la última resolución."
    , funcionesAsociadas := ["gravedadPorConcurrenciaArt43", "multaPorReincidenciaArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista
    , resumen := "Catálogo de sanciones administrativas y prohibición expresa de destrucción mediante vertimiento en fuentes de agua."
    , funcionesAsociadas := ["destruccionPermitidaArt44"] }
  , { unidadId := "art-45", categoria := .regla_determinista
    , resumen := "Faltas leves: LOSEP (convocatoria Consejo), 10 % SBU (recipientes/muestra) y 20 % SBU (contaminación persona natural)."
    , funcionesAsociadas := ["sancionFaltaLeveArt45", "multaPorcentajeSBUArt45_2", "multaPorcentajeSBUArt45_3"] }
  , { unidadId := "art-46", categoria := .regla_determinista
    , resumen := "Faltas graves (2, 3 y 5 SBU; incluye anomalía en num. 3 donde se denomina 'infracción leve' con multa de 3 SBU)."
    , funcionesAsociadas := ["sancionFaltaGraveArt46", "multaPorcentajeSBUArt46_1", "multaPorcentajeSBUArt46_2", "multaPorcentajeSBUArt46_3", "multaPorcentajeSBUArt46_4"] }
  , { unidadId := "art-47", categoria := .regla_determinista
    , resumen := "Faltas muy graves (10 SBU salvo num. 2 con 5 SBU y remisión errónea al Art. 8; decomiso/destrucción según tipo)."
    , funcionesAsociadas := ["sancionFaltaMuyGraveArt47", "multaPorcentajeSBUArt47_2", "multaPorcentajeSBUArt47_Resto"] }
  , { unidadId := "art-48", categoria := .regla_determinista
    , resumen := "Operativos permanentes anticontrabando y notificación penal ante presuntos delitos aduaneros."
    , funcionesAsociadas := ["esEntidadControlContrabandoYTicArt48_49"] }
  , { unidadId := "art-49", categoria := .regla_determinista
    , resumen := "Coordinación del ente rector de Telecomunicaciones (MINTEL) con MAG para validar datos del Sistema."
    , funcionesAsociadas := ["esEntidadControlContrabandoYTicArt48_49"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista
    , resumen := "Catálogo de 11 cuerpos normativos supletorios en lo no previsto expresamente."
    , funcionesAsociadas := ["procedeNormaSupletoriaDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista
    , resumen := "Elección de representantes ciudadanos al Consejo Nacional de la Leche según LOPC."
    , funcionesAsociadas := ["requiereEleccionConsejoCiudadanoDG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista
    , resumen := "Encargo coordinado de ejecución entre MAG, AGROCALIDAD, MPCEIP, MSP, ARCSA, SCPM, Defensa, Seguridad, SENAE, INIAP e INEN."
    , funcionesAsociadas := ["entidadRectoraProduccionPrimariaArt6_7"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista
    , resumen := "Apoyo complementario de la Policía Nacional en operativos y acciones de control."
    , funcionesAsociadas := ["esEntidadControlContrabandoYTicArt48_49"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista
    , resumen := "Plazo de 180 días desde la publicación en el RO para expedir el Reglamento."
    , funcionesAsociadas := ["plazoReglamentoDiasDT1", "reglamentoEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista
    , resumen := "Plazo de 60 días desde la publicación en el RO para socialización del registro obligatorio."
    , funcionesAsociadas := ["plazoSocializacionRegistroDiasDT2", "socializacionEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde la publicación en el RO para iniciar el registro obligatorio."
    , funcionesAsociadas := ["plazoInicioRegistroDiasDT3", "inicioRegistroEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista
    , resumen := "Plazo máximo de 120 días para normativa sanitaria sobre suero de leche y diferenciación en etiquetado."
    , funcionesAsociadas := ["plazoNormativaSueroEtiquetadoDiasDT4", "normativaSueroEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista
    , resumen := "Prohibición de importación de leche en polvo durante 10 años."
    , funcionesAsociadas := ["plazoProhibicionLechePolvoAniosDT5", "importacionLechePolvoProhibidaDT5"] }
  , { unidadId := "disposicion-reformatoria-primera", categoria := .regla_determinista
    , resumen := "Reforma al Art. 26 LORCPM: prohíbe competencia desleal masiva hacia usuarios y consumidores."
    , funcionesAsociadas := ["competenciaDeslealMasivaDR1"] }
  , { unidadId := "disposicion-derogatoria-unica", categoria := .regla_determinista
    , resumen := "Derogatoria expresa y vigencia transitoria de reglamentos previos hasta el vencimiento de los 180 días de la DT1."
    , funcionesAsociadas := ["normativaAnteriorVigenteHastaDT1DD1"] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO_DFU"] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales no tautológicos
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_precio_sustentacion_monotono_y_acotado_art24 :
    ∀ (p1 p2 : CentavosUSD),
      p1.valor ≤ p2.valor →
      (precioMinimoSustentacionBaseCentavosArt24 p1).valor ≤
        (precioMinimoSustentacionBaseCentavosArt24 p2).valor ∧
      (precioMinimoSustentacionBaseCentavosArt24 p1).valor ≤ p1.valor := by
  intro p1 p2 hle
  refine ⟨?_, ?_⟩
  · unfold precioMinimoSustentacionBaseCentavosArt24
    exact aplicarPuntosBase_monotono p1.valor p2.valor indexacionPrecioSustentacionBpsArt24 hle
  · unfold precioMinimoSustentacionBaseCentavosArt24 aplicarPuntosBase indexacionPrecioSustentacionBpsArt24
    dsimp
    omega

theorem thm_margen_acopio_nunca_trasladable_al_productor_art24 :
    ∀ (pvp bonif pagado : CentavosUSD),
      cumplePagoSustentacionArt23_24 pvp bonif pagado true = false := by
  intro pvp bonif pagado
  rfl

theorem thm_credito_fronterizo_art33_requiere_franja_40km :
    ∀ (prim : Bool) (dest : DestinoCreditoArt33) (km : Nat),
      calificaCreditoPreferencialFronterizoArt33 prim dest km = true →
      prim = true ∧ dest ≠ .otroDestinoNoPrimario ∧ km ≤ 40 := by
  intro prim dest km h
  unfold calificaCreditoPreferencialFronterizoArt33 franjaFronterizaPreferenteKmArt33 at h
  cases prim <;> cases dest <;> simp at h ⊢ <;> exact h

theorem thm_agravante_incrementa_sancion_art42 :
    ∀ (m : PuntosBase) (agr : Bool),
      m.valor ≤ (multaConAgravanteArt42 m agr).valor := by
  intro m agr
  cases agr with
  | false => exact Nat.le_refl _
  | true =>
    unfold multaConAgravanteArt42 numeradorAgravanteArt42 denominadorAgravanteArt42
    dsimp
    omega

theorem thm_reincidencia_duplica_sancion_art43 :
    ∀ (u : PuntosBase),
      (multaPorReincidenciaArt43 u true).valor = 2 * u.valor ∧
      (multaPorReincidenciaArt43 u false).valor = u.valor := by
  intro u
  exact ⟨rfl, rfl⟩

theorem thm_destruccion_por_vertimiento_hidrico_prohibida_art44 :
    destruccionPermitidaArt44 (.destruccion true) = false ∧
    destruccionPermitidaArt44 (.destruccion false) = true := by
  exact ⟨rfl, rfl⟩

/-- Anomalía normativa (Art. 46 num. 3): ubicado entre las faltas graves con multa de 3 SBU
    (superior al máximo de 20 % SBU del Art. 45), pero calificado textualmente como "infracción leve". -/
theorem thm_anomalia_art46_num3_etiqueta_leve_con_multa_grave :
    (sancionFaltaGraveArt46 .num3OmitirRegistroHatoCantidadOContramuestra).gravedadNominal = .grave ∧
    (sancionFaltaGraveArt46 .num3OmitirRegistroHatoCantidadOContramuestra).etiquetaTextoLegal = .leve ∧
    (sancionFaltaLeveArt45 .num3ContaminacionOAdulteracionPrimariaPersonaNatural).multaPorcentajeSBU.valor <
      (sancionFaltaGraveArt46 .num3OmitirRegistroHatoCantidadOContramuestra).multaPorcentajeSBU.valor := by
  decide

/-- Anomalía normativa (Art. 47 num. 2): tipifica falta muy grave sobre notificación sanitaria
    con multa de 5 SBU (mitad de los 10 SBU de los demás numerales) y remitiendo al Art. 8 en lugar del Art. 10. -/
theorem thm_anomalia_art47_num2_multa_mitad_del_resto :
    2 * (sancionFaltaMuyGraveArt47 .num2SinNotificacionSanitariaOPermiso).multaPorcentajeSBU.valor =
      (sancionFaltaMuyGraveArt47 .num1InfoEnganosaOFalsaSistema).multaPorcentajeSBU.valor := by
  decide

theorem thm_importacion_leche_polvo_prohibida_antes_10_anios_dt5 :
    ∀ (a : Anios),
      a.valor < 10 → importacionLechePolvoProhibidaDT5 a = true := by
  intro a ha
  unfold importacionLechePolvoProhibidaDT5 plazoProhibicionLechePolvoAniosDT5
  simp [ha]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Ámbito y definiciones (Arts. 4–12)
    especieAmparadaArt4 .bovina = true ∧
    especieAmparadaArt4 .otraEspecie = false ∧
    aplicacionTerritorialObligatoriaArt4 true true = true ∧
    conceptoDefinidoArt5 .sueroDeLeche = .industriaLactea ∧
    entidadRectoraProduccionPrimariaArt6_7 .mag = true ∧
    entidadInocuidadPrimariaYAcopioArt8 .agrocalidad = true ∧
    entidadDesarrolloIndustrialArt9_34 .mpceip = true ∧
    entidadNotificacionSanitariaArt10 .arcsa = true ∧
    entidadInvestigacionArt11 .iniap = true ∧
    entidadCalidadNormalizacionArt12 .inen = true ∧
    entidadCompetenciaMercadoArt16 .scpm = true ∧
    entidadCooperacionTributariaArt22 .sri = true ∧
    -- Consejo Nacional de la Leche (Arts. 13–14: 20 miembros, 11 mayoría, 2 sesiones)
    cuposRepresentacionArt13 .productorPrimario = 2 ∧
    cuposRepresentacionArt13 .sectorIndustrial = 2 ∧
    cuposRepresentacionArt13 .centroAcopio = 2 ∧
    cuposRepresentacionArt13 .magPresidencia = 1 ∧
    totalMiembrosConsejoArt13 = 20 ∧
    mayoriaAbsolutaConsejoArt13 = 11 ∧
    decisionConsejoAprobadaArt13 10 false = false ∧
    decisionConsejoAprobadaArt13 10 true = true ∧
    decisionConsejoAprobadaArt13 11 false = true ∧
    decisionConsejoAprobadaArt13 12 false = true ∧
    cumpleSesionesOrdinariasAnualesArt14 1 = false ∧
    cumpleSesionesOrdinariasAnualesArt14 2 = true ∧
    cumpleSesionesOrdinariasAnualesArt14 3 = true ∧
    -- Trazabilidad, transporte, acopio (Arts. 17–22)
    cumpleRecoleccionPrimariaArt17 .bufalina true true true = true ∧
    transporteHabilitadoArt18_19 true true true true true = true ∧
    ventaLechePasteurizadaGranelPermitidaArt20 (.lechePasteurizadaGranel true true) = true ∧
    ventaLechePasteurizadaGranelPermitidaArt20 (.lechePasteurizadaGranel true false) = false ∧
    centroAcopioCumpleMensualArt21_27 true true = true := by
  decide

example :
    -- Precio de sustentación 52,4 % (5240 bps) y proporcionalidad 1000 ml (Arts. 23–27)
    precioMinimoSustentacionBaseCentavosArt24 ⟨10000⟩ = ⟨5240⟩ ∧
    precioMinimoEnFincaConCalidadArt24 ⟨10000⟩ ⟨60⟩ = ⟨5300⟩ ∧
    cumplePagoSustentacionArt23_24 ⟨10000⟩ ⟨60⟩ ⟨5299⟩ false = false ∧
    cumplePagoSustentacionArt23_24 ⟨10000⟩ ⟨60⟩ ⟨5300⟩ false = true ∧
    cumplePagoSustentacionArt23_24 ⟨10000⟩ ⟨60⟩ ⟨5301⟩ false = true ∧
    precioProporcionalPresentacionCentavosArt25 ⟨100⟩ 500 = ⟨50⟩ ∧
    precioProporcionalPresentacionCentavosArt25 ⟨100⟩ 999 = ⟨99⟩ ∧
    precioProporcionalPresentacionCentavosArt25 ⟨100⟩ 1000 = ⟨100⟩ ∧
    precioProporcionalPresentacionCentavosArt25 ⟨100⟩ 1001 = ⟨100⟩ ∧
    cumpleProporcionalidadPresentacionArt25 ⟨100⟩ ⟨50⟩ 500 = true ∧
    cumpleProporcionalidadPresentacionArt25 ⟨100⟩ ⟨51⟩ 500 = false ∧
    informeDenunciasEnPlazoArt26 ⟨2⟩ = true ∧
    informeDenunciasEnPlazoArt26 ⟨3⟩ = true ∧
    informeDenunciasEnPlazoArt26 ⟨4⟩ = false ∧
    procedeNotificarFiscaliaArt26 true = true ∧
    -- Fomento, crédito fronterizo 40 km y prohibiciones (Arts. 29–36)
    comercializacionSueroLiquidoValidaArt29 (.alimentoConSueroLiquido false) = false ∧
    productoAdmitidoArt35 (.lecheCruda false) = true ∧
    productoAdmitidoArt35 (.lecheCruda true) = false ∧
    compraPublicaAlimentariaPrioritariaArt31 true true = true ∧
    calificaCreditoPreferencialFronterizoArt33 true .mejoramientoGeneticoAnimalesYPastos 39 = true ∧
    calificaCreditoPreferencialFronterizoArt33 true .mejoramientoGeneticoAnimalesYPastos 40 = true ∧
    calificaCreditoPreferencialFronterizoArt33 true .mejoramientoGeneticoAnimalesYPastos 41 = false ∧
    cumpleEtiquetadoArt36 true true true = true := by
  decide

example :
    -- Sanciones, atenuantes, agravantes 4/3, reincidencia 2x (Arts. 37–49)
    destinoMultasCuentaUnicaTesoroArt40 true = true ∧
    tieneAtenuanteArt41 ⟨true, false, false, false, false, false⟩ = true ∧
    tieneAgravanteArt42 ⟨false, false, true, false, false, false⟩ = true ∧
    (sancionFaltaLeveArt45 .num2IncumplirProcesamientoGradoAlimenticioOMuestra).multaPorcentajeSBU = ⟨1000⟩ ∧
    (sancionFaltaLeveArt45 .num3ContaminacionOAdulteracionPrimariaPersonaNatural).multaPorcentajeSBU = ⟨2000⟩ ∧
    (sancionFaltaGraveArt46 .num1TransportistaSinRegistroTributario).multaPorcentajeSBU = ⟨20000⟩ ∧
    (sancionFaltaGraveArt46 .num2IncumplirSanidadInocuidadArt8).multaPorcentajeSBU = ⟨30000⟩ ∧
    (sancionFaltaGraveArt46 .num3OmitirRegistroHatoCantidadOContramuestra).multaPorcentajeSBU = ⟨30000⟩ ∧
    (sancionFaltaGraveArt46 .num4IncumplirProporcionalidadPrecioPresentacion).multaPorcentajeSBU = ⟨50000⟩ ∧
    (sancionFaltaMuyGraveArt47 .num2SinNotificacionSanitariaOPermiso).multaPorcentajeSBU = ⟨50000⟩ ∧
    (sancionFaltaMuyGraveArt47 .num1InfoEnganosaOFalsaSistema).multaPorcentajeSBU = ⟨100000⟩ ∧
    multaConAgravanteArt42 ⟨30000⟩ true = ⟨40000⟩ ∧
    multaConAgravanteArt42 ⟨9000⟩ true = ⟨12000⟩ ∧
    multaPorReincidenciaArt43 ⟨30000⟩ true = ⟨60000⟩ ∧
    gravedadPorConcurrenciaArt43 .leve .grave = .grave ∧
    esEntidadControlContrabandoYTicArt48_49 .senae = true ∧
    procedeNormaSupletoriaDG1 .coa true = true ∧
    requiereEleccionConsejoCiudadanoDG2 .gadProvincial = true ∧
    -- Transitorias (180, 60, 90, 120 días; 10 años), Reformatoria y Derogatoria
    reglamentoEnPlazoDT1 ⟨179⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨180⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨181⟩ = false ∧
    socializacionEnPlazoDT2 ⟨59⟩ = true ∧
    socializacionEnPlazoDT2 ⟨60⟩ = true ∧
    socializacionEnPlazoDT2 ⟨61⟩ = false ∧
    inicioRegistroEnPlazoDT3 ⟨89⟩ = true ∧
    inicioRegistroEnPlazoDT3 ⟨90⟩ = true ∧
    inicioRegistroEnPlazoDT3 ⟨91⟩ = false ∧
    normativaSueroEnPlazoDT4 ⟨119⟩ = true ∧
    normativaSueroEnPlazoDT4 ⟨120⟩ = true ∧
    normativaSueroEnPlazoDT4 ⟨121⟩ = false ∧
    importacionLechePolvoProhibidaDT5 ⟨9⟩ = true ∧
    importacionLechePolvoProhibidaDT5 ⟨10⟩ = false ∧
    importacionLechePolvoProhibidaDT5 ⟨11⟩ = false ∧
    competenciaDeslealMasivaDR1 true = true ∧
    normativaAnteriorVigenteHastaDT1DD1 ⟨180⟩ = true ∧
    normativaAnteriorVigenteHastaDT1DD1 ⟨181⟩ = false ∧
    leyVigenteDesdeRO_DFU true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO_DFU true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_FomentarLaProduccionComercializacionIndust
