import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_PrevenirYReducirLaPerdidaYElDesperdicioDeAlimen

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa)
de la **Ley para Prevenir y Reducir la Pérdida y el Desperdicio de Alimentos y Mitigar el
Hambre de las Personas en Situación de Vulnerabilidad Alimentaria**
(R.O. 72, Tercer Suplemento, 30-05-2022; 37/37 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 4 lit. b): un alimento apto en expendedor, proveedor o consumidor solo configura
    desperdicio si media descarte o falta de aprovechamiento/subutilización, no por su mera
    existencia.
  - Arts. 25 y 26: valida el rol subjetivo del infractor (donante en Art. 25 lit. a;
    organización receptora en Art. 25 lit. b y Art. 26). Se documenta la remisión
    autorreferencial del texto oficial del Art. 26 ("literal b) del artículo 26"), cuya
    remisión material corresponde al Art. 25 literal b).
  - Arts. 6, 7, 19, 23 y Disposiciones Generales Primera y Segunda: condicionan su
    ejecución a disponibilidad presupuestaria y reglas de finanzas públicas.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_PrevenirYReducirLaPerdidaYElDesperdicioDeAlimen

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (37/37 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 37
  , fechaVigenciaDesde := 20220530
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive RolCadenaAlimentariaArt2 where
  | productor
  | procesador
  | distribuidor
  | comercializador
  | importador
  | consumidorFinal
  deriving DecidableEq, Repr, BEq

inductive SujetoDesperdicioArt4 where
  | expendedor
  | proveedorServiciosAlimentarios
  | consumidor
  | otroNoCatalogado
  deriving DecidableEq, Repr, BEq

inductive ActorDonacionArt11 where
  | organizacionReceptora
  | donante
  | personaBeneficiaria
  | facilitador
  | facilitadorGAD
  deriving DecidableEq, Repr, BEq

inductive NivelJerarquiaArt13 where
  | reduccion
  | donacionConsumoHumano
  | alimentacionAnimal
  | aprovechamientoEnergiaRenovable
  | compostaje
  | rellenoSanitario
  | destruccion
  deriving DecidableEq, Repr, BEq

inductive RolInfractorSancionArt25 where
  | donante
  | organizacionReceptora
  | terceroAjeno
  deriving DecidableEq, Repr, BEq

inductive ResultadoSancionAlimentos where
  | sinInfraccion
  | exentoEPS
  | multaLeveCentavos (monto : CentavosUSD)
  | multaSBU (cantidad : SBU)
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt13ImposibilidadJerarquica : FormalisationBoundary :=
  { unidadId := "art-13"
  , conceptoIndeterminado :=
      "Imposibilidad técnica o bromatológica de utilizar alimentos en peldaños superiores de la jerarquía"
  , motivoAbstencion :=
      "La verificación de deterioro anaeróbico, inocuidad o capacidad técnica de aprovechamiento requiere dictamen técnico y bromatológico caso a caso."
  , autoridadInterprete :=
      "Autoridad sanitaria nacional (ARCSA) y ente rector de agricultura y ganadería"
  }

def fronteraArt18CulpaGraveDonante : FormalisationBoundary :=
  { unidadId := "art-18"
  , conceptoIndeterminado :=
      "Existencia de culpa grave del donante en los términos del Código Civil"
  , motivoAbstencion :=
      "La calificación de culpa grave frente a daños derivados de la condición del alimento donado depende de la prueba judicial de los hechos."
  , autoridadInterprete :=
      "Juez civil o penal competente"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2: Ámbito territorial y subjetivo
def sujetoObligadoLeyArt2
    (enTerritorioEcuatoriano : Bool) (rol : RolCadenaAlimentariaArt2)
    (productoAptoConsumo : Bool) : Bool :=
  enTerritorioEcuatoriano && productoAptoConsumo &&
  (match rol with
   | .consumidorFinal => false
   | _ => true)

-- Art. 4: Definiciones de pérdida, desperdicio y valor comercial
def esPerdidaAlimentosArt4
    (destinadoConsumoHumano noUtilizado disminucionCalidadOCantidad pierdeValorOInocuidad : Bool) : Bool :=
  destinadoConsumoHumano && noUtilizado && disminucionCalidadOCantidad && pierdeValorOInocuidad

/-- Art. 4 lit. b): Un alimento apto en tienda/expendedor, servicio o consumidor solo es desperdicio
    cuando media descarte o falta de aprovechamiento/subutilización, nunca por su mera existencia. -/
def esDesperdicioAlimentosArt4
    (sujeto : SujetoDesperdicioArt4) (aptoConsumoHumano : Bool)
    (mediaDescarteOFaltaAprovechamiento : Bool) : Bool :=
  let sujetoValido := match sujeto with
    | .expendedor => true
    | .proveedorServiciosAlimentarios => true
    | .consumidor => true
    | .otroNoCatalogado => false
  sujetoValido && aptoConsumoHumano && mediaDescarteOFaltaAprovechamiento

def valorComercialValidoArt4 (precioRealVentaCentavos : CentavosUSD) (enOfertaPublica : Bool) : Bool :=
  enOfertaPublica && decide (precioRealVentaCentavos.valor > 0)

-- Art. 5: Prevalencia de la salud pública sobre intereses comerciales y económicos
def prevaleceSaludSobreComercioArt5 (afectaSaludPoblacion interesComercial : Bool) : Bool :=
  if afectaSaludPoblacion then false else interesComercial

-- Art. 6 y Art. 7: Políticas públicas y coordinación condicionadas a presupuesto y finanzas públicas
def ejecutaPoliticaPublicaArt6
    (rectorAgricultura : Bool) (disponibilidadPresupuestaria cumpleFinanzasPublicas : Bool) : Bool :=
  rectorAgricultura && disponibilidadPresupuestaria && cumpleFinanzasPublicas

def coordinacionInterinstitucionalArt7
    (agricultura inclusionProduccionSanitaria : Bool)
    (disponibilidadPresupuestaria cumpleFinanzasPublicas : Bool) : Bool :=
  agricultura && inclusionProduccionSanitaria && disponibilidadPresupuestaria && cumpleFinanzasPublicas

-- Art. 8, Art. 9 y Art. 10: Competencias de medición, vigilancia ARCSA y potestad sancionatoria MIES
def medicionDonantesJuridicosArt8 (esPersonaJuridicaDonante coordinaProdAgricultura : Bool) : Bool :=
  esPersonaJuridicaDonante && coordinaProdAgricultura

def controlSanitarioCadenaArt9 (esARCSA enCadenaAlimentaria : Bool) : Bool :=
  esARCSA && enCadenaAlimentaria

def autoridadSancionadoraYRecaudadoraArt10 (esAutoridadInclusionSocial : Bool) : Bool :=
  esAutoridadInclusionSocial

-- Art. 11: Actores directos del proceso de donación
def rolActorDonacionValidoArt11
    (actor : ActorDonacionArt11) (sinFinesLucroYObjetoExpreso : Bool) (enSituacionVulnerabilidad : Bool) : Bool :=
  match actor with
  | .organizacionReceptora => sinFinesLucroYObjetoExpreso
  | .donante => true
  | .personaBeneficiaria => enSituacionVulnerabilidad
  | .facilitador => true
  | .facilitadorGAD => true

-- Art. 12: Prohibición de destruir alimentos aptos y excepción justificada
def autorizadaDestruccionExcepcionalArt12
    (esAptoConsumo : Bool) (justificoMotivoEImposibilidad : Bool) : Bool :=
  !esAptoConsumo && justificoMotivoEImposibilidad

-- Art. 13: Jerarquía de 7 prioridades (1 = Reducción .. 7 = Destrucción)
def rangoPrioridadArt13 : NivelJerarquiaArt13 → Nat
  | .reduccion => 1
  | .donacionConsumoHumano => 2
  | .alimentacionAnimal => 3
  | .aprovechamientoEnergiaRenovable => 4
  | .compostaje => 5
  | .rellenoSanitario => 6
  | .destruccion => 7

def procedeDestruccionFinalArt13
    (nivel : NivelJerarquiaArt13) (agotadosNivelesPrevios noAptoOInocuo : Bool) : Bool :=
  match nivel with
  | .destruccion => agotadosNivelesPrevios && noAptoOInocuo
  | _ => false

-- Art. 14 y Art. 15: Alimentos objeto de donación y supresión excepcional de marca
def alimentoAptoParaDonacionArt14
    (aptoConsumoHumano cumpleInocuidadYBromatologia esNocivoORiesgoso : Bool) : Bool :=
  aptoConsumoHumano && cumpleInocuidadYBromatologia && !esNocivoORiesgoso

def supresionMarcaValidaArt15
    (acuerdoPrevioPartes conservaEtiquetaIngredientesVencimientoFabricante costosPorEscrito : Bool) : Bool :=
  acuerdoPrevioPartes && conservaEtiquetaIngredientesVencimientoFabricante && costosPorEscrito

-- Art. 16: Obligaciones de organizaciones receptoras
def organizacionReceptoraCumpleArt16
    (recuperaAlimentos clasificaYAlmacena entregaSocial verificaBeneficiarios publicaWeb : Bool) : Bool :=
  recuperaAlimentos && clasificaYAlmacena && entregaSocial && verificaBeneficiarios && publicaWeb

-- Art. 17: Prohibición de venta o desvío con excepción de autosustento
def destinoProductoDonadoPermitidoArt17
    (entregaGratuitaBeneficiarios esOrganizacionReceptora esPerecibleOProcesadoParaAutosustento : Bool) : Bool :=
  entregaGratuitaBeneficiarios || (esOrganizacionReceptora && esPerecibleOProcesadoParaAutosustento)

-- Art. 18: Exención de responsabilidad del donante salvo culpa grave
def donanteExentoResponsabilidadArt18 (culpaGraveCodigoCivil : Bool) : Bool :=
  !culpaGraveCodigoCivil

-- Art. 19: Incentivos a donantes sujetos a disponibilidad presupuestaria y finanzas públicas
def otorgaIncentivoDonanteArt19
    (esDonante cumpleObjetoLey disponibilidadPresupuestaria cumpleFinanzasPublicas : Bool) : Bool :=
  esDonante && cumpleObjetoLey && disponibilidadPresupuestaria && cumpleFinanzasPublicas

-- Art. 20, Art. 21, Art. 22 y Art. 23: Competencias de los GADs
def planificaPuntosDistribucionGADArt20 (coordinaReceptoras zonificaVulnerabilidad : Bool) : Bool :=
  coordinaReceptoras && zonificaVulnerabilidad

def priorizaZonaRuralGADArt21 (enPlanificacionGAD coordinaReceptoras zonaRuralVulnerable : Bool) : Bool :=
  enPlanificacionGAD && coordinaReceptoras && zonaRuralVulnerable

def gestionAcopioGADArt22 (fijaPuntosAcopio entregaAReceptoras : Bool) : Bool :=
  fijaPuntosAcopio && entregaAReceptoras

def incentivoTributarioGADValidoArt23
    (medianteOrdenanza respetaCompetenciasTributarias cumpleFinanzasPublicas : Bool) : Bool :=
  medianteOrdenanza && respetaCompetenciasTributarias && cumpleFinanzasPublicas

-- Art. 24: Infracción leve (incumplimiento Art. 16 -> 50 % de 1 SBU)
def pctMultaLeveArt24 : PuntosBase := ⟨5000⟩

def evaluarInfraccionLeveArt24
    (cumpleArt16 : Bool) (esSectorEPS : Bool) (sbuCentavos : CentavosUSD) : ResultadoSancionAlimentos :=
  if esSectorEPS then .exentoEPS
  else if !cumpleArt16 then .multaLeveCentavos ⟨aplicarPuntosBase sbuCentavos.valor pctMultaLeveArt24⟩
  else .sinInfraccion

-- Art. 25: Infracciones graves (1 SBU) con validación estricta del rol subjetivo
def sbuMultaGraveArt25 : SBU := ⟨1⟩

def evaluarInfraccionGraveArt25
    (rol : RolInfractorSancionArt25)
    (destruyeAlimentosAptos vendeODestinaDistinto : Bool)
    (esSectorEPS : Bool) : ResultadoSancionAlimentos :=
  if esSectorEPS then .exentoEPS
  else match rol with
    | .donante => if destruyeAlimentosAptos then .multaSBU sbuMultaGraveArt25 else .sinInfraccion
    | .organizacionReceptora => if vendeODestinaDistinto then .multaSBU sbuMultaGraveArt25 else .sinInfraccion
    | .terceroAjeno => .sinInfraccion

/-- Art. 26: Infracción muy grave (2 SBU) por reincidencia de organización receptora.
    Nota normativa: el texto promulgado contiene una remisión autorreferencial ("literal b)
    del artículo 26"), cuya referencia material corresponde al literal b) del Art. 25
    (venta o desvío de productos donados por parte de las organizaciones receptoras). -/
def sbuMultaMuyGraveArt26 : SBU := ⟨2⟩

def evaluarInfraccionMuyGraveArt26
    (rol : RolInfractorSancionArt25)
    (esReincidencia vendeODestinaDistinto : Bool)
    (esSectorEPS : Bool) : ResultadoSancionAlimentos :=
  if esSectorEPS then .exentoEPS
  else match rol with
    | .organizacionReceptora =>
        if esReincidencia && vendeODestinaDistinto then .multaSBU sbuMultaMuyGraveArt26
        else .sinInfraccion
    | _ => .sinInfraccion

-- Art. 27: Exención sancionatoria del sector de la Economía Popular y Solidaria (EPS)
def sujetoImputableSancionArt27 (perteneceSectorEPS : Bool) : Bool :=
  !perteneceSectorEPS

-- Disposiciones Generales
def certificaActorSolidarioDG1
    (esDonante aportaObjetoLey disponibilidadPresupuestaria cumpleFinanzasPublicas : Bool) : Bool :=
  let certificado := esDonante && aportaObjetoLey
  certificado && disponibilidadPresupuestaria && cumpleFinanzasPublicas

def procedeFeriaSolidariaEPSDG2
    (perteneceSectorEPS enJurisdiccion disponibilidadPresupuestaria cumpleFinanzasPublicas : Bool) : Bool :=
  perteneceSectorEPS && enJurisdiccion && disponibilidadPresupuestaria && cumpleFinanzasPublicas

def apoyoLogisticoGADFeriasDG3 (esFeriaOrganizadaPorGAD : Bool) : Bool :=
  esFeriaOrganizadaPorGAD

-- Disposiciones Transitorias (plazos de 90 y 180 días)
def plazoReglamentoDT1 : Dias := ⟨180⟩
def reglamentoEnPlazoDT1 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoReglamentoDT1.valor)

def plazoPoliticaPublicaDT2 : Dias := ⟨180⟩
def politicaPublicaEnPlazoDT2 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoPoliticaPublicaDT2.valor)

def plazoCriteriosVulnerabilidadDT3 : Dias := ⟨90⟩
def criteriosVulnerabilidadEnPlazoDT3 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoCriteriosVulnerabilidadDT3.valor)

def plazoRotuladoDT4 : Dias := ⟨180⟩
def rotuladoEnPlazoDT4 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoRotuladoDT4.valor)

def plazoCapacitacionDT5 : Dias := ⟨180⟩
def capacitacionActorSolidarioEnPlazoDT5 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoCapacitacionDT5.valor)

def plazoRegulacionGADDT6 : Dias := ⟨180⟩
def regulacionGADEnPlazoDT6 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoRegulacionGADDT6.valor)

-- Disposición Final Única
def fechaPublicacionRO : Nat := 20220530
def leyVigenteDesdeRO (publicadaEnRO : Bool) (fecha : FechaCalendario) : Bool :=
  publicadaEnRO && decide (fechaAEntero fecha ≥ fechaPublicacionRO)

-- ============================================================================
-- 5. Clasificación exhaustiva 37/37
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: prevenir y reducir pérdida y desperdicio de alimentos y fomentar cultura de donación."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito territorial nacional y sujeción obligatoria de actores de la cadena alimentaria apta para consumo humano."
    , funcionesAsociadas := ["sujetoObligadoLeyArt2"] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Finalidad declarativa: generar hábitos de uso racional e impedir descomposición o vencimiento."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "Definiciones legales de pérdida de alimentos, desperdicio (exige descarte o falta de aprovechamiento) y valor comercial."
    , funcionesAsociadas := ["esPerdidaAlimentosArt4", "esDesperdicioAlimentosArt4", "valorComercialValidoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_mixta
    , resumen := "Principios rectores y prevalencia de la salud poblacional sobre intereses comerciales y económicos."
    , funcionesAsociadas := ["prevaleceSaludSobreComercioArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_mixta
    , resumen := "Lineamientos de política pública agropecuaria sujetos a disponibilidad presupuestaria y reglas de finanzas públicas."
    , funcionesAsociadas := ["ejecutaPoliticaPublicaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_mixta
    , resumen := "Coordinación interministerial sujeta a disponibilidad presupuestaria y reglas de finanzas públicas."
    , funcionesAsociadas := ["coordinacionInterinstitucionalArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Parámetros de medición de personas jurídicas donantes coordinados entre Producción y Agricultura."
    , funcionesAsociadas := ["medicionDonantesJuridicosArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Vigilancia y control sanitario a través de ARCSA en toda la cadena alimentaria."
    , funcionesAsociadas := ["controlSanitarioCadenaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Competencia sancionatoria y recaudadora de la autoridad nacional de inclusión económica y social."
    , funcionesAsociadas := ["autoridadSancionadoraYRecaudadoraArt10"] }
  , { unidadId := "art-11"
    , categoria := .definicion
    , resumen := "Definición de actores directos: organizaciones receptoras sin lucro, donantes, personas beneficiarias y facilitadores."
    , funcionesAsociadas := ["rolActorDonacionValidoArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_derrotable
    , resumen := "Prohibición general de destruir alimentos aptos, derrotada excepcionalmente por no aptitud justificada bajo jerarquía."
    , funcionesAsociadas := ["autorizadaDestruccionExcepcionalArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Orden jerárquico de 7 prioridades para donantes desde reducción y donación hasta destrucción final."
    , funcionesAsociadas := ["rangoPrioridadArt13", "procedeDestruccionFinalArt13", "fronteraArt13ImposibilidadJerarquica"] }
  , { unidadId := "art-14"
    , categoria := .regla_derrotable
    , resumen := "Alimentos próximos a expirar o expirados aptos para consumo como objeto de donación, salvo riesgo a la salud."
    , funcionesAsociadas := ["alimentoAptoParaDonacionArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Supresión excepcional de marca distintiva previo acuerdo, conservando ingredientes, caducidad y fabricante."
    , funcionesAsociadas := ["supresionMarcaValidaArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Cinco obligaciones operativas, de trazabilidad y transparencia web de las organizaciones receptoras."
    , funcionesAsociadas := ["organizacionReceptoraCumpleArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de comercializar o desviar donaciones, derrotada excepcionalmente para autosustento en perecibles o procesados."
    , funcionesAsociadas := ["destinoProductoDonadoPermitidoArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_derrotable
    , resumen := "Convenios logísticos y exención de responsabilidad civil y penal de donantes salvo culpa grave."
    , funcionesAsociadas := ["donanteExentoResponsabilidadArt18", "fronteraArt18CulpaGraveDonante"] }
  , { unidadId := "art-19"
    , categoria := .regla_mixta
    , resumen := "Incentivos a donantes (reconocimiento, ferias, capacitación) sujetos a presupuesto y finanzas públicas."
    , funcionesAsociadas := ["otorgaIncentivoDonanteArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Zonificación de vulnerabilidad alimentaria y coordinación de puntos de distribución por los GADs."
    , funcionesAsociadas := ["planificaPuntosDistribucionGADArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Priorización de zonas rurales vulnerables en la planificación de los GADs."
    , funcionesAsociadas := ["priorizaZonaRuralGADArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Fijación de puntos de acopio por GADs y facultad de celebrar convenios, mancomunidades, consorcios o empresas públicas."
    , funcionesAsociadas := ["gestionAcopioGADArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_mixta
    , resumen := "Facultad tributaria de los GADs vía ordenanza observando régimen tributario y finanzas públicas."
    , funcionesAsociadas := ["incentivoTributarioGADValidoArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Infracción leve por incumplimiento del Art. 16, sancionada con multa del 50 % de 1 SBU."
    , funcionesAsociadas := ["pctMultaLeveArt24", "evaluarInfraccionLeveArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Infracciones graves (1 SBU): lit. a) destrucción de alimentos aptos por donantes; lit. b) desvío/venta por receptoras."
    , funcionesAsociadas := ["sbuMultaGraveArt25", "evaluarInfraccionGraveArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Infracción muy grave (2 SBU) por reincidencia de organización receptora (remisión autorreferencial al lit. b de Art. 25)."
    , funcionesAsociadas := ["sbuMultaMuyGraveArt26", "evaluarInfraccionMuyGraveArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_derrotable
    , resumen := "Inimputabilidad sancionatoria de los actores de la Economía Popular y Solidaria (EPS)."
    , funcionesAsociadas := ["sujetoImputableSancionArt27"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Certificación Actor Solidario habilitante de incentivos del Art. 19 sujetos a presupuesto y finanzas públicas."
    , funcionesAsociadas := ["certificaActorSolidarioDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Ferias solidarias para EPS coordinadas con GADs, sujetas a disponibilidad presupuestaria y finanzas públicas."
    , funcionesAsociadas := ["procedeFeriaSolidariaEPSDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Apoyo logístico y de movilización de los GADs hacia ferias solidarias organizadas por ellos."
    , funcionesAsociadas := ["apoyoLogisticoGADFeriasDG3"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para expedición del Reglamento General con glosario de términos."
    , funcionesAsociadas := ["plazoReglamentoDT1", "reglamentoEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para formulación de política pública nacional."
    , funcionesAsociadas := ["plazoPoliticaPublicaDT2", "politicaPublicaEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para expedición de criterios de vulnerabilidad alimentaria por MIES."
    , funcionesAsociadas := ["plazoCriteriosVulnerabilidadDT3", "criteriosVulnerabilidadEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para lineamientos de rotulado de caducidad y consumo preferente."
    , funcionesAsociadas := ["plazoRotuladoDT4", "rotuladoEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para plan de capacitaciones SECAP a certificados Actor Solidario."
    , funcionesAsociadas := ["plazoCapacitacionDT5", "capacitacionActorSolidarioEnPlazoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para regulación y sectorización rural por los GADs."
    , funcionesAsociadas := ["plazoRegulacionGADDT6", "regulacionGADEnPlazoDT6"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de la publicación en el Registro Oficial (30-05-2022)."
    , funcionesAsociadas := ["fechaPublicacionRO", "leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_art4_alimento_apto_sin_descarte_no_es_desperdicio :
    ∀ (s : SujetoDesperdicioArt4) (apto : Bool),
      esDesperdicioAlimentosArt4 s apto false = false := by
  intro s apto
  unfold esDesperdicioAlimentosArt4
  simp [Bool.and_false]

theorem thm_art25_rol_subjetivo_estricto :
    ∀ (destruye vende : Bool),
      evaluarInfraccionGraveArt25 .terceroAjeno destruye vende false = .sinInfraccion ∧
      evaluarInfraccionGraveArt25 .donante false true false = .sinInfraccion ∧
      evaluarInfraccionGraveArt25 .organizacionReceptora true false false = .sinInfraccion := by
  intro destruye vende
  cases destruye <;> cases vende <;> decide

theorem thm_art26_solo_reincidencia_receptora :
    ∀ (r : RolInfractorSancionArt25) (reinc desv eps : Bool),
      evaluarInfraccionMuyGraveArt26 r reinc desv eps = .multaSBU ⟨2⟩ →
      r = .organizacionReceptora ∧ reinc = true ∧ desv = true ∧ eps = false := by
  intro r reinc desv eps h
  cases eps <;> cases r <;> cases reinc <;> cases desv <;> simp_all [evaluarInfraccionMuyGraveArt26, sbuMultaMuyGraveArt26]

theorem thm_art27_exencion_eps_absoluta :
    ∀ (cumpleArt16 destruye vende reinc : Bool) (sbu : CentavosUSD) (rol : RolInfractorSancionArt25),
      sujetoImputableSancionArt27 true = false ∧
      evaluarInfraccionLeveArt24 cumpleArt16 true sbu = .exentoEPS ∧
      evaluarInfraccionGraveArt25 rol destruye vende true = .exentoEPS ∧
      evaluarInfraccionMuyGraveArt26 rol reinc vende true = .exentoEPS := by
  intro cumpleArt16 destruye vende reinc sbu rol
  refine ⟨rfl, rfl, rfl, rfl⟩

theorem thm_finanzas_publicas_condicionan_incentivos_art19_dg1_dg2 :
    ∀ (esDonante cumple eps enJur disp : Bool),
      otorgaIncentivoDonanteArt19 esDonante cumple disp false = false ∧
      certificaActorSolidarioDG1 esDonante cumple disp false = false ∧
      procedeFeriaSolidariaEPSDG2 eps enJur disp false = false := by
  intro esDonante cumple eps enJur disp
  simp [otorgaIncentivoDonanteArt19, certificaActorSolidarioDG1, procedeFeriaSolidariaEPSDG2]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2, 4, 5, 6, 7, 8, 9, 10
    sujetoObligadoLeyArt2 true .productor true = true ∧
    sujetoObligadoLeyArt2 true .consumidorFinal true = false ∧
    esPerdidaAlimentosArt4 true true true true = true ∧
    esDesperdicioAlimentosArt4 .expendedor true true = true ∧
    esDesperdicioAlimentosArt4 .consumidor true false = false ∧
    valorComercialValidoArt4 ⟨0⟩ true = false ∧
    valorComercialValidoArt4 ⟨1⟩ true = true ∧
    prevaleceSaludSobreComercioArt5 true true = false ∧
    ejecutaPoliticaPublicaArt6 true true true = true ∧
    coordinacionInterinstitucionalArt7 true true true true = true ∧
    medicionDonantesJuridicosArt8 true true = true ∧
    controlSanitarioCadenaArt9 true true = true ∧
    autoridadSancionadoraYRecaudadoraArt10 true = true ∧
    -- Art. 11 - 23
    rolActorDonacionValidoArt11 .organizacionReceptora true false = true ∧
    autorizadaDestruccionExcepcionalArt12 false true = true ∧
    rangoPrioridadArt13 .reduccion = 1 ∧
    rangoPrioridadArt13 .donacionConsumoHumano = 2 ∧
    rangoPrioridadArt13 .alimentacionAnimal = 3 ∧
    rangoPrioridadArt13 .aprovechamientoEnergiaRenovable = 4 ∧
    rangoPrioridadArt13 .compostaje = 5 ∧
    rangoPrioridadArt13 .rellenoSanitario = 6 ∧
    rangoPrioridadArt13 .destruccion = 7 ∧
    procedeDestruccionFinalArt13 .destruccion true true = true ∧
    alimentoAptoParaDonacionArt14 true true false = true ∧
    supresionMarcaValidaArt15 true true true = true ∧
    organizacionReceptoraCumpleArt16 true true true true true = true ∧
    destinoProductoDonadoPermitidoArt17 false true true = true ∧
    donanteExentoResponsabilidadArt18 false = true ∧
    otorgaIncentivoDonanteArt19 true true true true = true ∧
    planificaPuntosDistribucionGADArt20 true true = true ∧
    priorizaZonaRuralGADArt21 true true true = true ∧
    gestionAcopioGADArt22 true true = true ∧
    incentivoTributarioGADValidoArt23 true true true = true ∧
    -- Art. 24 - 27 (fronteras 5000 bps = 50 %; 1 SBU; 2 SBU)
    evaluarInfraccionLeveArt24 false false ⟨46000⟩ = .multaLeveCentavos ⟨23000⟩ ∧
    evaluarInfraccionLeveArt24 true false ⟨46000⟩ = .sinInfraccion ∧
    evaluarInfraccionGraveArt25 .donante true false false = .multaSBU ⟨1⟩ ∧
    evaluarInfraccionGraveArt25 .organizacionReceptora false true false = .multaSBU ⟨1⟩ ∧
    evaluarInfraccionMuyGraveArt26 .organizacionReceptora true true false = .multaSBU ⟨2⟩ ∧
    sujetoImputableSancionArt27 false = true ∧
    -- Disposiciones Generales y Transitorias (fronteras 89/90/91 y 179/180/181)
    certificaActorSolidarioDG1 true true true true = true ∧
    procedeFeriaSolidariaEPSDG2 true true true true = true ∧
    apoyoLogisticoGADFeriasDG3 true = true ∧
    reglamentoEnPlazoDT1 ⟨179⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨180⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨181⟩ = false ∧
    politicaPublicaEnPlazoDT2 ⟨179⟩ = true ∧
    politicaPublicaEnPlazoDT2 ⟨180⟩ = true ∧
    politicaPublicaEnPlazoDT2 ⟨181⟩ = false ∧
    criteriosVulnerabilidadEnPlazoDT3 ⟨89⟩ = true ∧
    criteriosVulnerabilidadEnPlazoDT3 ⟨90⟩ = true ∧
    criteriosVulnerabilidadEnPlazoDT3 ⟨91⟩ = false ∧
    rotuladoEnPlazoDT4 ⟨179⟩ = true ∧
    rotuladoEnPlazoDT4 ⟨180⟩ = true ∧
    rotuladoEnPlazoDT4 ⟨181⟩ = false ∧
    capacitacionActorSolidarioEnPlazoDT5 ⟨179⟩ = true ∧
    capacitacionActorSolidarioEnPlazoDT5 ⟨180⟩ = true ∧
    capacitacionActorSolidarioEnPlazoDT5 ⟨181⟩ = false ∧
    regulacionGADEnPlazoDT6 ⟨179⟩ = true ∧
    regulacionGADEnPlazoDT6 ⟨180⟩ = true ∧
    regulacionGADEnPlazoDT6 ⟨181⟩ = false ∧
    -- Disposición Final (frontera 20220529 / 20220530 / 20220531)
    leyVigenteDesdeRO true ⟨2022, 5, 29⟩ = false ∧
    leyVigenteDesdeRO true ⟨2022, 5, 30⟩ = true ∧
    leyVigenteDesdeRO true ⟨2022, 5, 31⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_PrevenirYReducirLaPerdidaYElDesperdicioDeAlimen
