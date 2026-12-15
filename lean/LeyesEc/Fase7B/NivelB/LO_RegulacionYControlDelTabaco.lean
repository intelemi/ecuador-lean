import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_RegulacionYControlDelTabaco

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para la Regulación y Control del Tabaco**
(R.O. 497, 22-07-2011; 59/59 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Modela:
  - Título Preliminar y Título I (Arts. 1–13): objeto, ámbito territorial obligatorio derrotado por
    uso en manifestaciones ancestrales, competencias ASN (12 literales), coordinación ministerial,
    SRI/SENAE, currículo educativo y campañas de prevención.
  - Título II (Arts. 14–20): prohibición de venta a y por menores de 18 años, lugares prohibidos,
    4 restricciones comerciales, distribución gratuita prohibida, empaquetado (60 % pictogramas en
    caras principales, 70 % info sanitaria lateral, mínimo 10 unidades o 10 gramos, castellano,
    rotación anual), publicidad prohibida salvo interior exclusivo ≥ 18 años o envío directo
    solicitado por adulto, y prohibición de etiquetado engañoso.
  - Título III–IV (Arts. 21–26): espacios 100 % libres de humo (techo + ≥ 30 % perímetro cerrado,
    excepción educación superior abierta señalizada), exención del propietario solo si adoptó
    medidas y notificó, excepción de hasta 10 % de habitaciones de alojamiento, señalización con
    teléfono de denuncia, participación ciudadana y línea gratuita.
  - Título V (Arts. 27–41): sanciones administrativas escalonadas (multas en SBU y clausuras 1–8
    y 15 días con inmunidad de clausura para salud/educación/sector público, multa 25 % SBU al
    fumador en espacio libre de humo, incautación en empaquetado, coactiva y destino exclusivo al
    Programa de Control del Tabaquismo).
  - Disposiciones Generales (1–7), Derogatorias (1–3), Transitorias (1–7, incluyendo la anomalía
    textual de DT3: `"trescientos días (360)"`) y Disposición Final Única.
-/

namespace LeyesEc.Fase7B.NivelB.LO_RegulacionYControlDelTabaco

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (59/59 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-la-regulacion-y-control-del-tabaco"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 59
  , fechaVigenciaDesde := 20110722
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-general-sexta"
  , "disposicion-general-septima"
  , "disposicion-derogatoria-primera"
  , "disposicion-derogatoria-segunda"
  , "disposicion-derogatoria-tercera"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive LugarProhibidoVentaArt15 where
  | centroCuidadoInfantil
  | institucionEducativa
  | establecimientoSaludOFarmacia
  | escenarioDeportivoArtisticoCultural
  | dependenciaPublica
  | espacioRecreacionNNA
  | establecimientoComercialGeneral
  deriving DecidableEq, Repr, BEq

inductive TipoEspacioArt21 where
  | institucionPublicaCerrada
  | lugarTrabajoOAtencionPublicoCerrado
  | saludOEducacionGeneral
  | educacionSuperiorAbiertaSenalizada
  | transportePublico
  | ambienteDeportivoCerrado
  | otroAbiertoPrivadoNoDeclarado
  deriving DecidableEq, Repr, BEq

inductive TipoEntidadEstablecimientoArt32 where
  | privadoComercial
  | institucionSalud
  | institucionEducativa
  | organismoSectorPublico
  deriving DecidableEq, Repr, BEq

inductive GradoReincidenciaSancion where
  | primeraInfraccion
  | primeraReincidencia
  | segundaReincidencia
  | reincidenciaUlterior
  deriving DecidableEq, Repr, BEq

inductive TipoCanalPublicidadArt19 where
  | medioComunicacionMasiva
  | patrocinioDeportivoCulturalSocial
  | interiorLugarVentaExclusivoAdultos
  | envioDirectoAdultoSolicitadoPorEscrito
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt2ManifestacionAncestral : FormalisationBoundary :=
  { unidadId := "art-2"
  , conceptoIndeterminado :=
      "Uso del tabaco en manifestaciones ancestrales excluido del régimen restrictivo"
  , motivoAbstencion :=
      "La calificación cultural de autenticidad de una manifestación ancestral requiere apreciación antropológica."
  , autoridadInterprete :=
      "Autoridad Sanitaria Nacional y autoridades constitucionales de pueblos y nacionalidades"
  }

def fronteraArt20EtiquetadoEnganoso : FormalisationBoundary :=
  { unidadId := "art-20"
  , conceptoIndeterminado :=
      "Promoción falsa, equívoca o engañosa que cree la impresión de menor nocividad"
  , motivoAbstencion :=
      "La evaluación semiótica y comercial de términos o signos figurativos engañosos es casuística."
  , autoridadInterprete :=
      "Autoridad Sanitaria Nacional"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2–13: Ámbito, competencias institucionales y prevención
def sujetaALeyArt2 (enTerritorioNacional esManifestacionAncestral : Bool) : Bool :=
  enTerritorioNacional && !esManifestacionAncestral

def autoridadFormulaPoliticasArt3 (esASN : Bool) : Bool := esASN
def educacionYSaludPrevienenArt4 (coordinaMinEducacionSalud : Bool) : Bool := coordinaMinEducacionSalud
def cadenaProductivaControladaArt5 (ambienteIndustriasAgricultura : Bool) : Bool := ambienteIndustriasAgricultura
def controlTributarioYAduaneroArt6 (controlSriSenae : Bool) : Bool := controlSriSenae
def vigilanciaControlCoordinadaArt7 (asnSeguridadPoliciaGad : Bool) : Bool := asnSeguridadPoliciaGad
def ejecucionActividadesAsnArt8 (sinPerjuicioOtrasEntidades : Bool) : Bool := sinPerjuicioOtrasEntidades
def coordinacionSociedadCivilArt9 (coordinaPublicoPrivadoSociedad : Bool) : Bool := coordinaPublicoPrivadoSociedad

def totalCompetenciasAsnArt10 : Nat := 12

def catalogoCompetenciasAsnArt10 (competencias : Nat) (facultadAduanasFronteras : Bool) : Bool :=
  decide (competencias ≥ totalCompetenciasAsnArt10) && facultadAduanasFronteras

def programaControlTabacoPriorizaNnaArt11 (priorizaNNA : Bool) : Bool := priorizaNNA
def ejesTransversalesCurriculoArt12 (enCurriculoEducativo : Bool) : Bool := enCurriculoEducativo
def campanasPrevencionTabaquismoArt13 (priorizaTrabajadoresNinezJuventud : Bool) : Bool := priorizaTrabajadoresNinezJuventud

-- Art. 14–17: Comercialización y prohibiciones (18 años)
def edadMinimaVentaArt14 : Anios := ⟨18⟩

def ventaPermitidaPorEdadArt14 (edadComprador edadVendedor : Anios) : Bool :=
  decide (edadComprador.valor ≥ edadMinimaVentaArt14.valor) &&
  decide (edadVendedor.valor ≥ edadMinimaVentaArt14.valor)

def ventaPermitidaEnLugarArt15 (l : LugarProhibidoVentaArt15) : Bool :=
  match l with
  | .establecimientoComercialGeneral => true
  | _ => false

def ventaCumpleRestriccionesArt16
    (autoservicioDirecto maquinaExpendedora marcaEnNoTabaco dulceOJugueteFormaTabaco : Bool) : Bool :=
  !autoservicioDirecto && !maquinaExpendedora && !marcaEnNoTabaco && !dulceOJugueteFormaTabaco

def distribucionGratuitaPromocionalPermitidaArt17 (finPromocionalOIncentivo : Bool) : Bool :=
  !finPromocionalOIncentivo

-- Art. 18: Empaquetado y etiquetado (60 %, 70 %, 10 unidades / 10 gramos, rotación 1 año)
def porcentajePictogramaPrincipalBpsArt18 : PuntosBase := ⟨6000⟩
def porcentajeInfoSanitariaLateralBpsArt18 : PuntosBase := ⟨7000⟩
def minimoUnidadesCigarrillosArt18 : Nat := 10
def minimoGramosOtrosTabacoArt18 : Nat := 10
def periodoRotacionAdvertenciasAniosArt18 : Anios := ⟨1⟩

def empaqueCumpleRequisitosArt18
    (pictogramaBps lateralBps : PuntosBase) (esCigarrillos : Bool)
    (unidadesOGramos : Nat) (aniosRotacion : Anios)
    (enCastellano infoCualitativa : Bool) : Bool :=
  decide (pictogramaBps.valor ≥ porcentajePictogramaPrincipalBpsArt18.valor) &&
  decide (lateralBps.valor ≥ porcentajeInfoSanitariaLateralBpsArt18.valor) &&
  (if esCigarrillos then decide (unidadesOGramos ≥ minimoUnidadesCigarrillosArt18)
   else decide (unidadesOGramos ≥ minimoGramosOtrosTabacoArt18)) &&
  decide (aniosRotacion.valor ≤ periodoRotacionAdvertenciasAniosArt18.valor) &&
  enCastellano && infoCualitativa

-- Art. 19 y Art. 20: Publicidad, patrocinio y etiquetado no engañoso
def edadMinimaAccesoPublicidadArt19 : Anios := ⟨18⟩

def publicidadPermitidaArt19
    (c : TipoCanalPublicidadArt19) (edadReceptor : Anios) (accesoExclusivoAdultos solicitudEscrita : Bool) : Bool :=
  match c with
  | .medioComunicacionMasiva => false
  | .patrocinioDeportivoCulturalSocial => false
  | .interiorLugarVentaExclusivoAdultos =>
    accesoExclusivoAdultos && decide (edadReceptor.valor ≥ edadMinimaAccesoPublicidadArt19.valor)
  | .envioDirectoAdultoSolicitadoPorEscrito =>
    solicitudEscrita && decide (edadReceptor.valor ≥ edadMinimaAccesoPublicidadArt19.valor)

def etiquetadoNoEnganosoArt20 (induceErrorMenosNocivo : Bool) : Bool :=
  !induceErrorMenosNocivo

-- Art. 21–24: Espacios 100 % libres de humo (30 % perímetro, 10 % habitaciones alojamiento)
def porcentajeMinimoPerimetroCerradoBpsArt21 : PuntosBase := ⟨3000⟩

def esEspacioCerradoArt21 (tieneTecho : Bool) (perimetroCerradoBps : PuntosBase) : Bool :=
  tieneTecho && decide (perimetroCerradoBps.valor ≥ porcentajeMinimoPerimetroCerradoBpsArt21.valor)

def prohibidoFumarEnEspacioArt21 (e : TipoEspacioArt21) (declaradoLibreHumo : Bool) : Bool :=
  match e with
  | .educacionSuperiorAbiertaSenalizada => declaradoLibreHumo
  | .otroAbiertoPrivadoNoDeclarado => declaradoLibreHumo
  | _ => true

def propietarioExoneradoArt22 (adoptoMedidasNecesarias notificoAAutoridad : Bool) : Bool :=
  adoptoMedidasNecesarias && notificoAAutoridad

def porcentajeMaximoHabitacionesFumadoresBpsArt23 : PuntosBase := ⟨1000⟩

def zonaFumadoresPermitidaArt23
    (esAlojamiento decisionVoluntaria cumpleASN : Bool)
    (habitacionesFumadores totalHabitaciones : Nat) : Bool :=
  esAlojamiento && decisionVoluntaria && cumpleASN && totalHabitaciones > 0 &&
  decide (habitacionesFumadores * 10000 ≤ totalHabitaciones * porcentajeMaximoHabitacionesFumadoresBpsArt23.valor)

def senalizacionValidaArt24 (enCastellano incluyeTelefonoDenuncia : Bool) : Bool :=
  enCastellano && incluyeTelefonoDenuncia

-- Art. 25–30: Participación ciudadana, denuncias, procedimiento y control
def participacionCiudadanaPromovidaArt25 (asnYGadPromueven : Bool) : Bool := asnYGadPromueven
def sistemaDenunciaGratuitoActivoArt26 (accesoGratuito : Bool) : Bool := accesoGratuito
def procedimientoAdministrativoConformeLeyArt27 (sigueNormativa : Bool) : Bool := sigueNormativa
def autoridadIncumplidoraSujetaAResponsabilidadArt28 (incumpleObligacion : Bool) : Bool := incumpleObligacion
def inspeccionControlProcedeArt29 (deOficioOPeticion : Bool) : Bool := deOficioOPeticion
def medidaPreventivaProcedeArt30 (peligroParaSalud : Bool) : Bool := peligroParaSalud

-- Art. 31–36: Sanciones administrativas (SBU y clausuras 1-8 y 15 días)
def clausuraMinDiasArt31 : Dias := ⟨1⟩
def clausuraMaxPrimeraArt31 : Dias := ⟨8⟩
def clausuraUlteriorDiasArt31 : Dias := ⟨15⟩

def puedeClausurarseEntidadArt32 (t : TipoEntidadEstablecimientoArt32) : Bool :=
  match t with
  | .privadoComercial => true
  | .institucionSalud => false
  | .institucionEducativa => false
  | .organismoSectorPublico => false

def multaMinSbuArt32y33 : SBU := ⟨1⟩
def multaMaxSbuArt32y33 : SBU := ⟨5⟩
def multaReincMinSbuArt32y33 : SBU := ⟨6⟩
def multaReincMaxSbuArt32y33 : SBU := ⟨10⟩

def sancionValidaArt32y33
    (g : GradoReincidenciaSancion) (ent : TipoEntidadEstablecimientoArt32)
    (multa : SBU) (diasClausura : Dias) : Bool :=
  match g with
  | .primeraInfraccion =>
    decide (multaMinSbuArt32y33.cantidad ≤ multa.cantidad) &&
    decide (multa.cantidad ≤ multaMaxSbuArt32y33.cantidad) &&
    decide (diasClausura.valor == 0)
  | .primeraReincidencia =>
    decide (multaReincMinSbuArt32y33.cantidad ≤ multa.cantidad) &&
    decide (multa.cantidad ≤ multaReincMaxSbuArt32y33.cantidad) &&
    decide (diasClausura.valor == 0)
  | .segundaReincidencia =>
    if puedeClausurarseEntidadArt32 ent then
      decide (clausuraMinDiasArt31.valor ≤ diasClausura.valor) &&
      decide (diasClausura.valor ≤ clausuraMaxPrimeraArt31.valor)
    else decide (diasClausura.valor == 0)
  | .reincidenciaUlterior =>
    if puedeClausurarseEntidadArt32 ent then
      decide (diasClausura.valor == clausuraUlteriorDiasArt31.valor)
    else decide (diasClausura.valor == 0)

def multaMinMediosArt34 : SBU := ⟨10⟩
def multaMaxMediosArt34 : SBU := ⟨100⟩
def multaReincMinMediosArt34 : SBU := ⟨20⟩
def multaReincMaxMediosArt34 : SBU := ⟨200⟩

def sancionMediosValidaArt34 (g : GradoReincidenciaSancion) (multa : SBU) (diasClausura : Dias) : Bool :=
  match g with
  | .primeraInfraccion =>
    decide (multaMinMediosArt34.cantidad ≤ multa.cantidad) &&
    decide (multa.cantidad ≤ multaMaxMediosArt34.cantidad) &&
    decide (diasClausura.valor == 0)
  | .primeraReincidencia =>
    decide (multaReincMinMediosArt34.cantidad ≤ multa.cantidad) &&
    decide (multa.cantidad ≤ multaReincMaxMediosArt34.cantidad) &&
    decide (diasClausura.valor == 0)
  | .segundaReincidencia =>
    decide (multaReincMinMediosArt34.cantidad ≤ multa.cantidad) &&
    decide (multa.cantidad ≤ multaReincMaxMediosArt34.cantidad) &&
    decide (clausuraMinDiasArt31.valor ≤ diasClausura.valor) &&
    decide (diasClausura.valor ≤ clausuraMaxPrimeraArt31.valor)
  | .reincidenciaUlterior =>
    decide (multaReincMinMediosArt34.cantidad ≤ multa.cantidad) &&
    decide (multa.cantidad ≤ multaReincMaxMediosArt34.cantidad) &&
    decide (diasClausura.valor == clausuraUlteriorDiasArt31.valor)

def multaMinNoMediosArt35 : SBU := ⟨100⟩
def multaMaxNoMediosArt35 : SBU := ⟨200⟩
def multaReincMinNoMediosArt35 : SBU := ⟨200⟩
def multaReincMaxNoMediosArt35 : SBU := ⟨400⟩

def sancionNoMediosValidaArt35 (g : GradoReincidenciaSancion) (multa : SBU) (diasClausura : Dias) : Bool :=
  match g with
  | .primeraInfraccion =>
    decide (multaMinNoMediosArt35.cantidad ≤ multa.cantidad) &&
    decide (multa.cantidad ≤ multaMaxNoMediosArt35.cantidad) &&
    decide (diasClausura.valor == 0)
  | .primeraReincidencia | .segundaReincidencia =>
    decide (multaReincMinNoMediosArt35.cantidad ≤ multa.cantidad) &&
    decide (multa.cantidad ≤ multaReincMaxNoMediosArt35.cantidad) &&
    decide (clausuraMinDiasArt31.valor ≤ diasClausura.valor) &&
    decide (diasClausura.valor ≤ clausuraMaxPrimeraArt31.valor)
  | .reincidenciaUlterior =>
    decide (multaReincMinNoMediosArt35.cantidad ≤ multa.cantidad) &&
    decide (multa.cantidad ≤ multaReincMaxNoMediosArt35.cantidad) &&
    decide (diasClausura.valor == clausuraUlteriorDiasArt31.valor)

def multaMinEmpaqueArt36 : SBU := ⟨50⟩
def multaMaxEmpaqueArt36 : SBU := ⟨100⟩
def multaReincMinEmpaqueArt36 : SBU := ⟨100⟩
def multaReincMaxEmpaqueArt36 : SBU := ⟨200⟩

def sancionEmpaqueValidaArt36
    (g : GradoReincidenciaSancion) (multa : SBU) (diasClausura : Dias) (incautacion : Bool) : Bool :=
  match g with
  | .primeraInfraccion =>
    decide (multaMinEmpaqueArt36.cantidad ≤ multa.cantidad) &&
    decide (multa.cantidad ≤ multaMaxEmpaqueArt36.cantidad) &&
    decide (diasClausura.valor == 0)
  | .primeraReincidencia | .segundaReincidencia =>
    incautacion &&
    decide (multaReincMinEmpaqueArt36.cantidad ≤ multa.cantidad) &&
    decide (multa.cantidad ≤ multaReincMaxEmpaqueArt36.cantidad) &&
    decide (diasClausura.valor ≤ clausuraMaxPrimeraArt31.valor)
  | .reincidenciaUlterior =>
    incautacion &&
    decide (multaReincMinEmpaqueArt36.cantidad ≤ multa.cantidad) &&
    decide (multa.cantidad ≤ multaReincMaxEmpaqueArt36.cantidad) &&
    decide (diasClausura.valor == clausuraUlteriorDiasArt31.valor)

-- Art. 37–41: Multa al fumador (25 % SBU), servidores, coactiva, destino y educación
def porcentajeMultaFumadorSbuBpsArt37 : PuntosBase := ⟨2500⟩

def multaFumadorCentavosArt37 (sbuCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase sbuCentavos.valor porcentajeMultaFumadorSbuBpsArt37⟩

def sancionServidorPublicoArt38 (aplicaLosep : Bool) : Bool := aplicaLosep
def coactivaAsnProcedeArt39 (multaImpuesta : Bool) : Bool := multaImpuesta
def destinoMultaProgramaTabacoArt40 (enCuentaUnicaTesoro programaTabaco : Bool) : Bool :=
  enCuentaUnicaTesoro && programaTabaco
def procesoEducativoYTratamientoArt41 (educacionYTratamiento : Bool) : Bool := educacionYTratamiento

-- Disposiciones Generales 1–7, Derogatorias 1–3 y Transitorias 1–7
def interpretacionProSaludDG1 (favoreceDerechoSalud : Bool) : Bool := favoreceDerechoSalud
def coordinacionCmctActivaDG2 (coordinaCMCT : Bool) : Bool := coordinaCMCT
def ejecucionConjuntaOrganismoDG3 (conjuntaConOrganismo : Bool) : Bool := conjuntaConOrganismo
def adecuacionNormativaGadDG4 (adecuadaYAplicacionDirecta : Bool) : Bool := adecuadaYAplicacionDirecta
def accionesSocioEducativasDG5 (disminuyeOfertaDemanda : Bool) : Bool := disminuyeOfertaDemanda
def presupuestoSectorSaludAsignadoDG6 (fondosAsignados : Bool) : Bool := fondosAsignados
def estabilidadLaboralRespetadaDG7 (vulneraEstabilidadLaboral : Bool) : Bool := !vulneraEstabilidadLaboral

def normaDerogadaPorLeyDD1a3
    (esLey54RefConsumidor esArts40a43LOS esNormaOpuestaIgualOInferior : Bool) : Bool :=
  esLey54RefConsumidor || esArts40a43LOS || esNormaOpuestaIgualOInferior

def plazoOrganismoCoordinacionDT1 : Dias := ⟨90⟩
def plazoReglamentoDT2 : Dias := ⟨90⟩
def plazoOrdenanzasTextoDT3 : Dias := ⟨300⟩
def plazoOrdenanzasCifraDT3 : Dias := ⟨360⟩
def plazoEmpaquetadoImprorrogableDT4 : Dias := ⟨360⟩
def plazoCampanasInformativasAniosDT6 : Anios := ⟨1⟩
def plazoProgramaControlTabacoAniosDT7 : Anios := ⟨1⟩

def organismoEnPlazoDT1 (d : Dias) : Bool := decide (d.valor ≤ plazoOrganismoCoordinacionDT1.valor)
def reglamentoEnPlazoDT2 (d : Dias) : Bool := decide (d.valor ≤ plazoReglamentoDT2.valor)

def ordenanzasGadEnPlazoTextoDT3 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoOrdenanzasTextoDT3.valor)

def ordenanzasGadEnPlazoCifraDT3 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoOrdenanzasCifraDT3.valor)

def empaquetadoEnPlazoDT4 (d : Dias) : Bool := decide (d.valor ≤ plazoEmpaquetadoImprorrogableDT4.valor)
def vigilanciaImportacionesDT5 (cumpleLeyYReglamento : Bool) : Bool := cumpleLeyYReglamento
def campanasEnPlazoDT6 (a : Anios) : Bool := decide (a.valor ≤ plazoCampanasInformativasAniosDT6.valor)
def programaTabacoEnPlazoDT7 (a : Anios) : Bool := decide (a.valor ≤ plazoProgramaControlTabacoAniosDT7.valor)

-- Disposición Final Única
def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaPublicacion : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacion fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 59/59
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: promover el derecho a la salud protegiendo frente al consumo de tabaco."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_mixta
    , resumen := "Orden público obligatorio en territorio nacional, derrotado por uso ancestral (estándar abierto)."
    , funcionesAsociadas := ["sujetaALeyArt2", "fronteraArt2ManifestacionAncestral"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Competencia de la Autoridad Sanitaria Nacional para formular y ejecutar políticas de la Ley."
    , funcionesAsociadas := ["autoridadFormulaPoliticasArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Coordinación de ministerios de educación y salud en prevención y detección."
    , funcionesAsociadas := ["educacionYSaludPrevienenArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Seguimiento de cultivo, procesamiento, comercio y consumo por ambiente, industrias y agricultura."
    , funcionesAsociadas := ["cadenaProductivaControladaArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Control tributario por el SRI y combate al comercio ilícito y contrabando por SENAE."
    , funcionesAsociadas := ["controlTributarioYAduaneroArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Control y vigilancia conjunta por ASN, seguridad interna, Policía Nacional y GAD."
    , funcionesAsociadas := ["vigilanciaControlCoordinadaArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Ejecución de actividades necesarias por la Autoridad Sanitaria Nacional."
    , funcionesAsociadas := ["ejecucionActividadesAsnArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Coordinación de la ASN con instituciones públicas, privadas y sociedad civil."
    , funcionesAsociadas := ["coordinacionSociedadCivilArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Doce competencias de la Autoridad Sanitaria Nacional y facultad de intervención en puertos y fronteras."
    , funcionesAsociadas := ["catalogoCompetenciasAsnArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Implementación del programa para control del tabaco con prioridad en niños, niñas y adolescentes."
    , funcionesAsociadas := ["programaControlTabacoPriorizaNnaArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Incorporación de ejes transversales de prevención del tabaquismo en el currículo educativo."
    , funcionesAsociadas := ["ejesTransversalesCurriculoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Programación de campañas informativas y educativas priorizando trabajadores, niñez y juventud."
    , funcionesAsociadas := ["campanasPrevencionTabaquismoArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Prohibición absoluta de venta y expendio de tabaco a y por menores de 18 años."
    , funcionesAsociadas := ["ventaPermitidaPorEdadArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Prohibición de venta en establecimientos de cuidado infantil, educación, salud, deporte y dependencias públicas."
    , funcionesAsociadas := ["ventaPermitidaEnLugarArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Cuatro restricciones obligatorias a la exhibición, máquinas expendedoras, marcas y objetos atractivos para NNA."
    , funcionesAsociadas := ["ventaCumpleRestriccionesArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Prohibición de distribución gratuita promocional e incentivos de compra."
    , funcionesAsociadas := ["distribucionGratuitaPromocionalPermitidaArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Reglas de empaquetado: 60 % caras principales, 70 % cara lateral, ≥ 10 unidades/gramos, rotación anual y castellano."
    , funcionesAsociadas := ["empaqueCumpleRequisitosArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_derrotable
    , resumen := "Prohibición general de publicidad y patrocinio, derrotada únicamente en interior exclusivo adultos y envío directo solicitado."
    , funcionesAsociadas := ["publicidadPermitidaArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_mixta
    , resumen := "Prohibición de etiquetado falso, equívoco o engañoso sobre nocividad."
    , funcionesAsociadas := ["etiquetadoNoEnganosoArt20", "fronteraArt20EtiquetadoEnganoso"] }
  , { unidadId := "art-21"
    , categoria := .regla_derrotable
    , resumen := "Espacios 100 % libres de humo (techo y ≥ 30 % de perímetro cerrado), con excepción de educación superior abierta señalizada."
    , funcionesAsociadas := ["esEspacioCerradoArt21", "prohibidoFumarEnEspacioArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_derrotable
    , resumen := "Responsabilidad del propietario salvo adopción integral de medidas y notificación a la autoridad."
    , funcionesAsociadas := ["propietarioExoneradoArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de zonas para fumadores salvo hasta 10 % de habitaciones en alojamientos por decisión voluntaria."
    , funcionesAsociadas := ["zonaFumadoresPermitidaArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Señalización obligatoria de espacios libres de humo en castellano con teléfono de denuncia."
    , funcionesAsociadas := ["senalizacionValidaArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Promoción de participación ciudadana por ASN y gobiernos autónomos descentralizados."
    , funcionesAsociadas := ["participacionCiudadanaPromovidaArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Operación de sistemas gratuitos de denuncia ciudadana sobre espacios libres de humo."
    , funcionesAsociadas := ["sistemaDenunciaGratuitoActivoArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Sujeción de actos administrativos e impugnaciones a la Ley, reglamento y régimen administrativo."
    , funcionesAsociadas := ["procedimientoAdministrativoConformeLeyArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad administrativa, civil y penal de autoridades omisas."
    , funcionesAsociadas := ["autoridadIncumplidoraSujetaAResponsabilidadArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Funciones de inspección y control de la Autoridad Sanitaria Nacional de oficio o a petición."
    , funcionesAsociadas := ["inspeccionControlProcedeArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Adopción de medidas preventivas ante peligro o daño a la salud."
    , funcionesAsociadas := ["medidaPreventivaProcedeArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Catálogo de sanciones: multa, clausura temporal de 1 a 8 días y clausura de 15 días."
    , funcionesAsociadas := ["sancionValidaArt32y33"] }
  , { unidadId := "art-32"
    , categoria := .regla_derrotable
    , resumen := "Sanciones por incumplir espacios libres de humo (1–5 / 6–10 SBU; clausura 1–8 / 15 días salvo salud, educación y sector público)."
    , funcionesAsociadas := ["puedeClausurarseEntidadArt32", "sancionValidaArt32y33"] }
  , { unidadId := "art-33"
    , categoria := .regla_derrotable
    , resumen := "Sanciones por incumplir restricciones de venta (1–5 / 6–10 SBU; clausura 1–8 / 15 días salvo salud, educación y sector público)."
    , funcionesAsociadas := ["sancionValidaArt32y33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Sanciones a medios de comunicación por publicidad prohibida (10–100 / 20–200 SBU y clausura 1–8 / 15 días)."
    , funcionesAsociadas := ["sancionMediosValidaArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Sanciones a infractores de publicidad distintos de medios (100–200 / 200–400 SBU y clausura 1–8 / 15 días)."
    , funcionesAsociadas := ["sancionNoMediosValidaArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Sanciones por empaquetado y etiquetado (50–100 / 100–200 SBU, clausura hasta 8 / 15 días e incautación)."
    , funcionesAsociadas := ["sancionEmpaqueValidaArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Multa al consumidor que fume en espacios 100 % libres de humo equivalente al 25 % de la RBU."
    , funcionesAsociadas := ["multaFumadorCentavosArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Sanción a servidores públicos infractores conforme a la Ley Orgánica de Servicio Público."
    , funcionesAsociadas := ["sancionServidorPublicoArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción coactiva de la Autoridad Sanitaria Nacional para el cobro de multas."
    , funcionesAsociadas := ["coactivaAsnProcedeArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Depósito de multas en la Cuenta Única del Tesoro Nacional con destino exclusivo al Programa de Control del Tabaquismo."
    , funcionesAsociadas := ["destinoMultaProgramaTabacoArt40"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Procesos educativos a infractores y programas de recuperación y tratamiento."
    , funcionesAsociadas := ["procesoEducativoYTratamientoArt41"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Regla hermenéutica pro-salud en caso de duda sobre el alcance de la Ley."
    , funcionesAsociadas := ["interpretacionProSaludDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Coordinación del cumplimiento del Convenio Marco para el Control del Tabaco (CMCT)."
    , funcionesAsociadas := ["coordinacionCmctActivaDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Ejecución conjunta entre ASN y el organismo de coordinación nacional."
    , funcionesAsociadas := ["ejecucionConjuntaOrganismoDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Adecuación de ordenanzas y reglamentos locales sin perjuicio de aplicación directa."
    , funcionesAsociadas := ["adecuacionNormativaGadDG4"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Acciones socio-educativas para disminuir oferta, demanda y consumo."
    , funcionesAsociadas := ["accionesSocioEducativasDG5"] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .regla_determinista
    , resumen := "Asignación presupuestaria del sector salud para ejecución y vigilancia de la Ley."
    , funcionesAsociadas := ["presupuestoSectorSaludAsignadoDG6"] }
  , { unidadId := "disposicion-general-septima"
    , categoria := .regla_determinista
    , resumen := "Protección de estabilidad laboral prohibiendo sanciones o medidas lesivas bajo pretexto de esta Ley."
    , funcionesAsociadas := ["estabilidadLaboralRespetadaDG7"] }
  , { unidadId := "disposicion-derogatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Derogatoria de la Ley No. 54 reformatoria de la Ley Orgánica de Defensa del Consumidor."
    , funcionesAsociadas := ["normaDerogadaPorLeyDD1a3"] }
  , { unidadId := "disposicion-derogatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Derogatoria de los artículos 40, 41, 42 y 43 de la Ley Orgánica de Salud."
    , funcionesAsociadas := ["normaDerogadaPorLeyDD1a3"] }
  , { unidadId := "disposicion-derogatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Derogatoria de normas de igual o menor jerarquía opuestas a la presente Ley."
    , funcionesAsociadas := ["normaDerogadaPorLeyDD1a3"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para crear el organismo de coordinación nacional."
    , funcionesAsociadas := ["organismoEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para expedir el reglamento y actualización periódica conforme al CMCT."
    , funcionesAsociadas := ["reglamentoEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Expedición de ordenanzas cantonales; registra contradicción literal 'trescientos días (360)'."
    , funcionesAsociadas := ["ordenanzasGadEnPlazoTextoDT3", "ordenanzasGadEnPlazoCifraDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo improrrogable de 360 días para adecuación de empaquetado de tabaco."
    , funcionesAsociadas := ["empaquetadoEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Vigilancia de importaciones de productos de tabaco y accesorios."
    , funcionesAsociadas := ["vigilanciaImportacionesDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Actividades informativas y educativas dentro del año subsiguiente (1 año)."
    , funcionesAsociadas := ["campanasEnPlazoDT6"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_determinista
    , resumen := "Plazo de 1 año para crear el Programa de Control de Tabaco."
    , funcionesAsociadas := ["programaTabacoEnPlazoDT7"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia desde la publicación en el Registro Oficial (22-07-2011)."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_uso_ancestral_fuera_ambito_art2 :
    ∀ (territorio : Bool),
      sujetaALeyArt2 territorio true = false := by
  intro t
  cases t <;> rfl

theorem thm_salud_educacion_publico_inmunes_a_clausura_art32_33 :
    ∀ (g : GradoReincidenciaSancion) (m : SBU) (d : Dias),
      d.valor > 0 →
      sancionValidaArt32y33 g .institucionSalud m d = false ∧
      sancionValidaArt32y33 g .institucionEducativa m d = false ∧
      sancionValidaArt32y33 g .organismoSectorPublico m d = false := by
  intro g m d hd
  have h0 : (d.valor == 0) = false := by
    cases hdv : d.valor with
    | zero => omega
    | succ _ => rfl
  cases g <;>
    simp [sancionValidaArt32y33, puedeClausurarseEntidadArt32, h0]

theorem thm_publicidad_medios_y_patrocinio_siempre_prohibida_art19 :
    ∀ (e : Anios) (acc sol : Bool),
      publicidadPermitidaArt19 .medioComunicacionMasiva e acc sol = false ∧
      publicidadPermitidaArt19 .patrocinioDeportivoCulturalSocial e acc sol = false := by
  intro e acc sol
  exact ⟨rfl, rfl⟩

theorem thm_multa_fumador_monotona_en_sbu_art37 :
    ∀ (s1 s2 : CentavosUSD),
      s1.valor ≤ s2.valor →
      (multaFumadorCentavosArt37 s1).valor ≤ (multaFumadorCentavosArt37 s2).valor := by
  intro s1 s2 h
  unfold multaFumadorCentavosArt37
  exact aplicarPuntosBase_monotono s1.valor s2.valor porcentajeMultaFumadorSbuBpsArt37 h

theorem thm_exoneracion_propietario_exige_ambos_requisitos_art22 :
    ∀ (m n : Bool),
      propietarioExoneradoArt22 m n = true →
      m = true ∧ n = true := by
  intro m n h
  unfold propietarioExoneradoArt22 at h
  simp only [Bool.and_eq_true] at h
  exact h

/-- Anomalía normativa literal (Disposición Transitoria Tercera): el texto en letras señala
    "trescientos días" (300) mientras el guarismo entre paréntesis indica "(360)", generando
    una brecha de 60 días entre ambas lecturas. -/
theorem thm_discrepancia_texto_vs_cifra_dt3_tabaco :
    ∀ (d : Dias),
      ordenanzasGadEnPlazoTextoDT3 d = true →
      ordenanzasGadEnPlazoCifraDT3 d = true := by
  intro d h
  unfold ordenanzasGadEnPlazoTextoDT3 plazoOrdenanzasTextoDT3 at h
  unfold ordenanzasGadEnPlazoCifraDT3 plazoOrdenanzasCifraDT3
  simp only [decide_eq_true_eq] at h ⊢
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2–17 (12 competencias ASN, edad 17/18/19)
    sujetaALeyArt2 true false = true ∧
    autoridadFormulaPoliticasArt3 true = true ∧
    educacionYSaludPrevienenArt4 true = true ∧
    cadenaProductivaControladaArt5 true = true ∧
    controlTributarioYAduaneroArt6 true = true ∧
    vigilanciaControlCoordinadaArt7 true = true ∧
    ejecucionActividadesAsnArt8 true = true ∧
    coordinacionSociedadCivilArt9 true = true ∧
    catalogoCompetenciasAsnArt10 11 true = false ∧
    catalogoCompetenciasAsnArt10 12 true = true ∧
    catalogoCompetenciasAsnArt10 13 true = true ∧
    programaControlTabacoPriorizaNnaArt11 true = true ∧
    ejesTransversalesCurriculoArt12 true = true ∧
    campanasPrevencionTabaquismoArt13 true = true ∧
    ventaPermitidaPorEdadArt14 ⟨17⟩ ⟨18⟩ = false ∧
    ventaPermitidaPorEdadArt14 ⟨18⟩ ⟨17⟩ = false ∧
    ventaPermitidaPorEdadArt14 ⟨18⟩ ⟨18⟩ = true ∧
    ventaPermitidaPorEdadArt14 ⟨19⟩ ⟨19⟩ = true ∧
    ventaPermitidaEnLugarArt15 .establecimientoComercialGeneral = true ∧
    ventaPermitidaEnLugarArt15 .establecimientoSaludOFarmacia = false ∧
    ventaCumpleRestriccionesArt16 false false false false = true ∧
    distribucionGratuitaPromocionalPermitidaArt17 true = false ∧
    -- Art. 18 (5999/6000/6001 bps, 6999/7000/7001 bps, 9/10/11 unid/g, 0/1/2 años)
    empaqueCumpleRequisitosArt18 ⟨5999⟩ ⟨7000⟩ true 10 ⟨1⟩ true true = false ∧
    empaqueCumpleRequisitosArt18 ⟨6000⟩ ⟨7000⟩ true 10 ⟨1⟩ true true = true ∧
    empaqueCumpleRequisitosArt18 ⟨6001⟩ ⟨7000⟩ true 10 ⟨1⟩ true true = true ∧
    empaqueCumpleRequisitosArt18 ⟨6000⟩ ⟨6999⟩ true 10 ⟨1⟩ true true = false ∧
    empaqueCumpleRequisitosArt18 ⟨6000⟩ ⟨7001⟩ true 10 ⟨1⟩ true true = true ∧
    empaqueCumpleRequisitosArt18 ⟨6000⟩ ⟨7000⟩ true 9 ⟨1⟩ true true = false ∧
    empaqueCumpleRequisitosArt18 ⟨6000⟩ ⟨7000⟩ true 11 ⟨1⟩ true true = true ∧
    empaqueCumpleRequisitosArt18 ⟨6000⟩ ⟨7000⟩ false 9 ⟨1⟩ true true = false ∧
    empaqueCumpleRequisitosArt18 ⟨6000⟩ ⟨7000⟩ false 10 ⟨1⟩ true true = true ∧
    empaqueCumpleRequisitosArt18 ⟨6000⟩ ⟨7000⟩ false 11 ⟨1⟩ true true = true ∧
    empaqueCumpleRequisitosArt18 ⟨6000⟩ ⟨7000⟩ true 10 ⟨0⟩ true true = true ∧
    empaqueCumpleRequisitosArt18 ⟨6000⟩ ⟨7000⟩ true 10 ⟨2⟩ true true = false ∧
    -- Art. 19 (17/18/19 años), 20, 21 (2999/3000/3001 bps), 22, 23 (999/1000/1001 bps), 24
    publicidadPermitidaArt19 .interiorLugarVentaExclusivoAdultos ⟨17⟩ true false = false ∧
    publicidadPermitidaArt19 .interiorLugarVentaExclusivoAdultos ⟨18⟩ true false = true ∧
    publicidadPermitidaArt19 .interiorLugarVentaExclusivoAdultos ⟨19⟩ true false = true ∧
    etiquetadoNoEnganosoArt20 false = true ∧
    esEspacioCerradoArt21 true ⟨2999⟩ = false ∧
    esEspacioCerradoArt21 true ⟨3000⟩ = true ∧
    esEspacioCerradoArt21 true ⟨3001⟩ = true ∧
    prohibidoFumarEnEspacioArt21 .institucionPublicaCerrada false = true ∧
    prohibidoFumarEnEspacioArt21 .educacionSuperiorAbiertaSenalizada false = false ∧
    propietarioExoneradoArt22 true true = true ∧
    zonaFumadoresPermitidaArt23 true true true 10 100 = true ∧
    zonaFumadoresPermitidaArt23 true true true 1000 10000 = true ∧
    zonaFumadoresPermitidaArt23 true true true 1001 10000 = false ∧
    zonaFumadoresPermitidaArt23 true true true 999 10000 = true ∧
    senalizacionValidaArt24 true true = true := by
  decide

example :
    -- Art. 25–30
    participacionCiudadanaPromovidaArt25 true = true ∧
    sistemaDenunciaGratuitoActivoArt26 true = true ∧
    procedimientoAdministrativoConformeLeyArt27 true = true ∧
    autoridadIncumplidoraSujetaAResponsabilidadArt28 true = true ∧
    inspeccionControlProcedeArt29 true = true ∧
    medidaPreventivaProcedeArt30 true = true ∧
    -- Art. 31–33 (1-5 / 6-10 SBU; 1-8 / 15 días)
    sancionValidaArt32y33 .primeraInfraccion .privadoComercial ⟨0⟩ ⟨0⟩ = false ∧
    sancionValidaArt32y33 .primeraInfraccion .privadoComercial ⟨1⟩ ⟨0⟩ = true ∧
    sancionValidaArt32y33 .primeraInfraccion .privadoComercial ⟨5⟩ ⟨0⟩ = true ∧
    sancionValidaArt32y33 .primeraInfraccion .privadoComercial ⟨6⟩ ⟨0⟩ = false ∧
    sancionValidaArt32y33 .primeraReincidencia .privadoComercial ⟨5⟩ ⟨0⟩ = false ∧
    sancionValidaArt32y33 .primeraReincidencia .privadoComercial ⟨6⟩ ⟨0⟩ = true ∧
    sancionValidaArt32y33 .primeraReincidencia .privadoComercial ⟨10⟩ ⟨0⟩ = true ∧
    sancionValidaArt32y33 .primeraReincidencia .privadoComercial ⟨11⟩ ⟨0⟩ = false ∧
    sancionValidaArt32y33 .segundaReincidencia .privadoComercial ⟨1⟩ ⟨0⟩ = false ∧
    sancionValidaArt32y33 .segundaReincidencia .privadoComercial ⟨1⟩ ⟨1⟩ = true ∧
    sancionValidaArt32y33 .segundaReincidencia .privadoComercial ⟨1⟩ ⟨8⟩ = true ∧
    sancionValidaArt32y33 .segundaReincidencia .privadoComercial ⟨1⟩ ⟨9⟩ = false ∧
    sancionValidaArt32y33 .reincidenciaUlterior .privadoComercial ⟨1⟩ ⟨14⟩ = false ∧
    sancionValidaArt32y33 .reincidenciaUlterior .privadoComercial ⟨1⟩ ⟨15⟩ = true ∧
    sancionValidaArt32y33 .reincidenciaUlterior .privadoComercial ⟨1⟩ ⟨16⟩ = false ∧
    -- Art. 34 (10-100 / 20-200 SBU)
    sancionMediosValidaArt34 .primeraInfraccion ⟨9⟩ ⟨0⟩ = false ∧
    sancionMediosValidaArt34 .primeraInfraccion ⟨10⟩ ⟨0⟩ = true ∧
    sancionMediosValidaArt34 .primeraInfraccion ⟨100⟩ ⟨0⟩ = true ∧
    sancionMediosValidaArt34 .primeraInfraccion ⟨101⟩ ⟨0⟩ = false ∧
    sancionMediosValidaArt34 .primeraReincidencia ⟨19⟩ ⟨0⟩ = false ∧
    sancionMediosValidaArt34 .primeraReincidencia ⟨20⟩ ⟨0⟩ = true ∧
    sancionMediosValidaArt34 .primeraReincidencia ⟨200⟩ ⟨0⟩ = true ∧
    sancionMediosValidaArt34 .primeraReincidencia ⟨201⟩ ⟨0⟩ = false ∧
    -- Art. 35 (100-200 / 200-400 SBU)
    sancionNoMediosValidaArt35 .primeraInfraccion ⟨99⟩ ⟨0⟩ = false ∧
    sancionNoMediosValidaArt35 .primeraInfraccion ⟨100⟩ ⟨0⟩ = true ∧
    sancionNoMediosValidaArt35 .primeraInfraccion ⟨200⟩ ⟨0⟩ = true ∧
    sancionNoMediosValidaArt35 .primeraInfraccion ⟨201⟩ ⟨0⟩ = false ∧
    sancionNoMediosValidaArt35 .primeraReincidencia ⟨199⟩ ⟨1⟩ = false ∧
    sancionNoMediosValidaArt35 .primeraReincidencia ⟨200⟩ ⟨1⟩ = true ∧
    sancionNoMediosValidaArt35 .primeraReincidencia ⟨400⟩ ⟨8⟩ = true ∧
    sancionNoMediosValidaArt35 .primeraReincidencia ⟨401⟩ ⟨8⟩ = false ∧
    -- Art. 36 (50-100 / 100-200 SBU), 37 (25 % SBU), 38–41
    sancionEmpaqueValidaArt36 .primeraInfraccion ⟨49⟩ ⟨0⟩ false = false ∧
    sancionEmpaqueValidaArt36 .primeraInfraccion ⟨50⟩ ⟨0⟩ false = true ∧
    sancionEmpaqueValidaArt36 .primeraInfraccion ⟨100⟩ ⟨0⟩ false = true ∧
    sancionEmpaqueValidaArt36 .primeraInfraccion ⟨101⟩ ⟨0⟩ false = false ∧
    sancionEmpaqueValidaArt36 .primeraReincidencia ⟨99⟩ ⟨8⟩ true = false ∧
    sancionEmpaqueValidaArt36 .primeraReincidencia ⟨100⟩ ⟨8⟩ true = true ∧
    sancionEmpaqueValidaArt36 .primeraReincidencia ⟨200⟩ ⟨8⟩ true = true ∧
    sancionEmpaqueValidaArt36 .primeraReincidencia ⟨201⟩ ⟨8⟩ true = false ∧
    multaFumadorCentavosArt37 ⟨40000⟩ = ⟨10000⟩ ∧
    multaFumadorCentavosArt37 ⟨40004⟩ = ⟨10001⟩ ∧
    multaFumadorCentavosArt37 ⟨39999⟩ = ⟨9999⟩ ∧
    sancionServidorPublicoArt38 true = true ∧
    coactivaAsnProcedeArt39 true = true ∧
    destinoMultaProgramaTabacoArt40 true true = true ∧
    procesoEducativoYTratamientoArt41 true = true := by
  decide

example :
    -- DG1–DG7, DD1–DD3, DT1–DT7 (90, 90, 300/360, 360, 1a, 1a), DFU
    interpretacionProSaludDG1 true = true ∧
    coordinacionCmctActivaDG2 true = true ∧
    ejecucionConjuntaOrganismoDG3 true = true ∧
    adecuacionNormativaGadDG4 true = true ∧
    accionesSocioEducativasDG5 true = true ∧
    presupuestoSectorSaludAsignadoDG6 true = true ∧
    estabilidadLaboralRespetadaDG7 false = true ∧
    normaDerogadaPorLeyDD1a3 true false false = true ∧
    organismoEnPlazoDT1 ⟨89⟩ = true ∧
    organismoEnPlazoDT1 ⟨90⟩ = true ∧
    organismoEnPlazoDT1 ⟨91⟩ = false ∧
    reglamentoEnPlazoDT2 ⟨89⟩ = true ∧
    reglamentoEnPlazoDT2 ⟨90⟩ = true ∧
    reglamentoEnPlazoDT2 ⟨91⟩ = false ∧
    ordenanzasGadEnPlazoTextoDT3 ⟨299⟩ = true ∧
    ordenanzasGadEnPlazoTextoDT3 ⟨300⟩ = true ∧
    ordenanzasGadEnPlazoTextoDT3 ⟨301⟩ = false ∧
    ordenanzasGadEnPlazoCifraDT3 ⟨359⟩ = true ∧
    ordenanzasGadEnPlazoCifraDT3 ⟨360⟩ = true ∧
    ordenanzasGadEnPlazoCifraDT3 ⟨361⟩ = false ∧
    empaquetadoEnPlazoDT4 ⟨359⟩ = true ∧
    empaquetadoEnPlazoDT4 ⟨360⟩ = true ∧
    empaquetadoEnPlazoDT4 ⟨361⟩ = false ∧
    vigilanciaImportacionesDT5 true = true ∧
    campanasEnPlazoDT6 ⟨0⟩ = true ∧
    campanasEnPlazoDT6 ⟨1⟩ = true ∧
    campanasEnPlazoDT6 ⟨2⟩ = false ∧
    programaTabacoEnPlazoDT7 ⟨0⟩ = true ∧
    programaTabacoEnPlazoDT7 ⟨1⟩ = true ∧
    programaTabacoEnPlazoDT7 ⟨2⟩ = false ∧
    leyVigenteDesdeRO true ⟨2011, 7, 22⟩ ⟨2011, 7, 22⟩ = true ∧
    leyVigenteDesdeRO true ⟨2011, 7, 21⟩ ⟨2011, 7, 22⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_RegulacionYControlDelTabaco
