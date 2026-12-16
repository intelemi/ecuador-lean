import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque03

Formalización granular integral de las 110 unidades del Bloque03 del
**Código Civil** (`codigo-civil`, Arts. 227–333):
- Unión de hecho: continuación como sociedad conyugal, administración y sucesión (Arts. 227–232)
- Filiación, presunción de paternidad de 180 días, impugnación, ADN y denuncia de 30 días (Arts. 233–264)
- Derechos y obligaciones entre padres e hijos (Arts. 265–282; Art. 266 inconstitucional)
- Patria potestad, peculios, administración de bienes y emancipación a 18 años o condena de 4 años (Arts. 283–313)
- Adopción: minoridad hasta 21 años, edad >30, diferencia ≥14 y excepción ≥40, consentimiento a 18 (Arts. 314–330)
- Pruebas del estado civil (Arts. 331–333)

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque03

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-civil"
def codigoPadre : String := "CodigoCivil"
def bloqueId : String := "Bloque03"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-227", "art-228", "art-229", "art-230", "art-231", "art-232", "art-233", "art-233-a"
  , "art-234", "art-235", "art-236", "art-237", "art-238", "art-239", "art-240", "art-241"
  , "art-242", "art-242-a", "art-242-b", "art-243", "art-244", "art-245", "art-246", "art-247"
  , "art-248", "art-249", "art-250", "art-251", "art-252", "art-253", "art-254", "art-255"
  , "art-256", "art-257", "art-258", "art-259", "art-260", "art-261", "art-262", "art-263"
  , "art-264", "art-265", "art-266", "art-267", "art-268", "art-269", "art-270", "art-271"
  , "art-272", "art-273", "art-274", "art-275", "art-276", "art-277", "art-278", "art-279"
  , "art-280", "art-281", "art-282", "art-283", "art-284", "art-285", "art-286", "art-287"
  , "art-288", "art-289", "art-290", "art-291", "art-292", "art-293", "art-294", "art-295"
  , "art-296", "art-297", "art-298", "art-299", "art-300", "art-301", "art-302", "art-303"
  , "art-304", "art-305", "art-306", "art-307", "art-308", "art-309", "art-310", "art-311"
  , "art-312", "art-313", "art-314", "art-315", "art-316", "art-317", "art-318", "art-319"
  , "art-320", "art-321", "art-322", "art-323", "art-324", "art-325", "art-326", "art-327"
  , "art-328", "art-329", "art-330", "art-331", "art-332", "art-333"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive LegitimadoImpugnacionArt233a where
  | verdaderoPadreOMadre
  | hijo
  | progenitorRegistrado
  | perjudicadoSucesion
  deriving DecidableEq, Repr, BEq

inductive FormaReconocimientoArt249 where
  | escrituraPublica
  | declaracionJudicial
  | actoTestamentario
  | instrumentoPrivadoReconocido
  | declaracionInscripcionNacimiento
  | actaMatrimonial
  deriving DecidableEq, Repr, BEq

inductive DestinatarioGastosCrianzaArt273 where
  | sociedadConyugal
  | bienesPropiosHijo
  | ambosPadresProporcional
  deriving DecidableEq, Repr, BEq

inductive EstatusPatriaPotestadArt283 where
  | hijoDeFamilia
  | emancipado
  deriving DecidableEq, Repr, BEq

inductive TipoPeculioArt285 where
  | profesionalOIndustrial
  | adventicioOrdinario
  | adventicioExtraordinario
  deriving DecidableEq, Repr, BEq

inductive ClaseEmancipacionArt308 where
  | voluntaria
  | legal
  | judicial
  deriving DecidableEq, Repr, BEq

inductive CausalEmancipacionLegalArt310 where
  | muertePadreSinMadre
  | posesionBienesAusente
  | mayoriaDieciochoAnios
  deriving DecidableEq, Repr, BEq

inductive CausalEmancipacionJudicialArt311 where
  | maltratoHabitualGrave
  | abandonoHijo
  | depravacionIncapacitante
  | condenaReclusionCuatroAniosOMas
  deriving DecidableEq, Repr, BEq

inductive CausalRevocacionEmancipacionArt313 where
  | conductaInmoralVoluntaria
  | regresoPadreAusenteEnMenorEdad
  deriving DecidableEq, Repr, BEq

structure EstadoCivilDefinicionArt331 where
  habilitaEjercerDerechos : Bool
  habilitaContraerObligaciones : Bool
  deriving DecidableEq, Repr, BEq

inductive TipoEstadoCivilArt332 where
  | casado
  | divorciado
  | viudo
  | unionDeHecho
  | padreOHijo
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 227 CC: por matrimonio entre convivientes la sociedad de bienes continúa como sociedad conyugal. -/
def sociedadBienesContinuaComoConyugalArt227
    (existenConvivientesConSociedad contraenMatrimonio : Bool) : Bool :=
  existenConvivientesConSociedad && contraenMatrimonio

/-- Art. 228 CC: deber mutuo de los convivientes de suministrarse lo necesario y contribuir al hogar común. -/
def convivienteDebeContribuirHogarArt228 (esConvivienteVigente tienePosibilidades : Bool) : Bool :=
  esConvivienteVigente && tienePosibilidades

/-- Art. 230 CC: administración ordinaria corresponde al conviviente autorizado por instrumento público o inscripción. -/
def administraSociedadBienesArt230
    (autorizadoInstrumentoPublico autorizadoAlInscribirUnion : Bool) : Bool :=
  autorizadoInstrumentoPublico || autorizadoAlInscribirUnion

/-- Art. 231 CC: aplicación al conviviente sobreviviente de las reglas de sucesión intestada y porción conyugal. -/
def aplicaReglasSucesionConyugeAConvivienteArt231
    (unionDeHechoVigenteAlFallecer esSobreviviente : Bool) : Bool :=
  unionDeHechoVigenteAlFallecer && esSobreviviente

/-- Art. 232 CC: derecho de convivientes en unión de hecho legal a Seguro Social, subsidio familiar y beneficios sociales. -/
def beneficiosSocialesUnionDeHechoArt232 (unionDeHechoConformeALey : Bool) : Bool :=
  unionDeHechoConformeALey

/-- Art. 233 CC: presunción de concepción matrimonial tras expirar 180 días subsiguientes al matrimonio (derrotable por ADN). -/
def diasMinimosConcepcionMatrimonioArt233 : Dias := ⟨180⟩

def presuncionPaternidadPost180DiasArt233
    (diasDesdeMatrimonioOUnion : Dias) (unionReuneRequisitos adnExcluyePaternidad : Bool) : Bool :=
  unionReuneRequisitos &&
  decide (diasDesdeMatrimonioOUnion.valor > diasMinimosConcepcionMatrimonioArt233.valor) &&
  !adnExcluyePaternidad

/-- Art. 233-A CC: legitimación activa para impugnar filiación y plazo de 180 días para perjudicados en sucesión. -/
def plazoImpugnacionSucesoriaDiasArt233a : Dias := ⟨180⟩

def accionImpugnacionFiliacionProcedeArt233a
    (legitimado : LegitimadoImpugnacionArt233a) (diasDesdeDefuncion : Dias) : Bool :=
  match legitimado with
  | .perjudicadoSucesion => decide (diasDesdeDefuncion.valor ≤ plazoImpugnacionSucesoriaDiasArt233a.valor)
  | _ => true

/-- Art. 242 CC: presunción durante el juicio e indemnización de perjuicios al declararse no paternidad. -/
def indemnizacionPorFalsaPaternidadArt242
    (declaradoJudicialmenteNoPadre sufrioPerjuicio : Bool) : Bool :=
  declaradoJudicialmenteNoPadre && sufrioPerjuicio

/-- Art. 242-A CC: inadmisibilidad de reconocimiento voluntario que contradiga filiación existente. -/
def reconocimientoVoluntarioAdmisibleArt242a (existeFiliacionPreviaContradictoria : Bool) : Bool :=
  !existeFiliacionPreviaContradictoria

/-- Art. 242-B CC: validez del reconocimiento de hijo fallecido sin conferir derechos en sucesión intestada al declarante. -/
def efectosReconocimientoPostumoArt242b (hijoFallecido reconoceVoluntariamente : Bool) : Bool :=
  hijoFallecido && reconoceVoluntariamente

def declaranteHeredaIntestadoPostumoArt242b (_reconocimientoPostumo : Bool) : Bool :=
  false

/-- Art. 243 CC: denuncia de embarazo por viuda dentro de 30 días subsiguientes al conocimiento de la muerte del marido. -/
def plazoDenunciaEmbarazoDiasArt243 : Dias := ⟨30⟩

def denunciaEmbarazoEnPlazoArt243 (diasDesdeConocimientoMuerte : Dias) : Bool :=
  decide (diasDesdeConocimientoMuerte.valor ≤ plazoDenunciaEmbarazoDiasArt243.valor)

/-- Art. 244 CC: asignación de subsistencia y parto sin obligación de restitución salvo mala fe o no paternidad del marido. -/
def debeRestituirAsignacionPostumoArt244 (proboMalaFe proboHijoNoDelMarido : Bool) : Bool :=
  proboMalaFe || proboHijoNoDelMarido

/-- Art. 245 CC: conflicto de paternidad por nuevas nupcias se resuelve por examen comparativo de ADN. -/
def resolucionDobleMatrimonioADNArt245
    (pasoAOtrasNupcias existeDudaFiliacion cuentaConExamenADN : Bool) : Bool :=
  pasoAOtrasNupcias && existeDudaFiliacion && cuentaConExamenADN

/-- Art. 246 CC: presunción por nacimiento dentro de matrimonio aún antes de 180 días y requisitos del laboratorio de ADN. -/
def laboratorioADNValidoArt246
    (peritosCalificadosCJ esLaboratorioPrivado tienePermisoSalud : Bool) : Bool :=
  peritosCalificadosCJ && (!esLaboratorioPrivado || tienePermisoSalud)

def presuncionNacimientoEnMatrimonioArt246
    (nacioDentroMatrimonio reclamoConADNValido : Bool) : Bool :=
  nacioDentroMatrimonio && !reclamoConADNValido

/-- Art. 247 CC: reconocimiento voluntario de hijos extramatrimoniales o en el vientre (regla Art. 63). -/
def reconocimientoHijoYNasciturusValidoArt247
    (nacidoFueraMatrimonio enVientreConNacimientoVivo : Bool) : Bool :=
  nacidoFueraMatrimonio || enVientreConNacimientoVivo

/-- Art. 248 CC: carácter libre, voluntario e irrevocable del reconocimiento. -/
def reconocimientoEsIrrevocableArt248 (actoLibreYVoluntario : Bool) : Bool :=
  actoLibreYVoluntario

/-- Art. 249 CC: formas válidas de reconocimiento y prohibición de revelar identidad del otro progenitor cuando reconoce uno solo. -/
def actoReconocimientoValidoArt249
    (_forma : FormaReconocimientoArt249) (soloUnoReconoce expresaOtroProgenitor : Bool) : Bool :=
  !(soloUnoReconoce && expresaOtroProgenitor)

/-- Art. 250 CC: impugnación de reconocimiento por hijo/interesado, o por reconociente solo por vicio de validez (no falta biológica sin verdad biológica). -/
def impugnacionReconocimientoProcedeArt250
    (esReconociente faltaRequisitoValidez soloAlegaFaltaConsanguineaSinVerdadBiologica : Bool) : Bool :=
  if esReconociente then faltaRequisitoValidez
  else !soloAlegaFaltaConsanguineaSinVerdadBiologica

/-- Art. 252 CC: acción judicial para declarar filiación de quien no fue reconocido voluntariamente. -/
def puedePedirDeclaracionJudicialFiliacionArt252 (fueReconocidoVoluntariamente : Bool) : Bool :=
  !fueReconocidoVoluntariamente

/-- Art. 255 CC: legitimación e imprescriptibilidad de la acción de investigación de paternidad o maternidad. -/
def accionInvestigacionFiliacionProcedeArt255
    (esHijoODescendiente esRepresentanteLegal : Bool) : Bool :=
  esHijoODescendiente || esRepresentanteLegal

/-- Art. 258 CC: negativa del demandado a someterse al examen de ADN dispuesto por el juez presume de hecho la filiación. -/
def presuncionFiliacionPorNegativaADNArt258
    (ordenadoPorJuez negativaDemandado : Bool) : Bool :=
  ordenadoPorJuez && negativaDemandado

/-- Art. 259 CC: investigación de maternidad improcedente contra mujer casada sin sentencia previa de no paternidad del marido. -/
def investigacionMaternidadAdmisibleArt259
    (esHijo demandadaEsCasada maridoTieneSentenciaNoPadre : Bool) : Bool :=
  esHijo && (!demandadaEsCasada || maridoTieneSentenciaNoPadre)

/-- Art. 267 CC: derecho de demás ascendientes al socorro filial ante falta o insuficiencia de inmediatos descendientes. -/
def ascendientesTienenDerechoSocorroArt267
    (inexistenciaDescendientesInmediatos insuficienciaDescendientesInmediatos : Bool) : Bool :=
  inexistenciaDescendientesInmediatos || insuficienciaDescendientesInmediatos

/-- Art. 268 CC: cuidado personal de crianza y educación corresponde de consuno a padres o sobreviviente. -/
def titularCuidadoPersonalHijosArt268 (ambosPadresVivos unPadreSobreviviente : Bool) : Bool :=
  ambosPadresVivos || unPadreSobreviviente

/-- Art. 269 CC: atribución judicial del cuidado personal a persona idónea (prefiriendo consanguíneos/ascendientes) por inhabilidad o interés superior. -/
def cuidadoPersonalATerceroIdoneoArt269
    (inhabilidadFisicaGraveAmbos contrarioInteresSuperior personaEsIdonea : Bool) : Bool :=
  (inhabilidadFisicaGraveAmbos || contrarioInteresSuperior) && personaEsIdonea

/-- Art. 270 CC: aplicación durante el juicio de divorcio de la regla de cuidado personal del Art. 269. -/
def aplicaCuidadoTercerosEnDivorcioArt270 (enJuicioDivorcio cumpleSupuestosArt269 : Bool) : Bool :=
  enJuicioDivorcio && cumpleSupuestosArt269

/-- Art. 271 CC: procedimiento breve y sumario oyendo a los parientes para resoluciones de cuidado. -/
def resolucionCuidadoProcedimientoValidoArt271 (breveYSumario oyoAParientes : Bool) : Bool :=
  breveYSumario && oyoAParientes

/-- Art. 272 CC: prohibición de vedar visitas al padre o madre privado del cuidado personal. -/
def derechoVisitasPadreNoCustodioArt272 (esPadreOMadreSinCuidado : Bool) : Bool :=
  esPadreOMadreSinCuidado

/-- Art. 273 CC: origen de gastos de crianza, educación y establecimiento según filiación y bienes del hijo. -/
def origenGastosCrianzaArt273
    (hijoTieneBienesPropiosNecesarios padresCasados : Bool) : DestinatarioGastosCrianzaArt273 :=
  if hijoTieneBienesPropiosNecesarios then .bienesPropiosHijo
  else if padresCasados then .sociedadConyugal
  else .ambosPadresProporcional

/-- Art. 274 CC: muerto uno de los padres, gastos de crianza corresponden al sobreviviente. -/
def gastosCrianzaPorSobrevivienteArt274 (fallecioUnoDeLosPadres hijoSinBienesPropios : Bool) : Bool :=
  fallecioUnoDeLosPadres && hijoSinBienesPropios

/-- Art. 275 CC: revocación o modificación de resoluciones judiciales al cesar causa o sobrevenir motivo justo. -/
def resolucionCuidadoModificableArt275 (cesoCausaOriginal sobrevinoMotivoJusto : Bool) : Bool :=
  cesoCausaOriginal || sobrevinoMotivoJusto

/-- Art. 276 CC: obligación subsidiaria conjunta de abuelos por falta o insuficiencia de padres. -/
def obligacionAlimentariaAbuelosArt276
    (hijoCareceBienes faltaOInsuficienciaPadres : Bool) : Bool :=
  hijoCareceBienes && faltaOInsuficienciaPadres

/-- Art. 277 CC: presunción de autorización por suministraciones urgentes a menor ausente y límite/cesación por omisión de aviso. -/
def suministracionUrgenteValidaArt277
    (urgenteNecesidad dioNoticiaPronto malaConductaOAusenciaSinPermiso soloFueronSubsistenciaFisica : Bool) : Bool :=
  urgenteNecesidad && dioNoticiaPronto &&
  (!malaConductaOAusenciaSinPermiso || soloFueronSubsistenciaFisica)

/-- Art. 278 CC: dirección de educación por padres sin facultad para obligar a tomar estado o casarse contra su voluntad. -/
def direccionEducacionLicitaArt278 (obligaTomarEstadoOCasarse : Bool) : Bool :=
  !obligaTomarEstadoOCasarse

/-- Art. 279 CC: cesación de atribuciones educativas por mala conducta (pasa al otro padre o a tercero con anuencia de guardador). -/
def pierdeAtribucionEducativaArt279 (privadoPorMalaConducta : Bool) : Bool :=
  privadoPorMalaConducta

/-- Art. 280 CC: pérdida de derechos paternos respecto del hijo llevado a casa de expósitos o abandonado. -/
def perdidaDerechosPorAbandonoArt280 (llevadoAExpositos oAbandonado : Bool) : Bool :=
  llevadoAExpositos || oAbandonado

/-- Art. 281 CC: privación de derechos a padres que dieron motivo a separación judicial del hijo salvo revocación. -/
def privacionDerechosPorSeparacionJudicialArt281
    (separadoPorMalaConducta providenciaRevocada : Bool) : Bool :=
  separadoPorMalaConducta && !providenciaRevocada

/-- Art. 282 CC: devolución de hijo abandonado criado por tercero según conveniencia judicial y posible pago de costas. -/
def devolucionHijoAbandonadoProcedeArt282
    (acudioAJuezCompetente juezEstimaConveniente : Bool) : Bool :=
  acudioAJuezCompetente && juezEstimaConveniente

/-- Art. 283 CC: estatus de patria potestad (hijo de familia vs emancipado). -/
def estatusPatriaPotestadArt283 (estaEmancipado : Bool) : EstatusPatriaPotestadArt283 :=
  if estaEmancipado then .emancipado else .hijoDeFamilia

/-- Art. 284 CC: exclusión de patria potestad en actos ejecutados en razón de empleo o cargo público del hijo. -/
def patriaPotestadAplicaActoArt284 (actoEnRazonDeCargoPublico : Bool) : Bool :=
  !actoEnRazonDeCargoPublico

/-- Art. 285 CC: usufructo legal del padre/sociedad conyugal excluido en peculio profesional o adventicio extraordinario. -/
def tieneUsufructoLegalArt285 (peculio : TipoPeculioArt285) : Bool :=
  match peculio with
  | .adventicioOrdinario => true
  | .profesionalOIndustrial => false
  | .adventicioExtraordinario => false

/-- Art. 286 CC: vigencia del usufructo legal únicamente hasta la emancipación del hijo. -/
def vigenciaUsufructoLegalArt286 (hijoEmancipado : Bool) : Bool :=
  !hijoEmancipado

/-- Art. 287 CC: exención de fianza o caución para los padres en razón del usufructo legal. -/
def requiereFianzaUsufructoLegalArt287 (_porUsufructoLegal : Bool) : Bool :=
  false

/-- Art. 288 CC: hijo de familia considerado mayor de edad para administración y goce de su peculio profesional o industrial. -/
def capacidadPeculioProfesionalArt288 (esPeculioProfesionalOIndustrial : Bool) : Bool :=
  esPeculioProfesionalOIndustrial

/-- Art. 289 CC: administración paterna de bienes con usufructo legal salvo condición excluyente o incapacidad/indignidad/desheredamiento. -/
def padresAdministranBienesHijoArt289
    (tieneUsufructoLegal condicionNoAdministrar pasoPorIncapacidadOIndignidad : Bool) : Bool :=
  tieneUsufructoLegal && !condicionNoAdministrar && !pasoPorIncapacidadOIndignidad

/-- Art. 290 CC: separación independiente entre privación de administración y privación de usufructo salvo texto expreso. -/
def condicionNoAdministrarPrivaUsufructoArt290 (expresoPorDonanteOTestador : Bool) : Bool :=
  expresoPorDonanteOTestador

/-- Art. 291 CC: exención de inventario solemne hasta nuevas nupcias, manteniéndose deber de descripción circunstanciada. -/
def requiereInventarioSolemnePadreArt291
    (pasaAOtrasNupcias cumpleDescripcionCircunstanciada : Bool) : Bool :=
  pasaAOtrasNupcias || !cumpleDescripcionCircunstanciada

/-- Art. 292 CC: responsabilidad hasta culpa leve sobre propiedad y frutos (si solo administra) o solo propiedad (si tiene usufructo). -/
def respondePorFrutosAdemasDePropiedadArt292 (tieneAdministracion tieneUsufructo : Bool) : Bool :=
  tieneAdministracion && !tieneUsufructo

/-- Art. 293 CC: pérdida de administración por dolo, grave negligencia habitual o suspensión judicial de patria potestad. -/
def pierdeAdministracionBienesHijoArt293
    (culpableDoloONegligenciaHabitual patriaPotestadSuspensa : Bool) : Bool :=
  culpableDoloONegligenciaHabitual || patriaPotestadSuspensa

/-- Art. 294 CC: traslado de administración (y usufructo si pasa al otro progenitor) o designación de curador. -/
def otroPadreAsumeAdminYUsufructoArt294 (otroPadreNoImpedido : Bool) : Bool :=
  otroPadreNoImpedido

/-- Art. 295 CC: contratos no autorizados obligan solo peculio profesional; prohibido crédito/fiado fuera del giro sin autorización escrita. -/
def actoSinAutorizacionObligaIntegroArt295
    (dentroPeculioProfesional esCreditoOFiadoFueraDeGiro tieneAutorizacionEscrita : Bool) : Bool :=
  dentroPeculioProfesional && (!esCreditoOFiadoFueraDeGiro || tieneAutorizacionEscrita)

/-- Art. 296 CC: actos fuera de peculio profesional autorizados/ratificados por escrito obligan directamente al padre/madre. -/
def actoAutorizadoObligaDirectoAPadresArt296 (autorizadoORatificadoPorEscrito : Bool) : Bool :=
  autorizadoORatificadoPorEscrito

/-- Art. 297 CC: prohibición de enajenar o hipotecar bienes raíces del hijo (aún peculio profesional) sin autorización judicial. -/
def enajenacionRaizHijoValidaArt297 (autorizacionJuezConConocimiento : Bool) : Bool :=
  autorizacionJuezConConocimiento

/-- Art. 298 CC: donación, arriendo largo plazo y aceptación/repudiación de herencia del hijo sujetos a límites de guardadores. -/
def actoDisposicionBienesHijoValidoArt298 (cumpleLimitesTutoresYCuradores : Bool) : Bool :=
  cumpleLimitesTutoresYCuradores

/-- Art. 299 CC: obligación de pedir venia judicial en la demanda del hijo contra el padre o la madre. -/
def demandaHijoContraPadresAdmisibleArt299 (pidioVeniaAlJuez : Bool) : Bool :=
  pidioVeniaAlJuez

/-- Art. 300 CC: representación del hijo actor en juicio civil contra tercero o designación de curador para la litis. -/
def hijoActorPuedeComparecerArt300
    (representadoPorPadreOMadre juezSuplioConCuradorLitis : Bool) : Bool :=
  representadoPorPadreOMadre || juezSuplioConCuradorLitis

/-- Art. 301 CC: emplazamiento al progenitor que ejerce patria potestad o curador para la litis en acciones contra el hijo. -/
def defensaHijoDemandadoValidaArt301
    (dirigidoAPadreConPatriaPotestad juezDesignoCuradorLitis : Bool) : Bool :=
  dirigidoAPadreConPatriaPotestad || juezDesignoCuradorLitis

/-- Art. 302 CC: acción penal contra hijo no requiere intervención paterna, subsistiendo obligación paterna de auxilios de defensa. -/
def procesoPenalRequiereIntervencionPaternaArt302 (_esProcesoPenal : Bool) : Bool :=
  false

def padreDebeSuministrarAuxilioDefensaArt302 (ejercePatriaPotestad : Bool) : Bool :=
  ejercePatriaPotestad

/-- Art. 304 CC: suspensión de patria potestad ordenada por juez con conocimiento de causa oyendo parientes. -/
def suspensionPatriaPotestadValidaArt304 (ordenJuezConocimiento oyoParientes : Bool) : Bool :=
  ordenJuezConocimiento && oyoParientes

/-- Art. 305 CC: reemplazo automático en la patria potestad por el otro progenitor no suspendido ni privado. -/
def reemplazoPatriaPotestadArt305 (terminoOSuspensoUno otroVigente : Bool) : Bool :=
  terminoOSuspensoUno && otroVigente

/-- Art. 306 CC: pérdida de patria potestad para el padre o madre que llevare vida disoluta. -/
def perdidaPatriaPotestadVidaDisolutaArt306 (llevaVidaDisoluta : Bool) : Bool :=
  llevaVidaDisoluta

/-- Art. 307 CC: en divorcio o separación la patria potestad sigue al cuidado, salvo acuerdo mutuo autorizado judicialmente. -/
def tienePatriaPotestadEnDivorcioArt307
    (tieneCuidadoPersonal acuerdoMutuoConAutorizacionJuez : Bool) : Bool :=
  tieneCuidadoPersonal || acuerdoMutuoConAutorizacionJuez

/-- Art. 308 CC: clasificación de la emancipación como fin de la patria potestad. -/
def extinguePatriaPotestadArt308 (_clase : ClaseEmancipacionArt308) : Bool :=
  true

/-- Art. 309 CC: emancipación voluntaria por instrumento público ante notario con declaración de padres y consentimiento del hijo adulto. -/
def emancipacionVoluntariaValidaArt309
    (instrumentoPublicoNotarial declaranPadres consienteHijoAdulto : Bool) : Bool :=
  instrumentoPublicoNotarial && declaranPadres && consienteHijoAdulto

/-- Art. 310 CC: causales taxativas de emancipación legal, incluida mayoría de edad a los 18 años. -/
def edadEmancipacionLegalAniosArt310 : Anios := ⟨18⟩

def emancipacionLegalSeProduceArt310
    (causal : CausalEmancipacionLegalArt310) (edadHijo : Anios) : Bool :=
  match causal with
  | .muertePadreSinMadre => true
  | .posesionBienesAusente => true
  | .mayoriaDieciochoAnios => decide (edadHijo.valor ≥ edadEmancipacionLegalAniosArt310.valor)

/-- Art. 311 CC: emancipación judicial por sentencia si ambos padres incurren en causal (incl. pena de 4+ años de reclusión sin efecto de indulto). -/
def penaMinimaEmancipacionJudicialAniosArt311 : Anios := ⟨4⟩

def emancipacionJudicialProcedeArt311
    (causal : CausalEmancipacionJudicialArt311) (penaReclusionAnios : Anios) (huboIndulto : Bool) : Bool :=
  match causal with
  | .condenaReclusionCuatroAniosOMas =>
    let _ := huboIndulto
    decide (penaReclusionAnios.valor ≥ penaMinimaEmancipacionJudicialAniosArt311.valor)
  | _ => true

/-- Art. 312 CC: donación/herencia bajo condición de emancipación priva de usufructo (y administración si se exige) y cumple condición. -/
def efectoCondicionEmancipacionArt312
    (condicionObtenerEmancipacion exigeNoAdministrar : Bool) : Bool :=
  condicionObtenerEmancipacion && exigeNoAdministrar

/-- Art. 313 CC: irrevocabilidad de emancipación salvo conducta inmoral en voluntaria (judicial) o regreso de ausente en menor edad (ministerio de ley). -/
def emancipacionRevocableArt313
    (causal : CausalRevocacionEmancipacionArt313) (esVoluntaria hijoSigueMenor : Bool) : Bool :=
  match causal with
  | .conductaInmoralVoluntaria => esVoluntaria && hijoSigueMenor
  | .regresoPadreAusenteEnMenorEdad => hijoSigueMenor

/-- Art. 314 CC: para efectos de adopción se considera menor de edad al que no cumple 21 años. -/
def edadLimiteMenorAdopcionAniosArt314 : Anios := ⟨21⟩

def esMenorParaAdopcionArt314 (edadAdoptado : Anios) : Bool :=
  decide (edadAdoptado.valor < edadLimiteMenorAdopcionAniosArt314.valor)

/-- Art. 315 CC: apellidos del adoptado, opción de retomar apellidos naturales al ser mayor y pérdida por terminación Art. 330. -/
def puedeRetomarApellidosNaturalesArt315
    (llegoAMayorEdad declaroAnteJuez adopcionTerminadaArt330 : Bool) : Bool :=
  (llegoAMayorEdad && declaroAnteJuez) || adopcionTerminadaArt330

/-- Art. 316 CC: requisitos del adoptante: capacidad legal, recursos indispensables, >30 años y diferencia ≥14 años con el adoptado. -/
def edadMinimaAdoptanteAniosArt316 : Anios := ⟨30⟩
def diferenciaMinimaEdadAdopcionAniosArt316 : Anios := ⟨14⟩

def adoptanteCumpleRequisitosArt316
    (legalmenteCapaz recursosIndispensables : Bool) (edadAdoptante edadAdoptado : Anios) : Bool :=
  legalmenteCapaz && recursosIndispensables &&
  decide (edadAdoptante.valor > edadMinimaAdoptanteAniosArt316.valor) &&
  decide (edadAdoptante.valor ≥ edadAdoptado.valor + diferenciaMinimaEdadAdopcionAniosArt316.valor)

/-- Art. 317 CC: guardador o exguardador no puede adoptar al pupilo hasta aprobación judicial y pago de cuentas. -/
def guardadorPuedeAdoptarPupiloArt317 (cuentasAprobadasJudicialmente cuentasPagadas : Bool) : Bool :=
  cuentasAprobadasJudicialmente && cuentasPagadas

/-- Art. 318 CC: célibes, viudos o divorciados solo adoptan mismo sexo, salvo ≥40 años de diferencia e informe favorable UTA-MBS. -/
def diferenciaEdadExcepcionAdopcionAniosArt318 : Anios := ⟨40⟩

def celibePuedeAdoptarArt318
    (mismoSexo informeFavorableUTA buenaSaludEIdoneidad : Bool) (edadAdoptante edadAdoptado : Anios) : Bool :=
  if mismoSexo then true
  else
    informeFavorableUTA && buenaSaludEIdoneidad &&
    decide (edadAdoptante.valor ≥ edadAdoptado.valor + diferenciaEdadExcepcionAdopcionAniosArt318.valor)

/-- Art. 319 CC: cónyuges adoptan indistintamente ambos sexos de común acuerdo considerando edad del marido para Art. 316. -/
def matrimonioPuedeAdoptarArt319 (comunAcuerdoConyuges maridoCumpleEdadArt316 : Bool) : Bool :=
  comunAcuerdoConyuges && maridoCumpleEdadArt316

/-- Art. 320 CC: prohibición de adopción por dos o más personas, salvo el caso de cónyuges del Art. 319. -/
def adopcionPorDosPersonasPermitidaArt319_320 (sonConyugesDeComunAcuerdo : Bool) : Bool :=
  sonConyugesDeComunAcuerdo

/-- Art. 321 CC: régimen de consentimiento; si el menor tiene más de 18 años basta su consentimiento escrito sin autorización de padres naturales. -/
def edadConsentimientoPropioAdopcionAniosArt321 : Anios := ⟨18⟩

def consentimientoAdopcionValidoArt321
    (edadAdoptado : Anios) (consienteAdoptadoPorEscrito consientenPadresORepresentante : Bool) : Bool :=
  if edadAdoptado.valor > edadConsentimientoPropioAdopcionAniosArt321.valor then
    consienteAdoptadoPorEscrito
  else
    consientenPadresORepresentante

/-- Art. 322 CC: competencia del Juez de la Niñez y Adolescencia de la jurisdicción del adoptante. -/
def juezAdopcionCompetenteArt322 (esJuezNinezJurisdiccionAdoptante : Bool) : Bool :=
  esJuezNinezJurisdiccionAdoptante

/-- Art. 323 CC: inscripción del fallo de adopción en el Registro Civil haciendo constar número de hijos del adoptante. -/
def inscripcionFalloAdopcionValidaArt323 (inscritoRegistroCivil constaNumeroHijosAdoptante : Bool) : Bool :=
  inscritoRegistroCivil && constaNumeroHijosAdoptante

/-- Art. 324 CC: la adopción produce efectos entre partes y respecto de terceros desde la inscripción en el Registro Civil. -/
def adopcionSurteEfectosArt324 (inscritaEnRegistroCivil : Bool) : Bool :=
  inscritaEnRegistroCivil

/-- Art. 325 CC: adoptado conserva derechos en familia natural; padres consintientes pierden patria potestad y termina la guarda. -/
def adopcionExtinguePatriaPotestadNaturalYGuardaArt325 (adopcionValida : Bool) : Bool :=
  adopcionValida

/-- Art. 326 CC: división hereditaria en dos partes iguales entre padres del adoptante y adoptados cuando concurren exclusivamente. -/
def divisorHerenciaConcurrenciaAdopcionArt326 : Nat := 2

def cuotaHerenciaAdoptadoConPadresArt326 (masaSinConyuge : CentavosUSD) : CentavosUSD :=
  ⟨masaSinConyuge.valor / divisorHerenciaConcurrenciaAdopcionArt326⟩

/-- Art. 327 CC: adopción no confiere derechos hereditarios con parientes del adoptante o del adoptado. -/
def existeDerechoHereditarioConParientesArt327 (_entreAdoptadoYParientesAdoptante : Bool) : Bool :=
  false

/-- Art. 328 CC: patria potestad del adoptante se suspende o pierde por las mismas causas que la del padre o madre. -/
def aplicaSuspensionOPerdidaAdoptanteArt328 (incurreEnCausalLegal : Bool) : Bool :=
  incurreEnCausalLegal

/-- Art. 329 CC: irrevocabilidad de la adopción salvo causas graves comprobadas equivalentes a desheredamiento o revocación de donaciones. -/
def adopcionRevocableArt329 (causaGraveComprobadaEquivalente : Bool) : Bool :=
  causaGraveComprobadaEquivalente

/-- Art. 330 CC: prohibición de condición, plazo, modo o gravamen en la adopción y reintegración tras terminación. -/
def modalidadAdopcionValidaArt330 (sujetaACondicionPlazoModoOGravamen : Bool) : Bool :=
  !sujetaACondicionPlazoModoOGravamen

/-- Art. 332 CC: prueba del estado civil mediante las respectivas copias de las actas de Registro Civil. -/
def pruebaPrincipalEstadoCivilValidaArt332
    (_estado : TipoEstadoCivilArt332) (presentaCopiaActaRegistroCivil : Bool) : Bool :=
  presentaCopiaActaRegistroCivil

/-- Art. 333 CC: prueba de edad y muerte mediante partidas de nacimiento o bautismo y defunción. -/
def pruebaEdadYMuerteValidaArt333 (tienePartidaNacimientoOBautismo tienePartidaDefuncion : Bool) : Bool :=
  tienePartidaNacimientoOBautismo && tienePartidaDefuncion

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque03 (110/110 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-227", categoria := .regla_determinista, resumen := "Continuación de sociedad de bienes como sociedad conyugal por matrimonio entre convivientes.", funcionesAsociadas := ["sociedadBienesContinuaComoConyugalArt227"] }
  , { unidadId := "art-228", categoria := .regla_determinista, resumen := "Deber mutuo de suministrarse lo necesario y contribuir al hogar común según posibilidades.", funcionesAsociadas := ["convivienteDebeContribuirHogarArt228"] }
  , { unidadId := "art-229", categoria := .no_operativa, resumen := "Remisión normativa a reglas de sociedad conyugal del Código Civil y COGEP.", funcionesAsociadas := [] }
  , { unidadId := "art-230", categoria := .regla_determinista, resumen := "Administración ordinaria de sociedad de bienes por conviviente autorizado en instrumento público o inscripción.", funcionesAsociadas := ["administraSociedadBienesArt230"] }
  , { unidadId := "art-231", categoria := .regla_determinista, resumen := "Aplicación de sucesión intestada y porción conyugal al conviviente sobreviviente.", funcionesAsociadas := ["aplicaReglasSucesionConyugeAConvivienteArt231"] }
  , { unidadId := "art-232", categoria := .regla_determinista, resumen := "Beneficios del Seguro Social, subsidio familiar y demás beneficios del cónyuge para unión de hecho.", funcionesAsociadas := ["beneficiosSocialesUnionDeHechoArt232"] }
  , { unidadId := "art-233", categoria := .regla_derrotable, resumen := "Presunción de paternidad tras expirar 180 días desde matrimonio o unión, impugnable por ADN.", funcionesAsociadas := ["diasMinimosConcepcionMatrimonioArt233", "presuncionPaternidadPost180DiasArt233"] }
  , { unidadId := "art-233-a", categoria := .regla_determinista, resumen := "Legitimación activa de impugnación de paternidad/maternidad y plazo de 180 días en sucesión.", funcionesAsociadas := ["LegitimadoImpugnacionArt233a", "plazoImpugnacionSucesoriaDiasArt233a", "accionImpugnacionFiliacionProcedeArt233a"] }
  , { unidadId := "art-234", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-235", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-236", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-237", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-238", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-239", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-240", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-241", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-242", categoria := .regla_determinista, resumen := "Presunción de paternidad durante el juicio e indemnización de perjuicios contra la madre tras declaratoria.", funcionesAsociadas := ["indemnizacionPorFalsaPaternidadArt242"] }
  , { unidadId := "art-242-a", categoria := .regla_determinista, resumen := "Inadmisibilidad de reconocimiento voluntario contradictorio con filiación existente y nulidad de inscripción.", funcionesAsociadas := ["reconocimientoVoluntarioAdmisibleArt242a"] }
  , { unidadId := "art-242-b", categoria := .regla_determinista, resumen := "Reconocimiento de hijo fallecido sin derechos en sucesión intestada para el declarante.", funcionesAsociadas := ["efectosReconocimientoPostumoArt242b", "declaranteHeredaIntestadoPostumoArt242b"] }
  , { unidadId := "art-243", categoria := .regla_determinista, resumen := "Denuncia de embarazo de la viuda dentro de 30 días desde conocimiento de la muerte del marido.", funcionesAsociadas := ["plazoDenunciaEmbarazoDiasArt243", "denunciaEmbarazoEnPlazoArt243"] }
  , { unidadId := "art-244", categoria := .regla_derrotable, resumen := "Asignación de subsistencia y parto sin restitución salvo mala fe o no paternidad del marido.", funcionesAsociadas := ["debeRestituirAsignacionPostumoArt244"] }
  , { unidadId := "art-245", categoria := .regla_determinista, resumen := "Resolución judicial por ADN ante duda de paternidad por nuevas nupcias de la madre.", funcionesAsociadas := ["resolucionDobleMatrimonioADNArt245"] }
  , { unidadId := "art-246", categoria := .regla_derrotable, resumen := "Presunción de paternidad por nacimiento dentro de matrimonio antes de 180 días y requisitos de laboratorio ADN.", funcionesAsociadas := ["laboratorioADNValidoArt246", "presuncionNacimientoEnMatrimonioArt246"] }
  , { unidadId := "art-247", categoria := .regla_determinista, resumen := "Reconocimiento voluntario de hijos extramatrimoniales y del concebido en vientre materno.", funcionesAsociadas := ["reconocimientoHijoYNasciturusValidoArt247"] }
  , { unidadId := "art-248", categoria := .regla_determinista, resumen := "Carácter libre, voluntario e irrevocable del reconocimiento.", funcionesAsociadas := ["reconocimientoEsIrrevocableArt248"] }
  , { unidadId := "art-249", categoria := .regla_determinista, resumen := "Formas solemnes de reconocimiento, notificación al hijo y reserva de identidad del otro progenitor.", funcionesAsociadas := ["FormaReconocimientoArt249", "actoReconocimientoValidoArt249"] }
  , { unidadId := "art-250", categoria := .regla_derrotable, resumen := "Impugnación de reconocimiento, nulidad de validez para reconociente y límite de prueba biológica.", funcionesAsociadas := ["impugnacionReconocimientoProcedeArt250"] }
  , { unidadId := "art-251", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-252", categoria := .regla_determinista, resumen := "Derecho a pedir declaración judicial de filiación a falta de reconocimiento voluntario.", funcionesAsociadas := ["puedePedirDeclaracionJudicialFiliacionArt252"] }
  , { unidadId := "art-253", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-254", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-255", categoria := .regla_determinista, resumen := "Legitimación e imprescriptibilidad de acciones de investigación de paternidad o maternidad.", funcionesAsociadas := ["accionInvestigacionFiliacionProcedeArt255"] }
  , { unidadId := "art-256", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-257", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-258", categoria := .regla_determinista, resumen := "Presunción de hecho de filiación ante negativa del demandado a examen de ADN ordenado por juez.", funcionesAsociadas := ["presuncionFiliacionPorNegativaADNArt258"] }
  , { unidadId := "art-259", categoria := .regla_derrotable, resumen := "Investigación de maternidad e improcedencia contra mujer casada sin sentencia de no paternidad.", funcionesAsociadas := ["investigacionMaternidadAdmisibleArt259"] }
  , { unidadId := "art-260", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-261", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-262", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-263", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-264", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-265", categoria := .no_operativa, resumen := "Deber moral general de respeto y obediencia de los hijos hacia padre y madre.", funcionesAsociadas := [] }
  , { unidadId := "art-266", categoria := .no_operativa, resumen := "Artículo declarado inconstitucional sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-267", categoria := .regla_determinista, resumen := "Derecho subsidiario de demás ascendientes al socorro filial ante falta o insuficiencia de descendientes.", funcionesAsociadas := ["ascendientesTienenDerechoSocorroArt267"] }
  , { unidadId := "art-268", categoria := .regla_determinista, resumen := "Cuidado personal de crianza y educación corresponde de consuno a padres o sobreviviente.", funcionesAsociadas := ["titularCuidadoPersonalHijosArt268"] }
  , { unidadId := "art-269", categoria := .regla_derrotable, resumen := "Cuidado personal confiado a tercero idóneo por inhabilidad física grave o interés superior NNA.", funcionesAsociadas := ["cuidadoPersonalATerceroIdoneoArt269"] }
  , { unidadId := "art-270", categoria := .regla_determinista, resumen := "Extensión de la regla de cuidado por terceros durante el juicio de divorcio.", funcionesAsociadas := ["aplicaCuidadoTercerosEnDivorcioArt270"] }
  , { unidadId := "art-271", categoria := .regla_determinista, resumen := "Tramitación breve y sumaria oyendo a parientes para resoluciones de cuidado personal.", funcionesAsociadas := ["resolucionCuidadoProcedimientoValidoArt271"] }
  , { unidadId := "art-272", categoria := .regla_determinista, resumen := "Garantía de visitas al padre o madre privado del cuidado personal.", funcionesAsociadas := ["derechoVisitasPadreNoCustodioArt272"] }
  , { unidadId := "art-273", categoria := .regla_mixta, resumen := "Imputación de gastos de crianza y educación a sociedad conyugal, padres o bienes propios del hijo.", funcionesAsociadas := ["DestinatarioGastosCrianzaArt273", "origenGastosCrianzaArt273"] }
  , { unidadId := "art-274", categoria := .regla_determinista, resumen := "Asunción de gastos de crianza y educación por el padre o madre sobreviviente.", funcionesAsociadas := ["gastosCrianzaPorSobrevivienteArt274"] }
  , { unidadId := "art-275", categoria := .regla_derrotable, resumen := "Revocación o modificación judicial de medidas de cuidado por cesación de causa o motivo justo.", funcionesAsociadas := ["resolucionCuidadoModificableArt275"] }
  , { unidadId := "art-276", categoria := .regla_determinista, resumen := "Obligación alimentaria y educativa subsidiaria de los abuelos de ambas líneas.", funcionesAsociadas := ["obligacionAlimentariaAbuelosArt276"] }
  , { unidadId := "art-277", categoria := .regla_derrotable, resumen := "Suministraciones urgentes a menor ausente, límite de subsistencia física y deber de noticia pronta.", funcionesAsociadas := ["suministracionUrgenteValidaArt277"] }
  , { unidadId := "art-278", categoria := .regla_determinista, resumen := "Dirección de educación sin coacción para tomar estado o contraer matrimonio.", funcionesAsociadas := ["direccionEducacionLicitaArt278"] }
  , { unidadId := "art-279", categoria := .regla_derrotable, resumen := "Cesación de atribuciones educativas por mala conducta y traslado al otro progenitor o tercero.", funcionesAsociadas := ["pierdeAtribucionEducativaArt279"] }
  , { unidadId := "art-280", categoria := .regla_determinista, resumen := "Pérdida de derechos paternos sobre el hijo expuesto o abandonado.", funcionesAsociadas := ["perdidaDerechosPorAbandonoArt280"] }
  , { unidadId := "art-281", categoria := .regla_derrotable, resumen := "Privación de derechos paternos por separación motivada en mala conducta salvo revocación.", funcionesAsociadas := ["privacionDerechosPorSeparacionJudicialArt281"] }
  , { unidadId := "art-282", categoria := .regla_mixta, resumen := "Devolución judicial de hijo abandonado criado por tercero y eventual pago de costas.", funcionesAsociadas := ["devolucionHijoAbandonadoProcedeArt282"] }
  , { unidadId := "art-283", categoria := .definicion, resumen := "Definición de patria potestad, hijos de familia y padres de familia.", funcionesAsociadas := ["EstatusPatriaPotestadArt283", "estatusPatriaPotestadArt283"] }
  , { unidadId := "art-284", categoria := .regla_determinista, resumen := "Exclusión de patria potestad en actos del hijo por empleo o cargo público.", funcionesAsociadas := ["patriaPotestadAplicaActoArt284"] }
  , { unidadId := "art-285", categoria := .definicion, resumen := "Clasificación de peculios (profesional, adventicio ordinario y extraordinario) y usufructo legal.", funcionesAsociadas := ["TipoPeculioArt285", "tieneUsufructoLegalArt285"] }
  , { unidadId := "art-286", categoria := .regla_determinista, resumen := "Extinción del usufructo legal paterno al producirse la emancipación del hijo.", funcionesAsociadas := ["vigenciaUsufructoLegalArt286"] }
  , { unidadId := "art-287", categoria := .regla_determinista, resumen := "Exención de fianza o caución para los padres respecto del usufructo legal.", funcionesAsociadas := ["requiereFianzaUsufructoLegalArt287"] }
  , { unidadId := "art-288", categoria := .regla_determinista, resumen := "Capacidad de mayor de edad del hijo de familia sobre su peculio profesional o industrial.", funcionesAsociadas := ["capacidadPeculioProfesionalArt288"] }
  , { unidadId := "art-289", categoria := .regla_derrotable, resumen := "Administración paterna de bienes del hijo y exclusiones por condición o indignidad.", funcionesAsociadas := ["padresAdministranBienesHijoArt289"] }
  , { unidadId := "art-290", categoria := .regla_determinista, resumen := "Independencia interpretativa entre privación de administración y privación de usufructo.", funcionesAsociadas := ["condicionNoAdministrarPrivaUsufructoArt290"] }
  , { unidadId := "art-291", categoria := .regla_derrotable, resumen := "Exención de inventario solemne hasta nuevas nupcias y deber de descripción circunstanciada.", funcionesAsociadas := ["requiereInventarioSolemnePadreArt291"] }
  , { unidadId := "art-292", categoria := .regla_determinista, resumen := "Responsabilidad paterna hasta culpa leve sobre propiedad y frutos según tenga o no usufructo.", funcionesAsociadas := ["respondePorFrutosAdemasDePropiedadArt292"] }
  , { unidadId := "art-293", categoria := .regla_determinista, resumen := "Privación de administración por dolo, grave negligencia habitual o suspensión de patria potestad.", funcionesAsociadas := ["pierdeAdministracionBienesHijoArt293"] }
  , { unidadId := "art-294", categoria := .regla_determinista, resumen := "Asignación sustituta de administración y usufructo al otro progenitor o curador.", funcionesAsociadas := ["otroPadreAsumeAdminYUsufructoArt294"] }
  , { unidadId := "art-295", categoria := .regla_derrotable, resumen := "Obligación de actos no autorizados en peculio profesional y límite a crédito o fiado.", funcionesAsociadas := ["actoSinAutorizacionObligaIntegroArt295"] }
  , { unidadId := "art-296", categoria := .regla_determinista, resumen := "Responsabilidad directa de padres y subsidiaria del hijo por actos autorizados por escrito.", funcionesAsociadas := ["actoAutorizadoObligaDirectoAPadresArt296"] }
  , { unidadId := "art-297", categoria := .regla_determinista, resumen := "Autorización judicial indispensable para enajenar o hipotecar bienes raíces del hijo.", funcionesAsociadas := ["enajenacionRaizHijoValidaArt297"] }
  , { unidadId := "art-298", categoria := .regla_determinista, resumen := "Sujeción a límites de guardadores para donar, arrendar o aceptar/repudiar herencias del hijo.", funcionesAsociadas := ["actoDisposicionBienesHijoValidoArt298"] }
  , { unidadId := "art-299", categoria := .regla_determinista, resumen := "Exigencia de venia judicial cuando el hijo demande al padre o a la madre.", funcionesAsociadas := ["demandaHijoContraPadresAdmisibleArt299"] }
  , { unidadId := "art-300", categoria := .regla_derrotable, resumen := "Representación del hijo actor contra tercero o curador ad litem en su defecto.", funcionesAsociadas := ["hijoActorPuedeComparecerArt300"] }
  , { unidadId := "art-301", categoria := .regla_derrotable, resumen := "Emplazamiento al padre o madre en demandas contra el hijo o curador ad litem.", funcionesAsociadas := ["defensaHijoDemandadoValidaArt301"] }
  , { unidadId := "art-302", categoria := .regla_determinista, resumen := "Prescindencia de intervención paterna en causa penal y deber de auxilios de defensa.", funcionesAsociadas := ["procesoPenalRequiereIntervencionPaternaArt302", "padreDebeSuministrarAuxilioDefensaArt302"] }
  , { unidadId := "art-303", categoria := .no_operativa, resumen := "Remisión normativa a las causales del Código de la Niñez y Adolescencia.", funcionesAsociadas := [] }
  , { unidadId := "art-304", categoria := .regla_determinista, resumen := "Orden judicial de suspensión de patria potestad con conocimiento de causa y audiencia de parientes.", funcionesAsociadas := ["suspensionPatriaPotestadValidaArt304"] }
  , { unidadId := "art-305", categoria := .regla_determinista, resumen := "Reemplazo por el otro progenitor cuando termina o se suspende la patria potestad.", funcionesAsociadas := ["reemplazoPatriaPotestadArt305"] }
  , { unidadId := "art-306", categoria := .regla_determinista, resumen := "Pérdida de patria potestad por vida disoluta del progenitor.", funcionesAsociadas := ["perdidaPatriaPotestadVidaDisolutaArt306"] }
  , { unidadId := "art-307", categoria := .regla_derrotable, resumen := "Titularidad de patria potestad en divorcio o separación según cuidado salvo acuerdo autorizado.", funcionesAsociadas := ["tienePatriaPotestadEnDivorcioArt307"] }
  , { unidadId := "art-308", categoria := .definicion, resumen := "Definición y clasificación de la emancipación en voluntaria, legal y judicial.", funcionesAsociadas := ["ClaseEmancipacionArt308", "extinguePatriaPotestadArt308"] }
  , { unidadId := "art-309", categoria := .regla_determinista, resumen := "Requisitos de emancipación voluntaria notarial con consentimiento del hijo adulto.", funcionesAsociadas := ["emancipacionVoluntariaValidaArt309"] }
  , { unidadId := "art-310", categoria := .regla_determinista, resumen := "Causales de emancipación legal, incluida mayoría de edad a los 18 años.", funcionesAsociadas := ["CausalEmancipacionLegalArt310", "edadEmancipacionLegalAniosArt310", "emancipacionLegalSeProduceArt310"] }
  , { unidadId := "art-311", categoria := .regla_determinista, resumen := "Emancipación judicial por maltrato, abandono, depravación o condena de 4+ años de reclusión.", funcionesAsociadas := ["CausalEmancipacionJudicialArt311", "penaMinimaEmancipacionJudicialAniosArt311", "emancipacionJudicialProcedeArt311"] }
  , { unidadId := "art-312", categoria := .regla_determinista, resumen := "Efecto de donación o herencia condicionada a emancipación sobre usufructo y administración.", funcionesAsociadas := ["efectoCondicionEmancipacionArt312"] }
  , { unidadId := "art-313", categoria := .regla_derrotable, resumen := "Irrevocabilidad de emancipación salvo dos causales taxativas en menor edad.", funcionesAsociadas := ["CausalRevocacionEmancipacionArt313", "emancipacionRevocableArt313"] }
  , { unidadId := "art-314", categoria := .definicion, resumen := "Definición de adopción y límite especial de minoridad hasta menos de 21 años.", funcionesAsociadas := ["edadLimiteMenorAdopcionAniosArt314", "esMenorParaAdopcionArt314"] }
  , { unidadId := "art-315", categoria := .regla_determinista, resumen := "Régimen de apellidos del adoptado y derecho a retomar los de origen en mayor edad o terminación.", funcionesAsociadas := ["puedeRetomarApellidosNaturalesArt315"] }
  , { unidadId := "art-316", categoria := .regla_determinista, resumen := "Requisitos del adoptante: capacidad, recursos, edad >30 años y diferencia ≥14 años.", funcionesAsociadas := ["edadMinimaAdoptanteAniosArt316", "diferenciaMinimaEdadAdopcionAniosArt316", "adoptanteCumpleRequisitosArt316"] }
  , { unidadId := "art-317", categoria := .regla_determinista, resumen := "Impedimento temporal del guardador para adoptar al pupilo hasta aprobación y pago de cuentas.", funcionesAsociadas := ["guardadorPuedeAdoptarPupiloArt317"] }
  , { unidadId := "art-318", categoria := .regla_derrotable, resumen := "Restricción de adopción a mismo sexo para célibes/viudos/divorciados salvo ≥40 años e informe UTA.", funcionesAsociadas := ["diferenciaEdadExcepcionAdopcionAniosArt318", "celibePuedeAdoptarArt318"] }
  , { unidadId := "art-319", categoria := .regla_determinista, resumen := "Adopción por personas casadas de común acuerdo y cómputo de edad del marido.", funcionesAsociadas := ["matrimonioPuedeAdoptarArt319"] }
  , { unidadId := "art-320", categoria := .regla_derrotable, resumen := "Prohibición de adopción múltiple salvo el caso de cónyuges.", funcionesAsociadas := ["adopcionPorDosPersonasPermitidaArt319_320"] }
  , { unidadId := "art-321", categoria := .regla_mixta, resumen := "Consentimiento en adopción y suficiencia de consentimiento escrito del adoptado >18 años.", funcionesAsociadas := ["edadConsentimientoPropioAdopcionAniosArt321", "consentimientoAdopcionValidoArt321"] }
  , { unidadId := "art-322", categoria := .regla_determinista, resumen := "Competencia del Juez de la Niñez y Adolescencia de la jurisdicción del adoptante.", funcionesAsociadas := ["juezAdopcionCompetenteArt322"] }
  , { unidadId := "art-323", categoria := .regla_determinista, resumen := "Inscripción obligatoria del fallo de adopción en Registro Civil con constancia de número de hijos.", funcionesAsociadas := ["inscripcionFalloAdopcionValidaArt323"] }
  , { unidadId := "art-324", categoria := .regla_determinista, resumen := "Inicio de efectos jurídicos de la adopción desde la inscripción en Registro Civil.", funcionesAsociadas := ["adopcionSurteEfectosArt324"] }
  , { unidadId := "art-325", categoria := .regla_determinista, resumen := "Conservación de derechos en familia natural y traspaso de patria potestad/fin de guarda.", funcionesAsociadas := ["adopcionExtinguePatriaPotestadNaturalYGuardaArt325"] }
  , { unidadId := "art-326", categoria := .regla_determinista, resumen := "Derechos recíprocos de padres e hijos y división hereditaria en 2 partes iguales con padres adoptantes.", funcionesAsociadas := ["divisorHerenciaConcurrenciaAdopcionArt326", "cuotaHerenciaAdoptadoConPadresArt326"] }
  , { unidadId := "art-327", categoria := .regla_determinista, resumen := "Inexistencia de derechos hereditarios con parientes del adoptante o del adoptado.", funcionesAsociadas := ["existeDerechoHereditarioConParientesArt327"] }
  , { unidadId := "art-328", categoria := .regla_determinista, resumen := "Causales de suspensión o pérdida de patria potestad del adoptante.", funcionesAsociadas := ["aplicaSuspensionOPerdidaAdoptanteArt328"] }
  , { unidadId := "art-329", categoria := .regla_derrotable, resumen := "Irrevocabilidad de adopción salvo causas graves de desheredamiento o revocación de donaciones.", funcionesAsociadas := ["adopcionRevocableArt329"] }
  , { unidadId := "art-330", categoria := .regla_determinista, resumen := "Prohibición de modalidad (condición, plazo, modo o gravamen) en la adopción.", funcionesAsociadas := ["modalidadAdopcionValidaArt330"] }
  , { unidadId := "art-331", categoria := .definicion, resumen := "Definición legal del estado civil como calidad habilitante de derechos y obligaciones.", funcionesAsociadas := ["EstadoCivilDefinicionArt331"] }
  , { unidadId := "art-332", categoria := .regla_determinista, resumen := "Prueba del estado civil mediante copias de actas del Registro Civil.", funcionesAsociadas := ["TipoEstadoCivilArt332", "pruebaPrincipalEstadoCivilValidaArt332"] }
  , { unidadId := "art-333", categoria := .regla_determinista, resumen := "Prueba de edad y muerte por partidas de nacimiento o bautismo y defunción.", funcionesAsociadas := ["pruebaEdadYMuerteValidaArt333"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cc_b3_presuncion_paternidad_requiere_mas_de_180_dias_art233 :
    ∀ (d : Dias) (req adn : Bool),
      d.valor ≤ 180 →
      presuncionPaternidadPost180DiasArt233 d req adn = false := by
  intro d req adn hd
  unfold presuncionPaternidadPost180DiasArt233 diasMinimosConcepcionMatrimonioArt233
  have hf : decide (d.valor > 180) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hf]

theorem thm_cc_b3_reconocimiento_postumo_sin_sucesion_intestada_art242b :
    ∀ (b : Bool), declaranteHeredaIntestadoPostumoArt242b b = false := by
  intro b; rfl

theorem thm_cc_b3_usufructo_legal_exento_de_fianza_art287 :
    ∀ (b : Bool), requiereFianzaUsufructoLegalArt287 b = false := by
  intro b; rfl

theorem thm_cc_b3_adoptante_menor_o_igual_30_no_elegible_art316 :
    ∀ (cap rec : Bool) (edadAdopte edadMenor : Anios),
      edadAdopte.valor ≤ 30 →
      adoptanteCumpleRequisitosArt316 cap rec edadAdopte edadMenor = false := by
  intro cap rec ea em hea
  unfold adoptanteCumpleRequisitosArt316 edadMinimaAdoptanteAniosArt316
  have hf : decide (ea.valor > 30) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hf]

theorem thm_cc_b3_menor_para_adopcion_estricto_bajo_21_art314 :
    ∀ (e : Anios), e.valor ≥ 21 → esMenorParaAdopcionArt314 e = false := by
  intro e he
  unfold esMenorParaAdopcionArt314 edadLimiteMenorAdopcionAniosArt314
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_cc_b3_sin_derecho_hereditario_parientes_adopcion_art327 :
    ∀ (b : Bool), existeDerechoHereditarioConParientesArt327 b = false := by
  intro b; rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    sociedadBienesContinuaComoConyugalArt227 true true = true ∧
    sociedadBienesContinuaComoConyugalArt227 true false = false ∧
    convivienteDebeContribuirHogarArt228 true true = true ∧
    convivienteDebeContribuirHogarArt228 true false = false ∧
    administraSociedadBienesArt230 true false = true ∧
    administraSociedadBienesArt230 false false = false ∧
    aplicaReglasSucesionConyugeAConvivienteArt231 true true = true ∧
    aplicaReglasSucesionConyugeAConvivienteArt231 false true = false ∧
    beneficiosSocialesUnionDeHechoArt232 true = true ∧
    beneficiosSocialesUnionDeHechoArt232 false = false ∧
    presuncionPaternidadPost180DiasArt233 ⟨179⟩ true false = false ∧
    presuncionPaternidadPost180DiasArt233 ⟨180⟩ true false = false ∧
    presuncionPaternidadPost180DiasArt233 ⟨181⟩ true false = true ∧
    presuncionPaternidadPost180DiasArt233 ⟨181⟩ true true = false ∧
    accionImpugnacionFiliacionProcedeArt233a .verdaderoPadreOMadre ⟨999⟩ = true ∧
    accionImpugnacionFiliacionProcedeArt233a .perjudicadoSucesion ⟨179⟩ = true ∧
    accionImpugnacionFiliacionProcedeArt233a .perjudicadoSucesion ⟨180⟩ = true ∧
    accionImpugnacionFiliacionProcedeArt233a .perjudicadoSucesion ⟨181⟩ = false ∧
    indemnizacionPorFalsaPaternidadArt242 true true = true ∧
    indemnizacionPorFalsaPaternidadArt242 false true = false ∧
    reconocimientoVoluntarioAdmisibleArt242a false = true ∧
    reconocimientoVoluntarioAdmisibleArt242a true = false ∧
    efectosReconocimientoPostumoArt242b true true = true ∧
    declaranteHeredaIntestadoPostumoArt242b true = false ∧
    denunciaEmbarazoEnPlazoArt243 ⟨29⟩ = true ∧
    denunciaEmbarazoEnPlazoArt243 ⟨30⟩ = true ∧
    denunciaEmbarazoEnPlazoArt243 ⟨31⟩ = false ∧
    debeRestituirAsignacionPostumoArt244 false false = false ∧
    debeRestituirAsignacionPostumoArt244 true false = true ∧
    resolucionDobleMatrimonioADNArt245 true true true = true ∧
    resolucionDobleMatrimonioADNArt245 true true false = false ∧
    laboratorioADNValidoArt246 true true true = true ∧
    laboratorioADNValidoArt246 true true false = false ∧
    presuncionNacimientoEnMatrimonioArt246 true false = true := by
  decide

example :
    reconocimientoHijoYNasciturusValidoArt247 true false = true ∧
    reconocimientoHijoYNasciturusValidoArt247 false false = false ∧
    reconocimientoEsIrrevocableArt248 true = true ∧
    actoReconocimientoValidoArt249 .escrituraPublica true false = true ∧
    actoReconocimientoValidoArt249 .actaMatrimonial true true = false ∧
    impugnacionReconocimientoProcedeArt250 true true false = true ∧
    impugnacionReconocimientoProcedeArt250 true false false = false ∧
    impugnacionReconocimientoProcedeArt250 false false true = false ∧
    puedePedirDeclaracionJudicialFiliacionArt252 false = true ∧
    puedePedirDeclaracionJudicialFiliacionArt252 true = false ∧
    accionInvestigacionFiliacionProcedeArt255 true false = true ∧
    presuncionFiliacionPorNegativaADNArt258 true true = true ∧
    presuncionFiliacionPorNegativaADNArt258 true false = false ∧
    investigacionMaternidadAdmisibleArt259 true true true = true ∧
    investigacionMaternidadAdmisibleArt259 true true false = false ∧
    ascendientesTienenDerechoSocorroArt267 true false = true ∧
    titularCuidadoPersonalHijosArt268 false true = true ∧
    cuidadoPersonalATerceroIdoneoArt269 true false true = true ∧
    cuidadoPersonalATerceroIdoneoArt269 false false true = false ∧
    aplicaCuidadoTercerosEnDivorcioArt270 true true = true ∧
    resolucionCuidadoProcedimientoValidoArt271 true true = true ∧
    derechoVisitasPadreNoCustodioArt272 true = true ∧
    origenGastosCrianzaArt273 true true = .bienesPropiosHijo ∧
    origenGastosCrianzaArt273 false true = .sociedadConyugal ∧
    origenGastosCrianzaArt273 false false = .ambosPadresProporcional ∧
    gastosCrianzaPorSobrevivienteArt274 true true = true ∧
    resolucionCuidadoModificableArt275 false true = true ∧
    obligacionAlimentariaAbuelosArt276 true true = true ∧
    suministracionUrgenteValidaArt277 true true true true = true ∧
    suministracionUrgenteValidaArt277 true true true false = false ∧
    direccionEducacionLicitaArt278 false = true ∧
    direccionEducacionLicitaArt278 true = false ∧
    pierdeAtribucionEducativaArt279 true = true ∧
    perdidaDerechosPorAbandonoArt280 true false = true ∧
    privacionDerechosPorSeparacionJudicialArt281 true false = true ∧
    privacionDerechosPorSeparacionJudicialArt281 true true = false ∧
    devolucionHijoAbandonadoProcedeArt282 true true = true := by
  decide

example :
    estatusPatriaPotestadArt283 false = .hijoDeFamilia ∧
    estatusPatriaPotestadArt283 true = .emancipado ∧
    patriaPotestadAplicaActoArt284 false = true ∧
    patriaPotestadAplicaActoArt284 true = false ∧
    tieneUsufructoLegalArt285 .adventicioOrdinario = true ∧
    tieneUsufructoLegalArt285 .profesionalOIndustrial = false ∧
    tieneUsufructoLegalArt285 .adventicioExtraordinario = false ∧
    vigenciaUsufructoLegalArt286 false = true ∧
    vigenciaUsufructoLegalArt286 true = false ∧
    requiereFianzaUsufructoLegalArt287 true = false ∧
    capacidadPeculioProfesionalArt288 true = true ∧
    padresAdministranBienesHijoArt289 true false false = true ∧
    padresAdministranBienesHijoArt289 true true false = false ∧
    condicionNoAdministrarPrivaUsufructoArt290 false = false ∧
    requiereInventarioSolemnePadreArt291 false true = false ∧
    requiereInventarioSolemnePadreArt291 true true = true ∧
    respondePorFrutosAdemasDePropiedadArt292 true false = true ∧
    respondePorFrutosAdemasDePropiedadArt292 true true = false ∧
    pierdeAdministracionBienesHijoArt293 true false = true ∧
    otroPadreAsumeAdminYUsufructoArt294 true = true ∧
    actoSinAutorizacionObligaIntegroArt295 true true false = false ∧
    actoSinAutorizacionObligaIntegroArt295 true true true = true ∧
    actoAutorizadoObligaDirectoAPadresArt296 true = true ∧
    enajenacionRaizHijoValidaArt297 true = true ∧
    enajenacionRaizHijoValidaArt297 false = false ∧
    actoDisposicionBienesHijoValidoArt298 true = true ∧
    demandaHijoContraPadresAdmisibleArt299 true = true ∧
    hijoActorPuedeComparecerArt300 false true = true ∧
    defensaHijoDemandadoValidaArt301 false true = true ∧
    procesoPenalRequiereIntervencionPaternaArt302 true = false ∧
    padreDebeSuministrarAuxilioDefensaArt302 true = true ∧
    suspensionPatriaPotestadValidaArt304 true true = true ∧
    reemplazoPatriaPotestadArt305 true true = true ∧
    perdidaPatriaPotestadVidaDisolutaArt306 true = true ∧
    tienePatriaPotestadEnDivorcioArt307 false true = true := by
  decide

example :
    extinguePatriaPotestadArt308 .voluntaria = true ∧
    emancipacionVoluntariaValidaArt309 true true true = true ∧
    emancipacionVoluntariaValidaArt309 true true false = false ∧
    emancipacionLegalSeProduceArt310 .muertePadreSinMadre ⟨0⟩ = true ∧
    emancipacionLegalSeProduceArt310 .mayoriaDieciochoAnios ⟨17⟩ = false ∧
    emancipacionLegalSeProduceArt310 .mayoriaDieciochoAnios ⟨18⟩ = true ∧
    emancipacionLegalSeProduceArt310 .mayoriaDieciochoAnios ⟨19⟩ = true ∧
    emancipacionJudicialProcedeArt311 .maltratoHabitualGrave ⟨0⟩ false = true ∧
    emancipacionJudicialProcedeArt311 .condenaReclusionCuatroAniosOMas ⟨3⟩ true = false ∧
    emancipacionJudicialProcedeArt311 .condenaReclusionCuatroAniosOMas ⟨4⟩ true = true ∧
    emancipacionJudicialProcedeArt311 .condenaReclusionCuatroAniosOMas ⟨5⟩ false = true ∧
    efectoCondicionEmancipacionArt312 true true = true ∧
    emancipacionRevocableArt313 .conductaInmoralVoluntaria true true = true ∧
    emancipacionRevocableArt313 .conductaInmoralVoluntaria false true = false ∧
    esMenorParaAdopcionArt314 ⟨20⟩ = true ∧
    esMenorParaAdopcionArt314 ⟨21⟩ = false ∧
    esMenorParaAdopcionArt314 ⟨22⟩ = false ∧
    puedeRetomarApellidosNaturalesArt315 true true false = true ∧
    adoptanteCumpleRequisitosArt316 true true ⟨30⟩ ⟨10⟩ = false ∧
    adoptanteCumpleRequisitosArt316 true true ⟨31⟩ ⟨10⟩ = true ∧
    adoptanteCumpleRequisitosArt316 true true ⟨32⟩ ⟨19⟩ = false ∧
    adoptanteCumpleRequisitosArt316 true true ⟨32⟩ ⟨18⟩ = true ∧
    adoptanteCumpleRequisitosArt316 true true ⟨32⟩ ⟨17⟩ = true ∧
    guardadorPuedeAdoptarPupiloArt317 true true = true ∧
    guardadorPuedeAdoptarPupiloArt317 true false = false ∧
    celibePuedeAdoptarArt318 true false false ⟨35⟩ ⟨10⟩ = true ∧
    celibePuedeAdoptarArt318 false true true ⟨49⟩ ⟨10⟩ = false ∧
    celibePuedeAdoptarArt318 false true true ⟨50⟩ ⟨10⟩ = true ∧
    celibePuedeAdoptarArt318 false true true ⟨51⟩ ⟨10⟩ = true ∧
    matrimonioPuedeAdoptarArt319 true true = true ∧
    adopcionPorDosPersonasPermitidaArt319_320 true = true ∧
    adopcionPorDosPersonasPermitidaArt319_320 false = false := by
  decide

example :
    consentimientoAdopcionValidoArt321 ⟨17⟩ true false = false ∧
    consentimientoAdopcionValidoArt321 ⟨18⟩ true false = false ∧
    consentimientoAdopcionValidoArt321 ⟨19⟩ true false = true ∧
    consentimientoAdopcionValidoArt321 ⟨18⟩ false true = true ∧
    juezAdopcionCompetenteArt322 true = true ∧
    inscripcionFalloAdopcionValidaArt323 true true = true ∧
    adopcionSurteEfectosArt324 true = true ∧
    adopcionExtinguePatriaPotestadNaturalYGuardaArt325 true = true ∧
    cuotaHerenciaAdoptadoConPadresArt326 ⟨1000⟩ = ⟨500⟩ ∧
    existeDerechoHereditarioConParientesArt327 true = false ∧
    aplicaSuspensionOPerdidaAdoptanteArt328 true = true ∧
    adopcionRevocableArt329 true = true ∧
    adopcionRevocableArt329 false = false ∧
    modalidadAdopcionValidaArt330 false = true ∧
    modalidadAdopcionValidaArt330 true = false ∧
    ({ habilitaEjercerDerechos := true, habilitaContraerObligaciones := true } : EstadoCivilDefinicionArt331).habilitaEjercerDerechos = true ∧
    pruebaPrincipalEstadoCivilValidaArt332 .casado true = true ∧
    pruebaPrincipalEstadoCivilValidaArt332 .unionDeHecho false = false ∧
    pruebaEdadYMuerteValidaArt333 true true = true ∧
    pruebaEdadYMuerteValidaArt333 true false = false := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque03
