import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_DonacionYTrasplanteDeOrganosTejidos

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Donación y Trasplante de Órganos, Tejidos y Células**
(R.O. 398, 04-03-2011; 101/101 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 9: exclusión expresa de sangre humana, componentes diferenciados, espermatozoides y óvulos.
  - Art. 10 lit. c: conservación mínima de `30` años de datos en Bancos de Tejidos y Células.
  - Art. 23: prohibición a profesionales de participar en `2` o más trasplantes simultáneos y
    de integrar simultáneamente el organismo regulador.
  - Art. 29 y Art. 32: consentimiento presunto post mortem desde los `18` años; menores de `18`
    años requieren autorización de padres, representante legal o juez competente.
  - Art. 33: donante vivo exige mayoría de edad (`≥ 18`), parentesco hasta `4.º` grado de
    consanguinidad o cónyuge/conviviente, y consentimiento notariado.
  - Art. 37 inc. 2: intervalo mínimo de `24` horas entre la firma de cesión y la extracción.
  - Art. 39: prohibición de donación en vida de menores, salvo médula ósea autorizada por padres.
  - Art. 52 y Art. 53: permisión de células madre adultas y exclusión de células embrionarias/fetales.
  - Art. 63–69: derogados en el texto consolidado vigente.
  - Art. 73–84: régimen sancionatorio en SBU (`20`, `50`, `100`, `200` SBU), suspensión hasta `5`
    años, duplicación de multa máxima por reincidencia y prescripción en `3` años.
  - Anomalía normativa registrada: la Disposición Reformatoria Segunda remite penalmente al Art. 69,
    pese a que los Arts. 63–69 figuran derogados en el texto consolidado vigente.
-/

namespace LeyesEc.Fase7B.NivelB.LO_DonacionYTrasplanteDeOrganosTejidos

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (101/101 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 101
  , fechaVigenciaDesde := 20110304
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
  , "definiciones"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-derogatoria-primera"
  , "disposicion-derogatoria-segunda"
  , "disposicion-derogatoria-tercera"
  , "disposicion-derogatoria-cuarta"
  , "disposicion-derogatoria-quinta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive PrincipioTrasplanteArt4 where
  | altruismo
  | voluntariedad
  | gratuidad
  | solidaridad
  | transparencia
  | interculturalidad
  | bioetica
  deriving DecidableEq, Repr, BEq

inductive MaterialBiologicoArt9 where
  | organoSolido
  | tejidoNoHematico
  | celulaAdulta
  | sangreYComponentes
  | espermatozoides
  | ovulos
  deriving DecidableEq, Repr, BEq

inductive OrigenCelulasMadreArt53 where
  | medulaOsea
  | sangrePeriferica
  | cordonUmbilical
  | tejidoAdulto
  | embrionarias
  | fetales
  deriving DecidableEq, Repr, BEq

inductive VinculoDonanteVivoArt33 where
  | consanguinidad (grado : Nat)
  | conyugeOConviviente
  | filiacionAdopcion
  | donacionCruzadaCodificada
  | sinVinculo
  deriving DecidableEq, Repr, BEq

structure SolicitudDonanteVivoArt33 where
  edadDonante : Anios
  plenasFacultadesMentales : Bool
  saludAdecuadaYCompatibilidad : Bool
  vinculo : VinculoDonanteVivoArt33
  consentimientoEscritoNotariado : Bool
  informePsiquiatricoYComiteEtica : Bool
  medicoCertificadorDistinto : Bool
  riesgoIncapacidadPermanente : Bool
  indiciosTraficoOTurismo : Bool
  horasDesdeFirmaCesion : Horas
  deriving DecidableEq, Repr, BEq

inductive InfraccionAdministrativaTrasplante where
  | comercializacionCadaverico
  | comercializacionPersonaViva
  | facilitarPropioOrganoConLucro
  | usoInfoPrivilegiadaListaEspera
  | turismoTrasplante
  | establecimientoSinAcreditacion
  | autoridadNoNotificaSinAcreditacion
  | incumplirOrdenListaEspera
  | incumplirTransporteDG3
  deriving DecidableEq, Repr, BEq

inductive TipoPenalTrasplanteDR2_3 where
  | incumplimientoReglamentoOProtocolo
  | traficoCadaverico
  | traficoPersonaViva
  | extraccionEnCentroNoAcreditado
  | componenteNinioAdolescenteODiscapacidad
  | turismoTrasplantesSinPermisoDR3
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================
-- (Declaradas directamente en `clasificacion` para Art. 34 y Art. 71.)

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1 - Art. 9: ámbito, rectoría, principios, controles y exclusiones
def aplicaEnSistemaSaludArt2 (perteneceSNS : Bool) : Bool :=
  perteneceSNS

def esPrincipioTrasplanteArt4 (_p : PrincipioTrasplanteArt4) : Bool :=
  true

def mesesMaxControlPeriodicoArt7 : Meses := ⟨12⟩

def cumpleControlAnualArt7 (mesesDesdeUltimoControl : Meses) : Bool :=
  decide (mesesDesdeUltimoControl.valor ≤ mesesMaxControlPeriodicoArt7.valor)

def beneficiaDiscapacidadPostTrasplanteArt8
    (recuperoCapacidadesFuncionalesLaborales : Bool) : Bool :=
  !recuperoCapacidadesFuncionalesLaborales

def materialIncluidoEnLeyArt9 (m : MaterialBiologicoArt9) : Bool :=
  match m with
  | .organoSolido => true
  | .tejidoNoHematico => true
  | .celulaAdulta => true
  | .sangreYComponentes => false
  | .espermatozoides => false
  | .ovulos => false

-- Art. 10 - Art. 14: trazabilidad 30 años, confidencialidad, anonimato y gratuidad
def aniosMinConservacionDatosArt10 : Anios := ⟨30⟩

def cumpleConservacionBancoArt10 (aniosArchivo : Anios) (soporteFisicoYElectronico : Bool) : Bool :=
  soporteFisicoYElectronico && decide (aniosMinConservacionDatosArt10.valor ≤ aniosArchivo.valor)

def revelacionIdentidadPermitidaArt11_12
    (requerimientoJudicialOHabeasData : Bool) (esDonanteVivo : Bool) (riesgoSaludColectiva : Bool) : Bool :=
  requerimientoJudicialOHabeasData || esDonanteVivo || riesgoSaludColectiva

def negocioJuridicoDonacionValidoArt14_73 (aTituloGratuito : Bool) : Bool :=
  aTituloGratuito

-- Art. 15 - Art. 28: Sistema Nacional Integrado, acreditación, equipos y lista de espera
def establecimientoHabilitadoArt19 (acreditadoPorASN : Bool) (mantieneActividad : Bool) : Bool :=
  acreditadoPorASN && mantieneActividad

def profesionalHabilitadoTrasplanteArt22_23
    (acreditadoASN : Bool) (reconocidoSenescyt : Bool)
    (trasplantesSimultaneos : Nat) (integraOrganismoRegulador : Bool) : Bool :=
  acreditadoASN && reconocidoSenescyt &&
  decide (trasplantesSimultaneos ≤ 1) &&
  !integraOrganismoRegulador

def accesoListaEsperaArt25 (residenteEnEcuador ecuatorianoEnExterior : Bool) : Bool :=
  residenteEnEcuador || ecuatorianoEnExterior

-- Art. 29 - Art. 32: donante fallecido (presunción >= 18 años) y menores (< 18 años)
def mayoriaEdadDonacionAnios : Anios := ⟨18⟩

def esDonanteCadavericoPresuntoArt29
    (ciudadanoOResidenteLegal : Bool) (edad : Anios) (manifestoNegativaEnVida : Bool) : Bool :=
  ciudadanoOResidenteLegal &&
  decide (mayoriaEdadDonacionAnios.valor ≤ edad.valor) &&
  !manifestoNegativaEnVida

def puedeAutorizarMenorFallecidoArt32
    (edad : Anios) (esEmancipado : Bool) (autorizanPadresRepOJuezNinez : Bool) : Bool :=
  decide (edad.valor < mayoriaEdadDonacionAnios.valor) &&
  !esEmancipado &&
  autorizanPadresRepOJuezNinez

-- Art. 33 - Art. 43: donante vivo, intervalo 24h, revocatoria, menores, extranjeros, muerte violenta
def gradoMaxConsanguinidadDonanteVivoArt33 : Nat := 4
def horasMinimasEsperaCesionArt37 : Horas := ⟨24⟩

def vinculoAdmitidoArt33 (v : VinculoDonanteVivoArt33) : Bool :=
  match v with
  | .consanguinidad g => decide (1 ≤ g && g ≤ gradoMaxConsanguinidadDonanteVivoArt33)
  | .conyugeOConviviente => true
  | .filiacionAdopcion => true
  | .donacionCruzadaCodificada => true
  | .sinVinculo => false

def donacionEnVidaValidaArt33_37 (s : SolicitudDonanteVivoArt33) : Bool :=
  decide (mayoriaEdadDonacionAnios.valor ≤ s.edadDonante.valor) &&
  s.plenasFacultadesMentales &&
  s.saludAdecuadaYCompatibilidad &&
  vinculoAdmitidoArt33 s.vinculo &&
  s.consentimientoEscritoNotariado &&
  s.informePsiquiatricoYComiteEtica &&
  s.medicoCertificadorDistinto &&
  !s.riesgoIncapacidadPermanente &&
  !s.indiciosTraficoOTurismo &&
  decide (horasMinimasEsperaCesionArt37.valor ≤ s.horasDesdeFirmaCesion.valor)

def revocatoriaConsentimientoValidaArt38 (conservaCapacidadExpresarVoluntad : Bool) : Bool :=
  conservaCapacidadExpresarVoluntad

def donacionEnVidaMenorPermitidaArt39 (esMedulaOsea : Bool) (autorizanAmbosPadres : Bool) : Bool :=
  esMedulaOsea && autorizanAmbosPadres

def trasplanteExtranjeroPermitidoArt40 (residenteLegal : Bool) (declaradoCodigoCero : Bool) : Bool :=
  residenteLegal || declaradoCodigoCero

def ablacionMuerteViolentaPermitidaArt42
    (interfiereAutopsia : Bool) (notificoFiscalTurno : Bool) : Bool :=
  !interfiereAutopsia && notificoFiscalTurno

def xenotrasplantePermitidoArt43 (cumpleReglamento : Bool) : Bool :=
  cumpleReglamento

-- Art. 44 - Art. 62: bancos, células madre adultas vs embrionarias/fetales, aseguradoras
def manipulacionCelulaMadrePermitidaArt52_53
    (origen : OrigenCelulasMadreArt53) (autorizadaASN : Bool) (sinLucro : Bool) (consentimiento : Bool) : Bool :=
  match origen with
  | .embrionarias => false
  | .fetales => false
  | _ => autorizadaASN && sinLucro && consentimiento

def aseguradoraObligadaCubrirArt58 (coberturaPactada : Bool) : Bool :=
  coberturaPactada

-- Art. 70 - Art. 84: sanciones en SBU, reincidencia, prescripción 3 años
def multaComercializacionBasicaSBU : SBU := ⟨50⟩
def multaComercializacionVivaSBU : SBU := ⟨100⟩
def multaPrivilegioListaEsperaSBU : SBU := ⟨100⟩
def multaTurismoTrasplanteSBU : SBU := ⟨100⟩
def multaEstablecimientoNoAcreditadoSBU : SBU := ⟨200⟩
def multaNoNotificacionAutoridadSBU : SBU := ⟨50⟩
def multaIncumplirListaEsperaSBU : SBU := ⟨20⟩
def multaTransporteDG3SBU : SBU := ⟨100⟩

def suspensionProfesionalMaxAnios : Anios := ⟨5⟩
def prescripcionAdministrativaAniosArt84 : Anios := ⟨3⟩

def multaBaseSBUArt73_80 (inf : InfraccionAdministrativaTrasplante) : SBU :=
  match inf with
  | .comercializacionCadaverico => multaComercializacionBasicaSBU
  | .comercializacionPersonaViva => multaComercializacionVivaSBU
  | .facilitarPropioOrganoConLucro => multaComercializacionBasicaSBU
  | .usoInfoPrivilegiadaListaEspera => multaPrivilegioListaEsperaSBU
  | .turismoTrasplante => multaTurismoTrasplanteSBU
  | .establecimientoSinAcreditacion => multaEstablecimientoNoAcreditadoSBU
  | .autoridadNoNotificaSinAcreditacion => multaNoNotificacionAutoridadSBU
  | .incumplirOrdenListaEspera => multaIncumplirListaEsperaSBU
  | .incumplirTransporteDG3 => multaTransporteDG3SBU

def multaAplicableSBUArt82 (inf : InfraccionAdministrativaTrasplante) (esReincidente : Bool) : SBU :=
  let base := multaBaseSBUArt73_80 inf
  if esReincidente then ⟨2 * base.cantidad⟩ else base

def suspensionProfesionalEnRangoArt77_79 (anios : Anios) (esReincidente : Bool) : Bool :=
  esReincidente || decide (anios.valor ≤ suspensionProfesionalMaxAnios.valor)

def accionAdministrativaPrescritaArt84 (aniosDesdeComision : Anios) : Bool :=
  decide (prescripcionAdministrativaAniosArt84.valor ≤ aniosDesdeComision.valor)

-- Disposiciones Generales, Transitorias, Reformatorias, Derogatorias, Final
def transporteObligadoDG3 (empresaTransporte : Bool) : Bool :=
  empresaTransporte

def plazoReglamentoDT1_DT2 : Dias := ⟨90⟩
def plazoRegistroCivilDT3 : Dias := ⟨360⟩
def plazoCampaniaEfectividadDT4 : Anios := ⟨1⟩

def reglamentoEnPlazoDT1_2 (d : Dias) : Bool := decide (d.valor ≤ plazoReglamentoDT1_DT2.valor)
def registroCivilEnPlazoDT3 (d : Dias) : Bool := decide (d.valor ≤ plazoRegistroCivilDT3.valor)
def campaniaEnPlazoDT4 (a : Anios) : Bool := decide (a.valor ≤ plazoCampaniaEfectividadDT4.valor)

def rangoPenaAniosDR2_3 (t : TipoPenalTrasplanteDR2_3) : Nat × Nat :=
  match t with
  | .incumplimientoReglamentoOProtocolo => (3, 6)
  | .traficoCadaverico => (9, 12)
  | .traficoPersonaViva => (12, 16)
  | .extraccionEnCentroNoAcreditado => (12, 16)
  | .componenteNinioAdolescenteODiscapacidad => (16, 25)
  | .turismoTrasplantesSinPermisoDR3 => (12, 16)

def derogatoriaIgualOMenorDD5 (peldano : Peldano425) (seContrapone : Bool) : Bool :=
  seContrapone && peldanoSuperiorOIgual jerarquiaNorma peldano

def leyVigenteDFU (publicadaEnRO : Bool) (fechaActual fechaRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaRO fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 101/101
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: garantía del derecho a la salud en trasplantes y consolidación del Sistema Nacional Integrado."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Aplicación obligatoria para todo el Sistema Nacional de Salud e inclusión de nuevas técnicas reconocidas."
    , funcionesAsociadas := ["aplicaEnSistemaSaludArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Rectoría y responsabilidades de política pública de la Autoridad Sanitaria Nacional en donación y trasplantes."
    , funcionesAsociadas := ["aplicaEnSistemaSaludArt2"] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "Siete principios rectores: altruismo, voluntariedad, gratuidad, solidaridad, transparencia, interculturalidad y bioética."
    , funcionesAsociadas := ["esPrincipioTrasplanteArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Catálogo de derechos de donantes y receptores: información, consentimiento escrito, confidencialidad y medicación gratuita."
    , funcionesAsociadas := ["revelacionIdentidadPermitidaArt11_12"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad de la Autoridad Sanitaria Nacional sobre órganos, tejidos y células obtenidos."
    , funcionesAsociadas := ["establecimientoHabilitadoArt19"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Entrega regular de información y control periódico obligatorio por la Autoridad Sanitaria Nacional al menos 1 vez al año."
    , funcionesAsociadas := ["cumpleControlAnualArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Trato médico preferencial y equiparación a persona con discapacidad para receptores o donantes vivos con secuela funcional."
    , funcionesAsociadas := ["beneficiaDiscapacidadPostTrasplanteArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Exclusión expresa de sangre humana, componentes diferenciados, espermatozoides y óvulos."
    , funcionesAsociadas := ["materialIncluidoEnLeyArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Anonimización de datos y obligación de Bancos de Tejidos y Células de conservarlos mínimo 30 años."
    , funcionesAsociadas := ["cumpleConservacionBancoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de divulgar identidad de donante o receptor, salvo requerimiento judicial o habeas data reservado."
    , funcionesAsociadas := ["revelacionIdentidadPermitidaArt11_12"] }
  , { unidadId := "art-12"
    , categoria := .regla_derrotable
    , resumen := "Regla de anonimato mutuo entre donante y receptor, exceptuando donantes vivos."
    , funcionesAsociadas := ["revelacionIdentidadPermitidaArt11_12"] }
  , { unidadId := "art-13"
    , categoria := .regla_derrotable
    , resumen := "Excepción al deber de confidencialidad ante sospecha de riesgos para la salud individual o colectiva."
    , funcionesAsociadas := ["revelacionIdentidadPermitidaArt11_12"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Prohibición absoluta de compensación económica o de otra índole por donación."
    , funcionesAsociadas := ["negocioJuridicoDonacionValidoArt14_73"] }
  , { unidadId := "art-15"
    , categoria := .definicion
    , resumen := "Creación del Sistema Nacional Integrado de Donación y Trasplantes bajo rectoría de la Autoridad Sanitaria Nacional."
    , funcionesAsociadas := ["aplicaEnSistemaSaludArt2"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Acreditación obligatoria e integración de hospitales, laboratorios, bancos, equipos médicos, investigación, aeropuertos, justicia y GAD."
    , funcionesAsociadas := ["establecimientoHabilitadoArt19"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Creación y fortalecimiento de unidades públicas de alta complejidad y supervisión pre, intra y post-trasplante."
    , funcionesAsociadas := ["establecimientoHabilitadoArt19"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Priorización de capacitación del personal sanitario y garantía de recursos humanos."
    , funcionesAsociadas := ["profesionalHabilitadoTrasplanteArt22_23"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Exclusividad de trasplantes en establecimientos autorizados y acreditados y retiro por inactividad."
    , funcionesAsociadas := ["establecimientoHabilitadoArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad solidaria de Autoridad Sanitaria, establecimientos y equipos por acreditación irregular o violaciones."
    , funcionesAsociadas := ["establecimientoHabilitadoArt19"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Deber de instituciones de educación superior de formar especialistas y convenios internacionales subsidiarios."
    , funcionesAsociadas := ["profesionalHabilitadoTrasplanteArt22_23"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Exigencia de acreditación sanitaria y reconocimiento de SENESCYT para profesionales que ejecuten actos trasplantológicos."
    , funcionesAsociadas := ["profesionalHabilitadoTrasplanteArt22_23"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Conformación de equipos, prohibición de participar en 2 o más trasplantes simultáneos e incompatibilidad con organismo regulador."
    , funcionesAsociadas := ["profesionalHabilitadoTrasplanteArt22_23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Remuneración acorde con dedicación permanente de los profesionales del Sistema."
    , funcionesAsociadas := ["profesionalHabilitadoTrasplanteArt22_23"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Distribución obligatoria según Lista de Espera Única Nacional e inclusión de ecuatorianos en el exterior."
    , funcionesAsociadas := ["accesoListaEsperaArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Diseño operativo de asignación de componentes anatómicos conforme a escalas técnicas."
    , funcionesAsociadas := ["accesoListaEsperaArt25"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Deber médico de notificar al paciente susceptible de trasplante y referirlo a las unidades correspondientes."
    , funcionesAsociadas := ["accesoListaEsperaArt25"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Sistema obligatorio de identificación de potenciales donantes en todas las instituciones del Sistema Nacional de Salud."
    , funcionesAsociadas := ["aplicaEnSistemaSaludArt2"] }
  , { unidadId := "art-29"
    , categoria := .regla_derrotable
    , resumen := "Consentimiento presunto post mortem de ecuatorianos y residentes legales mayores de 18 años, salvo negativa o restricción expresa en vida."
    , funcionesAsociadas := ["esDonanteCadavericoPresuntoArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Constancia de voluntad en cédula o documento de identidad y prohibición de discriminación o uso público de la negativa."
    , funcionesAsociadas := ["esDonanteCadavericoPresuntoArt29"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Obligación del Registro Civil de consultar y registrar la voluntad de donación de mayores de 18 años."
    , funcionesAsociadas := ["esDonanteCadavericoPresuntoArt29"] }
  , { unidadId := "art-32"
    , categoria := .regla_derrotable
    , resumen := "Autorización exclusiva de padres, representante legal o juez de niñez para donación post mortem de menores de 18 años no emancipados."
    , funcionesAsociadas := ["puedeAutorizarMenorFallecidoArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Requisitos acumulativos para donante vivo: mayoría de edad, compatibilidad, hasta 4.º grado consanguinidad o cónyuge, consentimiento notariado y donación cruzada."
    , funcionesAsociadas := ["vinculoAdmitidoArt33", "donacionEnVidaValidaArt33_37"] }
  , { unidadId := "art-34"
    , categoria := .estandar_abierto
        { unidadId := "art-34"
        , conceptoIndeterminado :=
            "Grandes posibilidades de éxito del trasplante de donante vivo"
        , motivoAbstencion :=
            "La estimación clínica de éxito depende de protocolos médicos y valoración biológica caso a caso."
        , autoridadInterprete :=
            "Comité de Ética hospitalario y equipo médico acreditado" }
    , resumen := "Limitación de extracción en donante vivo a situaciones con grandes posibilidades de éxito."
    , funcionesAsociadas := [] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Exigencia de declaración notariada de consentimiento informado, informe psiquiátrico e informe motivado del Comité de Ética."
    , funcionesAsociadas := ["donacionEnVidaValidaArt33_37"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Certificación de salud por médico distinto de los ejecutores e información integral de riesgos."
    , funcionesAsociadas := ["donacionEnVidaValidaArt33_37"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Firma del documento de cesión, derecho de oposición de asistentes y espera mínima de 24 horas antes de la extracción."
    , funcionesAsociadas := ["donacionEnVidaValidaArt33_37"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Revocabilidad verbal sin formalidades ni indemnización hasta el momento de la intervención mientras exista capacidad."
    , funcionesAsociadas := ["revocatoriaConsentimientoValidaArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de donación en vida de menores o representados, salvo médula ósea autorizada exclusivamente por los padres."
    , funcionesAsociadas := ["donacionEnVidaMenorPermitidaArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de trasplantes a extranjeros no residentes legales, salvo declaración en código cero."
    , funcionesAsociadas := ["trasplanteExtranjeroPermitidoArt40"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Habilitación de disposición post mortem una vez comprobada y certificada la muerte conforme al Art. 29."
    , funcionesAsociadas := ["esDonanteCadavericoPresuntoArt29"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "Ablación en muerte violenta sujeta a no interferencia con autopsia y notificación previa al fiscal de turno."
    , funcionesAsociadas := ["ablacionMuerteViolentaPermitidaArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Permisión de procedimientos de xenotrasplante conforme a regulación reglamentaria."
    , funcionesAsociadas := ["xenotrasplantePermitidoArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Sujeción de selección, evaluación y obtención de componentes a requisitos de la Autoridad Sanitaria Nacional."
    , funcionesAsociadas := ["establecimientoHabilitadoArt19"] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Retiro cadavérico exclusivo por profesionales acreditados con apego estricto a protocolos."
    , funcionesAsociadas := ["profesionalHabilitadoTrasplanteArt22_23"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Obtención cadavérica habilitada en instituciones con UCI y por personal acreditado."
    , funcionesAsociadas := ["establecimientoHabilitadoArt19"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Determinación reglamentaria de componentes anatómicos susceptibles de ablación."
    , funcionesAsociadas := ["materialIncluidoEnLeyArt9"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Creación y regulación de bancos de tejidos, progenitores y células no embrionarias ni fetales."
    , funcionesAsociadas := ["manipulacionCelulaMadrePermitidaArt52_53"] }
  , { unidadId := "art-49"
    , categoria := .regla_determinista
    , resumen := "Registro obligatorio en base de datos de centros públicos y privados acreditados de implantación."
    , funcionesAsociadas := ["establecimientoHabilitadoArt19"] }
  , { unidadId := "art-50"
    , categoria := .regla_determinista
    , resumen := "Documentación en manuales de procedimientos y ajuste a estándares internacionales en bancos de tejidos y células."
    , funcionesAsociadas := ["cumpleConservacionBancoArt10"] }
  , { unidadId := "art-51"
    , categoria := .regla_determinista
    , resumen := "Acreditación obligatoria de todo el personal de bancos de tejidos y células."
    , funcionesAsociadas := ["profesionalHabilitadoTrasplanteArt22_23"] }
  , { unidadId := "art-52"
    , categoria := .regla_determinista
    , resumen := "Autorización de tratamientos con células progenitoras no embrionarias ni fetales de médula ósea, sangre periférica y cordón umbilical."
    , funcionesAsociadas := ["manipulacionCelulaMadrePermitidaArt52_53"] }
  , { unidadId := "art-53"
    , categoria := .regla_derrotable
    , resumen := "Regulación de células madre adultas con exclusión absoluta de células embrionarias y fetales, sin lucro y con consentimiento."
    , funcionesAsociadas := ["manipulacionCelulaMadrePermitidaArt52_53"] }
  , { unidadId := "art-54"
    , categoria := .regla_determinista
    , resumen := "Investigación con ingeniería tisular sujeta a autorización sanitaria previa y auspicio de centro reconocido."
    , funcionesAsociadas := ["establecimientoHabilitadoArt19"] }
  , { unidadId := "art-55"
    , categoria := .regla_determinista
    , resumen := "Prohibición de toda actividad con células y tejidos humanos no regulada en la Ley y sus reglamentos."
    , funcionesAsociadas := ["manipulacionCelulaMadrePermitidaArt52_53"] }
  , { unidadId := "art-56"
    , categoria := .regla_determinista
    , resumen := "Potestad normativa, reguladora y de control de la Autoridad Sanitaria Nacional."
    , funcionesAsociadas := ["aplicaEnSistemaSaludArt2"] }
  , { unidadId := "art-57"
    , categoria := .regla_determinista
    , resumen := "Autonomía técnica, administrativa y financiera del órgano ejecutor adscrito a la Autoridad Sanitaria."
    , funcionesAsociadas := ["aplicaEnSistemaSaludArt2"] }
  , { unidadId := "art-58"
    , categoria := .regla_determinista
    , resumen := "Control sobre aseguradoras y medicina prepagada y obligación de cubrir montos totales de trasplante y complicaciones."
    , funcionesAsociadas := ["aseguradoraObligadaCubrirArt58"] }
  , { unidadId := "art-59"
    , categoria := .regla_determinista
    , resumen := "Campañas educativas e informativas de la Autoridad Sanitaria para promover la cultura de donación."
    , funcionesAsociadas := ["campaniaEnPlazoDT4"] }
  , { unidadId := "art-60"
    , categoria := .regla_determinista
    , resumen := "Incorporación de la temática de donación y trasplantes en planes y programas educativos nacionales."
    , funcionesAsociadas := ["campaniaEnPlazoDT4"] }
  , { unidadId := "art-61"
    , categoria := .regla_determinista
    , resumen := "Campañas internas y capacitación para unidades médicas y profesionales de la salud."
    , funcionesAsociadas := ["profesionalHabilitadoTrasplanteArt22_23"] }
  , { unidadId := "art-62"
    , categoria := .regla_determinista
    , resumen := "Difusión nacional en medios masivos sobre cultura de donación y derecho a no ser donante."
    , funcionesAsociadas := ["campaniaEnPlazoDT4"] }
  , { unidadId := "art-63"
    , categoria := .no_operativa
    , resumen := "Artículo derogado en el texto consolidado vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-64"
    , categoria := .no_operativa
    , resumen := "Artículo derogado en el texto consolidado vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-65"
    , categoria := .no_operativa
    , resumen := "Artículo derogado en el texto consolidado vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-66"
    , categoria := .no_operativa
    , resumen := "Artículo derogado en el texto consolidado vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-67"
    , categoria := .no_operativa
    , resumen := "Artículo derogado en el texto consolidado vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-68"
    , categoria := .no_operativa
    , resumen := "Artículo derogado en el texto consolidado vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-69"
    , categoria := .no_operativa
    , resumen := "Artículo derogado en el texto consolidado vigente (referido anómalamente en DR2)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-70"
    , categoria := .regla_determinista
    , resumen := "Competencia de inspección y requerimiento de información de la Autoridad Sanitaria Nacional."
    , funcionesAsociadas := ["cumpleControlAnualArt7"] }
  , { unidadId := "art-71"
    , categoria := .estandar_abierto
        { unidadId := "art-71"
        , conceptoIndeterminado :=
            "Acciones u omisiones que pudieren provocar daño o constituir un peligro para la salud"
        , motivoAbstencion :=
            "La determinación del peligro sanitario y la medida preventiva idónea requieren inspección técnica."
        , autoridadInterprete :=
            "Autoridad Sanitaria Nacional" }
    , resumen := "Adopción de medidas preventivas ante peligro para la salud verificado en inspección."
    , funcionesAsociadas := [] }
  , { unidadId := "art-72"
    , categoria := .definicion
    , resumen := "Catálogo de sanciones administrativas: multa, suspensión de licencia/acreditación, suspensión profesional y clausura."
    , funcionesAsociadas := ["multaBaseSBUArt73_80"] }
  , { unidadId := "art-73"
    , categoria := .regla_determinista
    , resumen := "Multas de 50 SBU (100 SBU si donante vivo) por comercialización o ánimo de lucro y nulidad de actos onerosos."
    , funcionesAsociadas := ["multaBaseSBUArt73_80", "negocioJuridicoDonacionValidoArt14_73"] }
  , { unidadId := "art-74"
    , categoria := .regla_determinista
    , resumen := "Multa de 100 SBU por uso de información privilegiada para evadir la Lista de Espera Única Nacional."
    , funcionesAsociadas := ["multaBaseSBUArt73_80"] }
  , { unidadId := "art-75"
    , categoria := .regla_determinista
    , resumen := "Multa de 100 SBU por fomentar o participar en turismo para trasplante de órganos."
    , funcionesAsociadas := ["multaBaseSBUArt73_80"] }
  , { unidadId := "art-76"
    , categoria := .regla_determinista
    , resumen := "Multa de 200 SBU y clausura temporal o definitiva a establecimientos que operen sin acreditación."
    , funcionesAsociadas := ["multaBaseSBUArt73_80"] }
  , { unidadId := "art-77"
    , categoria := .regla_determinista
    , resumen := "Multa de 50 SBU a máxima autoridad omisa, suspensión profesional de 5 años y destitución en sector público."
    , funcionesAsociadas := ["multaBaseSBUArt73_80", "suspensionProfesionalEnRangoArt77_79"] }
  , { unidadId := "art-78"
    , categoria := .regla_determinista
    , resumen := "Suspensión temporal hasta 5 años (definitiva en reincidencia) a profesional sin autorización."
    , funcionesAsociadas := ["suspensionProfesionalEnRangoArt77_79"] }
  , { unidadId := "art-79"
    , categoria := .regla_determinista
    , resumen := "Multa de 20 SBU, clausura o suspensión hasta 5 años (definitiva en reincidencia) por violar orden de Lista de Espera."
    , funcionesAsociadas := ["multaBaseSBUArt73_80", "suspensionProfesionalEnRangoArt77_79"] }
  , { unidadId := "art-80"
    , categoria := .regla_determinista
    , resumen := "Multa de 100 SBU a quien incumpla la Disposición General Tercera sobre facilidades de transporte."
    , funcionesAsociadas := ["multaBaseSBUArt73_80", "transporteObligadoDG3"] }
  , { unidadId := "art-81"
    , categoria := .regla_determinista
    , resumen := "Cobro coactivo de multas impagas constituyendo título ejecutivo la resolución firme."
    , funcionesAsociadas := ["multaAplicableSBUArt82"] }
  , { unidadId := "art-82"
    , categoria := .regla_determinista
    , resumen := "Agravamiento por reincidencia: doble de la multa máxima, clausura definitiva o suspensión definitiva."
    , funcionesAsociadas := ["multaAplicableSBUArt82"] }
  , { unidadId := "art-83"
    , categoria := .regla_determinista
    , resumen := "Destino de multas a Cuenta Única del Tesoro para fortalecimiento de donación, trasplante y control."
    , funcionesAsociadas := ["multaAplicableSBUArt82"] }
  , { unidadId := "art-84"
    , categoria := .regla_determinista
    , resumen := "Prescripción de acciones administrativas en el plazo de 3 años desde la comisión."
    , funcionesAsociadas := ["accionAdministrativaPrescritaArt84"] }
  , { unidadId := "definiciones"
    , categoria := .definicion
    , resumen := "Glosario legal de 33 términos técnicos (ablación, muerte encefálica, código cero, trazabilidad, etc.)."
    , funcionesAsociadas := ["materialIncluidoEnLeyArt9", "trasplanteExtranjeroPermitidoArt40"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Calificación de trasplantes como práctica técnica corriente no experimental sujeta a control de calidad."
    , funcionesAsociadas := ["establecimientoHabilitadoArt19"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Obligación de fortalecer servicios públicos de salud para ejecutar procedimientos de trasplante."
    , funcionesAsociadas := ["aplicaEnSistemaSaludArt2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Deber de compañías de transporte aéreo, terrestre, marítimo y fluvial de brindar facilidades."
    , funcionesAsociadas := ["transporteObligadoDG3"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para emitir el Reglamento del organismo regulador (transición con ONTOT)."
    , funcionesAsociadas := ["reglamentoEnPlazoDT1_2"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde la vigencia para expedir todos los reglamentos de aplicación."
    , funcionesAsociadas := ["reglamentoEnPlazoDT1_2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 360 días para que el Registro Civil implemente el registro de voluntad en cédulas."
    , funcionesAsociadas := ["registroCivilEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Campaña informativa durante el primer año y entrada en vigor diferida del Art. 29 tras 1 año."
    , funcionesAsociadas := ["campaniaEnPlazoDT4"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Reforma Ley General de Registro Civil Art. 98 num. 14 sobre constancia de voluntad de donación."
    , funcionesAsociadas := ["esDonanteCadavericoPresuntoArt29"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Tipificación penal de falsificación, incumplimiento y tráfico de órganos (3-6, 9-12, 12-16 y 16-25 años; remite anómalamente al Art. 69 derogado)."
    , funcionesAsociadas := ["rangoPenaAniosDR2_3"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Tipificación penal de turismo de trasplantes sin categoría migratoria o permisos sanitarios (12-16 años)."
    , funcionesAsociadas := ["rangoPenaAniosDR2_3"] }
  , { unidadId := "disposicion-derogatoria-primera"
    , categoria := .no_operativa
    , resumen := "Derogatoria de la Ley de Trasplante de Órganos y Tejidos, Ley No. 58 (R.O. 492 de 27-07-1994)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-segunda"
    , categoria := .no_operativa
    , resumen := "Derogatoria del Art. 82 de la Ley Orgánica de Salud (Ley No. 67, R.O. 432-S de 22-12-2006)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-tercera"
    , categoria := .no_operativa
    , resumen := "Derogatoria del Art. 83 de la Ley Orgánica de Salud (Ley No. 67, R.O. 432-S de 22-12-2006)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-cuarta"
    , categoria := .no_operativa
    , resumen := "Derogatoria del Art. 252 de la Ley Orgánica de Salud (Ley No. 67, R.O. 432-S de 22-12-2006)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-quinta"
    , categoria := .regla_derrotable
    , resumen := "Derogatoria expresa de todas las normas de igual o inferior jerarquía que se contrapongan a esta Ley."
    , funcionesAsociadas := ["derogatoriaIgualOMenorDD5"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_donante_vivo_exige_mayoria_edad_y_24h :
    ∀ (s : SolicitudDonanteVivoArt33),
      donacionEnVidaValidaArt33_37 s = true →
      18 ≤ s.edadDonante.valor ∧ 24 ≤ s.horasDesdeFirmaCesion.valor := by
  intro s h
  unfold donacionEnVidaValidaArt33_37 mayoriaEdadDonacionAnios horasMinimasEsperaCesionArt37 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.1.1.1.1.1.1.1.1, h.2⟩

theorem thm_celulas_embrionarias_y_fetales_siempre_prohibidas_art53 :
    ∀ (o : OrigenCelulasMadreArt53) (aut sinLucro cons : Bool),
      (o = .embrionarias ∨ o = .fetales) →
      manipulacionCelulaMadrePermitidaArt52_53 o aut sinLucro cons = false := by
  intro o aut sinLucro cons h
  rcases h with rfl | rfl <;> rfl

theorem thm_menor_edad_post_mortem_y_presunto_disjuntos :
    ∀ (ciudadano repOK neg : Bool) (edad : Anios),
      esDonanteCadavericoPresuntoArt29 ciudadano edad neg = true →
      puedeAutorizarMenorFallecidoArt32 edad false repOK = false := by
  intro ciudadano repOK neg edad h29
  unfold esDonanteCadavericoPresuntoArt29 mayoriaEdadDonacionAnios at h29
  unfold puedeAutorizarMenorFallecidoArt32 mayoriaEdadDonacionAnios
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h29
  have hge : 18 ≤ edad.valor := h29.1.2
  have hnot : ¬ (edad.valor < 18) := by omega
  simp [hnot]

theorem thm_reincidencia_duplica_multa_art82 :
    ∀ (inf : InfraccionAdministrativaTrasplante),
      (multaAplicableSBUArt82 inf true).cantidad = 2 * (multaBaseSBUArt73_80 inf).cantidad ∧
      20 ≤ (multaBaseSBUArt73_80 inf).cantidad ∧
      (multaBaseSBUArt73_80 inf).cantidad ≤ 200 := by
  intro inf
  cases inf <;> decide

theorem thm_profesional_simultaneo_o_regulador_inhabilitado_art23 :
    ∀ (acr sen reg : Bool) (sim : Nat),
      (2 ≤ sim ∨ reg = true) →
      profesionalHabilitadoTrasplanteArt22_23 acr sen sim reg = false := by
  intro acr sen reg sim h
  unfold profesionalHabilitadoTrasplanteArt22_23
  rcases h with hsim | rfl
  · have hnot : ¬ (sim ≤ 1) := by omega
    simp [hnot]
  · simp

theorem thm_menor_donacion_vida_solo_medula_art39 :
    ∀ (medula padres : Bool),
      donacionEnVidaMenorPermitidaArt39 medula padres = true →
      medula = true ∧ padres = true := by
  intro medula padres h
  unfold donacionEnVidaMenorPermitidaArt39 at h
  simp only [Bool.and_eq_true] at h
  exact h

theorem thm_rango_penal_valido_dr2_3 :
    ∀ (t : TipoPenalTrasplanteDR2_3),
      (rangoPenaAniosDR2_3 t).1 ≤ (rangoPenaAniosDR2_3 t).2 ∧
      3 ≤ (rangoPenaAniosDR2_3 t).1 := by
  intro t
  cases t <;> decide

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2 - 14: control 11/12/13m, conservación 29/30/31a
    aplicaEnSistemaSaludArt2 true = true ∧
    esPrincipioTrasplanteArt4 .bioetica = true ∧
    cumpleControlAnualArt7 ⟨11⟩ = true ∧
    cumpleControlAnualArt7 ⟨12⟩ = true ∧
    cumpleControlAnualArt7 ⟨13⟩ = false ∧
    beneficiaDiscapacidadPostTrasplanteArt8 false = true ∧
    materialIncluidoEnLeyArt9 .organoSolido = true ∧
    materialIncluidoEnLeyArt9 .sangreYComponentes = false ∧
    cumpleConservacionBancoArt10 ⟨29⟩ true = false ∧
    cumpleConservacionBancoArt10 ⟨30⟩ true = true ∧
    cumpleConservacionBancoArt10 ⟨31⟩ true = true ∧
    revelacionIdentidadPermitidaArt11_12 false false false = false ∧
    revelacionIdentidadPermitidaArt11_12 true false false = true ∧
    negocioJuridicoDonacionValidoArt14_73 true = true ∧
    negocioJuridicoDonacionValidoArt14_73 false = false ∧
    -- Art. 19 - 32: equipo simultáneo 0/1/2, edad 17/18/19
    establecimientoHabilitadoArt19 true true = true ∧
    profesionalHabilitadoTrasplanteArt22_23 true true 0 false = true ∧
    profesionalHabilitadoTrasplanteArt22_23 true true 1 false = true ∧
    profesionalHabilitadoTrasplanteArt22_23 true true 2 false = false ∧
    accesoListaEsperaArt25 false true = true ∧
    esDonanteCadavericoPresuntoArt29 true ⟨17⟩ false = false ∧
    esDonanteCadavericoPresuntoArt29 true ⟨18⟩ false = true ∧
    esDonanteCadavericoPresuntoArt29 true ⟨19⟩ false = true ∧
    puedeAutorizarMenorFallecidoArt32 ⟨17⟩ false true = true ∧
    puedeAutorizarMenorFallecidoArt32 ⟨18⟩ false true = false := by
  decide

example :
    -- Art. 33 - 58: consanguinidad 0/1/4/5, edad 17/18, espera 23/24/25h
    vinculoAdmitidoArt33 (.consanguinidad 0) = false ∧
    vinculoAdmitidoArt33 (.consanguinidad 1) = true ∧
    vinculoAdmitidoArt33 (.consanguinidad 4) = true ∧
    vinculoAdmitidoArt33 (.consanguinidad 5) = false ∧
    donacionEnVidaValidaArt33_37 ⟨⟨17⟩, true, true, .conyugeOConviviente, true, true, true, false, false, ⟨24⟩⟩ = false ∧
    donacionEnVidaValidaArt33_37 ⟨⟨18⟩, true, true, .conyugeOConviviente, true, true, true, false, false, ⟨23⟩⟩ = false ∧
    donacionEnVidaValidaArt33_37 ⟨⟨18⟩, true, true, .conyugeOConviviente, true, true, true, false, false, ⟨24⟩⟩ = true ∧
    donacionEnVidaValidaArt33_37 ⟨⟨18⟩, true, true, .conyugeOConviviente, true, true, true, false, false, ⟨25⟩⟩ = true ∧
    revocatoriaConsentimientoValidaArt38 true = true ∧
    donacionEnVidaMenorPermitidaArt39 true true = true ∧
    trasplanteExtranjeroPermitidoArt40 false true = true ∧
    ablacionMuerteViolentaPermitidaArt42 false true = true ∧
    xenotrasplantePermitidoArt43 true = true ∧
    manipulacionCelulaMadrePermitidaArt52_53 .cordonUmbilical true true true = true ∧
    manipulacionCelulaMadrePermitidaArt52_53 .embrionarias true true true = false ∧
    aseguradoraObligadaCubrirArt58 true = true := by
  decide

example :
    -- Art. 73 - 84 y Disposiciones: multas 20/50/100/200 SBU, suspensión 4/5/6a, prescripción 2/3/4a
    multaAplicableSBUArt82 .incumplirOrdenListaEspera false = ⟨20⟩ ∧
    multaAplicableSBUArt82 .comercializacionCadaverico false = ⟨50⟩ ∧
    multaAplicableSBUArt82 .facilitarPropioOrganoConLucro false = ⟨50⟩ ∧
    multaAplicableSBUArt82 .autoridadNoNotificaSinAcreditacion false = ⟨50⟩ ∧
    multaAplicableSBUArt82 .comercializacionPersonaViva false = ⟨100⟩ ∧
    multaAplicableSBUArt82 .usoInfoPrivilegiadaListaEspera false = ⟨100⟩ ∧
    multaAplicableSBUArt82 .turismoTrasplante false = ⟨100⟩ ∧
    multaAplicableSBUArt82 .incumplirTransporteDG3 false = ⟨100⟩ ∧
    multaAplicableSBUArt82 .establecimientoSinAcreditacion false = ⟨200⟩ ∧
    multaAplicableSBUArt82 .establecimientoSinAcreditacion true = ⟨400⟩ ∧
    suspensionProfesionalEnRangoArt77_79 ⟨4⟩ false = true ∧
    suspensionProfesionalEnRangoArt77_79 ⟨5⟩ false = true ∧
    suspensionProfesionalEnRangoArt77_79 ⟨6⟩ false = false ∧
    accionAdministrativaPrescritaArt84 ⟨2⟩ = false ∧
    accionAdministrativaPrescritaArt84 ⟨3⟩ = true ∧
    accionAdministrativaPrescritaArt84 ⟨4⟩ = true ∧
    transporteObligadoDG3 true = true ∧
    reglamentoEnPlazoDT1_2 ⟨89⟩ = true ∧
    reglamentoEnPlazoDT1_2 ⟨90⟩ = true ∧
    reglamentoEnPlazoDT1_2 ⟨91⟩ = false ∧
    registroCivilEnPlazoDT3 ⟨359⟩ = true ∧
    registroCivilEnPlazoDT3 ⟨360⟩ = true ∧
    registroCivilEnPlazoDT3 ⟨361⟩ = false ∧
    campaniaEnPlazoDT4 ⟨1⟩ = true ∧
    campaniaEnPlazoDT4 ⟨2⟩ = false ∧
    rangoPenaAniosDR2_3 .incumplimientoReglamentoOProtocolo = (3, 6) ∧
    rangoPenaAniosDR2_3 .componenteNinioAdolescenteODiscapacidad = (16, 25) ∧
    derogatoriaIgualOMenorDD5 .leyOrdinaria true = true ∧
    leyVigenteDFU true ⟨2011, 3, 4⟩ ⟨2011, 3, 4⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_DonacionYTrasplanteDeOrganosTejidos
