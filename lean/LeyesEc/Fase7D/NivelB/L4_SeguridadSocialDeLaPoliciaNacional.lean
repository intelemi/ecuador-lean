import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelB.L4_SeguridadSocialDeLaPoliciaNacional

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Seguridad Social de la Policía Nacional**
(R.O. 707, Suplemento, 01-06-1995; última reforma R.O. 275, Cuarto Suplemento, 29-04-2026; 167/167 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `jerarquia`: Peldaño 4 (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Las 29 unidades marcadas como derogadas (`"Sin texto vigente."`) y la Disposición Transitoria
    Décima Quinta declarada inconstitucional (`83-16-IN/21`) se clasifican como `.no_operativa`
    con `funcionesAsociadas := []`.
  - Los artículos modulados o restituidos por la Corte Constitucional (`83-16-IN/21`: Arts. 16, 25,
    29, 33, 39, 41, 49, 87, 88, 89, 91, 93, 122) y la reforma de 2026 (Art. 128 innum. 1)
    se formalizan fielmente conforme al texto consolidado vigente.
-/

namespace LeyesEc.Fase7D.NivelB.L4_SeguridadSocialDeLaPoliciaNacional

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (167/167 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-seguridad-social-de-la-policia-nacional"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 167
  , fechaVigenciaDesde := 19950601
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20"
  , "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30"
  , "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40"
  , "art-41", "art-42", "art-43", "art-43-innum-1", "art-43-innum-2", "art-44", "art-45", "art-46"
  , "art-47", "art-48", "art-49", "art-50", "art-50-innum-1", "art-51", "art-52", "art-53", "art-54"
  , "art-55", "art-56", "art-57", "art-58", "art-59", "art-60", "art-61", "art-62", "art-63", "art-64"
  , "art-65", "art-66", "art-67", "art-68", "art-69", "art-70", "art-71", "art-72", "art-73", "art-74"
  , "art-75", "art-76", "art-77", "art-78", "art-79", "art-80", "art-81", "art-82", "art-83", "art-84"
  , "art-85", "art-86", "art-87", "art-88", "art-89", "art-90", "art-91", "art-92", "art-93", "art-94"
  , "art-95", "art-96", "art-97", "art-98", "art-99", "art-100", "art-101", "art-102", "art-103"
  , "art-104", "art-105", "art-106", "art-107", "art-108", "art-109", "art-110", "art-111", "art-112"
  , "art-113", "art-114", "art-115", "art-116", "art-117", "art-117-1", "art-118", "art-119", "art-120"
  , "art-121", "art-122", "art-123", "art-124", "art-125", "art-126", "art-127", "art-128"
  , "art-128-innum-1", "art-128-2", "art-128-2-innum-1", "art-128-2-innum-2", "art-128-2-innum-3"
  , "art-128-2-innum-4"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera"
  , "disposicion-transitoria-decima-segunda", "disposicion-transitoria-decima-tercera"
  , "disposicion-transitoria-decima-cuarta", "disposicion-transitoria-decima-quinta"
  , "disposicion-transitoria-decima-sexta", "disposicion-transitoria-decima-septima"
  , "disposicion-transitoria-decima-octava", "disposicion-transitoria-decima-novena"
  , "disposicion-transitoria-vigesima", "disposicion-transitoria-vigesima-primera"
  , "disposicion-transitoria-vigesima-segunda", "disposicion-transitoria-vigesima-tercera"
  , "disposicion-transitoria-vigesima-cuarta", "disposicion-transitoria-vigesima-quinta"
  , "disposicion-transitoria-vigesima-sexta", "disposicion-transitoria-reformatoria-primera"
  , "disposicion-transitoria-reformatoria-segunda", "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive OrganoISSPOLArt4 where
  | consejoDirectivo
  | direccionGeneral
  | direccionPrestaciones
  | direccionServicioSocial
  | direccionEconomicoFinanciera
  | direccionAdministrativa
  | departamentoTecnicoAdmin
  | auditoriaInterna
  | juntaCalificadora
  | juntaMedicos
  | otroOrganoExterno
  deriving DecidableEq, Repr, BEq

inductive VocalConsejoArt5 where
  | ministroInterior
  | comandanteGeneral
  | subsecretarioPolicia
  | directorGeneralPersonal
  | directorBienestarSocial
  | representanteOficialesPasivo
  | representanteTropaPasivo
  | directorGeneralSecretario
  deriving DecidableEq, Repr, BEq

inductive SeguroISSPOLArt16 where
  | retiroInvalidezMuerteYMortuoria
  | enfermedadYMaternidad
  | vidaYAccidentesProfesionales
  | cesantia
  | prestacionDerogada
  deriving DecidableEq, Repr, BEq

inductive CategoriaAseguradoArt21 where
  | asegurado
  | afiliado
  | pensionista
  | pensionistaInvalidez
  | pensionistaIncapacidad
  | derechohabiente
  | dependiente
  deriving DecidableEq, Repr, BEq

inductive CausalBajaForzosaArt24 where
  | voluntaria
  | faltaVacanteOrganica
  | desaparecido
  | enfermedadOInvalidezPostTransitoria
  | fallecimiento
  | otraCausalDisciplinaria
  deriving DecidableEq, Repr, BEq

inductive TipoBeneficiarioMontepioArt33 where
  | conyugeOUnionHecho
  | hijoMenor
  | hijoMayorIncapazPermanente
  | madre
  | padreSinMediosYDiscapacidad
  | otroFamiliar
  deriving DecidableEq, Repr, BEq

inductive TipoIncapacidadPermanenteArt50Innum1 where
  | parcial
  | total
  | absoluta
  deriving DecidableEq, Repr, BEq

inductive RamoAporteArt87_89 where
  | retiroInvalidezMuerte
  | mortuoria
  | enfermedadMaternidad
  | vida
  | accidentesProfesionales
  | reservaContingente
  | servicioVivienda
  deriving DecidableEq, Repr, BEq

inductive GradoTransicionDT24 where
  | policia
  | caboSegundo
  | subteniente
  | teniente
  | otroGradoSuperior
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt65DisponibilidadCapacidad : FormalisationBoundary :=
  { unidadId := "art-65"
  , conceptoIndeterminado :=
      "Disponibilidades financieras/operativas del ISSPOL y capacidad de endeudamiento del beneficiario"
  , motivoAbstencion :=
      "La cuantía aprobable de cada crédito depende de la liquidez actuarial vigente del ISSPOL y de la capacidad financiera concreta del solicitante."
  , autoridadInterprete :=
      "Consejo Directivo del ISSPOL"
  }

def fronteraArt70CostoViviendaSocial : FormalisationBoundary :=
  { unidadId := "art-70"
  , conceptoIndeterminado :=
      "Cuantía máxima anual del préstamo hipotecario conforme a demanda y costo referencial de vivienda social"
  , motivoAbstencion :=
      "El techo monetario anual varía según condiciones macroeconómicas y resoluciones periódicas."
  , autoridadInterprete :=
      "Consejo Directivo del ISSPOL"
  }

def fronteraArt100AltaRentabilidad : FormalisationBoundary :=
  { unidadId := "art-100"
  , conceptoIndeterminado :=
      "Operaciones de inversión que garanticen la más alta rentabilidad y fortalezcan la capitalización"
  , motivoAbstencion :=
      "La selección de portafolio financiero requiere valoración de mercado, riesgo y liquidez en cada ejercicio."
  , autoridadInterprete :=
      "Dirección General y Consejo Directivo del ISSPOL"
  }

-- ============================================================================
-- 4. Funciones puras ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Título I y II: Principios y Organización (Arts. 1 - 11)
def servicioObligatorioIrrenunciableArt1 (esProfesionalPolicial : Bool) : Bool :=
  esProfesionalPolicial

def protegeBienestarColectivoPolicialArt2
    (riesgoAsistencialOEconomico miembroMutualidad : Bool) : Bool :=
  riesgoAsistencialOEconomico || miembroMutualidad

def esOrganismoAutonomoEjecutorArt3 (sinAnimoLucro domicilioQuito : Bool) : Bool :=
  sinAnimoLucro && domicilioQuito

def esOrganismoISSPOLArt4 (o : OrganoISSPOLArt4) : Bool :=
  match o with
  | .otroOrganoExterno => false
  | _ => true

def tieneVotoConsejoDirectivoArt5 (v : VocalConsejoArt5) : Bool :=
  match v with
  | .directorGeneralSecretario => false
  | _ => true

def tieneVotoDirimenteConsejoArt5 (v : VocalConsejoArt5) : Bool :=
  match v with
  | .ministroInterior => true
  | _ => false

def limiteProgramacionPresupuestariaArt6 : FechaCalendario := ⟨2026, 7, 31⟩
def limiteAprobacionPresupuestoArt6 : FechaCalendario := ⟨2026, 10, 31⟩

def cumplePlazosPresupuestariosArt6
    (mesProgramacion diaProgramacion mesAprobacion diaAprobacion : Nat) : Bool :=
  decide (mesProgramacion * 100 + diaProgramacion ≤
    limiteProgramacionPresupuestariaArt6.mes * 100 + limiteProgramacionPresupuestariaArt6.dia) &&
  decide (mesAprobacion * 100 + diaAprobacion ≤
    limiteAprobacionPresupuestoArt6.mes * 100 + limiteAprobacionPresupuestoArt6.dia)

def aniosExpMinDirectorArt7 : Anios := ⟨5⟩
def duracionPeriodoDirectorArt7 : Anios := ⟨4⟩
def maxPeriodosDirectorArt7 : Nat := 2

def esElegibleDirectorGeneralArt7
    (ecuatoriano tercerNivel : Bool) (aniosExp : Anios)
    (periodosPrevios : Nat) (verificadoSuperintendencia : Bool) : Bool :=
  ecuatoriano && tercerNivel && verificadoSuperintendencia &&
  decide (aniosExp.valor ≥ aniosExpMinDirectorArt7.valor) &&
  decide (periodosPrevios < maxPeriodosDirectorArt7)

def periodoDirectorDentroLimiteArt7 (aniosEjercidos : Anios) : Bool :=
  decide (aniosEjercidos.valor ≤ duracionPeriodoDirectorArt7.valor)

def directorGeneralTieneCoactivaArt8 (esDirectorODelegado : Bool) : Bool :=
  esDirectorODelegado

def juntaCalificadoraPrimeraInstanciaArt9 (numMiembros : Nat) : Bool :=
  decide (numMiembros == 5)

def medicosDesignadosJuntaArt10 : Nat := 2

def juntaMedicosValidaArt10 (directorSaludPresente : Bool) (medicosDesignados : Nat) : Bool :=
  directorSaludPresente && decide (medicosDesignados == medicosDesignadosJuntaArt10)

def regidoPorReglamentoOrganicoArt11 (constaEnReglamentoOrganico : Bool) : Bool :=
  constaEnReglamentoOrganico

-- Título III y IV: Patrimonio, Rentas, Cobertura, Asegurados y Afiliación (Arts. 12 - 23)
def integraPatrimonioISSPOLArt12 (esFondoCajaOReservaODonacion : Bool) : Bool :=
  esFondoCajaOReservaODonacion

def integraRentasISSPOLArt13 (esAporteORentabilidad : Bool) : Bool :=
  esAporteORentabilidad

def coberturaGeneralColectivoArt14 (esMiembroColectivoPolicial : Bool) : Bool :=
  esMiembroColectivoPolicial

def prestaServicioCesantiaArt15 (administradoPorISSPOL : Bool) : Bool :=
  administradoPorISSPOL

def seguroVigenteISSPOLArt16 (s : SeguroISSPOLArt16) : Bool :=
  match s with
  | .prestacionDerogada => false
  | _ => true

def esEmbargablePrestacionArt18
    (retencionJudicialAlimentos deudaConPoliciaOISSPOL : Bool) : Bool :=
  retencionJudicialAlimentos || deudaConPoliciaOISSPOL

def permiteDeduccionVidaOFuneralesArt18 : Bool :=
  false

def exentaImpuestosPrestacionArt18 (esPrestacionISSPOL : Bool) : Bool :=
  esPrestacionISSPOL

def tieneDerechoPrestacionesArt19
    (activo pasivoPensionista derechohabienteODependiente : Bool) : Bool :=
  activo || pasivoPensionista || derechohabienteODependiente

def coberturaAspiranteSiniestradoArt20 (enActosDeServicio : Bool) : Bool :=
  enActosDeServicio

def esTitularSegunDefinicionArt21 (cat : CategoriaAseguradoArt21) : Bool :=
  match cat with
  | .asegurado => true
  | .afiliado => true
  | .pensionista => true
  | .pensionistaInvalidez => true
  | .pensionistaIncapacidad => true
  | .derechohabiente => true
  | .dependiente => true

def afiliacionObligatoriaDesdeAltaArt22 (dadoDeAltaOficialOTropa : Bool) : Bool :=
  dadoDeAltaOficialOTropa

def terminaAfiliacionArt23
    (muerte separacionSinRequisitos sentenciaAltaTraicion : Bool) : Bool :=
  muerte || separacionSinRequisitos || sentenciaAltaTraicion

-- Título V Cap. I - III: Retiro, Invalidez y Muerte (Arts. 24 - 41)
def aniosMinRetiroVoluntarioArt24 : Anios := ⟨25⟩
def aniosMinRetiroForzosoArt24 : Anios := ⟨20⟩

def tieneDerechoSeguroRetiroArt24
    (dadoDeBaja : Bool) (aniosServicio : Anios) (causal : CausalBajaForzosaArt24) : Bool :=
  if !dadoDeBaja then false
  else match causal with
  | .voluntaria => decide (aniosServicio.valor ≥ aniosMinRetiroVoluntarioArt24.valor)
  | .otraCausalDisciplinaria => decide (aniosServicio.valor ≥ aniosMinRetiroVoluntarioArt24.valor)
  | _ => decide (aniosServicio.valor ≥ aniosMinRetiroForzosoArt24.valor)

def tasaBaseRetiroBpsArt25 : PuntosBase := ⟨7000⟩
def tasaAnualAdicionalRetiroBpsArt25 : Nat := 300
def tasaMensualAdicionalRetiroBpsArt25 : Nat := 25
def tasaMaximaRetiroBpsArt25 : Nat := 10000
def aniosTopeRetiroArt25 : Nat := 30

def calcularTasaRetiroBpsArt25 (aniosServicio mesesAdicionales : Nat) : PuntosBase :=
  if aniosServicio < aniosMinRetiroForzosoArt24.valor then ⟨0⟩
  else if aniosServicio ≥ aniosTopeRetiroArt25 then ⟨tasaMaximaRetiroBpsArt25⟩
  else
    let aniosExtra := aniosServicio - aniosMinRetiroForzosoArt24.valor
    let bruto := tasaBaseRetiroBpsArt25.valor +
      aniosExtra * tasaAnualAdicionalRetiroBpsArt25 +
      mesesAdicionales * tasaMensualAdicionalRetiroBpsArt25
    ⟨min tasaMaximaRetiroBpsArt25 bruto⟩

def calcularPensionRetiroArt25
    (sueldoImponible : CentavosUSD) (aniosServicio mesesAdicionales : Nat) : CentavosUSD :=
  ⟨aplicarPuntosBase sueldoImponible.valor (calcularTasaRetiroBpsArt25 aniosServicio mesesAdicionales)⟩

def procedeMejoraServiciosCivilesArt26
    (alcanzoRetiro acreditoCivilesIESS transfirioReservaMatematica : Bool) : Bool :=
  alcanzoRetiro && acreditoCivilesIESS && transfirioReservaMatematica

def usaTasaActuarialVigenteIESSArt27 (aplicaTasaIESS : Bool) : Bool :=
  aplicaTasaIESS

def aniosMinInvalidezArt28 : Anios := ⟨5⟩

def tieneDerechoSeguroInvalidezArt28
    (enActivo incapacidadNoProfesionalFueraServicio : Bool)
    (aniosServicio : Anios) (rehabilitadoOFallecido : Bool) : Bool :=
  enActivo && incapacidadNoProfesionalFueraServicio &&
  !rehabilitadoOFallecido &&
  decide (aniosServicio.valor ≥ aniosMinInvalidezArt28.valor)

def tasaBaseInvalidezPorMilArt29 : Nat := 40000
def tasaAnualAdicionalInvalidezPorMilArt29 : Nat := 2000
def tasaMensualAdicionalInvalidezPorMilArt29 : Nat := 167

def calcularPensionInvalidezArt29
    (sueldoImponible : CentavosUSD) (aniosServicio mesesAdicionales : Nat) : CentavosUSD :=
  if aniosServicio < aniosMinInvalidezArt28.valor then ⟨0⟩
  else if aniosServicio ≥ aniosMinRetiroForzosoArt24.valor then
    calcularPensionRetiroArt25 sueldoImponible aniosServicio mesesAdicionales
  else
    let extraAnios := aniosServicio - aniosMinInvalidezArt28.valor
    let factor := tasaBaseInvalidezPorMilArt29 +
      extraAnios * tasaAnualAdicionalInvalidezPorMilArt29 +
      mesesAdicionales * tasaMensualAdicionalInvalidezPorMilArt29
    ⟨(sueldoImponible.valor * factor) / 100000⟩

def invalidezCon20AniosPasaARetiroArt30 (aniosServicio : Anios) : Bool :=
  decide (aniosServicio.valor ≥ aniosMinRetiroForzosoArt24.valor)

def excluidoSeguroInvalidezArt31
    (provocadaPorSiOInterpuesta consecuenciaDelitoCondenado : Bool) : Bool :=
  provocadaPorSiOInterpuesta || consecuenciaDelitoCondenado

def causaSeguroMuerteArt32
    (activoFalleceFueraServicio pasivoConRetiroOInvalidez : Bool) : Bool :=
  activoFalleceFueraServicio || pasivoConRetiroOInvalidez

def edadMayoriaOrfandadArt33 : Anios := ⟨18⟩
def bpsViudedadArt33 : PuntosBase := ⟨6000⟩
def bpsOrfandadGrupoArt33 : PuntosBase := ⟨4000⟩

def calificaBeneficiarioMontepioArt33
    (tipo : TipoBeneficiarioMontepioArt33) (edadHijo : Anios)
    (incapacidadPermanenteTotalOAbsoluta existenPreferentes carenteMediosYDiscapacidad : Bool) : Bool :=
  match tipo with
  | .conyugeOUnionHecho => true
  | .hijoMenor => decide (edadHijo.valor < edadMayoriaOrfandadArt33.valor)
  | .hijoMayorIncapazPermanente =>
      decide (edadHijo.valor ≥ edadMayoriaOrfandadArt33.valor) && incapacidadPermanenteTotalOAbsoluta
  | .madre => !existenPreferentes
  | .padreSinMediosYDiscapacidad => !existenPreferentes && carenteMediosYDiscapacidad
  | .otroFamiliar => false

def distribucionMontepioViudedadYOrfandadBpsArt33
    (numHijosConDerecho : Nat) : PuntosBase × PuntosBase :=
  if numHijosConDerecho == 0 then (bpsViudedadArt33, ⟨0⟩)
  else (bpsViudedadArt33, ⟨bpsOrfandadGrupoArt33.valor / numHijosConDerecho⟩)

def pierdePensionMontepioArt34
    (fallecioBeneficiario contrajoMatrimonioOUnionHecho : Bool) : Bool :=
  fallecioBeneficiario || contrajoMatrimonioOUnionHecho

def cumpleMinimoAniosMontepioNoProfesionalArt38 (aniosServicio : Anios) : Bool :=
  decide (aniosServicio.valor ≥ aniosMinInvalidezArt28.valor)

def baseCalculoMontepioEntre5y20AniosArt39
    (sueldoImponible : CentavosUSD) (aniosServicio mesesAdicionales : Nat) : CentavosUSD :=
  if aniosServicio ≥ aniosMinInvalidezArt28.valor && aniosServicio < aniosMinRetiroForzosoArt24.valor then
    calcularPensionInvalidezArt29 sueldoImponible aniosServicio mesesAdicionales
  else ⟨0⟩

def techoMontepioGrupoFamiliarArt40
    (pensionCausante montepioCalculado : CentavosUSD) : CentavosUSD :=
  ⟨min pensionCausante.valor montepioCalculado.valor⟩

def bpsUnicoSupervivienteExtincionArt41 : PuntosBase := ⟨5000⟩
def bpsUnicoDerechohabienteInicialArt41 : PuntosBase := ⟨7500⟩

def calcularTasaMontepioUnicoArt41 (unicoDesdeFallecimiento : Bool) : PuntosBase :=
  if unicoDesdeFallecimiento then bpsUnicoDerechohabienteInicialArt41
  else bpsUnicoSupervivienteExtincionArt41

-- Título V Cap. IV - IX: Cesantía, Enfermedad/Maternidad, Accidentes, Vida y Fondos de Reserva
def aniosMinCesantiaArt43 : Anios := ⟨2⟩

def tieneDerechoCesantiaArt43 (dadoDeBaja : Bool) (aniosServicio : Anios) : Bool :=
  dadoDeBaja && decide (aniosServicio.valor ≥ aniosMinCesantiaArt43.valor)

def esRegimenCuentasIndividualesCesantiaArt43Innum1 (capitalizacionTotalCuentaIndividual : Bool) : Bool :=
  capitalizacionTotalCuentaIndividual

def aniosInicioBeneficioRetiroArt43Innum2 : Nat := 5
def sbuPorAnioBeneficioRetiroArt43Innum2 : Nat := 5
def topeMaximoBeneficioRetiroSBUArt43Innum2 : Nat := 150

def calcularBeneficioEconomicoRetiroSBUArt43Innum2
    (cumpleArt24 : Bool) (aniosServicio : Nat) : SBU :=
  if !cumpleArt24 || aniosServicio < aniosInicioBeneficioRetiroArt43Innum2 then ⟨0⟩
  else
    let aniosComputables := aniosServicio - (aniosInicioBeneficioRetiroArt43Innum2 - 1)
    ⟨min topeMaximoBeneficioRetiroSBUArt43Innum2 (aniosComputables * sbuPorAnioBeneficioRetiroArt43Innum2)⟩

def coberturaEnfermedadMaternidadArt44 (esAseguradoOAspiranteODependiente : Bool) : Bool :=
  esAseguradoOAspiranteODependiente

def derechoAtencionMaternidadArt45 (esAseguradaConyugeOUnionReconocida : Bool) : Bool :=
  esAseguradaConyugeOUnionReconocida

def procedeAtencionSaludInclusoMoraPatronalArt46
    (cumpleCondicionesLey _moraPatronal : Bool) : Bool :=
  cumpleCondicionesLey

def tasaDiscapacitacionBpsArt49 : PuntosBase := ⟨10000⟩

def calcularPensionDiscapacitacionArt49
    (incapacidadPermanenteCalificada : Bool) (sueldoTotalBaja : CentavosUSD) : CentavosUSD :=
  if incapacidadPermanenteCalificada then
    ⟨aplicarPuntosBase sueldoTotalBaja.valor tasaDiscapacitacionBpsArt49⟩
  else ⟨0⟩

def compatibleConTrabajoArt50Innum1 (t : TipoIncapacidadPermanenteArt50Innum1) : Bool :=
  match t with
  | .parcial => true
  | .total => true
  | .absoluta => false

def excluidoSeguroAccidentesArt51
    (provocadaPorSiOInterpuesta consecuenciaDelitoCondenado : Bool) : Bool :=
  provocadaPorSiOInterpuesta || consecuenciaDelitoCondenado

def causaSeguroVidaArt52 (muerteEnActivo aspiranteEnActosServicio : Bool) : Bool :=
  muerteEnActivo || aspiranteEnActosServicio

def indemnizacionVidaPoliciaUSDArt54 : DolaresUSD := ⟨50000⟩
def indemnizacionVidaAspiranteUSDArt54 : DolaresUSD := ⟨10000⟩

def calcularIndemnizacionVidaBaseArt54 (esAspirante : Bool) : DolaresUSD :=
  if esAspirante then indemnizacionVidaAspiranteUSDArt54
  else indemnizacionVidaPoliciaUSDArt54

def designacionPlicaValidaArt55 (constaEnPlicaPolicial revocadaPorPosterior : Bool) : Bool :=
  constaEnPlicaPolicial && !revocadaPorPosterior

def destinoIndemnizacionSinPlicaArt56 (hayHerederosLegitimarios : Bool) : Bool :=
  hayHerederosLegitimarios

def anioInicioFondoReservaArt61 : Anios := ⟨2⟩

def procedeDepositoFondoReservaISSPOLArt61
    (aniosServicio : Anios) (solicitoNoRecibirMensualDirecto : Bool) : Bool :=
  solicitoNoRecibirMensualDirecto && decide (aniosServicio.valor ≥ anioInicioFondoReservaArt61.valor)

-- Título VI: Servicio de Crédito (Arts. 65 - 72)
def aniosMinAportacionCreditoArt65 : Anios := ⟨3⟩

def puedeAccederCreditoISSPOLArt65
    (aniosAportaciones : Anios) (esPensionista : Bool) : Bool :=
  esPensionista || decide (aniosAportaciones.valor ≥ aniosMinAportacionCreditoArt65.valor)

def topeSueldosQuirografarioOrdArt66 : Nat := 4
def plazoMaxMesesQuirografarioOrdArt66 : Meses := ⟨24⟩
def margenMinTasaBpsCreditoArt66 : Nat := 200

def evalQuirografarioOrdinarioArt66
    (montoSolicitado sueldoMedioImponible : CentavosUSD) (plazoMeses : Meses)
    (tasaInteresBps tasaActuarialBps : Nat) : Bool :=
  decide (montoSolicitado.valor ≤ topeSueldosQuirografarioOrdArt66 * sueldoMedioImponible.valor) &&
  decide (plazoMeses.valor ≤ plazoMaxMesesQuirografarioOrdArt66.valor) &&
  decide (tasaInteresBps ≥ tasaActuarialBps + margenMinTasaBpsCreditoArt66)

def topeSueldosQuirografarioEmergArt67 : Nat := 6
def plazoMaxMesesQuirografarioEmergArt67 : Meses := ⟨36⟩

def evalQuirografarioEmergenteArt67
    (montoSolicitado sueldoPromedioImponible : CentavosUSD) (plazoMeses : Meses)
    (tasaInteresBps tasaActuarialBps : Nat) : Bool :=
  decide (montoSolicitado.valor ≤ topeSueldosQuirografarioEmergArt67 * sueldoPromedioImponible.valor) &&
  decide (plazoMeses.valor ≤ plazoMaxMesesQuirografarioEmergArt67.valor) &&
  decide (tasaInteresBps ≥ tasaActuarialBps + margenMinTasaBpsCreditoArt66)

def aplicaSeguroSaldosQuirografarioArt68 (esQuirografarioOrdOEmergente : Bool) : Bool :=
  esQuirografarioOrdOEmergente

def plazoMaxAniosHipotecarioArt69 : Anios := ⟨20⟩
def topeAvaluoHipotecarioBpsArt69 : PuntosBase := ⟨8500⟩

def evalPrestamoHipotecarioArt69
    (sinVivienda primeraVez primeraHipoteca : Bool) (plazoAnios : Anios)
    (montoSolicitado avaluoISSPOL : CentavosUSD) (tasaInteresBps tasaActuarialBps : Nat) : Bool :=
  sinVivienda && primeraVez && primeraHipoteca &&
  decide (plazoAnios.valor ≤ plazoMaxAniosHipotecarioArt69.valor) &&
  decide (montoSolicitado.valor ≤ aplicarPuntosBase avaluoISSPOL.valor topeAvaluoHipotecarioBpsArt69) &&
  decide (tasaInteresBps ≥ tasaActuarialBps + margenMinTasaBpsCreditoArt66)

def competenciaFijarTopeHipotecarioArt70 (resueltoPorConsejoDirectivo : Bool) : Bool :=
  resueltoPorConsejoDirectivo

def bienHipotecarioEsInembargableArt71
    (adquiridoOConstruidoConHipotecarioISSPOL cubreDesgravamen : Bool) : Bool :=
  adquiridoOConstruidoConHipotecarioISSPOL && cubreDesgravamen

def procedeHipotecarioEspecialDesastreArt72
    (viviendaDestruidaPorDesastre siniestroProvocado : Bool) : Bool :=
  viviendaDestruidaPorDesastre && !siniestroProvocado

-- Título IX y X: Pensiones del Estado, Financiamiento, Régimen Financiero e Inversiones (Arts. 84 - 100)
def esPensionistaEstadoArt84
    (contributivaAntes19590309 exCombatiente1941 carabinero : Bool) : Bool :=
  contributivaAntes19590309 || exCombatiente1941 || carabinero

def pagoPensionesEstadoPorISSPOLArt85 (transferidoPorFinanzasABCE : Bool) : Bool :=
  transferidoPorFinanzasABCE

def financiamientoTripartitoValidoArt86
    (aporteEstado aportePatrono aporteAsegurado : Bool) : Bool :=
  aporteEstado && aportePatrono && aporteAsegurado

def bpsAporteIndividualRamoArt87 (r : RamoAporteArt87_89) : PuntosBase :=
  match r with
  | .retiroInvalidezMuerte => ⟨1250⟩
  | .mortuoria => ⟨25⟩
  | .enfermedadMaternidad => ⟨250⟩
  | .vida => ⟨50⟩
  | .accidentesProfesionales => ⟨25⟩
  | .reservaContingente => ⟨50⟩
  | .servicioVivienda => ⟨100⟩

def totalAporteIndividualBpsArt87 : PuntosBase :=
  ⟨ (bpsAporteIndividualRamoArt87 .retiroInvalidezMuerte).valor +
    (bpsAporteIndividualRamoArt87 .mortuoria).valor +
    (bpsAporteIndividualRamoArt87 .enfermedadMaternidad).valor +
    (bpsAporteIndividualRamoArt87 .vida).valor +
    (bpsAporteIndividualRamoArt87 .accidentesProfesionales).valor +
    (bpsAporteIndividualRamoArt87 .reservaContingente).valor +
    (bpsAporteIndividualRamoArt87 .servicioVivienda).valor ⟩

def bpsPensionistaMortuoriaArt88 : PuntosBase := ⟨25⟩
def bpsPensionistaEnfermedadArt88 : PuntosBase := ⟨250⟩

def totalAportePensionistaBpsArt88 : PuntosBase :=
  ⟨bpsPensionistaMortuoriaArt88.valor + bpsPensionistaEnfermedadArt88.valor⟩

def bpsAportePatronalRamoArt89 (r : RamoAporteArt87_89) : PuntosBase :=
  match r with
  | .retiroInvalidezMuerte => ⟨1050⟩
  | .mortuoria => ⟨25⟩
  | .enfermedadMaternidad => ⟨300⟩
  | .vida => ⟨75⟩
  | .accidentesProfesionales => ⟨25⟩
  | .reservaContingente => ⟨50⟩
  | .servicioVivienda => ⟨200⟩

def totalAportePatronalBpsArt89 : PuntosBase :=
  ⟨ (bpsAportePatronalRamoArt89 .retiroInvalidezMuerte).valor +
    (bpsAportePatronalRamoArt89 .mortuoria).valor +
    (bpsAportePatronalRamoArt89 .enfermedadMaternidad).valor +
    (bpsAportePatronalRamoArt89 .vida).valor +
    (bpsAportePatronalRamoArt89 .accidentesProfesionales).valor +
    (bpsAportePatronalRamoArt89 .reservaContingente).valor +
    (bpsAportePatronalRamoArt89 .servicioVivienda).valor ⟩

def bpsAporteAspiranteArt90 : PuntosBase := ⟨200⟩

def calcularAporteAspiranteArt90 (sueldoImponiblePolicia : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase sueldoImponiblePolicia.valor bpsAporteAspiranteArt90⟩

def bpsAporteEstatalPensionesArt91 : PuntosBase := ⟨6000⟩

def esFinanciamientoCompletoRIMArt91
    (bpsIndividual bpsPatronal bpsEstatal : PuntosBase) : Bool :=
  decide (bpsIndividual == bpsAporteIndividualRamoArt87 .retiroInvalidezMuerte) &&
  decide (bpsPatronal == bpsAportePatronalRamoArt89 .retiroInvalidezMuerte) &&
  decide (bpsEstatal == bpsAporteEstatalPensionesArt91)

def techoGastoAdminBpsArt92 : PuntosBase := ⟨100⟩

def gastoAdminDentroLimiteArt92 (gastoAdmin masaSalarialActivos : CentavosUSD) : Bool :=
  decide (gastoAdmin.valor ≤ aplicarPuntosBase masaSalarialActivos.valor techoGastoAdminBpsArt92)

def fuenteServiciosNoContributivosValidaArt93
    (rentabilidadSobrePromedio noReclamadasORevertidasOPrescritas : Bool) : Bool :=
  rentabilidadSobrePromedio || noReclamadasORevertidasOPrescritas

def cumpleTasaCapitalizacionColectivaArt94 (tasaInteresBps tasaActuarialBps : Nat) : Bool :=
  decide (tasaInteresBps ≥ tasaActuarialBps)

def regimenEnfermedadRepartoSimpleArt95 (tieneReservaSeguridad : Bool) : Bool :=
  tieneReservaSeguridad

def contabilidadSeparadaFondosArt96 (registradoPorSeparado : Bool) : Bool :=
  registradoPorSeparado

def presupuestoContieneOperacionEInversionArt97
    (incluyeOperacion incluyeInversion : Bool) : Bool :=
  incluyeOperacion && incluyeInversion

def rendimientoInversionValidoArt98 (rendimientoPromedioBps tasaActuarialBps : Nat) : Bool :=
  decide (rendimientoPromedioBps ≥ tasaActuarialBps)

def planInversionesCompletoArt99
    (anual registraProgramadas utilidadesPrevistas recuperacion : Bool) : Bool :=
  anual && registraProgramadas && utilidadesPrevistas && recuperacion

def inversionFortaleceCapitalizacionArt100 (seguridadRendimientoLiquidez : Bool) : Bool :=
  seguridadRendimientoLiquidez

-- Título XII y XIII: Pruebas, Procedimientos, Prescripción y Coactiva (Arts. 101 - 118)
def pruebaParentescoCodigoCivilArt101 (acreditadoSegunCodigoCivil : Bool) : Bool :=
  acreditadoSegunCodigoCivil

def pruebaIncapacidadValidaArt102
    (esIncapacidadLegal dictamenJuntaMedicos sentenciaInterdiccion : Bool) : Bool :=
  if esIncapacidadLegal then sentenciaInterdiccion else dictamenJuntaMedicos

def pruebaDependenciaEconomicaArt103 (probadaSegunProcedimientoCivil : Bool) : Bool :=
  probadaSegunProcedimientoCivil

def acreditaUnionLibreArt104
    (designacionExpresaISSPOLOPolicia anuladaPorPosterior pruebaLegalOrdinaria : Bool) : Bool :=
  (designacionExpresaISSPOLOPolicia && !anuladaPorPosterior) || pruebaLegalOrdinaria

def pruebaTiempoServicioYAportesArt105
    (certificacionPersonal cuentaIndividualISSPOL : Bool) : Bool :=
  certificacionPersonal && cuentaIndividualISSPOL

def parteAccidenteOMuerteValidoArt106
    (parteComandanteGral autenticadoInspectorGral : Bool) : Bool :=
  parteComandanteGral && autenticadoInspectorGral

def diasMaxParteSiniestroArt107 : Dias := ⟨15⟩

def calificableSiniestroProfesionalEnPlazoArt107 (diasHabilesDesdeSiniestro : Dias) : Bool :=
  decide (diasHabilesDesdeSiniestro.valor ≤ diasMaxParteSiniestroArt107.valor)

def pruebaEnfermedadProfesionalArt108
    (fichaMedica parteComandanteGral dictamenJuntaMedicos : Bool) : Bool :=
  fichaMedica && parteComandanteGral && dictamenJuntaMedicos

def goceMejoraTrasTransferenciaIESSArt109 (iessTransfirioRecursosAISSPOL : Bool) : Bool :=
  iessTransfirioRecursosAISSPOL

def reporteOrdenGeneralValidoArt110
    (medianteOrdenGeneral autenticadaDirectorPersonal : Bool) : Bool :=
  medianteOrdenGeneral && autenticadaDirectorPersonal

def horasMaxEnvioExpedienteBajaArt111 : Horas := ⟨72⟩

def envioExpedienteBajaEnPlazoArt111
    (horasDesdeBaja : Horas) (autenticadoDirectorPersonal : Bool) : Bool :=
  autenticadoDirectorPersonal && decide (horasDesdeBaja.valor ≤ horasMaxEnvioExpedienteBajaArt111.valor)

def concesionDeOficioSinSolicitudArt112 (documentosHabilitantesCompletos : Bool) : Bool :=
  documentosHabilitantesCompletos

def diasMaxAcuerdoReaperturaArt113 : Dias := ⟨8⟩

def acuerdoReaperturaEnPlazoArt113 (diasLaborablesDesdePresentacion : Dias) : Bool :=
  decide (diasLaborablesDesdePresentacion.valor ≤ diasMaxAcuerdoReaperturaArt113.valor)

def sancionIntervencionIlegalArt115 (intervencionAjenaAAtribuciones : Bool) : Bool :=
  intervencionAjenaAAtribuciones

def aniosPrescripcionPrestacionesArt116 : Anios := ⟨3⟩

def prestacionPrescritaArt116 (esRetiroOMontepio : Bool) (aniosTranscurridos : Anios) : Bool :=
  if esRetiroOMontepio then false
  else decide (aniosTranscurridos.valor ≥ aniosPrescripcionPrestacionesArt116.valor)

def aniosPrescripcionCreditosArt117 : Anios := ⟨3⟩

def creditoISSPOLPrescritoArt117 (aniosDesdeExigibilidad : Anios) : Bool :=
  decide (aniosDesdeExigibilidad.valor ≥ aniosPrescripcionCreditosArt117.valor)

def coactivaDelegadaValidaArt117_1 (delegadoPorDirectorGeneral : Bool) : Bool :=
  delegadoPorDirectorGeneral

def obligacionHaciaISSPOLImprescriptibleArt118 (_aniosTranscurridos : Anios) : Bool :=
  false

-- Título XIV Cap. I: Disposiciones Generales (Arts. 119 - 128.2 innum. 4)
def procedeTransferenciaISSPOLaIESSArt119
    (separadoSinDerechoRetiro liquidacionEfectuada : Bool) : Bool :=
  separadoSinDerechoRetiro && liquidacionEfectuada

def ingresoISSPOLInafectoGravamenArt120 (esIngresoISSPOL : Bool) : Bool :=
  esIngresoISSPOL

def estadoCubreMovilizadosEmergenciaArt121 (enMovilizacionOEmergenciaOCatastrofe : Bool) : Bool :=
  enMovilizacionOEmergenciaOCatastrofe

def revalorizarPensionProporcionalArt122
    (pensionActual : CentavosUSD) (incrementoSueldosActivosBps : PuntosBase) : CentavosUSD :=
  ⟨pensionActual.valor + aplicarPuntosBase pensionActual.valor incrementoSueldosActivosBps⟩

def derechoDecimoterceraYDecimocuartaArt123 (esPensionistaISSPOL : Bool) : Bool :=
  esPensionistaISSPOL

def computoTiempoServicioActivoArt124
    (fechaPromocion fechaBajaOrdenGeneral : FechaCalendario) : Bool :=
  fechaLe fechaPromocion fechaBajaOrdenGeneral

def aplicaParametrosIESSReservaArt126 (aplicaParametrosIESS : Bool) : Bool :=
  aplicaParametrosIESS

def excluyeMejoraServiciosPosterioresArt127 (servicioCivilPosteriorAPension : Bool) : Bool :=
  !servicioCivilPosteriorAPension

def pagoIndemnizacionesEstadoConPGEArt128 (recursosTransferidosDelPGE : Bool) : Bool :=
  recursosTransferidosDelPGE

def bpsDescuentoAporteEstadoArt128Innum1 : PuntosBase := ⟨4000⟩

def calcularDescuentoAporteEstatalArt128Innum1
    (enRelacionDependencia : Bool)
    (pensionMensual aporteEstatalEnPension nuevaRemuneracion canastaBasica : CentavosUSD)
    (laboraSNAIoPenitenciario enfermedadCatastroficaCertificada : Bool) : CentavosUSD :=
  if !enRelacionDependencia || laboraSNAIoPenitenciario || enfermedadCatastroficaCertificada then
    ⟨0⟩
  else if pensionMensual.valor ≤ canastaBasica.valor then
    ⟨0⟩
  else if 2 * pensionMensual.valor ≤ 3 * canastaBasica.valor &&
          nuevaRemuneracion.valor ≤ canastaBasica.valor then
    ⟨0⟩
  else
    let exceso := pensionMensual.valor - canastaBasica.valor
    let descBruto := aplicarPuntosBase aporteEstatalEnPension.valor bpsDescuentoAporteEstadoArt128Innum1
    ⟨min exceso descBruto⟩

def superaTopeRemuneracionPresidencialArt128Innum1
    (pensionISSPOL ingresoSectorPublico remuneracionPresidente : CentavosUSD) : Bool :=
  decide (pensionISSPOL.valor + ingresoSectorPublico.valor > remuneracionPresidente.valor)

def derechoAtencionMedicaRetiroArt128_2
    (esBeneficiarioPensionRetiro _nuevaSituacionLaboral : Bool) : Bool :=
  esBeneficiarioPensionRetiro

def aplicarPisoSBUISSPOLArt128_2_1 (pensionCalculada sbuVigente : CentavosUSD) : CentavosUSD :=
  ⟨max pensionCalculada.valor sbuVigente.valor⟩

def aplicarPisoSBUEstadoArt128_2_2 (pensionEstadoCalculada sbuVigente : CentavosUSD) : CentavosUSD :=
  ⟨max pensionEstadoCalculada.valor sbuVigente.valor⟩

def cuadroValorativoConsideraEspecificidadArt128_2_3 (emitidoAutoridadSanitariaConEspecificidad : Bool) : Bool :=
  emitidoAutoridadSanitariaConEspecificidad

def derechoBeneficioEconomicoNuevoSistemaArt128_2_4
    (ingresoDesdeOct2016 oAcogidoNuevoSistema : Bool) : Bool :=
  ingresoDesdeOct2016 || oAcogidoNuevoSistema

-- Título XIV Cap. II: Disposiciones Transitorias y Final (DT1 - DT26, DTR1 - DTR2, DFU)
def diasIntegracionComisionDT1 : Dias := ⟨30⟩
def diasLiquidacionComisionDT1 : Dias := ⟨90⟩
def repsPorEntidadDT1 : Nat := 3

def comisionTecnicaDT1Valida
    (diasConstitucion diasLiquidacion : Dias) (repsISSPOL repsIESS : Nat) : Bool :=
  decide (diasConstitucion.valor ≤ diasIntegracionComisionDT1.valor) &&
  decide (diasLiquidacion.valor ≤ diasLiquidacionComisionDT1.valor) &&
  decide (repsISSPOL == repsPorEntidadDT1 && repsIESS == repsPorEntidadDT1)

def incorporacionAutomaticaRegistrosDT2 (afiliadoPrevioCajaOPensionista : Bool) : Bool :=
  afiliadoPrevioCajaOPensionista

def diasReglamentosISSPOLDT3 : Dias := ⟨90⟩

def reglamentosEnPlazoDT3 (diasDesdePromulgacion : Dias) : Bool :=
  decide (diasDesdePromulgacion.valor ≤ diasReglamentosISSPOLDT3.valor)

def traspasoExpedientesJuntaCalificadoraDT4 (enApelacionOTramite : Bool) : Bool :=
  enApelacionOTramite

def diasTransicionCajaPolicialDT5 : Dias := ⟨90⟩

def atiendeCajaPolicialEnTransicionDT5 (diasDesdePromulgacion : Dias) : Bool :=
  decide (diasDesdePromulgacion.valor ≤ diasTransicionCajaPolicialDT5.valor)

def depositoAportesTransitorioCajaDT6 (diasDesdePromulgacion : Dias) : Bool :=
  decide (diasDesdePromulgacion.valor ≤ diasTransicionCajaPolicialDT5.valor)

def descuentosPrestamosIESSVigentesDT7 (prestamoPrevioIESS : Bool) : Bool :=
  prestamoPrevioIESS

def aporteInicialEstatalSucresDT8 : Nat := 20000000000

def aporteCapitalizacionInicialDT8 (esReservaInicialRIM : Bool) : Nat :=
  if esReservaInicialRIM then aporteInicialEstatalSucresDT8 else 0

def policiaFacilitaOficinasISSPOLDT9 (matrizOAgenciaProvincial : Bool) : Bool :=
  matrizOAgenciaProvincial

def prestamoCesantiaAISSPOLDT10 (destinoExclusivoRIM : Bool) : Bool :=
  destinoExclusivoRIM

def integracionPersonalCajaYCalificadoraDT11 (personalCajaOJunta : Bool) : Bool :=
  personalCajaOJunta

def aperturaCuentaBCEDT12 (promulgadaEnRO : Bool) : Bool :=
  promulgadaEnRO

def reglamentoGeneralEjecutivoDT13 (emitidoPorPresidente : Bool) : Bool :=
  emitidoPorPresidente

def retiroTransitorioActivo2016DT14
    (enActivoOct2016 dadoDeBaja : Bool) (aniosServicio : Anios) : Bool :=
  enActivoOct2016 && dadoDeBaja && decide (aniosServicio.valor ≥ aniosMinRetiroForzosoArt24.valor)

def aplicaRegimenRIMPrevioDT16 (enActivoOct2016 : Bool) : Bool :=
  enActivoOct2016

def aplicaRegimenMortuoriaPrevioDT17 (enActivoOct2016 : Bool) : Bool :=
  enActivoOct2016

def aplicaRegimenVidaPrevioDT18 (enActivoOct2016 pasivoConVidaPotestativo : Bool) : Bool :=
  enActivoOct2016 || pasivoConVidaPotestativo

def aplicaRegimenAccidentesPrevioDT19 (enActivoOct2016 : Bool) : Bool :=
  enActivoOct2016

def aplicaRegimenIndemnizacionProfPrevioDT20 (enActivoOct2016 : Bool) : Bool :=
  enActivoOct2016

def aplicaCesantiaLey79DT21 (enActivoOct2016 garantiaEstatalActiva : Bool) : Bool :=
  enActivoOct2016 || garantiaEstatalActiva

def bpsAporteIndividualPrevio2016DT22 : PuntosBase := ⟨2310⟩
def bpsAportePatronalPrevio2016DT22 : PuntosBase := ⟨2600⟩

def calcularAportesTransitoriosDT22 (sueldoHaber : CentavosUSD) : CentavosUSD × CentavosUSD :=
  ( ⟨aplicarPuntosBase sueldoHaber.valor bpsAporteIndividualPrevio2016DT22⟩
  , ⟨aplicarPuntosBase sueldoHaber.valor bpsAportePatronalPrevio2016DT22⟩
  )

def aplicaRegimenViviendaPrevioDT23 (enActivoOct2016 : Bool) : Bool :=
  enActivoOct2016

def mesesOpcionNuevoSistemaDT24 : Meses := ⟨12⟩

def puedeOptarNuevoSistemaDT24
    (enActivoOct2016 : Bool) (g : GradoTransicionDT24) (mesesDesdePublicacion : Meses) : Bool :=
  enActivoOct2016 &&
  (match g with
   | .otroGradoSuperior => false
   | _ => true) &&
  decide (mesesDesdePublicacion.valor ≤ mesesOpcionNuevoSistemaDT24.valor)

def pensionEnCursoNoReducibleDT25 (pensionPrevia nuevaPension : CentavosUSD) : CentavosUSD :=
  ⟨max pensionPrevia.valor nuevaPension.valor⟩

def estadoGarantizaRegimenAnteriorDT26 (perteneceRegimenAnterior : Bool) : Bool :=
  perteneceRegimenAnterior

def diasReglamentoCoactivaDTR1 : Dias := ⟨90⟩

def reglamentoCoactivaEnPlazoDTR1 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ diasReglamentoCoactivaDTR1.valor)

def diasBaseMinisteriosDTR2 : Dias := ⟨30⟩
def diasMaxConProrrogaMinisteriosDTR2 : Dias := ⟨60⟩

def atencionMinisteriosEnPlazoDTR2
    (diasTranscurridos : Dias) (infoInexactaOIncompleta : Bool) : Bool :=
  if infoInexactaOIncompleta then
    decide (diasTranscurridos.valor ≤ diasMaxConProrrogaMinisteriosDTR2.valor)
  else
    decide (diasTranscurridos.valor ≤ diasBaseMinisteriosDTR2.valor)

def fechaVigenciaISSPOLDFU : FechaCalendario := ⟨1995, 6, 1⟩

def leyVigenteYPrevalenteDFU
    (publicadaEnRO : Bool) (fechaConsulta : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaVigenciaISSPOLDFU fechaConsulta

-- ============================================================================
-- 5. Clasificación exhaustiva 167/167
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .regla_determinista
    , resumen := "Seguridad social policial como servicio público obligatorio y derecho irrenunciable bajo principios rectores."
    , funcionesAsociadas := ["servicioObligatorioIrrenunciableArt1"] }
  , { unidadId := "art-2", categoria := .regla_determinista
    , resumen := "Finalidades de previsión, ayuda y asistencia integral al policía, familia y mutualidad."
    , funcionesAsociadas := ["protegeBienestarColectivoPolicialArt2"] }
  , { unidadId := "art-3", categoria := .regla_determinista
    , resumen := "Naturaleza autónoma, sin ánimo de lucro, domicilio en Quito y calidad ejecutora del ISSPOL."
    , funcionesAsociadas := ["esOrganismoAutonomoEjecutorArt3"] }
  , { unidadId := "art-4", categoria := .regla_determinista
    , resumen := "Estructura orgánica de diez organismos del ISSPOL."
    , funcionesAsociadas := ["esOrganismoISSPOLArt4"] }
  , { unidadId := "art-5", categoria := .regla_determinista
    , resumen := "Integración del Consejo Directivo, voto dirimente presidencial y rol secretarial sin voto del Director General."
    , funcionesAsociadas := ["tieneVotoConsejoDirectivoArt5", "tieneVotoDirimenteConsejoArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista
    , resumen := "Atribuciones del Consejo Directivo, incluyendo fechas límite del 31 de julio y 31 de octubre."
    , funcionesAsociadas := ["limiteProgramacionPresupuestariaArt6", "limiteAprobacionPresupuestoArt6", "cumplePlazosPresupuestariosArt6"] }
  , { unidadId := "art-7", categoria := .regla_determinista
    , resumen := "Requisitos, terna, verificación previa, período de 4 años y reelección única del Director General."
    , funcionesAsociadas := ["aniosExpMinDirectorArt7", "duracionPeriodoDirectorArt7", "maxPeriodosDirectorArt7", "esElegibleDirectorGeneralArt7", "periodoDirectorDentroLimiteArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista
    , resumen := "Atribuciones del Director General, representación legal y jurisdicción coactiva."
    , funcionesAsociadas := ["directorGeneralTieneCoactivaArt8"] }
  , { unidadId := "art-9", categoria := .regla_determinista
    , resumen := "Conformación de cinco integrantes de la Junta Calificadora de Servicios Policiales como primera instancia."
    , funcionesAsociadas := ["juntaCalificadoraPrimeraInstanciaArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista
    , resumen := "Integración de la Junta de Médicos con Director Técnico de Salud y dos oficiales médicos."
    , funcionesAsociadas := ["medicosDesignadosJuntaArt10", "juntaMedicosValidaArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista
    , resumen := "Remisión de organización de direcciones y órganos técnicos al Reglamento Orgánico Funcional."
    , funcionesAsociadas := ["regidoPorReglamentoOrganicoArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista
    , resumen := "Componentes del patrimonio inicial y permanente del ISSPOL."
    , funcionesAsociadas := ["integraPatrimonioISSPOLArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista
    , resumen := "Fuentes de rentas vigentes del ISSPOL (aportes activos, derechohabientes, patronales, estatales y rentabilidad)."
    , funcionesAsociadas := ["integraRentasISSPOLArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista
    , resumen := "Alcance general de cobertura de seguros y servicios al colectivo policial."
    , funcionesAsociadas := ["coberturaGeneralColectivoArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista
    , resumen := "Prestación del servicio de cesantía a cargo del ISSPOL."
    , funcionesAsociadas := ["prestaServicioCesantiaArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista
    , resumen := "Catálogo modulado de seguros vigentes del ISSPOL (RIM-Mortuoria, Enfermedad/Maternidad, Vida/Accidentes, Cesantía)."
    , funcionesAsociadas := ["seguroVigenteISSPOLArt16"] }
  , { unidadId := "art-17", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-18", categoria := .regla_derrotable
    , resumen := "Irrenunciabilidad, inembargabilidad (salvo alimentos o deudas policiales/ISSPOL) y exención tributaria de prestaciones."
    , funcionesAsociadas := ["esEmbargablePrestacionArt18", "permiteDeduccionVidaOFuneralesArt18", "exentaImpuestosPrestacionArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista
    , resumen := "Titulares con derecho a prestaciones: activos, pasivos pensionistas, derechohabientes y dependientes."
    , funcionesAsociadas := ["tieneDerechoPrestacionesArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista
    , resumen := "Cobertura a aspirantes a oficial y policía siniestrados en actos del servicio."
    , funcionesAsociadas := ["coberturaAspiranteSiniestradoArt20"] }
  , { unidadId := "art-21", categoria := .definicion
    , resumen := "Definiciones legales de asegurado, afiliado, pensionistas, derechohabiente y dependiente."
    , funcionesAsociadas := ["esTitularSegunDefinicionArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista
    , resumen := "Afiliación obligatoria e irrenunciable al ISSPOL desde la fecha de alta."
    , funcionesAsociadas := ["afiliacionObligatoriaDesdeAltaArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista
    , resumen := "Causales taxativas de terminación de la afiliación al ISSPOL."
    , funcionesAsociadas := ["terminaAfiliacionArt23"] }
  , { unidadId := "art-24", categoria := .regla_derrotable
    , resumen := "Seguro de retiro: 25 años mínimo ordinario o 20 años mínimo en causales taxativas de baja forzosa."
    , funcionesAsociadas := ["aniosMinRetiroVoluntarioArt24", "aniosMinRetiroForzosoArt24", "tieneDerechoSeguroRetiroArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista
    , resumen := "Cálculo de pensión de retiro: 70 % con 20 años + 3 %/año + 0.25 %/mes hasta tope de 100 % a los 30 años."
    , funcionesAsociadas := ["tasaBaseRetiroBpsArt25", "tasaAnualAdicionalRetiroBpsArt25", "tasaMensualAdicionalRetiroBpsArt25", "tasaMaximaRetiroBpsArt25", "aniosTopeRetiroArt25", "calcularTasaRetiroBpsArt25", "calcularPensionRetiroArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista
    , resumen := "Mejora de pensión de retiro por tiempos civiles previos en el IESS mediante transferencia de reserva matemática."
    , funcionesAsociadas := ["procedeMejoraServiciosCivilesArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista
    , resumen := "Aplicación de la tasa técnica actuarial vigente en el IESS para reservas matemáticas."
    , funcionesAsociadas := ["usaTasaActuarialVigenteIESSArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista
    , resumen := "Seguro de invalidez fuera de servicio con mínimo de 5 años de servicio activo y efectivo."
    , funcionesAsociadas := ["aniosMinInvalidezArt28", "tieneDerechoSeguroInvalidezArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista
    , resumen := "Cálculo de pensión de invalidez (< 20 años): 40 % base + 2 % por año adicional + 0.167 % por mes completo."
    , funcionesAsociadas := ["tasaBaseInvalidezPorMilArt29", "tasaAnualAdicionalInvalidezPorMilArt29", "tasaMensualAdicionalInvalidezPorMilArt29", "calcularPensionInvalidezArt29"] }
  , { unidadId := "art-30", categoria := .regla_determinista
    , resumen := "Remisión al Seguro de Retiro para invalidez con 20 o más años de servicio."
    , funcionesAsociadas := ["invalidezCon20AniosPasaARetiroArt30"] }
  , { unidadId := "art-31", categoria := .regla_determinista
    , resumen := "Exclusión del Seguro de Invalidez por autolesión comprobada o delito con condena."
    , funcionesAsociadas := ["excluidoSeguroInvalidezArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista
    , resumen := "Hecho generador del Seguro de Muerte para derechohabientes."
    , funcionesAsociadas := ["causaSeguroMuerteArt32"] }
  , { unidadId := "art-33", categoria := .regla_derrotable
    , resumen := "Orden de derechohabientes de montepío y distribución 60 % viudedad / 40 % orfandad proporcional."
    , funcionesAsociadas := ["edadMayoriaOrfandadArt33", "bpsViudedadArt33", "bpsOrfandadGrupoArt33", "calificaBeneficiarioMontepioArt33", "distribucionMontepioViudedadYOrfandadBpsArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista
    , resumen := "Causales de pérdida de pensión de montepío por fallecimiento, matrimonio o unión de hecho."
    , funcionesAsociadas := ["pierdePensionMontepioArt34"] }
  , { unidadId := "art-35", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-36", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-37", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-38", categoria := .regla_determinista
    , resumen := "Exclusión de montepío por fallecimiento no profesional con menos de 5 años de servicio."
    , funcionesAsociadas := ["cumpleMinimoAniosMontepioNoProfesionalArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista
    , resumen := "Cálculo de montepío entre 5 y menos de 20 años sobre base de pensión de invalidez."
    , funcionesAsociadas := ["baseCalculoMontepioEntre5y20AniosArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista
    , resumen := "Base del 100 % de última pensión y techo del 100 % nominal para grupo familiar de montepío."
    , funcionesAsociadas := ["techoMontepioGrupoFamiliarArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista
    , resumen := "Reglas de acrecimiento al 50 % por extinción y tasa del 75 % para único derechohabiente inicial."
    , funcionesAsociadas := ["bpsUnicoSupervivienteExtincionArt41", "bpsUnicoDerechohabienteInicialArt41", "calcularTasaMontepioUnicoArt41"] }
  , { unidadId := "art-42", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-43", categoria := .regla_determinista
    , resumen := "Seguro de cesantía para bajas con al menos 2 años de servicio activo y efectivo."
    , funcionesAsociadas := ["aniosMinCesantiaArt43", "tieneDerechoCesantiaArt43"] }
  , { unidadId := "art-43-innum-1", categoria := .regla_determinista
    , resumen := "Administración del seguro de cesantía por capitalización total con cuentas individuales."
    , funcionesAsociadas := ["esRegimenCuentasIndividualesCesantiaArt43Innum1"] }
  , { unidadId := "art-43-innum-2", categoria := .regla_determinista
    , resumen := "Beneficio económico por retiro de 5 SBU (2015) por año desde el 5to año hasta tope de 150 SBU."
    , funcionesAsociadas := ["aniosInicioBeneficioRetiroArt43Innum2", "sbuPorAnioBeneficioRetiroArt43Innum2", "topeMaximoBeneficioRetiroSBUArt43Innum2", "calcularBeneficioEconomicoRetiroSBUArt43Innum2"] }
  , { unidadId := "art-44", categoria := .regla_determinista
    , resumen := "Prestación en especie del Seguro de Enfermedad y Maternidad."
    , funcionesAsociadas := ["coberturaEnfermedadMaternidadArt44"] }
  , { unidadId := "art-45", categoria := .regla_determinista
    , resumen := "Cobertura de maternidad, asistencia gineco-obstétrica y ayuda de lactancia."
    , funcionesAsociadas := ["derechoAtencionMaternidadArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista
    , resumen := "Obligación de otorgar prestaciones de salud incluso en casos de mora patronal."
    , funcionesAsociadas := ["procedeAtencionSaludInclusoMoraPatronalArt46"] }
  , { unidadId := "art-47", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-48", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-49", categoria := .regla_determinista
    , resumen := "Pensión vitalicia de discapacitación del 100 % del sueldo total vigente a la fecha de baja."
    , funcionesAsociadas := ["tasaDiscapacitacionBpsArt49", "calcularPensionDiscapacitacionArt49"] }
  , { unidadId := "art-50", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-50-innum-1", categoria := .definicion
    , resumen := "Definiciones de incapacidad permanente parcial, total y absoluta y compatibilidad laboral."
    , funcionesAsociadas := ["compatibleConTrabajoArt50Innum1"] }
  , { unidadId := "art-51", categoria := .regla_determinista
    , resumen := "Exclusión de accidente profesional por incapacidad autoprovocada o delito con condena."
    , funcionesAsociadas := ["excluidoSeguroAccidentesArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista
    , resumen := "Hecho generador del Seguro de Vida para personal activo y aspirantes en actos de servicio."
    , funcionesAsociadas := ["causaSeguroVidaArt52"] }
  , { unidadId := "art-53", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-54", categoria := .regla_determinista
    , resumen := "Indemnización base de US$ 50.000 para policías y US$ 10.000 para aspirantes indexada a inflación."
    , funcionesAsociadas := ["indemnizacionVidaPoliciaUSDArt54", "indemnizacionVidaAspiranteUSDArt54", "calcularIndemnizacionVidaBaseArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista
    , resumen := "Designación revocable de beneficiarios en PLICA policial e intransferibilidad hereditaria."
    , funcionesAsociadas := ["designacionPlicaValidaArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista
    , resumen := "Prelación hereditaria supletoria y reversión al ISSPOL a falta de herederos legitimarios."
    , funcionesAsociadas := ["destinoIndemnizacionSinPlicaArt56"] }
  , { unidadId := "art-57", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-58", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-59", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-60", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-61", categoria := .regla_derrotable
    , resumen := "Depósito mensual de fondos de reserva en ISSPOL desde el segundo año salvo opción de cobro directo."
    , funcionesAsociadas := ["anioInicioFondoReservaArt61", "procedeDepositoFondoReservaISSPOLArt61"] }
  , { unidadId := "art-62", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-63", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-64", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-65", categoria := .regla_mixta
    , resumen := "Acceso a préstamos tras 3 años de aportaciones y equiparación para pensionistas."
    , funcionesAsociadas := ["aniosMinAportacionCreditoArt65", "puedeAccederCreditoISSPOLArt65", "fronteraArt65DisponibilidadCapacidad"] }
  , { unidadId := "art-66", categoria := .regla_determinista
    , resumen := "Préstamo quirografario ordinario: hasta 4 sueldos medios, 24 meses y tasa ≥ actuarial + 2 %."
    , funcionesAsociadas := ["topeSueldosQuirografarioOrdArt66", "plazoMaxMesesQuirografarioOrdArt66", "margenMinTasaBpsCreditoArt66", "evalQuirografarioOrdinarioArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista
    , resumen := "Préstamo quirografario emergente: hasta 6 sueldos promedio, 36 meses y tasa ≥ actuarial + 2 %."
    , funcionesAsociadas := ["topeSueldosQuirografarioEmergArt67", "plazoMaxMesesQuirografarioEmergArt67", "evalQuirografarioEmergenteArt67"] }
  , { unidadId := "art-68", categoria := .regla_determinista
    , resumen := "Prima obligatoria del Seguro de Saldos en préstamos quirografarios ordinarios y emergentes."
    , funcionesAsociadas := ["aplicaSeguroSaldosQuirografarioArt68"] }
  , { unidadId := "art-69", categoria := .regla_determinista
    , resumen := "Préstamo hipotecario único sin vivienda: hasta 20 años, 85 % del avalúo y tasa ≥ actuarial + 2 %."
    , funcionesAsociadas := ["plazoMaxAniosHipotecarioArt69", "topeAvaluoHipotecarioBpsArt69", "evalPrestamoHipotecarioArt69"] }
  , { unidadId := "art-70", categoria := .regla_mixta
    , resumen := "Fijación anual por Consejo Directivo de cuantía máxima hipotecaria según vivienda social."
    , funcionesAsociadas := ["competenciaFijarTopeHipotecarioArt70", "fronteraArt70CostoViviendaSocial"] }
  , { unidadId := "art-71", categoria := .regla_determinista
    , resumen := "Seguro de desgravamen hipotecario, patrimonio familiar e inembargabilidad del inmueble financiado."
    , funcionesAsociadas := ["bienHipotecarioEsInembargableArt71"] }
  , { unidadId := "art-72", categoria := .regla_derrotable
    , resumen := "Préstamos hipotecarios especiales para reconstrucción por desastres naturales no provocados."
    , funcionesAsociadas := ["procedeHipotecarioEspecialDesastreArt72"] }
  , { unidadId := "art-73", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-74", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-75", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-76", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-77", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-78", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-79", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-80", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-81", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-82", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-83", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-84", categoria := .definicion
    , resumen := "Categorías de pensionistas del Estado (anteriores a 1959, ex-combatientes 1941 y carabineros)."
    , funcionesAsociadas := ["esPensionistaEstadoArt84"] }
  , { unidadId := "art-85", categoria := .regla_determinista
    , resumen := "Pago por el ISSPOL de pensiones del Estado cubiertas íntegramente por el Presupuesto General."
    , funcionesAsociadas := ["pagoPensionesEstadoPorISSPOLArt85"] }
  , { unidadId := "art-86", categoria := .regla_determinista
    , resumen := "Financiamiento tripartito equitativo (Estado, patrono y asegurado) y principios financieros."
    , funcionesAsociadas := ["financiamientoTripartitoValidoArt86"] }
  , { unidadId := "art-87", categoria := .regla_determinista
    , resumen := "Porcentajes de aporte individual obligatorio sobre sueldo imponible (total 17.5 %)."
    , funcionesAsociadas := ["bpsAporteIndividualRamoArt87", "totalAporteIndividualBpsArt87"] }
  , { unidadId := "art-88", categoria := .regla_determinista
    , resumen := "Aporte obligatorio de pensionistas para Mortuoria (0.25 %) y Enfermedad/Maternidad (2.5 %)."
    , funcionesAsociadas := ["bpsPensionistaMortuoriaArt88", "bpsPensionistaEnfermedadArt88", "totalAportePensionistaBpsArt88"] }
  , { unidadId := "art-89", categoria := .regla_determinista
    , resumen := "Porcentajes de aporte patronal estatal sobre sueldo imponible (total 17.25 %)."
    , funcionesAsociadas := ["bpsAportePatronalRamoArt89", "totalAportePatronalBpsArt89"] }
  , { unidadId := "art-90", categoria := .regla_determinista
    , resumen := "Aporte patronal mensual del 2 % del sueldo imponible policial por cada aspirante."
    , funcionesAsociadas := ["bpsAporteAspiranteArt90", "calcularAporteAspiranteArt90"] }
  , { unidadId := "art-91", categoria := .regla_determinista
    , resumen := "Estructura financiera de pensiones RIM: 12.5 % individual + 10.5 % patronal + 60 % estatal."
    , funcionesAsociadas := ["bpsAporteEstatalPensionesArt91", "esFinanciamientoCompletoRIMArt91"] }
  , { unidadId := "art-92", categoria := .regla_determinista
    , resumen := "Tope máximo del 1 % de la masa salarial de activos para gastos operativos y administrativos."
    , funcionesAsociadas := ["techoGastoAdminBpsArt92", "gastoAdminDentroLimiteArt92"] }
  , { unidadId := "art-93", categoria := .regla_determinista
    , resumen := "Financiamiento de servicios sociales no contributivos con excedente de rentabilidad y prescripciones."
    , funcionesAsociadas := ["fuenteServiciosNoContributivosValidaArt93"] }
  , { unidadId := "art-94", categoria := .regla_determinista
    , resumen := "Capitalización colectiva a prima media general con tasa de interés ≥ tasa técnica actuarial."
    , funcionesAsociadas := ["cumpleTasaCapitalizacionColectivaArt94"] }
  , { unidadId := "art-95", categoria := .regla_determinista
    , resumen := "Financiamiento por reparto simple y reserva de seguridad del Seguro de Enfermedad y Maternidad."
    , funcionesAsociadas := ["regimenEnfermedadRepartoSimpleArt95"] }
  , { unidadId := "art-96", categoria := .regla_determinista
    , resumen := "Autarquía, independencia y contabilidad separada por cada fondo capitalizado."
    , funcionesAsociadas := ["contabilidadSeparadaFondosArt96"] }
  , { unidadId := "art-97", categoria := .regla_determinista
    , resumen := "Estructura presupuestaria de operación e inversión basada en histórico y proyecciones."
    , funcionesAsociadas := ["presupuestoContieneOperacionEInversionArt97"] }
  , { unidadId := "art-98", categoria := .regla_determinista
    , resumen := "Piso de rendimiento promedio de inversiones no inferior a la tasa técnica o actuarial."
    , funcionesAsociadas := ["rendimientoInversionValidoArt98"] }
  , { unidadId := "art-99", categoria := .regla_determinista
    , resumen := "Contenido mínimo del Plan Anual de Inversiones del ISSPOL."
    , funcionesAsociadas := ["planInversionesCompletoArt99"] }
  , { unidadId := "art-100", categoria := .regla_mixta
    , resumen := "Criterios de inversión de fondos y reservas para máxima rentabilidad y capitalización."
    , funcionesAsociadas := ["inversionFortaleceCapitalizacionArt100", "fronteraArt100AltaRentabilidad"] }
  , { unidadId := "art-101", categoria := .regla_determinista
    , resumen := "Acreditación de estado civil y parentesco conforme al Código Civil."
    , funcionesAsociadas := ["pruebaParentescoCodigoCivilArt101"] }
  , { unidadId := "art-102", categoria := .regla_determinista
    , resumen := "Prueba de incapacidad física por Junta de Médicos y de incapacidad legal por sentencia de interdicción."
    , funcionesAsociadas := ["pruebaIncapacidadValidaArt102"] }
  , { unidadId := "art-103", categoria := .regla_determinista
    , resumen := "Acreditación de dependencia económica e indigencia por medios procesales civiles."
    , funcionesAsociadas := ["pruebaDependenciaEconomicaArt103"] }
  , { unidadId := "art-104", categoria := .regla_derrotable
    , resumen := "Acreditación de unión libre por designación expresa revocable o medios legales supletorios."
    , funcionesAsociadas := ["acreditaUnionLibreArt104"] }
  , { unidadId := "art-105", categoria := .regla_determinista
    , resumen := "Prueba de tiempo de servicio mediante certificación de Personal y de aportes por cuenta individual."
    , funcionesAsociadas := ["pruebaTiempoServicioYAportesArt105"] }
  , { unidadId := "art-106", categoria := .regla_determinista
    , resumen := "Prueba de accidente o muerte en actos de servicio mediante parte autenticado del Comandante General."
    , funcionesAsociadas := ["parteAccidenteOMuerteValidoArt106"] }
  , { unidadId := "art-107", categoria := .regla_determinista
    , resumen := "Caducidad de calificación de siniestro profesional si el parte no se remite dentro de 15 días hábiles."
    , funcionesAsociadas := ["diasMaxParteSiniestroArt107", "calificableSiniestroProfesionalEnPlazoArt107"] }
  , { unidadId := "art-108", categoria := .regla_determinista
    , resumen := "Triple prueba de enfermedad profesional: ficha médica, parte y dictamen de Junta de Médicos."
    , funcionesAsociadas := ["pruebaEnfermedadProfesionalArt108"] }
  , { unidadId := "art-109", categoria := .regla_determinista
    , resumen := "Efectivización de mejoras IESS y abonos FFAA a partir de la transferencia de recursos al ISSPOL."
    , funcionesAsociadas := ["goceMejoraTrasTransferenciaIESSArt109"] }
  , { unidadId := "art-110", categoria := .regla_determinista
    , resumen := "Comunicación de altas, bajas, ascensos y novedades familiares mediante Orden General autenticada."
    , funcionesAsociadas := ["reporteOrdenGeneralValidoArt110"] }
  , { unidadId := "art-111", categoria := .regla_determinista
    , resumen := "Plazo de 72 horas posteriores a la baja para remitir ficha y expediente autenticado al ISSPOL."
    , funcionesAsociadas := ["horasMaxEnvioExpedienteBajaArt111", "envioExpedienteBajaEnPlazoArt111"] }
  , { unidadId := "art-112", categoria := .regla_determinista
    , resumen := "Otorgamiento de oficio de prestaciones por la Junta Calificadora sin solicitud previa."
    , funcionesAsociadas := ["concesionDeOficioSinSolicitudArt112"] }
  , { unidadId := "art-113", categoria := .regla_determinista
    , resumen := "Reapertura de expediente para derechohabientes omitidos con resolución máxima en 8 días laborables."
    , funcionesAsociadas := ["diasMaxAcuerdoReaperturaArt113", "acuerdoReaperturaEnPlazoArt113"] }
  , { unidadId := "art-114", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-115", categoria := .regla_determinista
    , resumen := "Sanción penal policial por injerencia ilegal en gestión o trámites del ISSPOL."
    , funcionesAsociadas := ["sancionIntervencionIlegalArt115"] }
  , { unidadId := "art-116", categoria := .regla_derrotable
    , resumen := "Imprescriptibilidad de Retiro y Montepío; prescripción de 3 años para demás prestaciones y cobros exigibles."
    , funcionesAsociadas := ["aniosPrescripcionPrestacionesArt116", "prestacionPrescritaArt116"] }
  , { unidadId := "art-117", categoria := .regla_determinista
    , resumen := "Prescripción de 3 años para créditos en que el ISSPOL sea acreedor."
    , funcionesAsociadas := ["aniosPrescripcionCreditosArt117", "creditoISSPOLPrescritoArt117"] }
  , { unidadId := "art-117-1", categoria := .regla_determinista
    , resumen := "Ejercicio de jurisdicción y acción coactiva mediante delegado del Director General."
    , funcionesAsociadas := ["coactivaDelegadaValidaArt117_1"] }
  , { unidadId := "art-118", categoria := .regla_determinista
    , resumen := "Imprescriptibilidad de obligaciones de entidades públicas, privadas y personas a favor del ISSPOL."
    , funcionesAsociadas := ["obligacionHaciaISSPOLImprescriptibleArt118"] }
  , { unidadId := "art-119", categoria := .regla_determinista
    , resumen := "Habilitación de tiempos en el IESS y transferencia de aportes individuales al separarse sin retiro."
    , funcionesAsociadas := ["procedeTransferenciaISSPOLaIESSArt119"] }
  , { unidadId := "art-120", categoria := .regla_determinista
    , resumen := "Extensión de exoneraciones del IESS al ISSPOL e inmunidad tributaria de sus ingresos."
    , funcionesAsociadas := ["ingresoISSPOLInafectoGravamenArt120"] }
  , { unidadId := "art-121", categoria := .regla_determinista
    , resumen := "Cobertura estatal íntegra para personal movilizado en emergencia, catástrofe o conmoción."
    , funcionesAsociadas := ["estadoCubreMovilizadosEmergenciaArt121"] }
  , { unidadId := "art-122", categoria := .regla_determinista
    , resumen := "Revalorización proporcional de pensiones en curso de pago ante incrementos salariales en activo."
    , funcionesAsociadas := ["revalorizarPensionProporcionalArt122"] }
  , { unidadId := "art-123", categoria := .regla_determinista
    , resumen := "Derecho de pensionistas del ISSPOL a pensiones decimotercera y decimocuarta."
    , funcionesAsociadas := ["derechoDecimoterceraYDecimocuartaArt123"] }
  , { unidadId := "art-124", categoria := .regla_determinista
    , resumen := "Cómputo del tiempo de servicio desde promoción hasta baja publicada en Orden General."
    , funcionesAsociadas := ["computoTiempoServicioActivoArt124"] }
  , { unidadId := "art-125", categoria := .no_operativa
    , resumen := "Sin texto vigente (derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-126", categoria := .regla_determinista
    , resumen := "Aplicación de principios y parámetros IESS para transferencias de reserva matemática."
    , funcionesAsociadas := ["aplicaParametrosIESSReservaArt126"] }
  , { unidadId := "art-127", categoria := .regla_determinista
    , resumen := "Exclusión de mejoras por servicios civiles posteriores a la obtención de pensión."
    , funcionesAsociadas := ["excluyeMejoraServiciosPosterioresArt127"] }
  , { unidadId := "art-128", categoria := .regla_determinista
    , resumen := "Pago por ISSPOL de indemnizaciones y montepíos estatales con transferencias del PGE."
    , funcionesAsociadas := ["pagoIndemnizacionesEstadoConPGEArt128"] }
  , { unidadId := "art-128-innum-1", categoria := .regla_derrotable
    , resumen := "Descuento del 40 % del aporte estatal sobre exceso de 1 canasta básica ante reempleo dependiente, con excepciones y tope presidencial."
    , funcionesAsociadas := ["bpsDescuentoAporteEstadoArt128Innum1", "calcularDescuentoAporteEstatalArt128Innum1", "superaTopeRemuneracionPresidencialArt128Innum1"] }
  , { unidadId := "art-128-2", categoria := .regla_determinista
    , resumen := "Derecho incondicional de atención médica policial posterior al retiro sin depender de nueva situación laboral."
    , funcionesAsociadas := ["derechoAtencionMedicaRetiroArt128_2"] }
  , { unidadId := "art-128-2-innum-1", categoria := .regla_determinista
    , resumen := "Garantía de pensión mínima igual a un SBU para prestaciones a cargo del ISSPOL."
    , funcionesAsociadas := ["aplicarPisoSBUISSPOLArt128_2_1"] }
  , { unidadId := "art-128-2-innum-2", categoria := .regla_determinista
    , resumen := "Garantía de pensión mínima igual a un SBU para pensiones estatales pagadas por el ISSPOL."
    , funcionesAsociadas := ["aplicarPisoSBUEstadoArt128_2_2"] }
  , { unidadId := "art-128-2-innum-3", categoria := .regla_determinista
    , resumen := "Consideración de especificidades policiales en cuadro valorativo de incapacidades."
    , funcionesAsociadas := ["cuadroValorativoConsideraEspecificidadArt128_2_3"] }
  , { unidadId := "art-128-2-innum-4", categoria := .regla_determinista
    , resumen := "Derecho al Beneficio Económico por Retiro para ingresados desde R.O. 867-S y adherentes al nuevo sistema."
    , funcionesAsociadas := ["derechoBeneficioEconomicoNuevoSistemaArt128_2_4"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista
    , resumen := "Comisión Técnica Interinstitucional (30 días constitución, 3 representantes c/u, 90 días liquidación)."
    , funcionesAsociadas := ["diasIntegracionComisionDT1", "diasLiquidacionComisionDT1", "repsPorEntidadDT1", "comisionTecnicaDT1Valida"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista
    , resumen := "Incorporación directa al ISSPOL de afiliados de Caja Policial, pensionistas y derechohabientes."
    , funcionesAsociadas := ["incorporacionAutomaticaRegistrosDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista
    , resumen := "Plazo de 90 días para expedición de reglamentos de prestaciones y administrativos del ISSPOL."
    , funcionesAsociadas := ["diasReglamentosISSPOLDT3", "reglamentosEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista
    , resumen := "Traspaso de apelaciones y expedientes en trámite a la Junta Calificadora de Servicios Policiales."
    , funcionesAsociadas := ["traspasoExpedientesJuntaCalificadoraDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista
    , resumen := "Continuidad de pagos por Caja Policial e IESS durante período de transición de 90 días."
    , funcionesAsociadas := ["diasTransicionCajaPolicialDT5", "atiendeCajaPolicialEnTransicionDT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista
    , resumen := "Continuidad de depósito de aportes y asignaciones en Caja Policial durante los 90 días transitorios."
    , funcionesAsociadas := ["depositoAportesTransitorioCajaDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista
    , resumen := "Continuidad de descuentos por préstamos previamente concedidos por el IESS."
    , funcionesAsociadas := ["descuentosPrestamosIESSVigentesDT7"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista
    , resumen := "Asignación estatal extraordinaria de 20.000 millones de sucres para reserva matemática inicial RIM."
    , funcionesAsociadas := ["aporteInicialEstatalSucresDT8", "aporteCapitalizacionInicialDT8"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista
    , resumen := "Provisión de instalaciones policiales para Oficina Matriz y agencias provinciales del ISSPOL."
    , funcionesAsociadas := ["policiaFacilitaOficinasISSPOLDT9"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista
    , resumen := "Autorización de préstamos del Servicio de Cesantía al ISSPOL exclusivamente para Seguro RIM."
    , funcionesAsociadas := ["prestamoCesantiaAISSPOLDT10"] }
  , { unidadId := "disposicion-transitoria-decima-primera", categoria := .regla_determinista
    , resumen := "Integración de personal administrativo de Caja Policial y Junta Calificadora al ISSPOL."
    , funcionesAsociadas := ["integracionPersonalCajaYCalificadoraDT11"] }
  , { unidadId := "disposicion-transitoria-decima-segunda", categoria := .regla_determinista
    , resumen := "Apertura inmediata de cuenta corriente del ISSPOL en el Banco Central del Ecuador."
    , funcionesAsociadas := ["aperturaCuentaBCEDT12"] }
  , { unidadId := "disposicion-transitoria-decima-tercera", categoria := .regla_determinista
    , resumen := "Expedición del Reglamento General por el Presidente de la República en plazo constitucional."
    , funcionesAsociadas := ["reglamentoGeneralEjecutivoDT13"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta", categoria := .regla_determinista
    , resumen := "Acceso al retiro con mínimo 20 años para personal en activo al 21-10-2016."
    , funcionesAsociadas := ["retiroTransitorioActivo2016DT14"] }
  , { unidadId := "disposicion-transitoria-decima-quinta", categoria := .no_operativa
    , resumen := "Declarada inconstitucional por Sentencia 83-16-IN/21."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-sexta", categoria := .regla_determinista
    , resumen := "Ultraactividad de Arts. 26-41 previos para activos al 21-10-2016 en Seguros RIM."
    , funcionesAsociadas := ["aplicaRegimenRIMPrevioDT16"] }
  , { unidadId := "disposicion-transitoria-decima-septima", categoria := .regla_determinista
    , resumen := "Ultraactividad de Arts. 57-60 previos y Art. 41 inc. 1 reformado en Mortuoria para activos 2016."
    , funcionesAsociadas := ["aplicaRegimenMortuoriaPrevioDT17"] }
  , { unidadId := "disposicion-transitoria-decima-octava", categoria := .regla_determinista
    , resumen := "Reglas transitorias de Seguro de Vida (Arts. 52, 55, 56 previos, cuantía Art. 54 y vida potestativo Art. 53)."
    , funcionesAsociadas := ["aplicaRegimenVidaPrevioDT18"] }
  , { unidadId := "disposicion-transitoria-decima-novena", categoria := .regla_determinista
    , resumen := "Ultraactividad de Arts. 47-50 previos en Accidentes Profesionales para activos 2016."
    , funcionesAsociadas := ["aplicaRegimenAccidentesPrevioDT19"] }
  , { unidadId := "disposicion-transitoria-vigesima", categoria := .regla_determinista
    , resumen := "Ultraactividad de Arts. 62-63 previos en Indemnización Profesional para activos 2016."
    , funcionesAsociadas := ["aplicaRegimenIndemnizacionProfPrevioDT20"] }
  , { unidadId := "disposicion-transitoria-vigesima-primera", categoria := .regla_determinista
    , resumen := "Régimen transitorio de cesantía bajo Ley 79 (R.O. 662) y asunción subsidiaria por ISSPOL."
    , funcionesAsociadas := ["aplicaCesantiaLey79DT21"] }
  , { unidadId := "disposicion-transitoria-vigesima-segunda", categoria := .regla_determinista
    , resumen := "Tasas transitorias de aporte para activos previos a 2016: 23.10 % individual y 26 % patronal."
    , funcionesAsociadas := ["bpsAporteIndividualPrevio2016DT22", "bpsAportePatronalPrevio2016DT22", "calcularAportesTransitoriosDT22"] }
  , { unidadId := "disposicion-transitoria-vigesima-tercera", categoria := .regla_determinista
    , resumen := "Ultraactividad de Arts. 73-76 previos en Servicio de Vivienda para activos 2016."
    , funcionesAsociadas := ["aplicaRegimenViviendaPrevioDT23"] }
  , { unidadId := "disposicion-transitoria-vigesima-cuarta", categoria := .regla_determinista
    , resumen := "Opción voluntaria de traspaso al nuevo sistema dentro de 12 meses para policía, cabo segundo, subteniente y teniente."
    , funcionesAsociadas := ["mesesOpcionNuevoSistemaDT24", "puedeOptarNuevoSistemaDT24"] }
  , { unidadId := "disposicion-transitoria-vigesima-quinta", categoria := .regla_determinista
    , resumen := "Irreductibilidad de pensiones en curso de pago a la fecha de vigencia de la reforma 2016."
    , funcionesAsociadas := ["pensionEnCursoNoReducibleDT25"] }
  , { unidadId := "disposicion-transitoria-vigesima-sexta", categoria := .regla_determinista
    , resumen := "Garantía estatal del pago de prestaciones del régimen anterior a la reforma 2016."
    , funcionesAsociadas := ["estadoGarantizaRegimenAnteriorDT26"] }
  , { unidadId := "disposicion-transitoria-reformatoria-primera", categoria := .regla_determinista
    , resumen := "Plazo de 90 días para Reglamento de Jurisdicción Coactiva y manuales de gestión ISSPOL."
    , funcionesAsociadas := ["diasReglamentoCoactivaDTR1", "reglamentoCoactivaEnPlazoDTR1"] }
  , { unidadId := "disposicion-transitoria-reformatoria-segunda", categoria := .regla_derrotable
    , resumen := "Plazo de 30 días (prorrogable 30 días más por información inexacta) para Ministerios de Trabajo y Finanzas."
    , funcionesAsociadas := ["diasBaseMinisteriosDTR2", "diasMaxConProrrogaMinisteriosDTR2", "atencionMinisteriosEnPlazoDTR2"] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista
    , resumen := "Carácter de ley especial, vigencia desde R.O. 707-S (01-06-1995) y prevalencia sobre normas opuestas."
    , funcionesAsociadas := ["fechaVigenciaISSPOLDFU", "leyVigenteYPrevalenteDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_retiro_tope_100_con_30_anios_art25 :
    ∀ (a m : Nat),
      a ≥ 30 →
      (calcularTasaRetiroBpsArt25 a m).valor = 10000 := by
  intro a m ha
  unfold calcularTasaRetiroBpsArt25 aniosMinRetiroForzosoArt24 aniosTopeRetiroArt25 tasaMaximaRetiroBpsArt25
  have hlt : ¬(a < 20) := by omega
  simp [hlt, ha]

theorem thm_retiro_bajo_20_anios_es_cero_art25 :
    ∀ (a m : Nat),
      a < 20 →
      (calcularTasaRetiroBpsArt25 a m).valor = 0 := by
  intro a m ha
  unfold calcularTasaRetiroBpsArt25 aniosMinRetiroForzosoArt24
  simp [ha]

theorem thm_retiro_y_montepio_imprescriptibles_art116 :
    ∀ (a : Anios),
      prestacionPrescritaArt116 true a = false ∧
      obligacionHaciaISSPOLImprescriptibleArt118 a = false := by
  intro a
  exact ⟨rfl, rfl⟩

theorem thm_piso_sbu_garantizado_art128_2 :
    ∀ (p sbu : CentavosUSD),
      (aplicarPisoSBUISSPOLArt128_2_1 p sbu).valor ≥ sbu.valor ∧
      (aplicarPisoSBUEstadoArt128_2_2 p sbu).valor ≥ sbu.valor := by
  intro p sbu
  unfold aplicarPisoSBUISSPOLArt128_2_1 aplicarPisoSBUEstadoArt128_2_2
  exact ⟨Nat.le_max_right _ _, Nat.le_max_right _ _⟩

theorem thm_snai_o_catastrofica_exentos_descuento_art128 :
    ∀ (enDep : Bool) (pen apo rem can : CentavosUSD) (snai cat : Bool),
      (snai = true ∨ cat = true) →
      (calcularDescuentoAporteEstatalArt128Innum1 enDep pen apo rem can snai cat).valor = 0 := by
  intro enDep pen apo rem can snai cat h
  unfold calcularDescuentoAporteEstatalArt128Innum1
  rcases h with rfl | rfl <;> simp

theorem thm_aportes_totales_exactos_art87_88_89 :
    totalAporteIndividualBpsArt87.valor = 1750 ∧
    totalAportePensionistaBpsArt88.valor = 275 ∧
    totalAportePatronalBpsArt89.valor = 1725 := by
  decide

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) y cobertura ejecutable
-- ============================================================================

example :
    -- Títulos I - IV (Arts. 1 - 23)
    servicioObligatorioIrrenunciableArt1 true = true ∧
    protegeBienestarColectivoPolicialArt2 true false = true ∧
    esOrganismoAutonomoEjecutorArt3 true true = true ∧
    esOrganismoISSPOLArt4 .consejoDirectivo = true ∧
    esOrganismoISSPOLArt4 .otroOrganoExterno = false ∧
    tieneVotoConsejoDirectivoArt5 .ministroInterior = true ∧
    tieneVotoConsejoDirectivoArt5 .directorGeneralSecretario = false ∧
    tieneVotoDirimenteConsejoArt5 .ministroInterior = true ∧
    tieneVotoDirimenteConsejoArt5 .comandanteGeneral = false ∧
    cumplePlazosPresupuestariosArt6 7 31 10 31 = true ∧
    cumplePlazosPresupuestariosArt6 7 30 10 30 = true ∧
    cumplePlazosPresupuestariosArt6 8 1 10 31 = false ∧
    cumplePlazosPresupuestariosArt6 7 31 11 1 = false ∧
    esElegibleDirectorGeneralArt7 true true ⟨4⟩ 0 true = false ∧
    esElegibleDirectorGeneralArt7 true true ⟨5⟩ 1 true = true ∧
    esElegibleDirectorGeneralArt7 true true ⟨6⟩ 1 true = true ∧
    esElegibleDirectorGeneralArt7 true true ⟨5⟩ 2 true = false ∧
    periodoDirectorDentroLimiteArt7 ⟨3⟩ = true ∧
    periodoDirectorDentroLimiteArt7 ⟨4⟩ = true ∧
    periodoDirectorDentroLimiteArt7 ⟨5⟩ = false ∧
    directorGeneralTieneCoactivaArt8 true = true ∧
    juntaCalificadoraPrimeraInstanciaArt9 4 = false ∧
    juntaCalificadoraPrimeraInstanciaArt9 5 = true ∧
    juntaCalificadoraPrimeraInstanciaArt9 6 = false ∧
    juntaMedicosValidaArt10 true 1 = false ∧
    juntaMedicosValidaArt10 true 2 = true ∧
    juntaMedicosValidaArt10 true 3 = false ∧
    regidoPorReglamentoOrganicoArt11 true = true ∧
    integraPatrimonioISSPOLArt12 true = true ∧
    integraRentasISSPOLArt13 true = true ∧
    coberturaGeneralColectivoArt14 true = true ∧
    prestaServicioCesantiaArt15 true = true ∧
    seguroVigenteISSPOLArt16 .cesantia = true ∧
    seguroVigenteISSPOLArt16 .prestacionDerogada = false ∧
    esEmbargablePrestacionArt18 false false = false ∧
    esEmbargablePrestacionArt18 true false = true ∧
    permiteDeduccionVidaOFuneralesArt18 = false ∧
    exentaImpuestosPrestacionArt18 true = true ∧
    tieneDerechoPrestacionesArt19 true false false = true ∧
    coberturaAspiranteSiniestradoArt20 true = true ∧
    esTitularSegunDefinicionArt21 .asegurado = true ∧
    afiliacionObligatoriaDesdeAltaArt22 true = true ∧
    terminaAfiliacionArt23 false false true = true := by
  decide

example :
    -- Retiro, Invalidez, Muerte, Cesantía, Salud, Accidentes, Vida, Fondos (Arts. 24 - 61)
    tieneDerechoSeguroRetiroArt24 true ⟨24⟩ .voluntaria = false ∧
    tieneDerechoSeguroRetiroArt24 true ⟨25⟩ .voluntaria = true ∧
    tieneDerechoSeguroRetiroArt24 true ⟨26⟩ .voluntaria = true ∧
    tieneDerechoSeguroRetiroArt24 true ⟨19⟩ .faltaVacanteOrganica = false ∧
    tieneDerechoSeguroRetiroArt24 true ⟨20⟩ .faltaVacanteOrganica = true ∧
    tieneDerechoSeguroRetiroArt24 true ⟨21⟩ .faltaVacanteOrganica = true ∧
    calcularTasaRetiroBpsArt25 19 0 = ⟨0⟩ ∧
    calcularTasaRetiroBpsArt25 20 0 = ⟨7000⟩ ∧
    calcularTasaRetiroBpsArt25 21 0 = ⟨7300⟩ ∧
    calcularTasaRetiroBpsArt25 21 1 = ⟨7325⟩ ∧
    calcularTasaRetiroBpsArt25 29 0 = ⟨9700⟩ ∧
    calcularTasaRetiroBpsArt25 30 0 = ⟨10000⟩ ∧
    calcularTasaRetiroBpsArt25 31 0 = ⟨10000⟩ ∧
    calcularPensionRetiroArt25 ⟨100000⟩ 20 0 = ⟨70000⟩ ∧
    procedeMejoraServiciosCivilesArt26 true true true = true ∧
    usaTasaActuarialVigenteIESSArt27 true = true ∧
    tieneDerechoSeguroInvalidezArt28 true true ⟨4⟩ false = false ∧
    tieneDerechoSeguroInvalidezArt28 true true ⟨5⟩ false = true ∧
    tieneDerechoSeguroInvalidezArt28 true true ⟨6⟩ false = true ∧
    calcularPensionInvalidezArt29 ⟨100000⟩ 4 0 = ⟨0⟩ ∧
    calcularPensionInvalidezArt29 ⟨100000⟩ 5 0 = ⟨40000⟩ ∧
    calcularPensionInvalidezArt29 ⟨100000⟩ 6 0 = ⟨42000⟩ ∧
    calcularPensionInvalidezArt29 ⟨100000⟩ 5 1 = ⟨40167⟩ ∧
    invalidezCon20AniosPasaARetiroArt30 ⟨19⟩ = false ∧
    invalidezCon20AniosPasaARetiroArt30 ⟨20⟩ = true := by
  decide

example :
    -- Muerte y Montepío (Arts. 31 - 41)
    excluidoSeguroInvalidezArt31 true false = true ∧
    causaSeguroMuerteArt32 true false = true ∧
    calificaBeneficiarioMontepioArt33 .hijoMenor ⟨17⟩ false false false = true ∧
    calificaBeneficiarioMontepioArt33 .hijoMenor ⟨18⟩ false false false = false ∧
    calificaBeneficiarioMontepioArt33 .hijoMayorIncapazPermanente ⟨17⟩ true false false = false ∧
    calificaBeneficiarioMontepioArt33 .hijoMayorIncapazPermanente ⟨18⟩ true false false = true ∧
    distribucionMontepioViudedadYOrfandadBpsArt33 0 = (⟨6000⟩, ⟨0⟩) ∧
    distribucionMontepioViudedadYOrfandadBpsArt33 1 = (⟨6000⟩, ⟨4000⟩) ∧
    distribucionMontepioViudedadYOrfandadBpsArt33 2 = (⟨6000⟩, ⟨2000⟩) ∧
    pierdePensionMontepioArt34 false true = true ∧
    cumpleMinimoAniosMontepioNoProfesionalArt38 ⟨4⟩ = false ∧
    cumpleMinimoAniosMontepioNoProfesionalArt38 ⟨5⟩ = true ∧
    baseCalculoMontepioEntre5y20AniosArt39 ⟨100000⟩ 5 0 = ⟨40000⟩ ∧
    techoMontepioGrupoFamiliarArt40 ⟨100000⟩ ⟨120000⟩ = ⟨100000⟩ ∧
    calcularTasaMontepioUnicoArt41 false = ⟨5000⟩ ∧
    calcularTasaMontepioUnicoArt41 true = ⟨7500⟩ := by
  decide

example :
    -- Cesantía, Salud, Accidentes, Vida, Fondos (Arts. 43 - 61)
    tieneDerechoCesantiaArt43 true ⟨1⟩ = false ∧
    tieneDerechoCesantiaArt43 true ⟨2⟩ = true ∧
    tieneDerechoCesantiaArt43 true ⟨3⟩ = true ∧
    esRegimenCuentasIndividualesCesantiaArt43Innum1 true = true ∧
    calcularBeneficioEconomicoRetiroSBUArt43Innum2 true 4 = ⟨0⟩ ∧
    calcularBeneficioEconomicoRetiroSBUArt43Innum2 true 5 = ⟨5⟩ ∧
    calcularBeneficioEconomicoRetiroSBUArt43Innum2 true 6 = ⟨10⟩ ∧
    calcularBeneficioEconomicoRetiroSBUArt43Innum2 true 34 = ⟨150⟩ ∧
    calcularBeneficioEconomicoRetiroSBUArt43Innum2 true 35 = ⟨150⟩ ∧
    coberturaEnfermedadMaternidadArt44 true = true ∧
    derechoAtencionMaternidadArt45 true = true ∧
    procedeAtencionSaludInclusoMoraPatronalArt46 true true = true ∧
    calcularPensionDiscapacitacionArt49 true ⟨100000⟩ = ⟨100000⟩ ∧
    compatibleConTrabajoArt50Innum1 .total = true ∧
    compatibleConTrabajoArt50Innum1 .absoluta = false ∧
    excluidoSeguroAccidentesArt51 false true = true ∧
    causaSeguroVidaArt52 true false = true ∧
    calcularIndemnizacionVidaBaseArt54 false = ⟨50000⟩ ∧
    calcularIndemnizacionVidaBaseArt54 true = ⟨10000⟩ ∧
    designacionPlicaValidaArt55 true false = true ∧
    destinoIndemnizacionSinPlicaArt56 true = true ∧
    procedeDepositoFondoReservaISSPOLArt61 ⟨1⟩ true = false ∧
    procedeDepositoFondoReservaISSPOLArt61 ⟨2⟩ true = true ∧
    procedeDepositoFondoReservaISSPOLArt61 ⟨3⟩ true = true := by
  decide

example :
    -- Crédito, Estado, Financiamiento, Pruebas y Prescripción (Arts. 65 - 118)
    puedeAccederCreditoISSPOLArt65 ⟨2⟩ false = false ∧
    puedeAccederCreditoISSPOLArt65 ⟨3⟩ false = true ∧
    puedeAccederCreditoISSPOLArt65 ⟨4⟩ false = true ∧
    evalQuirografarioOrdinarioArt66 ⟨400000⟩ ⟨100000⟩ ⟨24⟩ 800 600 = true ∧
    evalQuirografarioOrdinarioArt66 ⟨400001⟩ ⟨100000⟩ ⟨24⟩ 800 600 = false ∧
    evalQuirografarioOrdinarioArt66 ⟨400000⟩ ⟨100000⟩ ⟨25⟩ 800 600 = false ∧
    evalQuirografarioOrdinarioArt66 ⟨400000⟩ ⟨100000⟩ ⟨24⟩ 799 600 = false ∧
    evalQuirografarioEmergenteArt67 ⟨600000⟩ ⟨100000⟩ ⟨36⟩ 800 600 = true ∧
    evalQuirografarioEmergenteArt67 ⟨600001⟩ ⟨100000⟩ ⟨36⟩ 800 600 = false ∧
    evalQuirografarioEmergenteArt67 ⟨600000⟩ ⟨100000⟩ ⟨37⟩ 800 600 = false ∧
    evalQuirografarioEmergenteArt67 ⟨600000⟩ ⟨100000⟩ ⟨36⟩ 799 600 = false ∧
    aplicaSeguroSaldosQuirografarioArt68 true = true ∧
    evalPrestamoHipotecarioArt69 true true true ⟨20⟩ ⟨850000⟩ ⟨1000000⟩ 800 600 = true ∧
    evalPrestamoHipotecarioArt69 true true true ⟨21⟩ ⟨850000⟩ ⟨1000000⟩ 800 600 = false ∧
    evalPrestamoHipotecarioArt69 true true true ⟨20⟩ ⟨850001⟩ ⟨1000000⟩ 800 600 = false ∧
    evalPrestamoHipotecarioArt69 true true true ⟨20⟩ ⟨850000⟩ ⟨1000000⟩ 799 600 = false ∧
    competenciaFijarTopeHipotecarioArt70 true = true ∧
    bienHipotecarioEsInembargableArt71 true true = true ∧
    procedeHipotecarioEspecialDesastreArt72 true false = true ∧
    esPensionistaEstadoArt84 false true false = true ∧
    pagoPensionesEstadoPorISSPOLArt85 true = true ∧
    financiamientoTripartitoValidoArt86 true true true = true ∧
    bpsAporteIndividualRamoArt87 .retiroInvalidezMuerte = ⟨1250⟩ ∧
    bpsAporteIndividualRamoArt87 .mortuoria = ⟨25⟩ ∧
    bpsAporteIndividualRamoArt87 .enfermedadMaternidad = ⟨250⟩ ∧
    bpsAporteIndividualRamoArt87 .vida = ⟨50⟩ ∧
    bpsAporteIndividualRamoArt87 .accidentesProfesionales = ⟨25⟩ ∧
    bpsAporteIndividualRamoArt87 .reservaContingente = ⟨50⟩ ∧
    bpsAporteIndividualRamoArt87 .servicioVivienda = ⟨100⟩ ∧
    bpsPensionistaMortuoriaArt88 = ⟨25⟩ ∧
    bpsPensionistaEnfermedadArt88 = ⟨250⟩ ∧
    bpsAportePatronalRamoArt89 .retiroInvalidezMuerte = ⟨1050⟩ ∧
    bpsAportePatronalRamoArt89 .mortuoria = ⟨25⟩ ∧
    bpsAportePatronalRamoArt89 .enfermedadMaternidad = ⟨300⟩ ∧
    bpsAportePatronalRamoArt89 .vida = ⟨75⟩ ∧
    bpsAportePatronalRamoArt89 .accidentesProfesionales = ⟨25⟩ ∧
    bpsAportePatronalRamoArt89 .reservaContingente = ⟨50⟩ ∧
    bpsAportePatronalRamoArt89 .servicioVivienda = ⟨200⟩ ∧
    calcularAporteAspiranteArt90 ⟨100000⟩ = ⟨2000⟩ := by
  decide

example :
    -- Financiamiento, Pruebas y Prescripción (Arts. 91 - 118)
    esFinanciamientoCompletoRIMArt91 ⟨1250⟩ ⟨1050⟩ ⟨6000⟩ = true ∧
    gastoAdminDentroLimiteArt92 ⟨1000⟩ ⟨100000⟩ = true ∧
    gastoAdminDentroLimiteArt92 ⟨1001⟩ ⟨100000⟩ = false ∧
    fuenteServiciosNoContributivosValidaArt93 true false = true ∧
    cumpleTasaCapitalizacionColectivaArt94 600 600 = true ∧
    regimenEnfermedadRepartoSimpleArt95 true = true ∧
    contabilidadSeparadaFondosArt96 true = true ∧
    presupuestoContieneOperacionEInversionArt97 true true = true ∧
    rendimientoInversionValidoArt98 700 600 = true ∧
    planInversionesCompletoArt99 true true true true = true ∧
    inversionFortaleceCapitalizacionArt100 true = true ∧
    pruebaParentescoCodigoCivilArt101 true = true ∧
    pruebaIncapacidadValidaArt102 true false true = true ∧
    pruebaDependenciaEconomicaArt103 true = true ∧
    acreditaUnionLibreArt104 true false false = true ∧
    pruebaTiempoServicioYAportesArt105 true true = true ∧
    parteAccidenteOMuerteValidoArt106 true true = true ∧
    calificableSiniestroProfesionalEnPlazoArt107 ⟨14⟩ = true ∧
    calificableSiniestroProfesionalEnPlazoArt107 ⟨15⟩ = true ∧
    calificableSiniestroProfesionalEnPlazoArt107 ⟨16⟩ = false ∧
    pruebaEnfermedadProfesionalArt108 true true true = true ∧
    goceMejoraTrasTransferenciaIESSArt109 true = true ∧
    reporteOrdenGeneralValidoArt110 true true = true ∧
    envioExpedienteBajaEnPlazoArt111 ⟨71⟩ true = true ∧
    envioExpedienteBajaEnPlazoArt111 ⟨72⟩ true = true ∧
    envioExpedienteBajaEnPlazoArt111 ⟨73⟩ true = false ∧
    concesionDeOficioSinSolicitudArt112 true = true ∧
    acuerdoReaperturaEnPlazoArt113 ⟨7⟩ = true ∧
    acuerdoReaperturaEnPlazoArt113 ⟨8⟩ = true ∧
    acuerdoReaperturaEnPlazoArt113 ⟨9⟩ = false ∧
    sancionIntervencionIlegalArt115 true = true ∧
    prestacionPrescritaArt116 false ⟨2⟩ = false ∧
    prestacionPrescritaArt116 false ⟨3⟩ = true ∧
    prestacionPrescritaArt116 false ⟨4⟩ = true ∧
    creditoISSPOLPrescritoArt117 ⟨2⟩ = false ∧
    creditoISSPOLPrescritoArt117 ⟨3⟩ = true ∧
    creditoISSPOLPrescritoArt117 ⟨4⟩ = true ∧
    coactivaDelegadaValidaArt117_1 true = true := by
  decide

example :
    -- Disposiciones Generales, Transitorias y Final (Arts. 119 - DFU)
    procedeTransferenciaISSPOLaIESSArt119 true true = true ∧
    ingresoISSPOLInafectoGravamenArt120 true = true ∧
    estadoCubreMovilizadosEmergenciaArt121 true = true ∧
    revalorizarPensionProporcionalArt122 ⟨100000⟩ ⟨500⟩ = ⟨105000⟩ ∧
    derechoDecimoterceraYDecimocuartaArt123 true = true ∧
    computoTiempoServicioActivoArt124 ⟨2000, 1, 1⟩ ⟨2025, 1, 1⟩ = true ∧
    aplicaParametrosIESSReservaArt126 true = true ∧
    excluyeMejoraServiciosPosterioresArt127 false = true ∧
    pagoIndemnizacionesEstadoConPGEArt128 true = true ∧
    calcularDescuentoAporteEstatalArt128Innum1 true ⟨200000⟩ ⟨120000⟩ ⟨100000⟩ ⟨80000⟩ false false = ⟨48000⟩ ∧
    calcularDescuentoAporteEstatalArt128Innum1 true ⟨80000⟩ ⟨72000⟩ ⟨80001⟩ ⟨80000⟩ false false = ⟨0⟩ ∧
    calcularDescuentoAporteEstatalArt128Innum1 true ⟨80001⟩ ⟨72000⟩ ⟨80001⟩ ⟨80000⟩ false false = ⟨1⟩ ∧
    calcularDescuentoAporteEstatalArt128Innum1 true ⟨120000⟩ ⟨72000⟩ ⟨80000⟩ ⟨80000⟩ false false = ⟨0⟩ ∧
    calcularDescuentoAporteEstatalArt128Innum1 true ⟨120000⟩ ⟨72000⟩ ⟨80001⟩ ⟨80000⟩ false false = ⟨28800⟩ ∧
    calcularDescuentoAporteEstatalArt128Innum1 true ⟨120001⟩ ⟨72000⟩ ⟨80000⟩ ⟨80000⟩ false false = ⟨28800⟩ ∧
    superaTopeRemuneracionPresidencialArt128Innum1 ⟨300000⟩ ⟨300000⟩ ⟨500000⟩ = true ∧
    derechoAtencionMedicaRetiroArt128_2 true true = true ∧
    cuadroValorativoConsideraEspecificidadArt128_2_3 true = true ∧
    derechoBeneficioEconomicoNuevoSistemaArt128_2_4 true false = true := by
  decide

example :
    -- Disposiciones Transitorias y Final (DT1 - DFU)
    comisionTecnicaDT1Valida ⟨29⟩ ⟨89⟩ 3 3 = true ∧
    comisionTecnicaDT1Valida ⟨30⟩ ⟨90⟩ 3 3 = true ∧
    comisionTecnicaDT1Valida ⟨31⟩ ⟨90⟩ 3 3 = false ∧
    comisionTecnicaDT1Valida ⟨30⟩ ⟨91⟩ 3 3 = false ∧
    comisionTecnicaDT1Valida ⟨30⟩ ⟨90⟩ 2 3 = false ∧
    comisionTecnicaDT1Valida ⟨30⟩ ⟨90⟩ 4 3 = false ∧
    incorporacionAutomaticaRegistrosDT2 true = true ∧
    reglamentosEnPlazoDT3 ⟨89⟩ = true ∧
    reglamentosEnPlazoDT3 ⟨90⟩ = true ∧
    reglamentosEnPlazoDT3 ⟨91⟩ = false ∧
    traspasoExpedientesJuntaCalificadoraDT4 true = true ∧
    atiendeCajaPolicialEnTransicionDT5 ⟨89⟩ = true ∧
    atiendeCajaPolicialEnTransicionDT5 ⟨90⟩ = true ∧
    atiendeCajaPolicialEnTransicionDT5 ⟨91⟩ = false ∧
    depositoAportesTransitorioCajaDT6 ⟨90⟩ = true ∧
    descuentosPrestamosIESSVigentesDT7 true = true ∧
    aporteCapitalizacionInicialDT8 true = 20000000000 ∧
    policiaFacilitaOficinasISSPOLDT9 true = true ∧
    prestamoCesantiaAISSPOLDT10 true = true ∧
    integracionPersonalCajaYCalificadoraDT11 true = true ∧
    aperturaCuentaBCEDT12 true = true ∧
    reglamentoGeneralEjecutivoDT13 true = true ∧
    retiroTransitorioActivo2016DT14 true true ⟨19⟩ = false ∧
    retiroTransitorioActivo2016DT14 true true ⟨20⟩ = true ∧
    aplicaRegimenRIMPrevioDT16 true = true ∧
    aplicaRegimenMortuoriaPrevioDT17 true = true ∧
    aplicaRegimenVidaPrevioDT18 true false = true ∧
    aplicaRegimenAccidentesPrevioDT19 true = true ∧
    aplicaRegimenIndemnizacionProfPrevioDT20 true = true ∧
    aplicaCesantiaLey79DT21 true false = true ∧
    calcularAportesTransitoriosDT22 ⟨100000⟩ = (⟨23100⟩, ⟨26000⟩) ∧
    aplicaRegimenViviendaPrevioDT23 true = true ∧
    puedeOptarNuevoSistemaDT24 true .policia ⟨11⟩ = true ∧
    puedeOptarNuevoSistemaDT24 true .policia ⟨12⟩ = true ∧
    puedeOptarNuevoSistemaDT24 true .policia ⟨13⟩ = false ∧
    pensionEnCursoNoReducibleDT25 ⟨50000⟩ ⟨45000⟩ = ⟨50000⟩ ∧
    estadoGarantizaRegimenAnteriorDT26 true = true ∧
    reglamentoCoactivaEnPlazoDTR1 ⟨89⟩ = true ∧
    reglamentoCoactivaEnPlazoDTR1 ⟨90⟩ = true ∧
    reglamentoCoactivaEnPlazoDTR1 ⟨91⟩ = false ∧
    atencionMinisteriosEnPlazoDTR2 ⟨29⟩ false = true ∧
    atencionMinisteriosEnPlazoDTR2 ⟨30⟩ false = true ∧
    atencionMinisteriosEnPlazoDTR2 ⟨31⟩ false = false ∧
    atencionMinisteriosEnPlazoDTR2 ⟨59⟩ true = true ∧
    atencionMinisteriosEnPlazoDTR2 ⟨60⟩ true = true ∧
    atencionMinisteriosEnPlazoDTR2 ⟨61⟩ true = false ∧
    leyVigenteYPrevalenteDFU true ⟨1995, 5, 31⟩ = false ∧
    leyVigenteYPrevalenteDFU true ⟨1995, 6, 1⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_SeguridadSocialDeLaPoliciaNacional
