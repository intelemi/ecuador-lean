import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_DesarrolloDeLaAcuiculturaYPesca

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para el Desarrollo de la Acuicultura y Pesca**
(R.O. 187, Suplemento, 21-04-2020; 255/255 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 255 unidades oficiales (Arts. 1–229, Disposiciones Generales 1–7,
  Disposiciones Transitorias 1–14, Disposiciones Reformatorias 1–2, Disposiciones Derogatorias 1–2
  y Disposición Final Única).
- Documenta en código y teoremas las anomalías normativas reales detectadas:
  1. Remisión errónea en la Disposición Transitoria Octava al «artículo 15, numeral 27»
     (el Art. 15 regula el Consejo Consultivo sin numerales; la competencia de producción
     acuícola orgánica corresponde al Art. 14, numeral 28, mientras el numeral 27 trata de tasas).
  2. Tablas numéricas omitidas en el texto oficial extraído para los Arts. 208, 217, 218, 219,
     220 y 221 (se formalizan las reglas estructurales y rangos generales de los Arts. 207 y 215,
     explicitando la frontera de abstención sin fabricar valores de tabla ausentes).
  3. Tensión entre la prohibición general sancionada con 180 días en el Art. 225 (primera milla
     y ocho millas) y las actividades expresamente permitidas en los Arts. 102 y 104 (pesca
     artesanal dentro de las 8 millas y camarón pomada en zonas denominadas corralitos).
-/

namespace LeyesEc.Fase7B.NivelB.LO_DesarrolloDeLaAcuiculturaYPesca

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (255/255 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 255
  , fechaVigenciaDesde := 20200421
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20"
  , "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30"
  , "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40"
  , "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50"
  , "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60"
  , "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69", "art-70"
  , "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80"
  , "art-81", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87", "art-88", "art-89", "art-90"
  , "art-91", "art-92", "art-93", "art-94", "art-95", "art-96", "art-97", "art-98", "art-99", "art-100"
  , "art-101", "art-102", "art-103", "art-104", "art-105", "art-106", "art-107", "art-108", "art-109", "art-110"
  , "art-111", "art-112", "art-113", "art-114", "art-115", "art-116", "art-117", "art-118", "art-119", "art-120"
  , "art-121", "art-122", "art-123", "art-124", "art-125", "art-126", "art-127", "art-128", "art-129", "art-130"
  , "art-131", "art-132", "art-133", "art-134", "art-135", "art-136", "art-137", "art-138", "art-139", "art-140"
  , "art-141", "art-142", "art-143", "art-144", "art-145", "art-146", "art-147", "art-148", "art-149", "art-150"
  , "art-151", "art-152", "art-153", "art-154", "art-155", "art-156", "art-157", "art-158", "art-159", "art-160"
  , "art-161", "art-162", "art-163", "art-164", "art-165", "art-166", "art-167", "art-168", "art-169", "art-170"
  , "art-171", "art-172", "art-173", "art-174", "art-175", "art-176", "art-177", "art-178", "art-179", "art-180"
  , "art-181", "art-182", "art-183", "art-184", "art-185", "art-186", "art-187", "art-188", "art-189", "art-190"
  , "art-191", "art-192", "art-193", "art-194", "art-195", "art-196", "art-197", "art-198", "art-199", "art-200"
  , "art-201", "art-202", "art-203", "art-204", "art-205", "art-206", "art-207", "art-208", "art-209", "art-210"
  , "art-211", "art-212", "art-213", "art-214", "art-215", "art-216", "art-217", "art-218", "art-219", "art-220"
  , "art-221", "art-222", "art-223", "art-224", "art-225", "art-226", "art-227", "art-228", "art-229"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta"
  , "disposicion-general-septima", "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera"
  , "disposicion-transitoria-decima-segunda", "disposicion-transitoria-decima-tercera"
  , "disposicion-transitoria-decima-cuarta", "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda", "disposicion-derogatoria-primera"
  , "disposicion-derogatoria-segunda", "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive EspacioOperacionArt2 where
  | territorioNacional
  | areaProtegidaSNAP
  | reservaMarinaGalapagos
  | aguasTercerEstado
  | altaMarOrop
  deriving DecidableEq, Repr, BEq

inductive VinculoExtraterritorialArt2 where
  | banderaEcuatoriana
  | banderaExtranjeraAutorizadaEcuador
  | ecuatorianoEnNaveExtranjeraOApatrida
  | extranjeroSinVinculo
  deriving DecidableEq, Repr, BEq

inductive RegimenEspecialArt2 where
  | regimenGeneralLey
  | coordinacionAutoridadAmbientalSNAP
  | loregGalapagosArtesanal
  | sinJurisdiccionNacional
  deriving DecidableEq, Repr, BEq

inductive IntegranteSistemaArt11 where
  | enteRector
  | consejoConsultivo
  | institutoPublicoInvestigacion
  | autoridadAmbientalNacional
  | armadaDelEcuador
  | autoridadPortuariaYTransporte
  | gobiernoAutonomoDescentralizado
  | otraEntidadEjecutivaConvocada
  deriving DecidableEq, Repr, BEq

inductive FuenteFondoInvestigacionArt24 where
  | asignacionPresupuestariaExclusiva
  | cooperacionYDonacionesEspecificas
  | tasasMultasYVentaDecomisados
  deriving DecidableEq, Repr, BEq

inductive EtapaCadenaProductivaArt36 where
  | produccionPrimaria
  | transporte
  | procesamiento
  | fabricacionYComercializacion
  deriving DecidableEq, Repr, BEq

inductive TipoCertificadoSanitarioArt37 where
  | exportacionEstablecimientoHabilitado
  | calidadMercadoDestino
  | saludProductosAcuicolas
  | registroSanitarioUnificadoInsumos
  | importacionInsumosVeterinarios
  | informeLaboratorioEnsayos
  | conformidadAPPCCoHACCP
  | produccionOrganica
  deriving DecidableEq, Repr, BEq

inductive TipoIncentivoArt45 where
  | lineaCreditoBancaPublica
  | importacionMaquinariaEquiposEstado
  | incentivoTributarioInvestigacion
  | incentivoAmbiental
  | feriasProductivas
  | capacitacionAsistenciaTecnica
  | formacionProfesional
  | gravamenBienesPrenda
  deriving DecidableEq, Repr, BEq

inductive TipoAreaAcuicola where
  | tierrasPrivadas
  | zonaPlayaYBahia
  | zonaMarinaMaricultura
  | laboratorioReproduccion
  | tuberiaSuccionPlaya
  deriving DecidableEq, Repr, BEq

inductive TitularConcesionArt68 where
  | personaNatural
  | personaJuridica
  | organizacionSocial
  deriving DecidableEq, Repr, BEq

inductive CausalExtincionTierrasPrivadasArt62 where
  | ninguna
  | solicitudAutorizado
  | fallecimientoSinSucesores
  | fallecimientoConSucesoresHabilitados
  | insolvenciaOQuiebraJudicial
  | cancelacionRegistroMercantil
  | perdidaDominioOTenencia
  deriving DecidableEq, Repr, BEq

inductive CausalExtincionConcesionArt72 where
  | ninguna
  | vencimientoPlazo
  | solicitudConcesionario
  | fallecimientoSinSucesores
  | insolvenciaOQuiebra
  | abandonoDeclaradoUnAnioOExplotacionTercero
  | cancelacionRegistroMercantil
  | cesionSinAutorizacion
  | moraPagoAnualSuperaPlazo
  deriving DecidableEq, Repr, BEq

inductive ZonaPescaCosteraArt102_104 where
  | primeraMillaReproduccion
  | entreUnaYOchoMillasArtesanal
  | corralitoCamaronPomada
  | masAllaDeOchoMillas
  deriving DecidableEq, Repr, BEq

inductive ModalidadPescaArt102_104 where
  | artesanalExtractiva
  | industrialGeneral
  | industrialCamaronPomada
  | deportivaLineaOCana
  | buceoDeportivoNoExtractivo
  | buceoPulmon
  | mariculturaArtesanalAsignada
  | investigacionCientificaAutorizada
  | arteMasivoOMonofilamentoOLarveraOExplosivo
  deriving DecidableEq, Repr, BEq

inductive CategoriaPescadorArtesanalArt110 where
  | recolector
  | costero
  | oceanico
  | fluvial
  deriving DecidableEq, Repr, BEq

inductive TipoEmbarcacionPesca where
  | artesanal
  | industrial
  | investigacion
  | recreativaExtractiva
  deriving DecidableEq, Repr, BEq

inductive CausalNegativaPermisoArt136 where
  | ninguna
  | especieProtegidaSobreexplotadaORecuperacion
  | sinCuotaCupoORegistroOROP
  | autorizacionVigenteOtroTitular
  | listaINDNR
  | moraPecuniariaEnteRector
  | contrariaNormativaPesquera
  deriving DecidableEq, Repr, BEq

inductive CausalIncrementoBodegaArt144 where
  | incrementoSimpleProhibido
  | redireccionamientoEsfuerzoConInformeIPIAP
  | transferenciaOCesionCupoOROP
  | nuevasPesqueriasConEstudioIPIAP
  | pesqueriaOROPSinMoratoria
  deriving DecidableEq, Repr, BEq

inductive TipoProductoHarinaArt177 where
  | recursoAutorizadoConInformeIPIAP
  | rechazoCalidadOSubproductoConsumoHumano
  | recursoAptoConsumoHumanoDirecto
  | especieAmenazada
  deriving DecidableEq, Repr, BEq

inductive ModalidadComercioArt183_185 where
  | internoPersonaNaturalPesca
  | primeraVentaPescadorArtesanalConCarne
  | primeraVentaAcuicultorOLaboratorioAutorizado
  | externoExportacionConCertificado
  | restauranteOLocalTuristicoOMercadoAbastos
  deriving DecidableEq, Repr, BEq

inductive GravedadInfraccion where
  | leve
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

inductive ResultadoGraduacionArt192_194 where
  | minimoLegal
  | maximoLegal
  | ponderacionCriteriosArt192
  deriving DecidableEq, Repr, BEq

inductive ModalidadPagoVoluntarioArt229 where
  | dentroDeCincoDiasPostResolucion
  | reconocimientoEscritoPrevioResolucion
  | extemporaneoOImpugnado
  deriving DecidableEq, Repr, BEq

inductive NormaPreviaDerogada where
  | codificacionLeyPesca2005
  | leyConstitutivaINP1977
  | normaInferiorOIgualContraria
  | normaCompatible
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos y tablas ausentes)
-- ============================================================================

def fronteraArt4Principios : FormalisationBoundary :=
  { unidadId := "art-4"
  , conceptoIndeterminado :=
      "Enfoque precautorio (indicios suficientes sin certeza científica absoluta) y Enfoque Ecosistémico Pesquero"
  , motivoAbstencion :=
      "La suficiencia de indicios científicos y la ponderación de interdependencias ecológicas constituyen estándares técnicos abiertos."
  , autoridadInterprete := "Ente rector acuícola y pesquero con informe del IPIAP"
  }

def fronteraArt57FuncionSocial : FormalisationBoundary :=
  { unidadId := "art-57"
  , conceptoIndeterminado :=
      "Cumplimiento de la función social mediante variables productivas, no concentración y empleo"
  , motivoAbstencion :=
      "La ley difiere las variables y promedios de productividad por ecosistema de playa y bahía al reglamento."
  , autoridadInterprete := "Ente rector en materia acuícola y pesquera"
  }

def fronteraArt58FuncionAmbiental : FormalisationBoundary :=
  { unidadId := "art-58"
  , conceptoIndeterminado :=
      "Cumplimiento de la función ambiental y prácticas productivas sustentables en playa y bahía"
  , motivoAbstencion :=
      "Depende de parámetros técnicos de calidad ambiental y planes de manejo ambiental aprobados casuísticamente."
  , autoridadInterprete := "Ente rector previo informe de la Autoridad Ambiental Nacional"
  }

def fronteraArt192Graduacion : FormalisationBoundary :=
  { unidadId := "art-192"
  , conceptoIndeterminado :=
      "Ponderación motivada de gravedad, cuantificación de perjuicios, fragilidad ecosistémica y beneficio económico"
  , motivoAbstencion :=
      "Cuando concurren atenuantes y agravantes o no existe ninguna, la dosimetría dentro del rango legal es discrecional y motivada."
  , autoridadInterprete := "Ente rector en ejercicio de la potestad sancionadora (COA)"
  }

def fronteraArt208TablaAcuicola : FormalisationBoundary :=
  { unidadId := "art-208"
  , conceptoIndeterminado :=
      "Tabla específica de multas acuícolas en SBU remitida por el texto ('expresa la siguiente tabla:')"
  , motivoAbstencion :=
      "El texto oficial del corpus omite las celdas numéricas de la tabla del Art. 208; solo el rango general 1–100 SBU del Art. 207 consta en el texto."
  , autoridadInterprete := "Registro Oficial / Ente rector sancionador dentro del rango del Art. 207"
  }

def fronteraArt217TablaArtesanal : FormalisationBoundary :=
  { unidadId := "art-217"
  , conceptoIndeterminado :=
      "Tabla específica de multas en SBU para pesca artesanal ('de conformidad con la siguiente tabla:')"
  , motivoAbstencion :=
      "El texto oficial del corpus omite la tabla del Art. 217; rige el marco general de 1–1500 SBU del Art. 215."
  , autoridadInterprete := "Registro Oficial / Ente rector sancionador dentro del rango del Art. 215"
  }

def fronteraArt218TablaIndustrial : FormalisationBoundary :=
  { unidadId := "art-218"
  , conceptoIndeterminado :=
      "Tabla de rangos de SBU para embarcaciones industriales ('dentro de los siguientes rangos')"
  , motivoAbstencion :=
      "El texto oficial del corpus omite los subrangos tabulares del Art. 218; rige el marco general de 1–1500 SBU del Art. 215."
  , autoridadInterprete := "Registro Oficial / Ente rector sancionador dentro del rango del Art. 215"
  }

def fronteraArt219SuspensionEmbarcacion : FormalisationBoundary :=
  { unidadId := "art-219"
  , conceptoIndeterminado :=
      "Tabla de días de suspensión temporal a embarcaciones ('de acuerdo con la siguiente tabla:')"
  , motivoAbstencion :=
      "El texto del corpus omite los días exactos de la tabla del Art. 219; sí consta la regla estructural potestativa vs obligatoria."
  , autoridadInterprete := "Registro Oficial / Ente rector sancionador"
  }

def fronteraArt220TablaProcesamiento : FormalisationBoundary :=
  { unidadId := "art-220"
  , conceptoIndeterminado :=
      "Tabla de multas en SBU para establecimientos de procesamiento y comercialización"
  , motivoAbstencion :=
      "El texto oficial del corpus omite la tabla del Art. 220; rige el marco general de 1–1500 SBU del Art. 215."
  , autoridadInterprete := "Registro Oficial / Ente rector sancionador"
  }

def fronteraArt221SuspensionLinea : FormalisationBoundary :=
  { unidadId := "art-221"
  , conceptoIndeterminado :=
      "Tabla de días de suspensión temporal a líneas de producción"
  , motivoAbstencion :=
      "El texto del corpus omite los días exactos de la tabla del Art. 221; sí consta la regla estructural potestativa vs obligatoria."
  , autoridadInterprete := "Registro Oficial / Ente rector sancionador"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Título Preliminar (Arts. 2, 4, 5, 7, 8, 9)
def regimenAplicacionArt2
    (espacio : EspacioOperacionArt2) (vinculo : VinculoExtraterritorialArt2)
    (esPescaArtesanal : Bool) : RegimenEspecialArt2 :=
  match espacio with
  | .territorioNacional => .regimenGeneralLey
  | .areaProtegidaSNAP => .coordinacionAutoridadAmbientalSNAP
  | .reservaMarinaGalapagos =>
      if esPescaArtesanal then .loregGalapagosArtesanal else .regimenGeneralLey
  | .aguasTercerEstado =>
      match vinculo with
      | .banderaEcuatoriana => .regimenGeneralLey
      | .ecuatorianoEnNaveExtranjeraOApatrida => .regimenGeneralLey
      | _ => .sinJurisdiccionNacional
  | .altaMarOrop =>
      match vinculo with
      | .extranjeroSinVinculo => .sinJurisdiccionNacional
      | _ => .regimenGeneralLey

def esBienNacionalRecursoArt5 (objetoDeCultivoAcuicola : Bool) : Bool :=
  !objetoDeCultivoAcuicola

def millasMarTerritorialArt7 : Nat := 12

def dentroMarTerritorialArt7 (millasDesdeLineaBase : Nat) : Bool :=
  decide (millasDesdeLineaBase ≤ millasMarTerritorialArt7)

def cicloNodalCentesimasAnioArt7 : Nat := 1861

def cumpleCicloNodalPlayaBahiaArt7 (aniosCentesimas : Nat) : Bool :=
  decide (aniosCentesimas ≥ cicloNodalCentesimasAnioArt7)

def aplicaEnZonaAdyacenteZEEArt9
    (especieTranszonalOMigratoriaOAsociada : Bool) (enAreaProtegidaSNAP : Bool) : Bool :=
  especieTranszonalOMigratoriaOAsociada || enAreaProtegidaSNAP

-- Título I: Institucionalidad, Investigación, Fondo, Información, Sanidad y Ambiente (Arts. 11–41)
def esIntegranteSistemaArt11 (i : IntegranteSistemaArt11) (convocadoEnteRector : Bool) : Bool :=
  match i with
  | .otraEntidadEjecutivaConvocada => convocadoEnteRector
  | _ => true

def resolucionSistemaObligatoriaArt11 (emitidaPorSistema : Bool) : Bool :=
  emitidaPorSistema

def potestadEnteRectorArt13 (esEnteRectorDesignado : Bool) : Bool :=
  esEnteRectorDesignado

def requiereInformeTecnicoVinculanteArt18 (esMedidaOrdenamientoONuevaEspecie : Bool) : Bool :=
  esMedidaOrdenamientoONuevaEspecie

def periodicidadSesionesDirectorioMesesArt19 : Meses := ⟨3⟩
def minimoMiembrosConvocaExtraordinariaArt19 : Nat := 2

def sesionDirectorioValidaArt19
    (esOrdinaria : Bool) (mesesDesdeUltima : Meses)
    (solicitaDirector : Bool) (miembrosSolicitantes : Nat) : Bool :=
  if esOrdinaria then
    decide (mesesDesdeUltima.valor ≥ periodicidadSesionesDirectorioMesesArt19.valor)
  else
    solicitaDirector || decide (miembrosSolicitantes ≥ minimoMiembrosConvocaExtraordinariaArt19)

def experienciaMinimaDirectorEjecutivoArt20 : Anios := ⟨5⟩

def cumpleRequisitosDirectorEjecutivoArt20
    (aniosExperiencia : Anios) (tituloTercerOCuartoNivelAfin : Bool) : Bool :=
  decide (aniosExperiencia.valor ≥ experienciaMinimaDirectorEjecutivoArt20.valor) &&
  tituloTercerOCuartoNivelAfin

def periodicidadInformeAvanceDirectorArt21 : Meses := ⟨3⟩

def informeAvanceDirectorEnPlazoArt21 (mesesTranscurridos : Meses) : Bool :=
  decide (mesesTranscurridos.valor ≤ periodicidadInformeAvanceDirectorArt21.valor)

def fuenteValidaFondoArt24 (f : FuenteFondoInvestigacionArt24) (finEspecifico : Bool) : Bool :=
  match f with
  | .asignacionPresupuestariaExclusiva => finEspecifico
  | .cooperacionYDonacionesEspecificas => finEspecifico
  | .tasasMultasYVentaDecomisados => true

def destinoFondoValidoArt25 (soloObjetivoPlanInvestigacion : Bool) : Bool :=
  soloObjetivoPlanInvestigacion

def accesoSistemaInformacionArt27 (esIntegranteSistema : Bool) (existeConvenioPrevio : Bool) : Bool :=
  esIntegranteSistema && existeConvenioPrevio

def requiereHabilitacionSanitariaArt33 (actividadEnCadena : Bool) : Bool :=
  actividadEnCadena

def cumpleTrazabilidadEstablecimientoArt34
    (identificaProveedores : Bool) (identificaDesembarqueOCosecha : Bool)
    (documentaMovilizacion : Bool) : Bool :=
  identificaProveedores && identificaDesembarqueOCosecha && documentaMovilizacion

def etapaSujetaDebidaDiligenciaArt36 (_e : EtapaCadenaProductivaArt36) : Bool := true

def enteRectorEmiteCertificadoArt37 (_c : TipoCertificadoSanitarioArt37) : Bool := true

def requiereAutorizacionAmbientalArt41 (consultaPreviaInformada : Bool) (permisoAmbiental : Bool) : Bool :=
  consultaPreviaInformada && permisoAmbiental

-- Título II: Incentivos (Arts. 45–52)
def esIncentivoLegalArt45 (_t : TipoIncentivoArt45) : Bool := true

def elegibleCreditoPreferencialArt46
    (esAcuiculturaOPescaArtesanal : Bool) (destinoFlotaOValorAgregadoOMaricultura : Bool) : Bool :=
  esAcuiculturaOPescaArtesanal && destinoFlotaOValorAgregadoOMaricultura

def prendaSobreCultivosValidaArt51
    (tieneTituloHabilitante : Bool) (inscritaRegistroPublico : Bool) : Bool :=
  tieneTituloHabilitante && inscritaRegistroPublico

def incumplimientoIncentivoSancionableArt52 (incumpleObjetivo : Bool) : Bool :=
  incumpleObjetivo

-- Título III: Sector Acuícola (Arts. 53–94)
def actividadAcuicolaAutorizadaArt53_56 (tieneTituloHabilitante : Bool) : Bool :=
  tieneTituloHabilitante

def aperturaEspeciesExoticasAutorizableArt54
    (informeIPIAP : Bool) (informeAutoridadAmbiental : Bool) : Bool :=
  informeIPIAP && informeAutoridadAmbiental

def vigenciaAutorizacionTierrasPrivadasArt60 (plazoIndefinido : Bool) : Bool :=
  plazoIndefinido

def autorizacionTierrasPrivadasVigenteArt62 (c : CausalExtincionTierrasPrivadasArt62) : Bool :=
  match c with
  | .ninguna => true
  | .fallecimientoConSucesoresHabilitados => true
  | _ => false

def concesionNuevaPlayaBahiaPermitidaArt63 (esRegularizacionReglamentaria : Bool) : Bool :=
  esRegularizacionReglamentaria

def plazoConcesionPlayaBahiaArt65 : Anios := ⟨20⟩

def areaRenovablePlayaBahiaArt65 (hectareasConcedidas hectareasExplotadas : Nat) : Nat :=
  min hectareasConcedidas hectareasExplotadas

def plazoMaximoConcesionPlayaBahiaArt65 (aniosSolicitados : Anios) : Bool :=
  decide (aniosSolicitados.valor ≤ plazoConcesionPlayaBahiaArt65.valor)

def anioMinimoCesionPlayaBahiaArt66 : Anios := ⟨2⟩

def cesionConcesionPlayaBahiaPermitidaArt66
    (aniosDesdeAcuerdo : Anios) (autorizacionPrevia : Bool) (pagoTasaCedente : Bool) : Bool :=
  decide (aniosDesdeAcuerdo.valor ≥ anioMinimoCesionPlayaBahiaArt66.valor) &&
  autorizacionPrevia && pagoTasaCedente

def topeHectareasPersonaNaturalArt68 : Nat := 250
def topeHectareasPersonaJuridicaOOrgArt68 : Nat := 1000

def extensionPermitidaPlayaBahiaArt68 (titular : TitularConcesionArt68) (hectareas : Nat) : Bool :=
  match titular with
  | .personaNatural => decide (hectareas ≤ topeHectareasPersonaNaturalArt68)
  | .personaJuridica => decide (hectareas ≤ topeHectareasPersonaJuridicaOOrgArt68)
  | .organizacionSocial => decide (hectareas ≤ topeHectareasPersonaJuridicaOOrgArt68)

def plazoRegularizacionVinculadosArt69 : Dias := ⟨180⟩
def topeConsolidadoVinculadosArt69 : Nat := 3000

def consolidacionVinculadosValidaArt69
    (diasDesdeNotificacion : Dias) (hectareasTotales : Nat) (autorizadoEnteRector : Bool) : Bool :=
  autorizadoEnteRector &&
  decide (diasDesdeNotificacion.valor ≤ plazoRegularizacionVinculadosArt69.valor) &&
  decide (hectareasTotales ≤ topeConsolidadoVinculadosArt69)

def abandonoConcesionAniosArt72 : Anios := ⟨1⟩
def moraPagoConcesionDiasArt72 : Dias := ⟨90⟩

def concesionPlayaBahiaSeExtingueArt72
    (c : CausalExtincionConcesionArt72) (aniosAbandono : Anios) (diasMoraPago : Dias) : Bool :=
  match c with
  | .ninguna => false
  | .abandonoDeclaradoUnAnioOExplotacionTercero =>
      decide (aniosAbandono.valor ≥ abandonoConcesionAniosArt72.valor)
  | .moraPagoAnualSuperaPlazo =>
      decide (diasMoraPago.valor > moraPagoConcesionDiasArt72.valor)
  | _ => true

def destinoAreaRevertidaArt73 (dentroSNAPPosteriorDeclaratoria : Bool) : String :=
  if dentroSNAPPosteriorDeclaratoria then "autoridad-ambiental-restauracion"
  else "concurso-publico-fondo-camaroneras"

def plazoConcesionMarinaArt75 : Anios := ⟨20⟩

def concesionMarinaEnPlazoArt75 (anios : Anios) : Bool :=
  decide (anios.valor ≤ plazoConcesionMarinaArt75.valor)

def cultivoMarinoPermitidoArt77_79
    (enZIAMZonificada : Bool) (materialNoDeterioraEcosistema : Bool) : Bool :=
  enZIAMZonificada && materialNoDeterioraEcosistema

def cumpleObligacionMariculturaArt80_84
    (notificaCambiosOFugas : Bool) (redCercoSiNoNativa : Bool) (senalizacionArmada : Bool) : Bool :=
  notificaCambiosOFugas && redCercoSiNoNativa && senalizacionArmada

def vigenciaLaboratorioArt86 : Anios := ⟨20⟩
def plazoConcesionTuberiaArt87 : Anios := ⟨20⟩

def laboratorioYTuberiaVigentesArt86_88
    (aniosLab aniosTuberia : Anios) (extinguidaAutorizacionLab : Bool) (directorTecnicoAfin : Bool) : Bool :=
  !extinguidaAutorizacionLab &&
  directorTecnicoAfin &&
  decide (aniosLab.valor ≤ vigenciaLaboratorioArt86.valor) &&
  decide (aniosTuberia.valor ≤ plazoConcesionTuberiaArt87.valor)

def validezContratoTraspasoAcuicolaArt93
    (autorizacionPreviaEnteRector : Bool) (inscritoRegistroAcuicola : Bool) : Bool :=
  autorizacionPreviaEnteRector && inscritoRegistroAcuicola

-- Título IV: Sector Pesquero (Arts. 95–172)
def requiereTituloHabilitantePescaArt95 (pagoTasaPrevia : Bool) (tituloEmitido : Bool) : Bool :=
  pagoTasaPrevia && tituloEmitido

def operacionEnVedaPermitidaArt98_99
    (enVeda : Bool) (productoAlmacenadoOImportadoOCrucero : Bool) (autorizacionEnteRector : Bool) : Bool :=
  if !enVeda then true
  else productoAlmacenadoOImportadoOCrucero && autorizacionEnteRector

def millaReservaReproduccionArt102 : Nat := 1
def millasZonaPescaArtesanalArt104 : Nat := 8

def clasificaZonaCosteraArt102_104 (millasDesdeBajamar : Nat) : ZonaPescaCosteraArt102_104 :=
  if millasDesdeBajamar ≤ millaReservaReproduccionArt102 then .primeraMillaReproduccion
  else if millasDesdeBajamar ≤ millasZonaPescaArtesanalArt104 then .entreUnaYOchoMillasArtesanal
  else .masAllaDeOchoMillas

def actividadPermitidaEnZonaArt102_104
    (zona : ZonaPescaCosteraArt102_104) (mod : ModalidadPescaArt102_104) : Bool :=
  match zona with
  | .primeraMillaReproduccion =>
      match mod with
      | .artesanalExtractiva => true
      | .deportivaLineaOCana => true
      | .buceoDeportivoNoExtractivo => true
      | .buceoPulmon => true
      | .mariculturaArtesanalAsignada => true
      | .investigacionCientificaAutorizada => true
      | _ => false
  | .entreUnaYOchoMillasArtesanal =>
      match mod with
      | .artesanalExtractiva => true
      | .mariculturaArtesanalAsignada => true
      | .investigacionCientificaAutorizada => true
      | _ => false
  | .corralitoCamaronPomada =>
      match mod with
      | .industrialCamaronPomada => true
      | .artesanalExtractiva => true
      | .investigacionCientificaAutorizada => true
      | _ => false
  | .masAllaDeOchoMillas =>
      match mod with
      | .arteMasivoOMonofilamentoOLarveraOExplosivo => false
      | _ => true

def pescaArtesanalReservadaNacionalesArt108 (esNacional : Bool) (tienePermiso : Bool) : Bool :=
  esNacional && tienePermiso

def tripulacionSolidariaNaveMenorArt111 (usaCapitanTitulado : Bool) : Bool :=
  !usaCapitanTitulado

def zarpeArtesanalPermitidoArt112_113
    (dispositivoSatelitalOperativo : Bool) (descargaEnPuertoAutorizado : Bool) : Bool :=
  dispositivoSatelitalOperativo && descargaEnPuertoAutorizado

def llevaDocumentosABordoArt116 (autorizacion permisoAnual bitacora : Bool) : Bool :=
  autorizacion && permisoAnual && bitacora

def plazoEntregaResultadosInvestigacionMesesArt120 : Meses := ⟨3⟩

def entregaResultadosInvestigacionEnPlazoArt120 (mesesDesdeFin : Meses) : Bool :=
  decide (mesesDesdeFin.valor ≤ plazoEntregaResultadosInvestigacionMesesArt120.valor)

def pescaDeportivaArponValidaArt124 (autorizadaYRegistrada : Bool) : Bool :=
  autorizadaYRegistrada

def periodoRenovacionIndustrialAniosArt129 : Anios := ⟨1⟩
def periodoRenovacionArtesanalAniosArt129 : Anios := ⟨2⟩

def permisoPescaVigenteArt129 (tipo : TipoEmbarcacionPesca) (aniosDesdeEmision : Anios) : Bool :=
  match tipo with
  | .industrial => decide (aniosDesdeEmision.valor ≤ periodoRenovacionIndustrialAniosArt129.valor)
  | .artesanal => decide (aniosDesdeEmision.valor ≤ periodoRenovacionArtesanalAniosArt129.valor)
  | _ => decide (aniosDesdeEmision.valor ≤ periodoRenovacionIndustrialAniosArt129.valor)

def plazoCulminacionConstruccionOImportacionArt133 : Anios := ⟨3⟩

def construccionOImportacionEnPlazoArt133 (aniosTranscurridos : Anios) : Bool :=
  decide (aniosTranscurridos.valor ≤ plazoCulminacionConstruccionOImportacionArt133.valor)

def sustitucionNaveValidaArt135
    (capacidadNuevaM3 capacidadOriginalM3 : Nat) (bodegasExcedentesSelladas : Bool)
    (bajaNaveReemplazada : Bool) : Bool :=
  bajaNaveReemplazada &&
  (decide (capacidadNuevaM3 ≤ capacidadOriginalM3) || bodegasExcedentesSelladas)

def permisoNegadoArt136 (c : CausalNegativaPermisoArt136) : Bool :=
  match c with
  | .ninguna => false
  | _ => true

def plazoInactividadExtincionArt137 : Anios := ⟨2⟩

def permisoExtinguidoPorInactividadArt137 (aniosInactividad : Anios) (justificado : Bool) : Bool :=
  !justificado && decide (aniosInactividad.valor ≥ plazoInactividadExtincionArt137.valor)

def permisoSinEfectoArt138 (sancionadaINDNR : Bool) (listaINDNR : Bool) (infoFalsaArmador : Bool) : Bool :=
  sancionadaINDNR || listaINDNR || infoFalsaArmador

def incrementoCapacidadBodegaPermitidoArt144 (c : CausalIncrementoBodegaArt144) : Bool :=
  match c with
  | .incrementoSimpleProhibido => false
  | _ => true

def importacionPescaValidaArt146 (certificadoCapturaValidado : Bool) (origenINDNR : Bool) : Bool :=
  certificadoCapturaValidado && !origenINDNR

def capturaIncidentalLegalArt149_150
    (volumenIncidental limitePermisibilidad : Nat) (especieAmenazadaProhibida : Bool) : Bool :=
  !especieAmenazadaProhibida && decide (volumenIncidental ≤ limitePermisibilidad)

def actividadElasmobranquiosProhibidaArt152_153
    (esTiburonMantaOEspecieProhibida : Bool) : Bool :=
  esTiburonMantaOEspecieProhibida

def plazoMaximoFletamentoAniosArt155 : Anios := ⟨5⟩

def fletamentoNaveExtranjeraValidoArt155
    (informeTecnicoFavorable : Bool) (aniosPlazo : Anios) : Bool :=
  informeTecnicoFavorable && decide (aniosPlazo.valor ≤ plazoMaximoFletamentoAniosArt155.valor)

def transbordoPermitidoArt165
    (enPuertoAutorizadoConInspectorYPermiso : Bool)
    (facultadoOROPConObservador : Bool) (casoFortuitoProbado : Bool) : Bool :=
  enPuertoAutorizadoConInspectorYPermiso || facultadoOROPConObservador || casoFortuitoProbado

def transitoZonaRestringidaPermitidoArt166 (artesEstibadas : Bool) (notificadoEnteRector : Bool) : Bool :=
  artesEstibadas && notificadoEnteRector

def requiereRastreoSatelitalArt168 (dispositivoAvaladoActivo : Bool) : Bool :=
  dispositivoAvaladoActivo

-- Título V: Procesamiento, Comercialización y Conexas (Arts. 173–187)
def autorizacionProcesamientoValidaArt173_175
    (plantaAutorizada : Bool) (cumpleCondiciones : Bool) : Bool :=
  plantaAutorizada && cumpleCondiciones

def aptoParaHarinaOAceiteArt177 (tipo : TipoProductoHarinaArt177) : Bool :=
  match tipo with
  | .recursoAutorizadoConInformeIPIAP => true
  | .rechazoCalidadOSubproductoConsumoHumano => true
  | .recursoAptoConsumoHumanoDirecto => false
  | .especieAmenazada => false

def responsabilidadCopackingPlantaArt179
    (enPlantaProcesadora : Bool) (desviacionCalidadProcesamiento : Bool) : Bool :=
  enPlantaProcesadora || desviacionCalidadProcesamiento

def importacionNoMenosExigenteArt181 (cumpleEstandaresNacionales : Bool) : Bool :=
  cumpleEstandaresNacionales

def comercializacionHabilitadaArt182_185
    (mod : ModalidadComercioArt183_185) (tieneAutorizacionOCarneOCertificado : Bool) : Bool :=
  match mod with
  | .restauranteOLocalTuristicoOMercadoAbastos => true
  | _ => tieneAutorizacionOCarneOCertificado

-- Título VI: Régimen Sancionatorio (Arts. 188–229)
def graduacionSancionArt192_194
    (existenAtenuantes existenAgravantes : Bool) : ResultadoGraduacionArt192_194 :=
  if existenAtenuantes && !existenAgravantes then .minimoLegal
  else if existenAgravantes && !existenAtenuantes then .maximoLegal
  else .ponderacionCriteriosArt192

def plazoReincidenciaAgravanteAniosArt194 : Anios := ⟨1⟩

def esReincidenciaAgravanteArt194 (aniosDesdeUltimaInfraccion : Anios) : Bool :=
  decide (aniosDesdeUltimaInfraccion.valor ≤ plazoReincidenciaAgravanteAniosArt194.valor)

def minimoSBUAcuicolaArt207 : SBU := ⟨1⟩
def maximoSBUAcuicolaArt207 : SBU := ⟨100⟩
def suspensionReincidenciaAcuicolaDiasArt207 : Dias := ⟨30⟩
def ventanaReincidenciaAcuicolaDiasArt207 : Dias := ⟨365⟩
def umbralRevocatoriaMuyGravesArt207 : Nat := 4
def umbralConcurrenciaGravesMuyGraveArt207 : Nat := 3

def multaAcuicolaEnRangoArt207 (multa : SBU) : Bool :=
  decide (minimoSBUAcuicolaArt207.cantidad ≤ multa.cantidad &&
          multa.cantidad ≤ maximoSBUAcuicolaArt207.cantidad)

def aplicaSuspensionReincidenciaAcuicolaArt207
    (esGraveOMuyGrave : Bool) (diasDesdeAnterior : Dias) : Dias :=
  if esGraveOMuyGrave && decide (diasDesdeAnterior.valor ≤ ventanaReincidenciaAcuicolaDiasArt207.valor)
  then suspensionReincidenciaAcuicolaDiasArt207
  else ⟨0⟩

def aplicaRevocatoriaAcuicolaArt207 (faltasMuyGravesEn365Dias : Nat) (diasVentana : Dias) : Bool :=
  decide (diasVentana.valor ≤ ventanaReincidenciaAcuicolaDiasArt207.valor) &&
  decide (faltasMuyGravesEn365Dias ≥ umbralRevocatoriaMuyGravesArt207)

def gravedadEfectivaAcuicolaArt207 (base : GravedadInfraccion) (cantidadGravesConcurrentes : Nat) : GravedadInfraccion :=
  match base with
  | .muyGrave => .muyGrave
  | .grave =>
      if decide (cantidadGravesConcurrentes ≥ umbralConcurrenciaGravesMuyGraveArt207)
      then .muyGrave
      else .grave
  | .leve => .leve

def clausuraOrigenNoJustificadoDiasArt209 : Dias := ⟨10⟩
def clausuraReiteracionDiasArt209 : Dias := ⟨30⟩

def diasClausuraAcuicolaArt209 (esReiteracion : Bool) : Dias :=
  if esReiteracion then clausuraReiteracionDiasArt209 else clausuraOrigenNoJustificadoDiasArt209

def procedeDecomisoAcuicolaArt210
    (sinRegistroSanitario sinGuiaOOrigen insumoProhibido incumpleSanidad proveedorNoAutorizado : Bool) : Bool :=
  sinRegistroSanitario || sinGuiaOOrigen || insumoProhibido || incumpleSanidad || proveedorNoAutorizado

def minimoSBUPesqueroArt215 : SBU := ⟨1⟩
def maximoSBUPesqueroArt215 : SBU := ⟨1500⟩

def multaPesqueraEnRangoArt215 (multa : SBU) : Bool :=
  decide (minimoSBUPesqueroArt215.cantidad ≤ multa.cantidad &&
          multa.cantidad ≤ maximoSBUPesqueroArt215.cantidad)

def tasaMultaCapitanBpsArt216 : PuntosBase := ⟨1000⟩
def suspensionCapitanMuyGraveMinMesesArt216 : Meses := ⟨1⟩
def suspensionCapitanMuyGraveMaxMesesArt216 : Meses := ⟨3⟩
def suspensionCapitanReincidenciaMinMesesArt216 : Meses := ⟨6⟩
def suspensionCapitanReincidenciaMaxMesesArt216 : Meses := ⟨12⟩

def multaCapitanCentavosArt216 (multaArmadorCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase multaArmadorCentavos.valor tasaMultaCapitanBpsArt216⟩

def suspensionCapitanEnRangoArt216 (esReincidencia : Bool) (meses : Meses) : Bool :=
  if esReincidencia then
    decide (suspensionCapitanReincidenciaMinMesesArt216.valor ≤ meses.valor &&
            meses.valor ≤ suspensionCapitanReincidenciaMaxMesesArt216.valor)
  else
    decide (suspensionCapitanMuyGraveMinMesesArt216.valor ≤ meses.valor &&
            meses.valor ≤ suspensionCapitanMuyGraveMaxMesesArt216.valor)

def suspensionObligatoriaArt219_221 (gravedad : GravedadInfraccion) (reincidenciaGrave : Bool) : Bool :=
  match gravedad with
  | .muyGrave => true
  | .grave => reincidenciaGrave
  | .leve => false

def diasAdicionalesIncumplirSuspensionArt222 : Dias := ⟨90⟩

def diasSuspensionPorIncumplimientoArt222 (diasPrevios : Dias) : Dias :=
  ⟨diasPrevios.valor + diasAdicionalesIncumplirSuspensionArt222.valor⟩

def suspensionZonaReservaArt225 : Dias := ⟨180⟩

def sancionPescaEnZonaReservaArt225 (enPrimeraOchoMillas : Bool) : Dias :=
  if enPrimeraOchoMillas then suspensionZonaReservaArt225 else ⟨0⟩

def ventanaSinSancionPagoVoluntarioAniosArt229 : Anios := ⟨2⟩
def plazoPagoVoluntarioDiasArt229 : Dias := ⟨5⟩
def descuentoPagoVoluntario25BpsArt229 : PuntosBase := ⟨2500⟩
def descuentoPagoVoluntario50BpsArt229 : PuntosBase := ⟨5000⟩

def montoAPagarConReduccionArt229
    (multaCentavos : CentavosUSD) (esInfraccionLeve noImpugnada : Bool)
    (aniosSinResolucionFirme : Anios) (modalidad : ModalidadPagoVoluntarioArt229)
    (diasPago : Dias) : CentavosUSD :=
  if !esInfraccionLeve || !noImpugnada ||
     !decide (aniosSinResolucionFirme.valor ≥ ventanaSinSancionPagoVoluntarioAniosArt229.valor)
  then multaCentavos
  else
    match modalidad with
    | .dentroDeCincoDiasPostResolucion =>
        if decide (diasPago.valor ≤ plazoPagoVoluntarioDiasArt229.valor)
        then ⟨multaCentavos.valor - aplicarPuntosBase multaCentavos.valor descuentoPagoVoluntario25BpsArt229⟩
        else multaCentavos
    | .reconocimientoEscritoPrevioResolucion =>
        ⟨multaCentavos.valor - aplicarPuntosBase multaCentavos.valor descuentoPagoVoluntario50BpsArt229⟩
    | .extemporaneoOImpugnado => multaCentavos

-- Disposiciones Generales (DG 1–7)
def maxGradoConsanguinidadInhabilidadDG1 : Nat := 4
def maxGradoAfinidadInhabilidadDG1 : Nat := 2

def tieneInhabilidadConflictoInteresDG1
    (esVinculadoDirecto : Bool) (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  esVinculadoDirecto ||
  decide (0 < gradoConsanguinidad && gradoConsanguinidad ≤ maxGradoConsanguinidadInhabilidadDG1) ||
  decide (0 < gradoAfinidad && gradoAfinidad ≤ maxGradoAfinidadInhabilidadDG1)

def ingresoPuertoBuqueExtranjeroPermitidoDG2 (enListaINDNR : Bool) (autorizadoEnteRector : Bool) : Bool :=
  !enListaINDNR && autorizadoEnteRector

def tasaReduccionIRReinversionBpsDG7 : PuntosBase := ⟨1000⟩

def reduccionIRReinversionInvestigacionDG7
    (impuestoRentaCentavos : CentavosUSD) (reinversionAcreditadaSenescytYPrioritaria : Bool) : CentavosUSD :=
  if reinversionAcreditadaSenescytYPrioritaria
  then ⟨aplicarPuntosBase impuestoRentaCentavos.valor tasaReduccionIRReinversionBpsDG7⟩
  else ⟨0⟩

-- Disposiciones Transitorias (DT 1–14)
def plazoReglamentoDT1 : Meses := ⟨6⟩
def plazoAsignacionFondoDT2 : Meses := ⟨6⟩
def plazoPlanInvestigacion2020DT3 : Meses := ⟨5⟩
def plazoCensoNacionalDT4 : Meses := ⟨18⟩
def plazoCategorizacionIndustrialDT5 : Meses := ⟨6⟩
def plazoCategorizacionArtesanalPostCensoDT5 : Meses := ⟨6⟩
def plazoNormativaSecundariaDT6 : Meses := ⟨6⟩
def plazoUnidadControlDT7 : Dias := ⟨60⟩
def plazoAsuncionOrganicaAgrocalidadDT8 : Meses := ⟨24⟩
def plazoCMSArtesanalDT9 : Meses := ⟨24⟩
def plazoTotalSatelitalYSeguroDT10 : Anios := ⟨2⟩
def periodicidadInformeAvanceDT10 : Meses := ⟨6⟩
def avanceSemestralMinimoBpsDT10 : PuntosBase := ⟨2500⟩
def plazoProyectoRenovacionFlotaDT11 : Meses := ⟨12⟩
def plazoSoftwareTrazabilidadDT12 : Dias := ⟨120⟩
def periodicidadInformeAsambleaDT13 : Meses := ⟨6⟩
def duracionInformesAsambleaDT13 : Anios := ⟨3⟩
def plazoRegulacionCFNDT14 : Dias := ⟨30⟩
def plazoTramiteBeneficiarioCFNDT14 : Dias := ⟨180⟩

def cumplePlazosTransitoriosMesesDT1_6_8_9_11
    (mRegl mFondo mPlan mCenso mCatInd mCatArt mNormSec mOrg mCms mFlota : Meses) : Bool :=
  decide (mRegl.valor ≤ plazoReglamentoDT1.valor) &&
  decide (mFondo.valor ≤ plazoAsignacionFondoDT2.valor) &&
  decide (mPlan.valor ≤ plazoPlanInvestigacion2020DT3.valor) &&
  decide (mCenso.valor ≤ plazoCensoNacionalDT4.valor) &&
  decide (mCatInd.valor ≤ plazoCategorizacionIndustrialDT5.valor) &&
  decide (mCatArt.valor ≤ plazoCategorizacionArtesanalPostCensoDT5.valor) &&
  decide (mNormSec.valor ≤ plazoNormativaSecundariaDT6.valor) &&
  decide (mOrg.valor ≤ plazoAsuncionOrganicaAgrocalidadDT8.valor) &&
  decide (mCms.valor ≤ plazoCMSArtesanalDT9.valor) &&
  decide (mFlota.valor ≤ plazoProyectoRenovacionFlotaDT11.valor)

def cumpleTransitoriasDiasYReportesDT7_10_12_13_14
    (dUnidad : Dias) (aniosDT10 : Anios) (mesesInfDT10 : Meses) (avanceBps : PuntosBase)
    (dSoftware : Dias) (mesesInfAsam : Meses) (aniosAsam : Anios)
    (dCFN dBenef : Dias) : Bool :=
  decide (dUnidad.valor ≤ plazoUnidadControlDT7.valor) &&
  decide (aniosDT10.valor ≤ plazoTotalSatelitalYSeguroDT10.valor) &&
  decide (mesesInfDT10.valor ≤ periodicidadInformeAvanceDT10.valor) &&
  decide (avanceBps.valor ≥ avanceSemestralMinimoBpsDT10.valor) &&
  decide (dSoftware.valor ≤ plazoSoftwareTrazabilidadDT12.valor) &&
  decide (mesesInfAsam.valor ≤ periodicidadInformeAsambleaDT13.valor) &&
  decide (aniosAsam.valor ≤ duracionInformesAsambleaDT13.valor) &&
  decide (dCFN.valor ≤ plazoRegulacionCFNDT14.valor) &&
  decide (dBenef.valor ≤ plazoTramiteBeneficiarioCFNDT14.valor)

/-- Verifica la anomalía de remisión en DT8: la competencia orgánica está en Art. 14 num. 28,
    no en Art. 15 num. 27 (Art. 15 es Consejo Consultivo y Art. 14 num. 27 es tasas). -/
def remisionOrganicaRealArt14Num28 (articuloCitado numeralCitado : Nat) : Bool :=
  decide (articuloCitado == 14 && numeralCitado == 28)

-- Reformatorias, Derogatorias y Final Única
def aplicaReformaCOOTAD554Ref1 (esActividadAcuicolaOPesquera : Bool) : Bool :=
  esActividadAcuicolaOPesquera

def exceptuadoTasaPuertosRef2 (gestionaCargaYEmbarcacionesPropias : Bool) (percibeIngresosUso : Bool) : Bool :=
  gestionaCargaYEmbarcacionesPropias && !percibeIngresosUso

def normaPreviaVigenteTrasDerogatorias (n : NormaPreviaDerogada) (peldano : Peldano425) : Bool :=
  match n with
  | .codificacionLeyPesca2005 => false
  | .leyConstitutivaINP1977 => false
  | .normaInferiorOIgualContraria =>
      match peldano with
      | .constitucion => true
      | .tratadoConvenioInternacional => true
      | _ => false
  | .normaCompatible => true

def fechaVigenciaLeyDFU : FechaCalendario := ⟨2020, 4, 21⟩

def leyAcuiculturaVigenteEnFechaDFU (f : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU f

-- ============================================================================
-- 5. Clasificación exhaustiva 255/255
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa
    , resumen := "Objeto declarativo: régimen jurídico integral para desarrollo sostenible acuícola y pesquero."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .regla_derrotable
    , resumen := "Ámbito jurisdiccional nacional, SNAP, Galápagos (LOREG) y atribución extraterritorial por bandera o nacionalidad."
    , funcionesAsociadas := ["regimenAplicacionArt2"] }
  , { unidadId := "art-3", categoria := .no_operativa
    , resumen := "Fines programáticos de la Ley."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .estandar_abierto
        { unidadId := "art-4"
        , conceptoIndeterminado := "Enfoque precautorio y Enfoque Ecosistémico Pesquero"
        , motivoAbstencion := "Suficiencia de indicios científicos e interdependencias ecosistémicas requieren evaluación técnica casuística."
        , autoridadInterprete := "Ente rector acuícola y pesquero con informe del IPIAP" }
    , resumen := "Principios rectores incluyendo gobernanza, sostenibilidad, solidaridad, enfoque precautorio y EEP."
    , funcionesAsociadas := ["fronteraArt4Principios"] }
  , { unidadId := "art-5", categoria := .regla_derrotable
    , resumen := "Recursos hidrobiológicos como bienes nacionales, salvo los cultivados en reproducción/cría."
    , funcionesAsociadas := ["esBienNacionalRecursoArt5"] }
  , { unidadId := "art-6", categoria := .no_operativa
    , resumen := "Cláusula habilitante facultativa para recibir fondos de cooperación internacional."
    , funcionesAsociadas := [] }
  , { unidadId := "art-7", categoria := .definicion
    , resumen := "66 definiciones legales técnicas (incl. mar territorial 12 millas y ciclo nodal 18.61 años)."
    , funcionesAsociadas := ["dentroMarTerritorialArt7", "cumpleCicloNodalPlayaBahiaArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista
    , resumen := "Elaboración del Plan Nacional de Ordenamiento y definición de áreas de protección por Autoridad Ambiental."
    , funcionesAsociadas := ["regimenAplicacionArt2"] }
  , { unidadId := "art-9", categoria := .regla_determinista
    , resumen := "Extensión de conservación a zona adyacente a la ZEE (transzonales/migratorios) y criterios en SNAP."
    , funcionesAsociadas := ["aplicaEnZonaAdyacenteZEEArt9"] }
  , { unidadId := "art-10", categoria := .definicion
    , resumen := "Definición del Sistema Nacional de Acuicultura y Pesca."
    , funcionesAsociadas := ["esIntegranteSistemaArt11"] }
  , { unidadId := "art-11", categoria := .regla_determinista
    , resumen := "Conformación institucional del Sistema Nacional y carácter obligatorio de sus resoluciones."
    , funcionesAsociadas := ["esIntegranteSistemaArt11", "resolucionSistemaObligatoriaArt11"] }
  , { unidadId := "art-12", categoria := .no_operativa
    , resumen := "Mandato programático de coordinación interinstitucional para evitar duplicidad."
    , funcionesAsociadas := [] }
  , { unidadId := "art-13", categoria := .regla_determinista
    , resumen := "Designación del ministerio del ramo como ente rector con potestad sancionatoria y coactiva."
    , funcionesAsociadas := ["potestadEnteRectorArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista
    , resumen := "29 competencias del ente rector (incl. ordenamiento, concesiones, sanidad, coactiva y producción orgánica num. 28)."
    , funcionesAsociadas := ["potestadEnteRectorArt13", "remisionOrganicaRealArt14Num28"] }
  , { unidadId := "art-15", categoria := .regla_determinista
    , resumen := "Consejo Consultivo como instancia de asesoramiento con recomendaciones no vinculantes."
    , funcionesAsociadas := ["esIntegranteSistemaArt11"] }
  , { unidadId := "art-16", categoria := .regla_determinista
    , resumen := "Integración equitativa y carácter honorífico de los miembros del Consejo Consultivo."
    , funcionesAsociadas := ["esIntegranteSistemaArt11"] }
  , { unidadId := "art-17", categoria := .definicion
    , resumen := "Naturaleza jurídica pública y autónoma del Instituto Público de Investigación (IPIAP)."
    , funcionesAsociadas := ["requiereInformeTecnicoVinculanteArt18"] }
  , { unidadId := "art-18", categoria := .regla_determinista
    , resumen := "Atribuciones del IPIAP y carácter vinculante de sus informes técnico-científicos para el ente rector."
    , funcionesAsociadas := ["requiereInformeTecnicoVinculanteArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista
    , resumen := "Sesiones ordinarias del Directorio cada 3 meses y extraordinarias por Director o >= 2 miembros."
    , funcionesAsociadas := ["sesionDirectorioValidaArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista
    , resumen := "Requisitos del Director Ejecutivo: mínimo 5 años de experiencia y título afín de 3er o 4to nivel."
    , funcionesAsociadas := ["cumpleRequisitosDirectorEjecutivoArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista
    , resumen := "Atribuciones del Director Ejecutivo incluyendo informe de avance trimestral (3 meses)."
    , funcionesAsociadas := ["informeAvanceDirectorEnPlazoArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista
    , resumen := "Custodia y administración conjunta del banco nacional de recursos genéticos hidrobiológicos."
    , funcionesAsociadas := ["requiereInformeTecnicoVinculanteArt18"] }
  , { unidadId := "art-23", categoria := .definicion
    , resumen := "Creación del Fondo Nacional de Investigación Acuícola y Pesquero."
    , funcionesAsociadas := ["destinoFondoValidoArt25"] }
  , { unidadId := "art-24", categoria := .regla_determinista
    , resumen := "Fuentes de financiamiento del Fondo (asignación exclusiva, cooperación/donaciones, tasas, multas y decomisos)."
    , funcionesAsociadas := ["fuenteValidaFondoArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista
    , resumen := "Administración del Fondo por el ente rector con destinación exclusiva a su objeto."
    , funcionesAsociadas := ["destinoFondoValidoArt25"] }
  , { unidadId := "art-26", categoria := .definicion
    , resumen := "Creación del Sistema Nacional de Información Acuícola y Pesquero."
    , funcionesAsociadas := ["accesoSistemaInformacionArt27"] }
  , { unidadId := "art-27", categoria := .regla_determinista
    , resumen := "Administración del Sistema de Información y acceso por entidades del Sistema previo convenio."
    , funcionesAsociadas := ["accesoSistemaInformacionArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista
    , resumen := "Contenido obligatorio del Sistema de Información (estadística, autorizaciones, catastro, ciencia)."
    , funcionesAsociadas := ["accesoSistemaInformacionArt27"] }
  , { unidadId := "art-29", categoria := .regla_determinista
    , resumen := "Ente rector como autoridad sanitaria y de sanidad animal en acuicultura y pesca."
    , funcionesAsociadas := ["requiereHabilitacionSanitariaArt33"] }
  , { unidadId := "art-30", categoria := .regla_determinista
    , resumen := "Ámbito sanitario aplicable a cultivos, insumos y productos de consumo humano directo e indirecto."
    , funcionesAsociadas := ["requiereHabilitacionSanitariaArt33"] }
  , { unidadId := "art-31", categoria := .regla_determinista
    , resumen := "Ejecución de Planes Nacionales de Control Sanitario, Monitoreo de Residuos y Contaminantes."
    , funcionesAsociadas := ["requiereHabilitacionSanitariaArt33"] }
  , { unidadId := "art-32", categoria := .regla_determinista
    , resumen := "Plan Nacional de Sanidad Animal Acuícola (vigilancia, contingencias, bioseguridad)."
    , funcionesAsociadas := ["requiereHabilitacionSanitariaArt33"] }
  , { unidadId := "art-33", categoria := .regla_determinista
    , resumen := "Obligatoriedad de habilitación sanitaria e inclusión en el listado oficial público."
    , funcionesAsociadas := ["requiereHabilitacionSanitariaArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista
    , resumen := "Deberes de trazabilidad sanitaria de proveedores, materias primas, desembarques y transporte."
    , funcionesAsociadas := ["cumpleTrazabilidadEstablecimientoArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista
    , resumen := "Protocolos de los Planes Nacionales y soporte en laboratorios oficiales o autorizados."
    , funcionesAsociadas := ["requiereHabilitacionSanitariaArt33"] }
  , { unidadId := "art-36", categoria := .regla_determinista
    , resumen := "Definición de las 4 etapas de la cadena productiva y deber de debida diligencia."
    , funcionesAsociadas := ["etapaSujetaDebidaDiligenciaArt36"] }
  , { unidadId := "art-37", categoria := .regla_determinista
    , resumen := "Competencia exclusiva del ente rector para emitir certificados sanitarios, HACCP y orgánicos."
    , funcionesAsociadas := ["enteRectorEmiteCertificadoArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista
    , resumen := "Coordinación con el Sistema Nacional de la Calidad para certificación e inocuidad."
    , funcionesAsociadas := ["enteRectorEmiteCertificadoArt37"] }
  , { unidadId := "art-39", categoria := .regla_determinista
    , resumen := "Homologación normativa internacional y medidas de cuarentena sanitaria."
    , funcionesAsociadas := ["requiereHabilitacionSanitariaArt33"] }
  , { unidadId := "art-40", categoria := .no_operativa
    , resumen := "Mandato programático de coordinación con autoridades de seguridad pública."
    , funcionesAsociadas := [] }
  , { unidadId := "art-41", categoria := .regla_determinista
    , resumen := "Control ambiental coordinado, consulta previa a la comunidad y exigencia de autorización ambiental."
    , funcionesAsociadas := ["requiereAutorizacionAmbientalArt41"] }
  , { unidadId := "art-42", categoria := .no_operativa
    , resumen := "Declaración general de fomento de políticas de incentivos acuícolas y pesqueros."
    , funcionesAsociadas := [] }
  , { unidadId := "art-43", categoria := .no_operativa
    , resumen := "Lineamientos generales para evaluación objetiva y verificable de incentivos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-44", categoria := .no_operativa
    , resumen := "Remisión al reglamento para criterios de diseño y otorgamiento de incentivos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-45", categoria := .regla_determinista
    , resumen := "Catálogo legal de tipos de incentivos acuícolas y pesqueros."
    , funcionesAsociadas := ["esIncentivoLegalArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista
    , resumen := "Líneas de crédito preferenciales en Banca Pública para acuicultura y pesca artesanal."
    , funcionesAsociadas := ["elegibleCreditoPreferencialArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista
    , resumen := "Incentivos ambientales por innovación y producción sostenible en coordinación con Autoridad Ambiental."
    , funcionesAsociadas := ["esIncentivoLegalArt45"] }
  , { unidadId := "art-48", categoria := .no_operativa
    , resumen := "Promoción declarativa de ferias productivas del sector."
    , funcionesAsociadas := [] }
  , { unidadId := "art-49", categoria := .no_operativa
    , resumen := "Programas gratuitos de capacitación continua con la Secretaría de Cualificaciones."
    , funcionesAsociadas := [] }
  , { unidadId := "art-50", categoria := .no_operativa
    , resumen := "Fomento de carreras técnicas junto a la entidad rectora de educación superior."
    , funcionesAsociadas := [] }
  , { unidadId := "art-51", categoria := .regla_determinista
    , resumen := "Propiedad sobre cultivos, prenda agrícola y gravámenes sobre naves/bienes con inscripción registral."
    , funcionesAsociadas := ["prendaSobreCultivosValidaArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista
    , resumen := "Seguimiento y sanción por incumplimiento de objetivos de incentivos otorgados."
    , funcionesAsociadas := ["incumplimientoIncentivoSancionableArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista
    , resumen := "Exigencia general de título habilitante para ejercer la actividad acuícola en todas sus fases."
    , funcionesAsociadas := ["actividadAcuicolaAutorizadaArt53_56"] }
  , { unidadId := "art-54", categoria := .regla_determinista
    , resumen := "Zonificación acuícola y requisito de informes de IPIAP y autoridad ambiental para especies exóticas."
    , funcionesAsociadas := ["aperturaEspeciesExoticasAutorizableArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista
    , resumen := "Obligación de trazabilidad documentada y sistematizada en cada eslabón."
    , funcionesAsociadas := ["cumpleTrazabilidadEstablecimientoArt34"] }
  , { unidadId := "art-56", categoria := .regla_determinista
    , resumen := "Autorización previa del ente rector para reproducción, cría y cultivo."
    , funcionesAsociadas := ["actividadAcuicolaAutorizadaArt53_56"] }
  , { unidadId := "art-57", categoria := .estandar_abierto
        { unidadId := "art-57"
        , conceptoIndeterminado := "Cumplimiento de la función social en concesiones de playa y bahía"
        , motivoAbstencion := "Las variables de producción, productividad y no concentración se difieren al reglamento por ecosistema."
        , autoridadInterprete := "Ente rector en materia acuícola y pesquera" }
    , resumen := "Requisitos cualitativos de función social para concesiones en zonas de playa y bahía."
    , funcionesAsociadas := ["fronteraArt57FuncionSocial"] }
  , { unidadId := "art-58", categoria := .estandar_abierto
        { unidadId := "art-58"
        , conceptoIndeterminado := "Cumplimiento de la función ambiental en concesiones de playa y bahía"
        , motivoAbstencion := "Depende de parámetros técnicos ambientales y planes de manejo aprobados por la Autoridad Ambiental."
        , autoridadInterprete := "Ente rector previo informe de la Autoridad Ambiental Nacional" }
    , resumen := "Requisitos de función ambiental e informe previo de la Autoridad Ambiental para determinar incumplimiento."
    , funcionesAsociadas := ["fronteraArt58FuncionAmbiental"] }
  , { unidadId := "art-59", categoria := .regla_determinista
    , resumen := "Solicitud de autorización para acuicultura en tierras privadas por propietarios o legítimos tenedores."
    , funcionesAsociadas := ["actividadAcuicolaAutorizadaArt53_56"] }
  , { unidadId := "art-60", categoria := .regla_determinista
    , resumen := "Plazo indefinido para autorizaciones de acuicultura artesanal, comercial e investigativa en tierras privadas."
    , funcionesAsociadas := ["vigenciaAutorizacionTierrasPrivadasArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista
    , resumen := "Obligaciones de los autorizados en tierras privadas (estudio técnico, agua/ambiente, informar traspaso)."
    , funcionesAsociadas := ["actividadAcuicolaAutorizadaArt53_56"] }
  , { unidadId := "art-62", categoria := .regla_derrotable
    , resumen := "Causales de extinción de autorización en tierras privadas (salvo sucesores que modifiquen el título)."
    , funcionesAsociadas := ["autorizacionTierrasPrivadasVigenteArt62"] }
  , { unidadId := "art-63", categoria := .regla_derrotable
    , resumen := "Competencia única del ente rector para concesiones de playa/bahía y prohibición de nuevas salvo regularización."
    , funcionesAsociadas := ["concesionNuevaPlayaBahiaPermitidaArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista
    , resumen := "Asociación de concesionarios de playa y bahía con autorización del ente rector."
    , funcionesAsociadas := ["validezContratoTraspasoAcuicolaArt93"] }
  , { unidadId := "art-65", categoria := .regla_determinista
    , resumen := "Plazo de 20 años renovables de concesión de playa y bahía, limitado al área efectivamente explotada."
    , funcionesAsociadas := ["plazoConcesionPlayaBahiaArt65", "areaRenovablePlayaBahiaArt65", "plazoMaximoConcesionPlayaBahiaArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista
    , resumen := "Cesión de derechos de concesión permitida a partir del segundo año (2 años) previa autorización y pago de tasa."
    , funcionesAsociadas := ["anioMinimoCesionPlayaBahiaArt66", "cesionConcesionPlayaBahiaPermitidaArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista
    , resumen := "Deber de pago anual de tasa de ocupación bajo sanción de terminación."
    , funcionesAsociadas := ["concesionPlayaBahiaSeExtingueArt72"] }
  , { unidadId := "art-68", categoria := .regla_determinista
    , resumen := "Topes de extensión en playa y bahía (1000 ha personas jurídicas/orgs; 250 ha naturales) y servidumbre de paso."
    , funcionesAsociadas := ["topeHectareasPersonaNaturalArt68", "topeHectareasPersonaJuridicaOOrgArt68", "extensionPermitidaPlayaBahiaArt68"] }
  , { unidadId := "art-69", categoria := .regla_determinista
    , resumen := "Consolidación de concesionarios vinculados dentro de 180 días hasta máximo 3000 hectáreas."
    , funcionesAsociadas := ["plazoRegularizacionVinculadosArt69", "topeConsolidadoVinculadosArt69", "consolidacionVinculadosValidaArt69"] }
  , { unidadId := "art-70", categoria := .regla_derrotable
    , resumen := "Remisión a criterios de vinculación tributaria (LORTI) con prueba en contrario y notificación de asociaciones."
    , funcionesAsociadas := ["consolidacionVinculadosValidaArt69"] }
  , { unidadId := "art-71", categoria := .regla_determinista
    , resumen := "Obligaciones generales de los concesionarios de zonas de playa y bahía."
    , funcionesAsociadas := ["actividadAcuicolaAutorizadaArt53_56"] }
  , { unidadId := "art-72", categoria := .regla_determinista
    , resumen := "8 causales de extinción y reversión (incl. abandono por 1 año y mora > 90 días desde aviso de cobro)."
    , funcionesAsociadas := ["abandonoConcesionAniosArt72", "moraPagoConcesionDiasArt72", "concesionPlayaBahiaSeExtingueArt72"] }
  , { unidadId := "art-73", categoria := .regla_derrotable
    , resumen := "Fondo de Camaroneras: concurso público para áreas revertidas, salvo restauración en SNAP si posteriores a declaratoria."
    , funcionesAsociadas := ["destinoAreaRevertidaArt73"] }
  , { unidadId := "art-74", categoria := .regla_determinista
    , resumen := "Requisito de concesión de ocupación para acuicultura en zonas marinas."
    , funcionesAsociadas := ["concesionMarinaEnPlazoArt75"] }
  , { unidadId := "art-75", categoria := .regla_determinista
    , resumen := "Plazo de 20 años renovables para concesiones marinas y notificación de asociaciones."
    , funcionesAsociadas := ["plazoConcesionMarinaArt75", "concesionMarinaEnPlazoArt75"] }
  , { unidadId := "art-76", categoria := .regla_determinista
    , resumen := "Cesión de derechos en concesiones marinas previa autorización del ente rector."
    , funcionesAsociadas := ["validezContratoTraspasoAcuicolaArt93"] }
  , { unidadId := "art-77", categoria := .regla_determinista
    , resumen := "Declaración de ZIAM y restricción de instalación únicamente en áreas zonificadas."
    , funcionesAsociadas := ["cultivoMarinoPermitidoArt77_79"] }
  , { unidadId := "art-78", categoria := .regla_determinista
    , resumen := "Determinación de especies marinas permitidas, prohibidas y experimentales previo informe IPIAP y ambiental."
    , funcionesAsociadas := ["aperturaEspeciesExoticasAutorizableArt54"] }
  , { unidadId := "art-79", categoria := .regla_determinista
    , resumen := "Restricción de área permitida y materiales no causantes de deterioro irreversible en cultivos marinos."
    , funcionesAsociadas := ["cultivoMarinoPermitidoArt77_79"] }
  , { unidadId := "art-80", categoria := .regla_determinista
    , resumen := "Deber de notificación inmediata ante cambios físicos/químicos/biológicos inusuales, epidemias o escapes."
    , funcionesAsociadas := ["cumpleObligacionMariculturaArt80_84"] }
  , { unidadId := "art-81", categoria := .no_operativa
    , resumen := "Remisión al reglamento para parámetros técnicos de área máxima de concesiones marinas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-82", categoria := .regla_determinista
    , resumen := "Obligación de redes de cerco/extracción para prevenir fuga en cosecha de especies no nativas."
    , funcionesAsociadas := ["cumpleObligacionMariculturaArt80_84"] }
  , { unidadId := "art-83", categoria := .regla_determinista
    , resumen := "Autorización de contratos de asociación en concesiones de zonas marinas."
    , funcionesAsociadas := ["validezContratoTraspasoAcuicolaArt93"] }
  , { unidadId := "art-84", categoria := .regla_determinista
    , resumen := "Obligaciones específicas en acuicultura marina (especies autorizadas, escapes, libre acceso, señalización Armada)."
    , funcionesAsociadas := ["cumpleObligacionMariculturaArt80_84"] }
  , { unidadId := "art-85", categoria := .regla_determinista
    , resumen := "Remisión de extinción de concesiones marinas a las causales de playa y bahía (Art. 72)."
    , funcionesAsociadas := ["concesionPlayaBahiaSeExtingueArt72"] }
  , { unidadId := "art-86", categoria := .regla_determinista
    , resumen := "Autorización de laboratorios hidrobiológicos por 20 años, extinción por Art. 62 y arrastre de concesión de tubería."
    , funcionesAsociadas := ["vigenciaLaboratorioArt86", "laboratorioYTuberiaVigentesArt86_88"] }
  , { unidadId := "art-87", categoria := .regla_determinista
    , resumen := "Concesión exclusiva de zona de playa para tubería de succión de laboratorios por 20 años."
    , funcionesAsociadas := ["plazoConcesionTuberiaArt87", "laboratorioYTuberiaVigentesArt86_88"] }
  , { unidadId := "art-88", categoria := .regla_determinista
    , resumen := "Obligación de dirección técnica profesional registrada en acuicultura, biología o afín en laboratorios."
    , funcionesAsociadas := ["laboratorioYTuberiaVigentesArt86_88"] }
  , { unidadId := "art-89", categoria := .regla_determinista
    , resumen := "Potestad de seguimiento, control, vigilancia y libre acceso de la Unidad Técnica de Regulación y Control."
    , funcionesAsociadas := ["actividadAcuicolaAutorizadaArt53_56"] }
  , { unidadId := "art-90", categoria := .regla_determinista
    , resumen := "Protocolos de inspección periódicos, aleatorios, de oficio o a petición de parte."
    , funcionesAsociadas := ["actividadAcuicolaAutorizadaArt53_56"] }
  , { unidadId := "art-91", categoria := .regla_determinista
    , resumen := "Catálogo de medios de control acuícola (inspecciones, IPIAP, guías, imágenes satelitales)."
    , funcionesAsociadas := ["cumpleTrazabilidadEstablecimientoArt34"] }
  , { unidadId := "art-92", categoria := .regla_determinista
    , resumen := "Implementación obligatoria del sistema de trazabilidad acuícola en todas las fases y conexas."
    , funcionesAsociadas := ["cumpleTrazabilidadEstablecimientoArt34"] }
  , { unidadId := "art-93", categoria := .regla_determinista
    , resumen := "Registro Público Acuícola, actos inscribibles, formalidad notarial y autorización previa de traspasos."
    , funcionesAsociadas := ["validezContratoTraspasoAcuicolaArt93"] }
  , { unidadId := "art-94", categoria := .regla_determinista
    , resumen := "Registro de imágenes satelitales para control de concesiones y áreas de manglar."
    , funcionesAsociadas := ["actividadAcuicolaAutorizadaArt53_56"] }
  , { unidadId := "art-95", categoria := .regla_determinista
    , resumen := "Exigencia de título habilitante y pago previo de tasa para toda actividad pesquera y conexa."
    , funcionesAsociadas := ["requiereTituloHabilitantePescaArt95"] }
  , { unidadId := "art-96", categoria := .regla_determinista
    , resumen := "Medidas de ordenamiento pesquero con informe IPIAP, evidencia científica y expedición ministerial de OROP."
    , funcionesAsociadas := ["requiereInformeTecnicoVinculanteArt18"] }
  , { unidadId := "art-97", categoria := .regla_determinista
    , resumen := "Contenido mínimo obligatorio de los planes de manejo para pesquerías fuera de OROP."
    , funcionesAsociadas := ["requiereInformeTecnicoVinculanteArt18"] }
  , { unidadId := "art-98", categoria := .regla_derrotable
    , resumen := "Prohibición general en períodos de veda, derrotable para stock almacenado/procesado o importación autorizada."
    , funcionesAsociadas := ["operacionEnVedaPermitidaArt98_99"] }
  , { unidadId := "art-99", categoria := .regla_determinista
    , resumen := "Excepciones expresas autorizables durante veda (stock previo, importación, cruceros de investigación)."
    , funcionesAsociadas := ["operacionEnVedaPermitidaArt98_99"] }
  , { unidadId := "art-100", categoria := .no_operativa
    , resumen := "Mandato de apoyo técnico a emprendimientos de sustento durante vedas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-101", categoria := .regla_determinista
    , resumen := "Delimitación de áreas especiales de conservación dentro de ecosistemas frágiles."
    , funcionesAsociadas := ["regimenAplicacionArt2"] }
  , { unidadId := "art-102", categoria := .regla_determinista
    , resumen := "Zona de reserva de reproducción desde bajamar hasta al menos 1 milla náutica y sus 8 usos permitidos."
    , funcionesAsociadas := ["millaReservaReproduccionArt102", "clasificaZonaCosteraArt102_104", "actividadPermitidaEnZonaArt102_104"] }
  , { unidadId := "art-103", categoria := .regla_determinista
    , resumen := "Prohibiciones estrictas en la zona de reserva de reproducción (pesca industrial, monofilamento, larveras, explosivos)."
    , funcionesAsociadas := ["actividadPermitidaEnZonaArt102_104"] }
  , { unidadId := "art-104", categoria := .regla_derrotable
    , resumen := "Zona artesanal dentro de 8 millas náuticas (ampliable, irreducible), prohibición industrial salvo camarón pomada en corralitos."
    , funcionesAsociadas := ["millasZonaPescaArtesanalArt104", "clasificaZonaCosteraArt102_104", "actividadPermitidaEnZonaArt102_104"] }
  , { unidadId := "art-105", categoria := .regla_determinista
    , resumen := "Exclusividad de artes y aparejos de pesca expresamente autorizados por el ente rector."
    , funcionesAsociadas := ["actividadPermitidaEnZonaArt102_104"] }
  , { unidadId := "art-106", categoria := .definicion
    , resumen := "Definición de la fase extractiva pesquera mediante captura y recolección."
    , funcionesAsociadas := ["requiereTituloHabilitantePescaArt95"] }
  , { unidadId := "art-107", categoria := .regla_determinista
    , resumen := "Categorización técnica de embarcaciones y especificaciones para tecnificación artesanal."
    , funcionesAsociadas := ["permisoPescaVigenteArt129"] }
  , { unidadId := "art-108", categoria := .regla_determinista
    , resumen := "Reserva de la pesca artesanal para pescadores nacionales de forma individual o gremial."
    , funcionesAsociadas := ["pescaArtesanalReservadaNacionalesArt108"] }
  , { unidadId := "art-109", categoria := .regla_derrotable
    , resumen := "Requisito general de permiso de pesca artesanal, salvo embarcaciones sujetas a autorización ministerial."
    , funcionesAsociadas := ["pescaArtesanalReservadaNacionalesArt108"] }
  , { unidadId := "art-110", categoria := .definicion
    , resumen := "Clasificación de pescadores artesanales (recolectores, costeros, oceánicos, fluviales)."
    , funcionesAsociadas := ["CategoriaPescadorArtesanalArt110"] }
  , { unidadId := "art-111", categoria := .regla_derrotable
    , resumen := "Responsabilidad del armador artesanal y solidaridad de la tripulación en naves menores sin capitán titulado."
    , funcionesAsociadas := ["tripulacionSolidariaNaveMenorArt111"] }
  , { unidadId := "art-112", categoria := .regla_determinista
    , resumen := "Obligación artesanal de descargar capturas únicamente en puertos/zonas autorizadas bajo inspector."
    , funcionesAsociadas := ["zarpeArtesanalPermitidoArt112_113"] }
  , { unidadId := "art-113", categoria := .regla_determinista
    , resumen := "Obligación de dispositivo satelital operativo para poder zarpar y durante toda la faena artesanal."
    , funcionesAsociadas := ["zarpeArtesanalPermitidoArt112_113"] }
  , { unidadId := "art-114", categoria := .regla_determinista
    , resumen := "Seguro pesquero artesanal con posible asunción porcentual diferenciada de prima por el Estado."
    , funcionesAsociadas := ["elegibleCreditoPreferencialArt46"] }
  , { unidadId := "art-115", categoria := .regla_determinista
    , resumen := "Escalas de pesca industrial y titularidad/transferibilidad de derechos de capacidad de acarreo."
    , funcionesAsociadas := ["permisoPescaVigenteArt129"] }
  , { unidadId := "art-116", categoria := .regla_determinista
    , resumen := "Obligación de portar a bordo autorización, permiso anual y bitácora de pesca."
    , funcionesAsociadas := ["llevaDocumentosABordoArt116"] }
  , { unidadId := "art-117", categoria := .regla_determinista
    , resumen := "Aval del IPIAP y autorización del ente rector para pesca con fines de investigación científica."
    , funcionesAsociadas := ["entregaResultadosInvestigacionEnPlazoArt120"] }
  , { unidadId := "art-118", categoria := .no_operativa
    , resumen := "Catálogo programático de objetivos de la investigación científica acuícola y pesquera."
    , funcionesAsociadas := [] }
  , { unidadId := "art-119", categoria := .regla_determinista
    , resumen := "Actores habilitados para participar en investigación conjunta con el IPIAP."
    , funcionesAsociadas := ["entregaResultadosInvestigacionEnPlazoArt120"] }
  , { unidadId := "art-120", categoria := .regla_determinista
    , resumen := "Plazo máximo de 3 meses para entregar base de datos e informe final de investigación."
    , funcionesAsociadas := ["plazoEntregaResultadosInvestigacionMesesArt120", "entregaResultadosInvestigacionEnPlazoArt120"] }
  , { unidadId := "art-121", categoria := .regla_determinista
    , resumen := "Deber de proporcionar información sobre actividades de investigación a requerimiento del ente rector."
    , funcionesAsociadas := ["entregaResultadosInvestigacionEnPlazoArt120"] }
  , { unidadId := "art-122", categoria := .regla_determinista
    , resumen := "Causales de extinción de la autorización de investigación científica."
    , funcionesAsociadas := ["entregaResultadosInvestigacionEnPlazoArt120"] }
  , { unidadId := "art-123", categoria := .regla_derrotable
    , resumen := "Autorización para comercializar/procesar producto de investigación como incentivo, salvo muestras requeridas por IPIAP."
    , funcionesAsociadas := ["entregaResultadosInvestigacionEnPlazoArt120"] }
  , { unidadId := "art-124", categoria := .regla_determinista
    , resumen := "Autorización de pesca deportiva y exigencia de autorización y registro específico para arpón."
    , funcionesAsociadas := ["pescaDeportivaArponValidaArt124"] }
  , { unidadId := "art-125", categoria := .regla_determinista
    , resumen := "Deberes generales de los pescadores en fase extractiva (bitácora, rastreo, descarga, declaración total)."
    , funcionesAsociadas := ["llevaDocumentosABordoArt116"] }
  , { unidadId := "art-126", categoria := .regla_determinista
    , resumen := "Ordenamiento de pesca deportiva para evitar interferencia con la actividad pesquera."
    , funcionesAsociadas := ["pescaDeportivaArponValidaArt124"] }
  , { unidadId := "art-127", categoria := .regla_determinista
    , resumen := "Regulación de pesca recreativa y deportiva dentro del SNAP por la Autoridad Ambiental."
    , funcionesAsociadas := ["regimenAplicacionArt2"] }
  , { unidadId := "art-128", categoria := .regla_determinista
    , resumen := "Facultad de requerir datos de capturas, liberaciones y marcaciones en pesca deportiva."
    , funcionesAsociadas := ["pescaDeportivaArponValidaArt124"] }
  , { unidadId := "art-129", categoria := .regla_determinista
    , resumen := "Permiso de pesca habilitante para zarpe; renovación anual (industrial) y cada 2 años (artesanal) automática."
    , funcionesAsociadas := ["periodoRenovacionIndustrialAniosArt129", "periodoRenovacionArtesanalAniosArt129", "permisoPescaVigenteArt129"] }
  , { unidadId := "art-130", categoria := .regla_determinista
    , resumen := "Obligación de sistema de enfriamiento a bordo en toda la capacidad de almacenamiento."
    , funcionesAsociadas := ["llevaDocumentosABordoArt116"] }
  , { unidadId := "art-131", categoria := .regla_derrotable
    , resumen := "Acceso a aguas jurisdiccionales salvo áreas SNAP/protegidas/seguridad y estudio IPIAP para nuevas pesquerías."
    , funcionesAsociadas := ["regimenAplicacionArt2"] }
  , { unidadId := "art-132", categoria := .regla_determinista
    , resumen := "Notificación obligatoria de permisos obtenidos en aguas de terceros países."
    , funcionesAsociadas := ["regimenAplicacionArt2"] }
  , { unidadId := "art-133", categoria := .regla_determinista
    , resumen := "Plazo de 3 años para culminar construcción o importación de embarcaciones bajo pena de reversión de cupo y cuota."
    , funcionesAsociadas := ["plazoCulminacionConstruccionOImportacionArt133", "construccionOImportacionEnPlazoArt133"] }
  , { unidadId := "art-134", categoria := .regla_derrotable
    , resumen := "Condiciones de aprobación para construcción/importación y prohibición absoluta de naves en listas INDNR."
    , funcionesAsociadas := ["importacionPescaValidaArt146"] }
  , { unidadId := "art-135", categoria := .regla_determinista
    , resumen := "Sustitución de naves: tope de capacidad (o sellado de excedente) y baja registral de la reemplazada."
    , funcionesAsociadas := ["sustitucionNaveValidaArt135"] }
  , { unidadId := "art-136", categoria := .regla_determinista
    , resumen := "6 causales motivadas de negativa de permiso de pesca (especie protegida, sin cupo, INDNR, mora)."
    , funcionesAsociadas := ["permisoNegadoArt136"] }
  , { unidadId := "art-137", categoria := .regla_derrotable
    , resumen := "Extinción de pleno derecho del permiso por 2 años de inactividad injustificada."
    , funcionesAsociadas := ["plazoInactividadExtincionArt137", "permisoExtinguidoPorInactividadArt137"] }
  , { unidadId := "art-138", categoria := .regla_determinista
    , resumen := "Causales para dejar sin efecto el permiso de pesca (sanción o lista INDNR, información no veraz)."
    , funcionesAsociadas := ["permisoSinEfectoArt138"] }
  , { unidadId := "art-139", categoria := .regla_determinista
    , resumen := "Deber del nuevo propietario o fletador de notificar contratos para actualizar la autorización."
    , funcionesAsociadas := ["requiereTituloHabilitantePescaArt95"] }
  , { unidadId := "art-140", categoria := .no_operativa
    , resumen := "Facultad potestativa de asegurar embarcaciones pesqueras contra siniestros."
    , funcionesAsociadas := [] }
  , { unidadId := "art-141", categoria := .regla_determinista
    , resumen := "Fijación de cuotas según biomasa disponible e informes IPIAP u OROP."
    , funcionesAsociadas := ["requiereInformeTecnicoVinculanteArt18"] }
  , { unidadId := "art-142", categoria := .regla_determinista
    , resumen := "Regulación ministerial de cupos de acarreo basada en informes científicos del IPIAP u OROP."
    , funcionesAsociadas := ["requiereInformeTecnicoVinculanteArt18"] }
  , { unidadId := "art-143", categoria := .regla_determinista
    , resumen := "Autorización de nuevas pesquerías previo informe del IPIAP."
    , funcionesAsociadas := ["incrementoCapacidadBodegaPermitidoArt144"] }
  , { unidadId := "art-144", categoria := .regla_derrotable
    , resumen := "Prohibición de incrementar capacidad de bodegas en m3 con 4 excepciones taxativas."
    , funcionesAsociadas := ["incrementoCapacidadBodegaPermitidoArt144"] }
  , { unidadId := "art-145", categoria := .definicion
    , resumen := "Definición de recursos pesqueros INDNR y mandato de política técnica de erradicación."
    , funcionesAsociadas := ["importacionPescaValidaArt146"] }
  , { unidadId := "art-146", categoria := .regla_determinista
    , resumen := "Prohibición de comercializar/importar pesca INDNR y exigencia de certificado de captura validado."
    , funcionesAsociadas := ["importacionPescaValidaArt146"] }
  , { unidadId := "art-147", categoria := .regla_determinista
    , resumen := "Lista nacional INDNR con denegación de entrada a puerto extranjero y prohibición de descarga."
    , funcionesAsociadas := ["ingresoPuertoBuqueExtranjeroPermitidoDG2"] }
  , { unidadId := "art-148", categoria := .regla_determinista
    , resumen := "Notificación de resolución sancionatoria al Estado de bandera y a la OROP competente."
    , funcionesAsociadas := ["permisoSinEfectoArt138"] }
  , { unidadId := "art-149", categoria := .regla_determinista
    , resumen := "Índices de permisibilidad de captura incidental y autorización comercial dentro del límite."
    , funcionesAsociadas := ["capturaIncidentalLegalArt149_150"] }
  , { unidadId := "art-150", categoria := .regla_determinista
    , resumen := "Prohibición de exceder volumen incidental; excedentes se sancionan como pesca sin permiso."
    , funcionesAsociadas := ["capturaIncidentalLegalArt149_150"] }
  , { unidadId := "art-151", categoria := .no_operativa
    , resumen := "Coordinación interinstitucional de planes de acción para especies en peligro de extinción."
    , funcionesAsociadas := [] }
  , { unidadId := "art-152", categoria := .regla_determinista
    , resumen := "Prohibición absoluta de pesca dirigida de tiburones, mantas y elasmobranquios, aleteo e importación de aletas."
    , funcionesAsociadas := ["actividadElasmobranquiosProhibidaArt152_153"] }
  , { unidadId := "art-153", categoria := .regla_determinista
    , resumen := "Prohibición de captura/comercio de fauna prohibida por normativa penal e instrumentos internacionales."
    , funcionesAsociadas := ["actividadElasmobranquiosProhibidaArt152_153"] }
  , { unidadId := "art-154", categoria := .regla_determinista
    , resumen := "Obligación de autorización previa para llevar embarcación pesquera a dique."
    , funcionesAsociadas := ["requiereTituloHabilitantePescaArt95"] }
  , { unidadId := "art-155", categoria := .regla_determinista
    , resumen := "Autorización ministerial de fletamento/arrendamiento/asociación de naves extranjeras hasta 5 años prorrogables."
    , funcionesAsociadas := ["plazoMaximoFletamentoAniosArt155", "fletamentoNaveExtranjeraValidoArt155"] }
  , { unidadId := "art-156", categoria := .regla_determinista
    , resumen := "Responsabilidad operativa del arrendatario o fletador y deber de portar documentos a bordo."
    , funcionesAsociadas := ["llevaDocumentosABordoArt116"] }
  , { unidadId := "art-157", categoria := .regla_determinista
    , resumen := "Equiparación de beneficios para contratos de fletamento a casco desnudo."
    , funcionesAsociadas := ["fletamentoNaveExtranjeraValidoArt155"] }
  , { unidadId := "art-158", categoria := .regla_determinista
    , resumen := "Entrega exclusiva de pesca a la planta procesadora asociada en contratos de asociación."
    , funcionesAsociadas := ["fletamentoNaveExtranjeraValidoArt155"] }
  , { unidadId := "art-159", categoria := .regla_determinista
    , resumen := "Facultades de seguimiento, vigilancia, libre acceso y coordinación con la Armada del Ecuador."
    , funcionesAsociadas := ["esIntegranteSistemaArt11"] }
  , { unidadId := "art-160", categoria := .regla_determinista
    , resumen := "Protocolos de inspección periódica y aleatoria, e inspecciones concurrentes de la Armada en faenas."
    , funcionesAsociadas := ["esIntegranteSistemaArt11"] }
  , { unidadId := "art-161", categoria := .regla_determinista
    , resumen := "Catálogo de medios de control pesquero (CMS, observadores, bitácoras, registro de imágenes, pesaje)."
    , funcionesAsociadas := ["requiereRastreoSatelitalArt168"] }
  , { unidadId := "art-162", categoria := .regla_determinista
    , resumen := "Obligación de llevar bitácora de pesca para investigación, industriales y fletadas/asociadas."
    , funcionesAsociadas := ["llevaDocumentosABordoArt116"] }
  , { unidadId := "art-163", categoria := .regla_determinista
    , resumen := "Desembarque obligatorio en puertos/zonas autorizadas y denegación de puerto a naves INDNR."
    , funcionesAsociadas := ["ingresoPuertoBuqueExtranjeroPermitidoDG2"] }
  , { unidadId := "art-164", categoria := .regla_determinista
    , resumen := "Registro Público Pesquero digital, inscripciones obligatorias y base para notificaciones electrónicas."
    , funcionesAsociadas := ["requiereTituloHabilitantePescaArt95"] }
  , { unidadId := "art-165", categoria := .regla_derrotable
    , resumen := "Prohibición de transbordos en aguas jurisdiccionales y alta mar, salvo puerto autorizado o OROP/fuerza mayor."
    , funcionesAsociadas := ["transbordoPermitidoArt165"] }
  , { unidadId := "art-166", categoria := .regla_determinista
    , resumen := "Tránsito inocente por zona restringida permitido si artes de pesca están estibadas previa notificación."
    , funcionesAsociadas := ["transitoZonaRestringidaPermitidoArt166"] }
  , { unidadId := "art-167", categoria := .regla_determinista
    , resumen := "Centro de monitoreo interconectado con Defensa Nacional y acceso científico al IPIAP bajo confidencialidad."
    , funcionesAsociadas := ["requiereRastreoSatelitalArt168"] }
  , { unidadId := "art-168", categoria := .regla_determinista
    , resumen := "Obligación permanente de dispositivo de rastreo satelital avalado por Defensa Nacional."
    , funcionesAsociadas := ["requiereRastreoSatelitalArt168"] }
  , { unidadId := "art-169", categoria := .regla_determinista
    , resumen := "Identificación obligatoria de nombre, matrícula y bandera en embarcaciones pesqueras."
    , funcionesAsociadas := ["llevaDocumentosABordoArt116"] }
  , { unidadId := "art-170", categoria := .regla_determinista
    , resumen := "Restricción de artes y aparejos a bordo conforme al permiso de pesca emitido."
    , funcionesAsociadas := ["actividadPermitidaEnZonaArt102_104"] }
  , { unidadId := "art-171", categoria := .regla_determinista
    , resumen := "Obligación de pescar exclusivamente en las áreas asignadas por el ente rector."
    , funcionesAsociadas := ["actividadPermitidaEnZonaArt102_104"] }
  , { unidadId := "art-172", categoria := .regla_determinista
    , resumen := "Instalación y funcionamiento continuo de sistema de registro de imágenes en buques industriales determinados."
    , funcionesAsociadas := ["requiereRastreoSatelitalArt168"] }
  , { unidadId := "art-173", categoria := .regla_determinista
    , resumen := "Autorización indefinida por planta para procesamiento acuícola/pesquero, habilitante para comercializar."
    , funcionesAsociadas := ["autorizacionProcesamientoValidaArt173_175"] }
  , { unidadId := "art-174", categoria := .regla_determinista
    , resumen := "Notificación de transferencia o arriendo de planta procesadora para emisión de nueva autorización."
    , funcionesAsociadas := ["autorizacionProcesamientoValidaArt173_175"] }
  , { unidadId := "art-175", categoria := .regla_determinista
    , resumen := "Extinción de autorización de planta procesadora por incumplimiento de condiciones vía proceso sancionador."
    , funcionesAsociadas := ["autorizacionProcesamientoValidaArt173_175"] }
  , { unidadId := "art-176", categoria := .regla_determinista
    , resumen := "Emisión de certificaciones sanitarias, HACCP e importación bioacuática en fase de procesamiento."
    , funcionesAsociadas := ["enteRectorEmiteCertificadoArt37"] }
  , { unidadId := "art-177", categoria := .regla_derrotable
    , resumen := "Prohibición de usar recursos de consumo humano o especies amenazadas para harina/aceite, salvo rechazos o subproductos."
    , funcionesAsociadas := ["aptoParaHarinaOAceiteArt177"] }
  , { unidadId := "art-178", categoria := .regla_determinista
    , resumen := "Autorización previa del ente rector para suscribir contratos de copacking."
    , funcionesAsociadas := ["responsabilidadCopackingPlantaArt179"] }
  , { unidadId := "art-179", categoria := .regla_derrotable
    , resumen := "Responsabilidad sanitaria de la planta de copacking durante estancia/proceso y por desviaciones posteriores."
    , funcionesAsociadas := ["responsabilidadCopackingPlantaArt179"] }
  , { unidadId := "art-180", categoria := .regla_determinista
    , resumen := "Verificación periódica de instalaciones y equipos de plantas procesadoras."
    , funcionesAsociadas := ["autorizacionProcesamientoValidaArt173_175"] }
  , { unidadId := "art-181", categoria := .regla_determinista
    , resumen := "Autorización previa de importación de recursos hidrobiológicos con estándares no menos exigentes que los nacionales."
    , funcionesAsociadas := ["importacionNoMenosExigenteArt181"] }
  , { unidadId := "art-182", categoria := .regla_determinista
    , resumen := "Autorización ministerial indefinida para comercialización y permiso/carné en mercado interno."
    , funcionesAsociadas := ["comercializacionHabilitadaArt182_185"] }
  , { unidadId := "art-183", categoria := .regla_derrotable
    , resumen := "Reglas especiales de comercialización pesquera (carné comerciante/artesanal y excepción restaurantes/mercados)."
    , funcionesAsociadas := ["comercializacionHabilitadaArt182_185"] }
  , { unidadId := "art-184", categoria := .regla_determinista
    , resumen := "Requisito de certificado de origen y captura para exportación de productos pesqueros."
    , funcionesAsociadas := ["comercializacionHabilitadaArt182_185"] }
  , { unidadId := "art-185", categoria := .regla_derrotable
    , resumen := "Reglas de comercialización acuícola (primera venta incluida en autorización y excepción restaurantes/turísticos)."
    , funcionesAsociadas := ["comercializacionHabilitadaArt182_185"] }
  , { unidadId := "art-186", categoria := .regla_determinista
    , resumen := "Exigencia de autorización, permiso o habilitación para actividades conexas."
    , funcionesAsociadas := ["requiereTituloHabilitantePescaArt95"] }
  , { unidadId := "art-187", categoria := .definicion
    , resumen := "Enumeración legal de actividades conexas en el sector pesquero y acuícola."
    , funcionesAsociadas := ["etapaSujetaDebidaDiligenciaArt36"] }
  , { unidadId := "art-188", categoria := .definicion
    , resumen := "Naturaleza administrativa de las infracciones y sanciones de la Ley."
    , funcionesAsociadas := ["graduacionSancionArt192_194"] }
  , { unidadId := "art-189", categoria := .regla_determinista
    , resumen := "Competencia sancionadora del ente rector con sujeción al Código Orgánico Administrativo."
    , funcionesAsociadas := ["potestadEnteRectorArt13"] }
  , { unidadId := "art-190", categoria := .regla_determinista
    , resumen := "Sujeción de personas naturales o jurídicas nacionales o extranjeras por responsabilidad comprobada."
    , funcionesAsociadas := ["graduacionSancionArt192_194"] }
  , { unidadId := "art-191", categoria := .regla_determinista
    , resumen := "Independencia de responsabilidad administrativa respecto del procedimiento penal cuando proceda."
    , funcionesAsociadas := ["graduacionSancionArt192_194"] }
  , { unidadId := "art-192", categoria := .regla_mixta
    , resumen := "Criterios cualitativos de imposición motivada de sanciones (gravedad, perjuicios, fragilidad, embarcación, beneficio)."
    , funcionesAsociadas := ["graduacionSancionArt192_194", "fronteraArt192Graduacion"] }
  , { unidadId := "art-193", categoria := .regla_determinista
    , resumen := "4 atenuantes y regla de mínimo legal si concurre al menos 1 atenuante y 0 agravantes."
    , funcionesAsociadas := ["graduacionSancionArt192_194"] }
  , { unidadId := "art-194", categoria := .regla_determinista
    , resumen := "8 agravantes (incl. reincidencia dentro de 1 año) y regla de máximo legal si concurre >= 1 agravante y 0 atenuantes."
    , funcionesAsociadas := ["plazoReincidenciaAgravanteAniosArt194", "esReincidenciaAgravanteArt194", "graduacionSancionArt192_194"] }
  , { unidadId := "art-195", categoria := .regla_determinista
    , resumen := "Destinación exclusiva de valores recaudados por multas al Fondo Nacional de Investigación."
    , funcionesAsociadas := ["fuenteValidaFondoArt24"] }
  , { unidadId := "art-196", categoria := .regla_determinista
    , resumen := "Supletoriedad del Código Orgánico Administrativo y garantías del debido proceso."
    , funcionesAsociadas := ["potestadEnteRectorArt13"] }
  , { unidadId := "art-197", categoria := .regla_determinista
    , resumen := "Medidas cautelares y aprehensión de naves por la Armada ante presunción de infracción grave o muy grave."
    , funcionesAsociadas := ["suspensionObligatoriaArt219_221"] }
  , { unidadId := "art-198", categoria := .regla_determinista
    , resumen := "Coordinación para conservación, subasta, caución, venta directa y destino de bienes decomisados."
    , funcionesAsociadas := ["procedeDecomisoAcuicolaArt210"] }
  , { unidadId := "art-199", categoria := .regla_determinista
    , resumen := "Potestad de ejecución coactiva del ente rector conforme al COA para tasas y multas."
    , funcionesAsociadas := ["potestadEnteRectorArt13"] }
  , { unidadId := "art-200", categoria := .regla_determinista
    , resumen := "Formas de citación y notificación (boleta, prensa o electrónica vía Registro de Pesca)."
    , funcionesAsociadas := ["potestadEnteRectorArt13"] }
  , { unidadId := "art-201", categoria := .regla_determinista
    , resumen := "Notificación de inicio de expediente sancionador al Estado de bandera y OROP para lista INDNR."
    , funcionesAsociadas := ["permisoSinEfectoArt138"] }
  , { unidadId := "art-202", categoria := .regla_determinista
    , resumen := "Valor probatorio de informes técnicos y análisis previo de méritos para iniciar expediente."
    , funcionesAsociadas := ["potestadEnteRectorArt13"] }
  , { unidadId := "art-203", categoria := .definicion
    , resumen := "Clasificación tripartita de infracciones acuícolas (leves, graves, muy graves)."
    , funcionesAsociadas := ["GravedadInfraccion"] }
  , { unidadId := "art-204", categoria := .regla_determinista
    , resumen := "Tipificación residual de infracciones acuícolas leves."
    , funcionesAsociadas := ["gravedadEfectivaAcuicolaArt207"] }
  , { unidadId := "art-205", categoria := .regla_determinista
    , resumen := "Tipificación de 8 infracciones acuícolas graves."
    , funcionesAsociadas := ["gravedadEfectivaAcuicolaArt207"] }
  , { unidadId := "art-206", categoria := .regla_determinista
    , resumen := "Tipificación de 14 infracciones acuícolas muy graves."
    , funcionesAsociadas := ["gravedadEfectivaAcuicolaArt207"] }
  , { unidadId := "art-207", categoria := .regla_determinista
    , resumen := "Sanciones acuícolas: 1–100 SBU, suspensión 30d/365d, revocatoria a las 4 muy graves/365d, 3 graves = muy grave."
    , funcionesAsociadas := ["multaAcuicolaEnRangoArt207", "aplicaSuspensionReincidenciaAcuicolaArt207", "aplicaRevocatoriaAcuicolaArt207", "gravedadEfectivaAcuicolaArt207"] }
  , { unidadId := "art-208", categoria := .regla_mixta
    , resumen := "Remisión a tabla de multas en SBU para actividad acuícola (celdas omitidas en texto del corpus; rige rango 1–100 SBU)."
    , funcionesAsociadas := ["multaAcuicolaEnRangoArt207", "fronteraArt208TablaAcuicola"] }
  , { unidadId := "art-209", categoria := .regla_determinista
    , resumen := "Clausura hasta regularización/corrección y clausura por 10 días (30 días en reiteración) por producto sin origen."
    , funcionesAsociadas := ["clausuraOrigenNoJustificadoDiasArt209", "clausuraReiteracionDiasArt209", "diasClausuraAcuicolaArt209"] }
  , { unidadId := "art-210", categoria := .regla_determinista
    , resumen := "5 supuestos de inmovilización o decomiso administrativo de productos e insumos acuícolas."
    , funcionesAsociadas := ["procedeDecomisoAcuicolaArt210"] }
  , { unidadId := "art-211", categoria := .definicion
    , resumen := "Clasificación tripartita de infracciones pesqueras (leves, graves, muy graves)."
    , funcionesAsociadas := ["GravedadInfraccion"] }
  , { unidadId := "art-212", categoria := .regla_determinista
    , resumen := "Tipificación de infracciones pesqueras leves."
    , funcionesAsociadas := ["montoAPagarConReduccionArt229"] }
  , { unidadId := "art-213", categoria := .regla_determinista
    , resumen := "Tipificación de infracciones pesqueras graves en actividad, control, procesamiento, especies y artes."
    , funcionesAsociadas := ["suspensionObligatoriaArt219_221"] }
  , { unidadId := "art-214", categoria := .regla_determinista
    , resumen := "Tipificación de 18 infracciones pesqueras muy graves."
    , funcionesAsociadas := ["suspensionObligatoriaArt219_221"] }
  , { unidadId := "art-215", categoria := .regla_determinista
    , resumen := "Catálogo de sanciones pesqueras incluyendo multas de 1 a 1500 SBU."
    , funcionesAsociadas := ["minimoSBUPesqueroArt215", "maximoSBUPesqueroArt215", "multaPesqueraEnRangoArt215"] }
  , { unidadId := "art-216", categoria := .regla_determinista
    , resumen := "Sanción a capitanes: puntos, 10 % multa del armador y suspensión 1–3 meses (6–12 meses en reincidencia)."
    , funcionesAsociadas := ["multaCapitanCentavosArt216", "suspensionCapitanEnRangoArt216"] }
  , { unidadId := "art-217", categoria := .regla_mixta
    , resumen := "Multas en SBU para pesca artesanal (tabla omitida en texto del corpus; sujeto a marco Art. 215)."
    , funcionesAsociadas := ["multaPesqueraEnRangoArt215", "fronteraArt217TablaArtesanal"] }
  , { unidadId := "art-218", categoria := .regla_mixta
    , resumen := "Rangos de multas en SBU para embarcaciones industriales (tabla omitida en texto del corpus; sujeto a marco Art. 215)."
    , funcionesAsociadas := ["multaPesqueraEnRangoArt215", "fronteraArt218TablaIndustrial"] }
  , { unidadId := "art-219", categoria := .regla_mixta
    , resumen := "Suspensión potestativa para graves y obligatoria para reincidencia grave o muy graves (tabla de días omitida)."
    , funcionesAsociadas := ["suspensionObligatoriaArt219_221", "fronteraArt219SuspensionEmbarcacion"] }
  , { unidadId := "art-220", categoria := .regla_mixta
    , resumen := "Multas en SBU para establecimientos de procesamiento y comercialización (tabla omitida en texto del corpus)."
    , funcionesAsociadas := ["multaPesqueraEnRangoArt215", "fronteraArt220TablaProcesamiento"] }
  , { unidadId := "art-221", categoria := .regla_mixta
    , resumen := "Suspensión potestativa/obligatoria de línea de producción (tabla de días omitida en texto del corpus)."
    , funcionesAsociadas := ["suspensionObligatoriaArt219_221", "fronteraArt221SuspensionLinea"] }
  , { unidadId := "art-222", categoria := .regla_determinista
    , resumen := "Quebrantamiento de suspensión: multa máxima más 90 días adicionales; reincidencia conlleva revocatoria."
    , funcionesAsociadas := ["diasAdicionalesIncumplirSuspensionArt222", "diasSuspensionPorIncumplimientoArt222"] }
  , { unidadId := "art-223", categoria := .regla_determinista
    , resumen := "Clausura hasta regularización o acción correctiva sanitaria en procesamiento y comercialización."
    , funcionesAsociadas := ["autorizacionProcesamientoValidaArt173_175"] }
  , { unidadId := "art-224", categoria := .regla_determinista
    , resumen := "Decomiso de recurso, artes de pesca y de embarcación extranjera/apátrida en pesca ilegal."
    , funcionesAsociadas := ["procedeDecomisoAcuicolaArt210"] }
  , { unidadId := "art-225", categoria := .regla_determinista
    , resumen := "Decomiso definitivo y suspensión de 180 días por pesca en primera milla o en ocho millas; revocatoria en reincidencia."
    , funcionesAsociadas := ["suspensionZonaReservaArt225", "sancionPescaEnZonaReservaArt225"] }
  , { unidadId := "art-226", categoria := .regla_determinista
    , resumen := "Presunción de captura ilegal sobre toda la carga de nave extranjera sin autorización y cargo de costos al armador."
    , funcionesAsociadas := ["ingresoPuertoBuqueExtranjeroPermitidoDG2"] }
  , { unidadId := "art-227", categoria := .regla_determinista
    , resumen := "Inmovilización temporal y orden de fondeo en puerto más cercano ante presunción de pesca ilegal."
    , funcionesAsociadas := ["ingresoPuertoBuqueExtranjeroPermitidoDG2"] }
  , { unidadId := "art-228", categoria := .no_operativa
    , resumen := "Remisión al reglamento para causales de extinción, revocatoria y caducidad pesquera."
    , funcionesAsociadas := [] }
  , { unidadId := "art-229", categoria := .regla_derrotable
    , resumen := "Pago voluntario en leves (sin sanción firme en 2 años): -25 % dentro de 5 días o -50 % por reconocimiento previo."
    , funcionesAsociadas := ["montoAPagarConReduccionArt229"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista
    , resumen := "Prohibición de otorgar títulos habilitantes por conflicto de interés hasta 4to grado consanguinidad y 2do afinidad."
    , funcionesAsociadas := ["tieneInhabilidadConflictoInteresDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista
    , resumen := "Prohibición de ingreso a puertos ecuatorianos para embarcaciones extranjeras en lista INDNR."
    , funcionesAsociadas := ["ingresoPuertoBuqueExtranjeroPermitidoDG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista
    , resumen := "Aplicación de beneficios de COPCI, LORTI y Ley APP al sector acuícola y pesquero autorizado."
    , funcionesAsociadas := ["esIncentivoLegalArt45"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista
    , resumen := "Coordinación interinstitucional para zonificación acuícola, pesquera y de reproducción."
    , funcionesAsociadas := ["cultivoMarinoPermitidoArt77_79"] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_derrotable
    , resumen := "Camaroneras revertidas pasan al ente rector, salvo si están dentro de áreas protegidas (Autoridad Ambiental)."
    , funcionesAsociadas := ["destinoAreaRevertidaArt73"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_determinista
    , resumen := "Ultraactividad del plazo de títulos vigentes y tramitación bajo ley anterior de solicitudes en curso."
    , funcionesAsociadas := ["vigenciaAutorizacionTierrasPrivadasArt60"] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_determinista
    , resumen := "Reducción porcentual del 10 % del Impuesto a la Renta por reinversión en proyectos IPIAP acreditados por Senescyt."
    , funcionesAsociadas := ["reduccionIRReinversionInvestigacionDG7"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista
    , resumen := "Plazo de 6 meses desde el R.O. para que el Presidente expida el Reglamento."
    , funcionesAsociadas := ["cumplePlazosTransitoriosMesesDT1_6_8_9_11"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista
    , resumen := "Plazo de 6 meses desde el R.O. para asignación de recursos al Fondo Nacional de Investigación."
    , funcionesAsociadas := ["cumplePlazosTransitoriosMesesDT1_6_8_9_11"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista
    , resumen := "Plazo de 5 meses desde el R.O. para entrega del Plan Anual de Investigación 2020."
    , funcionesAsociadas := ["cumplePlazosTransitoriosMesesDT1_6_8_9_11"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista
    , resumen := "Plazo máximo de 18 meses desde el R.O. para levantamiento del censo acuícola y pesquero."
    , funcionesAsociadas := ["cumplePlazosTransitoriosMesesDT1_6_8_9_11"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista
    , resumen := "Plazo máximo de 6 meses para categorizar flota industrial y 6 meses post-censo para artesanal."
    , funcionesAsociadas := ["cumplePlazosTransitoriosMesesDT1_6_8_9_11"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista
    , resumen := "Plazo de 6 meses para normativa técnica y ultraactividad de normas compatibles."
    , funcionesAsociadas := ["cumplePlazosTransitoriosMesesDT1_6_8_9_11"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista
    , resumen := "Plazo de 60 días para constituir la Unidad Técnica de Regulación y Control."
    , funcionesAsociadas := ["cumpleTransitoriasDiasYReportesDT7_10_12_13_14"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista
    , resumen := "Plazo de 24 meses para asumir certificación orgánica (remite erróneamente al Art. 15 num. 27 en lugar del Art. 14 num. 28)."
    , funcionesAsociadas := ["cumplePlazosTransitoriosMesesDT1_6_8_9_11", "remisionOrganicaRealArt14Num28"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista
    , resumen := "Plazo de 24 meses para implementar el Centro de Monitoreo Satelital artesanal."
    , funcionesAsociadas := ["cumplePlazosTransitoriosMesesDT1_6_8_9_11"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista
    , resumen := "Plazo de 2 años para DMS y seguro pesquero con informes semestrales (6 meses) de avance >= 25 %."
    , funcionesAsociadas := ["cumpleTransitoriasDiasYReportesDT7_10_12_13_14"] }
  , { unidadId := "disposicion-transitoria-decima-primera", categoria := .regla_determinista
    , resumen := "Plazo de 12 meses para presentar proyecto especial de renovación de flota."
    , funcionesAsociadas := ["cumplePlazosTransitoriosMesesDT1_6_8_9_11"] }
  , { unidadId := "disposicion-transitoria-decima-segunda", categoria := .regla_determinista
    , resumen := "Plazo de 120 días para implementar software público y gratuito de trazabilidad."
    , funcionesAsociadas := ["cumpleTransitoriasDiasYReportesDT7_10_12_13_14"] }
  , { unidadId := "disposicion-transitoria-decima-tercera", categoria := .regla_determinista
    , resumen := "Informes semestrales (6 meses) durante 3 años a la Asamblea Nacional."
    , funcionesAsociadas := ["cumpleTransitoriasDiasYReportesDT7_10_12_13_14"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta", categoria := .regla_determinista
    , resumen := "Reestructuración CFN de créditos de reemplazo de arrastre: regulación en 30 días y trámite en 180 días."
    , funcionesAsociadas := ["cumpleTransitoriasDiasYReportesDT7_10_12_13_14"] }
  , { unidadId := "disposicion-reformatoria-primera", categoria := .regla_determinista
    , resumen := "Reforma al Art. 554 lit. e) del COOTAD agregando ', acuícola o pesquera'."
    , funcionesAsociadas := ["aplicaReformaCOOTAD554Ref1"] }
  , { unidadId := "disposicion-reformatoria-segunda", categoria := .regla_derrotable
    , resumen := "Reforma al Art. 8 lit. b) de la Ley General de Puertos exceptuando sector acuícola/pesquero sin lucro por instalaciones."
    , funcionesAsociadas := ["exceptuadoTasaPuertosRef2"] }
  , { unidadId := "disposicion-derogatoria-primera", categoria := .regla_determinista
    , resumen := "Derogatoria de la Codificación de la Ley de Pesca de 2005 y toda norma de igual o menor jerarquía contraria."
    , funcionesAsociadas := ["normaPreviaVigenteTrasDerogatorias"] }
  , { unidadId := "disposicion-derogatoria-segunda", categoria := .regla_determinista
    , resumen := "Derogatoria expresa de la Ley Constitutiva del Instituto Nacional de Pesca (1977)."
    , funcionesAsociadas := ["normaPreviaVigenteTrasDerogatorias"] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista
    , resumen := "Entrada en vigencia desde la publicación en el Registro Oficial (21-04-2020)."
    , funcionesAsociadas := ["fechaVigenciaLeyDFU", "leyAcuiculturaVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales no tautológicos (thm_*)
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_extension_natural_no_supera_juridica_art68 :
    ∀ (h : Nat),
      extensionPermitidaPlayaBahiaArt68 .personaNatural h = true →
      extensionPermitidaPlayaBahiaArt68 .personaJuridica h = true := by
  intro h hNat
  unfold extensionPermitidaPlayaBahiaArt68 topeHectareasPersonaNaturalArt68 topeHectareasPersonaJuridicaOOrgArt68 at hNat ⊢
  simp only [decide_eq_true_eq] at hNat ⊢
  omega

theorem thm_area_renovable_acotada_art65 :
    ∀ (concedida explotada : Nat),
      areaRenovablePlayaBahiaArt65 concedida explotada ≤ concedida ∧
      areaRenovablePlayaBahiaArt65 concedida explotada ≤ explotada := by
  intro concedida explotada
  unfold areaRenovablePlayaBahiaArt65
  exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

theorem thm_industrial_prohibida_en_primera_milla_art103 :
    ∀ (m : ModalidadPescaArt102_104),
      (m = .industrialGeneral ∨ m = .industrialCamaronPomada) →
      actividadPermitidaEnZonaArt102_104 .primeraMillaReproduccion m = false := by
  intro m hm
  rcases hm with rfl | rfl <;> rfl

theorem thm_concurrencia_tres_graves_escala_muy_grave_art207 :
    ∀ (n : Nat),
      n ≥ 3 →
      gravedadEfectivaAcuicolaArt207 .grave n = .muyGrave := by
  intro n hn
  unfold gravedadEfectivaAcuicolaArt207 umbralConcurrenciaGravesMuyGraveArt207
  have hTrue : decide (n ≥ 3) = true := decide_eq_true hn
  simp [hTrue]

theorem thm_pago_voluntario_no_aumenta_multa_art229 :
    ∀ (multa : CentavosUSD) (leve noImp : Bool) (anios : Anios)
      (mod : ModalidadPagoVoluntarioArt229) (dias : Dias),
      (montoAPagarConReduccionArt229 multa leve noImp anios mod dias).valor ≤ multa.valor := by
  intro multa leve noImp anios mod dias
  unfold montoAPagarConReduccionArt229
  split
  · exact Nat.le_refl _
  · cases mod with
    | dentroDeCincoDiasPostResolucion =>
        by_cases hd : dias.valor ≤ plazoPagoVoluntarioDiasArt229.valor
        · simp [hd]
        · simp [hd]
    | reconocimientoEscritoPrevioResolucion =>
        dsimp; omega
    | extemporaneoOImpugnado =>
        exact Nat.le_refl _

theorem thm_multa_capitan_decima_parte_armador_art216 :
    ∀ (m1 m2 : CentavosUSD),
      m1.valor ≤ m2.valor →
      (multaCapitanCentavosArt216 m1).valor ≤ (multaCapitanCentavosArt216 m2).valor ∧
      (multaCapitanCentavosArt216 m1).valor ≤ m1.valor := by
  intro m1 m2 h
  unfold multaCapitanCentavosArt216
  dsimp
  constructor
  · exact aplicarPuntosBase_monotono m1.valor m2.valor tasaMultaCapitanBpsArt216 h
  · unfold aplicarPuntosBase tasaMultaCapitanBpsArt216
    dsimp
    omega

theorem thm_incremento_bodega_incumplimiento_suspension_crece_art222 :
    ∀ (diasPrevios : Dias),
      (diasSuspensionPorIncumplimientoArt222 diasPrevios).valor = diasPrevios.valor + 90 ∧
      (diasSuspensionPorIncumplimientoArt222 diasPrevios).valor > diasPrevios.valor := by
  intro diasPrevios
  unfold diasSuspensionPorIncumplimientoArt222 diasAdicionalesIncumplirSuspensionArt222
  dsimp
  omega

theorem thm_graduacion_unica_atenuante_o_agravante_art193_194 :
    (graduacionSancionArt192_194 true false = .minimoLegal) ∧
    (graduacionSancionArt192_194 false true = .maximoLegal) ∧
    (∀ (b : Bool), graduacionSancionArt192_194 b b = .ponderacionCriteriosArt192) := by
  refine ⟨rfl, rfl, ?_⟩
  intro b
  cases b <;> rfl

/-- Anomalía normativa formalizada (Art. 104 vs Art. 225): en zona de 8 millas (y corralitos),
    el Art. 104 permite expresamente pesca artesanal y camarón pomada en corralitos, mientras
    el Art. 225 tipifica 180 días de suspensión por actividad pesquera dentro de las 8 millas
    sin distinguir expresamente esas habilitaciones. -/
theorem thm_tension_art104_vs_art225_zona_ocho_millas :
    actividadPermitidaEnZonaArt102_104 .entreUnaYOchoMillasArtesanal .artesanalExtractiva = true ∧
    actividadPermitidaEnZonaArt102_104 .corralitoCamaronPomada .industrialCamaronPomada = true ∧
    sancionPescaEnZonaReservaArt225 true = ⟨180⟩ := by
  exact ⟨rfl, rfl, rfl⟩

/-- Anomalía normativa formalizada (DT8 vs Art. 14/15): DT8 invoca «artículo 15, numeral 27»,
    cuando el Art. 15 no tiene numerales y la certificación orgánica está en Art. 14 num. 28. -/
theorem thm_anomalia_remision_dt8_vs_art14 :
    remisionOrganicaRealArt14Num28 15 27 = false ∧
    remisionOrganicaRealArt14Num28 14 28 = true := by
  exact ⟨rfl, rfl⟩

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 7 (12 millas, 1861 centésimas de año)
    dentroMarTerritorialArt7 11 = true ∧
    dentroMarTerritorialArt7 12 = true ∧
    dentroMarTerritorialArt7 13 = false ∧
    cumpleCicloNodalPlayaBahiaArt7 1860 = false ∧
    cumpleCicloNodalPlayaBahiaArt7 1861 = true ∧
    cumpleCicloNodalPlayaBahiaArt7 1862 = true ∧
    -- Art. 19 (3 meses ordinaria, 2 miembros extraordinaria)
    sesionDirectorioValidaArt19 true ⟨2⟩ false 0 = false ∧
    sesionDirectorioValidaArt19 true ⟨3⟩ false 0 = true ∧
    sesionDirectorioValidaArt19 true ⟨4⟩ false 0 = true ∧
    sesionDirectorioValidaArt19 false ⟨0⟩ false 1 = false ∧
    sesionDirectorioValidaArt19 false ⟨0⟩ false 2 = true ∧
    sesionDirectorioValidaArt19 false ⟨0⟩ false 3 = true ∧
    -- Art. 20 (5 años Director Ejecutivo) y Art. 21 (3 meses informe)
    cumpleRequisitosDirectorEjecutivoArt20 ⟨4⟩ true = false ∧
    cumpleRequisitosDirectorEjecutivoArt20 ⟨5⟩ true = true ∧
    cumpleRequisitosDirectorEjecutivoArt20 ⟨6⟩ true = true ∧
    informeAvanceDirectorEnPlazoArt21 ⟨2⟩ = true ∧
    informeAvanceDirectorEnPlazoArt21 ⟨3⟩ = true ∧
    informeAvanceDirectorEnPlazoArt21 ⟨4⟩ = false ∧
    -- Art. 65 (20 años), Art. 66 (2 años cesión)
    plazoMaximoConcesionPlayaBahiaArt65 ⟨19⟩ = true ∧
    plazoMaximoConcesionPlayaBahiaArt65 ⟨20⟩ = true ∧
    plazoMaximoConcesionPlayaBahiaArt65 ⟨21⟩ = false ∧
    cesionConcesionPlayaBahiaPermitidaArt66 ⟨1⟩ true true = false ∧
    cesionConcesionPlayaBahiaPermitidaArt66 ⟨2⟩ true true = true ∧
    cesionConcesionPlayaBahiaPermitidaArt66 ⟨3⟩ true true = true ∧
    -- Art. 68 (250 ha natural, 1000 ha jurídica/org)
    extensionPermitidaPlayaBahiaArt68 .personaNatural 249 = true ∧
    extensionPermitidaPlayaBahiaArt68 .personaNatural 250 = true ∧
    extensionPermitidaPlayaBahiaArt68 .personaNatural 251 = false ∧
    extensionPermitidaPlayaBahiaArt68 .personaJuridica 999 = true ∧
    extensionPermitidaPlayaBahiaArt68 .personaJuridica 1000 = true ∧
    extensionPermitidaPlayaBahiaArt68 .personaJuridica 1001 = false ∧
    -- Art. 69 (180 días, 3000 ha)
    consolidacionVinculadosValidaArt69 ⟨179⟩ 3000 true = true ∧
    consolidacionVinculadosValidaArt69 ⟨180⟩ 3000 true = true ∧
    consolidacionVinculadosValidaArt69 ⟨181⟩ 3000 true = false ∧
    consolidacionVinculadosValidaArt69 ⟨180⟩ 2999 true = true ∧
    consolidacionVinculadosValidaArt69 ⟨180⟩ 3001 true = false ∧
    -- Art. 72 (1 año abandono, 90 días mora)
    concesionPlayaBahiaSeExtingueArt72 .abandonoDeclaradoUnAnioOExplotacionTercero ⟨0⟩ ⟨0⟩ = false ∧
    concesionPlayaBahiaSeExtingueArt72 .abandonoDeclaradoUnAnioOExplotacionTercero ⟨1⟩ ⟨0⟩ = true ∧
    concesionPlayaBahiaSeExtingueArt72 .abandonoDeclaradoUnAnioOExplotacionTercero ⟨2⟩ ⟨0⟩ = true ∧
    concesionPlayaBahiaSeExtingueArt72 .moraPagoAnualSuperaPlazo ⟨0⟩ ⟨89⟩ = false ∧
    concesionPlayaBahiaSeExtingueArt72 .moraPagoAnualSuperaPlazo ⟨0⟩ ⟨90⟩ = false ∧
    concesionPlayaBahiaSeExtingueArt72 .moraPagoAnualSuperaPlazo ⟨0⟩ ⟨91⟩ = true := by
  decide

example :
    -- Art. 75, 86, 87 (20 años marina, laboratorio, tubería)
    concesionMarinaEnPlazoArt75 ⟨19⟩ = true ∧
    concesionMarinaEnPlazoArt75 ⟨20⟩ = true ∧
    concesionMarinaEnPlazoArt75 ⟨21⟩ = false ∧
    laboratorioYTuberiaVigentesArt86_88 ⟨19⟩ ⟨20⟩ false true = true ∧
    laboratorioYTuberiaVigentesArt86_88 ⟨20⟩ ⟨20⟩ false true = true ∧
    laboratorioYTuberiaVigentesArt86_88 ⟨21⟩ ⟨20⟩ false true = false ∧
    laboratorioYTuberiaVigentesArt86_88 ⟨20⟩ ⟨19⟩ false true = true ∧
    laboratorioYTuberiaVigentesArt86_88 ⟨20⟩ ⟨21⟩ false true = false ∧
    -- Art. 102 y 104 (1 milla, 8 millas)
    clasificaZonaCosteraArt102_104 0 = .primeraMillaReproduccion ∧
    clasificaZonaCosteraArt102_104 1 = .primeraMillaReproduccion ∧
    clasificaZonaCosteraArt102_104 2 = .entreUnaYOchoMillasArtesanal ∧
    clasificaZonaCosteraArt102_104 7 = .entreUnaYOchoMillasArtesanal ∧
    clasificaZonaCosteraArt102_104 8 = .entreUnaYOchoMillasArtesanal ∧
    clasificaZonaCosteraArt102_104 9 = .masAllaDeOchoMillas ∧
    -- Art. 120 (3 meses), Art. 129 (1 año ind, 2 años art), Art. 133 (3 años), Art. 137 (2 años), Art. 155 (5 años)
    entregaResultadosInvestigacionEnPlazoArt120 ⟨2⟩ = true ∧
    entregaResultadosInvestigacionEnPlazoArt120 ⟨3⟩ = true ∧
    entregaResultadosInvestigacionEnPlazoArt120 ⟨4⟩ = false ∧
    permisoPescaVigenteArt129 .industrial ⟨0⟩ = true ∧
    permisoPescaVigenteArt129 .industrial ⟨1⟩ = true ∧
    permisoPescaVigenteArt129 .industrial ⟨2⟩ = false ∧
    permisoPescaVigenteArt129 .artesanal ⟨1⟩ = true ∧
    permisoPescaVigenteArt129 .artesanal ⟨2⟩ = true ∧
    permisoPescaVigenteArt129 .artesanal ⟨3⟩ = false ∧
    construccionOImportacionEnPlazoArt133 ⟨2⟩ = true ∧
    construccionOImportacionEnPlazoArt133 ⟨3⟩ = true ∧
    construccionOImportacionEnPlazoArt133 ⟨4⟩ = false ∧
    permisoExtinguidoPorInactividadArt137 ⟨1⟩ false = false ∧
    permisoExtinguidoPorInactividadArt137 ⟨2⟩ false = true ∧
    permisoExtinguidoPorInactividadArt137 ⟨3⟩ false = true ∧
    fletamentoNaveExtranjeraValidoArt155 true ⟨4⟩ = true ∧
    fletamentoNaveExtranjeraValidoArt155 true ⟨5⟩ = true ∧
    fletamentoNaveExtranjeraValidoArt155 true ⟨6⟩ = false ∧
    -- Art. 194 (1 año reincidencia), Art. 207 (1..100 SBU, 30d/365d, 4 muy graves, 3 graves)
    esReincidenciaAgravanteArt194 ⟨0⟩ = true ∧
    esReincidenciaAgravanteArt194 ⟨1⟩ = true ∧
    esReincidenciaAgravanteArt194 ⟨2⟩ = false ∧
    multaAcuicolaEnRangoArt207 ⟨0⟩ = false ∧
    multaAcuicolaEnRangoArt207 ⟨1⟩ = true ∧
    multaAcuicolaEnRangoArt207 ⟨2⟩ = true ∧
    multaAcuicolaEnRangoArt207 ⟨99⟩ = true ∧
    multaAcuicolaEnRangoArt207 ⟨100⟩ = true ∧
    multaAcuicolaEnRangoArt207 ⟨101⟩ = false ∧
    aplicaSuspensionReincidenciaAcuicolaArt207 true ⟨364⟩ = ⟨30⟩ ∧
    aplicaSuspensionReincidenciaAcuicolaArt207 true ⟨365⟩ = ⟨30⟩ ∧
    aplicaSuspensionReincidenciaAcuicolaArt207 true ⟨366⟩ = ⟨0⟩ ∧
    aplicaRevocatoriaAcuicolaArt207 3 ⟨365⟩ = false ∧
    aplicaRevocatoriaAcuicolaArt207 4 ⟨365⟩ = true ∧
    aplicaRevocatoriaAcuicolaArt207 5 ⟨365⟩ = true ∧
    gravedadEfectivaAcuicolaArt207 .grave 2 = .grave ∧
    gravedadEfectivaAcuicolaArt207 .grave 3 = .muyGrave ∧
    gravedadEfectivaAcuicolaArt207 .grave 4 = .muyGrave := by
  decide

example :
    -- Art. 209 (10d / 30d), Art. 215 (1..1500 SBU), Art. 216 (10%, 1..3m / 6..12m)
    diasClausuraAcuicolaArt209 false = ⟨10⟩ ∧
    diasClausuraAcuicolaArt209 true = ⟨30⟩ ∧
    multaPesqueraEnRangoArt215 ⟨0⟩ = false ∧
    multaPesqueraEnRangoArt215 ⟨1⟩ = true ∧
    multaPesqueraEnRangoArt215 ⟨2⟩ = true ∧
    multaPesqueraEnRangoArt215 ⟨1499⟩ = true ∧
    multaPesqueraEnRangoArt215 ⟨1500⟩ = true ∧
    multaPesqueraEnRangoArt215 ⟨1501⟩ = false ∧
    multaCapitanCentavosArt216 ⟨10000⟩ = ⟨1000⟩ ∧
    suspensionCapitanEnRangoArt216 false ⟨0⟩ = false ∧
    suspensionCapitanEnRangoArt216 false ⟨1⟩ = true ∧
    suspensionCapitanEnRangoArt216 false ⟨2⟩ = true ∧
    suspensionCapitanEnRangoArt216 false ⟨3⟩ = true ∧
    suspensionCapitanEnRangoArt216 false ⟨4⟩ = false ∧
    suspensionCapitanEnRangoArt216 true ⟨5⟩ = false ∧
    suspensionCapitanEnRangoArt216 true ⟨6⟩ = true ∧
    suspensionCapitanEnRangoArt216 true ⟨7⟩ = true ∧
    suspensionCapitanEnRangoArt216 true ⟨11⟩ = true ∧
    suspensionCapitanEnRangoArt216 true ⟨12⟩ = true ∧
    suspensionCapitanEnRangoArt216 true ⟨13⟩ = false ∧
    -- Art. 222 (+90d), Art. 225 (180d), Art. 229 (2 años, 5 días, 25% y 50%)
    diasSuspensionPorIncumplimientoArt222 ⟨30⟩ = ⟨120⟩ ∧
    sancionPescaEnZonaReservaArt225 true = ⟨180⟩ ∧
    montoAPagarConReduccionArt229 ⟨10000⟩ true true ⟨1⟩ .dentroDeCincoDiasPostResolucion ⟨5⟩ = ⟨10000⟩ ∧
    montoAPagarConReduccionArt229 ⟨10000⟩ true true ⟨2⟩ .dentroDeCincoDiasPostResolucion ⟨4⟩ = ⟨7500⟩ ∧
    montoAPagarConReduccionArt229 ⟨10000⟩ true true ⟨2⟩ .dentroDeCincoDiasPostResolucion ⟨5⟩ = ⟨7500⟩ ∧
    montoAPagarConReduccionArt229 ⟨10000⟩ true true ⟨2⟩ .dentroDeCincoDiasPostResolucion ⟨6⟩ = ⟨10000⟩ ∧
    montoAPagarConReduccionArt229 ⟨10000⟩ true true ⟨3⟩ .reconocimientoEscritoPrevioResolucion ⟨0⟩ = ⟨5000⟩ ∧
    -- DG1 (4 consanguinidad, 2 afinidad), DG7 (10% IR), DT14 (14, 28)
    tieneInhabilidadConflictoInteresDG1 false 3 0 = true ∧
    tieneInhabilidadConflictoInteresDG1 false 4 0 = true ∧
    tieneInhabilidadConflictoInteresDG1 false 5 0 = false ∧
    tieneInhabilidadConflictoInteresDG1 false 0 1 = true ∧
    tieneInhabilidadConflictoInteresDG1 false 0 2 = true ∧
    tieneInhabilidadConflictoInteresDG1 false 0 3 = false ∧
    reduccionIRReinversionInvestigacionDG7 ⟨10000⟩ true = ⟨1000⟩ ∧
    remisionOrganicaRealArt14Num28 13 28 = false ∧
    remisionOrganicaRealArt14Num28 14 27 = false ∧
    remisionOrganicaRealArt14Num28 14 28 = true ∧
    remisionOrganicaRealArt14Num28 15 28 = false ∧
    remisionOrganicaRealArt14Num28 14 29 = false := by
  decide

example :
    -- DT1..DT14 fronteras exactas (x-1, x, x+1) para cada plazo transitorio
    cumplePlazosTransitoriosMesesDT1_6_8_9_11 ⟨6⟩ ⟨6⟩ ⟨5⟩ ⟨18⟩ ⟨6⟩ ⟨6⟩ ⟨6⟩ ⟨24⟩ ⟨24⟩ ⟨12⟩ = true ∧
    cumplePlazosTransitoriosMesesDT1_6_8_9_11 ⟨7⟩ ⟨6⟩ ⟨5⟩ ⟨18⟩ ⟨6⟩ ⟨6⟩ ⟨6⟩ ⟨24⟩ ⟨24⟩ ⟨12⟩ = false ∧
    cumplePlazosTransitoriosMesesDT1_6_8_9_11 ⟨6⟩ ⟨7⟩ ⟨5⟩ ⟨18⟩ ⟨6⟩ ⟨6⟩ ⟨6⟩ ⟨24⟩ ⟨24⟩ ⟨12⟩ = false ∧
    cumplePlazosTransitoriosMesesDT1_6_8_9_11 ⟨6⟩ ⟨6⟩ ⟨4⟩ ⟨18⟩ ⟨6⟩ ⟨6⟩ ⟨6⟩ ⟨24⟩ ⟨24⟩ ⟨12⟩ = true ∧
    cumplePlazosTransitoriosMesesDT1_6_8_9_11 ⟨6⟩ ⟨6⟩ ⟨6⟩ ⟨18⟩ ⟨6⟩ ⟨6⟩ ⟨6⟩ ⟨24⟩ ⟨24⟩ ⟨12⟩ = false ∧
    cumplePlazosTransitoriosMesesDT1_6_8_9_11 ⟨6⟩ ⟨6⟩ ⟨5⟩ ⟨17⟩ ⟨6⟩ ⟨6⟩ ⟨6⟩ ⟨24⟩ ⟨24⟩ ⟨12⟩ = true ∧
    cumplePlazosTransitoriosMesesDT1_6_8_9_11 ⟨6⟩ ⟨6⟩ ⟨5⟩ ⟨19⟩ ⟨6⟩ ⟨6⟩ ⟨6⟩ ⟨24⟩ ⟨24⟩ ⟨12⟩ = false ∧
    cumplePlazosTransitoriosMesesDT1_6_8_9_11 ⟨6⟩ ⟨6⟩ ⟨5⟩ ⟨18⟩ ⟨7⟩ ⟨6⟩ ⟨6⟩ ⟨24⟩ ⟨24⟩ ⟨12⟩ = false ∧
    cumplePlazosTransitoriosMesesDT1_6_8_9_11 ⟨6⟩ ⟨6⟩ ⟨5⟩ ⟨18⟩ ⟨6⟩ ⟨7⟩ ⟨6⟩ ⟨24⟩ ⟨24⟩ ⟨12⟩ = false ∧
    cumplePlazosTransitoriosMesesDT1_6_8_9_11 ⟨6⟩ ⟨6⟩ ⟨5⟩ ⟨18⟩ ⟨6⟩ ⟨6⟩ ⟨7⟩ ⟨24⟩ ⟨24⟩ ⟨12⟩ = false ∧
    cumplePlazosTransitoriosMesesDT1_6_8_9_11 ⟨6⟩ ⟨6⟩ ⟨5⟩ ⟨18⟩ ⟨6⟩ ⟨6⟩ ⟨6⟩ ⟨25⟩ ⟨24⟩ ⟨12⟩ = false ∧
    cumplePlazosTransitoriosMesesDT1_6_8_9_11 ⟨6⟩ ⟨6⟩ ⟨5⟩ ⟨18⟩ ⟨6⟩ ⟨6⟩ ⟨6⟩ ⟨24⟩ ⟨25⟩ ⟨12⟩ = false ∧
    cumplePlazosTransitoriosMesesDT1_6_8_9_11 ⟨6⟩ ⟨6⟩ ⟨5⟩ ⟨18⟩ ⟨6⟩ ⟨6⟩ ⟨6⟩ ⟨24⟩ ⟨24⟩ ⟨11⟩ = true ∧
    cumplePlazosTransitoriosMesesDT1_6_8_9_11 ⟨6⟩ ⟨6⟩ ⟨5⟩ ⟨18⟩ ⟨6⟩ ⟨6⟩ ⟨6⟩ ⟨24⟩ ⟨24⟩ ⟨13⟩ = false ∧
    cumpleTransitoriasDiasYReportesDT7_10_12_13_14 ⟨59⟩ ⟨2⟩ ⟨6⟩ ⟨2500⟩ ⟨120⟩ ⟨6⟩ ⟨3⟩ ⟨30⟩ ⟨180⟩ = true ∧
    cumpleTransitoriasDiasYReportesDT7_10_12_13_14 ⟨60⟩ ⟨2⟩ ⟨6⟩ ⟨2500⟩ ⟨120⟩ ⟨6⟩ ⟨3⟩ ⟨30⟩ ⟨180⟩ = true ∧
    cumpleTransitoriasDiasYReportesDT7_10_12_13_14 ⟨61⟩ ⟨2⟩ ⟨6⟩ ⟨2500⟩ ⟨120⟩ ⟨6⟩ ⟨3⟩ ⟨30⟩ ⟨180⟩ = false ∧
    cumpleTransitoriasDiasYReportesDT7_10_12_13_14 ⟨60⟩ ⟨3⟩ ⟨6⟩ ⟨2500⟩ ⟨120⟩ ⟨6⟩ ⟨3⟩ ⟨30⟩ ⟨180⟩ = false ∧
    cumpleTransitoriasDiasYReportesDT7_10_12_13_14 ⟨60⟩ ⟨2⟩ ⟨7⟩ ⟨2500⟩ ⟨120⟩ ⟨6⟩ ⟨3⟩ ⟨30⟩ ⟨180⟩ = false ∧
    cumpleTransitoriasDiasYReportesDT7_10_12_13_14 ⟨60⟩ ⟨2⟩ ⟨6⟩ ⟨2499⟩ ⟨120⟩ ⟨6⟩ ⟨3⟩ ⟨30⟩ ⟨180⟩ = false ∧
    cumpleTransitoriasDiasYReportesDT7_10_12_13_14 ⟨60⟩ ⟨2⟩ ⟨6⟩ ⟨2501⟩ ⟨120⟩ ⟨6⟩ ⟨3⟩ ⟨30⟩ ⟨180⟩ = true ∧
    cumpleTransitoriasDiasYReportesDT7_10_12_13_14 ⟨60⟩ ⟨2⟩ ⟨6⟩ ⟨2500⟩ ⟨119⟩ ⟨6⟩ ⟨3⟩ ⟨30⟩ ⟨180⟩ = true ∧
    cumpleTransitoriasDiasYReportesDT7_10_12_13_14 ⟨60⟩ ⟨2⟩ ⟨6⟩ ⟨2500⟩ ⟨121⟩ ⟨6⟩ ⟨3⟩ ⟨30⟩ ⟨180⟩ = false ∧
    cumpleTransitoriasDiasYReportesDT7_10_12_13_14 ⟨60⟩ ⟨2⟩ ⟨6⟩ ⟨2500⟩ ⟨120⟩ ⟨7⟩ ⟨3⟩ ⟨30⟩ ⟨180⟩ = false ∧
    cumpleTransitoriasDiasYReportesDT7_10_12_13_14 ⟨60⟩ ⟨2⟩ ⟨6⟩ ⟨2500⟩ ⟨120⟩ ⟨6⟩ ⟨4⟩ ⟨30⟩ ⟨180⟩ = false ∧
    cumpleTransitoriasDiasYReportesDT7_10_12_13_14 ⟨60⟩ ⟨2⟩ ⟨6⟩ ⟨2500⟩ ⟨120⟩ ⟨6⟩ ⟨3⟩ ⟨29⟩ ⟨180⟩ = true ∧
    cumpleTransitoriasDiasYReportesDT7_10_12_13_14 ⟨60⟩ ⟨2⟩ ⟨6⟩ ⟨2500⟩ ⟨120⟩ ⟨6⟩ ⟨3⟩ ⟨31⟩ ⟨180⟩ = false ∧
    cumpleTransitoriasDiasYReportesDT7_10_12_13_14 ⟨60⟩ ⟨2⟩ ⟨6⟩ ⟨2500⟩ ⟨120⟩ ⟨6⟩ ⟨3⟩ ⟨30⟩ ⟨179⟩ = true ∧
    cumpleTransitoriasDiasYReportesDT7_10_12_13_14 ⟨60⟩ ⟨2⟩ ⟨6⟩ ⟨2500⟩ ⟨120⟩ ⟨6⟩ ⟨3⟩ ⟨30⟩ ⟨181⟩ = false ∧
    -- DFU y restantes definiciones usadas
    leyAcuiculturaVigenteEnFechaDFU ⟨2020, 4, 20⟩ = false ∧
    leyAcuiculturaVigenteEnFechaDFU ⟨2020, 4, 21⟩ = true ∧
    leyAcuiculturaVigenteEnFechaDFU ⟨2020, 4, 22⟩ = true ∧
    normaPreviaVigenteTrasDerogatorias .codificacionLeyPesca2005 .leyOrganica = false ∧
    normaPreviaVigenteTrasDerogatorias .normaInferiorOIgualContraria .constitucion = true ∧
    exceptuadoTasaPuertosRef2 true false = true ∧
    aplicaReformaCOOTAD554Ref1 true = true := by
  decide

example :
    regimenAplicacionArt2 .reservaMarinaGalapagos .banderaEcuatoriana true = .loregGalapagosArtesanal ∧
    regimenAplicacionArt2 .aguasTercerEstado .extranjeroSinVinculo false = .sinJurisdiccionNacional ∧
    esBienNacionalRecursoArt5 false = true ∧
    esBienNacionalRecursoArt5 true = false ∧
    aplicaEnZonaAdyacenteZEEArt9 true false = true ∧
    esIntegranteSistemaArt11 .armadaDelEcuador false = true ∧
    esIntegranteSistemaArt11 .otraEntidadEjecutivaConvocada false = false ∧
    resolucionSistemaObligatoriaArt11 true = true ∧
    potestadEnteRectorArt13 true = true ∧
    requiereInformeTecnicoVinculanteArt18 true = true ∧
    fuenteValidaFondoArt24 .tasasMultasYVentaDecomisados false = true ∧
    destinoFondoValidoArt25 true = true ∧
    accesoSistemaInformacionArt27 true true = true ∧
    requiereHabilitacionSanitariaArt33 true = true ∧
    cumpleTrazabilidadEstablecimientoArt34 true true true = true ∧
    etapaSujetaDebidaDiligenciaArt36 .produccionPrimaria = true ∧
    enteRectorEmiteCertificadoArt37 .conformidadAPPCCoHACCP = true ∧
    requiereAutorizacionAmbientalArt41 true true = true ∧
    esIncentivoLegalArt45 .lineaCreditoBancaPublica = true ∧
    elegibleCreditoPreferencialArt46 true true = true ∧
    prendaSobreCultivosValidaArt51 true true = true ∧
    incumplimientoIncentivoSancionableArt52 true = true ∧
    actividadAcuicolaAutorizadaArt53_56 true = true ∧
    aperturaEspeciesExoticasAutorizableArt54 true true = true ∧
    vigenciaAutorizacionTierrasPrivadasArt60 true = true ∧
    autorizacionTierrasPrivadasVigenteArt62 .fallecimientoConSucesoresHabilitados = true ∧
    autorizacionTierrasPrivadasVigenteArt62 .insolvenciaOQuiebraJudicial = false ∧
    concesionNuevaPlayaBahiaPermitidaArt63 false = false ∧
    destinoAreaRevertidaArt73 true = "autoridad-ambiental-restauracion" ∧
    cultivoMarinoPermitidoArt77_79 true true = true ∧
    cumpleObligacionMariculturaArt80_84 true true true = true ∧
    validezContratoTraspasoAcuicolaArt93 true true = true ∧
    requiereTituloHabilitantePescaArt95 true true = true ∧
    operacionEnVedaPermitidaArt98_99 true true true = true ∧
    operacionEnVedaPermitidaArt98_99 true true false = false ∧
    pescaArtesanalReservadaNacionalesArt108 true true = true ∧
    tripulacionSolidariaNaveMenorArt111 false = true ∧
    zarpeArtesanalPermitidoArt112_113 true true = true ∧
    llevaDocumentosABordoArt116 true true true = true ∧
    pescaDeportivaArponValidaArt124 true = true ∧
    sustitucionNaveValidaArt135 120 100 true true = true ∧
    permisoNegadoArt136 .listaINDNR = true ∧
    permisoSinEfectoArt138 false true false = true ∧
    incrementoCapacidadBodegaPermitidoArt144 .incrementoSimpleProhibido = false ∧
    importacionPescaValidaArt146 true false = true ∧
    capturaIncidentalLegalArt149_150 10 10 false = true ∧
    actividadElasmobranquiosProhibidaArt152_153 true = true ∧
    transbordoPermitidoArt165 false true false = true ∧
    transitoZonaRestringidaPermitidoArt166 true true = true ∧
    requiereRastreoSatelitalArt168 true = true ∧
    autorizacionProcesamientoValidaArt173_175 true true = true ∧
    aptoParaHarinaOAceiteArt177 .rechazoCalidadOSubproductoConsumoHumano = true ∧
    aptoParaHarinaOAceiteArt177 .especieAmenazada = false ∧
    responsabilidadCopackingPlantaArt179 false true = true ∧
    importacionNoMenosExigenteArt181 true = true ∧
    comercializacionHabilitadaArt182_185 .restauranteOLocalTuristicoOMercadoAbastos false = true ∧
    procedeDecomisoAcuicolaArt210 false true false false false = true ∧
    suspensionObligatoriaArt219_221 .grave true = true ∧
    suspensionObligatoriaArt219_221 .grave false = false ∧
    ingresoPuertoBuqueExtranjeroPermitidoDG2 true true = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_DesarrolloDeLaAcuiculturaYPesca
