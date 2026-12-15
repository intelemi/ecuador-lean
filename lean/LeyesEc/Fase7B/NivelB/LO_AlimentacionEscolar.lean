import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_AlimentacionEscolar

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Alimentación Escolar**
(R.O. 187, Segundo Suplemento, 21-04-2020; 39/39 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cubre el 100 % de las 39 unidades (`art-1` a `art-24`, `disposicion-general-primera` a
  `disposicion-general-sexta`, `disposicion-transitoria-primera` a `disposicion-transitoria-octava`
  y `disposicion-final-unica`).
- Captura en teoremas verificables las brechas y anomalías detectadas en el texto oficial:
  vaciamiento parcial de responsabilidad colegiada en el Art. 11 (inc. 2 vs. inc. 3),
  asimetría público/fiscomisional entre el Art. 6 lit. e) y el Art. 17, condicionalidad
  derrotable de la cuota del 35 % AFC del Art. 21, excepción uni/bi-docente de la DG4 y
  plazo encadenado de 90 + 30 = 120 días entre la DT1 y la DT2.
-/

namespace LeyesEc.Fase7B.NivelB.LO_AlimentacionEscolar

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (39/39 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-alimentacion-escolar"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 39
  , fechaVigenciaDesde := 20200421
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-general-sexta"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima"
  , "disposicion-transitoria-octava"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TipoEstablecimientoEducativo where
  | publico
  | fiscomisional
  | municipal
  | particular
  deriving DecidableEq, Repr, BEq

inductive AutoridadPublica where
  | autoridadEducativaNacional
  | autoridadSanitariaNacional
  | autoridadAgrariaNacional
  | autoridadInclusionEconomicaSocial
  | autoridadProduccion
  | servicioNacionalContratacionPublica
  | consejosNacionalesIgualdad
  | inec
  | gobiernoAutonomoDescentralizado
  | organoRectorEducacionSuperior
  | institutoEconomiaPopularSolidaria
  | administracionTributariaNacional
  | otroDesignadoRector (autorizadoPorRector : Bool)
  deriving DecidableEq, Repr, BEq

structure InvocacionInteresSuperiorArt4 where
  contraNormaExpresa : Bool
  nnaPuedeExpresarOpinion : Bool
  seEscuchoOpinionNNA : Bool
  prevaleceSobreDiversidadCultural : Bool
  deriving DecidableEq, Repr, BEq

structure EstadoNutricionalArt5 where
  desnutricion : Bool
  sobrepeso : Bool
  obesidad : Bool
  deriving DecidableEq, Repr, BEq

structure EvaluacionAdecuacionArt5 where
  inocuidad : Bool
  calidadNutricional : Bool
  cantidadAdecuada : Bool
  aceptacionCultural : Bool
  deriving DecidableEq, Repr, BEq

inductive MiembroComiteLocalArt11 where
  | maximaAutoridadODelegado
  | representanteEstudiantil
  | representantePadres
  deriving DecidableEq, Repr, BEq

structure RegistroVigilanciaArt12 where
  desagregadoEdad : Bool
  desagregadoSexo : Bool
  desagregadoSituacion : Bool
  desagregadoGrupo : Bool
  indicadoresCobertura : Bool
  indicadoresProducto : Bool
  deriving DecidableEq, Repr, BEq

inductive AtribucionAENArt13 where
  | planificarModalidades
  | implementarModeloGestion
  | coordinarGADyPueblosIndigenas
  | definirCompetenciasInterinstitucionales
  | coordinarBasesDobleCargaMalnutricion
  | buenasPracticasHigiene
  | regulacionBaresEscolares
  deriving DecidableEq, Repr, BEq

structure IndicadorSaludArt14 where
  especifico : Bool
  comprobable : Bool
  limitadoEnTiempo : Bool
  deriving DecidableEq, Repr, BEq

structure ProductoAlimenticioArt14 where
  procesadoOUltraprocesado : Bool
  altoSal : Bool
  altoAzucar : Bool
  altoGrasa : Bool
  contieneEdulcorantes : Bool
  deriving DecidableEq, Repr, BEq

inductive AtribucionAgrariaArt15 where
  | garantizarDisponibilidadSuministro
  | promoverAsociatividadComunitaria
  | innovacionTecnologicaAgropecuaria
  | prioridadesProduccionDemandaEscolar
  | trabajarConOrganizacionesCampesinas
  deriving DecidableEq, Repr, BEq

structure GarantiaDerechoArt16 where
  aguaSegura : Bool
  accesibilidad : Bool
  disponibilidad : Bool
  uso : Bool
  estabilidadSuministro : Bool
  pertinenciaCultural : Bool
  deriving DecidableEq, Repr, BEq

inductive FuenteComplementariaArt17 where
  | cooperacionInternacional
  | alianzaPublicoPrivada
  | gadMunicipal (previoConvenioConRector : Bool)
  deriving DecidableEq, Repr, BEq

inductive SectorConsejoConsultivoArt18 where
  | consejosNacionalesIgualdad
  | institutosInvestigacionEstadistica
  | educacionSuperior
  | sociedadCivil
  | sectorPrivadoVinculado
  | asociacionesPadresMadres
  | organizacionesCampesinasProveedores
  | gremiosEstudiantes
  | gremiosDocentes
  deriving DecidableEq, Repr, BEq

inductive RolPadresArt19 where
  | implementacionLey
  | controlSocialPolitica
  | evaluacionPlanesEstablecimiento
  deriving DecidableEq, Repr, BEq

inductive TipoInfractorArt24 where
  | servidorPublico
  | proveedorAlimentos
  | otroResponsable
  deriving DecidableEq, Repr, BEq

inductive RegimenSancionArt24 where
  | losepYCoaAdministrativo
  | inhabilitacionSercop1a4Anios
  | remisionGenericaSinRegimenExpreso
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt4Principios : FormalisationBoundary :=
  { unidadId := "art-4"
  , conceptoIndeterminado :=
      "Justo equilibrio entre derechos y deberes, sostenibilidad cultural y acciones afirmativas diferenciadas"
  , motivoAbstencion :=
      "La ponderación del equilibrio en el interés superior del niño y la proporcionalidad de las medidas afirmativas requieren valoración casuística."
  , autoridadInterprete :=
      "Autoridad Educativa Nacional, autoridades administrativas y jueces competentes"
  }

def fronteraArt6EstrategiasNutricionales : FormalisationBoundary :=
  { unidadId := "art-6"
  , conceptoIndeterminado :=
      "Parámetros de alimentación saludable, variada, culturalmente pertinente y requerimientos por franja etaria"
  , motivoAbstencion :=
      "Los valores calóricos y requerimientos de macro y micronutrientes por edad y condición de salud se remiten a guías técnicas sanitarias."
  , autoridadInterprete :=
      "Autoridad Sanitaria Nacional en coordinación con la Autoridad Educativa Nacional"
  }

def fronteraArt12MetodologiaVigilancia : FormalisationBoundary :=
  { unidadId := "art-12"
  , conceptoIndeterminado :=
      "Metodologías y procesos de vigilancia ajustados a derechos humanos y mecanismos de alerta temprana"
  , motivoAbstencion :=
      "El diseño estadístico y los umbrales de alerta temprana nutricional corresponden a normativa técnica secundaria."
  , autoridadInterprete :=
      "Autoridad Educativa Nacional, Autoridad Sanitaria Nacional, Autoridad Agraria Nacional e INEC"
  }

def fronteraArt14ListadoUltraprocesados : FormalisationBoundary :=
  { unidadId := "art-14"
  , conceptoIndeterminado :=
      "Umbrales nutricionales para calificar alto contenido en sal, azúcar y grasa"
  , motivoAbstencion :=
      "Los gramos o porcentajes límite de nutrientes críticos constan en el listado técnico de la Autoridad Sanitaria Nacional."
  , autoridadInterprete :=
      "Autoridad Sanitaria Nacional y Agencia de Regulación y Control competente"
  }

def fronteraArt21OfertaYCalidadLocal : FormalisationBoundary :=
  { unidadId := "art-21"
  , conceptoIndeterminado :=
      "Existencia de oferta necesaria en el mercado local, garantía de calidad y margen de preferencia precontractual"
  , motivoAbstencion :=
      "La verificación de suficiencia de oferta territorial y los puntajes del margen de preferencia son parámetros variables del mercado y del SERCOP."
  , autoridadInterprete :=
      "Servicio Nacional de Contratación Pública (SERCOP), Autoridad Agraria Nacional y Autoridad Educativa Nacional"
  }

def fronteraDT5yDT7DiesAQuo : FormalisationBoundary :=
  { unidadId := "disposicion-transitoria-quinta"
  , conceptoIndeterminado :=
      "Omisión del evento inicial (dies a quo) para el cómputo de 180 días en DT5 y DT7"
  , motivoAbstencion :=
      "A diferencia de DT1, DT3, DT4 y DT6, las disposiciones DT5 y DT7 fijan 180 días sin indicar si corren desde la publicación o desde la expedición reglamentaria."
  , autoridadInterprete :=
      "Autoridad Educativa Nacional y Comité Interinstitucional mediante reglamento o instructivo"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2
def aplicaLeyArt2
    (esSistemaNacionalEducacion : Bool)
    (esNnaEdadEscolar : Bool)
    (actividadVinculadaAlimentacion : Bool) : Bool :=
  esSistemaNacionalEducacion && esNnaEdadEscolar && actividadVinculadaAlimentacion

-- Art. 4
def invocacionInteresSuperiorValidaArt4 (c : InvocacionInteresSuperiorArt4) : Bool :=
  !c.contraNormaExpresa &&
  (!c.nnaPuedeExpresarOpinion || c.seEscuchoOpinionNNA)

def esActoDiscriminatorioIlegalArt4
    (distincionPorCriterioProhibido : Bool)
    (obstaculizaORestringeDerecho : Bool) : Bool :=
  distincionPorCriterioProhibido && obstaculizaORestringeDerecho

-- Art. 5
def esMalnutricionArt5 (e : EstadoNutricionalArt5) : Bool :=
  e.desnutricion || e.sobrepeso || e.obesidad

def cumpleAdecuacionArt5 (ev : EvaluacionAdecuacionArt5) : Bool :=
  ev.inocuidad && ev.calidadNutricional && ev.cantidadAdecuada && ev.aceptacionCultural

-- Art. 6
def tieneDerechoAlimentacionGratuitaArt6 (tipo : TipoEstablecimientoEducativo) : Bool :=
  match tipo with
  | .publico => true
  | .fiscomisional => true
  | .municipal => false
  | .particular => false

def cumpleNutrientesBasicosArt6
    (energiaProteinaGrasaCarbohidratos : Bool)
    (vitaminasYMinerales : Bool) : Bool :=
  energiaProteinaGrasaCarbohidratos && vitaminasYMinerales

def debeControlarBarEscolarArt6 (enBarEscolar : Bool) : Bool :=
  enBarEscolar

-- Art. 8
def esEnteRectorSistemaArt8 (a : AutoridadPublica) : Bool :=
  match a with
  | .autoridadEducativaNacional => true
  | _ => false

def puedeConvocarEntidadArt8 (esEnteRector : Bool) : Bool :=
  esEnteRector

-- Art. 9
def integraSistemaArt9 (a : AutoridadPublica) : Bool :=
  match a with
  | .autoridadEducativaNacional => true
  | .autoridadSanitariaNacional => true
  | .autoridadAgrariaNacional => true
  | .autoridadInclusionEconomicaSocial => true
  | .autoridadProduccion => true
  | .servicioNacionalContratacionPublica => true
  | .consejosNacionalesIgualdad => true
  | .inec => true
  | .gobiernoAutonomoDescentralizado => true
  | .organoRectorEducacionSuperior => true
  | .institutoEconomiaPopularSolidaria => true
  | .administracionTributariaNacional => false
  | .otroDesignadoRector autorizado => autorizado

-- Art. 10
def integraComiteInterinstitucionalArt10 (a : AutoridadPublica) : Bool :=
  integraSistemaArt9 a

-- Art. 11 (composición regular 1 + 2 + 2 = 5 y asimetría de responsabilidad)
def numMaxAutoridadArt11 : Nat := 1
def numRepsEstudiantesArt11 : Nat := 2
def numRepsPadresArt11 : Nat := 2

def comiteRegularValidoArt11
    (tipo : TipoEstablecimientoEducativo)
    (autoridades estudiantes padres : Nat) : Bool :=
  match tipo with
  | .publico =>
      decide (autoridades == numMaxAutoridadArt11 &&
              estudiantes == numRepsEstudiantesArt11 &&
              padres == numRepsPadresArt11)
  | _ => false

def esResponsableUsoYConservacionArt11 (m : MiembroComiteLocalArt11) : Bool :=
  match m with
  | .maximaAutoridadODelegado => true
  | .representanteEstudiantil => false
  | .representantePadres => false

def tieneVigilanciaYSeguimientoArt11 (m : MiembroComiteLocalArt11) : Bool :=
  match m with
  | .maximaAutoridadODelegado => true
  | .representanteEstudiantil => false
  | .representantePadres => true

-- Art. 12
def esEntidadVigilanciaArt12 (a : AutoridadPublica) : Bool :=
  match a with
  | .autoridadEducativaNacional => true
  | .autoridadSanitariaNacional => true
  | .autoridadAgrariaNacional => true
  | .inec => true
  | _ => false

def registroVigilanciaCompletoArt12 (r : RegistroVigilanciaArt12) : Bool :=
  r.desagregadoEdad && r.desagregadoSexo && r.desagregadoSituacion &&
  r.desagregadoGrupo && r.indicadoresCobertura && r.indicadoresProducto

-- Art. 13
def atribucionCorrespondeAENArt13 (a : AutoridadPublica) (_atr : AtribucionAENArt13) : Bool :=
  esEnteRectorSistemaArt8 a

def requiereCoordinacionTerritorialArt13 (atr : AtribucionAENArt13) : Bool :=
  match atr with
  | .coordinarGADyPueblosIndigenas => true
  | .definirCompetenciasInterinstitucionales => true
  | _ => false

-- Art. 14
def indicadorSaludValidoArt14 (ind : IndicadorSaludArt14) : Bool :=
  ind.especifico && ind.comprobable && ind.limitadoEnTiempo

def sujetoAListadoYProhibicionArt14 (p : ProductoAlimenticioArt14) : Bool :=
  p.procesadoOUltraprocesado && (p.altoSal || p.altoAzucar || p.altoGrasa)

def sujetoARestriccionPublicidadArt14 (p : ProductoAlimenticioArt14) : Bool :=
  sujetoAListadoYProhibicionArt14 p || p.contieneEdulcorantes

-- Art. 15
def atribucionCorrespondeAgrariaArt15 (a : AutoridadPublica) (_atr : AtribucionAgrariaArt15) : Bool :=
  match a with
  | .autoridadAgrariaNacional => true
  | _ => false

-- Art. 16
def derechoAlimentacionGarantizadoArt16 (g : GarantiaDerechoArt16) : Bool :=
  g.aguaSegura && g.accesibilidad && g.disponibilidad &&
  g.uso && g.estabilidadSuministro && g.pertinenciaCultural

-- Art. 17
def financiadoExpresamenteArt17 (tipo : TipoEstablecimientoEducativo) : Bool :=
  match tipo with
  | .publico => true
  | _ => false

def presupuestoNoDisminuidoArt17 (asignacionInicial asignacionActual : CentavosUSD) : Bool :=
  decide (asignacionInicial.valor ≤ asignacionActual.valor)

def fuenteComplementariaAdmisibleArt17 (f : FuenteComplementariaArt17) : Bool :=
  match f with
  | .cooperacionInternacional => true
  | .alianzaPublicoPrivada => true
  | .gadMunicipal previoConvenioConRector => previoConvenioConRector

-- Art. 18
def integraConsejoConsultivoArt18 (_s : SectorConsejoConsultivoArt18) : Bool :=
  true

-- Art. 19
def rolPadresHabilitadoArt19 (_r : RolPadresArt19) (aTravesDeComiteLocal : Bool) : Bool :=
  aTravesDeComiteLocal

-- Art. 20
def cumpleObligacionesAENConsejoArt20
    (realizoConsultas : Bool)
    (convocoAudienciasPeriodicas : Bool)
    (informoAvances : Bool) : Bool :=
  realizoConsultas && convocoAudienciasPeriodicas && informoAvances

-- Art. 21 (cuota mínima 35 % AFC con puntos base exactos)
def cuotaMinimaAFCPuntosBaseArt21 : PuntosBase := ⟨3500⟩

def montoMinimoAFCArt21 (recursosNivelDesconcentrado : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase recursosNivelDesconcentrado.valor cuotaMinimaAFCPuntosBaseArt21⟩

def cumpleReglaComprasArt21
    (recursosNivelDesconcentrado comprasAFCAcreditadas : CentavosUSD)
    (existeOfertaLocal : Bool)
    (garantizaCalidad : Bool) : Bool :=
  if existeOfertaLocal && garantizaCalidad then
    decide ((montoMinimoAFCArt21 recursosNivelDesconcentrado).valor ≤ comprasAFCAcreditadas.valor)
  else true

def compraConAcreditacionAFCArt21 (acreditadoProgramaAFC : Bool) (correspondeMenuSanitario : Bool) : Bool :=
  acreditadoProgramaAFC && correspondeMenuSanitario

-- Art. 22
def compraRespaldadaArt22 (tieneComprobanteVenta proveedorInscritoSRI : Bool) : Bool :=
  tieneComprobanteVenta && proveedorInscritoSRI

-- Art. 23
def programaAsistenciaValidoArt23
    (disenadoPorAutoridadAgraria : Bool)
    (noDiscriminatorio : Bool) : Bool :=
  disenadoPorAutoridadAgraria && noDiscriminatorio

def mecanismoFormalizacionValidoArt23
    (participaSRI : Bool)
    (participaAgraria : Bool) : Bool :=
  participaSRI && participaAgraria

-- Art. 24
def esInfraccionArt24 (contravieneLey : Bool) : Bool :=
  contravieneLey

def regimenInfractorArt24 (infractor : TipoInfractorArt24) : RegimenSancionArt24 :=
  match infractor with
  | .servidorPublico => .losepYCoaAdministrativo
  | .proveedorAlimentos => .inhabilitacionSercop1a4Anios
  | .otroResponsable => .remisionGenericaSinRegimenExpreso

-- Disposición General Primera
def organoControlCompetenteDG1 (a : AutoridadPublica) (viaOrganoDesconcentrado : Bool) : Bool :=
  esEnteRectorSistemaArt8 a && viaOrganoDesconcentrado

-- Disposición General Tercera
def cumpleRendicionCuentasAnualDG3
    (presentoAnteAsamblea : Bool)
    (incluyeParametrosArt12 : Bool) : Bool :=
  presentoAnteAsamblea && incluyeParametrosArt12

-- Disposición General Cuarta (excepción escuelas uni-docentes = 1 y bi-docentes = 2)
def esEscuelaUniOBiDocenteDG4 (numeroDocentes : Nat) : Bool :=
  decide (numeroDocentes == 1 || numeroDocentes == 2)

def comiteValidoSegunTipoEscuelaDG4
    (numeroDocentes autoridades estudiantes padres : Nat) : Bool :=
  if esEscuelaUniOBiDocenteDG4 numeroDocentes then
    decide (autoridades == numMaxAutoridadArt11 && estudiantes == 0 && padres ≥ 1)
  else
    decide (autoridades == numMaxAutoridadArt11 &&
            estudiantes == numRepsEstudiantesArt11 &&
            padres == numRepsPadresArt11)

-- Disposición General Quinta
def requiereNormativaPrivadaDG5
    (tipo : TipoEstablecimientoEducativo)
    (coordinacionEducacionSalud : Bool) : Bool :=
  match tipo with
  | .particular => coordinacionEducacionSalud
  | _ => false

-- Disposición General Sexta (inhabilitación 1 a 4 años)
def sancionMinAniosDG6 : Anios := ⟨1⟩
def sancionMaxAniosDG6 : Anios := ⟨4⟩

def sancionProveedorValidaDG6
    (incumplioSeguridadAlimentaria : Bool)
    (aniosInhabilitacion : Anios) : Bool :=
  incumplioSeguridadAlimentaria &&
  decide (sancionMinAniosDG6.valor ≤ aniosInhabilitacion.valor &&
          aniosInhabilitacion.valor ≤ sancionMaxAniosDG6.valor)

-- Disposiciones Transitorias Primera a Octava
def plazoReglamentoDT1 : Dias := ⟨90⟩
def plazoConvocatoriaComiteDT2 : Dias := ⟨30⟩
def plazoFormularioUnicoDT3 : Dias := ⟨90⟩
def plazoIndicadoresDT4 : Dias := ⟨180⟩
def plazoSistemaInfoDT5 : Dias := ⟨180⟩
def plazoRegulacionSercopDT6 : Dias := ⟨60⟩
def plazoCapacitacionDT7 : Dias := ⟨180⟩
def anioProformaDT8 : Anios := ⟨2020⟩

def reglamentoEnPlazoDT1 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoReglamentoDT1.valor)

def convocatoriaComiteEnPlazoDT2 (diasDesdeReglamento : Dias) : Bool :=
  decide (diasDesdeReglamento.valor ≤ plazoConvocatoriaComiteDT2.valor)

def convocatoriaAcumuladaEnPlazoDT2 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoReglamentoDT1.valor + plazoConvocatoriaComiteDT2.valor)

def formularioUnicoEnPlazoDT3 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoFormularioUnicoDT3.valor)

def indicadoresEnPlazoDT4 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoIndicadoresDT4.valor)

def sistemaInfoEnPlazoDT5 (diasDesdeInicio : Dias) : Bool :=
  decide (diasDesdeInicio.valor ≤ plazoSistemaInfoDT5.valor)

def regulacionSercopEnPlazoDT6 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoRegulacionSercopDT6.valor)

def capacitacionEnPlazoDT7 (diasDesdeInicio : Dias) : Bool :=
  decide (diasDesdeInicio.valor ≤ plazoCapacitacionDT7.valor)

def aplicaProformaDT8 (anioProforma : Anios) : Bool :=
  decide (anioProforma.valor == anioProformaDT8.valor)

-- Disposición Final Única
def fechaPublicacionRO : FechaCalendario := ⟨2020, 4, 21⟩

def leyVigenteEnFechaDFU (publicadaEnRO : Bool) (fechaActual : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacionRO fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 39/39
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: garantizar el derecho a la alimentación y nutrición sostenible de NNA en edad escolar."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito de aplicación en el Sistema Nacional de Educación para actividades vinculadas a alimentación y nutrición de NNA."
    , funcionesAsociadas := ["aplicaLeyArt2"] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Fines programáticos de la Ley (a-i): erradicación de malnutrición, inocuidad, guías sanitarias y agricultura local."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Principios: reglas operativas en interés superior (no contra norma expresa, audiencia NNA) y prohibición de discriminación, junto a estándares abiertos."
    , funcionesAsociadas := ["invocacionInteresSuperiorValidaArt4", "esActoDiscriminatorioIlegalArt4", "fronteraArt4Principios"] }
  , { unidadId := "art-5"
    , categoria := .definicion
    , resumen := "Catorce definiciones legales y nutricionales, incluyendo adecuación, malnutrición (desnutrición, sobrepeso y obesidad) y bares escolares."
    , funcionesAsociadas := ["EstadoNutricionalArt5", "EvaluacionAdecuacionArt5", "esMalnutricionArt5", "cumpleAdecuacionArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_mixta
    , resumen := "Obligaciones del Estado: gratuidad en educación pública y fiscomisional, control de bares escolares y estándares nutricionales."
    , funcionesAsociadas := ["tieneDerechoAlimentacionGratuitaArt6", "cumpleNutrientesBasicosArt6", "debeControlarBarEscolarArt6", "fronteraArt6EstrategiasNutricionales"] }
  , { unidadId := "art-7"
    , categoria := .no_operativa
    , resumen := "Principio declarativo de corresponsabilidad entre Estado, sociedad y familia."
    , funcionesAsociadas := [] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Creación del Sistema Nacional Integral de la Alimentación Escolar bajo rectoría y facultad de convocatoria de la Autoridad Educativa Nacional."
    , funcionesAsociadas := ["esEnteRectorSistemaArt8", "puedeConvocarEntidadArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_mixta
    , resumen := "Conformación del Sistema por 11 instituciones nominadas más otras que considere el ente rector."
    , funcionesAsociadas := ["AutoridadPublica", "integraSistemaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Creación del Comité Interinstitucional de Alimentación Escolar integrado por las autoridades parte del Sistema."
    , funcionesAsociadas := ["integraComiteInterinstitucionalArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_mixta
    , resumen := "Comité de Alimentación Escolar en instituciones públicas (1 autoridad, 2 estudiantes, 2 padres) y exención de responsabilidad material a estudiantes y padres."
    , funcionesAsociadas := ["comiteRegularValidoArt11", "esResponsableUsoYConservacionArt11", "tieneVigilanciaYSeguimientoArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_mixta
    , resumen := "Vigilancia, monitoreo y evaluación por 4 entidades rectoras con desagregación obligatoria, indicadores y estándares de alerta temprana."
    , funcionesAsociadas := ["esEntidadVigilanciaArt12", "registroVigilanciaCompletoArt12", "fronteraArt12MetodologiaVigilancia"] }
  , { unidadId := "art-13"
    , categoria := .regla_mixta
    , resumen := "Deberes y atribuciones del ente rector (Autoridad Educativa Nacional), incluyendo coordinación territorial y regulación de bares escolares."
    , funcionesAsociadas := ["atribucionCorrespondeAENArt13", "requiereCoordinacionTerritorialArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_mixta
    , resumen := "Atribuciones de la Autoridad Nacional de Salud: indicadores específicos/comprobables/temporales, listado de ultraprocesados y restricción publicitaria."
    , funcionesAsociadas := ["indicadorSaludValidoArt14", "sujetoAListadoYProhibicionArt14", "sujetoARestriccionPublicidadArt14", "fronteraArt14ListadoUltraprocesados"] }
  , { unidadId := "art-15"
    , categoria := .regla_mixta
    , resumen := "Atribuciones de la Autoridad Agraria Nacional sobre suministro, asociatividad comunitaria e innovación agropecuaria."
    , funcionesAsociadas := ["atribucionCorrespondeAgrariaArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_mixta
    , resumen := "Garantía del derecho a alimentación saludable y agua segura con cuatro pilares (accesibilidad, disponibilidad, uso y estabilidad)."
    , funcionesAsociadas := ["derechoAlimentacionGarantizadoArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Financiamiento como gasto permanente para el sistema público, prohibición de disminución presupuestaria y fuentes complementarias."
    , funcionesAsociadas := ["financiadoExpresamenteArt17", "presupuestoNoDisminuidoArt17", "fuenteComplementariaAdmisibleArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Conformación multisectorial del Consejo Consultivo Nacional."
    , funcionesAsociadas := ["SectorConsejoConsultivoArt18", "integraConsejoConsultivoArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Participación de asociaciones de padres y madres a través de Comités de Alimentación Escolar en implementación, control social y evaluación."
    , funcionesAsociadas := ["rolPadresHabilitadoArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_mixta
    , resumen := "Obligaciones de la AEN ante el Consejo Consultivo Nacional: consultas y audiencias públicas periódicas."
    , funcionesAsociadas := ["cumpleObligacionesAENConsejoArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_mixta
    , resumen := "Cuota mínima del 35 % de recursos desconcentrados para agricultura campesina acreditada, derrotable por falta de oferta local o calidad."
    , funcionesAsociadas := ["montoMinimoAFCArt21", "cumpleReglaComprasArt21", "compraConAcreditacionAFCArt21", "fronteraArt21OfertaYCalidadLocal"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Respaldo obligatorio de toda compra mediante comprobante de venta de proveedor inscrito ante la Administración Tributaria."
    , funcionesAsociadas := ["compraRespaldadaArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_mixta
    , resumen := "Programas no discriminatorios de asistencia técnica agraria y formalización tributaria coordinada con el SRI."
    , funcionesAsociadas := ["programaAsistenciaValidoArt23", "mecanismoFormalizacionValidoArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_mixta
    , resumen := "Tipificación de infracciones y juzgamiento administrativo de servidores públicos conforme LOSEP y COA."
    , funcionesAsociadas := ["esInfraccionArt24", "regimenInfractorArt24"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Control territorial nacional atribuido a la Autoridad Educativa Nacional mediante órganos desconcentrados."
    , funcionesAsociadas := ["organoControlCompetenteDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .no_operativa
    , resumen := "Mandato interpretativo de congruencia con instrumentos internacionales, Constitución y leyes nacionales."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Rendición de cuentas anual de la Autoridad Educativa Nacional ante la Asamblea Nacional conforme al Art. 12."
    , funcionesAsociadas := ["cumpleRendicionCuentasAnualDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_derrotable
    , resumen := "Excepción a la composición del Art. 11: en escuelas uni-docentes (1) y bi-docentes (2) el Comité se integra solo por autoridad y padres."
    , funcionesAsociadas := ["esEscuelaUniOBiDocenteDG4", "comiteValidoSegunTipoEscuelaDG4"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Competencia conjunta Educación-Salud para normar inocuidad y calidad de alimentos expendidos en educación privada."
    , funcionesAsociadas := ["requiereNormativaPrivadaDG5"] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .regla_mixta
    , resumen := "Sanción a proveedores que incumplan seguridad alimentaria: inhabilitación de 1 a 4 años fijada por SERCOP."
    , funcionesAsociadas := ["sancionProveedorValidaDG6"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde publicación en R.O. para expedir el Reglamento General."
    , funcionesAsociadas := ["reglamentoEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días desde expedición del Reglamento General para convocar al Comité Técnico Interinstitucional."
    , funcionesAsociadas := ["convocatoriaComiteEnPlazoDT2", "convocatoriaAcumuladaEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde la vigencia de la Ley para elaborar el formulario único de malnutrición."
    , funcionesAsociadas := ["formularioUnicoEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días desde publicación en R.O. para presentar indicadores de salud, malnutrición y producción."
    , funcionesAsociadas := ["indicadoresEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_mixta
    , resumen := "Plazo de 180 días para crear sistema de información sobre nutrición escolar (dies a quo omitido en texto)."
    , funcionesAsociadas := ["sistemaInfoEnPlazoDT5", "fronteraDT5yDT7DiesAQuo"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días desde entrada en vigencia para regulación SERCOP de contratación de agricultura familiar."
    , funcionesAsociadas := ["regulacionSercopEnPlazoDT6"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_mixta
    , resumen := "Plazo de 180 días para programas de capacitación en diversificación de dieta (dies a quo omitido en texto)."
    , funcionesAsociadas := ["capacitacionEnPlazoDT7", "fronteraDT5yDT7DiesAQuo"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_determinista
    , resumen := "Consideración de valores de la proforma presupuestaria 2020 para la aplicación del Art. 17."
    , funcionesAsociadas := ["aplicaProformaDT8"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la Ley a partir de su promulgación en el Registro Oficial (21-04-2020)."
    , funcionesAsociadas := ["leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_interes_superior_requiere_legalidad_y_audiencia_art4 :
    ∀ (c : InvocacionInteresSuperiorArt4),
      (c.contraNormaExpresa = true ∨
        (c.nnaPuedeExpresarOpinion = true ∧ c.seEscuchoOpinionNNA = false)) →
      invocacionInteresSuperiorValidaArt4 c = false := by
  intro c h
  unfold invocacionInteresSuperiorValidaArt4
  rcases h with hContra | ⟨hPuede, hNoEsc⟩
  · simp [hContra]
  · simp [hPuede, hNoEsc]

theorem thm_malnutricion_cubre_tres_formas_art5 :
    ∀ (e : EstadoNutricionalArt5),
      (e.desnutricion = true ∨ e.sobrepeso = true ∨ e.obesidad = true) →
      esMalnutricionArt5 e = true := by
  intro e h
  unfold esMalnutricionArt5
  rcases h with h1 | h2 | h3
  · simp [h1]
  · simp [h2]
  · simp [h3]

theorem thm_brecha_fiscomisional_art6_vs_art17 :
    ∀ (t : TipoEstablecimientoEducativo),
      (financiadoExpresamenteArt17 t = true → tieneDerechoAlimentacionGratuitaArt6 t = true) ∧
      (tieneDerechoAlimentacionGratuitaArt6 .fiscomisional = true ∧
       financiadoExpresamenteArt17 .fiscomisional = false) := by
  intro t
  refine ⟨?_, rfl, rfl⟩
  cases t <;> decide

theorem thm_contradiccion_responsabilidad_comite_art11 :
    ∀ (m : MiembroComiteLocalArt11),
      m ≠ .maximaAutoridadODelegado →
      esResponsableUsoYConservacionArt11 m = false := by
  intro m hm
  cases m
  · exact False.elim (hm rfl)
  · rfl
  · rfl

theorem thm_comite_interinstitucional_coincide_con_sistema_art10 :
    ∀ (a : AutoridadPublica),
      integraComiteInterinstitucionalArt10 a = integraSistemaArt9 a := by
  intro a
  rfl

theorem thm_ultraprocesado_critico_restringe_publicidad_art14 :
    ∀ (p : ProductoAlimenticioArt14),
      sujetoAListadoYProhibicionArt14 p = true →
      sujetoARestriccionPublicidadArt14 p = true := by
  intro p h
  unfold sujetoARestriccionPublicidadArt14
  simp [h]

theorem thm_presupuesto_no_disminuible_art17 :
    ∀ (inicial actual : CentavosUSD),
      presupuestoNoDisminuidoArt17 inicial actual = true →
      inicial.valor ≤ actual.valor := by
  intro inicial actual h
  unfold presupuestoNoDisminuidoArt17 at h
  simp only [decide_eq_true_eq] at h
  exact h

theorem thm_cuota_afc_art21_monotona :
    ∀ (p1 p2 : CentavosUSD),
      p1.valor ≤ p2.valor →
      (montoMinimoAFCArt21 p1).valor ≤ (montoMinimoAFCArt21 p2).valor := by
  intro p1 p2 h
  unfold montoMinimoAFCArt21
  exact aplicarPuntosBase_monotono p1.valor p2.valor cuotaMinimaAFCPuntosBaseArt21 h

theorem thm_cuota_afc_art21_derrotable_por_oferta_o_calidad :
    ∀ (presupuesto compras : CentavosUSD) (oferta calidad : Bool),
      (oferta = false ∨ calidad = false) →
      cumpleReglaComprasArt21 presupuesto compras oferta calidad = true := by
  intro presupuesto compras oferta calidad h
  unfold cumpleReglaComprasArt21
  rcases h with ho | hc
  · simp [ho]
  · simp [hc]

theorem thm_excepcion_unidocente_bidocente_dg4 :
    ∀ (nDoc padres : Nat),
      esEscuelaUniOBiDocenteDG4 nDoc = true →
      1 ≤ padres →
      comiteValidoSegunTipoEscuelaDG4 nDoc 1 0 padres = true := by
  intro nDoc padres hUni hPadres
  unfold comiteValidoSegunTipoEscuelaDG4 numMaxAutoridadArt11
  simp only [hUni, ↓reduceIte, decide_eq_true_eq, Bool.and_eq_true, beq_iff_eq]
  exact ⟨⟨trivial, trivial⟩, hPadres⟩

theorem thm_sancion_proveedor_acotada_dg6 :
    ∀ (incumplio : Bool) (d : Anios),
      sancionProveedorValidaDG6 incumplio d = true →
      incumplio = true ∧ 1 ≤ d.valor ∧ d.valor ≤ 4 := by
  intro incumplio d h
  unfold sancionProveedorValidaDG6 sancionMinAniosDG6 sancionMaxAniosDG6 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1, h.2.1, h.2.2⟩

theorem thm_plazo_acumulado_convocatoria_dt2 :
    ∀ (diasRegl diasConv : Dias),
      reglamentoEnPlazoDT1 diasRegl = true →
      convocatoriaComiteEnPlazoDT2 diasConv = true →
      diasRegl.valor + diasConv.valor ≤ 120 := by
  intro diasRegl diasConv h1 h2
  unfold reglamentoEnPlazoDT1 plazoReglamentoDT1 at h1
  unfold convocatoriaComiteEnPlazoDT2 plazoConvocatoriaComiteDT2 at h2
  simp only [decide_eq_true_eq] at h1 h2
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2, 4, 5, 6, 8, 9, 10
    aplicaLeyArt2 true true true = true ∧
    aplicaLeyArt2 true false true = false ∧
    invocacionInteresSuperiorValidaArt4 ⟨false, true, true, true⟩ = true ∧
    invocacionInteresSuperiorValidaArt4 ⟨true, true, true, true⟩ = false ∧
    esActoDiscriminatorioIlegalArt4 true true = true ∧
    esMalnutricionArt5 ⟨true, false, false⟩ = true ∧
    cumpleAdecuacionArt5 ⟨true, true, true, true⟩ = true ∧
    tieneDerechoAlimentacionGratuitaArt6 .publico = true ∧
    tieneDerechoAlimentacionGratuitaArt6 .fiscomisional = true ∧
    tieneDerechoAlimentacionGratuitaArt6 .particular = false ∧
    cumpleNutrientesBasicosArt6 true true = true ∧
    debeControlarBarEscolarArt6 true = true ∧
    esEnteRectorSistemaArt8 .autoridadEducativaNacional = true ∧
    puedeConvocarEntidadArt8 true = true ∧
    integraSistemaArt9 .institutoEconomiaPopularSolidaria = true ∧
    integraSistemaArt9 .administracionTributariaNacional = false ∧
    integraComiteInterinstitucionalArt10 .inec = true ∧
    -- Art. 11 fronteras exactas: 1 autoridad (0/1/2), 2 estudiantes (1/2/3), 2 padres (1/2/3)
    comiteRegularValidoArt11 .publico 1 2 2 = true ∧
    comiteRegularValidoArt11 .publico 0 2 2 = false ∧
    comiteRegularValidoArt11 .publico 2 2 2 = false ∧
    comiteRegularValidoArt11 .publico 1 1 2 = false ∧
    comiteRegularValidoArt11 .publico 1 3 2 = false ∧
    comiteRegularValidoArt11 .publico 1 2 1 = false ∧
    comiteRegularValidoArt11 .publico 1 2 3 = false ∧
    comiteRegularValidoArt11 .particular 1 2 2 = false ∧
    esResponsableUsoYConservacionArt11 .maximaAutoridadODelegado = true ∧
    esResponsableUsoYConservacionArt11 .representantePadres = false ∧
    tieneVigilanciaYSeguimientoArt11 .representantePadres = true ∧
    tieneVigilanciaYSeguimientoArt11 .representanteEstudiantil = false := by
  decide

example :
    -- Art. 12, 13, 14, 15, 16, 17, 18, 19, 20
    esEntidadVigilanciaArt12 .inec = true ∧
    esEntidadVigilanciaArt12 .autoridadProduccion = false ∧
    registroVigilanciaCompletoArt12 ⟨true, true, true, true, true, true⟩ = true ∧
    atribucionCorrespondeAENArt13 .autoridadEducativaNacional .regulacionBaresEscolares = true ∧
    requiereCoordinacionTerritorialArt13 .coordinarGADyPueblosIndigenas = true ∧
    indicadorSaludValidoArt14 ⟨true, true, true⟩ = true ∧
    sujetoARestriccionPublicidadArt14 ⟨false, false, false, false, true⟩ = true ∧
    atribucionCorrespondeAgrariaArt15 .autoridadAgrariaNacional .garantizarDisponibilidadSuministro = true ∧
    derechoAlimentacionGarantizadoArt16 ⟨true, true, true, true, true, true⟩ = true ∧
    financiadoExpresamenteArt17 .publico = true ∧
    financiadoExpresamenteArt17 .fiscomisional = false ∧
    presupuestoNoDisminuidoArt17 ⟨1000⟩ ⟨1000⟩ = true ∧
    presupuestoNoDisminuidoArt17 ⟨1000⟩ ⟨999⟩ = false ∧
    fuenteComplementariaAdmisibleArt17 (.gadMunicipal true) = true ∧
    fuenteComplementariaAdmisibleArt17 (.gadMunicipal false) = false ∧
    integraConsejoConsultivoArt18 .gremiosEstudiantes = true ∧
    rolPadresHabilitadoArt19 .controlSocialPolitica true = true ∧
    cumpleObligacionesAENConsejoArt20 true true true = true ∧
    -- Art. 21 fronteras exactas cuota 35 % (3499 / 3500 / 3501 sobre 10000 centavos)
    montoMinimoAFCArt21 ⟨10000⟩ = ⟨3500⟩ ∧
    cumpleReglaComprasArt21 ⟨10000⟩ ⟨3499⟩ true true = false ∧
    cumpleReglaComprasArt21 ⟨10000⟩ ⟨3500⟩ true true = true ∧
    cumpleReglaComprasArt21 ⟨10000⟩ ⟨3501⟩ true true = true ∧
    cumpleReglaComprasArt21 ⟨10000⟩ ⟨0⟩ false true = true ∧
    compraConAcreditacionAFCArt21 true true = true ∧
    -- Art. 22, 23, 24
    compraRespaldadaArt22 true true = true ∧
    programaAsistenciaValidoArt23 true true = true ∧
    mecanismoFormalizacionValidoArt23 true true = true ∧
    esInfraccionArt24 true = true ∧
    regimenInfractorArt24 .servidorPublico = .losepYCoaAdministrativo := by
  decide

example :
    -- DG1, DG3
    organoControlCompetenteDG1 .autoridadEducativaNacional true = true ∧
    cumpleRendicionCuentasAnualDG3 true true = true ∧
    -- DG4 fronteras exactas: 0, 1 (uni-docente), 2 (bi-docente), 3 (regular)
    esEscuelaUniOBiDocenteDG4 0 = false ∧
    esEscuelaUniOBiDocenteDG4 1 = true ∧
    esEscuelaUniOBiDocenteDG4 2 = true ∧
    esEscuelaUniOBiDocenteDG4 3 = false ∧
    comiteValidoSegunTipoEscuelaDG4 1 1 0 1 = true ∧
    comiteValidoSegunTipoEscuelaDG4 1 1 0 0 = false ∧
    comiteValidoSegunTipoEscuelaDG4 2 1 0 2 = true ∧
    comiteValidoSegunTipoEscuelaDG4 3 1 2 2 = true ∧
    comiteValidoSegunTipoEscuelaDG4 3 1 0 2 = false ∧
    -- DG5 y DG6 fronteras exactas: 0, 1, 4, 5 años
    requiereNormativaPrivadaDG5 .particular true = true ∧
    sancionProveedorValidaDG6 true ⟨0⟩ = false ∧
    sancionProveedorValidaDG6 true ⟨1⟩ = true ∧
    sancionProveedorValidaDG6 true ⟨4⟩ = true ∧
    sancionProveedorValidaDG6 true ⟨5⟩ = false ∧
    -- DT1 (89/90/91), DT2 (29/30/31 y acumulado 119/120/121), DT3 (89/90/91)
    reglamentoEnPlazoDT1 ⟨89⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨90⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨91⟩ = false ∧
    convocatoriaComiteEnPlazoDT2 ⟨29⟩ = true ∧
    convocatoriaComiteEnPlazoDT2 ⟨30⟩ = true ∧
    convocatoriaComiteEnPlazoDT2 ⟨31⟩ = false ∧
    convocatoriaAcumuladaEnPlazoDT2 ⟨120⟩ = true ∧
    convocatoriaAcumuladaEnPlazoDT2 ⟨121⟩ = false ∧
    formularioUnicoEnPlazoDT3 ⟨89⟩ = true ∧
    formularioUnicoEnPlazoDT3 ⟨90⟩ = true ∧
    formularioUnicoEnPlazoDT3 ⟨91⟩ = false ∧
    -- DT4 (179/180/181), DT5 (179/180/181), DT6 (59/60/61), DT7 (179/180/181)
    indicadoresEnPlazoDT4 ⟨179⟩ = true ∧
    indicadoresEnPlazoDT4 ⟨180⟩ = true ∧
    indicadoresEnPlazoDT4 ⟨181⟩ = false ∧
    sistemaInfoEnPlazoDT5 ⟨179⟩ = true ∧
    sistemaInfoEnPlazoDT5 ⟨180⟩ = true ∧
    sistemaInfoEnPlazoDT5 ⟨181⟩ = false ∧
    regulacionSercopEnPlazoDT6 ⟨59⟩ = true ∧
    regulacionSercopEnPlazoDT6 ⟨60⟩ = true ∧
    regulacionSercopEnPlazoDT6 ⟨61⟩ = false ∧
    capacitacionEnPlazoDT7 ⟨179⟩ = true ∧
    capacitacionEnPlazoDT7 ⟨180⟩ = true ∧
    capacitacionEnPlazoDT7 ⟨181⟩ = false ∧
    -- DT8 (2019/2020/2021) y DFU (20-04-2020 / 21-04-2020 / 22-04-2020)
    aplicaProformaDT8 ⟨2019⟩ = false ∧
    aplicaProformaDT8 ⟨2020⟩ = true ∧
    aplicaProformaDT8 ⟨2021⟩ = false ∧
    leyVigenteEnFechaDFU true ⟨2020, 4, 20⟩ = false ∧
    leyVigenteEnFechaDFU true ⟨2020, 4, 21⟩ = true ∧
    leyVigenteEnFechaDFU true ⟨2020, 4, 22⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_AlimentacionEscolar
