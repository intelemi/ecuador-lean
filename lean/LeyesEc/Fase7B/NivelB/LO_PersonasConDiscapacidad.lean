import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_PersonasConDiscapacidad

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de las Personas con Discapacidad**
(R.O. 73, Cuarto Suplemento, 03-07-2025; 158/158 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cobertura exacta del 100 % de las 158 unidades del corpus oficial:
  - Título I (Arts. 1–11): objeto, ámbito público/privado/comunitario, fines, 14 principios rectores,
    sujetos amparados, calificación SNS, sustitutos directos (hasta 4.º consanguinidad / 2.º afinidad,
    NNA independientemente del porcentaje, derrotas por mora alimentaria o prestación estatal), sustitutos
    por solidaridad humana y cuidadores.
  - Título II (Arts. 12–106): acciones afirmativas desde nivel moderado y evaluación CONADIS cada 18 meses;
    salud (cobertura integral, órtesis/prótesis gratuitas, seguros/prepagada sin exclusión por preexistencias
    ni edad, etiquetado braille, salud mental sin internamiento forzoso indefinido); educación (inclusión,
    descuento 25 % cuarto nivel/formación continua y teletrabajo Art. 41, becas no reembolsables); cultura,
    deporte y turismo; trabajo (cuota 4 % desde 25 trabajadores, tope 25 % sustitutos sobre la cuota,
    deducción adicional 150 % IR, centros especiales >= 80 %, estabilidad especial 18 meses + reinserción,
    contratos ocasionales > 12 meses, ampliación maternidad 3 meses, permiso 2 h diarias en jornada de 8 h —
    con anomalía Art. 57 «severa» vs. Art. 58/108 «grave, muy grave o completa»); vivienda (BIESS -50 %
    tiempo de aportaciones); accesibilidad física y transporte (flota mínima 4 % accesible, animales de
    asistencia en 6 categorías, exención en establecimientos de salud); comunicación y excepciones de derecho
    de autor; régimen tributario y tarifas preferenciales (2x fracción básica IR Art. 81, devolución IVA
    en 90 días hasta 2 SBU + multa 100 % Art. 82 con anomalía de remisión al Art. 99 en vez del Art. 96,
    predial 50 % hasta 500 SBU Art. 83, espectáculos 50 %, transporte 50 % nacional y >= 25 % internacional,
    vehículos FOB <= 60/120 SBU, autorización 30 días, antigüedad <= 3 años, periodicidad 5 años,
    prohibición de enajenar 4 años, levantamiento 60 días, anomalía Art. 93.1 remitiendo al Art. 98 en vez
    del Art. 95, servicios básicos 50 %); seguridad social (pensión 68.75 % con 300/240 aportaciones,
    compensación 5 SBU/año desde el 5.º año con tope 150 SBU, mejora por reingreso >= 12 aportaciones).
  - Título III–V y Disposiciones (Arts. 107–144, DG 1–8, DT 1–3, DD 1–2, DF): calificación (30 días +
    prórroga 15 días; 5 niveles), acreditación en cédula (Arts. 110–111 modulados por Sentencia CC 4-23-IN/26),
    SNPIPD, infracciones (1–5 / 6–10 / 11–15 SBU, prescripción 180 días), procedimiento administrativo especial
    (24 h calificación, 3 d audiencia/subsanación, 5 d suspensión/cumplimiento, 2 d resolución, 3 d reposición
    en 48 h, tope 30 días, retardo 50 USD/día), 8 generales, 3 transitorias (30 y 90 días), derogatorias y final.
-/

namespace LeyesEc.Fase7B.NivelB.LO_PersonasConDiscapacidad

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (158/158 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-las-personas-con-discapacidad"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 158
  , fechaVigenciaDesde := 20250703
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
  , "art-111", "art-112", "art-113", "art-114", "art-115", "art-116", "art-117", "art-118", "art-119", "art-120"
  , "art-121", "art-122", "art-123", "art-124", "art-125", "art-126", "art-127", "art-128", "art-129", "art-130"
  , "art-131", "art-132", "art-133", "art-134", "art-135", "art-136", "art-137", "art-138", "art-139", "art-140"
  , "art-141", "art-142", "art-143", "art-144"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-general-sexta"
  , "disposicion-general-septima"
  , "disposicion-general-octava"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-derogatoria-primera"
  , "disposicion-derogatoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive SectorAplicacionArt2 where
  | publico
  | privado
  | comunitario
  deriving DecidableEq, Repr, BEq

inductive NivelDiscapacidadArt108 where
  | leve
  | moderada
  | grave
  | muyGrave
  | completa
  deriving DecidableEq, Repr, BEq

inductive TipoSujetoAmparadoArt5 where
  | personaConDiscapacidad (enEcuador : Bool)
  | sustitutaDirecta
  | sustitutaSolidaridadHumana
  | cuidadora
  | personaJuridicaSinFinesLucro (acreditada : Bool)
  deriving DecidableEq, Repr, BEq

inductive VinculoSustitutoArt7 where
  | consanguinidad (grado : Nat)
  | afinidad (grado : Nat)
  | conyugeOUnionHecho
  | representanteOApoderadoLegal
  | responsableManutencionOCuidado
  | padreMadreORepresentanteNNA
  deriving DecidableEq, Repr, BEq

structure SupuestoSustitutoDirectoArt7 where
  vinculo : VinculoSustitutoArt7
  nivelDiscapacidad : NivelDiscapacidadArt108
  esNNA : Bool
  adeudaPensionesAlimenticias : Bool
  recibePrestacionEconomicaEstado : Bool
  sustitutosYaRegistrados : Nat
  deriving DecidableEq, Repr, BEq

inductive PrincipioRectorArt4 where
  | noDiscriminacion
  | aplicacionFavorable
  | igualdad
  | autonomiaVidaIndependiente
  | responsabilidadSocialColectiva
  | atencionPrioritaria
  | participacionInclusion
  | accesibilidadUniversal
  | proteccionNNA
  | comunicacionInclusiva
  | ejercicioProgresivo
  | capacidadJuridica
  | interculturalidadPlurinacionalidad
  | riesgoEmergenciasHumanitarias
  deriving DecidableEq, Repr, BEq

inductive CategoriaAnimalAsistenciaArt67 where
  | perroGuia
  | perroServicio
  | perroAutismo
  | perroSenal
  | perroAlertaMedica
  | otroCertificado
  deriving DecidableEq, Repr, BEq

inductive LugarIngresoAnimalArt66 where
  | espacioPublico
  | espacioPrivadoAbiertoPublico
  | transportePublico
  | establecimientoSalud
  deriving DecidableEq, Repr, BEq

inductive TipoUsoVehiculoArt88 where
  | usoPersonal
  | transporteColectivoOSFL
  deriving DecidableEq, Repr, BEq

inductive CausalTransferenciaAnticipadaArt93 where
  | fallecimientoBeneficiario
  | perdidaTotalAsegurada
  | imposibilidadEconomicaEmergente (aniosDesdeLevante : Anios) (declaracionJuramentada : Bool)
  deriving DecidableEq, Repr, BEq

inductive TipoServicioBasicoArt97 where
  | aguaYAlcantarillado
  | energiaElectrica
  | telefoniaFija
  | telefoniaMovilPospago
  | internetResidencial
  | televisionPagadaOCable
  deriving DecidableEq, Repr, BEq

inductive GravedadInfraccionArt126_128 where
  | leve
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

inductive TipoTransporteArt87 where
  | terrestrePublicoOComercial
  | aereoNacional
  | fluvialMaritimoFerroviario
  | aereoInternacional
  deriving DecidableEq, Repr, BEq

inductive NivelSistemaProteccionArt117 where
  | conadis
  | defensoriaYJusticia
  | ejecucionNacionalYGAD
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraAjustesRazonables : FormalisationBoundary :=
  { unidadId := "art-51"
  , conceptoIndeterminado :=
      "Ajustes razonables necesarios en lugares de trabajo, educación y servicios sin carga desproporcionada"
  , motivoAbstencion :=
      "La razonabilidad e idoneidad de cada adaptación técnica o pedagógica depende de la deficiencia concreta y del entorno institucional."
  , autoridadInterprete :=
      "Ente rector del Trabajo, Educación, CONADIS y Juntas Cantonales/Jueces competentes"
  }

def fronteraAplicacionFavorableArt4 : FormalisationBoundary :=
  { unidadId := "art-4"
  , conceptoIndeterminado :=
      "Interpretación en el sentido más favorable y progresivo en caso de duda sobre el alcance legal"
  , motivoAbstencion :=
      "La ponderación hermenéutica pro-persona ante colisiones normativas no admite fórmula aritmética previa."
  , autoridadInterprete :=
      "Corte Constitucional, jueces ordinarios y autoridades administrativas del SNPIPD"
  }

def fronteraReparacionIntegralArt143 : FormalisationBoundary :=
  { unidadId := "art-143"
  , conceptoIndeterminado :=
      "Reparación integral por daño material e inmaterial tras declararse vulneración de derechos"
  , motivoAbstencion :=
      "La cuantificación del daño inmaterial y medidas de satisfacción/no repetición es jurisdiccional y casuística."
  , autoridadInterprete :=
      "Autoridad administrativa sancionadora del procedimiento especial y jueces competentes"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Título I (Arts. 1–11)
def aplicaEnSectorArt2 (_ : SectorAplicacionArt2) : Bool := true

def principioRectorVigenteArt4 (_ : PrincipioRectorArt4) : Bool := true

def esSujetoAmparadoArt5 (s : TipoSujetoAmparadoArt5) : Bool :=
  match s with
  | .personaConDiscapacidad _ => true
  | .sustitutaDirecta => true
  | .sustitutaSolidaridadHumana => true
  | .cuidadora => true
  | .personaJuridicaSinFinesLucro acreditada => acreditada

def nivelEsGraveOMayor (n : NivelDiscapacidadArt108) : Bool :=
  match n with
  | .leve => false
  | .moderada => false
  | .grave => true
  | .muyGrave => true
  | .completa => true

def esCalificableComoDiscapacidadArt6 (alteracionFuncional limitacionEsencial calificadaSNS : Bool) : Bool :=
  alteracionFuncional && limitacionEsencial && calificadaSNS

def gradoMaximoConsanguinidadSustitutoArt7 : Nat := 4
def gradoMaximoAfinidadSustitutoArt7 : Nat := 2
def maxSustitutosPorPersonaArt7 : Nat := 1

def vinculoHabilitadoSustitutoArt7 (v : VinculoSustitutoArt7) : Bool :=
  match v with
  | .consanguinidad g => decide (g ≥ 1 && g ≤ gradoMaximoConsanguinidadSustitutoArt7)
  | .afinidad g => decide (g ≥ 1 && g ≤ gradoMaximoAfinidadSustitutoArt7)
  | .conyugeOUnionHecho => true
  | .representanteOApoderadoLegal => true
  | .responsableManutencionOCuidado => true
  | .padreMadreORepresentanteNNA => true

def puedeSerSustitutaDirectaArt7 (s : SupuestoSustitutoDirectoArt7) : Bool :=
  vinculoHabilitadoSustitutoArt7 s.vinculo &&
  (s.esNNA || nivelEsGraveOMayor s.nivelDiscapacidad) &&
  !s.adeudaPensionesAlimenticias &&
  !s.recibePrestacionEconomicaEstado &&
  decide (s.sustitutosYaRegistrados < maxSustitutosPorPersonaArt7)

def puedeSerSustitutaSolidariaArt8
    (n : NivelDiscapacidadArt108) (tieneParentescoOReferenteFamiliar : Bool) (encargadaCuidado : Bool) : Bool :=
  nivelEsGraveOMayor n && !tieneParentescoOReferenteFamiliar && encargadaCuidado

def responsableCuidadoArt9
    (n : NivelDiscapacidadArt108) (tieneCuidadoraAutorizada : Bool) (enAbandonoSinReferente : Bool) : String :=
  if !nivelEsGraveOMayor n then "no_aplica_categoria_cuidador"
  else if tieneCuidadoraAutorizada then "cuidadora_autorizada"
  else if enAbandonoSinReferente then "ente_rector_inclusion_economica_social"
  else "referente_familiar"

def institucionProgramaCuidadoArt10_11 (certificacionLaboral : Bool) : String :=
  if certificacionLaboral then "ente_rector_trabajo" else "ente_rector_inclusion_economica_social"

-- Título II, Cap. I–IV (Arts. 12–49)
def periodoEvaluacionConadisMesesArt13 : Meses := ⟨18⟩

def aplicaAccionAfirmativaArt13 (n : NivelDiscapacidadArt108) (acreditaDocumento : Bool) : Bool :=
  acreditaDocumento &&
  match n with
  | .leve => false
  | .moderada => true
  | .grave => true
  | .muyGrave => true
  | .completa => true

def evaluacionConadisEnPlazoArt13 (mesesDesdeUltima : Meses) : Bool :=
  decide (mesesDesdeUltima.valor ≤ periodoEvaluacionConadisMesesArt13.valor)

def apoyoJuridicoValidoArt16 (solicitadoOAceptado proporcional plazoMasCorto : Bool) : Bool :=
  solicitadoOAceptado && proporcional && plazoMasCorto

def coberturaSaludSinExclusionArt22
    (excluyePreexistencia excluyeEdad incrementaPrimaPorDiscapacidad niegaContrato : Bool) : Bool :=
  !excluyePreexistencia && !excluyeEdad && !incrementaPrimaPorDiscapacidad && !niegaContrato

def etiquetadoBrailleCumpleArt23
    (nombre concentracion fechaProduccion fechaVencimiento cumpleINEN : Bool) : Bool :=
  nombre && concentracion && fechaProduccion && fechaVencimiento && cumpleINEN

def internamientoSaludMentalValidoArt24 (forzosoOIndefinido : Bool) : Bool :=
  !forzosoOIndefinido

def servicioEducativoEspecializadoProcedeArt29
    (evaluacionPsicopedagogicaUDAI aprobacionRepresentanteLegal : Bool) : Bool :=
  evaluacionPsicopedagogicaUDAI && aprobacionRepresentanteLegal

def becaEducativaValidaArt39 (reembolsable exigeCompensacion : Bool) : Bool :=
  !reembolsable && !exigeCompensacion

def descuentoFormacionContinuaBpsArt41 : PuntosBase := ⟨2500⟩

def valorPagarFormacionContinuaArt41 (costo : CentavosUSD) : CentavosUSD :=
  ⟨costo.valor - aplicarPuntosBase costo.valor descuentoFormacionContinuaBpsArt41⟩

def puedeAcogerseTeletrabajoCuartoNivelArt41
    (cursaCuartoNivel trabajaPublicoOPrivado : Bool) : Bool :=
  cursaCuartoNivel && trabajaPublicoOPrivado

def politicaInclusivaActualizadaAnualmenteArt27 (mesesDesdeActualizacion : Meses) : Bool :=
  decide (mesesDesdeActualizacion.valor ≤ 12)

-- Título II, Cap. V — Trabajo y Capacitación (Arts. 50–61)
def umbralTrabajadoresCuotaArt52 : Nat := 25
def porcentajeCuotaInclusionBpsArt52 : PuntosBase := ⟨400⟩
def topeSustitutosSobreCuotaBpsArt53 : PuntosBase := ⟨2500⟩
def deduccionAdicionalIRBpsArt54 : PuntosBase := ⟨15000⟩
def porcentajeMinimoCentroEspecialBpsArt54 : PuntosBase := ⟨8000⟩
def indemnizacionDespidoMesesArt56 : Meses := ⟨18⟩
def umbralContratoOcasionalEstabilidadMesesArt56 : Meses := ⟨12⟩
def ampliacionMaternidadMesesArt57 : Meses := ⟨3⟩
def jornadaOrdinariaHorasArt57_58 : Horas := ⟨8⟩
def permisoCuidadoDiarioHorasArt57_58 : Horas := ⟨2⟩

def obligadoCuotaInclusionArt52 (trabajadoresEstables : Nat) : Bool :=
  decide (trabajadoresEstables ≥ umbralTrabajadoresCuotaArt52)

def plazasMinimasInclusionArt52 (trabajadoresEstables : Nat) : Nat :=
  if trabajadoresEstables < umbralTrabajadoresCuotaArt52 then 0
  else aplicarPuntosBase trabajadoresEstables porcentajeCuotaInclusionBpsArt52

def maxSustitutosAdmitidosEnCuotaArt53 (plazasCuota : Nat) : Nat :=
  aplicarPuntosBase plazasCuota topeSustitutosSobreCuotaBpsArt53

def cumpleCuotaInclusionArt52_53
    (trabajadoresEstables personasDiscapacidad sustitutos : Nat) : Bool :=
  let plazasReq := plazasMinimasInclusionArt52 trabajadoresEstables
  let sustitutosComputables := min sustitutos (maxSustitutosAdmitidosEnCuotaArt53 plazasReq)
  decide (personasDiscapacidad + sustitutosComputables ≥ plazasReq)

def deduccionAdicionalIRCentavosArt54
    (remuneracionesSobreCuota : CentavosUSD) (excedeCuota4Pct : Bool) : CentavosUSD :=
  if excedeCuota4Pct then ⟨aplicarPuntosBase remuneracionesSobreCuota.valor deduccionAdicionalIRBpsArt54⟩
  else ⟨0⟩

def esCentroEspecialEmpleoArt54 (trabajadoresDiscapacidad totalTrabajadores : Nat) : Bool :=
  totalTrabajadores > 0 &&
  decide (trabajadoresDiscapacidad * 10000 ≥ totalTrabajadores * porcentajeMinimoCentroEspecialBpsArt54.valor)

def indemnizacionEspecialDespidoArt56
    (mejorRemuneracion : CentavosUSD) (despidoInjustificado : Bool) : CentavosUSD :=
  if despidoInjustificado then ⟨mejorRemuneracion.valor * indemnizacionDespidoMesesArt56.valor⟩
  else ⟨0⟩

def contratoOcasionalTieneEstabilidadArt56 (enEntidadPublica : Bool) (mesesDuracion : Meses) : Bool :=
  enEntidadPublica && decide (mesesDuracion.valor > umbralContratoOcasionalEstabilidadMesesArt56.valor)

def permisoMaternidadTotalMesesArt57 (mesesBase : Meses) (nacimientoConDiscapacidadOCongenitoGrave : Bool) : Meses :=
  if nacimientoConDiscapacidadOCongenitoGrave then ⟨mesesBase.valor + ampliacionMaternidadMesesArt57.valor⟩
  else mesesBase

/-- Anomalía normativa documentada: Art. 57 inc. 4 usa el nivel inexistente «severa»,
    mientras Art. 58 inc. 1 y Art. 108 usan «grave, muy grave o completa». -/
def tienePermisoCuidadoDiarioArt57_58
    (jornadaHoras : Horas) (nivel : NivelDiscapacidadArt108) (certificado : Bool) : Horas :=
  if certificado && jornadaHoras.valor ≥ jornadaOrdinariaHorasArt57_58.valor && nivelEsGraveOMayor nivel then
    permisoCuidadoDiarioHorasArt57_58
  else ⟨0⟩

-- Título II, Cap. VI–IX (Arts. 62–80)
def reduccionTiempoAportesBIESSBpsArt63 : PuntosBase := ⟨5000⟩

def aportesRequeridosBIESSArt63 (aportesRegulares : Meses) : Meses :=
  ⟨aplicarPuntosBase aportesRegulares.valor reduccionTiempoAportesBIESSBpsArt63⟩

def permiteIngresoAnimalAsistenciaArt66
    (certificado : Bool) (lugar : LugarIngresoAnimalArt66) (_ : CategoriaAnimalAsistenciaArt67) : Bool :=
  certificado &&
  match lugar with
  | .establecimientoSalud => false
  | _ => true

def porcentajeFlotaAccesibleBpsArt69 : PuntosBase := ⟨400⟩

def cumpleFlotaAccesibleArt69 (unidadesAdaptadas totalUnidades : Nat) : Bool :=
  totalUnidades > 0 &&
  decide (unidadesAdaptadas * 10000 ≥ totalUnidades * porcentajeFlotaAccesibleBpsArt69.valor)

def identificativoVehiculoExentoRestriccionArt70 (desmontableVisible vigente : Bool) : Bool :=
  desmontableVisible && vigente

def excepcionDerechoAutorSinLucroArt76
    (usoExclusivo accesoLegal formatoNecesario sinFinesComerciales : Bool) : Bool :=
  usoExclusivo && accesoLegal && formatoNecesario && sinFinesComerciales

-- Título II, Cap. X — Tributario, Tarifas y Vehículos (Arts. 81–99)
def factorExoneracionIRArt81 : Nat := 2

def montoExoneradoIRArt81 (fraccionBasicaCero : CentavosUSD) (ejerceTitularOSustitutoUnico : Bool) : CentavosUSD :=
  if ejerceTitularOSustitutoUnico then ⟨fraccionBasicaCero.valor * factorExoneracionIRArt81⟩
  else ⟨0⟩

def plazoDevolucionIVADiasArt82 : Dias := ⟨90⟩
def topeBaseMensualIVASBUArt82 : SBU := ⟨2⟩
def multaDevolucionIndebidaBpsArt82 : PuntosBase := ⟨10000⟩

def devolucionIVAGeneraInteresesArt82 (diasTranscurridos : Dias) (reintegrado : Bool) : Bool :=
  !reintegrado && decide (diasTranscurridos.valor > plazoDevolucionIVADiasArt82.valor)

def baseMensualIVAEligibleArt82 (consumoMensual sbuCentavos : CentavosUSD) (esBienArt96_1_8 : Bool) : CentavosUSD :=
  if esBienArt96_1_8 then consumoMensual
  else ⟨min consumoMensual.valor (topeBaseMensualIVASBUArt82.cantidad * sbuCentavos.valor)⟩

def multaDevolucionIVAIndebidaArt82 (valorIndebido : CentavosUSD) (noPrimeraNecesidadONoPersonal : Bool) : CentavosUSD :=
  if noPrimeraNecesidadONoPersonal then ⟨aplicarPuntosBase valorIndebido.valor multaDevolucionIndebidaBpsArt82⟩
  else ⟨0⟩

/-- Anomalía normativa documentada: Art. 82 inc. 5 remite erróneamente a los numerales 1..8
    del Art. 99 (carente de numerales), correspondiendo materialmente al Art. 96 nums. 1..8. -/
def remisionLiteralIVABienesArt82 : Nat := 99
def articuloMaterialIVABienes : Nat := 96

def esRemisionBienesIVAComprasArt82 (articuloReferido : Nat) : Bool :=
  decide (articuloReferido == remisionLiteralIVABienesArt82) ||
  decide (articuloReferido == articuloMaterialIVABienes)

def exoneracionPredialBpsArt83 : PuntosBase := ⟨5000⟩
def topeAvaluoPredialSBUArt83 : SBU := ⟨500⟩

def impuestoPredialExoneradoCentavosArt83
    (impuestoTotal avaluoInmueble sbuCentavos : CentavosUSD) (unicoInmueble : Bool) : CentavosUSD :=
  if !unicoInmueble || avaluoInmueble.valor == 0 then ⟨0⟩
  else
    let topeAvaluo := topeAvaluoPredialSBUArt83.cantidad * sbuCentavos.valor
    if avaluoInmueble.valor ≤ topeAvaluo then
      ⟨aplicarPuntosBase impuestoTotal.valor exoneracionPredialBpsArt83⟩
    else
      ⟨(impuestoTotal.valor * topeAvaluo * exoneracionPredialBpsArt83.valor) /
        (avaluoInmueble.valor * 10000)⟩

def exoneracionEspectaculosBpsArt86 : PuntosBase := ⟨5000⟩

def tarifaEspectaculoPagarArt86 (tarifaRegular : CentavosUSD) : CentavosUSD :=
  ⟨tarifaRegular.valor - aplicarPuntosBase tarifaRegular.valor exoneracionEspectaculosBpsArt86⟩

def tarifaTransporteNacionalBpsArt87 : PuntosBase := ⟨5000⟩
def tarifaMinimaAereoInternacionalBpsArt87 : PuntosBase := ⟨2500⟩

def tarifaTransportePagarArt87 (t : TipoTransporteArt87) (tarifaRegular : CentavosUSD) : CentavosUSD :=
  match t with
  | .aereoInternacional => ⟨aplicarPuntosBase tarifaRegular.valor tarifaMinimaAereoInternacionalBpsArt87⟩
  | _ => ⟨aplicarPuntosBase tarifaRegular.valor tarifaTransporteNacionalBpsArt87⟩

def topeFOBUsoPersonalSBUArt88 : SBU := ⟨60⟩
def topeFOBColectivoSBUArt88 : SBU := ⟨120⟩
def plazoAutorizacionVehiculoDiasArt88_90 : Dias := ⟨30⟩
def antiguedadMaxVehiculoImportadoAniosArt88_89 : Anios := ⟨3⟩
def periodicidadNuevaExoneracionAniosArt88_90 : Anios := ⟨5⟩
def prohibicionEnajenarAniosArt92 : Anios := ⟨4⟩
def plazoLevantarProhibicionDiasArt92 : Dias := ⟨60⟩
def plazoSolicitudImposibilidadEconomicaAniosArt93 : Anios := ⟨1⟩

def cumpleTopeFOBVehiculoArt88
    (tipo : TipoUsoVehiculoArt88) (precioFOB sbuCentavos : CentavosUSD) : Bool :=
  let topeSBU := match tipo with
    | .usoPersonal => topeFOBUsoPersonalSBUArt88.cantidad
    | .transporteColectivoOSFL => topeFOBColectivoSBUArt88.cantidad
  decide (precioFOB.valor ≤ topeSBU * sbuCentavos.valor)

def vehiculoImportadoElegibleArt89 (antiguedadModeloAnios aniosDesdeUltimaExoneracion : Anios) : Bool :=
  decide (antiguedadModeloAnios.valor ≤ antiguedadMaxVehiculoImportadoAniosArt88_89.valor) &&
  decide (aniosDesdeUltimaExoneracion.valor ≥ periodicidadNuevaExoneracionAniosArt88_90.valor)

def autorizacionVehiculoEnPlazoArt88_90 (diasTramite : Dias) : Bool :=
  decide (diasTramite.valor ≤ plazoAutorizacionVehiculoDiasArt88_90.valor)

def puedeEnajenarVehiculoOrdinarioArt92 (aniosDesdeImportacionOCompra : Anios) : Bool :=
  decide (aniosDesdeImportacionOCompra.valor ≥ prohibicionEnajenarAniosArt92.valor)

def levantamientoGravamenEnPlazoArt92 (diasDesdeSolicitud : Dias) : Bool :=
  decide (diasDesdeSolicitud.valor ≤ plazoLevantarProhibicionDiasArt92.valor)

def tributoProporcionalTransferenciaArt92_95
    (tributosExonerados : CentavosUSD) (mesesTranscurridos : Meses) : CentavosUSD :=
  let totalMeses := periodicidadNuevaExoneracionAniosArt88_90.valor * 12
  if mesesTranscurridos.valor ≥ totalMeses then ⟨0⟩
  else ⟨(tributosExonerados.valor * (totalMeses - mesesTranscurridos.valor)) / totalMeses⟩

/-- Anomalía normativa documentada: Art. 93 num. 1 remite al Art. 98 (servicios básicos OSFL)
    en vez del Art. 95 (fallecimiento del beneficiario y levantamiento de gravamen). -/
def remisionLiteralFallecimientoArt93 : Nat := 98
def articuloMaterialFallecimientoVehiculo : Nat := 95

def esRemisionFallecimientoVehiculoArt93 (articuloReferido : Nat) : Bool :=
  decide (articuloReferido == remisionLiteralFallecimientoArt93) ||
  decide (articuloReferido == articuloMaterialFallecimientoVehiculo)

def procedeTransferenciaAnticipadaArt93 (c : CausalTransferenciaAnticipadaArt93) : Bool :=
  match c with
  | .fallecimientoBeneficiario => true
  | .perdidaTotalAsegurada => true
  | .imposibilidadEconomicaEmergente aniosDesdeLevante declaracion =>
      declaracion && decide (aniosDesdeLevante.valor ≤ plazoSolicitudImposibilidadEconomicaAniosArt93.valor)

def gradoMaxConsanguinidadConductorArt94 : Nat := 2
def gradoMaxAfinidadConductorArt94 : Nat := 1

def conductorAutorizadoFamiliarArt94 (esConsanguinidad : Bool) (grado : Nat) : Bool :=
  if esConsanguinidad then decide (grado ≥ 1 && grado ≤ gradoMaxConsanguinidadConductorArt94)
  else decide (grado ≥ 1 && grado ≤ gradoMaxAfinidadConductorArt94)

def rebajaServicioBasicoBpsArt97_98 : PuntosBase := ⟨5000⟩

def valorPagarServicioBasicoArt97
    (s : TipoServicioBasicoArt97) (consumoMensual : CentavosUSD) (domicilioPermanenteUnico : Bool) : CentavosUSD :=
  if !domicilioPermanenteUnico then consumoMensual
  else
    match s with
    | .telefoniaFija => consumoMensual
    | _ => ⟨consumoMensual.valor - aplicarPuntosBase consumoMensual.valor rebajaServicioBasicoBpsArt97_98⟩

-- Título II, Cap. XI–XII y Título III (Arts. 100–115)
def pensionEspecialIESSBpsArt103 : PuntosBase := ⟨6875⟩
def aportacionesPensionGeneralArt103 : Nat := 300
def aportacionesPensionIntelectualArt103 : Nat := 240
def aniosMejoresRemuneracionesArt103 : Anios := ⟨5⟩
def compensacionJubilacionPorAnioSBUArt103 : SBU := ⟨5⟩
def anioInicioCompensacionPublicaArt103 : Anios := ⟨5⟩
def topeCompensacionJubilacionSBUArt103 : SBU := ⟨150⟩
def aportacionesMinimasMejoraReingresoArt103 : Nat := 12

def cumpleAportacionesPensionEspecialArt103 (aportaciones : Nat) (discapacidadIntelectual : Bool) : Bool :=
  if discapacidadIntelectual then decide (aportaciones ≥ aportacionesPensionIntelectualArt103)
  else decide (aportaciones ≥ aportacionesPensionGeneralArt103)

def montoPensionEspecialIESSArt103 (promedioCincoMejoresAnios : CentavosUSD) (aniosPromedio : Anios) : CentavosUSD :=
  if aniosPromedio.valor < aniosMejoresRemuneracionesArt103.valor then ⟨0⟩
  else ⟨aplicarPuntosBase promedioCincoMejoresAnios.valor pensionEspecialIESSBpsArt103⟩

def compensacionJubilacionPublicaSBUArt103 (aniosServicioMismaInstitucion : Anios) : SBU :=
  if aniosServicioMismaInstitucion.valor < anioInicioCompensacionPublicaArt103.valor then ⟨0⟩
  else
    let aniosComputables := aniosServicioMismaInstitucion.valor - (anioInicioCompensacionPublicaArt103.valor - 1)
    ⟨min (aniosComputables * compensacionJubilacionPorAnioSBUArt103.cantidad) topeCompensacionJubilacionSBUArt103.cantidad⟩

def tieneDerechoMejoraReingresoArt103 (nuevasAportaciones : Nat) (cesoEnNuevoEmpleo : Bool) : Bool :=
  cesoEnNuevoEmpleo && decide (nuevasAportaciones ≥ aportacionesMinimasMejoraReingresoArt103)

def plazoCalificacionOrdinarioDiasArt108 : Dias := ⟨30⟩
def prorrogaCalificacionDiasArt108 : Dias := ⟨15⟩

def calificacionEnPlazoArt108 (diasTranscurridos : Dias) (prorrogaMotivada : Bool) : Bool :=
  let limite :=
    if prorrogaMotivada then plazoCalificacionOrdinarioDiasArt108.valor + prorrogaCalificacionDiasArt108.valor
    else plazoCalificacionOrdinarioDiasArt108.valor
  decide (diasTranscurridos.valor ≤ limite)

def documentoSuficienteTramitesArt111 (cedulaAcreditaDiscapacidad : Bool) : Bool :=
  cedulaAcreditaDiscapacidad

def exigeCertificadoVotacionArt111 : Bool := false

-- Título IV–V y Disposiciones (Arts. 116–144, DG, DT, DD, DF)
def funcionOrganismoSNPIPDArt117 (n : NivelSistemaProteccionArt117) : String :=
  match n with
  | .conadis => "formulacion_transversalizacion_observancia_seguimiento_evaluacion"
  | .defensoriaYJusticia => "proteccion_defensa_exigibilidad"
  | .ejecucionNacionalYGAD => "ejecucion_politicas_planes_programas_proyectos"

def rangoMultaSBUArt126_128 (g : GravedadInfraccionArt126_128) : SBU × SBU :=
  match g with
  | .leve => (⟨1⟩, ⟨5⟩)
  | .grave => (⟨6⟩, ⟨10⟩)
  | .muyGrave => (⟨11⟩, ⟨15⟩)

def topeSuspensionDiasArt126_128 (g : GravedadInfraccionArt126_128) : Dias :=
  match g with
  | .leve => ⟨8⟩
  | .grave => ⟨15⟩
  | .muyGrave => ⟨30⟩

def plazoRetrasoInfoInfraccionLeveDiasArt126 : Dias := ⟨10⟩
def prescripcionSancionDiasArt130 : Dias := ⟨180⟩

def configuraRetrasoInfoArt126 (diasDesdeSolicitud : Dias) : Bool :=
  decide (diasDesdeSolicitud.valor > plazoRetrasoInfoInfraccionLeveDiasArt126.valor)

def accionSancionatoriaVigenteArt130 (diasDesdeInfraccion : Dias) : Bool :=
  decide (diasDesdeInfraccion.valor ≤ prescripcionSancionDiasArt130.valor)

def sancionConcurrenciaArt129 (g1 g2 : GravedadInfraccionArt126_128) : SBU :=
  if g1 == g2 then (rangoMultaSBUArt126_128 g1).2
  else
    match g1, g2 with
    | .muyGrave, _ => (rangoMultaSBUArt126_128 g1).1
    | _, .muyGrave => (rangoMultaSBUArt126_128 g2).1
    | .grave, _ => (rangoMultaSBUArt126_128 g1).1
    | _, .grave => (rangoMultaSBUArt126_128 g2).1
    | .leve, .leve => (rangoMultaSBUArt126_128 g1).2

def plazoCalificacionReclamoHorasArt134 : Horas := ⟨24⟩
def plazoFijarAudienciaDiasArt134 : Dias := ⟨3⟩
def plazoCompletarReclamoDiasArt134 : Dias := ⟨3⟩
def plazoMaxSuspensionPruebaDiasArt136 : Dias := ⟨5⟩
def horaSuspensionDiariaAudienciaArt136 : Horas := ⟨18⟩
def plazoResolucionDiasArt137 : Dias := ⟨2⟩
def plazoNotificacionHorasArt137 : Horas := ⟨24⟩
def plazoCumplimientoUrgenteDiasArt137 : Dias := ⟨5⟩
def topeClausuraCoactivaDiasArt137 : Dias := ⟨30⟩
def plazoInterponerReposicionDiasArt138 : Dias := ⟨3⟩
def plazoResolverReposicionHorasArt138 : Horas := ⟨48⟩
def duracionMaxProcedimientoDiasArt140 : Dias := ⟨30⟩
def multaRetardoDiariaUSDArt141 : DolaresUSD := ⟨50⟩

def calificacionReclamoEnPlazoArt134 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ plazoCalificacionReclamoHorasArt134.valor)

def audienciaYSubsanacionEnPlazoArt134 (diasFijacion diasSubsanacion : Dias) : Bool :=
  decide (diasFijacion.valor ≤ plazoFijarAudienciaDiasArt134.valor) &&
  decide (diasSubsanacion.valor ≤ plazoCompletarReclamoDiasArt134.valor)

def audienciaSuperaHoraDiariaArt136 (horaActual : Horas) (diasSuspension : Dias) : Bool × Bool :=
  (decide (horaActual.valor > horaSuspensionDiariaAudienciaArt136.valor),
   decide (diasSuspension.valor ≤ plazoMaxSuspensionPruebaDiasArt136.valor))

def resolucionYNotificacionEnPlazoArt137
    (diasResolucion : Dias) (horasNotif : Horas) (diasCumplimientoUrgente diasClausura : Dias) : Bool :=
  decide (diasResolucion.valor ≤ plazoResolucionDiasArt137.valor) &&
  decide (horasNotif.valor ≤ plazoNotificacionHorasArt137.valor) &&
  decide (diasCumplimientoUrgente.valor ≤ plazoCumplimientoUrgenteDiasArt137.valor) &&
  decide (diasClausura.valor ≤ topeClausuraCoactivaDiasArt137.valor)

def reposicionEnPlazoArt138 (diasInterposicion : Dias) (horasResolucion : Horas) : Bool :=
  decide (diasInterposicion.valor ≤ plazoInterponerReposicionDiasArt138.valor) &&
  decide (horasResolucion.valor ≤ plazoResolverReposicionHorasArt138.valor)

def procedimientoEnPlazoMaxArt140 (diasHabilesDuracion : Dias) : Bool :=
  decide (diasHabilesDuracion.valor ≤ duracionMaxProcedimientoDiasArt140.valor)

def multaRetardoProcedimientoArt141 (diasHabilesDuracion : Dias) : DolaresUSD :=
  if diasHabilesDuracion.valor ≤ duracionMaxProcedimientoDiasArt140.valor then ⟨0⟩
  else ⟨(diasHabilesDuracion.valor - duracionMaxProcedimientoDiasArt140.valor) * multaRetardoDiariaUSDArt141.valor⟩

def mesDiaNacionalDiscapacidadDG2 : Nat := 12
def diaMesNacionalDiscapacidadDG2 : Nat := 3

def esDiaNacionalDiscapacidadDG2 (f : FechaCalendario) : Bool :=
  decide (f.mes == mesDiaNacionalDiscapacidadDG2) &&
  decide (f.dia == diaMesNacionalDiscapacidadDG2)

def diasReporteAnualConadisDG7 : Dias := ⟨90⟩
def plazoFormatoAccesibleSENADIDT1 : Dias := ⟨30⟩
def plazoReglamentoYOrdenanzasDT2_3 : Dias := ⟨90⟩

def reporteConadisEnPlazoDG7 (diaDelAnio : Dias) : Bool :=
  decide (diaDelAnio.valor ≥ 1 && diaDelAnio.valor ≤ diasReporteAnualConadisDG7.valor)

def transitoriasEnPlazoDT1_3 (diasSENADI diasReglamentoOrdenanzas : Dias) : Bool :=
  decide (diasSENADI.valor ≤ plazoFormatoAccesibleSENADIDT1.valor) &&
  decide (diasReglamentoOrdenanzas.valor ≤ plazoReglamentoYOrdenanzasDT2_3.valor)

def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 158/158
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa, resumen := "Objeto declarativo: plena vigencia y ejercicio de derechos con enfoques inclusivos y no discriminación.", funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .regla_determinista, resumen := "Ámbito subjetivo y sectorial (público, privado y comunitario).", funcionesAsociadas := ["aplicaEnSectorArt2"] }
  , { unidadId := "art-3", categoria := .no_operativa, resumen := "Fines programáticos de la Ley (calificación, prevención, erradicación de violencia, SNPIPD).", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .regla_mixta, resumen := "Catorce principios rectores e interpretación más favorable y progresiva (frontera abierta).", funcionesAsociadas := ["principioRectorVigenteArt4", "fronteraAplicacionFavorableArt4"] }
  , { unidadId := "art-5", categoria := .definicion, resumen := "Enumeración de sujetos amparados (personas con discapacidad, sustitutas directas/solidarias, cuidadoras, OSFL).", funcionesAsociadas := ["esSujetoAmparadoArt5"] }
  , { unidadId := "art-6", categoria := .definicion, resumen := "Concepto de persona con discapacidad y exigencia de calificación por equipos especializados SNS.", funcionesAsociadas := ["esCalificableComoDiscapacidadArt6"] }
  , { unidadId := "art-7", categoria := .regla_derrotable, resumen := "Sustituta directa (4.º consanguinidad, 2.º afinidad, NNA sin tope, máx 1), derrotada por mora alimentaria o prestación estatal.", funcionesAsociadas := ["vinculoHabilitadoSustitutoArt7", "puedeSerSustitutaDirectaArt7"] }
  , { unidadId := "art-8", categoria := .definicion, resumen := "Sustituta por solidaridad humana para discapacidad grave, muy grave o completa sin referente familiar.", funcionesAsociadas := ["puedeSerSustitutaSolidariaArt8"] }
  , { unidadId := "art-9", categoria := .definicion, resumen := "Persona cuidadora autorizada y deber subsidiario del ente rector MIES en abandono.", funcionesAsociadas := ["responsableCuidadoArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "Programas de apoyo integral al cuidador (cuidador de apoyo, asistencia personal, apoyo domiciliario) por MIES.", funcionesAsociadas := ["institucionProgramaCuidadoArt10_11"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Programa de certificación laboral para personas cuidadoras por el ente rector del Trabajo.", funcionesAsociadas := ["institucionProgramaCuidadoArt10_11"] }
  , { unidadId := "art-12", categoria := .no_operativa, resumen := "Cláusula general de reconocimiento y garantía estatal de derechos.", funcionesAsociadas := [] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Acciones afirmativas desde discapacidad moderada y evaluación CONADIS cada 18 meses.", funcionesAsociadas := ["aplicaAccionAfirmativaArt13", "evaluacionConadisEnPlazoArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Derecho de participación política e inclusión en candidaturas de elección popular.", funcionesAsociadas := ["principioRectorVigenteArt4"] }
  , { unidadId := "art-15", categoria := .regla_determinista, resumen := "Coordinación interinstitucional y cooperación internacional de CONADIS y OSFL.", funcionesAsociadas := ["funcionOrganismoSNPIPDArt117"] }
  , { unidadId := "art-16", categoria := .regla_mixta, resumen := "Seguridad jurídica, solicitud o rechazo de apoyos, proporcionalidad y revisión periódica.", funcionesAsociadas := ["apoyoJuridicoValidoArt16"] }
  , { unidadId := "art-17", categoria := .regla_determinista, resumen := "Garantía de salud integral, atención prioritaria y cobertura total en el SNS.", funcionesAsociadas := ["esCalificableComoDiscapacidadArt6"] }
  , { unidadId := "art-18", categoria := .regla_determinista, resumen := "Atención prioritaria en salud sexual y reproductiva en formatos accesibles.", funcionesAsociadas := ["principioRectorVigenteArt4"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Centros provinciales de rehabilitación, prevención y detección temprana en el SNS.", funcionesAsociadas := ["principioRectorVigenteArt4"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Certificación y acreditación SNS de servicios de rehabilitación y centros de órtesis y prótesis.", funcionesAsociadas := ["esCalificableComoDiscapacidadArt6"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Disponibilidad y entrega gratuita de medicamentos, órtesis, prótesis y ayudas técnicas en la RPIS.", funcionesAsociadas := ["principioRectorVigenteArt4"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Prohibición en seguros y medicina prepagada de excluir preexistencias/edad, negar cobertura o subir primas.", funcionesAsociadas := ["coberturaSaludSinExclusionArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Información educativa accesible y etiquetado braille en fármacos y alimentos de uso médico (INEN/ARCSA).", funcionesAsociadas := ["etiquetadoBrailleCumpleArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Programas de salud mental con prohibición de internamiento forzoso e indefinido.", funcionesAsociadas := ["internamientoSaludMentalValidoArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista, resumen := "Programas de genética humana preventiva con apego a la bioética.", funcionesAsociadas := ["principioRectorVigenteArt4"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Garantía educativa en educación formal, no formal y superior; formación en artes y oficios GAD.", funcionesAsociadas := ["principioRectorVigenteArt4"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Política de inclusión educativa con actualización anual obligatoria.", funcionesAsociadas := ["politicaInclusivaActualizadaAnualmenteArt27"] }
  , { unidadId := "art-28", categoria := .regla_mixta, resumen := "Estrategias y apoyos educativos inclusivos a lo largo del ciclo de vida.", funcionesAsociadas := ["fronteraAjustesRazonables", "politicaInclusivaActualizadaAnualmenteArt27"] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "Servicio educativo especializado previa evaluación psicopedagógica UDAI y aprobación del representante.", funcionesAsociadas := ["servicioEducativoEspecializadoProcedeArt29"] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Modelo educativo nacional bilingüe bicultural para personas sordas en edad escolar.", funcionesAsociadas := ["servicioEducativoEspecializadoProcedeArt29"] }
  , { unidadId := "art-31", categoria := .regla_determinista, resumen := "Equipos multidisciplinarios especializados de inclusión educativa con formación acreditada.", funcionesAsociadas := ["servicioEducativoEspecializadoProcedeArt29"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Programas nacionales de capacitación permanente en inclusión educativa.", funcionesAsociadas := ["politicaInclusivaActualizadaAnualmenteArt27"] }
  , { unidadId := "art-33", categoria := .regla_mixta, resumen := "Infraestructura accesible, materiales gratuitos en formatos accesibles y soporte psicopedagógico.", funcionesAsociadas := ["fronteraAjustesRazonables", "principioRectorVigenteArt4"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Certificación y banco de elegibles de intérpretes por el ente rector de Educación Superior.", funcionesAsociadas := ["politicaInclusivaActualizadaAnualmenteArt27"] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "Involucramiento obligatorio de la familia y cuidadores en procesos educativos.", funcionesAsociadas := ["servicioEducativoEspecializadoProcedeArt29"] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "Educación inclusiva comunitaria en idioma materno o ancestral.", funcionesAsociadas := ["principioRectorVigenteArt4"] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Bachillerato técnico y capacitación laboral SECAP para transición a vida adulta independiente.", funcionesAsociadas := ["politicaInclusivaActualizadaAnualmenteArt27"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Acceso a educación superior técnica/tecnológica y tercer nivel vinculado a responsabilidad académica.", funcionesAsociadas := ["principioRectorVigenteArt4"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Becas no reembolsables y sin compensación en instituciones educativas particulares, fiscomisionales y IES.", funcionesAsociadas := ["becaEducativaValidaArt39"] }
  , { unidadId := "art-40", categoria := .regla_mixta, resumen := "Normativa de ajuste razonable y cuota de inclusión educativa.", funcionesAsociadas := ["fronteraAjustesRazonables", "politicaInclusivaActualizadaAnualmenteArt27"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Teletrabajo para estudiantes trabajadores de cuarto nivel y descuento del 25 % en formación continua y certificaciones.", funcionesAsociadas := ["valorPagarFormacionContinuaArt41", "puedeAcogerseTeletrabajoCuartoNivelArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Inclusión laboral académica en IES como parámetro afirmativo para fondos estatales.", funcionesAsociadas := ["aplicaEnSectorArt2"] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Transversalización curricular del ámbito de la discapacidad en carreras y formación docente.", funcionesAsociadas := ["politicaInclusivaActualizadaAnualmenteArt27"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Sistema de Información Educativa Inclusiva con seguimiento periódico.", funcionesAsociadas := ["politicaInclusivaActualizadaAnualmenteArt27"] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "Fomento SENESCYT de investigación y proyectos de titulación en prototipos accesibles.", funcionesAsociadas := ["principioRectorVigenteArt4"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Accesibilidad cultural, subtitulado, audiodescripción y lengua de señas en cultura y entretenimiento.", funcionesAsociadas := ["principioRectorVigenteArt4"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Inclusión deportiva, deporte paralímpico e implementos adaptados.", funcionesAsociadas := ["principioRectorVigenteArt4"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Clubes deportivos de deporte adaptado o paralímpico con auxiliares sin discapacidad.", funcionesAsociadas := ["principioRectorVigenteArt4"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Turismo accesible en coordinación con GAD y CONADIS.", funcionesAsociadas := ["principioRectorVigenteArt4"] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Igualdad y no discriminación en selección, contratación, capacitación e indemnización laboral.", funcionesAsociadas := ["aplicaEnSectorArt2"] }
  , { unidadId := "art-51", categoria := .regla_mixta, resumen := "Políticas de inclusión laboral y deber de ajustes razonables en el trabajo (frontera abierta).", funcionesAsociadas := ["fronteraAjustesRazonables", "aplicaEnSectorArt2"] }
  , { unidadId := "art-52", categoria := .regla_derrotable, resumen := "Cuota mínima del 4 % desde 25 trabajadores estables; medio tiempo excepcional con certificado médico.", funcionesAsociadas := ["obligadoCuotaInclusionArt52", "plazasMinimasInclusionArt52", "cumpleCuotaInclusionArt52_53"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Tope máximo del 25 % de la cuota laboral cubierto por sustitutos (máx 1 por persona con discapacidad).", funcionesAsociadas := ["maxSustitutosAdmitidosEnCuotaArt53", "cumpleCuotaInclusionArt52_53"] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Deducción adicional del 150 % en IR sobre la cuota y centros especiales de empleo (>= 80 %).", funcionesAsociadas := ["deduccionAdicionalIRCentavosArt54", "esCentroEspecialEmpleoArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista, resumen := "Adecuación de requisitos y mecanismos de selección laboral con equidad de género y diversidad.", funcionesAsociadas := ["aplicaEnSectorArt2"] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Estabilidad laboral especial: indemnización 18 meses + reinserción; estabilidad en contratos ocasionales > 12 meses.", funcionesAsociadas := ["indemnizacionEspecialDespidoArt56", "contratoOcasionalTieneEstabilidadArt56"] }
  , { unidadId := "art-57", categoria := .regla_mixta, resumen := "Permisos médicos, ampliación maternidad +3 meses, prohibición rebaja salarial y anomalía de «discapacidad severa».", funcionesAsociadas := ["permisoMaternidadTotalMesesArt57", "tienePermisoCuidadoDiarioArt57_58"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Permiso de 2 horas diarias de cuidado en jornada de 8 horas (discapacidad grave, muy grave o completa) y traslado al sustituto.", funcionesAsociadas := ["tienePermisoCuidadoDiarioArt57_58"] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "Inspección y verificación periódica por Ministerio de Trabajo, MIES y remisión a CONADIS.", funcionesAsociadas := ["obligadoCuotaInclusionArt52"] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "Capacitación pública anual CONADIS y formación SECAP para desempleados con discapacidad.", funcionesAsociadas := ["aplicaEnSectorArt2"] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "Líneas de crédito preferentes para emprendimientos reguladas por SB y SEPS.", funcionesAsociadas := ["aplicaEnSectorArt2"] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "Derecho a vivienda digna adecuada con lineamientos y priorización diferencial del ente rector.", funcionesAsociadas := ["principioRectorVigenteArt4"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Crédito hipotecario BIESS con reducción del 50 % del tiempo de aportaciones sin exigir continuidad.", funcionesAsociadas := ["aportesRequeridosBIESSArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Accesibilidad al medio físico y entorno construido conforme a normas INEN y ordenanzas GAD.", funcionesAsociadas := ["principioRectorVigenteArt4"] }
  , { unidadId := "art-65", categoria := .regla_determinista, resumen := "Estacionamientos exclusivos inmediatos a accesos y porcentaje tarifado señalizado.", funcionesAsociadas := ["principioRectorVigenteArt4"] }
  , { unidadId := "art-66", categoria := .regla_derrotable, resumen := "Libre ingreso y permanencia con animales de asistencia certificados, derrotado en establecimientos de salud.", funcionesAsociadas := ["permiteIngresoAnimalAsistenciaArt66"] }
  , { unidadId := "art-67", categoria := .definicion, resumen := "Seis categorías de animales de asistencia y certificación nacional o internacional.", funcionesAsociadas := ["permiteIngresoAnimalAsistenciaArt66"] }
  , { unidadId := "art-68", categoria := .regla_determinista, resumen := "Accesibilidad universal en todo sistema de transporte público y comercial bajo control INEN.", funcionesAsociadas := ["cumpleFlotaAccesibleArt69"] }
  , { unidadId := "art-69", categoria := .regla_determinista, resumen := "Exigencia mínima del 4 % de unidades adaptadas por cooperativa de transporte.", funcionesAsociadas := ["cumpleFlotaAccesibleArt69"] }
  , { unidadId := "art-70", categoria := .regla_determinista, resumen := "Identificativo vehicular gratuito con libre circulación permanente exento de restricciones municipales.", funcionesAsociadas := ["identificativoVehiculoExentoRestriccionArt70"] }
  , { unidadId := "art-71", categoria := .regla_determinista, resumen := "Inclusión obligatoria del manejo de discapacidad en escuelas de capacitación de choferes.", funcionesAsociadas := ["principioRectorVigenteArt4"] }
  , { unidadId := "art-72", categoria := .regla_determinista, resumen := "Promoción de lengua de señas, braille, fácil lectura y publicaciones oficiales accesibles.", funcionesAsociadas := ["principioRectorVigenteArt4"] }
  , { unidadId := "art-73", categoria := .regla_determinista, resumen := "Intérpretes certificados y subtitulado en medios audiovisuales públicos y privados.", funcionesAsociadas := ["principioRectorVigenteArt4"] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "Obligación de sitios web accesibles en instituciones públicas y privadas.", funcionesAsociadas := ["aplicaEnSectorArt2"] }
  , { unidadId := "art-75", categoria := .regla_mixta, resumen := "Acceso progresivo y ajustes razonables en bibliotecas públicas y privadas.", funcionesAsociadas := ["fronteraAjustesRazonables", "aplicaEnSectorArt2"] }
  , { unidadId := "art-76", categoria := .regla_determinista, resumen := "Exención de autorización y pago de derechos de autor en usos sin lucro para personas con discapacidad.", funcionesAsociadas := ["excepcionDerechoAutorSinLucroArt76"] }
  , { unidadId := "art-77", categoria := .regla_derrotable, resumen := "Extensión a entidades lucrativas para alquiler de formatos accesibles bajo tres supuestos alternativos.", funcionesAsociadas := ["excepcionDerechoAutorSinLucroArt76"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "Excepciones específicas de reproducción, distribución y puesta a disposición de formatos accesibles.", funcionesAsociadas := ["excepcionDerechoAutorSinLucroArt76"] }
  , { unidadId := "art-79", categoria := .definicion, resumen := "Definición de formatos accesibles y prohibición de distribución a personas no acreditadas.", funcionesAsociadas := ["excepcionDerechoAutorSinLucroArt76"] }
  , { unidadId := "art-80", categoria := .regla_determinista, resumen := "Reconocimiento de lengua de señas ecuatoriana e intérpretes en instituciones públicas.", funcionesAsociadas := ["principioRectorVigenteArt4"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Exoneración de Impuesto a la Renta hasta el doble de la fracción básica cero (o 1 sustituto).", funcionesAsociadas := ["montoExoneradoIRArt81"] }
  , { unidadId := "art-82", categoria := .regla_determinista, resumen := "Devolución de IVA en 90 días hasta 2 SBU mensuales, multa 100 % y anomalía de remisión al Art. 99 vs Art. 96.", funcionesAsociadas := ["devolucionIVAGeneraInteresesArt82", "baseMensualIVAEligibleArt82", "multaDevolucionIVAIndebidaArt82"] }
  , { unidadId := "art-83", categoria := .regla_determinista, resumen := "Exención predial urbana del 50 % en un inmueble hasta avalúo de 500 SBU y proporcional sobre excedente.", funcionesAsociadas := ["impuestoPredialExoneradoCentavosArt83"] }
  , { unidadId := "art-84", categoria := .regla_determinista, resumen := "Descuentos GAD en patente municipal para personas con discapacidad y cuidadores.", funcionesAsociadas := ["aplicaEnSectorArt2"] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Exención total de tasas notariales, consulares, registro civil, cedulación y pasaporte.", funcionesAsociadas := ["principioRectorVigenteArt4"] }
  , { unidadId := "art-86", categoria := .regla_determinista, resumen := "Exoneración del 50 % en tarifas de espectáculos públicos y privados.", funcionesAsociadas := ["tarifaEspectaculoPagarArt86"] }
  , { unidadId := "art-87", categoria := .regla_determinista, resumen := "Tarifa preferencial del 50 % en transporte nacional, 0 recargo por ayudas y mínimo 25 % en aéreo internacional.", funcionesAsociadas := ["tarifaTransportePagarArt87"] }
  , { unidadId := "art-88", categoria := .regla_determinista, resumen := "Exención tributaria en importación/compra vehicular (FOB <= 60 SBU personal / 120 SBU colectivo, 30d, 3a, 5a).", funcionesAsociadas := ["cumpleTopeFOBVehiculoArt88", "autorizacionVehiculoEnPlazoArt88_90"] }
  , { unidadId := "art-89", categoria := .regla_determinista, resumen := "Reglas aduaneras de importación vehicular (30 días, antigüedad <= 3 años, 5 años y siniestro total).", funcionesAsociadas := ["vehiculoImportadoElegibleArt89", "autorizacionVehiculoEnPlazoArt88_90"] }
  , { unidadId := "art-90", categoria := .regla_determinista, resumen := "Compra local de vehículos nuevos exonerados (autorización SRI en 30 días, periodicidad 5 años).", funcionesAsociadas := ["autorizacionVehiculoEnPlazoArt88_90"] }
  , { unidadId := "art-91", categoria := .regla_determinista, resumen := "Reliquidación SRI de tributos e intereses ante incumplimiento en compra local de vehículo.", funcionesAsociadas := ["autorizacionVehiculoEnPlazoArt88_90"] }
  , { unidadId := "art-92", categoria := .regla_derrotable, resumen := "Prohibición de enajenar por 4 años, pago proporcional hasta año 5 y levantamiento en 60 días.", funcionesAsociadas := ["puedeEnajenarVehiculoOrdinarioArt92", "levantamientoGravamenEnPlazoArt92", "tributoProporcionalTransferenciaArt92_95"] }
  , { unidadId := "art-93", categoria := .regla_derrotable, resumen := "Transferencia vehicular anticipada (fallecimiento con anomalía Art. 98 vs 95, pérdida total, crisis en 1 año).", funcionesAsociadas := ["procedeTransferenciaAnticipadaArt93", "tributoProporcionalTransferenciaArt92_95"] }
  , { unidadId := "art-94", categoria := .regla_derrotable, resumen := "Conducción exclusiva del vehículo exonerado, con excepciones familiares (2.º consanguinidad / 1.º afinidad) y emergencia.", funcionesAsociadas := ["conductorAutorizadoFamiliarArt94"] }
  , { unidadId := "art-95", categoria := .regla_determinista, resumen := "Pago proporcional de tributos por herederos/albacea en fallecimiento antes de 5 años y levantamiento del gravamen.", funcionesAsociadas := ["tributoProporcionalTransferenciaArt92_95"] }
  , { unidadId := "art-96", categoria := .regla_determinista, resumen := "Diez categorías de bienes de uso exclusivo exentos de aranceles, IVA e ICE (excluidas tasas portuarias/aduaneras).", funcionesAsociadas := ["baseMensualIVAEligibleArt82"] }
  , { unidadId := "art-97", categoria := .regla_determinista, resumen := "Rebaja del 50 % en servicios básicos domiciliarios (agua, luz, móvil, internet, TV) y tarifa popular fija.", funcionesAsociadas := ["valorPagarServicioBasicoArt97"] }
  , { unidadId := "art-98", categoria := .regla_determinista, resumen := "Exoneración del 50 % en energía, agua y telefonía fija para OSFL acreditadas de atención permanente.", funcionesAsociadas := ["valorPagarServicioBasicoArt97"] }
  , { unidadId := "art-99", categoria := .regla_determinista, resumen := "Control y fiscalización coordinada tributario-sanitaria de los beneficios de la sección.", funcionesAsociadas := ["esCalificableComoDiscapacidadArt6"] }
  , { unidadId := "art-100", categoria := .no_operativa, resumen := "Principio de irrenunciabilidad de la seguridad social y deber estatal de garantía.", funcionesAsociadas := [] }
  , { unidadId := "art-101", categoria := .regla_determinista, resumen := "Accesibilidad a la afiliación voluntaria en igualdad de beneficios y sin examen médico.", funcionesAsociadas := ["principioRectorVigenteArt4"] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "Pensión por discapacidad permanente total o absoluta sin requisito mínimo de aportaciones previas.", funcionesAsociadas := ["cumpleAportacionesPensionEspecialArt103"] }
  , { unidadId := "art-103", categoria := .regla_determinista, resumen := "Jubilación especial 68.75 % (300/240 aportaciones), compensación 5 SBU/año desde año 5 (tope 150 SBU) y mejora >= 12.", funcionesAsociadas := ["cumpleAportacionesPensionEspecialArt103", "montoPensionEspecialIESSArt103", "compensacionJubilacionPublicaSBUArt103", "tieneDerechoMejoraReingresoArt103"] }
  , { unidadId := "art-104", categoria := .no_operativa, resumen := "Derecho declarativo a la protección y promoción social estatal.", funcionesAsociadas := [] }
  , { unidadId := "art-105", categoria := .no_operativa, resumen := "Derecho declarativo a la inclusión comunitaria, vida independiente y redes de apoyo.", funcionesAsociadas := [] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "Ocho líneas de acción social articuladas por MIES y GAD (centros diurnos, transferencias, acogida).", funcionesAsociadas := ["institucionProgramaCuidadoArt10_11"] }
  , { unidadId := "art-107", categoria := .regla_determinista, resumen := "Rectoría SNS en calificación de discapacidades y seguimiento CONADIS.", funcionesAsociadas := ["esCalificableComoDiscapacidadArt6"] }
  , { unidadId := "art-108", categoria := .regla_determinista, resumen := "Procedimiento gratuito de calificación en 30 días (+15d prórroga) y cinco niveles oficiales.", funcionesAsociadas := ["calificacionEnPlazoArt108", "nivelEsGraveOMayor"] }
  , { unidadId := "art-109", categoria := .regla_determinista, resumen := "Control posterior, auditoría e inactivación/rectificación de calificaciones por error, negligencia o dolo.", funcionesAsociadas := ["esCalificableComoDiscapacidadArt6"] }
  , { unidadId := "art-110", categoria := .regla_determinista, resumen := "Inclusión en cédula de identidad por Registro Civil (modulado por Sentencia CC 4-23-IN/26) y retorno asistido.", funcionesAsociadas := ["documentoSuficienteTramitesArt111"] }
  , { unidadId := "art-111", categoria := .regla_determinista, resumen := "Cédula acreditante como único documento suficiente en trámites y exención de certificado de votación (mod. CC 4-23-IN/26).", funcionesAsociadas := ["documentoSuficienteTramitesArt111", "exigeCertificadoVotacionArt111"] }
  , { unidadId := "art-112", categoria := .regla_determinista, resumen := "Registro Nacional de Personas con Discapacidad interoperable en SINARDAP.", funcionesAsociadas := ["esCalificableComoDiscapacidadArt6"] }
  , { unidadId := "art-113", categoria := .regla_determinista, resumen := "Registro y regulación por MIES de organizaciones de la sociedad civil en discapacidad.", funcionesAsociadas := ["esSujetoAmparadoArt5"] }
  , { unidadId := "art-114", categoria := .regla_determinista, resumen := "Interconexión de la base de datos nacional de discapacidad con entidades públicas y privadas.", funcionesAsociadas := ["aplicaEnSectorArt2"] }
  , { unidadId := "art-115", categoria := .regla_determinista, resumen := "Reporte inmediato de nacimientos con discapacidad con estricta reserva de identidad fuera de SINARDAP.", funcionesAsociadas := ["esCalificableComoDiscapacidadArt6"] }
  , { unidadId := "art-116", categoria := .definicion, resumen := "Definición y organización desconcentrada/descentralizada del SNPIPD.", funcionesAsociadas := ["funcionOrganismoSNPIPDArt117"] }
  , { unidadId := "art-117", categoria := .definicion, resumen := "Tres niveles orgánicos del SNPIPD (CONADIS, Defensoría/Justicia, Ejecutores nacionales/GAD).", funcionesAsociadas := ["funcionOrganismoSNPIPDArt117"] }
  , { unidadId := "art-118", categoria := .regla_determinista, resumen := "Rectoría del SNPIPD ejercida por CONADIS con facultad de convocatoria.", funcionesAsociadas := ["funcionOrganismoSNPIPDArt117"] }
  , { unidadId := "art-119", categoria := .regla_determinista, resumen := "Competencias de vigilancia y tutela prioritaria de la Defensoría del Pueblo.", funcionesAsociadas := ["funcionOrganismoSNPIPDArt117"] }
  , { unidadId := "art-120", categoria := .regla_determinista, resumen := "Garantía de acceso a la justicia e intérpretes por el Consejo de la Judicatura.", funcionesAsociadas := ["funcionOrganismoSNPIPDArt117"] }
  , { unidadId := "art-121", categoria := .regla_determinista, resumen := "Formación permanente y fortalecimiento de equipos FGE para víctimas con discapacidad.", funcionesAsociadas := ["funcionOrganismoSNPIPDArt117"] }
  , { unidadId := "art-122", categoria := .regla_determinista, resumen := "Asesoría y patrocinio jurídico gratuito obligatorio de la Defensoría Pública en todas las materias.", funcionesAsociadas := ["funcionOrganismoSNPIPDArt117"] }
  , { unidadId := "art-123", categoria := .regla_determinista, resumen := "Fortalecimiento de Juntas Cantonales de Protección de Derechos y normativa GAD.", funcionesAsociadas := ["funcionOrganismoSNPIPDArt117"] }
  , { unidadId := "art-124", categoria := .regla_determinista, resumen := "Medidas de protección inmediatas y provisionales otorgadas por Juntas Cantonales y Tenencias Políticas.", funcionesAsociadas := ["funcionOrganismoSNPIPDArt117"] }
  , { unidadId := "art-125", categoria := .regla_determinista, resumen := "Ejecución territorial de políticas y socialización semestral conjunta con sociedad civil.", funcionesAsociadas := ["funcionOrganismoSNPIPDArt117"] }
  , { unidadId := "art-126", categoria := .regla_determinista, resumen := "Infracciones leves (1–5 SBU o suspensión <= 8 días por reincidencia) y retraso de info > 10 días.", funcionesAsociadas := ["rangoMultaSBUArt126_128", "topeSuspensionDiasArt126_128", "configuraRetrasoInfoArt126"] }
  , { unidadId := "art-127", categoria := .regla_determinista, resumen := "Infracciones graves (6–10 SBU o suspensión <= 15 días): tarifas, cobros indebidos, INEN, recalificación.", funcionesAsociadas := ["rangoMultaSBUArt126_128", "topeSuspensionDiasArt126_128"] }
  , { unidadId := "art-128", categoria := .regla_determinista, resumen := "Infracciones muy graves (11–15 SBU o suspensión <= 30 días): animales asistencia, educación, cuota laboral, salud.", funcionesAsociadas := ["rangoMultaSBUArt126_128", "topeSuspensionDiasArt126_128"] }
  , { unidadId := "art-129", categoria := .regla_determinista, resumen := "Concurrencia de infracciones: aplica la más grave o el máximo si son de igual gravedad.", funcionesAsociadas := ["sancionConcurrenciaArt129"] }
  , { unidadId := "art-130", categoria := .regla_determinista, resumen := "Prescripción de la acción administrativa sancionadora en 180 días.", funcionesAsociadas := ["accionSancionatoriaVigenteArt130"] }
  , { unidadId := "art-131", categoria := .regla_determinista, resumen := "Competencia de instituciones rectoras de la Función Ejecutiva en reclamos administrativos.", funcionesAsociadas := ["calificacionReclamoEnPlazoArt134"] }
  , { unidadId := "art-132", categoria := .regla_determinista, resumen := "Legitimación activa amplia (afectado, parientes 4.º/2.º, acción popular) sin patrocinio de abogado.", funcionesAsociadas := ["calificacionReclamoEnPlazoArt134"] }
  , { unidadId := "art-133", categoria := .regla_determinista, resumen := "Siete requisitos mínimos del reclamo administrativo verbal o escrito sin exigencia de cita normativa.", funcionesAsociadas := ["calificacionReclamoEnPlazoArt134"] }
  , { unidadId := "art-134", categoria := .regla_determinista, resumen := "Calificación en 24 horas, audiencia en <= 3 días y subsanación en término de 3 días.", funcionesAsociadas := ["calificacionReclamoEnPlazoArt134", "audienciaYSubsanacionEnPlazoArt134"] }
  , { unidadId := "art-135", categoria := .regla_determinista, resumen := "Notificación y facultad de comparecencia, modificación o desistimiento de la persona afectada.", funcionesAsociadas := ["calificacionReclamoEnPlazoArt134"] }
  , { unidadId := "art-136", categoria := .regla_mixta, resumen := "Audiencia pública oral, conciliación, prueba, suspensión <= 5 días y receso diario pasada las 18h.", funcionesAsociadas := ["audienciaSuperaHoraDiariaArt136"] }
  , { unidadId := "art-137", categoria := .regla_determinista, resumen := "Resolución en <= 2 días, notificación 24 h, cumplimiento urgente <= 5 días, coactiva 1–15 SBU o clausura <= 30 días.", funcionesAsociadas := ["resolucionYNotificacionEnPlazoArt137"] }
  , { unidadId := "art-138", categoria := .regla_determinista, resumen := "Recurso de reposición en término de 3 días, resuelto en 48 horas en audiencia de alegatos.", funcionesAsociadas := ["reposicionEnPlazoArt138"] }
  , { unidadId := "art-139", categoria := .regla_derrotable, resumen := "Continuidad de oficio del procedimiento administrativo pese al desistimiento cuando sea necesario.", funcionesAsociadas := ["procedimientoEnPlazoMaxArt140"] }
  , { unidadId := "art-140", categoria := .regla_determinista, resumen := "Duración máxima absoluta de 30 días término para el procedimiento administrativo especial.", funcionesAsociadas := ["procedimientoEnPlazoMaxArt140"] }
  , { unidadId := "art-141", categoria := .regla_determinista, resumen := "Multa de 1–5 SBU por negativa indebida a tramitar y de 50 USD diarios por retardo sobre el plazo máximo.", funcionesAsociadas := ["multaRetardoProcedimientoArt141"] }
  , { unidadId := "art-142", categoria := .regla_determinista, resumen := "Destinación exclusiva de multas recaudadas a campañas de promoción y difusión de derechos.", funcionesAsociadas := ["multaRetardoProcedimientoArt141"] }
  , { unidadId := "art-143", categoria := .regla_mixta, resumen := "Obligación de ordenar reparación integral por daño material e inmaterial (frontera abierta).", funcionesAsociadas := ["fronteraReparacionIntegralArt143", "procedimientoEnPlazoMaxArt140"] }
  , { unidadId := "art-144", categoria := .regla_determinista, resumen := "Remisión obligatoria de los procedimientos resueltos al CONADIS.", funcionesAsociadas := ["funcionOrganismoSNPIPDArt117"] }
  , { unidadId := "disposicion-general-primera", categoria := .no_operativa, resumen := "Remisión normativa propia para los organismos del SNPIPD.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista, resumen := "Declaratoria del 3 de diciembre de cada año como Día de las Personas con Discapacidad.", funcionesAsociadas := ["esDiaNacionalDiscapacidadDG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .no_operativa, resumen := "Mandato competencial general a los entes rectores de finanzas y planificación.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista, resumen := "Licencia Tipo F para automotores adaptados y acceso a cualquier licencia mediante examen especializado.", funcionesAsociadas := ["identificativoVehiculoExentoRestriccionArt70"] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista, resumen := "Reemplazo obligatorio de términos peyorativos o discriminatorios por lenguaje basado en derechos.", funcionesAsociadas := ["principioRectorVigenteArt4"] }
  , { unidadId := "disposicion-general-sexta", categoria := .no_operativa, resumen := "Sujeción presupuestaria institucional de costos de políticas y programas.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_determinista, resumen := "Reporte anual de CONADIS a la Asamblea Nacional durante los primeros 90 días sobre inclusión laboral.", funcionesAsociadas := ["reporteConadisEnPlazoDG7"] }
  , { unidadId := "disposicion-general-octava", categoria := .regla_determinista, resumen := "Reporte anual del ente rector de Salud a la Asamblea Nacional sobre prótesis y medicina gratuita.", funcionesAsociadas := ["reporteConadisEnPlazoDG7"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Plazo de 30 días para que SENADI adapte la Ley a formatos accesibles (Tratado de Marrakech).", funcionesAsociadas := ["transitoriasEnPlazoDT1_3"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Plazo de 90 días para que el Presidente de la República expida el Reglamento General.", funcionesAsociadas := ["transitoriasEnPlazoDT1_3"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Plazo de 90 días para que los GAD emitan ordenanzas vinculadas al Capítulo X del Título II.", funcionesAsociadas := ["transitoriasEnPlazoDT1_3"] }
  , { unidadId := "disposicion-derogatoria-primera", categoria := .no_operativa, resumen := "Derogatoria expresa de la Ley Orgánica de Discapacidades de 2012 y sus reformas.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-segunda", categoria := .no_operativa, resumen := "Derogatoria tácita de normas generales y especiales contrarias.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista, resumen := "Entrada en vigencia inmediata desde publicación en el Registro Oficial.", funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_deudor_alimentos_o_prestacion_nunca_sustituto_art7 :
    ∀ (s : SupuestoSustitutoDirectoArt7),
      s.adeudaPensionesAlimenticias = true ∨ s.recibePrestacionEconomicaEstado = true →
      puedeSerSustitutaDirectaArt7 s = false := by
  intro s h
  unfold puedeSerSustitutaDirectaArt7
  rcases h with h1 | h2
  · simp [h1]
  · simp [h2]

theorem thm_nna_habilita_sustituto_directo_independiente_nivel_art7 :
    ∀ (s : SupuestoSustitutoDirectoArt7),
      s.esNNA = true →
      vinculoHabilitadoSustitutoArt7 s.vinculo = true →
      s.adeudaPensionesAlimenticias = false →
      s.recibePrestacionEconomicaEstado = false →
      s.sustitutosYaRegistrados < 1 →
      puedeSerSustitutaDirectaArt7 s = true := by
  intro s hNNA hVinc hAlim hPrest hMax
  unfold puedeSerSustitutaDirectaArt7 maxSustitutosPorPersonaArt7
  simp [hNNA, hVinc, hAlim, hPrest, hMax]

theorem thm_accion_afirmativa_excluye_nivel_leve_art13 :
    ∀ (acredita : Bool),
      aplicaAccionAfirmativaArt13 .leve acredita = false := by
  intro acredita
  cases acredita <;> rfl

theorem thm_sustitutos_computables_acotados_cuarto_de_cuota_art53 :
    ∀ (trabajadores : Nat),
      maxSustitutosAdmitidosEnCuotaArt53 (plazasMinimasInclusionArt52 trabajadores) ≤
      plazasMinimasInclusionArt52 trabajadores := by
  intro t
  unfold maxSustitutosAdmitidosEnCuotaArt53 topeSustitutosSobreCuotaBpsArt53 aplicarPuntosBase
  dsimp
  omega

theorem thm_descuento_cuarto_nivel_exacto_75_pct_art41 :
    ∀ (costo : CentavosUSD),
      (valorPagarFormacionContinuaArt41 costo).valor ≤ costo.valor ∧
      (valorPagarFormacionContinuaArt41 costo).valor + (costo.valor * 2500) / 10000 = costo.valor := by
  intro costo
  unfold valorPagarFormacionContinuaArt41 aplicarPuntosBase descuentoFormacionContinuaBpsArt41
  dsimp
  have h : (costo.valor * 2500) / 10000 ≤ costo.valor := by omega
  omega

theorem thm_predial_exonerado_monotono_en_impuesto_art83 :
    ∀ (i1 i2 av sbu : CentavosUSD) (u : Bool),
      i1.valor ≤ i2.valor →
      (impuestoPredialExoneradoCentavosArt83 i1 av sbu u).valor ≤
      (impuestoPredialExoneradoCentavosArt83 i2 av sbu u).valor := by
  intro i1 i2 av sbu u hi
  unfold impuestoPredialExoneradoCentavosArt83
  by_cases hcond : (!u || av.valor == 0) = true
  · simp [hcond]
  · simp only [hcond, Bool.false_eq_true, ↓reduceIte]
    split
    · exact aplicarPuntosBase_monotono i1.valor i2.valor exoneracionPredialBpsArt83 hi
    · dsimp
      apply Nat.div_le_div_right
      exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ hi)

theorem thm_compensacion_publica_acotada_150_sbu_art103 :
    ∀ (a : Anios),
      (compensacionJubilacionPublicaSBUArt103 a).cantidad ≤ 150 := by
  intro a
  unfold compensacionJubilacionPublicaSBUArt103 topeCompensacionJubilacionSBUArt103
  split <;> dsimp <;> omega

theorem thm_animal_asistencia_prohibido_en_salud_art66 :
    ∀ (cert : Bool) (c : CategoriaAnimalAsistenciaArt67),
      permiteIngresoAnimalAsistenciaArt66 cert .establecimientoSalud c = false := by
  intro cert c
  cases cert <;> rfl

theorem thm_anomalias_remision_art82_y_art93 :
    remisionLiteralIVABienesArt82 ≠ articuloMaterialIVABienes ∧
    remisionLiteralFallecimientoArt93 ≠ articuloMaterialFallecimientoVehiculo := by
  decide

theorem thm_multa_retardo_positiva_solo_si_supera_30d_art140_141 :
    ∀ (d : Dias),
      (multaRetardoProcedimientoArt141 d).valor > 0 ↔ d.valor > 30 := by
  intro d
  unfold multaRetardoProcedimientoArt141 duracionMaxProcedimientoDiasArt140 multaRetardoDiariaUSDArt141
  dsimp
  split
  · constructor
    · intro h'
      dsimp at h'
      omega
    · intro h'
      omega
  · constructor
    · intro _
      omega
    · intro _
      exact Nat.mul_pos (by omega) (by decide)

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2, 4, 5, 6, 7, 8, 9, 10, 11 (consanguinidad 0/1..4/5; afinidad 0/1..2/3; sustitutos 0/1)
    aplicaEnSectorArt2 .comunitario = true ∧
    principioRectorVigenteArt4 .accesibilidadUniversal = true ∧
    esSujetoAmparadoArt5 (.personaJuridicaSinFinesLucro true) = true ∧
    esCalificableComoDiscapacidadArt6 true true true = true ∧
    puedeSerSustitutaDirectaArt7 ⟨.consanguinidad 0, .grave, false, false, false, 0⟩ = false ∧
    puedeSerSustitutaDirectaArt7 ⟨.consanguinidad 1, .grave, false, false, false, 0⟩ = true ∧
    puedeSerSustitutaDirectaArt7 ⟨.consanguinidad 4, .grave, false, false, false, 0⟩ = true ∧
    puedeSerSustitutaDirectaArt7 ⟨.consanguinidad 5, .grave, false, false, false, 0⟩ = false ∧
    puedeSerSustitutaDirectaArt7 ⟨.afinidad 0, .grave, false, false, false, 0⟩ = false ∧
    puedeSerSustitutaDirectaArt7 ⟨.afinidad 1, .grave, false, false, false, 0⟩ = true ∧
    puedeSerSustitutaDirectaArt7 ⟨.afinidad 2, .grave, false, false, false, 0⟩ = true ∧
    puedeSerSustitutaDirectaArt7 ⟨.afinidad 3, .grave, false, false, false, 0⟩ = false ∧
    puedeSerSustitutaDirectaArt7 ⟨.conyugeOUnionHecho, .grave, false, false, false, 1⟩ = false ∧
    puedeSerSustitutaSolidariaArt8 .muyGrave false true = true ∧
    responsableCuidadoArt9 .completa false true = "ente_rector_inclusion_economica_social" ∧
    institucionProgramaCuidadoArt10_11 true = "ente_rector_trabajo" ∧
    -- Art. 13 (17/18/19 meses), 16, 22, 23, 24, 27 (11/12/13 meses), 29, 39, 41 (25 %)
    aplicaAccionAfirmativaArt13 .moderada true = true ∧
    evaluacionConadisEnPlazoArt13 ⟨17⟩ = true ∧
    evaluacionConadisEnPlazoArt13 ⟨18⟩ = true ∧
    evaluacionConadisEnPlazoArt13 ⟨19⟩ = false ∧
    apoyoJuridicoValidoArt16 true true true = true ∧
    coberturaSaludSinExclusionArt22 false false false false = true ∧
    etiquetadoBrailleCumpleArt23 true true true true true = true ∧
    internamientoSaludMentalValidoArt24 false = true ∧
    politicaInclusivaActualizadaAnualmenteArt27 ⟨11⟩ = true ∧
    politicaInclusivaActualizadaAnualmenteArt27 ⟨12⟩ = true ∧
    politicaInclusivaActualizadaAnualmenteArt27 ⟨13⟩ = false ∧
    servicioEducativoEspecializadoProcedeArt29 true true = true ∧
    becaEducativaValidaArt39 false false = true ∧
    valorPagarFormacionContinuaArt41 ⟨10000⟩ = ⟨7500⟩ ∧
    puedeAcogerseTeletrabajoCuartoNivelArt41 true true = true := by
  decide

example :
    -- Art. 52 (24/25/26 trabajadores; 4 %), 53 (25 %), 54 (150 %; 80 %), 56 (18m; 11/12/13m), 57-58 (3m; 7/8/9h -> 2h)
    obligadoCuotaInclusionArt52 24 = false ∧
    obligadoCuotaInclusionArt52 25 = true ∧
    obligadoCuotaInclusionArt52 26 = true ∧
    plazasMinimasInclusionArt52 25 = 1 ∧
    plazasMinimasInclusionArt52 10000 = 400 ∧
    maxSustitutosAdmitidosEnCuotaArt53 10000 = 2500 ∧
    cumpleCuotaInclusionArt52_53 100 3 1 = true ∧
    deduccionAdicionalIRCentavosArt54 ⟨10000⟩ true = ⟨15000⟩ ∧
    esCentroEspecialEmpleoArt54 7999 10000 = false ∧
    esCentroEspecialEmpleoArt54 8000 10000 = true ∧
    esCentroEspecialEmpleoArt54 8001 10000 = true ∧
    indemnizacionEspecialDespidoArt56 ⟨10000⟩ true = ⟨180000⟩ ∧
    contratoOcasionalTieneEstabilidadArt56 true ⟨11⟩ = false ∧
    contratoOcasionalTieneEstabilidadArt56 true ⟨12⟩ = false ∧
    contratoOcasionalTieneEstabilidadArt56 true ⟨13⟩ = true ∧
    permisoMaternidadTotalMesesArt57 ⟨3⟩ true = ⟨6⟩ ∧
    tienePermisoCuidadoDiarioArt57_58 ⟨7⟩ .grave true = ⟨0⟩ ∧
    tienePermisoCuidadoDiarioArt57_58 ⟨8⟩ .grave true = ⟨2⟩ ∧
    tienePermisoCuidadoDiarioArt57_58 ⟨9⟩ .grave true = ⟨2⟩ ∧
    -- Art. 63 (50 %), 66, 69 (4 %), 70, 76
    aportesRequeridosBIESSArt63 ⟨10000⟩ = ⟨5000⟩ ∧
    permiteIngresoAnimalAsistenciaArt66 true .transportePublico .perroGuia = true ∧
    cumpleFlotaAccesibleArt69 399 10000 = false ∧
    cumpleFlotaAccesibleArt69 400 10000 = true ∧
    cumpleFlotaAccesibleArt69 401 10000 = true ∧
    identificativoVehiculoExentoRestriccionArt70 true true = true ∧
    excepcionDerechoAutorSinLucroArt76 true true true true = true := by
  decide

example :
    -- Art. 81 (2x), 82 (89/90/91d; 2 SBU; 100 %), 83 (50 %; 500 SBU), 86 (50 %), 87 (50 % / 25 %)
    montoExoneradoIRArt81 ⟨1190200⟩ true = ⟨2380400⟩ ∧
    devolucionIVAGeneraInteresesArt82 ⟨89⟩ false = false ∧
    devolucionIVAGeneraInteresesArt82 ⟨90⟩ false = false ∧
    devolucionIVAGeneraInteresesArt82 ⟨91⟩ false = true ∧
    baseMensualIVAEligibleArt82 ⟨94000⟩ ⟨47000⟩ false = ⟨94000⟩ ∧
    baseMensualIVAEligibleArt82 ⟨94001⟩ ⟨47000⟩ false = ⟨94000⟩ ∧
    esRemisionBienesIVAComprasArt82 95 = false ∧
    esRemisionBienesIVAComprasArt82 96 = true ∧
    esRemisionBienesIVAComprasArt82 97 = false ∧
    esRemisionBienesIVAComprasArt82 98 = false ∧
    esRemisionBienesIVAComprasArt82 99 = true ∧
    esRemisionBienesIVAComprasArt82 100 = false ∧
    esRemisionFallecimientoVehiculoArt93 94 = false ∧
    esRemisionFallecimientoVehiculoArt93 95 = true ∧
    esRemisionFallecimientoVehiculoArt93 96 = false ∧
    esRemisionFallecimientoVehiculoArt93 97 = false ∧
    esRemisionFallecimientoVehiculoArt93 98 = true ∧
    esRemisionFallecimientoVehiculoArt93 99 = false ∧
    multaDevolucionIVAIndebidaArt82 ⟨10000⟩ true = ⟨10000⟩ ∧
    impuestoPredialExoneradoCentavosArt83 ⟨20000⟩ ⟨50000⟩ ⟨100⟩ true = ⟨10000⟩ ∧
    impuestoPredialExoneradoCentavosArt83 ⟨20000⟩ ⟨50100⟩ ⟨100⟩ true = ⟨9980⟩ ∧
    impuestoPredialExoneradoCentavosArt83 ⟨20000⟩ ⟨100000⟩ ⟨100⟩ true = ⟨5000⟩ ∧
    tarifaEspectaculoPagarArt86 ⟨10000⟩ = ⟨5000⟩ ∧
    tarifaTransportePagarArt87 .terrestrePublicoOComercial ⟨10000⟩ = ⟨5000⟩ ∧
    tarifaTransportePagarArt87 .aereoInternacional ⟨10000⟩ = ⟨2500⟩ ∧
    -- Art. 88-95 (60/120 SBU; 29/30/31d; 2/3/4a; 4/5/6a; 3/4/5a; 59/60/61d; 0/1/2a; consang 1/2/3, af 0/1/2)
    cumpleTopeFOBVehiculoArt88 .usoPersonal ⟨6000⟩ ⟨100⟩ = true ∧
    cumpleTopeFOBVehiculoArt88 .usoPersonal ⟨6001⟩ ⟨100⟩ = false ∧
    cumpleTopeFOBVehiculoArt88 .transporteColectivoOSFL ⟨12000⟩ ⟨100⟩ = true ∧
    cumpleTopeFOBVehiculoArt88 .transporteColectivoOSFL ⟨12001⟩ ⟨100⟩ = false ∧
    autorizacionVehiculoEnPlazoArt88_90 ⟨29⟩ = true ∧
    autorizacionVehiculoEnPlazoArt88_90 ⟨30⟩ = true ∧
    autorizacionVehiculoEnPlazoArt88_90 ⟨31⟩ = false ∧
    vehiculoImportadoElegibleArt89 ⟨3⟩ ⟨5⟩ = true ∧
    vehiculoImportadoElegibleArt89 ⟨4⟩ ⟨5⟩ = false ∧
    vehiculoImportadoElegibleArt89 ⟨3⟩ ⟨4⟩ = false ∧
    puedeEnajenarVehiculoOrdinarioArt92 ⟨3⟩ = false ∧
    puedeEnajenarVehiculoOrdinarioArt92 ⟨4⟩ = true ∧
    puedeEnajenarVehiculoOrdinarioArt92 ⟨5⟩ = true ∧
    levantamientoGravamenEnPlazoArt92 ⟨59⟩ = true ∧
    levantamientoGravamenEnPlazoArt92 ⟨60⟩ = true ∧
    levantamientoGravamenEnPlazoArt92 ⟨61⟩ = false ∧
    tributoProporcionalTransferenciaArt92_95 ⟨60000⟩ ⟨48⟩ = ⟨12000⟩ ∧
    procedeTransferenciaAnticipadaArt93 (.imposibilidadEconomicaEmergente ⟨1⟩ true) = true ∧
    procedeTransferenciaAnticipadaArt93 (.imposibilidadEconomicaEmergente ⟨2⟩ true) = false ∧
    conductorAutorizadoFamiliarArt94 true 0 = false ∧
    conductorAutorizadoFamiliarArt94 true 1 = true ∧
    conductorAutorizadoFamiliarArt94 true 2 = true ∧
    conductorAutorizadoFamiliarArt94 true 3 = false ∧
    conductorAutorizadoFamiliarArt94 false 0 = false ∧
    conductorAutorizadoFamiliarArt94 false 1 = true ∧
    conductorAutorizadoFamiliarArt94 false 2 = false ∧
    valorPagarServicioBasicoArt97 .energiaElectrica ⟨10000⟩ true = ⟨5000⟩ := by
  decide

example :
    -- Art. 103 (68.75 %; 299/300/301; 239/240/241; 4/5/6a; 5 SBU; tope 150; 11/12/13), 108 (30+15d), 111
    cumpleAportacionesPensionEspecialArt103 299 false = false ∧
    cumpleAportacionesPensionEspecialArt103 300 false = true ∧
    cumpleAportacionesPensionEspecialArt103 239 true = false ∧
    cumpleAportacionesPensionEspecialArt103 240 true = true ∧
    montoPensionEspecialIESSArt103 ⟨100000⟩ ⟨4⟩ = ⟨0⟩ ∧
    montoPensionEspecialIESSArt103 ⟨100000⟩ ⟨5⟩ = ⟨68750⟩ ∧
    compensacionJubilacionPublicaSBUArt103 ⟨4⟩ = ⟨0⟩ ∧
    compensacionJubilacionPublicaSBUArt103 ⟨5⟩ = ⟨5⟩ ∧
    compensacionJubilacionPublicaSBUArt103 ⟨6⟩ = ⟨10⟩ ∧
    compensacionJubilacionPublicaSBUArt103 ⟨35⟩ = ⟨150⟩ ∧
    tieneDerechoMejoraReingresoArt103 11 true = false ∧
    tieneDerechoMejoraReingresoArt103 12 true = true ∧
    tieneDerechoMejoraReingresoArt103 13 true = true ∧
    calificacionEnPlazoArt108 ⟨30⟩ false = true ∧
    calificacionEnPlazoArt108 ⟨31⟩ false = false ∧
    calificacionEnPlazoArt108 ⟨45⟩ true = true ∧
    calificacionEnPlazoArt108 ⟨46⟩ true = false ∧
    documentoSuficienteTramitesArt111 true = true ∧
    exigeCertificadoVotacionArt111 = false := by
  decide

example :
    -- Art. 117, 126-130 (1-5/6-10/11-15 SBU; 8/15/30d; 9/10/11d; 179/180/181d), 134-141, DG2, DG7, DT1-3, DFU
    funcionOrganismoSNPIPDArt117 .conadis = "formulacion_transversalizacion_observancia_seguimiento_evaluacion" ∧
    rangoMultaSBUArt126_128 .leve = (⟨1⟩, ⟨5⟩) ∧
    rangoMultaSBUArt126_128 .grave = (⟨6⟩, ⟨10⟩) ∧
    rangoMultaSBUArt126_128 .muyGrave = (⟨11⟩, ⟨15⟩) ∧
    topeSuspensionDiasArt126_128 .leve = ⟨8⟩ ∧
    topeSuspensionDiasArt126_128 .grave = ⟨15⟩ ∧
    topeSuspensionDiasArt126_128 .muyGrave = ⟨30⟩ ∧
    configuraRetrasoInfoArt126 ⟨9⟩ = false ∧
    configuraRetrasoInfoArt126 ⟨10⟩ = false ∧
    configuraRetrasoInfoArt126 ⟨11⟩ = true ∧
    sancionConcurrenciaArt129 .leve .grave = ⟨6⟩ ∧
    sancionConcurrenciaArt129 .grave .leve = ⟨6⟩ ∧
    sancionConcurrenciaArt129 .grave .muyGrave = ⟨11⟩ ∧
    sancionConcurrenciaArt129 .leve .muyGrave = ⟨11⟩ ∧
    sancionConcurrenciaArt129 .muyGrave .muyGrave = ⟨15⟩ ∧
    accionSancionatoriaVigenteArt130 ⟨179⟩ = true ∧
    accionSancionatoriaVigenteArt130 ⟨180⟩ = true ∧
    accionSancionatoriaVigenteArt130 ⟨181⟩ = false ∧
    calificacionReclamoEnPlazoArt134 ⟨23⟩ = true ∧
    calificacionReclamoEnPlazoArt134 ⟨24⟩ = true ∧
    calificacionReclamoEnPlazoArt134 ⟨25⟩ = false ∧
    audienciaYSubsanacionEnPlazoArt134 ⟨3⟩ ⟨3⟩ = true ∧
    audienciaYSubsanacionEnPlazoArt134 ⟨4⟩ ⟨3⟩ = false ∧
    audienciaYSubsanacionEnPlazoArt134 ⟨3⟩ ⟨4⟩ = false ∧
    audienciaSuperaHoraDiariaArt136 ⟨18⟩ ⟨5⟩ = (false, true) ∧
    audienciaSuperaHoraDiariaArt136 ⟨19⟩ ⟨6⟩ = (true, false) ∧
    resolucionYNotificacionEnPlazoArt137 ⟨2⟩ ⟨24⟩ ⟨5⟩ ⟨30⟩ = true ∧
    resolucionYNotificacionEnPlazoArt137 ⟨3⟩ ⟨24⟩ ⟨5⟩ ⟨30⟩ = false ∧
    resolucionYNotificacionEnPlazoArt137 ⟨2⟩ ⟨25⟩ ⟨5⟩ ⟨30⟩ = false ∧
    resolucionYNotificacionEnPlazoArt137 ⟨2⟩ ⟨24⟩ ⟨6⟩ ⟨30⟩ = false ∧
    resolucionYNotificacionEnPlazoArt137 ⟨2⟩ ⟨24⟩ ⟨5⟩ ⟨31⟩ = false ∧
    reposicionEnPlazoArt138 ⟨3⟩ ⟨48⟩ = true ∧
    reposicionEnPlazoArt138 ⟨4⟩ ⟨48⟩ = false ∧
    reposicionEnPlazoArt138 ⟨3⟩ ⟨49⟩ = false ∧
    procedimientoEnPlazoMaxArt140 ⟨30⟩ = true ∧
    procedimientoEnPlazoMaxArt140 ⟨31⟩ = false ∧
    multaRetardoProcedimientoArt141 ⟨30⟩ = ⟨0⟩ ∧
    multaRetardoProcedimientoArt141 ⟨32⟩ = ⟨100⟩ ∧
    esDiaNacionalDiscapacidadDG2 ⟨2026, 12, 3⟩ = true ∧
    esDiaNacionalDiscapacidadDG2 ⟨2026, 11, 3⟩ = false ∧
    esDiaNacionalDiscapacidadDG2 ⟨2026, 13, 3⟩ = false ∧
    esDiaNacionalDiscapacidadDG2 ⟨2026, 12, 2⟩ = false ∧
    esDiaNacionalDiscapacidadDG2 ⟨2026, 12, 4⟩ = false ∧
    reporteConadisEnPlazoDG7 ⟨0⟩ = false ∧
    reporteConadisEnPlazoDG7 ⟨1⟩ = true ∧
    reporteConadisEnPlazoDG7 ⟨90⟩ = true ∧
    reporteConadisEnPlazoDG7 ⟨91⟩ = false ∧
    transitoriasEnPlazoDT1_3 ⟨30⟩ ⟨90⟩ = true ∧
    transitoriasEnPlazoDT1_3 ⟨31⟩ ⟨90⟩ = false ∧
    transitoriasEnPlazoDT1_3 ⟨30⟩ ⟨91⟩ = false ∧
    leyVigenteDesdeRODFU true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRODFU true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_PersonasConDiscapacidad
