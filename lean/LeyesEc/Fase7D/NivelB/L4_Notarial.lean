import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_Notarial

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos, sin evaluación nativa)
de la **Ley Notarial**
(R.O. 158, 11-11-1966, Decreto Supremo 1404; consolidado con reformas hasta R.O. 610-4S, 29-07-2024; 70/70 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 8-innum-1 y Arts. 9–17 se encuentran derogados sin efecto operativo vigente (`.no_operativa`).
  - Arts. 18 y 19 mantienen atribuciones y deberes vigentes pese a declaratorias parciales previas;
    en Art. 19 lit. m) se fija el umbral de USD `10.000` para identificación de forma de pago,
    y en Art. 20 num. 8 la prohibición de pago en efectivo cuando supere `100` SBU.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_Notarial

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (70/70 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-notarial"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 70
  , fechaVigenciaDesde := 19661111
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
  , "art-8-innum-1"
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
  , "art-18-1"
  , "art-18-2"
  , "art-19"
  , "art-19-innum-1"
  , "art-19-innum-2"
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
  , "art-43-innum-1"
  , "art-44"
  , "art-45"
  , "art-46"
  , "art-47"
  , "art-48"
  , "art-49"
  , "art-49-innum-1"
  , "art-49-innum-2"
  , "art-49-innum-3"
  , "disposicion-final-unica"
  , "disposiciones-de-la-ley-reformatoria-a-l--art-18"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-transitoria-unica"
  , "disposicion-general-primera-2"
  , "disposicion-general-segunda-2"
  , "disposicion-transitoria-primera-2"
  , "disposicion-transitoria-segunda-2"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive FuenteNormaNotarialArt1 where
  | leyNotarial
  | leyExpresaNotarial
  | costumbre
  | otraLeyNoExpresa
  deriving DecidableEq, Repr, BEq

inductive NormaPrevalenteArt3 where
  | codigoOrganicoFuncionJudicial
  | leyNotarial
  deriving DecidableEq, Repr, BEq

inductive ModalidadServicioArt5 where
  | fisicaEnDespacho
  | telematica
  | fisicaFueraDespacho
  deriving DecidableEq, Repr, BEq

inductive ActoPresencialArt18_2 where
  | testamentoCerradoCelebracion
  | salidaPaisMenores
  | aperturaTestamentoCerrado
  | sorteosYAperturaCasilleros
  | autenticacionFirmaManuscrita
  | registroFirmaFisica
  | feSupervivencia
  | otroActoTelematicoPermitido
  deriving DecidableEq, Repr, BEq

inductive CausalProhibicionArt20 where
  | depositarioCosasLitigiosasODineroNoTributario
  | sacarProtocolosArchivados
  | escrituraIncapazOInteresPariente
  | escrituraSimuladaASabiendas
  | ejercicioAbogaciaOCargoRemuneradoNoDocente
  | revelarTestamentoEnVida
  | escrituraSinCuantiaOAlteracionPrivada
  | pagoEfectivoSuperior100SBU
  deriving DecidableEq, Repr, BEq

inductive CausalNulidadFormalArt48 where
  | faltaTiempoOLugar
  | faltaNombreOtorgantes
  | faltaFirmaParteOTestigoPorNoSaber
  | faltaProcuracionesOHabilitantes
  | faltaPresenciaTestigosONotario
  | otraFormalidadSecundaria
  deriving DecidableEq, Repr, BEq

inductive OrganoGremialArt49 where
  | colegioNotariosDistrital
  | federacionEcuatorianaNotarios
  | tribunalNacionalDisciplina
  deriving DecidableEq, Repr, BEq

structure Sucres where
  valor : Nat
  deriving DecidableEq, Repr, BEq, Ord

-- ============================================================================
-- 3. Constantes y umbrales normativos (0 constantes muertas)
-- ============================================================================

def diasMinimosAperturaTestamentoArt18 : Dias := ⟨30⟩
def terminoOposicionLiquidacionArt18 : Dias := ⟨20⟩
def boletasNotificacionTraspasoArt18 : Nat := 3
def diasEntregaCopiasRevocatoriaArt18 : Dias := ⟨3⟩

def mesLimiteIndiceCorteArt19 : Nat := 3
def diaLimiteIndiceCorteArt19 : Nat := 31
def diasLimiteIndiceAgrarioArt19 : Dias := ⟨30⟩
def umbralIdentificacionPagoArt19 : DolaresUSD := ⟨10000⟩

def gradoConsanguinidadMaxArt20 : Nat := 4
def gradoAfinidadMaxArt20 : Nat := 2
def topeEfectivoSBUArt20 : SBU := ⟨100⟩

def maxFojasTomoProtocoloArt23 : Nat := 500
def aniosArchivoMinutasArt23 : Anios := ⟨2⟩

def maxTestigosErrorComunArt32 : Nat := 1
def testigosActoNotarialArt48 : Nat := 2
def multaMaxOmisionFormalSucresArt48 : Sucres := ⟨1000⟩

def plazoFijacionDerechosDTU : Dias := ⟨30⟩
def quintilMinimoDG1_2 : Nat := 1
def quintilMaximoDG1_2 : Nat := 5
def plazoFormulariosDivorcioDT1_2 : Dias := ⟨90⟩
def plazoClausulasMediacionDT2_2 : Dias := ⟨60⟩

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1, 2, 3, 4, 5
def aplicaRegimenNotarialArt1 (f : FuenteNormaNotarialArt1) : Bool :=
  match f with
  | .leyNotarial => true
  | .leyExpresaNotarial => true
  | .costumbre => false
  | .otraLeyNoExpresa => false

def costumbreExcluidaArt2 (f : FuenteNormaNotarialArt1) : Bool :=
  match f with
  | .costumbre => true
  | _ => false

def normaPrevalenteOposicionArt3 (existeOposicion : Bool) : NormaPrevalenteArt3 :=
  if existeOposicion then .codigoOrganicoFuncionJudicial else .leyNotarial

def autorizadoEjercerFuncionNotarialArt4 (esNotario : Bool) (habilitadoLeyEspecial : Bool) : Bool :=
  esNotario || habilitadoLeyEspecial

def servicioNotarialHabilitadoArt5
    (modalidad : ModalidadServicioArt5)
    (sistemaAutorizadoCJ : Bool)
    (unaParteEnCircunscripcion : Bool)
    (imposibleTelematicoYConcurrencia : Bool)
    (dentroDeCanton : Bool) : Bool :=
  match modalidad with
  | .fisicaEnDespacho => dentroDeCanton
  | .telematica => sistemaAutorizadoCJ && unaParteEnCircunscripcion
  | .fisicaFueraDespacho => imposibleTelematicoYConcurrencia && dentroDeCanton

-- Art. 6, 7, 8
def tieneFueroCorteNotarioArt6 (esActoOficial : Bool) (esProcesoPenal : Bool) : Bool :=
  esActoOficial && esProcesoPenal

def competenciaTerritorialCantonalArt7
    (notarioEnSuCanton : Bool)
    (_otroDomicilioOtorgantes _otraUbicacionBienes _otroLugarCumplimiento : Bool) : Bool :=
  notarioEnSuCanton

def revisionAnualCuposNotariosArt8 (informeEstadisticoAnual : Bool) (decididoPorCJ : Bool) : Bool :=
  informeEstadisticoAnual && decididoPorCJ

-- Art. 18, 18.1, 18.2
def divorcioNotarialProcedeArt18
    (mutuoConsentimiento : Bool)
    (tieneHijosDependientes : Bool)
    (situacionHijosResuelta : Bool) : Bool :=
  mutuoConsentimiento && (!tieneHijosDependientes || situacionHijosResuelta)

def aperturaTestamentoCerradoEnPlazoArt18 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≥ diasMinimosAperturaTestamentoArt18.valor)

def inscripcionLiquidacionProcedeArt18 (diasDesdePublicacion : Dias) (existeOposicion : Bool) : Bool :=
  !existeOposicion && decide (diasDesdePublicacion.valor > terminoOposicionLiquidacionArt18.valor)

def notificacionTraspasoValidaArt18 (enPersona : Bool) (boletasEntregadas : Nat) : Bool :=
  enPersona || decide (boletasEntregadas ≥ boletasNotificacionTraspasoArt18)

def entregaCopiasRevocatoriaEnPlazoArt18 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ diasEntregaCopiasRevocatoriaArt18.valor)

def comparecenciaTelematicaValidaArt18_1
    (firmaElectronicaPartes : Bool)
    (firmaElectronicaNotario : Bool)
    (plataformaCJ : Bool)
    (archivoVideoIntegro : Bool) : Bool :=
  firmaElectronicaPartes && firmaElectronicaNotario && plataformaCJ && archivoVideoIntegro

def requierePresencialidadArt18_2 (acto : ActoPresencialArt18_2) : Bool :=
  match acto with
  | .otroActoTelematicoPermitido => false
  | _ => true

-- Art. 19, 19-innum-1, 19-innum-2
def remisionCorteEnPlazoArt19 (mes dia : Nat) : Bool :=
  (mes ≥ 1 && mes < mesLimiteIndiceCorteArt19 && dia ≥ 1 && dia ≤ 31) ||
  (mes == mesLimiteIndiceCorteArt19 && dia ≥ 1 && dia ≤ diaLimiteIndiceCorteArt19)

def remisionAgrariaEnPlazoArt19 (diasDelAnio : Dias) : Bool :=
  decide (diasDelAnio.valor ≥ 1 && diasDelAnio.valor ≤ diasLimiteIndiceAgrarioArt19.valor)

def identificacionPagoObligatoriaArt19 (montoOperacion : DolaresUSD) : Bool :=
  decide (montoOperacion.valor ≥ umbralIdentificacionPagoArt19.valor)

def requiereSorteoSectorPublicoArt19_1 (esContratoSectorOEmpresaPublica : Bool) : Bool :=
  esContratoSectorOEmpresaPublica

def notarioPreferenteObraPublicaArt19_2 (requiereEscrituraPublica : Bool) (enJurisdiccionObra : Bool) : Bool :=
  !requiereEscrituraPublica || enJurisdiccionObra

-- Art. 20, 21
def prohibicionNotarioArt20 (c : CausalProhibicionArt20) (esDocenciaUniversitaria : Bool) : Bool :=
  match c with
  | .ejercicioAbogaciaOCargoRemuneradoNoDocente => !esDocenciaUniversitaria
  | _ => true

def parentescoProhibidoArt20
    (esConyuge : Bool) (gradoConsanguinidad : Nat) (gradoAfinidad : Nat) : Bool :=
  esConyuge ||
  (gradoConsanguinidad > 0 && gradoConsanguinidad ≤ gradoConsanguinidadMaxArt20) ||
  (gradoAfinidad > 0 && gradoAfinidad ≤ gradoAfinidadMaxArt20)

def pagoEfectivoProhibidoArt20 (montoSBU : SBU) : Bool :=
  decide (montoSBU.cantidad > topeEfectivoSBUArt20.cantidad)

def inhabilParaSerNotarioArt21
    (parienteMinistroCorte : Bool)
    (designadoConAnterioridad : Bool)
    (destituidoNoRehabilitado : Bool) : Bool :=
  destituidoNoRehabilitado || (parienteMinistroCorte && !designadoConAnterioridad)

-- Art. 22, 23, 24, 25
def protocoloCumpleResguardoArt22 (propiedadEstado : Bool) (distingueModalidad : Bool) (ciberseguridadDigital : Bool) : Bool :=
  propiedadEstado && distingueModalidad && ciberseguridadDigital

def tomoProtocoloValidoArt23 (esMensual : Bool) (fojas : Nat) (ordenCronologicoYNumerico : Bool) : Bool :=
  ordenCronologicoYNumerico && (esMensual || decide (fojas ≤ maxFojasTomoProtocoloArt23))

def minutaEnArchivoObligatorioArt23 (aniosTranscurridos : Anios) : Bool :=
  decide (aniosTranscurridos.valor ≤ aniosArchivoMinutasArt23.valor)

def protocoloTieneIndiceArt24 (indiceAlfabeticoApellidos : Bool) (constaFolioYObjeto : Bool) : Bool :=
  indiceAlfabeticoApellidos && constaFolioYObjeto

def incorporacionTestamentoOFideicomisoArt25
    (esFideicomisoMercantil : Bool) (copiaCubiertaEnProtocolo : Bool) (firmadaPorTestadorYTestigos : Bool) (firmadaPorPartesYNotario : Bool) : Bool :=
  if esFideicomisoMercantil then copiaCubiertaEnProtocolo && firmadaPorPartesYNotario
  else copiaCubiertaEnProtocolo && firmadaPorTestadorYTestigos && firmadaPorPartesYNotario

-- Art. 26 - 39
def esEscrituraPublicaArt26 (matrizAutorizadaPorNotario : Bool) (incorporadaAProtocolo : Bool) : Bool :=
  matrizAutorizadaPorNotario && incorporadaAProtocolo

def examenPrevioEscrituraArt27
    (capacidad libertad conocimiento pagoDerechosFiscales : Bool) : Bool × Bool :=
  let escrituraValida := capacidad && libertad && conocimiento
  let multaAlNotario := !pagoDerechosFiscales
  (escrituraValida, multaAlNotario)

def verificacionVoluntadYCapacidadArt28
    (comprobantesCapacidad : Bool) (examenSeparadoCoaccion : Bool) (instruccionObjetoYResultados : Bool) : Bool :=
  comprobantesCapacidad && examenSeparadoCoaccion && instruccionObjetoYResultados

def escrituraCumpleContenidoArt29
    (enCastellano : Bool) (datosOtorgantesYNotario : Bool) (exposicionClara : Bool) (suscripcionEnUnActo : Bool) : Bool :=
  enCastellano && datosOtorgantesYNotario && exposicionClara && suscripcionEnUnActo

def formalidadMudoSordomudoArt30 (sabeEscribir : Bool) (minutaFirmadaYReconocida : Bool) (protocolizada : Bool) : Bool :=
  if sabeEscribir then minutaFirmadaYReconocida && protocolizada else false

def formalidadOtorganteCiegoArt31 (lecturaPorDesignado : Bool) (lecturaPorNotario : Bool) (mencionEspecial : Bool) : Bool :=
  lecturaPorDesignado && lecturaPorNotario && mencionEspecial

def validezTestigosErrorComunArt32 (testigosIncapacesPorErrorComun : Nat) (testigosCapaces : Nat) : Bool :=
  decide (testigosCapaces ≥ testigosActoNotarialArt48 - testigosIncapacesPorErrorComun) &&
  decide (testigosIncapacesPorErrorComun ≤ maxTestigosErrorComunArt32)

def procedeExhibicionOriginalArt33 (ordenJudicialCotejoOReconocimiento : Bool) : Bool :=
  ordenJudicialCotejoOReconocimiento

def valeComoInstrumentoPrivadoArt34 (careceRequisitosArt48 : Bool) (firmadaPorPartes : Bool) : Bool :=
  careceRequisitosArt48 && firmadaPorPartes

def adicionEscrituraValidaArt35 (porInstrumentoSeparado : Bool) (notaEnPrimitivoConFechaYFolio : Bool) : Bool :=
  porInstrumentoSeparado && notaEnPrimitivoConFechaYFolio

def manejoEscrituraNoFormalizadaArt36 (noBorrada : Bool) (incorporadaConRazon : Bool) : Bool :=
  noBorrada && incorporadaConRazon

def entrerrenglonaduraValidaArt37 (transcritaLiteralAlFin : Bool) (antesDeFirmas : Bool) : Bool :=
  transcritaLiteralAlFin && antesDeFirmas

def supresionPalabrasValidaArt38 (sinBorrar : Bool) (lineaCorridaLegible : Bool) (transcritaAlFin : Bool) : Bool :=
  sinBorrar && lineaCorridaLegible && transcritaAlFin

def formatoInstrumentoPermitidoArt39
    (sinCifrasDesconocidas : Bool) (sinInicialesPorNombres : Bool) (sinEspaciosVacios : Bool) (mismoPapelYLetra : Bool) : Bool :=
  sinCifrasDesconocidas && sinInicialesPorNombres && sinEspaciosVacios && mismoPapelYLetra

-- Art. 40 - 49
def puedeSolicitarCopiaArt40 (esMatrizOProtocolizado : Bool) : Bool :=
  esMatrizOProtocolizado

def copiaAutorizadaValidaArt41 (trasladoLiteralConfrontado : Bool) (fojasRubricadas : Bool) (razonMarginal : Bool) : Bool :=
  trasladoLiteralConfrontado && fojasRubricadas && razonMarginal

def copiaJudicialCompletaArt42 (incluyeActuacionesSenaladasJuez : Bool) : Bool :=
  incluyeActuacionesSenaladasJuez

def textoPrevalenteCopiaArt43 (difiereCopiaDeMatriz : Bool) : String :=
  if difiereCopiaDeMatriz then "matriz" else "copia_conforme"

def constitucionCompaniaElectronicaValidaArt43_1
    (voluntadExpresaElectronica : Bool) (firmasElectronicasCompletas : Bool) (cumpleReglasSupercias : Bool) : Bool :=
  voluntadExpresaElectronica && firmasElectronicasCompletas && cumpleReglasSupercias

def sancionInfraccionArt20Nums34Art44 (infringeNum3o4 : Bool) : Bool × Bool :=
  (infringeNum3o4, infringeNum3o4) -- (escrituraNula, destitucionNotario)

def validezEscrituraSinCuantiaArt45 (impuestosPagadosSobreValorReal : Bool) : Bool :=
  impuestosPagadosSobreValorReal

def sancionOmisionTestamentoCerradoArt46 (omiteFormalidadArt25 : Bool) : Bool :=
  omiteFormalidadArt25

def nulidadPorOrdenCronologicoArt47 (fueraDePaginaCronologica : Bool) : Bool :=
  fueraDePaginaCronologica

def nulidadFormalEscrituraArt48 (c : CausalNulidadFormalArt48) : Bool :=
  match c with
  | .otraFormalidadSecundaria => false
  | _ => true

def multaOmisionFormalNoNulidadArt48 (montoSucres : Sucres) : Bool :=
  decide (montoSucres.valor ≤ multaMaxOmisionFormalSucresArt48.valor)

def estructuraGremialNotarialArt49 (organo : OrganoGremialArt49) (estatutoAprobado : Bool) : Bool :=
  match organo with
  | .colegioNotariosDistrital => estatutoAprobado
  | .federacionEcuatorianaNotarios => estatutoAprobado
  | .tribunalNacionalDisciplina => estatutoAprobado

def estatutoRigeColegioArt49_1 (enEstatutoColegio : Bool) : Bool := enEstatutoColegio
def estatutoRigeFENArt49_2 (enEstatutoFEN : Bool) : Bool := enEstatutoFEN
def estatutoRigeTribunalArt49_3 (enEstatutoTribunal : Bool) : Bool := enEstatutoTribunal

-- Disposiciones
def leyVigenteNotarialDF (fechaConsulta : Nat) (esLeyEspecialOrienteOArchipielago : Bool) : Bool :=
  decide (fechaConsulta ≥ 19661111) && !esLeyEspecialOrienteOArchipielago

def concurrenciaJuezNotarioArt18Ref (competenciaJuezCivil : Bool) : Bool :=
  competenciaJuezCivil

def continuidadNotarioNombramientoDT1 (concursoOposicionYMeritos : Bool) (sinReemplazoLegal : Bool) : Bool :=
  concursoOposicionYMeritos || sinReemplazoLegal

def continuidadNotarioSinAbogadoDT2 (enEjercicioPeriodoActual : Bool) : Bool :=
  enEjercicioPeriodoActual

def peticionPatrocinadaValidaDG1 (patrocinioAbogadoLibreEjercicio : Bool) (dependenciaConNotario : Bool) : Bool :=
  patrocinioAbogadoLibreEjercicio && !dependenciaConNotario

def facturaNotarialPermitidaDG2 (derechoAprobadoCJ : Bool) : Bool :=
  derechoAprobadoCJ

def eficaciaComparecenciaTelematicaDG3 (comparecenciaTelematica : Bool) : Bool :=
  comparecenciaTelematica

def fijacionDerechosEnPlazoDTU (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoFijacionDerechosDTU.valor)

def tasaSegunQuintilPobrezaDG1_2 (quintil : Nat) : Bool :=
  decide (quintil ≥ quintilMinimoDG1_2 && quintil ≤ quintilMaximoDG1_2)

def datosNotificacionCompletosDG2_2 (tieneDomicilio : Bool) (tieneTelefono : Bool) : Bool :=
  tieneDomicilio && tieneTelefono

def formulariosImplementadosEnPlazoDT1_2 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoFormulariosDivorcioDT1_2.valor)

def modelosMediacionEnPlazoDT2_2 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoClausulasMediacionDT2_2.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva del 100 % de unidades (70/70)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "La función notarial se rige por la Ley Notarial y otras leyes expresas."
    , funcionesAsociadas := ["aplicaRegimenNotarialArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "En ningún caso la función notarial se regirá por la costumbre."
    , funcionesAsociadas := ["costumbreExcluidaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Prevalencia del Código Orgánico de la Función Judicial en caso de oposición."
    , funcionesAsociadas := ["normaPrevalenteOposicionArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Ejercicio exclusivo de la función notarial por notarios, salvo leyes especiales."
    , funcionesAsociadas := ["autorizadoEjercerFuncionNotarialArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_mixta
    , resumen := "Habilidad permanente de días y horas; prestación física, telemática o desplazamiento cantonal."
    , funcionesAsociadas := ["servicioNotarialHabilitadoArt5"] }
  , { unidadId := "art-6"
    , categoria := .definicion
    , resumen := "Notarios investidos de fe pública y fuero de Corte en actos oficiales penales."
    , funcionesAsociadas := ["tieneFueroCorteNotarioArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Competencia territorial cantonal independientemente del domicilio o ubicación de bienes."
    , funcionesAsociadas := ["competenciaTerritorialCantonalArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_mixta
    , resumen := "Determinación anual del número de notarios por cantón por el Consejo de la Judicatura."
    , funcionesAsociadas := ["revisionAnualCuposNotariosArt8"] }
  , { unidadId := "art-8-innum-1"
    , categoria := .no_operativa
    , resumen := "Artículo innumerado derogado por la Ley Reformatoria publicada en R.O. 544-S, 9-III-2009."
    , funcionesAsociadas := [] }
  , { unidadId := "art-9"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por la Disposición Reformatoria décimo primera, num. 5, R.O. 544-S, 9-III-2009."
    , funcionesAsociadas := [] }
  , { unidadId := "art-10"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por la Disposición Reformatoria décimo primera, num. 5, R.O. 544-S, 9-III-2009."
    , funcionesAsociadas := [] }
  , { unidadId := "art-11"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por la Disposición Reformatoria décimo primera, num. 5, R.O. 544-S, 9-III-2009."
    , funcionesAsociadas := [] }
  , { unidadId := "art-12"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por la Disposición Reformatoria décimo primera, num. 5, R.O. 544-S, 9-III-2009."
    , funcionesAsociadas := [] }
  , { unidadId := "art-13"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por la Disposición Reformatoria décimo primera, num. 5, R.O. 544-S, 9-III-2009."
    , funcionesAsociadas := [] }
  , { unidadId := "art-14"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por la Disposición Reformatoria décimo primera, num. 5, R.O. 544-S, 9-III-2009."
    , funcionesAsociadas := [] }
  , { unidadId := "art-15"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por la Disposición Reformatoria décimo primera, num. 5, R.O. 544-S, 9-III-2009."
    , funcionesAsociadas := [] }
  , { unidadId := "art-16"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por la Disposición Reformatoria décimo primera, num. 5, R.O. 544-S, 9-III-2009."
    , funcionesAsociadas := [] }
  , { unidadId := "art-17"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por la Disposición Reformatoria décimo primera, num. 5, R.O. 544-S, 9-III-2009."
    , funcionesAsociadas := [] }
  , { unidadId := "art-18"
    , categoria := .regla_mixta
    , resumen := "Atribuciones exclusivas de los notarios (nums. 1–38), plazos de 30, 20 y 3 días y 3 boletas."
    , funcionesAsociadas := ["divorcioNotarialProcedeArt18", "aperturaTestamentoCerradoEnPlazoArt18", "inscripcionLiquidacionProcedeArt18", "notificacionTraspasoValidaArt18", "entregaCopiasRevocatoriaEnPlazoArt18"] }
  , { unidadId := "art-18-1"
    , categoria := .regla_determinista
    , resumen := "Comparecencia física o telemática mediante plataforma del CJ con firma electrónica y archivo de video."
    , funcionesAsociadas := ["comparecenciaTelematicaValidaArt18_1"] }
  , { unidadId := "art-18-2"
    , categoria := .regla_determinista
    , resumen := "Diligencias y actos notariales que requieren realización presencial obligatoria."
    , funcionesAsociadas := ["requierePresencialidadArt18_2"] }
  , { unidadId := "art-19"
    , categoria := .regla_mixta
    , resumen := "Deberes notariales: índices al 31 de marzo y 30 días agrarios, identificación de pagos ≥ USD 10.000."
    , funcionesAsociadas := ["remisionCorteEnPlazoArt19", "remisionAgrariaEnPlazoArt19", "identificacionPagoObligatoriaArt19"] }
  , { unidadId := "art-19-innum-1"
    , categoria := .regla_determinista
    , resumen := "Sorteo entre notarios de la jurisdicción para contratos del sector público y empresas públicas."
    , funcionesAsociadas := ["requiereSorteoSectorPublicoArt19_1"] }
  , { unidadId := "art-19-innum-2"
    , categoria := .regla_derrotable
    , resumen := "Preferencia de autorización ante notario de la jurisdicción donde se ejecute obra pública."
    , funcionesAsociadas := ["notarioPreferenteObraPublicaArt19_2"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Prohibiciones a los notarios, grados 4°/2°, excepción docente y tope de pago en efectivo de 100 SBU."
    , funcionesAsociadas := ["prohibicionNotarioArt20", "parentescoProhibidoArt20", "pagoEfectivoProhibidoArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_derrotable
    , resumen := "Inhabilidades para ejercer como notario por parentesco judicial o destitución sin rehabilitación."
    , funcionesAsociadas := ["inhabilParaSerNotarioArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Formación anual de protocolos estatales, conservación y ciberseguridad en protocolos digitales."
    , funcionesAsociadas := ["protocoloCumpleResguardoArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "División del protocolo en tomos mensuales o de hasta 500 fojas y archivo de minutas por 2 años."
    , funcionesAsociadas := ["tomoProtocoloValidoArt23", "minutaEnArchivoObligatorioArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Índice alfabético obligatorio al final de cada protocolo."
    , funcionesAsociadas := ["protocoloTieneIndiceArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Incorporación al protocolo de testamentos abiertos y copias de cubiertas de cerrados y fideicomisos."
    , funcionesAsociadas := ["incorporacionTestamentoOFideicomisoArt25"] }
  , { unidadId := "art-26"
    , categoria := .definicion
    , resumen := "Definición de escritura pública y su incorporación al protocolo."
    , funcionesAsociadas := ["esEscrituraPublicaArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Examen previo de capacidad, libertad, conocimiento y pago de tributos."
    , funcionesAsociadas := ["examenPrevioEscrituraArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Verificación documental de capacidad, examen separado de coacción e instrucción de efectos."
    , funcionesAsociadas := ["verificacionVoluntadYCapacidadArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Idioma castellano y contenido esencial de las escrituras públicas."
    , funcionesAsociadas := ["escrituraCumpleContenidoArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Minuta firmada, reconocida y protocolizada para otorgantes mudos o sordomudos que sepan escribir."
    , funcionesAsociadas := ["formalidadMudoSordomudoArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Doble lectura en voz alta y mención especial cuando algún otorgante sea ciego."
    , funcionesAsociadas := ["formalidadOtorganteCiegoArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_derrotable
    , resumen := "Inhabilidades de testigos instrumentales y saneamiento por error común sobre un solo testigo."
    , funcionesAsociadas := ["validezTestigosErrorComunArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_derrotable
    , resumen := "Archivo del original en protocolo y restricción de exhibición judicial salvo cotejo o reconocimiento."
    , funcionesAsociadas := ["procedeExhibicionOriginalArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Validez como instrumento privado de la escritura defectuosa firmada por las partes."
    , funcionesAsociadas := ["valeComoInstrumentoPrivadoArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Adiciones o aclaraciones mediante instrumento separado con nota en el primitivo."
    , funcionesAsociadas := ["adicionEscrituraValidaArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Prohibición de borrar escritura no formalizada e incorporación al protocolo con razón."
    , funcionesAsociadas := ["manejoEscrituraNoFormalizadaArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Transcripción literal final antes de firmas de palabras entrerrenglonadas."
    , funcionesAsociadas := ["entrerrenglonaduraValidaArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Prohibición de borraduras; testadura legible con línea corrida y transcripción al fin."
    , funcionesAsociadas := ["supresionPalabrasValidaArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Prohibición de cifras desconocidas, iniciales, espacios vacíos y cambio de papel o letra."
    , funcionesAsociadas := ["formatoInstrumentoPermitidoArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Derecho de cualquier persona a solicitar copia, testimonio o compulsa."
    , funcionesAsociadas := ["puedeSolicitarCopiaArt40"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Requisitos de copias autorizadas, confrontación, rúbrica, numeración y razón marginal."
    , funcionesAsociadas := ["copiaAutorizadaValidaArt41"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "Inserción en copias y compulsas judiciales de las actuaciones señaladas por el juez."
    , funcionesAsociadas := ["copiaJudicialCompletaArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Prevalencia de la matriz sobre la copia y de la copia sobre la compulsa ante variaciones."
    , funcionesAsociadas := ["textoPrevalenteCopiaArt43"] }
  , { unidadId := "art-43-innum-1"
    , categoria := .regla_determinista
    , resumen := "Otorgamiento electrónico de escrituras de constitución de compañías bajo control societario."
    , funcionesAsociadas := ["constitucionCompaniaElectronicaValidaArt43_1"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Nulidad de escritura y destitución notarial por infracción de numerales 3 y 4 del Art. 20."
    , funcionesAsociadas := ["sancionInfraccionArt20Nums34Art44"] }
  , { unidadId := "art-45"
    , categoria := .regla_derrotable
    , resumen := "Ineficacia de escrituras sin cuantía real mientras no se paguen impuestos sobre valor verdadero."
    , funcionesAsociadas := ["validezEscrituraSinCuantiaArt45"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Destitución y responsabilidad de perjuicios por omitir formalidad del Art. 25 en testamento cerrado."
    , funcionesAsociadas := ["sancionOmisionTestamentoCerradoArt46"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Nulidad de la escritura ubicada fuera del orden cronológico del protocolo."
    , funcionesAsociadas := ["nulidadPorOrdenCronologicoArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Causales taxativas de nulidad formal de escritura pública y multa hasta 1.000 sucres en otras omisiones."
    , funcionesAsociadas := ["nulidadFormalEscrituraArt48", "multaOmisionFormalNoNulidadArt48"] }
  , { unidadId := "art-49"
    , categoria := .regla_determinista
    , resumen := "Colegios de Notarios por Distrito Judicial y Federación Ecuatoriana de Notarios con estatuto aprobado."
    , funcionesAsociadas := ["estructuraGremialNotarialArt49"] }
  , { unidadId := "art-49-innum-1"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de los Colegios de Notarios fijadas en sus estatutos."
    , funcionesAsociadas := ["estatutoRigeColegioArt49_1"] }
  , { unidadId := "art-49-innum-2"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de la Federación Ecuatoriana de Notarios fijadas en su estatuto."
    , funcionesAsociadas := ["estatutoRigeFENArt49_2"] }
  , { unidadId := "art-49-innum-3"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del Tribunal Nacional de Disciplina fijadas en su estatuto."
    , funcionesAsociadas := ["estatutoRigeTribunalArt49_3"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia del decreto notarial y salvedad de leyes especiales de Oriente y Archipiélago de Colón."
    , funcionesAsociadas := ["leyVigenteNotarialDF"] }
  , { unidadId := "disposiciones-de-la-ley-reformatoria-a-l--art-18"
    , categoria := .regla_determinista
    , resumen := "Concurrencia sin menoscabo respecto de atribuciones judiciales del Código Civil y procedimiento."
    , funcionesAsociadas := ["concurrenciaJuezNotarioArt18Ref"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Continuidad en el cargo de notarios por concurso/oposición hasta su reemplazo legal."
    , funcionesAsociadas := ["continuidadNotarioNombramientoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Continuidad hasta fin de período para notarios que no ostentaban título de abogado."
    , funcionesAsociadas := ["continuidadNotarioSinAbogadoDT2"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Exigencia de patrocinio de abogado en libre ejercicio sin relación de dependencia con el notario."
    , funcionesAsociadas := ["peticionPatrocinadaValidaDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Limitación de facturas notariales exclusivamente a derechos y gastos aprobados por el CJ."
    , funcionesAsociadas := ["facturaNotarialPermitidaDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "No menoscabo a jueces civiles y plena validez y eficacia de comparecencia telemática."
    , funcionesAsociadas := ["eficaciaComparecenciaTelematicaDG3"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 30 días para fijación de derechos notariales por el Consejo de la Judicatura."
    , funcionesAsociadas := ["fijacionDerechosEnPlazoDTU"] }
  , { unidadId := "disposicion-general-primera-2"
    , categoria := .regla_determinista
    , resumen := "Fijación de tasas notariales del Art. 18 num. 22 según quintiles de pobreza (1 a 5)."
    , funcionesAsociadas := ["tasaSegunQuintilPobrezaDG1_2"] }
  , { unidadId := "disposicion-general-segunda-2"
    , categoria := .regla_determinista
    , resumen := "Obligación de hacer constar domicilio, teléfono y correo electrónico de cada parte en actos bilaterales."
    , funcionesAsociadas := ["datosNotificacionCompletosDG2_2"] }
  , { unidadId := "disposicion-transitoria-primera-2"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para implementar formularios de divorcio y terminación de unión de hecho."
    , funcionesAsociadas := ["formulariosImplementadosEnPlazoDT1_2"] }
  , { unidadId := "disposicion-transitoria-segunda-2"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días para exhibición de modelos de cláusulas de mediación y arbitraje en notarías."
    , funcionesAsociadas := ["modelosMediacionEnPlazoDT2_2"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_costumbre_nunca_aplica_art2 :
    aplicaRegimenNotarialArt1 .costumbre = false ∧
    costumbreExcluidaArt2 .costumbre = true := by
  decide

theorem thm_cofj_prevalece_en_oposicion_art3 :
    normaPrevalenteOposicionArt3 true = .codigoOrganicoFuncionJudicial := by
  rfl

theorem thm_telematica_requiere_plataforma_y_parte_en_canton_art5 :
    ∀ (fuera : Bool),
      servicioNotarialHabilitadoArt5 .telematica false true fuera true = false := by
  intro fuera
  rfl

theorem thm_pago_efectivo_sobre_100_sbu_prohibido_art20 :
    ∀ (n : Nat),
      n > 100 → pagoEfectivoProhibidoArt20 ⟨n⟩ = true := by
  intro n hn
  unfold pagoEfectivoProhibidoArt20 topeEfectivoSBUArt20
  simp [hn]

theorem thm_error_comun_solo_salva_un_testigo_art32 :
    ∀ (incapaces capaces : Nat),
      incapaces > 1 →
      validezTestigosErrorComunArt32 incapaces capaces = false := by
  intro incapaces capaces h
  unfold validezTestigosErrorComunArt32 maxTestigosErrorComunArt32
  have hfalse : decide (incapaces ≤ 1) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  rw [hfalse, Bool.and_false]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1 - 8
    aplicaRegimenNotarialArt1 .leyNotarial = true ∧
    aplicaRegimenNotarialArt1 .leyExpresaNotarial = true ∧
    aplicaRegimenNotarialArt1 .otraLeyNoExpresa = false ∧
    costumbreExcluidaArt2 .leyNotarial = false ∧
    normaPrevalenteOposicionArt3 false = .leyNotarial ∧
    autorizadoEjercerFuncionNotarialArt4 false true = true ∧
    autorizadoEjercerFuncionNotarialArt4 false false = false ∧
    servicioNotarialHabilitadoArt5 .fisicaEnDespacho false false false true = true ∧
    servicioNotarialHabilitadoArt5 .telematica true true false false = true ∧
    servicioNotarialHabilitadoArt5 .fisicaFueraDespacho false false true true = true ∧
    tieneFueroCorteNotarioArt6 true true = true ∧
    competenciaTerritorialCantonalArt7 true false false false = true ∧
    revisionAnualCuposNotariosArt8 true true = true ∧
    -- Art. 18 fronteras: 29/30/31, 19/20/21, 2/3/4 boletas, 2/3/4 días
    divorcioNotarialProcedeArt18 true true true = true ∧
    divorcioNotarialProcedeArt18 true true false = false ∧
    aperturaTestamentoCerradoEnPlazoArt18 ⟨29⟩ = false ∧
    aperturaTestamentoCerradoEnPlazoArt18 ⟨30⟩ = true ∧
    aperturaTestamentoCerradoEnPlazoArt18 ⟨31⟩ = true ∧
    inscripcionLiquidacionProcedeArt18 ⟨19⟩ false = false ∧
    inscripcionLiquidacionProcedeArt18 ⟨20⟩ false = false ∧
    inscripcionLiquidacionProcedeArt18 ⟨21⟩ false = true ∧
    notificacionTraspasoValidaArt18 false 2 = false ∧
    notificacionTraspasoValidaArt18 false 3 = true ∧
    notificacionTraspasoValidaArt18 false 4 = true ∧
    entregaCopiasRevocatoriaEnPlazoArt18 ⟨2⟩ = true ∧
    entregaCopiasRevocatoriaEnPlazoArt18 ⟨3⟩ = true ∧
    entregaCopiasRevocatoriaEnPlazoArt18 ⟨4⟩ = false ∧
    -- Art. 18.1, 18.2
    comparecenciaTelematicaValidaArt18_1 true true true true = true ∧
    requierePresencialidadArt18_2 .testamentoCerradoCelebracion = true ∧
    requierePresencialidadArt18_2 .otroActoTelematicoPermitido = false := by
  decide

example :
    -- Art. 19 fronteras: meses 0/1/2/3/4, días 0/1/30/31/32, USD 9999/10000/10001
    remisionCorteEnPlazoArt19 0 15 = false ∧
    remisionCorteEnPlazoArt19 1 1 = true ∧
    remisionCorteEnPlazoArt19 1 31 = true ∧
    remisionCorteEnPlazoArt19 1 32 = false ∧
    remisionCorteEnPlazoArt19 2 28 = true ∧
    remisionCorteEnPlazoArt19 3 0 = false ∧
    remisionCorteEnPlazoArt19 3 1 = true ∧
    remisionCorteEnPlazoArt19 3 30 = true ∧
    remisionCorteEnPlazoArt19 3 31 = true ∧
    remisionCorteEnPlazoArt19 3 32 = false ∧
    remisionCorteEnPlazoArt19 4 1 = false ∧
    remisionAgrariaEnPlazoArt19 ⟨0⟩ = false ∧
    remisionAgrariaEnPlazoArt19 ⟨1⟩ = true ∧
    remisionAgrariaEnPlazoArt19 ⟨29⟩ = true ∧
    remisionAgrariaEnPlazoArt19 ⟨30⟩ = true ∧
    remisionAgrariaEnPlazoArt19 ⟨31⟩ = false ∧
    identificacionPagoObligatoriaArt19 ⟨9999⟩ = false ∧
    identificacionPagoObligatoriaArt19 ⟨10000⟩ = true ∧
    identificacionPagoObligatoriaArt19 ⟨10001⟩ = true ∧
    requiereSorteoSectorPublicoArt19_1 true = true ∧
    notarioPreferenteObraPublicaArt19_2 true true = true ∧
    -- Art. 20, 21 fronteras: grados 3/4/5, 1/2/3, SBU 99/100/101
    prohibicionNotarioArt20 .ejercicioAbogaciaOCargoRemuneradoNoDocente true = false ∧
    prohibicionNotarioArt20 .pagoEfectivoSuperior100SBU false = true ∧
    parentescoProhibidoArt20 false 0 0 = false ∧
    parentescoProhibidoArt20 false 4 0 = true ∧
    parentescoProhibidoArt20 false 5 0 = false ∧
    parentescoProhibidoArt20 false 0 2 = true ∧
    parentescoProhibidoArt20 false 0 3 = false ∧
    pagoEfectivoProhibidoArt20 ⟨99⟩ = false ∧
    pagoEfectivoProhibidoArt20 ⟨100⟩ = false ∧
    pagoEfectivoProhibidoArt20 ⟨101⟩ = true ∧
    inhabilParaSerNotarioArt21 true false false = true ∧
    inhabilParaSerNotarioArt21 true true false = false ∧
    -- Art. 22 - 25 fronteras: 499/500/501 fojas, 1/2/3 años
    protocoloCumpleResguardoArt22 true true true = true ∧
    tomoProtocoloValidoArt23 false 499 true = true ∧
    tomoProtocoloValidoArt23 false 500 true = true ∧
    tomoProtocoloValidoArt23 false 501 true = false ∧
    minutaEnArchivoObligatorioArt23 ⟨1⟩ = true ∧
    minutaEnArchivoObligatorioArt23 ⟨2⟩ = true ∧
    minutaEnArchivoObligatorioArt23 ⟨3⟩ = false ∧
    protocoloTieneIndiceArt24 true true = true ∧
    incorporacionTestamentoOFideicomisoArt25 true true false true = true := by
  decide

example :
    -- Art. 26 - 39 fronteras: testigos 0/1/2
    esEscrituraPublicaArt26 true true = true ∧
    examenPrevioEscrituraArt27 true true true false = (true, true) ∧
    verificacionVoluntadYCapacidadArt28 true true true = true ∧
    escrituraCumpleContenidoArt29 true true true true = true ∧
    formalidadMudoSordomudoArt30 true true true = true ∧
    formalidadOtorganteCiegoArt31 true true true = true ∧
    validezTestigosErrorComunArt32 0 2 = true ∧
    validezTestigosErrorComunArt32 1 1 = true ∧
    validezTestigosErrorComunArt32 1 0 = false ∧
    validezTestigosErrorComunArt32 2 0 = false ∧
    validezTestigosErrorComunArt32 2 2 = false ∧
    procedeExhibicionOriginalArt33 true = true ∧
    valeComoInstrumentoPrivadoArt34 true true = true ∧
    adicionEscrituraValidaArt35 true true = true ∧
    manejoEscrituraNoFormalizadaArt36 true true = true ∧
    entrerrenglonaduraValidaArt37 true true = true ∧
    supresionPalabrasValidaArt38 true true true = true ∧
    formatoInstrumentoPermitidoArt39 true true true true = true ∧
    -- Art. 40 - 49 fronteras: 999/1000/1001 sucres
    puedeSolicitarCopiaArt40 true = true ∧
    copiaAutorizadaValidaArt41 true true true = true ∧
    copiaJudicialCompletaArt42 true = true ∧
    textoPrevalenteCopiaArt43 true = "matriz" ∧
    constitucionCompaniaElectronicaValidaArt43_1 true true true = true ∧
    sancionInfraccionArt20Nums34Art44 true = (true, true) ∧
    validezEscrituraSinCuantiaArt45 true = true ∧
    sancionOmisionTestamentoCerradoArt46 true = true ∧
    nulidadPorOrdenCronologicoArt47 true = true ∧
    nulidadFormalEscrituraArt48 .faltaTiempoOLugar = true ∧
    nulidadFormalEscrituraArt48 .otraFormalidadSecundaria = false ∧
    multaOmisionFormalNoNulidadArt48 ⟨999⟩ = true ∧
    multaOmisionFormalNoNulidadArt48 ⟨1000⟩ = true ∧
    multaOmisionFormalNoNulidadArt48 ⟨1001⟩ = false ∧
    estructuraGremialNotarialArt49 .colegioNotariosDistrital true = true ∧
    estatutoRigeColegioArt49_1 true = true ∧
    estatutoRigeFENArt49_2 true = true ∧
    estatutoRigeTribunalArt49_3 true = true := by
  decide

example :
    -- Disposiciones fronteras: fecha vigencia, 29/30/31, quintil 0/1/5/6, 89/90/91, 59/60/61
    leyVigenteNotarialDF 19661110 false = false ∧
    leyVigenteNotarialDF 19661111 false = true ∧
    leyVigenteNotarialDF 19661112 false = true ∧
    concurrenciaJuezNotarioArt18Ref true = true ∧
    continuidadNotarioNombramientoDT1 true false = true ∧
    continuidadNotarioSinAbogadoDT2 true = true ∧
    peticionPatrocinadaValidaDG1 true false = true ∧
    facturaNotarialPermitidaDG2 true = true ∧
    eficaciaComparecenciaTelematicaDG3 true = true ∧
    fijacionDerechosEnPlazoDTU ⟨29⟩ = true ∧
    fijacionDerechosEnPlazoDTU ⟨30⟩ = true ∧
    fijacionDerechosEnPlazoDTU ⟨31⟩ = false ∧
    tasaSegunQuintilPobrezaDG1_2 0 = false ∧
    tasaSegunQuintilPobrezaDG1_2 1 = true ∧
    tasaSegunQuintilPobrezaDG1_2 2 = true ∧
    tasaSegunQuintilPobrezaDG1_2 5 = true ∧
    tasaSegunQuintilPobrezaDG1_2 6 = false ∧
    datosNotificacionCompletosDG2_2 true true = true ∧
    formulariosImplementadosEnPlazoDT1_2 ⟨89⟩ = true ∧
    formulariosImplementadosEnPlazoDT1_2 ⟨90⟩ = true ∧
    formulariosImplementadosEnPlazoDT1_2 ⟨91⟩ = false ∧
    modelosMediacionEnPlazoDT2_2 ⟨59⟩ = true ∧
    modelosMediacionEnPlazoDT2_2 ⟨60⟩ = true ∧
    modelosMediacionEnPlazoDT2_2 ⟨61⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_Notarial
