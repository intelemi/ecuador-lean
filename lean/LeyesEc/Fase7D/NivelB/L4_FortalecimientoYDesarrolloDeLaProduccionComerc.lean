import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_FortalecimientoYDesarrolloDeLaProduccionComerc

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos)
de la **Ley para el Fortalecimiento y Desarrollo de la Producción, Comercialización, Extracción, Exportación e Industrialización de la Palma Aceitera y sus Derivados**
(R.O. 255, Segundo Suplemento, 28-07-2020; 36/36 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldaño`: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 6: exclusión absoluta de siembra en áreas protegidas, bosques nativos, zonas intangibles, protección hídrica y zona de amortiguamiento del Yasuní, y exigencia de consulta previa en territorios ancestrales.
  - Art. 15: `3` representantes de gremios de productores grandes, medianos y pequeños en la Mesa Técnica.
  - Art. 18: multas sancionatorias de `1..3` SBU (leves), `4..6` SBU + suspensión (graves) y `7..9` SBU + cancelación (muy graves).
  - Art. 22: líneas de crédito preferenciales con `5` años de gracia.
  - Disposiciones Transitorias Primera a Octava: `90` días (reglamento y trámites en línea), `24` meses (seguro agrícola), `120` días (proceso ambiental), `12` meses (autorización ambiental), `30` días (prórroga PC), `180` días (registro) y `10` días (resolución tasa preferencial).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_FortalecimientoYDesarrolloDeLaProduccionComerc

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (36/36 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 36
  , fechaVigenciaDesde := 20200728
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
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima"
  , "disposicion-transitoria-octava"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TipoActorPalmaArt2 where
  | personaNatural
  | personaJuridica
  | economiaPopularYSolidaria
  deriving DecidableEq, Repr, BEq

inductive ZonaExcluidaArt6 where
  | ningunaAptaZonificada
  | bosqueOVegetacionProtegida
  | patrimonioForestalOSNAP
  | zonaIntangibleOProteccionHidrica
  | amortiguamientoYasuni
  deriving DecidableEq, Repr, BEq

inductive GravedadInfraccionPalmaArt17 where
  | leve
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

inductive EfectoCertificadoArt18 where
  | sinAfectacionCertificado
  | suspensionCertificado
  | cancelacionCertificado
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2, Art. 3, Art. 4 y Art. 5
def sujetoAmbitoPalmaArt2
    (_t : TipoActorPalmaArt2) (dedicadoCadenaPalmaAceitera : Bool) : Bool :=
  dedicadoCadenaPalmaAceitera

def cumpleCriterioSostenibilidadArt3
    (minimizaImpactoToxicos protegeRecursosFuturos soberaniaAlimentaria : Bool) : Bool :=
  minimizaImpactoToxicos && protegeRecursosFuturos && soberaniaAlimentaria

def cumplePrincipiosYPromocionExternaArt4
    (legalidadEquidadSostenibilidad promocionExterior : Bool) : Bool :=
  legalidadEquidadSostenibilidad && promocionExterior

def esBeneficiarioCadenaPalmaArt5 (t : TipoActorPalmaArt2) (enCadenaAgroproductiva : Bool) : Bool :=
  sujetoAmbitoPalmaArt2 t enCadenaAgroproductiva

-- Art. 6, Art. 7, Art. 8, Art. 9 y Art. 10
def zonaAptaCultivoPalmaArt6
    (z : ZonaExcluidaArt6) (enTerritorioAncestral consultaPreviaInformada : Bool) : Bool :=
  let zonaOk :=
    match z with
    | .ningunaAptaZonificada => true
    | _ => false
  zonaOk && (!enTerritorioAncestral || consultaPreviaInformada)

def materialGeneticoAutorizadoArt7
    (certificadoFitosanitarioYComercial convalidadoPorAutoridad : Bool) : Bool :=
  certificadoFitosanitarioYComercial || convalidadoPorAutoridad

def atencionFitosanitariaPalmaArt8
    (estatusActualizadoAgrocalidad corresponsabilidadEmergencia : Bool) : Bool :=
  estatusActualizadoAgrocalidad && corresponsabilidadEmergencia

def programaInvestigacionINIAPArt9
    (talleresParticipativosPrevios publicadoAnualmenteWebINIAP : Bool) : Bool :=
  talleresParticipativosPrevios && publicadoAnualmenteWebINIAP

def accesoAguaRiegoPalmaArt10
    (respetaPrelacionAgua planMonitoreoContaminacion : Bool) : Bool :=
  respetaPrelacionAgua && planMonitoreoContaminacion

-- Art. 11, Art. 12 y Art. 13
def registroPublicoActualizadoArt11 (ingresoPeriodicoTrazabilidadYFitosanitario : Bool) : Bool :=
  ingresoPeriodicoTrazabilidadYFitosanitario

def accedeBeneficiosConCertificadoArt12 (tieneCertificadoRegistroAgroproductores : Bool) : Bool :=
  tieneCertificadoRegistroAgroproductores

def cumpleObligacionesActorPalmaArt13
    (certificadoVigente pagoEnPlazoContrato verificoCertificadoVendedor : Bool)
    (fueraProteccionHidricaConsumoHumano cumpleLaboralYPermiteInspeccion : Bool) : Bool :=
  certificadoVigente && pagoEnPlazoContrato && verificoCertificadoVendedor &&
  fueraProteccionHidricaConsumoHumano && cumpleLaboralYPermiteInspeccion

-- Art. 14 y Art. 15
def resolucionMecanismoComercializacionArt14
    (acuerdoEnMesaTecnica estudioTecnicoAutoridad : Bool) : Bool :=
  acuerdoEnMesaTecnica || estudioTecnicoAutoridad

def representantesProductoresMesaArt15 : Nat := 3

def conformacionMesaTecnicaValidaArt15
    (presideAutoridadAgraria repExtractorIndustrialEPS : Bool) (nProd : Nat) : Bool :=
  presideAutoridadAgraria && repExtractorIndustrialEPS && decide (nProd == representantesProductoresMesaArt15)

-- Art. 16, Art. 17 y Art. 18
def potestadSancionadoraYRepeticionArt16
    (debidoProcesoCOA hayDanioAmbiental accionRepeticionYSubsidiaria : Bool) : Bool :=
  debidoProcesoCOA && (!hayDanioAmbiental || accionRepeticionYSubsidiaria)

def gravedadInfraccionPalmaArt17
    (adulteracionBasculasOPlaguicidaProhibido areaProtegidaOArbitrarioUsoSuelo : Bool) :
    GravedadInfraccionPalmaArt17 :=
  if areaProtegidaOArbitrarioUsoSuelo then .muyGrave
  else if adulteracionBasculasOPlaguicidaProhibido then .grave
  else .leve

def multaLeveMinSBUArt18 : SBU := ⟨1⟩
def multaLeveMaxSBUArt18 : SBU := ⟨3⟩
def multaGraveMinSBUArt18 : SBU := ⟨4⟩
def multaGraveMaxSBUArt18 : SBU := ⟨6⟩
def multaMuyGraveMinSBUArt18 : SBU := ⟨7⟩
def multaMuyGraveMaxSBUArt18 : SBU := ⟨9⟩

def sancionMultaSBUEnRangoArt18 (g : GravedadInfraccionPalmaArt17) (multa : SBU) : Bool :=
  match g with
  | .leve => decide (multa.cantidad ≥ multaLeveMinSBUArt18.cantidad &&
                     multa.cantidad ≤ multaLeveMaxSBUArt18.cantidad)
  | .grave => decide (multa.cantidad ≥ multaGraveMinSBUArt18.cantidad &&
                      multa.cantidad ≤ multaGraveMaxSBUArt18.cantidad)
  | .muyGrave => decide (multa.cantidad ≥ multaMuyGraveMinSBUArt18.cantidad &&
                         multa.cantidad ≤ multaMuyGraveMaxSBUArt18.cantidad)

def afectacionCertificadoArt18 (g : GravedadInfraccionPalmaArt17) : EfectoCertificadoArt18 :=
  match g with
  | .leve => .sinAfectacionCertificado
  | .grave => .suspensionCertificado
  | .muyGrave => .cancelacionCertificado

-- Art. 19 a Art. 26
def inspeccionControlValidaArt19 (personalAutorizadoEnCadena : Bool) : Bool :=
  personalAutorizadoEnCadena

def verificacionTransaccionesArt20 (formatoSimplificadoVolumenYPago : Bool) : Bool :=
  formatoSimplificadoVolumenYPago

def importacionAceitesAutorizadaArt21
    (cumpleCondicionesSanitariasTrazabilidadYCertificacion : Bool) : Bool :=
  cumpleCondicionesSanitariasTrazabilidadYCertificacion

def aniosGraciaMinCreditoArt22 : Anios := ⟨5⟩

def creditoPreferencialPalmaValidoArt22
    (tasaPreferencial : Bool) (aniosGracia : Anios)
    (conSeguroAgricolaYCriterioSostenible : Bool) : Bool :=
  tasaPreferencial &&
  decide (aniosGracia.valor ≥ aniosGraciaMinCreditoArt22.valor) &&
  conSeguroAgricolaYCriterioSostenible

def tramiteEnLineaOAsistenciaGratuitaArt23
    (portalEnLineaDisponible apoyoGratuitoEnOficinas : Bool) : Bool :=
  portalEnLineaDisponible && apoyoGratuitoEnOficinas

def programaBiodieselAutorizadoArt24 (respaldadoEstudioTecnicoEnergia : Bool) : Bool :=
  respaldadoEstudioTecnicoEnergia

def alianzaEstrategicaValidaArt25
    (entreExtractoraYPequeñoProductor apoyoTecnicoYCompraFutura : Bool) : Bool :=
  entreExtractoraYPequeñoProductor && apoyoTecnicoYCompraFutura

def hojaRutaCertificacionSostenibleArt26 (estandarInternacionalProgresivo : Bool) : Bool :=
  estandarInternacionalProgresivo

-- Disposiciones Transitorias, Derogatoria y Final
def plazoReglamentoDiasDT1 : Dias := ⟨90⟩
def reglamentoEnPlazoDT1 (d : Dias) : Bool := decide (d.valor ≤ plazoReglamentoDiasDT1.valor)

def plazoSeguroAgricolaMesesDT2 : Meses := ⟨24⟩
def seguroAgricolaEnPlazoDT2 (m : Meses) : Bool := decide (m.valor ≤ plazoSeguroAgricolaMesesDT2.valor)

def plazoTramitesLineaDiasDT3 : Dias := ⟨90⟩
def tramitesLineaEnPlazoDT3 (d : Dias) : Bool := decide (d.valor ≤ plazoTramitesLineaDiasDT3.valor)

def plazoProcesoAmbientalDiasDT4 : Dias := ⟨120⟩
def procesoAmbientalSimplificadoEnPlazoDT4 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoProcesoAmbientalDiasDT4.valor)

def plazoRegularizacionAmbientalMesesDT5 : Meses := ⟨12⟩
def regularizacionAmbientalEnPlazoDT5 (m : Meses) (inicioTramiteAmbiental : Bool) : Bool :=
  decide (m.valor ≤ plazoRegularizacionAmbientalMesesDT5.valor) && inicioTramiteAmbiental

def plazoProrrogaPCDiasDT6 : Dias := ⟨30⟩
def prorrogaPudricionCogolloEnPlazoDT6 (d : Dias) (informeTecnicoAgrario : Bool) : Bool :=
  decide (d.valor ≤ plazoProrrogaPCDiasDT6.valor) && informeTecnicoAgrario

def plazoInscripcionRegistroDiasDT7 : Dias := ⟨180⟩
def inscripcionInicialEnPlazoDT7 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoInscripcionRegistroDiasDT7.valor)

def plazoResolucionTasaDiasDT8 : Dias := ⟨10⟩
def resolucionTasaPreferencialEnPlazoDT8 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoResolucionTasaDiasDT8.valor)

def normaAdministrativaDerogadaDDU (esReglamentoOAcuerdoOpuesto : Bool) : Bool :=
  esReglamentoOAcuerdoOpuesto

def leyVigenteDesdeRO_DFU
    (publicadaEnRO : Bool) (fechaConsulta fechaPublicacion : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacion fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 36/36
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo de regular, promover, incentivar y estimular la cadena de la palma aceitera."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito nacional y sujeción de personas naturales, jurídicas y de la EPS dedicadas a la palma aceitera."
    , funcionesAsociadas := ["sujetoAmbitoPalmaArt2"] }
  , { unidadId := "art-3"
    , categoria := .definicion
    , resumen := "Definiciones legales de producción sostenible, sostenibilidad y sustentabilidad."
    , funcionesAsociadas := ["cumpleCriterioSostenibilidadArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Principios rectores de aplicación de la ley y deber estatal de promoción exterior e instrumentos internacionales."
    , funcionesAsociadas := ["cumplePrincipiosYPromocionExternaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Determinación de beneficiarios en toda la cadena agroproductiva de la palma aceitera."
    , funcionesAsociadas := ["esBeneficiarioCadenaPalmaArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_derrotable
    , resumen := "Zonificación agroecológica, consulta previa en territorios ancestrales y exclusión absoluta de áreas protegidas, protección hídrica y Yasuní."
    , funcionesAsociadas := ["zonaAptaCultivoPalmaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Calificación, certificación y convalidación simplificada de material genético por Autoridad Agraria, INIAP y Agrocalidad."
    , funcionesAsociadas := ["materialGeneticoAutorizadoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Actualización del estatus fitosanitario y atención corresponsable de emergencias fitosanitarias."
    , funcionesAsociadas := ["atencionFitosanitariaPalmaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Programa permanente de investigación del INIAP con talleres participativos y publicación web anual."
    , funcionesAsociadas := ["programaInvestigacionINIAPArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_mixta
    , resumen := "Acceso simplificado al agua de riego respetando prelación legal y monitoreo de contaminación."
    , funcionesAsociadas := ["accesoAguaRiegoPalmaArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Registro público en línea de agroproductores de palma aceitera y deber periódico de actualización."
    , funcionesAsociadas := ["registroPublicoActualizadoArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Exigencia de certificado gratuito de inscripción en el Registro para acceder a beneficios legales."
    , funcionesAsociadas := ["accedeBeneficiosConCertificadoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Catálogo de obligaciones de actores: certificado vigente, pago puntual, verificación al vendedor, no siembra hídrica e inspecciones."
    , funcionesAsociadas := ["cumpleObligacionesActorPalmaArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_derrotable
    , resumen := "Mesa Técnica de Comercialización e intervención subsidiaria de la autoridad mediante acto normativo ante falta de acuerdo."
    , funcionesAsociadas := ["resolucionMecanismoComercializacionArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Integración de la Mesa Técnica de Comercialización con 3 representantes de productores y delegados de extracción, industria y EPS."
    , funcionesAsociadas := ["conformacionMesaTecnicaValidaArt15", "representantesProductoresMesaArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_mixta
    , resumen := "Potestad sancionadora conforme al COA, acción de repetición ambiental y actuación estatal subsidiaria."
    , funcionesAsociadas := ["potestadSancionadoraYRepeticionArt16"] }
  , { unidadId := "art-17"
    , categoria := .definicion
    , resumen := "Tipificación de infracciones administrativas leves, graves y muy graves en la cadena de palma aceitera."
    , funcionesAsociadas := ["gravedadInfraccionPalmaArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Escala de multas (1–3, 4–6 y 7–9 SBU), suspensión y cancelación del certificado más reparación integral."
    , funcionesAsociadas := ["sancionMultaSBUEnRangoArt18", "afectacionCertificadoArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Inspecciones de monitoreo, evaluación y control a cultivos, extracción y comercialización."
    , funcionesAsociadas := ["inspeccionControlValidaArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Verificación conjunta agraria y tributaria de transacciones comerciales y pagos en formato simplificado."
    , funcionesAsociadas := ["verificacionTransaccionesArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Reglamentación sanitaria, de trazabilidad y certificaciones para autorizar importaciones de aceites y grasas."
    , funcionesAsociadas := ["importacionAceitesAutorizadaArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Líneas de crédito preferenciales en banca pública con 5 años de gracia, seguro agrícola y criterios sostenibles."
    , funcionesAsociadas := ["creditoPreferencialPalmaValidoArt22", "aniosGraciaMinCreditoArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Trámites en línea mediante portal estatal y apoyo gratuito presencial en oficinas agrarias."
    , funcionesAsociadas := ["tramiteEnLineaOAsistenciaGratuitaArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Programa nacional para fomento y uso de biodiésel de palma aceitera sustentado en estudio técnico."
    , funcionesAsociadas := ["programaBiodieselAutorizadoArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Programa de alianzas estratégicas entre extractoras y pequeños productores con transferencia técnica y compra futura."
    , funcionesAsociadas := ["alianzaEstrategicaValidaArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_mixta
    , resumen := "Hoja de ruta progresiva hacia certificaciones internacionales de producción sostenible y sustentable."
    , funcionesAsociadas := ["hojaRutaCertificacionSostenibleArt26"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para que el Presidente expida el reglamento de aplicación."
    , funcionesAsociadas := ["reglamentoEnPlazoDT1", "plazoReglamentoDiasDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 24 meses para implementar el seguro agrícola del sector palmicultor."
    , funcionesAsociadas := ["seguroAgricolaEnPlazoDT2", "plazoSeguroAgricolaMesesDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para habilitar todos los trámites en línea."
    , funcionesAsociadas := ["tramitesLineaEnPlazoDT3", "plazoTramitesLineaDiasDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 120 días para generar proceso simplificado de autorización ambiental."
    , funcionesAsociadas := ["procesoAmbientalSimplificadoEnPlazoDT4", "plazoProcesoAmbientalDiasDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_derrotable
    , resumen := "Plazo de 12 meses para obtener autorización ambiental sin sanción si se inició regularización."
    , funcionesAsociadas := ["regularizacionAmbientalEnPlazoDT5", "plazoRegularizacionAmbientalMesesDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días para establecer prórroga a afectados por Pudrición del Cogollo previo informe técnico."
    , funcionesAsociadas := ["prorrogaPudricionCogolloEnPlazoDT6", "plazoProrrogaPCDiasDT6"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para obtener el certificado de inscripción en el registro de agroproductores."
    , funcionesAsociadas := ["inscripcionInicialEnPlazoDT7", "plazoInscripcionRegistroDiasDT7"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_determinista
    , resumen := "Plazo de 10 días para emitir metodología de tasa de interés preferencial y reestructuración crediticia."
    , funcionesAsociadas := ["resolucionTasaPreferencialEnPlazoDT8", "plazoResolucionTasaDiasDT8"] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .regla_determinista
    , resumen := "Derogatoria de reglamentos, acuerdos, resoluciones y disposiciones administrativas contrarias."
    , funcionesAsociadas := ["normaAdministrativaDerogadaDDU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de la publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO_DFU"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_art6_zonas_protegidas_siempre_excluidas :
    ∀ (z : ZonaExcluidaArt6) (anc cons : Bool),
      z ≠ .ningunaAptaZonificada →
      zonaAptaCultivoPalmaArt6 z anc cons = false := by
  intro z anc cons hz
  unfold zonaAptaCultivoPalmaArt6
  cases z with
  | ningunaAptaZonificada => exact False.elim (hz rfl)
  | bosqueOVegetacionProtegida => rfl
  | patrimonioForestalOSNAP => rfl
  | zonaIntangibleOProteccionHidrica => rfl
  | amortiguamientoYasuni => rfl

theorem thm_art18_sancion_acotada_1_a_9_sbu :
    ∀ (g : GravedadInfraccionPalmaArt17) (m : SBU),
      sancionMultaSBUEnRangoArt18 g m = true →
      1 ≤ m.cantidad ∧ m.cantidad ≤ 9 := by
  intro g m hm
  unfold sancionMultaSBUEnRangoArt18
    multaLeveMinSBUArt18 multaLeveMaxSBUArt18
    multaGraveMinSBUArt18 multaGraveMaxSBUArt18
    multaMuyGraveMinSBUArt18 multaMuyGraveMaxSBUArt18 at hm
  cases g <;> simp only [Bool.and_eq_true, decide_eq_true_eq] at hm <;> omega

theorem thm_art22_credito_exige_5_anios_gracia :
    ∀ (tasa seg : Bool) (g : Anios),
      creditoPreferencialPalmaValidoArt22 tasa g seg = true →
      g.valor ≥ 5 := by
  intro tasa seg g h
  unfold creditoPreferencialPalmaValidoArt22 aniosGraciaMinCreditoArt22 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.2

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2 - 14
    sujetoAmbitoPalmaArt2 .economiaPopularYSolidaria true = true ∧
    cumpleCriterioSostenibilidadArt3 true true true = true ∧
    cumplePrincipiosYPromocionExternaArt4 true true = true ∧
    esBeneficiarioCadenaPalmaArt5 .personaNatural true = true ∧
    zonaAptaCultivoPalmaArt6 .ningunaAptaZonificada true true = true ∧
    zonaAptaCultivoPalmaArt6 .ningunaAptaZonificada true false = false ∧
    zonaAptaCultivoPalmaArt6 .amortiguamientoYasuni false true = false ∧
    materialGeneticoAutorizadoArt7 true false = true ∧
    atencionFitosanitariaPalmaArt8 true true = true ∧
    programaInvestigacionINIAPArt9 true true = true ∧
    accesoAguaRiegoPalmaArt10 true true = true ∧
    registroPublicoActualizadoArt11 true = true ∧
    accedeBeneficiosConCertificadoArt12 true = true ∧
    cumpleObligacionesActorPalmaArt13 true true true true true = true ∧
    resolucionMecanismoComercializacionArt14 false true = true ∧
    -- Art. 15 frontera 2/3/4 representantes
    conformacionMesaTecnicaValidaArt15 true true 2 = false ∧
    conformacionMesaTecnicaValidaArt15 true true 3 = true ∧
    conformacionMesaTecnicaValidaArt15 true true 4 = false ∧
    -- Art. 16 - 18 (fronteras SBU: 0/1/2/3/4/5/6/7/8/9/10)
    potestadSancionadoraYRepeticionArt16 true true true = true ∧
    gravedadInfraccionPalmaArt17 false true = .muyGrave ∧
    afectacionCertificadoArt18 .muyGrave = .cancelacionCertificado ∧
    sancionMultaSBUEnRangoArt18 .leve ⟨0⟩ = false ∧
    sancionMultaSBUEnRangoArt18 .leve ⟨1⟩ = true ∧
    sancionMultaSBUEnRangoArt18 .leve ⟨2⟩ = true ∧
    sancionMultaSBUEnRangoArt18 .leve ⟨3⟩ = true ∧
    sancionMultaSBUEnRangoArt18 .leve ⟨4⟩ = false ∧
    sancionMultaSBUEnRangoArt18 .grave ⟨3⟩ = false ∧
    sancionMultaSBUEnRangoArt18 .grave ⟨4⟩ = true ∧
    sancionMultaSBUEnRangoArt18 .grave ⟨5⟩ = true ∧
    sancionMultaSBUEnRangoArt18 .grave ⟨6⟩ = true ∧
    sancionMultaSBUEnRangoArt18 .grave ⟨7⟩ = false ∧
    sancionMultaSBUEnRangoArt18 .muyGrave ⟨6⟩ = false ∧
    sancionMultaSBUEnRangoArt18 .muyGrave ⟨7⟩ = true ∧
    sancionMultaSBUEnRangoArt18 .muyGrave ⟨8⟩ = true ∧
    sancionMultaSBUEnRangoArt18 .muyGrave ⟨9⟩ = true ∧
    sancionMultaSBUEnRangoArt18 .muyGrave ⟨10⟩ = false := by
  decide

example :
    -- Art. 19 - 26 (frontera 4/5/6 años gracia)
    inspeccionControlValidaArt19 true = true ∧
    verificacionTransaccionesArt20 true = true ∧
    importacionAceitesAutorizadaArt21 true = true ∧
    creditoPreferencialPalmaValidoArt22 true ⟨4⟩ true = false ∧
    creditoPreferencialPalmaValidoArt22 true ⟨5⟩ true = true ∧
    creditoPreferencialPalmaValidoArt22 true ⟨6⟩ true = true ∧
    tramiteEnLineaOAsistenciaGratuitaArt23 true true = true ∧
    programaBiodieselAutorizadoArt24 true = true ∧
    alianzaEstrategicaValidaArt25 true true = true ∧
    hojaRutaCertificacionSostenibleArt26 true = true ∧
    -- Transitorias 1-8 (89/90/91, 23/24/25, 89/90/91, 119/120/121, 11/12/13, 29/30/31, 179/180/181, 9/10/11)
    reglamentoEnPlazoDT1 ⟨89⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨90⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨91⟩ = false ∧
    seguroAgricolaEnPlazoDT2 ⟨23⟩ = true ∧
    seguroAgricolaEnPlazoDT2 ⟨24⟩ = true ∧
    seguroAgricolaEnPlazoDT2 ⟨25⟩ = false ∧
    tramitesLineaEnPlazoDT3 ⟨89⟩ = true ∧
    tramitesLineaEnPlazoDT3 ⟨90⟩ = true ∧
    tramitesLineaEnPlazoDT3 ⟨91⟩ = false ∧
    procesoAmbientalSimplificadoEnPlazoDT4 ⟨119⟩ = true ∧
    procesoAmbientalSimplificadoEnPlazoDT4 ⟨120⟩ = true ∧
    procesoAmbientalSimplificadoEnPlazoDT4 ⟨121⟩ = false ∧
    regularizacionAmbientalEnPlazoDT5 ⟨11⟩ true = true ∧
    regularizacionAmbientalEnPlazoDT5 ⟨12⟩ true = true ∧
    regularizacionAmbientalEnPlazoDT5 ⟨13⟩ true = false ∧
    prorrogaPudricionCogolloEnPlazoDT6 ⟨29⟩ true = true ∧
    prorrogaPudricionCogolloEnPlazoDT6 ⟨30⟩ true = true ∧
    prorrogaPudricionCogolloEnPlazoDT6 ⟨31⟩ true = false ∧
    inscripcionInicialEnPlazoDT7 ⟨179⟩ = true ∧
    inscripcionInicialEnPlazoDT7 ⟨180⟩ = true ∧
    inscripcionInicialEnPlazoDT7 ⟨181⟩ = false ∧
    resolucionTasaPreferencialEnPlazoDT8 ⟨9⟩ = true ∧
    resolucionTasaPreferencialEnPlazoDT8 ⟨10⟩ = true ∧
    resolucionTasaPreferencialEnPlazoDT8 ⟨11⟩ = false ∧
    normaAdministrativaDerogadaDDU true = true ∧
    leyVigenteDesdeRO_DFU true ⟨2020, 7, 28⟩ ⟨2020, 7, 28⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_FortalecimientoYDesarrolloDeLaProduccionComerc
