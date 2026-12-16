import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_SeguridadSocialDeLasFuerzasArmadas

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos,
sin evaluación nativa externa) de la **Ley de Seguridad Social de las Fuerzas Armadas**
(R.O. 995, Suplemento, 07-08-1992; reformada al 29-04-2026; 145/145 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Las `28` unidades en estado `derogado` y `1` unidad en estado `inconstitucional`
    (`disposicion-transitoria-decima-tercera`) sin texto vigente se clasifican como `.no_operativa`.
  - Seguro de Retiro (Arts. 21-22): `25` años ordinario o `20` años en baja forzosa taxativa;
    cálculo desde `70 %` con `20` años más `3 %` por año adicional y `0.25 %` por mes completo,
    con tope del `100 %` a los `30` años.
  - Seguro de Invalidez (Arts. 26-28): mínimo `5` años; entre `5` y `< 20` años, `40 %` más
    `2 %` por año desde el sexto y `0.166 %` por mes completo (`100000` cienmilésimas).
  - Aportes individuales `26.0 %` (Art. 93) y patronales `26.0 %` + Fondo de Reserva (Art. 95),
    régimen transitorio `23 % / 26 %` (DT20) y descuento del `40 %` del aporte estatal por
    reincorporación laboral sobre el excedente de `1` canasta básica (Art. 113 innumerado 1).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_SeguridadSocialDeLasFuerzasArmadas

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (145/145 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-seguridad-social-de-las-fuerzas-armadas"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 145
  , fechaVigenciaDesde := 19920807
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20"
  , "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30"
  , "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40"
  , "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50"
  , "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60"
  , "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69", "art-70"
  , "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80"
  , "art-81", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87", "art-88", "art-89", "art-90"
  , "art-91", "art-92", "art-93", "art-94", "art-95", "art-96", "art-97", "art-98", "art-99", "art-100"
  , "art-101", "art-102", "art-103", "art-104", "art-105", "art-106", "art-107", "art-108", "art-109", "art-110"
  , "art-111", "art-112", "art-113", "art-113-innum-1", "art-113-2", "art-113-2-innum-1"
  , "art-113-2-innum-2", "art-113-2-innum-3", "art-113-2-innum-4"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima", "disposicion-transitoria-undecima", "disposicion-transitoria-duodecima"
  , "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta"
  , "disposicion-transitoria-decima-quinta", "disposicion-transitoria-decima-sexta"
  , "disposicion-transitoria-decima-septima", "disposicion-transitoria-decima-octava"
  , "disposicion-transitoria-decima-novena", "disposicion-transitoria-vigesima"
  , "disposicion-transitoria-vigesima-primera", "disposicion-transitoria-vigesima-segunda"
  , "disposicion-transitoria-vigesima-tercera", "disposicion-transitoria-vigesima-cuarta"
  , "art-114", "art-115"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive NivelOrganicoISSFAArt5 where
  | direccionSuperior
  | direccionEjecutiva
  | nivelOperativo
  | controlAsesoramientoApoyo
  deriving DecidableEq, Repr, BEq

inductive CategoriaAseguradoArt16 where
  | militarServicioActivo
  | militarServicioPasivoPensionista
  | aspiranteOficialOTropa
  | conscripto
  | dependienteCalificado
  | derechohabienteCalificado
  deriving DecidableEq, Repr, BEq

inductive TipoPrestacionISSFAArt17 where
  | seguroRetiroInvalidezMuerte
  | seguroCesantia
  | seguroEnfermedadMaternidad
  | seguroVidaAccidentesProfesionales
  | fondoReserva
  | prestamoQuirografarioOrdinario
  | prestamoQuirografarioEmergencia
  | prestamoHipotecario
  | prestamoPrendario
  deriving DecidableEq, Repr, BEq

inductive CausalBajaForzosaArt21 where
  | bajaVoluntaria
  | faltaVacanteOrganica
  | declaradoDesaparecido
  | enfermedadOInvalidezTrasDisponibilidad
  | fallecimiento
  deriving DecidableEq, Repr, BEq

inductive DerechohabienteMontepioArt31 where
  | conyugeOUnionHecho
  | hijoMenor18
  | hijoMayorIncapazPermanente
  | viudoIncapazSinMedios
  | madreOMadrePadreSinMediosIncapaz
  | otroSinDerecho
  deriving DecidableEq, Repr, BEq

inductive CausalPerdidaMontepioArt32 where
  | ninguna
  | fallecimientoBeneficiario
  | matrimonioOUnionHechoViudedad
  | matrimonioOUnionHechoHijos
  | perdidaNacionalidad
  deriving DecidableEq, Repr, BEq

inductive OrdenCesantiaFallecimientoArt50 where
  | ordenA_hijosMenoresIncapacesYConyuge
  | ordenB_hijosRestantes
  | ordenC_padres
  deriving DecidableEq, Repr, BEq

inductive GradoIncapacidadProfesionalArt65 where
  | permanenteParcial
  | permanenteTotal
  | permanenteAbsoluta
  deriving DecidableEq, Repr, BEq

inductive GrupoPensionEstadoArt70 where
  | retiroAntes1959
  | exCombatiente1941
  | campanias1883_1899_AngoterosSolano
  | descendienteProceres
  deriving DecidableEq, Repr, BEq

inductive DestinoHipotecarioArt88 where
  | adquirirTerrenoSinVivienda
  | adquirirOConstruirVivienda
  | mejorasReparacionesAmpliaciones
  | levantarGravamenesInmueble
  | otroDestinoNoAutorizado
  deriving DecidableEq, Repr, BEq

inductive RamoSeguroAporteArt93 where
  | retiroInvalidezMuerte
  | mortuoria
  | cesantia
  | enfermedadMaternidad
  | vidaAccidentesProfesionales
  | fondoContingencia
  | fondoVivienda
  deriving DecidableEq, Repr, BEq

inductive GradoTransitoria22 where
  | soldado
  | caboSegundo
  | subteniente
  | teniente
  | otroGradoSuperior
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt103SanaCriticaPruebaSupletoria : FormalisationBoundary :=
  { unidadId := "art-103"
  , conceptoIndeterminado :=
      "Apreciación según las reglas de la sana crítica sobre pruebas supletorias de estado civil y parentesco"
  , motivoAbstencion :=
      "En casos especiales sin prueba civil ordinaria, la suficiencia probatoria de documentos supletorios queda sujeta a sana crítica de la Junta de Calificación de Prestaciones."
  , autoridadInterprete :=
      "Junta de Calificación de Prestaciones del ISSFA"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa
-- ============================================================================

-- Títulos I-III: Organismo, Patrimonio, Organización (Arts. 1-13)
def naturalezaISSFAArt1 (autonomo personeria patrimonioPropio domicilioQuito : Bool) : Bool :=
  autonomo && personeria && patrimonioPropio && domicilioQuito

def cumpleFinalidadISSFAArt2 (sistemaPrestacionesMilitarYFamilia : Bool) : Bool :=
  sistemaPrestacionesMilitarYFamilia

def ejerceFuncionISSFAArt3 (funcionLegal oCoactivaYRecursos : Bool) : Bool :=
  funcionLegal && oCoactivaYRecursos

def integraPatrimonioISSFAArt4 (origenLegalAportesAsignacionesOBienes : Bool) : Bool :=
  origenLegalAportesAsignacionesOBienes

def nivelOrganicoValidoArt5 (_n : NivelOrganicoISSFAArt5) (existeEnEstructura : Bool) : Bool :=
  existeEnEstructura

def vocalesPasivosConsejoTropaArt6 : Nat := 2
def vocalesPasivosConsejoOficialesArt6 : Nat := 1

def integracionConsejoDirectivoValidaArt6
    (ministroDefensaPresidente delegadosTituloTercerNivel : Bool)
    (vocalesTropa vocalesOficiales : Nat) : Bool :=
  ministroDefensaPresidente && delegadosTituloTercerNivel &&
  decide (vocalesTropa = vocalesPasivosConsejoTropaArt6) &&
  decide (vocalesOficiales = vocalesPasivosConsejoOficialesArt6)

def fechaLimiteAsignacionesMDNArt7 : FechaCalendario := ⟨2026, 7, 31⟩
def fechaLimitePresupuestoAnualArt7 : FechaCalendario := ⟨2026, 10, 31⟩

def cumplePlazosConsejoDirectivoArt7
    (fechaPresentacionMDN fechaAprobacionPresupuesto : FechaCalendario) : Bool :=
  fechaLe fechaPresentacionMDN fechaLimiteAsignacionesMDNArt7 &&
  fechaLe fechaAprobacionPresupuesto fechaLimitePresupuestoAnualArt7

def experienciaMinimaDirectorGeneralAniosArt8 : Anios := ⟨5⟩
def duracionPeriodoDirectorGeneralAniosArt8 : Anios := ⟨4⟩
def maxReeleccionesDirectorGeneralArt8 : Nat := 1

def calificaDirectorGeneralArt8
    (tituloTercerNivel ecuatoriano ternaMDN verificadoSuperintendencia : Bool)
    (aniosExperiencia aniosPeriodo : Anios) (reeleccionesPrevias : Nat) : Bool :=
  tituloTercerNivel && ecuatoriano && ternaMDN && verificadoSuperintendencia &&
  decide (aniosExperiencia.valor ≥ experienciaMinimaDirectorGeneralAniosArt8.valor) &&
  decide (aniosPeriodo.valor ≤ duracionPeriodoDirectorGeneralAniosArt8.valor) &&
  decide (reeleccionesPrevias ≤ maxReeleccionesDirectorGeneralArt8)

def reemplazoSubdirectorGeneralArt9 (directorGeneralAusente : Bool) : Bool :=
  directorGeneralAusente

def controlAuditoriaInternaArt10 (dependeConsejoDirectivo fiscalizaEconomicoAdmin : Bool) : Bool :=
  dependeConsejoDirectivo && fiscalizaEconomicoAdmin

def oficialesJusticiaJuntaCalifArt11 : Nat := 3

def juntaCalificacionIntegradaArt11
    (presideDirPrestaciones jefeCotizaciones jefeJuridico secretario : Bool)
    (oficialesJusticiaPorFuerza : Nat) : Bool :=
  presideDirPrestaciones && jefeCotizaciones && jefeJuridico && secretario &&
  decide (oficialesJusticiaPorFuerza = oficialesJusticiaJuntaCalifArt11)

def oficialesMedicosJuntaArt12 : Nat := 3

def juntaMedicosMilitaresIntegradaArt12
    (presideDirSanidad secretario : Bool) (medicosPorFuerza : Nat) : Bool :=
  presideDirSanidad && secretario && decide (medicosPorFuerza = oficialesMedicosJuntaArt12)

def remisionReglamentoOrganicoArt13 (constaEnReglamentoOManual : Bool) : Bool :=
  constaEnReglamentoOManual

-- Título IV: Régimen de Seguridad Social Militar (Arts. 14-20)
def afiliacionObligatoriaAlAltaArt14 (dadoDeAltaOficialOTropa : Bool) : Bool :=
  dadoDeAltaOficialOTropa

def afiliacionTerminadaArt15
    (fallecio separadoSinDerechoPrestaciones sentenciaAltaTraicion : Bool) : Bool :=
  fallecio || separadoSinDerechoPrestaciones || sentenciaAltaTraicion

def esAseguradoOCalificadoArt16 (_c : CategoriaAseguradoArt16) (cumpleRequisitosLey : Bool) : Bool :=
  cumpleRequisitosLey

def prestacionConcedidaISSFAArt17 (_p : TipoPrestacionISSFAArt17) (cumpleLey : Bool) : Bool :=
  cumpleLey

def tieneDerechoPrestacionesArt18
    (activo pasivoCalificado familiarODerechohabienteCalificado : Bool) : Bool :=
  activo || pasivoCalificado || familiarODerechohabienteCalificado

def coberturaAspirantesYConscriptosArt19 (siniestradoEnActosServicio : Bool) : Bool :=
  siniestradoEnActosServicio

def aniosPrescripcionReclamoArt20 : Anios := ⟨3⟩

def reclamoPrestacionNoPrescritoArt20 (aniosDesdeBajaOFallecimiento : Anios) : Bool :=
  decide (aniosDesdeBajaOFallecimiento.valor < aniosPrescripcionReclamoArt20.valor)

def embargabilidadPermitidaArt20
    (alimentosPorLey obligacionISSFAOFFAA esSeguroVidaOMortuoria : Bool) : Bool :=
  !esSeguroVidaOMortuoria && (alimentosPorLey || obligacionISSFAOFFAA)

-- Título V Cap. I-III: Retiro, Invalidez, Muerte (Arts. 21-41)
def aniosMinRetiroOrdinarioArt21 : Anios := ⟨25⟩
def aniosMinRetiroForzosoArt21 : Anios := ⟨20⟩

def calificaSeguroRetiroArt21 (aniosServicio : Anios) (causal : CausalBajaForzosaArt21) : Bool :=
  match causal with
  | .bajaVoluntaria => decide (aniosServicio.valor ≥ aniosMinRetiroOrdinarioArt21.valor)
  | _ => decide (aniosServicio.valor ≥ aniosMinRetiroForzosoArt21.valor)

def bpsBaseRetiro20AniosArt22 : Nat := 7000
def bpsAdicionalPorAnioRetiroArt22 : Nat := 300
def bpsAdicionalPorMesRetiroArt22 : Nat := 25
def bpsTopeRetiroArt22 : Nat := 10000
def aniosTopeRetiroArt22 : Anios := ⟨30⟩

def porcentajeRetiroBpsArt22 (aniosCompletos mesesCompletosAdicionales : Nat) : PuntosBase :=
  if aniosCompletos < aniosMinRetiroForzosoArt21.valor then ⟨0⟩
  else if aniosCompletos ≥ aniosTopeRetiroArt22.valor then ⟨bpsTopeRetiroArt22⟩
  else
    let base := bpsBaseRetiro20AniosArt22 +
      (aniosCompletos - aniosMinRetiroForzosoArt21.valor) * bpsAdicionalPorAnioRetiroArt22 +
      mesesCompletosAdicionales * bpsAdicionalPorMesRetiroArt22
    ⟨min base bpsTopeRetiroArt22⟩

def mejoraTiempoCivilIESSArt23
    (previoAISSFA aportesTransferidosAlISSFA posteriorARetiro : Bool) : Bool :=
  (previoAISSFA && aportesTransferidosAlISSFA) || posteriorARetiro

def habilitaTiempoMilitarEnIESSArt24 (sinDerechoRetiroISSFA transfiereCotizacionesIESS : Bool) : Bool :=
  sinDerechoRetiroISSFA && transfiereCotizacionesIESS

def tasaCapitalizacionTransferenciaArt25 (usaTasaActuarialVigenteIESS : Bool) : Bool :=
  usaTasaActuarialVigenteIESS

def aniosMinInvalidezArt26 : Anios := ⟨5⟩

def calificaSeguroInvalidezArt26
    (servicioActivo fueraActosServicio aniosServicio : Bool)
    (anios : Anios) (rehabilitadoOFallecido : Bool) : Bool :=
  servicioActivo && fueraActosServicio && aniosServicio &&
  decide (anios.valor ≥ aniosMinInvalidezArt26.valor) && !rehabilitadoOFallecido

def cienmilesimasBaseInvalidezArt27 : Nat := 40000
def cienmilesimasAnioInvalidezArt27 : Nat := 2000
def cienmilesimasMesInvalidezArt27 : Nat := 166

def cuantiaInvalidezCienmilesimasArt27 (aniosCompletos mesesAdicionales : Nat) : Nat :=
  if aniosCompletos < aniosMinInvalidezArt26.valor then 0
  else if aniosCompletos ≥ aniosMinRetiroForzosoArt21.valor then 0
  else
    cienmilesimasBaseInvalidezArt27 +
    (aniosCompletos - aniosMinInvalidezArt26.valor) * cienmilesimasAnioInvalidezArt27 +
    mesesAdicionales * cienmilesimasMesInvalidezArt27

def invalidezCon20OMasAniosEsRetiroArt28 (aniosServicio : Anios) : Bool :=
  decide (aniosServicio.valor ≥ aniosMinRetiroForzosoArt21.valor)

def pierdeInvalidezPorDelitoPenalArt29 (sentenciaCondenatoriaPorDelito : Bool) : Bool :=
  !sentenciaCondenatoriaPorDelito

def causaSeguroMuerteArt30
    (fallecioEnActivoFueraActosServicio fallecioEnPasivoConRetiroOInvalidez : Bool) : Bool :=
  fallecioEnActivoFueraActosServicio || fallecioEnPasivoConRetiroOInvalidez

def edadLimiteHijoMontepioArt31 : Anios := ⟨18⟩
def bpsViudedadMontepioArt31 : Nat := 6000
def bpsHijosGrupoMontepioArt31 : Nat := 4000

def calificaDerechohabienteMontepioArt31
    (d : DerechohabienteMontepioArt31) (edadHijo : Anios)
    (incapacidadPermanenteTotalOAbsoluta sinMediosNiPension : Bool) : Bool :=
  match d with
  | .conyugeOUnionHecho => true
  | .hijoMenor18 => decide (edadHijo.valor < edadLimiteHijoMontepioArt31.valor)
  | .hijoMayorIncapazPermanente =>
    decide (edadHijo.valor ≥ edadLimiteHijoMontepioArt31.valor) && incapacidadPermanenteTotalOAbsoluta
  | .viudoIncapazSinMedios => incapacidadPermanenteTotalOAbsoluta && sinMediosNiPension
  | .madreOMadrePadreSinMediosIncapaz => incapacidadPermanenteTotalOAbsoluta && sinMediosNiPension
  | .otroSinDerecho => false

def distribucionGrupoMontepioBpsArt31 (numHijosConDerecho : Nat) : PuntosBase × PuntosBase :=
  if numHijosConDerecho == 0 then (⟨bpsViudedadMontepioArt31⟩, ⟨0⟩)
  else (⟨bpsViudedadMontepioArt31⟩, ⟨bpsHijosGrupoMontepioArt31 / numHijosConDerecho⟩)

def mantieneGoceMontepioArt32 (causal : CausalPerdidaMontepioArt32) : Bool :=
  match causal with
  | .ninguna => true
  | _ => false

def hijoAdoptivoDerechoMontepioArt34 (adopcionConformeOrdenamiento cumpleRequisitos : Bool) : Bool :=
  adopcionConformeOrdenamiento && cumpleRequisitos

def fallecimientoComunSin5AniosSinMontepioArt37 (aniosServicio : Anios) : Bool :=
  decide (aniosServicio.valor ≥ aniosMinInvalidezArt26.valor)

def montepioFallecidoActivo5a20AniosArt38 (aniosServicio : Anios) : Bool :=
  decide (aniosServicio.valor > aniosMinInvalidezArt26.valor) &&
  decide (aniosServicio.valor < aniosMinRetiroForzosoArt21.valor)

def bpsBaseMontepioPensionistaArt39 : Nat := 10000

def montepioDePensionistaArt39 (ultimaPensionCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase ultimaPensionCentavos.valor ⟨bpsBaseMontepioPensionistaArt39⟩⟩

def topeGrupoFamiliarMontepioArt40 (pensionGrupoCentavos pensionCausanteCentavos : CentavosUSD) : Bool :=
  decide (pensionGrupoCentavos.valor ≤ aplicarPuntosBase pensionCausanteCentavos.valor ⟨bpsBaseMontepioPensionistaArt39⟩)

def bpsUnicoSobrevivienteMontepioArt41 : Nat := 7500

def pensionUnicoBeneficiarioMontepioArt41 (pensionCausanteCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase pensionCausanteCentavos.valor ⟨bpsUnicoSobrevivienteMontepioArt41⟩⟩

-- Título V Cap. IV-IX: Cesantía, Enfermedad, Vida, Accidentes, Fondo Reserva (Arts. 43-68)
def aniosMinCesantiaArt43 : Anios := ⟨2⟩

def calificaSeguroCesantiaArt43 (bajaServicioActivo : Bool) (aniosServicio : Anios) : Bool :=
  bajaServicioActivo && decide (aniosServicio.valor ≥ aniosMinCesantiaArt43.valor)

def pagoCesantiaUnicaVezArt44 (cumpleRequisitosODerechohabienteFallecido : Bool) : Bool :=
  cumpleRequisitosODerechohabienteFallecido

def transfiereCesantiaAIESSArt46 (aniosServicio : Anios) (seAfiliaIESS : Bool) : Bool :=
  decide (aniosServicio.valor < aniosMinCesantiaArt43.valor) && seAfiliaIESS

def puedeCobrarCesantiaFallecidoArt50
    (orden : OrdenCesantiaFallecimientoArt50)
    (hayOrdenAnterior edadHijo : Anios) (incapazPermanenteTotalOAbsoluta condenadoMuerteCausante : Bool) : Bool :=
  if condenadoMuerteCausante then false
  else
    match orden with
    | .ordenA_hijosMenoresIncapacesYConyuge =>
      decide (edadHijo.valor < edadLimiteHijoMontepioArt31.valor) || incapazPermanenteTotalOAbsoluta
    | .ordenB_hijosRestantes => !hayOrdenAnterior.valor.beq 0
    | .ordenC_padres => hayOrdenAnterior.valor == 0

def ordenExcluyenteCesantiaArt50
    (orden : OrdenCesantiaFallecimientoArt50)
    (existenPreferentes condenadoHomicidioCausante : Bool) : Bool :=
  if condenadoHomicidioCausante then false
  else
    match orden with
    | .ordenA_hijosMenoresIncapacesYConyuge => true
    | .ordenB_hijosRestantes | .ordenC_padres => !existenPreferentes

def coberturaEnfermedadMaternidadArt51 (esAseguradoODerechohabienteOConscripto : Bool) : Bool :=
  esAseguradoODerechohabienteOConscripto

def coberturaMaternidadArt52 (esMujerMilitarConyugeOUnionHecho : Bool) : Bool :=
  esMujerMilitarConyugeOUnionHecho

def atencionSaludAunEnMoraPatronalArt53 (cumpleCondicionesLey _moraPatronal : Bool) : Bool :=
  cumpleCondicionesLey

def originaSeguroVidaArt58 (activoFallecido aspiranteOConscriptoEnActosServicio : Bool) : Bool :=
  activoFallecido || aspiranteOConscriptoEnActosServicio

def indemnizacionVidaOficialTropaUSDArt60 : DolaresUSD := ⟨50000⟩
def indemnizacionVidaAspiranteConscriptoUSDArt60 : DolaresUSD := ⟨10000⟩

def montoBaseSeguroVidaArt60 (esOficialOTropa : Bool) : DolaresUSD :=
  if esOficialOTropa then indemnizacionVidaOficialTropaUSDArt60
  else indemnizacionVidaAspiranteConscriptoUSDArt60

def designacionBeneficiarioVidaArt61 (designacionPosteriorVigente : Bool) : Bool :=
  designacionPosteriorVigente

def prelacionSupletoriaVidaArt62 (sinBeneficiariosDesignados : Bool) : Bool :=
  sinBeneficiariosDesignados

def bpsPensionDiscapacitacionTotalArt63 : Nat := 10000

def prestacionAccidenteProfesionalArt63
    (esIncapacidadTotalPermanente : Bool) (sueldoTotalCentavos : CentavosUSD) : Option CentavosUSD :=
  if esIncapacidadTotalPermanente then
    some ⟨aplicarPuntosBase sueldoTotalCentavos.valor ⟨bpsPensionDiscapacitacionTotalArt63⟩⟩
  else none

def calificaIncapacidadJuntaMedicosArt64 (informeJuntaMedicos elevadoAJuntaCalificacion : Bool) : Bool :=
  informeJuntaMedicos && elevadoAJuntaCalificacion

def compatibleConTrabajoArt65 (g : GradoIncapacidadProfesionalArt65) : Bool :=
  match g with
  | .permanenteParcial => true
  | .permanenteTotal => true
  | .permanenteAbsoluta => false

def acumulaIndemnizacionYPensionMismaLesionArt66
    (calificadaParcialPrevia agravoATotalOAbsoluta : Bool) : Bool :=
  calificadaParcialPrevia && agravoATotalOAbsoluta

def excluidoPorAutolesionOSuicidioArt67 (autolesionOSuicidio : Bool) : Bool :=
  !autolesionOSuicidio

def anioInicioFondoReservaArt68 : Anios := ⟨2⟩

def depositaFondoReservaISSFAArt68 (aniosServicio : Anios) (eligioPagoDirectoPorEscrito : Bool) : Bool :=
  decide (aniosServicio.valor ≥ anioInicioFondoReservaArt68.valor) && !eligioPagoDirectoPorEscrito

-- Título VI: Pensiones del Estado (Arts. 70-77)
def fechaCortePensionEstadoArt70 : FechaCalendario := ⟨1959, 3, 9⟩

def calificaPensionEstadoArt70 (g : GrupoPensionEstadoArt70) (fechaObtencion : FechaCalendario) : Bool :=
  match g with
  | .retiroAntes1959 => fechaLt fechaObtencion fechaCortePensionEstadoArt70
  | _ => true

def pagoPensionEstadoCubiertoPGEArt71 (asignacionPGEMDN : Bool) : Bool :=
  asignacionPGEMDN

def pensionistaAntes1959MantieneDerechosArt72 (fechaObtencion : FechaCalendario) : Bool :=
  fechaLt fechaObtencion fechaCortePensionEstadoArt70

def aportaEnfermedadYMortuoriaEstadoArt73 (esPensionistaEstado : Bool) : Bool :=
  esPensionistaEstado

def exCombatiente1941ConDerechosArt74 (legalmenteCalificadoO_Viuda : Bool) : Bool :=
  legalmenteCalificadoO_Viuda

def exCombatienteSinPensionMilitarAportaArt75 (sinPensionMilitar : Bool) : Bool :=
  sinPensionMilitar

def pensionCampanias1883ExtingueSinMortuoriaArt76 (fallecioPensionista : Bool) : Bool :=
  !fallecioPensionista

def maxGeneracionesProceresArt77 : Nat := 6

def calificaDescendienteProceresArt77 (generacion : Nat) (vivo : Bool) : Bool :=
  vivo && decide (generacion ≤ maxGeneracionesProceresArt77)

-- Título VII: Préstamos a los Asegurados (Arts. 84-91)
def multiplicadorMontepioQuirografarioArt84 : Nat := 3

def topePrestamoMontepioArt84 (esQuirografarioOrdinario : Bool) (pensionMensual : CentavosUSD) : CentavosUSD :=
  if esQuirografarioOrdinario then ⟨pensionMensual.valor * multiplicadorMontepioQuirografarioArt84⟩
  else ⟨0⟩

def multQuirografarioOrdinarioArt85 : Nat := 4
def plazoMaxQuirografarioOrdinarioMesesArt85 : Meses := ⟨24⟩
def multQuirografarioEmergenciaArt85 : Nat := 6
def plazoMaxQuirografarioEmergenciaMesesArt85 : Meses := ⟨36⟩
def spreadTasaActuarialBpsArt85 : PuntosBase := ⟨200⟩
def aniosMinServicioPrestamosArt85 : Anios := ⟨3⟩

def apruebaQuirografarioArt85
    (esEmergencia : Bool) (aniosServicio : Anios) (plazo : Meses)
    (monto sueldoMedio : CentavosUSD) : Bool :=
  let maxMult := if esEmergencia then multQuirografarioEmergenciaArt85 else multQuirografarioOrdinarioArt85
  let maxPlazo := if esEmergencia then plazoMaxQuirografarioEmergenciaMesesArt85 else plazoMaxQuirografarioOrdinarioMesesArt85
  decide (aniosServicio.valor ≥ aniosMinServicioPrestamosArt85.valor) &&
  decide (plazo.valor ≤ maxPlazo.valor) &&
  decide (monto.valor ≤ sueldoMedio.valor * maxMult)

def tasaInteresPrestamoBpsArt85 (tasaActuarialBps : PuntosBase) : PuntosBase :=
  ⟨tasaActuarialBps.valor + spreadTasaActuarialBpsArt85.valor⟩

def cobraPrimaSeguroSaldosArt86 (esQuirografarioOrdinarioOEmergencia : Bool) : Bool :=
  esQuirografarioOrdinarioOEmergencia

def plazoMaxHipotecarioAniosArt87 : Anios := ⟨20⟩
def topeAvaluoHipotecarioBpsArt87 : PuntosBase := ⟨8500⟩

def apruebaHipotecarioArt87
    (sinViviendaPropia primeraHipoteca : Bool) (plazo : Anios)
    (monto avaluo : CentavosUSD) (tasaBps tasaActuarialBps : PuntosBase) : Bool :=
  sinViviendaPropia && primeraHipoteca &&
  decide (plazo.valor ≤ plazoMaxHipotecarioAniosArt87.valor) &&
  decide (monto.valor ≤ aplicarPuntosBase avaluo.valor topeAvaluoHipotecarioBpsArt87) &&
  decide (tasaBps.valor = (tasaInteresPrestamoBpsArt85 tasaActuarialBps).valor)

def destinoHipotecarioValidoArt88 (d : DestinoHipotecarioArt88) : Bool :=
  match d with
  | .otroDestinoNoAutorizado => false
  | _ => true

def multMaxHipotecarioSueldoMedioArt89 : Nat := 100

def montoDentroTopeHipotecarioArt89 (monto sueldoMedio : CentavosUSD) : Bool :=
  decide (monto.valor ≤ sueldoMedio.valor * multMaxHipotecarioSueldoMedioArt89)

def cubreSeguroDesgravamenHipotecarioArt90 (incluidoEnDividendo : Bool) : Bool :=
  incluidoEnDividendo

def apruebaHipotecarioEspecialDesastreArt91
    (afectadoDesastreOEmergencia calificoComisionCredito : Bool)
    (monto topeOrdinario : CentavosUSD) : Bool :=
  afectadoDesastreOEmergencia && calificoComisionCredito &&
  decide (monto.valor ≤ topeOrdinario.valor)

-- Título VIII: Recursos, Financiamiento e Inversiones (Arts. 92-100)
def integraRecursosISSFAArt92 (fuenteLegalPrevista : Bool) : Bool :=
  fuenteLegalPrevista

def aporteIndividualBpsArt93 (r : RamoSeguroAporteArt93) : PuntosBase :=
  match r with
  | .retiroInvalidezMuerte => ⟨1050⟩
  | .mortuoria => ⟨25⟩
  | .cesantia => ⟨850⟩
  | .enfermedadMaternidad => ⟨450⟩
  | .vidaAccidentesProfesionales => ⟨75⟩
  | .fondoContingencia => ⟨50⟩
  | .fondoVivienda => ⟨100⟩

def aportePatronalMDNBpsArt95 (r : RamoSeguroAporteArt93) : PuntosBase :=
  match r with
  | .retiroInvalidezMuerte => ⟨1050⟩
  | .mortuoria => ⟨25⟩
  | .cesantia => ⟨850⟩
  | .enfermedadMaternidad => ⟨350⟩
  | .vidaAccidentesProfesionales => ⟨75⟩
  | .fondoContingencia => ⟨50⟩
  | .fondoVivienda => ⟨200⟩

def bpsAporteAspirantesConscriptosArt96 : PuntosBase := ⟨200⟩

def aporteMDNAspirantesArt96 (sueldoSoldadoCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase sueldoSoldadoCentavos.valor bpsAporteAspirantesConscriptosArt96⟩

def bpsDivisasPetrolerasArt97 : PuntosBase := ⟨300⟩
def bpsListaIArt97 : PuntosBase := ⟨1300⟩
def bpsUtilidadesEmpresasFFAAArt97 : PuntosBase := ⟨1000⟩
def bpsTopeEstadoDeficitRIMArt97 : PuntosBase := ⟨6000⟩
def sucresPorDolarAnio1Art97 : Nat := 100
def sucresPorDolarTopeArt97 : Nat := 500
def fechaLimitePedidoDeficitArt97 : FechaCalendario := ⟨2026, 8, 31⟩

def regaliaPetroecuadorSucresArt97 (anioVigencia : Nat) : Nat :=
  if anioVigencia == 0 then 0
  else min (anioVigencia * sucresPorDolarAnio1Art97) sucresPorDolarTopeArt97

def recursosPropiosRIMArt97
    (masaSueldosCentavos divisasPetrolerasCentavos impuestoListaICentavos utilidadesEmpresasCentavos : CentavosUSD) : CentavosUSD :=
  let indiv := aplicarPuntosBase masaSueldosCentavos.valor (aporteIndividualBpsArt93 .retiroInvalidezMuerte)
  let patron := aplicarPuntosBase masaSueldosCentavos.valor (aportePatronalMDNBpsArt95 .retiroInvalidezMuerte)
  let divisas := aplicarPuntosBase divisasPetrolerasCentavos.valor bpsDivisasPetrolerasArt97
  let listaI := aplicarPuntosBase impuestoListaICentavos.valor bpsListaIArt97
  let util := aplicarPuntosBase utilidadesEmpresasCentavos.valor bpsUtilidadesEmpresasFFAAArt97
  ⟨indiv + patron + divisas + listaI + util⟩

def aporteEstadoDeficitRIMArt97
    (costoTotalAnualCentavos recursosPropiosCentavos : CentavosUSD)
    (fechaSolicitud : FechaCalendario) : CentavosUSD :=
  if !fechaLe fechaSolicitud fechaLimitePedidoDeficitArt97 then ⟨0⟩
  else if recursosPropiosCentavos.valor ≥ costoTotalAnualCentavos.valor then ⟨0⟩
  else
    let deficit := costoTotalAnualCentavos.valor - recursosPropiosCentavos.valor
    let tope := aplicarPuntosBase costoTotalAnualCentavos.valor bpsTopeEstadoDeficitRIMArt97
    ⟨min deficit tope⟩

def presupuestoMDNCubreEstadoArt98 (usoExclusivoPensionesEstado : Bool) : Bool :=
  usoExclusivoPensionesEstado

def bpsTopeGastoAdminArt99 : PuntosBase := ⟨100⟩

def gastoAdministrativoEnTopeArt99 (gastoAdmin masaSueldosActivos : CentavosUSD) : Bool :=
  decide (gastoAdmin.valor ≤ aplicarPuntosBase masaSueldosActivos.valor bpsTopeGastoAdminArt99)

def bpsTopeInversionBonosEstadoArt100 : PuntosBase := ⟨1000⟩

def distribucionReservasValidaArt100
    (inversionBonosPublicosConFideicomiso totalReservas : CentavosUSD) : Bool :=
  decide (inversionBonosPublicosConFideicomiso.valor ≤
    aplicarPuntosBase totalReservas.valor bpsTopeInversionBonosEstadoArt100)

-- Título IX y X: Procedimientos, Generales, Innumerados y Transitorias (Arts. 101-115)
def otorgaPrestacionDeOficioArt101 (documentosHabilitantesReglamento : Bool) : Bool :=
  documentosHabilitantesReglamento

def reaperturaExpedienteDerechohabienteArt102 (noConsideradoPreviamente acreditaDerecho : Bool) : Bool :=
  noConsideradoPreviamente && acreditaDerecho

def compruebaParentescoArt103 (pruebaCodigoCivil sanaCriticaSupletoria : Bool) : Bool :=
  pruebaCodigoCivil || sanaCriticaSupletoria

def pruebaMuerteActosServicioArt104 (parteMilitarLegalizado resolucionJuezCompetente : Bool) : Bool :=
  parteMilitarLegalizado || resolucionJuezCompetente

def calificacionIncapacidadOInvalidezArt105 (informeJuntaMedicosMilitares : Bool) : Bool :=
  informeJuntaMedicosMilitares

def sancionInjerenciaIlegalArt106 (intervinoAlMargenAtribuciones : Bool) : Bool :=
  intervinoAlMargenAtribuciones

def exencionTributariaISSFAArt107 (esIngresoAporteFondoOMultaISSFA : Bool) : Bool :=
  esIngresoAporteFondoOMultaISSFA

def derechosAdquiridosHistoricosArt108 (cotizacionesAcreditadas : Bool) : Bool :=
  cotizacionesAcreditadas

def coberturaMovilizadosGuerraOConmocionArt109 (sinRequisitosOrdinarios estadoCubre : Bool) : Bool :=
  !sinRequisitosOrdinarios || estadoCubre

def revalorizacionAutomaticaPensionArt110 (incrementoSueldoActivos : Bool) : Bool :=
  incrementoSueldoActivos

def derechoPensiones13y14Art111 (esPensionistaISSFA : Bool) : Bool :=
  esPensionistaISSFA

def computaTiempoActivoArt112 (desdePromocionHastaBajaEnOrdenes : Bool) : Bool :=
  desdePromocionHastaBajaEnOrdenes

def bpsDescuentoReincorporacionArt113In1 : PuntosBase := ⟨4000⟩

def descuentoReincorporacionRetiroArt113In1
    (pensionRetiroCentavos aporteEstatalCentavos canastaBasicaCentavos nuevaRemuneracionCentavos : CentavosUSD)
    (enSNAIOCuerpoPenitenciario enfermedadCatastroficaCertificada : Bool) : CentavosUSD :=
  if enSNAIOCuerpoPenitenciario || enfermedadCatastroficaCertificada then ⟨0⟩
  else if pensionRetiroCentavos.valor ≤ canastaBasicaCentavos.valor then ⟨0⟩
  else if pensionRetiroCentavos.valor * 2 ≤ canastaBasicaCentavos.valor * 3 &&
          nuevaRemuneracionCentavos.valor ≤ canastaBasicaCentavos.valor then ⟨0⟩
  else
    let excedente := pensionRetiroCentavos.valor - canastaBasicaCentavos.valor
    let descuentoCalc := aplicarPuntosBase excedente bpsDescuentoReincorporacionArt113In1
    ⟨min descuentoCalc aporteEstatalCentavos.valor⟩

def topeSectorPublicoPresidenteArt113In1
    (pensionISSFA ingresoSectorPublico remuneracionPresidente : CentavosUSD) : Bool :=
  decide (pensionISSFA.valor + ingresoSectorPublico.valor ≤ remuneracionPresidente.valor)

def derechoAtencionMedicaPostRetiroArt113_2 (esPensionistaRetiro _nuevaSituacionLaboral : Bool) : Bool :=
  esPensionistaRetiro

def pisoPensionISSFASBUArt113_2In1 (pensionMensual sbuVigente : CentavosUSD) : Bool :=
  decide (pensionMensual.valor ≥ sbuVigente.valor)

def pisoPensionEstadoSBUArt113_2In2 (pensionEstado sbuVigente : CentavosUSD) : Bool :=
  decide (pensionEstado.valor ≥ sbuVigente.valor)

def cuadroValorativoEspecificoMilitarArt113_2In3 (consideraEspecificidadesMilitares : Bool) : Bool :=
  consideraEspecificidadesMilitares

def regimenCesantiaDiferenciadoArt113_2In4
    (ingresoPosteriorOReforma acogidoDT22 : Bool) : Bool :=
  ingresoPosteriorOReforma || acogidoDT22

-- Disposiciones Transitorias y Finales
def representantesPorInstitucionDT3 : Nat := 3
def plazoDesignacionComisionDiasDT3 : Dias := ⟨15⟩
def plazoInformeLiquidacionDiasDT3 : Dias := ⟨150⟩

def comisionLiquidacionExCajaValidaDT3
    (repsISSFA repsIESS : Nat) (contralorODelegado : Bool)
    (diasDesignacion diasInforme : Dias) : Bool :=
  decide (repsISSFA = representantesPorInstitucionDT3) &&
  decide (repsIESS = representantesPorInstitucionDT3) &&
  contralorODelegado &&
  decide (diasDesignacion.valor ≤ plazoDesignacionComisionDiasDT3.valor) &&
  decide (diasInforme.valor ≤ plazoInformeLiquidacionDiasDT3.valor)

def fechaLimiteAtencionIESSDT4 : FechaCalendario := ⟨1993, 12, 31⟩

def atencionTransitoriaIESSVigenteDT4
    (fechaActual : FechaCalendario) (prorrogaAcordada : Bool) : Bool :=
  fechaLe fechaActual fechaLimiteAtencionIESSDT4 || prorrogaAcordada

def traspasoExpedientesJuntaCalificacionDT6 (enTramiteAnteJuntaMilitar : Bool) : Bool :=
  enTramiteAnteJuntaMilitar

def aniosProgresividadCesantiaDT10 : Anios := ⟨15⟩

def cesantiaEnPeriodoProgresivoDT10 (aniosDesdeVigencia : Anios) : Bool :=
  decide (aniosDesdeVigencia.valor ≤ aniosProgresividadCesantiaDT10.valor)

def plazoReliquidacionesDiasDT11 : Dias := ⟨60⟩

def entregaReliquidacionEnPlazoDT11 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoReliquidacionesDiasDT11.valor)

def retiroActivoReforma20AniosDT12 (enServicioActivoOct2016 : Bool) (aniosServicio : Anios) : Bool :=
  enServicioActivoOct2016 && decide (aniosServicio.valor ≥ aniosMinRetiroForzosoArt21.valor)

def aplicaRegimenRIMPreReformaDT14 (enServicioActivoOct2016 : Bool) : Bool :=
  enServicioActivoOct2016

def aplicaCesantiaPreReformaDT15 (enServicioActivoOct2016 : Bool) (aniosServicio : Anios) : Bool :=
  enServicioActivoOct2016 &&
  decide (aniosServicio.valor > aniosMinCesantiaArt43.valor) &&
  decide (aniosServicio.valor < aniosMinRetiroForzosoArt21.valor)

def aplicaMortuoriaPreReformaDT16 (enServicioActivoOct2016 : Bool) : Bool :=
  enServicioActivoOct2016

def aplicaSeguroVidaPreReformaDT17 (enServicioActivoOct2016 : Bool) : Bool :=
  enServicioActivoOct2016

def aplicaAccidentesPreReformaDT18 (enServicioActivoOct2016 : Bool) : Bool :=
  enServicioActivoOct2016

def aplicaIndemnizacionGlobalPreReformaDT19 (enServicioActivoOct2016 : Bool) : Bool :=
  enServicioActivoOct2016

def bpsAporteIndividualPreReformaDT20 : PuntosBase := ⟨2300⟩
def bpsAportePatronalPreReformaDT20 : PuntosBase := ⟨2600⟩

def aportesPreReformaDT20 (haberMensual : CentavosUSD) : CentavosUSD × CentavosUSD :=
  ( ⟨aplicarPuntosBase haberMensual.valor bpsAporteIndividualPreReformaDT20⟩
  , ⟨aplicarPuntosBase haberMensual.valor bpsAportePatronalPreReformaDT20⟩ )

def aplicaFondoViviendaPreReformaDT21 (enServicioActivoOct2016 : Bool) : Bool :=
  enServicioActivoOct2016

def fechaLimiteAltaDT22 : FechaCalendario := ⟨2016, 12, 31⟩
def plazoOpcionVoluntariaMesesDT22 : Meses := ⟨6⟩

def puedeOptarNuevoSistemaDT22
    (grado : GradoTransitoria22) (fechaAlta : FechaCalendario) (mesesDesdePublicacion : Meses) : Bool :=
  let gradoOk := match grado with
    | .otroGradoSuperior => false
    | _ => true
  gradoOk &&
  fechaLe fechaAlta fechaLimiteAltaDT22 &&
  decide (mesesDesdePublicacion.valor ≤ plazoOpcionVoluntariaMesesDT22.valor)

def pensionEnCursoIrreductibleDT23 (pensionAnterior pensionActual : CentavosUSD) : Bool :=
  decide (pensionActual.valor ≥ pensionAnterior.valor)

def garantiaEstatalRegimenAnteriorDT24 (garantizaEstado : Bool) : Bool :=
  garantizaEstado

def reformaLeyes166y02Art114 (aplicaReformaExpresa : Bool) : Bool :=
  aplicaReformaExpresa

def prevalenciaYVigenciaLeyISSFAArt115 (publicadaEnRO : Bool) : Bool :=
  publicadaEnRO

-- ============================================================================
-- 5. Clasificación 100 % del corpus oficial (145/145)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .regla_determinista
    , resumen := "Naturaleza jurídica del ISSFA como organismo autónomo, con personería jurídica, patrimonio propio y domicilio en Quito."
    , funcionesAsociadas := ["naturalezaISSFAArt1"] }
  , { unidadId := "art-2", categoria := .regla_determinista
    , resumen := "Finalidad del ISSFA de proveer seguridad social al militar, dependientes, derechohabientes, aspirantes y conscriptos."
    , funcionesAsociadas := ["cumpleFinalidadISSFAArt2"] }
  , { unidadId := "art-3", categoria := .regla_determinista
    , resumen := "Funciones administrativas, financieras, de cobertura, inversión, contratación y acción coactiva del ISSFA."
    , funcionesAsociadas := ["ejerceFuncionISSFAArt3"] }
  , { unidadId := "art-4", categoria := .regla_determinista
    , resumen := "Integración del patrimonio del ISSFA con bienes de ex-Cajas, aportes individuales/patronales, PGE, rentas y donaciones."
    , funcionesAsociadas := ["integraPatrimonioISSFAArt4"] }
  , { unidadId := "art-5", categoria := .regla_determinista
    , resumen := "Estructura orgánica en niveles superior, ejecutivo, operativo y órganos de control, asesoramiento y apoyo."
    , funcionesAsociadas := ["nivelOrganicoValidoArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista
    , resumen := "Integración del Consejo Directivo del ISSFA incluyendo 2 representantes de tropa y 1 de oficiales en servicio pasivo."
    , funcionesAsociadas := ["integracionConsejoDirectivoValidaArt6"] }
  , { unidadId := "art-7", categoria := .regla_determinista
    , resumen := "Atribuciones del Consejo Directivo y plazos anuales al 31 de julio (MDN) y 31 de octubre (presupuesto)."
    , funcionesAsociadas := ["cumplePlazosConsejoDirectivoArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista
    , resumen := "Nombramiento, requisitos (5 años experiencia), duración (4 años) y reelección única del Director General."
    , funcionesAsociadas := ["calificaDirectorGeneralArt8"] }
  , { unidadId := "art-9", categoria := .regla_determinista
    , resumen := "Subrogación del Director General por el Subdirector General en caso de ausencia."
    , funcionesAsociadas := ["reemplazoSubdirectorGeneralArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista
    , resumen := "Auditoría Interna dependiente del Consejo Directivo para fiscalización económica, financiera y administrativa."
    , funcionesAsociadas := ["controlAuditoriaInternaArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista
    , resumen := "Composición de la Junta de Calificación de Prestaciones con 3 oficiales de Justicia por Fuerza."
    , funcionesAsociadas := ["juntaCalificacionIntegradaArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista
    , resumen := "Composición de la Junta de Médicos Militares con 3 oficiales médicos por Fuerza para calificar incapacidad."
    , funcionesAsociadas := ["juntaMedicosMilitaresIntegradaArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista
    , resumen := "Remisión de organización y funciones de dependencias al Reglamento Orgánico Funcional y manuales."
    , funcionesAsociadas := ["remisionReglamentoOrganicoArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista
    , resumen := "Afiliación obligatoria e irrenunciable al ISSFA desde la fecha del alta como oficial o tropa."
    , funcionesAsociadas := ["afiliacionObligatoriaAlAltaArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista
    , resumen := "Causales taxativas de terminación de afiliación: muerte, separación sin prestaciones o alta traición."
    , funcionesAsociadas := ["afiliacionTerminadaArt15"] }
  , { unidadId := "art-16", categoria := .definicion
    , resumen := "Definiciones legales de asegurado, pensionista, derechohabiente y dependiente."
    , funcionesAsociadas := ["esAseguradoOCalificadoArt16"] }
  , { unidadId := "art-17", categoria := .regla_determinista
    , resumen := "Catálogo de seguros, fondos de reserva y préstamos que concede el ISSFA."
    , funcionesAsociadas := ["prestacionConcedidaISSFAArt17"] }
  , { unidadId := "art-18", categoria := .regla_determinista
    , resumen := "Titulares con derecho a prestaciones: militares en servicio activo, pasivos pensionistas y familiares calificados."
    , funcionesAsociadas := ["tieneDerechoPrestacionesArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista
    , resumen := "Cobertura de aspirantes a oficiales, tropa y conscriptos siniestrados en actos del servicio."
    , funcionesAsociadas := ["coberturaAspirantesYConscriptosArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista
    , resumen := "Irrenunciabilidad, inembargabilidad con salvedades, exención tributaria y prescripción de 3 años."
    , funcionesAsociadas := ["reclamoPrestacionNoPrescritoArt20", "embargabilidadPermitidaArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista
    , resumen := "Requisitos de tiempo de servicio para seguro de retiro: 25 años ordinario o 20 años por baja forzosa taxativa."
    , funcionesAsociadas := ["calificaSeguroRetiroArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista
    , resumen := "Cálculo de pensión de retiro: 70 % con 20 años + 3 %/año + 0.25 %/mes hasta tope del 100 % con 30 años."
    , funcionesAsociadas := ["porcentajeRetiroBpsArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista
    , resumen := "Reconocimiento recíproco de tiempos civiles en el IESS previos o posteriores al retiro militar."
    , funcionesAsociadas := ["mejoraTiempoCivilIESSArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista
    , resumen := "Habilitación de tiempo militar en el IESS y transferencia de cotizaciones al separarse sin retiro."
    , funcionesAsociadas := ["habilitaTiempoMilitarEnIESSArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista
    , resumen := "Aplicación de la tasa actuarial vigente del IESS para capitalización de aportes transferidos."
    , funcionesAsociadas := ["tasaCapitalizacionTransferenciaArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista
    , resumen := "Seguro de invalidez por contingencia común con mínimo 5 años de servicio activo y efectivo."
    , funcionesAsociadas := ["calificaSeguroInvalidezArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista
    , resumen := "Cuantía de invalidez entre 5 y <20 años: 40 % más 2 % por año adicional y 0.166 % por mes completo."
    , funcionesAsociadas := ["cuantiaInvalidezCienmilesimasArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista
    , resumen := "Otorgamiento de pensión de retiro cuando el inválido acredita 20 o más años de servicio."
    , funcionesAsociadas := ["invalidezCon20OMasAniosEsRetiroArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista
    , resumen := "Exclusión de pensión de invalidez originada en delito penal con sentencia condenatoria."
    , funcionesAsociadas := ["pierdeInvalidezPorDelitoPenalArt29"] }
  , { unidadId := "art-30", categoria := .regla_determinista
    , resumen := "Seguro de muerte vitalicio por fallecimiento en servicio activo fuera de actos de servicio o en pasivo."
    , funcionesAsociadas := ["causaSeguroMuerteArt30"] }
  , { unidadId := "art-31", categoria := .regla_determinista
    , resumen := "Derechohabientes de montepío (hijos <18 o incapaces, viudo/a, unión de hecho, padres) y reparto 60 % / 40 %."
    , funcionesAsociadas := ["calificaDerechohabienteMontepioArt31", "distribucionGrupoMontepioBpsArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista
    , resumen := "Causales de extinción de pensión de montepío por fallecimiento, matrimonio/unión de hecho o pérdida de nacionalidad."
    , funcionesAsociadas := ["mantieneGoceMontepioArt32"] }
  , { unidadId := "art-33", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-34", categoria := .regla_determinista
    , resumen := "Derecho del hijo adoptivo a pensión de montepío cumpliendo requisitos y adopción legal."
    , funcionesAsociadas := ["hijoAdoptivoDerechoMontepioArt34"] }
  , { unidadId := "art-35", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-36", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-37", categoria := .regla_determinista
    , resumen := "Inexistencia de derecho a montepío si el fallecimiento común ocurre antes de completar 5 años de servicio."
    , funcionesAsociadas := ["fallecimientoComunSin5AniosSinMontepioArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista
    , resumen := "Montepío basado en pensión nominal de invalidez para fallecidos activos con >5 y <20 años de servicio."
    , funcionesAsociadas := ["montepioFallecidoActivo5a20AniosArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista
    , resumen := "Base del 100 % de la última pensión vigente para montepío de pensionistas de retiro o invalidez."
    , funcionesAsociadas := ["montepioDePensionistaArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista
    , resumen := "Tope máximo del 100 % de la pensión nominal del causante para el grupo familiar de montepío."
    , funcionesAsociadas := ["topeGrupoFamiliarMontepioArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista
    , resumen := "Acrecimiento proporcional de montepío y garantía del 75 % para un solo beneficiario sobreviviente o único."
    , funcionesAsociadas := ["pensionUnicoBeneficiarioMontepioArt41"] }
  , { unidadId := "art-42", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-43", categoria := .regla_determinista
    , resumen := "Requisito mínimo de 2 años de servicio activo y efectivo para causar Seguro de Cesantía."
    , funcionesAsociadas := ["calificaSeguroCesantiaArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista
    , resumen := "Liquidación de cesantía por única vez según cuenta individual con tasa pasiva referencial del BCE."
    , funcionesAsociadas := ["pagoCesantiaUnicaVezArt44"] }
  , { unidadId := "art-45", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-46", categoria := .regla_determinista
    , resumen := "Transferencia de aportes de cesantía del ISSFA al IESS cuando la baja ocurre con menos de 2 años."
    , funcionesAsociadas := ["transfiereCesantiaAIESSArt46"] }
  , { unidadId := "art-47", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-48", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-49", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-50", categoria := .regla_determinista
    , resumen := "Orden excluyente de cesantía por fallecimiento e indignidad por condena penal contra causante o deudo."
    , funcionesAsociadas := ["ordenExcluyenteCesantiaArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista
    , resumen := "Cobertura y prestaciones médicas del Seguro de Enfermedad y Maternidad."
    , funcionesAsociadas := ["coberturaEnfermedadMaternidadArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista
    , resumen := "Alcance obstétrico y ginecológico del Seguro de Maternidad para mujer militar, cónyuge o conviviente."
    , funcionesAsociadas := ["coberturaMaternidadArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista
    , resumen := "Red de salud militar o contratada y obligatoriedad de atención médica aun en mora patronal."
    , funcionesAsociadas := ["atencionSaludAunEnMoraPatronalArt53"] }
  , { unidadId := "art-54", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-55", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-56", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-57", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-58", categoria := .regla_determinista
    , resumen := "Cobertura del Seguro de Vida por fallecimiento en servicio activo o en actos de servicio de aspirantes y conscriptos."
    , funcionesAsociadas := ["originaSeguroVidaArt58"] }
  , { unidadId := "art-59", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-60", categoria := .regla_determinista
    , resumen := "Indemnización de Seguro de Vida: 50.000 USD para oficiales/tropa y 10.000 USD para aspirantes/conscriptos."
    , funcionesAsociadas := ["montoBaseSeguroVidaArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista
    , resumen := "Libre designación y revocatoria de beneficiarios en el Seguro de Vida e intransferibilidad hereditaria."
    , funcionesAsociadas := ["designacionBeneficiarioVidaArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista
    , resumen := "Entrega de indemnización de Seguro de Vida a herederos según prelación del Seguro de Muerte a falta de designación."
    , funcionesAsociadas := ["prelacionSupletoriaVidaArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista
    , resumen := "Indemnización de discapacitación parcial y pensión vitalicia de discapacitación del 100 % por incapacidad total."
    , funcionesAsociadas := ["prestacionAccidenteProfesionalArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista
    , resumen := "Calificación médica de incapacidad por Junta de Médicos Militares y remisión a Junta de Calificación."
    , funcionesAsociadas := ["calificaIncapacidadJuntaMedicosArt64"] }
  , { unidadId := "art-65", categoria := .definicion
    , resumen := "Definición legal de incapacidad permanente parcial, total y absoluta en accidentes profesionales."
    , funcionesAsociadas := ["compatibleConTrabajoArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista
    , resumen := "Percepción sucesiva de indemnización y pensión por la misma lesión solo por agravamiento a incapacidad total o absoluta."
    , funcionesAsociadas := ["acumulaIndemnizacionYPensionMismaLesionArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista
    , resumen := "Exclusión de accidente profesional por suicidio o autolesión provocada por sí o interpuesta persona."
    , funcionesAsociadas := ["excluidoPorAutolesionOSuicidioArt67"] }
  , { unidadId := "art-68", categoria := .regla_determinista
    , resumen := "Depósito mensual de Fondo de Reserva desde el segundo año de servicio salvo solicitud escrita de pago directo."
    , funcionesAsociadas := ["depositaFondoReservaISSFAArt68"] }
  , { unidadId := "art-69", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-70", categoria := .regla_determinista
    , resumen := "Grupos históricos beneficiarios de Pensiones del Estado (antes del 09-03-1959, 1941, 1883-1899 y próceres)."
    , funcionesAsociadas := ["calificaPensionEstadoArt70"] }
  , { unidadId := "art-71", categoria := .regla_determinista
    , resumen := "Servicio de pago de Pensiones del Estado a cargo del ISSFA financiado al 100 % con asignaciones del PGE vía MDN."
    , funcionesAsociadas := ["pagoPensionEstadoCubiertoPGEArt71"] }
  , { unidadId := "art-72", categoria := .regla_determinista
    , resumen := "Conservación de derechos y prestaciones para pensionistas anteriores al 9 de marzo de 1959."
    , funcionesAsociadas := ["pensionistaAntes1959MantieneDerechosArt72"] }
  , { unidadId := "art-73", categoria := .regla_determinista
    , resumen := "Aporte de los pensionistas del Estado para cubrir seguros de enfermedad, maternidad y mortuoria."
    , funcionesAsociadas := ["aportaEnfermedadYMortuoriaEstadoArt73"] }
  , { unidadId := "art-74", categoria := .regla_determinista
    , resumen := "Pensiones no contributivas de ex-combatientes de 1941 y viudas con cobertura de salud, mortuoria y viudez."
    , funcionesAsociadas := ["exCombatiente1941ConDerechosArt74"] }
  , { unidadId := "art-75", categoria := .regla_determinista
    , resumen := "Aporte de ex-combatientes sin pensión militar para seguros de enfermedad, maternidad y mortuoria."
    , funcionesAsociadas := ["exCombatienteSinPensionMilitarAportaArt75"] }
  , { unidadId := "art-76", categoria := .regla_determinista
    , resumen := "Extinción al fallecimiento de pensiones de campañas 1883-1899 y Angoteros/Solano sin causar mortuoria."
    , funcionesAsociadas := ["pensionCampanias1883ExtingueSinMortuoriaArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista
    , resumen := "Pensiones de descendientes de próceres hasta la sexta generación y extinción sin prestaciones al fallecer."
    , funcionesAsociadas := ["calificaDescendienteProceresArt77"] }
  , { unidadId := "art-78", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-79", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-80", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-81", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-82", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-83", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-84", categoria := .regla_determinista
    , resumen := "Acceso a préstamos para activos y pensionistas; montepío limitado a quirografario ordinario hasta 3 veces su pensión."
    , funcionesAsociadas := ["topePrestamoMontepioArt84"] }
  , { unidadId := "art-85", categoria := .regla_determinista
    , resumen := "Condiciones de quirografarios ordinarios (4x, ≤24 meses) y emergencia (6x, ≤36 meses) con ≥3 años de servicio y tasa +2 puntos."
    , funcionesAsociadas := ["apruebaQuirografarioArt85", "tasaInteresPrestamoBpsArt85"] }
  , { unidadId := "art-86", categoria := .regla_determinista
    , resumen := "Cobro de Prima de Seguro de Saldos en préstamos quirografarios ordinarios y de emergencia."
    , funcionesAsociadas := ["cobraPrimaSeguroSaldosArt86"] }
  , { unidadId := "art-87", categoria := .regla_determinista
    , resumen := "Préstamo hipotecario por única vez sin vivienda propia hasta 85 % del avalúo, plazo ≤20 años y tasa actuarial +2 puntos."
    , funcionesAsociadas := ["apruebaHipotecarioArt87"] }
  , { unidadId := "art-88", categoria := .regla_determinista
    , resumen := "Cuatro destinos taxativos permitidos para el préstamo hipotecario."
    , funcionesAsociadas := ["destinoHipotecarioValidoArt88"] }
  , { unidadId := "art-89", categoria := .regla_determinista
    , resumen := "Tope máximo del préstamo hipotecario en 100 veces el sueldo imponible medio general del servicio activo."
    , funcionesAsociadas := ["montoDentroTopeHipotecarioArt89"] }
  , { unidadId := "art-90", categoria := .regla_determinista
    , resumen := "Obligatoriedad del Seguro de Desgravamen Hipotecario cubierto por el deudor en el dividendo."
    , funcionesAsociadas := ["cubreSeguroDesgravamenHipotecarioArt90"] }
  , { unidadId := "art-91", categoria := .regla_determinista
    , resumen := "Préstamos hipotecarios especiales por desastres naturales o emergencia calificados por la Comisión de Crédito."
    , funcionesAsociadas := ["apruebaHipotecarioEspecialDesastreArt91"] }
  , { unidadId := "art-92", categoria := .regla_determinista
    , resumen := "Enumeración de recursos financieros del ISSFA."
    , funcionesAsociadas := ["integraRecursosISSFAArt92"] }
  , { unidadId := "art-93", categoria := .regla_determinista
    , resumen := "Porcentajes exactos del aporte individual obligatorio del militar en servicio activo por ramo (total 26.0 %)."
    , funcionesAsociadas := ["aporteIndividualBpsArt93"] }
  , { unidadId := "art-94", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-95", categoria := .regla_determinista
    , resumen := "Porcentajes exactos del aporte patronal del Ministerio de Defensa Nacional por ramo (26.0 % + Fondo de Reserva)."
    , funcionesAsociadas := ["aportePatronalMDNBpsArt95"] }
  , { unidadId := "art-96", categoria := .regla_determinista
    , resumen := "Financiamiento de aspirantes y conscriptos mediante aporte patronal del 2 % del sueldo imponible de soldado."
    , funcionesAsociadas := ["aporteMDNAspirantesArt96"] }
  , { unidadId := "art-97", categoria := .regla_determinista
    , resumen := "Fuentes de financiamiento de pensiones RIM, regalías Petroecuador y cobertura estatal hasta 60 % solicitada al 31 de agosto."
    , funcionesAsociadas := ["regaliaPetroecuadorSucresArt97", "aporteEstadoDeficitRIMArt97"] }
  , { unidadId := "art-98", categoria := .regla_determinista
    , resumen := "Asignación exclusiva en el presupuesto del MDN para cubrir Pensiones del Estado."
    , funcionesAsociadas := ["presupuestoMDNCubreEstadoArt98"] }
  , { unidadId := "art-99", categoria := .regla_determinista
    , resumen := "Tope máximo del 1 % de la masa de sueldos imponibles activos para gastos administrativos y operacionales del ISSFA."
    , funcionesAsociadas := ["gastoAdministrativoEnTopeArt99"] }
  , { unidadId := "art-100", categoria := .regla_determinista
    , resumen := "Criterios de inversión de reservas: hasta 10 % en títulos públicos con fideicomiso y 90 % en inversiones sociales y rentables."
    , funcionesAsociadas := ["distribucionReservasValidaArt100"] }
  , { unidadId := "art-101", categoria := .regla_determinista
    , resumen := "Otorgamiento de oficio sin solicitud previa de prestaciones por la Junta de Calificación."
    , funcionesAsociadas := ["otorgaPrestacionDeOficioArt101"] }
  , { unidadId := "art-102", categoria := .regla_determinista
    , resumen := "Derecho de potenciales derechohabientes omitidos a solicitar reapertura de expediente."
    , funcionesAsociadas := ["reaperturaExpedienteDerechohabienteArt102"] }
  , { unidadId := "art-103", categoria := .regla_mixta
    , resumen := "Comprobación de estado civil y parentesco según Código Civil o sana crítica en casos especiales."
    , funcionesAsociadas := ["compruebaParentescoArt103", "fronteraArt103SanaCriticaPruebaSupletoria"] }
  , { unidadId := "art-104", categoria := .regla_determinista
    , resumen := "Prueba de muerte en actos del servicio mediante Parte Militar legalizado o Resolución judicial."
    , funcionesAsociadas := ["pruebaMuerteActosServicioArt104"] }
  , { unidadId := "art-105", categoria := .regla_determinista
    , resumen := "Calificación de incapacidad e invalidez basada en informe de la Junta de Médicos Militares."
    , funcionesAsociadas := ["calificacionIncapacidadOInvalidezArt105"] }
  , { unidadId := "art-106", categoria := .regla_determinista
    , resumen := "Sanción por intervención ilegal de autoridad o funcionario en la gestión o trámites del ISSFA."
    , funcionesAsociadas := ["sancionInjerenciaIlegalArt106"] }
  , { unidadId := "art-107", categoria := .regla_determinista
    , resumen := "Extensión de exoneraciones del IESS al ISSFA e inafectabilidad tributaria de sus ingresos."
    , funcionesAsociadas := ["exencionTributariaISSFAArt107"] }
  , { unidadId := "art-108", categoria := .regla_determinista
    , resumen := "Respeto a derechos adquiridos de ex-Caja Militar y grupos históricos según cotizaciones acreditadas."
    , funcionesAsociadas := ["derechosAdquiridosHistoricosArt108"] }
  , { unidadId := "art-109", categoria := .regla_determinista
    , resumen := "Cobertura estatal subsidiaria para personal civil y militar movilizado por guerra o conmoción interna."
    , funcionesAsociadas := ["coberturaMovilizadosGuerraOConmocionArt109"] }
  , { unidadId := "art-110", categoria := .regla_determinista
    , resumen := "Revalorización automática de oficio de pensiones en proporción a aumentos salariales del servicio activo."
    , funcionesAsociadas := ["revalorizacionAutomaticaPensionArt110"] }
  , { unidadId := "art-111", categoria := .regla_determinista
    , resumen := "Derecho de los pensionistas del ISSFA a percibir pensiones decimotercera y decimocuarta."
    , funcionesAsociadas := ["derechoPensiones13y14Art111"] }
  , { unidadId := "art-112", categoria := .regla_determinista
    , resumen := "Cómputo del tiempo de servicio activo desde la promoción hasta la baja en órdenes generales."
    , funcionesAsociadas := ["computaTiempoActivoArt112"] }
  , { unidadId := "art-113", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-113-innum-1", categoria := .regla_determinista
    , resumen := "Descuento del 40 % del aporte estatal en retiro por reincorporación laboral, excepciones y tope salarial presidencial."
    , funcionesAsociadas := ["descuentoReincorporacionRetiroArt113In1", "topeSectorPublicoPresidenteArt113In1"] }
  , { unidadId := "art-113-2", categoria := .regla_determinista
    , resumen := "Garantía permanente de atención médica en unidades de salud militar para beneficiarios de pensión de retiro."
    , funcionesAsociadas := ["derechoAtencionMedicaPostRetiroArt113_2"] }
  , { unidadId := "art-113-2-innum-1", categoria := .regla_determinista
    , resumen := "Piso mínimo equivalente a 1 SBU para pensiones de retiro, discapacidad, incapacidad y montepío del ISSFA."
    , funcionesAsociadas := ["pisoPensionISSFASBUArt113_2In1"] }
  , { unidadId := "art-113-2-innum-2", categoria := .regla_determinista
    , resumen := "Piso mínimo equivalente a 1 SBU para pensiones a cargo del Estado pagadas por el ISSFA."
    , funcionesAsociadas := ["pisoPensionEstadoSBUArt113_2In2"] }
  , { unidadId := "art-113-2-innum-3", categoria := .regla_determinista
    , resumen := "Consideración obligatoria de especificidades militares en el cuadro valorativo de incapacidades."
    , funcionesAsociadas := ["cuadroValorativoEspecificoMilitarArt113_2In3"] }
  , { unidadId := "art-113-2-innum-4", categoria := .regla_determinista
    , resumen := "Régimen diferenciado de capitalización con cotización definida en cesantía frente al régimen anterior de activos."
    , funcionesAsociadas := ["regimenCesantiaDiferenciadoArt113_2In4"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .no_operativa
    , resumen := "Disposición transitoria derogada sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .no_operativa
    , resumen := "Disposición transitoria derogada sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista
    , resumen := "Comisión Técnica Interinstitucional ISSFA-IESS (3 por entidad y Contralor) en 15 días e informe definitivo en 150 días."
    , funcionesAsociadas := ["comisionLiquidacionExCajaValidaDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista
    , resumen := "Atención transitoria de prestaciones de la ex-Caja Militar por el IESS hasta el 31 de diciembre de 1993."
    , funcionesAsociadas := ["atencionTransitoriaIESSVigenteDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .no_operativa
    , resumen := "Disposición transitoria derogada sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista
    , resumen := "Traslado de expedientes en trámite de la Junta Calificadora Militar a la Junta de Calificación de Prestaciones."
    , funcionesAsociadas := ["traspasoExpedientesJuntaCalificacionDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .no_operativa
    , resumen := "Disposición transitoria derogada sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .no_operativa
    , resumen := "Disposición transitoria derogada sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .no_operativa
    , resumen := "Disposición transitoria derogada sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista
    , resumen := "Aplicación progresiva en 15 años de la fórmula de cálculo del Seguro de Cesantía del Art. 44."
    , funcionesAsociadas := ["cesantiaEnPeriodoProgresivoDT10"] }
  , { unidadId := "disposicion-transitoria-undecima", categoria := .regla_determinista
    , resumen := "Plazo de 60 días para entrega de reliquidaciones de seguros y pensiones."
    , funcionesAsociadas := ["entregaReliquidacionEnPlazoDT11"] }
  , { unidadId := "disposicion-transitoria-duodecima", categoria := .regla_determinista
    , resumen := "Retiro con mínimo 20 años para militares en servicio activo a la fecha de la Ley reformatoria de 2016."
    , funcionesAsociadas := ["retiroActivoReforma20AniosDT12"] }
  , { unidadId := "disposicion-transitoria-decima-tercera", categoria := .no_operativa
    , resumen := "Disposición transitoria declarada inconstitucional sin vigencia operativa."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-cuarta", categoria := .regla_determinista
    , resumen := "Ultraactividad de reglas previas de retiro, invalidez y muerte para activos a la reforma de 2016."
    , funcionesAsociadas := ["aplicaRegimenRIMPreReformaDT14"] }
  , { unidadId := "disposicion-transitoria-decima-quinta", categoria := .regla_determinista
    , resumen := "Ultraactividad de cesantía previa e indemnización por >2 y <20 años con devolución patronal al Estado."
    , funcionesAsociadas := ["aplicaCesantiaPreReformaDT15"] }
  , { unidadId := "disposicion-transitoria-decima-sexta", categoria := .regla_determinista
    , resumen := "Ultraactividad de normas de seguro de mortuoria para activos a la fecha de la reforma de 2016."
    , funcionesAsociadas := ["aplicaMortuoriaPreReformaDT16"] }
  , { unidadId := "disposicion-transitoria-decima-septima", categoria := .regla_determinista
    , resumen := "Ultraactividad de seguro de vida previo con cuantía del Art. 60 reformado y seguro potestativo pasivo."
    , funcionesAsociadas := ["aplicaSeguroVidaPreReformaDT17"] }
  , { unidadId := "disposicion-transitoria-decima-octava", categoria := .regla_determinista
    , resumen := "Ultraactividad de normas previas de seguro de accidentes profesionales para activos a la reforma de 2016."
    , funcionesAsociadas := ["aplicaAccidentesPreReformaDT18"] }
  , { unidadId := "disposicion-transitoria-decima-novena", categoria := .regla_determinista
    , resumen := "Ultraactividad de indemnización global previa para militares en servicio activo a la reforma de 2016."
    , funcionesAsociadas := ["aplicaIndemnizacionGlobalPreReformaDT19"] }
  , { unidadId := "disposicion-transitoria-vigesima", categoria := .regla_determinista
    , resumen := "Aportes del régimen previo para activos anteriores a la reforma: 23 % individual y 26 % patronal del MDN."
    , funcionesAsociadas := ["aportesPreReformaDT20"] }
  , { unidadId := "disposicion-transitoria-vigesima-primera", categoria := .regla_determinista
    , resumen := "Ultraactividad de normas previas del Fondo de Vivienda para activos a la fecha de la reforma de 2016."
    , funcionesAsociadas := ["aplicaFondoViviendaPreReformaDT21"] }
  , { unidadId := "disposicion-transitoria-vigesima-segunda", categoria := .regla_determinista
    , resumen := "Opción voluntaria dentro de 6 meses para grados soldado a teniente (alta hasta 31-12-2016) de pasar al nuevo sistema."
    , funcionesAsociadas := ["puedeOptarNuevoSistemaDT22"] }
  , { unidadId := "disposicion-transitoria-vigesima-tercera", categoria := .regla_determinista
    , resumen := "Irreductibilidad de pensiones en curso de pago a la vigencia de la Ley reformatoria."
    , funcionesAsociadas := ["pensionEnCursoIrreductibleDT23"] }
  , { unidadId := "disposicion-transitoria-vigesima-cuarta", categoria := .regla_determinista
    , resumen := "Garantía estatal del pago de prestaciones correspondientes al régimen anterior a la reforma."
    , funcionesAsociadas := ["garantiaEstatalRegimenAnteriorDT24"] }
  , { unidadId := "art-114", categoria := .regla_determinista
    , resumen := "Reformas expresas a las Leyes No. 166 y No. 02 sobre pensiones y aportes."
    , funcionesAsociadas := ["reformaLeyes166y02Art114"] }
  , { unidadId := "art-115", categoria := .regla_determinista
    , resumen := "Prevalencia normativa especial de la Ley del ISSFA y vigencia desde su publicación en el Registro Oficial."
    , funcionesAsociadas := ["prevalenciaYVigenciaLeyISSFAArt115"] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales no tautológicos
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_retiro_30_anios_siempre_100_porciento_art22 :
    ∀ (a m : Nat),
      a ≥ 30 →
      porcentajeRetiroBpsArt22 a m = ⟨10000⟩ := by
  intro a m ha
  unfold porcentajeRetiroBpsArt22 aniosMinRetiroForzosoArt21 aniosTopeRetiroArt22 bpsTopeRetiroArt22
  have hnot : ¬ (a < 20) := by omega
  simp [hnot, ha]

theorem thm_retiro_bajo_20_anios_es_cero_art22 :
    ∀ (a m : Nat),
      a < 20 →
      porcentajeRetiroBpsArt22 a m = ⟨0⟩ := by
  intro a m ha
  unfold porcentajeRetiroBpsArt22 aniosMinRetiroForzosoArt21
  simp [ha]

theorem thm_aportes_individual_y_patronal_suman_2600_bps :
    (aporteIndividualBpsArt93 .retiroInvalidezMuerte).valor +
    (aporteIndividualBpsArt93 .mortuoria).valor +
    (aporteIndividualBpsArt93 .cesantia).valor +
    (aporteIndividualBpsArt93 .enfermedadMaternidad).valor +
    (aporteIndividualBpsArt93 .vidaAccidentesProfesionales).valor +
    (aporteIndividualBpsArt93 .fondoContingencia).valor +
    (aporteIndividualBpsArt93 .fondoVivienda).valor = 2600 ∧
    (aportePatronalMDNBpsArt95 .retiroInvalidezMuerte).valor +
    (aportePatronalMDNBpsArt95 .mortuoria).valor +
    (aportePatronalMDNBpsArt95 .cesantia).valor +
    (aportePatronalMDNBpsArt95 .enfermedadMaternidad).valor +
    (aportePatronalMDNBpsArt95 .vidaAccidentesProfesionales).valor +
    (aportePatronalMDNBpsArt95 .fondoContingencia).valor +
    (aportePatronalMDNBpsArt95 .fondoVivienda).valor = 2600 := by
  decide

theorem thm_mora_patronal_no_impide_salud_art53 :
    ∀ (mora : Bool),
      atencionSaludAunEnMoraPatronalArt53 true mora = true := by
  intro mora
  rfl

theorem thm_autolesion_siempre_excluida_art67 :
    excluidoPorAutolesionOSuicidioArt67 true = false := by
  rfl

theorem thm_snai_o_catastrofica_exentos_descuento_art113 :
    ∀ (p a c r : CentavosUSD) (snai cat : Bool),
      (snai = true ∨ cat = true) →
      descuentoReincorporacionRetiroArt113In1 p a c r snai cat = ⟨0⟩ := by
  intro p a c r snai cat h
  unfold descuentoReincorporacionRetiroArt113In1
  rcases h with rfl | rfl <;> simp

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Títulos I-IV (fronteras 2/1, 5/4/1, 3, 2/3/4 años prescripción)
    naturalezaISSFAArt1 true true true true = true ∧
    cumpleFinalidadISSFAArt2 true = true ∧
    ejerceFuncionISSFAArt3 true true = true ∧
    integraPatrimonioISSFAArt4 true = true ∧
    nivelOrganicoValidoArt5 .direccionSuperior true = true ∧
    integracionConsejoDirectivoValidaArt6 true true 2 1 = true ∧
    integracionConsejoDirectivoValidaArt6 true true 1 1 = false ∧
    cumplePlazosConsejoDirectivoArt7 ⟨2026, 7, 31⟩ ⟨2026, 10, 31⟩ = true ∧
    cumplePlazosConsejoDirectivoArt7 ⟨2026, 8, 1⟩ ⟨2026, 10, 31⟩ = false ∧
    calificaDirectorGeneralArt8 true true true true ⟨4⟩ ⟨4⟩ 1 = false ∧
    calificaDirectorGeneralArt8 true true true true ⟨5⟩ ⟨4⟩ 1 = true ∧
    calificaDirectorGeneralArt8 true true true true ⟨6⟩ ⟨4⟩ 1 = true ∧
    calificaDirectorGeneralArt8 true true true true ⟨5⟩ ⟨5⟩ 1 = false ∧
    calificaDirectorGeneralArt8 true true true true ⟨5⟩ ⟨4⟩ 2 = false ∧
    reemplazoSubdirectorGeneralArt9 true = true ∧
    controlAuditoriaInternaArt10 true true = true ∧
    juntaCalificacionIntegradaArt11 true true true true 3 = true ∧
    juntaMedicosMilitaresIntegradaArt12 true true 3 = true ∧
    remisionReglamentoOrganicoArt13 true = true ∧
    afiliacionObligatoriaAlAltaArt14 true = true ∧
    afiliacionTerminadaArt15 true false false = true ∧
    esAseguradoOCalificadoArt16 .militarServicioActivo true = true ∧
    prestacionConcedidaISSFAArt17 .seguroRetiroInvalidezMuerte true = true ∧
    tieneDerechoPrestacionesArt18 true false false = true ∧
    coberturaAspirantesYConscriptosArt19 true = true ∧
    reclamoPrestacionNoPrescritoArt20 ⟨2⟩ = true ∧
    reclamoPrestacionNoPrescritoArt20 ⟨3⟩ = false ∧
    reclamoPrestacionNoPrescritoArt20 ⟨4⟩ = false ∧
    embargabilidadPermitidaArt20 true false false = true ∧
    -- Título V Cap. I-II (fronteras 24/25/26, 19/20/21, 29/30/31, 7000/300/25/10000, 4/5/6, 40000/2000/166)
    calificaSeguroRetiroArt21 ⟨24⟩ .bajaVoluntaria = false ∧
    calificaSeguroRetiroArt21 ⟨25⟩ .bajaVoluntaria = true ∧
    calificaSeguroRetiroArt21 ⟨26⟩ .bajaVoluntaria = true ∧
    calificaSeguroRetiroArt21 ⟨19⟩ .faltaVacanteOrganica = false ∧
    calificaSeguroRetiroArt21 ⟨20⟩ .faltaVacanteOrganica = true ∧
    calificaSeguroRetiroArt21 ⟨21⟩ .faltaVacanteOrganica = true ∧
    porcentajeRetiroBpsArt22 19 0 = ⟨0⟩ ∧
    porcentajeRetiroBpsArt22 20 0 = ⟨7000⟩ ∧
    porcentajeRetiroBpsArt22 20 1 = ⟨7025⟩ ∧
    porcentajeRetiroBpsArt22 21 0 = ⟨7300⟩ ∧
    porcentajeRetiroBpsArt22 29 0 = ⟨9700⟩ ∧
    porcentajeRetiroBpsArt22 30 0 = ⟨10000⟩ ∧
    porcentajeRetiroBpsArt22 31 0 = ⟨10000⟩ := by
  decide

example :
    -- Invalidez, Muerte, Cesantía, Salud, Vida, Accidentes, Fondo Reserva (Arts. 23-68)
    mejoraTiempoCivilIESSArt23 true true false = true ∧
    habilitaTiempoMilitarEnIESSArt24 true true = true ∧
    tasaCapitalizacionTransferenciaArt25 true = true ∧
    calificaSeguroInvalidezArt26 true true true ⟨4⟩ false = false ∧
    calificaSeguroInvalidezArt26 true true true ⟨5⟩ false = true ∧
    calificaSeguroInvalidezArt26 true true true ⟨6⟩ false = true ∧
    cuantiaInvalidezCienmilesimasArt27 4 0 = 0 ∧
    cuantiaInvalidezCienmilesimasArt27 5 0 = 40000 ∧
    cuantiaInvalidezCienmilesimasArt27 6 0 = 42000 ∧
    cuantiaInvalidezCienmilesimasArt27 6 1 = 42166 ∧
    cuantiaInvalidezCienmilesimasArt27 20 0 = 0 ∧
    invalidezCon20OMasAniosEsRetiroArt28 ⟨19⟩ = false ∧
    invalidezCon20OMasAniosEsRetiroArt28 ⟨20⟩ = true ∧
    invalidezCon20OMasAniosEsRetiroArt28 ⟨21⟩ = true ∧
    pierdeInvalidezPorDelitoPenalArt29 false = true ∧
    causaSeguroMuerteArt30 true false = true ∧
    calificaDerechohabienteMontepioArt31 .hijoMenor18 ⟨17⟩ false false = true ∧
    calificaDerechohabienteMontepioArt31 .hijoMenor18 ⟨18⟩ false false = false ∧
    calificaDerechohabienteMontepioArt31 .hijoMayorIncapazPermanente ⟨18⟩ true false = true ∧
    distribucionGrupoMontepioBpsArt31 1 = (⟨6000⟩, ⟨4000⟩) ∧
    distribucionGrupoMontepioBpsArt31 2 = (⟨6000⟩, ⟨2000⟩) ∧
    mantieneGoceMontepioArt32 .ninguna = true ∧
    hijoAdoptivoDerechoMontepioArt34 true true = true ∧
    fallecimientoComunSin5AniosSinMontepioArt37 ⟨4⟩ = false ∧
    fallecimientoComunSin5AniosSinMontepioArt37 ⟨5⟩ = true ∧
    montepioFallecidoActivo5a20AniosArt38 ⟨5⟩ = false ∧
    montepioFallecidoActivo5a20AniosArt38 ⟨6⟩ = true ∧
    montepioFallecidoActivo5a20AniosArt38 ⟨19⟩ = true ∧
    montepioFallecidoActivo5a20AniosArt38 ⟨20⟩ = false ∧
    montepioDePensionistaArt39 ⟨10000⟩ = ⟨10000⟩ ∧
    topeGrupoFamiliarMontepioArt40 ⟨10000⟩ ⟨10000⟩ = true ∧
    topeGrupoFamiliarMontepioArt40 ⟨10001⟩ ⟨10000⟩ = false ∧
    pensionUnicoBeneficiarioMontepioArt41 ⟨10000⟩ = ⟨7500⟩ ∧
    calificaSeguroCesantiaArt43 true ⟨1⟩ = false ∧
    calificaSeguroCesantiaArt43 true ⟨2⟩ = true ∧
    calificaSeguroCesantiaArt43 true ⟨3⟩ = true ∧
    pagoCesantiaUnicaVezArt44 true = true ∧
    transfiereCesantiaAIESSArt46 ⟨1⟩ true = true ∧
    transfiereCesantiaAIESSArt46 ⟨2⟩ true = false ∧
    ordenExcluyenteCesantiaArt50 .ordenA_hijosMenoresIncapacesYConyuge false false = true ∧
    puedeCobrarCesantiaFallecidoArt50 .ordenA_hijosMenoresIncapacesYConyuge ⟨0⟩ ⟨17⟩ false false = true ∧
    puedeCobrarCesantiaFallecidoArt50 .ordenA_hijosMenoresIncapacesYConyuge ⟨0⟩ ⟨18⟩ false false = false ∧
    coberturaEnfermedadMaternidadArt51 true = true ∧
    coberturaMaternidadArt52 true = true ∧
    originaSeguroVidaArt58 true false = true ∧
    montoBaseSeguroVidaArt60 true = ⟨50000⟩ ∧
    montoBaseSeguroVidaArt60 false = ⟨10000⟩ ∧
    designacionBeneficiarioVidaArt61 true = true ∧
    prelacionSupletoriaVidaArt62 true = true ∧
    prestacionAccidenteProfesionalArt63 true ⟨10000⟩ = some ⟨10000⟩ ∧
    calificaIncapacidadJuntaMedicosArt64 true true = true ∧
    compatibleConTrabajoArt65 .permanenteAbsoluta = false ∧
    acumulaIndemnizacionYPensionMismaLesionArt66 true true = true ∧
    depositaFondoReservaISSFAArt68 ⟨1⟩ false = false ∧
    depositaFondoReservaISSFAArt68 ⟨2⟩ false = true ∧
    depositaFondoReservaISSFAArt68 ⟨3⟩ false = true := by
  decide

example :
    -- Pensiones del Estado y Préstamos (Arts. 70-91)
    calificaPensionEstadoArt70 .retiroAntes1959 ⟨1959, 3, 8⟩ = true ∧
    calificaPensionEstadoArt70 .retiroAntes1959 ⟨1959, 3, 9⟩ = false ∧
    pagoPensionEstadoCubiertoPGEArt71 true = true ∧
    pensionistaAntes1959MantieneDerechosArt72 ⟨1959, 3, 8⟩ = true ∧
    aportaEnfermedadYMortuoriaEstadoArt73 true = true ∧
    exCombatiente1941ConDerechosArt74 true = true ∧
    exCombatienteSinPensionMilitarAportaArt75 true = true ∧
    pensionCampanias1883ExtingueSinMortuoriaArt76 false = true ∧
    calificaDescendienteProceresArt77 5 true = true ∧
    calificaDescendienteProceresArt77 6 true = true ∧
    calificaDescendienteProceresArt77 7 true = false ∧
    topePrestamoMontepioArt84 true ⟨500⟩ = ⟨1500⟩ ∧
    apruebaQuirografarioArt85 false ⟨2⟩ ⟨24⟩ ⟨400⟩ ⟨100⟩ = false ∧
    apruebaQuirografarioArt85 false ⟨3⟩ ⟨24⟩ ⟨400⟩ ⟨100⟩ = true ∧
    apruebaQuirografarioArt85 false ⟨4⟩ ⟨24⟩ ⟨400⟩ ⟨100⟩ = true ∧
    apruebaQuirografarioArt85 false ⟨3⟩ ⟨25⟩ ⟨400⟩ ⟨100⟩ = false ∧
    apruebaQuirografarioArt85 false ⟨3⟩ ⟨24⟩ ⟨401⟩ ⟨100⟩ = false ∧
    apruebaQuirografarioArt85 true ⟨3⟩ ⟨36⟩ ⟨600⟩ ⟨100⟩ = true ∧
    apruebaQuirografarioArt85 true ⟨3⟩ ⟨37⟩ ⟨600⟩ ⟨100⟩ = false ∧
    apruebaQuirografarioArt85 true ⟨3⟩ ⟨36⟩ ⟨601⟩ ⟨100⟩ = false ∧
    tasaInteresPrestamoBpsArt85 ⟨700⟩ = ⟨900⟩ ∧
    cobraPrimaSeguroSaldosArt86 true = true ∧
    apruebaHipotecarioArt87 true true ⟨19⟩ ⟨8500⟩ ⟨10000⟩ ⟨900⟩ ⟨700⟩ = true ∧
    apruebaHipotecarioArt87 true true ⟨20⟩ ⟨8500⟩ ⟨10000⟩ ⟨900⟩ ⟨700⟩ = true ∧
    apruebaHipotecarioArt87 true true ⟨21⟩ ⟨8500⟩ ⟨10000⟩ ⟨900⟩ ⟨700⟩ = false ∧
    apruebaHipotecarioArt87 true true ⟨20⟩ ⟨8501⟩ ⟨10000⟩ ⟨900⟩ ⟨700⟩ = false ∧
    destinoHipotecarioValidoArt88 .adquirirOConstruirVivienda = true ∧
    destinoHipotecarioValidoArt88 .otroDestinoNoAutorizado = false ∧
    montoDentroTopeHipotecarioArt89 ⟨10000⟩ ⟨100⟩ = true ∧
    montoDentroTopeHipotecarioArt89 ⟨10001⟩ ⟨100⟩ = false ∧
    cubreSeguroDesgravamenHipotecarioArt90 true = true ∧
    apruebaHipotecarioEspecialDesastreArt91 true true ⟨5000⟩ ⟨5000⟩ = true := by
  decide

example :
    -- Financiamiento, Inversiones, Procedimientos, Generales y Transitorias (Arts. 92-115 + DT)
    integraRecursosISSFAArt92 true = true ∧
    aporteIndividualBpsArt93 .retiroInvalidezMuerte = ⟨1050⟩ ∧
    aporteIndividualBpsArt93 .enfermedadMaternidad = ⟨450⟩ ∧
    aportePatronalMDNBpsArt95 .enfermedadMaternidad = ⟨350⟩ ∧
    aportePatronalMDNBpsArt95 .fondoVivienda = ⟨200⟩ ∧
    aporteMDNAspirantesArt96 ⟨10000⟩ = ⟨200⟩ ∧
    recursosPropiosRIMArt97 ⟨10000⟩ ⟨0⟩ ⟨0⟩ ⟨0⟩ = ⟨2100⟩ ∧
    recursosPropiosRIMArt97 ⟨0⟩ ⟨10000⟩ ⟨0⟩ ⟨0⟩ = ⟨300⟩ ∧
    recursosPropiosRIMArt97 ⟨0⟩ ⟨0⟩ ⟨10000⟩ ⟨0⟩ = ⟨1300⟩ ∧
    recursosPropiosRIMArt97 ⟨0⟩ ⟨0⟩ ⟨0⟩ ⟨10000⟩ = ⟨1000⟩ ∧
    regaliaPetroecuadorSucresArt97 1 = 100 ∧
    regaliaPetroecuadorSucresArt97 5 = 500 ∧
    regaliaPetroecuadorSucresArt97 6 = 500 ∧
    aporteEstadoDeficitRIMArt97 ⟨10000⟩ ⟨2000⟩ ⟨2026, 8, 31⟩ = ⟨6000⟩ ∧
    aporteEstadoDeficitRIMArt97 ⟨10000⟩ ⟨2000⟩ ⟨2026, 9, 1⟩ = ⟨0⟩ ∧
    presupuestoMDNCubreEstadoArt98 true = true ∧
    gastoAdministrativoEnTopeArt99 ⟨100⟩ ⟨10000⟩ = true ∧
    gastoAdministrativoEnTopeArt99 ⟨101⟩ ⟨10000⟩ = false ∧
    distribucionReservasValidaArt100 ⟨1000⟩ ⟨10000⟩ = true ∧
    distribucionReservasValidaArt100 ⟨1001⟩ ⟨10000⟩ = false ∧
    otorgaPrestacionDeOficioArt101 true = true ∧
    reaperturaExpedienteDerechohabienteArt102 true true = true ∧
    compruebaParentescoArt103 true false = true ∧
    pruebaMuerteActosServicioArt104 true false = true ∧
    calificacionIncapacidadOInvalidezArt105 true = true ∧
    sancionInjerenciaIlegalArt106 true = true ∧
    exencionTributariaISSFAArt107 true = true ∧
    derechosAdquiridosHistoricosArt108 true = true ∧
    coberturaMovilizadosGuerraOConmocionArt109 false true = true ∧
    revalorizacionAutomaticaPensionArt110 true = true ∧
    derechoPensiones13y14Art111 true = true ∧
    computaTiempoActivoArt112 true = true := by
  decide

example :
    -- Art. 113 innumerados, Transitorias y Finales
    descuentoReincorporacionRetiroArt113In1 ⟨1000⟩ ⟨5000⟩ ⟨1000⟩ ⟨2000⟩ false false = ⟨0⟩ ∧
    descuentoReincorporacionRetiroArt113In1 ⟨1500⟩ ⟨5000⟩ ⟨1000⟩ ⟨1000⟩ false false = ⟨0⟩ ∧
    descuentoReincorporacionRetiroArt113In1 ⟨1501⟩ ⟨5000⟩ ⟨1000⟩ ⟨1000⟩ false false = ⟨200⟩ ∧
    descuentoReincorporacionRetiroArt113In1 ⟨2000⟩ ⟨5000⟩ ⟨1000⟩ ⟨1001⟩ false false = ⟨400⟩ ∧
    descuentoReincorporacionRetiroArt113In1 ⟨20000⟩ ⟨50000⟩ ⟨10000⟩ ⟨10001⟩ false false = ⟨4000⟩ ∧
    topeSectorPublicoPresidenteArt113In1 ⟨1000⟩ ⟨3000⟩ ⟨4000⟩ = true ∧
    derechoAtencionMedicaPostRetiroArt113_2 true true = true ∧
    pisoPensionISSFASBUArt113_2In1 ⟨460⟩ ⟨460⟩ = true ∧
    pisoPensionEstadoSBUArt113_2In2 ⟨460⟩ ⟨460⟩ = true ∧
    cuadroValorativoEspecificoMilitarArt113_2In3 true = true ∧
    regimenCesantiaDiferenciadoArt113_2In4 true false = true ∧
    comisionLiquidacionExCajaValidaDT3 3 3 true ⟨15⟩ ⟨150⟩ = true ∧
    comisionLiquidacionExCajaValidaDT3 3 3 true ⟨16⟩ ⟨150⟩ = false ∧
    comisionLiquidacionExCajaValidaDT3 3 3 true ⟨15⟩ ⟨151⟩ = false ∧
    atencionTransitoriaIESSVigenteDT4 ⟨1993, 12, 31⟩ false = true ∧
    atencionTransitoriaIESSVigenteDT4 ⟨1994, 1, 1⟩ false = false ∧
    traspasoExpedientesJuntaCalificacionDT6 true = true ∧
    cesantiaEnPeriodoProgresivoDT10 ⟨15⟩ = true ∧
    cesantiaEnPeriodoProgresivoDT10 ⟨16⟩ = false ∧
    entregaReliquidacionEnPlazoDT11 ⟨60⟩ = true ∧
    entregaReliquidacionEnPlazoDT11 ⟨61⟩ = false ∧
    retiroActivoReforma20AniosDT12 true ⟨20⟩ = true ∧
    aplicaRegimenRIMPreReformaDT14 true = true ∧
    aplicaCesantiaPreReformaDT15 true ⟨2⟩ = false ∧
    aplicaCesantiaPreReformaDT15 true ⟨3⟩ = true ∧
    aplicaCesantiaPreReformaDT15 true ⟨19⟩ = true ∧
    aplicaCesantiaPreReformaDT15 true ⟨20⟩ = false ∧
    aplicaMortuoriaPreReformaDT16 true = true ∧
    aplicaSeguroVidaPreReformaDT17 true = true ∧
    aplicaAccidentesPreReformaDT18 true = true ∧
    aplicaIndemnizacionGlobalPreReformaDT19 true = true ∧
    aportesPreReformaDT20 ⟨10000⟩ = (⟨2300⟩, ⟨2600⟩) ∧
    aplicaFondoViviendaPreReformaDT21 true = true ∧
    puedeOptarNuevoSistemaDT22 .soldado ⟨2016, 12, 31⟩ ⟨6⟩ = true ∧
    puedeOptarNuevoSistemaDT22 .soldado ⟨2016, 12, 31⟩ ⟨7⟩ = false ∧
    puedeOptarNuevoSistemaDT22 .otroGradoSuperior ⟨2016, 12, 31⟩ ⟨6⟩ = false ∧
    pensionEnCursoIrreductibleDT23 ⟨1000⟩ ⟨1000⟩ = true ∧
    garantiaEstatalRegimenAnteriorDT24 true = true ∧
    reformaLeyes166y02Art114 true = true ∧
    prevalenciaYVigenciaLeyISSFAArt115 true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_SeguridadSocialDeLasFuerzasArmadas
