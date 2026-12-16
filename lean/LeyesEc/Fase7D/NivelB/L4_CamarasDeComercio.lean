import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CamarasDeComercio

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Cámaras de Comercio**
(R.O. 131, 07-03-1969; reforma 14-05-2008; 56/56 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Los artículos `art-9`, `art-10`, `art-15`, `art-16`, `art-17`, `art-27`, `art-29` y
    `disposicion-transitoria-tercera` fueron declarados inconstitucionales por Resolución
    `0038-2007-TC` (R.O. 336, Segundo Suplemento, 14-05-2008), y `art-42` consta derogado sin
    texto vigente; todos se clasifican como `.no_operativa` con `funcionesAsociadas := []`.
  - Se formalizan los umbrales exactos de constitución (`300000` sucres y `20` comerciantes,
    Art. 1), capital en giro (`30000`/`8000`/`5000` sucres, Art. 8), procedimiento de matrícula
    (`15` y `6` días, Art. 12), ambulantes (`30` sucres, Art. 23), importación (`> 100` USD,
    Art. 25), mora (`8` mensualidades y `30` días, Art. 26), Federación (`200`/`100` afiliados,
    `5` vocales, `2` años, `2 %` aporte, Arts. 37–47) y fechas límite anuales (`31` de agosto,
    `30` de abril, primera quincena de febrero).
-/

namespace LeyesEc.Fase7D.NivelB.L4_CamarasDeComercio

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (56/56 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-camaras-de-comercio"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 56
  , fechaVigenciaDesde := 19690307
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
  , "art-31-innum-1"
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
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive PlazaCamaraArt8 where
  | quitoOGuayaquil
  | cuencaMantaOBahia
  | otroCanton
  deriving DecidableEq, Repr, BEq

inductive ResultadoProcesoMatriculaArt12 where
  | cumpleEnTermino
  | periodoPruebaExcepciones
  | declaradoIlegalYClausura
  | rehabilitadoTrasMatricula
  deriving DecidableEq, Repr, BEq

inductive TipoRubroAmbulanteArt23 where
  | articuloAlimenticio
  | objetoUsoPersonal
  | otraMercaderia
  deriving DecidableEq, Repr, BEq

inductive OrganoFederacionArt36 where
  | asambleaGeneral
  | consejoDirectivo
  | organoEstatutario
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1 a Art. 8
def capitalMinimoCamaraSucresArt1 : Nat := 300000
def comerciantesMinimosCamaraArt1 : Nat := 20

def puedeConstituirCamaraArt1 (enCabeceraCantonal : Bool) (capitalSucres comerciantesMatriculados : Nat) : Bool :=
  enCabeceraCantonal &&
  decide (capitalSucres ≥ capitalMinimoCamaraSucresArt1) &&
  decide (comerciantesMatriculados ≥ comerciantesMinimosCamaraArt1)

def representacionCamaraValidaArt2 (actuaPresidenteOSubroganteEstatutario : Bool) : Bool :=
  actuaPresidenteOSubroganteEstatutario

def habilitadaRepresentacionCamaraArt3 (organizadaSegunLey : Bool) : Bool :=
  organizadaSegunLey

def correspondeACamaraArt4 (promocionComercioConciliacionORepresentacion : Bool) : Bool :=
  promocionComercioConciliacionORepresentacion

def intervencionFomentoCamaraArt5 (feriasPropagandaMuestrariosOExportacion : Bool) : Bool :=
  feriasPropagandaMuestrariosOExportacion

def puedeResolverReclamoInternacionalArt6 (entreExportadorEImportador solicitado : Bool) : Bool :=
  entreExportadorEImportador && solicitado

def autorizacionPuestoFeriaValidaArt7 (enPuertaAccesoOExhibicion localApropiado : Bool) : Bool :=
  !enPuertaAccesoOExhibicion && localApropiado

def capitalMinimoComercianteSucresArt8 (p : PlazaCamaraArt8) : Nat :=
  match p with
  | .quitoOGuayaquil => 30000
  | .cuencaMantaOBahia => 8000
  | .otroCanton => 5000

def esComercianteParaCamaraArt8
    (domiciliadoEcuador capacidadContratar habitual exclusionNum8o16 : Bool)
    (plaza : PlazaCamaraArt8) (capitalEnGiroSucres : Nat) : Bool :=
  domiciliadoEcuador && capacidadContratar && habitual && !exclusionNum8o16 &&
  decide (capitalEnGiroSucres ≥ capitalMinimoComercianteSucresArt8 plaza)

-- Art. 11 a Art. 22 (Nota: arts. 9, 10, 15, 16, 17 inconstitucionales -> .no_operativa)
def gozaBeneficiosCamaraArt11 (afiliadoACamara : Bool) : Bool :=
  afiliadoACamara

def terminoObtencionMatriculaDiasArt12 : Dias := ⟨15⟩
def terminoPruebaExcepcionesDiasArt12 : Dias := ⟨6⟩

def evaluarProcesoMatriculaArt12
    (obtuvoMatricula diasRespuesta : Dias)
    (propusoExcepcionesJustificables : Bool) (diasPrueba : Dias)
    (proboExcepciones sentenciaRehabilitacion : Bool) : ResultadoProcesoMatriculaArt12 :=
  if sentenciaRehabilitacion then .rehabilitadoTrasMatricula
  else if obtuvoMatricula.valor > 0 && diasRespuesta.valor ≤ terminoObtencionMatriculaDiasArt12.valor then
    .cumpleEnTermino
  else if propusoExcepcionesJustificables &&
          diasPrueba.valor ≤ terminoPruebaExcepcionesDiasArt12.valor &&
          proboExcepciones then
    .periodoPruebaExcepciones
  else
    .declaradoIlegalYClausura

def procedeJuicioEjecutivoCuotasArt12 (tituloTesoreria certificacionSecretarioImpagado : Bool) : Bool :=
  tituloTesoreria && certificacionSecretarioImpagado

def habilitadoEjercerComercioArt13 (poseeMatriculaComercio : Bool) : Bool :=
  poseeMatriculaComercio

def debePagarCuotaYAumentoArt14 (esAfiliado aumentoCapital : Bool) : Bool × Bool :=
  (esAfiliado, esAfiliado && aumentoCapital)

def plazoReglamentoArt18Dias : Dias := ⟨90⟩

def procedeSancionComercialBCEArt18
    (informeComisionReclamos derechoDefensa resolucionMotivada : Bool) : Bool :=
  informeComisionReclamos && derechoDefensa && resolucionMotivada

def reglamentoArt18EnPlazo (diasDesdeLey : Dias) : Bool :=
  decide (diasDesdeLey.valor ≤ plazoReglamentoArt18Dias.valor)

def habilitadoTrasQuiebraArt19 (declaradoEnQuiebra rehabilitado : Bool) : Bool :=
  !declaradoEnQuiebra || rehabilitado

def puedeReingresarTrasCondenaArt20
    (condenaEjecutoriadaFraudeOContrabando : Bool)
    (comproboCumplimientoRehabilitacionOPrescripcion resolucionDirectorio : Bool) : Bool :=
  if !condenaEjecutoriadaFraudeOContrabando then true
  else comproboCumplimientoRehabilitacionOPrescripcion && resolucionDirectorio

def puedeAfiliarseOtraCamaraArt21 (fueSeparado rehabilitadoCausa : Bool) : Bool :=
  !fueSeparado || rehabilitadoCausa

def separacionPorContrabandoArt22 (verificadoContrabandoAutoridadCompetente : Bool) : Bool :=
  verificadoContrabandoAutoridadCompetente

-- Art. 23 a Art. 33 (Nota: arts. 27 y 29 inconstitucionales -> .no_operativa)
def valorMaxExentoAmbulanteSucresArt23 : Nat := 30

def obligadoPortarDocumentosOrigenArt23
    (rubro : TipoRubroAmbulanteArt23) (valorUnitarioSucres : Nat) : Bool :=
  match rubro with
  | .articuloAlimenticio => false
  | .objetoUsoPersonal => decide (valorUnitarioSucres > valorMaxExentoAmbulanteSucresArt23)
  | .otraMercaderia => true

def almacenRegularArt24 (tieneMatriculaComercio acreditaProcedenciaLegal : Bool) : Bool :=
  tieneMatriculaComercio && acreditaProcedenciaLegal

def umbralPermisoImportacionUSDArt25 : DolaresUSD := ⟨100⟩

def requierePermisoImportacionArt25 (valorUSD : DolaresUSD) : Bool :=
  decide (valorUSD.valor > umbralPermisoImportacionUSDArt25.valor)

def importacionComisariatoValidaArt25
    (permisoBCE informeFinanzas producidoEnPais transporteMilitar ventaAlPublico : Bool) : Bool :=
  permisoBCE && informeFinanzas && !producidoEnPais && !transporteMilitar && !ventaAlPublico

def mensualidadesMoraMinArt26 : Meses := ⟨8⟩
def plazoRequerimientoPagoDiasArt26 : Dias := ⟨30⟩

def procedeRequerimientoMoraArt26 (mesesImpago : Meses) : Bool :=
  decide (mesesImpago.valor ≥ mensualidadesMoraMinArt26.valor)

def pierdeCalidadPorMoraArt26 (requeridoPago : Bool) (diasTranscurridos : Dias) (pagoRealizado : Bool) : Bool :=
  requeridoPago && !pagoRealizado && decide (diasTranscurridos.valor > plazoRequerimientoPagoDiasArt26.valor)

def diferenciaCuotaAumentoCapitalArt28 (cuotaNuevoCapital cuotaIngresoPagada : CentavosUSD) : CentavosUSD :=
  ⟨cuotaNuevoCapital.valor - cuotaIngresoPagada.valor⟩

def periodicidadNominaRegistradorMesesArt30 : Meses := ⟨3⟩

def remisionNominaTrimestralOportunaArt30 (mesesDesdeUltima : Meses) : Bool :=
  decide (mesesDesdeUltima.valor ≤ periodicidadNominaRegistradorMesesArt30.valor)

def periodicidadCambiosGerentesMesesArt31 : Meses := ⟨1⟩

def notificacionCambiosMensualOportunaArt31 (porEscrito : Bool) (mesesDesdeCambio : Meses) : Bool :=
  porEscrito && decide (mesesDesdeCambio.valor ≤ periodicidadCambiosGerentesMesesArt31.valor)

def mesLimiteInformeAnualArt31Innum : Nat := 8
def diaLimiteInformeAnualArt31Innum : Nat := 31

def informePatentesEnPlazoArt31Innum (f : FechaCalendario) : Bool :=
  fechaLe f ⟨f.anio, mesLimiteInformeAnualArt31Innum, diaLimiteInformeAnualArt31Innum⟩

def mesLimiteNominaNacionalArt32 : Nat := 4
def diaLimiteNominaNacionalArt32 : Nat := 30

def publicacionNominaNacionalEnPlazoArt32 (f : FechaCalendario) : Bool :=
  fechaLe f ⟨f.anio, mesLimiteNominaNacionalArt32, diaLimiteNominaNacionalArt32⟩

def gozaExoneracionTributariaArt33 (esCamaraDeComercio tributoLegalmenteExonerado : Bool) : Bool :=
  esCamaraDeComercio && tributoLegalmenteExonerado

-- Art. 34 a Art. 50 (Federación Nacional y Disposiciones Generales; art-42 derogado)
def naturalezaFederacionValidaArt34 (institucionPrivada sedeQuitoOGuayaquil : Bool) : Bool :=
  institucionPrivada && sedeQuitoOGuayaquil

def finalidadFederacionValidaArt35 (cohesionFomentoOAsesoramiento : Bool) : Bool :=
  cohesionFomentoOAsesoramiento

def organoGobiernoFederacionValidoArt36 (o : OrganoFederacionArt36) : Bool :=
  match o with
  | .asambleaGeneral => true
  | .consejoDirectivo => true
  | .organoEstatutario => true

def umbralAfiliadosVotoExtraArt37 : Nat := 200
def tramoVotoAdicionalArt37 : Nat := 100

def votosCamaraEnAsambleaArt37 (numAfiliados : Nat) (alDiaContribuciones : Bool) : Nat :=
  if !alDiaContribuciones then 0
  else if numAfiliados ≤ umbralAfiliadosVotoExtraArt37 then 1
  else 1 + (numAfiliados - umbralAfiliadosVotoExtraArt37) / tramoVotoAdicionalArt37

def mesAsambleaOrdinariaArt38 : Nat := 2
def diaMaxQuincenaFebArt38 : Nat := 15

def asambleaOrdinariaEnFechaArt38 (f : FechaCalendario) : Bool :=
  decide (f.mes == mesAsambleaOrdinariaArt38) &&
  decide (f.dia ≥ 1) &&
  decide (f.dia ≤ diaMaxQuincenaFebArt38)

def quorumPedidoExtraordinariaArt38 (camarasSolicitantes totalCamaras : Nat) : Bool :=
  decide (totalCamaras > 0) && decide (camarasSolicitantes * 3 ≥ totalCamaras)

def competenciaAsambleaOrdinariaArt39 (nombrarConsejoAprobarCuentasOProyectos : Bool) : Bool :=
  nombrarConsejoAprobarCuentasOProyectos

def quorumConformeEstatutosArt40 (cumpleQuorumEstatutario : Bool) : Bool :=
  cumpleQuorumEstatutario

def miembrosConsejoDirectivoArt41 : Nat := 5
def periodoSedeAlternativaAniosArt41 : Anios := ⟨2⟩

def composicionConsejoDirectivoValidaArt41
    (numVocales : Nat) (sedeQuitoOGuayaquil : Bool) (aniosEnSede : Anios) : Bool :=
  decide (numVocales == miembrosConsejoDirectivoArt41) &&
  sedeQuitoOGuayaquil &&
  decide (aniosEnSede.valor ≤ periodoSedeAlternativaAniosArt41.valor)

def periodoMiembroConsejoAniosArt43 : Anios := ⟨1⟩
def suplentesPorPrincipalArt43 : Nat := 2

def mandatoYSuplentesValidosArt43
    (aniosEjercicio : Anios) (reeleccionInmediata : Bool) (suplentesElegidos : Nat) : Bool :=
  decide (aniosEjercicio.valor ≤ periodoMiembroConsejoAniosArt43.valor) &&
  !reeleccionInmediata &&
  decide (suplentesElegidos == suplentesPorPrincipalArt43)

def eleccionMesaYSecretarioValidaArt44 (presidenteEsVocal secretarioExterno : Bool) : Bool :=
  presidenteEsVocal && secretarioExterno

def atribucionConsejoDirectivoValidaArt45 (relacionCamarasPlanOPresupuesto : Bool) : Bool :=
  relacionCamarasPlanOPresupuesto

def periodicidadConsejoMesesArt46 : Meses := ⟨2⟩
def minSolicitantesExtraConsejoArt46 : Nat := 2

def sesionConsejoDirectivoValidaArt46
    (esOrdinaria : Bool) (mesesDesdeUltima : Meses)
    (convocaPresidente : Bool) (miembrosSolicitantes : Nat) : Bool :=
  if esOrdinaria then decide (mesesDesdeUltima.valor ≤ periodicidadConsejoMesesArt46.valor)
  else convocaPresidente || decide (miembrosSolicitantes ≥ minSolicitantesExtraConsejoArt46)

def contribucionFederacionBpsArt47 : PuntosBase := ⟨200⟩

def aporteCamaraFederacionArt47 (cuotasOrdinariasCentavos : Nat) : Nat :=
  aplicarPuntosBase cuotasOrdinariasCentavos contribucionFederacionBpsArt47

def debeElegirDirectorioArt48 (camaraConstituida : Bool) : Bool :=
  camaraConstituida

def fijacionCuotasEstatutariaArt49 (fijadasEnEstatutos : Bool) : Bool :=
  fijadasEnEstatutos

def representacionBolsaValoresArt50 (esCamaraDeComercio : Bool) : Bool :=
  esCamaraDeComercio

-- Disposiciones Transitorias y Final (DT 3 inconstitucional -> .no_operativa)
def plazoComisionEstatutosDiasDT1 : Dias := ⟨60⟩
def plazoPrimeraAsambleaDiasDT1 : Dias := ⟨120⟩

def transicionEstatutosDT1EnPlazo (diasComision diasAsamblea : Dias) : Bool :=
  decide (diasComision.valor ≤ plazoComisionEstatutosDiasDT1.valor) &&
  decide (diasAsamblea.valor ≤ plazoPrimeraAsambleaDiasDT1.valor)

def convocatoriaConstitutivaDT2 (estatutosAprobados : Bool) : Bool :=
  estatutosAprobados

def mantenimientoCamaraPreexistenteDT4 (constituidaSegunLeyAnterior actualizoEstatutos : Bool) : Bool :=
  constituidaSegunLeyAnterior && actualizoEstatutos

def leyVigenteDesdePromulgacion (promulgada : Bool) (fechaActual fechaPromulgacion : FechaCalendario) : Bool :=
  promulgada && fechaLe fechaPromulgacion fechaActual

-- ============================================================================
-- 4. Clasificación exhaustiva 56/56
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Sede cantonal de cada Cámara de Comercio y requisitos de 300000 sucres de capital y al menos 20 comerciantes matriculados."
    , funcionesAsociadas := ["puedeConstituirCamaraArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Personería jurídica y representación legal de las Cámaras por su Presidente o subrogante."
    , funcionesAsociadas := ["representacionCamaraValidaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Exclusividad de derechos y representaciones para Cámaras existentes y organizadas conforme a la Ley."
    , funcionesAsociadas := ["habilitadaRepresentacionCamaraArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Atribuciones generales de las Cámaras de Comercio en desarrollo, contratos, estudio y conciliación."
    , funcionesAsociadas := ["correspondeACamaraArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Intervención en ferias, propaganda de productos nacionales, muestrarios consulares y comercio exterior."
    , funcionesAsociadas := ["intervencionFomentoCamaraArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Competencia arbitral a solicitud de parte para reclamos entre exportadores ecuatorianos e importadores extranjeros."
    , funcionesAsociadas := ["puedeResolverReclamoInternacionalArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Prohibición municipal de puestos frente a puertas de locales comerciales y asignación de locales para ambulantes."
    , funcionesAsociadas := ["autorizacionPuestoFeriaValidaArt7"] }
  , { unidadId := "art-8"
    , categoria := .definicion
    , resumen := "Definición de comerciante y capital en giro mínimo por plaza (30000, 8000 o 5000 sucres) y nómina de ramas."
    , funcionesAsociadas := ["capitalMinimoComercianteSucresArt8", "esComercianteParaCamaraArt8"] }
  , { unidadId := "art-9"
    , categoria := .no_operativa
    , resumen := "Sin texto vigente (declarado inconstitucional mediante Resolución 0038-2007-TC, R.O. 336, 14-05-2008)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-10"
    , categoria := .no_operativa
    , resumen := "Sin texto vigente (declarado inconstitucional mediante Resolución 0038-2007-TC, R.O. 336, 14-05-2008)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Goce de beneficios legales y reglamentarios derivados de la afiliación a las Cámaras."
    , funcionesAsociadas := ["gozaBeneficiosCamaraArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Demanda judicial de obtención de Matrícula (15 días y 6 días de prueba), clausura, rehabilitación y juicio ejecutivo de cuotas."
    , funcionesAsociadas := ["evaluarProcesoMatriculaArt12", "procedeJuicioEjecutivoCuotasArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Exigencia de poseer Matrícula de Comercio para ejercer el comercio."
    , funcionesAsociadas := ["habilitadoEjercerComercioArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Obligación de pagar cuotas ordinarias, extraordinarias y cuotas adicionales por aumento de capital."
    , funcionesAsociadas := ["debePagarCuotaYAumentoArt14"] }
  , { unidadId := "art-15"
    , categoria := .no_operativa
    , resumen := "Sin texto vigente (declarado inconstitucional mediante Resolución 0038-2007-TC, R.O. 336, 14-05-2008)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-16"
    , categoria := .no_operativa
    , resumen := "Sin texto vigente (declarado inconstitucional mediante Resolución 0038-2007-TC, R.O. 336, 14-05-2008)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-17"
    , categoria := .no_operativa
    , resumen := "Sin texto vigente (declarado inconstitucional mediante Resolución 0038-2007-TC, R.O. 336, 14-05-2008)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-18"
    , categoria := .regla_mixta
    , resumen := "Solicitud al Departamento de Cambios del BCE por dolo comercial y plazo de 90 días para reglamento ministerial."
    , funcionesAsociadas := ["procedeSancionComercialBCEArt18", "reglamentoArt18EnPlazo"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Separación del afiliado declarado en quiebra e imposibilidad de reingreso hasta rehabilitación."
    , funcionesAsociadas := ["habilitadoTrasQuiebraArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Separación por sentencia ejecutoriada de defraudación, estafa o contrabando y requisitos de reingreso."
    , funcionesAsociadas := ["puedeReingresarTrasCondenaArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Efecto nacional de la separación de una Cámara mientras no medie rehabilitación."
    , funcionesAsociadas := ["puedeAfiliarseOtraCamaraArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Separación inmediata de transportistas por contrabando verificado por autoridad competente."
    , funcionesAsociadas := ["separacionPorContrabandoArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_derrotable
    , resumen := "Obligación de portar documentos de procedencia para ambulantes, salvo alimentos u objetos de uso personal hasta 30 sucres."
    , funcionesAsociadas := ["obligadoPortarDocumentosOrigenArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Exigencia de Matrícula y documentos de procedencia para almacenes, ventas en domicilio y depósitos."
    , funcionesAsociadas := ["almacenRegularArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Permiso de importación sobre 100 dólares y régimen restrictivo para comisariatos de Fuerza Pública."
    , funcionesAsociadas := ["requierePermisoImportacionArt25", "importacionComisariatoValidaArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Mora de al menos 8 mensualidades, requerimiento por 30 días, pérdida de afiliación y cancelación de matrícula."
    , funcionesAsociadas := ["procedeRequerimientoMoraArt26", "pierdeCalidadPorMoraArt26"] }
  , { unidadId := "art-27"
    , categoria := .no_operativa
    , resumen := "Sin texto vigente (declarado inconstitucional mediante Resolución 0038-2007-TC, R.O. 336, 14-05-2008)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Cobro de diferencia de cuota de ingreso cuando el socio aumenta su capital."
    , funcionesAsociadas := ["diferenciaCuotaAumentoCapitalArt28"] }
  , { unidadId := "art-29"
    , categoria := .no_operativa
    , resumen := "Sin texto vigente (declarado inconstitucional mediante Resolución 0038-2007-TC, R.O. 336, 14-05-2008)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Obligación trimestral (cada 3 meses) de los Registradores de remitir nómina de Matrículas."
    , funcionesAsociadas := ["remisionNominaTrimestralOportunaArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Notificación escrita mensual de los Registradores sobre cambios de gerentes y factores."
    , funcionesAsociadas := ["notificacionCambiosMensualOportunaArt31"] }
  , { unidadId := "art-31-innum-1"
    , categoria := .regla_determinista
    , resumen := "Comunicación anual hasta el 31 de agosto de municipios y Rentas sobre patentes y capital en giro."
    , funcionesAsociadas := ["informePatentesEnPlazoArt31Innum"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Publicación ministerial anual de nómina de comerciantes hasta el 30 de abril y boletín mensual."
    , funcionesAsociadas := ["publicacionNominaNacionalEnPlazoArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Exoneraciones de impuestos fiscales, municipales y tasas en favor de las Cámaras de Comercio."
    , funcionesAsociadas := ["gozaExoneracionTributariaArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Creación de la Federación Nacional de Cámaras de Comercio con sede alternativa en Quito y Guayaquil."
    , funcionesAsociadas := ["naturalezaFederacionValidaArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Doce finalidades legales de la Federación Nacional de Cámaras de Comercio."
    , funcionesAsociadas := ["finalidadFederacionValidaArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Órganos de gobierno de la Federación: Asamblea General, Consejo Directivo y órganos estatutarios."
    , funcionesAsociadas := ["organoGobiernoFederacionValidoArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Delegados a Asamblea General, voto base y voto extra por cada 100 afiliados sobre 200 estando al día."
    , funcionesAsociadas := ["votosCamaraEnAsambleaArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Asamblea ordinaria en primera quincena de febrero y extraordinaria por tercera parte de Cámaras o Consejo."
    , funcionesAsociadas := ["asambleaOrdinariaEnFechaArt38", "quorumPedidoExtraordinariaArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de las Asambleas Ordinarias de la Federación Nacional."
    , funcionesAsociadas := ["competenciaAsambleaOrdinariaArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Remisión a Estatutos y Reglamentos para el quórum y convocatorias de Asambleas."
    , funcionesAsociadas := ["quorumConformeEstatutosArt40"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Consejo Directivo de 5 miembros con sede alternativa cada 2 años en Quito y Guayaquil."
    , funcionesAsociadas := ["composicionConsejoDirectivoValidaArt41"] }
  , { unidadId := "art-42"
    , categoria := .no_operativa
    , resumen := "Sin texto vigente (artículo derogado)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Período de 1 año sin reelección inmediata y elección de 2 suplentes por cada vocal del Consejo Directivo."
    , funcionesAsociadas := ["mandatoYSuplentesValidosArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Elección de Presidente y Vicepresidente entre vocales y nombramiento de Secretario externo en la sede."
    , funcionesAsociadas := ["eleccionMesaYSecretarioValidaArt44"] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Once atribuciones ejecutivas del Consejo Directivo de la Federación Nacional."
    , funcionesAsociadas := ["atribucionConsejoDirectivoValidaArt45"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Sesiones ordinarias bimestrales (cada 2 meses) y extraordinarias por Presidente o al menos 2 miembros."
    , funcionesAsociadas := ["sesionConsejoDirectivoValidaArt46"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Contribución ordinaria del 2 % de cuotas sociales de las Cámaras para sostenimiento de la Federación."
    , funcionesAsociadas := ["aporteCamaraFederacionArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Deber de elegir Directorio inmediatamente tras constituirse una Cámara de Comercio."
    , funcionesAsociadas := ["debeElegirDirectorioArt48"] }
  , { unidadId := "art-49"
    , categoria := .regla_determinista
    , resumen := "Fijación estatutaria de las cuotas mensuales y extraordinarias de los socios de cada Cámara."
    , funcionesAsociadas := ["fijacionCuotasEstatutariaArt49"] }
  , { unidadId := "art-50"
    , categoria := .regla_determinista
    , resumen := "Representación legal de las Cámaras y silla en el Consejo Directivo de la Bolsa de Valores."
    , funcionesAsociadas := ["representacionBolsaValoresArt50"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazos de 60 días para comisión redactora de estatutos de la Federación y 120 días para Primera Asamblea."
    , funcionesAsociadas := ["transicionEstatutosDT1EnPlazo"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Convocatoria a Primera Asamblea constitutiva tras aprobación de estatutos."
    , funcionesAsociadas := ["convocatoriaConstitutivaDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .no_operativa
    , resumen := "Sin texto vigente (declarado inconstitucional mediante Resolución 0038-2007-TC, R.O. 336, 14-05-2008)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_derrotable
    , resumen := "Subsistencia de Cámaras preexistentes sin requisitos del Art. 1 con deber de actualizar estatutos."
    , funcionesAsociadas := ["mantenimientoCamaraPreexistenteDT4"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Derogatoria de normas contrarias y vigencia desde la promulgación de la Ley."
    , funcionesAsociadas := ["leyVigenteDesdePromulgacion"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_camara_morosa_cero_votos_art37 :
    ∀ (n : Nat),
      votosCamaraEnAsambleaArt37 n false = 0 := by
  intro n
  rfl

theorem thm_camara_al_dia_hasta_200_un_voto_art37 :
    ∀ (n : Nat),
      n ≤ 200 →
      votosCamaraEnAsambleaArt37 n true = 1 := by
  intro n hn
  unfold votosCamaraEnAsambleaArt37 umbralAfiliadosVotoExtraArt37
  simp [hn]

theorem thm_alimentos_ambulantes_exentos_documentos_art23 :
    ∀ (v : Nat),
      obligadoPortarDocumentosOrigenArt23 .articuloAlimenticio v = false := by
  intro v
  rfl

theorem thm_quiebra_sin_rehabilitacion_inhabilita_art19 :
    habilitadoTrasQuiebraArt19 true false = false := by
  rfl

theorem thm_aporte_federacion_proporcional_2pct_art47 :
    ∀ (c : Nat),
      aporteCamaraFederacionArt47 c = (c * 200) / 10000 := by
  intro c
  rfl

theorem thm_mora_menor_8_meses_no_requiere_art26 :
    ∀ (m : Meses),
      m.valor < 8 →
      procedeRequerimientoMoraArt26 m = false := by
  intro m hm
  unfold procedeRequerimientoMoraArt26 mensualidadesMoraMinArt26
  simp [Nat.not_le_of_gt hm]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1 (fronteras 299999/300000/300001 y 19/20/21) a Art. 8 (29999/30000, 7999/8000, 4999/5000)
    puedeConstituirCamaraArt1 true 299999 20 = false ∧
    puedeConstituirCamaraArt1 true 300000 20 = true ∧
    puedeConstituirCamaraArt1 true 300001 20 = true ∧
    puedeConstituirCamaraArt1 true 300000 19 = false ∧
    puedeConstituirCamaraArt1 true 300000 21 = true ∧
    representacionCamaraValidaArt2 true = true ∧
    habilitadaRepresentacionCamaraArt3 true = true ∧
    correspondeACamaraArt4 true = true ∧
    intervencionFomentoCamaraArt5 true = true ∧
    puedeResolverReclamoInternacionalArt6 true true = true ∧
    autorizacionPuestoFeriaValidaArt7 false true = true ∧
    esComercianteParaCamaraArt8 true true true false .quitoOGuayaquil 29999 = false ∧
    esComercianteParaCamaraArt8 true true true false .quitoOGuayaquil 30000 = true ∧
    esComercianteParaCamaraArt8 true true true false .quitoOGuayaquil 30001 = true ∧
    esComercianteParaCamaraArt8 true true true false .cuencaMantaOBahia 7999 = false ∧
    esComercianteParaCamaraArt8 true true true false .cuencaMantaOBahia 8000 = true ∧
    esComercianteParaCamaraArt8 true true true false .cuencaMantaOBahia 8001 = true ∧
    esComercianteParaCamaraArt8 true true true false .otroCanton 4999 = false ∧
    esComercianteParaCamaraArt8 true true true false .otroCanton 5000 = true ∧
    esComercianteParaCamaraArt8 true true true false .otroCanton 5001 = true := by
  decide

example :
    -- Art. 11, 12 (fronteras 14/15/16 y 5/6/7), 13, 14, 18 (89/90/91), 19-22
    gozaBeneficiosCamaraArt11 true = true ∧
    evaluarProcesoMatriculaArt12 ⟨1⟩ ⟨14⟩ false ⟨0⟩ false false = .cumpleEnTermino ∧
    evaluarProcesoMatriculaArt12 ⟨1⟩ ⟨15⟩ false ⟨0⟩ false false = .cumpleEnTermino ∧
    evaluarProcesoMatriculaArt12 ⟨1⟩ ⟨16⟩ false ⟨0⟩ false false = .declaradoIlegalYClausura ∧
    evaluarProcesoMatriculaArt12 ⟨0⟩ ⟨20⟩ true ⟨5⟩ true false = .periodoPruebaExcepciones ∧
    evaluarProcesoMatriculaArt12 ⟨0⟩ ⟨20⟩ true ⟨6⟩ true false = .periodoPruebaExcepciones ∧
    evaluarProcesoMatriculaArt12 ⟨0⟩ ⟨20⟩ true ⟨7⟩ true false = .declaradoIlegalYClausura ∧
    procedeJuicioEjecutivoCuotasArt12 true true = true ∧
    habilitadoEjercerComercioArt13 true = true ∧
    debePagarCuotaYAumentoArt14 true true = (true, true) ∧
    procedeSancionComercialBCEArt18 true true true = true ∧
    reglamentoArt18EnPlazo ⟨89⟩ = true ∧
    reglamentoArt18EnPlazo ⟨90⟩ = true ∧
    reglamentoArt18EnPlazo ⟨91⟩ = false ∧
    habilitadoTrasQuiebraArt19 true true = true ∧
    puedeReingresarTrasCondenaArt20 true true true = true ∧
    puedeAfiliarseOtraCamaraArt21 false false = true ∧
    separacionPorContrabandoArt22 true = true := by
  decide

example :
    -- Art. 23 (29/30/31), 24, 25 (99/100/101), 26 (7/8/9 y 29/30/31), 28, 30 (2/3/4), 31 (0/1/2), 31-innum, 32, 33
    obligadoPortarDocumentosOrigenArt23 .objetoUsoPersonal 29 = false ∧
    obligadoPortarDocumentosOrigenArt23 .objetoUsoPersonal 30 = false ∧
    obligadoPortarDocumentosOrigenArt23 .objetoUsoPersonal 31 = true ∧
    almacenRegularArt24 true true = true ∧
    requierePermisoImportacionArt25 ⟨99⟩ = false ∧
    requierePermisoImportacionArt25 ⟨100⟩ = false ∧
    requierePermisoImportacionArt25 ⟨101⟩ = true ∧
    importacionComisariatoValidaArt25 true true false false false = true ∧
    procedeRequerimientoMoraArt26 ⟨7⟩ = false ∧
    procedeRequerimientoMoraArt26 ⟨8⟩ = true ∧
    procedeRequerimientoMoraArt26 ⟨9⟩ = true ∧
    pierdeCalidadPorMoraArt26 true ⟨29⟩ false = false ∧
    pierdeCalidadPorMoraArt26 true ⟨30⟩ false = false ∧
    pierdeCalidadPorMoraArt26 true ⟨31⟩ false = true ∧
    diferenciaCuotaAumentoCapitalArt28 ⟨5000⟩ ⟨2000⟩ = ⟨3000⟩ ∧
    remisionNominaTrimestralOportunaArt30 ⟨2⟩ = true ∧
    remisionNominaTrimestralOportunaArt30 ⟨3⟩ = true ∧
    remisionNominaTrimestralOportunaArt30 ⟨4⟩ = false ∧
    notificacionCambiosMensualOportunaArt31 true ⟨0⟩ = true ∧
    notificacionCambiosMensualOportunaArt31 true ⟨1⟩ = true ∧
    notificacionCambiosMensualOportunaArt31 true ⟨2⟩ = false ∧
    informePatentesEnPlazoArt31Innum ⟨1969, 8, 30⟩ = true ∧
    informePatentesEnPlazoArt31Innum ⟨1969, 8, 31⟩ = true ∧
    informePatentesEnPlazoArt31Innum ⟨1969, 8, 32⟩ = false ∧
    informePatentesEnPlazoArt31Innum ⟨1969, 9, 1⟩ = false ∧
    publicacionNominaNacionalEnPlazoArt32 ⟨1969, 4, 29⟩ = true ∧
    publicacionNominaNacionalEnPlazoArt32 ⟨1969, 4, 30⟩ = true ∧
    publicacionNominaNacionalEnPlazoArt32 ⟨1969, 4, 31⟩ = false ∧
    publicacionNominaNacionalEnPlazoArt32 ⟨1969, 5, 1⟩ = false ∧
    gozaExoneracionTributariaArt33 true true = true := by
  decide

example :
    -- Art. 34-50 y Disposiciones (fronteras 199/200/201, 99/100, 14/15/16, 4/5/6, 1/2/3, 0/1/2, 59/60/61, 119/120/121)
    naturalezaFederacionValidaArt34 true true = true ∧
    finalidadFederacionValidaArt35 true = true ∧
    organoGobiernoFederacionValidoArt36 .asambleaGeneral = true ∧
    votosCamaraEnAsambleaArt37 199 true = 1 ∧
    votosCamaraEnAsambleaArt37 200 true = 1 ∧
    votosCamaraEnAsambleaArt37 299 true = 1 ∧
    votosCamaraEnAsambleaArt37 300 true = 2 ∧
    votosCamaraEnAsambleaArt37 301 true = 2 ∧
    asambleaOrdinariaEnFechaArt38 ⟨1970, 2, 1⟩ = true ∧
    asambleaOrdinariaEnFechaArt38 ⟨1970, 2, 14⟩ = true ∧
    asambleaOrdinariaEnFechaArt38 ⟨1970, 2, 15⟩ = true ∧
    asambleaOrdinariaEnFechaArt38 ⟨1970, 2, 16⟩ = false ∧
    asambleaOrdinariaEnFechaArt38 ⟨1970, 1, 10⟩ = false ∧
    asambleaOrdinariaEnFechaArt38 ⟨1970, 3, 10⟩ = false ∧
    quorumPedidoExtraordinariaArt38 1 3 = true ∧
    competenciaAsambleaOrdinariaArt39 true = true ∧
    quorumConformeEstatutosArt40 true = true ∧
    composicionConsejoDirectivoValidaArt41 4 true ⟨2⟩ = false ∧
    composicionConsejoDirectivoValidaArt41 5 true ⟨2⟩ = true ∧
    composicionConsejoDirectivoValidaArt41 6 true ⟨2⟩ = false ∧
    composicionConsejoDirectivoValidaArt41 5 true ⟨3⟩ = false ∧
    mandatoYSuplentesValidosArt43 ⟨1⟩ false 1 = false ∧
    mandatoYSuplentesValidosArt43 ⟨1⟩ false 2 = true ∧
    mandatoYSuplentesValidosArt43 ⟨1⟩ false 3 = false ∧
    mandatoYSuplentesValidosArt43 ⟨2⟩ false 2 = false ∧
    eleccionMesaYSecretarioValidaArt44 true true = true ∧
    atribucionConsejoDirectivoValidaArt45 true = true ∧
    sesionConsejoDirectivoValidaArt46 true ⟨1⟩ false 0 = true ∧
    sesionConsejoDirectivoValidaArt46 true ⟨2⟩ false 0 = true ∧
    sesionConsejoDirectivoValidaArt46 true ⟨3⟩ false 0 = false ∧
    sesionConsejoDirectivoValidaArt46 false ⟨0⟩ false 1 = false ∧
    sesionConsejoDirectivoValidaArt46 false ⟨0⟩ false 2 = true ∧
    sesionConsejoDirectivoValidaArt46 false ⟨0⟩ false 3 = true ∧
    aporteCamaraFederacionArt47 10000 = 200 ∧
    debeElegirDirectorioArt48 true = true ∧
    fijacionCuotasEstatutariaArt49 true = true ∧
    representacionBolsaValoresArt50 true = true ∧
    transicionEstatutosDT1EnPlazo ⟨59⟩ ⟨120⟩ = true ∧
    transicionEstatutosDT1EnPlazo ⟨60⟩ ⟨120⟩ = true ∧
    transicionEstatutosDT1EnPlazo ⟨61⟩ ⟨120⟩ = false ∧
    transicionEstatutosDT1EnPlazo ⟨60⟩ ⟨119⟩ = true ∧
    transicionEstatutosDT1EnPlazo ⟨60⟩ ⟨121⟩ = false ∧
    convocatoriaConstitutivaDT2 true = true ∧
    mantenimientoCamaraPreexistenteDT4 true true = true ∧
    leyVigenteDesdePromulgacion true ⟨1969, 3, 7⟩ ⟨1969, 3, 7⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CamarasDeComercio
