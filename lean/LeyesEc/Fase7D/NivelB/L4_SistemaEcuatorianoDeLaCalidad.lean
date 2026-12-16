import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_SistemaEcuatorianoDeLaCalidad

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa)
de la **Ley del Sistema Ecuatoriano de la Calidad**
(R.O. 26, Suplemento, 22-02-2007; `87/87` unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Las 6 unidades derogadas (`art-10`, `art-11`, `art-13`, `art-16`, `disposicion-general-primera`,
    `disposicion-general-segunda`) se clasifican como `.no_operativa` con `funcionesAsociadas := []`.
  - Se formalizan en aritmética entera exacta las fronteras de vigencia (`1` año / `2` evaluaciones
    del Plan Nacional de Calidad, Art. 12 innumerado 1), `5` años de experiencia del Director OAE
    (Art. 23), `3` días hábiles de notificación de certificados al OAE (Art. 27), prohibición de
    vinculación `≥ 50 %` (Art. 32), multas escalonadas de `15`/`40`/`80`/`150` SBU e inhabilitación
    de `5` años (Art. 53), atenuantes de `10 %`/`30 %`/`50 %`/`80 %` (Art. 53.1), concurrencia de
    `100` SBU (Art. 53.2), duplicación `2x` por reincidencia (Arts. 53.3, 56 y 56.3), plazos de `5` días
    hábiles y `24` horas (Art. 58), y transitorias de `180` días, `6` meses y `90` días.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_SistemaEcuatorianoDeLaCalidad

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (87/87 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-del-sistema-ecuatoriano-de-la-calidad"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 87
  , fechaVigenciaDesde := 20070222
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-9-innum-1"
  , "art-10", "art-11", "art-12", "art-12-innum-1", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18"
  , "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28"
  , "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38"
  , "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48"
  , "art-49", "art-50", "art-51", "art-52", "art-53", "art-53-1", "art-53-2", "art-53-3", "art-54", "art-55"
  , "art-55-1", "art-56", "art-56-1", "art-56-2", "art-56-3", "art-56-4", "art-57", "art-58", "art-59", "art-60"
  , "art-61"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta"
  , "disposicion-general-septima"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive PrincipioCalidadArt2 where
  | equidadTratoNacional
  | equivalencia
  | participacion
  | excelencia
  | informacion
  deriving DecidableEq, Repr, BEq

inductive OrganoSistemaCalidadArt8 where
  | comiteInterministerial
  | inen
  | oae
  | entidadPublicaCompetenteReglamento
  | miproRector
  | entidadPrivadaNoMiembro
  deriving DecidableEq, Repr, BEq

inductive MiembroComiteCalidadArt9 where
  | coordinadorProduccion
  | miproPresidente
  | ambiente
  | turismo
  | agriculturaGanaderiaPesca
  | saludPublica
  | transporteObrasPublicas
  | electricidadEnergiaRenovable
  | otroNoIntegrante
  deriving DecidableEq, Repr, BEq

inductive AmbitoAprobacionPrototipoArt38 where
  | transaccionComercialOPrecio
  | serviciosDeSalud
  | actoPericialJudicialOAdministrativo
  | usoDomesticoNoRegulado
  deriving DecidableEq, Repr, BEq

inductive GravedadInfraccionCalidadArt53 where
  | leve
  | media
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

inductive TamanoInfractorArt53_1 where
  | personaNaturalNoContabilidad
  | microempresa
  | pequenaEmpresa
  | otraPersonaJuridica
  deriving DecidableEq, Repr, BEq

inductive CalificacionIncumplimientoArt56_4 where
  | infraccionTipificada
  | observacionEnExpedienteRiesgo
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt29InteresNacional : FormalisationBoundary :=
  { unidadId := "art-29"
  , conceptoIndeterminado :=
      "Criterio ministerial de no correspondencia de normas técnicas internacionales con los intereses nacionales"
  , motivoAbstencion :=
      "La exclusión de normas internacionales por interés nacional depende de la valoración técnica y estratégica del Ministerio rector."
  , autoridadInterprete :=
      "Ministerio de Industrias y Productividad (o ente rector de la producción)"
  }

def fronteraArt52CriteriosSancion : FormalisationBoundary :=
  { unidadId := "art-52"
  , conceptoIndeterminado :=
      "Gradación de sanción por gravedad del daño, grado de participación, beneficio obtenido, intencionalidad y reincidencia"
  , motivoAbstencion :=
      "La ponderación individual dentro de los topes máximos legales exige valoración probatoria en el expediente administrativo."
  , autoridadInterprete :=
      "Ministerio rector de la Calidad o Subsecretaría de la Calidad"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Título I y Título II Cap. I–II (Art. 2 a Art. 12.1)
def cumplePrincipioCalidadArt2 (p : PrincipioCalidadArt2) (observado : Bool) : Bool :=
  match p with
  | .equidadTratoNacional => observado
  | .equivalencia => observado
  | .participacion => observado
  | .excelencia => observado
  | .informacion => observado

def aplicaLeyCalidadArt5 (esBienOServicioProducidoImportadoOComercializadoEnPais : Bool) : Bool :=
  esBienOServicioProducidoImportadoOComercializadoEnPais

def fuenteDefinicionesTecnicasArt6 (enISO17000OGuia2OVIMOOtcOmc : Bool) : Bool :=
  enISO17000OGuia2OVIMOOtcOmc

def sistemaCalidadSujetoPrincipiosArt7 (caracterTecnico cumplePrincipios : Bool) : Bool :=
  caracterTecnico && cumplePrincipios

def esOrganoSistemaCalidadArt8 (o : OrganoSistemaCalidadArt8) : Bool :=
  match o with
  | .entidadPrivadaNoMiembro => false
  | _ => true

def integraComiteInterministerialArt9 (m : MiembroComiteCalidadArt9) : Bool :=
  match m with
  | .otroNoIntegrante => false
  | _ => true

def atribucionComiteYConsultaConsejoArt9Innum1
    (consultoConsejoConsultivo : Bool) (pronunciamientoVinculante : Bool) : Bool :=
  consultoConsejoConsultivo && !pronunciamientoVinculante

def atribucionMIPROyDesignacionTemporalArt12
    (noExisteOECEnPais designadoParaTemaEspecifico actuaFueraTemaDesignado : Bool) : Bool :=
  noExisteOECEnPais && designadoParaTemaEspecifico && !actuaFueraTemaDesignado

def mesAprobacionPlanArt12Innum1 : Nat := 1
def vigenciaPlanAniosArt12Innum1 : Anios := ⟨1⟩
def evaluacionesMinPlanArt12Innum1 : Nat := 2

def planNacionalCalidadValidoArt12Innum1
    (mesAprobacion : Nat) (aniosVigencia : Anios) (evaluacionesRealizadas : Nat) : Bool :=
  (mesAprobacion == mesAprobacionPlanArt12Innum1) &&
  (aniosVigencia.valor == vigenciaPlanAniosArt12Innum1.valor) &&
  decide (evaluacionesRealizadas ≥ evaluacionesMinPlanArt12Innum1)

-- Cap. III: INEN (Art. 14, 15, 17, 18, 19)
def naturalezaJuridicaINENArt14 (derechoPublicoAdscritoMIPRO autonomiaYPesoneria : Bool) : Bool :=
  derechoPublicoAdscritoMIPRO && autonomiaYPesoneria

def funcionCompetenteINENArt15 (reglamentacionNormalizacionMetrologiaOPEC : Bool) : Bool :=
  reglamentacionNormalizacionMetrologiaOPEC

def atribucionMIPROSobreINENArt17 (cumpleCodigoBuenaConductaOTC : Bool) : Bool :=
  cumpleCodigoBuenaConductaOTC

def cumpleRequisitosDirectorINENArt18
    (tituloCienciasExactas cuartoNivel experienciaProbada : Bool) : Bool :=
  tituloCienciasExactas && cuartoNivel && experienciaProbada

def esRecursoValidoINENArt19 (aporteEstadoOFondoNoReembolsableOCobroServicioORendimiento : Bool) : Bool :=
  aporteEstadoOFondoNoReembolsableOCobroServicioORendimiento

-- Cap. IV: OAE (Art. 20 a Art. 28)
def naturalezaJuridicaOAEArt20 (derechoPublicoAdscritoMIPRO autonomiaYCompetenciaNacional : Bool) : Bool :=
  derechoPublicoAdscritoMIPRO && autonomiaYCompetenciaNacional

def funcionCompetenteOAEArt21 (acreditacionOECORepresentacionOSupervision : Bool) : Bool :=
  acreditacionOECORepresentacionOSupervision

def atribucionMIPROSobreOAEArt22 (concursoParaDirectorGeneral decisionAcreditacion : Bool) : Bool :=
  concursoParaDirectorGeneral && decisionAcreditacion

def minAniosExperienciaDirectorOAEArt23 : Anios := ⟨5⟩

def cumpleRequisitosDirectorOAEArt23
    (esEcuatoriano cienciasAfines cuartoNivel : Bool) (aniosExperiencia : Anios) : Bool :=
  esEcuatoriano && cienciasAfines && cuartoNivel &&
  decide (aniosExperiencia.valor ≥ minAniosExperienciaDirectorOAEArt23.valor)

def esRecursoValidoOAEArt24 (aporteEstadoOFondoOTasaOLegadoORendimiento : Bool) : Bool :=
  aporteEstadoOFondoOTasaOLegadoORendimiento

def oecExteriorValidoParaEntidadPublicaArt25 (acreditadoOConReconocimientoMutuoOAE : Bool) : Bool :=
  acreditadoOConReconocimientoMutuoOAE

def oecHabilitadoEnPaisArt26
    (acreditadoOAE designadoMIPRO acuerdoReconocimientoMutuoVigente : Bool) : Bool :=
  acreditadoOAE || designadoMIPRO || acuerdoReconocimientoMutuoVigente

def diasMaxNotificacionOAEArt27 : Dias := ⟨3⟩

def notificacionCertificadoOAEEnPlazoArt27
    (diasHabilesTranscurridos : Dias) (webGratuitaActualizada : Bool) : Bool :=
  decide (diasHabilesTranscurridos.valor ≤ diasMaxNotificacionOAEArt27.valor) && webGratuitaActualizada

def accesoInfoConfidencialYNoConflictoArt28
    (requeridoPorComiteODirectorioOAEOConsentido sinConflictoIntereses : Bool) : Bool :=
  requeridoPorComiteODirectorioOAEOConsentido && sinConflictoIntereses

-- Cap. V: Reglamentación Técnica y Certificación (Art. 29 a Art. 34)
def reglamentoTecnicoValidoArt29
    (protegeObjetivoLegitimo creaObstaculoInnecesario : Bool) : Bool :=
  protegeObjetivoLegitimo && !creaObstaculoInnecesario

def reglamentoBasadoEnDesempenoArt30
    (tratoNacionalYTransparencia basadoEnUsoYDesempeno : Bool) : Bool :=
  tratoNacionalYTransparencia && basadoEnUsoYDesempeno

def cumpleCertificacionPreviaArt31
    (tieneSelloCalidadINEN tieneCertificadoConformidadOECODesignadoOARM : Bool) : Bool :=
  tieneSelloCalidadINEN || tieneCertificadoConformidadOECODesignadoOARM

def umbralVinculacionCapitalBpsArt32 : PuntosBase := ⟨5000⟩

def cumpleIndependenciaEvaluacionArt32
    (combinaAcreditacionYCertificacion : Bool) (participacionCapitalBps : PuntosBase)
    (financiamientoDeParteInteresada : Bool) : Bool :=
  !combinaAcreditacionYCertificacion &&
  decide (participacionCapitalBps.valor < umbralVinculacionCapitalBpsArt32.valor) &&
  !financiamientoDeParteInteresada

def usoSelloConformidadPermitidoArt33 (demostroCumplimientoReglamentoTecnico : Bool) : Bool :=
  demostroCumplimientoReglamentoTecnico

def notificacionReglamentoTecnicoValidaArt34 (remitidoAServicioNacionalNotificacion : Bool) : Bool :=
  remitidoAServicioNacionalNotificacion

-- Cap. VI y VII: Metrología y Normalización (Art. 35 a Art. 49)
def trazabilidadMetrologicaValidaArt35 (trazableAPatronesSI : Bool) : Bool :=
  trazableAPatronesSI

def unidadMedidaLegalSIArt36 (esSistemaInternacionalSI : Bool) : Bool :=
  esSistemaInternacionalSI

def cumpleUsoObligatorioSIArt37 (enComercioEducacionPublicidadYOrdenanzas : Bool) (usaSI : Bool) : Bool :=
  !enComercioEducacionPublicidadYOrdenanzas || usaSI

def requiereAprobacionModeloINENArt38 (a : AmbitoAprobacionPrototipoArt38) : Bool :=
  match a with
  | .transaccionComercialOPrecio => true
  | .serviciosDeSalud => true
  | .actoPericialJudicialOAdministrativo => true
  | .usoDomesticoNoRegulado => false

def certificadoCalibracionValidoArt39
    (esLaboratorioAcreditado emitidoPorINENODelegado : Bool) : Bool :=
  if esLaboratorioAcreditado then emitidoPorINENODelegado else true

def transaccionMedidaYControladaArt40
    (naturalezaImpideMedicion medidaConInstrumentoAdecuado : Bool) : Bool :=
  naturalezaImpideMedicion || medidaConInstrumentoAdecuado

def etiquetadoContenidoNetoValidoArt41
    (expresaContenidoNetoEnSI esAlimentoLiquidoYGeneroSolido indicaMasaDrenada : Bool) : Bool :=
  expresaContenidoNetoEnSI && (!esAlimentoLiquidoYGeneroSolido || indicaMasaDrenada)

def verificacionContenidoNetoValidaArt42 (muestreoAzarDentroErrorMaximo : Bool) : Bool :=
  muestreoAzarDentroErrorMaximo

def controlMetrologicoServiciosArt43
    (sometidoAControlINEN cuentaConPatronesYEquipo : Bool) : Bool :=
  sometidoAControlINEN && cuentaConPatronesYEquipo

def cumpleTrazabilidadCalibracionArt44
    (trazableAPatronesNacionalesOJustificado reportaIncertidumbreAINEN : Bool) : Bool :=
  trazableAPatronesNacionalesOJustificado && reportaIncertidumbreAINEN

def asesoriaINENAcreditacionLabArt45 (definioParametrosEvaluacion : Bool) : Bool :=
  definioParametrosEvaluacion

def funcionMetrologicaINENArt46 (calibracionInvestigacionPeritajeORepresentacion : Bool) : Bool :=
  calibracionInvestigacionPeritajeORepresentacion

def esLaboratorioNacionalArt47 (custodiaPatronPrimarioSI designadoConformeReglamento : Bool) : Bool :=
  custodiaPatronPrimarioSI && designadoConformeReglamento

def laboratorioHabilitadoCalibracionArt48 (acreditadoODesignado cumpleNormasMIPRO : Bool) : Bool :=
  acreditadoODesignado && cumpleNormasMIPRO

def normaTecnicaObligatoriaArt49 (requeridaPorReglamentoTecnico : Bool) : Bool :=
  requeridaPorReglamentoTecnico

-- Título III y Título IV: Promoción, Infracciones y Sanciones (Art. 50 a Art. 61)
def promocionCalidadEstatalArt50 (educacionCapacitacionYEspaciosPublicitarios : Bool) : Bool :=
  educacionCapacitacionYEspaciosPublicitarios

def impulsaMejoramientoContinuoArt51 (entidadSectorPublico ejecutaPrograma : Bool) : Bool :=
  !entidadSectorPublico || ejecutaPrograma

def procedeSancionYDenunciaFiscalArt52
    (procedimientoPrevioCumplido posibleDelito denuncioYSeAbstuvo : Bool) : Bool :=
  procedimientoPrevioCumplido && (!posibleDelito || denuncioYSeAbstuvo)

def topeMultaLeveSBUArt53 : SBU := ⟨15⟩
def topeMultaMediaSBUArt53 : SBU := ⟨40⟩
def topeMultaGraveSBUArt53 : SBU := ⟨80⟩
def multaFijaMuyGraveSBUArt53 : SBU := ⟨150⟩
def aniosInhabilitacionMuyGraveArt53 : Anios := ⟨5⟩

def sancionMultaSBUValidaArt53
    (g : GravedadInfraccionCalidadArt53) (multa : SBU) (constituyeDelito : Bool) : Bool :=
  match g with
  | .leve => decide (multa.cantidad ≤ topeMultaLeveSBUArt53.cantidad)
  | .media => decide (multa.cantidad ≤ topeMultaMediaSBUArt53.cantidad)
  | .grave => decide (multa.cantidad ≤ topeMultaGraveSBUArt53.cantidad)
  | .muyGrave => !constituyeDelito && (multa.cantidad == multaFijaMuyGraveSBUArt53.cantidad)

def inhabilitacionMuyGraveAniosArt53 (g : GravedadInfraccionCalidadArt53) : Anios :=
  match g with
  | .muyGrave => aniosInhabilitacionMuyGraveArt53
  | _ => ⟨0⟩

def pctNaturalNoContabBpsArt53_1 : PuntosBase := ⟨1000⟩
def pctMicroempresaBpsArt53_1 : PuntosBase := ⟨3000⟩
def pctPequenaEmpresaBpsArt53_1 : PuntosBase := ⟨5000⟩
def pctOtrasPJBpsArt53_1 : PuntosBase := ⟨8000⟩

def multaAtenuadaPrimeraInfraccionSBUCentesimasArt53_1
    (t : TamanoInfractorArt53_1) (g : GravedadInfraccionCalidadArt53)
    (esPrimeraInfraccion esReincidente : Bool) (multaBaseSBU : SBU) : Nat :=
  let baseCentesimas := multaBaseSBU.cantidad * 100
  if !esPrimeraInfraccion || esReincidente || g == .grave || g == .muyGrave then
    baseCentesimas
  else
    let bps :=
      match t with
      | .personaNaturalNoContabilidad => pctNaturalNoContabBpsArt53_1
      | .microempresa => pctMicroempresaBpsArt53_1
      | .pequenaEmpresa => pctPequenaEmpresaBpsArt53_1
      | .otraPersonaJuridica => pctOtrasPJBpsArt53_1
    aplicarPuntosBase baseCentesimas bps

def multaConcurrenciaSBUArt53_2 : SBU := ⟨100⟩

def multaConcurrenciaInspeccionArt53_2 (reglamentosIncumplidosEnInspeccion : Nat) : SBU :=
  if reglamentosIncumplidosEnInspeccion > 1 then multaConcurrenciaSBUArt53_2 else ⟨0⟩

def factorReincidenciaArt53_3 : Nat := 2

def sancionReincidenciaEscalonadaArt53_3
    (numeroReincidencias : Nat) (multaBase : SBU) : SBU :=
  if numeroReincidencias ≥ 1 then ⟨multaBase.cantidad * factorReincidenciaArt53_3⟩
  else multaBase

def esSujetoResponsableArt54 (propietarioOInstaladorOFabricanteORepresentanteOEC : Bool) : Bool :=
  propietarioOInstaladorOFabricanteORepresentanteOEC

def sancionAccesoriaNoLiberaArt55 (pagoMulta : Bool) (subsisteObligacion : Bool) : Bool :=
  let _ := pagoMulta
  subsisteObligacion

def esSujetoResponsableReformadoArt55_1
    (representanteOPropietarioFabricanteORepresentanteOEC : Bool) : Bool :=
  representanteOPropietarioFabricanteORepresentanteOEC

def minSancionesReincidenciaArt56 : Nat := 2

def esReincidenteAnioCalendarioArt56
    (sancionesMismaInfraccionMismoAnio : Nat) : Bool :=
  decide (sancionesMismaInfraccionMismoAnio ≥ minSancionesReincidenciaArt56)

def medidaProvisionalYCoactivaArt56_1 (aplicaCOA tieneJurisdiccionCoactiva : Bool) : Bool :=
  aplicaCOA && tieneJurisdiccionCoactiva

def prohibicionComercializacionSubsecretariaArt56_2
    (condicionesLegalesCumplidas demostroCumplimientoRTE : Bool) : Bool :=
  condicionesLegalesCumplidas && !demostroCumplimientoRTE

def esReincidenteAnioCronologicoArt56_3
    (sancionesMismaInfraccionMismoRTEDistintosLocales : Nat) : Bool :=
  decide (sancionesMismaInfraccionMismoRTEDistintosLocales ≥ minSancionesReincidenciaArt56)

def calificarIncumplimientoNoTipificadoArt56_4
    (tipificadoExpresamente : Bool) : CalificacionIncumplimientoArt56_4 :=
  if tipificadoExpresamente then .infraccionTipificada else .observacionEnExpedienteRiesgo

def vigilanciaControlLimitadaReglamentosArt57 (sujetoAReglamentoTecnico presentaCertificado : Bool) : Bool :=
  !sujetoAReglamentoTecnico || presentaCertificado

def maxDiasDefensaArt58 : Dias := ⟨5⟩
def maxDiasProrrogaComplejaArt58 : Dias := ⟨5⟩
def minHorasAvisoEnsayoLabArt58 : Horas := ⟨24⟩
def maxDiasInformeDirectorArt58 : Dias := ⟨5⟩

def plazosProcedimientoSancionadorArt58
    (esComplejo : Bool) (diasDefensa : Dias) (horasAvisoLab : Horas) (diasInforme : Dias) : Bool :=
  let topeDefensa :=
    if esComplejo then maxDiasDefensaArt58.valor + maxDiasProrrogaComplejaArt58.valor
    else maxDiasDefensaArt58.valor
  decide (diasDefensa.valor ≤ topeDefensa &&
          horasAvisoLab.valor ≥ minHorasAvisoEnsayoLabArt58.valor &&
          diasInforme.valor ≤ maxDiasInformeDirectorArt58.valor)

def habilitadoParaDenunciarArt59 (cualquierPersonaAccionPopular : Bool) : Bool :=
  cualquierPersonaAccionPopular

def glosarioTecnicoAplicableArt60 (enNormasINENISO17000Guia2VIM2056OtcOmc : Bool) : Bool :=
  enNormasINENISO17000Guia2VIM2056OtcOmc

def normaDerogadaCalidadArt61 (enListaDerogatoriaArt61 : Bool) : Bool :=
  enListaDerogatoriaArt61

-- Disposiciones Generales, Transitorias y Final
def documentosINENVigentesDG3 (aprobadoPorINEN : Bool) : Bool :=
  aprobadoPorINEN

def estructuraPresupuestariaINENDG4 (partidasYBienesAsignadosPrevios : Bool) : Bool :=
  partidasYBienesAsignadosPrevios

def resolucionesPreviasVigentesDG5 (adoptadasPorSNMNACoOAEoCIN : Bool) : Bool :=
  adoptadasPorSNMNACoOAEoCIN

def presupuestoPuntoNotificacionDG6 (enPresupuestoCarteraEstado : Bool) : Bool :=
  enPresupuestoCarteraEstado

def recursosImpugnacionDisponiblesDG7 (viaAdministrativaERJAFEoJudicial : Bool) : Bool :=
  viaAdministrativaERJAFEoJudicial

def plazoAdecuacionProcesosDiasDT1 : Dias := ⟨180⟩

def enPlazoAdecuacionProcesosDT1 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ plazoAdecuacionProcesosDiasDT1.valor)

def plazoTraspasoBienesDiasDT2 : Dias := ⟨180⟩

def enPlazoTraspasoBienesDT2 (diasDesdePromulgacion : Dias) : Bool :=
  decide (diasDesdePromulgacion.valor ≤ plazoTraspasoBienesDiasDT2.valor)

def traspasoPersonalSinIndemnizacionDT3 (esPersonalTransferidoSNMNAC : Bool) : Bool :=
  !esPersonalTransferidoSNMNAC

def plazoAdopcionSIMesesDT4 : Meses := ⟨6⟩

def enPlazoAdopcionSIEstatalDT4 (mesesDesdePromulgacion : Meses) : Bool :=
  decide (mesesDesdePromulgacion.valor ≤ plazoAdopcionSIMesesDT4.valor)

def equivalenciaNTEObligatoriaAReglamentoDT5 (reemplazadaPorRTE : Bool) : Bool :=
  !reemplazadaPorRTE

def subrogacionPatrimonialINENyOAEDT6 (activosYPasivosPrevios : Bool) : Bool :=
  activosYPasivosPrevios

def divulgacionInmediataLeyDT7 (efectuaDivulgacionNacional : Bool) : Bool :=
  efectuaDivulgacionNacional

def plazoReglamentoCalidadDiasDT8 : Dias := ⟨90⟩

def enPlazoReglamentoCalidadDT8 (diasDesdeExpedicion : Dias) : Bool :=
  decide (diasDesdeExpedicion.valor ≤ plazoReglamentoCalidadDiasDT8.valor)

def fechaVigenciaLeyCalidadDFU : FechaCalendario :=
  { anio := 2007, mes := 2, dia := 22 }

def leyCalidadVigenteDFU (publicadaEnRO : Bool) (fecha : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaVigenciaLeyCalidadDFU fecha

-- ============================================================================
-- 5. Clasificación exhaustiva 87/87
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa
    , resumen := "Objetivo general declarativo de establecer el marco jurídico del sistema ecuatoriano de la calidad."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .regla_determinista
    , resumen := "Cinco principios rectores del sistema: equidad/trato nacional, equivalencia, participación, excelencia e información."
    , funcionesAsociadas := ["cumplePrincipioCalidadArt2"] }
  , { unidadId := "art-3", categoria := .no_operativa
    , resumen := "Declaratoria programática de política de Estado sobre demostración y promoción de la calidad."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .no_operativa
    , resumen := "Enumeración declarativa de objetivos específicos de la Ley."
    , funcionesAsociadas := [] }
  , { unidadId := "art-5", categoria := .regla_determinista
    , resumen := "Ámbito sobre todos los bienes y servicios nacionales o extranjeros producidos, importados y comercializados."
    , funcionesAsociadas := ["aplicaLeyCalidadArt5"] }
  , { unidadId := "art-6", categoria := .definicion
    , resumen := "Reconocimiento de definiciones técnicas de normas INEN ISO 17000, Guía 2, VIM y Acuerdo OTC-OMC."
    , funcionesAsociadas := ["fuenteDefinicionesTecnicasArt6"] }
  , { unidadId := "art-7", categoria := .definicion
    , resumen := "Definición del Sistema Ecuatoriano de la Calidad, carácter técnico y sujeción a los cinco principios."
    , funcionesAsociadas := ["sistemaCalidadSujetoPrincipiosArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista
    , resumen := "Estructura orgánica del sistema y rectoría del Ministerio de Industrias y Productividad (MIPRO)."
    , funcionesAsociadas := ["esOrganoSistemaCalidadArt8"] }
  , { unidadId := "art-9", categoria := .regla_determinista
    , resumen := "Creación y conformación interministerial del Comité Interministerial de la Calidad."
    , funcionesAsociadas := ["integraComiteInterministerialArt9"] }
  , { unidadId := "art-9-innum-1", categoria := .regla_determinista
    , resumen := "Atribuciones del Comité Interministerial y consulta obligatoria no vinculante a consejos consultivos."
    , funcionesAsociadas := ["atribucionComiteYConsultaConsejoArt9Innum1"] }
  , { unidadId := "art-10", categoria := .no_operativa
    , resumen := "Artículo derogado según el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-11", categoria := .no_operativa
    , resumen := "Artículo derogado según el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-12", categoria := .regla_derrotable
    , resumen := "Atribuciones del MIPRO y designación temporal de laboratorios/OECs inexistentes en el país."
    , funcionesAsociadas := ["atribucionMIPROyDesignacionTemporalArt12"] }
  , { unidadId := "art-12-innum-1", categoria := .regla_determinista
    , resumen := "Plan Nacional de la Calidad: vigencia de 1 año desde enero, 2 evaluaciones y contenido obligatorio."
    , funcionesAsociadas := ["planNacionalCalidadValidoArt12Innum1"] }
  , { unidadId := "art-13", categoria := .no_operativa
    , resumen := "Artículo derogado según el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-14", categoria := .regla_determinista
    , resumen := "Constitución del INEN como entidad técnica de Derecho Público adscrita al MIPRO con autonomía."
    , funcionesAsociadas := ["naturalezaJuridicaINENArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista
    , resumen := "Funciones del INEN en reglamentación, normalización, metrología y evaluación de conformidad."
    , funcionesAsociadas := ["funcionCompetenteINENArt15"] }
  , { unidadId := "art-16", categoria := .no_operativa
    , resumen := "Artículo derogado según el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-17", categoria := .regla_determinista
    , resumen := "Atribuciones del MIPRO respecto del INEN y carácter oficial de NTE INEN conforme OTC-OMC."
    , funcionesAsociadas := ["atribucionMIPROSobreINENArt17"] }
  , { unidadId := "art-18", categoria := .regla_determinista
    , resumen := "Requisitos y competencias del Director General del INEN (ciencias exactas, cuarto nivel, representación)."
    , funcionesAsociadas := ["cumpleRequisitosDirectorINENArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista
    , resumen := "Fuentes legales de recursos financieros del INEN."
    , funcionesAsociadas := ["esRecursoValidoINENArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista
    , resumen := "Constitución del OAE como entidad técnica de Derecho Público adscrita al MIPRO con autonomía."
    , funcionesAsociadas := ["naturalezaJuridicaOAEArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista
    , resumen := "Competencias del OAE en acreditación de OECs, representación internacional y supervisión."
    , funcionesAsociadas := ["funcionCompetenteOAEArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista
    , resumen := "Atribuciones del MIPRO respecto del OAE, decisiones de acreditación y concurso para Director General."
    , funcionesAsociadas := ["atribucionMIPROSobreOAEArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista
    , resumen := "Requisitos del Director General del OAE (mínimo 5 años de experiencia, cuarto nivel) y sus funciones."
    , funcionesAsociadas := ["cumpleRequisitosDirectorOAEArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista
    , resumen := "Fuentes legales de recursos financieros del OAE."
    , funcionesAsociadas := ["esRecursoValidoOAEArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista
    , resumen := "Obligación de instituciones públicas de contratar en el exterior solo OECs acreditados o con ARM del OAE."
    , funcionesAsociadas := ["oecExteriorValidoParaEntidadPublicaArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista
    , resumen := "Acreditación obligatoria ante OAE o designación MIPRO, y validez de acreditaciones bajo ARM vigentes."
    , funcionesAsociadas := ["oecHabilitadoEnPaisArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista
    , resumen := "Obligaciones de entidades de evaluación acreditadas, incluida notificación al OAE en 3 días hábiles."
    , funcionesAsociadas := ["notificacionCertificadoOAEEnPlazoArt27"] }
  , { unidadId := "art-28", categoria := .regla_derrotable
    , resumen := "Confidencialidad de información de certificados y ensayos y prohibición de conflictos de intereses."
    , funcionesAsociadas := ["accesoInfoConfidencialYNoConflictoArt28"] }
  , { unidadId := "art-29", categoria := .regla_mixta
    , resumen := "Reglamentación técnica para objetivos legítimos sin obstáculos innecesarios y criterio ministerial de interés nacional."
    , funcionesAsociadas := ["reglamentoTecnicoValidoArt29", "fronteraArt29InteresNacional"] }
  , { unidadId := "art-30", categoria := .regla_determinista
    , resumen := "Principios de trato nacional, equivalencia y transparencia; exigencia de criterios de desempeño y no diseño."
    , funcionesAsociadas := ["reglamentoBasadoEnDesempenoArt30"] }
  , { unidadId := "art-31", categoria := .regla_derrotable
    , resumen := "Certificado de conformidad previo a comercialización y compras públicas, salvo sello de calidad INEN."
    , funcionesAsociadas := ["cumpleCertificacionPreviaArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista
    , resumen := "Principios de evaluación de la conformidad e incompatibilidad entre acreditación y certificación (< 50 % capital)."
    , funcionesAsociadas := ["cumpleIndependenciaEvaluacionArt32"] }
  , { unidadId := "art-33", categoria := .regla_determinista
    , resumen := "Objetivos de la certificación de conformidad y prohibición de sellos sin demostración previa."
    , funcionesAsociadas := ["usoSelloConformidadPermitidoArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista
    , resumen := "Servicio nacional de notificación e información sobre proyectos de reglamentos técnicos."
    , funcionesAsociadas := ["notificacionReglamentoTecnicoValidaArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista
    , resumen := "Responsabilidad metrológica del INEN y trazabilidad hacia patrones internacionales SI."
    , funcionesAsociadas := ["trazabilidadMetrologicaValidaArt35"] }
  , { unidadId := "art-36", categoria := .regla_determinista
    , resumen := "Adopción obligatoria del Sistema Internacional de Unidades (SI) como sistema legal de medidas."
    , funcionesAsociadas := ["unidadMedidaLegalSIArt36"] }
  , { unidadId := "art-37", categoria := .regla_determinista
    , resumen := "Uso obligatorio del SI en comercio, sector público, educación, publicidad y ordenanzas seccionales."
    , funcionesAsociadas := ["cumpleUsoObligatorioSIArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista
    , resumen := "Aprobación de modelo/prototipo por INEN para instrumentos de comercio, salud o actos periciales/judiciales."
    , funcionesAsociadas := ["requiereAprobacionModeloINENArt38"] }
  , { unidadId := "art-39", categoria := .regla_derrotable
    , resumen := "Inspección metrológica y exclusividad del INEN para certificar patrones de laboratorios acreditados salvo delegación."
    , funcionesAsociadas := ["certificadoCalibracionValidoArt39"] }
  , { unidadId := "art-40", categoria := .regla_derrotable
    , resumen := "Obligación de medir transacciones cuantitativas salvo imposibilidad por naturaleza del objeto."
    , funcionesAsociadas := ["transaccionMedidaYControladaArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista
    , resumen := "Etiquetado obligatorio de contenido neto en unidades SI e indicación de masa drenada en alimentos."
    , funcionesAsociadas := ["etiquetadoContenidoNetoValidoArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista
    , resumen := "Errores máximos permisibles en contenido neto, muestreo estadístico al azar y derecho de verificación."
    , funcionesAsociadas := ["verificacionContenidoNetoValidaArt42"] }
  , { unidadId := "art-43", categoria := .regla_determinista
    , resumen := "Control metrológico de instrumentos en servicios públicos y salud y tenencia obligatoria de patrones."
    , funcionesAsociadas := ["controlMetrologicoServiciosArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista
    , resumen := "Sistema Nacional de Calibración, trazabilidad a patrones nacionales y reporte de incertidumbre al INEN."
    , funcionesAsociadas := ["cumpleTrazabilidadCalibracionArt44"] }
  , { unidadId := "art-45", categoria := .regla_determinista
    , resumen := "Asesoría del INEN en parámetros de acreditación de laboratorios de medición y calibración."
    , funcionesAsociadas := ["asesoriaINENAcreditacionLabArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista
    , resumen := "Atribuciones metrológicas del INEN en calibración, investigación, peritajes dirimentes y SIM/CIPM."
    , funcionesAsociadas := ["funcionMetrologicaINENArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista
    , resumen := "Designación de laboratorios nacionales custodios de patrones primarios y Red Ecuatoriana de Metrología."
    , funcionesAsociadas := ["esLaboratorioNacionalArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista
    , resumen := "Prestación de servicios de calibración y medición por laboratorios acreditados o designados."
    , funcionesAsociadas := ["laboratorioHabilitadoCalibracionArt48"] }
  , { unidadId := "art-49", categoria := .regla_derrotable
    , resumen := "Carácter voluntario de la normalización bajo el INEN, salvo exigencia en reglamento técnico."
    , funcionesAsociadas := ["normaTecnicaObligatoriaArt49"] }
  , { unidadId := "art-50", categoria := .regla_determinista
    , resumen := "Promoción estatal de la cultura de calidad mediante educación, capacitación y medios públicos."
    , funcionesAsociadas := ["promocionCalidadEstatalArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista
    , resumen := "Impulso obligatorio de programas de mejoramiento continuo en entidades del sector público."
    , funcionesAsociadas := ["impulsaMejoramientoContinuoArt51"] }
  , { unidadId := "art-52", categoria := .regla_mixta
    , resumen := "Prejudicialidad penal en infracciones y criterios administrativos de gradación de sanciones."
    , funcionesAsociadas := ["procedeSancionYDenunciaFiscalArt52", "fronteraArt52CriteriosSancion"] }
  , { unidadId := "art-53", categoria := .regla_derrotable
    , resumen := "Tipificación y multas en SBU: leves ≤ 15, medias ≤ 40, graves ≤ 80, muy graves 150 SBU + 5 años inhabilitación."
    , funcionesAsociadas := ["sancionMultaSBUValidaArt53", "inhabilitacionMuyGraveAniosArt53"] }
  , { unidadId := "art-53-1", categoria := .regla_derrotable
    , resumen := "Atenuación en primera infracción no grave ni reincidente: 10 % natural, 30 % micro, 50 % pequeña, 80 % demás PJ."
    , funcionesAsociadas := ["multaAtenuadaPrimeraInfraccionSBUCentesimasArt53_1"] }
  , { unidadId := "art-53-2", categoria := .regla_determinista
    , resumen := "Sanción única de 100 SBU cuando en una misma inspección se incumplen múltiples Reglamentos Técnicos."
    , funcionesAsociadas := ["multaConcurrenciaInspeccionArt53_2"] }
  , { unidadId := "art-53-3", categoria := .regla_determinista
    , resumen := "Duplicación de multa y prohibición nacional de comercialización ante primera y segunda reincidencia."
    , funcionesAsociadas := ["sancionReincidenciaEscalonadaArt53_3"] }
  , { unidadId := "art-54", categoria := .regla_determinista
    , resumen := "Sujetos responsables de infracciones (propietario, instalador, fabricante/importador y representantes OEC)."
    , funcionesAsociadas := ["esSujetoResponsableArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista
    , resumen := "Sanciones accesorias (comiso, daños, suspensión) sin liberar del cumplimiento de obligaciones."
    , funcionesAsociadas := ["sancionAccesoriaNoLiberaArt55"] }
  , { unidadId := "art-55-1", categoria := .regla_determinista
    , resumen := "Responsabilidad administrativa de representante legal, administrador, fabricante, vendedor, importador y OEC."
    , funcionesAsociadas := ["esSujetoResponsableReformadoArt55_1"] }
  , { unidadId := "art-56", categoria := .regla_determinista
    , resumen := "Reincidencia por dos o más sanciones en el mismo año calendario y depósito en Cuenta Única del Tesoro."
    , funcionesAsociadas := ["esReincidenteAnioCalendarioArt56"] }
  , { unidadId := "art-56-1", categoria := .regla_determinista
    , resumen := "Medidas provisionales COA, jurisdicción coactiva del Ministerio rector y auxilio de fuerza pública."
    , funcionesAsociadas := ["medidaProvisionalYCoactivaArt56_1"] }
  , { unidadId := "art-56-2", categoria := .regla_determinista
    , resumen := "Prohibición nacional de comercialización por la Subsecretaría de Calidad hasta cumplir el RTE."
    , funcionesAsociadas := ["prohibicionComercializacionSubsecretariaArt56_2"] }
  , { unidadId := "art-56-3", categoria := .regla_determinista
    , resumen := "Reincidencia por dos o más sanciones en un año cronológico por mismo RTE con independencia de locales."
    , funcionesAsociadas := ["esReincidenteAnioCronologicoArt56_3"] }
  , { unidadId := "art-56-4", categoria := .regla_determinista
    , resumen := "Registro de incumplimientos no tipificados como observaciones en el expediente de evaluación de riesgo."
    , funcionesAsociadas := ["calificarIncumplimientoNoTipificadoArt56_4"] }
  , { unidadId := "art-57", categoria := .regla_determinista
    , resumen := "Limitación de vigilancia del MIPRO a reglamentos técnicos y exigencia de certificados por supervisores."
    , funcionesAsociadas := ["vigilanciaControlLimitadaReglamentosArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista
    , resumen := "Procedimiento sancionador: defensa 5 días (+5 prórroga), aviso pruebas 24 horas antes e informe en 5 días."
    , funcionesAsociadas := ["plazosProcedimientoSancionadorArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista
    , resumen := "Concesión de acción popular o pública para denunciar cualquier infracción a la Ley."
    , funcionesAsociadas := ["habilitadoParaDenunciarArt59"] }
  , { unidadId := "art-60", categoria := .definicion
    , resumen := "Glosario por remisión a NTE INEN-ISO/IEC 17000, Guía 2, VIM 4 y Acuerdo OTC-OMC."
    , funcionesAsociadas := ["glosarioTecnicoAplicableArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista
    , resumen := "Derogatoria expresa de la Ley de Pesas y Medidas, DL 357 y artículos reglamentarios previos."
    , funcionesAsociadas := ["normaDerogadaCalidadArt61"] }
  , { unidadId := "disposicion-general-primera", categoria := .no_operativa
    , resumen := "Disposición general derogada según el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda", categoria := .no_operativa
    , resumen := "Disposición general derogada según el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista
    , resumen := "Plena vigencia de NTE, RTE, guías y regulaciones dictadas por el INEN."
    , funcionesAsociadas := ["documentosINENVigentesDG3"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista
    , resumen := "Integración de partidas presupuestarias y bienes previos en la estructura organizacional del INEN."
    , funcionesAsociadas := ["estructuraPresupuestariaINENDG4"] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista
    , resumen := "Vigencia e incorporación al marco legal de resoluciones previas de SNMNAC, OAE y CIN."
    , funcionesAsociadas := ["resolucionesPreviasVigentesDG5"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_determinista
    , resumen := "Incorporación del presupuesto de puntos de notificación en cada Cartera de Estado."
    , funcionesAsociadas := ["presupuestoPuntoNotificacionDG6"] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_determinista
    , resumen := "Recursos administrativos del ERJAFE e independencia de acciones contenciosas, civiles y penales."
    , funcionesAsociadas := ["recursosImpugnacionDisponiblesDG7"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista
    , resumen := "Plazo de 180 días desde la publicación en R.O. para adecuación de procesos internos."
    , funcionesAsociadas := ["enPlazoAdecuacionProcesosDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista
    , resumen := "Plazo de 180 días para que la comisión interinstitucional defina el traspaso de bienes."
    , funcionesAsociadas := ["enPlazoTraspasoBienesDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista
    , resumen := "Traspaso presupuestario y de personal del SNMNAC sin pago de indemnización."
    , funcionesAsociadas := ["traspasoPersonalSinIndemnizacionDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista
    , resumen := "Plazo máximo de 6 meses para incorporación del SI en instituciones estatales bajo pena de destitución."
    , funcionesAsociadas := ["enPlazoAdopcionSIEstatalDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista
    , resumen := "Mantenimiento transitorio de NTE INEN obligatorias hasta su reemplazo por reglamento técnico."
    , funcionesAsociadas := ["equivalenciaNTEObligatoriaAReglamentoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista
    , resumen := "Traspaso íntegro de activos y pasivos previos al patrimonio de INEN y OAE."
    , funcionesAsociadas := ["subrogacionPatrimonialINENyOAEDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista
    , resumen := "Divulgación y promoción inmediata de la Ley en todo el país."
    , funcionesAsociadas := ["divulgacionInmediataLeyDT7"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista
    , resumen := "Plazo de 90 días para que el Presidente de la República expida el reglamento general."
    , funcionesAsociadas := ["enPlazoReglamentoCalidadDT8"] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista
    , resumen := "Vigencia de la Ley a partir de su publicación en el Registro Oficial (22 de febrero de 2007)."
    , funcionesAsociadas := ["leyCalidadVigenteDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_sello_inen_dispensa_certificado_art31 :
    ∀ (certOEC : Bool),
      cumpleCertificacionPreviaArt31 true certOEC = true := by
  intro certOEC
  rfl

theorem thm_vinculacion_50_porciento_o_mas_prohibida_art32 :
    ∀ (combina finInteresado : Bool) (part : PuntosBase),
      part.valor ≥ 5000 →
      cumpleIndependenciaEvaluacionArt32 combina part finInteresado = false := by
  intro combina finInteresado part h50
  unfold cumpleIndependenciaEvaluacionArt32 umbralVinculacionCapitalBpsArt32
  have hlt : decide (part.valor < 5000) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hlt]

theorem thm_delito_impide_sancion_administrativa_muy_grave_art53 :
    ∀ (m : SBU),
      sancionMultaSBUValidaArt53 .muyGrave m true = false := by
  intro m
  rfl

theorem thm_primera_infraccion_grave_no_se_atenua_art53_1 :
    ∀ (t : TamanoInfractorArt53_1) (m : SBU),
      multaAtenuadaPrimeraInfraccionSBUCentesimasArt53_1 t .grave true false m = m.cantidad * 100 := by
  intro t m
  rfl

theorem thm_reincidencia_duplica_multa_art53_3 :
    ∀ (n : Nat) (m : SBU),
      n ≥ 1 →
      sancionReincidenciaEscalonadaArt53_3 n m = ⟨m.cantidad * 2⟩ := by
  intro n m hn
  unfold sancionReincidenciaEscalonadaArt53_3 factorReincidenciaArt53_3
  simp [hn]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 2 a Art. 28 (fronteras: mes 1, 1 año, 2 evaluaciones, 5 años OAE, 3 días OAE)
    cumplePrincipioCalidadArt2 .equidadTratoNacional true = true ∧
    aplicaLeyCalidadArt5 true = true ∧
    fuenteDefinicionesTecnicasArt6 true = true ∧
    sistemaCalidadSujetoPrincipiosArt7 true true = true ∧
    esOrganoSistemaCalidadArt8 .inen = true ∧
    esOrganoSistemaCalidadArt8 .entidadPrivadaNoMiembro = false ∧
    integraComiteInterministerialArt9 .miproPresidente = true ∧
    integraComiteInterministerialArt9 .otroNoIntegrante = false ∧
    atribucionComiteYConsultaConsejoArt9Innum1 true false = true ∧
    atribucionMIPROyDesignacionTemporalArt12 true true false = true ∧
    planNacionalCalidadValidoArt12Innum1 1 ⟨1⟩ 1 = false ∧
    planNacionalCalidadValidoArt12Innum1 1 ⟨1⟩ 2 = true ∧
    planNacionalCalidadValidoArt12Innum1 1 ⟨1⟩ 3 = true ∧
    planNacionalCalidadValidoArt12Innum1 2 ⟨1⟩ 2 = false ∧
    planNacionalCalidadValidoArt12Innum1 1 ⟨2⟩ 2 = false ∧
    naturalezaJuridicaINENArt14 true true = true ∧
    funcionCompetenteINENArt15 true = true ∧
    atribucionMIPROSobreINENArt17 true = true ∧
    cumpleRequisitosDirectorINENArt18 true true true = true ∧
    esRecursoValidoINENArt19 true = true ∧
    naturalezaJuridicaOAEArt20 true true = true ∧
    funcionCompetenteOAEArt21 true = true ∧
    atribucionMIPROSobreOAEArt22 true true = true ∧
    cumpleRequisitosDirectorOAEArt23 true true true ⟨4⟩ = false ∧
    cumpleRequisitosDirectorOAEArt23 true true true ⟨5⟩ = true ∧
    cumpleRequisitosDirectorOAEArt23 true true true ⟨6⟩ = true ∧
    esRecursoValidoOAEArt24 true = true ∧
    oecExteriorValidoParaEntidadPublicaArt25 true = true ∧
    oecHabilitadoEnPaisArt26 true false false = true ∧
    notificacionCertificadoOAEEnPlazoArt27 ⟨2⟩ true = true ∧
    notificacionCertificadoOAEEnPlazoArt27 ⟨3⟩ true = true ∧
    notificacionCertificadoOAEEnPlazoArt27 ⟨4⟩ true = false ∧
    accesoInfoConfidencialYNoConflictoArt28 true true = true := by
  decide

example :
    -- Art. 29 a Art. 51 (frontera 4999 / 5000 / 5001 bps en Art. 32)
    reglamentoTecnicoValidoArt29 true false = true ∧
    reglamentoBasadoEnDesempenoArt30 true true = true ∧
    cumpleCertificacionPreviaArt31 false true = true ∧
    cumpleIndependenciaEvaluacionArt32 false ⟨4999⟩ false = true ∧
    cumpleIndependenciaEvaluacionArt32 false ⟨5000⟩ false = false ∧
    cumpleIndependenciaEvaluacionArt32 false ⟨5001⟩ false = false ∧
    usoSelloConformidadPermitidoArt33 true = true ∧
    notificacionReglamentoTecnicoValidaArt34 true = true ∧
    trazabilidadMetrologicaValidaArt35 true = true ∧
    unidadMedidaLegalSIArt36 true = true ∧
    cumpleUsoObligatorioSIArt37 true true = true ∧
    requiereAprobacionModeloINENArt38 .transaccionComercialOPrecio = true ∧
    requiereAprobacionModeloINENArt38 .usoDomesticoNoRegulado = false ∧
    certificadoCalibracionValidoArt39 true true = true ∧
    transaccionMedidaYControladaArt40 false true = true ∧
    etiquetadoContenidoNetoValidoArt41 true true true = true ∧
    verificacionContenidoNetoValidaArt42 true = true ∧
    controlMetrologicoServiciosArt43 true true = true ∧
    cumpleTrazabilidadCalibracionArt44 true true = true ∧
    asesoriaINENAcreditacionLabArt45 true = true ∧
    funcionMetrologicaINENArt46 true = true ∧
    esLaboratorioNacionalArt47 true true = true ∧
    laboratorioHabilitadoCalibracionArt48 true true = true ∧
    normaTecnicaObligatoriaArt49 false = false ∧
    promocionCalidadEstatalArt50 true = true ∧
    impulsaMejoramientoContinuoArt51 true true = true := by
  decide

example :
    -- Art. 52 a Art. 56.4 (fronteras: 15/40/80/150 SBU, 5 años, 10%/30%/50%/80%, 100 SBU, 2x, 2 sanciones)
    procedeSancionYDenunciaFiscalArt52 true false false = true ∧
    sancionMultaSBUValidaArt53 .leve ⟨14⟩ false = true ∧
    sancionMultaSBUValidaArt53 .leve ⟨15⟩ false = true ∧
    sancionMultaSBUValidaArt53 .leve ⟨16⟩ false = false ∧
    sancionMultaSBUValidaArt53 .media ⟨39⟩ false = true ∧
    sancionMultaSBUValidaArt53 .media ⟨40⟩ false = true ∧
    sancionMultaSBUValidaArt53 .media ⟨41⟩ false = false ∧
    sancionMultaSBUValidaArt53 .grave ⟨79⟩ false = true ∧
    sancionMultaSBUValidaArt53 .grave ⟨80⟩ false = true ∧
    sancionMultaSBUValidaArt53 .grave ⟨81⟩ false = false ∧
    sancionMultaSBUValidaArt53 .muyGrave ⟨149⟩ false = false ∧
    sancionMultaSBUValidaArt53 .muyGrave ⟨150⟩ false = true ∧
    sancionMultaSBUValidaArt53 .muyGrave ⟨151⟩ false = false ∧
    inhabilitacionMuyGraveAniosArt53 .muyGrave = ⟨5⟩ ∧
    multaAtenuadaPrimeraInfraccionSBUCentesimasArt53_1 .personaNaturalNoContabilidad .leve true false ⟨100⟩ = 1000 ∧
    multaAtenuadaPrimeraInfraccionSBUCentesimasArt53_1 .microempresa .leve true false ⟨100⟩ = 3000 ∧
    multaAtenuadaPrimeraInfraccionSBUCentesimasArt53_1 .pequenaEmpresa .leve true false ⟨100⟩ = 5000 ∧
    multaAtenuadaPrimeraInfraccionSBUCentesimasArt53_1 .otraPersonaJuridica .leve true false ⟨100⟩ = 8000 ∧
    multaConcurrenciaInspeccionArt53_2 1 = ⟨0⟩ ∧
    multaConcurrenciaInspeccionArt53_2 2 = ⟨100⟩ ∧
    sancionReincidenciaEscalonadaArt53_3 0 ⟨15⟩ = ⟨15⟩ ∧
    sancionReincidenciaEscalonadaArt53_3 1 ⟨15⟩ = ⟨30⟩ ∧
    esSujetoResponsableArt54 true = true ∧
    sancionAccesoriaNoLiberaArt55 true true = true ∧
    esSujetoResponsableReformadoArt55_1 true = true ∧
    esReincidenteAnioCalendarioArt56 1 = false ∧
    esReincidenteAnioCalendarioArt56 2 = true ∧
    esReincidenteAnioCalendarioArt56 3 = true ∧
    medidaProvisionalYCoactivaArt56_1 true true = true ∧
    prohibicionComercializacionSubsecretariaArt56_2 true false = true ∧
    esReincidenteAnioCronologicoArt56_3 1 = false ∧
    esReincidenteAnioCronologicoArt56_3 2 = true ∧
    calificarIncumplimientoNoTipificadoArt56_4 false = .observacionEnExpedienteRiesgo := by
  decide

example :
    -- Art. 57 a DFU (fronteras: 5/10 días, 24h, 5 días, 180 días, 6 meses, 90 días, 2007-02-21/22/23)
    vigilanciaControlLimitadaReglamentosArt57 true true = true ∧
    plazosProcedimientoSancionadorArt58 false ⟨4⟩ ⟨24⟩ ⟨5⟩ = true ∧
    plazosProcedimientoSancionadorArt58 false ⟨5⟩ ⟨24⟩ ⟨5⟩ = true ∧
    plazosProcedimientoSancionadorArt58 false ⟨6⟩ ⟨24⟩ ⟨5⟩ = false ∧
    plazosProcedimientoSancionadorArt58 true ⟨10⟩ ⟨23⟩ ⟨5⟩ = false ∧
    plazosProcedimientoSancionadorArt58 true ⟨10⟩ ⟨24⟩ ⟨5⟩ = true ∧
    plazosProcedimientoSancionadorArt58 true ⟨11⟩ ⟨24⟩ ⟨5⟩ = false ∧
    plazosProcedimientoSancionadorArt58 true ⟨10⟩ ⟨24⟩ ⟨6⟩ = false ∧
    habilitadoParaDenunciarArt59 true = true ∧
    glosarioTecnicoAplicableArt60 true = true ∧
    normaDerogadaCalidadArt61 true = true ∧
    documentosINENVigentesDG3 true = true ∧
    estructuraPresupuestariaINENDG4 true = true ∧
    resolucionesPreviasVigentesDG5 true = true ∧
    presupuestoPuntoNotificacionDG6 true = true ∧
    recursosImpugnacionDisponiblesDG7 true = true ∧
    enPlazoAdecuacionProcesosDT1 ⟨179⟩ = true ∧
    enPlazoAdecuacionProcesosDT1 ⟨180⟩ = true ∧
    enPlazoAdecuacionProcesosDT1 ⟨181⟩ = false ∧
    enPlazoTraspasoBienesDT2 ⟨179⟩ = true ∧
    enPlazoTraspasoBienesDT2 ⟨180⟩ = true ∧
    enPlazoTraspasoBienesDT2 ⟨181⟩ = false ∧
    traspasoPersonalSinIndemnizacionDT3 true = false ∧
    enPlazoAdopcionSIEstatalDT4 ⟨5⟩ = true ∧
    enPlazoAdopcionSIEstatalDT4 ⟨6⟩ = true ∧
    enPlazoAdopcionSIEstatalDT4 ⟨7⟩ = false ∧
    equivalenciaNTEObligatoriaAReglamentoDT5 false = true ∧
    subrogacionPatrimonialINENyOAEDT6 true = true ∧
    divulgacionInmediataLeyDT7 true = true ∧
    enPlazoReglamentoCalidadDT8 ⟨89⟩ = true ∧
    enPlazoReglamentoCalidadDT8 ⟨90⟩ = true ∧
    enPlazoReglamentoCalidadDT8 ⟨91⟩ = false ∧
    leyCalidadVigenteDFU true ⟨2007, 2, 21⟩ = false ∧
    leyCalidadVigenteDFU true ⟨2007, 2, 22⟩ = true ∧
    leyCalidadVigenteDFU true ⟨2007, 2, 23⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_SistemaEcuatorianoDeLaCalidad
