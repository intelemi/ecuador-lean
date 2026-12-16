import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_FormulacionFabricacionImportacionComercializacion

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos)
de la **Ley para Formulación, Fabricación, Importación, Comercialización y Empleo de Plaguicidas y Productos Afines de Uso Agrícola**
(Codificación, R.O. 315, Suplemento, 16-04-2004; 35/35 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldaño`: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 3 y Art. 4: clasificación toxicológica en grupos `I-A`, `Ib`, `II` y `III`; los grupos `I-A` y `Ib` exigen establecimiento aprobado por el MSP y receta de Ingeniero Agrónomo colegiado y registrado.
  - Art. 7: reporte anual durante la primera quincena de enero (`1..15` de enero).
  - Art. 11: registro provisional por emergencia fitosanitaria hasta `1` año improrrogable.
  - Art. 14: apelación ante el Ministro de Agricultura y Ganadería dentro de `8` días.
  - Art. 15, Art. 16 y Art. 26: inscripción válida por `5` años; asesor Ingeniero Agrónomo con experiencia `≥ 3` años.
  - Art. 31: tasas en SBU (`2` SBU registro, `1` SBU mantenimiento anual, `1` SBU inscripción).
  - Art. 33: multas de `10..20` SBU (literales b, c, d) o `15..20` SBU (literales a, e, f, g) y suspensión aérea hasta `6` meses.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_FormulacionFabricacionImportacionComercializacion

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (35/35 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-para-formulacion-fabricacion-importacion-comercializacion"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 35
  , fechaVigenciaDesde := 20040416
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
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CategoriaToxicologicaArt3 where
  | grupoIAExtremadamenteToxico
  | grupoIb_AltamenteToxico
  | grupoIIModeradamenteToxico
  | grupoIIILigeramenteToxico
  deriving DecidableEq, Repr, BEq

inductive TipoTasaFitosanitariaArt31 where
  | registroPlaguicida
  | mantenimientoAnualRegistro
  | inscripcionOperadorOSanidad
  deriving DecidableEq, Repr, BEq

inductive TipoInfraccionArt33 where
  | litA_incumpleInscripcionArt15
  | litB_transporteProhibidoArt17
  | litC_almacenamientoProhibidoArt18
  | litD_expendioIrregular
  | litE_expendioToxicoSinReceta
  | litF_aplicacionAereaProhibidaArt23
  | litG_productoAdulterado
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2, Art. 3 y Art. 4
def esPlaguicidaAgricolaArt2
    (esSustanciaQuimicaOrganicaOInorganica protegeCultivoOPlanta : Bool) : Bool :=
  esSustanciaQuimicaOrganicaOInorganica && protegeCultivoOPlanta

def requiereRecetaYSeguridadPorCategoriaArt3 (cat : CategoriaToxicologicaArt3) : Bool :=
  match cat with
  | .grupoIAExtremadamenteToxico | .grupoIb_AltamenteToxico => true
  | .grupoIIModeradamenteToxico | .grupoIIILigeramenteToxico => false

def expendioPermitidoPorToxicidadArt4
    (cat : CategoriaToxicologicaArt3)
    (seguridadAprobadaMSP recetaIngenieroAgronomoColegiado : Bool) : Bool :=
  if requiereRecetaYSeguridadPorCategoriaArt3 cat then
    seguridadAprobadaMSP && recetaIngenieroAgronomoColegiado
  else
    true

-- Art. 5, Art. 6, Art. 7 y Art. 8
def facultadMAGRegistroYCancelacionArt5
    (prohibidoEnOtroPais investigacionExhaustivaYConsultaInternacional : Bool) : Bool :=
  prohibidoEnOtroPais && investigacionExhaustivaYConsultaInternacional

def cumpleDeberMuestrasEInspeccionArt6
    (entregaMuestrasYDatos permiteAccesoInspeccionMAG : Bool) : Bool :=
  entregaMuestrasYDatos && permiteAccesoInspeccionMAG

def diaMaxQuincenaEneroArt7 : Nat := 15

def reporteAnualEnQuincenaEneroArt7
    (informaRedComercializacion : Bool) (mes dia : Nat) (informaCantidadesAnioAnterior : Bool) : Bool :=
  informaRedComercializacion &&
  informaCantidadesAnioAnterior &&
  decide (mes == 1 && dia ≥ 1 && dia ≤ diaMaxQuincenaEneroArt7)

def organoEjecutorSESAArt8 (ejercePorSESA : Bool) : Bool :=
  ejercePorSESA

-- Art. 9, Art. 10, Art. 11, Art. 12, Art. 13 y Art. 14
def autorizadoOperarConRegistroVigenteArt9
    (registroVigenteMAG cumpleRequisitosLegalesYReglamento : Bool) : Bool :=
  registroVigenteMAG && cumpleRequisitosLegalesYReglamento

def cumplePruebasEficienciaYResidualesArt10
    (supervisadasMAG costoInteresado incluyeResiduosVegetalSueloAgua : Bool) : Bool :=
  supervisadasMAG && costoInteresado && incluyeResiduosVegetalSueloAgua

def plazoRegistroProvisionalAniosArt11 : Anios := ⟨1⟩

def registroProvisionalEmergenciaValidoArt11
    (emergenciaFitosanitariaComprobada productoNuevo : Bool) (aniosVigencia : Anios) : Bool :=
  emergenciaFitosanitariaComprobada && productoNuevo &&
  decide (aniosVigencia.valor ≤ plazoRegistroProvisionalAniosArt11.valor)

def debeNegarRegistroArt12
    (nocivoSaludConsumidores contaminaAmbiente causalReglamentaria : Bool) : Bool :=
  nocivoSaludConsumidores || contaminaAmbiente || causalReglamentaria

def registroMantieneValidezIndefinidaArt13
    (mantieneFormulacionOriginal comprobadoDanioOIneficiencia : Bool) : Bool :=
  mantieneFormulacionOriginal && !comprobadoDanioOIneficiencia

def plazoApelacionDiasArt14 : Dias := ⟨8⟩

def apelacionEnPlazoArt14 (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ plazoApelacionDiasArt14.valor)

-- Art. 15 y Art. 16
def duracionInscripcionAniosArt15 : Anios := ⟨5⟩

def inscripcionOperadorVigenteArt15 (inscritoMAG : Bool) (aniosDesdeInscripcion : Anios) : Bool :=
  inscritoMAG && decide (aniosDesdeInscripcion.valor ≤ duracionInscripcionAniosArt15.valor)

def experienciaMinAgronomoAniosArt16 : Anios := ⟨3⟩

def asesorAgronomoCalificadoArt16
    (ingenieroAgronomoColegiado libreEjercicio : Bool) (aniosExperiencia : Anios) : Bool :=
  ingenieroAgronomoColegiado && libreEjercicio &&
  decide (aniosExperiencia.valor ≥ experienciaMinAgronomoAniosArt16.valor)

-- Art. 17, Art. 18, Art. 19, Art. 20, Art. 21, Art. 22, Art. 23 y Art. 24
def transportePlaguicidasPermitidoArt17
    (vehiculoDePersonasAnimalesAlimentosOMedicinas precaucionesCargaDescarga : Bool) : Bool :=
  !vehiculoDePersonasAnimalesAlimentosOMedicinas && precaucionesCargaDescarga

def almacenamientoPlaguicidasPermitidoArt18
    (juntoAAlimentosBebidasVestuario aprobacionMSP : Bool) : Bool :=
  !juntoAAlimentosBebidasVestuario && aprobacionMSP

def envaseYEtiquetadoValidoArt19 (envaseOriginalAutorizado etiquetaReglamentaria : Bool) : Bool :=
  envaseOriginalAutorizado && etiquetaReglamentaria

def publicidadYEtiquetaPermitidaArt20
    (alegaRecomendacionMAG atribuyeEficaciaNoEnsayada : Bool) : Bool :=
  !alegaRecomendacionMAG && !atribuyeEficaciaNoEnsayada

def establecimientoExpendioValidoArt21
    (autorizado permiteInspeccionMAG asesorAgronomoColegiado : Bool) : Bool :=
  autorizado && permiteInspeccionMAG && asesorAgronomoColegiado

def recomendacionUsoMAGArt22
    (sinEnemigosNaturalesOPoblacionBaja prefiereBiodegradable : Bool) : Bool :=
  sinEnemigosNaturalesOPoblacionBaja && prefiereBiodegradable

def aplicacionAereaPermitidaArt23 (esExtremadamenteToxicoOPeligroso : Bool) : Bool :=
  !esExtremadamenteToxicoOPeligroso

def empleadorCumpleSeguridadLaboralArt24 (protegeSaludYSeguridadPersonal : Bool) : Bool :=
  protegeSaludYSeguridadPersonal

-- Art. 25, Art. 26, Art. 27, Art. 28, Art. 29 y Art. 30
def esEmpresaSanidadVegetalArt25 (sociedadPublicaOPrivada aplicaEnCultivosOBodegas : Bool) : Bool :=
  sociedadPublicaOPrivada && aplicaEnCultivosOBodegas

def empresaSanidadAsesorValidoArt26
    (asesorRegistradoYColegiado : Bool) (aniosExperiencia : Anios) : Bool :=
  asesorRegistradoYColegiado &&
  decide (aniosExperiencia.valor ≥ experienciaMinAgronomoAniosArt16.valor)

def responsablePerjuiciosSanidadVegetalArt27 (causaPerjuicioPersonasCultivosOSemovientes : Bool) : Bool :=
  causaPerjuicioPersonasCultivosOSemovientes

def funcionamientoEmpresaSanidadConformeArt28 (cumpleLeyYReglamento : Bool) : Bool :=
  cumpleLeyYReglamento

def limiteMaximoResiduosValidoArt29 (fijadoPorMAG previoDictamenMSP : Bool) : Bool :=
  fijadoPorMAG && previoDictamenMSP

def medidaProductosContaminadosArt30
    (sospechaContaminacion confirmadoLaboratorio : Bool) : Bool :=
  sospechaContaminacion && confirmadoLaboratorio

-- Art. 31: tasas en SBU
def tasaRegistroSBUArt31 : SBU := ⟨2⟩
def tasaMantenimientoSBUArt31 : SBU := ⟨1⟩
def tasaInscripcionSBUArt31 : SBU := ⟨1⟩

def tasaFitosanitariaSBUArt31 (t : TipoTasaFitosanitariaArt31) : SBU :=
  match t with
  | .registroPlaguicida => tasaRegistroSBUArt31
  | .mantenimientoAnualRegistro => tasaMantenimientoSBUArt31
  | .inscripcionOperadorOSanidad => tasaInscripcionSBUArt31

-- Art. 32, Art. 33, Art. 34 y Disposición Final Única
def responsableOperadorProductoArt32
    (danioPeseUsoEtiqueta composicionNoCoincideInscripcion : Bool) : Bool :=
  danioPeseUsoEtiqueta || composicionNoCoincideInscripcion

def multaMinAltoSBUArt33 : SBU := ⟨15⟩
def multaMinMedioSBUArt33 : SBU := ⟨10⟩
def multaMaxSBUArt33 : SBU := ⟨20⟩
def suspensionAereaMaxMesesArt33 : Meses := ⟨6⟩

def multaSBUEnRangoArt33 (inf : TipoInfraccionArt33) (multa : SBU) : Bool :=
  let minSbu :=
    match inf with
    | .litA_incumpleInscripcionArt15
    | .litE_expendioToxicoSinReceta
    | .litF_aplicacionAereaProhibidaArt23
    | .litG_productoAdulterado => multaMinAltoSBUArt33.cantidad
    | .litB_transporteProhibidoArt17
    | .litC_almacenamientoProhibidoArt18
    | .litD_expendioIrregular => multaMinMedioSBUArt33.cantidad
  decide (multa.cantidad ≥ minSbu && multa.cantidad ≤ multaMaxSBUArt33.cantidad)

def suspensionAplicacionAereaEnPlazoArt33 (reincidente : Bool) (mesesSuspension : Meses) : Bool :=
  reincidente || decide (mesesSuspension.valor ≤ suspensionAereaMaxMesesArt33.valor)

def autoridadSancionadoraMAGArt34 (impuestaPorAutoridadMAG : Bool) : Bool :=
  impuestaPorAutoridadMAG

def leyVigenteDesdeRO_DFU
    (publicadaEnRO : Bool) (fechaConsulta fechaPublicacion : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacion fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 35/35
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Cláusula declarativa general de sujeción de la actividad de plaguicidas a la Constitución y la ley."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .definicion
    , resumen := "Definición legal de plaguicida o producto afín de uso agrícola y remisión terminológica al reglamento."
    , funcionesAsociadas := ["esPlaguicidaAgricolaArt2"] }
  , { unidadId := "art-3"
    , categoria := .definicion
    , resumen := "Clasificación toxicológica en grupos I-A, Ib, II y III según dosis letal media oral y dermal."
    , funcionesAsociadas := ["requiereRecetaYSeguridadPorCategoriaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Restricción de expendio de plaguicidas extremadamente y altamente tóxicos a locales aprobados por el MSP y previa receta de Ingeniero Agrónomo."
    , funcionesAsociadas := ["expendioPermitidoPorToxicidadArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_mixta
    , resumen := "Facultades del MAG de registro, informe técnico de importación y suspensión/cancelación motivada por prohibición extranjera."
    , funcionesAsociadas := ["facultadMAGRegistroYCancelacionArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Obligación de entregar muestras, datos técnicos y permitir inspecciones de autoridades del MAG."
    , funcionesAsociadas := ["cumpleDeberMuestrasEInspeccionArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Deber de informar red comercial y reportar volúmenes anuales durante la primera quincena de enero."
    , funcionesAsociadas := ["reporteAnualEnQuincenaEneroArt7", "diaMaxQuincenaEneroArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Asignación del ejercicio de atribuciones del MAG a través del SESA."
    , funcionesAsociadas := ["organoEjecutorSESAArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Obligación de registro previo en el MAG para operar e importación habilitada para organizaciones y agricultores con registro vigente."
    , funcionesAsociadas := ["autorizadoOperarConRegistroVigenteArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Exigencia de pruebas previas de eficiencia, economía y niveles residuales bajo supervisión del MAG a costo del interesado."
    , funcionesAsociadas := ["cumplePruebasEficienciaYResidualesArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_derrotable
    , resumen := "Registro provisional de producto nuevo por emergencia fitosanitaria comprobada hasta por un año improrrogable."
    , funcionesAsociadas := ["registroProvisionalEmergenciaValidoArt11", "plazoRegistroProvisionalAniosArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Negativa obligatoria de registro por nocividad para la salud, productos o contaminación ambiental."
    , funcionesAsociadas := ["debeNegarRegistroArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_derrotable
    , resumen := "Validez indefinida del registro mientras se conserve la formulación original y no se comprueben daños o ineficacia."
    , funcionesAsociadas := ["registroMantieneValidezIndefinidaArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Recurso de apelación ante el Ministro de Agricultura dentro de 8 días desde la notificación."
    , funcionesAsociadas := ["apelacionEnPlazoArt14", "plazoApelacionDiasArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Inscripción obligatoria de operadores en el MAG con duración de 5 años renovable."
    , funcionesAsociadas := ["inscripcionOperadorVigenteArt15", "duracionInscripcionAniosArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Obligación de contar con Ingeniero Agrónomo colegiado con experiencia mínima de 3 años."
    , funcionesAsociadas := ["asesorAgronomoCalificadoArt16", "experienciaMinAgronomoAniosArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Prohibición de transporte junto a personas, animales, alimentos, bebidas o medicinas y deber de precaución contra fugas."
    , funcionesAsociadas := ["transportePlaguicidasPermitidoArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Prohibición de almacenamiento junto a alimentos o vestuario y exigencia de aprobación del MSP para locales."
    , funcionesAsociadas := ["almacenamientoPlaguicidasPermitidoArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Expendio exclusivo en envases originales autorizados y etiquetado reglamentario."
    , funcionesAsociadas := ["envaseYEtiquetadoValidoArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Prohibición de propaganda engañosa o que invoque recomendación del MAG y potestad de decomiso."
    , funcionesAsociadas := ["publicidadYEtiquetaPermitidaArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Venta exclusiva en establecimientos autorizados, deber de inspección y responsabilidad solidaria del Ingeniero Agrónomo asesor."
    , funcionesAsociadas := ["establecimientoExpendioValidoArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_mixta
    , resumen := "Criterio técnico de recomendación del MAG ante ausencia o baja población de enemigos naturales, priorizando biodegradables."
    , funcionesAsociadas := ["recomendacionUsoMAGArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Prohibición de aplicaciones aéreas de plaguicidas extremadamente tóxicos o peligrosos aun en baja concentración."
    , funcionesAsociadas := ["aplicacionAereaPermitidaArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad del empleador por la salud y seguridad del personal en manejo de plaguicidas."
    , funcionesAsociadas := ["empleadorCumpleSeguridadLaboralArt24"] }
  , { unidadId := "art-25"
    , categoria := .definicion
    , resumen := "Definición legal de empresas de sanidad vegetal públicas o privadas."
    , funcionesAsociadas := ["esEmpresaSanidadVegetalArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Requisito de asesoría de Ingeniero Agrónomo registrado y colegiado con experiencia mínima de 3 años para empresas de sanidad vegetal."
    , funcionesAsociadas := ["empresaSanidadAsesorValidoArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad de empresas de sanidad vegetal por perjuicios a personas, cultivos o semovientes."
    , funcionesAsociadas := ["responsablePerjuiciosSanidadVegetalArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_mixta
    , resumen := "Regulación legal y reglamentaria del funcionamiento de empresas de sanidad vegetal."
    , funcionesAsociadas := ["funcionamientoEmpresaSanidadConformeArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Fijación de límites máximos de residuos en productos vegetales por el MAG previo dictamen del MSP."
    , funcionesAsociadas := ["limiteMaximoResiduosValidoArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Retención provisional y destrucción sin indemnización de productos contaminados confirmados por laboratorio."
    , funcionesAsociadas := ["medidaProductosContaminadosArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Tasas en SBU por registro (2 SBU), mantenimiento anual (1 SBU) e inscripción (1 SBU) en Cuenta Especial del BCE."
    , funcionesAsociadas := ["tasaFitosanitariaSBUArt31", "tasaRegistroSBUArt31", "tasaMantenimientoSBUArt31", "tasaInscripcionSBUArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad del operador por daños/ineficacia pese al uso según etiqueta o alteración de composición respecto a inscripción."
    , funcionesAsociadas := ["responsableOperadorProductoArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Catálogo de sanciones administrativas: multas de 10–20 y 15–20 SBU, clausura, decomiso y suspensión aérea hasta 6 meses."
    , funcionesAsociadas := ["multaSBUEnRangoArt33", "suspensionAplicacionAereaEnPlazoArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Competencia de la autoridad del MAG para imponer las sanciones del Art. 33."
    , funcionesAsociadas := ["autoridadSancionadoraMAGArt34"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia desde las publicaciones correspondientes en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO_DFU"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_art4_toxicos_sin_receta_prohibidos :
    ∀ (msp : Bool),
      expendioPermitidoPorToxicidadArt4 .grupoIAExtremadamenteToxico msp false = false ∧
      expendioPermitidoPorToxicidadArt4 .grupoIb_AltamenteToxico msp false = false := by
  intro msp
  unfold expendioPermitidoPorToxicidadArt4 requiereRecetaYSeguridadPorCategoriaArt3
  simp

theorem thm_art14_apelacion_mayor_8_dias_extemporanea :
    ∀ (d : Dias),
      d.valor > 8 → apelacionEnPlazoArt14 d = false := by
  intro d hd
  unfold apelacionEnPlazoArt14 plazoApelacionDiasArt14
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_art33_multa_fuera_rango_invalida :
    ∀ (inf : TipoInfraccionArt33) (m : SBU),
      (m.cantidad < 10 ∨ m.cantidad > 20) →
      multaSBUEnRangoArt33 inf m = false := by
  intro inf m hm
  unfold multaSBUEnRangoArt33 multaMinAltoSBUArt33 multaMinMedioSBUArt33 multaMaxSBUArt33
  cases inf <;> simp only [decide_eq_false_iff_not, Bool.and_eq_true, decide_eq_true_eq] <;> omega

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2 - 6
    esPlaguicidaAgricolaArt2 true true = true ∧
    expendioPermitidoPorToxicidadArt4 .grupoIAExtremadamenteToxico true true = true ∧
    expendioPermitidoPorToxicidadArt4 .grupoIIILigeramenteToxico false false = true ∧
    facultadMAGRegistroYCancelacionArt5 true true = true ∧
    cumpleDeberMuestrasEInspeccionArt6 true true = true ∧
    -- Art. 7 frontera quincena enero (0/1/14/15/16) y mes 2
    reporteAnualEnQuincenaEneroArt7 true 1 0 true = false ∧
    reporteAnualEnQuincenaEneroArt7 true 1 1 true = true ∧
    reporteAnualEnQuincenaEneroArt7 true 1 14 true = true ∧
    reporteAnualEnQuincenaEneroArt7 true 1 15 true = true ∧
    reporteAnualEnQuincenaEneroArt7 true 1 16 true = false ∧
    reporteAnualEnQuincenaEneroArt7 true 2 10 true = false ∧
    organoEjecutorSESAArt8 true = true ∧
    -- Art. 9 - 16 (fronteras: 1/2 años, 7/8/9 días, 4/5/6 años, 2/3/4 años)
    autorizadoOperarConRegistroVigenteArt9 true true = true ∧
    cumplePruebasEficienciaYResidualesArt10 true true true = true ∧
    registroProvisionalEmergenciaValidoArt11 true true ⟨1⟩ = true ∧
    registroProvisionalEmergenciaValidoArt11 true true ⟨2⟩ = false ∧
    debeNegarRegistroArt12 false true false = true ∧
    registroMantieneValidezIndefinidaArt13 true false = true ∧
    apelacionEnPlazoArt14 ⟨7⟩ = true ∧
    apelacionEnPlazoArt14 ⟨8⟩ = true ∧
    apelacionEnPlazoArt14 ⟨9⟩ = false ∧
    inscripcionOperadorVigenteArt15 true ⟨4⟩ = true ∧
    inscripcionOperadorVigenteArt15 true ⟨5⟩ = true ∧
    inscripcionOperadorVigenteArt15 true ⟨6⟩ = false ∧
    asesorAgronomoCalificadoArt16 true true ⟨2⟩ = false ∧
    asesorAgronomoCalificadoArt16 true true ⟨3⟩ = true ∧
    asesorAgronomoCalificadoArt16 true true ⟨4⟩ = true ∧
    -- Art. 17 - 30 (frontera 2/3/4 años en Art. 26)
    transportePlaguicidasPermitidoArt17 false true = true ∧
    almacenamientoPlaguicidasPermitidoArt18 false true = true ∧
    envaseYEtiquetadoValidoArt19 true true = true ∧
    publicidadYEtiquetaPermitidaArt20 false false = true ∧
    establecimientoExpendioValidoArt21 true true true = true ∧
    recomendacionUsoMAGArt22 true true = true ∧
    aplicacionAereaPermitidaArt23 false = true ∧
    empleadorCumpleSeguridadLaboralArt24 true = true ∧
    esEmpresaSanidadVegetalArt25 true true = true ∧
    empresaSanidadAsesorValidoArt26 true ⟨2⟩ = false ∧
    empresaSanidadAsesorValidoArt26 true ⟨3⟩ = true ∧
    empresaSanidadAsesorValidoArt26 true ⟨4⟩ = true ∧
    responsablePerjuiciosSanidadVegetalArt27 true = true ∧
    funcionamientoEmpresaSanidadConformeArt28 true = true ∧
    limiteMaximoResiduosValidoArt29 true true = true ∧
    medidaProductosContaminadosArt30 true true = true ∧
    -- Art. 31 tasas 2 / 1 / 1 SBU
    tasaFitosanitariaSBUArt31 .registroPlaguicida = ⟨2⟩ ∧
    tasaFitosanitariaSBUArt31 .mantenimientoAnualRegistro = ⟨1⟩ ∧
    tasaFitosanitariaSBUArt31 .inscripcionOperadorOSanidad = ⟨1⟩ ∧
    -- Art. 32 - 34, DFU (multas 9/10/11, 14/15/16, 19/20/21; suspensión 5/6/7)
    responsableOperadorProductoArt32 true false = true ∧
    multaSBUEnRangoArt33 .litB_transporteProhibidoArt17 ⟨9⟩ = false ∧
    multaSBUEnRangoArt33 .litB_transporteProhibidoArt17 ⟨10⟩ = true ∧
    multaSBUEnRangoArt33 .litB_transporteProhibidoArt17 ⟨11⟩ = true ∧
    multaSBUEnRangoArt33 .litA_incumpleInscripcionArt15 ⟨14⟩ = false ∧
    multaSBUEnRangoArt33 .litA_incumpleInscripcionArt15 ⟨15⟩ = true ∧
    multaSBUEnRangoArt33 .litA_incumpleInscripcionArt15 ⟨16⟩ = true ∧
    multaSBUEnRangoArt33 .litA_incumpleInscripcionArt15 ⟨19⟩ = true ∧
    multaSBUEnRangoArt33 .litA_incumpleInscripcionArt15 ⟨20⟩ = true ∧
    multaSBUEnRangoArt33 .litA_incumpleInscripcionArt15 ⟨21⟩ = false ∧
    suspensionAplicacionAereaEnPlazoArt33 false ⟨5⟩ = true ∧
    suspensionAplicacionAereaEnPlazoArt33 false ⟨6⟩ = true ∧
    suspensionAplicacionAereaEnPlazoArt33 false ⟨7⟩ = false ∧
    autoridadSancionadoraMAGArt34 true = true ∧
    leyVigenteDesdeRO_DFU true ⟨2004, 4, 16⟩ ⟨2004, 4, 16⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_FormulacionFabricacionImportacionComercializacion
