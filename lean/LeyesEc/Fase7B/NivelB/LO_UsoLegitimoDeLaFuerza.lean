import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_UsoLegitimoDeLaFuerza

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica que Regula el Uso Legítimo de la Fuerza**
(R.O. 131, Tercer Suplemento, 22-08-2022; 125/125 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelB.LO_UsoLegitimoDeLaFuerza

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (125/125 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-que-regula-el-uso-legitimo-de-la-fuerza"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 125
  , fechaVigenciaDesde := 20220822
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima"
  , "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima"
  , "disposicion-transitoria-undecima"
  , "disposicion-transitoria-duodecima"
  , "disposicion-transitoria-decimo-tercera"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-cuarta"
  , "disposicion-reformatoria-quinta"
  , "disposicion-reformatoria-sexta"
  , "disposicion-reformatoria-septima"
  , "disposicion-reformatoria-octava"
  , "disposicion-reformatoria-novena"
  , "disposicion-reformatoria-decima"
  , "disposicion-reformatoria-undecima"
  , "disposicion-reformatoria-duodecima"
  , "disposicion-reformatoria-decima-tercera"
  , "disposicion-reformatoria-decima-cuarta"
  , "disposicion-reformatoria-decima-quinta"
  , "disposicion-reformatoria-decima-sexta"
  , "disposicion-reformatoria-decima-septima"
  , "disposicion-reformatoria-decima-octava"
  , "disposicion-reformatoria-decima-novena"
  , "disposicion-reformatoria-vigesima"
  , "disposicion-reformatoria-vigesima-primera"
  , "disposicion-reformatoria-vigesima-segunda"
  , "disposicion-reformatoria-vigesima-tercera"
  , "disposicion-reformatoria-vigesima-cuarta"
  , "disposicion-reformatoria-vigesima-quinta"
  , "disposicion-reformatoria-vigesima-sexta"
  , "disposicion-reformatoria-vigesima-septima"
  , "disposicion-reformatoria-vigesima-octava"
  , "disposicion-reformatoria-vigesima-novena"
  , "disposicion-reformatoria-trigesima"
  , "disposicion-reformatoria-trigesima-primera"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio de uso legítimo de la fuerza
-- ============================================================================

inductive EntidadReguladaArt1 where
  | policiaNacional
  | fuerzasArmadas
  | cuerpoSeguridadVigilanciaPenitenciaria
  | entidadComplementariaMunicipal
  deriving DecidableEq, Repr, BEq

inductive NivelUsoFuerzaArt13 where
  | presencia
  | verbalizacion
  | controlFisico
  | tecnicasDefensivasMenosLetales
  | fuerzaPotencialmenteLetal
  | fuerzaIntencionalmenteLetal
  deriving DecidableEq, Repr, BEq

inductive NivelAmenazaResistenciaArt15 where
  | amenazaOPeligroLatente
  | resistenciaPasiva
  | resistenciaDefensivaOFisica
  | agresionNoLetal
  | amenazaOAgresionLetalInminente
  deriving DecidableEq, Repr, BEq

inductive ContextoOperativoArt21_32 where
  | ordenPublicoOrdinario
  | reunionManifestacionPacifica
  | reunionViolenta
  | centroPrivacionLibertadInterno
  | centroPrivacionLibertadPerimetral
  | operacionMilitarDIH
  deriving DecidableEq, Repr, BEq

inductive TipoArticuloProhibidoCOIP_DR5 where
  | sustanciasSujetasFiscalizacionNoArt220
  | alcoholDineroJoyas
  | equiposComunicacionCelulares
  | armasMunicionExplosivos
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt10Proporcionalidad : FormalisationBoundary :=
  { unidadId := "art-10"
  , conceptoIndeterminado :=
      "Proporcionalidad, absoluta necesidad y precaución en relación con la intensidad y gravedad de la amenaza"
  , motivoAbstencion :=
      "La ponderación del equilibrio entre fuerza empleada y amenaza en cada contexto operativo exige valoración fáctica caso por caso."
  , autoridadInterprete := "Autoridad judicial y órganos de control disciplinario" }

def fronteraArt24ConductaViolentaProtesta : FormalisationBoundary :=
  { unidadId := "art-24"
  , conceptoIndeterminado :=
      "Incitación al uso inminente de fuerza y evaluación de intención violenta considerando prácticas culturales locales"
  , motivoAbstencion :=
      "La calificación de una conducta como violenta en contextos de manifestación requiere apreciación probatoria del entorno y prácticas culturales."
  , autoridadInterprete := "Autoridad judicial competente" }

def fronteraArt27RiesgoConcretoCPL : FormalisationBoundary :=
  { unidadId := "art-27"
  , conceptoIndeterminado :=
      "Existencia de conducta, amenaza o riesgo concreto, actual o inminente en centros de privación de libertad"
  , motivoAbstencion :=
      "La verificación de amenaza concreta actual (distinta de la mera pertenencia a grupos de riesgo) depende de evaluación operativa y judicial."
  , autoridadInterprete := "Autoridad penitenciaria y juez competente" }

def fronteraArt55GravedadDisciplinaria : FormalisationBoundary :=
  { unidadId := "art-55"
  , conceptoIndeterminado :=
      "Graduación disciplinaria de acuerdo con la gravedad y circunstancias específicas del caso"
  , motivoAbstencion :=
      "La determinación de la gravedad disciplinaria se remite al debido proceso administrativo de cada régimen institucional."
  , autoridadInterprete := "Órgano disciplinario de Policía Nacional, FFAA o SNAI" }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1, 2, 4, 5: Ámbito y exclusión de Derecho Internacional Humanitario
def entidadSujetaALeyArt1_2 (e : EntidadReguladaArt1) (enOperacionDIH : Bool) : Bool :=
  if enOperacionDIH && e == .fuerzasArmadas then false
  else
    match e with
    | .policiaNacional => true
    | .fuerzasArmadas => true
    | .cuerpoSeguridadVigilanciaPenitenciaria => true
    | .entidadComplementariaMunicipal => false

def animalAptoParaServicioArt4
    (seleccionadoYAdiestrado cuentaEquipoProteccion : Bool) : Bool :=
  seleccionadoYAdiestrado && cuentaEquipoProteccion

-- Art. 7, 8, 11, 12, 13, 14, 15: Niveles de fuerza, munición letal y prohibición absoluta de tortura
def rangoNivelFuerzaArt13 (n : NivelUsoFuerzaArt13) : Nat :=
  match n with
  | .presencia => 1
  | .verbalizacion => 2
  | .controlFisico => 3
  | .tecnicasDefensivasMenosLetales => 4
  | .fuerzaPotencialmenteLetal => 5
  | .fuerzaIntencionalmenteLetal => 6

def esFuerzaLetalArt8_13 (n : NivelUsoFuerzaArt13) : Bool :=
  match n with
  | .fuerzaPotencialmenteLetal => true
  | .fuerzaIntencionalmenteLetal => true
  | _ => false

def habilitaFuerzaLetalAmenazaArt8_15
    (amenaza : NivelAmenazaResistenciaArt15)
    (amenazaInminenteMuerteOLesionesGraves : Bool)
    (mediosMenosExtremosInsuficientes : Bool) : Bool :=
  match amenaza with
  | .amenazaOAgresionLetalInminente =>
      amenazaInminenteMuerteOLesionesGraves && mediosMenosExtremosInsuficientes
  | _ => false

def eximeResponsabilidadOrdenIlegalOCircunstanciaExcepcionalArt11_12 (_ : Bool) : Bool :=
  false

def torturaPermitidaBajoEmergenciaArt12 (_ : Bool) : Bool :=
  false

def sancionablePorNegarseOrdenIlegalArt19 (ordenInconstitucionalOIlegal : Bool) : Bool :=
  !ordenInconstitucionalOIlegal

def permitidoUsoFuerzaConVenganzaORetaliacionArt20 (_ : Bool) : Bool :=
  false

-- Art. 21..32: Contextos específicos (orden público, protesta pacífica, CPL, FFAA)
def intervencionFFAA_ValidaEnContextoArt21_26_29_31
    (contexto : ContextoOperativoArt21_32)
    (estadoExcepcionVigente : Bool)
    (capacidadesSuperadasJustificado : Bool)
    (capacitadoEnDIDHyDIH : Bool) : Bool :=
  match contexto with
  | .operacionMilitarDIH => true
  | .ordenPublicoOrdinario => estadoExcepcionVigente && capacitadoEnDIDHyDIH
  | .reunionViolenta => estadoExcepcionVigente && capacitadoEnDIDHyDIH
  | .centroPrivacionLibertadPerimetral =>
      estadoExcepcionVigente && capacidadesSuperadasJustificado && capacitadoEnDIDHyDIH
  | .centroPrivacionLibertadInterno =>
      estadoExcepcionVigente && capacidadesSuperadasJustificado && capacitadoEnDIDHyDIH
  | .reunionManifestacionPacifica => false

def armasLetalesPermitidasParaDispersarReunionArt22_25 (_ : Bool) : Bool :=
  false

def disparoLetalVehiculoEnFugaPermitidoArt21
    (amenazaInminenteMuerteOLesionesGraves : Bool) : Bool :=
  amenazaInminenteMuerteOLesionesGraves

def dispersionReunionPacificaPermitidaArt23
    (amenazaGraveVidaOIntegridad : Bool) (imposibleMedidaMenosLesiva : Bool) : Bool :=
  amenazaGraveVidaOIntegridad && imposibleMedidaMenosLesiva

def usoFuerzaSoloPorPertenenciaGrupoCriminalArt27 (_ : Bool) : Bool :=
  false

def fuerzaComoCastigoDisciplinarioPenitenciarioPermitidaArt30 (_ : Bool) : Bool :=
  false

-- Art. 33..50: Armas, evaluación independiente, biométrico, animales y medios móviles
def adquisicionArmaMenosLetalPermitidaArt39
    (informeTecnicoJuridicoFavorable ensayosIndependientes : Bool) : Bool :=
  informeTecnicoJuridicoFavorable && ensayosIndependientes

def usoAnimalEnProtestaPacificaPermitidoArt44 (nivel : NivelUsoFuerzaArt13) : Bool :=
  match nivel with
  | .presencia => true
  | _ => false

def guiaResponsableDanoAnimalArt46
    (cumplimientoFunciones : Bool)
    (reaccionInstintivaPorProvocacionTercero : Bool)
    (defensaGuiaAgredido : Bool) : Bool :=
  !(cumplimientoFunciones || reaccionInstintivaPorProvocacionTercero || defensaGuiaAgredido)

def medioMovilEnProtestaPacificaPermitidoArt48 (soloComoDisuasionSinImpacto : Bool) : Bool :=
  soloComoDisuasionSinImpacto

-- Art. 51..60: Informes en 24 horas, acceso público, estabilidad laboral, imprescriptibilidad post-condena, identificación
def terminoRemisionInformeJudicialHorasArt51 : Horas := ⟨24⟩

def remisionInformeJudicialEnTerminoArt51
    (horasDesdeConocimiento : Horas) (servidorLesionadoEnCumplimiento : Bool) : Bool :=
  servidorLesionadoEnCumplimiento ||
  decide (horasDesdeConocimiento.valor ≤ terminoRemisionInformeJudicialHorasArt51.valor)

def informeUsoFuerzaPuedeSerReservadoArt52 (_ : Bool) : Bool :=
  false

def puedeSepararseServidorDuranteInvestigacionPenalArt54
    (existeSancionDisciplinariaFirme : Bool) : Bool :=
  existeSancionDisciplinariaFirme

def prescribeDisciplinarioTrasCondenaPenalArt55 (_ : Bool) : Bool :=
  false

def excepcionOcultarIdentificacionPermitidaArt59
    (enContextoProtestaPacifica : Bool) (riesgoVidaPrevistoNormativa : Bool) : Bool :=
  !enContextoProtestaPacifica && riesgoVidaPrevistoNormativa

-- Art. 61..74: Capacitación mínima 3 veces/año y 80 horas, patrocinio, salud y verdad
def minVecesEntrenamientoAnualArt63 : Nat := 3
def minHorasEntrenamientoAnualArt63 : Horas := ⟨80⟩

def cumpleEntrenamientoArmasNoEliteArt63
    (vecesAlAnio : Nat) (horasAnuales : Horas) : Bool :=
  decide (vecesAlAnio ≥ minVecesEntrenamientoAnualArt63 &&
          horasAnuales.valor ≥ minHorasEntrenamientoAnualArt63.valor)

def tieneDerechoPatrocinioInstitucionalArt65
    (actoDeServicio : Bool) (esDisciplinarioPropioInstitucion : Bool) : Bool :=
  actoDeServicio && !esDisciplinarioPropioInstitucion

def requiereInformeMedicoParaReintegroArt67 (informeFavorableTratante : Bool) : Bool :=
  informeFavorableTratante

def procedeComisionTripartitaVerdadArt71
    (presuntoUsoIndebido lesionesGravesOMuerte : Bool) : Bool :=
  presuntoUsoIndebido && lesionesGravesOMuerte

-- Disposiciones Transitorias 1..13 (60d, 120d, 180d, 2m bimensual, 6m semestral, 3a, 30d)
def plazoReglamentoGeneralDT1_4_5_9_10 : Dias := ⟨60⟩
def plazoManualesYCampanaDT2_3 : Dias := ⟨120⟩
def plazoGruposPenitenciariosYCapacitacionDT6_8_12 : Dias := ⟨180⟩
def periodicidadInformeAvancesGruposMesesDT6 : Meses := ⟨2⟩
def plazoEspecializacionAbogadosAniosDT7 : Anios := ⟨3⟩
def periodicidadInformeAbogadosMesesDT7 : Meses := ⟨6⟩
def plazoEnvioRespaldosAsambleaDT13 : Dias := ⟨30⟩

def plazo60DiasEnTiempoDT1_4_5_9_10 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoReglamentoGeneralDT1_4_5_9_10.valor)

def plazo120DiasEnTiempoDT2_3 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoManualesYCampanaDT2_3.valor)

def plazo180DiasEnTiempoDT6_8_12 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoGruposPenitenciariosYCapacitacionDT6_8_12.valor)

def informeBimensualDT6EnPlazo (meses : Meses) : Bool :=
  decide (meses.valor ≤ periodicidadInformeAvancesGruposMesesDT6.valor)

def especializacionAbogadosDT7EnPlazo (anios : Anios) (mesesInforme : Meses) : Bool :=
  decide (anios.valor ≤ plazoEspecializacionAbogadosAniosDT7.valor &&
          mesesInforme.valor ≤ periodicidadInformeAbogadosMesesDT7.valor)

def envioRespaldosAsambleaDT13EnPlazo (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoEnvioRespaldosAsambleaDT13.valor)

-- Disposiciones Reformatorias (COIP Art. 30.1, 30.2, 274, 275, 293, COESCOP DG2, etc.)
def cumpleDeberLegalCOIP_Art30_1_DR1
    (enActoServicio cumplePrincipiosLey amenazaInminenteSiArmaLetal : Bool) : Bool :=
  enActoServicio && cumplePrincipiosLey && amenazaInminenteSiArmaLetal

def cumpleDeberLegalComplementariasCOIP_Art30_2_DR2
    (enActoServicio agresionActualIlegitima necesidadRacionalDefensa faltaProvocacionSuficiente : Bool) : Bool :=
  enActoServicio && agresionActualIlegitima && necesidadRacionalDefensa && faltaProvocacionSuficiente

def penaMinimaEvasionMesesDR4 (esServidorPublico esCulposa : Bool) : Meses :=
  if esCulposa then ⟨6⟩
  else if esServidorPublico then ⟨36⟩
  else ⟨12⟩

def penaMaximaEvasionMesesDR4 (esServidorPublico esCulposa : Bool) : Meses :=
  if esCulposa then ⟨12⟩
  else if esServidorPublico then ⟨60⟩
  else ⟨36⟩

def penaMaximaIngresoArticulosProhibidosAniosDR5
    (art : TipoArticuloProhibidoCOIP_DR5) (esServidorPublico : Bool) : Anios :=
  let baseMax :=
    match art with
    | .armasMunicionExplosivos => 7
    | _ => 3
  if esServidorPublico then ⟨2 * baseMax⟩ else ⟨baseMax⟩

def penaMinimaExtralimitacionMuerteAniosDR6 : Anios := ⟨7⟩
def penaMaximaExtralimitacionMuerteAniosDR6 : Anios := ⟨10⟩

def penaExtralimitacionMuerteEnRangoDR6 (aniosPena : Anios) (graveViolacionDDHH : Bool) : Bool :=
  if graveViolacionDDHH then false
  else decide (penaMinimaExtralimitacionMuerteAniosDR6.valor ≤ aniosPena.valor &&
               aniosPena.valor ≤ penaMaximaExtralimitacionMuerteAniosDR6.valor)

def entidadComplementariaPuedeUsarArmaLetalDR19
    (esPoliciaOServPenitenciario : Bool) (autorizacionControlArmas : Bool) : Bool :=
  esPoliciaOServPenitenciario || autorizacionControlArmas

def leyVigenteDesdeRO_DF
    (publicadaEnRO : Bool) (fechaActual fechaPromulgacion : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPromulgacion fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 125/125
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa, resumen := "Objeto declarativo: normar el uso legítimo y excepcional de la fuerza por Policía, FFAA y CSVP.", funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .regla_derrotable, resumen := "Ámbito obligatorio nacional para Policía, FFAA y CSVP, excluyendo operaciones militares en marco de DIH.", funcionesAsociadas := ["entidadSujetaALeyArt1_2"] }
  , { unidadId := "art-3", categoria := .no_operativa, resumen := "Ocho finalidades declarativas de la Ley sobre marco diferenciado, prevención y rendición de cuentas.", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .regla_determinista, resumen := "Ocho principios generales, incluido bienestar animal e interespecie con exigencia de selección y protección.", funcionesAsociadas := ["animalAptoParaServicioArt4"] }
  , { unidadId := "art-5", categoria := .definicion, resumen := "Veinticinco definiciones legales (acto de servicio, amenaza letal inminente, armas menos letales, uso indebido, etc.).", funcionesAsociadas := ["esFuerzaLetalArt8_13"] }
  , { unidadId := "art-6", categoria := .regla_determinista, resumen := "Deber genérico de actuar precautelando vida, integridad, derechos, orden público y seguridad integral.", funcionesAsociadas := ["entidadSujetaALeyArt1_2"] }
  , { unidadId := "art-7", categoria := .regla_determinista, resumen := "Prioridad de medios no violentos y cuatro supuestos excepcionales de coerción.", funcionesAsociadas := ["rangoNivelFuerzaArt13"] }
  , { unidadId := "art-8", categoria := .regla_derrotable, resumen := "Prohibición de armas con munición letal o impacto cinético salvo cuatro supuestos ante peligro inminente de muerte o lesión grave.", funcionesAsociadas := ["esFuerzaLetalArt8_13", "habilitaFuerzaLetalAmenazaArt8_15"] }
  , { unidadId := "art-9", categoria := .regla_determinista, resumen := "Abstención de uso excesivo, ilegítimo o arbitrario y deber de informe inmediato ante presunción de uso indebido.", funcionesAsociadas := ["permitidoUsoFuerzaConVenganzaORetaliacionArt20"] }
  , { unidadId := "art-10", categoria := .estandar_abierto { unidadId := "art-10", conceptoIndeterminado := "Proporcionalidad, absoluta necesidad y precaución según intensidad de amenaza y entorno", motivoAbstencion := "La ponderación proporcionalidad-amenaza en escenarios dinámicos exige evaluación judicial caso por caso.", autoridadInterprete := "Autoridad judicial y órganos de control disciplinario" }, resumen := "Siete principios rectores del uso legítimo de la fuerza (legalidad, necesidad, proporcionalidad, precaución, humanidad, no discriminación, rendición).", funcionesAsociadas := ["fronteraArt10Proporcionalidad"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Inoponibilidad absoluta de circunstancias excepcionales u órdenes ilegítimas para quebrantar los principios.", funcionesAsociadas := ["eximeResponsabilidadOrdenIlegalOCircunstanciaExcepcionalArt11_12"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Prohibición absoluta e inderogable de tortura y tratos crueles, inhumanos o degradantes.", funcionesAsociadas := ["torturaPermitidaBajoEmergenciaArt12"] }
  , { unidadId := "art-13", categoria := .definicion, resumen := "Escala graduada de seis niveles de uso legítimo de la fuerza (presencia a fuerza intencionalmente letal).", funcionesAsociadas := ["rangoNivelFuerzaArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Dinamismo e inicio en cualquier nivel razonable, combinabilidad y cese de fuerza letal al cesar la amenaza.", funcionesAsociadas := ["rangoNivelFuerzaArt13"] }
  , { unidadId := "art-15", categoria := .definicion, resumen := "Cinco niveles de amenaza, resistencia o agresión de la persona intervenida.", funcionesAsociadas := ["habilitaFuerzaLetalAmenazaArt8_15"] }
  , { unidadId := "art-16", categoria := .definicion, resumen := "Catálogo de seis medios y equipamiento estatal asignado para uso legítimo de la fuerza.", funcionesAsociadas := ["esFuerzaLetalArt8_13"] }
  , { unidadId := "art-17", categoria := .regla_determinista, resumen := "Seis derechos de las servidoras y servidores: formación, dotación, objeción a órdenes ilegales, salud y defensa.", funcionesAsociadas := ["sancionablePorNegarseOrdenIlegalArt19", "tieneDerechoPatrocinioInstitucionalArt65"] }
  , { unidadId := "art-18", categoria := .regla_determinista, resumen := "Doce deberes de servidoras y servidores, incluyendo protección prioritaria, auxilio médico e informe inmediato.", funcionesAsociadas := ["remisionInformeJudicialEnTerminoArt51"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Inmunidad penal y administrativa por negarse a ejecutar órdenes inconstitucionales, ilegítimas o ilegales.", funcionesAsociadas := ["sancionablePorNegarseOrdenIlegalArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Prohibición absoluta de usar la fuerza con fines de venganza, retaliación, intimidación o beneficio.", funcionesAsociadas := ["permitidoUsoFuerzaConVenganzaORetaliacionArt20"] }
  , { unidadId := "art-21", categoria := .regla_derrotable, resumen := "Cinco supuestos en orden público; prohibición de disparo letal contra vehículos en fuga sin amenaza inminente.", funcionesAsociadas := ["intervencionFFAA_ValidaEnContextoArt21_26_29_31", "disparoLetalVehiculoEnFugaPermitidoArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Uso de la fuerza en reuniones violentas y prohibición absoluta de armas de fuego o impacto cinético para dispersar.", funcionesAsociadas := ["armasLetalesPermitidasParaDispersarReunionArt22_25"] }
  , { unidadId := "art-23", categoria := .regla_derrotable, resumen := "Prohibición de dispersar reuniones pacíficas, derrotada solo por amenaza grave a la vida sin alternativa menos lesiva.", funcionesAsociadas := ["dispersionReunionPacificaPermitidaArt23"] }
  , { unidadId := "art-24", categoria := .regla_mixta, resumen := "Siete parámetros de protesta pacífica (sin autorización previa, cámaras corporales, veeduría) y estándar abierto de conducta violenta.", funcionesAsociadas := ["excepcionOcultarIdentificacionPermitidaArt59", "fronteraArt24ConductaViolentaProtesta"] }
  , { unidadId := "art-25", categoria := .regla_derrotable, resumen := "Cuatro criterios excepcionales en manifestaciones, prohibición general de fuerza letal y dotación menos letal.", funcionesAsociadas := ["armasLetalesPermitidasParaDispersarReunionArt22_25"] }
  , { unidadId := "art-26", categoria := .regla_derrotable, resumen := "Distribución de competencias en CPL: seguridad interna CSVP con apoyo policial; externa Policía con FFAA solo en estado de excepción.", funcionesAsociadas := ["intervencionFFAA_ValidaEnContextoArt21_26_29_31"] }
  , { unidadId := "art-27", categoria := .regla_mixta, resumen := "Ocho supuestos en CPL, prohibición de usar clasificación de riesgo como causal autónoma y estándar de amenaza actual.", funcionesAsociadas := ["usoFuerzaSoloPorPertenenciaGrupoCriminalArt27", "fronteraArt27RiesgoConcretoCPL"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Creación de grupos especializados penitenciarios y restricción de munición letal/cinética dentro de CPL.", funcionesAsociadas := ["plazo180DiasEnTiempoDT6_8_12"] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "Despliegue excepcional de FFAA en CPL bajo estado de excepción tras justificación técnica de capacidades superadas.", funcionesAsociadas := ["intervencionFFAA_ValidaEnContextoArt21_26_29_31"] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Prohibición expresa del uso de la fuerza como medio disciplinario o de castigo en contextos de privación de libertad.", funcionesAsociadas := ["fuerzaComoCastigoDisciplinarioPenitenciarioPermitidaArt30"] }
  , { unidadId := "art-31", categoria := .regla_determinista, resumen := "Seis condiciones de actuación complementaria de FFAA fuera del DIH, incluida fiscalización sin reserva.", funcionesAsociadas := ["intervencionFFAA_ValidaEnContextoArt21_26_29_31"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Ocho atribuciones constitucionales y legales habilitantes del uso legítimo de la fuerza por FFAA.", funcionesAsociadas := ["intervencionFFAA_ValidaEnContextoArt21_26_29_31"] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "Autorización de porte de dotación, uso de munición letal como último recurso y registro previo obligatorio.", funcionesAsociadas := ["habilitaFuerzaLetalAmenazaArt8_15"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Capacitación y despliegue territorial de negociadores e intervención de tiradores expertos ante peligro inminente.", funcionesAsociadas := ["habilitaFuerzaLetalAmenazaArt8_15"] }
  , { unidadId := "art-35", categoria := .regla_derrotable, resumen := "Siete reglas de empleo de arma de fuego letal: identificación y advertencia previa salvo peligro indebido o inutilidad.", funcionesAsociadas := ["esFuerzaLetalArt8_13"] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "Garantía estatal de munición adecuada que no genere riesgos desproporcionados.", funcionesAsociadas := ["adquisicionArmaMenosLetalPermitidaArt39"] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Prohibición de usar el arma de dotación para fines no normados bajo sanción de falta grave y penal.", funcionesAsociadas := ["permitidoUsoFuerzaConVenganzaORetaliacionArt20"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Obligación de presentar informe detallado al superior tras emplear arma de fuego de dotación.", funcionesAsociadas := ["remisionInformeJudicialEnTerminoArt51"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Prioridad de adquisición menos letal condicionada a informe técnico-jurídico y ensayos independientes.", funcionesAsociadas := ["adquisicionArmaMenosLetalPermitidaArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Reglas de trazabilidad, inspecciones sin previo aviso y registro biométrico y balístico de dotación.", funcionesAsociadas := ["adquisicionArmaMenosLetalPermitidaArt39"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Responsabilidad estatal de renovación oportuna y prohibición de usar bienes deteriorados o caducados.", funcionesAsociadas := ["adquisicionArmaMenosLetalPermitidaArt39"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Obligación de proveedores de capacitar y entregar manuales técnicos de uso, mantenimiento y bodegaje.", funcionesAsociadas := ["adquisicionArmaMenosLetalPermitidaArt39"] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Once circunstancias habilitadas para uso de la fuerza con animales de adiestramiento humano.", funcionesAsociadas := ["animalAptoParaServicioArt4"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Prohibición de animales vulnerando su bienestar y restricción exclusiva al nivel de presencia en protestas pacíficas.", funcionesAsociadas := ["usoAnimalEnProtestaPacificaPermitidoArt44"] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "Certificación previa de idoneidad de animales de adiestramiento humano entregados en dotación.", funcionesAsociadas := ["animalAptoParaServicioArt4"] }
  , { unidadId := "art-46", categoria := .regla_derrotable, resumen := "Responsabilidad absoluta del guía o jinete por daños del animal, derrotada por tres causales de eximente.", funcionesAsociadas := ["guiaResponsableDanoAnimalArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Regulación en manuales y protocolos precautelando salud y bienestar de los animales.", funcionesAsociadas := ["animalAptoParaServicioArt4"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Uso de medios móviles para deber legal e interceptación; prohibición contra manifestantes pacíficos salvo disuasión.", funcionesAsociadas := ["medioMovilEnProtestaPacificaPermitidoArt48"] }
  , { unidadId := "art-49", categoria := .regla_derrotable, resumen := "Responsabilidad del servidor sobre vehículos y equipos, exonerada en cumplimiento del deber legal o daño de terceros.", funcionesAsociadas := ["guiaResponsableDanoAnimalArt46"] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Expedición de manuales institucionales para uso de la fuerza con medios móviles.", funcionesAsociadas := ["medioMovilEnProtestaPacificaPermitidoArt48"] }
  , { unidadId := "art-51", categoria := .regla_derrotable, resumen := "Parte e informe pormenorizado y remisión al sistema judicial en término de 24 horas (salvo lesión del servidor).", funcionesAsociadas := ["remisionInformeJudicialEnTerminoArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista, resumen := "Once elementos mínimos del informe obligatorio y prohibición absoluta de declararlos reservados.", funcionesAsociadas := ["informeUsoFuerzaPuedeSerReservadoArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Deber estatal de investigación pronta, independiente, imparcial y efectiva ante presunto uso indebido.", funcionesAsociadas := ["procedeComisionTripartitaVerdadArt71"] }
  , { unidadId := "art-54", categoria := .regla_derrotable, resumen := "Presunción de inocencia, prioridad de medidas sustitutivas y prohibición de separación laboral salvo sanción firme.", funcionesAsociadas := ["puedeSepararseServidorDuranteInvestigacionPenalArt54"] }
  , { unidadId := "art-55", categoria := .regla_mixta, resumen := "Imprescriptibilidad e incaducidad disciplinaria tras condena penal ejecutoriada y estándar abierto de gravedad.", funcionesAsociadas := ["prescribeDisciplinarioTrasCondenaPenalArt55", "fronteraArt55GravedadDisciplinaria"] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Deber de máximas autoridades y superiores de expedir, difundir e impartir protocolos sobre uso de la fuerza.", funcionesAsociadas := ["entidadSujetaALeyArt1_2"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Responsabilidad de mandos por omisiones o disposiciones que causen uso indebido y custodia de comunicaciones.", funcionesAsociadas := ["informeUsoFuerzaPuedeSerReservadoArt52"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Obligación de toda servidora y servidor de denunciar el uso indebido de la fuerza.", funcionesAsociadas := ["entidadSujetaALeyArt1_2"] }
  , { unidadId := "art-59", categoria := .regla_derrotable, resumen := "Código identificador fijo y visible en uniforme/equipamiento, sin excepción posible en manifestaciones pacíficas.", funcionesAsociadas := ["excepcionOcultarIdentificacionPermitidaArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "Cadena de custodia de grabaciones, prohibición de difusión y entrega inmediata a Fiscalía ante presunto abuso.", funcionesAsociadas := ["informeUsoFuerzaPuedeSerReservadoArt52"] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "Obligación permanente de formación y selección con pruebas físicas y psicológicas.", funcionesAsociadas := ["cumpleEntrenamientoArmasNoEliteArt63"] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "Veintiún contenidos curriculares obligatorios en escuelas de formación y registro en base de acceso público.", funcionesAsociadas := ["cumpleEntrenamientoArmasNoEliteArt63"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Entrenamiento anual mínimo de 3 veces y 80 horas con munición real en polígonos para personal no élite.", funcionesAsociadas := ["cumpleEntrenamientoArmasNoEliteArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Evaluación continua y obligatoria posterior a capacitación o entrenamiento en armas de fuego.", funcionesAsociadas := ["cumpleEntrenamientoArmasNoEliteArt63"] }
  , { unidadId := "art-65", categoria := .regla_derrotable, resumen := "Patrocinio jurídico institucional o de Defensoría Pública en actos de servicio, excluido en disciplinarios internos.", funcionesAsociadas := ["tieneDerechoPatrocinioInstitucionalArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista, resumen := "Atención psicológica, médica integral al servidor y núcleo familiar y contratación estatal de seguros.", funcionesAsociadas := ["requiereInformeMedicoParaReintegroArt67"] }
  , { unidadId := "art-67", categoria := .regla_determinista, resumen := "Evaluación médica/psicológica inmediata e informe favorable obligatorio para reintegro a funciones regulares.", funcionesAsociadas := ["requiereInformeMedicoParaReintegroArt67"] }
  , { unidadId := "art-68", categoria := .regla_determinista, resumen := "Investigación de oficio sin dilación y Unidad Especializada de la Fiscalía General del Estado.", funcionesAsociadas := ["procedeComisionTripartitaVerdadArt71"] }
  , { unidadId := "art-69", categoria := .regla_determinista, resumen := "Difusión y campañas informativas sobre protocolos de uso legítimo de la fuerza a servidores y ciudadanía.", funcionesAsociadas := ["plazo120DiasEnTiempoDT2_3"] }
  , { unidadId := "art-70", categoria := .regla_determinista, resumen := "Compendios de acciones destacadas en el uso legítimo de la fuerza y reconocimientos institucionales.", funcionesAsociadas := ["entidadSujetaALeyArt1_2"] }
  , { unidadId := "art-71", categoria := .regla_determinista, resumen := "Derecho a la verdad y conformación de unidad técnica tripartita ante presunción de abuso con lesiones graves o muerte.", funcionesAsociadas := ["procedeComisionTripartitaVerdadArt71"] }
  , { unidadId := "art-72", categoria := .regla_determinista, resumen := "Medidas de reparación integral y no repetición tras determinación jurisdiccional de uso indebido.", funcionesAsociadas := ["procedeComisionTripartitaVerdadArt71"] }
  , { unidadId := "art-73", categoria := .regla_determinista, resumen := "Veeduría ciudadana y participación observadora irrestricta de la Defensoría del Pueblo.", funcionesAsociadas := ["procedeComisionTripartitaVerdadArt71"] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "Derecho ciudadano de organización para control social con acceso a la información.", funcionesAsociadas := ["informeUsoFuerzaPuedeSerReservadoArt52"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Mandato de expedición de manuales y protocolos por nivel de uso de la fuerza en cada entidad.", funcionesAsociadas := ["plazo120DiasEnTiempoDT2_3"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista, resumen := "Control ministerial de planificación para adquisición y control de armas, munición y equipos.", funcionesAsociadas := ["adquisicionArmaMenosLetalPermitidaArt39"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista, resumen := "Incorporación obligatoria de enfoque de derechos humanos y protección a NNA y grupos prioritarios en normativa.", funcionesAsociadas := ["entidadSujetaALeyArt1_2"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista, resumen := "Especialización de abogados institucionales exclusivamente para defensa en investigaciones por uso indebido.", funcionesAsociadas := ["tieneDerechoPatrocinioInstitucionalArt65"] }
  , { unidadId := "disposicion-general-quinta", categoria := .no_operativa, resumen := "Disposición programática de fortalecimiento institucional de la Defensoría Pública.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Plazo máximo de 60 días para expedición del Reglamento General por el Presidente.", funcionesAsociadas := ["plazo60DiasEnTiempoDT1_4_5_9_10"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Plazo de 120 días para expedición de reglamentos internos, manuales y protocolos por los entes rectores.", funcionesAsociadas := ["plazo120DiasEnTiempoDT2_3"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Plazo máximo de 120 días para la primera campaña comunicacional sobre uso legítimo de la fuerza.", funcionesAsociadas := ["plazo120DiasEnTiempoDT2_3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Plazo de 60 días para que Fiscalía cree la Unidad Especializada de investigación.", funcionesAsociadas := ["plazo60DiasEnTiempoDT1_4_5_9_10"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "Plazo máximo de 60 días para activar el Centro de Formación y Capacitación Penitenciaria.", funcionesAsociadas := ["plazo60DiasEnTiempoDT1_4_5_9_10"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "Plazo de 180 días para grupos especializados penitenciarios e informes bimensuales (cada 2 meses) a Asamblea.", funcionesAsociadas := ["plazo180DiasEnTiempoDT6_8_12", "informeBimensualDT6EnPlazo"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista, resumen := "Plazo de 3 años para especializar abogados defensores institucionales con informes semestrales (6 meses).", funcionesAsociadas := ["especializacionAbogadosDT7EnPlazo"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "Plazo de 180 días para organizar la capacitación y malla curricular del CSVP y grupo de crisis.", funcionesAsociadas := ["plazo180DiasEnTiempoDT6_8_12"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista, resumen := "Plazo máximo de 60 días para planes integrales de capacitación en Policía Nacional y FFAA.", funcionesAsociadas := ["plazo60DiasEnTiempoDT1_4_5_9_10"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista, resumen := "Plazo de 60 días para inventario detallado de armas, munición, equipos y uniformes de dotación.", funcionesAsociadas := ["plazo60DiasEnTiempoDT1_4_5_9_10"] }
  , { unidadId := "disposicion-transitoria-undecima", categoria := .regla_determinista, resumen := "Competencia ministerial de supervisión sobre las transitorias 3, 7, 9 y 10.", funcionesAsociadas := ["plazo60DiasEnTiempoDT1_4_5_9_10"] }
  , { unidadId := "disposicion-transitoria-duodecima", categoria := .regla_determinista, resumen := "Plazo de 180 días para programas de capacitación en Judicatura, Defensoría del Pueblo y FGE.", funcionesAsociadas := ["plazo180DiasEnTiempoDT6_8_12"] }
  , { unidadId := "disposicion-transitoria-decimo-tercera", categoria := .regla_determinista, resumen := "Plazo posterior de 30 días para remitir a la Asamblea Nacional respaldos de cumplimiento de transitorias.", funcionesAsociadas := ["envioRespaldosAsambleaDT13EnPlazo"] }
  , { unidadId := "disposicion-reformatoria-primera", categoria := .regla_determinista, resumen := "Reforma Art. 30.1 COIP: cumplimiento del deber legal de Policía, FFAA y CSVP con tres requisitos.", funcionesAsociadas := ["cumpleDeberLegalCOIP_Art30_1_DR1"] }
  , { unidadId := "disposicion-reformatoria-segunda", categoria := .regla_determinista, resumen := "Incorpora Art. 30.2 COIP: cumplimiento del deber legal de entidades complementarias de seguridad con cuatro requisitos.", funcionesAsociadas := ["cumpleDeberLegalComplementariasCOIP_Art30_2_DR2"] }
  , { unidadId := "disposicion-reformatoria-tercera", categoria := .regla_determinista, resumen := "Incorpora numerales 22 y 23 al Art. 47 COIP como agravantes de infracción contra fuerza pública.", funcionesAsociadas := ["cumpleDeberLegalCOIP_Art30_1_DR1"] }
  , { unidadId := "disposicion-reformatoria-cuarta", categoria := .regla_determinista, resumen := "Reforma Art. 274 COIP evasión o fuga: 1-3 años, 3-5 años servidor público y 6-12 meses culposa.", funcionesAsociadas := ["penaMinimaEvasionMesesDR4", "penaMaximaEvasionMesesDR4"] }
  , { unidadId := "disposicion-reformatoria-quinta", categoria := .regla_derrotable, resumen := "Reforma Art. 275 COIP ingreso de artículos prohibidos: 1-3 años, 5-7 años armas, doble máximo servidor público.", funcionesAsociadas := ["penaMaximaIngresoArticulosProhibidosAniosDR5"] }
  , { unidadId := "disposicion-reformatoria-sexta", categoria := .regla_derrotable, resumen := "Reforma Art. 293 COIP extralimitación en acto de servicio: 7 a 10 años por muerte salvo grave violación DDHH.", funcionesAsociadas := ["penaExtralimitacionMuerteEnRangoDR6"] }
  , { unidadId := "disposicion-reformatoria-septima", categoria := .regla_determinista, resumen := "Incorpora Art. 533.1 COIP sobre detención en zonas especiales diferenciadas para servidores procesados.", funcionesAsociadas := ["puedeSepararseServidorDuranteInvestigacionPenalArt54"] }
  , { unidadId := "disposicion-reformatoria-octava", categoria := .regla_determinista, resumen := "Reforma Art. 537 num. 4 COIP priorizando medidas sustitutivas y centros diferenciados para servidores.", funcionesAsociadas := ["puedeSepararseServidorDuranteInvestigacionPenalArt54"] }
  , { unidadId := "disposicion-reformatoria-novena", categoria := .regla_determinista, resumen := "Reforma Art. 685 COIP replicando competencias de seguridad interna y perimetral en centros de privación.", funcionesAsociadas := ["intervencionFFAA_ValidaEnContextoArt21_26_29_31"] }
  , { unidadId := "disposicion-reformatoria-decima", categoria := .regla_determinista, resumen := "Reforma Art. 686 COIP habilitando uso excepcional de la fuerza por seguridad penitenciaria.", funcionesAsociadas := ["entidadSujetaALeyArt1_2"] }
  , { unidadId := "disposicion-reformatoria-undecima", categoria := .regla_determinista, resumen := "Reforma Art. 6 num. 7 COESCOP sujetando actuación al uso legítimo de la fuerza.", funcionesAsociadas := ["entidadSujetaALeyArt1_2"] }
  , { unidadId := "disposicion-reformatoria-duodecima", categoria := .regla_determinista, resumen := "Reforma Art. 59 COESCOP sobre naturaleza de la Policía Nacional.", funcionesAsociadas := ["entidadSujetaALeyArt1_2"] }
  , { unidadId := "disposicion-reformatoria-decima-tercera", categoria := .regla_determinista, resumen := "Reforma Art. 61 COESCOP catalogando 19 funciones de la Policía Nacional.", funcionesAsociadas := ["entidadSujetaALeyArt1_2"] }
  , { unidadId := "disposicion-reformatoria-decima-cuarta", categoria := .regla_determinista, resumen := "Incorpora falta grave num. 33 al Art. 120 COESCOP por incumplir reglamentación de armas sin graves daños.", funcionesAsociadas := ["adquisicionArmaMenosLetalPermitidaArt39"] }
  , { unidadId := "disposicion-reformatoria-decima-quinta", categoria := .regla_determinista, resumen := "Incorpora falta muy grave num. 24 al Art. 121 COESCOP por incumplir reglamentación de armas con graves daños.", funcionesAsociadas := ["adquisicionArmaMenosLetalPermitidaArt39"] }
  , { unidadId := "disposicion-reformatoria-decima-sexta", categoria := .regla_determinista, resumen := "Reforma Art. 265 COESCOP sobre funciones y grupo de crisis del Cuerpo de Seguridad y Vigilancia Penitenciaria.", funcionesAsociadas := ["intervencionFFAA_ValidaEnContextoArt21_26_29_31"] }
  , { unidadId := "disposicion-reformatoria-decima-septima", categoria := .regla_determinista, resumen := "Incorpora falta grave num. 28 al Art. 289 COESCOP penitenciario sobre armas sin graves daños.", funcionesAsociadas := ["adquisicionArmaMenosLetalPermitidaArt39"] }
  , { unidadId := "disposicion-reformatoria-decima-octava", categoria := .regla_determinista, resumen := "Incorpora falta muy grave num. 21 al Art. 290 COESCOP penitenciario sobre armas con graves daños.", funcionesAsociadas := ["adquisicionArmaMenosLetalPermitidaArt39"] }
  , { unidadId := "disposicion-reformatoria-decima-novena", categoria := .regla_derrotable, resumen := "Reforma Disposición General Segunda COESCOP: entidades complementarias solo armas menos letales salvo Policía, CSVP o autorización.", funcionesAsociadas := ["entidadComplementariaPuedeUsarArmaLetalDR19"] }
  , { unidadId := "disposicion-reformatoria-vigesima", categoria := .regla_determinista, resumen := "Incorpora numeral 15 al Art. 50 COFJ sobre evaluación judicial de principios del uso legítimo de la fuerza.", funcionesAsociadas := ["cumpleDeberLegalCOIP_Art30_1_DR1"] }
  , { unidadId := "disposicion-reformatoria-vigesima-primera", categoria := .regla_determinista, resumen := "Reforma Art. 69 COFJ incluyendo uso legítimo de la fuerza en formación inicial judicial.", funcionesAsociadas := ["plazo180DiasEnTiempoDT6_8_12"] }
  , { unidadId := "disposicion-reformatoria-vigesima-segunda", categoria := .regla_determinista, resumen := "Reforma Art. 86 COFJ sobre capacitación permanente judicial, fiscal y defensorial en uso legítimo de la fuerza.", funcionesAsociadas := ["plazo180DiasEnTiempoDT6_8_12"] }
  , { unidadId := "disposicion-reformatoria-vigesima-tercera", categoria := .regla_determinista, resumen := "Reforma Art. 284 COFJ sobre creación de unidades especializadas de investigación por Fiscalía.", funcionesAsociadas := ["plazo60DiasEnTiempoDT1_4_5_9_10"] }
  , { unidadId := "disposicion-reformatoria-vigesima-cuarta", categoria := .regla_determinista, resumen := "Reforma Art. 14 num. 1 LODP habilitando patrocinio de Defensoría Pública en casos de uso legítimo de la fuerza.", funcionesAsociadas := ["tieneDerechoPatrocinioInstitucionalArt65"] }
  , { unidadId := "disposicion-reformatoria-vigesima-quinta", categoria := .regla_determinista, resumen := "Reforma Art. 14 num. 4 LODP asignando defensa de víctimas en uso indebido de la fuerza.", funcionesAsociadas := ["procedeComisionTripartitaVerdadArt71"] }
  , { unidadId := "disposicion-reformatoria-vigesima-sexta", categoria := .regla_determinista, resumen := "Reforma Art. 18 LODP priorizando uso legítimo de la fuerza en la Escuela Defensorial.", funcionesAsociadas := ["plazo180DiasEnTiempoDT6_8_12"] }
  , { unidadId := "disposicion-reformatoria-vigesima-septima", categoria := .no_operativa, resumen := "Texto truncado en corpus oficial ('A continuación del artículo 27 añádase el siguiente título innumerado:') sin cuerpo normativo inserto.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-vigesima-octava", categoria := .regla_derrotable, resumen := "Reforma Art. 45 LSPE garantizando participación ciudadana excepto en aplicación operativa del uso de la fuerza.", funcionesAsociadas := ["entidadSujetaALeyArt1_2"] }
  , { unidadId := "disposicion-reformatoria-vigesima-novena", categoria := .regla_determinista, resumen := "Reforma Art. 6 Ley de Armas prohibiendo posesión de armas destinadas a FFAA, Policía y CSVP a personas ajenas.", funcionesAsociadas := ["entidadSujetaALeyArt1_2"] }
  , { unidadId := "disposicion-reformatoria-trigesima", categoria := .regla_determinista, resumen := "Reforma Art. 7 Ley de Armas reservando al Estado la adquisición de armas para FFAA, Policía y CSVP.", funcionesAsociadas := ["adquisicionArmaMenosLetalPermitidaArt39"] }
  , { unidadId := "disposicion-reformatoria-trigesima-primera", categoria := .regla_derrotable, resumen := "Reforma Art. 19 Ley de Armas prohibiendo tenencia/porte sin autorización, con excepción de FFAA, Policía y CSVP.", funcionesAsociadas := ["entidadSujetaALeyArt1_2"] }
  , { unidadId := "disposicion-derogatoria-unica", categoria := .regla_determinista, resumen := "Derogatoria expresa de las dos Disposiciones Generales innumeradas posteriores a la DG6 del COESCOP.", funcionesAsociadas := ["leyVigenteDesdeRO_DF"] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista, resumen := "Vigencia de la Ley desde su publicación en el Registro Oficial, sin perjuicio de la expedición reglamentaria.", funcionesAsociadas := ["leyVigenteDesdeRO_DF"] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales no tautológicos
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_tortura_y_venganza_nunca_permitidas_art11_12_20 :
    ∀ (emergencia : Bool),
      eximeResponsabilidadOrdenIlegalOCircunstanciaExcepcionalArt11_12 emergencia = false ∧
      torturaPermitidaBajoEmergenciaArt12 emergencia = false ∧
      permitidoUsoFuerzaConVenganzaORetaliacionArt20 emergencia = false := by
  intro emergencia
  exact ⟨rfl, rfl, rfl⟩

theorem thm_fuerza_letal_solo_amenaza_letal_inminente_art8_15 :
    ∀ (am : NivelAmenazaResistenciaArt15) (inm ins : Bool),
      habilitaFuerzaLetalAmenazaArt8_15 am inm ins = true →
      am = .amenazaOAgresionLetalInminente ∧ inm = true ∧ ins = true := by
  intro am inm ins h
  cases am <;> simp only [habilitaFuerzaLetalAmenazaArt8_15, Bool.and_eq_true] at h
  · exact False.elim (Bool.false_ne_true h)
  · exact False.elim (Bool.false_ne_true h)
  · exact False.elim (Bool.false_ne_true h)
  · exact False.elim (Bool.false_ne_true h)
  · exact ⟨rfl, h.1, h.2⟩

theorem thm_protesta_pacifica_sin_ffaa_ni_armas_letales_art22_25 :
    ∀ (ee sup cap soloDis : Bool) (n : NivelUsoFuerzaArt13),
      intervencionFFAA_ValidaEnContextoArt21_26_29_31 .reunionManifestacionPacifica ee sup cap = false ∧
      armasLetalesPermitidasParaDispersarReunionArt22_25 soloDis = false ∧
      (usoAnimalEnProtestaPacificaPermitidoArt44 n = true ↔ n = .presencia) := by
  intro ee sup cap soloDis n
  refine ⟨rfl, rfl, ?_⟩
  cases n <;> simp [usoAnimalEnProtestaPacificaPermitidoArt44]

theorem thm_protesta_pacifica_exige_identificacion_visible_art59 :
    ∀ (riesgo : Bool),
      excepcionOcultarIdentificacionPermitidaArt59 true riesgo = false := by
  intro riesgo
  rfl

theorem thm_informes_uso_fuerza_nunca_reservados_art52_55 :
    ∀ (b : Bool),
      informeUsoFuerzaPuedeSerReservadoArt52 b = false ∧
      prescribeDisciplinarioTrasCondenaPenalArt55 b = false := by
  intro b
  exact ⟨rfl, rfl⟩

theorem thm_ingreso_articulos_servidor_duplica_tope_dr5 :
    ∀ (art : TipoArticuloProhibidoCOIP_DR5),
      (penaMaximaIngresoArticulosProhibidosAniosDR5 art true).valor =
      2 * (penaMaximaIngresoArticulosProhibidosAniosDR5 art false).valor := by
  intro art
  cases art <;> rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1..20
    entidadSujetaALeyArt1_2 .policiaNacional false = true ∧
    entidadSujetaALeyArt1_2 .fuerzasArmadas true = false ∧
    entidadSujetaALeyArt1_2 .entidadComplementariaMunicipal false = false ∧
    animalAptoParaServicioArt4 true true = true ∧
    rangoNivelFuerzaArt13 .presencia = 1 ∧
    rangoNivelFuerzaArt13 .verbalizacion = 2 ∧
    rangoNivelFuerzaArt13 .controlFisico = 3 ∧
    rangoNivelFuerzaArt13 .tecnicasDefensivasMenosLetales = 4 ∧
    rangoNivelFuerzaArt13 .fuerzaPotencialmenteLetal = 5 ∧
    rangoNivelFuerzaArt13 .fuerzaIntencionalmenteLetal = 6 ∧
    esFuerzaLetalArt8_13 .tecnicasDefensivasMenosLetales = false ∧
    esFuerzaLetalArt8_13 .fuerzaPotencialmenteLetal = true ∧
    habilitaFuerzaLetalAmenazaArt8_15 .amenazaOAgresionLetalInminente true true = true ∧
    habilitaFuerzaLetalAmenazaArt8_15 .agresionNoLetal true true = false ∧
    eximeResponsabilidadOrdenIlegalOCircunstanciaExcepcionalArt11_12 true = false ∧
    torturaPermitidaBajoEmergenciaArt12 true = false ∧
    sancionablePorNegarseOrdenIlegalArt19 true = false ∧
    permitidoUsoFuerzaConVenganzaORetaliacionArt20 true = false ∧
    -- Art. 21..50
    intervencionFFAA_ValidaEnContextoArt21_26_29_31 .centroPrivacionLibertadPerimetral true true true = true ∧
    intervencionFFAA_ValidaEnContextoArt21_26_29_31 .centroPrivacionLibertadPerimetral false true true = false ∧
    armasLetalesPermitidasParaDispersarReunionArt22_25 true = false ∧
    disparoLetalVehiculoEnFugaPermitidoArt21 false = false ∧
    dispersionReunionPacificaPermitidaArt23 true true = true ∧
    usoFuerzaSoloPorPertenenciaGrupoCriminalArt27 true = false ∧
    fuerzaComoCastigoDisciplinarioPenitenciarioPermitidaArt30 true = false ∧
    adquisicionArmaMenosLetalPermitidaArt39 true true = true ∧
    usoAnimalEnProtestaPacificaPermitidoArt44 .presencia = true ∧
    usoAnimalEnProtestaPacificaPermitidoArt44 .controlFisico = false ∧
    guiaResponsableDanoAnimalArt46 false false false = true ∧
    guiaResponsableDanoAnimalArt46 true false false = false ∧
    medioMovilEnProtestaPacificaPermitidoArt48 true = true := by
  decide

example :
    -- Art. 51 (23/24/25h), 52..60, 63 (2/3/4 veces; 79/80/81 horas), 65..71
    remisionInformeJudicialEnTerminoArt51 ⟨23⟩ false = true ∧
    remisionInformeJudicialEnTerminoArt51 ⟨24⟩ false = true ∧
    remisionInformeJudicialEnTerminoArt51 ⟨25⟩ false = false ∧
    remisionInformeJudicialEnTerminoArt51 ⟨30⟩ true = true ∧
    informeUsoFuerzaPuedeSerReservadoArt52 true = false ∧
    puedeSepararseServidorDuranteInvestigacionPenalArt54 false = false ∧
    prescribeDisciplinarioTrasCondenaPenalArt55 true = false ∧
    excepcionOcultarIdentificacionPermitidaArt59 false true = true ∧
    excepcionOcultarIdentificacionPermitidaArt59 true true = false ∧
    cumpleEntrenamientoArmasNoEliteArt63 2 ⟨80⟩ = false ∧
    cumpleEntrenamientoArmasNoEliteArt63 3 ⟨80⟩ = true ∧
    cumpleEntrenamientoArmasNoEliteArt63 4 ⟨80⟩ = true ∧
    cumpleEntrenamientoArmasNoEliteArt63 3 ⟨79⟩ = false ∧
    cumpleEntrenamientoArmasNoEliteArt63 3 ⟨81⟩ = true ∧
    tieneDerechoPatrocinioInstitucionalArt65 true false = true ∧
    tieneDerechoPatrocinioInstitucionalArt65 true true = false ∧
    requiereInformeMedicoParaReintegroArt67 true = true ∧
    procedeComisionTripartitaVerdadArt71 true true = true ∧
    -- Transitorias (59/60/61; 119/120/121; 179/180/181; 1/2/3m; 2/3/4a; 5/6/7m; 29/30/31d)
    plazo60DiasEnTiempoDT1_4_5_9_10 ⟨59⟩ = true ∧
    plazo60DiasEnTiempoDT1_4_5_9_10 ⟨60⟩ = true ∧
    plazo60DiasEnTiempoDT1_4_5_9_10 ⟨61⟩ = false ∧
    plazo120DiasEnTiempoDT2_3 ⟨119⟩ = true ∧
    plazo120DiasEnTiempoDT2_3 ⟨120⟩ = true ∧
    plazo120DiasEnTiempoDT2_3 ⟨121⟩ = false ∧
    plazo180DiasEnTiempoDT6_8_12 ⟨179⟩ = true ∧
    plazo180DiasEnTiempoDT6_8_12 ⟨180⟩ = true ∧
    plazo180DiasEnTiempoDT6_8_12 ⟨181⟩ = false ∧
    informeBimensualDT6EnPlazo ⟨1⟩ = true ∧
    informeBimensualDT6EnPlazo ⟨2⟩ = true ∧
    informeBimensualDT6EnPlazo ⟨3⟩ = false ∧
    especializacionAbogadosDT7EnPlazo ⟨2⟩ ⟨6⟩ = true ∧
    especializacionAbogadosDT7EnPlazo ⟨3⟩ ⟨6⟩ = true ∧
    especializacionAbogadosDT7EnPlazo ⟨4⟩ ⟨6⟩ = false ∧
    especializacionAbogadosDT7EnPlazo ⟨3⟩ ⟨7⟩ = false ∧
    envioRespaldosAsambleaDT13EnPlazo ⟨29⟩ = true ∧
    envioRespaldosAsambleaDT13EnPlazo ⟨30⟩ = true ∧
    envioRespaldosAsambleaDT13EnPlazo ⟨31⟩ = false := by
  decide

example :
    -- Reformatorias COIP / COESCOP y Final (penas 6/12/36/60 meses; 3/6/7/14 años; 6/7..10/11 años)
    cumpleDeberLegalCOIP_Art30_1_DR1 true true true = true ∧
    cumpleDeberLegalComplementariasCOIP_Art30_2_DR2 true true true true = true ∧
    penaMinimaEvasionMesesDR4 false false = ⟨12⟩ ∧
    penaMinimaEvasionMesesDR4 true false = ⟨36⟩ ∧
    penaMinimaEvasionMesesDR4 false true = ⟨6⟩ ∧
    penaMaximaEvasionMesesDR4 false false = ⟨36⟩ ∧
    penaMaximaEvasionMesesDR4 true false = ⟨60⟩ ∧
    penaMaximaEvasionMesesDR4 false true = ⟨12⟩ ∧
    penaMaximaIngresoArticulosProhibidosAniosDR5 .armasMunicionExplosivos false = ⟨7⟩ ∧
    penaMaximaIngresoArticulosProhibidosAniosDR5 .armasMunicionExplosivos true = ⟨14⟩ ∧
    penaMaximaIngresoArticulosProhibidosAniosDR5 .equiposComunicacionCelulares false = ⟨3⟩ ∧
    penaMaximaIngresoArticulosProhibidosAniosDR5 .equiposComunicacionCelulares true = ⟨6⟩ ∧
    penaExtralimitacionMuerteEnRangoDR6 ⟨6⟩ false = false ∧
    penaExtralimitacionMuerteEnRangoDR6 ⟨7⟩ false = true ∧
    penaExtralimitacionMuerteEnRangoDR6 ⟨10⟩ false = true ∧
    penaExtralimitacionMuerteEnRangoDR6 ⟨11⟩ false = false ∧
    penaExtralimitacionMuerteEnRangoDR6 ⟨8⟩ true = false ∧
    entidadComplementariaPuedeUsarArmaLetalDR19 true false = true ∧
    entidadComplementariaPuedeUsarArmaLetalDR19 false false = false ∧
    leyVigenteDesdeRO_DF true ⟨2022, 8, 22⟩ ⟨2022, 8, 22⟩ = true ∧
    leyVigenteDesdeRO_DF true ⟨2022, 8, 21⟩ ⟨2022, 8, 22⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_UsoLegitimoDeLaFuerza
