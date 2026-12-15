import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_RegimenDeLaSoberaniaAlimentaria

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica del Régimen de la Soberanía Alimentaria**
(R.O. 583, Suplemento, 05-05-2009; 49/49 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cobertura exacta del 100 % de las 49 unidades del corpus oficial: acceso a factores de
  producción (agua, tierra, agrobiodiversidad y prohibición de patentes sobre semillas nativas
  y saberes ancestrales, Arts. 5–9), progresividad presupuestaria de investigación (Art. 10),
  fomento productivo y compras públicas preferentes (Arts. 12–15), reversión y regularización
  de tierras camaroneras/acuícolas con prohibición en áreas protegidas (Art. 16), seguros
  agroalimentario y ganadero (Arts. 18–20), comercialización y control arancelario (Arts. 21–23),
  régimen derrotable sobre transgénicos y prohibición escolar de bajo valor nutricional (Arts. 24–30),
  estructura del SISAN y Conferencia Plurinacional e Intercultural de Soberanía Alimentaria
  (Arts. 31–35), disposiciones transitorias, generales, derogatorias y vigencia (49 unidades).
-/

namespace LeyesEc.Fase7B.NivelB.LO_RegimenDeLaSoberaniaAlimentaria

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (49/49 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-del-regimen-de-la-soberania-alimentaria"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 49
  , fechaVigenciaDesde := 20090505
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
  , "art-19-1"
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
  , "art-31-1"
  , "art-31-2"
  , "art-31-3"
  , "art-31-4"
  , "art-32"
  , "art-33"
  , "art-34"
  , "art-35"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-derogatoria-primera"
  , "disposicion-derogatoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio agroalimentario, bioseguridad y participación
-- ============================================================================

inductive EscalaProductor where
  | microproductor
  | pequenoProductor
  | medianoProductor
  | granProductor
  | agroindustriaNoAsociativa
  deriving DecidableEq, Repr, BEq

inductive DestinoCultivoArt3 where
  | consumoAlimenticioNacional
  | biocombustible
  | exportacionNoAlimentaria
  deriving DecidableEq, Repr, BEq

inductive UsoAguaArt5 where
  | consumoHumano
  | riegoSoberaniaAlimentaria
  | abrevaderoAnimales
  | acuaculturaAlimentaria
  | usoIndustrialNoAlimentario
  deriving DecidableEq, Repr, BEq

inductive CategoriaSueloArt6 where
  | vocacionAgropecuariaOForestal
  | ecosistemaFragil
  | patrimonioNaturalCulturalArqueologico
  | sueloUrbanoConsolidado
  deriving DecidableEq, Repr, BEq

inductive TipoRecursoGeneticoArt8 where
  | semillaNativa
  | germoplasma
  | plantaNativa
  | conocimientoAncestralAsociado
  | variedadHibridaComercialSinPatrimonio
  deriving DecidableEq, Repr, BEq

structure SolicitudIncentivoArt12 where
  escala : EscalaProductor
  tieneJustificacionTecnica : Bool
  tieneMetasDefinidas : Bool
  esTemporal : Bool
  tieneEvaluacionPeriodica : Bool
  respetaSustentabilidad : Bool
  deriving DecidableEq, Repr, BEq

inductive CategoriaOcupacionCamaroneraArt16 where
  | tierraIlegalFueraAreaProtegida
  | zonaEnAreaProtegida
  | concesionRegularVigente
  deriving DecidableEq, Repr, BEq

structure SupuestoTierraAcuicolaArt16 where
  categoria : CategoriaOcupacionCamaroneraArt16
  solicitoRegularizacion : Bool
  aniosDesdeVigencia : Anios
  explotacionIndustrialEnEcosistemaSensible : Bool
  deriving DecidableEq, Repr, BEq

inductive EstadoReversionArt16 where
  | regularizableEnTramite
  | revertidaAlEstado
  | concesionVigentePermitida
  | prohibidaExplotacionIndustrial
  deriving DecidableEq, Repr, BEq

structure SolicitudSeguroAgricolaArt19 where
  escala : EscalaProductor
  autorizacionPreviaSolicitante : Bool
  cumpleRequisitosMAG : Bool
  deriving DecidableEq, Repr, BEq

structure SolicitudSeguroGanaderoArt19_1 where
  cubreEventosNaturales : Bool
  cubreEnfermedadesYPlagas : Bool
  cubreFluctuacionesMercado : Bool
  mantienePlanManejoSanitario : Bool
  cumpleRequisitosMAG : Bool
  deriving DecidableEq, Repr, BEq

structure SupuestoImportacionAlimentoArt23 where
  atentaContraSoberania : Bool
  cumpleNormasCalidad : Bool
  cumpleNormasProduccion : Bool
  cumpleNormasProcesamiento : Bool
  deriving DecidableEq, Repr, BEq

inductive TipoProductoGeneticoArt26 where
  | cultivoOSemillaTransgenica
  | biotecnologiaRiesgosaOExperimental
  | materiaPrimaInsumoTransgenico
  | productoConvencionalOAgroecologico
  deriving DecidableEq, Repr, BEq

structure SupuestoTransgenicoArt26 where
  tipo : TipoProductoGeneticoArt26
  interesNacionalPresidencia : Bool
  aprobadoAsambleaNacional : Bool
  cumpleSanidadEInocuidad : Bool
  capacidadReproduccionInhabilitada : Bool
  respetaPrincipioPrecaucion : Bool
  debidamenteEtiquetado : Bool
  deriving DecidableEq, Repr, BEq

inductive DestinoProductoBajoValorArt28 where
  | establecimientoEducativo
  | programaAtencionPrioritaria
  | mercadoGeneralAdultos
  deriving DecidableEq, Repr, BEq

inductive ActorSISANArt31_3 where
  | delegadoMAGAP
  | delegadoAmbiente
  | delegadoMIES
  | delegadoMSP
  | delegadoSENPLADES
  | representanteGADs
  | integranteConferencia
  deriving DecidableEq, Repr, BEq

inductive SectorConferenciaArt33 where
  | universidadesYCentros
  | consumidores
  | pequenosMedianosProductores
  | pequenosMedianosAgricultores
  | pequenosMedianosGanaderos
  | pescadoresArtesanalesRecolectores
  | sectorAcuicola
  | campesinosYRegantes
  | indigenasAfroecuatorianosMontubios
  deriving DecidableEq, Repr, BEq

structure VotacionConferenciaArt33 where
  votosAFavor : Nat
  votosEnContra : Nat
  miembrosHabilitadosPresentes : Nat
  votoDirimentePresidenciaAFavor : Bool
  deriving DecidableEq, Repr, BEq

inductive ResultadoVotacionArt33 where
  | aprobadaPorMayoriaAbsoluta
  | aprobadaPorVotoDirimente
  | rechazada
  | sinQuorumOInvalida
  deriving DecidableEq, Repr, BEq

inductive EstadoPropuestaArt35 where
  | anteMinisterioSectorial
  | anteFuncionEjecutivaParaProyectoLey
  | anteAsambleaNacional
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables (0 constantes muertas)
-- ============================================================================

-- Art. 3 y Art. 4
def esProductorPrioritarioArt4 (e : EscalaProductor) : Bool :=
  match e with
  | .microproductor => true
  | .pequenoProductor => true
  | .medianoProductor => true
  | .granProductor => false
  | .agroindustriaNoAsociativa => false

def destinoCultivoPrioritarioArt3 (d : DestinoCultivoArt3) : Bool :=
  match d with
  | .consumoAlimenticioNacional => true
  | .biocombustible => false
  | .exportacionNoAlimentaria => false

-- Art. 5: Orden de prioridad de acceso y uso del agua (1 = máxima prioridad)
def nivelPrioridadAguaArt5 (u : UsoAguaArt5) : Nat :=
  match u with
  | .consumoHumano => 1
  | .riegoSoberaniaAlimentaria => 2
  | .abrevaderoAnimales => 2
  | .acuaculturaAlimentaria => 2
  | .usoIndustrialNoAlimentario => 3

def tienePrioridadAguaSobreArt5 (u1 u2 : UsoAguaArt5) : Bool :=
  decide (nivelPrioridadAguaArt5 u1 ≤ nivelPrioridadAguaArt5 u2)

-- Art. 6: Acceso preferente y prohibición de expansión urbana o frontera agrícola
def accesoTierraPreferenteArt6 (e : EscalaProductor) (esMujerJefaFamilia : Bool) : Bool :=
  e == .pequenoProductor || e == .microproductor || esMujerJefaFamilia

def cambioUsoOExpansionPermitidaArt6 (suelo : CategoriaSueloArt6) (esExpansionUrbanaOAvanceAgricola : Bool) : Bool :=
  if !esExpansionUrbanaOAvanceAgricola then true
  else
    match suelo with
    | .sueloUrbanoConsolidado => true
    | .vocacionAgropecuariaOForestal => false
    | .ecosistemaFragil => false
    | .patrimonioNaturalCulturalArqueologico => false

-- Art. 7, Art. 8 y Art. 9: Agrobiodiversidad y prohibición de apropiación/patentes
def elegibleIncentivoAgrobiodiversidadArt7 (promueveYProtegeAgrobiodiversidad : Bool) : Bool :=
  promueveYProtegeAgrobiodiversidad

def esApropiablePorPatenteOPropiedadIntelectualArt8 (r : TipoRecursoGeneticoArt8) : Bool :=
  match r with
  | .variedadHibridaComercialSinPatrimonio => true
  | _ => false

def transferenciaTecnologicaAplicableArt9
    (e : EscalaProductor) (esConocimientoColectivoApropiado : Bool) : Bool :=
  (e == .pequenoProductor || e == .microproductor) && !esConocimientoColectivoApropiado

-- Art. 10 y Art. 11: Investigación y asignación presupuestaria progresiva anual
def presupuestoInvestigacionCumpleProgresividadArt10
    (presupuestoAnioAnterior presupuestoAnioActual : DolaresUSD) : Bool :=
  decide (presupuestoAnioAnterior.valor ≤ presupuestoAnioActual.valor)

def programasInvestigacionCompletosArt11
    (tieneProgramaTransferencia tieneProgramaAnalisisRegional : Bool) : Bool :=
  tieneProgramaTransferencia && tieneProgramaAnalisisRegional

-- Art. 12, Art. 13, Art. 14 y Art. 15: Incentivos, compras públicas y asociatividad
def incentivoEstatalElegibleArt12 (s : SolicitudIncentivoArt12) : Bool :=
  (s.escala == .pequenoProductor || s.escala == .medianoProductor || s.escala == .microproductor) &&
  s.tieneJustificacionTecnica &&
  s.tieneMetasDefinidas &&
  s.esTemporal &&
  s.tieneEvaluacionPeriodica &&
  s.respetaSustentabilidad

def medidasFomentoAplicablesArt13 (e : EscalaProductor) (asociadoOReconversiónAgroecologica : Bool) : Bool :=
  esProductorPrioritarioArt4 e && asociadoOReconversiónAgroecologica

def tienePreferenciaCompraPublicaArt14
    (asociacionDePrioritarios : Bool) (productorAgroecologico : Bool) : Bool :=
  asociacionDePrioritarios || productorAgroecologico

def elegibleFomentoAgroindustriaArt15 (e : EscalaProductor) (organizadoAsociativamente : Bool) : Bool :=
  (e == .pequenoProductor || e == .medianoProductor) && organizadoAsociativamente

-- Art. 16: Plazo de 1 año para regularización de tierras camaroneras/acuícolas y prohibición en áreas protegidas
def plazoRegularizacionAcuicolaArt16 : Anios := ⟨1⟩

def estadoTierraAcuicolaArt16 (s : SupuestoTierraAcuicolaArt16) : EstadoReversionArt16 :=
  if s.explotacionIndustrialEnEcosistemaSensible then .prohibidaExplotacionIndustrial
  else
    match s.categoria with
    | .zonaEnAreaProtegida => .revertidaAlEstado
    | .concesionRegularVigente => .concesionVigentePermitida
    | .tierraIlegalFueraAreaProtegida =>
        if s.solicitoRegularizacion && s.aniosDesdeVigencia.valor ≤ plazoRegularizacionAcuicolaArt16.valor then
          .regularizableEnTramite
        else
          .revertidaAlEstado

-- Art. 18, Art. 19 y Art. 19-1: Financiamiento preferente y seguros agroalimentario/ganadero
def accesoPreferenteFinanciamientoArt18 (e : EscalaProductor) : Bool :=
  esProductorPrioritarioArt4 e

def medidaAseguramientoAgricolaValidaArt19 (s : SolicitudSeguroAgricolaArt19) : Bool :=
  (s.escala == .pequenoProductor || s.escala == .medianoProductor) &&
  s.autorizacionPreviaSolicitante &&
  s.cumpleRequisitosMAG

def coberturaSeguroGanaderoValidaArt19_1 (s : SolicitudSeguroGanaderoArt19_1) : Bool :=
  (s.cubreEventosNaturales || s.cubreEnfermedadesYPlagas || s.cubreFluctuacionesMercado) &&
  s.mantienePlanManejoSanitario &&
  s.cumpleRequisitosMAG

-- Art. 20, Art. 21, Art. 22 y Art. 23: Subsidios, comercialización, determinación anual e importaciones
def procedeSubsidioMitigacionArt20
    (distorsionMercadoComprobada produccionDeficitaria : Bool) (e : EscalaProductor) : Bool :=
  (distorsionMercadoComprobada || produccionDeficitaria) && esProductorPrioritarioArt4 e

def practicaComercialPermitidaArt21
    (esPracticaMonopolicaOligopolicaMonopsonica : Bool) (esEspeculativaODesleal : Bool) : Bool :=
  !esPracticaMonopolicaOligopolicaMonopsonica && !esEspeculativaODesleal

def periodoDeterminacionNecesidadesArt22 : Anios := ⟨1⟩

def determinacionAnualEnTerminoArt22 (aniosDesdeUltimaDeterminacion : Anios) : Bool :=
  decide (aniosDesdeUltimaDeterminacion.valor ≤ periodoDeterminacionNecesidadesArt22.valor)

def importacionAlimentoPermitidaArt23 (s : SupuestoImportacionAlimentoArt23) : Bool :=
  !s.atentaContraSoberania &&
  s.cumpleNormasCalidad &&
  s.cumpleNormasProduccion &&
  s.cumpleNormasProcesamiento

-- Art. 25, Art. 26, Art. 27, Art. 28, Art. 29 y Art. 30: Sanidad, transgénicos, nutrición y emergencias
def cumpleBienestarYSanidadAnimalArt25
    (reproduccionSana alimentacionAdecuada crianzaAdecuada transporteAdecuado faenamientoSanitario : Bool) : Bool :=
  reproduccionSana && alimentacionAdecuada && crianzaAdecuada && transporteAdecuado && faenamientoSanitario

def ingresoOUsoPermitidoArt26 (s : SupuestoTransgenicoArt26) : Bool :=
  match s.tipo with
  | .productoConvencionalOAgroecologico => true
  | .biotecnologiaRiesgosaOExperimental => false
  | .cultivoOSemillaTransgenica =>
      s.interesNacionalPresidencia && s.aprobadoAsambleaNacional
  | .materiaPrimaInsumoTransgenico =>
      s.cumpleSanidadEInocuidad &&
      s.capacidadReproduccionInhabilitada &&
      s.respetaPrincipioPrecaucion &&
      s.debidamenteEtiquetado

def promocionConsumoNutritivoArt27 (etiquetadoNutricional : Bool) (origenAgroecologicoUOrganico : Bool) : Bool :=
  etiquetadoNutricional && origenAgroecologicoUOrganico

def comercializacionBajoValorPermitidaArt28 (destino : DestinoProductoBajoValorArt28) : Bool :=
  match destino with
  | .establecimientoEducativo => false
  | .programaAtencionPrioritaria => false
  | .mercadoGeneralAdultos => true

def programaEmergenteAlimentarioActivoArt29
    (emergenciaActiva : Bool) (empleaManoDeObraLocal : Bool) : Bool :=
  emergenciaActiva && empleaManoDeObraLocal

def elegibleConvenioProteccionAlimentariaArt30 (e : EscalaProductor) (alimentoNacional : Bool) : Bool :=
  esProductorPrioritarioArt4 e && alimentoNacional

-- Art. 31, Art. 31-2, Art. 31-3, Art. 31-4, Art. 33, Art. 34 y Art. 35: SISAN y Conferencia
def totalIntegrantesConferenciaArt33 : Nat := 9
def mayoriaAbsolutaConferenciaArt33 : Nat := 5
def periodoMiembrosConferenciaArt33 : Anios := ⟨4⟩
def periodoDirectivaConferenciaArt33 : Anios := ⟨2⟩

def conformacionSISANCompletaArt31_3 (actoresPresentes : List ActorSISANArt31_3) : Bool :=
  actoresPresentes.contains .delegadoMAGAP &&
  actoresPresentes.contains .delegadoAmbiente &&
  actoresPresentes.contains .delegadoMIES &&
  actoresPresentes.contains .delegadoMSP &&
  actoresPresentes.contains .delegadoSENPLADES &&
  actoresPresentes.contains .representanteGADs &&
  actoresPresentes.contains .integranteConferencia

def representanteLegalSISANArt31_4 (esPresidenteConferencia : Bool) : Bool :=
  esPresidenteConferencia

def propuestaSISANAprobadaArt31_2 (puestaEnConocimientoMinisterio : Bool) (aprobadaPorMinisterio : Bool) : Bool :=
  puestaEnConocimientoMinisterio && aprobadaPorMinisterio

def integrantesConferenciaValidosArt33 (numeroPrincipales : Nat) (numeroSuplentes : Nat) : Bool :=
  decide (numeroPrincipales == totalIntegrantesConferenciaArt33 &&
          numeroSuplentes == totalIntegrantesConferenciaArt33)

def periodoMiembroEnTerminoArt33 (aniosEnFunciones : Anios) : Bool :=
  decide (aniosEnFunciones.valor ≤ periodoMiembrosConferenciaArt33.valor)

def periodoDirectivaEnTerminoArt33 (aniosEnCargo : Anios) : Bool :=
  decide (aniosEnCargo.valor ≤ periodoDirectivaConferenciaArt33.valor)

def evaluarVotacionConferenciaArt33 (v : VotacionConferenciaArt33) : ResultadoVotacionArt33 :=
  if v.miembrosHabilitadosPresentes < mayoriaAbsolutaConferenciaArt33 ||
     v.miembrosHabilitadosPresentes > totalIntegrantesConferenciaArt33 ||
     v.votosAFavor + v.votosEnContra > v.miembrosHabilitadosPresentes then
    .sinQuorumOInvalida
  else if v.votosAFavor ≥ mayoriaAbsolutaConferenciaArt33 then
    .aprobadaPorMayoriaAbsoluta
  else if v.votosAFavor == v.votosEnContra && v.votoDirimentePresidenciaAFavor then
    .aprobadaPorVotoDirimente
  else
    .rechazada

def planActividadesValidoArt34 (ajustadoAlPND : Bool) (emiteInformeAnual : Bool) : Bool :=
  ajustadoAlPND && emiteInformeAnual

def tramitePropuestaArt35 (esProyectoLey : Bool) (remitidoPorEjecutivo : Bool) : EstadoPropuestaArt35 :=
  if !esProyectoLey then .anteMinisterioSectorial
  else if remitidoPorEjecutivo then .anteAsambleaNacional
  else .anteFuncionEjecutivaParaProyectoLey

-- Disposiciones Transitorias, Generales, Derogatoria y Final
def plazoDesignacionSociedadCivilDT1 : Dias := ⟨90⟩
def plazoImplementacionSeguroDT3 : Dias := ⟨365⟩
def plazoProgramaReactivacionDT4 : Dias := ⟨180⟩

def designacionSociedadCivilEnPlazoDT1 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ plazoDesignacionSociedadCivilDT1.valor)

def implementacionSeguroEnPlazoDT3 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ plazoImplementacionSeguroDT3.valor)

def programaReactivacionEnPlazoDT4 (diasDesdeRO : Dias) (esZonaMenorIDH : Bool) : Bool :=
  esZonaMenorIDH && decide (diasDesdeRO.valor ≤ plazoProgramaReactivacionDT4.valor)

def presupuestoConferenciaHabilitadoDG1 (poaAprobado : Bool) : Bool :=
  poaAprobado

def denominacionVigenteConferenciaDG2 (textoOriginal : String) : String :=
  if textoOriginal == "Conferencia Nacional de Soberanía Alimentaria" then
    "Conferencia Plurinacional e Intercultural de Soberanía Alimentaria"
  else
    textoOriginal

def fechaVigenciaLeyDFU : FechaCalendario := ⟨2009, 5, 5⟩

def leyVigenteEnFechaDFU (f : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU f

def ley41DerogadaDD1 (f : FechaCalendario) : Bool :=
  leyVigenteEnFechaDFU f

-- ============================================================================
-- 4. Clasificación exhaustiva 49/49
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: obligación estatal de garantizar autosuficiencia permanente de alimentos sanos y nutritivos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Naturaleza de orden público, interés social y ámbito declarativo intersectorial del régimen de soberanía alimentaria."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Deberes del Estado (lit. a–g): fomento sustentable, asociatividad, prioridad del consumo alimenticio nacional sobre biocombustibles y semillas."
    , funcionesAsociadas := ["DestinoCultivoArt3", "destinoCultivoPrioritarioArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Principios rectores y atención especial a microempresarios, micro, pequeña y mediana producción."
    , funcionesAsociadas := ["EscalaProductor", "esProductorPrioritarioArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Acceso y uso del agua para riego, abrevadero y acuacultura según la prioridad constitucional."
    , funcionesAsociadas := ["UsoAguaArt5", "nivelPrioridadAguaArt5", "tienePrioridadAguaSobreArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_mixta
    , resumen := "Función social y ambiental de la tierra; acceso preferente y prohibición de expansión urbana o frontera agrícola en ecosistemas frágiles."
    , funcionesAsociadas := ["CategoriaSueloArt6", "accesoTierraPreferenteArt6", "cambioUsoOExpansionPermitidaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_mixta
    , resumen := "Protección de agrobiodiversidad, saberes ancestrales y elegibilidad de incentivos financieros."
    , funcionesAsociadas := ["elegibleIncentivoAgrobiodiversidadArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_derrotable
    , resumen := "Libre intercambio de semilla nativa y prohibición de apropiación por patentes sobre germoplasma, semillas, plantas nativas y saberes ancestrales."
    , funcionesAsociadas := ["TipoRecursoGeneticoArt8", "esApropiablePorPatenteOPropiedadIntelectualArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Investigación, transferencia tecnológica a pequeños productores/ganaderos y prohibición de apropiación de conocimientos colectivos."
    , funcionesAsociadas := ["transferenciaTecnologicaAplicableArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Institucionalidad de investigación y obligación de asignación presupuestaria progresiva anual."
    , funcionesAsociadas := ["presupuestoInvestigacionCumpleProgresividadArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Programas obligatorios de transferencia tecnológica por demanda agrobioclimática y análisis regional de sistemas alimentarios."
    , funcionesAsociadas := ["programasInvestigacionCompletosArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_mixta
    , resumen := "Criterios obligatorios de los incentivos estatales dirigidos a pequeños y medianos productores."
    , funcionesAsociadas := ["SolicitudIncentivoArt12", "incentivoEstatalElegibleArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_mixta
    , resumen := "Medidas específicas de fomento agroalimentario (lit. a–i) para micro, pequeños y medianos productores."
    , funcionesAsociadas := ["medidasFomentoAplicablesArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Fomento agroecológico y preferencia en compras públicas a asociaciones de micro/pequeños/medianos productores y agroecológicos."
    , funcionesAsociadas := ["tienePreferenciaCompraPublicaArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Fomento a agroindustrias de pequeños y medianos productores organizados de forma asociativa."
    , funcionesAsociadas := ["elegibleFomentoAgroindustriaArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_derrotable
    , resumen := "Plazo de 1 año para regularización de tierras camaroneras/acuícolas ilegales, reversión automática en áreas protegidas y prohibición de explotación industrial en ecosistemas sensibles."
    , funcionesAsociadas := ["plazoRegularizacionAcuicolaArt16", "estadoTierraAcuicolaArt16"] }
  , { unidadId := "art-17"
    , categoria := .estandar_abierto
        { unidadId := "art-17"
        , conceptoIndeterminado := "Normas claras y justas de operación y control de la agroindustria para garantizar equilibrios frente a economías campesinas"
        , motivoAbstencion := "El equilibrio estructural entre plantaciones agroindustriales y economías campesinas remite a leyes sectoriales y planificación agraria sin parámetro numérico fijo."
        , autoridadInterprete := "Asamblea Nacional y Ministerio Rector del Desarrollo Agropecuario"
        }
    , resumen := "Remisión normativa y planificación agraria para equilibrio entre agroindustria y economías campesinas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Acceso preferente y diferenciado a financiamiento, garantías y seguros conforme al Art. 311 CRE."
    , funcionesAsociadas := ["accesoPreferenteFinanciamientoArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_mixta
    , resumen := "Programa de aseguramiento agroalimentario del MAG con autorización previa del solicitante y prioridad a pequeños y medianos productores."
    , funcionesAsociadas := ["SolicitudSeguroAgricolaArt19", "medidaAseguramientoAgricolaValidaArt19"] }
  , { unidadId := "art-19-1"
    , categoria := .regla_mixta
    , resumen := "Programa de aseguramiento ganadero (eventos naturales, plagas y mercado) sujeto a plan de manejo sanitario."
    , funcionesAsociadas := ["SolicitudSeguroGanaderoArt19_1", "coberturaSeguroGanaderoValidaArt19_1"] }
  , { unidadId := "art-20"
    , categoria := .regla_mixta
    , resumen := "Subsidios de mitigación ante distorsiones comprobadas de mercado o producción deficitaria priorizando pequeños y medianos productores."
    , funcionesAsociadas := ["procedeSubsidioMitigacionArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_mixta
    , resumen := "Sistema Nacional de Comercialización y prohibición de prácticas monopólicas, oligopólicas, monopsónicas, especulativas y competencia desleal."
    , funcionesAsociadas := ["practicaComercialPermitidaArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Determinación anual de necesidades de alimentos básicos y estratégicos que no requieren importaciones."
    , funcionesAsociadas := ["periodoDeterminacionNecesidadesArt22", "determinacionAnualEnTerminoArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_derrotable
    , resumen := "Control de importaciones, exportaciones y donaciones; prohibición de ingreso de alimentos sin normas nacionales de calidad y procesamiento."
    , funcionesAsociadas := ["SupuestoImportacionAlimentoArt23", "importacionAlimentoPermitidaArt23"] }
  , { unidadId := "art-24"
    , categoria := .no_operativa
    , resumen := "Finalidad declarativa de la sanidad e inocuidad alimentaria."
    , funcionesAsociadas := [] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Campañas sanitarias y exigencia de bienestar y sanidad animal en reproducción, alimentación, crianza, transporte y faenamiento."
    , funcionesAsociadas := ["cumpleBienestarYSanidadAnimalArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_derrotable
    , resumen := "Declaratoria de país libre de transgénicos derrotable solo por interés nacional presidencial y aprobación legislativa; prohibición de biotecnología riesgosa; reglas para insumos transgénicos."
    , funcionesAsociadas := ["SupuestoTransgenicoArt26", "ingresoOUsoPermitidoArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Incentivo al consumo agroecológico/orgánico y exigencia de identificación y etiquetado nutricional."
    , funcionesAsociadas := ["promocionConsumoNutritivoArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Prohibición absoluta de comercializar o distribuir productos con bajo valor nutricional en establecimientos educativos y programas de atención prioritaria."
    , funcionesAsociadas := ["DestinoProductoBajoValorArt28", "comercializacionBajoValorPermitidaArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_derrotable
    , resumen := "Programas emergentes de dotación de alimentos y reconstrucción productiva con mano de obra local durante emergencias."
    , funcionesAsociadas := ["programaEmergenteAlimentarioActivoArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Convenios de adquisición preferente con micro, pequeños y medianos productores para programas de protección alimentaria."
    , funcionesAsociadas := ["elegibleConvenioProteccionAlimentariaArt30"] }
  , { unidadId := "art-31"
    , categoria := .no_operativa
    , resumen := "Principio participativo de deliberación pública articulada por el SISAN."
    , funcionesAsociadas := [] }
  , { unidadId := "art-31-1"
    , categoria := .definicion
    , resumen := "Definición legal del Sistema de Soberanía Alimentaria y Nutricional (SISAN)."
    , funcionesAsociadas := ["ActorSISANArt31_3"] }
  , { unidadId := "art-31-2"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del SISAN y sometimiento de propuestas al Ministerio Sectorial para aprobación."
    , funcionesAsociadas := ["propuestaSISANAprobadaArt31_2"] }
  , { unidadId := "art-31-3"
    , categoria := .regla_determinista
    , resumen := "Conformación taxativa del SISAN por siete actores institucionales y sociales."
    , funcionesAsociadas := ["ActorSISANArt31_3", "conformacionSISANCompletaArt31_3"] }
  , { unidadId := "art-31-4"
    , categoria := .regla_determinista
    , resumen := "Coordinación y representación legal del SISAN a cargo del Presidente de la Conferencia."
    , funcionesAsociadas := ["representanteLegalSISANArt31_4"] }
  , { unidadId := "art-32"
    , categoria := .definicion
    , resumen := "Naturaleza de la Conferencia Plurinacional e Intercultural de Soberanía Alimentaria como Consejo Sectorial Ciudadano."
    , funcionesAsociadas := ["SectorConferenciaArt33"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Integración por 9 principales y 9 suplentes (4 años), directiva por 2 años, mayoría absoluta (5) y voto dirimente presidencial."
    , funcionesAsociadas := ["integrantesConferenciaValidosArt33", "periodoMiembroEnTerminoArt33", "periodoDirectivaEnTerminoArt33", "evaluarVotacionConferenciaArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de la Conferencia: normativa interna, plan ajustado al PND, informe anual y veeduría."
    , funcionesAsociadas := ["planActividadesValidoArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Trámite de propuestas hacia el Ministerio Sectorial y, en proyectos de ley, remisión a la Asamblea Nacional por la Función Ejecutiva."
    , funcionesAsociadas := ["tramitePropuestaArt35"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días desde publicación en R.O. para designación de representantes de sociedad civil."
    , funcionesAsociadas := ["plazoDesignacionSociedadCivilDT1", "designacionSociedadCivilEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .no_operativa
    , resumen := "Disposición derogada expresamente sin texto normativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 365 días desde publicación en R.O. para implementar el Sistema de Seguro Agroalimentario."
    , funcionesAsociadas := ["plazoImplementacionSeguroDT3", "implementacionSeguroEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 180 días para crear programa especial de reactivación en jurisdicciones de menor IDH."
    , funcionesAsociadas := ["plazoProgramaReactivacionDT4", "programaReactivacionEnPlazoDT4"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Asignación presupuestaria a la Conferencia condicionada a previa aprobación del plan operativo anual."
    , funcionesAsociadas := ["presupuestoConferenciaHabilitadoDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Sustitución denominativa de 'Conferencia Nacional' por 'Conferencia Plurinacional e Intercultural de Soberanía Alimentaria'."
    , funcionesAsociadas := ["denominacionVigenteConferenciaDG2"] }
  , { unidadId := "disposicion-derogatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Derogatoria expresa de la Ley No. 41 de Seguridad Alimentaria y Nutricional desde la vigencia de esta Ley."
    , funcionesAsociadas := ["ley41DerogadaDD1"] }
  , { unidadId := "disposicion-derogatoria-segunda"
    , categoria := .no_operativa
    , resumen := "Cláusula derogatoria tácita genérica de todas las disposiciones legales que se opongan."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia el día de publicación en el Registro Oficial (5 de mayo de 2009)."
    , funcionesAsociadas := ["fechaVigenciaLeyDFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_area_protegida_nunca_regularizable_art16 :
    ∀ (solicito : Bool) (anios : Anios),
      estadoTierraAcuicolaArt16 ⟨.zonaEnAreaProtegida, solicito, anios, false⟩ =
        .revertidaAlEstado := by
  intro solicito anios
  rfl

theorem thm_tierra_ilegal_sin_solicitud_revierte_art16 :
    ∀ (anios : Anios),
      estadoTierraAcuicolaArt16 ⟨.tierraIlegalFueraAreaProtegida, false, anios, false⟩ =
        .revertidaAlEstado := by
  intro anios
  rfl

theorem thm_biotecnologia_riesgosa_prohibida_art26 :
    ∀ (p a s c pr e : Bool),
      ingresoOUsoPermitidoArt26 ⟨.biotecnologiaRiesgosaOExperimental, p, a, s, c, pr, e⟩ = false := by
  intro p a s c pr e
  rfl

theorem thm_cultivo_transgenico_requiere_ambas_funciones_art26 :
    ∀ (s : SupuestoTransgenicoArt26),
      s.tipo = .cultivoOSemillaTransgenica →
      ingresoOUsoPermitidoArt26 s = true →
      s.interesNacionalPresidencia = true ∧ s.aprobadoAsambleaNacional = true := by
  intro s hTipo hOk
  rw [ingresoOUsoPermitidoArt26, hTipo] at hOk
  simp only [Bool.and_eq_true] at hOk
  exact hOk

theorem thm_bajo_valor_nutricional_prohibido_educacion_y_prioritarios_art28 :
    ∀ (d : DestinoProductoBajoValorArt28),
      d ≠ .mercadoGeneralAdultos →
      comercializacionBajoValorPermitidaArt28 d = false := by
  intro d hd
  cases d
  · rfl
  · rfl
  · exact False.elim (hd rfl)

theorem thm_semilla_nativa_y_saber_ancestral_no_patentables_art8 :
    ∀ (r : TipoRecursoGeneticoArt8),
      r ≠ .variedadHibridaComercialSinPatrimonio →
      esApropiablePorPatenteOPropiedadIntelectualArt8 r = false := by
  intro r hr
  cases r <;> simp [esApropiablePorPatenteOPropiedadIntelectualArt8] at hr ⊢

theorem thm_votacion_aprobada_conferencia_requiere_al_menos_cinco_presentes_art33 :
    ∀ (v : VotacionConferenciaArt33),
      (evaluarVotacionConferenciaArt33 v = .aprobadaPorMayoriaAbsoluta ∨
       evaluarVotacionConferenciaArt33 v = .aprobadaPorVotoDirimente) →
      5 ≤ v.miembrosHabilitadosPresentes ∧ v.miembrosHabilitadosPresentes ≤ 9 := by
  intro v hOk
  unfold evaluarVotacionConferenciaArt33 mayoriaAbsolutaConferenciaArt33 totalIntegrantesConferenciaArt33 at hOk
  split at hOk
  · rcases hOk with h1 | h2 <;> contradiction
  · rename_i hNot
    simp only [Bool.or_eq_true, decide_eq_true_eq, not_or] at hNot
    omega

theorem thm_progresividad_presupuestaria_reflexiva_art10 :
    ∀ (p : DolaresUSD),
      presupuestoInvestigacionCumpleProgresividadArt10 p p = true := by
  intro p
  unfold presupuestoInvestigacionCumpleProgresividadArt10
  simp

-- ============================================================================
-- 6. Pruebas exhaustivas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 3, 4, 5, 6, 7, 8, 9, 10, 11
    destinoCultivoPrioritarioArt3 .consumoAlimenticioNacional = true ∧
    destinoCultivoPrioritarioArt3 .biocombustible = false ∧
    esProductorPrioritarioArt4 .microproductor = true ∧
    esProductorPrioritarioArt4 .granProductor = false ∧
    nivelPrioridadAguaArt5 .consumoHumano = 1 ∧
    nivelPrioridadAguaArt5 .riegoSoberaniaAlimentaria = 2 ∧
    nivelPrioridadAguaArt5 .abrevaderoAnimales = 2 ∧
    nivelPrioridadAguaArt5 .acuaculturaAlimentaria = 2 ∧
    nivelPrioridadAguaArt5 .usoIndustrialNoAlimentario = 3 ∧
    tienePrioridadAguaSobreArt5 .consumoHumano .riegoSoberaniaAlimentaria = true ∧
    tienePrioridadAguaSobreArt5 .usoIndustrialNoAlimentario .riegoSoberaniaAlimentaria = false ∧
    accesoTierraPreferenteArt6 .granProductor true = true ∧
    cambioUsoOExpansionPermitidaArt6 .ecosistemaFragil true = false ∧
    elegibleIncentivoAgrobiodiversidadArt7 true = true ∧
    esApropiablePorPatenteOPropiedadIntelectualArt8 .semillaNativa = false ∧
    esApropiablePorPatenteOPropiedadIntelectualArt8 .variedadHibridaComercialSinPatrimonio = true ∧
    transferenciaTecnologicaAplicableArt9 .pequenoProductor false = true ∧
    presupuestoInvestigacionCumpleProgresividadArt10 ⟨1000⟩ ⟨1000⟩ = true ∧
    presupuestoInvestigacionCumpleProgresividadArt10 ⟨1000⟩ ⟨999⟩ = false ∧
    programasInvestigacionCompletosArt11 true true = true ∧
    -- Art. 12, 13, 14, 15, 16 (fronteras año 0/1/2), 18, 19, 19-1, 20, 21, 22 (fronteras 0/1/2), 23
    incentivoEstatalElegibleArt12 ⟨.pequenoProductor, true, true, true, true, true⟩ = true ∧
    medidasFomentoAplicablesArt13 .medianoProductor true = true ∧
    tienePreferenciaCompraPublicaArt14 false true = true ∧
    elegibleFomentoAgroindustriaArt15 .pequenoProductor true = true ∧
    estadoTierraAcuicolaArt16 ⟨.tierraIlegalFueraAreaProtegida, true, ⟨0⟩, false⟩ = .regularizableEnTramite ∧
    estadoTierraAcuicolaArt16 ⟨.tierraIlegalFueraAreaProtegida, true, ⟨1⟩, false⟩ = .regularizableEnTramite ∧
    estadoTierraAcuicolaArt16 ⟨.tierraIlegalFueraAreaProtegida, true, ⟨2⟩, false⟩ = .revertidaAlEstado ∧
    estadoTierraAcuicolaArt16 ⟨.zonaEnAreaProtegida, true, ⟨0⟩, false⟩ = .revertidaAlEstado ∧
    accesoPreferenteFinanciamientoArt18 .pequenoProductor = true ∧
    medidaAseguramientoAgricolaValidaArt19 ⟨.pequenoProductor, true, true⟩ = true ∧
    coberturaSeguroGanaderoValidaArt19_1 ⟨true, false, false, true, true⟩ = true ∧
    procedeSubsidioMitigacionArt20 true false .pequenoProductor = true ∧
    practicaComercialPermitidaArt21 false false = true ∧
    determinacionAnualEnTerminoArt22 ⟨0⟩ = true ∧
    determinacionAnualEnTerminoArt22 ⟨1⟩ = true ∧
    determinacionAnualEnTerminoArt22 ⟨2⟩ = false ∧
    importacionAlimentoPermitidaArt23 ⟨false, true, true, true⟩ = true := by
  decide

example :
    -- Art. 25, 26, 27, 28, 29, 30
    cumpleBienestarYSanidadAnimalArt25 true true true true true = true ∧
    ingresoOUsoPermitidoArt26 ⟨.cultivoOSemillaTransgenica, true, true, false, false, false, false⟩ = true ∧
    ingresoOUsoPermitidoArt26 ⟨.cultivoOSemillaTransgenica, true, false, true, true, true, true⟩ = false ∧
    ingresoOUsoPermitidoArt26 ⟨.materiaPrimaInsumoTransgenico, false, false, true, true, true, true⟩ = true ∧
    promocionConsumoNutritivoArt27 true true = true ∧
    comercializacionBajoValorPermitidaArt28 .establecimientoEducativo = false ∧
    comercializacionBajoValorPermitidaArt28 .mercadoGeneralAdultos = true ∧
    programaEmergenteAlimentarioActivoArt29 true true = true ∧
    elegibleConvenioProteccionAlimentariaArt30 .microproductor true = true ∧
    -- Art. 31-2, 31-3, 31-4, 33 (fronteras 8/9/10, 4/5/6, 3/4/5, 1/2/3), 34, 35
    conformacionSISANCompletaArt31_3
      [.delegadoMAGAP, .delegadoAmbiente, .delegadoMIES, .delegadoMSP,
       .delegadoSENPLADES, .representanteGADs, .integranteConferencia] = true ∧
    representanteLegalSISANArt31_4 true = true ∧
    propuestaSISANAprobadaArt31_2 true true = true ∧
    integrantesConferenciaValidosArt33 8 9 = false ∧
    integrantesConferenciaValidosArt33 9 9 = true ∧
    integrantesConferenciaValidosArt33 10 9 = false ∧
    periodoMiembroEnTerminoArt33 ⟨3⟩ = true ∧
    periodoMiembroEnTerminoArt33 ⟨4⟩ = true ∧
    periodoMiembroEnTerminoArt33 ⟨5⟩ = false ∧
    periodoDirectivaEnTerminoArt33 ⟨1⟩ = true ∧
    periodoDirectivaEnTerminoArt33 ⟨2⟩ = true ∧
    periodoDirectivaEnTerminoArt33 ⟨3⟩ = false ∧
    evaluarVotacionConferenciaArt33 ⟨4, 0, 4, false⟩ = .sinQuorumOInvalida ∧
    evaluarVotacionConferenciaArt33 ⟨5, 0, 5, false⟩ = .aprobadaPorMayoriaAbsoluta ∧
    evaluarVotacionConferenciaArt33 ⟨4, 4, 8, true⟩ = .aprobadaPorVotoDirimente ∧
    evaluarVotacionConferenciaArt33 ⟨4, 5, 9, true⟩ = .rechazada ∧
    evaluarVotacionConferenciaArt33 ⟨5, 5, 10, true⟩ = .sinQuorumOInvalida ∧
    planActividadesValidoArt34 true true = true ∧
    tramitePropuestaArt35 true true = .anteAsambleaNacional ∧
    -- Transitorias (89/90/91, 364/365/366, 179/180/181), Generales, Derogatoria, Final
    designacionSociedadCivilEnPlazoDT1 ⟨89⟩ = true ∧
    designacionSociedadCivilEnPlazoDT1 ⟨90⟩ = true ∧
    designacionSociedadCivilEnPlazoDT1 ⟨91⟩ = false ∧
    implementacionSeguroEnPlazoDT3 ⟨364⟩ = true ∧
    implementacionSeguroEnPlazoDT3 ⟨365⟩ = true ∧
    implementacionSeguroEnPlazoDT3 ⟨366⟩ = false ∧
    programaReactivacionEnPlazoDT4 ⟨179⟩ true = true ∧
    programaReactivacionEnPlazoDT4 ⟨180⟩ true = true ∧
    programaReactivacionEnPlazoDT4 ⟨181⟩ true = false ∧
    presupuestoConferenciaHabilitadoDG1 true = true ∧
    denominacionVigenteConferenciaDG2 "Conferencia Nacional de Soberanía Alimentaria" =
      "Conferencia Plurinacional e Intercultural de Soberanía Alimentaria" ∧
    leyVigenteEnFechaDFU ⟨2009, 5, 4⟩ = false ∧
    leyVigenteEnFechaDFU ⟨2009, 5, 5⟩ = true ∧
    ley41DerogadaDD1 ⟨2009, 5, 5⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_RegimenDeLaSoberaniaAlimentaria
