import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Pagos en Plazos Justos, Primero las MYPES**
(R.O. 194, Cuarto Suplemento, 22-11-2022; 18/18 unidades).

- `tier`: `autoformalizado-hydrogen-auditado` (piloto Hydrogen `high` auditado y corregido
  por Neon `high` en Fase 7B: Art. 5 prorrateo en división única con base paramétrica sin
  inventar 365 fijo ni doble truncamiento; Art. 7 imputabilidad al acreedor; DG1 con
  constantes de 5 días y 15 días cableadas a funciones ejecutables y mutaciones `x-1/x/x+1`).
-/

namespace LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (18/18 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-pagos-en-plazos-justos-primero-las-mypes"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 18
  , fechaVigenciaDesde := 20221122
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TipoDeudor where
  | granEmpresa
  | entidadSectorPublico
  | comercianteOtro
  | otroPrivadoNoMercantil
  deriving DecidableEq, Repr, BEq

inductive TipoAcreedor where
  | mype (calificadaSRI : Bool)
  | organizacionEPS (controladaSEPS : Bool)
  | agriculturaFamiliarCampesina (registradaMAG : Bool)
  | otroAcreedor
  deriving DecidableEq, Repr, BEq

inductive TipoOperacion where
  | mercantil
  | contratacionPublica
  | civilNoMercantil
  deriving DecidableEq, Repr, BEq

inductive CausalExclusionArt2 where
  | ninguna
  | relacionConsumo
  | concursalORefinanciamiento
  | intermediacionFinanciera
  deriving DecidableEq, Repr, BEq

structure SupuestoAplicacionArt2 where
  deudor : TipoDeudor
  acreedor : TipoAcreedor
  relacionDirecta : Bool
  tipoOperacion : TipoOperacion
  exclusion : CausalExclusionArt2
  deriving DecidableEq, Repr, BEq

/-- Causales invocables frente a la indemnización por mora (Art. 7, incl. hecho del acreedor). -/
inductive AlegacionExoneracionArt7 where
  | ninguna
  | casoFortuitoOFuerzaMayor (justificadoYDemostrado : Bool)
  | propiaCulpaDeudor
  | propiaCulpaDependientesOProcedimientos
  | propiaCulpaAcreedor (justificadoYDemostrado : Bool)
  deriving DecidableEq, Repr, BEq

inductive ActorIncumplidorArt11 where
  | entidadPublica
  | funcionarioEncargado
  | deudorPrivado
  deriving DecidableEq, Repr, BEq

inductive RegimenSancionArt11 where
  | losncpYNormaEspecial
  | losepDisciplinarioYLosncp
  | noAplicaRegimenPublico
  deriving DecidableEq, Repr, BEq

inductive NaturalezaBeneficiarioDistintivo where
  | empresaProductivaOComercialMype
  | sectorAgriculturaFamiliar
  | sectorEconomiaPopularSolidaria
  deriving DecidableEq, Repr, BEq

inductive InstitucionDistintivoArt12 where
  | mpceip
  | mag
  | seps
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt6Proporcionalidad : FormalisationBoundary :=
  { unidadId := "art-6"
  , conceptoIndeterminado :=
      "Principios de transparencia y proporcionalidad respecto de la deuda principal"
  , motivoAbstencion :=
      "La ponderación cualitativa de transparencia y proporcionalidad entre costos acreditados y deuda principal no admite umbral numérico fijo; solo el tope legal del doble de la deuda es determinista."
  , autoridadInterprete :=
      "Juez competente (COGEP) o centro de mediación/arbitraje (MASC)"
  }

def fronteraArt7CasoFortuito : FormalisationBoundary :=
  { unidadId := "art-7"
  , conceptoIndeterminado :=
      "Caso fortuito o fuerza mayor conforme al Código Civil"
  , motivoAbstencion :=
      "La calificación de imprevisibilidad e irresistibilidad del impedimento depende de prueba judicial casuística."
  , autoridadInterprete :=
      "Juez competente (COGEP) o máxima autoridad en sede pública"
  }

def fronteraArt12RSE : FormalisationBoundary :=
  { unidadId := "art-12"
  , conceptoIndeterminado :=
      "Destacar por la aplicación de políticas en materia de responsabilidad social empresarial y regímenes productivos"
  , motivoAbstencion :=
      "Estándar cualitativo abierto diferido al reglamento y verificación continua; solo el umbral <= 30 días y la competencia institucional son deterministas."
  , autoridadInterprete :=
      "MPCEIP, MAG o SEPS según la naturaleza del beneficiario y el reglamento"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2
def acreedorProtegidoArt2 (a : TipoAcreedor) : Bool :=
  match a with
  | .mype calificadaSRI => calificadaSRI
  | .organizacionEPS controladaSEPS => controladaSEPS
  | .agriculturaFamiliarCampesina registradaMAG => registradaMAG
  | .otroAcreedor => false

def deudorSujetoArt2 (d : TipoDeudor) : Bool :=
  match d with
  | .granEmpresa => true
  | .entidadSectorPublico => true
  | .comercianteOtro => false
  | .otroPrivadoNoMercantil => false

def esExcluidoArt2 (e : CausalExclusionArt2) : Bool :=
  match e with
  | .ninguna => false
  | .relacionConsumo => true
  | .concursalORefinanciamiento => true
  | .intermediacionFinanciera => true

def aplicaLeyArt2 (s : SupuestoAplicacionArt2) : Bool :=
  deudorSujetoArt2 s.deudor &&
  acreedorProtegidoArt2 s.acreedor &&
  s.relacionDirecta &&
  (match s.tipoOperacion with
   | .mercantil => true
   | .contratacionPublica => true
   | .civilNoMercantil => false) &&
  !(esExcluidoArt2 s.exclusion)

-- Art. 4
def plazoMaximoPrimerAnioArt4 : Dias := ⟨45⟩
def plazoMaximoDesdeSegundoAnioArt4 : Dias := ⟨30⟩

def plazoMaximoArt4 (anio : Anios) : Dias :=
  if anio.valor ≤ 1 then plazoMaximoPrimerAnioArt4 else plazoMaximoDesdeSegundoAnioArt4

def diaInicioComputoPrivadoArt4
    (recepcionMercancias terminacionServicios emisionFactura : Dias) : Dias :=
  ⟨min recepcionMercancias.valor (min terminacionServicios.valor emisionFactura.valor)⟩

def diaVencimientoPrivadoArt4
    (anio : Anios) (recepcionMercancias terminacionServicios emisionFactura : Dias) : Dias :=
  ⟨(diaInicioComputoPrivadoArt4 recepcionMercancias terminacionServicios emisionFactura).valor
    + (plazoMaximoArt4 anio).valor⟩

def estaEnMoraArt4 (diaPagoReal diaVencimiento : Dias) : Bool :=
  decide (diaVencimiento.valor < diaPagoReal.valor)

def diasMoraArt4 (diaPagoReal diaVencimiento : Dias) : Dias :=
  ⟨diaPagoReal.valor - diaVencimiento.valor⟩

-- Art. 3
def sujetoObligadoArt3 (d : TipoDeudor) : Bool :=
  match d with
  | .granEmpresa => true
  | .entidadSectorPublico => true
  | .comercianteOtro => true
  | .otroPrivadoNoMercantil => false

def esPlazoPactadoInferiorValidoArt3 (plazoPactado : Dias) (anio : Anios) : Bool :=
  decide (plazoPactado.valor < (plazoMaximoArt4 anio).valor)

def plazoEfectivoArt3 (plazoPactado : Dias) (anio : Anios) : Dias :=
  ⟨min plazoPactado.valor (plazoMaximoArt4 anio).valor⟩

-- Art. 5 (corregido: división única con base anual paramétrica fijada por normativa BCE, sin doble truncamiento)
def interesAnualBCECentavosArt5 (deuda : CentavosUSD) (tasaActivaBCE : PuntosBase) : CentavosUSD :=
  ⟨aplicarPuntosBase deuda.valor tasaActivaBCE⟩

def interesMoraProrrateadoArt5
    (deuda : CentavosUSD) (tasaActivaBCE : PuntosBase)
    (diasMora : Dias) (baseDiasAnuales : Dias) : CentavosUSD :=
  ⟨aplicarPuntosBaseProrrateo deuda.valor tasaActivaBCE diasMora.valor baseDiasAnuales.valor⟩

def procedenciaReclamoArt5 (enMora : Bool) (exoneradoArt7 : Bool) : Bool :=
  enMora && !exoneradoArt7

-- Art. 6
def topeIndemnizacionArt6 (deudaPrincipal : CentavosUSD) : CentavosUSD :=
  ⟨2 * deudaPrincipal.valor⟩

def indemnizacionAcotadaArt6 (deudaPrincipal costosJustificados : CentavosUSD) : CentavosUSD :=
  ⟨min costosJustificados.valor (topeIndemnizacionArt6 deudaPrincipal).valor⟩

def indemnizacionCumpleTopeArt6 (deudaPrincipal indemnizacion : CentavosUSD) : Bool :=
  decide (indemnizacion.valor ≤ (topeIndemnizacionArt6 deudaPrincipal).valor)

-- Art. 7 (corregido: incluye mora imputable al acreedor demostrada)
def deudorExoneradoArt7 (alegacion : AlegacionExoneracionArt7) : Bool :=
  match alegacion with
  | .casoFortuitoOFuerzaMayor true => true
  | .propiaCulpaAcreedor true => true
  | _ => false

def alegatoProhibidoArt7 (alegacion : AlegacionExoneracionArt7) : Bool :=
  match alegacion with
  | .propiaCulpaDeudor => true
  | .propiaCulpaDependientesOProcedimientos => true
  | _ => false

def vencimientoAjustadoPorDemoraAcreedorArt7 (diaVencimiento demoraAcreedor : Dias) : Dias :=
  ⟨diaVencimiento.valor + demoraAcreedor.valor⟩

def obligadoIndemnizarArt7 (enMora : Bool) (alegacion : AlegacionExoneracionArt7) : Bool :=
  enMora && !(deudorExoneradoArt7 alegacion)

-- Art. 8 y Art. 9
def diaInicioInteresesArt8 (diaEmisionFactura diaDocumentoCredito : Dias) : Dias :=
  ⟨min diaEmisionFactura.valor diaDocumentoCredito.valor⟩

def costosJudicialesBaseArt8
    (honorariosAbogado gastosTecnicos movilizacion : CentavosUSD) : CentavosUSD :=
  ⟨honorariosAbogado.valor + gastosTecnicos.valor + movilizacion.valor⟩

def esMateriaMASCAdmisible (formaPago terminosPago condonacion : Bool) : Bool :=
  formaPago || terminosPago || condonacion

def procedeOrdenMaximaAutoridadArt9
    (contratoConSujetoProtegido : Bool) (retencionIndebidaLOSNCP : Bool) : Bool :=
  contratoConSujetoProtegido && retencionIndebidaLOSNCP

-- Art. 10
def disposicionVinculanteArt10 (existeAcuerdoEnContrario porEscrito : Bool) : Bool :=
  !(existeAcuerdoEnContrario && porEscrito)

-- Art. 11
def regimenSancionatorioArt11
    (huboIncumplimiento : Bool) (actor : ActorIncumplidorArt11) : Option RegimenSancionArt11 :=
  if !huboIncumplimiento then none
  else
    match actor with
    | .entidadPublica => some .losncpYNormaEspecial
    | .funcionarioEncargado => some .losepDisciplinarioYLosncp
    | .deudorPrivado => some .noAplicaRegimenPublico

-- Art. 12
def plazoDistintivoArt12 : Dias := ⟨30⟩

def cumplePlazoDistintivoArt12 (plazoHabitualPago : Dias) : Bool :=
  decide (plazoHabitualPago.valor ≤ plazoDistintivoArt12.valor)

def autoridadEmisoraDistintivoArt12
    (n : NaturalezaBeneficiarioDistintivo) : InstitucionDistintivoArt12 :=
  match n with
  | .empresaProductivaOComercialMype => .mpceip
  | .sectorAgriculturaFamiliar => .mag
  | .sectorEconomiaPopularSolidaria => .seps

def estadoDistintivoArt12 (plazoHabitualPago : Dias) (mantienePoliticasRSE : Bool) : Bool :=
  cumplePlazoDistintivoArt12 plazoHabitualPago && mantienePoliticasRSE

-- Disposición General Primera (corregida: las 3 constantes cableadas a funciones ejecutables)
def plazoAceptacionComprobacionDG1 : Dias := ⟨5⟩
def plazoRequerimientoCorreccionDG1 : Dias := ⟨5⟩
def topeInterrupcionSubsanacionDG1 : Dias := ⟨15⟩

def aceptacionComprobacionEnPlazoDG1 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoAceptacionComprobacionDG1.valor)

def requerimientoCorreccionEnPlazoDG1 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoRequerimientoCorreccionDG1.valor)

def diasInterrupcionEfectivaDG1 (requiereSubsanacion : Bool) (diasSubsanacion : Dias) : Dias :=
  if requiereSubsanacion then ⟨min diasSubsanacion.valor topeInterrupcionSubsanacionDG1.valor⟩ else ⟨0⟩

def fechaLimitePagoConSubsanacionDG1
    (diaInicio plazoBase : Dias) (requiereSubsanacion : Bool) (diasSubsanacion : Dias) : Dias :=
  ⟨diaInicio.valor + plazoBase.valor + (diasInterrupcionEfectivaDG1 requiereSubsanacion diasSubsanacion).valor⟩

-- Disposición General Tercera
def plazoEntregaActasDG3 : Horas := ⟨72⟩

def entregaActasEnPlazoDG3 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ plazoEntregaActasDG3.valor)

-- Disposición General Cuarta
def facturaElectronicaIniciaComputoDG4
    (identidadAutenticidad integridadFactura recepcionInteresado : Bool) : Bool :=
  identidadAutenticidad && integridadFactura && recepcionInteresado

-- Disposición Transitoria Única
def plazoReglamentoDTU : Dias := ⟨90⟩

def reglamentoEnPlazoDTU (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoReglamentoDTU.valor)

-- Disposición Final Única
def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 18/18
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: marco de protección para MYPES, AFC y EPS respecto de plazos de pago justos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_derrotable
    , resumen := "Ámbito sobre grandes empresas y sector público con MYPES/EPS/AFC, derrotado por 3 exclusiones."
    , funcionesAsociadas := ["acreedorProtegidoArt2", "deudorSujetoArt2", "esExcluidoArt2", "aplicaLeyArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Deber de pago según Art. 4 y facultad de pactar libremente plazos inferiores."
    , funcionesAsociadas := ["sujetoObligadoArt3", "esPlazoPactadoInferiorValidoArt3", "plazoEfectivoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Plazos máximos de 45 días (año 1) y 30 días (año 2+); inicio privado min y remisión pública a LOSNCP."
    , funcionesAsociadas := ["plazoMaximoArt4", "diaInicioComputoPrivadoArt4", "diaVencimientoPrivadoArt4", "estaEnMoraArt4", "diasMoraArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_mixta
    , resumen := "Indemnización por costos acreditados e intereses según tasa activa referencial BCE con prorrateo en división única."
    , funcionesAsociadas := ["interesAnualBCECentavosArt5", "interesMoraProrrateadoArt5", "procedenciaReclamoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_mixta
    , resumen := "Principios de transparencia y proporcionalidad (frontera abierta) combinados con tope del doble de la deuda."
    , funcionesAsociadas := ["topeIndemnizacionArt6", "indemnizacionAcotadaArt6", "indemnizacionCumpleTopeArt6", "fronteraArt6Proporcionalidad"] }
  , { unidadId := "art-7"
    , categoria := .regla_derrotable
    , resumen := "Exoneración por caso fortuito/fuerza mayor o hecho probado del acreedor, prohibición de alegar propia culpa e interrupción por demora del acreedor."
    , funcionesAsociadas := ["deudorExoneradoArt7", "alegatoProhibidoArt7", "vencimientoAjustadoPorDemoraAcreedorArt7", "obligadoIndemnizarArt7", "fronteraArt7CasoFortuito"] }
  , { unidadId := "art-8"
    , categoria := .regla_mixta
    , resumen := "Vía judicial (COGEP/CC/CCom), carga de costas, intereses desde factura/crédito y admisibilidad de MASC."
    , funcionesAsociadas := ["diaInicioInteresesArt8", "costosJudicialesBaseArt8", "esMateriaMASCAdmisible"] }
  , { unidadId := "art-9"
    , categoria := .regla_mixta
    , resumen := "Orden de indemnización por máxima autoridad ante retención indebida (LOSNCP) y procedencia de MASC."
    , funcionesAsociadas := ["procedeOrdenMaximaAutoridadArt9", "esMateriaMASCAdmisible"] }
  , { unidadId := "art-10"
    , categoria := .regla_derrotable
    , resumen := "Carácter obligatorio y vinculante por defecto, derrotable solo por acuerdo en contrario y por escrito."
    , funcionesAsociadas := ["disposicionVinculanteArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_mixta
    , resumen := "Atribución de régimen sancionatorio (LOSNCP / LOSEP / norma especial) a entidad pública o funcionario."
    , funcionesAsociadas := ["regimenSancionatorioArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_mixta
    , resumen := "Distintivo no económico: pago <= 30 días, competencia MPCEIP/MAG/SEPS, retiro por incumplimiento y estándar RSE."
    , funcionesAsociadas := ["cumplePlazoDistintivoArt12", "autoridadEmisoraDistintivoArt12", "estadoDistintivoArt12", "fronteraArt12RSE"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 5 días para aceptación/comprobación, 5 días para requerir correcciones e interrupción hasta 15 días calendario por subsanación."
    , funcionesAsociadas := ["aceptacionComprobacionEnPlazoDG1", "requerimientoCorreccionEnPlazoDG1", "diasInterrupcionEfectivaDG1", "fechaLimitePagoConSubsanacionDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .no_operativa
    , resumen := "Remisión pura a la normativa mercantil aplicable para verificación de facturas y soportes."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Obligación de entregar actas e informes dentro de las 72 horas siguientes al requerimiento."
    , funcionesAsociadas := ["plazoEntregaActasDG3", "entregaActasEnPlazoDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "La factura electrónica inicia cómputo cuando concurren autenticidad, integridad y recepción."
    , funcionesAsociadas := ["facturaElectronicaIniciaComputoDG4"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde la vigencia para que el Presidente expida el reglamento."
    , funcionesAsociadas := ["plazoReglamentoDTU", "reglamentoEnPlazoDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_exclusiones_art2_prevalecen :
    ∀ (s : SupuestoAplicacionArt2),
      s.exclusion ≠ CausalExclusionArt2.ninguna →
      aplicaLeyArt2 s = false := by
  intro s hExcl
  cases h : s.exclusion
  · exact False.elim (hExcl h)
  · simp [aplicaLeyArt2, esExcluidoArt2, h]
  · simp [aplicaLeyArt2, esExcluidoArt2, h]
  · simp [aplicaLeyArt2, esExcluidoArt2, h]

theorem thm_acreedor_no_protegido_art2 :
    ∀ (s : SupuestoAplicacionArt2),
      acreedorProtegidoArt2 s.acreedor = false →
      aplicaLeyArt2 s = false := by
  intro s hAcr
  simp [aplicaLeyArt2, hAcr]

theorem thm_plazo_maximo_art4_acotado :
    ∀ (a : Anios),
      30 ≤ (plazoMaximoArt4 a).valor ∧ (plazoMaximoArt4 a).valor ≤ 45 := by
  intro a
  unfold plazoMaximoArt4 plazoMaximoPrimerAnioArt4 plazoMaximoDesdeSegundoAnioArt4
  split <;> dsimp <;> omega

theorem thm_plazo_maximo_art4_monotono :
    ∀ (a1 a2 : Anios),
      a1.valor ≤ a2.valor →
      (plazoMaximoArt4 a2).valor ≤ (plazoMaximoArt4 a1).valor := by
  intro a1 a2 h
  unfold plazoMaximoArt4 plazoMaximoPrimerAnioArt4 plazoMaximoDesdeSegundoAnioArt4
  split <;> split <;> dsimp <;> omega

theorem thm_plazo_efectivo_art3_acotado :
    ∀ (pactado : Dias) (a : Anios),
      (plazoEfectivoArt3 pactado a).valor ≤ (plazoMaximoArt4 a).valor ∧
      (plazoEfectivoArt3 pactado a).valor ≤ 45 := by
  intro pactado a
  have hAcot := (thm_plazo_maximo_art4_acotado a).2
  have hMin : min pactado.valor (plazoMaximoArt4 a).valor ≤ (plazoMaximoArt4 a).valor :=
    Nat.min_le_right _ _
  unfold plazoEfectivoArt3
  dsimp
  omega

theorem thm_indemnizacion_art6_acotada_doble :
    ∀ (deuda costos : CentavosUSD),
      (indemnizacionAcotadaArt6 deuda costos).valor ≤ 2 * deuda.valor ∧
      indemnizacionCumpleTopeArt6 deuda (indemnizacionAcotadaArt6 deuda costos) = true := by
  intro deuda costos
  unfold indemnizacionAcotadaArt6 indemnizacionCumpleTopeArt6 topeIndemnizacionArt6
  simp only [decide_eq_true_eq]
  omega

theorem thm_interes_art5_monotono_deuda :
    ∀ (d1 d2 : CentavosUSD) (tasa : PuntosBase),
      d1.valor ≤ d2.valor →
      (interesAnualBCECentavosArt5 d1 tasa).valor ≤
      (interesAnualBCECentavosArt5 d2 tasa).valor := by
  intro d1 d2 tasa h
  unfold interesAnualBCECentavosArt5
  exact aplicarPuntosBase_monotono d1.valor d2.valor tasa h

theorem thm_propia_culpa_deudor_nunca_exonera_art7 :
    ∀ (aleg : AlegacionExoneracionArt7),
      alegatoProhibidoArt7 aleg = true →
      deudorExoneradoArt7 aleg = false := by
  intro aleg h
  cases aleg <;> simp [alegatoProhibidoArt7, deudorExoneradoArt7] at h ⊢

theorem thm_culpa_acreedor_demostrada_exonera_art7 :
    ∀ (enMora : Bool),
      obligadoIndemnizarArt7 enMora (.propiaCulpaAcreedor true) = false := by
  intro enMora
  cases enMora <;> rfl

theorem thm_acuerdo_oral_no_deroga_art10 :
    ∀ (existeAcuerdo : Bool),
      disposicionVinculanteArt10 existeAcuerdo false = true := by
  intro existeAcuerdo
  cases existeAcuerdo <;> rfl

theorem thm_interrupcion_dg1_acotada :
    ∀ (inicio base sub : Dias) (req : Bool),
      (diasInterrupcionEfectivaDG1 req sub).valor ≤ 15 ∧
      (fechaLimitePagoConSubsanacionDG1 inicio base req sub).valor ≤
        inicio.valor + base.valor + 15 := by
  intro inicio base sub req
  unfold fechaLimitePagoConSubsanacionDG1 diasInterrupcionEfectivaDG1 topeInterrupcionSubsanacionDG1
  cases req <;> simp <;> omega

theorem thm_distintivo_art12_requiere_ambos :
    ∀ (p : Dias) (rse : Bool),
      estadoDistintivoArt12 p rse = true →
      p.valor ≤ 30 ∧ rse = true := by
  intro p rse h
  unfold estadoDistintivoArt12 cumplePlazoDistintivoArt12 plazoDistintivoArt12 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h

/-- Anomalía formalizada (Art. 4/5 vs Art. 8): cuando la factura no es posterior a la entrega,
    los intereses judiciales del Art. 8 arrancan al menos 30 días antes del vencimiento del Art. 4. -/
theorem thm_contradiccion_intereses_art8_vs_art4_5 :
    ∀ (a : Anios) (r t f doc : Dias),
      f.valor ≤ r.valor →
      f.valor ≤ t.valor →
      (diaInicioInteresesArt8 f doc).valor + 30 ≤
      (diaVencimientoPrivadoArt4 a r t f).valor := by
  intro a r t f doc hfr hft
  have hPlazo := (thm_plazo_maximo_art4_acotado a).1
  have hDoc : min f.valor doc.valor ≤ f.valor := Nat.min_le_left _ _
  unfold diaInicioInteresesArt8 diaVencimientoPrivadoArt4 diaInicioComputoPrivadoArt4
  dsimp
  rw [Nat.min_eq_right hft, Nat.min_eq_right hfr]
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2
    aplicaLeyArt2 ⟨.granEmpresa, .mype true, true, .mercantil, .ninguna⟩ = true ∧
    aplicaLeyArt2 ⟨.granEmpresa, .mype true, true, .mercantil, .relacionConsumo⟩ = false ∧
    -- Art. 3 y Art. 4 (fronteras año 1 = 45d, año 2 = 30d)
    sujetoObligadoArt3 .comercianteOtro = true ∧
    plazoMaximoArt4 ⟨1⟩ = ⟨45⟩ ∧
    plazoMaximoArt4 ⟨2⟩ = ⟨30⟩ ∧
    diaVencimientoPrivadoArt4 ⟨1⟩ ⟨10⟩ ⟨15⟩ ⟨12⟩ = ⟨55⟩ ∧
    estaEnMoraArt4 ⟨55⟩ ⟨55⟩ = false ∧
    estaEnMoraArt4 ⟨56⟩ ⟨55⟩ = true ∧
    diasMoraArt4 ⟨56⟩ ⟨55⟩ = ⟨1⟩ ∧
    esPlazoPactadoInferiorValidoArt3 ⟨29⟩ ⟨2⟩ = true ∧
    esPlazoPactadoInferiorValidoArt3 ⟨30⟩ ⟨2⟩ = false ∧
    plazoEfectivoArt3 ⟨50⟩ ⟨1⟩ = ⟨45⟩ ∧
    plazoEfectivoArt3 ⟨50⟩ ⟨2⟩ = ⟨30⟩ ∧
    -- Art. 5 (prorrateo en división única: base 360 y base 365 paramétricas)
    interesAnualBCECentavosArt5 ⟨100000⟩ ⟨900⟩ = ⟨9000⟩ ∧
    interesMoraProrrateadoArt5 ⟨100000⟩ ⟨900⟩ ⟨360⟩ ⟨360⟩ = ⟨9000⟩ ∧
    interesMoraProrrateadoArt5 ⟨100000⟩ ⟨900⟩ ⟨365⟩ ⟨365⟩ = ⟨9000⟩ ∧
    procedenciaReclamoArt5 true false = true ∧
    procedenciaReclamoArt5 true true = false := by
  decide

example :
    -- Art. 6 (frontera exacta 2x)
    indemnizacionCumpleTopeArt6 ⟨50000⟩ ⟨100000⟩ = true ∧
    indemnizacionCumpleTopeArt6 ⟨50000⟩ ⟨100001⟩ = false ∧
    -- Art. 7 (caso fortuito, culpa acreedor y prohibición culpa deudor)
    obligadoIndemnizarArt7 true (.casoFortuitoOFuerzaMayor true) = false ∧
    obligadoIndemnizarArt7 true (.propiaCulpaAcreedor true) = false ∧
    obligadoIndemnizarArt7 true (.propiaCulpaAcreedor false) = true ∧
    obligadoIndemnizarArt7 true .propiaCulpaDeudor = true ∧
    alegatoProhibidoArt7 .propiaCulpaDependientesOProcedimientos = true ∧
    vencimientoAjustadoPorDemoraAcreedorArt7 ⟨45⟩ ⟨7⟩ = ⟨52⟩ ∧
    -- Art. 8, 9, 10, 11
    costosJudicialesBaseArt8 ⟨100⟩ ⟨200⟩ ⟨50⟩ = ⟨350⟩ ∧
    esMateriaMASCAdmisible false true false = true ∧
    procedeOrdenMaximaAutoridadArt9 true true = true ∧
    disposicionVinculanteArt10 true true = false ∧
    regimenSancionatorioArt11 true .funcionarioEncargado = some .losepDisciplinarioYLosncp ∧
    -- Art. 12 (fronteras exactas 29/30/31)
    autoridadEmisoraDistintivoArt12 .empresaProductivaOComercialMype = .mpceip ∧
    estadoDistintivoArt12 ⟨29⟩ true = true ∧
    estadoDistintivoArt12 ⟨30⟩ true = true ∧
    estadoDistintivoArt12 ⟨31⟩ true = false ∧
    -- DG1 (fronteras exactas 4/5/6 para aceptación y requerimiento; 14/15/16 para interrupción)
    aceptacionComprobacionEnPlazoDG1 ⟨4⟩ = true ∧
    aceptacionComprobacionEnPlazoDG1 ⟨5⟩ = true ∧
    aceptacionComprobacionEnPlazoDG1 ⟨6⟩ = false ∧
    requerimientoCorreccionEnPlazoDG1 ⟨4⟩ = true ∧
    requerimientoCorreccionEnPlazoDG1 ⟨5⟩ = true ∧
    requerimientoCorreccionEnPlazoDG1 ⟨6⟩ = false ∧
    diasInterrupcionEfectivaDG1 true ⟨14⟩ = ⟨14⟩ ∧
    diasInterrupcionEfectivaDG1 true ⟨15⟩ = ⟨15⟩ ∧
    diasInterrupcionEfectivaDG1 true ⟨16⟩ = ⟨15⟩ ∧
    -- DG3 (71/72/73 horas), DG4, DTU (89/90/91 días), DFU
    entregaActasEnPlazoDG3 ⟨71⟩ = true ∧
    entregaActasEnPlazoDG3 ⟨72⟩ = true ∧
    entregaActasEnPlazoDG3 ⟨73⟩ = false ∧
    facturaElectronicaIniciaComputoDG4 true true true = true ∧
    reglamentoEnPlazoDTU ⟨89⟩ = true ∧
    reglamentoEnPlazoDTU ⟨90⟩ = true ∧
    reglamentoEnPlazoDTU ⟨91⟩ = false ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes
