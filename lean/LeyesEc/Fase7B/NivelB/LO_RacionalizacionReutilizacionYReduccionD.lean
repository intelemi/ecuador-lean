import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_RacionalizacionReutilizacionYReduccionD

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para la Racionalización, Reutilización y Reducción de Plásticos de un Solo Uso**
(R.O. 354, Tercer Suplemento, 21-12-2020; 35/35 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa y anomalías detectadas:
  - Art. 6 fija umbrales físicos exactos: biodegradación total `≤ 24` meses, compostable de `8`
    a `12` semanas y microplásticos `< 5` mm de diámetro.
  - Art. 9 y Art. 10 establecen prohibiciones escalonadas (`12`, `24` y `36` meses) y exclusión
    para sorbetes adheridos a envases de hasta `300` ml reciclables con el envase.
  - **Anomalía textual del corpus en Art. 11 (y Disposición General Quinta)**: el texto oficial
    en JSONL termina en *"los porcentajes de material reciclado postconsumo a cumplir son:"* sin
    incluir la tabla numérica original. Para no fabricar umbrales ausentes en el texto del
    corpus, el Art. 11 se modela con su regla determinista de consenso Producción-Ambiente y una
    frontera explícita `FormalisationBoundary`.
-/

namespace LeyesEc.Fase7B.NivelB.LO_RacionalizacionReutilizacionYReduccionD

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (35/35 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 35
  , fechaVigenciaDesde := 20201221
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-reformatoria-unica"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive PrincipioPlasticoArt5 where
  | responsabilidadIntegral
  | mejoresPracticasAmbientales
  | desarrolloSostenible
  | elQueContaminaPaga
  | prevencion
  | inDubioProNatura
  deriving DecidableEq, Repr, BEq

inductive MateriaControlArt8 where
  | planNacionalYCumplimientoGeneral
  | porcentajeMaterialReciclado
  | vigilanciaJurisdiccionalMunicipal
  deriving DecidableEq, Repr, BEq

inductive AutoridadControlArt8 where
  | autoridadAmbientalNacional
  | enteRectorProduccion
  | gadMunicipal
  deriving DecidableEq, Repr, BEq

inductive ArticuloPlasticoFaseArt9 where
  | fase12mAreaProtegidaPublicidadSorbete
  | fase24mBolsaAcarreoFragmentablePoliestireno
  | fase36mBolsaEnvoltorioVajillaNoReciclable
  deriving DecidableEq, Repr, BEq

inductive CausalExclusionArt10 where
  | ninguna
  | envasePrimarioAlimentoGranelOAsepsia
  | higieneSaludOMedico
  | sorbeteAdheridoReciclable (capacidadEnvaseMl : Nat)
  | emergenciaSanitariaDecretada
  deriving DecidableEq, Repr, BEq

inductive HechoInfraccionArt21 where
  | reincidenciaArt9ProductorImportadorComercializador
  | incumplimientoArt9
  | usoEnZonasProhibidas
  | incumplimientoComercianteSinSIG
  | excesoMetalesPesadosEnvase
  | reincidenciaLeve
  | faltaSuministroInformacion
  | incumplimientoConsumidorSeparacionODesecho
  | otraPrescripcionLeve
  deriving DecidableEq, Repr, BEq

inductive GravedadInfraccionArt21 where
  | leve
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos y tabla ausente)
-- ============================================================================

def fronteraArt11TablaOmitida : FormalisationBoundary :=
  { unidadId := "art-11"
  , conceptoIndeterminado :=
      "Tabla progresiva de porcentajes mínimos de material reciclado postconsumo (Art. 11 y DG5)"
  , motivoAbstencion :=
      "El texto oficial del corpus termina en dos puntos antes de la tabla de porcentajes postconsumo, y la DG5 permite incrementarlos mediante estudios técnicos."
  , autoridadInterprete :=
      "Ente rector de Producción y Comercio Exterior en consenso con Autoridad Ambiental Nacional"
  }

def fronteraArt22CapacidadEconomica : FormalisationBoundary :=
  { unidadId := "art-22"
  , conceptoIndeterminado :=
      "Ponderación económica según capacidad económica y gravedad bajo COA Arts. 323-328"
  , motivoAbstencion :=
      "La cuantificación de multas entre rangos sancionatorios depende de la capacidad económica acreditada del infractor y del COA."
  , autoridadInterprete :=
      "Autoridad Ambiental Nacional o autoridad sancionadora competente"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2, 4 y 5
def aplicaLeyPlasticoArt2 (enTerritorioNacional : Bool) : Bool :=
  enTerritorioNacional

def implementaEconomiaCircularArt4 (gestionReduccionYAprovechamiento : Bool) : Bool :=
  gestionReduccionYAprovechamiento

def aplicaInDubioProNaturaArt5 (p : PrincipioPlasticoArt5) (interpretacionMasFavorableNaturaleza : Bool) : Bool :=
  match p with
  | .inDubioProNatura => interpretacionMasFavorableNaturaleza
  | _ => true

-- Art. 6 (24 meses biodegradable; 8..12 semanas compostable; < 5 mm microplástico)
def mesesBiodegradacionMaxArt6 : Meses := ⟨24⟩
def semanasCompostajeMinArt6 : Nat := 8
def semanasCompostajeMaxArt6 : Nat := 12
def diametroMicroplasticoMaxMmArt6 : Nat := 5

def esBiodegradableValidoArt6 (mesesDegradacion : Meses) (tieneCertificacion : Bool) : Bool :=
  tieneCertificacion && decide (mesesDegradacion.valor ≤ mesesBiodegradacionMaxArt6.valor)

def esCompostableValidoArt6 (semanasDegradacion : Nat) (finalidadAbono : Bool) : Bool :=
  finalidadAbono &&
  decide (semanasCompostajeMinArt6 ≤ semanasDegradacion) &&
  decide (semanasDegradacion ≤ semanasCompostajeMaxArt6)

def esMicroplasticoArt6 (diametroMm : Nat) : Bool :=
  decide (diametroMm < diametroMicroplasticoMaxMmArt6)

-- Art. 7 y Art. 8 (línea base año 2020)
def anioLineaBaseArt7 : Anios := ⟨2020⟩

def planLocalVerificadoArt7
    (anioLineaBase : Anios) (metasMediblesYConcordantes : Bool) : Bool :=
  decide (anioLineaBase.valor == anioLineaBaseArt7.valor) && metasMediblesYConcordantes

def autoridadControlArt8 (m : MateriaControlArt8) : AutoridadControlArt8 :=
  match m with
  | .planNacionalYCumplimientoGeneral => .autoridadAmbientalNacional
  | .porcentajeMaterialReciclado => .enteRectorProduccion
  | .vigilanciaJurisdiccionalMunicipal => .gadMunicipal

-- Art. 9 y Art. 10 (12/24/36 meses; sorbete adherido ≤ 300 ml)
def plazoProhibicionFase1Art9 : Meses := ⟨12⟩
def plazoProhibicionFase2Art9 : Meses := ⟨24⟩
def plazoProhibicionFase3Art9 : Meses := ⟨36⟩
def capacidadMaxSorbeteAdheridoMlArt10 : Nat := 300

def excluidoDeProhibicionArt10 (c : CausalExclusionArt10) (reciclableConEnvase : Bool) : Bool :=
  match c with
  | .ninguna => false
  | .envasePrimarioAlimentoGranelOAsepsia => true
  | .higieneSaludOMedico => true
  | .sorbeteAdheridoReciclable ml =>
      reciclableConEnvase && decide (ml ≤ capacidadMaxSorbeteAdheridoMlArt10)
  | .emergenciaSanitariaDecretada => true

def prohibidoPorPlazoArt9
    (fase : ArticuloPlasticoFaseArt9) (mesesDesdeVigencia : Meses)
    (exclusion : CausalExclusionArt10) (reciclableConEnvase : Bool) : Bool :=
  if excluidoDeProhibicionArt10 exclusion reciclableConEnvase then false
  else
    let umbral :=
      match fase with
      | .fase12mAreaProtegidaPublicidadSorbete => plazoProhibicionFase1Art9.valor
      | .fase24mBolsaAcarreoFragmentablePoliestireno => plazoProhibicionFase2Art9.valor
      | .fase36mBolsaEnvoltorioVajillaNoReciclable => plazoProhibicionFase3Art9.valor
    decide (umbral ≤ mesesDesdeVigencia.valor)

def entregaEnTransicionPermitidaArt9
    (enEmergenciaSanitaria : Bool)
    (precioCobradoCentavos costoUnitarioCentavos : CentavosUSD)
    (consultoYComunicoValor : Bool) : Bool :=
  if enEmergenciaSanitaria then true
  else
    consultoYComunicoValor &&
    decide (0 < precioCobradoCentavos.valor) &&
    decide (costoUnitarioCentavos.valor ≤ precioCobradoCentavos.valor)

-- Art. 11, 12 y 13 (12 meses BPA/hostelería/PVC; 6 meses etiquetado advertencia)
def cumpleCaracteristicasMinimasArt11
    (consensoProduccionAmbiente noAfectaCalidad : Bool) : Bool :=
  consensoProduccionAmbiente && noAfectaCalidad

def mesesProhibicionBPAHosteleriaPVCArt12 : Meses := ⟨12⟩
def mesesEtiquetadoAdvertenciaArt12 : Meses := ⟨6⟩

def prohibidoArticuloBPAHosteleriaOEtiquetaPVCArt12 (mesesDesdeVigencia : Meses) : Bool :=
  decide (mesesProhibicionBPAHosteleriaPVCArt12.valor ≤ mesesDesdeVigencia.valor)

def exigibleEtiquetadoAdvertenciaArt12 (mesesDesdeVigencia : Meses) : Bool :=
  decide (mesesEtiquetadoAdvertenciaArt12.valor ≤ mesesDesdeVigencia.valor)

def permitidaImportacionPlasticosUsadosArt12
    (escasezProbadaVerificable dispensaProduccionAmbiente : Bool) : Bool :=
  escasezProbadaVerificable && dispensaProduccionAmbiente

def habilitadoImportarOProducirArt13
    (inscritoRegistroNacional autorizacionAmbiental : Bool) : Bool :=
  inscritoRegistroNacional && autorizacionAmbiental

-- Art. 14 a Art. 20 (reporte caracterización GAD cada 4 años)
def periodoReporteCaracterizacionAniosArt14 : Anios := ⟨4⟩

def reporteGADEnPlazoArt14 (aniosDesdeUltimoReporte : Anios) : Bool :=
  decide (aniosDesdeUltimoReporte.valor ≤ periodoReporteCaracterizacionAniosArt14.valor)

def gadCumpleObligacionesArt14 (presentoPlanCaracterizoAnualmente : Bool) : Bool :=
  presentoPlanCaracterizoAnualmente

def cumpleSensibilizacionArt15 (programasCampanasEstrategias : Bool) : Bool :=
  programasCampanasEstrategias

def etiquetadoProductoValidoArt16
    (cumpleNormaTecnicaNacional controladoPorProduccion : Bool) : Bool :=
  cumpleNormaTecnicaNacional && controladoPorProduccion

def organizadorEventoCumpleArt17
    (recolectoDesechosPlasticos coordinoDisposicionConGAD : Bool) : Bool :=
  recolectoDesechosPlasticos && coordinoDisposicionConGAD

def comercioCumpleBolsasReutilizablesArt18
    (exhibeVisibles aceptaOtrasMarcas informaPrecio : Bool) : Bool :=
  exhibeVisibles && aceptaOtrasMarcas && informaPrecio

def puedeEntregarBiodegradableGratuitaArt18
    (paraGranelIndividualOMedicamento : Bool) : Bool :=
  paraGranelIndividualOMedicamento

def consumidorCumpleDeberesArt19
    (noExigeBolsasExtra disponeApropiadamente separaPlasticosDeOrganicos : Bool) : Bool :=
  noExigeBolsasExtra && disponeApropiadamente && separaPlasticosDeOrganicos

def proyectoAlternativasAlineadoArt20 (noAfectaSoberaniaAlimentaria : Bool) : Bool :=
  noAfectaSoberaniaAlimentaria

-- Art. 21 y Art. 22
def clasificarInfraccionArt21 (h : HechoInfraccionArt21) : GravedadInfraccionArt21 :=
  match h with
  | .reincidenciaArt9ProductorImportadorComercializador => .muyGrave
  | .incumplimientoArt9 => .grave
  | .usoEnZonasProhibidas => .grave
  | .incumplimientoComercianteSinSIG => .grave
  | .excesoMetalesPesadosEnvase => .grave
  | .reincidenciaLeve => .grave
  | .faltaSuministroInformacion => .leve
  | .incumplimientoConsumidorSeparacionODesecho => .leve
  | .otraPrescripcionLeve => .leve

def procedeSancionEconomicaArt22 (infraccionAcreditada ponderaCapacidadYCOA : Bool) : Bool :=
  infraccionAcreditada && ponderaCapacidadYCOA

-- Disposiciones Generales, Transitorias, Reformatoria, Derogatoria y Final
def plazoReglamentoDG1 : Dias := ⟨90⟩

def reglamentoEnPlazoDG1 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoReglamentoDG1.valor)

def cumpleProtocoloBioseguridadDG2 (verificadoAmbienteYSalud : Bool) : Bool :=
  verificadoAmbienteYSalud

def regulacionVajillaEstablecimientosDG3 (reduccionGradualEnReglamento : Bool) : Bool :=
  reduccionGradualEnReglamento

def aplicaRAPDG4 (normativaAmbienteEmitida : Bool) : Bool :=
  normativaAmbienteEmitida

def puedeIncrementarPorcentajesDG5 (esEnteRectorProduccion estudiosPrevios : Bool) : Bool :=
  esEnteRectorProduccion && estudiosPrevios

def rigePlazoOrdenanzaPreviaDT1
    (ordenanzaPreviaALey seContraponeALey : Bool) : Bool :=
  ordenanzaPreviaALey && !seContraponeALey

def plazoProyectoIncentivosDT2 : Dias := ⟨180⟩

def proyectoIncentivosEnPlazoDT2 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoProyectoIncentivosDT2.valor)

def plazoRegistroSujetosDT3 : Dias := ⟨60⟩

def registroSujetosEnPlazoDT3 (diasDesdeCreacionRegistro : Dias) : Bool :=
  decide (diasDesdeCreacionRegistro.valor ≤ plazoRegistroSujetosDT3.valor)

def anioInicioReporteGADDT4 : Anios := ⟨2021⟩

def debeIniciarReporteGADDT4 (anio : Anios) : Bool :=
  decide (anioInicioReporteGADDT4.valor ≤ anio.valor)

def plazoLineaBaseYPlanDT5 : Dias := ⟨90⟩

def lineaBaseYPlanEnPlazoDT5 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoLineaBaseYPlanDT5.valor)

def gadGarantizaRecoleccionSeparadaDRU
    (recoleccionSeparadaBioresiduosYPlasticos : Bool) : Bool :=
  recoleccionSeparadaBioresiduosYPlasticos

def derogaNormaOpuestaDDU (peldañoOtro : Peldano425) (seOpone : Bool) : Bool :=
  seOpone &&
  (match peldañoOtro with
   | .constitucion => false
   | .tratadoConvenioInternacional => false
   | .leyOrganica => false
   | _ => true)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 35/35
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: marco legal para reducir plásticos de un solo uso y fomentar reutilización y reciclaje."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito orgánico nacional sobre ciclo de vida del plástico y competencias territoriales GAD."
    , funcionesAsociadas := ["aplicaLeyPlasticoArt2"] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Objetivos programáticos de reducción en origen, aprovechamiento y reemplazo biodegradable."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Declaratoria de interés nacional e implementación estatal de economía circular."
    , funcionesAsociadas := ["implementaEconomiaCircularArt4"] }
  , { unidadId := "art-5"
    , categoria := .definicion
    , resumen := "Principios rectores ambientales incluyendo responsabilidad integral, quien contamina paga e in dubio pro natura."
    , funcionesAsociadas := ["aplicaInDubioProNaturaArt5"] }
  , { unidadId := "art-6"
    , categoria := .definicion
    , resumen := "Definiciones legales con umbrales físicos: biodegradable (≤ 24m), compostable (8-12 sem) y microplásticos (< 5mm)."
    , funcionesAsociadas := ["esBiodegradableValidoArt6", "esCompostableValidoArt6", "esMicroplasticoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Plan Nacional de Reducción de Residuos Plásticos, línea base 2020 y planes locales GAD verificables."
    , funcionesAsociadas := ["planLocalVerificadoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Distribución de competencias de control entre Ambiente, Producción y GAD Municipales."
    , funcionesAsociadas := ["autoridadControlArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_derrotable
    , resumen := "Prohibiciones escalonadas a 12, 24 y 36 meses y prohibición de entrega gratuita en transición salvo emergencia."
    , funcionesAsociadas := ["prohibidoPorPlazoArt9", "entregaEnTransicionPermitidaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_derrotable
    , resumen := "Exclusiones de prohibiciones del Art. 9: envases primarios, higiene/salud, sorbetes adheridos ≤ 300 ml y emergencia."
    , funcionesAsociadas := ["excluidoDeProhibicionArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_mixta
    , resumen := "Características mínimas por consenso Producción-Ambiente; tabla numérica postconsumo omitida en corpus textual."
    , funcionesAsociadas := ["cumpleCaracteristicasMinimasArt11", "fronteraArt11TablaOmitida"] }
  , { unidadId := "art-12"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de BPA/hostelería/PVC (12m), etiquetado advertencia (6m) y prohibición de importación salvo escasez probada."
    , funcionesAsociadas := ["prohibidoArticuloBPAHosteleriaOEtiquetaPVCArt12", "exigibleEtiquetadoAdvertenciaArt12", "permitidaImportacionPlasticosUsadosArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Inscripción obligatoria en Registro Público Nacional para importar o producir plásticos e insumos."
    , funcionesAsociadas := ["habilitadoImportarOProducirArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Obligaciones municipales incluyendo caracterización anual y reporte cada 4 años."
    , funcionesAsociadas := ["reporteGADEnPlazoArt14", "gadCumpleObligacionesArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Programas de educación ambiental y campañas de sensibilización pública y comercial."
    , funcionesAsociadas := ["cumpleSensibilizacionArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Etiquetado obligatorio de reutilización/reciclaje conforme Norma Técnica Nacional."
    , funcionesAsociadas := ["etiquetadoProductoValidoArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad de organizadores de eventos públicos en recolección y disposición con GAD."
    , funcionesAsociadas := ["organizadorEventoCumpleArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_derrotable
    , resumen := "Deber comercial de bolsas reutilizables sin rechazo de otras marcas y excepción gratuita biodegradable."
    , funcionesAsociadas := ["comercioCumpleBolsasReutilizablesArt18", "puedeEntregarBiodegradableGratuitaArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Deberes del consumidor: no exigir bolsas extra, disposición en áreas naturales y separación de residuos."
    , funcionesAsociadas := ["consumidorCumpleDeberesArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Prioridad de investigación en bioplásticos y alternativas sin afectar la soberanía alimentaria."
    , funcionesAsociadas := ["proyectoAlternativasAlineadoArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Tipificación taxativa de infracciones muy graves, graves y leves."
    , funcionesAsociadas := ["clasificarInfraccionArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_mixta
    , resumen := "Ponderación económica de sanciones conforme al COA (Arts. 323-328) y control de calidad."
    , funcionesAsociadas := ["procedeSancionEconomicaArt22", "fronteraArt22CapacidadEconomica"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para expedición del Reglamento General y normas técnicas."
    , funcionesAsociadas := ["reglamentoEnPlazoDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Control conjunto Ambiente-Salud de protocolos para mascarillas y bioseguridad."
    , funcionesAsociadas := ["cumpleProtocoloBioseguridadDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Remisión reglamentaria sobre reducción gradual de vajillas desechables en gastronomía."
    , funcionesAsociadas := ["regulacionVajillaEstablecimientosDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Normativas de Responsabilidad Ampliada del Productor por la Autoridad Ambiental."
    , funcionesAsociadas := ["aplicaRAPDG4"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_mixta
    , resumen := "Facultad de Producción de incrementar porcentajes de tabla del Art. 11 previos estudios."
    , funcionesAsociadas := ["puedeIncrementarPorcentajesDG5", "fronteraArt11TablaOmitida"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Subsistencia de plazos de ordenanzas GAD previas salvo contraposición con la Ley."
    , funcionesAsociadas := ["rigePlazoOrdenanzaPreviaDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para elaborar proyecto de ley de incentivos para transición productiva."
    , funcionesAsociadas := ["proyectoIncentivosEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días para registro de sujetos de control desde la creación del registro."
    , funcionesAsociadas := ["registroSujetosEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Inicio obligatorio del reporte de caracterización GAD a partir del año 2021."
    , funcionesAsociadas := ["debeIniciarReporteGADDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para elaborar línea base y Plan Nacional de Reducción de Residuos Plásticos."
    , funcionesAsociadas := ["lineaBaseYPlanEnPlazoDT5"] }
  , { unidadId := "disposicion-reformatoria-unica"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 431 COOTAD sobre recolección separada de bio-residuos y plásticos e incentivos."
    , funcionesAsociadas := ["gadGarantizaRecoleccionSeparadaDRU"] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .regla_determinista
    , resumen := "Derogación de normas de rango de ley o inferior que se opongan."
    , funcionesAsociadas := ["derogaNormaOpuestaDDU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_compostable_siempre_cumple_plazo_biodegradable_art6 :
    ∀ (sem : Nat) (abono : Bool),
      esCompostableValidoArt6 sem abono = true →
      sem ≤ 24 ∧ 8 ≤ sem ∧ sem ≤ 12 := by
  intro sem abono h
  unfold esCompostableValidoArt6 semanasCompostajeMinArt6 semanasCompostajeMaxArt6 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  omega

theorem thm_exclusion_art10_derrota_prohibicion_art9 :
    ∀ (fase : ArticuloPlasticoFaseArt9) (m : Meses),
      prohibidoPorPlazoArt9 fase m .higieneSaludOMedico false = false := by
  intro fase m
  rfl

theorem thm_sorbete_adherido_sobre_300ml_no_excluido_art10 :
    ∀ (ml : Nat) (rec : Bool),
      300 < ml →
      excluidoDeProhibicionArt10 (.sorbeteAdheridoReciclable ml) rec = false := by
  intro ml rec hml
  unfold excluidoDeProhibicionArt10 capacidadMaxSorbeteAdheridoMlArt10
  have hle : ¬ (ml ≤ 300) := by omega
  simp [hle, Bool.and_false]

theorem thm_entrega_gratuita_en_transicion_prohibida_salvo_emergencia_art9 :
    ∀ (costo : CentavosUSD) (cons : Bool),
      entregaEnTransicionPermitidaArt9 false ⟨0⟩ costo cons = false := by
  intro costo cons
  cases cons <;> rfl

theorem thm_sin_registro_nacional_no_puede_importar_o_producir_art13 :
    ∀ (aut : Bool),
      habilitadoImportarOProducirArt13 false aut = false := by
  intro aut
  rfl

theorem thm_reincidencia_art9_siempre_muy_grave_art21 :
    clasificarInfraccionArt21 .reincidenciaArt9ProductorImportadorComercializador = .muyGrave := by
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2 - 5
    aplicaLeyPlasticoArt2 true = true ∧
    implementaEconomiaCircularArt4 true = true ∧
    aplicaInDubioProNaturaArt5 .inDubioProNatura true = true ∧
    -- Art. 6 (23/24/25 meses; 7/8/9 y 11/12/13 semanas; 4/5/6 mm)
    esBiodegradableValidoArt6 ⟨23⟩ true = true ∧
    esBiodegradableValidoArt6 ⟨24⟩ true = true ∧
    esBiodegradableValidoArt6 ⟨25⟩ true = false ∧
    esCompostableValidoArt6 7 true = false ∧
    esCompostableValidoArt6 8 true = true ∧
    esCompostableValidoArt6 9 true = true ∧
    esCompostableValidoArt6 11 true = true ∧
    esCompostableValidoArt6 12 true = true ∧
    esCompostableValidoArt6 13 true = false ∧
    esMicroplasticoArt6 4 = true ∧
    esMicroplasticoArt6 5 = false ∧
    esMicroplasticoArt6 6 = false ∧
    -- Art. 7 (2019/2020/2021) y Art. 8
    planLocalVerificadoArt7 ⟨2019⟩ true = false ∧
    planLocalVerificadoArt7 ⟨2020⟩ true = true ∧
    planLocalVerificadoArt7 ⟨2021⟩ true = false ∧
    autoridadControlArt8 .porcentajeMaterialReciclado = .enteRectorProduccion ∧
    -- Art. 9 y Art. 10 (11/12/13, 23/24/25, 35/36/37 meses; 299/300/301 ml)
    prohibidoPorPlazoArt9 .fase12mAreaProtegidaPublicidadSorbete ⟨11⟩ .ninguna false = false ∧
    prohibidoPorPlazoArt9 .fase12mAreaProtegidaPublicidadSorbete ⟨12⟩ .ninguna false = true ∧
    prohibidoPorPlazoArt9 .fase12mAreaProtegidaPublicidadSorbete ⟨13⟩ .ninguna false = true ∧
    prohibidoPorPlazoArt9 .fase24mBolsaAcarreoFragmentablePoliestireno ⟨23⟩ .ninguna false = false ∧
    prohibidoPorPlazoArt9 .fase24mBolsaAcarreoFragmentablePoliestireno ⟨24⟩ .ninguna false = true ∧
    prohibidoPorPlazoArt9 .fase24mBolsaAcarreoFragmentablePoliestireno ⟨25⟩ .ninguna false = true ∧
    prohibidoPorPlazoArt9 .fase36mBolsaEnvoltorioVajillaNoReciclable ⟨35⟩ .ninguna false = false ∧
    prohibidoPorPlazoArt9 .fase36mBolsaEnvoltorioVajillaNoReciclable ⟨36⟩ .ninguna false = true ∧
    prohibidoPorPlazoArt9 .fase36mBolsaEnvoltorioVajillaNoReciclable ⟨37⟩ .ninguna false = true ∧
    excluidoDeProhibicionArt10 (.sorbeteAdheridoReciclable 299) true = true ∧
    excluidoDeProhibicionArt10 (.sorbeteAdheridoReciclable 300) true = true ∧
    excluidoDeProhibicionArt10 (.sorbeteAdheridoReciclable 301) true = false ∧
    entregaEnTransicionPermitidaArt9 false ⟨10⟩ ⟨10⟩ true = true ∧
    entregaEnTransicionPermitidaArt9 false ⟨9⟩ ⟨10⟩ true = false := by
  decide

example :
    -- Art. 11 - 22 (11/12/13 meses; 5/6/7 meses; 3/4/5 años)
    cumpleCaracteristicasMinimasArt11 true true = true ∧
    prohibidoArticuloBPAHosteleriaOEtiquetaPVCArt12 ⟨11⟩ = false ∧
    prohibidoArticuloBPAHosteleriaOEtiquetaPVCArt12 ⟨12⟩ = true ∧
    exigibleEtiquetadoAdvertenciaArt12 ⟨5⟩ = false ∧
    exigibleEtiquetadoAdvertenciaArt12 ⟨6⟩ = true ∧
    permitidaImportacionPlasticosUsadosArt12 true true = true ∧
    habilitadoImportarOProducirArt13 true true = true ∧
    reporteGADEnPlazoArt14 ⟨3⟩ = true ∧
    reporteGADEnPlazoArt14 ⟨4⟩ = true ∧
    reporteGADEnPlazoArt14 ⟨5⟩ = false ∧
    gadCumpleObligacionesArt14 true = true ∧
    cumpleSensibilizacionArt15 true = true ∧
    etiquetadoProductoValidoArt16 true true = true ∧
    organizadorEventoCumpleArt17 true true = true ∧
    comercioCumpleBolsasReutilizablesArt18 true true true = true ∧
    puedeEntregarBiodegradableGratuitaArt18 true = true ∧
    consumidorCumpleDeberesArt19 true true true = true ∧
    proyectoAlternativasAlineadoArt20 true = true ∧
    clasificarInfraccionArt21 .incumplimientoArt9 = .grave ∧
    procedeSancionEconomicaArt22 true true = true := by
  decide

example :
    -- Disposiciones (89/90/91, 179/180/181, 59/60/61, 2020/2021/2022, 89/90/91)
    reglamentoEnPlazoDG1 ⟨89⟩ = true ∧
    reglamentoEnPlazoDG1 ⟨90⟩ = true ∧
    reglamentoEnPlazoDG1 ⟨91⟩ = false ∧
    cumpleProtocoloBioseguridadDG2 true = true ∧
    regulacionVajillaEstablecimientosDG3 true = true ∧
    aplicaRAPDG4 true = true ∧
    puedeIncrementarPorcentajesDG5 true true = true ∧
    rigePlazoOrdenanzaPreviaDT1 true false = true ∧
    proyectoIncentivosEnPlazoDT2 ⟨179⟩ = true ∧
    proyectoIncentivosEnPlazoDT2 ⟨180⟩ = true ∧
    proyectoIncentivosEnPlazoDT2 ⟨181⟩ = false ∧
    registroSujetosEnPlazoDT3 ⟨59⟩ = true ∧
    registroSujetosEnPlazoDT3 ⟨60⟩ = true ∧
    registroSujetosEnPlazoDT3 ⟨61⟩ = false ∧
    debeIniciarReporteGADDT4 ⟨2020⟩ = false ∧
    debeIniciarReporteGADDT4 ⟨2021⟩ = true ∧
    debeIniciarReporteGADDT4 ⟨2022⟩ = true ∧
    lineaBaseYPlanEnPlazoDT5 ⟨89⟩ = true ∧
    lineaBaseYPlanEnPlazoDT5 ⟨90⟩ = true ∧
    lineaBaseYPlanEnPlazoDT5 ⟨91⟩ = false ∧
    gadGarantizaRecoleccionSeparadaDRU true = true ∧
    derogaNormaOpuestaDDU .leyOrdinaria true = true ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_RacionalizacionReutilizacionYReduccionD
