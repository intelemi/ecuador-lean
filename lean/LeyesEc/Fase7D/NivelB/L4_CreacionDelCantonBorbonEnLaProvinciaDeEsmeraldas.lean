import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonBorbonEnLaProvinciaDeEsmeraldas

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos,
sin evaluación nativa) de la **Ley para la creación del cantón Borbón en la provincia de Esmeraldas**
(R.O. No. 323, Quinto Suplemento, 10-07-2026; 21/21 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 3 y Art. 5 fijan los límites cardinales sobre sistema geodésico WGS84, proyección UTM Zona `17` Sur.
  - Art. 4 regula la prevalencia en caso de discrepancia: descripción literal salvo cuando la unidad
    de linderación sea una coordenada geográfica.
  - Disposiciones Transitorias fijan los plazos legales exactos: `45` días (CNE padrón), `10` días
    (notificación Ministerio de Gobierno), `60` días (INEC clasificador geográfico), `45` días
    (Comisión Técnica de Transición), `90` días (entrega-recepción de las `12` parroquias),
    `2` años (PDOT y PUGS), `45` días (modelo de gestión tránsito CNC) y `6` meses (servicios básicos).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonBorbonEnLaProvinciaDeEsmeraldas

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (21/21 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-para-la-creacion-del-canton-borbon-en-la-provincia-de-esmeraldas"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 21
  , fechaVigenciaDesde := 20260710
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "disposicion-general-unica"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima"
  , "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima"
  , "disposicion-transitoria-decima-primera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive PuntoCardinalLimiteArt3 where
  | norte
  | sur
  | este
  | oeste
  deriving DecidableEq, Repr, BEq

inductive PrevalenciaLimiteArt4 where
  | descripcionLiteralLimites
  | coordenadaGeografica
  deriving DecidableEq, Repr, BEq

inductive ParroquiaCantonBorbonDT6 where
  | anchayacu
  | atahualpa
  | borbon
  | luisVargasTorres
  | maldonado
  | sanFranciscoDeOnzole
  | santoDomingoDeOnzole
  | selvaAlegre
  | telembi
  | colonEloyDelMaria
  | sanJoseDeCayapas
  | timbire
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraDT5PlazoAdicionalComplejidad : FormalisationBoundary :=
  { unidadId := "disposicion-transitoria-quinta"
  , conceptoIndeterminado := "Cronograma específico adicional por complejidad debidamente justificada en transición"
  , motivoAbstencion :=
      "La calificación excepcional de complejidad para extender el plazo de 45 días corresponde a la Comisión Técnica de Transición."
  , autoridadInterprete := "Comisión Técnica de Transición"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def cantonAutonomoEsmeraldasArt1 (enEsmeraldas autonomiaPoliticaAdminFinanciera : Bool) : Bool :=
  enEsmeraldas && autonomiaPoliticaAdminFinanciera

def cabeceraCantonalBorbonArt2 (ciudadBorbon sedeGADMunicipal : Bool) : Bool :=
  ciudadBorbon && sedeGADMunicipal

def limiteCardinalDefinidoArt3 (_c : PuntoCardinalLimiteArt3) (trazadoIGM : Bool) : Bool :=
  trazadoIGM

def prevalenciaDiscrepanciaLimitesArt4 (unidadEsCoordenadaGeografica : Bool) : PrevalenciaLimiteArt4 :=
  if unidadEsCoordenadaGeografica then .coordenadaGeografica
  else .descripcionLiteralLimites

def zonaUTMReferenciaArt5 : Nat := 17

def cumpleMarcoGeodesicoArt5 (esWGS84 : Bool) (zonaUTM : Nat) (cartografiaIGM : Bool) : Bool :=
  esWGS84 && decide (zonaUTM = zonaUTMReferenciaArt5) && cartografiaIGM

def adoptaTransferenciaCompetenciasDGU (esCNC coordinaEntidades : Bool) : Bool :=
  esCNC && coordinaEntidades

def aplicaReformaLimiteLasGolondrinasDR1 (vigenteLeyBorbon : Bool) : Bool :=
  vigenteLeyBorbon

def aplicaReformaLimiteRioverdeDR2 (vigenteLeyBorbon : Bool) : Bool :=
  vigenteLeyBorbon

def aplicaReformaLimiteSanLorenzoDR3 (vigenteLeyBorbon : Bool) : Bool :=
  vigenteLeyBorbon

-- Plazos transitorios
def plazoCNEActualizacionPadronDT1 : Dias := ⟨45⟩
def terminoNotificacionMinGobiernoDT3 : Dias := ⟨10⟩
def terminoINECActualizacionDT4 : Dias := ⟨60⟩
def plazoTransicionInstitucionalDT5 : Dias := ⟨45⟩
def plazoEntregaRecepcionPatrimonialDT6 : Dias := ⟨90⟩
def plazoMaximoPDOTyPUGSDT7 : Anios := ⟨2⟩
def terminoModeloGestionTransitoDT8 : Dias := ⟨45⟩
def plazoMaximoServiciosBasicosDT9 : Meses := ⟨6⟩

def cneActualizaPadronEnPlazoDT1 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ plazoCNEActualizacionPadronDT1.valor)

def cneConvocaEleccionesGAD_DT2 (padronActualizado : Bool) : Bool :=
  padronActualizado

def minGobiernoNotificaEnTerminoDT3 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ terminoNotificacionMinGobiernoDT3.valor)

def inecActualizaEnTerminoDT4 (insumosRecibidos : Bool) (diasDesdeRecepcion : Dias) : Bool :=
  insumosRecibidos && decide (diasDesdeRecepcion.valor ≤ terminoINECActualizacionDT4.valor)

def transicionInstitucionalEnPlazoDT5
    (autoridadesPosesionadas : Bool) (diasDesdePosesion : Dias) : Bool :=
  autoridadesPosesionadas && decide (diasDesdePosesion.valor ≤ plazoTransicionInstitucionalDT5.valor)

def parroquiasCantonBorbonListDT6 : List ParroquiaCantonBorbonDT6 :=
  [ .anchayacu, .atahualpa, .borbon, .luisVargasTorres, .maldonado, .sanFranciscoDeOnzole
  , .santoDomingoDeOnzole, .selvaAlegre, .telembi, .colonEloyDelMaria, .sanJoseDeCayapas, .timbire ]

def asuncionPatrimonialEnPlazoDT6
    (_p : ParroquiaCantonBorbonDT6) (diasDesdePosesion : Dias) : Bool :=
  decide (diasDesdePosesion.valor ≤ plazoEntregaRecepcionPatrimonialDT6.valor)

def pdotYPugsEnPlazoDT7 (aniosDesdePosesion : Anios) : Bool :=
  decide (aniosDesdePosesion.valor ≤ plazoMaximoPDOTyPUGSDT7.valor)

def modeloGestionTransitoEnTerminoDT8
    (autoridadesPosesionadas : Bool) (diasDesdePosesion : Dias) : Bool :=
  if autoridadesPosesionadas then decide (diasDesdePosesion.valor ≤ terminoModeloGestionTransitoDT8.valor)
  else true

def serviciosBasicosEnTransicionDT9 (mesesDesdePosesion : Meses) (gadInstitucionalizado : Bool) : Bool :=
  gadInstitucionalizado || decide (mesesDesdePosesion.valor ≤ plazoMaximoServiciosBasicosDT9.valor)

def transfiereRecursosAcumuladosDT10 (gadOperativoYCondiciones : Bool) : Bool :=
  gadOperativoYCondiciones

def adecuaMancomunidadesCOOTAD_DT11 (instrumentoActualizadoSegunCOOTAD : Bool) : Bool :=
  instrumentoActualizadoSegunCOOTAD

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaRO : Dias) : Bool :=
  publicadaEnRO && decide (diaRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 21/21
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Borbón en la provincia de Esmeraldas con autonomía política, administrativa y financiera."
    , funcionesAsociadas := ["cantonAutonomoEsmeraldasArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Designación de la ciudad de Borbón como cabecera cantonal y sede del GAD Municipal."
    , funcionesAsociadas := ["cabeceraCantonalBorbonArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Delimitación territorial cardinal (Norte, Sur, Este y Oeste) del cantón Borbón."
    , funcionesAsociadas := ["limiteCardinalDefinidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Regla de prevalencia entre descripción literal de límites y coordenadas geográficas."
    , funcionesAsociadas := ["prevalenciaDiscrepanciaLimitesArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Definición geodésica en WGS84, proyección UTM Zona 17 Sur y cartografía base oficial del IGM."
    , funcionesAsociadas := ["cumpleMarcoGeodesicoArt5"] }
  , { unidadId := "disposicion-general-unica"
    , categoria := .regla_determinista
    , resumen := "Adopción de medidas y resoluciones del Consejo Nacional de Competencias para transferencia competencial."
    , funcionesAsociadas := ["adoptaTransferenciaCompetenciasDGU"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Reforma del Art. 2 de la Ley de Límite Territorial en la zona Las Golondrinas."
    , funcionesAsociadas := ["aplicaReformaLimiteLasGolondrinasDR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Reforma de los límites del Art. 3 de la Ley de Creación del Cantón Rioverde."
    , funcionesAsociadas := ["aplicaReformaLimiteRioverdeDR2"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Reforma del Art. 3 de la Ley de Creación del Cantón San Lorenzo."
    , funcionesAsociadas := ["aplicaReformaLimiteSanLorenzoDR3"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 45 días para que el CNE actualice el registro electoral del cantón Borbón."
    , funcionesAsociadas := ["cneActualizaPadronEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Convocatoria a elecciones de alcaldía y concejalías tras concluir la actualización electoral."
    , funcionesAsociadas := ["cneConvocaEleccionesGAD_DT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Término de 10 días para que el Ministerio de Gobierno notifique la creación del cantón al sector público."
    , funcionesAsociadas := ["minGobiernoNotificaEnTerminoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Término máximo de 60 días para que el INEC actualice el clasificador geográfico nacional e información censal."
    , funcionesAsociadas := ["inecActualizaEnTerminoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_mixta
    , resumen := "Comisión Técnica de Transición y plazo máximo de 45 días desde posesión para actas de entrega-recepción."
    , funcionesAsociadas := ["transicionInstitucionalEnPlazoDT5", "fronteraDT5PlazoAdicionalComplejidad"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Transferencia patrimonial de las 12 parroquias desde Eloy Alfaro en plazo máximo de 90 días desde posesión."
    , funcionesAsociadas := ["asuncionPatrimonialEnPlazoDT6"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 2 años desde posesión para formular y aprobar el PDOT y el PUGS."
    , funcionesAsociadas := ["pdotYPugsEnPlazoDT7"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_determinista
    , resumen := "Continuidad del servicio de tránsito y término de 45 días para asignación de modelo de gestión por el CNC."
    , funcionesAsociadas := ["modeloGestionTransitoEnTerminoDT8"] }
  , { unidadId := "disposicion-transitoria-novena"
    , categoria := .regla_determinista
    , resumen := "Transición de servicios de agua potable, alcantarillado y saneamiento por hasta 6 meses desde posesión."
    , funcionesAsociadas := ["serviciosBasicosEnTransicionDT9"] }
  , { unidadId := "disposicion-transitoria-decima"
    , categoria := .regla_determinista
    , resumen := "Registro, acumulación diferenciada y transferencia de asignaciones fiscales y equidad territorial al GAD Borbón."
    , funcionesAsociadas := ["transfiereRecursosAcumuladosDT10"] }
  , { unidadId := "disposicion-transitoria-decima-primera"
    , categoria := .regla_determinista
    , resumen := "Adecuación de mancomunidades y consorcios existentes e incorporación conforme al COOTAD."
    , funcionesAsociadas := ["adecuaMancomunidadesCOOTAD_DT11"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la Ley desde su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_doce_parroquias_transferidas_dt6 :
    parroquiasCantonBorbonListDT6.length = 12 := by
  rfl

theorem thm_coordenada_prevalece_cuando_es_unidad_art4 :
    prevalenciaDiscrepanciaLimitesArt4 true = .coordenadaGeografica := by
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    cantonAutonomoEsmeraldasArt1 true true = true ∧
    cabeceraCantonalBorbonArt2 true true = true ∧
    limiteCardinalDefinidoArt3 .norte true = true ∧
    prevalenciaDiscrepanciaLimitesArt4 false = .descripcionLiteralLimites ∧
    cumpleMarcoGeodesicoArt5 true 16 true = false ∧
    cumpleMarcoGeodesicoArt5 true 17 true = true ∧
    cumpleMarcoGeodesicoArt5 true 18 true = false ∧
    adoptaTransferenciaCompetenciasDGU true true = true ∧
    aplicaReformaLimiteLasGolondrinasDR1 true = true ∧
    aplicaReformaLimiteRioverdeDR2 true = true ∧
    aplicaReformaLimiteSanLorenzoDR3 true = true ∧
    -- Fronteras 44/45/46 días (DT1, DT5, DT8)
    cneActualizaPadronEnPlazoDT1 ⟨44⟩ = true ∧
    cneActualizaPadronEnPlazoDT1 ⟨45⟩ = true ∧
    cneActualizaPadronEnPlazoDT1 ⟨46⟩ = false ∧
    cneConvocaEleccionesGAD_DT2 true = true ∧
    -- Fronteras 9/10/11 días (DT3)
    minGobiernoNotificaEnTerminoDT3 ⟨9⟩ = true ∧
    minGobiernoNotificaEnTerminoDT3 ⟨10⟩ = true ∧
    minGobiernoNotificaEnTerminoDT3 ⟨11⟩ = false ∧
    -- Fronteras 59/60/61 días (DT4)
    inecActualizaEnTerminoDT4 true ⟨59⟩ = true ∧
    inecActualizaEnTerminoDT4 true ⟨60⟩ = true ∧
    inecActualizaEnTerminoDT4 true ⟨61⟩ = false ∧
    -- DT5
    transicionInstitucionalEnPlazoDT5 true ⟨44⟩ = true ∧
    transicionInstitucionalEnPlazoDT5 true ⟨45⟩ = true ∧
    transicionInstitucionalEnPlazoDT5 true ⟨46⟩ = false ∧
    -- Fronteras 89/90/91 días (DT6)
    asuncionPatrimonialEnPlazoDT6 .borbon ⟨89⟩ = true ∧
    asuncionPatrimonialEnPlazoDT6 .borbon ⟨90⟩ = true ∧
    asuncionPatrimonialEnPlazoDT6 .borbon ⟨91⟩ = false ∧
    -- Fronteras 1/2/3 años (DT7)
    pdotYPugsEnPlazoDT7 ⟨1⟩ = true ∧
    pdotYPugsEnPlazoDT7 ⟨2⟩ = true ∧
    pdotYPugsEnPlazoDT7 ⟨3⟩ = false ∧
    -- DT8
    modeloGestionTransitoEnTerminoDT8 true ⟨44⟩ = true ∧
    modeloGestionTransitoEnTerminoDT8 true ⟨45⟩ = true ∧
    modeloGestionTransitoEnTerminoDT8 true ⟨46⟩ = false ∧
    -- Fronteras 5/6/7 meses (DT9)
    serviciosBasicosEnTransicionDT9 ⟨5⟩ false = true ∧
    serviciosBasicosEnTransicionDT9 ⟨6⟩ false = true ∧
    serviciosBasicosEnTransicionDT9 ⟨7⟩ false = false ∧
    transfiereRecursosAcumuladosDT10 true = true ∧
    adecuaMancomunidadesCOOTAD_DT11 true = true ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionDelCantonBorbonEnLaProvinciaDeEsmeraldas
