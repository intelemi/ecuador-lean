import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_PresentacionYControlDeLasDeclaraciones

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley para la Presentación y Control de las Declaraciones Patrimoniales Juradas**
(R.O. 729, Suplemento, 08-04-2016; vigencia 01-01-2017; incluye Art. 10.1 agregado por R.O. 610, 29-07-2024; 22/22 unidades).
-/

namespace LeyesEc.Fase7B.NivelB.LO_PresentacionYControlDeLasDeclaraciones

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (22/22 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-para-la-presentacion-y-control-de-las-declaraciones-patrimoniales-juradas"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 22
  , fechaVigenciaDesde := 20170101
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
  , "art-10-1"
  , "art-11"
  , "art-12"
  , "art-13"
  , "art-14"
  , "art-15"
  , "art-16"
  , "art-17"
  , "art-18"
  , "art-19"
  , "disposicion-general-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive RegimenDeclaranteArt3 where
  | servidorPublicoGeneral
  | fuerzaPublicaOControl
  | terceroVinculado (gravesIndiciosTestaferrismo : Bool)
  | particularSinVinculo
  deriving DecidableEq, Repr, BEq

inductive EventoDeclaracionArt3 where
  | inicioGestion
  | finGestion
  | actualizacionPeriodica (aniosDesdeUltima : Anios)
  | previoAscenso
  | retiro
  | requerimientoContralor
  deriving DecidableEq, Repr, BEq

inductive TipoBienArt10y11 where
  | menajeHogar
  | joyasArteSemovientes
  | inmueble
  | accionCotizadaBolsa
  | accionNoCotizada
  | fondoCesantiaIESS
  | fondoComplementarioOtro
  deriving DecidableEq, Repr, BEq

inductive DerechoRealArt10 where
  | propiedadPlena
  | usufructoUsoHabitacion
  | nudaPropiedad
  deriving DecidableEq, Repr, BEq

inductive SolicitanteAccesoExamenArt16 where
  | publicoGeneral
  | personaInvestigada
  | abogadoPatrocinador
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraTestaferrismoArt3y15 : FormalisationBoundary :=
  { unidadId := "art-3"
  , conceptoIndeterminado :=
      "Graves indicios de testaferrismo que habilitan requerir declaración a terceros y extender el examen especial"
  , motivoAbstencion :=
      "La gravedad de los indicios de testaferrismo exige valoración probatoria motivada en sede de control gubernamental, no reducible a una cota aritmética."
  , autoridadInterprete :=
      "Contraloría General del Estado"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2: Ámbito obligatorio (sector público)
def sujetoObligadoArt2 (prestaServiciosOEjercerCargoSectorPublico : Bool) : Bool :=
  prestaServiciosOEjercerCargoSectorPublico

-- Art. 3: Frecuencia cada 2 años, ascensos/retiro fuerza pública y requerimiento extraordinario
def periodicidadActualizacionAniosArt3 : Anios := ⟨2⟩

def obligacionDeclararArt3 (reg : RegimenDeclaranteArt3) (ev : EventoDeclaracionArt3) : Bool :=
  match reg with
  | .particularSinVinculo => false
  | .terceroVinculado gravesIndicios =>
      gravesIndicios && (ev == .requerimientoContralor)
  | .servidorPublicoGeneral =>
      match ev with
      | .inicioGestion => true
      | .finGestion => true
      | .actualizacionPeriodica anios => decide (anios.valor ≥ periodicidadActualizacionAniosArt3.valor)
      | .requerimientoContralor => true
      | .previoAscenso => false
      | .retiro => false
  | .fuerzaPublicaOControl =>
      match ev with
      | .inicioGestion => true
      | .finGestion => true
      | .actualizacionPeriodica anios => decide (anios.valor ≥ periodicidadActualizacionAniosArt3.valor)
      | .previoAscenso => true
      | .retiro => true
      | .requerimientoContralor => true

-- Art. 4: Requisito previo para posesión; falta al inicio -> anulación + cese + remoción UATH; extemporánea no convalida
structure ConsecuenciasOmisionInicioArt4 where
  anulacionInmediataNombramiento : Bool
  ceseFuncionesObligado : Bool
  remocionDirectorUATH : Bool
  convalidablePorPresentacionExtemporanea : Bool
  deriving DecidableEq, Repr, BEq

def evaluarPosesionArt4 (presentoConstanciaAntesPosesion presentoExtemporaneamente : Bool) :
    Bool × ConsecuenciasOmisionInicioArt4 :=
  if presentoConstanciaAntesPosesion then
    (true, ⟨false, false, false, false⟩)
  else
    let _ := presentoExtemporaneamente
    (false, ⟨true, true, true, false⟩)

-- Art. 5: Fin de gestión en 20 días siguientes; indicios enriquecimiento ilícito -> Fiscalía
def plazoFinGestionDiasArt5 : Dias := ⟨20⟩

def finGestionEnTerminoArt5 (diasDesdeCese : Dias) : Bool :=
  decide (diasDesdeCese.valor ≤ plazoFinGestionDiasArt5.valor)

def remitirAFiscaliaArt5 (indiciosEnriquecimientoIlicito : Bool) : Bool :=
  indiciosEnriquecimientoIlicito

-- Art. 6 y Art. 8: Verificación UATH y CNE previa a posesión
def procedePosesionVerificadaArt6y8 (esEleccionPopular tieneConstanciaCGE : Bool)
    (verificoUATH verificoCNE : Bool) : Bool :=
  tieneConstanciaCGE && (if esEleccionPopular then verificoCNE else verificoUATH)

-- Art. 7: Remisión UATH a CGE en los 10 primeros días de cada mes
def plazoMensualRemisionUATHArt7 : Dias := ⟨10⟩

def remisionMensualUATHEnPlazoArt7 (diaDelMes : Dias) : Bool :=
  decide (1 ≤ diaDelMes.valor && diaDelMes.valor ≤ plazoMensualRemisionUATHArt7.valor)

def constituyeFaltaGraveLOSEPArt7 (remitioEnPlazo : Bool) : Bool :=
  !remitioEnPlazo

-- Art. 9: Patrimonio = activos - pasivos; subsanación en 10 días
def plazoSubsanacionDiasArt9 : Dias := ⟨10⟩

def patrimonioNetoCentavosArt9 (activos pasivos : CentavosUSD) : Int :=
  (activos.valor : Int) - (pasivos.valor : Int)

def subsanacionEnPlazoArt9 (diasDesdeRequerimiento : Dias) : Bool :=
  decide (diasDesdeRequerimiento.valor ≤ plazoSubsanacionDiasArt9.valor)

def procedeSancionPecuniariaLOSEPArt9 (huboErroresOOmitidos subsanoEnPlazo : Bool) : Bool :=
  huboErroresOOmitidos && !subsanoEnPlazo

-- Art. 10: Valoración usufructo 60% y nuda propiedad 40%; exclusión Fondo Cesantía IESS
def bpsUsufructoArt10 : PuntosBase := ⟨6000⟩
def bpsNudaPropiedadArt10 : PuntosBase := ⟨4000⟩

def valorDerechoRealArt10 (valorBien : CentavosUSD) (derecho : DerechoRealArt10) : CentavosUSD :=
  match derecho with
  | .propiedadPlena => valorBien
  | .usufructoUsoHabitacion => ⟨aplicarPuntosBase valorBien.valor bpsUsufructoArt10⟩
  | .nudaPropiedad => ⟨aplicarPuntosBase valorBien.valor bpsNudaPropiedadArt10⟩

def debeDeclararFondoArt10 (b : TipoBienArt10y11) : Bool :=
  match b with
  | .fondoCesantiaIESS => false
  | _ => true

-- Art. 10.1: Información adicional PEP (5 literales)
structure RequisitosPEPArt10_1 where
  posicionesFueraFuncionPublica : Bool
  fuentesIngresosAdicionales : Bool
  remuneracionCargoPublico : Bool
  beneficiarioFinal : Bool
  derechosRepresentacion : Bool
  deriving DecidableEq, Repr, BEq

def declaracionPEPCompletaArt10_1 (esPEP : Bool) (r : RequisitosPEPArt10_1) : Bool :=
  if !esPEP then true
  else
    r.posicionesFueraFuncionPublica && r.fuentesIngresosAdicionales &&
    r.remuneracionCargoPublico && r.beneficiarioFinal && r.derechosRepresentacion

-- Art. 11: Umbral > 3 SBU para menaje/joyas/arte/semovientes; pisos mínimos inmueble (catastro) y no cotizadas (VPP)
def umbralMueblesSBUArt11 : SBU := ⟨3⟩

def bienMuebleDeclarableArt11 (tipo : TipoBienArt10y11) (valorSBU : SBU) : Bool :=
  match tipo with
  | .menajeHogar => decide (valorSBU.cantidad > umbralMueblesSBUArt11.cantidad)
  | .joyasArteSemovientes => decide (valorSBU.cantidad > umbralMueblesSBUArt11.cantidad)
  | .fondoCesantiaIESS => false
  | _ => true

def valorDeclarableInmuebleArt11 (valorComercial avaluoCatastral : CentavosUSD) : CentavosUSD :=
  ⟨max valorComercial.valor avaluoCatastral.valor⟩

def valorDeclarableAccionNoCotizadaArt11 (valorComercial vpp : CentavosUSD) : CentavosUSD :=
  ⟨max valorComercial.valor vpp.valor⟩

-- Art. 12, 13, 14: Consignación LOSEP, formulario electrónico CGE y documento público
def formularioElectronicoValidoArt12a14 (incluyeLOSEPArts5y19 otorgadoEnLineaWebCGE : Bool) : Bool :=
  incluyeLOSEPArts5y19 && otorgadoEnLineaWebCGE

-- Art. 15: Confrontación CGE (45 días + 45 días si bienes en exterior) y extensión grado 4 consanguinidad / 2 afinidad
def plazoPronunciamientoBaseArt15 : Dias := ⟨45⟩
def ampliacionExteriorArt15 : Dias := ⟨45⟩
def maxGradoConsanguinidadArt15 : Nat := 4
def maxGradoAfinidadArt15 : Nat := 2

def plazoPronunciamientoCGEArt15 (bienesEnExterior solicitudAmpliacion : Bool) : Dias :=
  if bienesEnExterior && solicitudAmpliacion then
    ⟨plazoPronunciamientoBaseArt15.valor + ampliacionExteriorArt15.valor⟩
  else plazoPronunciamientoBaseArt15

def pronunciamientoEnPlazoArt15 (diasDesdeNotificacion : Dias)
    (bienesEnExterior solicitudAmpliacion : Bool) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ (plazoPronunciamientoCGEArt15 bienesEnExterior solicitudAmpliacion).valor)

def examenExtensibleAParienteArt15 (esConsanguinidad : Bool) (grado : Nat) : Bool :=
  if esConsanguinidad then decide (1 ≤ grado && grado ≤ maxGradoConsanguinidadArt15)
  else decide (1 ≤ grado && grado ≤ maxGradoAfinidadArt15)

-- Art. 16: Publicidad de declaración vs reserva de examen (pierde reserva si Fiscalía inicia instrucción)
def accesoInformacionExamenArt16 (esDeclaracionPublica : Bool)
    (solicitante : SolicitanteAccesoExamenArt16) (fiscaliaInicioInstruccion : Bool) : Bool :=
  if esDeclaracionPublica then true
  else if fiscaliaInicioInstruccion then true
  else
    match solicitante with
    | .personaInvestigada => true
    | .abogadoPatrocinador => true
    | .publicoGeneral => false

-- Art. 17: Inoponibilidad del sigilo/reserva COMF
def sigiloBancarioOponibleEnControlArt17 (esControlArts13a15 : Bool) : Bool :=
  !esControlArts13a15

-- Art. 18: Caducidad facultad CGE conforme LOCGE (usando primitiva de Comun)
def caducidadControlCGEArt18 (diasInactividad limiteLOCGE : Dias) (interrumpida : Bool) : EstadoPlazoProcesal :=
  evaluarCaducidadProcesal diasInactividad limiteLOCGE interrumpida

-- Art. 19: Competencia Contralor General del Estado para absolver consultas
def autoridadAbsuelveConsultasEsContralorArt19 (resuelveContralor : Bool) : Bool :=
  resuelveContralor

-- Disposición General Única: Derogatoria Ley 2003-04
def ley2003_04DerogadaDGU (fechaConsulta : FechaCalendario) (fechaVigencia : FechaCalendario) : Bool :=
  fechaLe fechaVigencia fechaConsulta

-- Disposición Final Única: Vigencia exacta 1 de enero de 2017
def fechaVigenciaLeyDFU : FechaCalendario := ⟨2017, 1, 1⟩

def leyVigenteEnFechaDFU (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU fechaConsulta

-- ============================================================================
-- 5. Clasificación exhaustiva 22/22
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: regular y optimizar declaración, presentación, registro y control de declaraciones patrimoniales juradas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito subjetivo obligatorio: toda servidora y servidor del sector público a cualquier título."
    , funcionesAsociadas := ["sujetoObligadoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Obligación al inicio, fin de gestión, actualización cada 2 años, ascensos/retiro fuerza pública y terceros por graves indicios de testaferrismo."
    , funcionesAsociadas := ["obligacionDeclararArt3", "fronteraTestaferrismoArt3y15"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Requisito previo para posesión; omisión produce anulación, cese y remoción del jefe UATH sin convalidación extemporánea."
    , funcionesAsociadas := ["evaluarPosesionArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Presentación en término de 20 días tras finalizar gestión; indicios de enriquecimiento ilícito a Fiscalía."
    , funcionesAsociadas := ["finGestionEnTerminoArt5", "remitirAFiscaliaArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Verificación UATH previa a la posesión y seguimiento periódico cada 2 años y fin de gestión."
    , funcionesAsociadas := ["procedePosesionVerificadaArt6y8"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Remisión mensual UATH a CGE en los 10 primeros días de cada mes; incumplimiento constituye falta grave LOSEP."
    , funcionesAsociadas := ["remisionMensualUATHEnPlazoArt7", "constituyeFaltaGraveLOSEPArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Exigencia previa por el CNE o delegaciones provinciales para servidores de elección popular."
    , funcionesAsociadas := ["procedePosesionVerificadaArt6y8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Patrimonio = activos - pasivos; levantamiento de sigilo; subsanación en 10 días y sanción pecuniaria LOSEP por omisión."
    , funcionesAsociadas := ["patrimonioNetoCentavosArt9", "subsanacionEnPlazoArt9", "procedeSancionPecuniariaLOSEPArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_derrotable
    , resumen := "Detalle patrimonial: usufructo 60% y nuda propiedad 40%; excepción del Fondo de Cesantía del IESS."
    , funcionesAsociadas := ["valorDerechoRealArt10", "debeDeclararFondoArt10"] }
  , { unidadId := "art-10-1"
    , categoria := .regla_determinista
    , resumen := "Requisitos adicionales obligatorios para Personas Expuestas Políticamente (PEP) en cargos de jerarquía."
    , funcionesAsociadas := ["declaracionPEPCompletaArt10_1"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Valoración: menaje/joyas/arte/semovientes declarables si superan 3 SBU; pisos mínimos avalúo catastral y VPP."
    , funcionesAsociadas := ["bienMuebleDeclarableArt11", "valorDeclarableInmuebleArt11", "valorDeclarableAccionNoCotizadaArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Consignación obligatoria de autorizaciones y declaraciones de los Arts. 5 lit. g y 19 de la LOSEP."
    , funcionesAsociadas := ["formularioElectronicoValidoArt12a14"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Ingreso mediante formulario electrónico de declaración patrimonial jurada en el sitio web de la CGE."
    , funcionesAsociadas := ["formularioElectronicoValidoArt12a14"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Validez como documento público electrónico ante el Contralor General y constancia web."
    , funcionesAsociadas := ["formularioElectronicoValidoArt12a14"] }
  , { unidadId := "art-15"
    , categoria := .regla_mixta
    , resumen := "Confrontación CGE: 45 días (+45 días bienes en exterior) y extensión a parientes hasta 4.º grado consanguinidad y 2.º afinidad."
    , funcionesAsociadas := ["plazoPronunciamientoCGEArt15", "pronunciamientoEnPlazoArt15", "examenExtensibleAParienteArt15", "fronteraTestaferrismoArt3y15"] }
  , { unidadId := "art-16"
    , categoria := .regla_derrotable
    , resumen := "Declaraciones públicas vs. reserva del examen especial, levantada para investigado/abogado o al iniciar instrucción fiscal."
    , funcionesAsociadas := ["accesoInformacionExamenArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Inoponibilidad del sigilo y reserva del Código Orgánico Monetario y Financiero frente al control de Arts. 13-15."
    , funcionesAsociadas := ["sigiloBancarioOponibleEnControlArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Caducidad de la facultad examinadora de la CGE en los plazos de su ley orgánica."
    , funcionesAsociadas := ["caducidadControlCGEArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Competencia del Contralor General del Estado para resolver consultas y aclaraciones."
    , funcionesAsociadas := ["autoridadAbsuelveConsultasEsContralorArt19"] }
  , { unidadId := "disposicion-general-unica"
    , categoria := .regla_determinista
    , resumen := "Derogatoria expresa de la Ley No. 2003-04 (R.O. 83 de 16-05-2003)."
    , funcionesAsociadas := ["ley2003_04DerogadaDGU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia fija a partir del 1 de enero de 2017."
    , funcionesAsociadas := ["leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_extemporanea_nunca_convalida_art4 :
    ∀ (extemp : Bool),
      (evaluarPosesionArt4 false extemp).1 = false ∧
      (evaluarPosesionArt4 false extemp).2.anulacionInmediataNombramiento = true ∧
      (evaluarPosesionArt4 false extemp).2.convalidablePorPresentacionExtemporanea = false := by
  intro extemp
  simp [evaluarPosesionArt4]

theorem thm_usufructo_mas_nuda_acotado_art10 :
    ∀ (v : CentavosUSD),
      (valorDerechoRealArt10 v .usufructoUsoHabitacion).valor +
      (valorDerechoRealArt10 v .nudaPropiedad).valor ≤ v.valor := by
  intro v
  unfold valorDerechoRealArt10 aplicarPuntosBase bpsUsufructoArt10 bpsNudaPropiedadArt10
  dsimp
  omega

theorem thm_inmueble_nunca_inferior_catastro_art11 :
    ∀ (com cat : CentavosUSD),
      cat.valor ≤ (valorDeclarableInmuebleArt11 com cat).valor ∧
      com.valor ≤ (valorDeclarableInmuebleArt11 com cat).valor := by
  intro com cat
  unfold valorDeclarableInmuebleArt11
  dsimp
  omega

theorem thm_plazo_confrontacion_art15_acotado :
    ∀ (ext sol : Bool),
      45 ≤ (plazoPronunciamientoCGEArt15 ext sol).valor ∧
      (plazoPronunciamientoCGEArt15 ext sol).valor ≤ 90 := by
  intro ext sol
  unfold plazoPronunciamientoCGEArt15 plazoPronunciamientoBaseArt15 ampliacionExteriorArt15
  split <;> dsimp <;> omega

theorem thm_investigado_y_abogado_siempre_acceden_art16 :
    ∀ (pub inst : Bool),
      accesoInformacionExamenArt16 pub .personaInvestigada inst = true ∧
      accesoInformacionExamenArt16 pub .abogadoPatrocinador inst = true := by
  intro pub inst
  cases pub <;> cases inst <;> decide

theorem thm_caducidad_interrumpida_no_caduca_art18 :
    ∀ (d lim : Dias),
      caducidadControlCGEArt18 d lim true = .enTermino := by
  intro d lim
  exact evaluarCaducidadProcesal_interrumpida_no_caduca d lim

theorem thm_particular_sin_vinculo_no_obligado_art3 :
    ∀ (ev : EventoDeclaracionArt3),
      obligacionDeclararArt3 .particularSinVinculo ev = false := by
  intro ev
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2, 3 (periodicidad 1/2/3 años), 4, 5 (19/20/21 días), 6, 7 (0/1/10/11 días), 8
    sujetoObligadoArt2 true = true ∧
    obligacionDeclararArt3 .servidorPublicoGeneral (.actualizacionPeriodica ⟨1⟩) = false ∧
    obligacionDeclararArt3 .servidorPublicoGeneral (.actualizacionPeriodica ⟨2⟩) = true ∧
    obligacionDeclararArt3 .servidorPublicoGeneral (.actualizacionPeriodica ⟨3⟩) = true ∧
    obligacionDeclararArt3 .fuerzaPublicaOControl .previoAscenso = true ∧
    obligacionDeclararArt3 (.terceroVinculado true) .requerimientoContralor = true ∧
    (evaluarPosesionArt4 true false).1 = true ∧
    finGestionEnTerminoArt5 ⟨19⟩ = true ∧
    finGestionEnTerminoArt5 ⟨20⟩ = true ∧
    finGestionEnTerminoArt5 ⟨21⟩ = false ∧
    remitirAFiscaliaArt5 true = true ∧
    procedePosesionVerificadaArt6y8 true true false true = true ∧
    remisionMensualUATHEnPlazoArt7 ⟨0⟩ = false ∧
    remisionMensualUATHEnPlazoArt7 ⟨1⟩ = true ∧
    remisionMensualUATHEnPlazoArt7 ⟨10⟩ = true ∧
    remisionMensualUATHEnPlazoArt7 ⟨11⟩ = false ∧
    constituyeFaltaGraveLOSEPArt7 false = true ∧
    -- Art. 9 (9/10/11 días), 10 (60%/40%), 10.1, 11 (2/3/4 SBU)
    patrimonioNetoCentavosArt9 ⟨5000⟩ ⟨1200⟩ = 3800 ∧
    subsanacionEnPlazoArt9 ⟨9⟩ = true ∧
    subsanacionEnPlazoArt9 ⟨10⟩ = true ∧
    subsanacionEnPlazoArt9 ⟨11⟩ = false ∧
    procedeSancionPecuniariaLOSEPArt9 true false = true ∧
    valorDerechoRealArt10 ⟨10000⟩ .usufructoUsoHabitacion = ⟨6000⟩ ∧
    valorDerechoRealArt10 ⟨10000⟩ .nudaPropiedad = ⟨4000⟩ ∧
    debeDeclararFondoArt10 .fondoCesantiaIESS = false ∧
    debeDeclararFondoArt10 .fondoComplementarioOtro = true ∧
    declaracionPEPCompletaArt10_1 true ⟨true, true, true, true, true⟩ = true ∧
    declaracionPEPCompletaArt10_1 true ⟨true, true, true, false, true⟩ = false ∧
    bienMuebleDeclarableArt11 .menajeHogar ⟨2⟩ = false ∧
    bienMuebleDeclarableArt11 .menajeHogar ⟨3⟩ = false ∧
    bienMuebleDeclarableArt11 .menajeHogar ⟨4⟩ = true ∧
    bienMuebleDeclarableArt11 .joyasArteSemovientes ⟨3⟩ = false ∧
    bienMuebleDeclarableArt11 .joyasArteSemovientes ⟨4⟩ = true ∧
    valorDeclarableInmuebleArt11 ⟨8000⟩ ⟨10000⟩ = ⟨10000⟩ ∧
    valorDeclarableAccionNoCotizadaArt11 ⟨5000⟩ ⟨7000⟩ = ⟨7000⟩ ∧
    -- Art. 12-19, DGU, DFU (45/46, 89/90/91, grados 0/1/2/3/4/5)
    formularioElectronicoValidoArt12a14 true true = true ∧
    pronunciamientoEnPlazoArt15 ⟨45⟩ false false = true ∧
    pronunciamientoEnPlazoArt15 ⟨46⟩ false false = false ∧
    pronunciamientoEnPlazoArt15 ⟨90⟩ true true = true ∧
    pronunciamientoEnPlazoArt15 ⟨91⟩ true true = false ∧
    examenExtensibleAParienteArt15 true 0 = false ∧
    examenExtensibleAParienteArt15 true 1 = true ∧
    examenExtensibleAParienteArt15 true 4 = true ∧
    examenExtensibleAParienteArt15 true 5 = false ∧
    examenExtensibleAParienteArt15 false 0 = false ∧
    examenExtensibleAParienteArt15 false 1 = true ∧
    examenExtensibleAParienteArt15 false 2 = true ∧
    examenExtensibleAParienteArt15 false 3 = false ∧
    accesoInformacionExamenArt16 false .publicoGeneral false = false ∧
    accesoInformacionExamenArt16 false .publicoGeneral true = true ∧
    sigiloBancarioOponibleEnControlArt17 true = false ∧
    caducidadControlCGEArt18 ⟨100⟩ ⟨100⟩ false = .caducado ∧
    autoridadAbsuelveConsultasEsContralorArt19 true = true ∧
    ley2003_04DerogadaDGU ⟨2017, 1, 1⟩ fechaVigenciaLeyDFU = true ∧
    leyVigenteEnFechaDFU ⟨2016, 12, 31⟩ = false ∧
    leyVigenteEnFechaDFU ⟨2017, 1, 1⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_PresentacionYControlDeLasDeclaraciones
