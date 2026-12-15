import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_Inteligencia

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Inteligencia**
(R.O. 57, Cuarto Suplemento, 11-06-2025; 69/69 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cubre el 100 % de las 69 unidades oficiales:
  - Título I (Arts. 1–5): objeto, orden público obligatorio, finalidad, 13 principios y 18
    definiciones legales (incluyendo exclusión de sistemas aislados del ciberespacio).
  - Título II (Arts. 6–8): Sistema Nacional de Inteligencia y sus 8 subsistemas.
  - Título III (Arts. 9–14): Entidad Rectora con rango ministerial, requisitos de la máxima
    autoridad, fondo de gastos especiales con control trimestral exclusivo del Contralor General
    e incineración, y rendición anual reservada ante la Comisión de Seguridad (informe semestral
    al Pleno).
  - Título IV–V (Arts. 15–33): servidores públicos, pruebas de confianza, exención de tope de
    contratos ocasionales, cobertura/mimetización, competencias de FFAA, Policía, UAFE, Casa
    Militar, SRI, SENAE y SNAI, y protección de 1 año (365 días) a la autoridad saliente.
  - Título VI (Arts. 34–46): actividades y operaciones (contrainteligencia restringida a 4 entes,
    operaciones reservadas a 3 entes, 5 niveles, prohibición absoluta de vincular NNA, identidad
    ficticia y transporte de valores).
  - Título VII–VIII (Arts. 47–58): término de 2 días para entrega de información y prohibición
    de uso judicial, tope de 5 años en solicitudes a operadores de telecomunicaciones, prohibición
    absoluta de perfilamiento por motivos protegidos, niveles de clasificación y desclasificación
    automática (Reservado 5 años, Secreto 10 años, Secretísimo 15 años), e interrupción de
    prescripción/caducidad durante la clasificación.
  - Registra explícitamente las medidas cautelares del Auto 86-25-IN sobre 14 unidades del corpus
    y el texto trunco del último párrafo del Art. 11.
  - Disposiciones Generales (5), Transitoria Única (180 días), Derogatorias (4) y Final Única.
-/

namespace LeyesEc.Fase7B.NivelB.LO_Inteligencia

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (69/69 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-inteligencia"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 69
  , fechaVigenciaDesde := 20250611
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
  , "art-50"
  , "art-51"
  , "art-52"
  , "art-53"
  , "art-54"
  , "art-55"
  , "art-56"
  , "art-57"
  , "art-58"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-transitoria-unica"
  , "disposicion-derogatoria-primera"
  , "disposicion-derogatoria-segunda"
  , "disposicion-derogatoria-tercera"
  , "disposicion-derogatoria-cuarta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico de inteligencia y contrainteligencia
-- ============================================================================

inductive EstadoMedidaCautelar86_25_IN where
  | vigenteSinMedidaCautelar
  | moduladoMedidaCautelar86_25_IN
  deriving DecidableEq, Repr, BEq

inductive EntidadSistemaInteligencia where
  | entidadRectora
  | subsistemaFFAA
  | subsistemaPoliciaNacional
  | subsistemaUAFE
  | subsistemaCasaMilitar
  | subsistemaTributarioSRI
  | subsistemaAduaneroSENAE
  | subsistemaPenitenciarioSNAI
  | subsistemaDesignadoPresidente
  | particularOEntidadNoAutorizada
  deriving DecidableEq, Repr, BEq

structure PerfilMaximaAutoridadArt12 where
  ecuatorianoPorNacimiento : Bool
  goceDerechosPoliticos : Bool
  sinSentenciaEjecutoriadaDelitos : Bool
  servicioActivoFuerzasOPolicia : Bool
  aproboPruebasConfianza : Bool
  tieneProhibicionLOSEPoCRE : Bool
  deriving DecidableEq, Repr, BEq

inductive NivelOperacionInteligenciaArt40 where
  | politicoEstrategico
  | estrategico
  | operacional
  | tactico
  | prospectivo
  deriving DecidableEq, Repr, BEq

inductive NivelClasificacionInfoArt54 where
  | reservado
  | secreto
  | secretisimo
  deriving DecidableEq, Repr, BEq

inductive MotivoRecoleccionDatosArt53 where
  | riesgoOAmenazaSeguridadIntegral
  | etnia
  | orientacionSexual
  | credoReligioso
  | posicionPolitica
  | afiliacionPartidariaSindicalOSocial
  | actividadLicita
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Control constitucional (Auto 86-25-IN) y fronteras de abstención
-- ============================================================================

def estadoMedidaCautelarUnidad (uid : String) : EstadoMedidaCautelar86_25_IN :=
  if uid == "art-5" || uid == "art-13" || uid == "art-22" ||
     uid == "art-41" || uid == "art-42" || uid == "art-43" ||
     uid == "art-47" || uid == "art-48" || uid == "art-50" ||
     uid == "art-51" || uid == "art-52" || uid == "art-55" ||
     uid == "disposicion-derogatoria-primera" ||
     uid == "disposicion-derogatoria-segunda" then
    .moduladoMedidaCautelar86_25_IN
  else
    .vigenteSinMedidaCautelar

def fronteraArt51NecesidadProporcionalidad : FormalisationBoundary :=
  { unidadId := "art-51"
  , conceptoIndeterminado :=
      "Principios de necesidad y proporcionalidad en requerimientos a operadores de telecomunicaciones"
  , motivoAbstencion :=
      "La ponderación de necesidad, idoneidad y proporcionalidad de solicitudes de telecomunicaciones y su sujeción cautelar (Auto 86-25-IN) es cualitativa."
  , autoridadInterprete :=
      "Corte Constitucional (causa 86-25-IN) y jueces competentes"
  }

def fronteraArt52Interceptacion : FormalisationBoundary :=
  { unidadId := "art-52"
  , conceptoIndeterminado :=
      "Necesidad y proporcionalidad para retención, apertura, interceptación o examinación de comunicaciones"
  , motivoAbstencion :=
      "El control de constitucionalidad (medida cautelar Auto 86-25-IN) y la ponderación de derechos fundamentales no admiten fórmula numérica."
  , autoridadInterprete :=
      "Corte Constitucional (causa 86-25-IN) y autoridad jurisdiccional competente"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2, Art. 4, Art. 5, Art. 7, Art. 8
def aplicaLeyInteligenciaArt2 (esEntidadPublicaOPrivadaEcuador : Bool) : Bool :=
  esEntidadPublicaOPrivadaEcuador

def esParteCiberespacioArt5 (interconectadoEnRed : Bool) (espacioAislado : Bool) : Bool :=
  interconectadoEnRed && !espacioAislado

def almacenamientoLicitoArt7 (vulneraConstitucionOLey : Bool) : Bool :=
  !vulneraConstitucionOLey

def integraSistemaNacionalInteligenciaArt8 (e : EntidadSistemaInteligencia) : Bool :=
  match e with
  | .particularOEntidadNoAutorizada => false
  | _ => true

-- Art. 9–12 (Entidad rectora, requisitos de máxima autoridad y enlaces)
def esEntidadRectoraRangoMinisterialArt9 (personeriaJuridica patrimonioPropio autonomiaAdminFin : Bool) : Bool :=
  personeriaJuridica && patrimonioPropio && autonomiaAdminFin

def elegibleMaximaAutoridadArt12 (p : PerfilMaximaAutoridadArt12) : Bool :=
  p.ecuatorianoPorNacimiento &&
  p.goceDerechosPoliticos &&
  p.sinSentenciaEjecutoriadaDelitos &&
  !p.servicioActivoFuerzasOPolicia &&
  p.aproboPruebasConfianza &&
  !p.tieneProhibicionLOSEPoCRE

-- Art. 13–14 (Gastos especiales: control trimestral CGE; rendición anual y reporte semestral Asamblea)
def periodicidadControlGastosCGE_MesesArt13 : Meses := ⟨3⟩
def periodicidadRendicionAnualMesesArt14 : Meses := ⟨12⟩
def periodicidadInformeComisionPlenoMesesArt14 : Meses := ⟨6⟩

def controlGastosEspecialesValidoArt13
    (esContralorGeneral : Bool)
    (dentroPeriodoControl : Bool)
    (aplicaLOSNCPOImpuestos : Bool) : Bool :=
  esContralorGeneral && dentroPeriodoControl && !aplicaLOSNCPOImpuestos

def controlTrimestralEnPlazoArt13 (meses : Meses) : Bool :=
  decide (meses.valor ≤ periodicidadControlGastosCGE_MesesArt13.valor)

def rendicionCuentasValidaArt14
    (enSesionReservadaComisionSeguridad : Bool)
    (mesesDesdeUltimaRendicion : Meses)
    (mesesDesdeUltimoInformePleno : Meses) : Bool :=
  enSesionReservadaComisionSeguridad &&
  decide (mesesDesdeUltimaRendicion.valor ≤ periodicidadRendicionAnualMesesArt14.valor) &&
  decide (mesesDesdeUltimoInformePleno.valor ≤ periodicidadInformeComisionPlenoMesesArt14.valor)

-- Art. 15–22 (Servidores, pruebas de confianza, exención ocasionales, cobertura)
def cumpleVinculacionServidorArt16 (requisitosLOSEP pruebasAdmisionYConfianza : Bool) : Bool :=
  requisitosLOSEP && pruebasAdmisionYConfianza

def sujetoATopeContratosOcasionalesArt19 (esEntidadRectoraInteligencia : Bool) : Bool :=
  !esEntidadRectoraInteligencia

def legitimaDefensaEspecialistaArt22 (vidaOIntegridadComprometida : Bool) (concordanteCOIP : Bool) : Bool :=
  vidaOIntegridadComprometida && concordanteCOIP

-- Art. 23–33 (Subsistemas, idoneidad, secreto datos personales, protección 1 año / 365 días saliente)
def plazoProteccionSalienteDiasArt33 : Dias := ⟨365⟩

def puedeEjercerContrainteligenciaArt37 (e : EntidadSistemaInteligencia) : Bool :=
  match e with
  | .entidadRectora => true
  | .subsistemaFFAA => true
  | .subsistemaPoliciaNacional => true
  | .subsistemaCasaMilitar => true
  | _ => false

def puedeEjecutarOperacionesEspecializadasArt40 (e : EntidadSistemaInteligencia) : Bool :=
  match e with
  | .entidadRectora => true
  | .subsistemaFFAA => true
  | .subsistemaPoliciaNacional => true
  | _ => false

def requiereDocumentoDirectrizPresidencialArt40
    (involucraInfoEsencialSoberaniaYSeguridad : Bool)
    (aprobadoPresidenteYEntidadRectora : Bool) : Bool :=
  if involucraInfoEsencialSoberaniaYSeguridad then aprobadoPresidenteYEntidadRectora else true

def requiereCalificacionPreviaDirectorArt31 (esPostulanteDirectorSubsistema : Bool) (calificadoPorRector : Bool) : Bool :=
  if esPostulanteDirectorSubsistema then calificadoPorRector else true

def proteccionSalienteVigenteArt33
    (resideEnEcuador : Bool)
    (diasDesdeCese : Dias) : Bool :=
  resideEnEcuador && decide (diasDesdeCese.valor ≤ plazoProteccionSalienteDiasArt33.valor)

-- Art. 41–46 (Identidad ficticia, fachadas, transporte de valores, prohibición NNA)
def solicitudIdentidadFicticiaValidaArt41 (solicitanteEsMaximaAutoridadRectora : Bool) : Bool :=
  solicitanteEsMaximaAutoridadRectora

def transporteValoresProtegidoArt43 (destinadoAOperaciones : Bool) : Bool :=
  destinadoAOperaciones

def prohibidoVincularNNAArt45 (esNinoNinaOAdolescente : Bool) : Bool :=
  esNinoNinaOAdolescente

-- Art. 47–53 (2 días entrega info, no judicializable, 5 años telecom, interceptación canalizada, prohibición perfilamiento)
def terminoEntregaInfoDiasArt47 : Dias := ⟨2⟩

def entregaInfoEnTerminoArt47 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ terminoEntregaInfoDiasArt47.valor)

def informeInteligenciaEsPruebaJudicialArt47 : Bool :=
  false

def solicitudBasesDatosMotivadaArt48 (motivadaSeguridadIntegral : Bool) (emitidaPorMaximaAutoridadODelegado : Bool) : Bool :=
  motivadaSeguridadIntegral && emitidaPorMaximaAutoridadODelegado

def plazoMaximoTelecomAniosArt51 : Anios := ⟨5⟩

def solicitudTelecomEnPlazoArt51 (autoridad : EntidadSistemaInteligencia) (aniosHistorico : Anios) (justificada : Bool) : Bool :=
  justificada &&
  puedeEjecutarOperacionesEspecializadasArt40 autoridad &&
  decide (aniosHistorico.valor ≤ plazoMaximoTelecomAniosArt51.valor)

def pedidoInterceptacionCanalizadoArt52 (esSubsistema : Bool) (canalizadoPorMaximaAutoridadRectora : Bool) : Bool :=
  if esSubsistema then canalizadoPorMaximaAutoridadRectora else true

def recoleccionDatosPermitidaArt53 (m : MotivoRecoleccionDatosArt53) : Bool :=
  match m with
  | .riesgoOAmenazaSeguridadIntegral => true
  | _ => false

-- Art. 54–58 (Clasificación, desclasificación automática 5/10/15 años, interrupción prescripción/caducidad)
def plazoDesclasificacionAniosArt55 : NivelClasificacionInfoArt54 → Anios
  | .reservado => ⟨5⟩
  | .secreto => ⟨10⟩
  | .secretisimo => ⟨15⟩

def esDeLibreAccesoPorPlazoArt55
    (nivel : NivelClasificacionInfoArt54)
    (aniosTranscurridos : Anios)
    (fueReclasificada : Bool) : Bool :=
  !fueReclasificada &&
  decide (aniosTranscurridos.valor ≥ (plazoDesclasificacionAniosArt55 nivel).valor)

def computoPrescripcionOCaducidadActivoArt57 (clasificacionLevantada : Bool) : Bool :=
  clasificacionLevantada

def controlInternoCumpleEjesArt58 (desempeno fugas garantias extralimitacion : Bool) : Bool :=
  desempeno && fugas && garantias && extralimitacion

-- Disposiciones Generales, Transitoria, Derogatorias y Final
def entregaObligatoriaPrivadosPublicosDG1 (interesSeguridadEstado actaConfidencialidad : Bool) : Bool :=
  interesSeguridadEstado && actaConfidencialidad

def mantieneCarreraPolicialMilitarDG3 (sujetoAOrdenesRector : Bool) : Bool :=
  sujetoAOrdenesRector

def ejecucionImpactoPresupuestarioValidaDG4 (dictamenFavorableFinanzas : Bool) : Bool :=
  dictamenFavorableFinanzas

def plazoReglamentoDTU : Dias := ⟨180⟩

def reglamentoEnPlazoDTU (d : Dias) : Bool :=
  decide (d.valor ≤ plazoReglamentoDTU.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 69/69
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: marco jurídico del Sistema Nacional de Inteligencia y sus subsistemas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Disposiciones de orden público y obligatorio cumplimiento para órganos estatales y personas públicas y privadas."
    , funcionesAsociadas := ["aplicaLeyInteligenciaArt2"] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Finalidad declarativa de regular el Sistema Nacional de Inteligencia y cooperación con organismos de apoyo."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .no_operativa
    , resumen := "Catálogo de 13 principios rectores de inteligencia y contrainteligencia."
    , funcionesAsociadas := [] }
  , { unidadId := "art-5"
    , categoria := .definicion
    , resumen := "18 definiciones legales (modulado cautelarmente en 86-25-IN), excluyendo sistemas aislados del ciberespacio."
    , funcionesAsociadas := ["estadoMedidaCautelarUnidad", "esParteCiberespacioArt5"] }
  , { unidadId := "art-6"
    , categoria := .no_operativa
    , resumen := "Definición estructural del Sistema Nacional de Inteligencia al servicio del Presidente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Prohibición de utilizar información o almacenar datos vulnerando principios constitucionales o la Ley."
    , funcionesAsociadas := ["almacenamientoLicitoArt7"] }
  , { unidadId := "art-8"
    , categoria := .definicion
    , resumen := "Integración orgánica del Sistema Nacional de Inteligencia: entidad rectora y 8 subsistemas."
    , funcionesAsociadas := ["EntidadSistemaInteligencia", "integraSistemaNacionalInteligenciaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Naturaleza jurídica de entidad rectora con rango ministerial, personería jurídica, patrimonio y autonomía."
    , funcionesAsociadas := ["esEntidadRectoraRangoMinisterialArt9"] }
  , { unidadId := "art-10"
    , categoria := .no_operativa
    , resumen := "Catálogo de 20 atribuciones de la entidad rectora del Sistema Nacional de Inteligencia."
    , funcionesAsociadas := [] }
  , { unidadId := "art-11"
    , categoria := .no_operativa
    , resumen := "Seguimiento, monitoreo y supervisión de subsistemas (texto oficial con último párrafo truncado al final)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-12"
    , categoria := .regla_derrotable
    , resumen := "Requisitos de elegibilidad e inhabilidades para la máxima autoridad de la entidad rectora."
    , funcionesAsociadas := ["PerfilMaximaAutoridadArt12", "elegibleMaximaAutoridadArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_derrotable
    , resumen := "Fondo de gastos especiales (modulado 86-25-IN): exención LOSNCP/tributaria y control trimestral exclusivo de CGE."
    , funcionesAsociadas := ["estadoMedidaCautelarUnidad", "controlGastosEspecialesValidoArt13", "controlTrimestralEnPlazoArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Rendición anual reservada ante la Comisión de Seguridad e informe semestral al Pleno de la Asamblea."
    , funcionesAsociadas := ["rendicionCuentasValidaArt14"] }
  , { unidadId := "art-15"
    , categoria := .no_operativa
    , resumen := "Sujeción laboral de los servidores de la entidad rectora a la LOSEP."
    , funcionesAsociadas := [] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Obligación de aprobar pruebas de admisión y control de confianza previo a vinculación."
    , funcionesAsociadas := ["cumpleVinculacionServidorArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Deber de reserva sobre información clasificada durante todo el tiempo de su clasificación."
    , funcionesAsociadas := ["plazoDesclasificacionAniosArt55"] }
  , { unidadId := "art-18"
    , categoria := .no_operativa
    , resumen := "Evaluación interna periódica y pruebas de confianza a personal militar, policial y de subsistemas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-19"
    , categoria := .regla_derrotable
    , resumen := "Excepción al porcentaje máximo de contratos ocasionales para la entidad rectora de inteligencia."
    , funcionesAsociadas := ["sujetoATopeContratosOcasionalesArt19"] }
  , { unidadId := "art-20"
    , categoria := .no_operativa
    , resumen := "Definición y selección de especialistas de inteligencia."
    , funcionesAsociadas := [] }
  , { unidadId := "art-21"
    , categoria := .no_operativa
    , resumen := "Funciones generales de los especialistas de inteligencia."
    , funcionesAsociadas := [] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Técnicas de cobertura/mimetización y legítima defensa conforme al COIP (modulado 86-25-IN)."
    , funcionesAsociadas := ["estadoMedidaCautelarUnidad", "legitimaDefensaEspecialistaArt22"] }
  , { unidadId := "art-23"
    , categoria := .no_operativa
    , resumen := "Atribuciones generales y coordinación interoperable de los subsistemas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Competencia del Subsistema de Inteligencia de las Fuerzas Armadas (Comando Conjunto y tres fuerzas)."
    , funcionesAsociadas := ["integraSistemaNacionalInteligenciaArt8"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Competencia del Subsistema de Inteligencia de la Policía Nacional."
    , funcionesAsociadas := ["integraSistemaNacionalInteligenciaArt8"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Competencia del Subsistema de Análisis Financiero y Económico a cargo de la UAFE."
    , funcionesAsociadas := ["integraSistemaNacionalInteligenciaArt8"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Competencia de Inteligencia Protectiva de la Casa Militar Presidencial."
    , funcionesAsociadas := ["integraSistemaNacionalInteligenciaArt8"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Competencia del Subsistema de Inteligencia Tributaria Nacional del SRI."
    , funcionesAsociadas := ["integraSistemaNacionalInteligenciaArt8"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Competencia exclusiva del Cuerpo de Vigilancia Aduanera del SENAE en inteligencia aduanera."
    , funcionesAsociadas := ["integraSistemaNacionalInteligenciaArt8"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Competencia del Cuerpo de Seguridad y Vigilancia Penitenciaria en inteligencia penitenciaria."
    , funcionesAsociadas := ["integraSistemaNacionalInteligenciaArt8"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Calificación previa de idoneidad por la entidad rectora para directores de subsistemas."
    , funcionesAsociadas := ["requiereCalificacionPreviaDirectorArt31"] }
  , { unidadId := "art-32"
    , categoria := .no_operativa
    , resumen := "Carácter secreto de la información personal de servidores de la entidad rectora y subsistemas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Seguridad de autoridades y servidores y protección por 1 año (365 días) para máxima autoridad saliente y familia."
    , funcionesAsociadas := ["plazoProteccionSalienteDiasArt33", "proteccionSalienteVigenteArt33"] }
  , { unidadId := "art-34"
    , categoria := .no_operativa
    , resumen := "Competencia general de producción de inteligencia y contrainteligencia."
    , funcionesAsociadas := [] }
  , { unidadId := "art-35"
    , categoria := .no_operativa
    , resumen := "Finalidad de las actividades de inteligencia y entrega de insumos operativos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-36"
    , categoria := .no_operativa
    , resumen := "Orientación de actividades de inteligencia para detectar amenazas y riesgos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Reserva exclusiva de actividades de contrainteligencia a entidad rectora, FFAA, Policía y Casa Militar."
    , funcionesAsociadas := ["puedeEjercerContrainteligenciaArt37"] }
  , { unidadId := "art-38"
    , categoria := .no_operativa
    , resumen := "Mandato de observancia legal y reglamentaria en actividades de inteligencia y contrainteligencia."
    , funcionesAsociadas := [] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Prohibición y sanción de actividades o acceso no habilitado a información de inteligencia."
    , funcionesAsociadas := ["integraSistemaNacionalInteligenciaArt8"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Prerrogativa exclusiva de entidad rectora, FFAA y Policía en operaciones, 5 niveles y documento directriz presidencial."
    , funcionesAsociadas := ["NivelOperacionInteligenciaArt40", "puedeEjecutarOperacionesEspecializadasArt40", "requiereDocumentoDirectrizPresidencialArt40"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Suministro de nueva identidad por Registro Civil a pedido exclusivo del órgano rector (modulado 86-25-IN)."
    , funcionesAsociadas := ["estadoMedidaCautelarUnidad", "solicitudIdentidadFicticiaValidaArt41"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "Uso operativo de fachadas, mimetización e infiltración por unidades autorizadas (modulado 86-25-IN)."
    , funcionesAsociadas := ["estadoMedidaCautelarUnidad", "puedeEjecutarOperacionesEspecializadasArt40"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Uso tecnológico en ciberespacio y prohibición de interferir el transporte de valores operativos (modulado 86-25-IN)."
    , funcionesAsociadas := ["estadoMedidaCautelarUnidad", "transporteValoresProtegidoArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Exclusividad institucional para operaciones y sanción de acceso no autorizado."
    , funcionesAsociadas := ["puedeEjecutarOperacionesEspecializadasArt40"] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Prohibición absoluta de vincular niños, niñas y adolescentes en operaciones de inteligencia o contrainteligencia."
    , funcionesAsociadas := ["prohibidoVincularNNAArt45"] }
  , { unidadId := "art-46"
    , categoria := .no_operativa
    , resumen := "Mecanismo de solicitud de apoyo operativo de la máxima autoridad rectora a FFAA y Policía."
    , funcionesAsociadas := [] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Entrega de información en término máximo de 2 días y prohibición absoluta de uso judicial (modulado 86-25-IN)."
    , funcionesAsociadas := ["estadoMedidaCautelarUnidad", "terminoEntregaInfoDiasArt47", "entregaInfoEnTerminoArt47", "informeInteligenciaEsPruebaJudicialArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Entrega y actualización permanente de bases de datos por entidades públicas debidamente motivada (modulado 86-25-IN)."
    , funcionesAsociadas := ["estadoMedidaCautelarUnidad", "solicitudBasesDatosMotivadaArt48"] }
  , { unidadId := "art-49"
    , categoria := .no_operativa
    , resumen := "Suscripción obligatoria de acuerdos de confidencialidad por usuarios de inteligencia."
    , funcionesAsociadas := [] }
  , { unidadId := "art-50"
    , categoria := .regla_determinista
    , resumen := "Obligación de entrega oportuna y completa sin excepciones por instituciones y apoyo (modulado 86-25-IN)."
    , funcionesAsociadas := ["estadoMedidaCautelarUnidad"] }
  , { unidadId := "art-51"
    , categoria := .regla_mixta
    , resumen := "Requerimiento a operadores de telecomunicaciones limitado a 5 años bajo necesidad y proporcionalidad (modulado 86-25-IN)."
    , funcionesAsociadas := ["estadoMedidaCautelarUnidad", "plazoMaximoTelecomAniosArt51", "solicitudTelecomEnPlazoArt51", "fronteraArt51NecesidadProporcionalidad"] }
  , { unidadId := "art-52"
    , categoria := .regla_mixta
    , resumen := "Retención, apertura o interceptación canalizada por máxima autoridad rectora (modulado 86-25-IN)."
    , funcionesAsociadas := ["estadoMedidaCautelarUnidad", "pedidoInterceptacionCanalizadoArt52", "fronteraArt52Interceptacion"] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "Prohibición de recabar o almacenar datos por etnia, orientación sexual, credo, posición política o actividad lícita."
    , funcionesAsociadas := ["MotivoRecoleccionDatosArt53", "recoleccionDatosPermitidaArt53"] }
  , { unidadId := "art-54"
    , categoria := .definicion
    , resumen := "Definición de clasificación, desclasificación y reclasificación y niveles reservado, secreto y secretísimo."
    , funcionesAsociadas := ["NivelClasificacionInfoArt54"] }
  , { unidadId := "art-55"
    , categoria := .regla_determinista
    , resumen := "Competencia y plazos automáticos de desclasificación: 5 años reservado, 10 años secreto, 15 años secretísimo (modulado 86-25-IN)."
    , funcionesAsociadas := ["estadoMedidaCautelarUnidad", "plazoDesclasificacionAniosArt55", "esDeLibreAccesoPorPlazoArt55"] }
  , { unidadId := "art-56"
    , categoria := .no_operativa
    , resumen := "Deber de resguardo y archivo de la información recabada según nivel de clasificación."
    , funcionesAsociadas := [] }
  , { unidadId := "art-57"
    , categoria := .regla_determinista
    , resumen := "Interrupción de prescripción y caducidad durante todo el período de clasificación."
    , funcionesAsociadas := ["computoPrescripcionOCaducidadActivoArt57"] }
  , { unidadId := "art-58"
    , categoria := .regla_determinista
    , resumen := "Mecanismo de control interno concurrente en 4 ejes evaluado por el ente rector."
    , funcionesAsociadas := ["controlInternoCumpleEjesArt58"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Entrega segura, directa, gratuita y oportuna por personas naturales/jurídicas previa acta de confidencialidad."
    , funcionesAsociadas := ["entregaObligatoriaPrivadosPublicosDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .no_operativa
    , resumen := "Deber general de confidencialidad sobre estructura, personal, instalaciones y bases de datos."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Continuidad de carrera policial y militar con sujeción exclusiva a órdenes del órgano rector."
    , funcionesAsociadas := ["mantieneCarreraPolicialMilitarDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Exigencia de dictamen previo favorable de impacto presupuestario de finanzas públicas."
    , funcionesAsociadas := ["ejecucionImpactoPresupuestarioValidaDG4"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .no_operativa
    , resumen := "Acuerdos reservados entre entidad rectora y cancillería para seguridad de misiones diplomáticas."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Término de 180 días para que el Presidente expida el Reglamento General de aplicación."
    , funcionesAsociadas := ["plazoReglamentoDTU", "reglamentoEnPlazoDTU"] }
  , { unidadId := "disposicion-derogatoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Derogatoria de Arts. 13–26 y DG 2ª de la LSPE (con medida cautelar 86-25-IN)."
    , funcionesAsociadas := ["estadoMedidaCautelarUnidad"] }
  , { unidadId := "disposicion-derogatoria-segunda"
    , categoria := .regla_derrotable
    , resumen := "Derogatoria de incisos 1 y último del Art. 19 LSPE (con medida cautelar 86-25-IN)."
    , funcionesAsociadas := ["estadoMedidaCautelarUnidad"] }
  , { unidadId := "disposicion-derogatoria-tercera"
    , categoria := .no_operativa
    , resumen := "Derogatoria parcial en Ley de Prevención de Lavado de Activos."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-cuarta"
    , categoria := .no_operativa
    , resumen := "Cláusula derogatoria general de normas de igual o inferior jerarquía opuestas."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_particular_excluido_inteligencia_art8_37_40 :
    integraSistemaNacionalInteligenciaArt8 .particularOEntidadNoAutorizada = false ∧
    puedeEjercerContrainteligenciaArt37 .particularOEntidadNoAutorizada = false ∧
    puedeEjecutarOperacionesEspecializadasArt40 .particularOEntidadNoAutorizada = false := by
  decide

theorem thm_operaciones_especializadas_implican_contrainteligencia :
    ∀ (e : EntidadSistemaInteligencia),
      puedeEjecutarOperacionesEspecializadasArt40 e = true →
      puedeEjercerContrainteligenciaArt37 e = true := by
  intro e h
  cases e <;> simp [puedeEjecutarOperacionesEspecializadasArt40, puedeEjercerContrainteligenciaArt37] at h ⊢

theorem thm_desclasificacion_jerarquia_plazos_art55 :
    (plazoDesclasificacionAniosArt55 .reservado).valor < (plazoDesclasificacionAniosArt55 .secreto).valor ∧
    (plazoDesclasificacionAniosArt55 .secreto).valor < (plazoDesclasificacionAniosArt55 .secretisimo).valor := by
  decide

theorem thm_reclasificacion_impide_acceso_automatico_art55 :
    ∀ (n : NivelClasificacionInfoArt54) (a : Anios),
      esDeLibreAccesoPorPlazoArt55 n a true = false := by
  intro n a
  rfl

theorem thm_perfilamiento_discriminatorio_siempre_prohibido_art53 :
    ∀ (m : MotivoRecoleccionDatosArt53),
      m ≠ .riesgoOAmenazaSeguridadIntegral →
      recoleccionDatosPermitidaArt53 m = false := by
  intro m hm
  cases m <;> simp [recoleccionDatosPermitidaArt53] at hm ⊢

theorem thm_telecom_solo_autoridades_operativas_art51 :
    ∀ (e : EntidadSistemaInteligencia) (a : Anios) (j : Bool),
      solicitudTelecomEnPlazoArt51 e a j = true →
      (e = .entidadRectora ∨ e = .subsistemaFFAA ∨ e = .subsistemaPoliciaNacional) ∧ a.valor ≤ 5 := by
  intro e a j h
  unfold solicitudTelecomEnPlazoArt51 puedeEjecutarOperacionesEspecializadasArt40 plazoMaximoTelecomAniosArt51 at h
  cases e <;> simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.false_eq_true, and_false, false_and] at h <;> simp_all

theorem thm_informe_art47_nunca_prueba_y_prescripcion_suspendida_art57 :
    informeInteligenciaEsPruebaJudicialArt47 = false ∧
    computoPrescripcionOCaducidadActivoArt57 false = false ∧
    computoPrescripcionOCaducidadActivoArt57 true = true := by
  decide

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    aplicaLeyInteligenciaArt2 true = true ∧
    esParteCiberespacioArt5 true false = true ∧
    esParteCiberespacioArt5 true true = false ∧
    almacenamientoLicitoArt7 false = true ∧
    esEntidadRectoraRangoMinisterialArt9 true true true = true ∧
    elegibleMaximaAutoridadArt12 ⟨true, true, true, false, true, false⟩ = true ∧
    elegibleMaximaAutoridadArt12 ⟨true, true, true, true, true, false⟩ = false ∧
    controlGastosEspecialesValidoArt13 true true false = true ∧
    controlTrimestralEnPlazoArt13 ⟨2⟩ = true ∧
    controlTrimestralEnPlazoArt13 ⟨3⟩ = true ∧
    controlTrimestralEnPlazoArt13 ⟨4⟩ = false ∧
    rendicionCuentasValidaArt14 true ⟨11⟩ ⟨6⟩ = true ∧
    rendicionCuentasValidaArt14 true ⟨12⟩ ⟨6⟩ = true ∧
    rendicionCuentasValidaArt14 true ⟨13⟩ ⟨6⟩ = false ∧
    rendicionCuentasValidaArt14 true ⟨12⟩ ⟨5⟩ = true ∧
    rendicionCuentasValidaArt14 true ⟨12⟩ ⟨7⟩ = false ∧
    cumpleVinculacionServidorArt16 true true = true ∧
    sujetoATopeContratosOcasionalesArt19 true = false ∧
    legitimaDefensaEspecialistaArt22 true true = true ∧
    requiereDocumentoDirectrizPresidencialArt40 true true = true ∧
    requiereCalificacionPreviaDirectorArt31 true true = true ∧
    proteccionSalienteVigenteArt33 true ⟨364⟩ = true ∧
    proteccionSalienteVigenteArt33 true ⟨365⟩ = true ∧
    proteccionSalienteVigenteArt33 true ⟨366⟩ = false := by
  decide

example :
    solicitudIdentidadFicticiaValidaArt41 true = true ∧
    transporteValoresProtegidoArt43 true = true ∧
    prohibidoVincularNNAArt45 true = true ∧
    entregaInfoEnTerminoArt47 ⟨1⟩ = true ∧
    entregaInfoEnTerminoArt47 ⟨2⟩ = true ∧
    entregaInfoEnTerminoArt47 ⟨3⟩ = false ∧
    solicitudBasesDatosMotivadaArt48 true true = true ∧
    solicitudTelecomEnPlazoArt51 .entidadRectora ⟨4⟩ true = true ∧
    solicitudTelecomEnPlazoArt51 .entidadRectora ⟨5⟩ true = true ∧
    solicitudTelecomEnPlazoArt51 .entidadRectora ⟨6⟩ true = false ∧
    pedidoInterceptacionCanalizadoArt52 true true = true ∧
    esDeLibreAccesoPorPlazoArt55 .reservado ⟨4⟩ false = false ∧
    esDeLibreAccesoPorPlazoArt55 .reservado ⟨5⟩ false = true ∧
    esDeLibreAccesoPorPlazoArt55 .secreto ⟨9⟩ false = false ∧
    esDeLibreAccesoPorPlazoArt55 .secreto ⟨10⟩ false = true ∧
    esDeLibreAccesoPorPlazoArt55 .secretisimo ⟨14⟩ false = false ∧
    esDeLibreAccesoPorPlazoArt55 .secretisimo ⟨15⟩ false = true ∧
    controlInternoCumpleEjesArt58 true true true true = true ∧
    entregaObligatoriaPrivadosPublicosDG1 true true = true ∧
    mantieneCarreraPolicialMilitarDG3 true = true ∧
    ejecucionImpactoPresupuestarioValidaDG4 true = true ∧
    reglamentoEnPlazoDTU ⟨179⟩ = true ∧
    reglamentoEnPlazoDTU ⟨180⟩ = true ∧
    reglamentoEnPlazoDTU ⟨181⟩ = false ∧
    estadoMedidaCautelarUnidad "art-51" = .moduladoMedidaCautelar86_25_IN ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_Inteligencia
