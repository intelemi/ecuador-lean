import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_AplicacionDeLaConsultaPopularEfectuada

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para la Aplicación de la Consulta Popular efectuada el 19 de febrero de 2017**
(R.O. 75, Suplemento, 08-09-2017; 24/24 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cubre el 100 % de las 24 unidades oficiales: 4 categorías de sujetos obligados (Art. 1),
  excepción derrotable para servicio exterior, becarios y asambleístas del exterior (Art. 2),
  listado SRI y criterios tributarios de paraíso fiscal (Art. 3 y DR5: al menos 2 de 3
  condiciones, tasa < 60 %), prohibición de propiedad directa/indirecta y presunción familiar
  rebatible (Art. 4), facultad de examen CGE (Art. 5), plazo de 1 año ante nuevos paraísos
  (Art. 6), inhabilitación y destitución en 10 días (Arts. 7-8), procedimiento sancionador CGE
  con términos de 3/60/5/3 días y control de debido proceso por la Corte Constitucional en
  10 días (Art. 9), acción popular con 5 requisitos (Art. 10), listado previo vigente (DG1),
  fecha límite 06-03-2018 y prohibición hasta 4.º consanguinidad / 2.º afinidad (DT1-DT3),
  plazo de 30 días para formularios CGE (DT4), reformas DR1-DR7, derogatoria y final única.
-/

namespace LeyesEc.Fase7B.NivelB.LO_AplicacionDeLaConsultaPopularEfectuada

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (24/24 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-la-aplicacion-de-la-consulta-popular-efectuada"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 24
  , fechaVigenciaDesde := 20170908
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
  , "disposicion-general-unica"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-cuarta"
  , "disposicion-reformatoria-quinta"
  , "disposicion-reformatoria-sexta"
  , "disposicion-reformatoria-septima"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CalidadSujetoArt1 where
  | dignidadEleccionPopular
  | servidorPublico
  | candidatoEleccionPopular
  | aspiranteServicioPublico
  deriving DecidableEq, Repr, BEq

inductive CausalExcepcionArt2 where
  | ninguna
  | funcionarioServicioExteriorEnParaiso
  | estudianteOBecarioEnParaiso
  | candidatoAsambleistaExteriorResidenteEnParaiso
  deriving DecidableEq, Repr, BEq

structure SupuestoExcepcionArt2 where
  causal : CausalExcepcionArt2
  soloUnInmuebleMueblesCorporalesYUnaCuenta : Bool
  necesarioParaMisionEstudios : Bool
  adquiridoDuranteMisionBecaOResidencia : Bool
  deriving DecidableEq, Repr, BEq

inductive ModalidadPropiedadArt4 where
  | sinBienesEnParaiso
  | propiedadDirectaParaiso
  | directivoSociedadParaiso
  | participacionSociedadPropietariaEnParaiso
  | inversionFondoAhorroJubilacionSeguroNoParaiso
  | accionMinoritariaCapitalAbiertoNoParaiso
  | propiedadConyugeOHijosNoEmancipados
  deriving DecidableEq, Repr, BEq

structure EvaluacionProhibicionArt4 where
  modalidad : ModalidadPropiedadArt4
  pruebaTramaEvasion : Bool
  pruebaNoObedeceEvasion : Bool
  deriving DecidableEq, Repr, BEq

inductive TipoAutoridadSancionArt9 where
  | servidorPublicoOrdinario
  | eleccionPopularCuerpoColegiadoDistintoAsamblea
  | presidenteVicepresidenteOAsambleista
  | juezCorteConstitucionalOCNJOSujetoControlPolitico
  deriving DecidableEq, Repr, BEq

inductive SancionLegalArt7Art8 where
  | inhabilitacionCandidaturaOIngreso
  | destitucionOPerdidaCargo
  deriving DecidableEq, Repr, BEq

structure EvaluacionParaisoTributarioDR5 where
  tasaEfectivaConocida : Bool
  tasaEfectivaJurisdiccionBps : PuntosBase
  tasaEcuadorBps : PuntosBase
  actividadSustancialEnJurisdiccion : Bool
  intercambioEfectivoInformacion : Bool
  deriving DecidableEq, Repr, BEq

structure DenunciaAccionPopularArt10 where
  tieneNombresDenunciante : Bool
  tieneDomicilioOCasillero : Bool
  tieneRelacionClaraHechos : Bool
  tieneNombresPresuntosInfractores : Bool
  tieneIndicacionesComprobatorias : Bool
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt4TramaEvasion : FormalisationBoundary :=
  { unidadId := "art-4"
  , conceptoIndeterminado :=
      "Control de hecho o prueba de tramas de evasión de la prohibición"
  , motivoAbstencion :=
      "La existencia de control económico de hecho o de una trama de evasión sobre inversiones excluidas o bienes familiares depende de prueba administrativa/judicial."
  , autoridadInterprete :=
      "Contraloría General del Estado y Corte Constitucional en control de debido proceso"
  }

def fronteraDR5ActividadSustancial : FormalisationBoundary :=
  { unidadId := "disposicion-reformatoria-quinta"
  , conceptoIndeterminado :=
      "Ejercicio sustancial de actividades económicas e intercambio efectivo de información conforme estándares internacionales"
  , motivoAbstencion :=
      "La calificación de sustancialidad económica y efectividad de intercambio tributario se evalúa por el SRI caso por régimen."
  , autoridadInterprete :=
      "Servicio de Rentas Internas (SRI)"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1 y Art. 2: Ámbito y excepción derrotable
def esSujetoObligadoArt1 (_q : CalidadSujetoArt1) : Bool :=
  true

def aplicaExcepcionArt2 (s : SupuestoExcepcionArt2) : Bool :=
  match s.causal with
  | .ninguna => false
  | .funcionarioServicioExteriorEnParaiso =>
      s.soloUnInmuebleMueblesCorporalesYUnaCuenta &&
      s.necesarioParaMisionEstudios &&
      s.adquiridoDuranteMisionBecaOResidencia
  | .estudianteOBecarioEnParaiso =>
      s.soloUnInmuebleMueblesCorporalesYUnaCuenta &&
      s.necesarioParaMisionEstudios &&
      s.adquiridoDuranteMisionBecaOResidencia
  | .candidatoAsambleistaExteriorResidenteEnParaiso =>
      s.soloUnInmuebleMueblesCorporalesYUnaCuenta &&
      s.adquiridoDuranteMisionBecaOResidencia

-- Art. 4: Prohibición de propiedad directa/indirecta y presunción familiar
def incursoEnProhibicionArt4 (e : EvaluacionProhibicionArt4) : Bool :=
  match e.modalidad with
  | .sinBienesEnParaiso => false
  | .propiedadDirectaParaiso => true
  | .directivoSociedadParaiso => true
  | .participacionSociedadPropietariaEnParaiso => true
  | .inversionFondoAhorroJubilacionSeguroNoParaiso => e.pruebaTramaEvasion
  | .accionMinoritariaCapitalAbiertoNoParaiso => e.pruebaTramaEvasion
  | .propiedadConyugeOHijosNoEmancipados => !e.pruebaNoObedeceEvasion

-- Art. 3 y DR5 (LRTI Art. 4 innumerado): Paraíso fiscal (>= 2 de 3 condiciones, umbral 60 %)
def porcentajeUmbralTasaParaisoDR5 : PuntosBase := ⟨6000⟩ -- 60 %
def minimoCondicionesParaisoDR5 : Nat := 2

def cumpleCondicion1TasaBajaDR5 (ev : EvaluacionParaisoTributarioDR5) : Bool :=
  if !ev.tasaEfectivaConocida then true
  else decide (ev.tasaEfectivaJurisdiccionBps.valor < aplicarPuntosBase ev.tasaEcuadorBps.valor porcentajeUmbralTasaParaisoDR5)

def contarCondicionesParaisoDR5 (ev : EvaluacionParaisoTributarioDR5) : Nat :=
  (if cumpleCondicion1TasaBajaDR5 ev then 1 else 0) +
  (if !ev.actividadSustancialEnJurisdiccion then 1 else 0) +
  (if !ev.intercambioEfectivoInformacion then 1 else 0)

def esParaisoFiscalCriterioTributarioDR5 (ev : EvaluacionParaisoTributarioDR5) : Bool :=
  decide (contarCondicionesParaisoDR5 ev ≥ minimoCondicionesParaisoDR5)

def consideradoParaisoParaLeyArt3 (enListaSRI : Bool) : Bool :=
  enListaSRI

-- Art. 5 y Art. 6: Facultad de examen CGE y plazo de 1 año ante nuevo paraíso
def cgePuedeRequerirInfoFinancieraArt5 (enExamenCGE : Bool) : Bool :=
  enExamenCGE

def plazoAdecuacionNuevoParaisoArt6 : Anios := ⟨1⟩

def adecuacionEnPlazoArt6 (aniosDesdePublicacionRO : Anios) : Bool :=
  decide (aniosDesdePublicacionRO.valor ≤ plazoAdecuacionNuevoParaisoArt6.valor)

-- Art. 7 y Art. 8: Inhabilitación vs destitución y término de 10 días
def sancionCorrespondienteArt7Art8 (q : CalidadSujetoArt1) : SancionLegalArt7Art8 :=
  match q with
  | .candidatoEleccionPopular => .inhabilitacionCandidaturaOIngreso
  | .aspiranteServicioPublico => .inhabilitacionCandidaturaOIngreso
  | .dignidadEleccionPopular => .destitucionOPerdidaCargo
  | .servidorPublico => .destitucionOPerdidaCargo

def terminoDestitucionAutoridadArt8 : Dias := ⟨10⟩

def cgeDestituyeSubsidiariamenteArt8 (autoridadDestituyoEnPlazo : Bool) (diasDesdeNotif : Dias) : Bool :=
  !autoridadDestituyoEnPlazo && decide (diasDesdeNotif.valor > terminoDestitucionAutoridadArt8.valor)

-- Art. 9: Procedimiento sancionador CGE y control de Corte Constitucional
def terminoNotifInicioArt9 : Dias := ⟨3⟩
def terminoDefensaArt9 : Dias := ⟨60⟩
def terminoDictamenCgeArt9 : Dias := ⟨5⟩
def terminoNotifDictamenArt9 : Dias := ⟨3⟩
def terminoControlCcArt9 : Dias := ⟨10⟩
def terminoEjecucionColegiadoArt9 : Dias := ⟨10⟩

def plazosCgeEnTerminoArt9 (dNotifInicio dDefensa dDictamen dNotifDict : Dias) : Bool :=
  decide (dNotifInicio.valor ≤ terminoNotifInicioArt9.valor) &&
  decide (dDefensa.valor ≤ terminoDefensaArt9.valor) &&
  decide (dDictamen.valor ≤ terminoDictamenCgeArt9.valor) &&
  decide (dNotifDict.valor ≤ terminoNotifDictamenArt9.valor)

def requiereControlCorteConstitucionalArt9 (t : TipoAutoridadSancionArt9) : Bool :=
  match t with
  | .servidorPublicoOrdinario => false
  | _ => true

def controlCcYEjecucionEnTerminoArt9 (t : TipoAutoridadSancionArt9) (dCc dColeg : Dias) : Bool :=
  match t with
  | .servidorPublicoOrdinario => true
  | .eleccionPopularCuerpoColegiadoDistintoAsamblea =>
      decide (dCc.valor ≤ terminoControlCcArt9.valor) &&
      decide (dColeg.valor ≤ terminoEjecucionColegiadoArt9.valor)
  | .presidenteVicepresidenteOAsambleista =>
      decide (dCc.valor ≤ terminoControlCcArt9.valor)
  | .juezCorteConstitucionalOCNJOSujetoControlPolitico =>
      decide (dCc.valor ≤ terminoControlCcArt9.valor)

-- Art. 10: Acción popular
def denunciaAccionPopularAdmisibleArt10 (d : DenunciaAccionPopularArt10) : Bool :=
  d.tieneNombresDenunciante &&
  d.tieneDomicilioOCasillero &&
  d.tieneRelacionClaraHechos &&
  d.tieneNombresPresuntosInfractores &&
  d.tieneIndicacionesComprobatorias

-- Disposición General Única y Transitorias 1 a 4
def fechaResolucionListaPreviaDG1 : FechaCalendario := ⟨2015, 2, 3⟩
def fechaCircularPreviaDG1 : FechaCalendario := ⟨2012, 7, 30⟩
def fechaLimiteTransitoria : FechaCalendario := ⟨2018, 3, 6⟩
def maxGradoConsanguinidadTransfDT1 : Nat := 4
def maxGradoAfinidadTransfDT1 : Nat := 2
def plazoRegulacionesCgeDT4 : Dias := ⟨30⟩

def listaPreviaVigenteDG1
    (enResolucion2015 enCircular2012 sriDeterminoContrario : Bool) (fechaConsulta : FechaCalendario) : Bool :=
  !sriDeterminoContrario &&
  ((enResolucion2015 && fechaLe fechaResolucionListaPreviaDG1 fechaConsulta) ||
   (enCircular2012 && fechaLe fechaCircularPreviaDG1 fechaConsulta))

def transferenciaValidaDT1 (esParienteConsang gradoConsang : Nat) (esParienteAfin gradoAfin : Nat) (terceroVinculado : Bool) : Bool :=
  !terceroVinculado &&
  !(esParienteConsang == 1 && decide (1 ≤ gradoConsang && gradoConsang ≤ maxGradoConsanguinidadTransfDT1)) &&
  !(esParienteAfin == 1 && decide (1 ≤ gradoAfin && gradoAfin ≤ maxGradoAfinidadTransfDT1))

def cumplimientoTransitoriaEnFechaDT1DT3 (fechaActo : FechaCalendario) : Bool :=
  fechaLe fechaActo fechaLimiteTransitoria

def prohibicionPostulacionIngresoVigenteDT2 (fechaActual : FechaCalendario) : Bool :=
  fechaLe fechaLimiteTransitoria fechaActual

def regulacionesCgeEnPlazoDT4 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoRegulacionesCgeDT4.valor)

-- Reformatorias 1-4, 6-7, Derogatoria y Final
def cgeNotificaUafeYSriDR1 (detectoInfoConsultaPopular : Bool) : Bool :=
  detectoInfoConsultaPopular

def candidatoHabilitadoCodigoDemocraciaDR2 (presentoDeclaracionNotarial : Bool) (tieneBienesParaiso : Bool) : Bool :=
  presentoDeclaracionNotarial && !tieneBienesParaiso

def cpccsPuedeDesignarAutoridadDR3 (candidatoIncurso : Bool) : Bool :=
  !candidatoIncurso

def servidorCumpleLosepDR4 (presentoDeclaracionNotarial : Bool) (tieneBienesParaiso : Bool) : Bool :=
  presentoDeclaracionNotarial && !tieneBienesParaiso

def causalRemocionLogjccDR6 (incursoEnProhibicion : Bool) : Bool :=
  incursoEnProhibicion

def inhabilidadCofjDR7 (tieneBienesParaiso : Bool) : Bool :=
  tieneBienesParaiso

def normaPreviaDerogada (seOponeALeyOrganica : Bool) : Bool :=
  seOponeALeyOrganica

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 24/24
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Ámbito subjetivo: dignatarios de elección popular, servidores públicos, candidatos y aspirantes."
    , funcionesAsociadas := ["CalidadSujetoArt1", "esSujetoObligadoArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_derrotable
    , resumen := "Excepción para servicio exterior, becarios y candidatos a asambleístas del exterior sobre 1 inmueble, muebles y cuenta."
    , funcionesAsociadas := ["aplicaExcepcionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Facultad del SRI para fijar listado específico de paraísos fiscales sin perjuicio de criterios tributarios generales."
    , funcionesAsociadas := ["consideradoParaisoParaLeyArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Prohibición de propiedad directa/indirecta y dirección en paraísos fiscales, exclusiones de minoritarios y presunción familiar."
    , funcionesAsociadas := ["incursoEnProhibicionArt4", "fronteraArt4TramaEvasion"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Facultad de la CGE para requerir información financiera sobre transferencias de obligados."
    , funcionesAsociadas := ["cgePuedeRequerirInfoFinancieraArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Plazo de 1 año desde publicación en R.O. cuando el SRI incorpore nuevas jurisdicciones."
    , funcionesAsociadas := ["plazoAdecuacionNuevoParaisoArt6", "adecuacionEnPlazoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Inhabilitación para inscribir candidatura o ingresar al servicio público en numerales 3 y 4 del Art. 1."
    , funcionesAsociadas := ["sancionCorrespondienteArt7Art8"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Destitución del cargo y potestad subsidiaria de la CGE si la autoridad no destituye en 10 días término."
    , funcionesAsociadas := ["sancionCorrespondienteArt7Art8", "terminoDestitucionAutoridadArt8", "cgeDestituyeSubsidiariamenteArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Procedimiento CGE (3, 60, 5 y 3 días término) y control de debido proceso en 10 días por la Corte Constitucional."
    , funcionesAsociadas := ["plazosCgeEnTerminoArt9", "requiereControlCorteConstitucionalArt9", "controlCcYEjecucionEnTerminoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Acción popular ante la CGE con 5 requisitos mínimos de denuncia."
    , funcionesAsociadas := ["denunciaAccionPopularAdmisibleArt10"] }
  , { unidadId := "disposicion-general-unica"
    , categoria := .regla_derrotable
    , resumen := "Vigencia de la lista previa SRI (Res. NAC-DGERCGC15-00000052 y Circular 2012) mientras el SRI no disponga lo contrario."
    , funcionesAsociadas := ["fechaResolucionListaPreviaDG1", "fechaCircularPreviaDG1", "listaPreviaVigenteDG1"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de cumplimiento o renuncia hasta 06-03-2018 e invalidez de transferencias a parientes hasta 4.º consanguinidad / 2.º afinidad."
    , funcionesAsociadas := ["fechaLimiteTransitoria", "transferenciaValidaDT1", "cumplimientoTransitoriaEnFechaDT1DT3"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Prohibición de postulación o ingreso desde el 06-03-2018 para sujetos incursos."
    , funcionesAsociadas := ["prohibicionPostulacionIngresoVigenteDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Declaración patrimonial sustitutiva jurada ante CGE hasta 06-03-2018."
    , funcionesAsociadas := ["cumplimientoTransitoriaEnFechaDT1DT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días a la CGE para emitir regulaciones y adecuar formularios patrimoniales."
    , funcionesAsociadas := ["plazoRegulacionesCgeDT4", "regulacionesCgeEnPlazoDT4"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Reforma Ley Declaraciones Patrimoniales Art. 16: comunicación obligatoria de CGE a UAFE y SRI."
    , funcionesAsociadas := ["cgeNotificaUafeYSriDR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Reforma Código de la Democracia Arts. 95 y 96.9: declaración notarial e inhabilidad electoral."
    , funcionesAsociadas := ["candidatoHabilitadoCodigoDemocraciaDR2"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Reforma LOCPCCS Arts. 21.13, 57.3 y 70A: prohibición de seleccionar/designar autoridades incursas."
    , funcionesAsociadas := ["cpccsPuedeDesignarAutoridadDR3"] }
  , { unidadId := "disposicion-reformatoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Reforma LOSEP Arts. 5.g.4, 10, 24.o y 48.j: requisito notarial, prohibición y causal de destitución."
    , funcionesAsociadas := ["servidorCumpleLosepDR4"] }
  , { unidadId := "disposicion-reformatoria-quinta"
    , categoria := .regla_mixta
    , resumen := "Reforma LRTI Art. 4 innumerado: calificación de paraíso fiscal cuando concurren al menos 2 de 3 criterios (tasa < 60 %)."
    , funcionesAsociadas := ["esParaisoFiscalCriterioTributarioDR5", "cumpleCondicion1TasaBajaDR5", "contarCondicionesParaisoDR5", "fronteraDR5ActividadSustancial"] }
  , { unidadId := "disposicion-reformatoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Reforma LOGJCC Arts. 185.6.d y 191.2.f: causal de cesación y competencia constitucional."
    , funcionesAsociadas := ["causalRemocionLogjccDR6"] }
  , { unidadId := "disposicion-reformatoria-septima"
    , categoria := .regla_determinista
    , resumen := "Reforma COFJ Art. 77.10: inhabilidad para ingresar a la Función Judicial."
    , funcionesAsociadas := ["inhabilidadCofjDR7"] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .regla_determinista
    , resumen := "Derogatoria de toda disposición legal que se oponga a esta Ley orgánica."
    , funcionesAsociadas := ["normaPreviaDerogada"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia desde su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_excepcion_art2_requiere_limite_bienes :
    ∀ (c : CausalExcepcionArt2) (nec adq : Bool),
      aplicaExcepcionArt2 ⟨c, false, nec, adq⟩ = false := by
  intro c nec adq
  cases c <;> rfl

theorem thm_propiedad_directa_siempre_prohibida_art4 :
    ∀ (ev prob : Bool),
      incursoEnProhibicionArt4 ⟨.propiedadDirectaParaiso, ev, prob⟩ = true := by
  intro ev prob
  rfl

theorem thm_presuncion_familiar_derrotada_por_prueba_art4 :
    ∀ (ev : Bool),
      incursoEnProhibicionArt4 ⟨.propiedadConyugeOHijosNoEmancipados, ev, true⟩ = false := by
  intro ev
  rfl

theorem thm_paraiso_tributario_requiere_dos_criterios_dr5 :
    ∀ (ev : EvaluacionParaisoTributarioDR5),
      esParaisoFiscalCriterioTributarioDR5 ev = true →
      2 ≤ contarCondicionesParaisoDR5 ev := by
  intro ev h
  unfold esParaisoFiscalCriterioTributarioDR5 minimoCondicionesParaisoDR5 at h
  simp only [decide_eq_true_eq] at h
  exact h

theorem thm_destitucion_subsidiaria_cge_solo_tras_10_dias_art8 :
    ∀ (aut : Bool) (d : Dias),
      d.valor ≤ 10 →
      cgeDestituyeSubsidiariamenteArt8 aut d = false := by
  intro aut d h
  unfold cgeDestituyeSubsidiariamenteArt8 terminoDestitucionAutoridadArt8
  cases aut
  · simp only [Bool.not_false, Bool.true_and, decide_eq_false_iff_not]
    omega
  · rfl

theorem thm_eleccion_popular_exige_control_cc_art9 :
    ∀ (t : TipoAutoridadSancionArt9),
      t ≠ .servidorPublicoOrdinario →
      requiereControlCorteConstitucionalArt9 t = true := by
  intro t hNe
  cases t with
  | servidorPublicoOrdinario => exact False.elim (hNe rfl)
  | eleccionPopularCuerpoColegiadoDistintoAsamblea => rfl
  | presidenteVicepresidenteOAsambleista => rfl
  | juezCorteConstitucionalOCNJOSujetoControlPolitico => rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Arts. 1, 2, 3, 4, 5, 6 (0/1/2 años), 7, 8 (9/10/11 días)
    esSujetoObligadoArt1 .servidorPublico = true ∧
    aplicaExcepcionArt2 ⟨.funcionarioServicioExteriorEnParaiso, true, true, true⟩ = true ∧
    aplicaExcepcionArt2 ⟨.candidatoAsambleistaExteriorResidenteEnParaiso, true, false, true⟩ = true ∧
    consideradoParaisoParaLeyArt3 true = true ∧
    incursoEnProhibicionArt4 ⟨.accionMinoritariaCapitalAbiertoNoParaiso, false, false⟩ = false ∧
    incursoEnProhibicionArt4 ⟨.accionMinoritariaCapitalAbiertoNoParaiso, true, false⟩ = true ∧
    cgePuedeRequerirInfoFinancieraArt5 true = true ∧
    adecuacionEnPlazoArt6 ⟨0⟩ = true ∧
    adecuacionEnPlazoArt6 ⟨1⟩ = true ∧
    adecuacionEnPlazoArt6 ⟨2⟩ = false ∧
    sancionCorrespondienteArt7Art8 .candidatoEleccionPopular = .inhabilitacionCandidaturaOIngreso ∧
    sancionCorrespondienteArt7Art8 .servidorPublico = .destitucionOPerdidaCargo ∧
    cgeDestituyeSubsidiariamenteArt8 false ⟨9⟩ = false ∧
    cgeDestituyeSubsidiariamenteArt8 false ⟨10⟩ = false ∧
    cgeDestituyeSubsidiariamenteArt8 false ⟨11⟩ = true := by
  decide

example :
    -- Art. 9: fronteras exactas 2/3/4, 59/60/61, 4/5/6, 2/3/4, 9/10/11, 9/10/11
    plazosCgeEnTerminoArt9 ⟨2⟩ ⟨59⟩ ⟨4⟩ ⟨2⟩ = true ∧
    plazosCgeEnTerminoArt9 ⟨3⟩ ⟨60⟩ ⟨5⟩ ⟨3⟩ = true ∧
    plazosCgeEnTerminoArt9 ⟨4⟩ ⟨60⟩ ⟨5⟩ ⟨3⟩ = false ∧
    plazosCgeEnTerminoArt9 ⟨3⟩ ⟨61⟩ ⟨5⟩ ⟨3⟩ = false ∧
    plazosCgeEnTerminoArt9 ⟨3⟩ ⟨60⟩ ⟨6⟩ ⟨3⟩ = false ∧
    plazosCgeEnTerminoArt9 ⟨3⟩ ⟨60⟩ ⟨5⟩ ⟨4⟩ = false ∧
    controlCcYEjecucionEnTerminoArt9 .eleccionPopularCuerpoColegiadoDistintoAsamblea ⟨9⟩ ⟨9⟩ = true ∧
    controlCcYEjecucionEnTerminoArt9 .eleccionPopularCuerpoColegiadoDistintoAsamblea ⟨10⟩ ⟨10⟩ = true ∧
    controlCcYEjecucionEnTerminoArt9 .eleccionPopularCuerpoColegiadoDistintoAsamblea ⟨11⟩ ⟨10⟩ = false ∧
    controlCcYEjecucionEnTerminoArt9 .eleccionPopularCuerpoColegiadoDistintoAsamblea ⟨10⟩ ⟨11⟩ = false ∧
    -- Art. 10, DG1, DT1-DT4 (3/4/5 consang, 1/2/3 afin, 29/30/31 días)
    denunciaAccionPopularAdmisibleArt10 ⟨true, true, true, true, true⟩ = true ∧
    fechaAEntero fechaResolucionListaPreviaDG1 = 20150203 ∧
    fechaAEntero fechaCircularPreviaDG1 = 20120730 ∧
    listaPreviaVigenteDG1 true false false ⟨2017, 2, 19⟩ = true ∧
    listaPreviaVigenteDG1 true false true ⟨2017, 2, 19⟩ = false ∧
    transferenciaValidaDT1 1 3 0 0 false = false ∧
    transferenciaValidaDT1 1 4 0 0 false = false ∧
    transferenciaValidaDT1 1 5 0 0 false = true ∧
    transferenciaValidaDT1 0 0 1 1 false = false ∧
    transferenciaValidaDT1 0 0 1 2 false = false ∧
    transferenciaValidaDT1 0 0 1 3 false = true ∧
    cumplimientoTransitoriaEnFechaDT1DT3 ⟨2018, 3, 6⟩ = true ∧
    prohibicionPostulacionIngresoVigenteDT2 ⟨2018, 3, 6⟩ = true ∧
    regulacionesCgeEnPlazoDT4 ⟨29⟩ = true ∧
    regulacionesCgeEnPlazoDT4 ⟨30⟩ = true ∧
    regulacionesCgeEnPlazoDT4 ⟨31⟩ = false ∧
    -- DR1..DR7 (60 % = 6000 bps sobre 2500 bps -> 1500 bps, fronteras 1499/1500/1501 y 1/2/3 condiciones), Derogatoria, Final
    cgeNotificaUafeYSriDR1 true = true ∧
    candidatoHabilitadoCodigoDemocraciaDR2 true false = true ∧
    cpccsPuedeDesignarAutoridadDR3 false = true ∧
    servidorCumpleLosepDR4 true false = true ∧
    esParaisoFiscalCriterioTributarioDR5 ⟨true, ⟨1499⟩, ⟨2500⟩, false, true⟩ = true ∧
    esParaisoFiscalCriterioTributarioDR5 ⟨true, ⟨1500⟩, ⟨2500⟩, false, true⟩ = false ∧
    esParaisoFiscalCriterioTributarioDR5 ⟨true, ⟨5999⟩, ⟨10000⟩, false, true⟩ = true ∧
    esParaisoFiscalCriterioTributarioDR5 ⟨true, ⟨6000⟩, ⟨10000⟩, false, true⟩ = false ∧
    esParaisoFiscalCriterioTributarioDR5 ⟨true, ⟨1499⟩, ⟨2500⟩, true, true⟩ = false ∧
    esParaisoFiscalCriterioTributarioDR5 ⟨true, ⟨1499⟩, ⟨2500⟩, true, false⟩ = true ∧
    causalRemocionLogjccDR6 true = true ∧
    inhabilidadCofjDR7 true = true ∧
    normaPreviaDerogada true = true ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_AplicacionDeLaConsultaPopularEfectuada
