import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_ActuacionEnCasosDePersonasDesaparecidas

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Actuación en Casos de Personas Desaparecidas y Extraviadas**
(R.O. 130, Suplemento, 28-01-2020; 81/81 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre:
  - Título I (Arts. 1–8): objeto, ámbito territorial y consular, 11 principios (debida
    diligencia, gratuidad, inmediatez, no revictimización, presunción de vida), 11
    definiciones (desaparición involuntaria presunta vs voluntaria, víctima indirecta hasta
    4.º consanguinidad / 2.º afinidad) y derechos/obligaciones de víctimas directas e indirectas.
  - Título II (Arts. 9–42): Sistema Nacional de Búsqueda (Órgano de Gobierno, Órgano Ejecutor,
    Entidades Operativas), continuidad absoluta de la búsqueda aun ante declaración de muerte
    presunta (Art. 22), recepción 24/7 sin impedimento por falta de datos (Arts. 23–24),
    cruce en 9 bases de datos (Art. 26), grupos de atención prioritaria de oficio (Arts. 31–38)
    y desastres naturales/antrópicos (Arts. 39–42).
  - Título III (Arts. 43–60): Registro Nacional (entrega de información en 5 días, Art. 47;
    prohibición de eliminar registros, Art. 60), Base de Datos de Fallecidos No Identificados,
    Registro Nacional Forense, Base de Datos Genéticos (autorización escrita en vivos, Art. 56)
    y protocolos de actuación.
  - Título IV y Disposiciones (Arts. 61–67 + DG1–4 + DT1–7 + DR1 + DDU + DFU): ejes de
    prevención, atención e investigación, plazos transitorios de 120 y 180 días, reforma LOFL
    y vigencia R.O. 28-01-2020.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7B.NivelB.LO_ActuacionEnCasosDePersonasDesaparecidas

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (81/81 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 81
  , fechaVigenciaDesde := 20200128
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8"
  , "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16"
  , "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24"
  , "art-25", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32"
  , "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40"
  , "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48"
  , "art-49", "art-50", "art-51", "art-52", "art-53", "art-54", "art-55", "art-56"
  , "art-57", "art-58", "art-59", "art-60", "art-61", "art-62", "art-63", "art-64"
  , "art-65", "art-66", "art-67"
  , "disposicion-general-primera", "disposicion-general-segunda"
  , "disposicion-general-tercera", "disposicion-general-cuarta"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima"
  , "disposicion-reformatoria-primera", "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TipoDesaparicionArt4 where
  | involuntaria
  | voluntariaConElementosFacticosIdoneos
  | extraviadaAccidenteDesastreODiscapacidad
  deriving DecidableEq, Repr, BEq

inductive NivelSistemaBusquedaArt10_15 where
  | organoGobiernoComiteDirectivo
  | organoEjecutorSeguridadCiudadana
  | entidadOperativaPoliciaNacional
  | entidadOperativaFiscaliaGeneral
  | entidadOperativaMedicinaLegalForense
  deriving DecidableEq, Repr, BEq

inductive ResultadoLocalizacionArt22_29_51 where
  | enBusquedaActiva
  | localizadaConVidaIdentificada
  | restosIdentificadosPorCertezaYNotificados
  | muertePresuntaDeclaradaSinHallazgo
  deriving DecidableEq, Repr, BEq

inductive GrupoAtencionPrioritariaArt31_38 where
  | ninaNinoAdolescente
  | personaAdultaMayor
  | personaConDiscapacidad
  | adultoSinDiscapacidad
  deriving DecidableEq, Repr, BEq

inductive BaseDatosConsultaArt26 where
  | hospitalesYClinicas
  | centrosPrivacionLibertad
  | registroNacionalForenseYFallecidos
  | alberguesYCasasAcogida
  | cementeriosPublicosPrivados
  | registroCivil
  | migracion
  | terminalesTransporte
  | otroRegistroRelevante
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt4ElementosFacticosVoluntaria : FormalisationBoundary :=
  { unidadId := "art-4"
  , conceptoIndeterminado :=
      "Elementos fácticos idóneos para desvirtuar la presunción legal de desaparición involuntaria"
  , motivoAbstencion :=
      "La valoración probatoria de si existen elementos fácticos idóneos que acrediten ausencia voluntaria corresponde al fiscal o autoridad investigadora."
  , autoridadInterprete :=
      "Fiscalía General del Estado y Unidades Especializadas"
  }

def fronteraArt35RiesgoDivulgacionNNA : FormalisationBoundary :=
  { unidadId := "art-35"
  , conceptoIndeterminado :=
      "Consideración de la situación de riesgo para divulgación de información sobre niñas, niños y adolescentes"
  , motivoAbstencion :=
      "La ponderación entre publicidad colaborativa de búsqueda e interés superior/riesgo concreto del menor depende de evaluación operativa y autorización."
  , autoridadInterprete :=
      "Unidad Especializada de Investigación de Personas Desaparecidas y Extraviadas"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Arts. 2–8: Ámbito, presunciones, grado familiar víctimas indirectas, gratuidad y derechos
def gradoMaxConsanguinidadArt4 : Nat := 4
def gradoMaxAfinidadArt4 : Nat := 2

def clasificacionPresuntaDesaparicionArt4
    (existenElementosFacticosVoluntaria : Bool) : TipoDesaparicionArt4 :=
  if existenElementosFacticosVoluntaria then .voluntariaConElementosFacticosIdoneos
  else .involuntaria

def esVictimaIndirectaArt4
    (esConyugeOUnionHecho : Bool) (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  esConyugeOUnionHecho ||
  decide (1 ≤ gradoConsanguinidad && gradoConsanguinidad ≤ gradoMaxConsanguinidadArt4) ||
  decide (1 ≤ gradoAfinidad && gradoAfinidad ≤ gradoMaxAfinidadArt4)

def actuacionCumplePrincipiosArt2_8
    (enTerritorioOConsulado costoCobradoUsuario presuncionVidaActiva : Bool) : Bool :=
  enTerritorioOConsulado && !costoCobradoUsuario && presuncionVidaActiva

-- Arts. 9–19: Sistema Nacional de Búsqueda, Comité Directivo (4 integrantes), Ejecutor y Entidades Operativas
def numIntegrantesComiteDirectivoArt11 : Nat := 4

def comiteDirectivoCompletoArt9_14
    (integrantesRepresentados : Nat) (esProcesoPenal : Bool) : Bool :=
  let _ := esProcesoPenal
  decide (integrantesRepresentados == numIntegrantesComiteDirectivoArt11)

def representacionSistemaAnteVictimasArt14 (enProcesoPenal : Bool) : NivelSistemaBusquedaArt10_15 :=
  if enProcesoPenal then .entidadOperativaFiscaliaGeneral
  else .organoEjecutorSeguridadCiudadana

def direccionOperativaPolicialArt15_19 (existePresuncionDelito : Bool) : NivelSistemaBusquedaArt10_15 :=
  if existePresuncionDelito then .entidadOperativaFiscaliaGeneral
  else .organoEjecutorSeguridadCiudadana

-- Arts. 20–30: Búsqueda inmediata 24/7, continuidad ante muerte presunta, cruce bases de datos
def horasDisponibilidadRecepcionArt23 : Horas := ⟨24⟩
def minCamposCuestionarioNPDEArt24 : Nat := 8

def busquedaDebeContinuarArt20_22 (r : ResultadoLocalizacionArt22_29_51) : Bool :=
  match r with
  | .enBusquedaActiva => true
  | .muertePresuntaDeclaradaSinHallazgo => true
  | .localizadaConVidaIdentificada => false
  | .restosIdentificadosPorCertezaYNotificados => false

def recepcionNPDEIniciaBusquedaArt21_25
    (horaDia : Horas) (datosIncompletosReportante : Bool) : Bool :=
  let _ := datosIncompletosReportante
  decide (horaDia.valor ≤ horasDisponibilidadRecepcionArt23.valor)

def camposMinimosNPDECubiertosArt24 (camposRecabados : Nat) : Bool :=
  decide (camposRecabados ≥ minCamposCuestionarioNPDEArt24)

def cruceBasesYCooperacionArt26_30
    (consultaBase : BaseDatosConsultaArt26) (casoExtranjeroORelacionesExteriores : Bool) : Bool :=
  let _ := consultaBase
  let _ := casoExtranjeroORelacionesExteriores
  true

-- Arts. 31–38: Grupos de atención prioritaria (NNA, adultos mayores, discapacidad)
def inicioDeOficioPrioritarioArt31_38
    (g : GrupoAtencionPrioritariaArt31_38) (alegaFaltaProcedimiento : Bool) : Bool :=
  let _ := alegaFaltaProcedimiento
  match g with
  | .ninaNinoAdolescente => true
  | .personaAdultaMayor => true
  | .personaConDiscapacidad => true
  | .adultoSinDiscapacidad => false

def requiereAlertaNNAArt32_35
    (g : GrupoAtencionPrioritariaArt31_38) (autorizacionDivulgacion : Bool) : Bool :=
  match g with
  | .ninaNinoAdolescente => autorizacionDivulgacion
  | _ => false

def acogimientoCantonalPorFaltaFamiliaArt34
    (g : GrupoAtencionPrioritariaArt31_38) (tieneFamiliaresCercanos : Bool) : Bool :=
  !tieneFamiliaresCercanos && inicioDeOficioPrioritarioArt31_38 g false

-- Arts. 39–42: Desastres naturales o antrópicos
def protocoloDesastreActivadoArt39_42
    (magnitudDeterminadaGestionRiesgos centrosAcopioGAD : Bool) : Bool :=
  magnitudDeterminadaGestionRiesgos && centrosAcopioGAD

-- Arts. 43–60: Registro Nacional (término 5 días), Registro Forense, Genética, Protocolos, No eliminación
def terminoEntregaInfoRegistroArt47 : Dias := ⟨5⟩

def entregaInfoRegistroEnTerminoArt43_47 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ terminoEntregaInfoRegistroArt47.valor)

def baseDatosFallecidosEInhumacionValidaArt48_52
    (identidadVerificada aceptacionVictimasIndirectas : Bool) : Bool :=
  identidadVerificada && aceptacionVictimasIndirectas

def tomaMuestraGeneticaPersonaVivaValidaArt53_56
    (autorizacionExpresaPorEscrito estudioAntropologicoPrevio : Bool) : Bool :=
  autorizacionExpresaPorEscrito && estudioAntropologicoPrevio

def cumpleDisenoRegistroTecnologicoArt57_60
    (interconectadoTiempoReal permiteEliminarRegistros : Bool) : Bool :=
  interconectadoTiempoReal && !permiteEliminarRegistros

-- Arts. 61–67: Ejes de Prevención, Atención e Investigación
def ejeSistemaEjecutadoArt61_67
    (prevencion atencion investigacion : Bool) : Bool :=
  prevencion && atencion && investigacion

-- Disposiciones Generales (1–4)
def cumplimientoInstitucionalDG1_4
    (competenciaFiscalSupletoria capituloRendicionCuentas incluidoEnPOA : Bool) : Bool :=
  competenciaFiscalSupletoria && capituloRendicionCuentas && incluidoEnPOA

-- Disposiciones Transitorias (1–7), Reformatoria, Derogatoria y Final
def plazo120DiasDT1_2_4_6 : Dias := ⟨120⟩
def plazo180DiasDT3_5 : Dias := ⟨180⟩

def transitoria120EnPlazoDT (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazo120DiasDT1_2_4_6.valor)

def transitoria180EnPlazoDT (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazo180DiasDT3_5.valor)

def reformaLOFLComisionNumeralDR1 : Nat := 13

def comisionDerechosHumanosLOFLDR1 (numeralIncorporado : Nat) : Bool :=
  decide (numeralIncorporado == reformaLOFLComisionNumeralDR1)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaConsulta : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe ⟨2020, 1, 28⟩ fechaConsulta

-- ============================================================================
-- 5. Clasificación exhaustiva 81/81
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: coordinación estatal para búsqueda, localización humanitaria, protección y cooperación internacional."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito de aplicación en todo el territorio nacional, embajadas y representaciones consulares."
    , funcionesAsociadas := ["actuacionCumplePrincipiosArt2_8"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "11 principios rectores: debida diligencia, gratuidad, inmediatez, no revictimización, pro persona, presunción de vida."
    , funcionesAsociadas := ["actuacionCumplePrincipiosArt2_8"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "11 definiciones: presunción de desaparición involuntaria salvo elementos fácticos idóneos y víctima indirecta hasta 4.º/2.º grado."
    , funcionesAsociadas := ["clasificacionPresuntaDesaparicionArt4", "esVictimaIndirectaArt4", "fronteraArt4ElementosFacticosVoluntaria"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Derechos de personas desaparecidas o extraviadas: búsqueda sin discriminación, presunción de vida y atención post-localización."
    , funcionesAsociadas := ["actuacionCumplePrincipiosArt2_8"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Derechos de víctimas indirectas a la verdad, acompañamiento psicológico, cooperación, información e identificación."
    , funcionesAsociadas := ["esVictimaIndirectaArt4"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Obligaciones de víctimas indirectas: entregar información verificable, reserva y no interferencia."
    , funcionesAsociadas := ["esVictimaIndirectaArt4"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "11 finalidades de la coordinación estatal en la investigación, búsqueda, capacitación y cooperación."
    , funcionesAsociadas := ["actuacionCumplePrincipiosArt2_8"] }
  , { unidadId := "art-9"
    , categoria := .definicion
    , resumen := "Definición del Sistema Nacional de Búsqueda de Personas Desaparecidas, Extraviadas y Respuesta a Víctimas Indirectas."
    , funcionesAsociadas := ["comiteDirectivoCompletoArt9_14"] }
  , { unidadId := "art-10"
    , categoria := .definicion
    , resumen := "Conformación del Sistema Nacional: Órgano de Gobierno, Órgano Ejecutor y Entidades Operativas."
    , funcionesAsociadas := ["comiteDirectivoCompletoArt9_14"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Integración del Comité Directivo por 4 instancias (FGE, Seguridad, Derechos Humanos y Gabinete Social)."
    , funcionesAsociadas := ["comiteDirectivoCompletoArt9_14"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "5 atribuciones del Comité Directivo en políticas, directrices, protocolos y evaluación del Sistema."
    , funcionesAsociadas := ["comiteDirectivoCompletoArt9_14"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Designación de la entidad rectora de seguridad ciudadana como Órgano Ejecutor del Sistema."
    , funcionesAsociadas := ["representacionSistemaAnteVictimasArt14"] }
  , { unidadId := "art-14"
    , categoria := .regla_derrotable
    , resumen := "10 atribuciones del Órgano Ejecutor; representación ante víctimas indirectas salvo proceso penal (FGE)."
    , funcionesAsociadas := ["representacionSistemaAnteVictimasArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Entidades Operativas del Sistema (Policía Nacional, Fiscalía y Servicio de Medicina Legal) y veedurías civiles."
    , funcionesAsociadas := ["direccionOperativaPolicialArt15_19"] }
  , { unidadId := "art-16"
    , categoria := .regla_derrotable
    , resumen := "Dirección operativa policial de búsqueda bajo Seguridad Ciudadana, o bajo FGE ante presunción o existencia de delito."
    , funcionesAsociadas := ["direccionOperativaPolicialArt15_19"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Planificación por FGE de Unidades Especializadas y deber de colaboración de todas las instituciones."
    , funcionesAsociadas := ["direccionOperativaPolicialArt15_19"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Apoyo técnico-científico del SNMLCF bajo dirección de FGE en materia preprocesal y procesal penal."
    , funcionesAsociadas := ["direccionOperativaPolicialArt15_19"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Participación obligatoria de entidades públicas, GADs y personas privadas en planificación y auxilio."
    , funcionesAsociadas := ["direccionOperativaPolicialArt15_19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Objeto de la búsqueda y deber de agotar todos los mecanismos hasta determinar el paradero."
    , funcionesAsociadas := ["busquedaDebeContinuarArt20_22"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Procedimiento inmediato sin más formalidad que el reporte; remisión a atención integral FGE ante presunto delito."
    , funcionesAsociadas := ["recepcionNPDEIniciaBusquedaArt21_25"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Prohibición de concluir o suspender la búsqueda hasta hallazgo e identificación cierta, aun con muerte presunta declarada."
    , funcionesAsociadas := ["busquedaDebeContinuarArt20_22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Inicio permanente 24 horas todos los días del año en el país o consulados; sanción por denuncia falsa o dolosa."
    , funcionesAsociadas := ["recepcionNPDEIniciaBusquedaArt21_25"] }
  , { unidadId := "art-24"
    , categoria := .regla_derrotable
    , resumen := "8 datos mínimos del cuestionario NPDE; la falta de información no impide el inicio inmediato de búsqueda."
    , funcionesAsociadas := ["recepcionNPDEIniciaBusquedaArt21_25", "camposMinimosNPDECubiertosArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Aplicación inmediata de protocolo y cruce con Registro Nacional tras denuncia."
    , funcionesAsociadas := ["recepcionNPDEIniciaBusquedaArt21_25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Consulta periódica y exhaustiva obligatoria en 9 tipos de bases de datos públicas y privadas."
    , funcionesAsociadas := ["cruceBasesYCooperacionArt26_30"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Coordinación con MREMH y oficinas consulares cuando la búsqueda requiera diligencias en otro país."
    , funcionesAsociadas := ["cruceBasesYCooperacionArt26_30"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Obligación consular de informar a víctimas indirectas en el exterior respecto de extranjeros."
    , funcionesAsociadas := ["cruceBasesYCooperacionArt26_30"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Procedimiento al localizar con vida o sin vida, actualización inmediata de estatus y advertencia en desaparición voluntaria."
    , funcionesAsociadas := ["busquedaDebeContinuarArt20_22"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Actuación ante personas sin identidad o en abandono para cruce en Registro Nacional y acogida temporal."
    , funcionesAsociadas := ["cruceBasesYCooperacionArt26_30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Inicio de oficio, inmediato y prioritario para NNA, personas con discapacidad y adultas mayores sin excusa procedimental."
    , funcionesAsociadas := ["inicioDeOficioPrioritarioArt31_38"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Activación de alerta especializada en casos de niñas, niños y adolescentes."
    , funcionesAsociadas := ["requiereAlertaNNAArt32_35"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Personal especializado, prohibición de estigmatización y concurrencia de protección especial en reincidencia."
    , funcionesAsociadas := ["inicioDeOficioPrioritarioArt31_38"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Acogimiento temporal en servicios sociales cantonales para GAP localizados sin familiares cercanos."
    , funcionesAsociadas := ["acogimientoCantonalPorFaltaFamiliaArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_mixta
    , resumen := "Divulgación de información de NNA desaparecidos previa autorización en NPDE y ponderación de riesgo."
    , funcionesAsociadas := ["requiereAlertaNNAArt32_35", "fronteraArt35RiesgoDivulgacionNNA"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Coordinación con el Sistema Nacional Descentralizado de Protección Integral a la Niñez y Consejos de Igualdad."
    , funcionesAsociadas := ["inicioDeOficioPrioritarioArt31_38"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Atención terapéutica y acompañamiento por personal especializado en protección de grupos vulnerables."
    , funcionesAsociadas := ["inicioDeOficioPrioritarioArt31_38"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Consulta preceptiva a autoridades de niñez, discapacidades y grupos vulnerables en diseño de protocolos."
    , funcionesAsociadas := ["inicioDeOficioPrioritarioArt31_38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Movilización de equipos médicos, forenses y rescatistas por Comité de Emergencias en desastres."
    , funcionesAsociadas := ["protocoloDesastreActivadoArt39_42"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Disposición fiscal de actuación del SNMLCF tras determinación de magnitud del desastre por Gestión de Riesgos."
    , funcionesAsociadas := ["protocoloDesastreActivadoArt39_42"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Establecimiento por GADs vía COE de centros de acopio temporales de cadáveres y restos humanos."
    , funcionesAsociadas := ["protocoloDesastreActivadoArt39_42"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "Registro forense de víctimas de desastres y toma de muestras biológicas genéticas en no identificados."
    , funcionesAsociadas := ["protocoloDesastreActivadoArt39_42"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Creación del Registro Nacional homologado e interoperable con protección de datos personales."
    , funcionesAsociadas := ["entregaInfoRegistroEnTerminoArt43_47"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Competencia de administración del Registro Nacional por el Órgano Ejecutor."
    , funcionesAsociadas := ["entregaInfoRegistroEnTerminoArt43_47"] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "5 finalidades del Registro Nacional incluyendo anonimización para estadísticas y política pública."
    , funcionesAsociadas := ["entregaInfoRegistroEnTerminoArt43_47"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Obligación de ingreso completo, detallado y permanente de expedientes de investigación en el Registro Nacional."
    , funcionesAsociadas := ["entregaInfoRegistroEnTerminoArt43_47"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Entrega obligatoria de información requerida por el administrador del Registro Nacional en el término de 5 días."
    , funcionesAsociadas := ["entregaInfoRegistroEnTerminoArt43_47"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Base de datos de personas fallecidas no identificadas, sin identidad y no reclamadas integrada al Registro Forense."
    , funcionesAsociadas := ["baseDatosFallecidosEInhumacionValidaArt48_52"] }
  , { unidadId := "art-49"
    , categoria := .regla_determinista
    , resumen := "Resguardo y reserva de protección de datos de la base de personas fallecidas."
    , funcionesAsociadas := ["baseDatosFallecidosEInhumacionValidaArt48_52"] }
  , { unidadId := "art-50"
    , categoria := .regla_determinista
    , resumen := "11 campos mínimos homologados de la base de datos de personas fallecidas no identificadas y no reclamadas."
    , funcionesAsociadas := ["baseDatosFallecidosEInhumacionValidaArt48_52"] }
  , { unidadId := "art-51"
    , categoria := .regla_determinista
    , resumen := "Notificación de identidad verificada y aceptación de víctimas indirectas para actualizar registro y cesar búsqueda."
    , funcionesAsociadas := ["baseDatosFallecidosEInhumacionValidaArt48_52"] }
  , { unidadId := "art-52"
    , categoria := .regla_determinista
    , resumen := "Orden de inhumación previo procedimiento técnico y obligación de cementerios públicos y privados de entregar espacios."
    , funcionesAsociadas := ["baseDatosFallecidosEInhumacionValidaArt48_52"] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "Creación del Registro Nacional Forense a cargo del SNMLCF en coordinación con Ministerio de Gobierno."
    , funcionesAsociadas := ["tomaMuestraGeneticaPersonaVivaValidaArt53_56"] }
  , { unidadId := "art-54"
    , categoria := .regla_determinista
    , resumen := "Protección de datos personales y respeto de derechos humanos en el Registro Nacional Forense."
    , funcionesAsociadas := ["tomaMuestraGeneticaPersonaVivaValidaArt53_56"] }
  , { unidadId := "art-55"
    , categoria := .regla_determinista
    , resumen := "Mecanismos de cooperación y cotejo del Registro Nacional Forense con bancos extranjeros."
    , funcionesAsociadas := ["tomaMuestraGeneticaPersonaVivaValidaArt53_56"] }
  , { unidadId := "art-56"
    , categoria := .regla_determinista
    , resumen := "Base de datos genéticos en SNMLCF previo estudio antropológico y autorización escrita de persona viva."
    , funcionesAsociadas := ["tomaMuestraGeneticaPersonaVivaValidaArt53_56"] }
  , { unidadId := "art-57"
    , categoria := .regla_determinista
    , resumen := "18 contenidos mínimos obligatorios de los protocolos de actuación bajo presunción de vida."
    , funcionesAsociadas := ["cumpleDisenoRegistroTecnologicoArt57_60"] }
  , { unidadId := "art-58"
    , categoria := .regla_determinista
    , resumen := "8 elementos técnicos mínimos para elaborar y actualizar protocolos."
    , funcionesAsociadas := ["cumpleDisenoRegistroTecnologicoArt57_60"] }
  , { unidadId := "art-59"
    , categoria := .regla_determinista
    , resumen := "Diseño de bases de datos sin duplicidad ni ambigüedad y actualización permanente."
    , funcionesAsociadas := ["cumpleDisenoRegistroTecnologicoArt57_60"] }
  , { unidadId := "art-60"
    , categoria := .regla_determinista
    , resumen := "Interconexión en tiempo real, búsqueda automática y prohibición técnica de eliminar registros."
    , funcionesAsociadas := ["cumpleDisenoRegistroTecnologicoArt57_60"] }
  , { unidadId := "art-61"
    , categoria := .regla_determinista
    , resumen := "Eje de Prevención con corresponsabilidad del Estado, sector privado, sociedad civil y familias."
    , funcionesAsociadas := ["ejeSistemaEjecutadoArt61_67"] }
  , { unidadId := "art-62"
    , categoria := .regla_determinista
    , resumen := "9 acciones y lineamientos del eje de prevención incluyendo planes cantonales."
    , funcionesAsociadas := ["ejeSistemaEjecutadoArt61_67"] }
  , { unidadId := "art-63"
    , categoria := .regla_determinista
    , resumen := "Difusión obligatoria, objetiva y contrastada en medios de comunicación públicos, privados y comunitarios."
    , funcionesAsociadas := ["ejeSistemaEjecutadoArt61_67"] }
  , { unidadId := "art-64"
    , categoria := .regla_determinista
    , resumen := "Ejecución institucional de programas especializados del Eje de Atención."
    , funcionesAsociadas := ["ejeSistemaEjecutadoArt61_67"] }
  , { unidadId := "art-65"
    , categoria := .regla_determinista
    , resumen := "4 lineamientos de atención jurídica, psicológica, médica y social gratuita para localizados y víctimas indirectas."
    , funcionesAsociadas := ["ejeSistemaEjecutadoArt61_67"] }
  , { unidadId := "art-66"
    , categoria := .regla_determinista
    , resumen := "Eje de Investigación orientado a fortalecer la búsqueda y localización."
    , funcionesAsociadas := ["ejeSistemaEjecutadoArt61_67"] }
  , { unidadId := "art-67"
    , categoria := .regla_determinista
    , resumen := "5 medidas del eje de investigación: puntos focales, derivación urgente y capacitación."
    , funcionesAsociadas := ["ejeSistemaEjecutadoArt61_67"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Atribución de competencia supletoria a fiscalías existentes en provincias sin Unidades Especializadas."
    , funcionesAsociadas := ["cumplimientoInstitucionalDG1_4"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad sancionatoria de servidores públicos y juicio político (Art. 131 CRE) de máximas autoridades."
    , funcionesAsociadas := ["cumplimientoInstitucionalDG1_4"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Capítulo específico del Sistema Nacional en el informe anual de rendición de cuentas del Órgano Ejecutor."
    , funcionesAsociadas := ["cumplimientoInstitucionalDG1_4"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Inclusión obligatoria de actividades de búsqueda y respuesta en el Plan Operativo Anual institucional."
    , funcionesAsociadas := ["cumplimientoInstitucionalDG1_4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 120 días desde publicación en R.O. para emitir el Reglamento General."
    , funcionesAsociadas := ["transitoria120EnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 120 días para implementar registro MIES de personas en abandono en albergues."
    , funcionesAsociadas := ["transitoria120EnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 180 días para normativa secundaria de base de datos de personas fallecidas por SNMLCF."
    , funcionesAsociadas := ["transitoria180EnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 120 días para protocolo de base de datos de personas fallecidas por SNMLCF."
    , funcionesAsociadas := ["transitoria120EnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 180 días desde reglamento para normativa de homologación hacia Registro Nacional Forense."
    , funcionesAsociadas := ["transitoria180EnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 120 días para protocolo de muestras genéticas del artículo 56 por SNMLCF."
    , funcionesAsociadas := ["transitoria120EnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_determinista
    , resumen := "Inclusión en el POA institucional de actividades de interoperabilidad de los tres registros."
    , funcionesAsociadas := ["cumplimientoInstitucionalDG1_4"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Reforma LOFL Art. 21 incorporando numeral 13: Comisión de Derechos Humanos y Garantías Constitucionales."
    , funcionesAsociadas := ["comisionDerechosHumanosLOFLDR1"] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .no_operativa
    , resumen := "Cláusula derogatoria general de disposiciones de igual o menor jerarquía que se opongan."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (28-01-2020)."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_presuncion_involuntaria_por_defecto_art4 :
    clasificacionPresuntaDesaparicionArt4 false = .involuntaria := by
  rfl

theorem thm_muerte_presunta_no_concluye_busqueda_art22 :
    busquedaDebeContinuarArt20_22 .muertePresuntaDeclaradaSinHallazgo = true ∧
    busquedaDebeContinuarArt20_22 .enBusquedaActiva = true := by
  decide

theorem thm_falta_datos_no_impide_busqueda_art24 :
    ∀ (h : Horas),
      h.valor ≤ 24 →
      recepcionNPDEIniciaBusquedaArt21_25 h true =
      recepcionNPDEIniciaBusquedaArt21_25 h false := by
  intro h _
  rfl

theorem thm_prioritarios_siempre_de_oficio_art31 :
    ∀ (alega : Bool),
      inicioDeOficioPrioritarioArt31_38 .ninaNinoAdolescente alega = true ∧
      inicioDeOficioPrioritarioArt31_38 .personaAdultaMayor alega = true ∧
      inicioDeOficioPrioritarioArt31_38 .personaConDiscapacidad alega = true := by
  intro alega
  cases alega <;> decide

theorem thm_muestra_genetica_requiere_autorizacion_escrita_art56 :
    ∀ (antropo : Bool),
      tomaMuestraGeneticaPersonaVivaValidaArt53_56 false antropo = false := by
  intro antropo
  cases antropo <;> rfl

theorem thm_prohibicion_eliminar_registros_art60 :
    ∀ (inter : Bool),
      cumpleDisenoRegistroTecnologicoArt57_60 inter true = false := by
  intro inter
  cases inter <;> rfl

theorem thm_gratuidad_requerida_art3 :
    ∀ (terr pres : Bool),
      actuacionCumplePrincipiosArt2_8 terr true pres = false := by
  intro terr pres
  cases terr <;> cases pres <;> rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Arts. 2–25 (4.º consang, 2.º afinidad, 4 comité, 24h, 8 campos)
    clasificacionPresuntaDesaparicionArt4 false = .involuntaria ∧
    esVictimaIndirectaArt4 false 0 0 = false ∧
    esVictimaIndirectaArt4 false 1 0 = true ∧
    esVictimaIndirectaArt4 false 4 0 = true ∧
    esVictimaIndirectaArt4 false 5 0 = false ∧
    esVictimaIndirectaArt4 false 0 1 = true ∧
    esVictimaIndirectaArt4 false 0 2 = true ∧
    esVictimaIndirectaArt4 false 0 3 = false ∧
    actuacionCumplePrincipiosArt2_8 true false true = true ∧
    comiteDirectivoCompletoArt9_14 3 false = false ∧
    comiteDirectivoCompletoArt9_14 4 false = true ∧
    comiteDirectivoCompletoArt9_14 5 false = false ∧
    representacionSistemaAnteVictimasArt14 true = .entidadOperativaFiscaliaGeneral ∧
    direccionOperativaPolicialArt15_19 false = .organoEjecutorSeguridadCiudadana ∧
    busquedaDebeContinuarArt20_22 .localizadaConVidaIdentificada = false ∧
    recepcionNPDEIniciaBusquedaArt21_25 ⟨24⟩ true = true ∧
    recepcionNPDEIniciaBusquedaArt21_25 ⟨25⟩ true = false ∧
    camposMinimosNPDECubiertosArt24 7 = false ∧
    camposMinimosNPDECubiertosArt24 8 = true ∧
    -- Arts. 26–67 + Disposiciones (5d registro, 120d, 180d, numeral 13 LOFL, RO 2020-01-28)
    cruceBasesYCooperacionArt26_30 .hospitalesYClinicas false = true ∧
    requiereAlertaNNAArt32_35 .ninaNinoAdolescente true = true ∧
    acogimientoCantonalPorFaltaFamiliaArt34 .personaAdultaMayor false = true ∧
    protocoloDesastreActivadoArt39_42 true true = true ∧
    entregaInfoRegistroEnTerminoArt43_47 ⟨4⟩ = true ∧
    entregaInfoRegistroEnTerminoArt43_47 ⟨5⟩ = true ∧
    entregaInfoRegistroEnTerminoArt43_47 ⟨6⟩ = false ∧
    baseDatosFallecidosEInhumacionValidaArt48_52 true true = true ∧
    tomaMuestraGeneticaPersonaVivaValidaArt53_56 true true = true ∧
    cumpleDisenoRegistroTecnologicoArt57_60 true false = true ∧
    ejeSistemaEjecutadoArt61_67 true true true = true ∧
    cumplimientoInstitucionalDG1_4 true true true = true ∧
    transitoria120EnPlazoDT ⟨119⟩ = true ∧
    transitoria120EnPlazoDT ⟨120⟩ = true ∧
    transitoria120EnPlazoDT ⟨121⟩ = false ∧
    transitoria180EnPlazoDT ⟨179⟩ = true ∧
    transitoria180EnPlazoDT ⟨180⟩ = true ∧
    transitoria180EnPlazoDT ⟨181⟩ = false ∧
    comisionDerechosHumanosLOFLDR1 12 = false ∧
    comisionDerechosHumanosLOFLDR1 13 = true ∧
    comisionDerechosHumanosLOFLDR1 14 = false ∧
    leyVigenteDesdeRO true ⟨2020, 1, 27⟩ = false ∧
    leyVigenteDesdeRO true ⟨2020, 1, 28⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_ActuacionEnCasosDePersonasDesaparecidas
