import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COOTAD.Bloque01

Formalización granular integral de las 86 unidades del Bloque01 del
**Código Orgánico de Organización Territorial, Autonomía y Descentralización (COOTAD)**
(`codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion`):
- Título I (Principios Generales): objetivos, fines, autonomía política/administrativa/financiera,
  garantía de no interferencia y tope del 10 % en convenios de recaudación (Art. 6.i), facultad
  normativa y ejecutiva por nivel de gobierno (Arts. 2–9, excl. 3).
- Título II (Organización del Territorio): creación y fusión de regiones (≥ 2 provincias,
  > 20 000 km², > 5 % y ≤ 20 % nacional, mayoría 2/3, 120d/45d/10d/15d), provincias (≥ 3 %
  población, ≥ 10 000 km², ≥ 10 años cantones), cantones (50 000 / 12 000 cabecera,
  excepciones 10 000 fronterizos/amazónicos y 20 000 con 200 años históricos, fusión 45d) y
  parroquias rurales (10 000 / 2 000 cabecera, 10 % firmas ≥ 18 años, excepciones 2 000 y 5 000,
  fusión 45d) (Arts. 10–27, excl. 12).
- Título III (Gobiernos Autónomos Descentralizados): disposiciones comunes de seguridad ciudadana,
  gobiernos regionales, provinciales (3/5/7 representantes parroquiales según 100 000 / 200 000
  hab. rurales, colegio electoral 10d, dedicación exclusiva viceprefecto), municipales (jornada
  40h concejales, período 2 años vicealcalde) y parroquiales rurales (remoción 4/5), subrogación
  > 3 días y límite de 90 días de ausencia temporal (Arts. 28–71.1).
- Título IV (Regímenes Especiales, Cap. I): distritos metropolitanos autónomos (> 7 % población
  nacional, plazos 10d/120d/45d/10d/15d/45d, nueva consulta tras 1 año, jornada 40h concejales
  metropolitanos, remoción 2/3 y licencias 60d) (Arts. 72–90).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COOTAD.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion"
def codigoPadre : String := "COOTAD"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-13"
  , "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23"
  , "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-29-innum-1", "art-29-innum-2"
  , "art-29-innum-3", "art-29-innum-4", "art-30", "art-32", "art-34", "art-35", "art-36", "art-37"
  , "art-38", "art-39", "art-39-1", "art-40", "art-42", "art-43", "art-44", "art-45", "art-46"
  , "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-52-1", "art-53", "art-55"
  , "art-57", "art-58", "art-59", "art-60", "art-61", "art-62", "art-62-1", "art-63", "art-64-1"
  , "art-65", "art-67", "art-68", "art-69", "art-70", "art-71-1", "art-72", "art-73", "art-74"
  , "art-75", "art-76", "art-77", "art-78", "art-79", "art-80", "art-81", "art-82", "art-83"
  , "art-85", "art-87", "art-88", "art-89", "art-90"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive NivelGadCootad where
  | regional
  | provincial
  | municipal
  | metropolitano
  | parroquialRural
  deriving DecidableEq, Repr, BEq

inductive InstrumentoNormativoGad where
  | estatutoAutonomia
  | normaRegional
  | ordenanzaProvincial
  | ordenanzaMunicipalOMetropolitana
  | acuerdoOResolucion
  | reglamentoAdministrativoParroquial
  deriving DecidableEq, Repr, BEq

inductive RegimenEspecialArt72 where
  | distritoMetropolitanoAutonomo
  | circunscripcionIndigenaAfroMontubia
  | consejoGobiernoGalapagos
  deriving DecidableEq, Repr, BEq

inductive RegimenPoblacionalCantonArt22 where
  | general
  | amazonicoOFronterizo
  | historicoAnterior1830
  deriving DecidableEq, Repr, BEq

inductive RegimenPoblacionalParroquiaArt26 where
  | general
  | amazonicoOFronterizo
  | mayoritarioIndigenaAfroMontubio
  | zonaNoDelimitadaConsulta
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes legales y funciones ejecutables puras
-- ============================================================================

def topeComisionRecaudacionTercerosBpsArt6 : PuntosBase := ⟨1000⟩
def minProvinciasRegionArt15 : Nat := 2
def minSuperficieRegionKm2Art15 : Nat := 20000
def minPoblacionRegionBpsArt15 : PuntosBase := ⟨500⟩
def maxTerritorioRegionBpsArt15 : PuntosBase := ⟨2000⟩
def plazoAsambleaLeyRegionDiasArt16 : Dias := ⟨120⟩
def plazoCorteConstEstatutoDiasArt16 : Dias := ⟨45⟩
def plazoCorreccionEstatutoDiasArt16 : Dias := ⟨10⟩
def plazoSolicitudConsultaCneDiasArt16 : Dias := ⟨15⟩
def plazoConvocatoriaCneRegionDiasArt16 : Dias := ⟨45⟩
def minPoblacionProvinciaBpsArt19 : PuntosBase := ⟨300⟩
def minExtensionProvinciaKm2Art19 : Nat := 10000
def minAntiguedadCantonProvinciaAniosArt19 : Anios := ⟨10⟩
def minPoblacionCantonGeneralArt22 : Nat := 50000
def minCabeceraCantonGeneralArt22 : Nat := 12000
def minAntiguedadParroquiaCantonAniosArt22 : Anios := ⟨10⟩
def minPoblacionCantonFronterizoAmazonicoArt22 : Nat := 10000
def minPoblacionCantonHistoricoArt22 : Nat := 20000
def minAniosParroquializacionHistoricaArt22 : Anios := ⟨200⟩
def minCantonesFusionArt23 : Nat := 2
def plazoEleccionesFusionCantonesDiasArt23 : Dias := ⟨45⟩
def minPoblacionParroquiaGeneralArt26 : Nat := 10000
def minCabeceraParroquiaGeneralArt26 : Nat := 2000
def minFirmasIniciativaParroquiaBpsArt26 : PuntosBase := ⟨1000⟩
def edadMinimaFirmanteParroquiaAniosArt26 : Anios := ⟨18⟩
def minPoblacionParroquiaAmazonicaFronterizaArt26 : Nat := 2000
def minPoblacionParroquiaPueblosOZonaNoDelimitadaArt26 : Nat := 5000
def minParroquiasFusionArt27 : Nat := 2
def plazoEleccionesFusionParroquiasDiasArt27 : Dias := ⟨45⟩
def maxLicenciasAcumuladasConsejoDiasArt34 : Dias := ⟨60⟩
def umbralSubrogacionAusenciaDiasArt39 : Dias := ⟨3⟩
def maxAusenciaTemporalEjecutivoDiasArt39_1 : Dias := ⟨90⟩
def umbralPoblacionRuralNivel1Art45 : Nat := 100000
def umbralPoblacionRuralNivel2Art45 : Nat := 200000
def repParroquialesNivel1Art45 : Nat := 3
def repParroquialesNivel2Art45 : Nat := 5
def repParroquialesNivel3Art45 : Nat := 7
def plazoConvocatoriaColegioElectoralDiasArt46 : Dias := ⟨10⟩
def maxOcasionesConsecutivasColegioArt46 : Nat := 1
def jornadaSemanalConcejalHorasArt58 : Horas := ⟨40⟩
def periodoVicealcaldeAniosArt61 : Anios := ⟨2⟩
def votosRemocionJuntaParroquialArt67 : Nat := 4
def totalMiembrosJuntaParroquialArt67 : Nat := 5
def minPoblacionDistritoMetroBpsArt74 : PuntosBase := ⟨700⟩
def plazoRemisionPresidencialMetroDiasArt76 : Dias := ⟨10⟩
def plazoAsambleaMetroDiasArt76 : Dias := ⟨120⟩
def plazoCorteConstMetroDiasArt78 : Dias := ⟨45⟩
def plazoCorreccionMetroDiasArt78 : Dias := ⟨10⟩
def plazoSolicitudConsultaMetroDiasArt79 : Dias := ⟨15⟩
def plazoConvocatoriaConsultaMetroDiasArt79 : Dias := ⟨45⟩
def plazoEleccionesMetroDiasArt80 : Dias := ⟨45⟩
def minCantonesEleccionMetroArt80 : Nat := 2
def esperaNuevaConsultaMetroAniosArt81 : Anios := ⟨1⟩

-- Helper de mayoría calificada 2/3 y mayoría absoluta sin redondeo flotante
def alcanzaDosTercios (votosAFavor totalIntegrantes : Nat) : Bool :=
  totalIntegrantes > 0 && decide (votosAFavor * 3 ≥ totalIntegrantes * 2)

def alcanzaMayoriaAbsoluta (votosAFavor totalIntegrantes : Nat) : Bool :=
  totalIntegrantes > 0 && decide (votosAFavor * 2 > totalIntegrantes)

-- Título I (Arts. 5–9)
def autonomiaRespetaUnidadSinSecesionArt5 (respetaCaracterUnitario sinSecesion : Bool) : Bool :=
  respetaCaracterUnitario && sinSecesion

def prohibicionInterferenciaAutonomiaArt6 (existeActoInterferencia : Bool)
    (montoRecaudadoConvenio beneficioGad : CentavosUSD) : Bool × Bool :=
  let actoValido := !existeActoInterferencia
  let beneficioDentroTope := decide (beneficioGad.valor ≤
    aplicarPuntosBase montoRecaudadoConvenio.valor topeComisionRecaudacionTercerosBpsArt6)
  (actoValido, beneficioDentroTope)

def facultadNormativaGadTerritorialArt7 (nivel : NivelGadCootad) (inst : InstrumentoNormativoGad)
    (dentroCircunscripcionYCompetencias : Bool) : Bool :=
  dentroCircunscripcionYCompetencias &&
  match nivel, inst with
  | .parroquialRural, _ => false
  | _, .reglamentoAdministrativoParroquial => false
  | _, _ => true

def facultadNormativaParroquialRuralArt8 (inst : InstrumentoNormativoGad)
    (contravieneNormaSuperior dentroCompetencias : Bool) : Bool :=
  dentroCompetencias && !contravieneNormaSuperior &&
  match inst with
  | .acuerdoOResolucion => true
  | .reglamentoAdministrativoParroquial => true
  | _ => false

def esAutoridadEjecutivaGadArt9 (nivel : NivelGadCootad) (ejercePotestadPrivativa : Bool) : Bool :=
  ejercePotestadPrivativa &&
  match nivel with
  | _ => true

-- Título II (Arts. 10–27)
def clasificacionRegimenEspecialArt10 (r : RegimenEspecialArt72) : Bool :=
  match r with
  | .distritoMetropolitanoAutonomo => true
  | .circunscripcionIndigenaAfroMontubia => true
  | .consejoGobiernoGalapagos => true

def actoCreacionCircunscripcionValidoArt13 (cumpleConstitucionYCootad : Bool) : Bool :=
  cumpleConstitucionYCootad

def requisitosRegionConformacionArt15 (numProvincias : Nat) (continuidadTerritorial : Bool)
    (superficieKm2 poblacionRegion poblacionNacional territorioRegion territorioNacional : Nat) :
    Bool :=
  continuidadTerritorial &&
  decide (numProvincias ≥ minProvinciasRegionArt15) &&
  decide (superficieKm2 > minSuperficieRegionKm2Art15) &&
  decide (poblacionRegion > aplicarPuntosBase poblacionNacional minPoblacionRegionBpsArt15) &&
  decide (territorioRegion ≤ aplicarPuntosBase territorioNacional maxTerritorioRegionBpsArt15)

def procesoConformacionRegionEnPlazoArt16 (votosConsejo totalConsejo : Nat)
    (diasAsamblea diasCorte diasCorreccion diasSolicitudCne diasConvocatoriaCne : Dias)
    (votosConsultaAFavor votosConsultaValidos : Nat) : Bool × Bool × Bool :=
  let iniciativaValida := alcanzaDosTercios votosConsejo totalConsejo
  let plazosOrganos :=
    decide (diasAsamblea.valor ≤ plazoAsambleaLeyRegionDiasArt16.valor) &&
    decide (diasCorte.valor ≤ plazoCorteConstEstatutoDiasArt16.valor) &&
    decide (diasCorreccion.valor ≤ plazoCorreccionEstatutoDiasArt16.valor) &&
    decide (diasSolicitudCne.valor ≤ plazoSolicitudConsultaCneDiasArt16.valor) &&
    decide (diasConvocatoriaCne.valor ≤ plazoConvocatoriaCneRegionDiasArt16.valor)
  let consultaAprobada := alcanzaMayoriaAbsoluta votosConsultaAFavor votosConsultaValidos
  (iniciativaValida, plazosOrganos, consultaAprobada)

def iniciativaCreacionProvinciaArt18 (iniciativaPresidencial contieneLimitesCapitalYRequisitos : Bool) :
    Bool :=
  iniciativaPresidencial && contieneLimitesCapitalYRequisitos

def requisitosCreacionProvinciaArt19 (poblacionProvincia poblacionNacional extensionKm2 : Nat)
    (antiguedadCantones : Anios) (informesFavYConsultaFav : Bool) : Bool :=
  informesFavYConsultaFav &&
  decide (poblacionProvincia ≥ aplicarPuntosBase poblacionNacional minPoblacionProvinciaBpsArt19) &&
  decide (extensionKm2 ≥ minExtensionProvinciaKm2Art19) &&
  decide (antiguedadCantones.valor ≥ minAntiguedadCantonProvinciaAniosArt19.valor)

def iniciativaCreacionCantonArt21 (iniciativaPresidencial contieneLimitesCabeceraYRequisitos : Bool) :
    Bool :=
  iniciativaPresidencial && contieneLimitesCabeceraYRequisitos

def requisitosCreacionCantonArt22 (regimen : RegimenPoblacionalCantonArt22)
    (poblacionCanton poblacionCabecera : Nat) (antiguedadParroquia aniosParroquializacion : Anios)
    (anterior1830YPatrimonioCultural informesYConsultaFav : Bool) : Bool :=
  informesYConsultaFav &&
  decide (antiguedadParroquia.valor ≥ minAntiguedadParroquiaCantonAniosArt22.valor) &&
  match regimen with
  | .general =>
    decide (poblacionCanton ≥ minPoblacionCantonGeneralArt22) &&
    decide (poblacionCabecera ≥ minCabeceraCantonGeneralArt22)
  | .amazonicoOFronterizo =>
    decide (poblacionCanton ≥ minPoblacionCantonFronterizoAmazonicoArt22)
  | .historicoAnterior1830 =>
    anterior1830YPatrimonioCultural &&
    decide (poblacionCanton ≥ minPoblacionCantonHistoricoArt22) &&
    decide (aniosParroquializacion.valor ≥ minAniosParroquializacionHistoricaArt22.valor)

def fusionCantonesValidaArt23 (cantonesContiguos : Nat) (contiguos mayoriaAbsolutaConcejos : Bool)
    (diasElecciones : Dias) : Bool :=
  contiguos &&
  mayoriaAbsolutaConcejos &&
  decide (cantonesContiguos ≥ minCantonesFusionArt23) &&
  decide (diasElecciones.valor ≤ plazoEleccionesFusionCantonesDiasArt23.valor)

def competenciaParroquiaRuralOrdenanzaArt25 (esOrdenanzaMunicipalOMetropolitana
    esModificacion coordinadaConGadParroquial : Bool) : Bool :=
  esOrdenanzaMunicipalOMetropolitana && (!esModificacion || coordinadaConGadParroquial)

def requisitosCreacionParroquiaRuralArt26 (regimen : RegimenPoblacionalParroquiaArt26)
    (poblacionParroquia poblacionCabecera firmasCiudadanas totalCiudadanos : Nat)
    (edadMinimaFirmantes : Anios) (iniciativaCiudadana informesFavorables : Bool) : Bool :=
  let cumpleIniciativa := !iniciativaCiudadana ||
    (decide (edadMinimaFirmantes.valor ≥ edadMinimaFirmanteParroquiaAniosArt26.valor) &&
     decide (firmasCiudadanas ≥ aplicarPuntosBase totalCiudadanos minFirmasIniciativaParroquiaBpsArt26))
  let cumplePoblacion :=
    match regimen with
    | .general =>
      decide (poblacionParroquia ≥ minPoblacionParroquiaGeneralArt26) &&
      decide (poblacionCabecera ≥ minCabeceraParroquiaGeneralArt26)
    | .amazonicoOFronterizo =>
      decide (poblacionParroquia ≥ minPoblacionParroquiaAmazonicaFronterizaArt26)
    | .mayoritarioIndigenaAfroMontubio =>
      decide (poblacionParroquia ≥ minPoblacionParroquiaPueblosOZonaNoDelimitadaArt26)
    | .zonaNoDelimitadaConsulta =>
      decide (poblacionParroquia ≥ minPoblacionParroquiaPueblosOZonaNoDelimitadaArt26)
  informesFavorables && cumpleIniciativa && cumplePoblacion

def fusionParroquiasRuralesValidaArt27 (parroquiasContiguas : Nat)
    (contiguas mayoriaAbsolutaJuntas aprobacionConcejo : Bool) (diasElecciones : Dias) : Bool :=
  contiguas &&
  mayoriaAbsolutaJuntas &&
  aprobacionConcejo &&
  decide (parroquiasContiguas ≥ minParroquiasFusionArt27) &&
  decide (diasElecciones.valor ≤ plazoEleccionesFusionParroquiasDiasArt27.valor)

-- Título III (Arts. 29.1–71.1)
def competenciaSeguridadGadComplementariaArt29_1 (coordinadaYComplementaria
    invadeOrdenPublicoOSustituyePolicia : Bool) : Bool :=
  coordinadaYComplementaria && !invadeOrdenPublicoOSustituyePolicia

def diagnosticoSeguridadGadValidoArt29_2 (actualizado institucionalYParticipativo : Bool) : Bool :=
  actualizado && institucionalYParticipativo

def planSeguridadGadArticuladoArt29_3 (sustentadoEnDiagnostico articuladoNacionalYPdotYPoa : Bool) :
    Bool :=
  sustentadoEnDiagnostico && articuladoNacionalYPdotYPoa

def seguimientoEInformeSeguridadGadArt29_4 (mecanismoIntercambio informeAnualLegislativo : Bool) :
    Bool :=
  mecanismoIntercambio && informeAnualLegislativo

def competenciaExclusivaRegionalArt32 (dentroAmbitoRegional : Bool) : Bool :=
  dentroAmbitoRegional

def atribucionesYRemocionConsejoRegionalArt34 (votosRemocion totalConsejo : Nat)
    (diasLicencia : Dias) (enfermedadCatastroficaOCalamidad : Bool) : Bool × Bool :=
  (alcanzaDosTercios votosRemocion totalConsejo,
   enfermedadCatastroficaOCalamidad || decide (diasLicencia.valor ≤ maxLicenciasAcumuladasConsejoDiasArt34.valor))

def atribucionesConsejeroRegionalArt35 (vozYVoto rindeCuentas : Bool) : Bool :=
  vozYVoto && rindeCuentas

def atribucionGobernadorRegionalArt37 (esTributaria iniciativaPrivativa : Bool) : Bool :=
  !esTributaria || iniciativaPrivativa

def subrogacionYProhibicionVicegobernadorArt39 (diasAusencia : Dias)
    (ausenciaDefinitiva pronunciaLegalidadActosPropios : Bool) : Bool × Bool :=
  (ausenciaDefinitiva || decide (diasAusencia.valor > umbralSubrogacionAusenciaDiasArt39.valor),
   !pronunciaLegalidadActosPropios)

def ausenciaTemporalGobernadorArt39_1 (diasAusenciaContinua : Dias)
    (medidaProteccionPresencial : Bool) : Bool :=
  !medidaProteccionPresencial &&
  decide (diasAusenciaContinua.valor > maxAusenciaTemporalEjecutivoDiasArt39_1.valor)

def competenciaExclusivaProvincialArt42 (esVialUrbana : Bool) : Bool :=
  !esVialUrbana

def representanteCantonalConsejoProvincialArt44 (esAlcaldeODelegadoEstable : Bool) : Bool :=
  esAlcaldeODelegadoEstable

def representantesParroquialesConsejoProvincialArt45 (poblacionRural : Nat) : Nat :=
  if poblacionRural ≤ umbralPoblacionRuralNivel1Art45 then repParroquialesNivel1Art45
  else if poblacionRural ≤ umbralPoblacionRuralNivel2Art45 then repParroquialesNivel2Art45
  else repParroquialesNivel3Art45

def colegioElectoralParroquialProvincialArt46 (esGalapagos : Bool) (diasConvocatoriaCne : Dias)
    (ocasionesConsecutivas : Nat) (parroquiasInsuficientesAlternabilidad : Bool) : Bool × Bool :=
  (!esGalapagos && decide (diasConvocatoriaCne.valor ≤ plazoConvocatoriaColegioElectoralDiasArt46.valor),
   parroquiasInsuficientesAlternabilidad ||
     decide (ocasionesConsecutivas ≤ maxOcasionesConsecutivasColegioArt46))

def atribucionesYRemocionConsejoProvincialArt47 (votosRemocion totalConsejo : Nat)
    (diasLicencia : Dias) (enfermedadCatastroficaOCalamidad : Bool) : Bool × Bool :=
  (alcanzaDosTercios votosRemocion totalConsejo,
   enfermedadCatastroficaOCalamidad || decide (diasLicencia.valor ≤ maxLicenciasAcumuladasConsejoDiasArt34.valor))

def atribucionesConsejeroProvincialArt48 (vozYVoto rindeCuentas : Bool) : Bool :=
  vozYVoto && rindeCuentas

def atribucionPrefectoProvincialArt50 (esTributaria iniciativaPrivativa : Bool) : Bool :=
  !esTributaria || iniciativaPrivativa

def compatibilidadCargoViceprefectoArt51 (tiempoCompleto ejerceOtraFuncion esCatedraUniversitaria : Bool) :
    Bool :=
  tiempoCompleto && (!ejerceOtraFuncion || esCatedraUniversitaria)

def subrogacionYProhibicionViceprefectoArt52 (diasAusencia : Dias)
    (ausenciaDefinitiva pronunciaLegalidadActosPropios : Bool) : Bool × Bool :=
  (ausenciaDefinitiva || decide (diasAusencia.valor > umbralSubrogacionAusenciaDiasArt39.valor),
   !pronunciaLegalidadActosPropios)

def ausenciaTemporalPrefectoArt52_1 (diasAusenciaContinua : Dias)
    (medidaProteccionPresencial : Bool) : Bool :=
  !medidaProteccionPresencial &&
  decide (diasAusenciaContinua.valor > maxAusenciaTemporalEjecutivoDiasArt39_1.valor)

def competenciaExclusivaMunicipalArt55 (esRedVialEstatalNoDelegada respetaResolucionesAnt : Bool) :
    Bool :=
  !esRedVialEstatalNoDelegada && respetaResolucionesAnt

def atribucionesYRemocionConcejoMunicipalArt57 (votosRemocion totalConcejo : Nat)
    (diasLicencia : Dias) (enfermedadCatastroficaOCalamidad : Bool) : Bool × Bool :=
  (alcanzaDosTercios votosRemocion totalConcejo,
   enfermedadCatastroficaOCalamidad || decide (diasLicencia.valor ≤ maxLicenciasAcumuladasConsejoDiasArt34.valor))

def jornadaYAtribucionesConcejalMunicipalArt58 (horasSemanales : Horas)
    (horarioAtencionCiudadana fueroCorteProvincial : Bool) : Bool :=
  horarioAtencionCiudadana && fueroCorteProvincial &&
  decide (horasSemanales.valor ≥ jornadaSemanalConcejalHorasArt58.valor)

def atribucionAlcaldeMunicipalArt60 (esTributaria iniciativaPrivativa : Bool) : Bool :=
  !esTributaria || iniciativaPrivativa

def eleccionYPeriodoVicealcaldeArt61 (votosAFavor totalMiembros : Nat) (paridadPosible paridadCumplida : Bool)
    (aniosPeriodo : Anios) : Bool :=
  alcanzaMayoriaAbsoluta votosAFavor totalMiembros &&
  (!paridadPosible || paridadCumplida) &&
  decide (aniosPeriodo.valor ≤ periodoVicealcaldeAniosArt61.valor)

def subrogacionYProhibicionVicealcaldeArt62 (diasAusencia : Dias)
    (ausenciaDefinitiva pronunciaLegalidadActosPropios : Bool) : Bool × Bool :=
  (ausenciaDefinitiva || decide (diasAusencia.valor > umbralSubrogacionAusenciaDiasArt39.valor),
   !pronunciaLegalidadActosPropios)

def ausenciaTemporalAlcaldeArt62_1 (diasAusenciaContinua : Dias)
    (medidaProteccionPresencial : Bool) : Bool :=
  !medidaProteccionPresencial &&
  decide (diasAusenciaContinua.valor > maxAusenciaTemporalEjecutivoDiasArt39_1.valor)

def comiteSeguridadParroquialArt64_1 (participaComunidadYPolicia articulaConsejoMunicipal
    asumeOrdenPublicoEstatal : Bool) : Bool :=
  participaComunidadYPolicia && articulaConsejoMunicipal && !asumeOrdenPublicoEstatal

def competenciaExclusivaParroquialRuralArt65 (articuladaConCantonYProvincia : Bool) : Bool :=
  articuladaConCantonYProvincia

def atribucionesYRemocionJuntaParroquialArt67 (votosRemocion totalMiembros : Nat)
    (diasLicencia : Dias) (enfermedadCatastroficaOCalamidad : Bool) : Bool × Bool :=
  let remocionValida := decide (totalMiembros == totalMiembrosJuntaParroquialArt67) &&
    decide (votosRemocion ≥ votosRemocionJuntaParroquialArt67)
  let licenciaValida := enfermedadCatastroficaOCalamidad ||
    decide (diasLicencia.valor ≤ maxLicenciasAcumuladasConsejoDiasArt34.valor)
  (remocionValida, licenciaValida)

def atribucionesVocalJuntaParroquialArt68 (vozYVoto fiscalizaEjecutivo : Bool) : Bool :=
  vozYVoto && fiscalizaEjecutivo

def atribucionPresidenteJuntaParroquialArt70 (esSecretarioOTesorero concursoMeritos : Bool) : Bool :=
  esSecretarioOTesorero || concursoMeritos

def ausenciaTemporalPresidenteJuntaArt71_1 (diasAusenciaContinua : Dias)
    (medidaProteccionPresencial : Bool) : Bool :=
  !medidaProteccionPresencial &&
  decide (diasAusenciaContinua.valor > maxAusenciaTemporalEjecutivoDiasArt39_1.valor)

-- Título IV, Cap. I (Arts. 74–90): Distritos Metropolitanos Autónomos
def requisitoPoblacionDistritoMetropolitanoArt74 (conurbacion : Bool)
    (poblacionDistrito poblacionNacional : Nat) (escindeProvincia : Bool) : Bool :=
  conurbacion && !escindeProvincia &&
  decide (poblacionDistrito > aplicarPuntosBase poblacionNacional minPoblacionDistritoMetroBpsArt74)

def iniciativaDistritoMetropolitanoArt75 (votosAFavorConcejo totalMiembrosConcejo : Nat) : Bool :=
  alcanzaMayoriaAbsoluta votosAFavorConcejo totalMiembrosConcejo

def tramiteLeyDistritoMetropolitanoArt76 (diasRemisionPresidente diasAsamblea : Dias)
    (votosNegarOArchivar totalAsamblea : Nat) (modificaLimitesCantonales : Bool) : Bool × Bool :=
  let plazosYLimites := !modificaLimitesCantonales &&
    decide (diasRemisionPresidente.valor ≤ plazoRemisionPresidencialMetroDiasArt76.valor) &&
    decide (diasAsamblea.valor ≤ plazoAsambleaMetroDiasArt76.valor)
  (plazosYLimites, alcanzaDosTercios votosNegarOArchivar totalAsamblea)

def contenidoMinimoEstatutoMetropolitanoArt77 (denominacionSimbolosSede estructurasDesconcentradas
    participacionCiudadana : Bool) : Bool :=
  denominacionSimbolosSede && estructurasDesconcentradas && participacionCiudadana

def dictamenConstitucionalEstatutoMetroArt78 (diasPrimerDictamen diasCorreccion : Dias) : Bool :=
  decide (diasPrimerDictamen.valor ≤ plazoCorteConstMetroDiasArt78.valor) &&
  decide (diasCorreccion.valor ≤ plazoCorreccionMetroDiasArt78.valor)

def consultaPopularDistritoMetroEnPlazoArt79 (diasSolicitud diasConvocatoriaCne : Dias)
    (mismaFechaSiVariosCantones : Bool) : Bool :=
  mismaFechaSiVariosCantones &&
  decide (diasSolicitud.valor ≤ plazoSolicitudConsultaMetroDiasArt79.valor) &&
  decide (diasConvocatoriaCne.valor ≤ plazoConvocatoriaConsultaMetroDiasArt79.valor)

def vigenciaYEleccionesDistritoMetroArt80 (votosAFavor votosValidos cantonesIntegrantes : Nat)
    (diasConvocatoriaElecciones : Dias) : Bool × Bool :=
  let aprobada := alcanzaMayoriaAbsoluta votosAFavor votosValidos
  let requiereEleccion := decide (cantonesIntegrantes ≥ minCantonesEleccionMetroArt80)
  let eleccionValida := !requiereEleccion ||
    decide (diasConvocatoriaElecciones.valor ≤ plazoEleccionesMetroDiasArt80.valor)
  (aprobada, eleccionValida)

def nuevaConsultaDistritoMetroTrasAnioArt81 (aniosDesdeConsultaAnterior : Anios)
    (soloEnCantonNoAprobado : Bool) : Bool :=
  soloEnCantonNoAprobado &&
  decide (aniosDesdeConsultaAnterior.valor ≥ esperaNuevaConsultaMetroAniosArt81.valor)

def reformaEstatutoMetropolitanoValidaArt82 (sigueProcesoEstatuto dictamenFavorableCC : Bool) : Bool :=
  sigueProcesoEstatuto && dictamenFavorableCC

def competenciaGobiernoMetropolitanoArt85 (esCantonalOAsumidaProvincialRegional : Bool) : Bool :=
  esCantonalOAsumidaProvincialRegional

def atribucionesYRemocionConcejoMetropolitanoArt87 (votosRemocion totalConcejo : Nat)
    (diasLicencia : Dias) (enfermedadCatastroficaOCalamidad : Bool) : Bool × Bool :=
  (alcanzaDosTercios votosRemocion totalConcejo,
   enfermedadCatastroficaOCalamidad || decide (diasLicencia.valor ≤ maxLicenciasAcumuladasConsejoDiasArt34.valor))

def jornadaYAtribucionesConcejalMetroArt88 (horasSemanales : Horas)
    (horarioAtencionCiudadana fueroCorteProvincial : Bool) : Bool :=
  horarioAtencionCiudadana && fueroCorteProvincial &&
  decide (horasSemanales.valor ≥ jornadaSemanalConcejalHorasArt58.valor)

def atribucionAlcaldeMetropolitanoArt90 (esTributaria iniciativaPrivativa : Bool) : Bool :=
  !esTributaria || iniciativaPrivativa

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % del Bloque01 (0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2", categoria := .no_operativa, resumen := "Objetivos programáticos generales del COOTAD sobre autonomía, descentralización y equidad territorial.", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .no_operativa, resumen := "Fines teleológicos de los gobiernos autónomos descentralizados dentro de sus circunscripciones.", funcionesAsociadas := [] }
  , { unidadId := "art-5", categoria := .definicion, resumen := "Definición de autonomía política, administrativa y financiera, y prohibición absoluta de secesión o afectación a la unidad estatal.", funcionesAsociadas := ["autonomiaRespetaUnidadSinSecesionArt5"] }
  , { unidadId := "art-6", categoria := .regla_mixta, resumen := "Garantía de autonomía con prohibición de interferencia, nulidad y destitución, y tope del 10 % en convenios de recaudación para terceros.", funcionesAsociadas := ["prohibicionInterferenciaAutonomiaArt6"] }
  , { unidadId := "art-7", categoria := .regla_determinista, resumen := "Facultad normativa de consejos regionales y provinciales y concejos metropolitanos y municipales mediante ordenanzas, acuerdos y resoluciones.", funcionesAsociadas := ["facultadNormativaGadTerritorialArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "Facultad normativa de GAD parroquiales rurales mediante acuerdos, resoluciones y reglamentos administrativos subordinados.", funcionesAsociadas := ["facultadNormativaParroquialRuralArt8"] }
  , { unidadId := "art-9", categoria := .definicion, resumen := "Definición de facultad ejecutiva privativa de gobernadores, prefectos, alcaldes y presidentes de juntas parroquiales.", funcionesAsociadas := ["esAutoridadEjecutivaGadArt9"] }
  , { unidadId := "art-10", categoria := .definicion, resumen := "Organización territorial ordinaria en regiones, provincias, cantones y parroquias rurales y regímenes especiales.", funcionesAsociadas := ["clasificacionRegimenEspecialArt10"] }
  , { unidadId := "art-11", categoria := .no_operativa, resumen := "Principios programáticos y mandato de ley especial para la circunscripción territorial especial amazónica.", funcionesAsociadas := [] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Observancia rigurosa de requisitos de creación de circunscripciones territoriales bajo sanción de nulidad absoluta.", funcionesAsociadas := ["actoCreacionCircunscripcionValidoArt13"] }
  , { unidadId := "art-14", categoria := .definicion, resumen := "Definición conceptual de región como circunscripción conformada por provincias.", funcionesAsociadas := [] }
  , { unidadId := "art-15", categoria := .regla_mixta, resumen := "Requisitos de conformación regional: ≥ 2 provincias continuas, > 20 000 km², población > 5 % y territorio ≤ 20 % nacional.", funcionesAsociadas := ["requisitosRegionConformacionArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista, resumen := "Procedimiento y plazos de conformación regional: iniciativa 2/3, Asamblea 120d, CC 45d/10d, CNE 15d/45d y mayoría absoluta.", funcionesAsociadas := ["procesoConformacionRegionEnPlazoArt16"] }
  , { unidadId := "art-17", categoria := .definicion, resumen := "Definición de provincia como circunscripción territorial integrada por cantones.", funcionesAsociadas := [] }
  , { unidadId := "art-18", categoria := .regla_determinista, resumen := "Creación de provincias mediante ley de iniciativa privativa presidencial con delimitación, capital y requisitos.", funcionesAsociadas := ["iniciativaCreacionProvinciaArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Requisitos de creación provincial: población ≥ 3 % nacional, extensión ≥ 10 000 km², cantones ≥ 10 años, informes y consulta.", funcionesAsociadas := ["requisitosCreacionProvinciaArt19"] }
  , { unidadId := "art-20", categoria := .definicion, resumen := "Definición de cantón como circunscripción integrada por parroquias rurales y cabecera cantonal con parroquias urbanas.", funcionesAsociadas := [] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Creación de cantones mediante ley de iniciativa presidencial con límites, cabecera y verificación de requisitos.", funcionesAsociadas := ["iniciativaCreacionCantonArt21"] }
  , { unidadId := "art-22", categoria := .regla_derrotable, resumen := "Requisitos de cantonización: 50 000 hab. (12 000 cabecera), 10 años parroquia, y excepciones de 10 000 fronterizo/amazónico o 20 000 con 200 años históricos.", funcionesAsociadas := ["requisitosCreacionCantonArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Fusión de ≥ 2 cantones contiguos por mayoría absoluta de concejos, ley de fusión y elecciones en 45 días.", funcionesAsociadas := ["fusionCantonesValidaArt23"] }
  , { unidadId := "art-24", categoria := .definicion, resumen := "Definición de parroquia rural integrada a un cantón mediante ordenanza municipal o metropolitana.", funcionesAsociadas := [] }
  , { unidadId := "art-25", categoria := .regla_determinista, resumen := "Competencia del concejo municipal o metropolitano para crear o modificar parroquias rurales por ordenanza.", funcionesAsociadas := ["competenciaParroquiaRuralOrdenanzaArt25"] }
  , { unidadId := "art-26", categoria := .regla_derrotable, resumen := "Requisitos de parroquia rural: 10 000 hab. (2 000 cabecera), 10 % firmas ≥ 18 años, y excepciones de 2 000 (amazonía/frontera) o 5 000 hab.", funcionesAsociadas := ["requisitosCreacionParroquiaRuralArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Fusión de ≥ 2 parroquias rurales contiguas por mayoría absoluta de juntas, ordenanza del concejo y elecciones en 45 días.", funcionesAsociadas := ["fusionParroquiasRuralesValidaArt27"] }
  , { unidadId := "art-28", categoria := .definicion, resumen := "Enumeración taxativa de los niveles de gobiernos autónomos descentralizados y regímenes especiales.", funcionesAsociadas := [] }
  , { unidadId := "art-29", categoria := .definicion, resumen := "Tres funciones integradas de cada GAD: legislación y fiscalización, ejecución y administración, y participación ciudadana.", funcionesAsociadas := [] }
  , { unidadId := "art-29-innum-1", categoria := .regla_determinista, resumen := "Participación coordinada y complementaria de GAD en seguridad y convivencia sin invadir orden público ni mando policial.", funcionesAsociadas := ["competenciaSeguridadGadComplementariaArt29_1"] }
  , { unidadId := "art-29-innum-2", categoria := .regla_determinista, resumen := "Obligación de mantener diagnóstico actualizado territorial y participativo de seguridad y convivencia.", funcionesAsociadas := ["diagnosticoSeguridadGadValidoArt29_2"] }
  , { unidadId := "art-29-innum-3", categoria := .regla_determinista, resumen := "Formulación del Plan de Seguridad y Convivencia articulado con el Plan Nacional, PDOT, POA y presupuesto.", funcionesAsociadas := ["planSeguridadGadArticuladoArt29_3"] }
  , { unidadId := "art-29-innum-4", categoria := .regla_determinista, resumen := "Mecanismos de intercambio de información territorial e informe anual de cumplimiento del Plan al órgano legislativo.", funcionesAsociadas := ["seguimientoEInformeSeguridadGadArt29_4"] }
  , { unidadId := "art-30", categoria := .definicion, resumen := "Naturaleza jurídica de derecho público, autonomía, desconcentración y sede del GAD regional.", funcionesAsociadas := [] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Catálogo de competencias exclusivas del gobierno autónomo descentralizado regional.", funcionesAsociadas := ["competenciaExclusivaRegionalArt32"] }
  , { unidadId := "art-34", categoria := .regla_derrotable, resumen := "Atribuciones del consejo regional, remoción con voto de 2/3 y licencias acumuladas de hasta 60 días salvo enfermedad o calamidad.", funcionesAsociadas := ["atribucionesYRemocionConsejoRegionalArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "Responsabilidad, rendición de cuentas y atribuciones de los consejeros regionales.", funcionesAsociadas := ["atribucionesConsejeroRegionalArt35"] }
  , { unidadId := "art-36", categoria := .definicion, resumen := "Definición de gobernador regional como primera autoridad ejecutiva elegida por votación popular.", funcionesAsociadas := [] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Atribuciones del gobernador regional incluyendo iniciativa privativa de ordenanzas tributarias y voto dirimente.", funcionesAsociadas := ["atribucionGobernadorRegionalArt37"] }
  , { unidadId := "art-38", categoria := .definicion, resumen := "Definición de vicegobernador regional elegido por el consejo regional sin perder calidad de consejero.", funcionesAsociadas := [] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Subrogación del vicegobernador ante ausencia temporal mayor a 3 días y nulidad de pronunciamiento sobre actos propios.", funcionesAsociadas := ["subrogacionYProhibicionVicegobernadorArt39"] }
  , { unidadId := "art-39-1", categoria := .regla_derrotable, resumen := "Conversión automática a ausencia definitiva del gobernador tras 90 días continuos sin interrupción telemática salvo medida de protección.", funcionesAsociadas := ["ausenciaTemporalGobernadorArt39_1"] }
  , { unidadId := "art-40", categoria := .definicion, resumen := "Naturaleza jurídica, autonomía y sede en capital provincial del GAD provincial.", funcionesAsociadas := [] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Competencias exclusivas del GAD provincial con exclusión de vialidad urbana.", funcionesAsociadas := ["competenciaExclusivaProvincialArt42"] }
  , { unidadId := "art-43", categoria := .definicion, resumen := "Integración del consejo provincial con prefecto, viceprefecto, alcaldes o delegados y representantes parroquiales.", funcionesAsociadas := [] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Representación cantonal en consejo provincial por alcalde o concejal principal delegado estable.", funcionesAsociadas := ["representanteCantonalConsejoProvincialArt44"] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "Escala de 3, 5 o 7 representantes parroquiales rurales en consejo provincial según población rural de 100 000 y 200 000 habitantes.", funcionesAsociadas := ["representantesParroquialesConsejoProvincialArt45"] }
  , { unidadId := "art-46", categoria := .regla_derrotable, resumen := "Colegio electoral convocado por CNE en máximo 10 días para elegir representantes parroquiales sin reelección consecutiva salvo excepción.", funcionesAsociadas := ["colegioElectoralParroquialProvincialArt46"] }
  , { unidadId := "art-47", categoria := .regla_derrotable, resumen := "Atribuciones del consejo provincial, remoción por 2/3 partes y límite de 60 días de licencias salvo enfermedad o calamidad.", funcionesAsociadas := ["atribucionesYRemocionConsejoProvincialArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Responsabilidad, rendición de cuentas y atribuciones de los integrantes del consejo provincial.", funcionesAsociadas := ["atribucionesConsejeroProvincialArt48"] }
  , { unidadId := "art-49", categoria := .definicion, resumen := "Definición de prefecto provincial como primera autoridad ejecutiva elegida en binomio con el viceprefecto.", funcionesAsociadas := [] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Atribuciones del prefecto provincial incluyendo iniciativa privativa tributaria y coordinación provincial.", funcionesAsociadas := ["atribucionPrefectoProvincialArt50"] }
  , { unidadId := "art-51", categoria := .regla_derrotable, resumen := "Estatuto del viceprefecto provincial: tiempo completo e incompatibilidad con otra función salvo cátedra universitaria.", funcionesAsociadas := ["compatibilidadCargoViceprefectoArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista, resumen := "Subrogación del viceprefecto ante ausencia temporal mayor a 3 días y prohibición bajo nulidad de juzgar actos propios.", funcionesAsociadas := ["subrogacionYProhibicionViceprefectoArt52"] }
  , { unidadId := "art-52-1", categoria := .regla_derrotable, resumen := "Conversión automática a ausencia definitiva del prefecto tras 90 días continuos sin interrupción telemática salvo medida de protección.", funcionesAsociadas := ["ausenciaTemporalPrefectoArt52_1"] }
  , { unidadId := "art-53", categoria := .definicion, resumen := "Naturaleza jurídica, autonomía y sede en cabecera cantonal del GAD municipal.", funcionesAsociadas := [] }
  , { unidadId := "art-55", categoria := .regla_determinista, resumen := "Competencias exclusivas municipales y sujeción obligatoria a resoluciones técnicas y operativas de la ANT.", funcionesAsociadas := ["competenciaExclusivaMunicipalArt55"] }
  , { unidadId := "art-57", categoria := .regla_derrotable, resumen := "Atribuciones del concejo municipal, remoción por 2/3 y licencias de hasta 60 días salvo enfermedad catastrófica o calamidad.", funcionesAsociadas := ["atribucionesYRemocionConcejoMunicipalArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Atribuciones y deberes de concejales municipales, fuero de corte provincial y jornada de 40 horas semanales.", funcionesAsociadas := ["jornadaYAtribucionesConcejalMunicipalArt58"] }
  , { unidadId := "art-59", categoria := .definicion, resumen := "Definición de alcalde o alcaldesa como primera autoridad ejecutiva municipal elegida por votación popular.", funcionesAsociadas := [] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "Atribuciones del alcalde o alcaldesa municipal incluyendo iniciativa privativa tributaria y dirección administrativa.", funcionesAsociadas := ["atribucionAlcaldeMunicipalArt60"] }
  , { unidadId := "art-61", categoria := .regla_derrotable, resumen := "Elección de vicealcalde por mayoría absoluta del concejo respetando paridad y período de 2 años reelegible.", funcionesAsociadas := ["eleccionYPeriodoVicealcaldeArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "Subrogación del vicealcalde ante ausencia temporal mayor a 3 días y nulidad si se pronuncia sobre actos propios.", funcionesAsociadas := ["subrogacionYProhibicionVicealcaldeArt62"] }
  , { unidadId := "art-62-1", categoria := .regla_derrotable, resumen := "Conversión automática a ausencia definitiva del alcalde tras 90 días continuos sin interrupción telemática salvo medida de protección.", funcionesAsociadas := ["ausenciaTemporalAlcaldeArt62_1"] }
  , { unidadId := "art-63", categoria := .definicion, resumen := "Naturaleza jurídica, autonomía y sede en cabecera parroquial del GAD parroquial rural.", funcionesAsociadas := [] }
  , { unidadId := "art-64-1", categoria := .regla_determinista, resumen := "Conformación y funciones del Comité de Seguridad Ciudadana Parroquial articulado con el Consejo Municipal sin invadir orden público.", funcionesAsociadas := ["comiteSeguridadParroquialArt64_1"] }
  , { unidadId := "art-65", categoria := .regla_determinista, resumen := "Competencias exclusivas del GAD parroquial rural en coordinación cantonal y provincial.", funcionesAsociadas := ["competenciaExclusivaParroquialRuralArt65"] }
  , { unidadId := "art-67", categoria := .regla_derrotable, resumen := "Atribuciones de la junta parroquial rural, remoción con voto conforme de 4 de 5 miembros y licencias de hasta 60 días.", funcionesAsociadas := ["atribucionesYRemocionJuntaParroquialArt67"] }
  , { unidadId := "art-68", categoria := .regla_determinista, resumen := "Atribuciones de los vocales de la junta parroquial rural.", funcionesAsociadas := ["atribucionesVocalJuntaParroquialArt68"] }
  , { unidadId := "art-69", categoria := .definicion, resumen := "Definición de presidente o presidenta de la junta parroquial rural como primera autoridad ejecutiva.", funcionesAsociadas := [] }
  , { unidadId := "art-70", categoria := .regla_derrotable, resumen := "Atribuciones del presidente de junta parroquial rural y libre designación de secretario y tesorero sin concurso de méritos.", funcionesAsociadas := ["atribucionPresidenteJuntaParroquialArt70"] }
  , { unidadId := "art-71-1", categoria := .regla_derrotable, resumen := "Conversión automática a ausencia definitiva del presidente parroquial tras 90 días continuos sin interrupción telemática salvo medida de protección.", funcionesAsociadas := ["ausenciaTemporalPresidenteJuntaArt71_1"] }
  , { unidadId := "art-72", categoria := .definicion, resumen := "Definición y tipos de regímenes especiales por población, razones étnico-culturales o conservación ambiental.", funcionesAsociadas := [] }
  , { unidadId := "art-73", categoria := .definicion, resumen := "Definición y alcance competencial de los distritos metropolitanos autónomos.", funcionesAsociadas := [] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "Requisito de población superior al 7 % de la población nacional y conurbación para constituir distrito metropolitano sin escindir provincia.", funcionesAsociadas := ["requisitoPoblacionDistritoMetropolitanoArt74"] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "Iniciativa municipal por mayoría absoluta de los concejos para conformar distrito metropolitano autónomo.", funcionesAsociadas := ["iniciativaDistritoMetropolitanoArt75"] }
  , { unidadId := "art-76", categoria := .regla_determinista, resumen := "Proyecto de ley de distrito metropolitano: remisión presidencial en 10d, aprobación Asamblea en 120d y archivo con 2/3.", funcionesAsociadas := ["tramiteLeyDistritoMetropolitanoArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "Contenido mínimo obligatorio del estatuto de autonomía del gobierno metropolitano.", funcionesAsociadas := ["contenidoMinimoEstatutoMetropolitanoArt77"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "Dictamen constitucional del estatuto metropolitano por la Corte Constitucional en 45 días y 10 días para correcciones.", funcionesAsociadas := ["dictamenConstitucionalEstatutoMetroArt78"] }
  , { unidadId := "art-79", categoria := .regla_determinista, resumen := "Solicitud al CNE en 15 días y convocatoria de consulta popular metropolitana en 45 días en la misma fecha.", funcionesAsociadas := ["consultaPopularDistritoMetroEnPlazoArt79"] }
  , { unidadId := "art-80", categoria := .regla_determinista, resumen := "Vigencia por mayoría absoluta en cada cantón y convocatoria a elecciones en 45 días si concurren 2 o más cantones.", funcionesAsociadas := ["vigenciaYEleccionesDistritoMetroArt80"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Nueva consulta popular en cantón no aprobado solo después de 1 año desde la consulta anterior.", funcionesAsociadas := ["nuevaConsultaDistritoMetroTrasAnioArt81"] }
  , { unidadId := "art-82", categoria := .regla_determinista, resumen := "Reforma del estatuto metropolitano sujeta al procedimiento estatutario y dictamen favorable de la Corte Constitucional.", funcionesAsociadas := ["reformaEstatutoMetropolitanoValidaArt82"] }
  , { unidadId := "art-83", categoria := .definicion, resumen := "Naturaleza jurídica de gobierno único metropolitano autónomo y pertenencia territorial a la provincia.", funcionesAsociadas := [] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Competencias del gobierno del distrito metropolitano autónomo.", funcionesAsociadas := ["competenciaGobiernoMetropolitanoArt85"] }
  , { unidadId := "art-87", categoria := .regla_derrotable, resumen := "Atribuciones del concejo metropolitano, remoción por 2/3 y licencias de hasta 60 días salvo enfermedad o calamidad.", funcionesAsociadas := ["atribucionesYRemocionConcejoMetropolitanoArt87"] }
  , { unidadId := "art-88", categoria := .regla_determinista, resumen := "Atribuciones de concejales metropolitanos, fuero de corte provincial y jornada de 40 horas semanales.", funcionesAsociadas := ["jornadaYAtribucionesConcejalMetroArt88"] }
  , { unidadId := "art-89", categoria := .definicion, resumen := "Definición de alcalde o alcaldesa metropolitano como primera autoridad ejecutiva elegida por votación popular.", funcionesAsociadas := [] }
  , { unidadId := "art-90", categoria := .regla_determinista, resumen := "Atribuciones del alcalde o alcaldesa metropolitano incluyendo iniciativa privativa tributaria y coordinación distrital.", funcionesAsociadas := ["atribucionAlcaldeMetropolitanoArt90"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cootad_b1_parroquias_rurales_sin_ordenanza_art7 :
    ∀ (inst : InstrumentoNormativoGad) (dc : Bool),
      facultadNormativaGadTerritorialArt7 .parroquialRural inst dc = false := by
  intro inst dc
  unfold facultadNormativaGadTerritorialArt7
  simp

theorem thm_cootad_b1_creacion_region_exige_continuidad_y_min_dos_provincias_art15 :
    ∀ (np sup pr pn tr tn : Nat),
      (np < 2) →
      requisitosRegionConformacionArt15 np false sup pr pn tr tn = false ∧
      requisitosRegionConformacionArt15 np true sup pr pn tr tn = false := by
  intro np sup pr pn tr tn hnp
  constructor
  · rfl
  · unfold requisitosRegionConformacionArt15 minProvinciasRegionArt15
    have h : decide (np ≥ 2) = false := by
      simp only [decide_eq_false_iff_not]
      omega
    simp [h]

theorem thm_cootad_b1_monotonia_representantes_parroquiales_art45 :
    ∀ (p1 p2 : Nat),
      p1 ≤ p2 →
      representantesParroquialesConsejoProvincialArt45 p1 ≤
      representantesParroquialesConsejoProvincialArt45 p2 := by
  intro p1 p2 hp
  unfold representantesParroquialesConsejoProvincialArt45
    umbralPoblacionRuralNivel1Art45 umbralPoblacionRuralNivel2Art45
    repParroquialesNivel1Art45 repParroquialesNivel2Art45 repParroquialesNivel3Art45
  split <;> split <;> (try split) <;> (try split) <;> omega

theorem thm_cootad_b1_subrogacion_ejecutivo_siempre_desde_cuatro_dias_art39_art52_art62 :
    ∀ (d : Dias) (pron : Bool),
      d.valor > 3 →
      (subrogacionYProhibicionVicegobernadorArt39 d false pron).1 = true ∧
      (subrogacionYProhibicionViceprefectoArt52 d false pron).1 = true ∧
      (subrogacionYProhibicionVicealcaldeArt62 d false pron).1 = true := by
  intro d pron hd
  unfold subrogacionYProhibicionVicegobernadorArt39
    subrogacionYProhibicionViceprefectoArt52
    subrogacionYProhibicionVicealcaldeArt62
    umbralSubrogacionAusenciaDiasArt39
  have h : decide (d.valor > 3) = true := by
    simp only [decide_eq_true_eq]
    exact hd
  simp [h]

theorem thm_cootad_b1_ausencia_90_dias_con_proteccion_presencial_no_caduca_art39_1 :
    ∀ (d : Dias),
      ausenciaTemporalGobernadorArt39_1 d true = false ∧
      ausenciaTemporalPrefectoArt52_1 d true = false ∧
      ausenciaTemporalAlcaldeArt62_1 d true = false ∧
      ausenciaTemporalPresidenteJuntaArt71_1 d true = false := by
  intro d
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem thm_cootad_b1_seguridad_gad_prohibe_invadir_orden_publico_art29_1 :
    ∀ (coord : Bool),
      competenciaSeguridadGadComplementariaArt29_1 coord true = false := by
  intro coord
  cases coord <;> rfl

theorem thm_cootad_b1_distrito_metropolitano_prohibe_escision_provincial_art74 :
    ∀ (conurb : Bool) (pd pn : Nat),
      requisitoPoblacionDistritoMetropolitanoArt74 conurb pd pn true = false := by
  intro conurb pd pn
  cases conurb <;> rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    autonomiaRespetaUnidadSinSecesionArt5 true true = true ∧
    prohibicionInterferenciaAutonomiaArt6 false ⟨10000⟩ ⟨999⟩ = (true, true) ∧
    prohibicionInterferenciaAutonomiaArt6 false ⟨10000⟩ ⟨1000⟩ = (true, true) ∧
    prohibicionInterferenciaAutonomiaArt6 false ⟨10000⟩ ⟨1001⟩ = (true, false) ∧
    facultadNormativaGadTerritorialArt7 .municipal .ordenanzaMunicipalOMetropolitana true = true ∧
    facultadNormativaParroquialRuralArt8 .acuerdoOResolucion false true = true ∧
    esAutoridadEjecutivaGadArt9 .regional true = true ∧
    clasificacionRegimenEspecialArt10 .consejoGobiernoGalapagos = true ∧
    actoCreacionCircunscripcionValidoArt13 true = true ∧
    requisitosRegionConformacionArt15 1 true 20001 501 10000 2000 10000 = false ∧
    requisitosRegionConformacionArt15 2 true 20000 501 10000 2000 10000 = false ∧
    requisitosRegionConformacionArt15 2 true 20001 500 10000 2000 10000 = false ∧
    requisitosRegionConformacionArt15 2 true 20001 501 10000 2001 10000 = false ∧
    requisitosRegionConformacionArt15 2 true 20001 501 10000 2000 10000 = true ∧
    requisitosRegionConformacionArt15 3 true 20002 502 10000 1999 10000 = true := by
  decide

example :
    procesoConformacionRegionEnPlazoArt16 1 3 ⟨120⟩ ⟨45⟩ ⟨10⟩ ⟨15⟩ ⟨45⟩ 5 10 = (false, true, false) ∧
    procesoConformacionRegionEnPlazoArt16 2 3 ⟨120⟩ ⟨45⟩ ⟨10⟩ ⟨15⟩ ⟨45⟩ 6 10 = (true, true, true) ∧
    procesoConformacionRegionEnPlazoArt16 2 3 ⟨121⟩ ⟨45⟩ ⟨10⟩ ⟨15⟩ ⟨45⟩ 6 10 = (true, false, true) ∧
    procesoConformacionRegionEnPlazoArt16 2 3 ⟨120⟩ ⟨46⟩ ⟨10⟩ ⟨15⟩ ⟨45⟩ 6 10 = (true, false, true) ∧
    procesoConformacionRegionEnPlazoArt16 2 3 ⟨120⟩ ⟨45⟩ ⟨11⟩ ⟨15⟩ ⟨45⟩ 6 10 = (true, false, true) ∧
    procesoConformacionRegionEnPlazoArt16 2 3 ⟨120⟩ ⟨45⟩ ⟨10⟩ ⟨16⟩ ⟨45⟩ 6 10 = (true, false, true) ∧
    procesoConformacionRegionEnPlazoArt16 2 3 ⟨120⟩ ⟨45⟩ ⟨10⟩ ⟨15⟩ ⟨46⟩ 6 10 = (true, false, true) ∧
    iniciativaCreacionProvinciaArt18 true true = true ∧
    requisitosCreacionProvinciaArt19 299 10000 10000 ⟨10⟩ true = false ∧
    requisitosCreacionProvinciaArt19 300 10000 9999 ⟨10⟩ true = false ∧
    requisitosCreacionProvinciaArt19 300 10000 10000 ⟨9⟩ true = false ∧
    requisitosCreacionProvinciaArt19 300 10000 10000 ⟨10⟩ true = true ∧
    requisitosCreacionProvinciaArt19 301 10000 10001 ⟨11⟩ true = true ∧
    iniciativaCreacionCantonArt21 true true = true := by
  decide

example :
    requisitosCreacionCantonArt22 .general 49999 12000 ⟨10⟩ ⟨0⟩ false true = false ∧
    requisitosCreacionCantonArt22 .general 50000 11999 ⟨10⟩ ⟨0⟩ false true = false ∧
    requisitosCreacionCantonArt22 .general 50000 12000 ⟨9⟩ ⟨0⟩ false true = false ∧
    requisitosCreacionCantonArt22 .general 50000 12000 ⟨10⟩ ⟨0⟩ false true = true ∧
    requisitosCreacionCantonArt22 .amazonicoOFronterizo 9999 0 ⟨10⟩ ⟨0⟩ false true = false ∧
    requisitosCreacionCantonArt22 .amazonicoOFronterizo 10000 0 ⟨10⟩ ⟨0⟩ false true = true ∧
    requisitosCreacionCantonArt22 .historicoAnterior1830 19999 0 ⟨10⟩ ⟨200⟩ true true = false ∧
    requisitosCreacionCantonArt22 .historicoAnterior1830 20000 0 ⟨10⟩ ⟨199⟩ true true = false ∧
    requisitosCreacionCantonArt22 .historicoAnterior1830 20000 0 ⟨10⟩ ⟨200⟩ true true = true ∧
    fusionCantonesValidaArt23 1 true true ⟨45⟩ = false ∧
    fusionCantonesValidaArt23 2 true true ⟨45⟩ = true ∧
    fusionCantonesValidaArt23 2 true true ⟨46⟩ = false ∧
    competenciaParroquiaRuralOrdenanzaArt25 true true true = true := by
  decide

example :
    requisitosCreacionParroquiaRuralArt26 .general 9999 2000 1000 10000 ⟨18⟩ true true = false ∧
    requisitosCreacionParroquiaRuralArt26 .general 10000 1999 1000 10000 ⟨18⟩ true true = false ∧
    requisitosCreacionParroquiaRuralArt26 .general 10000 2000 999 10000 ⟨18⟩ true true = false ∧
    requisitosCreacionParroquiaRuralArt26 .general 10000 2000 1000 10000 ⟨17⟩ true true = false ∧
    requisitosCreacionParroquiaRuralArt26 .general 10000 2000 1000 10000 ⟨18⟩ true true = true ∧
    requisitosCreacionParroquiaRuralArt26 .amazonicoOFronterizo 1999 0 0 0 ⟨0⟩ false true = false ∧
    requisitosCreacionParroquiaRuralArt26 .amazonicoOFronterizo 2000 0 0 0 ⟨0⟩ false true = true ∧
    requisitosCreacionParroquiaRuralArt26 .mayoritarioIndigenaAfroMontubio 4999 0 0 0 ⟨0⟩ false true = false ∧
    requisitosCreacionParroquiaRuralArt26 .mayoritarioIndigenaAfroMontubio 5000 0 0 0 ⟨0⟩ false true = true ∧
    fusionParroquiasRuralesValidaArt27 1 true true true ⟨45⟩ = false ∧
    fusionParroquiasRuralesValidaArt27 2 true true true ⟨45⟩ = true ∧
    fusionParroquiasRuralesValidaArt27 2 true true true ⟨46⟩ = false ∧
    competenciaSeguridadGadComplementariaArt29_1 true false = true ∧
    diagnosticoSeguridadGadValidoArt29_2 true true = true ∧
    planSeguridadGadArticuladoArt29_3 true true = true ∧
    seguimientoEInformeSeguridadGadArt29_4 true true = true := by
  decide

example :
    competenciaExclusivaRegionalArt32 true = true ∧
    atribucionesYRemocionConsejoRegionalArt34 1 3 ⟨59⟩ false = (false, true) ∧
    atribucionesYRemocionConsejoRegionalArt34 2 3 ⟨60⟩ false = (true, true) ∧
    atribucionesYRemocionConsejoRegionalArt34 2 3 ⟨61⟩ false = (true, false) ∧
    atribucionesConsejeroRegionalArt35 true true = true ∧
    atribucionGobernadorRegionalArt37 true true = true ∧
    subrogacionYProhibicionVicegobernadorArt39 ⟨2⟩ false false = (false, true) ∧
    subrogacionYProhibicionVicegobernadorArt39 ⟨3⟩ false false = (false, true) ∧
    subrogacionYProhibicionVicegobernadorArt39 ⟨4⟩ false false = (true, true) ∧
    ausenciaTemporalGobernadorArt39_1 ⟨89⟩ false = false ∧
    ausenciaTemporalGobernadorArt39_1 ⟨90⟩ false = false ∧
    ausenciaTemporalGobernadorArt39_1 ⟨91⟩ false = true ∧
    competenciaExclusivaProvincialArt42 false = true ∧
    representanteCantonalConsejoProvincialArt44 true = true ∧
    representantesParroquialesConsejoProvincialArt45 99999 = 3 ∧
    representantesParroquialesConsejoProvincialArt45 100000 = 3 ∧
    representantesParroquialesConsejoProvincialArt45 100001 = 5 ∧
    representantesParroquialesConsejoProvincialArt45 199999 = 5 ∧
    representantesParroquialesConsejoProvincialArt45 200000 = 5 ∧
    representantesParroquialesConsejoProvincialArt45 200001 = 7 ∧
    colegioElectoralParroquialProvincialArt46 false ⟨9⟩ 1 false = (true, true) ∧
    colegioElectoralParroquialProvincialArt46 false ⟨10⟩ 2 false = (true, false) ∧
    colegioElectoralParroquialProvincialArt46 false ⟨10⟩ 2 true = (true, true) ∧
    colegioElectoralParroquialProvincialArt46 false ⟨11⟩ 1 false = (false, true) := by
  decide

example :
    atribucionesYRemocionConsejoProvincialArt47 2 3 ⟨60⟩ false = (true, true) ∧
    atribucionesConsejeroProvincialArt48 true true = true ∧
    atribucionPrefectoProvincialArt50 true true = true ∧
    compatibilidadCargoViceprefectoArt51 true true true = true ∧
    subrogacionYProhibicionViceprefectoArt52 ⟨3⟩ false false = (false, true) ∧
    subrogacionYProhibicionViceprefectoArt52 ⟨4⟩ false false = (true, true) ∧
    ausenciaTemporalPrefectoArt52_1 ⟨90⟩ false = false ∧
    ausenciaTemporalPrefectoArt52_1 ⟨91⟩ false = true ∧
    competenciaExclusivaMunicipalArt55 false true = true ∧
    atribucionesYRemocionConcejoMunicipalArt57 2 3 ⟨60⟩ false = (true, true) ∧
    jornadaYAtribucionesConcejalMunicipalArt58 ⟨39⟩ true true = false ∧
    jornadaYAtribucionesConcejalMunicipalArt58 ⟨40⟩ true true = true ∧
    jornadaYAtribucionesConcejalMunicipalArt58 ⟨41⟩ true true = true ∧
    atribucionAlcaldeMunicipalArt60 true true = true ∧
    eleccionYPeriodoVicealcaldeArt61 6 10 true true ⟨1⟩ = true ∧
    eleccionYPeriodoVicealcaldeArt61 6 10 true true ⟨2⟩ = true ∧
    eleccionYPeriodoVicealcaldeArt61 6 10 true true ⟨3⟩ = false ∧
    subrogacionYProhibicionVicealcaldeArt62 ⟨3⟩ false false = (false, true) ∧
    subrogacionYProhibicionVicealcaldeArt62 ⟨4⟩ false false = (true, true) ∧
    ausenciaTemporalAlcaldeArt62_1 ⟨90⟩ false = false ∧
    ausenciaTemporalAlcaldeArt62_1 ⟨91⟩ false = true := by
  decide

example :
    comiteSeguridadParroquialArt64_1 true true false = true ∧
    competenciaExclusivaParroquialRuralArt65 true = true ∧
    atribucionesYRemocionJuntaParroquialArt67 3 5 ⟨60⟩ false = (false, true) ∧
    atribucionesYRemocionJuntaParroquialArt67 4 5 ⟨60⟩ false = (true, true) ∧
    atribucionesYRemocionJuntaParroquialArt67 4 4 ⟨60⟩ false = (false, true) ∧
    atribucionesYRemocionJuntaParroquialArt67 4 6 ⟨60⟩ false = (false, true) ∧
    atribucionesVocalJuntaParroquialArt68 true true = true ∧
    atribucionPresidenteJuntaParroquialArt70 true false = true ∧
    ausenciaTemporalPresidenteJuntaArt71_1 ⟨90⟩ false = false ∧
    ausenciaTemporalPresidenteJuntaArt71_1 ⟨91⟩ false = true ∧
    requisitoPoblacionDistritoMetropolitanoArt74 true 700 10000 false = false ∧
    requisitoPoblacionDistritoMetropolitanoArt74 true 701 10000 false = true ∧
    iniciativaDistritoMetropolitanoArt75 6 10 = true ∧
    tramiteLeyDistritoMetropolitanoArt76 ⟨9⟩ ⟨119⟩ 2 3 false = (true, true) ∧
    tramiteLeyDistritoMetropolitanoArt76 ⟨10⟩ ⟨120⟩ 2 3 false = (true, true) ∧
    tramiteLeyDistritoMetropolitanoArt76 ⟨11⟩ ⟨120⟩ 2 3 false = (false, true) ∧
    tramiteLeyDistritoMetropolitanoArt76 ⟨10⟩ ⟨121⟩ 2 3 false = (false, true) ∧
    contenidoMinimoEstatutoMetropolitanoArt77 true true true = true ∧
    dictamenConstitucionalEstatutoMetroArt78 ⟨44⟩ ⟨9⟩ = true ∧
    dictamenConstitucionalEstatutoMetroArt78 ⟨45⟩ ⟨10⟩ = true ∧
    dictamenConstitucionalEstatutoMetroArt78 ⟨46⟩ ⟨10⟩ = false ∧
    dictamenConstitucionalEstatutoMetroArt78 ⟨45⟩ ⟨11⟩ = false := by
  decide

example :
    consultaPopularDistritoMetroEnPlazoArt79 ⟨14⟩ ⟨44⟩ true = true ∧
    consultaPopularDistritoMetroEnPlazoArt79 ⟨15⟩ ⟨45⟩ true = true ∧
    consultaPopularDistritoMetroEnPlazoArt79 ⟨16⟩ ⟨45⟩ true = false ∧
    consultaPopularDistritoMetroEnPlazoArt79 ⟨15⟩ ⟨46⟩ true = false ∧
    vigenciaYEleccionesDistritoMetroArt80 6 10 1 ⟨100⟩ = (true, true) ∧
    vigenciaYEleccionesDistritoMetroArt80 6 10 2 ⟨45⟩ = (true, true) ∧
    vigenciaYEleccionesDistritoMetroArt80 6 10 2 ⟨46⟩ = (true, false) ∧
    nuevaConsultaDistritoMetroTrasAnioArt81 ⟨0⟩ true = false ∧
    nuevaConsultaDistritoMetroTrasAnioArt81 ⟨1⟩ true = true ∧
    nuevaConsultaDistritoMetroTrasAnioArt81 ⟨2⟩ true = true ∧
    reformaEstatutoMetropolitanoValidaArt82 true true = true ∧
    competenciaGobiernoMetropolitanoArt85 true = true ∧
    atribucionesYRemocionConcejoMetropolitanoArt87 2 3 ⟨60⟩ false = (true, true) ∧
    jornadaYAtribucionesConcejalMetroArt88 ⟨39⟩ true true = false ∧
    jornadaYAtribucionesConcejalMetroArt88 ⟨40⟩ true true = true ∧
    atribucionAlcaldeMetropolitanoArt90 true true = true := by
  decide

end LeyesEc.Fase7B.NivelA.COOTAD.Bloque01
