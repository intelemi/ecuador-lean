import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_FortalecimientoDeLaCiberseguridad

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para el Fortalecimiento de la Ciberseguridad**
(R.O. No. 290, Quinto Suplemento, 22-05-2026; 26/26 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cubre el 100 % de las 26 unidades oficiales: reformas a Transformación Digital (rectoría,
  definiciones, Catálogo Nacional con revisión cada 2 años, ámbito con exclusión de personas
  naturales, notificación de incidentes en 72 horas, punto de contacto 24/7, hacking ético y
  atipicidad penal en COIP Art. 232, regímenes especiales Art. 20-O, escalas sancionadoras
  Art. 20-S/T/U en SBU y puntos base del volumen de negocio neto Art. 20-V), reformas a LOEI,
  LOC (1 hora diaria no acumulable), LOTTTSV (180 días SAE/INEN), LOTEL (internet satelital),
  LOPDP (5 días notificación), y Disposiciones Generales y Transitorias (6, 12 y 24 meses).
-/

namespace LeyesEc.Fase7B.NivelB.LO_FortalecimientoDeLaCiberseguridad

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (26/26 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-el-fortalecimiento-de-la-ciberseguridad"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 26
  , fechaVigenciaDesde := 20260522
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
-- 2. Tipos de dominio jurídico de ciberseguridad
-- ============================================================================

inductive SujetoCiberseguridadArt20A where
  | entidadSectorPublico (gestionaEsencialOCritica : Bool)
  | prestadorServiciosDigitales (enEsferaControl : Bool)
  | personaJuridicaPrivada (clasificadaCriticaOEsencial : Bool) (incidenciaDirectaEsencial : Bool)
  | personaNatural
  deriving DecidableEq, Repr, BEq

inductive OrganoRegimenEspecialArt20O where
  | asambleaNacional
  | funcionJudicial
  | contraloriaGeneral
  | bancoCentral
  | fiscaliaGeneral
  | consejoNacionalElectoral
  | sujetoOrdinario
  deriving DecidableEq, Repr, BEq

inductive GravedadInfraccionArt20R where
  | leve
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

inductive TipoInfractorArt20S where
  | servidorPublico
  | entidadPrivadaOEmpresaPublica
  deriving DecidableEq, Repr, BEq

structure SolicitudHackingEticoArt20L where
  consentimientoExpresoEscrito : Bool
  finalidadExclusivaMejoraSeguridad : Bool
  inscritoRegistroISO17024 : Bool
  suscribioCodigoEtica : Bool
  mantieneConfidencialidad : Bool
  reportaYNotificaCriticas : Bool
  deriving DecidableEq, Repr, BEq

structure SectorRegulatorio where
  tieneOrganoEspecializado : Bool
  tieneNormativaPreviaRiesgos : Bool
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt6ProporcionalidadSancion : FormalisationBoundary :=
  { unidadId := "art-6"
  , conceptoIndeterminado :=
      "Criterios de graduación y proporcionalidad dentro de los rangos de multas (Arts. 20-X, 20-S, 20-T, 20-U)"
  , motivoAbstencion :=
      "La ponderación de intencionalidad, gravedad del daño, capacidad económica y riesgo sistémico dentro de los topes mínimo/máximo legales es discrecional motivada."
  , autoridadInterprete :=
      "Órgano de control especializado competente o ente rector subsidiario (COA)"
  }

def fronteraArt6MedidasRazonables20G : FormalisationBoundary :=
  { unidadId := "art-6"
  , conceptoIndeterminado :=
      "Medidas razonables de prevención, contención y recuperación frente a incidentes (Art. 20-G)"
  , motivoAbstencion :=
      "La razonabilidad técnica de las salvaguardas adoptadas se valora según normativa técnica sectorial y estado del arte."
  , autoridadInterprete :=
      "Ente rector en ciberseguridad u órgano sectorial especializado"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 5 (Art. 7-A): Revisión del Catálogo Nacional al menos cada 2 años
def plazoMaxRevisionCatalogoArt7A : Anios := ⟨2⟩

def catalogoVigenteAlDiaArt7A (aniosDesdeRevision : Anios) (huboCambioSignificativo : Bool) : Bool :=
  !huboCambioSignificativo && decide (aniosDesdeRevision.valor ≤ plazoMaxRevisionCatalogoArt7A.valor)

def rectorPuedeFiscalizarArt7A (sector : SectorRegulatorio) : Bool :=
  !sector.tieneOrganoEspecializado

-- Art. 6 (Art. 20-A): Ámbito de aplicación (excluye personas naturales y no clasificadas)
def sujetoObligadoTituloArt20A (s : SujetoCiberseguridadArt20A) : Bool :=
  match s with
  | .entidadSectorPublico gestiona => gestiona
  | .prestadorServiciosDigitales enEsfera => enEsfera
  | .personaJuridicaPrivada clasificada incDirecta => clasificada || incDirecta
  | .personaNatural => false

-- Art. 6 (Art. 20-G): Notificación obligatoria dentro de 72 horas
def plazoNotificacionIncidenteArt20G : Horas := ⟨72⟩

def notificacionIncidenteEnPlazoArt20G (horasDesdeDeteccion : Horas) : Bool :=
  decide (horasDesdeDeteccion.valor ≤ plazoNotificacionIncidenteArt20G.valor)

def proteccionBuenaFeArt20G
    (buenaFe : Bool) (horasDesdeDeteccion : Horas) (demostroMedidasRazonables : Bool) : Bool :=
  buenaFe && notificacionIncidenteEnPlazoArt20G horasDesdeDeteccion && demostroMedidasRazonables

-- Art. 6 (Art. 20-J): Punto de contacto permanente 24/7
def horasDisponibilidadDiaArt20J : Horas := ⟨24⟩
def diasDisponibilidadSemanaArt20J : Dias := ⟨7⟩

def cumpleDisponibilidadContactoArt20J (horasDia : Horas) (diasSemana : Dias) : Bool :=
  decide (horasDia.valor == horasDisponibilidadDiaArt20J.valor) &&
  decide (diasSemana.valor == diasDisponibilidadSemanaArt20J.valor)

-- Art. 6 (Art. 20-L) y Art. 11 (COIP Art. 232): Hacking ético lícito
def hackingEticoAutorizadoArt20L (s : SolicitudHackingEticoArt20L) : Bool :=
  s.consentimientoExpresoEscrito &&
  s.finalidadExclusivaMejoraSeguridad &&
  s.inscritoRegistroISO17024 &&
  s.suscribioCodigoEtica &&
  s.mantieneConfidencialidad &&
  s.reportaYNotificaCriticas

def exentoDelitoAccesoArt11 (s : SolicitudHackingEticoArt20L) : Bool :=
  hackingEticoAutorizadoArt20L s

-- Art. 6 (Art. 20-M, 20-O, 20-Y, 20-Z): Regímenes especiales y competencia sancionadora
def sujetoASupervisionRectorArt20O (org : OrganoRegimenEspecialArt20O) : Bool :=
  match org with
  | .sujetoOrdinario => true
  | _ => false

def obligadoConvenioReporteArt20O (_org : OrganoRegimenEspecialArt20O) : Bool :=
  true

def potestadSancionadoraEsDelRectorArt20Y (sector : SectorRegulatorio) : Bool :=
  !sector.tieneOrganoEspecializado

def aplicaNonBisInIdemArt20Y (sancionesPorMismosHechos : Nat) : Bool :=
  decide (sancionesPorMismosHechos ≤ 1)

-- Art. 6 (Art. 20-S, 20-T, 20-U, 20-V): Multas en SBU (servidores) y puntos base (privadas/EP)
def minSbuLeveArt20S : SBU := ⟨1⟩
def maxSbuLeveArt20S : SBU := ⟨10⟩
def minSbuGraveArt20T : SBU := ⟨10⟩
def maxSbuGraveArt20T : SBU := ⟨20⟩
def minSbuMuyGraveArt20U : SBU := ⟨20⟩
def maxSbuMuyGraveArt20U : SBU := ⟨40⟩

def minBpsLeveArt20S : PuntosBase := ⟨10⟩    -- 0.1 %
def maxBpsLeveArt20S : PuntosBase := ⟨70⟩    -- 0.7 %
def minBpsGraveArt20T : PuntosBase := ⟨70⟩   -- 0.7 %
def maxBpsGraveArt20T : PuntosBase := ⟨100⟩  -- 1.0 %
def minBpsMuyGraveArt20U : PuntosBase := ⟨100⟩ -- 1.0 %
def maxBpsMuyGraveArt20U : PuntosBase := ⟨150⟩ -- 1.5 %

def multaSbuValida (g : GravedadInfraccionArt20R) (m : SBU) : Bool :=
  match g with
  | .leve => decide (minSbuLeveArt20S.cantidad ≤ m.cantidad && m.cantidad ≤ maxSbuLeveArt20S.cantidad)
  | .grave => decide (minSbuGraveArt20T.cantidad ≤ m.cantidad && m.cantidad ≤ maxSbuGraveArt20T.cantidad)
  | .muyGrave => decide (minSbuMuyGraveArt20U.cantidad ≤ m.cantidad && m.cantidad ≤ maxSbuMuyGraveArt20U.cantidad)

def tasaBpsMultaValida (g : GravedadInfraccionArt20R) (bps : PuntosBase) : Bool :=
  match g with
  | .leve => decide (minBpsLeveArt20S.valor ≤ bps.valor && bps.valor ≤ maxBpsLeveArt20S.valor)
  | .grave => decide (minBpsGraveArt20T.valor ≤ bps.valor && bps.valor ≤ maxBpsGraveArt20T.valor)
  | .muyGrave => decide (minBpsMuyGraveArt20U.valor ≤ bps.valor && bps.valor ≤ maxBpsMuyGraveArt20U.valor)

def volumenNegocioNetoArt20V (ventasProductos prestacionServicios iva otrosImpuestos : CentavosUSD) : CentavosUSD :=
  ⟨(ventasProductos.valor + prestacionServicios.valor) - (iva.valor + otrosImpuestos.valor)⟩

def calcularMultaPrivadaArt20V (volumenNeto : CentavosUSD) (bps : PuntosBase) : CentavosUSD :=
  ⟨aplicarPuntosBase volumenNeto.valor bps⟩

-- Art. 10 (LOC Art. 74 lit. c): 1 hora diaria no acumulable
def horasDiariasTransmisionArt10 : Horas := ⟨1⟩

def cumpleFranjaDiariaArt10 (horasTransmitidasDia : Horas) : Bool :=
  decide (horasTransmitidasDia.valor == horasDiariasTransmisionArt10.valor)

-- Art. 12 (LOTTTSV): 180 días verificación laboratorios SAE/INEN + peaje automático en conmoción
def plazoVerificacionAcreditacionesArt12 : Dias := ⟨180⟩

def verificacionAcreditacionEnPlazoArt12 (diasTranscurridos : Dias) (cumpleSaeInen : Bool) : Bool :=
  cumpleSaeInen && decide (diasTranscurridos.valor ≤ plazoVerificacionAcreditacionesArt12.valor)

def peajeAutomaticoObligatorioArt12 (graveConmocionInterna : Bool) (reglamentoPresidencial : Bool) : Bool :=
  graveConmocionInterna && reglamentoPresidencial

-- Art. 13 (LOTEL Art. 108): Tarifa satelital sin distorsión por terminales/usuarios
def formulaTarifaSatelitalValidaArt13
    (usaEstacionesTerrenas usaTerminales usaUsuariosFinales : Bool) : Bool :=
  !usaEstacionesTerrenas && !usaTerminales && !usaUsuariosFinales

def requiereTituloComplementarioSatelitalArt13 : Bool := false

-- Art. 14 (LOPDP Art. 43): Término de 5 días para notificar vulneración de datos
def terminoNotificacionDatosArt14 : Dias := ⟨5⟩

def notificacionDatosCumpleArt14
    (diasHabilesDesdeConocimiento : Dias) (improbableRiesgoDerechos : Bool) (motivosDilacion : Bool) : Bool :=
  if improbableRiesgoDerechos then true
  else if diasHabilesDesdeConocimiento.valor ≤ terminoNotificacionDatosArt14.valor then true
  else motivosDilacion

-- Disposiciones Generales y Transitorias
def plazoPrioritarioReglamentosDT1 : Meses := ⟨6⟩
def plazoTotalReglamentosDT1 : Meses := ⟨12⟩
def plazoAdecuacionSancionadorDT2 : Meses := ⟨24⟩
def plazoRedesInternacionalesDT4 : Meses := ⟨12⟩
def plazoAdecuacionGadsDT5 : Meses := ⟨24⟩
def plazoCsirtNacionalDT6 : Meses := ⟨12⟩
def plazoFortalecimientoInternoDT8 : Meses := ⟨24⟩

def reglamentoPrioritarioEnPlazoDT1 (m : Meses) : Bool :=
  decide (m.valor ≤ plazoPrioritarioReglamentosDT1.valor)

def catalogoYReglamentosEnPlazoDT1 (m : Meses) : Bool :=
  decide (m.valor ≤ plazoTotalReglamentosDT1.valor)

def regimenSancionadorExigibleDT2 (sector : SectorRegulatorio) (mesesDesdeNormativaBasica : Meses) : Bool :=
  if sector.tieneOrganoEspecializado && sector.tieneNormativaPreviaRiesgos then true
  else decide (mesesDesdeNormativaBasica.valor ≥ plazoAdecuacionSancionadorDT2.valor)

def fiscalizacionSancionadoraEnTransicionDT3
    (normativaEmitida : Bool) (incumplimientoGraveDeliberado : Bool) (afectaServiciosEsenciales : Bool) : Bool :=
  normativaEmitida || (incumplimientoGraveDeliberado && afectaServiciosEsenciales)

def gestionInternacionalEnPlazoDT4 (m : Meses) : Bool :=
  decide (m.valor ≤ plazoRedesInternacionalesDT4.valor)

def gadExigibleSancionDT5
    (mesesDesdeLineamientos : Meses) (incumplimientoGraveDeliberado afectarServiciosEsenciales : Bool) : Bool :=
  decide (mesesDesdeLineamientos.valor > plazoAdecuacionGadsDT5.valor) ||
  (incumplimientoGraveDeliberado && afectarServiciosEsenciales)

def csirtNacionalEnPlazoDT6 (m : Meses) : Bool :=
  decide (m.valor ≤ plazoCsirtNacionalDT6.valor)

def fortalecimientoEnPlazoDT8 (m : Meses) : Bool :=
  decide (m.valor ≤ plazoFortalecimientoInternoDT8.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 26/26
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Fines declarativos agregados a la Ley de Transformación Digital: ciberseguridad y neutralidad tecnológica."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .definicion
    , resumen := "Definición principio de ciberseguridad en Art. 2 lit. h)."
    , funcionesAsociadas := ["SujetoCiberseguridadArt20A"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Rectoría de transformación digital, gobierno digital y ciberseguridad en el ente de Telecomunicaciones."
    , funcionesAsociadas := ["rectorPuedeFiscalizarArt7A"] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "Definiciones legales de servicio esencial, infraestructura crítica digital, CSIRT, incidente, riesgo y PSD."
    , funcionesAsociadas := ["SujetoCiberseguridadArt20A", "GravedadInfraccionArt20R"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del ente rector (Art. 7-A): Catálogo Nacional con revisión <= 2 años y coordinación sectorial."
    , funcionesAsociadas := ["plazoMaxRevisionCatalogoArt7A", "catalogoVigenteAlDiaArt7A", "rectorPuedeFiscalizarArt7A"] }
  , { unidadId := "art-6"
    , categoria := .regla_mixta
    , resumen := "Título De la Ciberseguridad (Arts. 20-A a 20-Z): ámbito, notificación 72h, 24/7, hacking ético, regímenes especiales y multas SBU/volumen."
    , funcionesAsociadas :=
        [ "sujetoObligadoTituloArt20A", "notificacionIncidenteEnPlazoArt20G", "proteccionBuenaFeArt20G"
        , "cumpleDisponibilidadContactoArt20J", "hackingEticoAutorizadoArt20L", "sujetoASupervisionRectorArt20O"
        , "obligadoConvenioReporteArt20O", "potestadSancionadoraEsDelRectorArt20Y", "aplicaNonBisInIdemArt20Y"
        , "multaSbuValida", "tasaBpsMultaValida", "volumenNegocioNetoArt20V", "calcularMultaPrivadaArt20V"
        , "fronteraArt6ProporcionalidadSancion", "fronteraArt6MedidasRazonables20G" ] }
  , { unidadId := "art-7"
    , categoria := .no_operativa
    , resumen := "Deber de capacitación gratuita y rendición de cuentas en transformación digital (Art. 32 reformado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-8"
    , categoria := .no_operativa
    , resumen := "Incorporación progresiva de contenidos de seguridad digital en mallas curriculares (Art. 33 reformado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-9"
    , categoria := .no_operativa
    , resumen := "Reformas a la LOEI: contenidos de seguridad digital y protocolos contra violencia digital (Art. 13.1)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Reforma a la LOC: obligación de destinar 1 hora diaria no acumulable para programas oficiales educativos y de seguridad digital."
    , funcionesAsociadas := ["horasDiariasTransmisionArt10", "cumpleFranjaDiariaArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Reforma al COIP Art. 232: atipicidad de pruebas de seguridad con consentimiento expreso y cumplimiento de la Ley."
    , funcionesAsociadas := ["exentoDelitoAccesoArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Reformas a la LOTTTSV: peaje automático en conmoción interna y verificación de acreditaciones SAE/INEN en 180 días."
    , funcionesAsociadas := ["plazoVerificacionAcreditacionesArt12", "verificacionAcreditacionEnPlazoArt12", "peajeAutomaticoObligatorioArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Reforma a LOTEL Art. 108: internet satelital como infraestructura crítica y exclusión de terminales/usuarios en tarifa."
    , funcionesAsociadas := ["formulaTarifaSatelitalValidaArt13", "requiereTituloComplementarioSatelitalArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_derrotable
    , resumen := "Reforma a LOPDP Art. 43: notificación de brechas en máximo 5 días término salvo riesgo improbable o dilación motivada."
    , funcionesAsociadas := ["terminoNotificacionDatosArt14", "notificacionDatosCumpleArt14"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Exclusividad sancionadora y fiscalizadora de órganos de control especializados; intervención subsidiaria del rector."
    , funcionesAsociadas := ["potestadSancionadoraEsDelRectorArt20Y"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .no_operativa
    , resumen := "Extensión coordinada de la política de ciberseguridad a los GAD respetando autonomía constitucional."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .no_operativa
    , resumen := "Coordinación entre CSIRT Nacional y equipos técnicos sectoriales existentes."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Emisión de normativa técnica: 4 reglamentos prioritarios en 6 meses y catálogo/reglamentos completos en 12 meses."
    , funcionesAsociadas := ["reglamentoPrioritarioEnPlazoDT1", "catalogoYReglamentosEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Exigibilidad sancionadora inmediata en sectores regulados y tras 24 meses de adecuación en los no regulados."
    , funcionesAsociadas := ["regimenSancionadorExigibleDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_derrotable
    , resumen := "Fiscalización preventiva sin sanciones antes de normativa técnica, salvo incumplimiento grave/deliberado en servicios esenciales."
    , funcionesAsociadas := ["fiscalizacionSancionadoraEnTransicionDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Gestión en 1 año (12 meses) para incorporación a redes internacionales CSIRT/CERT/FIRST."
    , funcionesAsociadas := ["gestionInternacionalEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_derrotable
    , resumen := "Plazo de 24 meses para GADs, salvo incumplimientos graves y deliberados que afecten servicios esenciales."
    , funcionesAsociadas := ["gadExigibleSancionDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Organización y funcionamiento del CSIRT Nacional en máximo 12 meses con continuidad de EcuCERT y RNC."
    , funcionesAsociadas := ["csirtNacionalEnPlazoDT6"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .no_operativa
    , resumen := "Ejercicio provisional de funciones CSIRT sectorial por órganos especializados mientras se constituyen."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_determinista
    , resumen := "Fortalecimiento institucional progresivo del ente rector dentro de 24 meses."
    , funcionesAsociadas := ["fortalecimientoEnPlazoDT8"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia desde su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_persona_natural_excluida_art20A :
    sujetoObligadoTituloArt20A .personaNatural = false := by
  rfl

theorem thm_regimenes_especiales_exentos_rector_art20O :
    ∀ (org : OrganoRegimenEspecialArt20O),
      org ≠ .sujetoOrdinario →
      sujetoASupervisionRectorArt20O org = false ∧
      obligadoConvenioReporteArt20O org = true := by
  intro org hNe
  cases org <;> simp [sujetoASupervisionRectorArt20O, obligadoConvenioReporteArt20O] at hNe ⊢

theorem thm_solapamiento_frontera_sanciones_20STU :
    multaSbuValida .leve ⟨10⟩ = true ∧ multaSbuValida .grave ⟨10⟩ = true ∧
    multaSbuValida .grave ⟨20⟩ = true ∧ multaSbuValida .muyGrave ⟨20⟩ = true ∧
    tasaBpsMultaValida .leve ⟨70⟩ = true ∧ tasaBpsMultaValida .grave ⟨70⟩ = true ∧
    tasaBpsMultaValida .grave ⟨100⟩ = true ∧ tasaBpsMultaValida .muyGrave ⟨100⟩ = true := by
  decide

theorem thm_multa_privada_monotona_art20V :
    ∀ (v1 v2 : CentavosUSD) (bps : PuntosBase),
      v1.valor ≤ v2.valor →
      (calcularMultaPrivadaArt20V v1 bps).valor ≤ (calcularMultaPrivadaArt20V v2 bps).valor := by
  intro v1 v2 bps h
  unfold calcularMultaPrivadaArt20V
  exact aplicarPuntosBase_monotono v1.valor v2.valor bps h

theorem thm_hacking_sin_consentimiento_no_exento_art11 :
    ∀ (fin reg etica conf rep : Bool),
      exentoDelitoAccesoArt11 ⟨false, fin, reg, etica, conf, rep⟩ = false := by
  intro fin reg etica conf rep
  rfl

theorem thm_rector_solo_subsidiario_art20Y :
    ∀ (previa : Bool),
      potestadSancionadoraEsDelRectorArt20Y ⟨true, previa⟩ = false := by
  intro previa
  rfl

theorem thm_non_bis_in_idem_art20Y :
    ∀ (n : Nat),
      n ≥ 2 → aplicaNonBisInIdemArt20Y n = false := by
  intro n h
  unfold aplicaNonBisInIdemArt20Y
  simp only [decide_eq_false_iff_not]
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 5 (2 años: 1, 2, 3) y Art. 20-A
    catalogoVigenteAlDiaArt7A ⟨1⟩ false = true ∧
    catalogoVigenteAlDiaArt7A ⟨2⟩ false = true ∧
    catalogoVigenteAlDiaArt7A ⟨3⟩ false = false ∧
    rectorPuedeFiscalizarArt7A ⟨false, false⟩ = true ∧
    rectorPuedeFiscalizarArt7A ⟨true, false⟩ = false ∧
    sujetoObligadoTituloArt20A (.entidadSectorPublico true) = true ∧
    sujetoObligadoTituloArt20A (.personaJuridicaPrivada false false) = false ∧
    -- Art. 20-G (71/72/73 horas) y Art. 20-J (23/24/25 horas; 6/7/8 días)
    notificacionIncidenteEnPlazoArt20G ⟨71⟩ = true ∧
    notificacionIncidenteEnPlazoArt20G ⟨72⟩ = true ∧
    notificacionIncidenteEnPlazoArt20G ⟨73⟩ = false ∧
    proteccionBuenaFeArt20G true ⟨72⟩ true = true ∧
    cumpleDisponibilidadContactoArt20J ⟨23⟩ ⟨7⟩ = false ∧
    cumpleDisponibilidadContactoArt20J ⟨24⟩ ⟨7⟩ = true ∧
    cumpleDisponibilidadContactoArt20J ⟨25⟩ ⟨7⟩ = false ∧
    cumpleDisponibilidadContactoArt20J ⟨24⟩ ⟨6⟩ = false ∧
    cumpleDisponibilidadContactoArt20J ⟨24⟩ ⟨8⟩ = false ∧
    -- Art. 20-L, Art. 20-O, Art. 20-Y
    hackingEticoAutorizadoArt20L ⟨true, true, true, true, true, true⟩ = true ∧
    sujetoASupervisionRectorArt20O .sujetoOrdinario = true ∧
    aplicaNonBisInIdemArt20Y 1 = true ∧
    aplicaNonBisInIdemArt20Y 2 = false := by
  decide

example :
    -- Art. 20-S / T / U: fronteras SBU (0/1/2, 9/10/11, 19/20/21, 39/40/41)
    multaSbuValida .leve ⟨0⟩ = false ∧
    multaSbuValida .leve ⟨1⟩ = true ∧
    multaSbuValida .leve ⟨10⟩ = true ∧
    multaSbuValida .leve ⟨11⟩ = false ∧
    multaSbuValida .grave ⟨9⟩ = false ∧
    multaSbuValida .grave ⟨10⟩ = true ∧
    multaSbuValida .grave ⟨20⟩ = true ∧
    multaSbuValida .grave ⟨21⟩ = false ∧
    multaSbuValida .muyGrave ⟨19⟩ = false ∧
    multaSbuValida .muyGrave ⟨20⟩ = true ∧
    multaSbuValida .muyGrave ⟨40⟩ = true ∧
    multaSbuValida .muyGrave ⟨41⟩ = false ∧
    -- Art. 20-S / T / U: fronteras bps (9/10/11, 69/70/71, 99/100/101, 149/150/151)
    tasaBpsMultaValida .leve ⟨9⟩ = false ∧
    tasaBpsMultaValida .leve ⟨10⟩ = true ∧
    tasaBpsMultaValida .leve ⟨70⟩ = true ∧
    tasaBpsMultaValida .leve ⟨71⟩ = false ∧
    tasaBpsMultaValida .grave ⟨69⟩ = false ∧
    tasaBpsMultaValida .grave ⟨70⟩ = true ∧
    tasaBpsMultaValida .grave ⟨100⟩ = true ∧
    tasaBpsMultaValida .grave ⟨101⟩ = false ∧
    tasaBpsMultaValida .muyGrave ⟨99⟩ = false ∧
    tasaBpsMultaValida .muyGrave ⟨100⟩ = true ∧
    tasaBpsMultaValida .muyGrave ⟨150⟩ = true ∧
    tasaBpsMultaValida .muyGrave ⟨151⟩ = false ∧
    volumenNegocioNetoArt20V ⟨80000⟩ ⟨40000⟩ ⟨15000⟩ ⟨5000⟩ = ⟨100000⟩ ∧
    calcularMultaPrivadaArt20V ⟨100000⟩ ⟨100⟩ = ⟨1000⟩ := by
  decide

example :
    -- Art. 10 (0/1/2 horas), Art. 11, Art. 12 (179/180/181 días), Art. 13, Art. 14 (4/5/6 días)
    cumpleFranjaDiariaArt10 ⟨0⟩ = false ∧
    cumpleFranjaDiariaArt10 ⟨1⟩ = true ∧
    cumpleFranjaDiariaArt10 ⟨2⟩ = false ∧
    exentoDelitoAccesoArt11 ⟨true, true, true, true, true, true⟩ = true ∧
    verificacionAcreditacionEnPlazoArt12 ⟨179⟩ true = true ∧
    verificacionAcreditacionEnPlazoArt12 ⟨180⟩ true = true ∧
    verificacionAcreditacionEnPlazoArt12 ⟨181⟩ true = false ∧
    peajeAutomaticoObligatorioArt12 true true = true ∧
    formulaTarifaSatelitalValidaArt13 false false false = true ∧
    requiereTituloComplementarioSatelitalArt13 = false ∧
    notificacionDatosCumpleArt14 ⟨4⟩ false false = true ∧
    notificacionDatosCumpleArt14 ⟨5⟩ false false = true ∧
    notificacionDatosCumpleArt14 ⟨6⟩ false false = false ∧
    notificacionDatosCumpleArt14 ⟨6⟩ false true = true ∧
    -- Transitorias (5/6/7, 11/12/13, 23/24/25 meses) y Final
    reglamentoPrioritarioEnPlazoDT1 ⟨5⟩ = true ∧
    reglamentoPrioritarioEnPlazoDT1 ⟨6⟩ = true ∧
    reglamentoPrioritarioEnPlazoDT1 ⟨7⟩ = false ∧
    catalogoYReglamentosEnPlazoDT1 ⟨11⟩ = true ∧
    catalogoYReglamentosEnPlazoDT1 ⟨12⟩ = true ∧
    catalogoYReglamentosEnPlazoDT1 ⟨13⟩ = false ∧
    regimenSancionadorExigibleDT2 ⟨false, false⟩ ⟨23⟩ = false ∧
    regimenSancionadorExigibleDT2 ⟨false, false⟩ ⟨24⟩ = true ∧
    regimenSancionadorExigibleDT2 ⟨true, true⟩ ⟨0⟩ = true ∧
    fiscalizacionSancionadoraEnTransicionDT3 false true true = true ∧
    gestionInternacionalEnPlazoDT4 ⟨11⟩ = true ∧
    gestionInternacionalEnPlazoDT4 ⟨12⟩ = true ∧
    gestionInternacionalEnPlazoDT4 ⟨13⟩ = false ∧
    gadExigibleSancionDT5 ⟨23⟩ false false = false ∧
    gadExigibleSancionDT5 ⟨24⟩ false false = false ∧
    gadExigibleSancionDT5 ⟨25⟩ false false = true ∧
    csirtNacionalEnPlazoDT6 ⟨11⟩ = true ∧
    csirtNacionalEnPlazoDT6 ⟨12⟩ = true ∧
    csirtNacionalEnPlazoDT6 ⟨13⟩ = false ∧
    fortalecimientoEnPlazoDT8 ⟨23⟩ = true ∧
    fortalecimientoEnPlazoDT8 ⟨24⟩ = true ∧
    fortalecimientoEnPlazoDT8 ⟨25⟩ = false ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_FortalecimientoDeLaCiberseguridad
