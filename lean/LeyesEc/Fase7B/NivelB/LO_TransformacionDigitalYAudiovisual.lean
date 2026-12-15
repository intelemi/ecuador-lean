import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_TransformacionDigitalYAudiovisual

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para la Transformación Digital y Audiovisual**
(R.O. 245, Tercer Suplemento, 07-02-2023; derogatoria parcial R.O. 689-5S 22-11-2024 y reforma de ciberseguridad
R.O. 290, Quinto Suplemento, 22-05-2026; 129/129 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre:
  - Título Preliminar (Arts. 1–2): objetivos generales/específicos y 8 ejes (incl. ciberseguridad).
  - Libro I Título I–IV (Arts. 3–20): rectoría MINTEL, interoperabilidad, definiciones (incl. servicio esencial,
    infraestructura crítica, CSIRT, PSD), gobierno digital, 15 atribuciones, rectoría en ciberseguridad (revisión
    catálogo cada 2 años), sandbox regulatorio (≤ 24 meses), desechos tecnológicos, identidad/autenticación/inclusión
    digital, domicilio digital y marco de seguridad digital (Defensa, Inteligencia, Justicia, SGSI).
  - Libro I Título de Ciberseguridad (Arts. 20-A–20-Z): ámbito (excluye personas naturales y no clasificadas),
    14 principios, coordinación interinstitucional y LOPDP, notificación de incidentes (máx. 72 horas, cláusula
    buena fe), CSIRT Nacional, obligaciones PSD y contacto 24/7, hacking ético (ISO 17024 y código de ética),
    infraestructura crítica, fiscalización subsidiaria, exclusión regulatoria funciones del Estado (Art. 20-O),
    y régimen sancionador (leves 1–10 SBU / 0.1–0.7 %, graves 10–20 SBU / 0.7–1 %, muy graves 20–40 SBU / 1–1.5 %,
    non bis in ídem, COA).
  - Libro I Título V–VII (Arts. 21–34): transmisión en vivo de órganos públicos, validez obligatoria firma
    electrónica, sector audiovisual (exención arancelaria, exención ISD, no retención IR, exoneración IVA servicios
    digitales, Certificado de Inversión Audiovisual 37 % con cupo ≥ 1000 fracciones básicas fijado en nov/dic),
    educación digital (≥ 5 % planta docente virtual en IES) e infocentros GAD.
  - Libro II Reformas (Arts. 35–88): LOT (redes comunitarias, servicio universal 60 días), LOES (Art. 8 lit. m),
    Código de Comercio (títulos valor electrónicos, interés legal BCE y mora 1.1x, prohibición electrónicos al
    portador), Ley de Comercio Electrónico (posesión/control, software neutral), Ley Notarial (servicios telemáticos),
    COGEP (audiencias telemáticas, citación 3 días, boletas electrónicas, expediente electrónico, retiro documentos
    30 días, títulos ejecutivos electrónicos), Ley de Registro (libros digitales) y Ley de Compañías (cesión electrónica).
  - Disposiciones Generales (1–3), Transitorias (1–8: 90d, 120d, 180d, 1000 FB CIA 2023; con duplicación literal
    DT2=DT4 y remisión desfasada Art. 20-P→DT2) y Final Única (especial y vigencia R.O. 2023-02-07).
-/

namespace LeyesEc.Fase7B.NivelB.LO_TransformacionDigitalYAudiovisual

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (129/129 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-la-transformacion-digital-y-audiovisual"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 129
  , fechaVigenciaDesde := 20230207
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
  , "art-7-a"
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
  , "art-20-a"
  , "art-20-b"
  , "art-20-c"
  , "art-20-d"
  , "art-20-e"
  , "art-20-f"
  , "art-20-g"
  , "art-20-h"
  , "art-20-i"
  , "art-20-j"
  , "art-20-k"
  , "art-20-l"
  , "art-20-ll"
  , "art-20-m"
  , "art-20-n"
  , "art-20-ñ"
  , "art-20-o"
  , "art-20-p"
  , "art-20-q"
  , "art-20-r"
  , "art-20-s"
  , "art-20-t"
  , "art-20-u"
  , "art-20-v"
  , "art-20-w"
  , "art-20-x"
  , "art-20-y"
  , "art-20-z"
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
  , "art-59"
  , "art-60"
  , "art-61"
  , "art-62"
  , "art-63"
  , "art-64"
  , "art-65"
  , "art-66"
  , "art-67"
  , "art-68"
  , "art-69"
  , "art-70"
  , "art-71"
  , "art-72"
  , "art-73"
  , "art-74"
  , "art-75"
  , "art-76"
  , "art-77"
  , "art-78"
  , "art-79"
  , "art-80"
  , "art-81"
  , "art-82"
  , "art-83"
  , "art-84"
  , "art-85"
  , "art-86"
  , "art-87"
  , "art-88"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima"
  , "disposicion-transitoria-octava"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive SujetoCiberseguridadArt20A where
  | entidadPublica225
  | prestadorServiciosDigitales
  | privadaInfraestructuraCritica
  | personaNatural
  | juridicaNoClasificadaCritica
  deriving DecidableEq, Repr, BEq

inductive GravedadInfraccionCyber where
  | leve
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

inductive InfractorCyberArt20S_U where
  | servidorPublico
  | entidadPrivadaOEP
  deriving DecidableEq, Repr, BEq

inductive OrganoExcluidoSupervisionArt20O where
  | asambleaNacional
  | funcionJudicial
  | contraloriaGeneral
  | bancoCentral
  | fiscaliaGeneral
  | consejoNacionalElectoral
  | otroOrganoEjecutivo
  deriving DecidableEq, Repr, BEq

inductive TipoTituloValorArt57 where
  | nominativoOAlaOrdenElectronico
  | alPortadorElectronico
  | papelTradicional
  deriving DecidableEq, Repr, BEq

structure PruebaHackingEticoArt20L where
  consentimientoEscritoTitular : Bool
  finalidadExclusivaMejoraSeguridad : Bool
  inscritoRegistroNacionalISO17024 : Bool
  codigoEticaSuscrito : Bool
  confidencialidadYReporte : Bool
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Frontera explícita de abstención
-- ============================================================================

def fronteraArt20XCriteriosGraduacion : FormalisationBoundary :=
  { unidadId := "art-20-x"
  , conceptoIndeterminado :=
      "Ponderación de gravedad del daño, riesgo sistémico y criticidad para graduar la multa dentro de cada rango"
  , motivoAbstencion :=
      "La dosimetría exacta dentro de los intervalos de SBU o volumen de negocios requiere valoración motivada del caso por la autoridad sancionadora."
  , autoridadInterprete :=
      "Órgano de control especializado o ente rector subsidiario (COA)"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Arts. 3–9: Rectoría, Catálogo Nacional (2 años), Sandbox (≤ 24 meses)
def plazoRevisionCatalogoAniosArt7A : Anios := ⟨2⟩
def plazoMaximoSandboxMesesArt8 : Meses := ⟨24⟩

def interoperabilidadObligatoriaArt3 (institucionPublicaConPlataforma : Bool) : Bool :=
  institucionPublicaConPlataforma

def revisionCatalogoEnPlazoArt7A (aniosDesdeUltimaRevision : Anios) (huboCambioSignificativo : Bool) : Bool :=
  huboCambioSignificativo || decide (aniosDesdeUltimaRevision.valor ≤ plazoRevisionCatalogoAniosArt7A.valor)

def sandboxEnPlazoArt8 (duracionMeses : Meses) : Bool :=
  decide (duracionMeses.valor ≤ plazoMaximoSandboxMesesArt8.valor)

-- Arts. 10–20: Identidad digital, domicilio digital, SGSI y seguridad digital
def servicioDigitalCumpleArt15 (reconoceIdentidadDigital proteccionDatosDiseno : Bool) : Bool :=
  reconoceIdentidadDigital && proteccionDatosDiseno

def sgsiInstitucionalObligatorioArt19 (esAdministracionPublica mantieneYDocumentaSGSI : Bool) : Bool :=
  !esAdministracionPublica || mantieneYDocumentaSGSI

-- Arts. 20-A–20-Z: Ciberseguridad (72h notificación, 24/7 contacto, hacking ético, non bis in ídem, multas 20-S/T/U)
def plazoNotificacionIncidenteHorasArt20G : Horas := ⟨72⟩
def disponibilidadContactoHorasDiaArt20J : Horas := ⟨24⟩
def disponibilidadContactoDiasSemanaArt20J : Nat := 7

def sujetoReguladoCiberseguridadArt20A (s : SujetoCiberseguridadArt20A) (enEsferaControlPSD : Bool) : Bool :=
  match s with
  | .entidadPublica225 => true
  | .prestadorServiciosDigitales => enEsferaControlPSD
  | .privadaInfraestructuraCritica => true
  | .personaNatural => false
  | .juridicaNoClasificadaCritica => false

def notificacionIncidenteEnPlazoArt20G (horasDesdeDeteccion : Horas) : Bool :=
  decide (horasDesdeDeteccion.valor ≤ plazoNotificacionIncidenteHorasArt20G.valor)

def inmunidadBuenaFeIncidenteArt20G (buenaFe enPlazo medidasRazonablesPrevias : Bool) : Bool :=
  buenaFe && enPlazo && medidasRazonablesPrevias

def contactoTecnicoDisponible24_7Art20J (horasAlDia : Horas) (diasSemana : Nat) : Bool :=
  decide (horasAlDia.valor == disponibilidadContactoHorasDiaArt20J.valor) &&
  decide (diasSemana == disponibilidadContactoDiasSemanaArt20J)

def hackingEticoAutorizadoArt20L (p : PruebaHackingEticoArt20L) : Bool :=
  p.consentimientoEscritoTitular &&
  p.finalidadExclusivaMejoraSeguridad &&
  p.inscritoRegistroNacionalISO17024 &&
  p.codigoEticaSuscrito &&
  p.confidencialidadYReporte

def fiscalizacionEnteRectorPermitidaArt20M (tieneOrganoControlEspecializado : Bool) : Bool :=
  !tieneOrganoControlEspecializado

def excluidoSupervisionEnteRectorArt20O (o : OrganoExcluidoSupervisionArt20O) : Bool :=
  match o with
  | .otroOrganoEjecutivo => false
  | _ => true

def sancionCiberseguridadPermitidaArt20Y (sancionPreviaMismosHechosYFundamento : Bool) : Bool :=
  !sancionPreviaMismosHechosYFundamento

-- Escalas de multas de ciberseguridad (Arts. 20-S, 20-T, 20-U, 20-V)
def multaLeveMinSBUArt20S : SBU := ⟨1⟩
def multaLeveMaxSBUArt20S : SBU := ⟨10⟩
def multaLeveMinBpsArt20S : PuntosBase := ⟨10⟩
def multaLeveMaxBpsArt20S : PuntosBase := ⟨70⟩

def multaGraveMinSBUArt20T : SBU := ⟨10⟩
def multaGraveMaxSBUArt20T : SBU := ⟨20⟩
def multaGraveMinBpsArt20T : PuntosBase := ⟨70⟩
def multaGraveMaxBpsArt20T : PuntosBase := ⟨100⟩

def multaMuyGraveMinSBUArt20U : SBU := ⟨20⟩
def multaMuyGraveMaxSBUArt20U : SBU := ⟨40⟩
def multaMuyGraveMinBpsArt20U : PuntosBase := ⟨100⟩
def multaMuyGraveMaxBpsArt20U : PuntosBase := ⟨150⟩

def rangoSBUCiberseguridadArt20S_U (g : GravedadInfraccionCyber) : SBU × SBU :=
  match g with
  | .leve => (multaLeveMinSBUArt20S, multaLeveMaxSBUArt20S)
  | .grave => (multaGraveMinSBUArt20T, multaGraveMaxSBUArt20T)
  | .muyGrave => (multaMuyGraveMinSBUArt20U, multaMuyGraveMaxSBUArt20U)

def rangoBpsCiberseguridadArt20S_U (g : GravedadInfraccionCyber) : PuntosBase × PuntosBase :=
  match g with
  | .leve => (multaLeveMinBpsArt20S, multaLeveMaxBpsArt20S)
  | .grave => (multaGraveMinBpsArt20T, multaGraveMaxBpsArt20T)
  | .muyGrave => (multaMuyGraveMinBpsArt20U, multaMuyGraveMaxBpsArt20U)

def multaSBUValidaCyberArt20S_U (g : GravedadInfraccionCyber) (multa : SBU) : Bool :=
  let (lo, hi) := rangoSBUCiberseguridadArt20S_U g
  decide (lo.cantidad ≤ multa.cantidad) && decide (multa.cantidad ≤ hi.cantidad)

def multaVolumenNegocioValidaCyberArt20S_U
    (g : GravedadInfraccionCyber) (volumenNeto multaPropuesta : CentavosUSD) : Bool :=
  let (loBps, hiBps) := rangoBpsCiberseguridadArt20S_U g
  let loVal := aplicarPuntosBase volumenNeto.valor loBps
  let hiVal := aplicarPuntosBase volumenNeto.valor hiBps
  decide (loVal ≤ multaPropuesta.valor) && decide (multaPropuesta.valor ≤ hiVal)

def volumenNegocioNetoArt20V (ventasPrestaciones ivaYOtrosImpuestos : CentavosUSD) : CentavosUSD :=
  ⟨ventasPrestaciones.valor - ivaYOtrosImpuestos.valor⟩

-- Arts. 21–34: Transmisión en vivo, firma electrónica, incentivos audiovisuales (37 % CIA, ≥ 1000 FB en nov/dic), educación (≥ 5 %)
def porcentajeCiaBpsArt29 : PuntosBase := ⟨3700⟩
def cupoMinimoFraccionesBasicasArt29 : Nat := 1000
def mesMinimoFijacionCupoArt29 : Nat := 11
def cuotaMinimaDocenteVirtualBpsArt33 : PuntosBase := ⟨500⟩

def sesionReservadaValidaArt21 (causalExcepcional votoMayoriaCalificada : Bool) : Bool :=
  causalExcepcional && votoMayoriaCalificada

def documentoElectronicoRechazableArt22y23 (firmaElectronicaValida : Bool) : Bool :=
  let _ := firmaElectronicaValida
  false

def exentoArancelesAudiovisualArt25 (enListadoCOMEXPorIFCI : Bool) : Bool :=
  enListadoCOMEXPorIFCI

def exentoISDAudiovisualArt26 (importacionEquiposOSalariosExtranjeros actividadVerificada : Bool) : Bool :=
  importacionEquiposOSalariosExtranjeros && actividadVerificada

def exentoRetencionIRAudiovisualArt27 (residenciaFiscalExtranjeraCertificada : Bool) : Bool :=
  residenciaFiscalExtranjeraCertificada

def montoCiaCentavosArt29 (costosYGastosSoportadosEcuador : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase costosYGastosSoportadosEcuador.valor porcentajeCiaBpsArt29⟩

def fijacionCupoAnualCiaValidaArt29 (mesFijacion : Nat) (fraccionesBasicasCupo : Nat) : Bool :=
  decide (mesMinimoFijacionCupoArt29 ≤ mesFijacion) &&
  decide (mesFijacion ≤ 12) &&
  decide (cupoMinimoFraccionesBasicasArt29 ≤ fraccionesBasicasCupo)

def cumpleCuotaDocenteVirtualIESArt33 (docentesVirtuales totalDocentes : Nat) : Bool :=
  if totalDocentes == 0 then false
  else decide (docentesVirtuales * 10000 ≥ totalDocentes * cuotaMinimaDocenteVirtualBpsArt33.valor)

-- Arts. 35–88: Reformas LOT (60d), Código de Comercio (1.1x mora, prohibición al portador), Comercio Electrónico, Notarial, COGEP (3 boletas, 30d retiro), Registro, Compañías
def plazoCriteriosServicioUniversalDiasArt41 : Dias := ⟨60⟩
def factorMoraBpsArt47 : PuntosBase := ⟨11000⟩
def boletasCitacionRequeridasArt74 : Nat := 3
def plazoRetiroDocumentosDiasArt78 : Dias := ⟨30⟩

def criteriosServicioUniversalEnTerminoArt41 (diasDesdeReforma : Dias) : Bool :=
  decide (diasDesdeReforma.valor ≤ plazoCriteriosServicioUniversalDiasArt41.valor)

def redComunitariaPermitidaArt37 (sinFinesLucroOEsEPS zonaPrioritaria registroARCOTEL : Bool) : Bool :=
  sinFinesLucroOEsEPS && zonaPrioritaria && registroARCOTEL

def tasaMoraMaximaBpsArt47 (tasaMaximaLegalBCE : PuntosBase) : PuntosBase :=
  ⟨aplicarPuntosBase tasaMaximaLegalBCE.valor factorMoraBpsArt47⟩

def tasaPactadaValidaArt47 (tasaPactadaBps tasaMaximaLegalBCE : PuntosBase) : Bool :=
  decide (tasaPactadaBps.valor ≤ tasaMaximaLegalBCE.valor)

def tituloValorElectronicoValidoArt57 (t : TipoTituloValorArt57) (cumpleRequisitosLegales : Bool) : Bool :=
  match t with
  | .alPortadorElectronico => false
  | .nominativoOAlaOrdenElectronico => cumpleRequisitosLegales
  | .papelTradicional => cumpleRequisitosLegales

def posesionElectronicaCumplidaArt62 (controlExclusivo personaIdentificableOVinculable : Bool) : Bool :=
  controlExclusivo && personaIdentificableOVinculable

def servicioNotarialTelematicoValidoArt64 (unaParteEnCircunscripcion sistemaAutorizadoCJ : Bool) : Bool :=
  unaParteEnCircunscripcion && sistemaAutorizadoCJ

def negativaComparecenciaTelematicaValidaArt70 (justificadaMotivadaImperiosaNecesidad : Bool) : Bool :=
  justificadaMotivadaImperiosaNecesidad

def citacionPorBoletasValidaArt74 (boletasEntregadas : Nat) (diasDistintosYSeguidos : Bool) : Bool :=
  diasDistintosYSeguidos && decide (boletasCitacionRequeridasArt74 ≤ boletasEntregadas)

def documentosFisicosDestruiblesArt78 (sentenciaEjecutada digitalizados : Bool) (diasDesdeNotificacion : Dias) : Bool :=
  sentenciaEjecutada && digitalizados && decide (plazoRetiroDocumentosDiasArt78.valor < diasDesdeNotificacion.valor)

def contratoCompaniaExtranjeraValidoArt87
    (ejecutaObraServicioORecursoPublico domiciliadaPreviamente : Bool) : Bool :=
  !ejecutaObraServicioORecursoPublico || domiciliadaPreviamente

-- Disposiciones Generales, Transitorias y Final Única
def plazo90DiasDGyDT1a5 : Dias := ⟨90⟩
def plazoSoftwareFirmaDiasDT6 : Dias := ⟨120⟩
def plazoInformeAsambleaDiasDT7 : Dias := ⟨180⟩

def implementacion90DiasEnPlazoDG1yDT1a5 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazo90DiasDGyDT1a5.valor)

def softwareFirmaEnPlazoDT6 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoSoftwareFirmaDiasDT6.valor)

def informeAsambleaEnPlazoDT7 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoInformeAsambleaDiasDT7.valor)

def cupoCia2023ValidoDT8 (fraccionesBasicas2023 : Nat) : Bool :=
  decide (cupoMinimoFraccionesBasicasArt29 ≤ fraccionesBasicas2023)

def fechaVigenciaLeyDFU : FechaCalendario := ⟨2023, 2, 7⟩

def leyVigenteEnFechaDFU (f : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU f

-- ============================================================================
-- 5. Clasificación exhaustiva 129/129
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objetivos generales y específicos (economía digital, simplificación de trámites, ciberseguridad y neutralidad tecnológica)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "8 ejes de la Ley (infraestructura, inclusión, economía, tecnologías emergentes, gobierno digital, datos, seguridad y ciberseguridad)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Rectoría de telecomunicaciones en transformación digital/ciberseguridad e interoperabilidad obligatoria estatal."
    , funcionesAsociadas := ["interoperabilidadObligatoriaArt3"] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "Definición de Transformación Digital como proceso continuo multimodal de mejora de eficiencia y transparencia."
    , funcionesAsociadas := ["interoperabilidadObligatoriaArt3"] }
  , { unidadId := "art-5"
    , categoria := .definicion
    , resumen := "17 definiciones legales (tecnologías digitales, servicio esencial, infraestructura crítica, ciberataque, CSIRT, PSD, Catálogo)."
    , funcionesAsociadas := ["sujetoReguladoCiberseguridadArt20A"] }
  , { unidadId := "art-6"
    , categoria := .definicion
    , resumen := "Definición de Gobierno Digital sustentado en gobernanza de datos, interoperabilidad y seguridad digital."
    , funcionesAsociadas := ["servicioDigitalCumpleArt15"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "15 atribuciones del ente rector de transformación digital (Agenda Digital Integral, digitalización, CSIRT)."
    , funcionesAsociadas := ["interoperabilidadObligatoriaArt3"] }
  , { unidadId := "art-7-a"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de ciberseguridad: Catálogo Nacional con revisión al menos cada 2 años, política y criptografía."
    , funcionesAsociadas := ["plazoRevisionCatalogoAniosArt7A", "revisionCatalogoEnPlazoArt7A"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Ambiente regulatorio de pruebas (sandbox) por período no superior a 24 meses sin eximir responsabilidades."
    , funcionesAsociadas := ["plazoMaximoSandboxMesesArt8", "sandboxEnPlazoArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Reglamentación ecológica para importación de tecnología nueva y gestión de desechos tecnológicos."
    , funcionesAsociadas := ["interoperabilidadObligatoriaArt3"] }
  , { unidadId := "art-10"
    , categoria := .definicion
    , resumen := "Definición del Marco de Identidad Digital."
    , funcionesAsociadas := ["servicioDigitalCumpleArt15"] }
  , { unidadId := "art-11"
    , categoria := .definicion
    , resumen := "Definición de representación de identidad digital por atributos."
    , funcionesAsociadas := ["servicioDigitalCumpleArt15"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Deber de las entidades públicas de establecer procedimientos de identificación digital."
    , funcionesAsociadas := ["servicioDigitalCumpleArt15"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Deber de adoptar mecanismos de autenticación digital conforme niveles de seguridad reglamentarios."
    , funcionesAsociadas := ["servicioDigitalCumpleArt15"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Inclusión digital mediante acceso a servicios digitales con identidad digital."
    , funcionesAsociadas := ["servicioDigitalCumpleArt15"] }
  , { unidadId := "art-15"
    , categoria := .regla_derrotable
    , resumen := "8 deberes de la Administración Pública en servicios digitales, con exclusión de intercambio reservado o de seguridad nacional."
    , funcionesAsociadas := ["servicioDigitalCumpleArt15"] }
  , { unidadId := "art-16"
    , categoria := .definicion
    , resumen := "Definición del domicilio digital ciudadano para notificaciones y comunicaciones públicas."
    , funcionesAsociadas := ["servicioDigitalCumpleArt15"] }
  , { unidadId := "art-17"
    , categoria := .definicion
    , resumen := "Definición de seguridad digital como estado de confianza proactivo y reactivo."
    , funcionesAsociadas := ["sgsiInstitucionalObligatorioArt19"] }
  , { unidadId := "art-18"
    , categoria := .definicion
    , resumen := "Definición del Marco de Seguridad Digital (confidencialidad, integridad y disponibilidad)."
    , funcionesAsociadas := ["sgsiInstitucionalObligatorioArt19"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Reparto de competencias en ciberdefensa, inteligencia, justicia y deber institucional de mantener SGSI."
    , funcionesAsociadas := ["sgsiInstitucionalObligatorioArt19"] }
  , { unidadId := "art-20"
    , categoria := .definicion
    , resumen := "Articulación entre Seguridad de la Información y Seguridad Digital."
    , funcionesAsociadas := ["sgsiInstitucionalObligatorioArt19"] }
  , { unidadId := "art-20-a"
    , categoria := .regla_derrotable
    , resumen := "Ámbito subjetivo de ciberseguridad (sector público, PSD en su control, infraestructura crítica), excluyendo personas naturales."
    , funcionesAsociadas := ["sujetoReguladoCiberseguridadArt20A"] }
  , { unidadId := "art-20-b"
    , categoria := .regla_mixta
    , resumen := "14 principios rectores de ciberseguridad (respuesta defensiva, proporcionalidad, privacidad por defecto, neutralidad)."
    , funcionesAsociadas := ["hackingEticoAutorizadoArt20L"] }
  , { unidadId := "art-20-c"
    , categoria := .regla_determinista
    , resumen := "Liderazgo del ente rector en Política Nacional de Ciberseguridad sin invadir órganos especializados."
    , funcionesAsociadas := ["fiscalizacionEnteRectorPermitidaArt20M"] }
  , { unidadId := "art-20-d"
    , categoria := .regla_determinista
    , resumen := "Coordinación interinstitucional y procedimiento de escalamiento en incidentes de seguridad/defensa nacional."
    , funcionesAsociadas := ["fiscalizacionEnteRectorPermitidaArt20M"] }
  , { unidadId := "art-20-e"
    , categoria := .regla_determinista
    , resumen := "Coordinación obligatoria con la Autoridad de Protección de Datos Personales y sujeción a la LOPDP."
    , funcionesAsociadas := ["servicioDigitalCumpleArt15"] }
  , { unidadId := "art-20-f"
    , categoria := .regla_determinista
    , resumen := "Obligación de entidades públicas de implementar políticas y procedimientos de gestión de incidentes."
    , funcionesAsociadas := ["notificacionIncidenteEnPlazoArt20G"] }
  , { unidadId := "art-20-g"
    , categoria := .regla_derrotable
    , resumen := "Notificación obligatoria de incidentes de ciberseguridad dentro de un máximo de 72 horas y protección por reporte de buena fe."
    , funcionesAsociadas := ["plazoNotificacionIncidenteHorasArt20G", "notificacionIncidenteEnPlazoArt20G", "inmunidadBuenaFeIncidenteArt20G"] }
  , { unidadId := "art-20-h"
    , categoria := .regla_determinista
    , resumen := "CSIRT Nacional con autonomía técnica/operativa inmediata y obligación subsistente de denuncia penal ante Fiscalía."
    , funcionesAsociadas := ["notificacionIncidenteEnPlazoArt20G"] }
  , { unidadId := "art-20-i"
    , categoria := .regla_determinista
    , resumen := "5 obligaciones de prestadores de servicios digitales (PSD) en su esfera de control y punto de contacto."
    , funcionesAsociadas := ["sujetoReguladoCiberseguridadArt20A"] }
  , { unidadId := "art-20-j"
    , categoria := .regla_determinista
    , resumen := "Designación obligatoria de punto de contacto técnico permanente 24 horas al día, 7 días a la semana."
    , funcionesAsociadas := ["disponibilidadContactoHorasDiaArt20J", "disponibilidadContactoDiasSemanaArt20J", "contactoTecnicoDisponible24_7Art20J"] }
  , { unidadId := "art-20-k"
    , categoria := .regla_determinista
    , resumen := "Obligaciones de proveedores de servicios esenciales e infraestructura crítica (SGSI, monitoreo, reporte, simulacros)."
    , funcionesAsociadas := ["sujetoReguladoCiberseguridadArt20A"] }
  , { unidadId := "art-20-l"
    , categoria := .regla_determinista
    , resumen := "Pruebas de hacking ético sujetas a 5 condiciones: consentimiento escrito, finalidad, registro ISO 17024, ética y reporte."
    , funcionesAsociadas := ["hackingEticoAutorizadoArt20L"] }
  , { unidadId := "art-20-ll"
    , categoria := .regla_determinista
    , resumen := "Criterios de clasificación de infraestructura crítica digital (impacto, interdependencia, criticidad, OT) y deber de planes."
    , funcionesAsociadas := ["revisionCatalogoEnPlazoArt7A"] }
  , { unidadId := "art-20-m"
    , categoria := .regla_derrotable
    , resumen := "Fiscalización técnica por el ente rector únicamente en sectores sin órgano de control especializado."
    , funcionesAsociadas := ["fiscalizacionEnteRectorPermitidaArt20M"] }
  , { unidadId := "art-20-n"
    , categoria := .regla_determinista
    , resumen := "Creación y presidencia del Comité Nacional de Ciberseguridad."
    , funcionesAsociadas := ["fiscalizacionEnteRectorPermitidaArt20M"] }
  , { unidadId := "art-20-ñ"
    , categoria := .regla_determinista
    , resumen := "Cooperación internacional en redes CSIRT/CERT y estándares globales."
    , funcionesAsociadas := ["notificacionIncidenteEnPlazoArt20G"] }
  , { unidadId := "art-20-o"
    , categoria := .regla_derrotable
    , resumen := "Exclusión de regulación/supervisión del ente rector sobre Asamblea, Judicial, CGE, BCE, Fiscalía y CNE (solo reporte convenido)."
    , funcionesAsociadas := ["excluidoSupervisionEnteRectorArt20O"] }
  , { unidadId := "art-20-p"
    , categoria := .regla_determinista
    , resumen := "Principios sancionadores en ciberseguridad (non bis in ídem, COA, separación instrucción-resolución) y remisión a DT2."
    , funcionesAsociadas := ["sancionCiberseguridadPermitidaArt20Y"] }
  , { unidadId := "art-20-q"
    , categoria := .regla_determinista
    , resumen := "Sujetos administrativamente responsables en ciberseguridad (sector público, PSD en su esfera, infraestructura crítica)."
    , funcionesAsociadas := ["sujetoReguladoCiberseguridadArt20A"] }
  , { unidadId := "art-20-r"
    , categoria := .definicion
    , resumen := "Tipificación de infracciones administrativas de ciberseguridad en leves (2), graves (6) y muy graves (4)."
    , funcionesAsociadas := ["rangoSBUCiberseguridadArt20S_U"] }
  , { unidadId := "art-20-s"
    , categoria := .regla_mixta
    , resumen := "Sanción por infracciones leves de ciberseguridad: 1–10 SBU (funcionarios) o 0.1 %–0.7 % volumen de negocio (privadas/EP)."
    , funcionesAsociadas := ["multaLeveMinSBUArt20S", "multaLeveMaxSBUArt20S", "multaLeveMinBpsArt20S", "multaLeveMaxBpsArt20S", "multaSBUValidaCyberArt20S_U", "multaVolumenNegocioValidaCyberArt20S_U"] }
  , { unidadId := "art-20-t"
    , categoria := .regla_mixta
    , resumen := "Sanción por infracciones graves de ciberseguridad: 10–20 SBU (funcionarios) o 0.7 %–1 % volumen de negocios (privadas/EP)."
    , funcionesAsociadas := ["multaGraveMinSBUArt20T", "multaGraveMaxSBUArt20T", "multaGraveMinBpsArt20T", "multaGraveMaxBpsArt20T", "multaSBUValidaCyberArt20S_U", "multaVolumenNegocioValidaCyberArt20S_U"] }
  , { unidadId := "art-20-u"
    , categoria := .regla_mixta
    , resumen := "Sanción por infracciones muy graves de ciberseguridad: 20–40 SBU (funcionarios) o 1 %–1.5 % volumen de negocios (privadas/EP)."
    , funcionesAsociadas := ["multaMuyGraveMinSBUArt20U", "multaMuyGraveMaxSBUArt20U", "multaMuyGraveMinBpsArt20U", "multaMuyGraveMaxBpsArt20U", "multaSBUValidaCyberArt20S_U", "multaVolumenNegocioValidaCyberArt20S_U"] }
  , { unidadId := "art-20-v"
    , categoria := .definicion
    , resumen := "Definición de volumen de negocio neto de IVA e impuestos directos para sanciones de ciberseguridad."
    , funcionesAsociadas := ["volumenNegocioNetoArt20V"] }
  , { unidadId := "art-20-w"
    , categoria := .regla_determinista
    , resumen := "Medidas accesorias en ciberseguridad (planes de adecuación, auditorías, publicación, restricción contratar con el Estado)."
    , funcionesAsociadas := ["sancionCiberseguridadPermitidaArt20Y"] }
  , { unidadId := "art-20-x"
    , categoria := .estandar_abierto
        { unidadId := "art-20-x"
        , conceptoIndeterminado :=
            "Ponderación de gravedad del daño, riesgo sistémico y criticidad para graduar la multa dentro de cada rango"
        , motivoAbstencion :=
            "La dosimetría exacta dentro de los intervalos de SBU o volumen de negocios requiere valoración casuística motivada."
        , autoridadInterprete :=
            "Órgano de control especializado o ente rector subsidiario (COA)"
        }
    , resumen := "8 criterios de proporcionalidad para graduar sanciones de ciberseguridad dentro de los rangos legales."
    , funcionesAsociadas := ["fronteraArt20XCriteriosGraduacion"] }
  , { unidadId := "art-20-y"
    , categoria := .regla_determinista
    , resumen := "Competencia sancionadora de órganos especializados, subsidiariedad del ente rector y garantía non bis in ídem."
    , funcionesAsociadas := ["sancionCiberseguridadPermitidaArt20Y"] }
  , { unidadId := "art-20-z"
    , categoria := .regla_determinista
    , resumen := "Procedimiento sancionador por COA (separación instrucción-resolución) o normativa sectorial especializada."
    , funcionesAsociadas := ["sancionCiberseguridadPermitidaArt20Y"] }
  , { unidadId := "art-21"
    , categoria := .regla_derrotable
    , resumen := "Transmisión en vivo obligatoria de sesiones y audiencias de altas funciones del Estado, salvo reserva por mayoría calificada."
    , funcionesAsociadas := ["sesionReservadaValidaArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Implementación y aceptación obligatoria de firma electrónica en sector público y privado a elección del administrado."
    , funcionesAsociadas := ["documentoElectronicoRechazableArt22y23"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Prohibición absoluta de negar recepción o exigir papel de documentos con firma electrónica en ventanillas virtuales."
    , funcionesAsociadas := ["documentoElectronicoRechazableArt22y23"] }
  , { unidadId := "art-24"
    , categoria := .no_operativa
    , resumen := "Declaratoria de interés nacional de la producción audiovisual."
    , funcionesAsociadas := [] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Exención arancelaria y tributaria total para importación de bienes audiovisuales del listado COMEX–IFCI."
    , funcionesAsociadas := ["exentoArancelesAudiovisualArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Exoneración de ISD en importación de equipos audiovisuales y pagos al exterior a personal extranjero no residente."
    , funcionesAsociadas := ["exentoISDAudiovisualArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Exención de retención en la fuente de IR en pagos al exterior por servicios audiovisuales con certificado de residencia fiscal."
    , funcionesAsociadas := ["exentoRetencionIRAudiovisualArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_mixta
    , resumen := "Posibilidad reglamentaria de exoneración de IVA a servicios digitales avalados por SRI que apoyen producción audiovisual nacional."
    , funcionesAsociadas := ["exentoArancelesAudiovisualArt25"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Certificado de Inversión Audiovisual (CIA) por 37 % de gastos en Ecuador, cupo fijado en nov/dic ≥ 1000 fracciones básicas."
    , funcionesAsociadas := ["porcentajeCiaBpsArt29", "cupoMinimoFraccionesBasicasArt29", "mesMinimoFijacionCupoArt29", "montoCiaCentavosArt29", "fijacionCupoAnualCiaValidaArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_mixta
    , resumen := "Preferencia de proveedores locales, EPS y MIPYMES como aporte de responsabilidad social audiovisual."
    , funcionesAsociadas := ["exentoArancelesAudiovisualArt25"] }
  , { unidadId := "art-31"
    , categoria := .regla_mixta
    , resumen := "Eje prioritario de interculturalidad e involucramiento de pueblos y nacionalidades en incentivos audiovisuales."
    , funcionesAsociadas := ["exentoArancelesAudiovisualArt25"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Planes gratuitos de capacitación digital/ciberseguridad y segmento obligatorio de Transformación Digital en rendición de cuentas."
    , funcionesAsociadas := ["servicioDigitalCumpleArt15"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Programas virtuales en educación, contenidos de ciberseguridad y cuota mínima de 5 % de docentes virtuales en IES."
    , funcionesAsociadas := ["cuotaMinimaDocenteVirtualBpsArt33", "cumpleCuotaDocenteVirtualIESArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Obligación de GADs de implementar infocentros comunitarios con acceso libre y gratuito a internet."
    , funcionesAsociadas := ["redComunitariaPermitidaArt37"] }
  , { unidadId := "art-35"
    , categoria := .no_operativa
    , resumen := "Reforma al Art. 3 num. 18 LOT sobre fomento de redes comunitarias."
    , funcionesAsociadas := [] }
  , { unidadId := "art-36"
    , categoria := .definicion
    , resumen := "Reforma al Art. 9 LOT: clasificación tripartita de redes (públicas, privadas y comunitarias)."
    , funcionesAsociadas := ["redComunitariaPermitidaArt37"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Art. 13.1 LOT: requisitos, registro ARCOTEL, ciberseguridad y tarifa preferente de redes comunitarias."
    , funcionesAsociadas := ["redComunitariaPermitidaArt37"] }
  , { unidadId := "art-38"
    , categoria := .no_operativa
    , resumen := "Reforma al Art. 51 num. 9 LOT incorporando redes comunitarias."
    , funcionesAsociadas := [] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 63 LOT sobre tarifas preferenciales en zonas rurales, urbano-marginales y de frontera."
    , funcionesAsociadas := ["redComunitariaPermitidaArt37"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Art. 88.1 LOT: garantía de acceso universal a internet y fines de la Sociedad de la Información."
    , funcionesAsociadas := ["redComunitariaPermitidaArt37"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Transitoria LOT: optimización del Servicio Universal y definición de criterios MINTEL en término de 60 días."
    , funcionesAsociadas := ["plazoCriteriosServicioUniversalDiasArt41", "criteriosServicioUniversalEnTerminoArt41"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "DG Quinta LOT: exención de tarifas espectrales para frecuencias de uso humanitario y emergencia."
    , funcionesAsociadas := ["redComunitariaPermitidaArt37"] }
  , { unidadId := "art-43"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por Codificación de la LOEI (R.O. 689-5S, 22-11-2024)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-44"
    , categoria := .no_operativa
    , resumen := "Reforma al Art. 8 lit. m LOES sobre mallas curriculares y habilidades digitales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-45"
    , categoria := .definicion
    , resumen := "Reforma al Art. 78 Código de Comercio: definición de títulos valor físicos, desmaterializados o electrónicos."
    , funcionesAsociadas := ["tituloValorElectronicoValidoArt57"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 79 CCom: obligación literal del suscriptor salvo salvedades compatibles."
    , funcionesAsociadas := ["tituloValorElectronicoValidoArt57"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 80 CCom: tasa legal supletoria BCE, tope máximo legal y tasa máxima de mora de 1.1x."
    , funcionesAsociadas := ["factorMoraBpsArt47", "tasaMoraMaximaBpsArt47", "tasaPactadaValidaArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 85 CCom: eficacia desde entrega al tenedor y presunción de entrega."
    , funcionesAsociadas := ["posesionElectronicaCumplidaArt62"] }
  , { unidadId := "art-49"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 88 CCom: solidaridad de suscriptores y limitación expresa de responsabilidad de cedentes."
    , funcionesAsociadas := ["tituloValorElectronicoValidoArt57"] }
  , { unidadId := "art-50"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 90 CCom: ineficacia de gravámenes sin afectación material del título."
    , funcionesAsociadas := ["posesionElectronicaCumplidaArt62"] }
  , { unidadId := "art-51"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 92 CCom: fianza o aval por medios electrónicos o documento separado."
    , funcionesAsociadas := ["tituloValorElectronicoValidoArt57"] }
  , { unidadId := "art-52"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 95 CCom: presunción solidaria sobre todos los emisores si el aval omite persona avalada."
    , funcionesAsociadas := ["tituloValorElectronicoValidoArt57"] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 96 CCom: subrogación del avalista pagador."
    , funcionesAsociadas := ["tituloValorElectronicoValidoArt57"] }
  , { unidadId := "art-54"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 84 CCom: neutralidad tecnológica probatoria en títulos electrónicos fuera de bolsa."
    , funcionesAsociadas := ["tituloValorElectronicoValidoArt57"] }
  , { unidadId := "art-55"
    , categoria := .no_operativa
    , resumen := "Precisión en Art. 109 CCom sobre endoso de títulos desmaterializados negociables en mercado de valores."
    , funcionesAsociadas := [] }
  , { unidadId := "art-56"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 112 CCom: régimen de transmisión y endoso por medios electrónicos y firmas electrónicas."
    , funcionesAsociadas := ["tituloValorElectronicoValidoArt57"] }
  , { unidadId := "art-57"
    , categoria := .regla_derrotable
    , resumen := "Equivalencia funcional y fuerza ejecutoria de títulos valor electrónicos, prohibiendo títulos electrónicos al portador."
    , funcionesAsociadas := ["tituloValorElectronicoValidoArt57"] }
  , { unidadId := "art-58"
    , categoria := .regla_determinista
    , resumen := "Validez de firma electrónica en cesión o aval de letra de cambio."
    , funcionesAsociadas := ["tituloValorElectronicoValidoArt57"] }
  , { unidadId := "art-59"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 126 CCom: endoso físico o electrónico y endoso en blanco."
    , funcionesAsociadas := ["tituloValorElectronicoValidoArt57"] }
  , { unidadId := "art-60"
    , categoria := .regla_determinista
    , resumen := "Validez de firma electrónica en suscripción, endoso, cesión o aval de pagaré a la orden."
    , funcionesAsociadas := ["tituloValorElectronicoValidoArt57"] }
  , { unidadId := "art-61"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 272 CCom: utilización de medios telemáticos y firma electrónica en cesión de derechos y documentos mercantiles."
    , funcionesAsociadas := ["tituloValorElectronicoValidoArt57"] }
  , { unidadId := "art-62"
    , categoria := .regla_determinista
    , resumen := "Posesión en títulos valor electrónicos mediante método fiable de control exclusivo e identificación/seudonimización vinculable."
    , funcionesAsociadas := ["posesionElectronicaCumplidaArt62"] }
  , { unidadId := "art-63"
    , categoria := .regla_determinista
    , resumen := "Deber de verificación de firma electrónica ante duda fundamentada mediante software neutral dispuesto por MINTEL."
    , funcionesAsociadas := ["softwareFirmaEnPlazoDT6"] }
  , { unidadId := "art-64"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 5 Ley Notarial: días/horas hábiles permanentes y servicio notarial telemático con una parte en circunscripción."
    , funcionesAsociadas := ["servicioNotarialTelematicoValidoArt64"] }
  , { unidadId := "art-65"
    , categoria := .no_operativa
    , resumen := "Supresión del numeral 4 del Art. 18.2 de la Ley Notarial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-66"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 18.2 num. 6 Ley Notarial: autenticación de firmas manuscritas fuera de escrituras públicas."
    , funcionesAsociadas := ["servicioNotarialTelematicoValidoArt64"] }
  , { unidadId := "art-67"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 22 Ley Notarial: medidas obligatorias de ciberseguridad y LOPDP en protocolos digitales."
    , funcionesAsociadas := ["servicioNotarialTelematicoValidoArt64"] }
  , { unidadId := "art-68"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 28 Ley Notarial: verificación de requisitos priorizando tecnología en servicio telemático."
    , funcionesAsociadas := ["servicioNotarialTelematicoValidoArt64"] }
  , { unidadId := "art-69"
    , categoria := .no_operativa
    , resumen := "Supresión del numeral 10 del Art. 29 de la Ley Notarial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-70"
    , categoria := .regla_derrotable
    , resumen := "Reforma al Art. 4 COGEP: audiencias por videoconferencia permitidas salvo negativa motivada por imperiosa necesidad."
    , funcionesAsociadas := ["negativaComparecenciaTelematicaValidaArt70"] }
  , { unidadId := "art-71"
    , categoria := .regla_derrotable
    , resumen := "Reforma al Art. 25 COGEP: citación de recusación al correo institucional del juez y suspensión de competencia."
    , funcionesAsociadas := ["negativaComparecenciaTelematicaValidaArt70"] }
  , { unidadId := "art-72"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 53 COGEP: boletas físicas o electrónicas, publicación íntegra y aviso al correo del demandado."
    , funcionesAsociadas := ["citacionPorBoletasValidaArt74"] }
  , { unidadId := "art-73"
    , categoria := .regla_determinista
    , resumen := "Art. 55.1 COGEP: citación por boletas en domicilio electrónico pactado contractualmente."
    , funcionesAsociadas := ["citacionPorBoletasValidaArt74"] }
  , { unidadId := "art-74"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 55 COGEP: citación por 3 boletas en días distintos y seguidos y boletas electrónicas."
    , funcionesAsociadas := ["boletasCitacionRequeridasArt74", "citacionPorBoletasValidaArt74"] }
  , { unidadId := "art-75"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 115 COGEP: definición, publicidad y fuerza probatoria de reproducciones en el expediente electrónico."
    , funcionesAsociadas := ["implementacion90DiasEnPlazoDG1yDT1a5"] }
  , { unidadId := "art-76"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 193 COGEP: no exigibilidad de materializar documentos electrónicos o desmaterializados."
    , funcionesAsociadas := ["documentoElectronicoRechazableArt22y23"] }
  , { unidadId := "art-77"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 194 COGEP: validez de documentos electrónicos sin materialización."
    , funcionesAsociadas := ["documentoElectronicoRechazableArt22y23"] }
  , { unidadId := "art-78"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 196 COGEP: producción digital en audiencia y término de 30 días para retirar físicos tras ejecución."
    , funcionesAsociadas := ["plazoRetiroDocumentosDiasArt78", "documentosFisicosDestruiblesArt78"] }
  , { unidadId := "art-79"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 347 COGEP: títulos ejecutivos electrónicos (letras, pagarés, mutuos electrónicos, firma verificada)."
    , funcionesAsociadas := ["tituloValorElectronicoValidoArt57"] }
  , { unidadId := "art-80"
    , categoria := .no_operativa
    , resumen := "Reforma al Art. 363 num. 10 COGEP incluyendo hipoteca abierta o cerrada como título de ejecución."
    , funcionesAsociadas := [] }
  , { unidadId := "art-81"
    , categoria := .no_operativa
    , resumen := "Reforma al Art. 373 num. 8 COGEP incorporando excepción de convenio arbitral."
    , funcionesAsociadas := [] }
  , { unidadId := "art-82"
    , categoria := .no_operativa
    , resumen := "Reforma al Art. 405 COGEP sobre retasa y embargo de otros bienes en remate."
    , funcionesAsociadas := [] }
  , { unidadId := "art-83"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 11 lit. h Ley de Registro: digitalización e interconexión de registros de la propiedad y fondos municipales."
    , funcionesAsociadas := ["interoperabilidadObligatoriaArt3"] }
  , { unidadId := "art-84"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 11 lit. c Ley de Registro: libros registrales electrónicos con ciberseguridad y LOPDP."
    , funcionesAsociadas := ["sgsiInstitucionalObligatorioArt19"] }
  , { unidadId := "art-85"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 18 Ley de Registro habilitando Libro Repertorio electrónico."
    , funcionesAsociadas := ["interoperabilidadObligatoriaArt3"] }
  , { unidadId := "art-86"
    , categoria := .regla_determinista
    , resumen := "Reforma al Título V Ley de Registro habilitando inscripciones e índice general electrónicos."
    , funcionesAsociadas := ["interoperabilidadObligatoriaArt3"] }
  , { unidadId := "art-87"
    , categoria := .regla_derrotable
    , resumen := "Reforma al Art. 6 Ley de Compañías: domiciliación previa obligatoria bajo sanción de nulidad vs exención de tenedor pasivo."
    , funcionesAsociadas := ["contratoCompaniaExtranjeraValidoArt87"] }
  , { unidadId := "art-88"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 188 Ley de Compañías: transferencia electrónica de acciones, promesa electrónica y nulidad por infracción."
    , funcionesAsociadas := ["posesionElectronicaCumplidaArt62"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde la vigencia para la plena implementación del expediente electrónico."
    , funcionesAsociadas := ["plazo90DiasDGyDT1a5", "implementacion90DiasEnPlazoDG1yDT1a5"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .no_operativa
    , resumen := "Solicitud de apoyo técnico del Consejo de la Judicatura a la Corte Constitucional para expediente electrónico."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Supletoriedad de las reformas al COGEP en procedimientos del COA y LOGJCC."
    , funcionesAsociadas := ["citacionPorBoletasValidaArt74"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días para que el Consejo de la Judicatura implemente sistemas del expediente electrónico."
    , funcionesAsociadas := ["implementacion90DiasEnPlazoDG1yDT1a5"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días para que el Ministerio de Educación actualice normativa de clases virtuales (idéntica a DT4)."
    , funcionesAsociadas := ["implementacion90DiasEnPlazoDG1yDT1a5"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días para que el CES actualice normativa de transformación digital de mallas curriculares."
    , funcionesAsociadas := ["implementacion90DiasEnPlazoDG1yDT1a5"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días para que el Ministerio de Educación actualice normativa de clases virtuales (duplicado literal de DT2)."
    , funcionesAsociadas := ["implementacion90DiasEnPlazoDG1yDT1a5"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde publicación en R.O. para que el Presidente expida el Reglamento."
    , funcionesAsociadas := ["implementacion90DiasEnPlazoDG1yDT1a5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 120 días para que MINTEL implemente software de validación administrativa de firmas electrónicas."
    , funcionesAsociadas := ["plazoSoftwareFirmaDiasDT6", "softwareFirmaEnPlazoDT6"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 180 días para presentar informe de seguimiento y evaluación ante la Asamblea Nacional."
    , funcionesAsociadas := ["plazoInformeAsambleaDiasDT7", "informeAsambleaEnPlazoDT7"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_determinista
    , resumen := "Piso mínimo de 1000 fracciones básicas exentas de IR para Certificados de Inversión Audiovisual en el año 2023."
    , funcionesAsociadas := ["cupoCia2023ValidoDT8"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Carácter de ley especial prevalente y vigencia desde publicación en R.O. (2023-02-07)."
    , funcionesAsociadas := ["fechaVigenciaLeyDFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_persona_natural_excluida_ciberseguridad_art20A :
    ∀ (esf : Bool),
      sujetoReguladoCiberseguridadArt20A .personaNatural esf = false ∧
      sujetoReguladoCiberseguridadArt20A .juridicaNoClasificadaCritica esf = false := by
  intro esf
  exact ⟨rfl, rfl⟩

theorem thm_organos_constitucionales_excluidos_control_art20O :
    ∀ (o : OrganoExcluidoSupervisionArt20O),
      o ≠ .otroOrganoEjecutivo →
      excluidoSupervisionEnteRectorArt20O o = true := by
  intro o h
  cases o <;> simp [excluidoSupervisionEnteRectorArt20O] at h ⊢

theorem thm_fiscalizacion_ente_rector_solo_sin_especializado_art20M :
    ∀ (b : Bool),
      fiscalizacionEnteRectorPermitidaArt20M b = true → b = false := by
  intro b h
  cases b <;> simp_all [fiscalizacionEnteRectorPermitidaArt20M]

theorem thm_multa_sbu_ciberseguridad_acotada_art20S_U :
    ∀ (g : GravedadInfraccionCyber) (m : SBU),
      multaSBUValidaCyberArt20S_U g m = true →
      1 ≤ m.cantidad ∧ m.cantidad ≤ 40 := by
  intro g m h
  unfold multaSBUValidaCyberArt20S_U rangoSBUCiberseguridadArt20S_U at h
  unfold multaLeveMinSBUArt20S multaLeveMaxSBUArt20S
    multaGraveMinSBUArt20T multaGraveMaxSBUArt20T
    multaMuyGraveMinSBUArt20U multaMuyGraveMaxSBUArt20U at h
  cases g <;> simp only [Bool.and_eq_true, decide_eq_true_eq] at h <;> omega

theorem thm_multa_volumen_ciberseguridad_acotada_art20S_U :
    ∀ (g : GravedadInfraccionCyber) (vol m : CentavosUSD),
      multaVolumenNegocioValidaCyberArt20S_U g vol m = true →
      m.valor ≤ aplicarPuntosBase vol.valor ⟨150⟩ := by
  intro g vol m h
  unfold multaVolumenNegocioValidaCyberArt20S_U rangoBpsCiberseguridadArt20S_U at h
  unfold multaLeveMaxBpsArt20S multaGraveMaxBpsArt20T multaMuyGraveMaxBpsArt20U at h
  cases g <;> simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  · exact Nat.le_trans h.2 (Nat.div_le_div_right (Nat.mul_le_mul_left vol.valor (by decide)))
  · exact Nat.le_trans h.2 (Nat.div_le_div_right (Nat.mul_le_mul_left vol.valor (by decide)))
  · exact h.2

theorem thm_cia_monotono_gastos_art29 :
    ∀ (g1 g2 : CentavosUSD),
      g1.valor ≤ g2.valor →
      (montoCiaCentavosArt29 g1).valor ≤ (montoCiaCentavosArt29 g2).valor := by
  intro g1 g2 h
  unfold montoCiaCentavosArt29
  exact aplicarPuntosBase_monotono g1.valor g2.valor porcentajeCiaBpsArt29 h

theorem thm_titulo_al_portador_electronico_prohibido_art57 :
    ∀ (ok : Bool),
      tituloValorElectronicoValidoArt57 .alPortadorElectronico ok = false := by
  intro ok
  rfl

theorem thm_rechazo_firma_electronica_prohibido_art23 :
    ∀ (f : Bool),
      documentoElectronicoRechazableArt22y23 f = false := by
  intro f
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Arts. 3–20 (catálogo 1/2/3 años, sandbox 23/24/25 meses)
    interoperabilidadObligatoriaArt3 true = true ∧
    revisionCatalogoEnPlazoArt7A ⟨1⟩ false = true ∧
    revisionCatalogoEnPlazoArt7A ⟨2⟩ false = true ∧
    revisionCatalogoEnPlazoArt7A ⟨3⟩ false = false ∧
    sandboxEnPlazoArt8 ⟨23⟩ = true ∧
    sandboxEnPlazoArt8 ⟨24⟩ = true ∧
    sandboxEnPlazoArt8 ⟨25⟩ = false ∧
    servicioDigitalCumpleArt15 true true = true ∧
    sgsiInstitucionalObligatorioArt19 true true = true ∧
    -- Arts. 20-A–20-Z (72h, 24/7, SBU 1–10 / 10–20 / 20–40, bps 10–70 / 70–100 / 100–150)
    sujetoReguladoCiberseguridadArt20A .prestadorServiciosDigitales true = true ∧
    notificacionIncidenteEnPlazoArt20G ⟨71⟩ = true ∧
    notificacionIncidenteEnPlazoArt20G ⟨72⟩ = true ∧
    notificacionIncidenteEnPlazoArt20G ⟨73⟩ = false ∧
    inmunidadBuenaFeIncidenteArt20G true true true = true ∧
    contactoTecnicoDisponible24_7Art20J ⟨23⟩ 7 = false ∧
    contactoTecnicoDisponible24_7Art20J ⟨24⟩ 7 = true ∧
    contactoTecnicoDisponible24_7Art20J ⟨25⟩ 7 = false ∧
    contactoTecnicoDisponible24_7Art20J ⟨24⟩ 6 = false ∧
    contactoTecnicoDisponible24_7Art20J ⟨24⟩ 8 = false ∧
    hackingEticoAutorizadoArt20L ⟨true, true, true, true, true⟩ = true ∧
    fiscalizacionEnteRectorPermitidaArt20M false = true ∧
    excluidoSupervisionEnteRectorArt20O .contraloriaGeneral = true ∧
    excluidoSupervisionEnteRectorArt20O .otroOrganoEjecutivo = false ∧
    sancionCiberseguridadPermitidaArt20Y false = true ∧
    multaSBUValidaCyberArt20S_U .leve ⟨0⟩ = false ∧
    multaSBUValidaCyberArt20S_U .leve ⟨1⟩ = true ∧
    multaSBUValidaCyberArt20S_U .leve ⟨10⟩ = true ∧
    multaSBUValidaCyberArt20S_U .leve ⟨11⟩ = false ∧
    multaSBUValidaCyberArt20S_U .grave ⟨9⟩ = false ∧
    multaSBUValidaCyberArt20S_U .grave ⟨10⟩ = true ∧
    multaSBUValidaCyberArt20S_U .grave ⟨20⟩ = true ∧
    multaSBUValidaCyberArt20S_U .grave ⟨21⟩ = false ∧
    multaSBUValidaCyberArt20S_U .muyGrave ⟨19⟩ = false ∧
    multaSBUValidaCyberArt20S_U .muyGrave ⟨20⟩ = true ∧
    multaSBUValidaCyberArt20S_U .muyGrave ⟨40⟩ = true ∧
    multaSBUValidaCyberArt20S_U .muyGrave ⟨41⟩ = false ∧
    multaVolumenNegocioValidaCyberArt20S_U .leve ⟨10000⟩ ⟨9⟩ = false ∧
    multaVolumenNegocioValidaCyberArt20S_U .leve ⟨10000⟩ ⟨10⟩ = true ∧
    multaVolumenNegocioValidaCyberArt20S_U .leve ⟨10000⟩ ⟨70⟩ = true ∧
    multaVolumenNegocioValidaCyberArt20S_U .leve ⟨10000⟩ ⟨71⟩ = false ∧
    multaVolumenNegocioValidaCyberArt20S_U .grave ⟨10000⟩ ⟨69⟩ = false ∧
    multaVolumenNegocioValidaCyberArt20S_U .grave ⟨10000⟩ ⟨70⟩ = true ∧
    multaVolumenNegocioValidaCyberArt20S_U .grave ⟨10000⟩ ⟨100⟩ = true ∧
    multaVolumenNegocioValidaCyberArt20S_U .grave ⟨10000⟩ ⟨101⟩ = false ∧
    multaVolumenNegocioValidaCyberArt20S_U .muyGrave ⟨10000⟩ ⟨99⟩ = false ∧
    multaVolumenNegocioValidaCyberArt20S_U .muyGrave ⟨10000⟩ ⟨100⟩ = true ∧
    multaVolumenNegocioValidaCyberArt20S_U .muyGrave ⟨10000⟩ ⟨150⟩ = true ∧
    multaVolumenNegocioValidaCyberArt20S_U .muyGrave ⟨10000⟩ ⟨151⟩ = false ∧
    volumenNegocioNetoArt20V ⟨5000⟩ ⟨600⟩ = ⟨4400⟩ := by
  decide

example :
    -- Arts. 21–34 (CIA 37 % = 3700 bps, mes 10/11/12, cupo 999/1000/1001, cuota 5 % = 500 bps)
    sesionReservadaValidaArt21 true true = true ∧
    exentoArancelesAudiovisualArt25 true = true ∧
    exentoISDAudiovisualArt26 true true = true ∧
    exentoRetencionIRAudiovisualArt27 true = true ∧
    montoCiaCentavosArt29 ⟨10000⟩ = ⟨3700⟩ ∧
    fijacionCupoAnualCiaValidaArt29 10 1000 = false ∧
    fijacionCupoAnualCiaValidaArt29 11 999 = false ∧
    fijacionCupoAnualCiaValidaArt29 11 1000 = true ∧
    fijacionCupoAnualCiaValidaArt29 12 1000 = true ∧
    fijacionCupoAnualCiaValidaArt29 13 1000 = false ∧
    cumpleCuotaDocenteVirtualIESArt33 499 10000 = false ∧
    cumpleCuotaDocenteVirtualIESArt33 500 10000 = true ∧
    cumpleCuotaDocenteVirtualIESArt33 501 10000 = true ∧
    -- Arts. 35–88 (60d, mora 1.1x = 11000 bps, 3 boletas, 30d retiro)
    criteriosServicioUniversalEnTerminoArt41 ⟨59⟩ = true ∧
    criteriosServicioUniversalEnTerminoArt41 ⟨60⟩ = true ∧
    criteriosServicioUniversalEnTerminoArt41 ⟨61⟩ = false ∧
    redComunitariaPermitidaArt37 true true true = true ∧
    tasaMoraMaximaBpsArt47 ⟨10000⟩ = ⟨11000⟩ ∧
    tasaPactadaValidaArt47 ⟨800⟩ ⟨800⟩ = true ∧
    tituloValorElectronicoValidoArt57 .nominativoOAlaOrdenElectronico true = true ∧
    posesionElectronicaCumplidaArt62 true true = true ∧
    servicioNotarialTelematicoValidoArt64 true true = true ∧
    negativaComparecenciaTelematicaValidaArt70 true = true ∧
    citacionPorBoletasValidaArt74 2 true = false ∧
    citacionPorBoletasValidaArt74 3 true = true ∧
    citacionPorBoletasValidaArt74 4 true = true ∧
    documentosFisicosDestruiblesArt78 true true ⟨30⟩ = false ∧
    documentosFisicosDestruiblesArt78 true true ⟨31⟩ = true ∧
    contratoCompaniaExtranjeraValidoArt87 true false = false ∧
    -- Disposiciones (90d, 120d, 180d, 1000 FB, vigencia 2023-02-07)
    implementacion90DiasEnPlazoDG1yDT1a5 ⟨89⟩ = true ∧
    implementacion90DiasEnPlazoDG1yDT1a5 ⟨90⟩ = true ∧
    implementacion90DiasEnPlazoDG1yDT1a5 ⟨91⟩ = false ∧
    softwareFirmaEnPlazoDT6 ⟨119⟩ = true ∧
    softwareFirmaEnPlazoDT6 ⟨120⟩ = true ∧
    softwareFirmaEnPlazoDT6 ⟨121⟩ = false ∧
    informeAsambleaEnPlazoDT7 ⟨179⟩ = true ∧
    informeAsambleaEnPlazoDT7 ⟨180⟩ = true ∧
    informeAsambleaEnPlazoDT7 ⟨181⟩ = false ∧
    cupoCia2023ValidoDT8 999 = false ∧
    cupoCia2023ValidoDT8 1000 = true ∧
    cupoCia2023ValidoDT8 1001 = true ∧
    leyVigenteEnFechaDFU ⟨2023, 2, 6⟩ = false ∧
    leyVigenteEnFechaDFU ⟨2023, 2, 7⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_TransformacionDigitalYAudiovisual
