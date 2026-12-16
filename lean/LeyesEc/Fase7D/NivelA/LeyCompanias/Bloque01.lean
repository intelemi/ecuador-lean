import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.LeyCompanias.Bloque01

Formalización granular integral de las 105 unidades del Bloque01 de la
**Ley de Compañías** (`ley-de-companias`, Arts. 3–102, excluyendo el núcleo
artesanal `art-1`, `art-2` y `art-92`):
- Disposiciones Generales: objeto social, actos ultra vires, domicilio, apoderado y
  domiciliación extranjera, aportaciones en especie (180 días), inscripción de
  administradores (30 días, máx. 5 años), acceso a información (50 % / > 25 %),
  levantamiento del velo societario (prescripción 6 años), reporte anual (primer
  cuatrimestre, 10 % bursátil), cuota de género (1 por cada 3), transferencias (8 días),
  compañías en formación y de hecho, embargo y convalidación (Arts. 3–35)
- Compañía en Nombre Colectivo: constitución, 50 % capital pagado, administración,
  remoción, mayorías, rendición semestral, no competencia (3 meses) (Arts. 36–58)
- Compañía en Comandita Simple: solidaridad, balance 30 días, prohibición de gestión,
  exclusión, oposición a cambio de razón social (3/6/2/4 días) (Arts. 59–91)
- Compañía de Responsabilidad Limitada: finalidad, máximo 15 socios, prohibiciones,
  sociedades extranjeras nominativas, Art. 101 derogado, suscripción 100 % y pago
  mínimo 50 % con saldo a 12 meses (Arts. 93–102).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.LeyCompanias.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-de-companias"
def codigoPadre : String := "LeyCompanias"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-17-a"
  , "art-17-b", "art-18", "art-19", "art-20", "art-20-innum-1", "art-21", "art-22", "art-23"
  , "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-29-1", "art-29-2"
  , "art-29-3", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36"
  , "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44"
  , "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52"
  , "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60"
  , "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68"
  , "art-69", "art-70", "art-71", "art-72", "art-73", "art-74", "art-75", "art-76"
  , "art-77", "art-78", "art-79", "art-80", "art-81", "art-82", "art-83", "art-84"
  , "art-85", "art-86", "art-87", "art-88", "art-89", "art-90", "art-91", "art-93"
  , "art-94", "art-95", "art-96", "art-97", "art-98", "art-99", "art-100", "art-101"
  , "art-102"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive ActividadCompaniaExtranjeraArt6 where
  | obraServicioPublicoORecursoNatural
  | accionistaNominativaSinActividadEmpresarial
  | otraActividadNegociosEnEcuador
  deriving DecidableEq, Repr, BEq

inductive AutoridadVeloSocietarioArt17 where
  | sentenciaJudicial
  | laudoArbitralEstatutario
  | autoridadAdministrativa
  | medidaCautelar
  deriving DecidableEq, Repr, BEq

inductive CausalSociedadDeHechoArt29_2 where
  | sinEscrituraPublicaExigida
  | sociedadPorAccionesSinEspecieLegal
  | declaradaJudicialmenteNula
  | constituidaRegularmenteEInscrita
  deriving DecidableEq, Repr, BEq

inductive ActoModificatorioSocietarioArt33 where
  | aumentoODisminucionCapital
  | prorrogaContratoSocial
  | transformacionFusionOEscision
  | cambioNombreODomicilio
  | convalidacionODisolucionAnticipada
  | sucursalExtranjera
  deriving DecidableEq, Repr, BEq

inductive ImpedimentoConvalidacionArt35 where
  | objetoOCausaIlicitaOProhibida
  | tendenciaAMonopolio
  | faltaEscrituraPublicaOIncapazAbsoluto
  | sociosInferiorAlMinimoLegal
  | omisionSubsanableDeTramite
  deriving DecidableEq, Repr, BEq

structure ExtractoNombreColectivoArt38 where
  aprobadoJuezCivil : Bool
  publicadoUnaVezMayorCirculacion : Bool
  inscritoRegistroMercantil : Bool
  datosSociosYNombre : Bool
  razonSocialObjetoDomicilio : Bool
  sociosAdministradoresAutorizados : Bool
  sumaAportesYDuracion : Bool
  deriving DecidableEq, Repr, BEq

inductive CausalRemocionAdminArt49 where
  | dolo
  | culpaGrave
  | inhabilidadManejoNegocios
  | discrepanciaMenorSinFalta
  deriving DecidableEq, Repr, BEq

inductive DerechoSocioColectivoArt55 where
  | percibirUtilidades
  | participarDeliberacionesYResoluciones
  | controlarAdministracion
  | votarDesignacionAdministradores
  | solicitarJudicialmenteRevocacionAdmin
  deriving DecidableEq, Repr, BEq

inductive CausalExclusionSocioArt82 where
  | usoFirmaOCapitalProvechoPropioOFraudeOAusencia
  | intervencionIndebidaEnAdministracion
  | moraPagoCuotaSocial
  | quiebraDelSocio
  | faltaGraveObligacionesSociales
  | desempenoRegularSinFalta
  deriving DecidableEq, Repr, BEq

inductive GiroCiaLtdaArt94 where
  | actoCivilOMercantilLicito
  | operacionesBanco
  | operacionesSeguros
  | capitalizacionYAhorro
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Disposiciones Generales (Arts. 3-35)
-- ============================================================================

/-- Art. 3 LC: prohibición de objeto ilícito/sin esencia económica y obligación frente a terceros
    de buena fe por actos ultra vires salvo conocimiento probado (sin bastar publicación web SCVS). -/
def objetoSocialLicitoArt3 (contrariaConstitucionOLey objetoRealLicito tieneEsenciaEconomica : Bool) : Bool :=
  !contrariaConstitucionOLey && objetoRealLicito && tieneEsenciaEconomica

def companiaObligadaPorActoUltraViresArt3
    (terceroConociaExceso soloPublicacionWebSCVS : Bool) : Bool :=
  !terceroConociaExceso || soloPublicacionWebSCVS

/-- Art. 4 LC: determinación del domicilio principal y domicilio especial de sucursales con factor. -/
def domicilioCompaniaAplicableArt4 (enContratoConstitutivo sucursalConFactorParaSusActos : Bool) : Bool :=
  enContratoConstitutivo || sucursalConFactorParaSusActos

/-- Art. 5 LC: obligatoriedad de domicilio principal dentro del territorio nacional ecuatoriano. -/
def domicilioPrincipalEnEcuadorValidoArt5 (constituidaEnEcuador domicilioEnTerritorioNacional : Bool) : Bool :=
  !constituidaEnEcuador || domicilioEnTerritorioNacional

/-- Art. 6 LC: apoderado en Ecuador, domiciliación previa obligatoria para obras/servicios/recursos
    y régimen de sociedades extranjeras meramente accionistas nominativas. -/
def requiereDomiciliacionEcuadorArt6 (act : ActividadCompaniaExtranjeraArt6) : Bool :=
  match act with
  | .obraServicioPublicoORecursoNatural => true
  | _ => false

def contratoCompaniaExtranjeraValidoArt6
    (act : ActividadCompaniaExtranjeraArt6) (tieneApoderadoEnEcuador domiciliadaPreviamente : Bool) : Bool :=
  tieneApoderadoEnEcuador && (!requiereDomiciliacionEcuadorArt6 act || domiciliadaPreviamente)

/-- Art. 7 LC: responsabilidad personal de ejecutores o tenedores de bienes por omisión del Art. 6. -/
def responsabilidadPersonalPorOmisionApoderadoArt7
    (omitioApoderado ejecutoActoOTieneBienes : Bool) : Bool :=
  omitioApoderado && ejecutoActoOTieneBienes

/-- Art. 8 LC: suspensión del juicio hasta comprobar apoderado en término perentorio de `3` días. -/
def terminoPruebaApoderadoDiasArt8 : Dias := ⟨3⟩

def procedeContinuacionJuicioContraEjecutorArt8
    (comproboExistenciaApoderado : Bool) (diasTranscurridos : Dias) : Bool :=
  !comproboExistenciaApoderado && decide (diasTranscurridos.valor > terminoPruebaApoderadoDiasArt8.valor)

/-- Art. 9 LC: representación por curador dativo como deudor que se oculta cuando falta representante. -/
def procedeCuradorDativoArt9 (obligacionesEnRepublica careceDeRepresentante : Bool) : Bool :=
  obligacionesEnRepublica && careceDeRepresentante

/-- Art. 10 LC: aportaciones traslativas de dominio, inscripción registral en `180` días y cálculo neto
    de participaciones sobre bienes hipotecados o prendados. -/
def plazoInscripcionAporteBienDiasArt10 : Dias := ⟨180⟩

def inscripcionAporteBienEnPlazoArt10 (diasDesdeInscripcionSocietaria : Dias) : Bool :=
  decide (diasDesdeInscripcionSocietaria.valor ≤ plazoInscripcionAporteBienDiasArt10.valor)

def montoParticipacionesAporteGravadoArt10
    (valorBienUsd montoObligacionGarantizadaUsd : DolaresUSD)
    (tieneProhibicionEnajenarVoluntaria consentimientoAcreedor : Bool) : DolaresUSD :=
  if tieneProhibicionEnajenarVoluntaria && !consentimientoAcreedor then ⟨0⟩
  else if valorBienUsd.valor > montoObligacionGarantizadaUsd.valor then
    ⟨valorBienUsd.valor - montoObligacionGarantizadaUsd.valor⟩
  else ⟨0⟩

/-- Art. 11 LC: responsabilidad personal e ilimitada por actos a nombre de compañía no constituida legalmente. -/
def responsabilidadPorCompaniaNoConstituidaArt11 (constituidaLegalmente celebroUOrdenoActo : Bool) : Bool :=
  !constituidaLegalmente && celebroUOrdenoActo

/-- Art. 12 LC: ineficacia frente a terceros de limitaciones estatutarias a facultades representativas. -/
def limitacionRepresentacionOponibleATercerosArt12 (estipuladaEnContratoOReforma : Bool) : Bool :=
  !estipuladaEnContratoOReforma

/-- Art. 13 LC: inscripción de nombramiento en `30` días y duración máxima del cargo de `5` años
    (excepto compañías en nombre colectivo y comandita simple). -/
def plazoInscripcionNombramientoDiasArt13 : Dias := ⟨30⟩
def maxDuracionCargoAdminAniosArt13 : Anios := ⟨5⟩

def inscripcionNombramientoEnPlazoArt13 (tieneRepresentacionLegal : Bool) (diasDesdeDesignacion : Dias) : Bool :=
  tieneRepresentacionLegal && decide (diasDesdeDesignacion.valor ≤ plazoInscripcionNombramientoDiasArt13.valor)

def duracionCargoAdminValidaArt13 (esColectivaOComanditaSimple : Bool) (plazoCargoAnios : Anios) : Bool :=
  esColectivaOComanditaSimple || decide (plazoCargoAnios.valor ≤ maxDuracionCargoAdminAniosArt13.valor)

/-- Art. 14 LC: multa diaria histórica de `10` a `200` sucres por retardo tras vencer plazo del Art. 13. -/
def minMultaDiariaRetardoArt14 : Nat := 10
def maxMultaDiariaRetardoArt14 : Nat := 200

def multaDiariaRetardoValidaArt14 (plazoVencido : Bool) (montoDiario : Nat) : Bool :=
  plazoVencido && decide (montoDiario ≥ minMultaDiariaRetardoArt14 && montoDiario ≤ maxMultaDiariaRetardoArt14)

/-- Art. 15 LC: acceso ilimitado a estados financieros/actas y acceso irrestricto a libros con
    al menos `50 %` (`5000` bps) del capital o umbral estatutario superior al `25 %` (`2500` bps). -/
def umbralAccesoIrrestrictoBpsArt15 : PuntosBase := ⟨5000⟩
def pisoEstatutarioAccesoBpsArt15 : PuntosBase := ⟨2500⟩

def umbralEstatutarioAccesoValidoArt15 (umbralEstatutarioBps : PuntosBase) : Bool :=
  decide (umbralEstatutarioBps.valor > pisoEstatutarioAccesoBpsArt15.valor &&
          umbralEstatutarioBps.valor ≤ umbralAccesoIrrestrictoBpsArt15.valor)

def accesoInformacionAdminPermitidoArt15
    (capitalTotal capitalSolicitante : CentavosUSD) (finesExtrasocialesOPerjuicio : Bool) : Bool :=
  if capitalTotal.valor == 0 then false
  else if decide (capitalSolicitante.valor * 10000 ≥ capitalTotal.valor * umbralAccesoIrrestrictoBpsArt15.valor) then true
  else !finesExtrasocialesOPerjuicio

/-- Art. 16 LC: exclusividad de razón social/denominación y autorización de matriz en grupo empresarial. -/
def usoNombreGrupoEmpresarialValidoArt16
    (claramenteDistinguida esGrupoEmpresarial autorizacionMatriz cumpleParametrosSCVS : Bool) : Bool :=
  claramenteDistinguida && (!esGrupoEmpresarial || (autorizacionMatriz && cumpleParametrosSCVS))

/-- Art. 17 LC: personalidad jurídica propia y levantamiento del velo únicamente por sentencia o laudo. -/
def levantamientoVeloSocietarioValidoArt17
    (fraudeALeyOAbuso : Bool) (autoridad : AutoridadVeloSocietarioArt17) : Bool :=
  fraudeALeyOAbuso &&
  match autoridad with
  | .sentenciaJudicial => true
  | .laudoArbitralEstatutario => true
  | _ => false

/-- Art. 17-A LC: legitimación pasiva y procedencia en procedimiento ordinario aun tras cesar calidad. -/
def accionVeloSocietarioProcedenteArt17A
    (contraCompaniaYResponsables procedimientoOrdinario _cesoCalidadDespuesDelHecho : Bool) : Bool :=
  contraCompaniaYResponsables && procedimientoOrdinario

/-- Art. 17-B LC: prescripción de `6` años y carácter subsidiario de la acción de velo societario. -/
def prescripcionVeloSocietarioAniosArt17B : Anios := ⟨6⟩

def accionVeloSocietarioAdmisibleArt17B
    (aniosDesdeUltimoActo : Anios) (existeOtraViaDirecta : Bool) : Bool :=
  !existeOtraViaDirecta && decide (aniosDesdeUltimoActo.valor < prescripcionVeloSocietarioAniosArt17B.valor)

/-- Art. 18 LC: obligación del Registro Mercantil de remitir copias e información electrónica a SCVS sin gravamen. -/
def obligacionRemisionRegistroMercantilArt18 (remitioCopiasYElectronica sinCobroDerechos : Bool) : Bool :=
  remitioCopiasYElectronica && sinCobroDerechos

/-- Art. 19 LC: habilitación comercial por inscripción en Registro Mercantil o Registro de Sociedades (SAS). -/
def companiaHabilitadaComercioArt19 (esSAS inscritaRegistroMercantil inscritaRegistroSociedadesSCVS : Bool) : Bool :=
  if esSAS then inscritaRegistroSociedadesSCVS else inscritaRegistroMercantil

/-- Art. 20 LC: presentación anual en primer cuatrimestre (`4` meses) e identificación bursátil desde `10 %` (`1000` bps). -/
def cuatrimestrePresentacionMesMaxArt20 : Meses := ⟨4⟩
def umbralAccionistaBursatilBpsArt20 : PuntosBase := ⟨1000⟩

def cumpleReporteAnualSCVSArt20 (mesPresentacion : Meses) (enDisolucionOLiquidacionSinReactivar : Bool) : Bool :=
  enDisolucionOLiquidacionSinReactivar ||
  (mesPresentacion.valor ≥ 1 && decide (mesPresentacion.valor ≤ cuatrimestrePresentacionMesMaxArt20.valor))

def requiereIdentificarAccionistaBursatilArt20
    (cotizaEnBolsaNacional : Bool) (capitalTotal capitalAccionista : CentavosUSD) : Bool :=
  cotizaEnBolsaNacional && capitalTotal.valor > 0 &&
  decide (capitalAccionista.valor * 10000 ≥ capitalTotal.valor * umbralAccionistaBursatilBpsArt20.valor)

/-- Art. 20 innumerado 1 LC: cuota de género en directorios de `3` o más integrantes (`1` femenino por cada `3`). -/
def minIntegrantesDirectorioGeneroArt20Innum1 : Nat := 3

def cumpleCuotaGeneroDirectorioArt20Innum1
    (numIntegrantes integrantesFemenino : Nat) (sujetaALeySectorialEspecial : Bool) : Bool :=
  if sujetaALeySectorialEspecial then true
  else if numIntegrantes < minIntegrantesDirectorioGeneroArt20Innum1 then true
  else decide (integrantesFemenino ≥ numIntegrantes / minIntegrantesDirectorioGeneroArt20Innum1)

/-- Art. 21 LC: comunicación de transferencias de acciones/participaciones a SCVS dentro de `8` días. -/
def plazoComunicarTransferenciaDiasArt21 : Dias := ⟨8⟩

def comunicacionTransferenciaEnPlazoArt21 (diasDesdeInscripcionEnLibros : Dias) : Bool :=
  decide (diasDesdeInscripcionEnLibros.valor ≤ plazoComunicarTransferenciaDiasArt21.valor)

/-- Art. 22 LC: exención de autorización estatal previa para inversión extranjera en sociedades bajo SCVS. -/
def inversionExtranjeraRequiereAutorizacionPreviaArt22 (_sujetaASCVS : Bool) : Bool :=
  false

/-- Art. 23 LC: envío en el primer cuatrimestre (`4` meses) de estados financieros y anexos por extranjeras. -/
def reporteAnualCompaniaExtranjeraValidoArt23
    (mesPresentacion : Meses) (estadosFinancierosNominaYAnexo : Bool) : Bool :=
  estadosFinancierosNominaYAnexo &&
  mesPresentacion.valor ≥ 1 && decide (mesPresentacion.valor ≤ cuatrimestrePresentacionMesMaxArt20.valor)

/-- Art. 24 LC: facultad de SCVS de exigir datos a compañías no sujetas a su vigilancia. -/
def scvsPuedeExigirDatosNoSujetaArt24 (loJuzgareConvenienteSCVS : Bool) : Bool :=
  loJuzgareConvenienteSCVS

/-- Art. 25 LC: entrega de estados financieros y documentos exigidos por Superintendente dentro de `15` días. -/
def plazoEntregaRequerimientoSCVSDiasArt25 : Dias := ⟨15⟩

def entregaRequerimientoSCVSEnPlazoArt25 (diasDesdeMandato : Dias) (prorrogaJustificada : Bool) : Bool :=
  prorrogaJustificada || decide (diasDesdeMandato.valor ≤ plazoEntregaRequerimientoSCVSDiasArt25.valor)

/-- Art. 26 LC: cierre obligatorio del ejercicio económico cada `31` de diciembre (`12`). -/
def mesCierreEjercicioArt26 : Nat := 12
def diaCierreEjercicioArt26 : Nat := 31

def esFechaCierreEjercicioArt26 (mes dia : Nat) : Bool :=
  decide (mes == mesCierreEjercicioArt26 && dia == diaCierreEjercicioArt26)

/-- Art. 27 LC: facultad reglamentaria de SCVS para presentación de documentos Arts. 20 y 23 en Cía. Ltda. -/
def reglamentaPresentacionCiaLtdaArt27 (conformeReglamentoSCVS : Bool) : Bool :=
  conformeReglamentoSCVS

/-- Art. 28 LC: balance y estado de pérdidas y ganancias condensados para compañías agrícolas bajo SCVS. -/
def presentacionCondensadaAgricolaValidaArt28 (actividadAgricola balanceYPyGCondensados : Bool) : Bool :=
  actividadAgricola && balanceYPyGCondensados

/-- Art. 29 LC: compañía en formación (documento celebrado pero no inscrito) e inoponibilidad a terceros. -/
def esCompaniaEnFormacionArt29 (documentoCelebrado inscritoEnRegistro : Bool) : Bool :=
  documentoCelebrado && !inscritoEnRegistro

/-- Art. 29.1 LC: separación de socio si no se inscribe en `3` meses; efecto tras `15` días de notificación notarial. -/
def mesesEsperaInscripcionSeparacionArt29_1 : Meses := ⟨3⟩
def diasEfectoSeparacionNotarialArt29_1 : Dias := ⟨15⟩

def separacionCompaniaEnFormacionValidaArt29_1
    (mesesDesdeOtorgamiento : Meses) (inscrita : Bool) (diasDesdeNotificacionNotarial : Dias) : Bool :=
  !inscrita &&
  decide (mesesDesdeOtorgamiento.valor ≥ mesesEsperaInscripcionSeparacionArt29_1.valor) &&
  decide (diasDesdeNotificacionNotarial.valor > diasEfectoSeparacionNotarialArt29_1.valor)

/-- Art. 29.2 LC: definición de sociedad de hecho y obligación de restitución patrimonial a aportantes. -/
def esSociedadDeHechoArt29_2 (c : CausalSociedadDeHechoArt29_2) : Bool :=
  match c with
  | .constituidaRegularmenteEInscrita => false
  | _ => true

/-- Art. 29.3 LC: ausencia de personalidad jurídica en sociedades en formación o de hecho. -/
def tienePersonalidadJuridicaEnFormacionOHechoArt29_3 (esEnFormacionODeHecho : Bool) : Bool :=
  !esEnFormacionODeHecho

/-- Art. 30 LC: responsabilidad personal y solidaria en formación, salvo ratificación en `3` meses desde inscripción. -/
def plazoRatificacionActosEnFormacionMesesArt30 : Meses := ⟨3⟩

def cesaResponsabilidadSolidariaEnFormacionArt30
    (ratificadoPorCompania : Bool) (mesesDesdeInscripcion : Meses) : Bool :=
  ratificadoPorCompania && decide (mesesDesdeInscripcion.valor ≤ plazoRatificacionActosEnFormacionMesesArt30.valor)

/-- Art. 31 LC: embargo de acciones/participaciones prendadas con consentimiento unánime y preferencia de consocio. -/
def embargoParticipacionOAccionValidoArt31
    (esNombreColectivo esCiaLtda estaPrendadaConConsentimientoUnanime : Bool) : Bool :=
  if esNombreColectivo then false
  else if esCiaLtda then estaPrendadaConConsentimientoUnanime
  else true

def preferenciaConsocioEnRemateArt31 (esConsocio posturaIgualOMejorQueExtrano : Bool) : Bool :=
  esConsocio && posturaIgualOMejorQueExtrano

/-- Art. 32 LC: sujeción de compañías constituidas bajo leyes anteriores a normas de la Ley de Compañías. -/
def sujetaALeyVigenteCompaniaAnteriorArt32 (constituidaConformeLeyAnterior : Bool) : Bool :=
  constituidaConformeLeyAnterior

/-- Art. 33 LC: sujeción de actos societarios modificatorios a solemnidades de fundación según especie. -/
def requiereSolemnidadesFundacionArt33 (_a : ActoModificatorioSocietarioArt33) : Bool :=
  true

/-- Art. 34 LC: convalidación retroactiva de omisiones subsanables libre de impuestos. -/
def convalidacionSocietariaProcedenteArt34 (tieneImpedimentoArt35 otorgoEscrituraConvalidacion : Bool) : Bool :=
  !tieneImpedimentoArt35 && otorgoEscrituraConvalidacion

/-- Art. 35 LC: causales taxativas en que no cabe subsanación ni convalidación. -/
def prohibidaConvalidacionArt35 (imp : ImpedimentoConvalidacionArt35) : Bool :=
  match imp with
  | .omisionSubsanableDeTramite => false
  | _ => true

-- ============================================================================
-- 3. Compañía en Nombre Colectivo (Arts. 36-58)
-- ============================================================================

/-- Art. 36 LC: constitución por personas naturales bajo razón social con nombres de socios. -/
def nombreColectivoValidoArt36 (soloPersonasNaturales soloNombresDeSociosEnRazonSocial : Bool) : Bool :=
  soloPersonasNaturales && soloNombresDeSociosEnRazonSocial

/-- Art. 37 LC: solemnidad de escritura pública e inadmisibilidad de prueba testimonial contra su contenido. -/
def formaYPruebaNombreColectivoArt37 (escrituraPublica pruebaTestimonialContraEscritura : Bool) : Bool :=
  escrituraPublica && !pruebaTestimonialContraEscritura

/-- Art. 38 LC: aprobación judicial, publicación de extracto por `1` vez e inscripción con 5 menciones. -/
def extractoNombreColectivoValidoArt38 (e : ExtractoNombreColectivoArt38) : Bool :=
  e.aprobadoJuezCivil && e.publicadoUnaVezMayorCirculacion && e.inscritoRegistroMercantil &&
  e.datosSociosYNombre && e.razonSocialObjetoDomicilio &&
  e.sociosAdministradoresAutorizados && e.sumaAportesYDuracion

/-- Art. 39 LC: término de `15` días desde escritura pública para solicitar publicación al juez de lo civil. -/
def terminoSolicitarPublicacionDiasArt39 : Dias := ⟨15⟩

def publicacionSolicitadaEnTerminoArt39 (diasDesdeEscritura : Dias) : Bool :=
  decide (diasDesdeEscritura.valor ≤ terminoSolicitarPublicacionDiasArt39.valor)

/-- Art. 40 LC: conservación de razón social sucesora o continuación por muerte con consentimiento de herederos. -/
def conservacionRazonSocialSucesoraValidaArt40
    (constaPalabraSucesoresOAnuenciaHerederos escrituraPublicaPublicadaEInscrita : Bool) : Bool :=
  constaPalabraSucesoresOAnuenciaHerederos && escrituraPublicaPublicadaEInscrita

/-- Art. 41 LC: solemnidades de nueva escritura, extracto e inscripción para prórroga o cambio de razón social. -/
def reformaPlazoORazonSocialValidaArt41 (nuevaEscrituraPublica extractoPublicadoEInscrito : Bool) : Bool :=
  nuevaEscrituraPublica && extractoPublicadoEInscrito

/-- Art. 42 LC: capacidad mercantil, autorización especial de menor y exclusión de personas jurídicas. -/
def capacidadSocioNombreColectivoArt42
    (esPersonaJuridica tieneCapacidadComerciar esMenorAutorizadoEspecialmente : Bool) : Bool :=
  !esPersonaJuridica && (tieneCapacidadComerciar || esMenorAutorizadoEspecialmente)

/-- Art. 43 LC: pago mínimo del `50 %` (`5000` bps) del capital suscrito para constituir nombre colectivo. -/
def porcentajeMinimoPagoNombreColectivoBpsArt43 : PuntosBase := ⟨5000⟩

def capitalInicialNombreColectivoValidoArt43 (capitalSuscrito capitalPagado : CentavosUSD) : Bool :=
  capitalSuscrito.valor > 0 &&
  decide (capitalPagado.valor * 10000 ≥ capitalSuscrito.valor * porcentajeMinimoPagoNombreColectivoBpsArt43.valor)

/-- Art. 44 LC: facultad de administración de todos los socios salvo designación expresa en el contrato. -/
def firmaObligaACompaniaNombreColectivoArt44
    (contratoDesignoAdministradoresEspecificos socioEstaAutorizado : Bool) : Bool :=
  !contratoDesignoAdministradoresEspecificos || socioEstaAutorizado

/-- Art. 45 LC: autorización de administradores para actos de fines sociales salvo limitación contractual. -/
def actoAdministradorAutorizadoArt45 (necesarioFinesSociales prohibidoEnContratoSocial : Bool) : Bool :=
  necesarioFinesSociales && !prohibidoEnContratoSocial

/-- Art. 46 LC: consentimiento de mayoría de socios para gravar o enajenar inmuebles salvo pacto en contrario. -/
def gravamenOEnajenacionInmuebleAutorizadoArt46 (estipulacionEnContrario consentimientoMayoriaSocios : Bool) : Bool :=
  estipulacionEnContrario || consentimientoMayoriaSocios

/-- Art. 47 LC: prohibición de delegar cargo de administrador sin autorización de mayoría y en favor de un socio. -/
def delegacionCargoAdministradorValidaArt47 (autorizacionMayoriaSocios delegadoEsSocio : Bool) : Bool :=
  autorizacionMayoriaSocios && delegadoEsSocio

/-- Art. 48 LC: nombramiento de administradores por acuerdo y mayoría de votos salvo pacto en contrario. -/
def nombramientoAdministradorValidoArt48 (pactoEnContrarioCumplido mayoriaVotosSocios : Bool) : Bool :=
  pactoEnContrarioCumplido || mayoriaVotosSocios

/-- Art. 49 LC: causales taxativas de remoción de administrador (dolo, culpa grave o inhabilidad). -/
def procedeRemocionAdministradorArt49 (c : CausalRemocionAdminArt49) : Bool :=
  match c with
  | .discrepanciaMenorSinFalta => false
  | _ => true

/-- Art. 50 LC: mayoría de votos, voto adicional cuando un socio tiene mayor aporte y recurso de minoría. -/
def resolucionNombreColectivoValidaArt50
    (pactoUnanimidad alcanzadoUnanimidad tieneMayoriaVotos unSoloSocioMayorAporte cuentaVotoAdicionalOtro : Bool) : Bool :=
  if pactoUnanimidad then alcanzadoUnanimidad
  else tieneMayoriaVotos && (!unSoloSocioMayorAporte || cuentaVotoAdicionalOtro)

/-- Art. 51 LC: obligatoriedad del acuerdo mayoritario en simple administración y abstención sin mayoría absoluta. -/
def acuerdoMayoriaObligaAMinoriaArt51 (simpleAdministracionOGiroSocial tieneMayoriaAbsoluta : Bool) : Bool :=
  simpleAdministracionOGiroSocial && tieneMayoriaAbsoluta

/-- Art. 52 LC: obligación solidaria frente a terceros de buena fe pese a oposición interna. -/
def actoContraOposicionConTerceroBuenaFeArt52 (terceroBuenaFe : Bool) : Bool :=
  terceroBuenaFe

/-- Art. 53 LC: obligación semestral (`6` meses) de rendición de cuentas salvo pacto en contrario. -/
def periodoRendicionCuentasMesesArt53 : Meses := ⟨6⟩

def rendicionCuentasEnPeriodoArt53 (mesesDesdeUltimaCuenta : Meses) (pactoOtroPeriodoCumplido : Bool) : Bool :=
  pactoOtroPeriodoCumplido || decide (mesesDesdeUltimaCuenta.valor ≤ periodoRendicionCuentasMesesArt53.valor)

/-- Art. 54 LC: obligaciones principales del socio en nombre colectivo (aporte, no competencia, pérdidas, daños). -/
def cumpleObligacionesSocioColectivoArt54
    (pagoAporte realizaMismaEspecieComercio tieneConsentimientoSocios participaEnPerdidas : Bool) : Bool :=
  pagoAporte && (!realizaMismaEspecieComercio || tieneConsentimientoSocios) && participaEnPerdidas

/-- Art. 55 LC: derechos esenciales del socio en nombre colectivo. -/
def ejerceDerechoSocioColectivoArt55 (esSocioColectivo : Bool) (_d : DerechoSocioColectivoArt55) : Bool :=
  esSocioColectivo

/-- Art. 56 LC: extinción en `3` meses del derecho de la compañía por contravención al Art. 54 letra b). -/
def plazoReclamoCompetenciaDeslealMesesArt56 : Meses := ⟨3⟩

def accionContravencionCompetenciaVigenteArt56 (mesesDesdeNoticiaOperacion : Meses) : Bool :=
  decide (mesesDesdeNoticiaOperacion.valor ≤ plazoReclamoCompetenciaDeslealMesesArt56.valor)

/-- Art. 57 LC: exclusión de calidad de socio para dependientes retribuidos con porción de utilidades. -/
def dependienteConParticipacionUtilidadesEsSocioArt57 (_porcentajeUtilidades : PuntosBase) : Bool :=
  false

/-- Art. 58 LC: indemnización de daños por malicia, abuso o negligencia no ratificados. -/
def socioDebeIndemnizarDanoArt58
    (maliciaAbusoONegligencia exigidoPorDemasSocios huboRatificacionExpresaOTacita : Bool) : Bool :=
  maliciaAbusoONegligencia && exigidoPorDemasSocios && !huboRatificacionExpresaOTacita

-- ============================================================================
-- 4. Compañía en Comandita Simple y Disposiciones Comunes (Arts. 59-91)
-- ============================================================================

/-- Art. 59 LC: requisitos de compañía en comandita simple y solidaridad del comanditario en razón social. -/
def comanditaSimpleValidaArt59 (soloPersonasNaturales nombreSolidariosEnRazonSocial : Bool) : Bool :=
  soloPersonasNaturales && nombreSolidariosEnRazonSocial

def comanditarioRespondeSolidariamentePorNombreArt59 (toleroNombreEnRazonSocial : Bool) : Bool :=
  toleroNombreEnRazonSocial

/-- Art. 60 LC: continuidad de la compañía pese al fallecimiento de un socio comanditario. -/
def fallecimientoComanditarioDisuelveArt60 (_fallecioComanditario : Bool) : Bool :=
  false

/-- Art. 61 LC: constitución de comandita simple con las mismas solemnidades de nombre colectivo. -/
def constitucionComanditaSimpleValidaArt61 (cumpleSolemnidadesNombreColectivo : Bool) : Bool :=
  cumpleSolemnidadesNombreColectivo

/-- Art. 62 LC: prohibición al socio comanditario de aportar su capacidad, crédito o industria. -/
def aporteComanditarioPermitidoArt62 (esCapacidadCreditoOIndustria : Bool) : Bool :=
  !esCapacidadCreditoOIndustria

/-- Art. 63 LC: exigencia de consentimiento de demás socios y nueva escritura para cesión del comanditario. -/
def cesionDerechosComanditarioValidaArt63 (consentimientoDemasSocios nuevaEscrituraSocial : Bool) : Bool :=
  consentimientoDemasSocios && nuevaEscrituraSocial

/-- Art. 64 LC: régimen mixto aplicable cuando hay dos o más socios nombrados y solidarios. -/
def regimenAplicableComanditaMixtaArt64 (esSocioSolidarioNombrado : Bool) : Bool :=
  esSocioSolidarioNombrado

/-- Art. 65 LC: designación de administradores entre socios solidarios por mayoría salvo pacto. -/
def designacionAdminComanditaSimpleValidaArt65
    (designadoEsSocioSolidario mayoriaVotosSolidarios pactoEnContrarioCumplido : Bool) : Bool :=
  designadoEsSocioSolidario && (mayoriaVotosSolidarios || pactoEnContrarioCumplido)

/-- Art. 66 LC: puesta de manifiesto del balance al comanditario durante al menos `30` días. -/
def plazoMinimoExamenBalanceDiasArt66 : Dias := ⟨30⟩

def plazoExamenBalanceComanditaValidoArt66 (diasDeManifiesto : Dias) : Bool :=
  decide (diasDeManifiesto.valor ≥ plazoMinimoExamenBalanceDiasArt66.valor)

/-- Art. 67 LC: examen, vigilancia y consejo del comanditario no constituyen acto de gestión prohibido. -/
def actividadVigilanciaComanditarioEsGestionArt67 (obstaLibertadSolidarios : Bool) : Bool :=
  obstaLibertadSolidarios

/-- Art. 68 LC: sujeción del ejercicio de vigilancia del comanditario a épocas y forma del contrato. -/
def ejercicioFacultadesComanditarioConformeContratoArt68 (respetaEpocasYFormaContrato : Bool) : Bool :=
  respetaEpocasYFormaContrato

/-- Art. 69 LC: legitimación de socios solidarios y comanditarios para pedir remoción judicial del administrador. -/
def legitimadoSolicitarRemocionAdminComanditaArt69 (esSolidarioOComanditario causalRemocionArt49 : Bool) : Bool :=
  esSolidarioOComanditario && causalRemocionArt49

/-- Art. 70 LC: pérdida de examen de libros para comanditario en negocio competidor con oposición de intereses. -/
def comanditarioConservaDerechoExamenLibrosArt70
    (enOtroNegocioMismaFinalidad interesesEnOposicion : Bool) : Bool :=
  !(enOtroNegocioMismaFinalidad && interesesEnOposicion)

/-- Art. 71 LC: aplicabilidad de Arts. 55, 56 y 57 a los socios obligados solidariamente. -/
def aplicanReglasColectivoASolidariosArt71 (esSocioSolidario : Bool) : Bool :=
  esSocioSolidario

/-- Art. 72 LC: responsabilidad de socios comanditarios limitada al capital aportado o comprometido. -/
def limiteResponsabilidadComanditarioArt72 (capitalAportadoOComprometido deudaReclamada : CentavosUSD) : CentavosUSD :=
  ⟨Nat.min capitalAportadoOComprometido.valor deudaReclamada.valor⟩

/-- Art. 73 LC: prohibición de actos de gestión por comanditario bajo sanción de responsabilidad solidaria total. -/
def comanditarioIncurreResponsabilidadSolidariaPorGestionArt73
    (realizoActoGestionOApoderado amplioPoderesAutorizoORatifico : Bool) : Bool :=
  realizoActoGestionOApoderado || amplioPoderesAutorizoORatifico

/-- Art. 74 LC: responsabilidad solidaria e ilimitada por actos bajo razón social de persona autorizada. -/
def responsabilidadSolidariaPorActoBajoRazonSocialArt74 (bajoRazonSocial personaAutorizada : Bool) : Bool :=
  bajoRazonSocial && personaAutorizada

/-- Art. 75 LC: responsabilidad solidaria del tercero que tolera su nombre en la razón social. -/
def responsabilidadTerceroPorNombreEnRazonSocialArt75 (noEsSocio toleroInclusionNombre : Bool) : Bool :=
  noEsSocio && toleroInclusionNombre

/-- Art. 76 LC: prohibición de beneficios especiales ni intereses al aporte de los socios. -/
def beneficioEspecialOInteresAportePermitidoArt76 (_esSocio : Bool) : Bool :=
  false

/-- Art. 77 LC: reparto solo de utilidades líquidas/realizadas y obligación de reintegro de capital disminuido. -/
def repartoUtilidadesPermitidoArt77 (utilidadesLiquidasYRealizadas capitalSocialDisminuidoReintegrado : Bool) : Bool :=
  utilidadesLiquidasYRealizadas && capitalSocialDisminuidoReintegrado

def dividendoComanditarioSujetoARepeticionArt77 (balanceDeBuenaFeConBeneficiosSuficientes : Bool) : Bool :=
  !balanceDeBuenaFeConBeneficiosSuficientes

/-- Art. 78 LC: inscripción íntegra de contrato social de compañía extranjera personalista permanente en Ecuador. -/
def companiaPersonalExtranjeraHabilitadaArt78 (contratoIntegroInscrito cumpleSeccionXIII : Bool) : Bool :=
  contratoIntegroInscrito && cumpleSeccionXIII

/-- Art. 79 LC: modificación contractual por unanimidad salvo pacto de mayoría y separación en `30` días. -/
def plazoSeparacionReformaDiasArt79 : Dias := ⟨30⟩

def reformaContratoSocialYDesistimientoArt79
    (unanimidad pactoMayoriaCumplido esSeparacion : Bool) (diasDesdeResolucionParaSepararse : Dias) : Bool :=
  if esSeparacion then decide (diasDesdeResolucionParaSepararse.valor ≤ plazoSeparacionReformaDiasArt79.valor)
  else unanimidad || pactoMayoriaCumplido

/-- Art. 80 LC: facultad de socios no administradores de nombrar interventor de contabilidad y documentos. -/
def puedeDesignarInterventorSocietarioArt80 (esSocioAdministrador : Bool) : Bool :=
  !esSocioAdministrador

/-- Art. 81 LC: responsabilidad del nuevo socio admitido por todas las obligaciones sociales anteriores. -/
def nuevoSocioRespondeObligacionesAnterioresArt81 (_pactoEnContrarioEntreSocios : Bool) : Bool :=
  true

/-- Art. 82 LC: causales taxativas de exclusión de socio y subsistencia del resarcimiento de daños. -/
def procedeExclusionSocioArt82 (c : CausalExclusionSocioArt82) : Bool :=
  match c with
  | .desempenoRegularSinFalta => false
  | _ => true

/-- Art. 83 LC: subsistencia de la sociedad tras exclusión, sujeción a pérdidas y obligación hasta registro. -/
def efectosExclusionSocioArt83 (obligacionAnteriorARegistroExclusion : Bool) : Bool :=
  obligacionAnteriorARegistroExclusion

/-- Art. 84 LC: ausencia de vínculo jurídico entre la compañía y el sub-asociado de un socio. -/
def asociadoDeSocioTieneRelacionConCompaniaArt84 (_participaEnUtilidadesSocio : Bool) : Bool :=
  false

/-- Art. 85 LC: obligación de gerentes de presentar escritura de cambio de razón social ante juez de lo civil. -/
def presentacionCambioRazonSocialValidaArt85 (presentoEscrituraAJuezCivilDomicilio : Bool) : Bool :=
  presentoEscrituraAJuezCivilDomicilio

/-- Art. 86 LC: publicación del extracto de cambio de razón social durante `3` días seguidos. -/
def diasPublicacionCambioRazonSocialArt86 : Dias := ⟨3⟩

def publicacionCambioRazonSocialValidaArt86 (diasConsecutivosPublicacion : Dias) : Bool :=
  decide (diasConsecutivosPublicacion.valor ≥ diasPublicacionCambioRazonSocialArt86.valor)

/-- Art. 87 LC: término fatal de `6` días desde última publicación para oposición de acreedores. -/
def terminoOposicionCambioRazonSocialDiasArt87 : Dias := ⟨6⟩

def oposicionCambioRazonSocialEnTerminoArt87 (diasDesdeUltimaPublicacion : Dias) (expresaMotivosPorEscrito : Bool) : Bool :=
  expresaMotivosPorEscrito && decide (diasDesdeUltimaPublicacion.valor ≤ terminoOposicionCambioRazonSocialDiasArt87.valor)

/-- Art. 88 LC: términos improrrogables de `2` días para contestación y `4` días perentorios de prueba. -/
def terminoContestacionOposicionDiasArt88 : Dias := ⟨2⟩
def terminoPruebaOposicionDiasArt88 : Dias := ⟨4⟩

def tramiteOposicionEnTerminosArt88 (diasContestacion diasPrueba : Dias) : Bool :=
  decide (diasContestacion.valor ≤ terminoContestacionOposicionDiasArt88.valor) &&
  decide (diasPrueba.valor ≤ terminoPruebaOposicionDiasArt88.valor)

/-- Art. 89 LC: orden judicial de inscripción al vencer término del Art. 87 sin oposiciones. -/
def ordenaInscripcionSinOposicionArt89 (vencioTerminoArt87 huboOposicion : Bool) : Bool :=
  vencioTerminoArt87 && !huboOposicion

/-- Art. 90 LC: rechazo de plano de incidentes sin suspensión ni prórroga de términos de Arts. 87 y 88. -/
def incidenteSuspendeTerminoOposicionArt90 (_provocaIncidente : Bool) : Bool :=
  false

/-- Art. 91 LC: responsabilidad solidaria de nuevos socios ante acreedores anteriores por contravención Arts. 85-90. -/
def sancionContravencionCambioRazonSocialArt91 (contravinoArts85a90 : Bool) : Bool :=
  contravinoArts85a90

-- ============================================================================
-- 5. Compañía de Responsabilidad Limitada (Arts. 93-102; Art. 101 derogado)
-- ============================================================================

/-- Art. 93 LC: mercantilidad objetiva de la compañía limitada sin atribuir calidad de comerciante a socios. -/
def companiaLtdaEsMercantilYIntegranteComercianteArt93 (consultaEsMercantil : Bool) : Bool :=
  consultaEsMercantil

/-- Art. 94 LC: prohibición de operaciones de banco, seguros, capitalización y ahorro en Cía. Ltda. -/
def objetoSocialCiaLtdaPermitidoArt94 (g : GiroCiaLtdaArt94) : Bool :=
  match g with
  | .actoCivilOMercantilLicito => true
  | _ => false

/-- Art. 95 LC: máximo de `15` socios en la compañía de responsabilidad limitada. -/
def maxSociosCiaLtdaArt95 : Nat := 15

def numeroSociosCiaLtdaValidoArt95 (numSocios : Nat) : Bool :=
  numSocios ≥ 1 && decide (numSocios ≤ maxSociosCiaLtdaArt95)

/-- Art. 96 LC: principio de existencia de la compañía de responsabilidad limitada desde inscripción registral. -/
def existeCiaLtdaPorInscripcionArt96 (inscritoContratoEnRegistroMercantil : Bool) : Bool :=
  inscritoContratoEnRegistroMercantil

/-- Art. 97 LC: calificación fiscal y tributaria de la compañía de responsabilidad limitada como sociedad de capital. -/
def esSociedadDeCapitalTributariaArt97 (esCiaLtda : Bool) : Bool :=
  esCiaLtda

/-- Art. 98 LC: capacidad civil para contratar y dispensa de autorización especial al menor emancipado comerciante. -/
def capacidadConstituirCiaLtdaArt98 (capacidadCivilParaContratar menorEmancipadoAutorizadoComerciar : Bool) : Bool :=
  capacidadCivilParaContratar || menorEmancipadoAutorizadoComerciar

/-- Art. 99 LC: prohibición de constituir compañía limitada entre padres e hijos no emancipados o entre cónyuges. -/
def relacionPermitidaConstituirCiaLtdaArt99 (entrePadresEHijosNoEmancipados entreConyuges : Bool) : Bool :=
  !entrePadresEHijosNoEmancipados && !entreConyuges

/-- Art. 100 LC: admisión de personas jurídicas (no banco/seguros/capitalización/ahorro) y capital nominativo extranjero. -/
def personaJuridicaPuedeSerSociaLtdaArt100
    (esBancoSeguroCapOAhorro esExtranjera capitalSoloNominativo : Bool) : Bool :=
  !esBancoSeguroCapOAhorro && (!esExtranjera || capitalSoloNominativo)

/-- Art. 102 LC: capital mínimo, suscripción `100 %`, pago mínimo `50 %` (`5000` bps) y saldo en máx. `12` meses. -/
def porcentajeMinimoPagoParticipacionBpsArt102 : PuntosBase := ⟨5000⟩
def plazoMaxIntegracionSaldoMesesArt102 : Meses := ⟨12⟩

def capitalConstitucionCiaLtdaValidoArt102
    (cumpleMinimoSCVS : Bool) (capitalTotal capitalSuscrito capitalPagado : CentavosUSD) (plazoSaldoMeses : Meses) : Bool :=
  cumpleMinimoSCVS &&
  capitalTotal.valor > 0 &&
  capitalSuscrito.valor == capitalTotal.valor &&
  decide (capitalPagado.valor * 10000 ≥ capitalTotal.valor * porcentajeMinimoPagoParticipacionBpsArt102.valor) &&
  decide (plazoSaldoMeses.valor ≤ plazoMaxIntegracionSaldoMesesArt102.valor)

-- ============================================================================
-- 6. Clasificación 100 % exhaustiva del Bloque01 (105/105 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-3", categoria := .regla_derrotable, resumen := "Objeto social lícito y obligación por actos ultra vires frente a terceros de buena fe.", funcionesAsociadas := ["objetoSocialLicitoArt3", "companiaObligadaPorActoUltraViresArt3"] }
  , { unidadId := "art-4", categoria := .regla_determinista, resumen := "Domicilio contractual de la compañía y domicilio especial de sucursales con factor.", funcionesAsociadas := ["domicilioCompaniaAplicableArt4"] }
  , { unidadId := "art-5", categoria := .regla_determinista, resumen := "Obligación de domicilio principal en territorio nacional ecuatoriano.", funcionesAsociadas := ["domicilioPrincipalEnEcuadorValidoArt5"] }
  , { unidadId := "art-6", categoria := .regla_mixta, resumen := "Apoderado obligatorio, domiciliación previa en obra/servicio público y regla accionista extranjera.", funcionesAsociadas := ["ActividadCompaniaExtranjeraArt6", "requiereDomiciliacionEcuadorArt6", "contratoCompaniaExtranjeraValidoArt6"] }
  , { unidadId := "art-7", categoria := .regla_determinista, resumen := "Responsabilidad personal de ejecutores o tenedores de bienes ante omisión de apoderado.", funcionesAsociadas := ["responsabilidadPersonalPorOmisionApoderadoArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "Suspensión de juicio y término perentorio de 3 días para probar existencia de apoderado.", funcionesAsociadas := ["terminoPruebaApoderadoDiasArt8", "procedeContinuacionJuicioContraEjecutorArt8"] }
  , { unidadId := "art-9", categoria := .regla_determinista, resumen := "Representación por curador dativo de compañías sin representante como deudor que se oculta.", funcionesAsociadas := ["procedeCuradorDativoArt9"] }
  , { unidadId := "art-10", categoria := .regla_mixta, resumen := "Aporte de bienes en dominio, inscripción en 180 días y diferencia neta en gravámenes.", funcionesAsociadas := ["plazoInscripcionAporteBienDiasArt10", "inscripcionAporteBienEnPlazoArt10", "montoParticipacionesAporteGravadoArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Responsabilidad personal e ilimitada por actos a nombre de compañía no constituida.", funcionesAsociadas := ["responsabilidadPorCompaniaNoConstituidaArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Ineficacia frente a terceros de limitaciones contractuales a facultades de administradores.", funcionesAsociadas := ["limitacionRepresentacionOponibleATercerosArt12"] }
  , { unidadId := "art-13", categoria := .regla_mixta, resumen := "Inscripción de nombramiento en 30 días y duración máxima de 5 años del administrador.", funcionesAsociadas := ["plazoInscripcionNombramientoDiasArt13", "maxDuracionCargoAdminAniosArt13", "inscripcionNombramientoEnPlazoArt13", "duracionCargoAdminValidaArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Multa diaria por retardo en inscripción de nombramiento vencido el plazo del Art. 13.", funcionesAsociadas := ["minMultaDiariaRetardoArt14", "maxMultaDiariaRetardoArt14", "multaDiariaRetardoValidaArt14"] }
  , { unidadId := "art-15", categoria := .regla_mixta, resumen := "Acceso ilimitado a balances/actas y acceso irrestricto a libros con 50 % o umbral estatutario > 25 %.", funcionesAsociadas := ["umbralAccesoIrrestrictoBpsArt15", "pisoEstatutarioAccesoBpsArt15", "umbralEstatutarioAccesoValidoArt15", "accesoInformacionAdminPermitidoArt15"] }
  , { unidadId := "art-16", categoria := .regla_derrotable, resumen := "Propiedad de denominación social y autorización de matriz en grupo empresarial.", funcionesAsociadas := ["usoNombreGrupoEmpresarialValidoArt16"] }
  , { unidadId := "art-17", categoria := .regla_mixta, resumen := "Personalidad jurídica distinta y levantamiento del velo solo por sentencia judicial o laudo arbitral.", funcionesAsociadas := ["AutoridadVeloSocietarioArt17", "levantamientoVeloSocietarioValidoArt17"] }
  , { unidadId := "art-17-a", categoria := .regla_determinista, resumen := "Trámite ordinario de acción de levantamiento del velo societario y medidas preventivas.", funcionesAsociadas := ["accionVeloSocietarioProcedenteArt17A"] }
  , { unidadId := "art-17-b", categoria := .regla_derrotable, resumen := "Prescripción de 6 años y carácter subsidiario de la acción de levantamiento del velo.", funcionesAsociadas := ["prescripcionVeloSocietarioAniosArt17B", "accionVeloSocietarioAdmisibleArt17B"] }
  , { unidadId := "art-18", categoria := .regla_determinista, resumen := "Registro de sociedades SCVS con remisión gratuita desde el Registro Mercantil.", funcionesAsociadas := ["obligacionRemisionRegistroMercantilArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Habilitación comercial por Registro Mercantil y por Registro de Sociedades SCVS en SAS.", funcionesAsociadas := ["companiaHabilitadaComercioArt19"] }
  , { unidadId := "art-20", categoria := .regla_mixta, resumen := "Envío anual en primer cuatrimestre e identificación bursátil de accionistas con >= 10 %.", funcionesAsociadas := ["cuatrimestrePresentacionMesMaxArt20", "umbralAccionistaBursatilBpsArt20", "cumpleReporteAnualSCVSArt20", "requiereIdentificarAccionistaBursatilArt20"] }
  , { unidadId := "art-20-innum-1", categoria := .regla_derrotable, resumen := "Paridad de género en directorios de 3 o más integrantes (1 femenino por cada 3).", funcionesAsociadas := ["minIntegrantesDirectorioGeneroArt20Innum1", "cumpleCuotaGeneroDirectorioArt20Innum1"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Comunicación de transferencias de acciones/participaciones a SCVS en 8 días.", funcionesAsociadas := ["plazoComunicarTransferenciaDiasArt21", "comunicacionTransferenciaEnPlazoArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Exención de autorización estatal previa para inversión extranjera societaria.", funcionesAsociadas := ["inversionExtranjeraRequiereAutorizacionPreviaArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Envío de información anual en primer cuatrimestre por compañías extranjeras en Ecuador.", funcionesAsociadas := ["reporteAnualCompaniaExtranjeraValidoArt23"] }
  , { unidadId := "art-24", categoria := .regla_derrotable, resumen := "Facultad discrecional de SCVS para exigir datos a compañías no sujetas a su vigilancia.", funcionesAsociadas := ["scvsPuedeExigirDatosNoSujetaArt24"] }
  , { unidadId := "art-25", categoria := .regla_derrotable, resumen := "Entrega de estados financieros requeridos por el Superintendente dentro de 15 días.", funcionesAsociadas := ["plazoEntregaRequerimientoSCVSDiasArt25", "entregaRequerimientoSCVSEnPlazoArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Terminación anual del ejercicio económico cada 31 de diciembre.", funcionesAsociadas := ["mesCierreEjercicioArt26", "diaCierreEjercicioArt26", "esFechaCierreEjercicioArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Reglamentación SCVS para presentación de documentos en compañías limitadas.", funcionesAsociadas := ["reglamentaPresentacionCiaLtdaArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Presentación condensada anual para compañías agrícolas sujetas a SCVS.", funcionesAsociadas := ["presentacionCondensadaAgricolaValidaArt28"] }
  , { unidadId := "art-29", categoria := .definicion, resumen := "Definición de compañía en formación no inscrita e inoponibilidad a terceros.", funcionesAsociadas := ["esCompaniaEnFormacionArt29"] }
  , { unidadId := "art-29-1", categoria := .regla_determinista, resumen := "Separación tras 3 meses sin inscripción y efecto luego de 15 días de notificación notarial.", funcionesAsociadas := ["mesesEsperaInscripcionSeparacionArt29_1", "diasEfectoSeparacionNotarialArt29_1", "separacionCompaniaEnFormacionValidaArt29_1"] }
  , { unidadId := "art-29-2", categoria := .definicion, resumen := "Definición de sociedad de hecho y restitución de patrimonio a aportantes.", funcionesAsociadas := ["CausalSociedadDeHechoArt29_2", "esSociedadDeHechoArt29_2"] }
  , { unidadId := "art-29-3", categoria := .regla_determinista, resumen := "Carencia de personalidad jurídica y régimen interno de sociedades en formación o de hecho.", funcionesAsociadas := ["tienePersonalidadJuridicaEnFormacionOHechoArt29_3"] }
  , { unidadId := "art-30", categoria := .regla_mixta, resumen := "Responsabilidad solidaria en formación y cese por ratificación dentro de 3 meses.", funcionesAsociadas := ["plazoRatificacionActosEnFormacionMesesArt30", "cesaResponsabilidadSolidariaEnFormacionArt30"] }
  , { unidadId := "art-31", categoria := .regla_mixta, resumen := "Embargo de acciones/participaciones prendadas y preferencia de consocio en remate.", funcionesAsociadas := ["embargoParticipacionOAccionValidoArt31", "preferenciaConsocioEnRemateArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Sujeción de compañías constituidas bajo leyes anteriores a la Ley de Compañías.", funcionesAsociadas := ["sujetaALeyVigenteCompaniaAnteriorArt32"] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "Sujeción de reformas estatutarias y actos societarios a solemnidades de fundación.", funcionesAsociadas := ["ActoModificatorioSocietarioArt33", "requiereSolemnidadesFundacionArt33"] }
  , { unidadId := "art-34", categoria := .regla_derrotable, resumen := "Convalidación retroactiva de omisiones subsanables libre de impuestos.", funcionesAsociadas := ["convalidacionSocietariaProcedenteArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "Causales taxativas en que no procede subsanación ni convalidación societaria.", funcionesAsociadas := ["ImpedimentoConvalidacionArt35", "prohibidaConvalidacionArt35"] }
  , { unidadId := "art-36", categoria := .definicion, resumen := "Definición de compañía en nombre colectivo por personas naturales bajo razón social.", funcionesAsociadas := ["nombreColectivoValidoArt36"] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Escritura pública y prohibición de prueba testimonial contra su texto en nombre colectivo.", funcionesAsociadas := ["formaYPruebaNombreColectivoArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Aprobación judicial, publicación única de extracto e inscripción en Registro Mercantil.", funcionesAsociadas := ["ExtractoNombreColectivoArt38", "extractoNombreColectivoValidoArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Término de 15 días desde la escritura para solicitar publicación al juez de lo civil.", funcionesAsociadas := ["terminoSolicitarPublicacionDiasArt39", "publicacionSolicitadaEnTerminoArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Conservación de razón social sucesora o continuación por muerte con herederos.", funcionesAsociadas := ["conservacionRazonSocialSucesoraValidaArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Nueva escritura pública, extracto e inscripción para prórroga o cambio de razón social.", funcionesAsociadas := ["reformaPlazoORazonSocialValidaArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Capacidad mercantil y prohibición a personas jurídicas en compañía en nombre colectivo.", funcionesAsociadas := ["capacidadSocioNombreColectivoArt42"] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Pago mínimo del 50 % del capital suscrito para constituir compañía en nombre colectivo.", funcionesAsociadas := ["porcentajeMinimoPagoNombreColectivoBpsArt43", "capitalInicialNombreColectivoValidoArt43"] }
  , { unidadId := "art-44", categoria := .regla_derrotable, resumen := "Administración conjunta supletoria o restringida a socios designados en contrato.", funcionesAsociadas := ["firmaObligaACompaniaNombreColectivoArt44"] }
  , { unidadId := "art-45", categoria := .regla_derrotable, resumen := "Facultades amplias de administradores para fines sociales salvo limitación contractual.", funcionesAsociadas := ["actoAdministradorAutorizadoArt45"] }
  , { unidadId := "art-46", categoria := .regla_derrotable, resumen := "Requisito de mayoría de socios para gravar o enajenar inmuebles salvo pacto.", funcionesAsociadas := ["gravamenOEnajenacionInmuebleAutorizadoArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Delegación del cargo de administrador solo con mayoría de socios y en otro socio.", funcionesAsociadas := ["delegacionCargoAdministradorValidaArt47"] }
  , { unidadId := "art-48", categoria := .regla_derrotable, resumen := "Nombramiento de administradores por mayoría de votos salvo estipulación contraria.", funcionesAsociadas := ["nombramientoAdministradorValidoArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Remoción del administrador únicamente por dolo, culpa grave o inhabilidad.", funcionesAsociadas := ["CausalRemocionAdminArt49", "procedeRemocionAdministradorArt49"] }
  , { unidadId := "art-50", categoria := .regla_mixta, resumen := "Mayoría de votos, voto adicional por mayor aporte y apelación judicial de minoría.", funcionesAsociadas := ["resolucionNombreColectivoValidaArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Alcance de acuerdos mayoritarios a simple administración y abstención sin mayoría absoluta.", funcionesAsociadas := ["acuerdoMayoriaObligaAMinoriaArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista, resumen := "Obligación solidaria frente a terceros de buena fe pese a oposición en el acto.", funcionesAsociadas := ["actoContraOposicionConTerceroBuenaFeArt52"] }
  , { unidadId := "art-53", categoria := .regla_derrotable, resumen := "Rendición de cuentas semestral (6 meses) de administradores salvo pacto.", funcionesAsociadas := ["periodoRendicionCuentasMesesArt53", "rendicionCuentasEnPeriodoArt53"] }
  , { unidadId := "art-54", categoria := .regla_mixta, resumen := "Obligaciones del socio colectivo: aporte, no competencia, pérdidas y resarcimiento.", funcionesAsociadas := ["cumpleObligacionesSocioColectivoArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista, resumen := "Derechos del socio colectivo a utilidades, deliberación, control, voto y revocación.", funcionesAsociadas := ["DerechoSocioColectivoArt55", "ejerceDerechoSocioColectivoArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Extinción en 3 meses de acciones de la compañía por competencia desleal del socio.", funcionesAsociadas := ["plazoReclamoCompetenciaDeslealMesesArt56", "accionContravencionCompetenciaVigenteArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Dependientes retribuidos con utilidades no se reputan socios.", funcionesAsociadas := ["dependienteConParticipacionUtilidadesEsSocioArt57"] }
  , { unidadId := "art-58", categoria := .regla_derrotable, resumen := "Indemnización de daños por malicia, abuso o negligencia no ratificados.", funcionesAsociadas := ["socioDebeIndemnizarDanoArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "Comandita simple entre socios solidarios y comanditarios, solo personas naturales.", funcionesAsociadas := ["comanditaSimpleValidaArt59", "comanditarioRespondeSolidariamentePorNombreArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "No disolución de comandita simple por fallecimiento de socio comanditario.", funcionesAsociadas := ["fallecimientoComanditarioDisuelveArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "Solemnidades de constitución de comandita simple idénticas a nombre colectivo.", funcionesAsociadas := ["constitucionComanditaSimpleValidaArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "Prohibición al comanditario de aportar capacidad, crédito o industria.", funcionesAsociadas := ["aporteComanditarioPermitidoArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Cesión de derechos del comanditario sujeta a consentimiento y nueva escritura.", funcionesAsociadas := ["cesionDerechosComanditarioValidaArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Reglas aplicables cuando coexisten varios socios solidarios y meros comanditarios.", funcionesAsociadas := ["regimenAplicableComanditaMixtaArt64"] }
  , { unidadId := "art-65", categoria := .regla_derrotable, resumen := "Designación de administradores en comandita simple entre solidarios por mayoría.", funcionesAsociadas := ["designacionAdminComanditaSimpleValidaArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista, resumen := "Plazo mínimo de 30 días de manifiesto del balance para examen del comanditario.", funcionesAsociadas := ["plazoMinimoExamenBalanceDiasArt66", "plazoExamenBalanceComanditaValidoArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista, resumen := "Vigilancia, examen y consejo del comanditario sin obstar gestión de solidarios.", funcionesAsociadas := ["actividadVigilanciaComanditarioEsGestionArt67"] }
  , { unidadId := "art-68", categoria := .regla_determinista, resumen := "Ejercicio de facultades del comanditario conforme a épocas y forma del contrato.", funcionesAsociadas := ["ejercicioFacultadesComanditarioConformeContratoArt68"] }
  , { unidadId := "art-69", categoria := .regla_determinista, resumen := "Legitimación de solidarios y comanditarios para pedir remoción judicial de administrador.", funcionesAsociadas := ["legitimadoSolicitarRemocionAdminComanditaArt69"] }
  , { unidadId := "art-70", categoria := .regla_derrotable, resumen := "Pérdida de derecho de examen de libros por participación en negocio competidor opuesto.", funcionesAsociadas := ["comanditarioConservaDerechoExamenLibrosArt70"] }
  , { unidadId := "art-71", categoria := .regla_determinista, resumen := "Extensión de Arts. 55, 56 y 57 a los socios obligados solidariamente.", funcionesAsociadas := ["aplicanReglasColectivoASolidariosArt71"] }
  , { unidadId := "art-72", categoria := .regla_determinista, resumen := "Limitación de responsabilidad del comanditario al capital aportado o comprometido.", funcionesAsociadas := ["limiteResponsabilidadComanditarioArt72"] }
  , { unidadId := "art-73", categoria := .regla_determinista, resumen := "Prohibición de actos de gestión al comanditario bajo responsabilidad solidaria total.", funcionesAsociadas := ["comanditarioIncurreResponsabilidadSolidariaPorGestionArt73"] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "Responsabilidad solidaria e ilimitada por actos bajo razón social autorizada.", funcionesAsociadas := ["responsabilidadSolidariaPorActoBajoRazonSocialArt74"] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "Solidaridad del tercero que tolera su nombre en la razón social y sanción por usurpación.", funcionesAsociadas := ["responsabilidadTerceroPorNombreEnRazonSocialArt75"] }
  , { unidadId := "art-76", categoria := .regla_determinista, resumen := "Prohibición de beneficios especiales ni intereses al aporte de los socios.", funcionesAsociadas := ["beneficioEspecialOInteresAportePermitidoArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "Reparto exclusivo de utilidades líquidas y reintegro previo de capital disminuido.", funcionesAsociadas := ["repartoUtilidadesPermitidoArt77", "dividendoComanditarioSujetoARepeticionArt77"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "Inscripción íntegra de contrato social de compañía personalista extranjera permanente.", funcionesAsociadas := ["companiaPersonalExtranjeraHabilitadaArt78"] }
  , { unidadId := "art-79", categoria := .regla_derrotable, resumen := "Modificación unánime salvo pacto de mayoría y derecho de separación en 30 días.", funcionesAsociadas := ["plazoSeparacionReformaDiasArt79", "reformaContratoSocialYDesistimientoArt79"] }
  , { unidadId := "art-80", categoria := .regla_determinista, resumen := "Derecho de socios no administradores a designar interventor de contabilidad.", funcionesAsociadas := ["puedeDesignarInterventorSocietarioArt80"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Responsabilidad del nuevo socio admitido por todas las obligaciones anteriores.", funcionesAsociadas := ["nuevoSocioRespondeObligacionesAnterioresArt81"] }
  , { unidadId := "art-82", categoria := .regla_mixta, resumen := "Causales taxativas de exclusión de socio sin liberación de daños y perjuicios.", funcionesAsociadas := ["CausalExclusionSocioArt82", "procedeExclusionSocioArt82"] }
  , { unidadId := "art-83", categoria := .regla_determinista, resumen := "Subsistencia social tras exclusión y obligaciones hasta registro de exclusión.", funcionesAsociadas := ["efectosExclusionSocioArt83"] }
  , { unidadId := "art-84", categoria := .regla_determinista, resumen := "Ausencia de relación jurídica del sub-asociado de un socio con la compañía.", funcionesAsociadas := ["asociadoDeSocioTieneRelacionConCompaniaArt84"] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Presentación al juez civil de escritura de cambio de razón social para inscripción.", funcionesAsociadas := ["presentacionCambioRazonSocialValidaArt85"] }
  , { unidadId := "art-86", categoria := .regla_determinista, resumen := "Publicación de extracto de cambio de razón social durante 3 días consecutivos.", funcionesAsociadas := ["diasPublicacionCambioRazonSocialArt86", "publicacionCambioRazonSocialValidaArt86"] }
  , { unidadId := "art-87", categoria := .regla_determinista, resumen := "Término perentorio de 6 días desde última publicación para oposición de acreedores.", funcionesAsociadas := ["terminoOposicionCambioRazonSocialDiasArt87", "oposicionCambioRazonSocialEnTerminoArt87"] }
  , { unidadId := "art-88", categoria := .regla_determinista, resumen := "Términos de 2 días de contestación y 4 días de prueba en oposición a cambio de razón social.", funcionesAsociadas := ["terminoContestacionOposicionDiasArt88", "terminoPruebaOposicionDiasArt88", "tramiteOposicionEnTerminosArt88"] }
  , { unidadId := "art-89", categoria := .regla_determinista, resumen := "Orden judicial de inscripción al vencer término sin solicitudes de oposición.", funcionesAsociadas := ["ordenaInscripcionSinOposicionArt89"] }
  , { unidadId := "art-90", categoria := .regla_determinista, resumen := "Improrrogabilidad e insuspendibilidad de términos de Arts. 87 y 88 ante incidentes.", funcionesAsociadas := ["incidenteSuspendeTerminoOposicionArt90"] }
  , { unidadId := "art-91", categoria := .regla_determinista, resumen := "Responsabilidad civil solidaria y sanción por contravención en cambio de razón social.", funcionesAsociadas := ["sancionContravencionCambioRazonSocialArt91"] }
  , { unidadId := "art-93", categoria := .regla_determinista, resumen := "Mercantilidad de la compañía limitada sin atribuir calidad de comerciante a socios.", funcionesAsociadas := ["companiaLtdaEsMercantilYIntegranteComercianteArt93"] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "Objeto civil o mercantil permitido con exclusión de banco, seguros, capitalización y ahorro.", funcionesAsociadas := ["GiroCiaLtdaArt94", "objetoSocialCiaLtdaPermitidoArt94"] }
  , { unidadId := "art-95", categoria := .regla_determinista, resumen := "Límite máximo de 15 socios en la compañía de responsabilidad limitada.", funcionesAsociadas := ["maxSociosCiaLtdaArt95", "numeroSociosCiaLtdaValidoArt95"] }
  , { unidadId := "art-96", categoria := .regla_determinista, resumen := "Principio de existencia desde inscripción del contrato social en Registro Mercantil.", funcionesAsociadas := ["existeCiaLtdaPorInscripcionArt96"] }
  , { unidadId := "art-97", categoria := .regla_determinista, resumen := "Calificación tributaria de la compañía limitada como sociedad de capital.", funcionesAsociadas := ["esSociedadDeCapitalTributariaArt97"] }
  , { unidadId := "art-98", categoria := .regla_determinista, resumen := "Capacidad civil para constituir compañía limitada y regla del menor emancipado comerciante.", funcionesAsociadas := ["capacidadConstituirCiaLtdaArt98"] }
  , { unidadId := "art-99", categoria := .regla_determinista, resumen := "Prohibición de constituir compañía limitada entre cónyuges o padres e hijos no emancipados.", funcionesAsociadas := ["relacionPermitidaConstituirCiaLtdaArt99"] }
  , { unidadId := "art-100", categoria := .regla_determinista, resumen := "Admisión de personas jurídicas y exigencia de capital nominativo en socias extranjeras.", funcionesAsociadas := ["personaJuridicaPuedeSerSociaLtdaArt100"] }
  , { unidadId := "art-101", categoria := .no_operativa, resumen := "Artículo derogado sin texto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "Suscripción 100 %, pago mínimo del 50 % e integración del saldo hasta en 12 meses.", funcionesAsociadas := ["porcentajeMinimoPagoParticipacionBpsArt102", "plazoMaxIntegracionSaldoMesesArt102", "capitalConstitucionCiaLtdaValidoArt102"] }
  ]

-- ============================================================================
-- 7. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_lcomp_b1_administrativa_nunca_levanta_velo_art17 :
    ∀ (f : Bool), levantamientoVeloSocietarioValidoArt17 f .autoridadAdministrativa = false := by
  intro f
  unfold levantamientoVeloSocietarioValidoArt17
  simp

theorem thm_lcomp_b1_medida_cautelar_nunca_levanta_velo_art17 :
    ∀ (f : Bool), levantamientoVeloSocietarioValidoArt17 f .medidaCautelar = false := by
  intro f
  unfold levantamientoVeloSocietarioValidoArt17
  simp

theorem thm_lcomp_b1_inversion_extranjera_sin_autorizacion_previa_art22 :
    ∀ (s : Bool), inversionExtranjeraRequiereAutorizacionPreviaArt22 s = false := by
  intro s
  rfl

theorem thm_lcomp_b1_en_formacion_o_hecho_sin_personalidad_art29_3 :
    tienePersonalidadJuridicaEnFormacionOHechoArt29_3 true = false := by
  rfl

theorem thm_lcomp_b1_comanditario_no_aporta_industria_art62 :
    aporteComanditarioPermitidoArt62 true = false := by
  rfl

theorem thm_lcomp_b1_exceso_15_socios_cia_ltda_invalido_art95 :
    ∀ (n : Nat), n > 15 → numeroSociosCiaLtdaValidoArt95 n = false := by
  intro n hn
  unfold numeroSociosCiaLtdaValidoArt95 maxSociosCiaLtdaArt95
  simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right
  omega

theorem thm_lcomp_b1_conyuges_no_pueden_constituir_ltda_art99 :
    ∀ (p : Bool), relacionPermitidaConstituirCiaLtdaArt99 p true = false := by
  intro p
  unfold relacionPermitidaConstituirCiaLtdaArt99
  simp

theorem thm_lcomp_b1_dependiente_utilidades_no_es_socio_art57 :
    ∀ (p : PuntosBase), dependienteConParticipacionUtilidadesEsSocioArt57 p = false := by
  intro p
  rfl

-- ============================================================================
-- 8. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    objetoSocialLicitoArt3 false true true = true ∧
    companiaObligadaPorActoUltraViresArt3 true true = true ∧
    companiaObligadaPorActoUltraViresArt3 true false = false ∧
    domicilioCompaniaAplicableArt4 false true = true ∧
    domicilioPrincipalEnEcuadorValidoArt5 true true = true ∧
    contratoCompaniaExtranjeraValidoArt6 .obraServicioPublicoORecursoNatural true false = false ∧
    contratoCompaniaExtranjeraValidoArt6 .obraServicioPublicoORecursoNatural true true = true ∧
    responsabilidadPersonalPorOmisionApoderadoArt7 true true = true ∧
    procedeContinuacionJuicioContraEjecutorArt8 false ⟨2⟩ = false ∧
    procedeContinuacionJuicioContraEjecutorArt8 false ⟨3⟩ = false ∧
    procedeContinuacionJuicioContraEjecutorArt8 false ⟨4⟩ = true ∧
    procedeCuradorDativoArt9 true true = true ∧
    inscripcionAporteBienEnPlazoArt10 ⟨179⟩ = true ∧
    inscripcionAporteBienEnPlazoArt10 ⟨180⟩ = true ∧
    inscripcionAporteBienEnPlazoArt10 ⟨181⟩ = false ∧
    montoParticipacionesAporteGravadoArt10 ⟨1000⟩ ⟨400⟩ false false = ⟨600⟩ ∧
    responsabilidadPorCompaniaNoConstituidaArt11 false true = true ∧
    limitacionRepresentacionOponibleATercerosArt12 true = false ∧
    inscripcionNombramientoEnPlazoArt13 true ⟨29⟩ = true ∧
    inscripcionNombramientoEnPlazoArt13 true ⟨30⟩ = true ∧
    inscripcionNombramientoEnPlazoArt13 true ⟨31⟩ = false ∧
    duracionCargoAdminValidaArt13 false ⟨4⟩ = true ∧
    duracionCargoAdminValidaArt13 false ⟨5⟩ = true ∧
    duracionCargoAdminValidaArt13 false ⟨6⟩ = false ∧
    multaDiariaRetardoValidaArt14 true 9 = false ∧
    multaDiariaRetardoValidaArt14 true 10 = true ∧
    multaDiariaRetardoValidaArt14 true 11 = true ∧
    multaDiariaRetardoValidaArt14 true 199 = true ∧
    multaDiariaRetardoValidaArt14 true 200 = true ∧
    multaDiariaRetardoValidaArt14 true 201 = false := by
  decide

example :
    umbralEstatutarioAccesoValidoArt15 ⟨2500⟩ = false ∧
    umbralEstatutarioAccesoValidoArt15 ⟨2501⟩ = true ∧
    umbralEstatutarioAccesoValidoArt15 ⟨4999⟩ = true ∧
    umbralEstatutarioAccesoValidoArt15 ⟨5000⟩ = true ∧
    umbralEstatutarioAccesoValidoArt15 ⟨5001⟩ = false ∧
    accesoInformacionAdminPermitidoArt15 ⟨10000⟩ ⟨4999⟩ true = false ∧
    accesoInformacionAdminPermitidoArt15 ⟨10000⟩ ⟨5000⟩ true = true ∧
    accesoInformacionAdminPermitidoArt15 ⟨10000⟩ ⟨5001⟩ true = true ∧
    usoNombreGrupoEmpresarialValidoArt16 true true true true = true ∧
    levantamientoVeloSocietarioValidoArt17 true .sentenciaJudicial = true ∧
    accionVeloSocietarioProcedenteArt17A true true true = true ∧
    accionVeloSocietarioAdmisibleArt17B ⟨5⟩ false = true ∧
    accionVeloSocietarioAdmisibleArt17B ⟨6⟩ false = false ∧
    accionVeloSocietarioAdmisibleArt17B ⟨7⟩ false = false ∧
    obligacionRemisionRegistroMercantilArt18 true true = true ∧
    companiaHabilitadaComercioArt19 true false true = true ∧
    cumpleReporteAnualSCVSArt20 ⟨0⟩ false = false ∧
    cumpleReporteAnualSCVSArt20 ⟨1⟩ false = true ∧
    cumpleReporteAnualSCVSArt20 ⟨3⟩ false = true ∧
    cumpleReporteAnualSCVSArt20 ⟨4⟩ false = true ∧
    cumpleReporteAnualSCVSArt20 ⟨5⟩ false = false ∧
    requiereIdentificarAccionistaBursatilArt20 true ⟨10000⟩ ⟨999⟩ = false ∧
    requiereIdentificarAccionistaBursatilArt20 true ⟨10000⟩ ⟨1000⟩ = true ∧
    requiereIdentificarAccionistaBursatilArt20 true ⟨10000⟩ ⟨1001⟩ = true ∧
    cumpleCuotaGeneroDirectorioArt20Innum1 2 0 false = true ∧
    cumpleCuotaGeneroDirectorioArt20Innum1 3 0 false = false ∧
    cumpleCuotaGeneroDirectorioArt20Innum1 3 1 false = true ∧
    cumpleCuotaGeneroDirectorioArt20Innum1 4 1 false = true ∧
    cumpleCuotaGeneroDirectorioArt20Innum1 6 1 false = false ∧
    cumpleCuotaGeneroDirectorioArt20Innum1 6 2 false = true ∧
    comunicacionTransferenciaEnPlazoArt21 ⟨7⟩ = true ∧
    comunicacionTransferenciaEnPlazoArt21 ⟨8⟩ = true ∧
    comunicacionTransferenciaEnPlazoArt21 ⟨9⟩ = false := by
  decide

example :
    inversionExtranjeraRequiereAutorizacionPreviaArt22 true = false ∧
    reporteAnualCompaniaExtranjeraValidoArt23 ⟨0⟩ true = false ∧
    reporteAnualCompaniaExtranjeraValidoArt23 ⟨1⟩ true = true ∧
    reporteAnualCompaniaExtranjeraValidoArt23 ⟨4⟩ true = true ∧
    reporteAnualCompaniaExtranjeraValidoArt23 ⟨5⟩ true = false ∧
    scvsPuedeExigirDatosNoSujetaArt24 true = true ∧
    entregaRequerimientoSCVSEnPlazoArt25 ⟨14⟩ false = true ∧
    entregaRequerimientoSCVSEnPlazoArt25 ⟨15⟩ false = true ∧
    entregaRequerimientoSCVSEnPlazoArt25 ⟨16⟩ false = false ∧
    esFechaCierreEjercicioArt26 11 31 = false ∧
    esFechaCierreEjercicioArt26 12 30 = false ∧
    esFechaCierreEjercicioArt26 12 31 = true ∧
    esFechaCierreEjercicioArt26 12 32 = false ∧
    esFechaCierreEjercicioArt26 13 31 = false ∧
    reglamentaPresentacionCiaLtdaArt27 true = true ∧
    presentacionCondensadaAgricolaValidaArt28 true true = true ∧
    esCompaniaEnFormacionArt29 true false = true ∧
    separacionCompaniaEnFormacionValidaArt29_1 ⟨2⟩ false ⟨16⟩ = false ∧
    separacionCompaniaEnFormacionValidaArt29_1 ⟨3⟩ false ⟨14⟩ = false ∧
    separacionCompaniaEnFormacionValidaArt29_1 ⟨3⟩ false ⟨15⟩ = false ∧
    separacionCompaniaEnFormacionValidaArt29_1 ⟨3⟩ false ⟨16⟩ = true ∧
    separacionCompaniaEnFormacionValidaArt29_1 ⟨4⟩ false ⟨16⟩ = true ∧
    esSociedadDeHechoArt29_2 .sociedadPorAccionesSinEspecieLegal = true ∧
    esSociedadDeHechoArt29_2 .constituidaRegularmenteEInscrita = false ∧
    tienePersonalidadJuridicaEnFormacionOHechoArt29_3 false = true ∧
    cesaResponsabilidadSolidariaEnFormacionArt30 true ⟨2⟩ = true ∧
    cesaResponsabilidadSolidariaEnFormacionArt30 true ⟨3⟩ = true ∧
    cesaResponsabilidadSolidariaEnFormacionArt30 true ⟨4⟩ = false ∧
    embargoParticipacionOAccionValidoArt31 false true true = true ∧
    preferenciaConsocioEnRemateArt31 true true = true ∧
    sujetaALeyVigenteCompaniaAnteriorArt32 true = true ∧
    requiereSolemnidadesFundacionArt33 .aumentoODisminucionCapital = true ∧
    convalidacionSocietariaProcedenteArt34 false true = true ∧
    prohibidaConvalidacionArt35 .tendenciaAMonopolio = true ∧
    prohibidaConvalidacionArt35 .omisionSubsanableDeTramite = false := by
  decide

example :
    nombreColectivoValidoArt36 true true = true ∧
    formaYPruebaNombreColectivoArt37 true false = true ∧
    extractoNombreColectivoValidoArt38 ⟨true, true, true, true, true, true, true⟩ = true ∧
    publicacionSolicitadaEnTerminoArt39 ⟨14⟩ = true ∧
    publicacionSolicitadaEnTerminoArt39 ⟨15⟩ = true ∧
    publicacionSolicitadaEnTerminoArt39 ⟨16⟩ = false ∧
    conservacionRazonSocialSucesoraValidaArt40 true true = true ∧
    reformaPlazoORazonSocialValidaArt41 true true = true ∧
    capacidadSocioNombreColectivoArt42 false true false = true ∧
    capitalInicialNombreColectivoValidoArt43 ⟨10000⟩ ⟨4999⟩ = false ∧
    capitalInicialNombreColectivoValidoArt43 ⟨10000⟩ ⟨5000⟩ = true ∧
    capitalInicialNombreColectivoValidoArt43 ⟨10000⟩ ⟨5001⟩ = true ∧
    firmaObligaACompaniaNombreColectivoArt44 true true = true ∧
    actoAdministradorAutorizadoArt45 true false = true ∧
    gravamenOEnajenacionInmuebleAutorizadoArt46 false true = true ∧
    delegacionCargoAdministradorValidaArt47 true true = true ∧
    nombramientoAdministradorValidoArt48 false true = true ∧
    procedeRemocionAdministradorArt49 .culpaGrave = true ∧
    procedeRemocionAdministradorArt49 .discrepanciaMenorSinFalta = false ∧
    resolucionNombreColectivoValidaArt50 false false true true true = true ∧
    acuerdoMayoriaObligaAMinoriaArt51 true true = true ∧
    actoContraOposicionConTerceroBuenaFeArt52 true = true ∧
    rendicionCuentasEnPeriodoArt53 ⟨5⟩ false = true ∧
    rendicionCuentasEnPeriodoArt53 ⟨6⟩ false = true ∧
    rendicionCuentasEnPeriodoArt53 ⟨7⟩ false = false ∧
    cumpleObligacionesSocioColectivoArt54 true false false true = true ∧
    ejerceDerechoSocioColectivoArt55 true .controlarAdministracion = true ∧
    accionContravencionCompetenciaVigenteArt56 ⟨2⟩ = true ∧
    accionContravencionCompetenciaVigenteArt56 ⟨3⟩ = true ∧
    accionContravencionCompetenciaVigenteArt56 ⟨4⟩ = false ∧
    dependienteConParticipacionUtilidadesEsSocioArt57 ⟨1000⟩ = false ∧
    socioDebeIndemnizarDanoArt58 true true false = true := by
  decide

example :
    comanditaSimpleValidaArt59 true true = true ∧
    comanditarioRespondeSolidariamentePorNombreArt59 true = true ∧
    fallecimientoComanditarioDisuelveArt60 true = false ∧
    constitucionComanditaSimpleValidaArt61 true = true ∧
    aporteComanditarioPermitidoArt62 false = true ∧
    cesionDerechosComanditarioValidaArt63 true true = true ∧
    regimenAplicableComanditaMixtaArt64 true = true ∧
    designacionAdminComanditaSimpleValidaArt65 true true false = true ∧
    plazoExamenBalanceComanditaValidoArt66 ⟨29⟩ = false ∧
    plazoExamenBalanceComanditaValidoArt66 ⟨30⟩ = true ∧
    plazoExamenBalanceComanditaValidoArt66 ⟨31⟩ = true ∧
    actividadVigilanciaComanditarioEsGestionArt67 false = false ∧
    ejercicioFacultadesComanditarioConformeContratoArt68 true = true ∧
    legitimadoSolicitarRemocionAdminComanditaArt69 true true = true ∧
    comanditarioConservaDerechoExamenLibrosArt70 true false = true ∧
    aplicanReglasColectivoASolidariosArt71 true = true ∧
    limiteResponsabilidadComanditarioArt72 ⟨5000⟩ ⟨8000⟩ = ⟨5000⟩ ∧
    comanditarioIncurreResponsabilidadSolidariaPorGestionArt73 true false = true ∧
    responsabilidadSolidariaPorActoBajoRazonSocialArt74 true true = true ∧
    responsabilidadTerceroPorNombreEnRazonSocialArt75 true true = true ∧
    beneficioEspecialOInteresAportePermitidoArt76 true = false ∧
    repartoUtilidadesPermitidoArt77 true true = true ∧
    dividendoComanditarioSujetoARepeticionArt77 true = false ∧
    companiaPersonalExtranjeraHabilitadaArt78 true true = true ∧
    reformaContratoSocialYDesistimientoArt79 true false true ⟨29⟩ = true ∧
    reformaContratoSocialYDesistimientoArt79 true false true ⟨30⟩ = true ∧
    reformaContratoSocialYDesistimientoArt79 true false true ⟨31⟩ = false ∧
    reformaContratoSocialYDesistimientoArt79 true false false ⟨0⟩ = true ∧
    puedeDesignarInterventorSocietarioArt80 false = true ∧
    nuevoSocioRespondeObligacionesAnterioresArt81 true = true ∧
    procedeExclusionSocioArt82 .moraPagoCuotaSocial = true ∧
    procedeExclusionSocioArt82 .desempenoRegularSinFalta = false ∧
    efectosExclusionSocioArt83 true = true ∧
    asociadoDeSocioTieneRelacionConCompaniaArt84 true = false := by
  decide

example :
    presentacionCambioRazonSocialValidaArt85 true = true ∧
    publicacionCambioRazonSocialValidaArt86 ⟨2⟩ = false ∧
    publicacionCambioRazonSocialValidaArt86 ⟨3⟩ = true ∧
    publicacionCambioRazonSocialValidaArt86 ⟨4⟩ = true ∧
    oposicionCambioRazonSocialEnTerminoArt87 ⟨5⟩ true = true ∧
    oposicionCambioRazonSocialEnTerminoArt87 ⟨6⟩ true = true ∧
    oposicionCambioRazonSocialEnTerminoArt87 ⟨7⟩ true = false ∧
    tramiteOposicionEnTerminosArt88 ⟨1⟩ ⟨3⟩ = true ∧
    tramiteOposicionEnTerminosArt88 ⟨2⟩ ⟨4⟩ = true ∧
    tramiteOposicionEnTerminosArt88 ⟨3⟩ ⟨4⟩ = false ∧
    tramiteOposicionEnTerminosArt88 ⟨2⟩ ⟨5⟩ = false ∧
    ordenaInscripcionSinOposicionArt89 true false = true ∧
    incidenteSuspendeTerminoOposicionArt90 true = false ∧
    sancionContravencionCambioRazonSocialArt91 true = true ∧
    companiaLtdaEsMercantilYIntegranteComercianteArt93 true = true ∧
    objetoSocialCiaLtdaPermitidoArt94 .actoCivilOMercantilLicito = true ∧
    objetoSocialCiaLtdaPermitidoArt94 .operacionesBanco = false ∧
    numeroSociosCiaLtdaValidoArt95 0 = false ∧
    numeroSociosCiaLtdaValidoArt95 1 = true ∧
    numeroSociosCiaLtdaValidoArt95 14 = true ∧
    numeroSociosCiaLtdaValidoArt95 15 = true ∧
    numeroSociosCiaLtdaValidoArt95 16 = false ∧
    existeCiaLtdaPorInscripcionArt96 true = true ∧
    esSociedadDeCapitalTributariaArt97 true = true ∧
    capacidadConstituirCiaLtdaArt98 false true = true ∧
    relacionPermitidaConstituirCiaLtdaArt99 false false = true ∧
    personaJuridicaPuedeSerSociaLtdaArt100 false true true = true ∧
    capitalConstitucionCiaLtdaValidoArt102 true ⟨10000⟩ ⟨10000⟩ ⟨4999⟩ ⟨12⟩ = false ∧
    capitalConstitucionCiaLtdaValidoArt102 true ⟨10000⟩ ⟨10000⟩ ⟨5000⟩ ⟨11⟩ = true ∧
    capitalConstitucionCiaLtdaValidoArt102 true ⟨10000⟩ ⟨10000⟩ ⟨5000⟩ ⟨12⟩ = true ∧
    capitalConstitucionCiaLtdaValidoArt102 true ⟨10000⟩ ⟨10000⟩ ⟨5000⟩ ⟨13⟩ = false ∧
    capitalConstitucionCiaLtdaValidoArt102 true ⟨10000⟩ ⟨10000⟩ ⟨5001⟩ ⟨12⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelA.LeyCompanias.Bloque01
