import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.LOC.Bloque02

Formalización granular en Lean 4.36.0 puro (sin Mathlib) del Bloque 02 de la
**Ley Orgánica de Comunicación (LOC)** (`ley-organica-de-comunicacion`, `74` unidades:
`art-88` hasta `disposicion-transitoria-octava-2`, excluyendo unidades ya formalizadas en el
módulo base o asignadas a otro bloque).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre:
  - Título V Sección IV (Arts. 88–91.4): catastro obligatorio y prohibición de pauta pública,
    actualización de registro, tiraje impreso, grabación por `180` días y autorregulación.
  - Título VI (Arts. 91.5–104): definiciones de propaganda y publicidad, prohibiciones absolutas,
    distribución de pauta pública (`33 % / 33 % / 34 %`), pauta privada regional/local (`>= 10 %`),
    producción nacional (`>= 60 %`) e independiente (`>= 10 %`), publicidad nacional (`>= 80 %`),
    concentración máxima por productor (`<= 25 %`), obra nacional (`>= 80 %`), productor
    independiente (`4°/2°`, `> 6 %`), largometrajes (`>= 2`, `2 %` o `5 %` si `> 500.000` hab.)
    y espectáculos públicos para NNA.
  - Título VII (Arts. 105–119): espectro radioeléctrico (`15` años), distribución (`<= 34 %`
    comunitario, `66 %` público/privado, `<= 10 %` público), experiencia (`<= 30 %`), modalidades e
    inhabilidades (`4°/2°`, `> 6 %`), terminación, prohibición de concentración (`1` AM/FM/TV/OC,
    `2°/2°` provincial), prioridad matrices (`20 %`), multa por transferencia ilegal (`50 %`),
    directivas comunitarias y redes compartidas (`<= 4` horas diarias).
  - Disposiciones Generales (1–6) y Disposiciones Transitorias (24 originales + 8 de reforma 2019).
-/

namespace LeyesEc.Fase7B.NivelA.LOC.Bloque02

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo del Bloque 02 (74/74 unidades)
-- ============================================================================

def slugNorma : String := "ley-organica-de-comunicacion"
def codigoPadre : String := "LOC"
def bloqueId : String := "Bloque02"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-88", "art-89", "art-90", "art-91", "art-91-1", "art-91-2", "art-91-3"
  , "art-91-4", "art-91-5", "art-91-6", "art-91-7", "art-94", "art-95", "art-96"
  , "art-97", "art-98", "art-99", "art-100", "art-101", "art-102", "art-104"
  , "art-105", "art-106", "art-107", "art-108", "art-109", "art-110", "art-111"
  , "art-112", "art-113", "art-114", "art-115", "art-116", "art-117", "art-118"
  , "art-119"
  , "disposicion-general-primera", "disposicion-general-segunda"
  , "disposicion-general-tercera", "disposicion-general-cuarta"
  , "disposicion-general-quinta", "disposicion-general-sexta"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena", "disposicion-transitoria-decima"
  , "disposicion-transitoria-undecima", "disposicion-transitoria-duodecima"
  , "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta"
  , "disposicion-transitoria-decima-quinta", "disposicion-transitoria-decima-sexta"
  , "disposicion-transitoria-decima-septima", "disposicion-transitoria-decima-octava"
  , "disposicion-transitoria-decima-novena", "disposicion-transitoria-vigesima"
  , "disposicion-transitoria-vigesima-primera", "disposicion-transitoria-vigesima-segunda"
  , "disposicion-transitoria-vigesima-tercera", "disposicion-transitoria-vigesima-cuarta"
  , "disposicion-transitoria-primera-2", "disposicion-transitoria-segunda-2"
  , "disposicion-transitoria-tercera-2", "disposicion-transitoria-cuarta-2"
  , "disposicion-transitoria-quinta-2", "disposicion-transitoria-sexta-2"
  , "disposicion-transitoria-septima-2", "disposicion-transitoria-octava-2"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico del Bloque 02
-- ============================================================================

inductive CategoriaMecanismoAutorregulacionArt91_4 where
  | instrumentoInterno
  | organoSeguimiento
  | mecanismoAccesoCiudadano
  deriving DecidableEq, Repr, BEq

inductive TipoContenidoPublicitarioArt94 where
  | ordinarioLicito
  | enganoso
  | pornografiaInfantil
  | bebidasAlcoholicasOCigarrillos
  | estupefacientesOPsicotropicos
  | productoListaNocivaSalud
  | dirigidoAProgramaInfantil
  | alimentacionOSaludControlPosterior
  deriving DecidableEq, Repr, BEq

inductive OrigenPublicidadArt98 where
  | producidaEnEcuadorPorResidente
  | producidaEnExteriorPorEcuatorianoResidenteExterior
  | producidaEnExteriorPorJuridicaMayoriaEcuatoriana
  | producidaEnExteriorPorEmpresaExtranjera
  | campanaInternacionalDdhhPazSolidaridad
  deriving DecidableEq, Repr, BEq

inductive TipoSectorAdjudicacionArt108 where
  | publico
  | privado
  | comunitario
  deriving DecidableEq, Repr, BEq

inductive ModalidadAdjudicacionArt108 where
  | adjudicacionDirecta
  | procesoPublicoCompetitivo
  deriving DecidableEq, Repr, BEq

inductive CausalTerminacionConcesionArt112 where
  | vencimientoPlazo
  | peticionConcesionario
  | extincionPersonaJuridica
  | perdidaCapacidadODisolucion
  | concentracionFrecuencias
  | inhabilidadPreviaNoDetectada
  | transferenciaOArrendamientoProhibido
  | incumplimientoTecnicoOFaltaPago
  | incumplimientoProyectoComunicacional
  | otraCausalLegal
  | reestructuracionSinCambioControl
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas tipadas (todas usadas en funciones y fronteras)
-- ============================================================================

/-- Art. 91 LOC: conservación obligatoria de programación y publicidad hasta por `180` días. -/
def plazoConservacionGrabacionesDiasArt91 : Dias := ⟨180⟩

/-- Art. 95 LOC: participación del `33 %` (`3300` bps) para medios públicos y privados. -/
def cuotaPautaMediosPublicosBpsArt95 : PuntosBase := ⟨3300⟩
def cuotaPautaMediosPrivadosBpsArt95 : PuntosBase := ⟨3300⟩

/-- Art. 95 LOC: participación del `34 %` (`3400` bps) para medios comunitarios. -/
def cuotaPautaMediosComunitariosBpsArt95 : PuntosBase := ⟨3400⟩

/-- Art. 96 LOC: cuota mínima del `10 %` (`1000` bps) en medios regionales o locales. -/
def cuotaMinimaPautaRegionalLocalBpsArt96 : PuntosBase := ⟨1000⟩

/-- Art. 97 LOC: cuota mínima de `60 %` (`6000` bps) de producción nacional y `10 %` (`1000` bps) independiente. -/
def cuotaMinimaProdNacionalBpsArt97 : PuntosBase := ⟨6000⟩
def cuotaMinimaProdIndependienteBpsArt97 : PuntosBase := ⟨1000⟩

/-- Art. 98 LOC: mayoría accionaria (`> 50 %`) y nómina nacional mínima (`80 %`, `8000` bps). -/
def umbralMayoriaAccionariaBpsArt98 : PuntosBase := ⟨5000⟩
def nominaMinimaNacionalBpsArt98 : PuntosBase := ⟨8000⟩

/-- Art. 99 LOC: concentración máxima del `25 %` (`2500` bps) por productor en horario o adquisiciones. -/
def limiteConcentracionProductorBpsArt99 : PuntosBase := ⟨2500⟩

/-- Art. 100 LOC: al menos `80 %` (`8000` bps) de participación nacional para obra audiovisual nacional. -/
def umbralObraAudiovisualNacionalBpsArt100 : PuntosBase := ⟨8000⟩

/-- Art. 101 LOC: grados de parentesco (`4°` consanguinidad, `2°` afinidad) y `6 %` (`600` bps) de capital común. -/
def gradoConsanguinidadIndepMaxArt101 : Nat := 4
def gradoAfinidadIndepMaxArt101 : Nat := 2
def capitalComunMaxBpsArt101 : PuntosBase := ⟨600⟩

/-- Art. 102 LOC: `2` largometrajes anuales; umbral de `500.000` habitantes/suscriptores (`2 %` vs `5 %`). -/
def minLargometrajesAnualesArt102 : Nat := 2
def umbralPoblacionAreaArt102 : Nat := 500000
def cuotaInversionBaseBpsArt102 : PuntosBase := ⟨200⟩
def cuotaInversionMayor500kBpsArt102 : PuntosBase := ⟨500⟩

/-- Arts. 105 y 116 LOC: duración exacta de concesión de `15` años. -/
def duracionConcesionAniosArt105 : Anios := ⟨15⟩
def duracionTituloHabilitanteAniosArt116 : Anios := ⟨15⟩

/-- Art. 106 LOC: hasta `34 %` comunitario, `66 %` público/privado y máximo `10 %` público. -/
def techoEspectroComunitarioBpsArt106 : PuntosBase := ⟨3400⟩
def cuotaRestantePublicoPrivadoBpsArt106 : PuntosBase := ⟨6600⟩
def techoEspectroPublicoBpsArt106 : PuntosBase := ⟨1000⟩

/-- Art. 107 LOC: puntaje adicional por experiencia de hasta `30 %` (`3000` bps) por etapa. -/
def puntajeExperienciaMaxBpsArt107 : PuntosBase := ⟨3000⟩

/-- Art. 111 LOC: inhabilidades (`4°` consanguinidad, `2°` afinidad, `> 6 %` capital social). -/
def gradoConsangInhabilidadArt111 : Nat := 4
def gradoAfinInhabilidadArt111 : Nat := 2
def capitalInhabilidadMaxBpsArt111 : PuntosBase := ⟨600⟩

/-- Art. 113 LOC: tope `1` matriz AM, `1` FM, `1` TV, `1` onda corta; `2°` consanguinidad y afinidad provincial. -/
def maxMatrizAmArt113 : Nat := 1
def maxMatrizFmArt113 : Nat := 1
def maxMatrizTvArt113 : Nat := 1
def maxOndaCortaArt113 : Nat := 1
def gradoConsangProvinciaArt113 : Nat := 2
def gradoAfinProvinciaArt113 : Nat := 2

/-- Art. 114 LOC: prioridad del `20 %` (`2000` bps) para estaciones matrices sobre repetidoras. -/
def puntajePrioridadMatrizBpsArt114 : PuntosBase := ⟨2000⟩

/-- Art. 117 LOC: multa equivalente al `50 %` (`5000` bps) de lo obtenido o pactado en transferencia ilegal. -/
def tasaMultaTransferenciaIlegalBpsArt117 : PuntosBase := ⟨5000⟩

/-- Art. 119 LOC: redes eventuales o permanentes hasta por `4` horas diarias sin autorización. -/
def limiteHorasRedDiariaArt119 : Horas := ⟨4⟩

/-- Disposiciones Generales y Transitorias: plazos y porcentajes legales exactos. -/
def plazoAdecuacionDiasDG2 : Dias := ⟨180⟩
def plazoDesignacionConsejoDiasDT1 : Dias := ⟨30⟩
def plazoDeclaracionConcesionarioDiasDT3 : Dias := ⟨30⟩
def minAniosOperacionDeclaradaDT3 : Anios := ⟨2⟩
def plazoRegistroCatastroDiasDT4 : Dias := ⟨180⟩
def plazoProvisionFinanzasDiasDT5 : Dias := ⟨90⟩
def cuotaProdNacAnio1BpsDT6 : PuntosBase := ⟨2000⟩
def cuotaProdNacAnio2BpsDT6 : PuntosBase := ⟨4000⟩
def cuotaProdNacAnio3BpsDT6 : PuntosBase := ⟨6000⟩
def cuotaMusicaAnio1BpsDT6 : PuntosBase := ⟨2000⟩
def cuotaMusicaAnio2BpsDT6 : PuntosBase := ⟨3500⟩
def cuotaMusicaAnio3BpsDT6 : PuntosBase := ⟨5000⟩
def plazoReglamentoComunitarioDiasDT7 : Dias := ⟨60⟩
def plazoConversionComunitariaDiasDT7 : Dias := ⟨180⟩
def plazoConstitucionSociedadDiasDT8 : Dias := ⟨180⟩
def mesesMoraReversionDT10 : Meses := ⟨6⟩
def aniosArrendamientoReversionDT10 : Anios := ⟨2⟩
def aniosProrrogaMaxDT11 : Anios := ⟨1⟩
def aniosPublicidadPreviaDT13 : Anios := ⟨1⟩
def plazoAdecuacionPublicidadDiasDT13 : Dias := ⟨30⟩
def plazoPjHerederosDiasDT14 : Dias := ⟨180⟩
def beneficioPuntajeHerederosBpsDT14 : PuntosBase := ⟨2000⟩
def cuotaInterculturalTransitoriaBpsDT15 : PuntosBase := ⟨500⟩
def plazoAniosInterculturalDT15 : Anios := ⟨1⟩
def plazoProfesionalizacionAniosDT16 : Anios := ⟨6⟩
def plazoDesinversionExtranjeraAniosDT18 : Anios := ⟨2⟩
def plazoTransformacionEstatalDiasDT19 : Dias := ⟨180⟩
def plazoAdicionalPeritajeDiasDT19 : Dias := ⟨120⟩
def anioCorteIncautacionExentaDT19 : Nat := 2007
def mesesDevolucionVoluntariaDT22 : Meses := ⟨6⟩
def plazoDesignacionIgualdadDiasDT23 : Dias := ⟨30⟩
def plazoTransferenciaAccionariaDiasDT1_2 : Dias := ⟨365⟩
def plazoLiquidacionSupercomDiasDT2_2 : Dias := ⟨180⟩
def plazoAsignacionFinanzasLiquidacionDiasDT3_2 : Dias := ⟨15⟩
def plazoEvaluacionPersonalDiasDT3_2 : Dias := ⟨60⟩
def plazoConstitucionCompaniaDiasDT6_2 : Dias := ⟨180⟩
def plazoPlanDefensoriaDiasDT7_2 : Dias := ⟨180⟩
def plazoBasesConcursoDiasDT8_2 : Dias := ⟨30⟩
def plazoConvocatoriaConcursoDiasDT8_2 : Dias := ⟨30⟩

-- ============================================================================
-- 4. Funciones ejecutables puras y totales por artículo y disposición
-- ============================================================================

/-- Art. 88 LOC: obligatoriedad de registro en catastro como condición para pauta estatal. -/
def puedePautarPublicidadEstatalArt88 (registradoEnCatastro : Bool) : Bool :=
  registradoEnCatastro

/-- Art. 89 LOC: deber de notificar todo cambio en la información registrada al Consejo. -/
def cumpleActualizacionRegistroArt89 (huboCambioEnRegistro notificadoAlConsejo : Bool) : Bool :=
  !huboCambioEnRegistro || notificadoAlConsejo

/-- Art. 90 LOC: publicación obligatoria del número total de ejemplares puestos en circulación. -/
def cumpleTransparenciaTirajeArt90 (esMedioImpreso incluyeNumeroEjemplares : Bool) : Bool :=
  !esMedioImpreso || incluyeNumeroEjemplares

/-- Art. 91 LOC: conservación de grabaciones de programación y publicidad hasta por `180` días. -/
def cumpleConservacionGrabacionesArt91 (grabado : Bool) (diasConservados : Dias) : Bool :=
  grabado && decide (diasConservados.valor ≥ plazoConservacionGrabacionesDiasArt91.valor)

/-- Art. 94 LOC: prohibiciones absolutas de publicidad, control posterior y calificación en programas infantiles. -/
def publicidadPermitidaArt94 (tipo : TipoContenidoPublicitarioArt94)
    (calificadaPorConsejo sometidaAControlPosterior : Bool) : Bool :=
  match tipo with
  | .ordinarioLicito => true
  | .dirigidoAProgramaInfantil => calificadaPorConsejo
  | .alimentacionOSaludControlPosterior => sometidaAControlPosterior
  | .enganoso => false
  | .pornografiaInfantil => false
  | .bebidasAlcoholicasOCigarrillos => false
  | .estupefacientesOPsicotropicos => false
  | .productoListaNocivaSalud => false

/-- Art. 95 LOC: distribución exacta `33 % / 33 % / 34 %` de pauta estatal y transparencia anual. -/
def cumpleDistribucionPautaPublicaArt95 (montoPublicos montoPrivados montoComunitarios montoTotal : Nat) : Bool :=
  montoPublicos + montoPrivados + montoComunitarios == montoTotal &&
  montoPublicos * 10000 == montoTotal * cuotaPautaMediosPublicosBpsArt95.valor &&
  montoPrivados * 10000 == montoTotal * cuotaPautaMediosPrivadosBpsArt95.valor &&
  montoComunitarios * 10000 == montoTotal * cuotaPautaMediosComunitariosBpsArt95.valor

def cumpleTransparenciaPautaPublicaArt95 (informeAnualPublicado tarifarioMedioPublicado : Bool) : Bool :=
  informeAnualPublicado && tarifarioMedioPublicado

/-- Art. 96 LOC: pauta de anunciantes privados nacionales en medios regionales o locales >= `10 %`. -/
def cumpleCuotaPautaRegionalLocalArt96 (montoRegionalLocal montoTotalNacional : Nat) : Bool :=
  montoRegionalLocal ≤ montoTotalNacional &&
  montoRegionalLocal * 10000 ≥ montoTotalNacional * cuotaMinimaPautaRegionalLocalBpsArt96.valor

/-- Art. 97 LOC: cuota de pantalla nacional (`>= 60 %` en horario todo público) e independiente (`>= 10 %` del total). -/
def cumpleCuotaProduccionNacionalArt97 (minProdNacionalApta minProgramacionApta
    minProdIndependiente minProgramacionTotalSinPublicidad : Nat)
    (productoresAcreditados : Bool) : Bool :=
  productoresAcreditados &&
  minProdNacionalApta ≤ minProgramacionApta &&
  minProdNacionalApta * 10000 ≥ minProgramacionApta * cuotaMinimaProdNacionalBpsArt97.valor &&
  minProdIndependiente ≤ minProgramacionTotalSinPublicidad &&
  minProdIndependiente * 10000 ≥ minProgramacionTotalSinPublicidad * cuotaMinimaProdIndependienteBpsArt97.valor

/-- Art. 98 LOC: requisitos de producción nacional de publicidad (`> 50 %` capital y `>= 80 %` nómina) y excepción DDHH. -/
def publicidadNacionalValidaArt98 (origen : OrigenPublicidadArt98)
    (participacionEcuatorianaBps : PuntosBase) (personalEcuatoriano totalNomina : Nat) : Bool :=
  match origen with
  | .producidaEnEcuadorPorResidente => true
  | .producidaEnExteriorPorEcuatorianoResidenteExterior => true
  | .campanaInternacionalDdhhPazSolidaridad => true
  | .producidaEnExteriorPorEmpresaExtranjera => false
  | .producidaEnExteriorPorJuridicaMayoriaEcuatoriana =>
    participacionEcuatorianaBps.valor > umbralMayoriaAccionariaBpsArt98.valor &&
    personalEcuatoriano ≤ totalNomina &&
    personalEcuatoriano * 10000 ≥ totalNomina * nominaMinimaNacionalBpsArt98.valor

/-- Art. 99 LOC: un solo productor no puede superar `25 %` en cuota horaria ni en adquisiciones. -/
def cumpleLimiteConcentracionProductorArt99 (horasProductor totalHoras
    adquisicionesProductor totalAdquisiciones : Nat) : Bool :=
  horasProductor ≤ totalHoras &&
  horasProductor * 10000 ≤ totalHoras * limiteConcentracionProductorBpsArt99.valor &&
  adquisicionesProductor ≤ totalAdquisiciones &&
  adquisicionesProductor * 10000 ≤ totalAdquisiciones * limiteConcentracionProductorBpsArt99.valor

/-- Art. 100 LOC: obra audiovisual nacional cuando al menos `80 %` de participantes son ecuatorianos o residentes. -/
def esObraAudiovisualNacionalArt100 (participantesNacionalesOResidentes totalParticipantes : Nat) : Bool :=
  participantesNacionalesOResidentes ≤ totalParticipantes &&
  participantesNacionalesOResidentes * 10000 ≥ totalParticipantes * umbralObraAudiovisualNacionalBpsArt100.valor

/-- Art. 101 LOC: calificación de productor nacional independiente (`4°/2°`, `> 6 %`, grupo, capital extranjero). -/
def esProductorNacionalIndependienteArt101 (relacionLaboral mismoGrupoEconomico capitalODependenciaExtranjera
    parentescoConsang parentescoAfin : Bool)
    (gradoConsang gradoAfin : Nat) (participacionComunBps : PuntosBase) : Bool :=
  !relacionLaboral &&
  !mismoGrupoEconomico &&
  !capitalODependenciaExtranjera &&
  !(parentescoConsang && gradoConsang ≤ gradoConsanguinidadIndepMaxArt101) &&
  !(parentescoAfin && gradoAfin ≤ gradoAfinidadIndepMaxArt101) &&
  participacionComunBps.valor ≤ capitalComunMaxBpsArt101.valor

/-- Art. 102 LOC: exhibición de `>= 2` largometrajes anuales e inversión de `2 %` o `5 %` según umbral de `500.000`. -/
def cumpleCuotaLargometrajesEInversionArt102 (largometrajesExhibidos poblacionOSuscriptores : Nat)
    (estrenoYAdquisicionPreviaRodaje : Bool) (inversionEfectuada baseFacturacion : Nat) : Bool :=
  let cumplePeliculas := largometrajesExhibidos ≥ minLargometrajesAnualesArt102
  if poblacionOSuscriptores > umbralPoblacionAreaArt102 then
    cumplePeliculas &&
    estrenoYAdquisicionPreviaRodaje &&
    inversionEfectuada ≤ baseFacturacion &&
    inversionEfectuada * 10000 ≥ baseFacturacion * cuotaInversionMayor500kBpsArt102.valor
  else
    cumplePeliculas &&
    inversionEfectuada ≤ baseFacturacion &&
    inversionEfectuada * 10000 ≥ baseFacturacion * cuotaInversionBaseBpsArt102.valor

/-- Art. 104 LOC: autorización de espectáculos públicos sujeta al reglamento municipal de protección NNA. -/
def autorizacionEspectaculoValidaArt104 (reglamentoMunicipalEmitido cumpleReglamentoNNA : Bool) : Bool :=
  reglamentoMunicipalEmitido && cumpleReglamentoNNA

/-- Art. 105 LOC: concesión del espectro previo concurso público y duración de `15` años sin control de contenidos. -/
def concesionEspectroValidaArt105 (concursoPublicoPrevio sinControlContenidos : Bool)
    (aniosConcesion : Anios) : Bool :=
  concursoPublicoPrevio &&
  sinControlContenidos &&
  aniosConcesion.valor == duracionConcesionAniosArt105.valor

/-- Art. 106 LOC: distribución del espectro (`<= 34 %` comunitario, `<= 10 %` público, `<= 66 %` público+privado). -/
def distribucionEspectroValidaArt106 (comunitarioBps publicoBps privadoBps : PuntosBase) : Bool :=
  comunitarioBps.valor ≤ techoEspectroComunitarioBpsArt106.valor &&
  publicoBps.valor ≤ techoEspectroPublicoBpsArt106.valor &&
  publicoBps.valor + privadoBps.valor ≤ cuotaRestantePublicoPrivadoBpsArt106.valor

/-- Art. 107 LOC: puntaje adicional por experiencia hasta `30 %` (`3000` bps) de la puntuación de etapa. -/
def puntajeExperienciaPermitidoArt107 (puntajeAdicional puntajeBaseEtapa : Nat) (esConcesionario : Bool) : Bool :=
  if esConcesionario then
    puntajeAdicional * 10000 ≤ puntajeBaseEtapa * puntajeExperienciaMaxBpsArt107.valor
  else puntajeAdicional == 0

/-- Art. 108 LOC: adjudicación directa exclusiva de medios públicos con disponibilidad; concurso cuando demanda > oferta. -/
def modalidadAdjudicacionValidaArt108 (sector : TipoSectorAdjudicacionArt108)
    (modalidad : ModalidadAdjudicacionArt108) (frecuenciasDisponibles demandaMayorDisponibilidad : Bool) : Bool :=
  match sector, modalidad with
  | .publico, .adjudicacionDirecta => frecuenciasDisponibles
  | .publico, .procesoPublicoCompetitivo => false
  | .privado, .procesoPublicoCompetitivo => demandaMayorDisponibilidad
  | .comunitario, .procesoPublicoCompetitivo => demandaMayorDisponibilidad
  | .privado, .adjudicacionDirecta => false
  | .comunitario, .adjudicacionDirecta => false

/-- Art. 109 LOC: requisitos de adjudicación directa para medios públicos (reglamento, estudio técnico, sostenibilidad). -/
def cumpleRequisitosAdjudicacionDirectaArt109 (cumpleReglamentoArcotel
    estudioTecnicoAprobado planGestionSostenibilidadAprobado : Bool) : Bool :=
  cumpleReglamentoArcotel && estudioTecnicoAprobado && planGestionSostenibilidadAprobado

/-- Art. 110 LOC: requisitos del proceso público competitivo y adjudicación por orden de prelación. -/
def cumpleRequisitosConcursoCompetitivoArt110 (demandaMayorDisponibilidad
    estudioTecnicoAprobado planGestionSostenibilidadAprobado ganadorPorPrelacion : Bool) : Bool :=
  demandaMayorDisponibilidad && estudioTecnicoAprobado && planGestionSostenibilidadAprobado && ganadorPorPrelacion

/-- Art. 111 LOC: prohibiciones e inhabilidades para concursar (`4°/2°`, `> 6 %`, mora, reversión, impago laboral). -/
def postulanteHabilitadoConcursoArt111 (parentescoAutoridadConsang parentescoAutoridadAfin
    parentescoIrregularConsang parentescoIrregularAfin
    moraSectorPublico empresaMoraSectorPublico reversionPrevia moraLaboralOIess : Bool)
    (gradoConsangAut gradoAfinAut gradoConsangIrreg gradoAfinIrreg : Nat)
    (participacionEmpresaAutoridadBps : PuntosBase) : Bool :=
  !(parentescoAutoridadConsang && gradoConsangAut ≤ gradoConsangInhabilidadArt111) &&
  !(parentescoAutoridadAfin && gradoAfinAut ≤ gradoAfinInhabilidadArt111) &&
  !(parentescoIrregularConsang && gradoConsangIrreg ≤ gradoConsangInhabilidadArt111) &&
  !(parentescoIrregularAfin && gradoAfinIrreg ≤ gradoAfinInhabilidadArt111) &&
  participacionEmpresaAutoridadBps.valor ≤ capitalInhabilidadMaxBpsArt111.valor &&
  !moraSectorPublico &&
  !empresaMoraSectorPublico &&
  !reversionPrevia &&
  !moraLaboralOIess

/-- Art. 112 LOC: terminación de concesión con informe previo en causal 9 y exclusión de reestructuración sin cambio de control. -/
def procedeTerminacionConcesionArt112 (causal : CausalTerminacionConcesionArt112)
    (debidoProceso informePrevioConsejo : Bool) : Bool :=
  match causal with
  | .reestructuracionSinCambioControl => false
  | .incumplimientoProyectoComunicacional => debidoProceso && informePrevioConsejo
  | _ => debidoProceso

/-- Art. 113 LOC: prohibición de concentración de matrices (`1` AM, `1` FM, `1` TV, `1` OC; `2°/2°` en misma provincia). -/
def cumpleLimitesConcentracionFrecuenciasArt113 (matricesAm matricesFm matricesTv frecuenciasOc : Nat)
    (parentescoFamiliarMismaProvinciaConsang parentescoFamiliarMismaProvinciaAfin : Bool)
    (gradoConsangProv gradoAfinProv : Nat) : Bool :=
  matricesAm ≤ maxMatrizAmArt113 &&
  matricesFm ≤ maxMatrizFmArt113 &&
  matricesTv ≤ maxMatrizTvArt113 &&
  frecuenciasOc ≤ maxOndaCortaArt113 &&
  !(parentescoFamiliarMismaProvinciaConsang && gradoConsangProv ≤ gradoConsangProvinciaArt113) &&
  !(parentescoFamiliarMismaProvinciaAfin && gradoAfinProv ≤ gradoAfinProvinciaArt113)

/-- Art. 114 LOC: puntaje total con prioridad del `20 %` (`2000` bps) para solicitudes de estaciones matrices. -/
def puntajeConPrioridadMatrizArt114 (puntajeTotalConcurso : Nat) (esSolicitudMatriz : Bool) : Nat :=
  if esSolicitudMatriz then
    puntajeTotalConcurso + aplicarPuntosBase puntajeTotalConcurso puntajePrioridadMatrizBpsArt114
  else puntajeTotalConcurso

/-- Art. 115 LOC: reserva de frecuencias del cupo público para repetidoras nacionales. -/
def reservaRepetidorasPublicasValidaArt115 (delCupoPublico paraRepetidorasAlcanceNacional : Bool) : Bool :=
  delCupoPublico && paraRepetidorasAlcanceNacional

/-- Art. 116 LOC: verificación de vigencia dentro del periodo legal de `15` años del título habilitante. -/
def tituloHabilitanteEnPeriodoArt116 (aniosTranscurridos : Anios) : Bool :=
  aniosTranscurridos.valor ≤ duracionTituloHabilitanteAniosArt116.valor

/-- Art. 117 LOC: prohibición de transferencia, nulidad, revocatoria, autorización cesión acciones y multa `50 %`. -/
def multaTransferenciaIlegalArt117 (montoPactadoUObtenido : Nat) : Nat :=
  aplicarPuntosBase montoPactadoUObtenido tasaMultaTransferenciaIlegalBpsArt117

def cesionAccionesConcesionariaValidaArt117 (autorizacionPreviaEscritaArcotel : Bool) : Bool :=
  autorizacionPreviaEscritaArcotel

/-- Art. 118 LOC: cambio periódico de directivas comunitarias sin fin de lucro no afecta la concesión. -/
def cambioDirectivaComunitariaValidoArt118 (organizacionSinFinLucroConcesionaria : Bool) : Bool :=
  organizacionSinFinLucroConcesionaria

/-- Art. 119 LOC: redes eventuales o permanentes sin autorización hasta por `4` horas diarias. -/
def redCompartidaSinAutorizacionPermitidaArt119 (horasDiariasCompartidas : Horas) : Bool :=
  horasDiariasCompartidas.valor ≤ limiteHorasRedDiariaArt119.valor

/-- DG1 LOC: prevalencia orgánica y especialidad procedimental de la LOC frente a leyes generales/inferiores. -/
def prevaleceProcedimientoLocDG1 (normaEsLeyOrganicaOInferior : Bool) : Bool :=
  normaEsLeyOrganicaOInferior

/-- DG2 LOC: plazo de adecuación de `180` días desde publicación en el Registro Oficial. -/
def enPlazoAdecuacionDG2 (diasDesdePublicacion : Dias) : Bool :=
  diasDesdePublicacion.valor ≤ plazoAdecuacionDiasDG2.valor

/-- DT1–DT5 LOC: cumplimiento de plazos transitorios iniciales del Consejo, concesionarios, catastro y Finanzas. -/
def enPlazoDesignacionConsejoDT1 (dias : Dias) : Bool :=
  dias.valor ≤ plazoDesignacionConsejoDiasDT1.valor

def contratoAnteriorRespetadoDT2 (legitimamenteCelebrado dentroPlazoContrato : Bool) : Bool :=
  legitimamenteCelebrado && dentroPlazoContrato

def cumpleDeclaracionConcesionarioDT3 (diasPresentacion : Dias) (aniosOperacionDirecta : Anios) : Bool :=
  diasPresentacion.valor ≤ plazoDeclaracionConcesionarioDiasDT3.valor &&
  aniosOperacionDirecta.valor ≥ minAniosOperacionDeclaradaDT3.valor

def enPlazoRegistroCatastroDT4 (diasDesdeConformacion : Dias) : Bool :=
  diasDesdeConformacion.valor ≤ plazoRegistroCatastroDiasDT4.valor

def enPlazoProvisionFinanzasDT5 (diasDesdePublicacion : Dias) : Bool :=
  diasDesdePublicacion.valor ≤ plazoProvisionFinanzasDiasDT5.valor

/-- DT6 LOC: gradualidad en `3` años para producción nacional (`20/40/60 %`) y música (`20/35/50 %`). -/
def cuotaMinimaTransitoriaProdNacBpsDT6 (anioVigencia : Nat) : PuntosBase :=
  if anioVigencia == 1 then cuotaProdNacAnio1BpsDT6
  else if anioVigencia == 2 then cuotaProdNacAnio2BpsDT6
  else cuotaProdNacAnio3BpsDT6

def cuotaMinimaTransitoriaMusicaBpsDT6 (anioVigencia : Nat) : PuntosBase :=
  if anioVigencia == 1 then cuotaMusicaAnio1BpsDT6
  else if anioVigencia == 2 then cuotaMusicaAnio2BpsDT6
  else cuotaMusicaAnio3BpsDT6

/-- DT7 y DT8 LOC: plazos de reglamentación comunitaria (`60` días) y conversión societaria (`180` días). -/
def enPlazosConversionComunitariaDT7 (diasReglamento diasConversion : Dias) : Bool :=
  diasReglamento.valor ≤ plazoReglamentoComunitarioDiasDT7.valor &&
  diasConversion.valor ≤ plazoConversionComunitariaDiasDT7.valor

def enPlazoConstitucionSociedadDT8 (diasDesdePublicacion : Dias) : Bool :=
  diasDesdePublicacion.valor ≤ plazoConstitucionSociedadDiasDT8.valor

/-- DT10 LOC: causales objetivas de reversión por auditoría (`>= 6` meses mora, `> 2` años arrendamiento). -/
def causalReversionAuditoriaDT10 (sinTituloCompetente noInicioEnPlazo transferidaACeroAutorizacion : Bool)
    (mesesMoraConsecutivos : Meses) (aniosArrendamiento : Anios) : Bool :=
  sinTituloCompetente ||
  noInicioEnPlazo ||
  transferidaACeroAutorizacion ||
  mesesMoraConsecutivos.valor ≥ mesesMoraReversionDT10.valor ||
  aniosArrendamiento.valor > aniosArrendamientoReversionDT10.valor

/-- DT11 LOC: prórroga de concesiones extintas dentro del primer año por máximo `1` año. -/
def aplicaProrrogaConcesionDT11 (extingueDentroPrimerAnio : Bool) (aniosProrroga : Anios) : Bool :=
  extingueDentroPrimerAnio && aniosProrroga.valor ≤ aniosProrrogaMaxDT11.valor

/-- DT13, DT14, DT15 y DT16 LOC: plazos de publicidad (`1` año/`30` días), herederos (`180` días/`20 %`),
    interculturalidad (`5 %` en `1` año) y profesionalización (`6` años). -/
def cumplePublicidadTransitoriaDT13 (aniosDifusionPrevia : Anios) (diasAdecuacionProductor : Dias) : Bool :=
  aniosDifusionPrevia.valor ≤ aniosPublicidadPreviaDT13.valor &&
  diasAdecuacionProductor.valor ≤ plazoAdecuacionPublicidadDiasDT13.valor

def puntajeHerederosRenovacionDT14 (constituidosPjEnPlazo : Bool) (diasConstitucion : Dias)
    (puntajeBase : Nat) : Nat :=
  if constituidosPjEnPlazo && diasConstitucion.valor ≤ plazoPjHerederosDiasDT14.valor then
    puntajeBase + aplicarPuntosBase puntajeBase beneficioPuntajeHerederosBpsDT14
  else puntajeBase

def cumpleCuotaInterculturalTransitoriaDT15 (aniosTranscurridos : Anios)
    (contenidoIntercultural totalContenido : Nat) : Bool :=
  aniosTranscurridos.valor ≥ plazoAniosInterculturalDT15.valor &&
  contenidoIntercultural ≤ totalContenido &&
  contenidoIntercultural * 10000 ≥ totalContenido * cuotaInterculturalTransitoriaBpsDT15.valor

def enPlazoProfesionalizacionDT16 (aniosDesdeVigencia : Anios) : Bool :=
  aniosDesdeVigencia.valor ≤ plazoProfesionalizacionAniosDT16.valor

/-- DT17, DT18 y DT19 LOC: religiosas a comunitarias, desinversión (`2` años) y medios estatales (`180`+`120` días, corte `2007`). -/
def procedeReasignacionReligiosaDT17 (mismaFamiliaReligiosa medioLocalOProvincial : Bool) : Bool :=
  mismaFamiliaReligiosa && medioLocalOProvincial

def enPlazoDesinversionExtranjeraDT18 (aniosDesdePublicacion : Anios) : Bool :=
  aniosDesdePublicacion.valor ≤ plazoDesinversionExtranjeraAniosDT18.valor

def enPlazosAdecuacionEstatalDT19 (diasTransformacion diasPeritaje : Dias)
    (incautadaPost2007 : Bool) (anioIncautacion : Nat) : Bool :=
  if incautadaPost2007 && anioIncautacion > anioCorteIncautacionExentaDT19 then true
  else
    diasTransformacion.valor ≤ plazoTransformacionEstatalDiasDT19.valor &&
    diasPeritaje.valor ≤ plazoAdicionalPeritajeDiasDT19.valor

/-- DT21, DT22 y DT23 LOC: reversión por ilegalidad, exención de reparación por devolución (`<= 6` meses) y `30` días Igualdad. -/
def procedeReclamacionReparacionIlegalDT21 (ilegalidadDeclaradaJudicialmente : Bool) : Bool :=
  ilegalidadDeclaradaJudicialmente

def eximeReparacionPorDevolucionDT22 (devolucionVoluntaria : Bool) (mesesDesdeVigencia : Meses) : Bool :=
  devolucionVoluntaria && mesesDesdeVigencia.valor ≤ mesesDevolucionVoluntariaDT22.valor

def enPlazoRepresentanteIgualdadDT23 (diasDesdeConformacion : Dias) : Bool :=
  diasDesdeConformacion.valor ≤ plazoDesignacionIgualdadDiasDT23.valor

/-- Disposiciones Transitorias de la Reforma 2019 (DT1-2 a DT8-2). -/
def enPlazoTransferenciaAccionariaDT1_2 (dias : Dias) : Bool :=
  dias.valor ≤ plazoTransferenciaAccionariaDiasDT1_2.valor

def enPlazoLiquidacionSupercomDT2_2 (dias : Dias) : Bool :=
  dias.valor ≤ plazoLiquidacionSupercomDiasDT2_2.valor

def enPlazosTransicionPersonalDT3_2 (diasAsignacionFinanzas diasEvaluacionPersonal : Dias) : Bool :=
  diasAsignacionFinanzas.valor ≤ plazoAsignacionFinanzasLiquidacionDiasDT3_2.valor &&
  diasEvaluacionPersonal.valor ≤ plazoEvaluacionPersonalDiasDT3_2.valor

def extingueSancionPendienteDT5_2 (impuestaNoCanceladaTotalNiParcialmente : Bool) : Bool :=
  impuestaNoCanceladaTotalNiParcialmente

def enPlazoConstitucionCompaniaDT6_2 (dias : Dias) : Bool :=
  dias.valor ≤ plazoConstitucionCompaniaDiasDT6_2.valor

def enPlazoPlanDefensoriaDT7_2 (dias : Dias) : Bool :=
  dias.valor ≤ plazoPlanDefensoriaDiasDT7_2.valor

def enPlazosConcursoConcesionesDT8_2 (diasAprobacionBases diasConvocatoriaDesdeBases : Dias) : Bool :=
  diasAprobacionBases.valor ≤ plazoBasesConcursoDiasDT8_2.valor &&
  diasConvocatoriaDesdeBases.valor ≤ plazoConvocatoriaConcursoDiasDT8_2.valor

-- ============================================================================
-- 5. Clasificación exhaustiva 100 % del Bloque 02 (74/74 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-88", categoria := .regla_determinista, resumen := "Catastro obligatorio y prohibición de pauta estatal a medios no registrados.", funcionesAsociadas := ["puedePautarPublicidadEstatalArt88"] }
  , { unidadId := "art-89", categoria := .regla_determinista, resumen := "Deber de notificar al Consejo todo cambio en información registrada.", funcionesAsociadas := ["cumpleActualizacionRegistroArt89"] }
  , { unidadId := "art-90", categoria := .regla_determinista, resumen := "Obligación de medios impresos de publicar el tiraje en cada edición.", funcionesAsociadas := ["cumpleTransparenciaTirajeArt90"] }
  , { unidadId := "art-91", categoria := .regla_determinista, resumen := "Grabación y conservación de programación y publicidad hasta por 180 días.", funcionesAsociadas := ["cumpleConservacionGrabacionesArt91"] }
  , { unidadId := "art-91-1", categoria := .definicion, resumen := "Definición conceptual de autorregulación comunicacional.", funcionesAsociadas := [] }
  , { unidadId := "art-91-2", categoria := .no_operativa, resumen := "Principios rectores declarativos de la autorregulación.", funcionesAsociadas := [] }
  , { unidadId := "art-91-3", categoria := .no_operativa, resumen := "Fundamentos programáticos de la autorregulación comunicacional.", funcionesAsociadas := [] }
  , { unidadId := "art-91-4", categoria := .definicion, resumen := "Taxonomía de mecanismos de autorregulación reconocidos por la ley.", funcionesAsociadas := ["CategoriaMecanismoAutorregulacionArt91_4"] }
  , { unidadId := "art-91-5", categoria := .definicion, resumen := "Definición conceptual de propaganda.", funcionesAsociadas := [] }
  , { unidadId := "art-91-6", categoria := .definicion, resumen := "Definición conceptual de publicidad comercial o profesional.", funcionesAsociadas := [] }
  , { unidadId := "art-91-7", categoria := .no_operativa, resumen := "Principios generales aplicables a la publicidad y propaganda.", funcionesAsociadas := [] }
  , { unidadId := "art-94", categoria := .regla_derrotable, resumen := "Prohibiciones de publicidad (engañosa, alcohol, tabaco, estupefacientes) y calificación infantil.", funcionesAsociadas := ["publicidadPermitidaArt94"] }
  , { unidadId := "art-95", categoria := .regla_determinista, resumen := "Distribución de pauta estatal (33%/33%/34%), informe anual web y tarifario.", funcionesAsociadas := ["cumpleDistribucionPautaPublicaArt95", "cumpleTransparenciaPautaPublicaArt95"] }
  , { unidadId := "art-96", categoria := .regla_determinista, resumen := "Cuota mínima del 10% de pauta privada nacional en medios regionales o locales.", funcionesAsociadas := ["cumpleCuotaPautaRegionalLocalArt96"] }
  , { unidadId := "art-97", categoria := .regla_mixta, resumen := "Cuota de pantalla nacional (60%) e independiente (10%) excluyendo publicidad/televenta.", funcionesAsociadas := ["cumpleCuotaProduccionNacionalArt97"] }
  , { unidadId := "art-98", categoria := .regla_derrotable, resumen := "Producción nacional de publicidad (mayoría accionaria y 80% nómina) con excepción DDHH.", funcionesAsociadas := ["publicidadNacionalValidaArt98"] }
  , { unidadId := "art-99", categoria := .regla_determinista, resumen := "Límite máximo del 25% de concentración por un solo productor en horario o adquisiciones.", funcionesAsociadas := ["cumpleLimiteConcentracionProductorArt99"] }
  , { unidadId := "art-100", categoria := .regla_determinista, resumen := "Calificación de obra audiovisual nacional con al menos 80% de participación ecuatoriana o residente.", funcionesAsociadas := ["esObraAudiovisualNacionalArt100"] }
  , { unidadId := "art-101", categoria := .regla_determinista, resumen := "Requisitos de productor nacional independiente (4°/2°, <=6% capital común, sin control extranjero).", funcionesAsociadas := ["esProductorNacionalIndependienteArt101"] }
  , { unidadId := "art-102", categoria := .regla_mixta, resumen := "Exhibición de al menos 2 largometrajes e inversión de 2% o 5% según umbral de 500.000 habitantes.", funcionesAsociadas := ["cumpleCuotaLargometrajesEInversionArt102"] }
  , { unidadId := "art-104", categoria := .regla_determinista, resumen := "Reglamento municipal obligatorio para acceso de NNA a espectáculos públicos.", funcionesAsociadas := ["autorizacionEspectaculoValidaArt104"] }
  , { unidadId := "art-105", categoria := .regla_determinista, resumen := "Dominio público del espectro radioeléctrico y concesión por 15 años previo concurso.", funcionesAsociadas := ["concesionEspectroValidaArt105"] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "Distribución del espectro: hasta 34% comunitario, 66% público/privado y máximo 10% público.", funcionesAsociadas := ["distribucionEspectroValidaArt106"] }
  , { unidadId := "art-107", categoria := .regla_determinista, resumen := "Puntaje adicional por experiencia de hasta 30% por etapa para concesionarios en concurso.", funcionesAsociadas := ["puntajeExperienciaPermitidoArt107"] }
  , { unidadId := "art-108", categoria := .regla_derrotable, resumen := "Adjudicación directa exclusiva para medios públicos y concurso cuando demanda supera oferta.", funcionesAsociadas := ["modalidadAdjudicacionValidaArt108"] }
  , { unidadId := "art-109", categoria := .regla_determinista, resumen := "Requisitos de adjudicación directa: reglamento ARCOTEL, estudio técnico y sostenibilidad.", funcionesAsociadas := ["cumpleRequisitosAdjudicacionDirectaArt109"] }
  , { unidadId := "art-110", categoria := .regla_determinista, resumen := "Proceso público competitivo para privados y comunitarios con adjudicación por prelación.", funcionesAsociadas := ["cumpleRequisitosConcursoCompetitivoArt110"] }
  , { unidadId := "art-111", categoria := .regla_determinista, resumen := "Inhabilidades para concursar (4°/2°, >6% capital, mora, reversión previa, impago laboral/IESS).", funcionesAsociadas := ["postulanteHabilitadoConcursoArt111"] }
  , { unidadId := "art-112", categoria := .regla_derrotable, resumen := "Causales de terminación de concesión y salvedad de reestructuración sin cambio de control.", funcionesAsociadas := ["procedeTerminacionConcesionArt112"] }
  , { unidadId := "art-113", categoria := .regla_determinista, resumen := "Límites de concentración de matrices (1 AM, 1 FM, 1 TV, 1 onda corta) y parentesco 2°/2° provincial.", funcionesAsociadas := ["cumpleLimitesConcentracionFrecuenciasArt113"] }
  , { unidadId := "art-114", categoria := .regla_determinista, resumen := "Repetidoras y puntaje adicional prioritario del 20% para estaciones matrices.", funcionesAsociadas := ["puntajeConPrioridadMatrizArt114"] }
  , { unidadId := "art-115", categoria := .regla_determinista, resumen := "Reserva de frecuencias del cupo público para repetidoras de alcance nacional.", funcionesAsociadas := ["reservaRepetidorasPublicasValidaArt115"] }
  , { unidadId := "art-116", categoria := .regla_determinista, resumen := "Duración de quince años del título habilitante de frecuencias de señal abierta.", funcionesAsociadas := ["tituloHabilitanteEnPeriodoArt116"] }
  , { unidadId := "art-117", categoria := .regla_determinista, resumen := "Prohibición de venta/alquiler de concesiones, nulidad, revocatoria, autorización cesión y multa 50%.", funcionesAsociadas := ["multaTransferenciaIlegalArt117", "cesionAccionesConcesionariaValidaArt117"] }
  , { unidadId := "art-118", categoria := .regla_determinista, resumen := "Cambio periódico de directivas comunitarias sin fin de lucro no afecta la concesión.", funcionesAsociadas := ["cambioDirectivaComunitariaValidoArt118"] }
  , { unidadId := "art-119", categoria := .regla_determinista, resumen := "Redes eventuales o permanentes sin autorización hasta por 4 horas diarias.", funcionesAsociadas := ["redCompartidaSinAutorizacionPermitidaArt119"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Jerarquía orgánica y prevalencia por especialidad procedimental de la LOC.", funcionesAsociadas := ["prevaleceProcedimientoLocDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista, resumen := "Plazo de 180 días desde publicación en Registro Oficial para adecuación de medios.", funcionesAsociadas := ["enPlazoAdecuacionDG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .no_operativa, resumen := "Remisión de protección de derechos de usuarios a LODC y LOPC.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta", categoria := .no_operativa, resumen := "Disposición reformatoria de denominación institucional del Consejo.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-quinta", categoria := .no_operativa, resumen := "Mandato programático de promoción intercultural de la producción nacional.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-sexta", categoria := .no_operativa, resumen := "Programas anuales de fomento musical y reporte estadístico de rendición de cuentas.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Plazo de 30 días para designación de miembros del Consejo.", funcionesAsociadas := ["enPlazoDesignacionConsejoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Respeto hasta vencimiento de contratos privados legítimos preexistentes.", funcionesAsociadas := ["contratoAnteriorRespetadoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Declaración juramentada en 30 días acreditando operación directa mínima de 2 años.", funcionesAsociadas := ["cumpleDeclaracionConcesionarioDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Plazo de 180 días desde conformación del Consejo para registro en catastro.", funcionesAsociadas := ["enPlazoRegistroCatastroDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "Plazo de 90 días para provisión presupuestaria inicial del Ministerio de Finanzas.", funcionesAsociadas := ["enPlazoProvisionFinanzasDT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "Gradualidad a 3 años: producción nacional (20/40/60%) y música (20/35/50%).", funcionesAsociadas := ["cuotaMinimaTransitoriaProdNacBpsDT6", "cuotaMinimaTransitoriaMusicaBpsDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista, resumen := "Plazos de reglamento (60 días) y conversión a medios comunitarios (180 días).", funcionesAsociadas := ["enPlazosConversionComunitariaDT7"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "Plazo de 180 días para constitución de persona jurídica por concesionarios naturales.", funcionesAsociadas := ["enPlazoConstitucionSociedadDT8"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .no_operativa, resumen := "Régimen transitorio de sustanciación de trámites por CONATEL y SUPERTEL.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista, resumen := "Reversión de frecuencias por auditoría 2009 (mora 6 meses, arriendo >2 años).", funcionesAsociadas := ["causalReversionAuditoriaDT10"] }
  , { unidadId := "disposicion-transitoria-undecima", categoria := .regla_determinista, resumen := "Prórroga máxima de 1 año para concesiones extintas dentro del primer año.", funcionesAsociadas := ["aplicaProrrogaConcesionDT11"] }
  , { unidadId := "disposicion-transitoria-duodecima", categoria := .no_operativa, resumen := "Continuidad de concesiones vigentes otorgadas a personas jurídicas de derecho público.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-tercera", categoria := .regla_determinista, resumen := "Difusión de publicidad previa hasta 1 año y adecuación en 30 días.", funcionesAsociadas := ["cumplePublicidadTransitoriaDT13"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta", categoria := .regla_determinista, resumen := "Sucesión de concesión por fallecimiento: constitución PJ en 180 días y beneficio 20%.", funcionesAsociadas := ["puntajeHerederosRenovacionDT14"] }
  , { unidadId := "disposicion-transitoria-decima-quinta", categoria := .regla_determinista, resumen := "Cuota intercultural mínima del 5% en el plazo de 1 año desde publicación.", funcionesAsociadas := ["cumpleCuotaInterculturalTransitoriaDT15"] }
  , { unidadId := "disposicion-transitoria-decima-sexta", categoria := .regla_determinista, resumen := "Plazo de 6 años para cumplir requisito de título profesional del Art. 42 inc. 2.", funcionesAsociadas := ["enPlazoProfesionalizacionDT16"] }
  , { unidadId := "disposicion-transitoria-decima-septima", categoria := .regla_derrotable, resumen := "Conversión de frecuencias religiosas a comunitarias y asignación a PJ de la misma familia.", funcionesAsociadas := ["procedeReasignacionReligiosaDT17"] }
  , { unidadId := "disposicion-transitoria-decima-octava", categoria := .regla_determinista, resumen := "Plazo de 2 años para enajenación o transferencia frente a prohibición extranjera Art. 6.", funcionesAsociadas := ["enPlazoDesinversionExtranjeraDT18"] }
  , { unidadId := "disposicion-transitoria-decima-novena", categoria := .regla_determinista, resumen := "Medios con mayoría estatal: adecuación en 180 días y fideicomiso en 120 días (salvo post-2007).", funcionesAsociadas := ["enPlazosAdecuacionEstatalDT19"] }
  , { unidadId := "disposicion-transitoria-vigesima", categoria := .no_operativa, resumen := "Administración estatal de nuevas frecuencias del dividendo digital.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima-primera", categoria := .regla_determinista, resumen := "Reversión y reclamación obligatoria de reparación integral por concesiones ilegales.", funcionesAsociadas := ["procedeReclamacionReparacionIlegalDT21"] }
  , { unidadId := "disposicion-transitoria-vigesima-segunda", categoria := .regla_derrotable, resumen := "Exención de reparación estatal por devolución voluntaria dentro de 6 meses.", funcionesAsociadas := ["eximeReparacionPorDevolucionDT22"] }
  , { unidadId := "disposicion-transitoria-vigesima-tercera", categoria := .regla_determinista, resumen := "Suplencia CNNA y plazo de 30 días para elegir delegado de Consejos de Igualdad.", funcionesAsociadas := ["enPlazoRepresentanteIgualdadDT23"] }
  , { unidadId := "disposicion-transitoria-vigesima-cuarta", categoria := .no_operativa, resumen := "Asunción temporal de competencias residuales de CONARTEL por CONATEL.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera-2", categoria := .regla_determinista, resumen := "Transferencia definitiva de acciones públicas en medios privados en hasta 365 días.", funcionesAsociadas := ["enPlazoTransferenciaAccionariaDT1_2"] }
  , { unidadId := "disposicion-transitoria-segunda-2", categoria := .regla_determinista, resumen := "Liquidación de la Superintendencia de la Información y Comunicación en 180 días.", funcionesAsociadas := ["enPlazoLiquidacionSupercomDT2_2"] }
  , { unidadId := "disposicion-transitoria-tercera-2", categoria := .regla_determinista, resumen := "Recursos de liquidación en 15 días y evaluación de personal en 60 días.", funcionesAsociadas := ["enPlazosTransicionPersonalDT3_2"] }
  , { unidadId := "disposicion-transitoria-cuarta-2", categoria := .no_operativa, resumen := "Entrega del archivo físico y digital de la entidad liquidada al Archivo Nacional.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-quinta-2", categoria := .regla_determinista, resumen := "Sucesión procesal y extinción de sanciones impuestas no canceladas a la promulgación.", funcionesAsociadas := ["extingueSancionPendienteDT5_2"] }
  , { unidadId := "disposicion-transitoria-sexta-2", categoria := .regla_determinista, resumen := "Plazo de 180 días para constitución de compañías por concesionarios personas naturales.", funcionesAsociadas := ["enPlazoConstitucionCompaniaDT6_2"] }
  , { unidadId := "disposicion-transitoria-septima-2", categoria := .regla_determinista, resumen := "Plazo de 180 días para plan de fortalecimiento de la Defensoría del Pueblo.", funcionesAsociadas := ["enPlazoPlanDefensoriaDT7_2"] }
  , { unidadId := "disposicion-transitoria-octava-2", categoria := .regla_determinista, resumen := "Renovaciones, catastro y plazos improrrogables de 30 días para bases y 30 días para convocatoria.", funcionesAsociadas := ["enPlazosConcursoConcesionesDT8_2"] }
  ]

-- ============================================================================
-- 6. Teoremas universales (cobertura 100 % y propiedades sustantivas)
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_loc_b2_no_registrado_prohibida_pauta_estatal :
    puedePautarPublicidadEstatalArt88 false = false := by
  rfl

theorem thm_loc_b2_distribucion_pauta_publica_suma_100_por_ciento :
    ∀ (k : Nat),
      cumpleDistribucionPautaPublicaArt95 (33 * k) (33 * k) (34 * k) (100 * k) = true := by
  intro k
  unfold cumpleDistribucionPautaPublicaArt95
    cuotaPautaMediosPublicosBpsArt95 cuotaPautaMediosPrivadosBpsArt95 cuotaPautaMediosComunitariosBpsArt95
  simp only [Bool.and_eq_true, beq_iff_eq]
  omega

theorem thm_loc_b2_cuota_regional_local_10_por_ciento :
    ∀ (k : Nat), cumpleCuotaPautaRegionalLocalArt96 k (10 * k) = true := by
  intro k
  unfold cumpleCuotaPautaRegionalLocalArt96 cuotaMinimaPautaRegionalLocalBpsArt96
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  omega

theorem thm_loc_b2_multa_transferencia_ilegal_monotona :
    ∀ (m1 m2 : Nat), m1 ≤ m2 →
      multaTransferenciaIlegalArt117 m1 ≤ multaTransferenciaIlegalArt117 m2 := by
  intro m1 m2 hm
  unfold multaTransferenciaIlegalArt117
  exact aplicarPuntosBase_monotono m1 m2 tasaMultaTransferenciaIlegalBpsArt117 hm

theorem thm_loc_b2_reestructuracion_sin_cambio_control_no_termina :
    ∀ (d i : Bool),
      procedeTerminacionConcesionArt112 .reestructuracionSinCambioControl d i = false := by
  intro d i
  rfl

theorem thm_loc_b2_prioridad_matriz_monotona :
    ∀ (p1 p2 : Nat), p1 ≤ p2 →
      puntajeConPrioridadMatrizArt114 p1 true ≤ puntajeConPrioridadMatrizArt114 p2 true := by
  intro p1 p2 hp
  unfold puntajeConPrioridadMatrizArt114
  simp only [↓reduceIte]
  have h1 := aplicarPuntosBase_monotono p1 p2 puntajePrioridadMatrizBpsArt114 hp
  omega

theorem thm_loc_b2_adjudicacion_directa_prohibida_privado_y_comunitario :
    ∀ (d m : Bool),
      modalidadAdjudicacionValidaArt108 .privado .adjudicacionDirecta d m = false ∧
      modalidadAdjudicacionValidaArt108 .comunitario .adjudicacionDirecta d m = false := by
  intro d m
  constructor <;> rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    puedePautarPublicidadEstatalArt88 true = true ∧
    cumpleActualizacionRegistroArt89 true true = true ∧
    cumpleActualizacionRegistroArt89 true false = false ∧
    cumpleTransparenciaTirajeArt90 true true = true ∧
    cumpleTransparenciaTirajeArt90 true false = false ∧
    cumpleConservacionGrabacionesArt91 true ⟨179⟩ = false ∧
    cumpleConservacionGrabacionesArt91 true ⟨180⟩ = true ∧
    publicidadPermitidaArt94 .ordinarioLicito false false = true ∧
    publicidadPermitidaArt94 .dirigidoAProgramaInfantil true false = true ∧
    publicidadPermitidaArt94 .bebidasAlcoholicasOCigarrillos true true = false ∧
    cumpleDistribucionPautaPublicaArt95 33 33 34 100 = true ∧
    cumpleDistribucionPautaPublicaArt95 32 34 34 100 = false ∧
    cumpleTransparenciaPautaPublicaArt95 true true = true ∧
    cumpleCuotaPautaRegionalLocalArt96 999 10000 = false ∧
    cumpleCuotaPautaRegionalLocalArt96 1000 10000 = true ∧
    cumpleCuotaProduccionNacionalArt97 6000 10000 1000 10000 true = true ∧
    cumpleCuotaProduccionNacionalArt97 5999 10000 1000 10000 true = false ∧
    cumpleCuotaProduccionNacionalArt97 6000 10000 999 10000 true = false ∧
    publicidadNacionalValidaArt98 .producidaEnExteriorPorJuridicaMayoriaEcuatoriana ⟨5000⟩ 8000 10000 = false ∧
    publicidadNacionalValidaArt98 .producidaEnExteriorPorJuridicaMayoriaEcuatoriana ⟨5001⟩ 8000 10000 = true ∧
    publicidadNacionalValidaArt98 .producidaEnExteriorPorJuridicaMayoriaEcuatoriana ⟨5001⟩ 7999 10000 = false ∧
    publicidadNacionalValidaArt98 .campanaInternacionalDdhhPazSolidaridad ⟨0⟩ 0 0 = true ∧
    cumpleLimiteConcentracionProductorArt99 2500 10000 2500 10000 = true ∧
    cumpleLimiteConcentracionProductorArt99 2501 10000 2500 10000 = false ∧
    cumpleLimiteConcentracionProductorArt99 2500 10000 2501 10000 = false ∧
    esObraAudiovisualNacionalArt100 8000 10000 = true ∧
    esObraAudiovisualNacionalArt100 7999 10000 = false ∧
    esProductorNacionalIndependienteArt101 false false false true false 4 3 ⟨600⟩ = false ∧
    esProductorNacionalIndependienteArt101 false false false true false 5 3 ⟨600⟩ = true ∧
    esProductorNacionalIndependienteArt101 false false false false true 5 2 ⟨600⟩ = false ∧
    esProductorNacionalIndependienteArt101 false false false false true 5 3 ⟨600⟩ = true ∧
    esProductorNacionalIndependienteArt101 false false false false false 5 3 ⟨601⟩ = false ∧
    cumpleCuotaLargometrajesEInversionArt102 1 500000 false 200 10000 = false ∧
    cumpleCuotaLargometrajesEInversionArt102 2 500000 false 200 10000 = true ∧
    cumpleCuotaLargometrajesEInversionArt102 2 500000 false 199 10000 = false ∧
    cumpleCuotaLargometrajesEInversionArt102 2 500001 true 499 10000 = false ∧
    cumpleCuotaLargometrajesEInversionArt102 2 500001 true 500 10000 = true := by
  decide

example :
    autorizacionEspectaculoValidaArt104 true true = true ∧
    concesionEspectroValidaArt105 true true ⟨14⟩ = false ∧
    concesionEspectroValidaArt105 true true ⟨15⟩ = true ∧
    concesionEspectroValidaArt105 true true ⟨16⟩ = false ∧
    distribucionEspectroValidaArt106 ⟨3400⟩ ⟨1000⟩ ⟨5600⟩ = true ∧
    distribucionEspectroValidaArt106 ⟨3401⟩ ⟨1000⟩ ⟨5600⟩ = false ∧
    distribucionEspectroValidaArt106 ⟨3400⟩ ⟨1001⟩ ⟨5599⟩ = false ∧
    distribucionEspectroValidaArt106 ⟨3399⟩ ⟨1000⟩ ⟨5601⟩ = false ∧
    puntajeExperienciaPermitidoArt107 3000 10000 true = true ∧
    puntajeExperienciaPermitidoArt107 3001 10000 true = false ∧
    modalidadAdjudicacionValidaArt108 .publico .adjudicacionDirecta true false = true ∧
    modalidadAdjudicacionValidaArt108 .privado .procesoPublicoCompetitivo false true = true ∧
    cumpleRequisitosAdjudicacionDirectaArt109 true true true = true ∧
    cumpleRequisitosConcursoCompetitivoArt110 true true true true = true ∧
    postulanteHabilitadoConcursoArt111 true false false false false false false false 4 3 5 3 ⟨600⟩ = false ∧
    postulanteHabilitadoConcursoArt111 true false false false false false false false 5 3 5 3 ⟨600⟩ = true ∧
    postulanteHabilitadoConcursoArt111 false true false false false false false false 5 2 5 3 ⟨600⟩ = false ∧
    postulanteHabilitadoConcursoArt111 false true false false false false false false 5 3 5 3 ⟨600⟩ = true ∧
    postulanteHabilitadoConcursoArt111 false false false false false false false false 5 3 5 3 ⟨601⟩ = false ∧
    procedeTerminacionConcesionArt112 .incumplimientoProyectoComunicacional true true = true ∧
    procedeTerminacionConcesionArt112 .incumplimientoProyectoComunicacional true false = false ∧
    cumpleLimitesConcentracionFrecuenciasArt113 1 1 1 1 true false 2 3 = false ∧
    cumpleLimitesConcentracionFrecuenciasArt113 1 1 1 1 true false 3 3 = true ∧
    cumpleLimitesConcentracionFrecuenciasArt113 1 1 1 1 false true 3 2 = false ∧
    cumpleLimitesConcentracionFrecuenciasArt113 1 1 1 1 false true 3 3 = true ∧
    cumpleLimitesConcentracionFrecuenciasArt113 2 1 1 1 false false 3 3 = false ∧
    cumpleLimitesConcentracionFrecuenciasArt113 1 2 1 1 false false 3 3 = false ∧
    cumpleLimitesConcentracionFrecuenciasArt113 1 1 2 1 false false 3 3 = false ∧
    cumpleLimitesConcentracionFrecuenciasArt113 1 1 1 2 false false 3 3 = false ∧
    puntajeConPrioridadMatrizArt114 10000 true = 12000 ∧
    puntajeConPrioridadMatrizArt114 10000 false = 10000 ∧
    reservaRepetidorasPublicasValidaArt115 true true = true ∧
    tituloHabilitanteEnPeriodoArt116 ⟨15⟩ = true ∧
    tituloHabilitanteEnPeriodoArt116 ⟨16⟩ = false ∧
    multaTransferenciaIlegalArt117 10000 = 5000 ∧
    cesionAccionesConcesionariaValidaArt117 true = true ∧
    cambioDirectivaComunitariaValidoArt118 true = true ∧
    redCompartidaSinAutorizacionPermitidaArt119 ⟨4⟩ = true ∧
    redCompartidaSinAutorizacionPermitidaArt119 ⟨5⟩ = false := by
  decide

example :
    prevaleceProcedimientoLocDG1 true = true ∧
    enPlazoAdecuacionDG2 ⟨180⟩ = true ∧
    enPlazoAdecuacionDG2 ⟨181⟩ = false ∧
    enPlazoDesignacionConsejoDT1 ⟨30⟩ = true ∧
    enPlazoDesignacionConsejoDT1 ⟨31⟩ = false ∧
    contratoAnteriorRespetadoDT2 true true = true ∧
    cumpleDeclaracionConcesionarioDT3 ⟨30⟩ ⟨2⟩ = true ∧
    cumpleDeclaracionConcesionarioDT3 ⟨31⟩ ⟨2⟩ = false ∧
    cumpleDeclaracionConcesionarioDT3 ⟨30⟩ ⟨1⟩ = false ∧
    enPlazoRegistroCatastroDT4 ⟨180⟩ = true ∧
    enPlazoRegistroCatastroDT4 ⟨181⟩ = false ∧
    enPlazoProvisionFinanzasDT5 ⟨90⟩ = true ∧
    enPlazoProvisionFinanzasDT5 ⟨91⟩ = false ∧
    cuotaMinimaTransitoriaProdNacBpsDT6 1 = ⟨2000⟩ ∧
    cuotaMinimaTransitoriaProdNacBpsDT6 2 = ⟨4000⟩ ∧
    cuotaMinimaTransitoriaProdNacBpsDT6 3 = ⟨6000⟩ ∧
    cuotaMinimaTransitoriaMusicaBpsDT6 1 = ⟨2000⟩ ∧
    cuotaMinimaTransitoriaMusicaBpsDT6 2 = ⟨3500⟩ ∧
    cuotaMinimaTransitoriaMusicaBpsDT6 3 = ⟨5000⟩ ∧
    enPlazosConversionComunitariaDT7 ⟨60⟩ ⟨180⟩ = true ∧
    enPlazosConversionComunitariaDT7 ⟨61⟩ ⟨180⟩ = false ∧
    enPlazosConversionComunitariaDT7 ⟨60⟩ ⟨181⟩ = false ∧
    enPlazoConstitucionSociedadDT8 ⟨180⟩ = true ∧
    enPlazoConstitucionSociedadDT8 ⟨181⟩ = false ∧
    causalReversionAuditoriaDT10 false false false ⟨5⟩ ⟨2⟩ = false ∧
    causalReversionAuditoriaDT10 false false false ⟨6⟩ ⟨2⟩ = true ∧
    causalReversionAuditoriaDT10 false false false ⟨5⟩ ⟨3⟩ = true ∧
    aplicaProrrogaConcesionDT11 true ⟨1⟩ = true ∧
    aplicaProrrogaConcesionDT11 true ⟨2⟩ = false := by
  decide

example :
    cumplePublicidadTransitoriaDT13 ⟨1⟩ ⟨30⟩ = true ∧
    cumplePublicidadTransitoriaDT13 ⟨2⟩ ⟨30⟩ = false ∧
    cumplePublicidadTransitoriaDT13 ⟨1⟩ ⟨31⟩ = false ∧
    puntajeHerederosRenovacionDT14 true ⟨180⟩ 10000 = 12000 ∧
    puntajeHerederosRenovacionDT14 true ⟨181⟩ 10000 = 10000 ∧
    cumpleCuotaInterculturalTransitoriaDT15 ⟨1⟩ 500 10000 = true ∧
    cumpleCuotaInterculturalTransitoriaDT15 ⟨0⟩ 500 10000 = false ∧
    cumpleCuotaInterculturalTransitoriaDT15 ⟨1⟩ 499 10000 = false ∧
    enPlazoProfesionalizacionDT16 ⟨6⟩ = true ∧
    enPlazoProfesionalizacionDT16 ⟨7⟩ = false ∧
    procedeReasignacionReligiosaDT17 true true = true ∧
    enPlazoDesinversionExtranjeraDT18 ⟨2⟩ = true ∧
    enPlazoDesinversionExtranjeraDT18 ⟨3⟩ = false ∧
    enPlazosAdecuacionEstatalDT19 ⟨180⟩ ⟨120⟩ true 2007 = true ∧
    enPlazosAdecuacionEstatalDT19 ⟨181⟩ ⟨120⟩ true 2007 = false ∧
    enPlazosAdecuacionEstatalDT19 ⟨180⟩ ⟨121⟩ true 2007 = false ∧
    enPlazosAdecuacionEstatalDT19 ⟨181⟩ ⟨121⟩ true 2008 = true ∧
    procedeReclamacionReparacionIlegalDT21 true = true ∧
    eximeReparacionPorDevolucionDT22 true ⟨6⟩ = true ∧
    eximeReparacionPorDevolucionDT22 true ⟨7⟩ = false ∧
    enPlazoRepresentanteIgualdadDT23 ⟨30⟩ = true ∧
    enPlazoRepresentanteIgualdadDT23 ⟨31⟩ = false := by
  decide

example :
    enPlazoTransferenciaAccionariaDT1_2 ⟨365⟩ = true ∧
    enPlazoTransferenciaAccionariaDT1_2 ⟨366⟩ = false ∧
    enPlazoLiquidacionSupercomDT2_2 ⟨180⟩ = true ∧
    enPlazoLiquidacionSupercomDT2_2 ⟨181⟩ = false ∧
    enPlazosTransicionPersonalDT3_2 ⟨15⟩ ⟨60⟩ = true ∧
    enPlazosTransicionPersonalDT3_2 ⟨16⟩ ⟨60⟩ = false ∧
    enPlazosTransicionPersonalDT3_2 ⟨15⟩ ⟨61⟩ = false ∧
    extingueSancionPendienteDT5_2 true = true ∧
    enPlazoConstitucionCompaniaDT6_2 ⟨180⟩ = true ∧
    enPlazoConstitucionCompaniaDT6_2 ⟨181⟩ = false ∧
    enPlazoPlanDefensoriaDT7_2 ⟨180⟩ = true ∧
    enPlazoPlanDefensoriaDT7_2 ⟨181⟩ = false ∧
    enPlazosConcursoConcesionesDT8_2 ⟨30⟩ ⟨30⟩ = true ∧
    enPlazosConcursoConcesionesDT8_2 ⟨31⟩ ⟨30⟩ = false ∧
    enPlazosConcursoConcesionesDT8_2 ⟨30⟩ ⟨31⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelA.LOC.Bloque02
