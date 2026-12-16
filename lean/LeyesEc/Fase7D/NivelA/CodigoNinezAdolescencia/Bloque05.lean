import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoNinezAdolescencia.Bloque05

Formalización granular integral de las 78 unidades del Bloque05 del
**Código de la Niñez y Adolescencia** (`codigo-de-la-ninez-y-adolescencia`,
Arts. 375–426, Disposiciones Transitorias, Disposición Final y Disposiciones
de la Ley s/n R.O. 643-S de 28-VII-2009):
- Libro Quinto — Medidas socioeducativas no privativas y privativas de libertad,
  regímenes cerrado, semiabierto (`60 %`) y abierto (`80 %`), escalas en
  contravenciones (`1–3` m / `100` h) y delitos (`≤ 5`, `5–10`, `> 10` años;
  evaluación `6` m antes y seguimiento hasta `24` m), incumplimiento y salidas
  emergentes (Arts. 375–390)
- Centros de adolescentes infractores y Unidades zonales: subsecciones etarias
  (`< 15`, `15–18`, `18–24`, `> 24`), reportes trimestrales (`3` m), visitas e
  íntima (`> 18` años), régimen disciplinario (`24` h tras notificación), fugas,
  supletoriedad COIP, prevención de reclutamiento y derogatoria (Arts. 391–426)
- Disposiciones Transitorias (`30`/`60`/`90` d, `18` m, `1` año), Disposición Final
  (`180` d) y Disposiciones Reformatorias 2009 (`30`/`60`/`90`/`120`/`180`/`360` d).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoNinezAdolescencia.Bloque05

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-de-la-ninez-y-adolescencia"
def codigoPadre : String := "CodigoNinezAdolescencia"
def bloqueId : String := "Bloque05"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-375", "art-376", "art-377", "art-378", "art-379", "art-380", "art-381", "art-382"
  , "art-383", "art-384", "art-385", "art-386", "art-387", "art-388", "art-389", "art-390"
  , "art-391", "art-392", "art-393", "art-394", "art-395", "art-396", "art-397", "art-398"
  , "art-399", "art-400", "art-401", "art-402", "art-403", "art-404", "art-405", "art-406"
  , "art-407", "art-408", "art-409", "art-410", "art-411", "art-412", "art-413", "art-414"
  , "art-415", "art-416", "art-417", "art-418", "art-419", "art-420", "art-421", "art-422"
  , "art-423", "art-424", "art-425", "art-426"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena", "disposicion-transitoria-decima"
  , "disposicion-transitoria-decimo-primera", "disposicion-transitoria-decimo-segunda"
  , "disposicion-transitoria-decimo-tercera", "disposicion-transitoria-decimo-cuarta"
  , "disposicion-transitoria-decimo-quinta", "disposicion-final-unica"
  , "disposicion-general-primera", "disposicion-general-segunda"
  , "disposicion-transitoria-primera-2", "disposicion-transitoria-segunda-2"
  , "disposicion-transitoria-tercera-2", "disposicion-transitoria-cuarta-2"
  , "disposicion-transitoria-quinta-2", "disposicion-transitoria-sexta-2"
  , "disposicion-transitoria-septima-2", "disposicion-transitoria-octava-2"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive MedidaNoPrivativaArt378 where
  | amonestacion
  | imposicionReglasConducta
  | orientacionApoyoPsicoSocioFamiliar
  | servicioComunidad
  | libertadAsistida
  deriving DecidableEq, Repr, BEq

inductive MedidaPrivativaArt379 where
  | internamientoDomiciliario
  | internamientoFinSemana
  | internamientoRegimenSemiabierto
  | internamientoInstitucional
  deriving DecidableEq, Repr, BEq

inductive RegimenEjecucionArt380 where
  | cerrado
  | semiabierto
  | abierto
  deriving DecidableEq, Repr, BEq

inductive MedidaSocioeducativaGeneralArt385 where
  | reglasConducta
  | orientacionApoyoFamiliar
  | serviciosComunidad
  | libertadAsistida
  | internamientoDomiciliario
  | internamientoFinSemana
  | internamientoSemiabierto
  | internamientoInstitucional
  deriving DecidableEq, Repr, BEq

inductive ResultadoIncumplimientoArt387 where
  | libertadAsistidaODomiciliarioRestante
  | medidaInmediatamenteSuperiorRestante
  | procesoEvasionYCumplimientoSaldo
  deriving DecidableEq, Repr, BEq

inductive EjeAtencionIntegralArt390 where
  | autoestimaYAutonomia
  | educacion
  | saludIntegral
  | ocupacionalLaboral
  | vinculosFamiliaresOAfectivos
  deriving DecidableEq, Repr, BEq

inductive SubseccionEtariaCentroArt393 where
  | menorDe15
  | entre15Y18
  | mayor18Hasta24
  | mayorDe24
  deriving DecidableEq, Repr, BEq

inductive CausalTrasladoArt398 where
  | cercaniaFamiliar
  | enfermedadPeligroMuerte
  | tratamientoTrastornoMental
  | seguridadAdolescenteOCentro
  | condicionesHacinamiento
  deriving DecidableEq, Repr, BEq

inductive CriterioSeguridadCentroArt399 where
  | disciplinaFormativa
  | sitioArmonicoSinCoercion
  | educacionObligatoria
  | saludIntegralPermanente
  | regimenVisitas
  deriving DecidableEq, Repr, BEq

inductive CategoriaProgramaCentroArt401 where
  | educacionBasicaSuperior
  | reduccionViolenciaYAgresionSexual
  | culturaFisicaYDeportes
  | culturalYArtistico
  | saludFisicaSexualMental
  | actividadesLaboralesProductivas
  | manualidadesYArtesPlasticas
  | fortalecimientoVinculosFamiliares
  | participacionYDerechosHumanos
  | fomentoDesarrolloAgropecuario
  | proyectosMinisterioJusticia
  | otrosReglamento
  deriving DecidableEq, Repr, BEq

inductive ObligacionAdolescenteCentroArt415 where
  | cumplirNormasConstitucionYLey
  | respetarDignidadEIntegridad
  | cuidarBienesYMateriales
  | abstenerseDanosMateriales
  | conservarAseoCentro
  | cumplirInstruccionesLegitimas
  deriving DecidableEq, Repr, BEq

inductive GravedadFaltaCentroArt416 where
  | leve
  | grave
  deriving DecidableEq, Repr, BEq

inductive FaltaLeveCentroArt417 where
  | riesgoSeguridadPropiaOTerceros
  | desobedienciaAfectacionMinima
  | inobservanciaOrdenActividades
  | desobedienciaHorarios
  | interferirConteo
  | transitoAreaSeguridadSinAutorizacion
  | descuidoAseo
  | arrojarBasuraFueraSitio
  deriving DecidableEq, Repr, BEq

inductive FaltaGraveCentroArt418 where
  | agresionVerbalOFisica
  | destruirInstalacionesOBienes
  | allanarOficinasAdministrativas
  | violentarCorrespondencia
  | desobedecerNormasSeguridad
  | provocarLesionesLeves
  | participarEnRinas
  | obstaculizarRequisas
  | lanzarObjetosPeligrosos
  | obstruirCerraduras
  | conexionesPeligrosas
  | negociosIlicitosCentro
  | desordenesColectivosOInstigacion
  | introducirObjetosNoAutorizados
  | inutilizarCentro
  | amenazarOCoaccionarVidaIntegridad
  | resistirViolentamenteAutoridad
  | poseerHerramientasFueraAreaTrabajo
  | negarseDiligenciasJudiciales
  deriving DecidableEq, Repr, BEq

inductive SancionDisciplinariaCentroArt419 where
  | amonestacion
  | disculpaYReparacionTotal
  | restriccionComunicacionesExternas
  | restriccionLlamadasTelefonicas
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables — Medidas Socioeducativas y Regímenes (Arts. 375–390)
-- ============================================================================

/-- Art. 375 CONA: asistencia social y psicológica posterior al cumplimiento bajo seguimiento ministerial. -/
def asistenciaPostCumplimientoActivaArt375
    (medidaCumplida entidadEspecializadaPresta seguimientoMinisterioJusticia : Bool) : Bool :=
  !medidaCumplida || (entidadEspecializadaPresta && seguimientoMinisterioJusticia)

/-- Art. 376 CONA: convenios públicos o privados que garanticen objetivos del Libro Quinto. -/
def convenioCumplimientoValidoArt376
    (entidadPublicaOPrivada garantizaObjetivosLibroV : Bool) : Bool :=
  entidadPublicaOPrivada && garantizaObjetivosLibroV

/-- Art. 377 CONA: organismo técnico con estructura diferenciada de adultos y personal especializado. -/
def organismoTecnicoDiferenciadoArt377
    (estructuraDiferenciadaAdultos personalEspecializado : Bool) : Bool :=
  estructuraDiferenciadaAdultos && personalEspecializado

/-- Art. 378 CONA: catálogo de cinco medidas socioeducativas no privativas de libertad. -/
def esMedidaNoPrivativaArt378 (m : MedidaNoPrivativaArt378) : Bool :=
  match m with
  | .amonestacion => true
  | .imposicionReglasConducta => true
  | .orientacionApoyoPsicoSocioFamiliar => true
  | .servicioComunidad => true
  | .libertadAsistida => true

/-- Art. 379 CONA: catálogo de cuatro medidas socioeducativas privativas de libertad. -/
def esMedidaPrivativaArt379 (m : MedidaPrivativaArt379) : Bool :=
  match m with
  | .internamientoDomiciliario => true
  | .internamientoFinSemana => true
  | .internamientoRegimenSemiabierto => true
  | .internamientoInstitucional => true

/-- Art. 380 CONA: ejecución progresiva del internamiento institucional bajo regímenes cerrado,
    semiabierto y abierto por orden judicial. -/
def transicionRegimenPermitidaArt380
    (origen destino : RegimenEjecucionArt380)
    (ordenJuzgador cumplePlanYRequisitos : Bool) : Bool :=
  if !ordenJuzgador || !cumplePlanYRequisitos then false
  else match origen, destino with
    | .cerrado, .semiabierto => true
    | .semiabierto, .abierto => true
    | _, _ => false

/-- Art. 381 CONA: régimen cerrado consiste en internamiento a tiempo completo en el Centro. -/
def esRegimenCerradoArt381 (r : RegimenEjecucionArt380) (tiempoCompletoEnCentro : Bool) : Bool :=
  match r with
  | .cerrado => tiempoCompletoEnCentro
  | _ => false

/-- Art. 382 CONA: acceso al régimen semiabierto al cumplir `60 %` (`6000` bps) de la medida impuesta. -/
def porcentajeAccesoSemiabiertoBpsArt382 : PuntosBase := ⟨6000⟩

def procedeRegimenSemiabiertoArt382
    (duracionTotalDias cumplidoDias : Dias) (incumpleRegimen : Bool) : Bool :=
  !incumpleRegimen &&
  duracionTotalDias.valor > 0 &&
  decide (cumplidoDias.valor * 10000 ≥ duracionTotalDias.valor * porcentajeAccesoSemiabiertoBpsArt382.valor)

/-- Art. 383 CONA: acceso al régimen abierto al cumplir `80 %` (`8000` bps) de la medida;
    excluido absolutamente si el adolescente se fugó de un Centro. -/
def porcentajeAccesoAbiertoBpsArt383 : PuntosBase := ⟨8000⟩

def procedeRegimenAbiertoArt383
    (duracionTotalDias cumplidoDias : Dias) (seFugoDeCentro : Bool) : Bool :=
  !seFugoDeCentro &&
  duracionTotalDias.valor > 0 &&
  decide (cumplidoDias.valor * 10000 ≥ duracionTotalDias.valor * porcentajeAccesoAbiertoBpsArt383.valor)

/-- Art. 384 CONA: contravenciones sancionadas con amonestación más reglas/orientación (`1–3` meses)
    o servicio a la comunidad (hasta `100` horas). -/
def minMesesContravencionArt384 : Meses := ⟨1⟩
def maxMesesContravencionArt384 : Meses := ⟨3⟩
def maxHorasServicioContravencionArt384 : Horas := ⟨100⟩

def medidaContravencionValidaArt384
    (aplicaAmonestacion : Bool) (esServicioComunidad : Bool)
    (duracionMeses : Meses) (horasServicio : Horas) : Bool :=
  if !aplicaAmonestacion then false
  else if esServicioComunidad then
    decide (horasServicio.valor ≥ 1 && horasServicio.valor ≤ maxHorasServicioContravencionArt384.valor)
  else
    decide (duracionMeses.valor ≥ minMesesContravencionArt384.valor &&
            duracionMeses.valor ≤ maxMesesContravencionArt384.valor)

/-- Art. 385 CONA: escala de medidas socioeducativas según pena COIP (`≤ 5` años, `5–10` años, `> 10` años),
    evaluación `6` meses antes con seguimiento hasta `24` meses, y educación sexual en delitos sexuales. -/
def umbralPenaMenorArt385 : Anios := ⟨5⟩
def umbralPenaMediaArt385 : Anios := ⟨10⟩
def maxMesesCortoArt385 : Meses := ⟨6⟩
def maxMesesAnualArt385 : Meses := ⟨12⟩
def maxMesesBienalArt385 : Meses := ⟨24⟩
def minMesesInstitucionalMedioArt385 : Meses := ⟨12⟩
def maxMesesInstitucionalMedioArt385 : Meses := ⟨48⟩
def minMesesInstitucionalGraveArt385 : Meses := ⟨48⟩
def maxMesesInstitucionalGraveArt385 : Meses := ⟨96⟩
def mesesEvaluacionPreviaEgresoArt385 : Meses := ⟨6⟩
def maxMesesSeguimientoPosteriorArt385 : Meses := ⟨24⟩

def medidaDelitoEnRangoArt385
    (penaMaxCOIPAnios : Anios) (medida : MedidaSocioeducativaGeneralArt385) (duracionMeses : Meses)
    (esDelitoSexual incluyeEducacionSexual : Bool) : Bool :=
  if esDelitoSexual && !incluyeEducacionSexual then false
  else if penaMaxCOIPAnios.valor ≤ umbralPenaMenorArt385.valor then
    match medida with
    | .reglasConducta | .serviciosComunidad | .internamientoFinSemana =>
      decide (duracionMeses.valor ≥ 1 && duracionMeses.valor ≤ maxMesesCortoArt385.valor)
    | .orientacionApoyoFamiliar =>
      decide (duracionMeses.valor ≥ 3 && duracionMeses.valor ≤ maxMesesCortoArt385.valor)
    | .libertadAsistida | .internamientoDomiciliario | .internamientoSemiabierto =>
      decide (duracionMeses.valor ≥ 3 && duracionMeses.valor ≤ maxMesesAnualArt385.valor)
    | .internamientoInstitucional => false
  else if penaMaxCOIPAnios.valor ≤ umbralPenaMediaArt385.valor then
    match medida with
    | .internamientoDomiciliario | .internamientoFinSemana =>
      decide (duracionMeses.valor ≥ 6 && duracionMeses.valor ≤ maxMesesAnualArt385.valor)
    | .internamientoSemiabierto =>
      decide (duracionMeses.valor ≥ 6 && duracionMeses.valor ≤ maxMesesBienalArt385.valor)
    | .internamientoInstitucional =>
      decide (duracionMeses.valor ≥ minMesesInstitucionalMedioArt385.valor &&
              duracionMeses.valor ≤ maxMesesInstitucionalMedioArt385.valor)
    | _ => false
  else
    match medida with
    | .internamientoInstitucional =>
      decide (duracionMeses.valor ≥ minMesesInstitucionalGraveArt385.valor &&
              duracionMeses.valor ≤ maxMesesInstitucionalGraveArt385.valor)
    | _ => false

def seguimientoPosteriorGraveValidoArt385
    (mesesAntesConclusion mesesSeguimiento : Meses) : Bool :=
  decide (mesesAntesConclusion.valor == mesesEvaluacionPreviaEgresoArt385.valor) &&
  decide (mesesSeguimiento.valor ≤ maxMesesSeguimientoPosteriorArt385.valor)

/-- Art. 386 CONA: trámite en audiencia de modificación o revocatoria con informes técnicos y escucha. -/
def tramiteModificacionRegimenValidoArt386
    (enAudiencia informeEquipoTecnico cumpleTiempoRegimen esRevocatoria oidoAdolescente : Bool) : Bool :=
  enAudiencia && informeEquipoTecnico && cumpleTiempoRegimen && (!esRevocatoria || oidoAdolescente)

/-- Art. 387 CONA: consecuencias del incumplimiento o fuga durante medida socioeducativa. -/
def conversionPorIncumplimientoArt387
    (seFugo esMedidaLeveNoPrivativa : Bool) : ResultadoIncumplimientoArt387 :=
  if seFugo then .procesoEvasionYCumplimientoSaldo
  else if esMedidaLeveNoPrivativa then .libertadAsistidaODomiciliarioRestante
  else .medidaInmediatamenteSuperiorRestante

/-- Art. 388 CONA: mayoría de edad alcanzada en ejecución mantiene la medida en sección especial. -/
def permanenciaMayorEdadEnCentroArt388
    (alcanzoMayoriaEdad esPrivativaLibertad enSeccionEspecialMismoCentro : Bool) : Bool :=
  !alcanzoMayoriaEdad || !esPrivativaLibertad || enSeccionEspecialMismoCentro

/-- Art. 389 CONA: salida emergente por atención médica especializada o sepelio/enfermedad grave
    familiar bajo vigilancia de la Policía Especializada. -/
def salidaEmergenteAutorizadaArt389
    (atencionMedicaNoDisponibleEnCentro sepelioOEnfermedadGraveParientePrimerGradoOPareja
     vigilanciaPoliciaEspecializada : Bool) : Bool :=
  (atencionMedicaNoDisponibleEnCentro || sepelioOEnfermedadGraveParientePrimerGradoOPareja) &&
  vigilanciaPoliciaEspecializada

/-- Art. 390 CONA: cinco ejes del modelo de atención integral; eje ocupacional laboral aplica a
    adolescentes mayores de `15` años. -/
def edadOcupacionalLaboralArt390 : Anios := ⟨15⟩

def modeloAtencionIntegralValidoArt390
    (eje : EjeAtencionIntegralArt390) (edadAnios : Anios) (programaIndividualizado : Bool) : Bool :=
  if !programaIndividualizado then false
  else match eje with
    | .ocupacionalLaboral => decide (edadAnios.valor > edadOcupacionalLaboralArt390.valor)
    | _ => true

-- ============================================================================
-- 3. Reglas ejecutables — Centros, Visitas, Disciplina y Prevención (Arts. 391–426)
-- ============================================================================

/-- Art. 391 CONA: medidas privativas/cautelares en Centros; no privativas en Unidades Zonales. -/
def lugarCumplimientoMedidaArt391 (esPrivativaOCautelar enCentroAdolescentes enUnidadZonal : Bool) : Bool :=
  if esPrivativaOCautelar then enCentroAdolescentes else enUnidadZonal

/-- Art. 392 CONA: eliminación obligatoria del registro del Centro/Unidad una vez cumplida la medida. -/
def registroDebeEliminarseArt392 (medidaSocioeducativaCumplida : Bool) : Bool :=
  medidaSocioeducativaCumplida

/-- Art. 393 CONA: cuatro subsecciones etarias (`< 15`, `15–18`, `18–24`, `> 24` años) y separación
    estricta por sexo en Centros de Adolescentes Infractores. -/
def umbralSubseccion15Art393 : Anios := ⟨15⟩
def umbralSubseccion18Art393 : Anios := ⟨18⟩
def umbralSubseccion24Art393 : Anios := ⟨24⟩

def clasificarSubseccionEtariaArt393 (edadAnios : Anios) : SubseccionEtariaCentroArt393 :=
  if edadAnios.valor < umbralSubseccion15Art393.valor then .menorDe15
  else if edadAnios.valor ≤ umbralSubseccion18Art393.valor then .entre15Y18
  else if edadAnios.valor ≤ umbralSubseccion24Art393.valor then .mayor18Hasta24
  else .mayorDe24

def ubicacionCentroValidaArt393 (mismoSexo ambientesTotalmenteSeparados : Bool) : Bool :=
  mismoSexo || ambientesTotalmenteSeparados

/-- Art. 394 CONA: ingreso al Centro solo por orden competente o delito flagrante e información clara. -/
def ingresoCentroValidoArt394
    (ordenAutoridadCompetente detenidoFlagrante informadoDerechosYReglas : Bool) : Bool :=
  (ordenAutoridadCompetente || detenidoFlagrante) && informadoDerechosYReglas

/-- Art. 395 CONA: examen médico obligatorio al ingreso y salida, y aviso fiscal ante agresión. -/
def controlMedicoIngresoSalidaArt395
    (examenIngreso examenSalida indiciosAgresion informoFiscalia : Bool) : Bool :=
  examenIngreso && examenSalida && (!indiciosAgresion || informoFiscalia)

/-- Art. 396 CONA: seguridad del Centro por Cuerpo de Seguridad Penitenciaria; Policía Nacional
    interviene solo si motín supera capacidades y por el tiempo estrictamente necesario. -/
def intervencionSeguridadCentroValidaArt396
    (aCargoCuerpoPenitenciario motinSuperaCapacidades intervienePoliciaNacional tiempoEstrictamenteNecesario : Bool) : Bool :=
  aCargoCuerpoPenitenciario &&
  (!intervienePoliciaNacional || (motinSuperaCapacidades && tiempoEstrictamenteNecesario))

/-- Art. 397 CONA: custodia, traslados y garantía de integridad por inspectores educadores. -/
def actuacionInspectorEducadorArt397
    (custodiaYSeguridadInterna trasladosPorAutoridadCompetente garantizaIntegridad : Bool) : Bool :=
  custodiaYSeguridadInterna && trasladosPorAutoridadCompetente && garantizaIntegridad

/-- Art. 398 CONA: cinco causales de traslado y recurso judicial reservado exclusivamente al adolescente. -/
def solicitudYRecursoTrasladoValidoArt398
    (causal : CausalTrasladoArt398) (certificaPsiquiatra recursaSoloAdolescente : Bool) : Bool :=
  let okCausal := match causal with
    | .tratamientoTrastornoMental => certificaPsiquiatra
    | _ => true
  okCausal && recursaSoloAdolescente

/-- Art. 399 CONA: criterios de seguridad aplicables en los Centros de Adolescentes Infractores. -/
def esCriterioSeguridadCentroArt399 (c : CriterioSeguridadCentroArt399) : Bool :=
  match c with
  | .disciplinaFormativa => true
  | .sitioArmonicoSinCoercion => true
  | .educacionObligatoria => true
  | .saludIntegralPermanente => true
  | .regimenVisitas => true

/-- Art. 400 CONA: plan individual obligatorio en libertad asistida y medidas privativas. -/
def requierePlanIndividualArt400 (enLibertadAsistidaOPrivativa tienePlanIndividual : Bool) : Bool :=
  !enLibertadAsistidaOPrivativa || tienePlanIndividual

/-- Art. 401 CONA: doce categorías oficiales de programas en los Centros. -/
def esProgramaValidoCentroArt401 (p : CategoriaProgramaCentroArt401) : Bool :=
  match p with
  | .educacionBasicaSuperior => true
  | .reduccionViolenciaYAgresionSexual => true
  | .culturaFisicaYDeportes => true
  | .culturalYArtistico => true
  | .saludFisicaSexualMental => true
  | .actividadesLaboralesProductivas => true
  | .manualidadesYArtesPlasticas => true
  | .fortalecimientoVinculosFamiliares => true
  | .participacionYDerechosHumanos => true
  | .fomentoDesarrolloAgropecuario => true
  | .proyectosMinisterioJusticia => true
  | .otrosReglamento => true

/-- Art. 402 CONA: reporte trimestral (`3` meses) de progreso del programa individualizado. -/
def periodicidadReporteTrimestralMesesArt402 : Meses := ⟨3⟩

def reporteProgresoEnPlazoArt402 (mesesDesdeUltimoReporte : Meses) (incluyeInformeEquipoTecnico : Bool) : Bool :=
  decide (mesesDesdeUltimoReporte.valor ≤ periodicidadReporteTrimestralMesesArt402.valor) &&
  incluyeInformeEquipoTecnico

/-- Art. 403 CONA: aviso de fecha aproximada de egreso e información de opciones educativas en libertad. -/
def informacionEgresoCompletaArt403
    (informadoFamiliaYJuez informadasOpcionesEducativas : Bool) : Bool :=
  informadoFamiliaYJuez && informadasOpcionesEducativas

/-- Art. 404 CONA: medidas de control y disciplina por Coordinador previo debido proceso e informe técnico. -/
def controlDisciplinarioValidoArt404
    (dispuestoPorCoordinador observoDebidoProceso informeEquipoTecnico : Bool) : Bool :=
  dispuestoPorCoordinador && observoDebidoProceso && informeEquipoTecnico

/-- Art. 405 CONA: atención periódica médica, psicológica, trabajo social y educación. -/
def atencionMultidisciplinariaActivaArt405
    (medica psicologica trabajoSocial educacion : Bool) : Bool :=
  medica && psicologica && trabajoSocial && educacion

/-- Art. 406 CONA: comunicación obligatoria a Fiscalía por faltas con graves presunciones penales. -/
def debeComunicarFiscaliaArt406 (gravesPresuncionesPenales : Bool) : Bool :=
  gravesPresuncionesPenales

/-- Art. 407 CONA: garantía de régimen de visitas al adolescente privado de libertad. -/
def garantiaRegimenVisitasArt407 (privadoLibertad regimenVisitasGarantizado : Bool) : Bool :=
  !privadoLibertad || regimenVisitasGarantizado

/-- Art. 408 CONA: derecho de visita y exclusión de personas incluidas en listado no autorizado. -/
def visitaAutorizadaPorAdolescenteArt408 (visitanteEnListadoNoAutorizado : Bool) : Bool :=
  !visitanteEnListadoNoAutorizado

/-- Art. 409 CONA: privacidad, intimidad, dignidad, seguridad e igualdad sin discriminación en visitas. -/
def condicionesVisitaValidasArt409
    (privacidadYDignidad seguridadCentro sinDiscriminacion : Bool) : Bool :=
  privacidadYDignidad && seguridadCentro && sinDiscriminacion

/-- Art. 410 CONA: horario reglamentario y prohibición de visitas en horas de la noche. -/
def horarioVisitaPermitidoArt410 (enHorarioReglamentario enHorasNoche : Bool) : Bool :=
  enHorarioReglamentario && !enHorasNoche

/-- Art. 411 CONA: prohibición de ingreso de armas, alcohol, drogas y teléfonos/equipos de comunicación. -/
def ingresoObjetoPermitidoArt411
    (armaAlcoholOSustancia telefonoOEquipoComunicacion objetoPeligroso : Bool) : Bool :=
  !armaAlcoholOSustancia && !telefonoOEquipoComunicacion && !objetoPeligroso

/-- Art. 412 CONA: visita íntima de pareja reconocida a personas mayores de `18` años (`edad > 18`). -/
def edadMinimaVisitaIntimaArt412 : Anios := ⟨18⟩

def habilitadoVisitaIntimaArt412 (edadAnios : Anios) (instalacionesAdecuadas : Bool) : Bool :=
  decide (edadAnios.valor > edadMinimaVisitaIntimaArt412.valor) && instalacionesAdecuadas

/-- Art. 413 CONA: potestad disciplinaria en Centros corresponde exclusivamente al Coordinador. -/
def autoridadDisciplinariaCompetenteArt413 (esCoordinadorCentro : Bool) : Bool :=
  esCoordinadorCentro

/-- Art. 414 CONA: medidas urgentes preventivas sin violentar integridad y comunicación inmediata al Coordinador. -/
def medidaUrgentePreventivaValidaArt414
    (violentaIntegridadAdolescente comunicoInmediatamenteCoordinador : Bool) : Bool :=
  !violentaIntegridadAdolescente && comunicoInmediatamenteCoordinador

/-- Art. 415 CONA: obligaciones reglamentarias y de respeto de los adolescentes en los Centros. -/
def cumpleObligacionesCentroArt415 (o : ObligacionAdolescenteCentroArt415) (observada : Bool) : Bool :=
  match o with
  | .cumplirNormasConstitucionYLey => observada
  | .respetarDignidadEIntegridad => observada
  | .cuidarBienesYMateriales => observada
  | .abstenerseDanosMateriales => observada
  | .conservarAseoCentro => observada
  | .cumplirInstruccionesLegitimas => observada

/-- Art. 416 CONA: clasificación de faltas disciplinarias en leves y graves. -/
def esFaltaSancionableArt416 (g : GravedadFaltaCentroArt416) : Bool :=
  match g with
  | .leve => true
  | .grave => true

/-- Art. 417 CONA: tipificación taxativa de ocho faltas disciplinarias leves. -/
def clasificarFaltaLeveArt417 (f : FaltaLeveCentroArt417) : GravedadFaltaCentroArt416 :=
  match f with
  | .riesgoSeguridadPropiaOTerceros => .leve
  | .desobedienciaAfectacionMinima => .leve
  | .inobservanciaOrdenActividades => .leve
  | .desobedienciaHorarios => .leve
  | .interferirConteo => .leve
  | .transitoAreaSeguridadSinAutorizacion => .leve
  | .descuidoAseo => .leve
  | .arrojarBasuraFueraSitio => .leve

/-- Art. 418 CONA: tipificación taxativa de diecinueve faltas disciplinarias graves. -/
def clasificarFaltaGraveArt418 (f : FaltaGraveCentroArt418) : GravedadFaltaCentroArt416 :=
  match f with
  | .agresionVerbalOFisica => .grave
  | .destruirInstalacionesOBienes => .grave
  | .allanarOficinasAdministrativas => .grave
  | .violentarCorrespondencia => .grave
  | .desobedecerNormasSeguridad => .grave
  | .provocarLesionesLeves => .grave
  | .participarEnRinas => .grave
  | .obstaculizarRequisas => .grave
  | .lanzarObjetosPeligrosos => .grave
  | .obstruirCerraduras => .grave
  | .conexionesPeligrosas => .grave
  | .negociosIlicitosCentro => .grave
  | .desordenesColectivosOInstigacion => .grave
  | .introducirObjetosNoAutorizados => .grave
  | .inutilizarCentro => .grave
  | .amenazarOCoaccionarVidaIntegridad => .grave
  | .resistirViolentamenteAutoridad => .grave
  | .poseerHerramientasFueraAreaTrabajo => .grave
  | .negarseDiligenciasJudiciales => .grave

/-- Art. 419 CONA: graduación objetiva de las cuatro sanciones disciplinarias según gravedad. -/
def sancionAdecuadaGravedadArt419
    (g : GravedadFaltaCentroArt416) (s : SancionDisciplinariaCentroArt419) : Bool :=
  match g, s with
  | .leve, .amonestacion => true
  | .leve, .disculpaYReparacionTotal => true
  | .leve, _ => false
  | .grave, _ => true

/-- Art. 420 CONA: procedimiento disciplinario con reserva de denunciante, audiencia después de `24`
    horas de la notificación y última intervención del adolescente. -/
def esperaMinAudienciaDisciplinariaHorasArt420 : Horas := ⟨24⟩

def procedimientoDisciplinarioValidoArt420
    (denuncianteReservado notificadoElementos horasDesdeNotificacion : Nat)
    (adolescenteUltimaIntervencion resolucionEscritaEnAudiencia : Bool) : Bool :=
  denuncianteReservado == 1 &&
  notificadoElementos == 1 &&
  decide (horasDesdeNotificacion ≥ esperaMinAudienciaDisciplinariaHorasArt420.valor) &&
  adolescenteUltimaIntervencion &&
  resolucionEscritaEnAudiencia

/-- Art. 422 CONA: protocolo inmediato ante fuga (búsqueda, aviso a juez, entidad encargada y fiscalía). -/
def protocoloAnteFugaValidoArt422
    (busquedaInmediata avisoJuzgador avisoEntidad avisoFiscalia : Bool) : Bool :=
  busquedaInmediata && avisoJuzgador && avisoEntidad && avisoFiscalia

/-- Art. 423 CONA: supletoriedad del COIP en lo no previsto y pertinente. -/
def aplicaCOIPSupletorioArt423 (previstoEnLibroV esPertinente : Bool) : Bool :=
  !previstoEnLibroV && esPertinente

/-- Art. 424 CONA: corresponsabilidad y obligación estatal de prevenir delincuencia juvenil y
    reclutamiento, uso o utilización de NNA con fines delictivos. -/
def prevencionReclutamientoObligatoriaArt424
    (ejecutaPoliticasPrevencion previeneReclutamientoUsoNNA : Bool) : Bool :=
  ejecutaPoliticasPrevencion && previeneReclutamientoUsoNNA

/-- Art. 425 CONA: supervisión de prevención frente a delincuencia organizada y coordinación interinstitucional. -/
def supervisionPrevencionDelincuenciaOrganizadaArt425
    (supervisaYEvalua coordinaSeguridadSaludEducacion : Bool) : Bool :=
  supervisaYEvalua && coordinaSeguridadSaludEducacion

/-- Art. 426 CONA: derogatoria expresa del Código de Menores (Ley 170) y su Reglamento (D.E. 2766). -/
def normaDerogadaPorArt426 (esCodigoMenores1992OReglamento1995 : Bool) : Bool :=
  esCodigoMenores1992OReglamento1995

-- ============================================================================
-- 4. Reglas ejecutables — Disposiciones Transitorias, Final y Ley 2009
-- ============================================================================

def plazoTransitorio60DiasCONA : Dias := ⟨60⟩
def plazoTransitorio90DiasCONA : Dias := ⟨90⟩
def plazoTransitorio30DiasCONA : Dias := ⟨30⟩
def plazoTransitorio18MesesCONA : Meses := ⟨18⟩
def plazoEdicionEscolarAniosCONA : Anios := ⟨1⟩
def plazoVacatioLegisFinalDiasCONA : Dias := ⟨180⟩
def plazoSistemaAcceso120Dias2009 : Dias := ⟨120⟩
def plazoUnidadGenetica360Dias2009 : Dias := ⟨360⟩

/-- DT1 CONA: incorporación de Ministros Jueces a la Función Judicial dentro de `60` días. -/
def incorporacionMinistrosEnPlazoDT1 (dias : Dias) (sedeMismaCiudad : Bool) : Bool :=
  decide (dias.valor ≤ plazoTransitorio60DiasCONA.valor) && sedeMismaCiudad

/-- DT2 CONA: traspaso de Presidentes de Tribunales de Menores a Jueces en máximo `60` días. -/
def traspasoPresidentesEnPlazoDT2 (dias : Dias) (distribucionPreviaCNJ : Bool) : Bool :=
  decide (dias.valor ≤ plazoTransitorio60DiasCONA.valor) && distribucionPreviaCNJ

/-- DT3 CONA: integración a Oficina Técnica en máximo `60` días sin reducción de remuneraciones. -/
def integracionOficinaTecnicaDT3 (dias : Dias) (mantieneNivelSalarial : Bool) : Bool :=
  decide (dias.valor ≤ plazoTransitorio60DiasCONA.valor) && mantieneNivelSalarial

/-- DT4 CONA: traspaso del personal administrativo judicial de menores en máximo `60` días. -/
def traspasoAdministrativoEnPlazoDT4 (dias : Dias) (equiparacionRemuneracion : Bool) : Bool :=
  decide (dias.valor ≤ plazoTransitorio60DiasCONA.valor) && equiparacionRemuneracion

/-- DT5 CONA: sujeción a LOFJ y permanencia laboral en la misma ciudad de ejercicio. -/
def conservacionSedeYRegimenLOFJ_DT5 (sujetoALOFJ mismaCiudadPrestacion : Bool) : Bool :=
  sujetoALOFJ && mismaCiudadPrestacion

/-- DT6 CONA: transferencia presupuestaria y bienes muebles a Función Judicial en máximo `90` días. -/
def transferenciaPresupuestariaEnPlazoDT6 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoTransitorio90DiasCONA.valor)

/-- DT7 CONA: organización e integración de juzgados y oficinas técnicas por CNJ dentro de `60` días. -/
def integracionJuzgadosCNJEnPlazoDT7 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoTransitorio60DiasCONA.valor)

/-- DT8 CONA: capacitación obligatoria previa de magistrados, funcionarios y trabajadores. -/
def capacitacionObligatoriaDT8 (debidamenteCapacitado : Bool) : Bool :=
  debidamenteCapacitado

/-- DT9 CONA: conformación y funcionamiento del CNNA en máximo `90` días desde publicación. -/
def conformacionCNNAEnPlazoDT9 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoTransitorio90DiasCONA.valor)

/-- DT10 CONA: adecuación orgánica general en máximo `18` meses salvo excepciones de CNNA y Justicia. -/
def adecuacionOrganismosEnPlazoDT10 (meses : Meses) (esCNNAOJusticiaEspecializada : Bool) : Bool :=
  esCNNAOJusticiaEspecializada || decide (meses.valor ≤ plazoTransitorio18MesesCONA.valor)

/-- DT11 CONA: transición procesal: causas anteriores bajo Art. 7 CC compatible; nuevas bajo CONA. -/
def leyAplicableCausaTransitoriaDT11 (causaAnteriorVigenciaCONA compatibleConCONA : Bool) : Bool :=
  !causaAnteriorVigenciaCONA || compatibleConCONA

/-- DT12 CONA: registro de entidades de atención dentro de `30` días previa evaluación de idoneidad. -/
def registroEntidadAtencionEnPlazoDT12 (dias : Dias) (evaluacionIdoneidad : Bool) : Bool :=
  decide (dias.valor ≤ plazoTransitorio30DiasCONA.valor) && evaluacionIdoneidad

/-- DT13 CONA: visita de Jueces a centros de internamiento dentro de `60` días tras posesión. -/
def visitaControlLegalidadCentrosDT13 (diasDesdePosesion : Dias) : Bool :=
  decide (diasDesdePosesion.valor ≤ plazoTransitorio60DiasCONA.valor)

/-- DT14 CONA: reajuste Art. 139 a pensiones anteriores dentro de `30` días desde publicación. -/
def reajustePensionesAnterioresDT14 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoTransitorio30DiasCONA.valor)

/-- DT15 CONA: edición y distribución gratuita escolar del CONA en máximo `1` año. -/
def edicionEscolarEnPlazoDT15 (anios : Anios) (distribucionGratuitaPublica : Bool) : Bool :=
  decide (anios.valor ≤ plazoEdicionEscolarAniosCONA.valor) && distribucionGratuitaPublica

/-- DF Única CONA: entrada en vigencia `180` días después de publicación en el Registro Oficial. -/
def vigenteTrasVacatioLegisDF (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≥ plazoVacatioLegisFinalDiasCONA.valor)

/-- DG1 (Ley 2009): destino de multas sin destino específico a Cuenta Única para ADN y mora en alimentos. -/
def destinoMultasCuentaUnicaDG1 (tieneDestinoEspecifico financiaADNOMora : Bool) : Bool :=
  tieneDestinoEspecifico || financiaADNOMora

/-- DG2 (Ley 2009): oficios de inhabilidad por mora alimentaria a CNE, SENRES, SuperBancos y Registros. -/
def notificacionInhabilidadDeudorDG2
    (oficiaAutoridadesRegistroYControl incluyeMontoEIntereses : Bool) : Bool :=
  oficiaAutoridadesRegistroYControl && incluyeMontoEIntereses

/-- DT1-2 (Ley 2009): elaboración y publicación de Tabla de Pensiones Mínimas en `60` días. -/
def tablaPensionesEnPlazoDT1_2 (dias : Dias) (basadaEnEstudiosTecnicos : Bool) : Bool :=
  decide (dias.valor ≤ plazoTransitorio60DiasCONA.valor) && basadaEnEstudiosTecnicos

/-- DT2-2 (Ley 2009): Programa de Mejoramiento Judicial y depuración de mora hasta en `90` días. -/
def programaMejoramientoEnPlazoDT2_2 (dias : Dias) (evaluadoPorMinisterioJusticia : Bool) : Bool :=
  decide (dias.valor ≤ plazoTransitorio90DiasCONA.valor) && evaluadoPorMinisterioJusticia

/-- DT3-2 (Ley 2009): implementación del Formulario Único de Pensión Alimenticia en `30` días. -/
def formularioUnicoEnPlazoDT3_2 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoTransitorio30DiasCONA.valor)

/-- DT4-2 (Ley 2009): acceso automatizado a ingresos SRI y cruce bancario/registral en `120` días. -/
def accesoAutomatizadoSRIEnPlazoDT4_2 (dias : Dias) (entregaGratuitaAJueces : Bool) : Bool :=
  decide (dias.valor ≤ plazoSistemaAcceso120Dias2009.valor) && entregaGratuitaAJueces

/-- DT5-2 (Ley 2009): fijación automática de pensión provisional básica en juicios sin pensión fijada. -/
def pensionProvisionalAutomaticaDT5_2 (tienePensionFijada aplicaBasicaTabla : Bool) : Bool :=
  tienePensionFijada || aplicaBasicaTabla

/-- DT6-2 (Ley 2009): piso mínimo absoluto de la Tabla de Pensiones Alimenticias Mínimas. -/
def pensionCumpleMinimoTablaDT6_2 (pensionCentavos minimoTablaCentavos : CentavosUSD) : Bool :=
  decide (pensionCentavos.valor ≥ minimoTablaCentavos.valor)

/-- DT7-2 (Ley 2009): implementación de Unidad de Investigación Genética gratuita (ADN) en `360` días. -/
def unidadGeneticaEnPlazoDT7_2 (dias : Dias) (examenGratuito : Bool) : Bool :=
  decide (dias.valor ≤ plazoUnidadGenetica360Dias2009.valor) && examenGratuito

/-- DT8-2 (Ley 2009): obligación municipal de crear Juntas de Protección de Derechos en `180` días. -/
def juntasMunicipalesEnPlazoDT8_2 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoVacatioLegisFinalDiasCONA.valor)

-- ============================================================================
-- 5. Clasificación 100 % exhaustiva del Bloque05 (78/78 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-375", categoria := .regla_determinista, resumen := "Asistencia social y psicológica postcumplimiento bajo seguimiento del Ministerio de Justicia.", funcionesAsociadas := ["asistenciaPostCumplimientoActivaArt375"] }
  , { unidadId := "art-376", categoria := .regla_determinista, resumen := "Convenios con entidades públicas o privadas para cumplimiento de medidas socioeducativas.", funcionesAsociadas := ["convenioCumplimientoValidoArt376"] }
  , { unidadId := "art-377", categoria := .regla_determinista, resumen := "Organismo técnico con estructura orgánica diferenciada de adultos y personal especializado.", funcionesAsociadas := ["organismoTecnicoDiferenciadoArt377"] }
  , { unidadId := "art-378", categoria := .definicion, resumen := "Catálogo de cinco medidas socioeducativas no privativas de libertad.", funcionesAsociadas := ["MedidaNoPrivativaArt378", "esMedidaNoPrivativaArt378"] }
  , { unidadId := "art-379", categoria := .definicion, resumen := "Catálogo de cuatro medidas socioeducativas privativas de libertad.", funcionesAsociadas := ["MedidaPrivativaArt379", "esMedidaPrivativaArt379"] }
  , { unidadId := "art-380", categoria := .regla_mixta, resumen := "Regímenes cerrado, semiabierto y abierto en internamiento institucional y progresividad.", funcionesAsociadas := ["RegimenEjecucionArt380", "transicionRegimenPermitidaArt380"] }
  , { unidadId := "art-381", categoria := .definicion, resumen := "Definición del régimen cerrado como internamiento a tiempo completo en el Centro.", funcionesAsociadas := ["esRegimenCerradoArt381"] }
  , { unidadId := "art-382", categoria := .regla_determinista, resumen := "Régimen semiabierto accesible al cumplir el 60 % de la medida; incumplimiento declara prófugo.", funcionesAsociadas := ["porcentajeAccesoSemiabiertoBpsArt382", "procedeRegimenSemiabiertoArt382"] }
  , { unidadId := "art-383", categoria := .regla_derrotable, resumen := "Régimen abierto tras cumplir el 80 % de la medida, prohibido en caso de fuga previa.", funcionesAsociadas := ["porcentajeAccesoAbiertoBpsArt383", "procedeRegimenAbiertoArt383"] }
  , { unidadId := "art-384", categoria := .regla_determinista, resumen := "Medidas en contravenciones: amonestación más 1–3 meses o servicio comunitario hasta 100 horas.", funcionesAsociadas := ["minMesesContravencionArt384", "maxMesesContravencionArt384", "maxHorasServicioContravencionArt384", "medidaContravencionValidaArt384"] }
  , { unidadId := "art-385", categoria := .regla_determinista, resumen := "Escala de medidas según pena COIP (≤5, 5–10, >10 años), seguimiento (6m/24m) y educación sexual.", funcionesAsociadas := ["MedidaSocioeducativaGeneralArt385", "umbralPenaMenorArt385", "umbralPenaMediaArt385", "medidaDelitoEnRangoArt385", "seguimientoPosteriorGraveValidoArt385"] }
  , { unidadId := "art-386", categoria := .regla_determinista, resumen := "Audiencia de modificación o revocatoria de régimen previo informe técnico y escucha.", funcionesAsociadas := ["tramiteModificacionRegimenValidoArt386"] }
  , { unidadId := "art-387", categoria := .regla_determinista, resumen := "Sustitución por medida superior ante incumplimiento y proceso de evasión por fuga.", funcionesAsociadas := ["ResultadoIncumplimientoArt387", "conversionPorIncumplimientoArt387"] }
  , { unidadId := "art-388", categoria := .regla_determinista, resumen := "Continuidad de la medida al cumplir mayoría de edad en sección especial del Centro.", funcionesAsociadas := ["permanenciaMayorEdadEnCentroArt388"] }
  , { unidadId := "art-389", categoria := .regla_determinista, resumen := "Salidas emergentes por atención médica o calamidad familiar bajo vigilancia policial.", funcionesAsociadas := ["salidaEmergenteAutorizadaArt389"] }
  , { unidadId := "art-390", categoria := .regla_determinista, resumen := "Progresividad en cinco ejes de atención integral (ocupacional laboral para mayores de 15 años).", funcionesAsociadas := ["EjeAtencionIntegralArt390", "edadOcupacionalLaboralArt390", "modeloAtencionIntegralValidoArt390"] }
  , { unidadId := "art-391", categoria := .regla_determinista, resumen := "Distribución institucional entre Centros de Adolescentes Infractores y Unidades Zonales.", funcionesAsociadas := ["lugarCumplimientoMedidaArt391"] }
  , { unidadId := "art-392", categoria := .regla_determinista, resumen := "Registro especializado en Centros/Unidades y eliminación obligatoria al cumplir la medida.", funcionesAsociadas := ["registroDebeEliminarseArt392"] }
  , { unidadId := "art-393", categoria := .regla_determinista, resumen := "Secciones, cuatro subsecciones etarias (<15, 15–18, 18–24, >24) y separación por sexo.", funcionesAsociadas := ["SubseccionEtariaCentroArt393", "umbralSubseccion15Art393", "umbralSubseccion18Art393", "umbralSubseccion24Art393", "clasificarSubseccionEtariaArt393", "ubicacionCentroValidaArt393"] }
  , { unidadId := "art-394", categoria := .regla_determinista, resumen := "Ingreso solo por orden competente o flagrancia, recepción temporal e información clara.", funcionesAsociadas := ["ingresoCentroValidoArt394"] }
  , { unidadId := "art-395", categoria := .regla_determinista, resumen := "Examen médico obligatorio al ingreso y salida, y denuncia fiscal por indicios de agresión.", funcionesAsociadas := ["controlMedicoIngresoSalidaArt395"] }
  , { unidadId := "art-396", categoria := .regla_derrotable, resumen := "Seguridad penitenciaria en Centros e intervención policial excepcional ante motines.", funcionesAsociadas := ["intervencionSeguridadCentroValidaArt396"] }
  , { unidadId := "art-397", categoria := .regla_determinista, resumen := "Competencias de custodia, traslados e integridad física a cargo de inspectores educadores.", funcionesAsociadas := ["actuacionInspectorEducadorArt397"] }
  , { unidadId := "art-398", categoria := .regla_determinista, resumen := "Causales taxativas de traslado y legitimación exclusiva del adolescente para recurrir.", funcionesAsociadas := ["CausalTrasladoArt398", "solicitudYRecursoTrasladoValidoArt398"] }
  , { unidadId := "art-399", categoria := .definicion, resumen := "Cinco criterios rectores de seguridad en los Centros de Adolescentes Infractores.", funcionesAsociadas := ["CriterioSeguridadCentroArt399", "esCriterioSeguridadCentroArt399"] }
  , { unidadId := "art-400", categoria := .regla_determinista, resumen := "Exigencia de plan individualizado en libertad asistida y medidas privativas.", funcionesAsociadas := ["requierePlanIndividualArt400"] }
  , { unidadId := "art-401", categoria := .definicion, resumen := "Doce categorías programáticas de tratamiento en los Centros.", funcionesAsociadas := ["CategoriaProgramaCentroArt401", "esProgramaValidoCentroArt401"] }
  , { unidadId := "art-402", categoria := .regla_determinista, resumen := "Registro de progreso del plan individual y reportes trimestrales (cada 3 meses).", funcionesAsociadas := ["periodicidadReporteTrimestralMesesArt402", "reporteProgresoEnPlazoArt402"] }
  , { unidadId := "art-403", categoria := .regla_determinista, resumen := "Notificación de egreso aproximado y orientación sobre opciones educativas en libertad.", funcionesAsociadas := ["informacionEgresoCompletaArt403"] }
  , { unidadId := "art-404", categoria := .regla_determinista, resumen := "Medidas de control y disciplina dispuestas por Coordinador con debido proceso e informe.", funcionesAsociadas := ["controlDisciplinarioValidoArt404"] }
  , { unidadId := "art-405", categoria := .regla_determinista, resumen := "Atención periódica médica, psicológica, de trabajo social y educativa.", funcionesAsociadas := ["atencionMultidisciplinariaActivaArt405"] }
  , { unidadId := "art-406", categoria := .regla_determinista, resumen := "Comunicación obligatoria a Fiscalía por faltas con graves presunciones penales.", funcionesAsociadas := ["debeComunicarFiscaliaArt406"] }
  , { unidadId := "art-407", categoria := .regla_determinista, resumen := "Garantía de régimen de visitas para fortalecer vínculos familiares y comunitarios.", funcionesAsociadas := ["garantiaRegimenVisitasArt407"] }
  , { unidadId := "art-408", categoria := .regla_determinista, resumen := "Derecho a recibir visitas y facultad de exclusión mediante listado modificable verbalmente.", funcionesAsociadas := ["visitaAutorizadaPorAdolescenteArt408"] }
  , { unidadId := "art-409", categoria := .regla_determinista, resumen := "Privacidad, dignidad, seguridad e igualdad sin discriminación en el régimen de visitas.", funcionesAsociadas := ["condicionesVisitaValidasArt409"] }
  , { unidadId := "art-410", categoria := .regla_determinista, resumen := "Sujeción a horario reglamentario y prohibición absoluta de visitas nocturnas.", funcionesAsociadas := ["horarioVisitaPermitidoArt410"] }
  , { unidadId := "art-411", categoria := .regla_determinista, resumen := "Prohibición de ingreso de armas, alcohol, sustancias fiscalizadas y equipos de comunicación.", funcionesAsociadas := ["ingresoObjetoPermitidoArt411"] }
  , { unidadId := "art-412", categoria := .regla_determinista, resumen := "Derecho a visita íntima de pareja para personas mayores de 18 años.", funcionesAsociadas := ["edadMinimaVisitaIntimaArt412", "habilitadoVisitaIntimaArt412"] }
  , { unidadId := "art-413", categoria := .regla_determinista, resumen := "Atribución de la potestad disciplinaria al Coordinador del Centro.", funcionesAsociadas := ["autoridadDisciplinariaCompetenteArt413"] }
  , { unidadId := "art-414", categoria := .regla_determinista, resumen := "Medidas preventivas urgentes sin violentar integridad y aviso inmediato al Coordinador.", funcionesAsociadas := ["medidaUrgentePreventivaValidaArt414"] }
  , { unidadId := "art-415", categoria := .definicion, resumen := "Seis obligaciones de conducta de los adolescentes infractores en los Centros.", funcionesAsociadas := ["ObligacionAdolescenteCentroArt415", "cumpleObligacionesCentroArt415"] }
  , { unidadId := "art-416", categoria := .definicion, resumen := "Clasificación bipartita de faltas disciplinarias en leves y graves.", funcionesAsociadas := ["GravedadFaltaCentroArt416", "esFaltaSancionableArt416"] }
  , { unidadId := "art-417", categoria := .definicion, resumen := "Catálogo taxativo de ocho faltas disciplinarias leves.", funcionesAsociadas := ["FaltaLeveCentroArt417", "clasificarFaltaLeveArt417"] }
  , { unidadId := "art-418", categoria := .definicion, resumen := "Catálogo taxativo de diecinueve faltas disciplinarias graves.", funcionesAsociadas := ["FaltaGraveCentroArt418", "clasificarFaltaGraveArt418"] }
  , { unidadId := "art-419", categoria := .regla_mixta, resumen := "Cuatro sanciones disciplinarias graduadas por la gravedad objetiva del hecho.", funcionesAsociadas := ["SancionDisciplinariaCentroArt419", "sancionAdecuadaGravedadArt419"] }
  , { unidadId := "art-420", categoria := .regla_determinista, resumen := "Procedimiento disciplinario oral con reserva del denunciante y audiencia luego de 24 horas.", funcionesAsociadas := ["esperaMinAudienciaDisciplinariaHorasArt420", "procedimientoDisciplinarioValidoArt420"] }
  , { unidadId := "art-421", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-422", categoria := .regla_determinista, resumen := "Protocolo inmediato ante fuga: búsqueda, aviso a juez, entidad encargada y fiscalía.", funcionesAsociadas := ["protocoloAnteFugaValidoArt422"] }
  , { unidadId := "art-423", categoria := .regla_derrotable, resumen := "Aplicación supletoria del Código Orgánico Integral Penal en lo no previsto y pertinente.", funcionesAsociadas := ["aplicaCOIPSupletorioArt423"] }
  , { unidadId := "art-424", categoria := .regla_determinista, resumen := "Corresponsabilidad Estado-sociedad en prevención de delincuencia juvenil y reclutamiento de NNA.", funcionesAsociadas := ["prevencionReclutamientoObligatoriaArt424"] }
  , { unidadId := "art-425", categoria := .regla_determinista, resumen := "Supervisión e interinstitucionalidad para prevenir reclutamiento por delincuencia organizada.", funcionesAsociadas := ["supervisionPrevencionDelincuenciaOrganizadaArt425"] }
  , { unidadId := "art-426", categoria := .regla_determinista, resumen := "Derogatoria expresa del Código de Menores (1992) y su Reglamento General (1995).", funcionesAsociadas := ["normaDerogadaPorArt426"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Paso de Ministros Jueces de Menores a la Función Judicial en 60 días.", funcionesAsociadas := ["plazoTransitorio60DiasCONA", "incorporacionMinistrosEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Paso de Presidentes de Tribunales de Menores a Jueces de Niñez en máximo 60 días.", funcionesAsociadas := ["traspasoPresidentesEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Integración a Oficina Técnica en máximo 60 días manteniendo nivel remunerativo.", funcionesAsociadas := ["integracionOficinaTecnicaDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Traspaso de servidores administrativos a Juzgados y oficinas en máximo 60 días.", funcionesAsociadas := ["traspasoAdministrativoEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "Sujeción de cargos a LOFJ y conservación de la misma ciudad de funciones.", funcionesAsociadas := ["conservacionSedeYRegimenLOFJ_DT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "Transferencia presupuestaria y de bienes a la Función Judicial en máximo 90 días.", funcionesAsociadas := ["plazoTransitorio90DiasCONA", "transferenciaPresupuestariaEnPlazoDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista, resumen := "Organización e integración de Juzgados y oficinas por CNJ dentro de 60 días.", funcionesAsociadas := ["integracionJuzgadosCNJEnPlazoDT7"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "Capacitación obligatoria de magistrados, funcionarios y trabajadores judiciales.", funcionesAsociadas := ["capacitacionObligatoriaDT8"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista, resumen := "Conformación y puesta en funcionamiento del CNNA en máximo 90 días.", funcionesAsociadas := ["conformacionCNNAEnPlazoDT9"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_derrotable, resumen := "Implementación orgánica general en máximo 18 meses salvo CNNA y Justicia Especializada.", funcionesAsociadas := ["plazoTransitorio18MesesCONA", "adecuacionOrganismosEnPlazoDT10"] }
  , { unidadId := "disposicion-transitoria-decimo-primera", categoria := .regla_derrotable, resumen := "Régimen transitorio de causas en trámite (Art. 7 CC compatible) y nuevas causas bajo CONA.", funcionesAsociadas := ["leyAplicableCausaTransitoriaDT11"] }
  , { unidadId := "disposicion-transitoria-decimo-segunda", categoria := .regla_determinista, resumen := "Registro de entidades de atención dentro de 30 días previa evaluación de idoneidad.", funcionesAsociadas := ["plazoTransitorio30DiasCONA", "registroEntidadAtencionEnPlazoDT12"] }
  , { unidadId := "disposicion-transitoria-decimo-tercera", categoria := .regla_determinista, resumen := "Visita de Jueces a centros de internamiento dentro de 60 días tras posesión.", funcionesAsociadas := ["visitaControlLegalidadCentrosDT13"] }
  , { unidadId := "disposicion-transitoria-decimo-cuarta", categoria := .regla_determinista, resumen := "Reajuste Art. 139 a pensiones alimenticias anteriores dentro de 30 días.", funcionesAsociadas := ["reajustePensionesAnterioresDT14"] }
  , { unidadId := "disposicion-transitoria-decimo-quinta", categoria := .regla_determinista, resumen := "Edición y distribución gratuita escolar del CONA en máximo 1 año.", funcionesAsociadas := ["plazoEdicionEscolarAniosCONA", "edicionEscolarEnPlazoDT15"] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista, resumen := "Entrada en vigencia a los 180 días de publicación en el Registro Oficial.", funcionesAsociadas := ["plazoVacatioLegisFinalDiasCONA", "vigenteTrasVacatioLegisDF"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Destino de multas sin asignación específica a Cuenta Única para ADN y mora alimentaria.", funcionesAsociadas := ["destinoMultasCuentaUnicaDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista, resumen := "Notificación de inhabilidad por mora alimentaria a CNE, SENRES, SuperBancos y Registros.", funcionesAsociadas := ["notificacionInhabilidadDeudorDG2"] }
  , { unidadId := "disposicion-transitoria-primera-2", categoria := .regla_determinista, resumen := "Elaboración de Tabla de Pensiones Alimenticias Mínimas en 60 días (CNNA / MIES).", funcionesAsociadas := ["tablaPensionesEnPlazoDT1_2"] }
  , { unidadId := "disposicion-transitoria-segunda-2", categoria := .regla_determinista, resumen := "Programa Nacional de Mejoramiento Judicial y depuración de mora hasta en 90 días.", funcionesAsociadas := ["programaMejoramientoEnPlazoDT2_2"] }
  , { unidadId := "disposicion-transitoria-tercera-2", categoria := .regla_determinista, resumen := "Implementación del Formulario Único de Pensión Alimenticia en 30 días.", funcionesAsociadas := ["formularioUnicoEnPlazoDT3_2"] }
  , { unidadId := "disposicion-transitoria-cuarta-2", categoria := .regla_determinista, resumen := "Acceso automatizado gratuito a información de ingresos SRI/bancos/registros en 120 días.", funcionesAsociadas := ["plazoSistemaAcceso120Dias2009", "accesoAutomatizadoSRIEnPlazoDT4_2"] }
  , { unidadId := "disposicion-transitoria-quinta-2", categoria := .regla_derrotable, resumen := "Pensión provisional automática básica en juicios en trámite sin pensión fijada.", funcionesAsociadas := ["pensionProvisionalAutomaticaDT5_2"] }
  , { unidadId := "disposicion-transitoria-sexta-2", categoria := .regla_determinista, resumen := "Piso mínimo obligatorio de la Tabla de Pensiones Alimenticias Mínimas.", funcionesAsociadas := ["pensionCumpleMinimoTablaDT6_2"] }
  , { unidadId := "disposicion-transitoria-septima-2", categoria := .regla_determinista, resumen := "Implementación por MSP de Unidad de Investigación Genética gratuita (ADN) en 360 días.", funcionesAsociadas := ["plazoUnidadGenetica360Dias2009", "unidadGeneticaEnPlazoDT7_2"] }
  , { unidadId := "disposicion-transitoria-octava-2", categoria := .regla_determinista, resumen := "Creación obligatoria por municipios de Juntas de Protección de Derechos en 180 días.", funcionesAsociadas := ["juntasMunicipalesEnPlazoDT8_2"] }
  ]

-- ============================================================================
-- 6. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cona_b5_fuga_impide_regimen_abierto_art383 :
    ∀ (tot cump : Dias), procedeRegimenAbiertoArt383 tot cump true = false := by
  intro tot cump
  rfl

theorem thm_cona_b5_visita_intima_exige_mayoria_edad_art412 :
    ∀ (e : Anios) (inst : Bool),
      e.valor ≤ 18 → habilitadoVisitaIntimaArt412 e inst = false := by
  intro e inst he
  unfold habilitadoVisitaIntimaArt412 edadMinimaVisitaIntimaArt412
  have hf : decide (e.valor > 18) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hf]

theorem thm_cona_b5_nocturna_prohibida_en_visitas_art410 :
    ∀ (h : Bool), horarioVisitaPermitidoArt410 h true = false := by
  intro h
  unfold horarioVisitaPermitidoArt410
  simp

theorem thm_cona_b5_menor_60pct_no_accede_semiabierto_art382 :
    ∀ (tot cump : Dias) (inc : Bool),
      tot.valor > 0 →
      cump.valor * 10000 < tot.valor * 6000 →
      procedeRegimenSemiabiertoArt382 tot cump inc = false := by
  intro tot cump inc _ hlt
  unfold procedeRegimenSemiabiertoArt382 porcentajeAccesoSemiabiertoBpsArt382
  have hf : decide (cump.valor * 10000 ≥ tot.valor * 6000) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hf]

theorem thm_cona_b5_sancion_grave_no_restringe_leves_art419 :
    ∀ (s : SancionDisciplinariaCentroArt419),
      sancionAdecuadaGravedadArt419 .grave s = true := by
  intro s
  cases s <;> rfl

theorem thm_cona_b5_delito_sexual_exige_educacion_sexual_art385 :
    ∀ (p : Anios) (m : MedidaSocioeducativaGeneralArt385) (d : Meses),
      medidaDelitoEnRangoArt385 p m d true false = false := by
  intro p m d
  rfl

-- ============================================================================
-- 7. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura total
-- ============================================================================

example :
    asistenciaPostCumplimientoActivaArt375 true true true = true ∧
    convenioCumplimientoValidoArt376 true true = true ∧
    organismoTecnicoDiferenciadoArt377 true true = true ∧
    esMedidaNoPrivativaArt378 .libertadAsistida = true ∧
    esMedidaPrivativaArt379 .internamientoInstitucional = true ∧
    transicionRegimenPermitidaArt380 .cerrado .semiabierto true true = true ∧
    transicionRegimenPermitidaArt380 .cerrado .abierto true true = false ∧
    esRegimenCerradoArt381 .cerrado true = true ∧
    procedeRegimenSemiabiertoArt382 ⟨10000⟩ ⟨5999⟩ false = false ∧
    procedeRegimenSemiabiertoArt382 ⟨10000⟩ ⟨6000⟩ false = true ∧
    procedeRegimenSemiabiertoArt382 ⟨10000⟩ ⟨6001⟩ false = true ∧
    procedeRegimenAbiertoArt383 ⟨10000⟩ ⟨7999⟩ false = false ∧
    procedeRegimenAbiertoArt383 ⟨10000⟩ ⟨8000⟩ false = true ∧
    procedeRegimenAbiertoArt383 ⟨10000⟩ ⟨8001⟩ false = true ∧
    medidaContravencionValidaArt384 true false ⟨0⟩ ⟨0⟩ = false ∧
    medidaContravencionValidaArt384 true false ⟨1⟩ ⟨0⟩ = true ∧
    medidaContravencionValidaArt384 true false ⟨2⟩ ⟨0⟩ = true ∧
    medidaContravencionValidaArt384 true false ⟨3⟩ ⟨0⟩ = true ∧
    medidaContravencionValidaArt384 true false ⟨4⟩ ⟨0⟩ = false ∧
    medidaContravencionValidaArt384 true true ⟨0⟩ ⟨0⟩ = false ∧
    medidaContravencionValidaArt384 true true ⟨0⟩ ⟨1⟩ = true ∧
    medidaContravencionValidaArt384 true true ⟨0⟩ ⟨99⟩ = true ∧
    medidaContravencionValidaArt384 true true ⟨0⟩ ⟨100⟩ = true ∧
    medidaContravencionValidaArt384 true true ⟨0⟩ ⟨101⟩ = false := by
  decide

example :
    medidaDelitoEnRangoArt385 ⟨4⟩ .reglasConducta ⟨1⟩ false false = true ∧
    medidaDelitoEnRangoArt385 ⟨5⟩ .reglasConducta ⟨6⟩ false false = true ∧
    medidaDelitoEnRangoArt385 ⟨5⟩ .reglasConducta ⟨7⟩ false false = false ∧
    medidaDelitoEnRangoArt385 ⟨5⟩ .orientacionApoyoFamiliar ⟨2⟩ false false = false ∧
    medidaDelitoEnRangoArt385 ⟨5⟩ .orientacionApoyoFamiliar ⟨3⟩ false false = true ∧
    medidaDelitoEnRangoArt385 ⟨5⟩ .orientacionApoyoFamiliar ⟨6⟩ false false = true ∧
    medidaDelitoEnRangoArt385 ⟨5⟩ .libertadAsistida ⟨2⟩ false false = false ∧
    medidaDelitoEnRangoArt385 ⟨5⟩ .libertadAsistida ⟨3⟩ false false = true ∧
    medidaDelitoEnRangoArt385 ⟨5⟩ .libertadAsistida ⟨12⟩ false false = true ∧
    medidaDelitoEnRangoArt385 ⟨5⟩ .libertadAsistida ⟨13⟩ false false = false ∧
    medidaDelitoEnRangoArt385 ⟨6⟩ .reglasConducta ⟨3⟩ false false = false ∧
    medidaDelitoEnRangoArt385 ⟨6⟩ .internamientoDomiciliario ⟨5⟩ false false = false ∧
    medidaDelitoEnRangoArt385 ⟨6⟩ .internamientoDomiciliario ⟨6⟩ false false = true ∧
    medidaDelitoEnRangoArt385 ⟨10⟩ .internamientoSemiabierto ⟨5⟩ false false = false ∧
    medidaDelitoEnRangoArt385 ⟨10⟩ .internamientoSemiabierto ⟨6⟩ false false = true ∧
    medidaDelitoEnRangoArt385 ⟨10⟩ .internamientoSemiabierto ⟨24⟩ false false = true ∧
    medidaDelitoEnRangoArt385 ⟨10⟩ .internamientoSemiabierto ⟨25⟩ false false = false ∧
    medidaDelitoEnRangoArt385 ⟨10⟩ .internamientoInstitucional ⟨11⟩ false false = false ∧
    medidaDelitoEnRangoArt385 ⟨10⟩ .internamientoInstitucional ⟨12⟩ false false = true ∧
    medidaDelitoEnRangoArt385 ⟨10⟩ .internamientoInstitucional ⟨48⟩ false false = true ∧
    medidaDelitoEnRangoArt385 ⟨10⟩ .internamientoInstitucional ⟨49⟩ false false = false ∧
    medidaDelitoEnRangoArt385 ⟨11⟩ .internamientoSemiabierto ⟨12⟩ false false = false ∧
    medidaDelitoEnRangoArt385 ⟨11⟩ .internamientoInstitucional ⟨47⟩ false false = false ∧
    medidaDelitoEnRangoArt385 ⟨11⟩ .internamientoInstitucional ⟨48⟩ false false = true ∧
    medidaDelitoEnRangoArt385 ⟨11⟩ .internamientoInstitucional ⟨96⟩ false false = true ∧
    medidaDelitoEnRangoArt385 ⟨11⟩ .internamientoInstitucional ⟨97⟩ false false = false ∧
    seguimientoPosteriorGraveValidoArt385 ⟨5⟩ ⟨24⟩ = false ∧
    seguimientoPosteriorGraveValidoArt385 ⟨6⟩ ⟨23⟩ = true ∧
    seguimientoPosteriorGraveValidoArt385 ⟨6⟩ ⟨24⟩ = true ∧
    seguimientoPosteriorGraveValidoArt385 ⟨6⟩ ⟨25⟩ = false ∧
    seguimientoPosteriorGraveValidoArt385 ⟨7⟩ ⟨24⟩ = false := by
  decide

example :
    tramiteModificacionRegimenValidoArt386 true true true true true = true ∧
    conversionPorIncumplimientoArt387 true false = .procesoEvasionYCumplimientoSaldo ∧
    permanenciaMayorEdadEnCentroArt388 true true true = true ∧
    salidaEmergenteAutorizadaArt389 true false true = true ∧
    modeloAtencionIntegralValidoArt390 .ocupacionalLaboral ⟨14⟩ true = false ∧
    modeloAtencionIntegralValidoArt390 .ocupacionalLaboral ⟨15⟩ true = false ∧
    modeloAtencionIntegralValidoArt390 .ocupacionalLaboral ⟨16⟩ true = true ∧
    lugarCumplimientoMedidaArt391 true true false = true ∧
    registroDebeEliminarseArt392 true = true ∧
    clasificarSubseccionEtariaArt393 ⟨14⟩ = .menorDe15 ∧
    clasificarSubseccionEtariaArt393 ⟨15⟩ = .entre15Y18 ∧
    clasificarSubseccionEtariaArt393 ⟨16⟩ = .entre15Y18 ∧
    clasificarSubseccionEtariaArt393 ⟨18⟩ = .entre15Y18 ∧
    clasificarSubseccionEtariaArt393 ⟨19⟩ = .mayor18Hasta24 ∧
    clasificarSubseccionEtariaArt393 ⟨24⟩ = .mayor18Hasta24 ∧
    clasificarSubseccionEtariaArt393 ⟨25⟩ = .mayorDe24 ∧
    ubicacionCentroValidaArt393 false true = true ∧
    ingresoCentroValidoArt394 true false true = true ∧
    controlMedicoIngresoSalidaArt395 true true false false = true ∧
    intervencionSeguridadCentroValidaArt396 true false false false = true ∧
    actuacionInspectorEducadorArt397 true true true = true ∧
    solicitudYRecursoTrasladoValidoArt398 .cercaniaFamiliar false true = true ∧
    esCriterioSeguridadCentroArt399 .disciplinaFormativa = true ∧
    requierePlanIndividualArt400 true true = true ∧
    esProgramaValidoCentroArt401 .educacionBasicaSuperior = true ∧
    reporteProgresoEnPlazoArt402 ⟨2⟩ true = true ∧
    reporteProgresoEnPlazoArt402 ⟨3⟩ true = true ∧
    reporteProgresoEnPlazoArt402 ⟨4⟩ true = false := by
  decide

example :
    informacionEgresoCompletaArt403 true true = true ∧
    controlDisciplinarioValidoArt404 true true true = true ∧
    atencionMultidisciplinariaActivaArt405 true true true true = true ∧
    debeComunicarFiscaliaArt406 true = true ∧
    garantiaRegimenVisitasArt407 true true = true ∧
    visitaAutorizadaPorAdolescenteArt408 false = true ∧
    condicionesVisitaValidasArt409 true true true = true ∧
    horarioVisitaPermitidoArt410 true false = true ∧
    ingresoObjetoPermitidoArt411 false false false = true ∧
    habilitadoVisitaIntimaArt412 ⟨17⟩ true = false ∧
    habilitadoVisitaIntimaArt412 ⟨18⟩ true = false ∧
    habilitadoVisitaIntimaArt412 ⟨19⟩ true = true ∧
    autoridadDisciplinariaCompetenteArt413 true = true ∧
    medidaUrgentePreventivaValidaArt414 false true = true ∧
    cumpleObligacionesCentroArt415 .cumplirNormasConstitucionYLey true = true ∧
    esFaltaSancionableArt416 .leve = true ∧
    clasificarFaltaLeveArt417 .interferirConteo = .leve ∧
    clasificarFaltaGraveArt418 .participarEnRinas = .grave ∧
    sancionAdecuadaGravedadArt419 .leve .amonestacion = true ∧
    sancionAdecuadaGravedadArt419 .leve .restriccionLlamadasTelefonicas = false ∧
    procedimientoDisciplinarioValidoArt420 1 1 23 true true = false ∧
    procedimientoDisciplinarioValidoArt420 1 1 24 true true = true ∧
    procedimientoDisciplinarioValidoArt420 1 1 25 true true = true ∧
    protocoloAnteFugaValidoArt422 true true true true = true ∧
    aplicaCOIPSupletorioArt423 false true = true ∧
    prevencionReclutamientoObligatoriaArt424 true true = true ∧
    supervisionPrevencionDelincuenciaOrganizadaArt425 true true = true ∧
    normaDerogadaPorArt426 true = true := by
  decide

example :
    incorporacionMinistrosEnPlazoDT1 ⟨59⟩ true = true ∧
    incorporacionMinistrosEnPlazoDT1 ⟨60⟩ true = true ∧
    incorporacionMinistrosEnPlazoDT1 ⟨61⟩ true = false ∧
    traspasoPresidentesEnPlazoDT2 ⟨60⟩ true = true ∧
    integracionOficinaTecnicaDT3 ⟨60⟩ true = true ∧
    traspasoAdministrativoEnPlazoDT4 ⟨60⟩ true = true ∧
    conservacionSedeYRegimenLOFJ_DT5 true true = true ∧
    transferenciaPresupuestariaEnPlazoDT6 ⟨89⟩ = true ∧
    transferenciaPresupuestariaEnPlazoDT6 ⟨90⟩ = true ∧
    transferenciaPresupuestariaEnPlazoDT6 ⟨91⟩ = false ∧
    integracionJuzgadosCNJEnPlazoDT7 ⟨60⟩ = true ∧
    capacitacionObligatoriaDT8 true = true ∧
    conformacionCNNAEnPlazoDT9 ⟨90⟩ = true ∧
    adecuacionOrganismosEnPlazoDT10 ⟨17⟩ false = true ∧
    adecuacionOrganismosEnPlazoDT10 ⟨18⟩ false = true ∧
    adecuacionOrganismosEnPlazoDT10 ⟨19⟩ false = false ∧
    leyAplicableCausaTransitoriaDT11 true true = true ∧
    registroEntidadAtencionEnPlazoDT12 ⟨29⟩ true = true ∧
    registroEntidadAtencionEnPlazoDT12 ⟨30⟩ true = true ∧
    registroEntidadAtencionEnPlazoDT12 ⟨31⟩ true = false ∧
    visitaControlLegalidadCentrosDT13 ⟨60⟩ = true ∧
    reajustePensionesAnterioresDT14 ⟨30⟩ = true ∧
    edicionEscolarEnPlazoDT15 ⟨1⟩ true = true ∧
    edicionEscolarEnPlazoDT15 ⟨2⟩ true = false ∧
    vigenteTrasVacatioLegisDF ⟨179⟩ = false ∧
    vigenteTrasVacatioLegisDF ⟨180⟩ = true ∧
    vigenteTrasVacatioLegisDF ⟨181⟩ = true ∧
    destinoMultasCuentaUnicaDG1 false true = true ∧
    notificacionInhabilidadDeudorDG2 true true = true ∧
    tablaPensionesEnPlazoDT1_2 ⟨60⟩ true = true ∧
    programaMejoramientoEnPlazoDT2_2 ⟨90⟩ true = true ∧
    formularioUnicoEnPlazoDT3_2 ⟨30⟩ = true ∧
    accesoAutomatizadoSRIEnPlazoDT4_2 ⟨119⟩ true = true ∧
    accesoAutomatizadoSRIEnPlazoDT4_2 ⟨120⟩ true = true ∧
    accesoAutomatizadoSRIEnPlazoDT4_2 ⟨121⟩ true = false ∧
    pensionProvisionalAutomaticaDT5_2 false true = true ∧
    pensionCumpleMinimoTablaDT6_2 ⟨10000⟩ ⟨10000⟩ = true ∧
    pensionCumpleMinimoTablaDT6_2 ⟨9999⟩ ⟨10000⟩ = false ∧
    unidadGeneticaEnPlazoDT7_2 ⟨359⟩ true = true ∧
    unidadGeneticaEnPlazoDT7_2 ⟨360⟩ true = true ∧
    unidadGeneticaEnPlazoDT7_2 ⟨361⟩ true = false ∧
    juntasMunicipalesEnPlazoDT8_2 ⟨180⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoNinezAdolescencia.Bloque05
