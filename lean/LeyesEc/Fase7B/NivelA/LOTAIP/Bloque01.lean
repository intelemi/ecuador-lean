import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.LOTAIP.Bloque01

Formalización granular integral de las 46 unidades del Bloque01 de la
**Ley Orgánica de Transparencia y Acceso a la Información Pública (LOTAIP)**
(`ley-organica-de-transparencia-y-acceso-a-la-informacion-publica`):
- Principios, enfoques, derechos del peticionario y sujetos obligados (Arts. 2–3, 6–11)
- Órgano rector DPE y régimen de excepciones/reserva 10–15 años (Arts. 12–16)
- Transparencia activa sectorial específica: MEF, Energía, Función Judicial, Control,
  GAD, Asamblea (7d), CNE (60d), Partidos, Empresas Públicas (2 ejercicios), IESS (30d) (Arts. 20–30)
- Calidad de la información, transparencia pasiva y sanciones LOSEP/RUP/ONG (Arts. 31–44)
- Disposiciones Generales (1–3) y Disposiciones Transitorias (1–8, plazos 90d, 180d, 1 año).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.LOTAIP.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-organica-de-transparencia-y-acceso-a-la-informacion-publica"
def codigoPadre : String := "LOTAIP"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2", "art-3", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11"
  , "art-12", "art-13", "art-14", "art-15", "art-16", "art-20", "art-21", "art-22"
  , "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30"
  , "art-31", "art-32", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40"
  , "art-42", "art-43", "art-44"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava"
  ]

-- ============================================================================
-- 1. Tipos de dominio jurídico del bloque
-- ============================================================================

inductive TipoSujetoObligadoArt8 where
  | sectorPublicoCre225y313
  | personaJuridicaConCapitalEstatal
  | receptorOIntermediarioRecursosPublicos
  | delegatariaOConcesionariaServicioPublico
  | ongOEntidadPrivadaConFondosPublicos
  | entidadAsociativaGAD
  | institucionPublicaSaludOEducacion
  | partidoOMovimientoPolitico
  | personaPrivadaConInfoPublica
  deriving DecidableEq, Repr, BEq

inductive DestinoDocumentalArt10 where
  | dependenciaOrigen
  | archivoIntermedio
  | archivoHistoricoNacional
  | nuevaEntidadFusionada
  deriving DecidableEq, Repr, BEq

inductive CausalReservaArt15 where
  | defensaNacionalYMilitar
  | inteligenciaEnEstadoExcepcion
  | ubicacionMaterialBelico
  | fondosReservadosDefensa
  | reservadaDeSujetoInternacional
  | reservadaEnLeyOrganica
  deriving DecidableEq, Repr, BEq

inductive AtribucionDPEArt13 where
  | promocionYCapacitacion
  | monitoreoYVigilancia
  | patrocinioAccionConstitucional
  | gestionOficiosaYSeguimiento
  | informeVinculanteCGE
  | informeAnualAsamblea
  deriving DecidableEq, Repr, BEq

inductive SancionPrivadoArt43 where
  | sinSancion
  | suspensionRUPMientrasIncumple
  | inhabilitacionProyectosEstadoONG
  | suspensionRUPeInhabilitacionONG
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 3 LOTAIP: ley de orden público y aplicación obligatoria en todo el territorio nacional. -/
def aplicaLeyTerritorioNacionalArt3 (enTerritorioNacional : Bool) : Bool :=
  enTerritorioNacional

/-- Art. 6 LOTAIP: observancia prioritaria de enfoques DDHH, género, intergeneracional e inclusivo
    (incluyendo mecanismos digitales y no digitales). -/
def cumpleEnfoquesPrioritariosArt6
    (enfoqueDDHH enfoqueGenero enfoqueIntergeneracional mecanismosDigitalesYNoDigitales : Bool) : Bool :=
  enfoqueDDHH && enfoqueGenero && enfoqueIntergeneracional && mecanismosDigitalesYNoDigitales

/-- Art. 7 LOTAIP: derechos del peticionario: gratuidad o costo no superior a la reproducción,
    sin necesidad de justificación, sin discriminación y sin sanción al solicitante. -/
def costoReproduccionValidoArt7 (costoCobrado costoReproduccion : CentavosUSD) : Bool :=
  decide (costoCobrado.valor ≤ costoReproduccion.valor)

def garantiaPeticionarioValidaArt7
    (exigeJustificacion discriminaPorSolicitud sancionaPeticionario : Bool)
    (costoCobrado costoReproduccion : CentavosUSD) : Bool :=
  !exigeJustificacion && !discriminaPorSolicitud && !sancionaPeticionario &&
  costoReproduccionValidoArt7 costoCobrado costoReproduccion

/-- Art. 8 LOTAIP: sujetos obligados públicos incondicionales y sujetos privados/ONG condicionados
    a los recursos públicos, servicio público o información pública en su poder. -/
def esSujetoObligadoArt8 (tipo : TipoSujetoObligadoArt8) (vinculoConRecursoOInfoPublica : Bool) : Bool :=
  match tipo with
  | .sectorPublicoCre225y313 => true
  | .entidadAsociativaGAD => true
  | .institucionPublicaSaludOEducacion => true
  | .partidoOMovimientoPolitico => true
  | _ => vinculoConRecursoOInfoPublica

/-- Art. 9 LOTAIP: obligación de transparentar, proteger datos reservados/personales y atender
    pedidos fiscalizadores de la Asamblea Nacional dentro del plazo legal. -/
def deberSujetoObligadoCumplidoArt9
    (permiteAccesoPublico protegeDatosReservadosYPersonales atiendeAsambleaEnPlazo : Bool) : Bool :=
  permiteAccesoPublico && protegeDatosReservadosYPersonales && atiendeAsambleaEnPlazo

/-- Art. 10 LOTAIP: prohibición de obstaculizar o destruir archivos públicos y reglas de traslado
    documental por desaparición o fusión institucional. -/
def gestionArchivoPublicoValidaArt10 (mantieneRegistros alegaFaltaNormas destruyeOOculta : Bool) : Bool :=
  mantieneRegistros && !alegaFaltaNormas && !destruyeOOculta

def destinoDocumentalArt10
    (entidadDesaparecida valorSecundarioPermanente fusionInterinstitucional : Bool) : DestinoDocumentalArt10 :=
  if fusionInterinstitucional then .nuevaEntidadFusionada
  else if entidadDesaparecida then
    if valorSecundarioPermanente then .archivoHistoricoNacional else .archivoIntermedio
  else .dependenciaOrigen

/-- Art. 11 LOTAIP: informe anual a la DPE hasta el último día laborable de enero (mes `1`). -/
def mesEntregaInformeAnualArt11 : Nat := 1

def informeAnualDPEValidoArt11
    (mesEntrega : Nat) (hastaUltimoDiaLaborable contieneCuatroRequisitos : Bool) : Bool :=
  decide (mesEntrega == mesEntregaInformeAnualArt11) && hastaUltimoDiaLaborable && contieneCuatroRequisitos

/-- Art. 12 LOTAIP: la Defensoría del Pueblo ejerce la rectoría en transparencia y acceso. -/
def ejerceRectoriaTransparenciaArt12 (esDefensoriaDelPueblo : Bool) : Bool :=
  esDefensoriaDelPueblo

/-- Art. 13 LOTAIP: atribuciones de la DPE incluyendo acciones constitucionales, gestión oficiosa
    e informes vinculantes a la Contraloría General del Estado. -/
def atribucionDPEProcedenteArt13 (atr : AtribucionDPEArt13) (incumplimientoDetectado : Bool) : Bool :=
  match atr with
  | .promocionYCapacitacion => true
  | .monitoreoYVigilancia => true
  | .informeAnualAsamblea => true
  | .patrocinioAccionConstitucional => incumplimientoDetectado
  | .gestionOficiosaYSeguimiento => incumplimientoDetectado
  | .informeVinculanteCGE => incumplimientoDetectado

/-- Art. 14 LOTAIP: solo procede negar acceso cuando la información está declarada reservada o
    confidencial bajo los supuestos del Capítulo IV. -/
def negativaAccesoPermitidaArt14 (declaradaReservadaOConfidencial enSupuestoLegal : Bool) : Bool :=
  declaradaReservadaOConfidencial && enSupuestoLegal

/-- Art. 15 LOTAIP: causales taxativas de reserva, prohibición absoluta en violaciones de DDHH,
    condición de estado de excepción para inteligencia militar y condición literal de no peligro
    para ubicación de material bélico. -/
def causalReservaValidaArt15
    (causal : CausalReservaArt15)
    (conmocionEstadoExcepcion noEntranaPeligroCiudadania noSacrificaInteresPublico esViolacionDDHH : Bool) : Bool :=
  if esViolacionDDHH then false
  else
    match causal with
    | .defensaNacionalYMilitar => true
    | .inteligenciaEnEstadoExcepcion => conmocionEstadoExcepcion
    | .ubicacionMaterialBelico => noEntranaPeligroCiudadania
    | .fondosReservadosDefensa => true
    | .reservadaDeSujetoInternacional => noSacrificaInteresPublico
    | .reservadaEnLeyOrganica => true

/-- Art. 16 LOTAIP: plazo base de reserva de `10` años, ampliable sin superar `15` años por
    resolución motivada; prohibición de clasificación posterior a la solicitud. -/
def plazoReservaBaseAniosArt16 : Anios := ⟨10⟩
def plazoReservaAmpliadoMaxAniosArt16 : Anios := ⟨15⟩

def reservaVigenteArt16
    (aniosDesdeClasificacion : Anios)
    (ampliadaMotivadamente clasificadaPosteriorASolicitud : Bool) : Bool :=
  if clasificadaPosteriorASolicitud then false
  else if ampliadaMotivadamente then
    decide (aniosDesdeClasificacion.valor ≤ plazoReservaAmpliadoMaxAniosArt16.valor)
  else
    decide (aniosDesdeClasificacion.valor ≤ plazoReservaBaseAniosArt16.valor)

/-- Art. 20 LOTAIP: transparencia presupuestaria desglosada del Ministerio de Economía y Finanzas. -/
def publicacionPresupuestariaMEFValidaArt20
    (origenEjecucionPGE historicoYPatrimonio nivelItemPresupuestario respaldoDocumental : Bool) : Bool :=
  origenEjecucionPGE && historicoYPatrimonio && nivelItemPresupuestario && respaldoDocumental

/-- Art. 21 LOTAIP: transparencia específica en contratos o licencias extractivas no renovables. -/
def publicacionExtractivaValidaArt21
    (empresaYTipoContrato pagosYDestinoRecursos costosMargenesYConsultaPrevia : Bool) : Bool :=
  empresaYTipoContrato && pagosYDestinoRecursos && costosMargenesYConsultaPrevia

/-- Art. 22 LOTAIP: publicación de sentencias ejecutoriadas y traducción a idioma indígena en
    casos de derechos colectivos de pueblos y nacionalidades. -/
def publicacionSentenciaValidaArt22
    (textoIntegroEjecutoriada prohibidoPorLey esDerechosColectivosIndigenas traducidaIdiomaIndigena : Bool) : Bool :=
  if prohibidoPorLey then false
  else textoIntegroEjecutoriada && (!esDerechosColectivosIndigenas || traducidaIdiomaIndigena)

/-- Art. 23 LOTAIP: organismos de control publican resoluciones ejecutoriadas e informes. -/
def publicacionOrganismoControlValidaArt23 (resolucionesEjecutoriadas informesJurisdiccionales : Bool) : Bool :=
  resolucionesEjecutoriadas && informesJurisdiccionales

/-- Art. 24 LOTAIP: publicación mensual (`1` mes) de actas, planes y trámites de GADs. -/
def periodicidadPublicacionGADMesesArt24 : Meses := ⟨1⟩

def publicacionSeccionalGADValidaArt24
    (mesesDesdeUltimaPublicacion : Meses)
    (actasYProcesos planesDesarrolloYPUGS tramitesYProteccionReserva : Bool) : Bool :=
  decide (mesesDesdeUltimaPublicacion.valor ≤ periodicidadPublicacionGADMesesArt24.valor) &&
  actasYProcesos && planesDesarrolloYPUGS && tramitesYProteccionReserva

/-- Art. 26 LOTAIP: actualización semanal (`7` días) de la información legislativa de la Asamblea Nacional. -/
def periodicidadAsambleaDiasArt26 : Dias := ⟨7⟩

def publicacionAsambleaValidaArt26
    (diasDesdeActualizacion : Dias)
    (proyectosYComisiones quorumsYVotacionesAbiertas fiscalizacionCALyDeclaraciones : Bool) : Bool :=
  decide (diasDesdeActualizacion.valor ≤ periodicidadAsambleaDiasArt26.valor) &&
  proyectosYComisiones && quorumsYVotacionesAbiertas && fiscalizacionCALyDeclaraciones

/-- Art. 27 LOTAIP: término de `60` días del CNE para publicar gastos electorales, actas y resultados;
    y publicación de sentencias ejecutoriadas del TCE. -/
def plazoPublicacionGastoElectoralCNEDiasArt27 : Dias := ⟨60⟩

def publicacionElectoralValidaArt27
    (diasDesdeRecepcionInforme : Dias)
    (montosActasPlanesYResultados sentenciaTCEPublicada : Bool) : Bool :=
  decide (diasDesdeRecepcionInforme.valor ≤ plazoPublicacionGastoElectoralCNEDiasArt27.valor) &&
  montosActasPlanesYResultados && sentenciaTCEPublicada

/-- Art. 28 LOTAIP: partidos y organizaciones políticas con fondos públicos publican informe anual. -/
def publicacionPartidosPoliticosValidaArt28
    (recibeRecursosEstado publicaInformeElectronicoAnual : Bool) : Bool :=
  !recibeRecursosEstado || publicaInformeElectronicoAnual

/-- Art. 29 LOTAIP: empresas públicas publican financiera anterior, ejecución mensual, rendición de
    cuentas, comparativo de `2` últimos ejercicios fiscales, reglamentos, actas y trámites. -/
def ejerciciosComparativosEPAniosArt29 : Anios := ⟨2⟩

def publicacionEmpresaPublicaValidaArt29
    (ejerciciosComparados : Anios)
    (financieraYMensual rendicionReglamentosActas tramitesYConsumo : Bool) : Bool :=
  decide (ejerciciosComparados.valor ≥ ejerciciosComparativosEPAniosArt29.valor) &&
  financieraYMensual && rendicionReglamentosActas && tramitesYConsumo

/-- Art. 30 LOTAIP: el IESS publica anualmente dentro de los primeros `30` días del ejercicio
    fiscal estados financieros, balances, cálculos actuariales y evolución patrimonial. -/
def plazoPublicacionIESSDiasArt30 : Dias := ⟨30⟩

def publicacionIESSValidaArt30
    (diasDelEjercicioFiscal : Dias)
    (estadosBalancesYActuariales evolucionPatrimonialSeguros : Bool) : Bool :=
  decide (diasDelEjercicioFiscal.valor ≥ 1 && diasDelEjercicioFiscal.valor ≤ plazoPublicacionIESSDiasArt30.valor) &&
  estadosBalancesYActuariales && evolucionPatrimonialSeguros

/-- Art. 31 LOTAIP: calidad de entrega (datos abiertos, sin interés directo, formato, completitud
    y no exclusión por publicación web). -/
def calidadEntregaValidaArt31
    (formatoDatosAbiertos sinExigirInteresDirecto entregaCompletaORazonada atiendeAunqueEsteEnWeb : Bool) : Bool :=
  formatoDatosAbiertos && sinExigirInteresDirecto && entregaCompletaORazonada && atiendeAunqueEsteEnWeb

/-- Art. 32 LOTAIP: los 4 requisitos formales de toda solicitud de información. -/
def solicitudCompletaArt32
    (identificacionSolicitante contactoNotificacion descripcionPrecisa especificaFormato : Bool) : Bool :=
  identificacionSolicitante && contactoNotificacion && descripcionPrecisa && especificaFormato

/-- Art. 35 LOTAIP: no hay deber de crear información inexistente ni análisis no debidos, pero sí
    de recopilar/compilar datos dispersos institucionalmente. -/
def deberEntregaSobrePedidoArt35
    (informacionExiste esCompilacionDatosDispersos esAnalisisObligatorioPorObjetivo : Bool) : Bool :=
  informacionExiste || esCompilacionDatosDispersos || esAnalisisObligatorioPorObjetivo

/-- Art. 36 LOTAIP: la denegación o falta de contestación habilita gestión oficiosa y acción
    constitucional LOGJCC. -/
def habilitaGarantiasAnteFaltaRespuestaArt36 (denegada faltaContestacion : Bool) : Bool :=
  denegada || faltaContestacion

/-- Art. 37 LOTAIP: en documentos mixtos debe entregarse versión pública preservando únicamente
    la parte reservada. -/
def versionPublicaValidaArt37
    (entregaPartePublica mantieneReservaUnicamenteSobreParteReservada : Bool) : Bool :=
  entregaPartePublica && mantieneReservaUnicamenteSobreParteReservada

/-- Art. 38 LOTAIP: es insuficiente responder únicamente con la URL; debe entregarse la información
    y anexarse el enlace complementario. -/
def respuestaConPortalValidaArt38
    (entregaInformacion anexaEnlaceComplementario soloRemiteURL : Bool) : Bool :=
  !soloRemiteURL && entregaInformacion && anexaEnlaceComplementario

/-- Art. 39 LOTAIP: responsabilidad por difusión indebida, ocultamiento, alteración, denegación,
    pérdida o falta de actualización web. -/
def generaResponsabilidadLegalArt39
    (ocultaAlteraOPierde deniegaIndebidamente incumplePublicacionWeb : Bool) : Bool :=
  ocultaAlteraOPierde || deniegaIndebidamente || incumplePublicacionWeb

/-- Art. 40 LOTAIP: plazo de `10` días de la institución para corregir ambigüedades o calidad;
    transcurrido sin corrección procede intervención del Defensor del Pueblo. -/
def plazoCorreccionCalidadDiasArt40 : Dias := ⟨10⟩

def habilitaIntervencionDPECorreccionArt40
    (diasDesdeReclamoCalidad : Dias) (corregidoPorInstitucion : Bool) : Bool :=
  !corregidoPorInstitucion && decide (diasDesdeReclamoCalidad.valor > plazoCorreccionCalidadDiasArt40.valor)

/-- Art. 42 LOTAIP: sanciones administrativas LOSEP con debido proceso por incumplimiento de
    transparencia activa o pasiva. -/
def sancionLOSEPProcedenteArt42
    (incumpleTransparencia sujetoRegimenLOSEP debidoProcesoObservado : Bool) : Bool :=
  incumpleTransparencia && sujetoRegimenLOSEP && debidoProcesoObservado

/-- Art. 43 LOTAIP: suspensión del RUP para sujetos no LOSEP e inhabilitación en proyectos con el
    Estado para ONG/corporaciones/fundaciones mientras dure el incumplimiento. -/
def determinarSancionNoLOSEPArt43
    (sujetoNoLOSEP esONGConConvenioPublico incumplimientoVigente debidoProcesoCumplido : Bool) : SancionPrivadoArt43 :=
  if !(incumplimientoVigente && debidoProcesoCumplido) then .sinSancion
  else if sujetoNoLOSEP && esONGConConvenioPublico then .suspensionRUPeInhabilitacionONG
  else if sujetoNoLOSEP then .suspensionRUPMientrasIncumple
  else if esONGConConvenioPublico then .inhabilitacionProyectosEstadoONG
  else .sinSancion

/-- Disposición General Primera LOTAIP: jerarquía procedimental frente a normas secundarias. -/
def normaSecundariaCompatibleDG1 (contradiceProcedimientoLOTAIP mejoraArchivo : Bool) : Bool :=
  !contradiceProcedimientoLOTAIP && mejoraArchivo

/-- Disposición General Segunda LOTAIP: `90` días para medios públicos incluir espacios de promoción. -/
def plazoMediosPublicosDiasDG2 : Dias := ⟨90⟩

def medioPublicoCumplePlazoDG2 (diasDesdeRO : Dias) (incluyeEspaciosPromocion : Bool) : Bool :=
  decide (diasDesdeRO.valor ≤ plazoMediosPublicosDiasDG2.valor) && incluyeEspaciosPromocion

/-- Disposición Transitoria Primera LOTAIP: `90` días para expedición del Reglamento. -/
def plazoReglamentoDiasDT1 : Dias := ⟨90⟩

def reglamentoEnPlazoDT1 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ plazoReglamentoDiasDT1.valor)

/-- Disposición Transitoria Segunda LOTAIP: `180` días para adaptación de sujetos obligados. -/
def plazoAdaptacionSujetosDiasDT2 : Dias := ⟨180⟩

def adaptacionSujetoEnPlazoDT2 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ plazoAdaptacionSujetosDiasDT2.valor)

/-- Disposición Transitoria Tercera LOTAIP: `180` días para medidas administrativas, técnicas y
    presupuestarias de la Defensoría del Pueblo. -/
def plazoMedidasDPEDiasDT3 : Dias := ⟨180⟩

def medidasDPEEnPlazoDT3 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ plazoMedidasDPEDiasDT3.valor)

/-- Disposición Transitoria Cuarta LOTAIP: `180` días para reforma de la Ley del Sistema Nacional
    de Archivos. -/
def plazoReformaLeyArchivosDiasDT4 : Dias := ⟨180⟩

def reformaArchivosEnPlazoDT4 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ plazoReformaLeyArchivosDiasDT4.valor)

/-- Disposición Transitoria Quinta LOTAIP: `1` año para revisar reservas preexistentes; vencido el
    año sin procedimiento de reclasificación, operará desclasificación automática e inmediata. -/
def plazoRevisionReservasAniosDT5 : Anios := ⟨1⟩

def operaDesclasificacionAutomaticaDT5
    (aniosDesdeVigencia : Anios) (procedimientoReclasificacionCumplido : Bool) : Bool :=
  !procedimientoReclasificacionCumplido &&
  decide (aniosDesdeVigencia.valor ≥ plazoRevisionReservasAniosDT5.valor)

/-- Disposición Transitoria Sexta LOTAIP: `90` días para crear guías ciudadanas accesibles. -/
def plazoGuiasCiudadanasDiasDT6 : Dias := ⟨90⟩

def guiasCiudadanasEnPlazoDT6 (diasDesdeVigencia : Dias) (formatosAccesiblesDiscapacidad : Bool) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoGuiasCiudadanasDiasDT6.valor) && formatosAccesiblesDiscapacidad

/-- Disposición Transitoria Séptima LOTAIP: `90` días desde RO para capacitación a servidores. -/
def plazoCapacitacionServidoresDiasDT7 : Dias := ⟨90⟩

def capacitacionServidoresEnPlazoDT7 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ plazoCapacitacionServidoresDiasDT7.valor)

/-- Disposición Transitoria Octava LOTAIP: `90` días desde inicio del año lectivo para programas
    educativos de promoción y transparencia colaborativa. -/
def plazoPromocionEducativaDiasDT8 : Dias := ⟨90⟩

def promocionEducativaEnPlazoDT8 (diasDesdeInicioLectivo : Dias) : Bool :=
  decide (diasDesdeInicioLectivo.valor ≤ plazoPromocionEducativaDiasDT8.valor)

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque01 (46/46 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2", categoria := .no_operativa, resumen := "Finalidad programática de la Ley.", funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .regla_determinista, resumen := "Orden público y aplicación territorial obligatoria nacional.", funcionesAsociadas := ["aplicaLeyTerritorioNacionalArt3"] }
  , { unidadId := "art-6", categoria := .regla_determinista, resumen := "Enfoques prioritarios (DDHH, género, intergeneracional e inclusivo).", funcionesAsociadas := ["cumpleEnfoquesPrioritariosArt6"] }
  , { unidadId := "art-7", categoria := .regla_determinista, resumen := "Derechos del solicitante, gratuidad o costo máximo de reproducción y prohibición de sanción.", funcionesAsociadas := ["costoReproduccionValidoArt7", "garantiaPeticionarioValidaArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "Nómina de organismos, entidades públicas y privados/ONG obligados.", funcionesAsociadas := ["esSujetoObligadoArt8"] }
  , { unidadId := "art-9", categoria := .regla_determinista, resumen := "Deberes generales de los sujetos obligados y atención fiscalizadora a Asamblea.", funcionesAsociadas := ["deberSujetoObligadoCumplidoArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "Custodia archivística, prohibición de destrucción y traslado documental.", funcionesAsociadas := ["gestionArchivoPublicoValidaArt10", "destinoDocumentalArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Informe anual a la DPE hasta el último día laborable de enero.", funcionesAsociadas := ["mesEntregaInformeAnualArt11", "informeAnualDPEValidoArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Rectoría institucional de la Defensoría del Pueblo.", funcionesAsociadas := ["ejerceRectoriaTransparenciaArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Atribuciones de vigilancia, patrocinio, gestión oficiosa e informes vinculantes CGE de la DPE.", funcionesAsociadas := ["atribucionDPEProcedenteArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Excepcionalidad taxativa para negar acceso a la información.", funcionesAsociadas := ["negativaAccesoPermitidaArt14"] }
  , { unidadId := "art-15", categoria := .regla_mixta, resumen := "Causales taxativas de reserva, prohibición DDHH y ponderación de interés público.", funcionesAsociadas := ["causalReservaValidaArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista, resumen := "Plazo de reserva de 10 años ampliable hasta 15 años y prohibición de reserva posterior.", funcionesAsociadas := ["plazoReservaBaseAniosArt16", "plazoReservaAmpliadoMaxAniosArt16", "reservaVigenteArt16"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Transparencia presupuestaria desglosada del Ministerio de Economía y Finanzas.", funcionesAsociadas := ["publicacionPresupuestariaMEFValidaArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Transparencia en contratos y licencias de recursos naturales no renovables.", funcionesAsociadas := ["publicacionExtractivaValidaArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Publicación de sentencias ejecutoriadas y traducción a idioma indígena.", funcionesAsociadas := ["publicacionSentenciaValidaArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Publicación de resoluciones ejecutoriadas e informes de organismos de control.", funcionesAsociadas := ["publicacionOrganismoControlValidaArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Publicación mensual obligatoria de organismos seccionales (GAD).", funcionesAsociadas := ["periodicidadPublicacionGADMesesArt24", "publicacionSeccionalGADValidaArt24"] }
  , { unidadId := "art-25", categoria := .estandar_abierto { unidadId := "art-25", conceptoIndeterminado := "Indicadores e información relevante de fácil acceso y comprensión", motivoAbstencion := "No fija listado taxativo ni umbral cuantitativo de relevancia o comprensibilidad para el Banco Central.", autoridadInterprete := "Defensoría del Pueblo del Ecuador (DPE) y Banco Central del Ecuador" }, resumen := "Estándar abierto de publicación comprensible del BCE.", funcionesAsociadas := [] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Publicación y actualización semanal (7 días) de la Asamblea Nacional.", funcionesAsociadas := ["periodicidadAsambleaDiasArt26", "publicacionAsambleaValidaArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Publicación de gasto electoral del CNE en 60 días y sentencias del TCE.", funcionesAsociadas := ["plazoPublicacionGastoElectoralCNEDiasArt27", "publicacionElectoralValidaArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Informe electrónico anual de partidos y organizaciones políticas con recursos públicos.", funcionesAsociadas := ["publicacionPartidosPoliticosValidaArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "Transparencia activa de empresas públicas y comparativo de 2 ejercicios fiscales.", funcionesAsociadas := ["ejerciciosComparativosEPAniosArt29", "publicacionEmpresaPublicaValidaArt29"] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Publicación del IESS dentro de los primeros 30 días del ejercicio fiscal.", funcionesAsociadas := ["plazoPublicacionIESSDiasArt30", "publicacionIESSValidaArt30"] }
  , { unidadId := "art-31", categoria := .regla_mixta, resumen := "Características de calidad, datos abiertos, ausencia de interés directo y formato.", funcionesAsociadas := ["calidadEntregaValidaArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Requisitos formales de presentación de la solicitud de información.", funcionesAsociadas := ["solicitudCompletaArt32"] }
  , { unidadId := "art-35", categoria := .regla_derrotable, resumen := "Inexistencia de deber de producir información, salvo compilación de datos dispersos.", funcionesAsociadas := ["deberEntregaSobrePedidoArt35"] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "Habilitación de gestión oficiosa y acción constitucional ante denegación o silencio.", funcionesAsociadas := ["habilitaGarantiasAnteFaltaRespuestaArt36"] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Obligación de versión pública cuando coexisten datos públicos y reservados.", funcionesAsociadas := ["versionPublicaValidaArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Insuficiencia de respuesta limitada a URL; entrega directa más enlace.", funcionesAsociadas := ["respuestaConPortalValidaArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Responsabilidad administrativa, civil o penal por ocultamiento, pérdida o no publicación.", funcionesAsociadas := ["generaResponsabilidadLegalArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Plazo de 10 días para corrección institucional de calidad previo a intervención DPE.", funcionesAsociadas := ["plazoCorreccionCalidadDiasArt40", "habilitaIntervencionDPECorreccionArt40"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Régimen sancionatorio administrativo LOSEP por incumplimiento de transparencia.", funcionesAsociadas := ["sancionLOSEPProcedenteArt42"] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Suspensión de RUP e inhabilitación de ONG por incumplimiento de transparencia.", funcionesAsociadas := ["determinarSancionNoLOSEPArt43"] }
  , { unidadId := "art-44", categoria := .no_operativa, resumen := "Reconocimiento general de vigilancia social y veeduría ciudadana.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Prohibición de contradicción reglamentaria procedimental y mejora archivística.", funcionesAsociadas := ["normaSecundariaCompatibleDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista, resumen := "Plazo de 90 días para espacios de promoción en medios públicos.", funcionesAsociadas := ["plazoMediosPublicosDiasDG2", "medioPublicoCumplePlazoDG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .no_operativa, resumen := "Mandato programático de asignación presupuestaria en el PGE.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Plazo de 90 días para emitir el Reglamento de la Ley.", funcionesAsociadas := ["plazoReglamentoDiasDT1", "reglamentoEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Plazo de 180 días para adaptación de los sujetos obligados.", funcionesAsociadas := ["plazoAdaptacionSujetosDiasDT2", "adaptacionSujetoEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Plazo de 180 días para adecuación de la Defensoría del Pueblo.", funcionesAsociadas := ["plazoMedidasDPEDiasDT3", "medidasDPEEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Plazo de 180 días para reforma de la Ley del Sistema Nacional de Archivos.", funcionesAsociadas := ["plazoReformaLeyArchivosDiasDT4", "reformaArchivosEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "Plazo de 1 año para revisar reservas previas o desclasificación automática.", funcionesAsociadas := ["plazoRevisionReservasAniosDT5", "operaDesclasificacionAutomaticaDT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "Plazo de 90 días para crear guías ciudadanas accesibles.", funcionesAsociadas := ["plazoGuiasCiudadanasDiasDT6", "guiasCiudadanasEnPlazoDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista, resumen := "Plazo de 90 días para programas de difusión y capacitación a servidores.", funcionesAsociadas := ["plazoCapacitacionServidoresDiasDT7", "capacitacionServidoresEnPlazoDT7"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "Plazo de 90 días desde inicio del año lectivo en establecimientos educativos.", funcionesAsociadas := ["plazoPromocionEducativaDiasDT8", "promocionEducativaEnPlazoDT8"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_lotaip_b1_ddhh_jamas_reservable_art15 :
    ∀ (c : CausalReservaArt15) (e p i : Bool),
      causalReservaValidaArt15 c e p i true = false := by
  intro c e p i
  rfl

theorem thm_lotaip_b1_reserva_posterior_prohibida_art16 :
    ∀ (a : Anios) (amp : Bool),
      reservaVigenteArt16 a amp true = false := by
  intro a amp
  rfl

theorem thm_lotaip_b1_reserva_maximo_15_anios_art16 :
    ∀ (a : Anios) (amp post : Bool),
      reservaVigenteArt16 a amp post = true → a.valor ≤ 15 := by
  intro a amp post h
  unfold reservaVigenteArt16 plazoReservaBaseAniosArt16 plazoReservaAmpliadoMaxAniosArt16 at h
  cases post
  · cases amp
    · simp only [Bool.false_eq_true, ↓reduceIte, decide_eq_true_eq] at h
      omega
    · simp only [Bool.false_eq_true, ↓reduceIte, decide_eq_true_eq] at h
      exact h
  · simp at h

theorem thm_lotaip_b1_solo_url_insuficiente_art38 :
    ∀ (ent anx : Bool),
      respuestaConPortalValidaArt38 ent anx true = false := by
  intro ent anx
  rfl

theorem thm_lotaip_b1_sin_justificacion_peticionario_art7 :
    ∀ (d s : Bool) (c r : CentavosUSD),
      garantiaPeticionarioValidaArt7 true d s c r = false := by
  intro d s c r
  rfl

theorem thm_lotaip_b1_compilacion_dispersa_obligatoria_art35 :
    ∀ (ex an : Bool),
      deberEntregaSobrePedidoArt35 ex true an = true := by
  intro ex an
  cases ex <;> rfl

theorem thm_lotaip_b1_sin_incumplimiento_o_debido_proceso_sin_sancion_art43 :
    ∀ (priv ong inc dp : Bool),
      (inc = false ∨ dp = false) →
      determinarSancionNoLOSEPArt43 priv ong inc dp = .sinSancion := by
  intro priv ong inc dp h
  rcases h with rfl | rfl <;> simp [determinarSancionNoLOSEPArt43]

theorem thm_lotaip_b1_desclasificacion_automatica_dt5 :
    ∀ (a : Anios),
      a.valor ≥ 1 → operaDesclasificacionAutomaticaDT5 a false = true := by
  intro a ha
  unfold operaDesclasificacionAutomaticaDT5 plazoRevisionReservasAniosDT5
  simp [ha]

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    aplicaLeyTerritorioNacionalArt3 true = true ∧
    aplicaLeyTerritorioNacionalArt3 false = false ∧
    cumpleEnfoquesPrioritariosArt6 true true true true = true ∧
    cumpleEnfoquesPrioritariosArt6 true true true false = false ∧
    costoReproduccionValidoArt7 ⟨100⟩ ⟨100⟩ = true ∧
    costoReproduccionValidoArt7 ⟨101⟩ ⟨100⟩ = false ∧
    garantiaPeticionarioValidaArt7 false false false ⟨50⟩ ⟨100⟩ = true ∧
    esSujetoObligadoArt8 .sectorPublicoCre225y313 false = true ∧
    esSujetoObligadoArt8 .ongOEntidadPrivadaConFondosPublicos false = false ∧
    esSujetoObligadoArt8 .ongOEntidadPrivadaConFondosPublicos true = true ∧
    deberSujetoObligadoCumplidoArt9 true true true = true ∧
    deberSujetoObligadoCumplidoArt9 true true false = false ∧
    gestionArchivoPublicoValidaArt10 true false false = true ∧
    gestionArchivoPublicoValidaArt10 true true false = false ∧
    destinoDocumentalArt10 true false false = .archivoIntermedio ∧
    destinoDocumentalArt10 true true false = .archivoHistoricoNacional ∧
    destinoDocumentalArt10 true false true = .nuevaEntidadFusionada ∧
    informeAnualDPEValidoArt11 1 true true = true ∧
    informeAnualDPEValidoArt11 2 true true = false ∧
    ejerceRectoriaTransparenciaArt12 true = true ∧
    ejerceRectoriaTransparenciaArt12 false = false ∧
    atribucionDPEProcedenteArt13 .informeVinculanteCGE true = true ∧
    atribucionDPEProcedenteArt13 .informeVinculanteCGE false = false ∧
    negativaAccesoPermitidaArt14 true true = true ∧
    negativaAccesoPermitidaArt14 true false = false ∧
    causalReservaValidaArt15 .inteligenciaEnEstadoExcepcion true true true false = true ∧
    causalReservaValidaArt15 .inteligenciaEnEstadoExcepcion false true true false = false ∧
    causalReservaValidaArt15 .ubicacionMaterialBelico false false true false = false ∧
    reservaVigenteArt16 ⟨9⟩ false false = true ∧
    reservaVigenteArt16 ⟨10⟩ false false = true ∧
    reservaVigenteArt16 ⟨11⟩ false false = false ∧
    reservaVigenteArt16 ⟨14⟩ true false = true ∧
    reservaVigenteArt16 ⟨15⟩ true false = true ∧
    reservaVigenteArt16 ⟨16⟩ true false = false := by
  decide

example :
    publicacionPresupuestariaMEFValidaArt20 true true true true = true ∧
    publicacionPresupuestariaMEFValidaArt20 true true true false = false ∧
    publicacionExtractivaValidaArt21 true true true = true ∧
    publicacionExtractivaValidaArt21 true false true = false ∧
    publicacionSentenciaValidaArt22 true false true true = true ∧
    publicacionSentenciaValidaArt22 true false true false = false ∧
    publicacionSentenciaValidaArt22 true true false true = false ∧
    publicacionOrganismoControlValidaArt23 true true = true ∧
    publicacionOrganismoControlValidaArt23 true false = false ∧
    publicacionSeccionalGADValidaArt24 ⟨1⟩ true true true = true ∧
    publicacionSeccionalGADValidaArt24 ⟨2⟩ true true true = false ∧
    publicacionAsambleaValidaArt26 ⟨6⟩ true true true = true ∧
    publicacionAsambleaValidaArt26 ⟨7⟩ true true true = true ∧
    publicacionAsambleaValidaArt26 ⟨8⟩ true true true = false ∧
    publicacionElectoralValidaArt27 ⟨59⟩ true true = true ∧
    publicacionElectoralValidaArt27 ⟨60⟩ true true = true ∧
    publicacionElectoralValidaArt27 ⟨61⟩ true true = false ∧
    publicacionPartidosPoliticosValidaArt28 true true = true ∧
    publicacionPartidosPoliticosValidaArt28 true false = false ∧
    publicacionEmpresaPublicaValidaArt29 ⟨1⟩ true true true = false ∧
    publicacionEmpresaPublicaValidaArt29 ⟨2⟩ true true true = true ∧
    publicacionEmpresaPublicaValidaArt29 ⟨3⟩ true true true = true ∧
    publicacionIESSValidaArt30 ⟨0⟩ true true = false ∧
    publicacionIESSValidaArt30 ⟨1⟩ true true = true ∧
    publicacionIESSValidaArt30 ⟨2⟩ true true = true ∧
    publicacionIESSValidaArt30 ⟨29⟩ true true = true ∧
    publicacionIESSValidaArt30 ⟨30⟩ true true = true ∧
    publicacionIESSValidaArt30 ⟨31⟩ true true = false := by
  decide

example :
    calidadEntregaValidaArt31 true true true true = true ∧
    calidadEntregaValidaArt31 true false true true = false ∧
    solicitudCompletaArt32 true true true true = true ∧
    solicitudCompletaArt32 true true false true = false ∧
    deberEntregaSobrePedidoArt35 false false false = false ∧
    deberEntregaSobrePedidoArt35 false true false = true ∧
    habilitaGarantiasAnteFaltaRespuestaArt36 false true = true ∧
    habilitaGarantiasAnteFaltaRespuestaArt36 false false = false ∧
    versionPublicaValidaArt37 true true = true ∧
    versionPublicaValidaArt37 true false = false ∧
    respuestaConPortalValidaArt38 true true false = true ∧
    generaResponsabilidadLegalArt39 false false true = true ∧
    generaResponsabilidadLegalArt39 false false false = false ∧
    habilitaIntervencionDPECorreccionArt40 ⟨9⟩ false = false ∧
    habilitaIntervencionDPECorreccionArt40 ⟨10⟩ false = false ∧
    habilitaIntervencionDPECorreccionArt40 ⟨11⟩ false = true ∧
    sancionLOSEPProcedenteArt42 true true true = true ∧
    sancionLOSEPProcedenteArt42 true false true = false ∧
    determinarSancionNoLOSEPArt43 true true true true = .suspensionRUPeInhabilitacionONG ∧
    determinarSancionNoLOSEPArt43 true false true true = .suspensionRUPMientrasIncumple ∧
    normaSecundariaCompatibleDG1 false true = true ∧
    normaSecundariaCompatibleDG1 true true = false ∧
    medioPublicoCumplePlazoDG2 ⟨89⟩ true = true ∧
    medioPublicoCumplePlazoDG2 ⟨90⟩ true = true ∧
    medioPublicoCumplePlazoDG2 ⟨91⟩ true = false ∧
    reglamentoEnPlazoDT1 ⟨89⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨90⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨91⟩ = false ∧
    adaptacionSujetoEnPlazoDT2 ⟨179⟩ = true ∧
    adaptacionSujetoEnPlazoDT2 ⟨180⟩ = true ∧
    adaptacionSujetoEnPlazoDT2 ⟨181⟩ = false ∧
    medidasDPEEnPlazoDT3 ⟨179⟩ = true ∧
    medidasDPEEnPlazoDT3 ⟨180⟩ = true ∧
    medidasDPEEnPlazoDT3 ⟨181⟩ = false ∧
    reformaArchivosEnPlazoDT4 ⟨179⟩ = true ∧
    reformaArchivosEnPlazoDT4 ⟨180⟩ = true ∧
    reformaArchivosEnPlazoDT4 ⟨181⟩ = false ∧
    operaDesclasificacionAutomaticaDT5 ⟨0⟩ false = false ∧
    operaDesclasificacionAutomaticaDT5 ⟨1⟩ false = true ∧
    operaDesclasificacionAutomaticaDT5 ⟨2⟩ false = true ∧
    guiasCiudadanasEnPlazoDT6 ⟨89⟩ true = true ∧
    guiasCiudadanasEnPlazoDT6 ⟨90⟩ true = true ∧
    guiasCiudadanasEnPlazoDT6 ⟨91⟩ true = false ∧
    capacitacionServidoresEnPlazoDT7 ⟨89⟩ = true ∧
    capacitacionServidoresEnPlazoDT7 ⟨90⟩ = true ∧
    capacitacionServidoresEnPlazoDT7 ⟨91⟩ = false ∧
    promocionEducativaEnPlazoDT8 ⟨89⟩ = true ∧
    promocionEducativaEnPlazoDT8 ⟨90⟩ = true ∧
    promocionEducativaEnPlazoDT8 ⟨91⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelA.LOTAIP.Bloque01
