import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_ServicioDeCesantiaDeLaPoliciaNacional

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley del Servicio de Cesantía de la Policía Nacional**
(R.O. 662, 13-09-2002; 62/62 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño 4 Art. 425 CRE: `.leyOrdinaria`
- Cobertura exacta artículo-por-artículo: 62/62 unidades oficiales vigentes.
-/

namespace LeyesEc.Fase7D.NivelB.L4_ServicioDeCesantiaDeLaPoliciaNacional

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (62/62 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-del-servicio-de-cesantia-de-la-policia-nacional"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 62
  , fechaVigenciaDesde := 20020913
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
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CategoriaOrganoArt3 where
  | directivo
  | control
  | asesoramiento
  | operativo
  deriving DecidableEq, Repr, BEq

inductive OrganoServicioArt4 where
  | asambleaGeneralDelegados
  | juntaDirectiva
  | comisionApelaciones
  | direccionEjecutiva
  | comisionInversiones
  | comisionFiscalizadora
  | asesoriaJuridica
  | asesoriaTecnica
  | deptoEconomicoFinanciero
  | deptoPrestaciones
  | deptoSistemas
  | deptoAdministrativo
  deriving DecidableEq, Repr, BEq

inductive CuadroPolicialArt8 where
  | oficialesGenerales
  | oficialesSuperiores
  | oficialesSubalternos
  | clases
  | policias
  deriving DecidableEq, Repr, BEq

inductive RepartoPolicialArt8 where
  | comandanciaGeneral
  | direccionesGeneralesYNacionales
  | comandosDistrito
  | comandosProvinciales
  | unidadesEspeciales
  deriving DecidableEq, Repr, BEq

inductive MiembroJuntaArt16 where
  | directorGeneralPersonal
  | delegadoOficialesGeneralesSuperiores
  | delegadoOficialesSubalternos
  | delegadoClases
  | delegadoPolicias
  | directorTecnicoFinancieroPN
  | jefeFinancieroServicio
  | asesorJuridicoServicio
  | directorEjecutivoSecretario
  deriving DecidableEq, Repr, BEq

inductive MiembroComisionApelacionArt19 where
  | inspectorGeneralPN
  | delegadoOficialesGeneralesSuperiores
  | delegadoOficialesSubalternos
  | delegadoClases
  | delegadoPolicias
  | asesorJuridicoSecretario
  deriving DecidableEq, Repr, BEq

inductive MiembroComisionInversionesArt24 where
  | directorEjecutivo
  | representanteFiscalizadora
  | jefeFinanciero
  | representanteOficialesSubalternos
  | representanteClases
  | representantePolicias
  | especialistaMercadoValores
  | asesorJuridico
  deriving DecidableEq, Repr, BEq

inductive TipoRolOrganoArt24 where
  | miembroConVoto
  | vozInformativaSinVoto
  | observador
  deriving DecidableEq, Repr, BEq

inductive CausalBajaExcesoArt44 where
  | normal
  | tribunalDisciplinaMalaConducta
  | cuotaEliminacion
  | sentenciaEjecutoriadaDelitoDoloso
  deriving DecidableEq, Repr, BEq

inductive ExcepcionEmbargoArt54 where
  | ninguna
  | alimentosDebidosPorLey
  | defraudacionORetencionFondosPN
  | deudasPoliciaNacional
  deriving DecidableEq, Repr, BEq

inductive RegimenTransitorioDT2 where
  | ley1960RO91
  | decretoSupremo46De1970
  | reforma1986RO490
  | regimenOrdinario2002
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt23SeguridadRentabilidad : FormalisationBoundary :=
  { unidadId := "art-23"
  , conceptoIndeterminado :=
      "Seguridad y rentabilidad óptima en operaciones financieras y fiduciarias"
  , motivoAbstencion :=
      "La evaluación financiera de seguridad y rentabilidad depende de condiciones de mercado y del informe técnico de la calificadora de riesgo."
  , autoridadInterprete :=
      "Comisión de Inversiones del Servicio de Cesantía con respaldo técnico y calificadora de riesgo"
  }

def fronteraArt57GravedadResponsabilidad : FormalisationBoundary :=
  { unidadId := "art-57"
  , conceptoIndeterminado :=
      "Alcance concreto de responsabilidad administrativa, civil y penal por resoluciones directivas"
  , motivoAbstencion :=
      "La determinación del dolo, culpa o perjuicio en resoluciones colegiadas exige valoración probatoria en sede administrativa o judicial."
  , autoridadInterprete :=
      "Contraloría General del Estado y órganos jurisdiccionales competentes"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1 y Art. 2
def esRepresentacionYDomicilioValidoArt1
    (domicilioEnQuito : Bool) (suscribeDirectorEjecutivo : Bool) : Bool :=
  domicilioEnQuito && suscribeDirectorEjecutivo

def esCesantiaValidaArt2
    (esPersonalPolicialCesante : Bool) (pretendeRenunciaPrevia : Bool) : Bool :=
  esPersonalPolicialCesante && !pretendeRenunciaPrevia

-- Art. 3 a Art. 7
def categoriaDeOrganoArt3 (o : OrganoServicioArt4) : CategoriaOrganoArt3 :=
  match o with
  | .asambleaGeneralDelegados
  | .juntaDirectiva
  | .comisionApelaciones
  | .direccionEjecutiva
  | .comisionInversiones => .directivo
  | .comisionFiscalizadora => .control
  | .asesoriaJuridica
  | .asesoriaTecnica => .asesoramiento
  | .deptoEconomicoFinanciero
  | .deptoPrestaciones
  | .deptoSistemas
  | .deptoAdministrativo => .operativo

def esOrganoDirectivoArt4 (o : OrganoServicioArt4) : Bool :=
  categoriaDeOrganoArt3 o == .directivo

def esOrganoControlArt5 (o : OrganoServicioArt4) : Bool :=
  categoriaDeOrganoArt3 o == .control

def esOrganoAsesoramientoArt6 (o : OrganoServicioArt4) : Bool :=
  categoriaDeOrganoArt3 o == .asesoramiento

def esOrganoOperativoArt7 (o : OrganoServicioArt4) : Bool :=
  categoriaDeOrganoArt3 o == .operativo

-- Art. 8 a Art. 15 (Asamblea General)
def integraAsambleaGeneralArt8
    (_cuadro : CuadroPolicialArt8) (_reparto : RepartoPolicialArt8) (elegidoSegunReglamento : Bool) : Bool :=
  elegidoSegunReglamento

def numConvocatoriaExtraordinariaArt9 : Nat := 3
def denConvocatoriaExtraordinariaArt9 : Nat := 4

def procedeAsambleaExtraordinariaArt9
    (convocaJuntaDirectiva : Bool) (delegadosPeticionantes totalDelegadosOrdinaria : Nat) : Bool :=
  convocaJuntaDirectiva ||
  (totalDelegadosOrdinaria > 0 &&
   delegadosPeticionantes * denConvocatoriaExtraordinariaArt9 ≥
   totalDelegadosOrdinaria * numConvocatoriaExtraordinariaArt9)

def resolucionAsambleaObligatoriaArt10
    (enAmbitoCompetencia : Bool) (esMiembroPoliciaNacional : Bool) : Bool :=
  enAmbitoCompetencia && esMiembroPoliciaNacional

def mesMaxPrimerTrimestreArt11 : Nat := 3

def convocatoriaOrdinariaValidaArt11
    (enQuito convocaDirectorEjecutivo : Bool) (mesCelebracion : Nat) : Bool :=
  enQuito && convocaDirectorEjecutivo &&
  mesCelebracion ≥ 1 && mesCelebracion ≤ mesMaxPrimerTrimestreArt11

def diasAnticipacionInformesArt12 : Dias := ⟨8⟩

def informesRemitidosATiempoArt12
    (remitidoPorDirectorEjecutivo : Bool) (diasAnticipacion : Dias) : Bool :=
  remitidoPorDirectorEjecutivo &&
  diasAnticipacion.valor ≥ diasAnticipacionInformesArt12.valor

def asuntoValidoExtraordinariaArt13 (constaEnConvocatoria : Bool) : Bool :=
  constaEnConvocatoria

def presidePorMayorAntiguedadArt14
    (presentePresidenteJunta esMiembroDirectorioMayorGradoYAntiguedad : Bool) : Bool :=
  !presentePresidenteJunta && esMiembroDirectorioMayorGradoYAntiguedad

def quorumPorcentajeMinArt15 : Nat := 75

def sesionAsambleaValidaArt15 (delegadosPresentes delegadosAcreditados : Nat) : Bool :=
  delegadosAcreditados > 0 &&
  delegadosPresentes * 100 ≥ delegadosAcreditados * quorumPorcentajeMinArt15

def dirimePresidenteEnEmpateArt15
    (empatesEnMismoTema : Nat) (votoMayoriaAlcanzada : Bool) : Bool :=
  !votoMayoriaAlcanzada && empatesEnMismoTema ≥ 2

-- Art. 16 a Art. 18 (Junta Directiva)
def suplentesPorCuadroArt16 : Nat := 2

def cumpleSuplentesCuadroArt16 (suplentes : Nat) : Bool :=
  suplentes == suplentesPorCuadroArt16

def tieneVotoEnJuntaArt16 (m : MiembroJuntaArt16) : Bool :=
  match m with
  | .directorGeneralPersonal
  | .delegadoOficialesGeneralesSuperiores
  | .delegadoOficialesSubalternos
  | .delegadoClases
  | .delegadoPolicias => true
  | .directorTecnicoFinancieroPN
  | .jefeFinancieroServicio
  | .asesorJuridicoServicio
  | .directorEjecutivoSecretario => false

def periodoVocalAniosArt17 : Anios := ⟨1⟩
def maxReeleccionesVocalArt17 : Nat := 1

def puedeReelegirseVocalJuntaArt17
    (periodosCumplidos : Anios) (reeleccionesPrevias : Nat) (nuevoCuadroPorAscenso : Bool) : Bool :=
  periodosCumplidos.valor ≥ periodoVocalAniosArt17.valor &&
  (reeleccionesPrevias < maxReeleccionesVocalArt17 || nuevoCuadroPorAscenso)

def modificacionCuantiaYCuposValidaArt18
    (enSentidoAscendente disponibilidadPresupuestaria estudiosActuarialesDirector : Bool) : Bool :=
  enSentidoAscendente && disponibilidadPresupuestaria && estudiosActuarialesDirector

-- Art. 19 y Art. 20 (Comisión de Apelación)
def tieneVotoEnApelacionArt19 (m : MiembroComisionApelacionArt19) : Bool :=
  match m with
  | .asesorJuridicoSecretario => false
  | _ => true

def plazoMaxResolucionApelacionArt20 : Dias := ⟨15⟩

def apelacionAdmisibleYEnPlazoArt20
    (interpuestaPorBeneficiarioPerjudicado : Bool) (diasResolucion : Dias) : Bool :=
  interpuestaPorBeneficiarioPerjudicado &&
  diasResolucion.valor ≥ 1 &&
  diasResolucion.valor ≤ plazoMaxResolucionApelacionArt20.valor

-- Art. 21 y Art. 22 (Dirección Ejecutiva)
def periodoDirectorAniosArt21 : Anios := ⟨1⟩
def maxReeleccionesDirectorArt21 : Nat := 1

def designacionDirectorEjecutivoValidaArt21
    (oficialSuperiorEstadoMayor tituloUniversitarioInscrito deTernaComandancia : Bool)
    (periodosEnCargo : Anios) (reeleccionesPrevias : Nat) : Bool :=
  oficialSuperiorEstadoMayor && tituloUniversitarioInscrito && deTernaComandancia &&
  periodosEnCargo.valor ≤ periodoDirectorAniosArt21.valor &&
  reeleccionesPrevias ≤ maxReeleccionesDirectorArt21

def fechaLimitePresupuestoAnualArt22 (anio : Nat) : FechaCalendario :=
  ⟨anio, 10, 31⟩

def presupuestoPresentadoATiempoArt22 (anio : Nat) (fechaPresentacion : FechaCalendario) : Bool :=
  fechaLe fechaPresentacion (fechaLimitePresupuestoAnualArt22 anio)

-- Art. 23 y Art. 24 (Comisión de Inversiones)
def operacionFiduciariaAutorizadaArt23
    (ejecutaComisionInversiones respaldoTecnico seguridadYRentabilidad : Bool) : Bool :=
  ejecutaComisionInversiones && respaldoTecnico && seguridadYRentabilidad

def rolComisionInversionesArt24 (m : MiembroComisionInversionesArt24) : TipoRolOrganoArt24 :=
  match m with
  | .representanteFiscalizadora => .observador
  | .jefeFinanciero | .asesorJuridico => .vozInformativaSinVoto
  | _ => .miembroConVoto

-- Art. 25 a Art. 27 (Comisión Fiscalizadora)
def miembrosComisionFiscalizadoraArt25 : Nat := 5

def integracionFiscalizadoraValidaArt25
    (numeroVocales : Nat) (todosEnServicioActivo conSuplentes : Bool) : Bool :=
  numeroVocales == miembrosComisionFiscalizadoraArt25 &&
  todosEnServicioActivo && conSuplentes

def auditoriaInternaEspecializadaArt26 (personalEspecializado : Bool) : Bool :=
  personalEspecializado

def revisionesAnualesEstadosMinArt27 : Nat := 2

def cumpleControlFiscalizadorAnualArt27
    (revisionesEstadosFinancieros : Nat) (presentoInformeAsamblea : Bool) : Bool :=
  revisionesEstadosFinancieros ≥ revisionesAnualesEstadosMinArt27 &&
  presentoInformeAsamblea

-- Art. 28 a Art. 32 (Asesoramiento)
def esOrganoAsesorArt28 (o : OrganoServicioArt4) : Bool :=
  o == .asesoriaJuridica || o == .asesoriaTecnica

def elegibleDirectorAsesoriaJuridicaArt29
    (servicioActivo tituloDoctorOAbogado concursoMerecimiento : Bool) : Bool :=
  servicioActivo && tituloDoctorOAbogado && concursoMerecimiento

def destinatarioAsesoriaJuridicaValidoArt30 (o : OrganoServicioArt4) : Bool :=
  match o with
  | .juntaDirectiva | .direccionEjecutiva | .comisionInversiones => true
  | _ => false

def conformacionAsesoriaTecnicaValidaArt31
    (policialEnServicioActivo civilTecnicoEspecializadoContratado : Bool) : Bool :=
  policialEnServicioActivo || civilTecnicoEspecializadoContratado

def orientacionPreviaDecisionArt32
    (revisionAsesoriaJuridicaOTecnica previaAFirmaDirector : Bool) : Bool :=
  revisionAsesoriaJuridicaOTecnica && previaAFirmaDirector

-- Art. 33 y Art. 34 (Nivel Operativo)
def integraNivelOperativoArt33 (o : OrganoServicioArt4) : Bool :=
  esOrganoOperativoArt7 o

def separacionPersonalOperativoValidaArt34
    (esContratadoPorPlazo : Bool) (causalEnContrato tramiteLegalPrevio : Bool) : Bool :=
  if esContratadoPorPlazo then causalEnContrato && tramiteLegalPrevio
  else tramiteLegalPrevio

-- Art. 35 a Art. 41 (Régimen Económico)
def porcentajeAportePersonalMinArt35 : Nat := 15
def porcentajeRentasReservaAOrdinarioArt35 : Nat := 70

def tasaAportePersonalValidaArt35 (porcentajeFijadoAsamblea : Nat) : Bool :=
  porcentajeFijadoAsamblea ≥ porcentajeAportePersonalMinArt35

def rentaReservaParaFondoOrdinarioArt35 (rentaTotalReserva : Nat) : Nat :=
  (rentaTotalReserva * porcentajeRentasReservaAOrdinarioArt35) / 100

def inversionValidaArt36
    (asesoramientoTecnico informeFavorableCalificadora : Bool) : Bool :=
  asesoramientoTecnico && informeFavorableCalificadora

def prestamosServicioActivoPermitidosArt37
    (porcentajeFijadoPorJunta miembroEnServicioActivo conformeReglamento : Bool) : Bool :=
  porcentajeFijadoPorJunta && miembroEnServicioActivo && conformeReglamento

def egresoFondoOrdinarioPermitidoArt38
    (pagoSeguroCesantiaODevolucion enPresupuestoGeneral : Bool) : Bool :=
  pagoSeguroCesantiaODevolucion || enPresupuestoGeneral

def proteccionIntangibilidadAportesArt39
    (esCesionRetencionOEmbargo ordenaCambioDestino : Bool) : Bool :=
  !esCesionRetencionOEmbargo && !ordenaCambioDestino

def conversionFondoExtraordinarioArt40
    (aceptoLegadoODonacion sinBeneficiariosDeclarado : Bool) : Bool :=
  aceptoLegadoODonacion || sinBeneficiariosDeclarado

def sujetoControlContraloriaArt41 (usaRecursosPublicos : Bool) : Bool :=
  usaRecursosPublicos

-- Art. 42 a Art. 48 (Seguro de Cesantía)
def imposicionesMinimasCesantiaArt42 : Nat := 240
def imposicionesMinBonificacionArt43 : Nat := 241
def aniosServicioMinCesantiaArt46 : Anios := ⟨20⟩
def imposicionesMinComoOficialArt47 : Nat := 96

def tieneDerechoSeguroCesantiaArt42
    (separacionDefinitiva : Bool) (imposicionesMensuales : Nat) (cumpleReglamento : Bool) : Bool :=
  separacionDefinitiva &&
  imposicionesMensuales ≥ imposicionesMinimasCesantiaArt42 &&
  cumpleReglamento

def correspondeBonificacionCesantiaArt43 (imposicionesMensuales : Nat) : Bool :=
  imposicionesMensuales ≥ imposicionesMinBonificacionArt43

def procedeCupoExcesosArt44
    (disponibilidadEconomica : Bool) (causal : CausalBajaExcesoArt44) : Bool :=
  disponibilidadEconomica &&
  (match causal with
   | .normal => false
   | .tribunalDisciplinaMalaConducta
   | .cuotaEliminacion
   | .sentenciaEjecutoriadaDelitoDoloso => true)

def cuantiaVigenteAlMomentoBajaArt45 (esExcesoCupoNormal : Bool) : Bool :=
  esExcesoCupoNormal

def cumpleRequisitosCompletosCesantiaArt46
    (enRetiroOBaja : Bool) (imposicionesMensuales : Nat) (aniosServicioEfectivo : Anios)
    (ininterrumpido sinAbonos excluyePeriodoAspirante : Bool) : Bool :=
  enRetiroOBaja &&
  imposicionesMensuales ≥ imposicionesMinimasCesantiaArt42 &&
  aniosServicioEfectivo.valor ≥ aniosServicioMinCesantiaArt46.valor &&
  ininterrumpido && sinAbonos && excluyePeriodoAspirante

def recibeSeguroComoOficialArt47
    (llamadoComoOficial : Bool) (imposicionesComoOficial : Nat) : Bool :=
  llamadoComoOficial && imposicionesComoOficial ≥ imposicionesMinComoOficialArt47

def umbralTramo1Art48 : Nat := 60
def umbralTramo2Art48 : Nat := 120
def umbralTramo3Art48 : Nat := 180

def porcentajeTablaAportacionesArt48 (imposiciones : Nat) : Nat :=
  if imposiciones == 0 then 0
  else if imposiciones ≤ umbralTramo1Art48 then 25
  else if imposiciones ≤ umbralTramo2Art48 then 50
  else if imposiciones ≤ umbralTramo3Art48 then 75
  else 100

-- Art. 49 a Art. 51 (Devolución de aportes y sucesión)
def procedeDevolucionAportesConInteresArt49
    (cumpleRequisitosCesantia : Bool) (esTitularODerechohabiente : Bool) : Bool :=
  !cumpleRequisitosCesantia && esTitularODerechohabiente

def porcentajeReversionSinBeneficiariosArt50 : Nat := 100

def porcentajeReversionAFavorServicioArt50 (existenBeneficiariosIntestados : Bool) : Nat :=
  if existenBeneficiariosIntestados then 0 else porcentajeReversionSinBeneficiariosArt50

def porcentajeAdministradoPorCuradorArt51 : Nat := 50
def porcentajeCuentaAhorroMenorArt51 : Nat := 50
def edadMayoriaArt51 : Anios := ⟨18⟩

def distribucionBeneficiarioMenorArt51
    (edadBeneficiario : Anios) (tienePadreOMadreRepresentante tieneCuradorEspecial : Bool) : Nat × Nat :=
  if edadBeneficiario.valor ≥ edadMayoriaArt51.valor || tienePadreOMadreRepresentante then
    (100, 0)
  else if tieneCuradorEspecial then
    (porcentajeAdministradoPorCuradorArt51, porcentajeCuentaAhorroMenorArt51)
  else
    (0, 0)

-- Art. 52 y Art. 53 (Presunción de muerte)
def procedePagoPorDesaparecimientoArt52
    (enServicioActivo declaracionJudicialMuerte : Bool) : Bool :=
  enServicioActivo && declaracionJudicialMuerte

def situacionPresuntoFallecidoReaparecidoArt53
    (yaPagadoABeneficiarios insubsistenciaDeBaja : Bool) : Bool × Bool :=
  -- (servicioTieneObligacionConReaparecido, procedeDevolucionNuevosAportes)
  (!yaPagadoABeneficiarios, insubsistenciaDeBaja)

-- Art. 54 a Art. 60 (Disposiciones Generales)
def procedeRetencionOEmbargoCesantiaArt54 (excepcion : ExcepcionEmbargoArt54) : Bool :=
  match excepcion with
  | .ninguna => false
  | .alimentosDebidosPorLey
  | .defraudacionORetencionFondosPN
  | .deudasPoliciaNacional => true

def porcentajeAnticipoBajaVoluntariaMaxArt55 : Nat := 30
def porcentajeAnticipoExcesosMaxArt55 : Nat := 10

def anticipoPermitidoArt55
    (bajaVoluntariaConDerecho tieneResolucionJunta : Bool)
    (enCuotaExcesos : Bool) (porcentajeSolicitado : Nat) : Bool :=
  if bajaVoluntariaConDerecho && tieneResolucionJunta then
    porcentajeSolicitado ≥ 1 && porcentajeSolicitado ≤ porcentajeAnticipoBajaVoluntariaMaxArt55
  else if enCuotaExcesos then
    porcentajeSolicitado ≥ 1 && porcentajeSolicitado ≤ porcentajeAnticipoExcesosMaxArt55
  else
    false

def integracionOrganosPreferenteArt56
    (policialProfesionalServicioActivo civilEspecializadoContratado : Bool) : Bool :=
  policialProfesionalServicioActivo || civilEspecializadoContratado

def responsabilidadDirectivoArt57 (adoptoResolucion : Bool) : Bool :=
  adoptoResolucion

def mantenerEnPlazaQuitoArt58
    (esVocalElegidoPorAsamblea enPeriodoVigente : Bool) : Bool :=
  esVocalElegidoPorAsamblea && enPeriodoVigente

def puedePresentarProyectoReformaArt59 (esOrganoDelServicio : Bool) : Bool :=
  esOrganoDelServicio

def puedeReelegirseVocalArt60
    (reeleccionesPrevias : Nat) (nuevoCuadroPorAscenso : Bool) : Bool :=
  reeleccionesPrevias < maxReeleccionesVocalArt17 || nuevoCuadroPorAscenso

-- Disposiciones Transitorias Primera y Segunda
def competenteReglamentoDT1 (esPresidenteRepublica : Bool) : Bool :=
  esPresidenteRepublica

def imposicionesMinimasDT2 : Nat := 180
def aniosMinimosDT2 : Anios := ⟨15⟩

def tieneDerechoTransitorioCesantiaDT2
    (regimen : RegimenTransitorioDT2) (imposiciones : Nat) (aniosServicio : Anios)
    (ininterrumpido sinAbonos : Bool) : Bool :=
  match regimen with
  | .ley1960RO91 | .decretoSupremo46De1970 | .reforma1986RO490 =>
    imposiciones ≥ imposicionesMinimasDT2 &&
    aniosServicio.valor ≥ aniosMinimosDT2.valor &&
    ininterrumpido && sinAbonos
  | .regimenOrdinario2002 =>
    imposiciones ≥ imposicionesMinimasCesantiaArt42 &&
    aniosServicio.valor ≥ aniosServicioMinCesantiaArt46.valor &&
    ininterrumpido && sinAbonos

-- ============================================================================
-- 5. Clasificación exhaustiva 62/62
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Naturaleza jurídica autónoma con finalidad social, domicilio en Quito y representación legal del Director Ejecutivo."
    , funcionesAsociadas := ["esRepresentacionYDomicilioValidoArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Carácter obligatorio e irrenunciable de la prestación social de cesantía para el personal policial cesante."
    , funcionesAsociadas := ["esCesantiaValidaArt2"] }
  , { unidadId := "art-3"
    , categoria := .definicion
    , resumen := "Estructura orgánica cuatripartita: órganos directivos, de control, de asesoramiento y operativos."
    , funcionesAsociadas := ["categoriaDeOrganoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Enumeración taxativa de los cinco órganos directivos del Servicio de Cesantía."
    , funcionesAsociadas := ["esOrganoDirectivoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Designación de la Comisión Fiscalizadora como órgano de control."
    , funcionesAsociadas := ["esOrganoControlArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Designación de las Asesorías Jurídica y Técnica como órganos de asesoramiento."
    , funcionesAsociadas := ["esOrganoAsesoramientoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Enumeración de los cuatro departamentos operativos del Servicio de Cesantía."
    , funcionesAsociadas := ["esOrganoOperativoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Asamblea General de Delegados como máxima autoridad e integración por cuadros y repartos policiales."
    , funcionesAsociadas := ["integraAsambleaGeneralArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Asamblea ordinaria anual y extraordinaria convocada por Junta Directiva o al menos 3/4 de los delegados."
    , funcionesAsociadas := ["procedeAsambleaExtraordinariaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Obligatoriedad de las resoluciones de la Asamblea General para todos los miembros de la Policía Nacional."
    , funcionesAsociadas := ["resolucionAsambleaObligatoriaArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Asamblea General Ordinaria anual en Quito dentro del primer trimestre (meses 1 a 3) convocada por el Director Ejecutivo."
    , funcionesAsociadas := ["convocatoriaOrdinariaValidaArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de la Asamblea General y remisión de informes con al menos 8 días de anticipación."
    , funcionesAsociadas := ["informesRemitidosATiempoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Competencia exclusiva de la Asamblea Extraordinaria sobre asuntos específicos determinados en la convocatoria."
    , funcionesAsociadas := ["asuntoValidoExtraordinariaArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Presidencia de asambleas por el Presidente de la Junta Directiva o miembro de mayor grado y antigüedad."
    , funcionesAsociadas := ["presidePorMayorAntiguedadArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Quórum mínimo del 75% de delegados acreditados, mayoría de votos y voto dirimente en segundo empate."
    , funcionesAsociadas := ["sesionAsambleaValidaArt15", "dirimePresidenteEnEmpateArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Composición de la Junta Directiva (5 con voto, 4 con voz informativa sin voto) y 2 suplentes por cuadro."
    , funcionesAsociadas := ["tieneVotoEnJuntaArt16", "cumpleSuplentesCuadroArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_derrotable
    , resumen := "Elección anual y reelección única de vocales de Junta Directiva, derrotada por ascenso a otro cuadro."
    , funcionesAsociadas := ["puedeReelegirseVocalJuntaArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_mixta
    , resumen := "Atribuciones de la Junta Directiva, incluyendo fijación ascendente de cuantía básica, bonificación y cupos."
    , funcionesAsociadas := ["modificacionCuantiaYCuposValidaArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Integración de la Comisión de Apelación con Inspector General, cuatro delegados y Asesor Jurídico sin voto."
    , funcionesAsociadas := ["tieneVotoEnApelacionArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Resolución de apelaciones en segunda instancia administrativa en término máximo de 15 días a pedido del beneficiario."
    , funcionesAsociadas := ["apelacionAdmisibleYEnPlazoArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Requisitos del Director Ejecutivo, designación de terna, período de 1 año y reelección por una sola vez."
    , funcionesAsociadas := ["designacionDirectorEjecutivoValidaArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del Director Ejecutivo y presentación del presupuesto anual hasta el 31 de octubre."
    , funcionesAsociadas := ["presupuestoPresentadoATiempoArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_mixta
    , resumen := "Responsabilidad de la Comisión de Inversiones sobre operaciones financieras garantizando seguridad y rentabilidad."
    , funcionesAsociadas := ["operacionFiduciariaAutorizadaArt23", "fronteraArt23SeguridadRentabilidad"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Integración de la Comisión de Inversiones distinguiendo voto pleno, voz informativa y rol observador."
    , funcionesAsociadas := ["rolComisionInversionesArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Comisión Fiscalizadora de 5 miembros en servicio activo elegidos por cuadros con sus suplentes."
    , funcionesAsociadas := ["integracionFiscalizadoraValidaArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Unidad de Auditoría Interna especializada adscrita a la Comisión Fiscalizadora."
    , funcionesAsociadas := ["auditoriaInternaEspecializadaArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Deberes de fiscalización y revisión de estados financieros al menos dos veces al año."
    , funcionesAsociadas := ["cumpleControlFiscalizadorAnualArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Reconocimiento de las Asesorías Jurídica y Técnica como órganos de asesoramiento."
    , funcionesAsociadas := ["esOrganoAsesorArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Nombramiento del Director de Asesoría Jurídica por concurso de merecimiento entre oficiales activos abogados."
    , funcionesAsociadas := ["elegibleDirectorAsesoriaJuridicaArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Competencia de Asesoría Jurídica para asesorar a Junta Directiva, Dirección Ejecutiva y Comisión de Inversiones."
    , funcionesAsociadas := ["destinatarioAsesoriaJuridicaValidoArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Conformación de Asesoría Técnica con personal policial activo o personal civil técnico contratado."
    , funcionesAsociadas := ["conformacionAsesoriaTecnicaValidaArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Orientación previa a decisiones y revisión de informes y contratos para firma del Director Ejecutivo."
    , funcionesAsociadas := ["orientacionPreviaDecisionArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Composición del nivel operativo en cuatro departamentos especializados."
    , funcionesAsociadas := ["integraNivelOperativoArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_derrotable
    , resumen := "Integración de secciones operativas y causales de separación anticipada de personal contratado previo trámite."
    , funcionesAsociadas := ["separacionPersonalOperativoValidaArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Composición de fondos: aporte personal mínimo del 15%, 70% de rentas del Fondo de Reserva al Fondo Ordinario y Fondo Extraordinario."
    , funcionesAsociadas := ["tasaAportePersonalValidaArt35", "rentaReservaParaFondoOrdinarioArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Inversiones sin autorización externa con asesoramiento técnico e informe favorable de Calificadora de Riesgo."
    , funcionesAsociadas := ["inversionValidaArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Fijación anual de porcentaje de capitales para préstamos a miembros en servicio activo."
    , funcionesAsociadas := ["prestamosServicioActivoPermitidosArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Afectación del Fondo Ordinario al pago de seguro de cesantía, devolución de aportes y egresos presupuestarios."
    , funcionesAsociadas := ["egresoFondoOrdinarioPermitidoArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Transferencia oportuna de aportes e inembargabilidad, incedibilidad e intangibilidad de destino."
    , funcionesAsociadas := ["proteccionIntangibilidadAportesArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Conversión de fondos extraordinarios en ordinarios tras aceptación de legados o declaración de falta de beneficiarios."
    , funcionesAsociadas := ["conversionFondoExtraordinarioArt40"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Control y vigilancia de la Contraloría General del Estado sobre recursos públicos asignados."
    , funcionesAsociadas := ["sujetoControlContraloriaArt41"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "Derecho al Seguro de Cesantía en efectivo tras separación definitiva con al menos 240 imposiciones mensuales."
    , funcionesAsociadas := ["tieneDerechoSeguroCesantiaArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Cuantía básica diferenciada (oficiales vs. clases y policías) y bonificación desde las 241 imposiciones."
    , funcionesAsociadas := ["correspondeBonificacionCesantiaArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Cupos anuales normales y cupos de excesos para bajas disciplinarias, cuota de eliminación o delito doloso ejecutoriado."
    , funcionesAsociadas := ["procedeCupoExcesosArt44"] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Liquidación de excesos a cupos normales con cuantía básica y bonificación vigentes a la fecha de baja."
    , funcionesAsociadas := ["cuantiaVigenteAlMomentoBajaArt45"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Requisito concurrente de 240 imposiciones en 20 años de servicio activo efectivo ininterrumpido y sin abonos (excluye aspirantes)."
    , funcionesAsociadas := ["cumpleRequisitosCompletosCesantiaArt46"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Pago del seguro como Oficial para clases y policías con al menos 96 imposiciones en esa calidad."
    , funcionesAsociadas := ["recibeSeguroComoOficialArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Tabla progresiva de porcentajes de aportaciones (25%, 50%, 75%, 100%) por tramos de 60 imposiciones."
    , funcionesAsociadas := ["porcentajeTablaAportacionesArt48"] }
  , { unidadId := "art-49"
    , categoria := .regla_determinista
    , resumen := "Devolución de aportes personales con interés promedio BCE para quienes no alcancen requisitos de cesantía."
    , funcionesAsociadas := ["procedeDevolucionAportesConInteresArt49"] }
  , { unidadId := "art-50"
    , categoria := .regla_determinista
    , resumen := "Sucesión intestada de la cesantía por fallecimiento y reversión del 100% al Servicio a falta de beneficiarios."
    , funcionesAsociadas := ["porcentajeReversionAFavorServicioArt50"] }
  , { unidadId := "art-51"
    , categoria := .regla_determinista
    , resumen := "Beneficiario menor sin representante legal: curador especial administra el 50% y 50% en cuenta de ahorro hasta los 18 años."
    , funcionesAsociadas := ["distribucionBeneficiarioMenorArt51"] }
  , { unidadId := "art-52"
    , categoria := .regla_determinista
    , resumen := "Pago del Seguro de Cesantía en caso de desaparecimiento tras declaración judicial de muerte."
    , funcionesAsociadas := ["procedePagoPorDesaparecimientoArt52"] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "Exoneración de obligación si aparece presunto fallecido ya pagado y devolución de nuevos aportes si hay insubsistencia."
    , funcionesAsociadas := ["situacionPresuntoFallecidoReaparecidoArt53"] }
  , { unidadId := "art-54"
    , categoria := .regla_derrotable
    , resumen := "Inembargabilidad e incedibilidad de la cesantía, derrotada solo por alimentos, defraudación o deudas a la Policía Nacional."
    , funcionesAsociadas := ["procedeRetencionOEmbargoCesantiaArt54"] }
  , { unidadId := "art-55"
    , categoria := .regla_determinista
    , resumen := "Anticipo de hasta el 30% en baja voluntaria previa resolución de Junta Directiva y del 10% en cuota de excesos."
    , funcionesAsociadas := ["anticipoPermitidoArt55"] }
  , { unidadId := "art-56"
    , categoria := .regla_mixta
    , resumen := "Integración preferente con personal policial profesional activo y contratación excepcional de técnicos civiles."
    , funcionesAsociadas := ["integracionOrganosPreferenteArt56"] }
  , { unidadId := "art-57"
    , categoria := .regla_mixta
    , resumen := "Responsabilidad administrativa, civil y penal de miembros directivos por las resoluciones que adopten."
    , funcionesAsociadas := ["responsabilidadDirectivoArt57", "fronteraArt57GravedadResponsabilidad"] }
  , { unidadId := "art-58"
    , categoria := .regla_determinista
    , resumen := "Permanencia obligatoria en la Plaza de Quito de vocales principales y suplentes durante su período."
    , funcionesAsociadas := ["mantenerEnPlazaQuitoArt58"] }
  , { unidadId := "art-59"
    , categoria := .regla_determinista
    , resumen := "Iniciativa de todos los órganos del Servicio para proponer reformas reglamentarias y anteproyectos de reforma legal."
    , funcionesAsociadas := ["puedePresentarProyectoReformaArt59"] }
  , { unidadId := "art-60"
    , categoria := .regla_derrotable
    , resumen := "Elección anual y límite de una reelección para vocales y suplentes, derrotado por ascenso a otro cuadro."
    , funcionesAsociadas := ["puedeReelegirseVocalArt60"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Competencia del Presidente de la República para expedir el Reglamento de Aplicación."
    , funcionesAsociadas := ["competenteReglamentoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Régimen transitorio especial de 180 imposiciones en 15 años para ingresados bajo leyes de 1960, 1970 y 1986."
    , funcionesAsociadas := ["tieneDerechoTransitorioCesantiaDT2"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_cesantia_irrenunciable_art2 :
    ∀ (cesante : Bool),
      esCesantiaValidaArt2 cesante true = false := by
  intro cesante
  cases cesante <;> rfl

theorem thm_bonificacion_implica_derecho_cesantia_art43 :
    ∀ (imp : Nat),
      correspondeBonificacionCesantiaArt43 imp = true →
      tieneDerechoSeguroCesantiaArt42 true imp true = true := by
  intro imp h
  unfold correspondeBonificacionCesantiaArt43 imposicionesMinBonificacionArt43 at h
  unfold tieneDerechoSeguroCesantiaArt42 imposicionesMinimasCesantiaArt42
  simp only [decide_eq_true_eq] at h ⊢
  simp only [Bool.true_and, Bool.and_true, decide_eq_true_eq]
  omega

theorem thm_tabla_porcentajes_acotada_100_art48 :
    ∀ (imp : Nat),
      porcentajeTablaAportacionesArt48 imp ≤ 100 := by
  intro imp
  unfold porcentajeTablaAportacionesArt48
  split <;> try omega
  split <;> try omega
  split <;> try omega
  split <;> omega

theorem thm_aportes_intangibles_art39 :
    ∀ (cesion cambio : Bool),
      (cesion = true ∨ cambio = true) →
      proteccionIntangibilidadAportesArt39 cesion cambio = false := by
  intro cesion cambio h
  unfold proteccionIntangibilidadAportesArt39
  rcases h with rfl | rfl <;> simp

theorem thm_embargo_solo_excepciones_taxativas_art54 :
    procedeRetencionOEmbargoCesantiaArt54 .ninguna = false ∧
    ∀ (e : ExcepcionEmbargoArt54),
      e ≠ .ninguna → procedeRetencionOEmbargoCesantiaArt54 e = true := by
  constructor
  · rfl
  · intro e he
    cases e with
    | ninguna => exact False.elim (he rfl)
    | alimentosDebidosPorLey => rfl
    | defraudacionORetencionFondosPN => rfl
    | deudasPoliciaNacional => rfl

theorem thm_reversion_100_sin_beneficiarios_art50 :
    porcentajeReversionAFavorServicioArt50 false = 100 ∧
    porcentajeReversionAFavorServicioArt50 true = 0 := by
  decide

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1 - 15
    esRepresentacionYDomicilioValidoArt1 true true = true ∧
    esCesantiaValidaArt2 true false = true ∧
    esOrganoDirectivoArt4 .asambleaGeneralDelegados = true ∧
    esOrganoControlArt5 .comisionFiscalizadora = true ∧
    esOrganoAsesoramientoArt6 .asesoriaJuridica = true ∧
    esOrganoOperativoArt7 .deptoPrestaciones = true ∧
    integraAsambleaGeneralArt8 .clases .comandanciaGeneral true = true ∧
    procedeAsambleaExtraordinariaArt9 false 29 40 = false ∧
    procedeAsambleaExtraordinariaArt9 false 30 40 = true ∧
    procedeAsambleaExtraordinariaArt9 false 31 40 = true ∧
    resolucionAsambleaObligatoriaArt10 true true = true ∧
    convocatoriaOrdinariaValidaArt11 true true 0 = false ∧
    convocatoriaOrdinariaValidaArt11 true true 1 = true ∧
    convocatoriaOrdinariaValidaArt11 true true 3 = true ∧
    convocatoriaOrdinariaValidaArt11 true true 4 = false ∧
    informesRemitidosATiempoArt12 true ⟨7⟩ = false ∧
    informesRemitidosATiempoArt12 true ⟨8⟩ = true ∧
    informesRemitidosATiempoArt12 true ⟨9⟩ = true ∧
    asuntoValidoExtraordinariaArt13 true = true ∧
    presidePorMayorAntiguedadArt14 false true = true ∧
    sesionAsambleaValidaArt15 74 100 = false ∧
    sesionAsambleaValidaArt15 75 100 = true ∧
    sesionAsambleaValidaArt15 76 100 = true ∧
    dirimePresidenteEnEmpateArt15 1 false = false ∧
    dirimePresidenteEnEmpateArt15 2 false = true ∧
    dirimePresidenteEnEmpateArt15 3 false = true := by
  decide

example :
    -- Art. 16 - 34
    cumpleSuplentesCuadroArt16 1 = false ∧
    cumpleSuplentesCuadroArt16 2 = true ∧
    cumpleSuplentesCuadroArt16 3 = false ∧
    tieneVotoEnJuntaArt16 .delegadoPolicias = true ∧
    tieneVotoEnJuntaArt16 .directorEjecutivoSecretario = false ∧
    puedeReelegirseVocalJuntaArt17 ⟨0⟩ 0 false = false ∧
    puedeReelegirseVocalJuntaArt17 ⟨1⟩ 0 false = true ∧
    puedeReelegirseVocalJuntaArt17 ⟨1⟩ 1 false = false ∧
    puedeReelegirseVocalJuntaArt17 ⟨1⟩ 1 true = true ∧
    modificacionCuantiaYCuposValidaArt18 true true true = true ∧
    tieneVotoEnApelacionArt19 .inspectorGeneralPN = true ∧
    tieneVotoEnApelacionArt19 .asesorJuridicoSecretario = false ∧
    apelacionAdmisibleYEnPlazoArt20 true ⟨0⟩ = false ∧
    apelacionAdmisibleYEnPlazoArt20 true ⟨1⟩ = true ∧
    apelacionAdmisibleYEnPlazoArt20 true ⟨14⟩ = true ∧
    apelacionAdmisibleYEnPlazoArt20 true ⟨15⟩ = true ∧
    apelacionAdmisibleYEnPlazoArt20 true ⟨16⟩ = false ∧
    designacionDirectorEjecutivoValidaArt21 true true true ⟨1⟩ 1 = true ∧
    designacionDirectorEjecutivoValidaArt21 true true true ⟨2⟩ 1 = false ∧
    designacionDirectorEjecutivoValidaArt21 true true true ⟨1⟩ 2 = false ∧
    presupuestoPresentadoATiempoArt22 2025 ⟨2025, 10, 30⟩ = true ∧
    presupuestoPresentadoATiempoArt22 2025 ⟨2025, 10, 31⟩ = true ∧
    presupuestoPresentadoATiempoArt22 2025 ⟨2025, 11, 1⟩ = false ∧
    operacionFiduciariaAutorizadaArt23 true true true = true ∧
    rolComisionInversionesArt24 .representanteFiscalizadora = .observador ∧
    rolComisionInversionesArt24 .jefeFinanciero = .vozInformativaSinVoto ∧
    rolComisionInversionesArt24 .especialistaMercadoValores = .miembroConVoto ∧
    integracionFiscalizadoraValidaArt25 4 true true = false ∧
    integracionFiscalizadoraValidaArt25 5 true true = true ∧
    integracionFiscalizadoraValidaArt25 6 true true = false ∧
    auditoriaInternaEspecializadaArt26 true = true ∧
    cumpleControlFiscalizadorAnualArt27 1 true = false ∧
    cumpleControlFiscalizadorAnualArt27 2 true = true ∧
    cumpleControlFiscalizadorAnualArt27 3 true = true ∧
    esOrganoAsesorArt28 .asesoriaTecnica = true ∧
    elegibleDirectorAsesoriaJuridicaArt29 true true true = true ∧
    destinatarioAsesoriaJuridicaValidoArt30 .comisionInversiones = true ∧
    conformacionAsesoriaTecnicaValidaArt31 false true = true ∧
    orientacionPreviaDecisionArt32 true true = true ∧
    integraNivelOperativoArt33 .deptoSistemas = true ∧
    separacionPersonalOperativoValidaArt34 true true true = true := by
  decide

example :
    -- Art. 35 - 48
    tasaAportePersonalValidaArt35 14 = false ∧
    tasaAportePersonalValidaArt35 15 = true ∧
    tasaAportePersonalValidaArt35 16 = true ∧
    rentaReservaParaFondoOrdinarioArt35 1000 = 700 ∧
    inversionValidaArt36 true true = true ∧
    prestamosServicioActivoPermitidosArt37 true true true = true ∧
    egresoFondoOrdinarioPermitidoArt38 true false = true ∧
    proteccionIntangibilidadAportesArt39 false false = true ∧
    conversionFondoExtraordinarioArt40 true false = true ∧
    sujetoControlContraloriaArt41 true = true ∧
    tieneDerechoSeguroCesantiaArt42 true 239 true = false ∧
    tieneDerechoSeguroCesantiaArt42 true 240 true = true ∧
    tieneDerechoSeguroCesantiaArt42 true 241 true = true ∧
    correspondeBonificacionCesantiaArt43 240 = false ∧
    correspondeBonificacionCesantiaArt43 241 = true ∧
    correspondeBonificacionCesantiaArt43 242 = true ∧
    procedeCupoExcesosArt44 true .cuotaEliminacion = true ∧
    cuantiaVigenteAlMomentoBajaArt45 true = true ∧
    cumpleRequisitosCompletosCesantiaArt46 true 240 ⟨19⟩ true true true = false ∧
    cumpleRequisitosCompletosCesantiaArt46 true 240 ⟨20⟩ true true true = true ∧
    cumpleRequisitosCompletosCesantiaArt46 true 240 ⟨21⟩ true true true = true ∧
    recibeSeguroComoOficialArt47 true 95 = false ∧
    recibeSeguroComoOficialArt47 true 96 = true ∧
    recibeSeguroComoOficialArt47 true 97 = true ∧
    porcentajeTablaAportacionesArt48 0 = 0 ∧
    porcentajeTablaAportacionesArt48 1 = 25 ∧
    porcentajeTablaAportacionesArt48 60 = 25 ∧
    porcentajeTablaAportacionesArt48 61 = 50 ∧
    porcentajeTablaAportacionesArt48 120 = 50 ∧
    porcentajeTablaAportacionesArt48 121 = 75 ∧
    porcentajeTablaAportacionesArt48 180 = 75 ∧
    porcentajeTablaAportacionesArt48 181 = 100 ∧
    porcentajeTablaAportacionesArt48 240 = 100 ∧
    porcentajeTablaAportacionesArt48 241 = 100 := by
  decide

example :
    -- Art. 49 - 60 y Transitorias
    procedeDevolucionAportesConInteresArt49 false true = true ∧
    distribucionBeneficiarioMenorArt51 ⟨17⟩ false true = (50, 50) ∧
    distribucionBeneficiarioMenorArt51 ⟨18⟩ false true = (100, 0) ∧
    distribucionBeneficiarioMenorArt51 ⟨19⟩ false true = (100, 0) ∧
    procedePagoPorDesaparecimientoArt52 true true = true ∧
    situacionPresuntoFallecidoReaparecidoArt53 true true = (false, true) ∧
    anticipoPermitidoArt55 true true false 0 = false ∧
    anticipoPermitidoArt55 true true false 1 = true ∧
    anticipoPermitidoArt55 true true false 29 = true ∧
    anticipoPermitidoArt55 true true false 30 = true ∧
    anticipoPermitidoArt55 true true false 31 = false ∧
    anticipoPermitidoArt55 false false true 0 = false ∧
    anticipoPermitidoArt55 false false true 1 = true ∧
    anticipoPermitidoArt55 false false true 9 = true ∧
    anticipoPermitidoArt55 false false true 10 = true ∧
    anticipoPermitidoArt55 false false true 11 = false ∧
    integracionOrganosPreferenteArt56 true false = true ∧
    responsabilidadDirectivoArt57 true = true ∧
    mantenerEnPlazaQuitoArt58 true true = true ∧
    puedePresentarProyectoReformaArt59 true = true ∧
    puedeReelegirseVocalArt60 0 false = true ∧
    puedeReelegirseVocalArt60 1 false = false ∧
    puedeReelegirseVocalArt60 1 true = true ∧
    competenteReglamentoDT1 true = true ∧
    tieneDerechoTransitorioCesantiaDT2 .ley1960RO91 179 ⟨15⟩ true true = false ∧
    tieneDerechoTransitorioCesantiaDT2 .ley1960RO91 180 ⟨15⟩ true true = true ∧
    tieneDerechoTransitorioCesantiaDT2 .ley1960RO91 181 ⟨15⟩ true true = true ∧
    tieneDerechoTransitorioCesantiaDT2 .decretoSupremo46De1970 180 ⟨14⟩ true true = false ∧
    tieneDerechoTransitorioCesantiaDT2 .decretoSupremo46De1970 180 ⟨15⟩ true true = true ∧
    tieneDerechoTransitorioCesantiaDT2 .decretoSupremo46De1970 180 ⟨16⟩ true true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_ServicioDeCesantiaDeLaPoliciaNacional
