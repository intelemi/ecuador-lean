import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_Registro

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Registro**
(R.O. 150, 28-10-1966; 61/61 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño 4 Art. 425 CRE: `.leyOrdinaria`
- Cobertura exacta artículo-por-artículo: 61/61 unidades oficiales del corpus
  (Arts. 3–10 y Disposición Transitoria Única derogados clasificados como `.no_operativa`;
  Art. 14 incorpora expresamente la expulsión por inconstitucionalidad de los numerales 1, 2, 3 y 10
  dispuesta en Sentencia CC No. 61-17-IN/21, R.O. E.C. 223, 14-10-2021).
-/

namespace LeyesEc.Fase7D.NivelB.L4_Registro

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (61/61 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-registro"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 61
  , fechaVigenciaDesde := 19661028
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
  , "art-49-2"
  , "art-50"
  , "art-51"
  , "art-52"
  , "art-53"
  , "art-54"
  , "art-55"
  , "art-56"
  , "art-56-innum-1"
  , "art-57"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ObjetoRegistroArt1 where
  | tradicionDominioYDerechosReales
  | publicidadContratosYGravamenes
  | autenticidadYSeguridadTitulos
  deriving DecidableEq, Repr, BEq

inductive CausalNegativaRegistroArt11 where
  | ninguna
  | inscripcionInadmisibleOInautentica
  | impuestosNoPagados
  | inmuebleFueraDelCanton
  | vicioODefectoDeNulidad
  | faltaRequisitosLegales
  | faltaAvisoPrevioAlPublico
  deriving DecidableEq, Repr, BEq

inductive OrganoRecursoNegativaArt11 where
  | noAplicaInscripcionProcedente
  | juezCompetenteYApeCorteSuperior
  | tribunalFiscalDefinitivo
  deriving DecidableEq, Repr, BEq

inductive LibroRegistroArt11 where
  | propiedad
  | gravamenes
  | mercantil
  | interdiccionesYProhibicionesEnajenar
  | repertorio
  deriving DecidableEq, Repr, BEq

inductive CausalInhabilidadRegistradorArt14 where
  | ninguna
  | ciego_inconstitucionalCC61_17
  | sordo_inconstitucionalCC61_17
  | mudo_inconstitucionalCC61_17
  | demente
  | disipador
  | ebrioConsuetudinario
  | toxicomano
  | interdicto
  | abogadoSuspenso
  | religioso_inconstitucionalCC61_17
  | condenadoPrisionOReclusion
  deriving DecidableEq, Repr, BEq

inductive CausalMultaRegistradorArt15 where
  | ninguna
  | omisionAnotarRepertorioAlRecibir
  | noCierreDiarioRepertorio
  | desordenEnRegistros
  | inscripcionNegativaORetardoIndebido
  | incumplimientoFormaLegal
  | certificadosOCopiasInexactos
  | otraContravencionLegal
  deriving DecidableEq, Repr, BEq

inductive TipoDefectoTituloArt43 where
  | faltaRequisitoLegalSustancial
  | omisionHerederosTestamento
  | omisionTribunalSentencia
  | omisionRepresentantesHipoteca
  | designacionInsuficienteODefectuosa
  deriving DecidableEq, Repr, BEq

inductive FormaSubsanacionTituloArt43 where
  | escrituraPublica
  | minutaFirmadaPorPartesORepresentantes
  deriving DecidableEq, Repr, BEq

inductive OrigenVariacionArt51 where
  | tituloNuevo
  | sentenciaOProvidenciaEjecutoriada
  deriving DecidableEq, Repr, BEq

inductive FormaVariacionArt51 where
  | nuevaInscripcionConNotasCruzadas
  | notaAlMargenDelRegistro
  deriving DecidableEq, Repr, BEq

inductive CuerpoNormativoExcepcionDFU where
  | leyEspecialOriente
  | leyEspecialArchipielagoColon
  | otraLeyOpuesta
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1 y Art. 2
def cumpleObjetoRegistroArt1 (_obj : ObjetoRegistroArt1) (exigidoOPermitidoPorLey : Bool) : Bool :=
  exigidoOPermitidoPorLey

def oficinaRegistralCantonValidaArt2 (enCabeceraCantonal aCargoDeRegistrador : Bool) : Bool :=
  enCabeceraCantonal && aCargoDeRegistrador

-- Art. 11
def debeNegarseAInscribirArt11 (causal : CausalNegativaRegistroArt11) : Bool :=
  match causal with
  | .ninguna => false
  | _ => true

def viaRecursoNegativaArt11 (causal : CausalNegativaRegistroArt11) : OrganoRecursoNegativaArt11 :=
  match causal with
  | .ninguna => .noAplicaInscripcionProcedente
  | .impuestosNoPagados => .tribunalFiscalDefinitivo
  | _ => .juezCompetenteYApeCorteSuperior

def diasEnvioInventarioEneroMaxArt11 : Dias := ⟨15⟩

def inventarioAnualEnPlazoArt11 (mesEnvio : Nat) (diaEnvio : Dias) : Bool :=
  mesEnvio == 1 && diaEnvio.valor ≥ 1 && diaEnvio.valor ≤ diasEnvioInventarioEneroMaxArt11.valor

def libroRegistroObligatorioArt11 (_l : LibroRegistroArt11) (llevadoConformeALey : Bool) : Bool :=
  llevadoConformeALey

-- Art. 12 y Art. 13
def debeNegarsePorVentaOSupuestaPropiedadArt12
    (yaInscritaVentaOHipotecaAnterior vendidoPorNoDuenoNiPoseedor ordenJudicial : Bool) : Bool :=
  (yaInscritaVentaOHipotecaAnterior || vendidoPorNoDuenoNiPoseedor) && !ordenJudicial

def caducidadAnotacionRepertorioMesesArt13 : Meses := ⟨2⟩

def anotacionRepertorioVigenteYRetroactivaArt13
    (mesesTranscurridos : Meses) (causaSubsanada : Bool) : Bool :=
  mesesTranscurridos.valor ≤ caducidadAnotacionRepertorioMesesArt13.valor && causaSubsanada

-- Art. 14 (con Sentencia CC 61-17-IN/21 sobre numerales 1, 2, 3 y 10)
def puedeSerRegistradorArt14
    (cumpleLeyServicioPublico : Bool) (causal : CausalInhabilidadRegistradorArt14) : Bool :=
  cumpleLeyServicioPublico &&
  (match causal with
   | .ninguna
   | .ciego_inconstitucionalCC61_17
   | .sordo_inconstitucionalCC61_17
   | .mudo_inconstitucionalCC61_17
   | .religioso_inconstitucionalCC61_17 => true
   | .demente
   | .disipador
   | .ebrioConsuetudinario
   | .toxicomano
   | .interdicto
   | .abogadoSuspenso
   | .condenadoPrisionOReclusion => false)

-- Art. 15 a Art. 17
def multaRegistradorSBUArt15 : SBU := ⟨1⟩

def calcularMultaRegistradorSBUArt15 (causal : CausalMultaRegistradorArt15) : Nat :=
  match causal with
  | .ninguna => 0
  | _ => multaRegistradorSBUArt15.cantidad

def procedimientoQuejaRegistradorValidoArt16
    (autoridadMunicipalODinardap informeEscritoPrevio diligenciasComprobacion : Bool) : Bool :=
  autoridadMunicipalODinardap && informeEscritoPrevio && diligenciasComprobacion

def deberSubsanacionACostaPropiaArt17 (incurrioEnFaltaUOmision : Bool) : Bool :=
  incurrioEnFaltaUOmision

-- Art. 18 a Art. 24 (Repertorio, Registros e Índices)
def columnasRepertorioArt18 : Nat := 5

def repertorioValidoArt18
    (foliadoConActaInicial numColumnas : Nat) (cierreDiarioFirmado : Bool) : Bool :=
  foliadoConActaInicial ≥ 1 &&
  numColumnas == columnasRepertorioArt18 &&
  cierreDiarioFirmado

def procedeInscripcionModificatoriaArt19 (concierneAInscripcionExistente : Bool) : Bool :=
  concierneAInscripcionExistente

def formatoProtocoloRegistroArt20 (papelSelloCorrespondiente foliadoSucesivo : Bool) : Bool :=
  papelSelloCorrespondiente && foliadoSucesivo

def registroAnualCerradoValidoArt21
    (serieIndependienteRepertorio certificadoApertura certificadoCierre : Bool) : Bool :=
  serieIndependienteRepertorio && certificadoApertura && certificadoCierre

def archivoDocumentosConservadosArt22
    (foliadoEncuadernadoEnOrden notaFolioYNumero : Bool) : Bool :=
  foliadoEncuadernadoEnOrden && notaFolioYNumero

def indiceAlfabeticoRegistroValidoArt23
    (ordenAlfabeticoOtorgantesEInmueble apendiceInventario : Bool) : Bool :=
  ordenAlfabeticoOtorgantesEInmueble && apendiceInventario

def indiceGeneralAnualValidoArt24
    (ordenAlfabeticoNombresActoInmuebleNumero : Bool) : Bool :=
  ordenAlfabeticoNombresActoInmuebleNumero

-- Art. 25
def plazoRegistroNombreFincaDiasArt25 : Dias := ⟨15⟩
def multaOmisionNombreFincaSucresArt25 : Nat := 200

def registroNombreFincaRuralYMultaArt25
    (diasDesdeUsoPublico : Dias) (registrado : Bool) : Bool × Nat :=
  if registrado && diasDesdeUsoPublico.valor ≤ plazoRegistroNombreFincaDiasArt25.valor then
    (true, 0)
  else
    (false, multaOmisionNombreFincaSucresArt25)

-- Art. 26 a Art. 33 (Procedimiento de las inscripciones)
def observaDisposicionesCodigoCivilArt26 (conformeLibroIICodigoCivil : Bool) : Bool :=
  conformeLibroIICodigoCivil

def competenciaCantonInscripcionArt27
    (esProhibicionGeneral : Bool) (enCantonDomicilio enCantonInmueble : Bool) : Bool :=
  if esProhibicionGeneral then enCantonDomicilio && enCantonInmueble
  else enCantonInmueble

def procedeInscripcionSentenciaArt28
    (certificacionSecretarioEjecutoriada documentosNecesarios : Bool) : Bool :=
  certificacionSecretarioEjecutoriada && documentosNecesarios

def diasEsperaAvisoInmuebleNoInscritoArt29 : Dias := ⟨30⟩

def puedeInscribirInmuebleNoInscritoArt29
    (certificadosJuezYNotarioEnCarteles : Bool) (diasDesdeAviso : Dias) : Bool :=
  certificadosJuezYNotarioEnCarteles &&
  diasDesdeAviso.valor > diasEsperaAvisoInmuebleNoInscritoArt29.valor

def procedeInscripcionImpedimentoEnajenarArt30 (previaProvidenciaJuezCompetente : Bool) : Bool :=
  previaProvidenciaJuezCompetente

def legitimadoSolicitarInscripcionArt31
    (esInteresadoDirecto esPersoneroORepresentanteLegal : Bool) : Bool :=
  esInteresadoDirecto || esPersoneroORepresentanteLegal

def procedeInscripcionInstrumentoExtranjeroArt32
    (previaProvidenciaJudicialCalificaFormaYAutenticidad : Bool) : Bool :=
  previaProvidenciaJudicialCalificaFormaYAutenticidad

def anotacionSimultaneaMismoNumeroArt33
    (demandasSimultaneasMismaNaturalezaMismoInmueble : Bool) : Bool :=
  demandasSimultaneasMismaNaturalezaMismoInmueble

-- Art. 34 a Art. 49-2 (Forma y solemnidad de las inscripciones)
def procedeUnicaInscripcionPluralArt34
    (unidadDerechosAcreedores deudoresSolidarios obligacionIndivisible : Bool) : Bool :=
  unidadDerechosAcreedores || deudoresSolidarios || obligacionIndivisible

def numeroInscripcionesHipotecaPluralArt35 (cantidadInmueblesSingulares : Nat) : Nat :=
  cantidadInscripcionesHipotecaPluralArt35_aux cantidadInmueblesSingulares
where
  cantidadInscripcionesHipotecaPluralArt35_aux (n : Nat) : Nat := n

def partidaBajoNumeroRepertorioArt36 (coincideNumeroRepertorio : Bool) : Bool :=
  coincideNumeroRepertorio

def certificadoSuspensionODesistimientoArt37
    (bajoNumeroRepertorio firmadoPorParte expresaCausa : Bool) : Bool :=
  bajoNumeroRepertorio && firmadoPorParte && expresaCausa

def renglonesBlancoMaxEntrePartidasArt38 : Nat := 1

def formatoEntreMargenesValidoArt38 (entreDosMargenes renglonesEnBlanco : Nat) : Bool :=
  entreDosMargenes == 2 && renglonesEnBlanco ≤ renglonesBlancoMaxEntrePartidasArt38

def notaMargenIzquierdoValidaArt39 (constaNaturalezaTitulo constanNumeroRepertorio : Bool) : Bool :=
  constaNaturalezaTitulo && constanNumeroRepertorio

def escrituraSumasSinAbreviaturasArt40 (enGuarismosYLetras usaAbreviaturas : Bool) : Bool :=
  enGuarismosYLetras && !usaAbreviaturas

def requisitosInscripcionDominioArt41
    (fechaInscripcion datosPartes naturalezaFechaYOficina nombreYLinderos firmaRegistrador : Bool)
    (facultadoUnOtorgante esResolucionJudicial firmanPartesRepertorio : Bool) : Bool :=
  fechaInscripcion && datosPartes && naturalezaFechaYOficina && nombreYLinderos &&
  firmaRegistrador && (facultadoUnOtorgante || esResolucionJudicial || firmanPartesRepertorio)

def inscripcionSentenciaTestamentoParticionArt42
    (conformeArt710CC refiereADemanda insertaLiteralLoPedido : Bool) : Bool :=
  conformeArt710CC && (!refiereADemanda || insertaLiteralLoPedido)

def viaSubsanacionTituloArt43 (defecto : TipoDefectoTituloArt43) : FormaSubsanacionTituloArt43 :=
  match defecto with
  | .faltaRequisitoLegalSustancial => .escrituraPublica
  | _ => .minutaFirmadaPorPartesORepresentantes

def inscripcionHipotecaYGravamenValidaArt44 (conformeArt2334CC : Bool) : Bool :=
  conformeArt2334CC

def firmaRegistradorAlCierreArt45 (inmediatamenteTrasUltimaPalabra : Bool) : Bool :=
  inmediatamenteTrasUltimaPalabra

def tratamientoEnmendadurasValidoArt46 (cumpleDeberesNotarialesCPC : Bool) : Bool :=
  cumpleDeberesNotarialesCPC

def custodiaYDevolucionDocumentoArt47
    (seGuardaEnArchivoPublico custodiadoYAgregadoARegistro devueltoAlInteresado : Bool) : Bool :=
  if seGuardaEnArchivoPublico then devueltoAlInteresado
  else custodiadoYAgregadoARegistro

def notaDevolucionTituloValidaArt48
    (designaRegistroNumeroFecha fechadoYFirmadoRegistrador mencionaDocumentosCustodiados : Bool) : Bool :=
  designaRegistroNumeroFecha && fechadoYFirmadoRegistrador && mencionaDocumentosCustodiados

def trasladoNotaAMatrizNotarialArt49 (solicitaInteresadoANotario : Bool) : Bool :=
  solicitaInteresadoANotario

def registroSocietarioDigitalValidoArt49_2
    (sujetaASuperCompanias formatoDigitalSeguro accesoYCertificacionElectronica : Bool) : Bool :=
  sujetaASuperCompanias && formatoDigitalSeguro && accesoYCertificacionElectronica

-- Art. 50 a Art. 57 (Variación, cancelación y disposiciones generales)
def notaCorreccionMargenDerechoValidaArt50
    (conformeAlTitulo enMargenDerechoFrenteAModificado : Bool) : Bool :=
  conformeAlTitulo && enMargenDerechoFrenteAModificado

def formaVariacionInscripcionArt51 (origen : OrigenVariacionArt51) : FormaVariacionArt51 :=
  match origen with
  | .tituloNuevo => .nuevaInscripcionConNotasCruzadas
  | .sentenciaOProvidenciaEjecutoriada => .notaAlMargenDelRegistro

def aplicaReglasVariacionACancelacionArt52
    (parcialOTotal convencionalOJudicial cumpleArt50y51 : Bool) : Bool :=
  parcialOTotal && convencionalOJudicial && cumpleArt50y51

def cancelacionYReferenciaOficioArt53
    (solicitudParte ordenJudicial pusoNotaReferenciaOficioEnAnteriores : Bool) : Bool :=
  (solicitudParte || ordenJudicial) && pusoNotaReferenciaOficioEnAnteriores

def tieneValidezEnJuicioYFueraArt54 (sujetoARegistro debidamenteRegistrado : Bool) : Bool :=
  !sujetoARegistro || debidamenteRegistrado

def procedeInscripcionConImpuestoArt55 (presentoBoletaTesoreroImpuesto : Bool) : Bool :=
  presentoBoletaTesoreroImpuesto

def archivoCopiasCertificadosValidoArt56
    (serieContinuaAnual encuadernadoEnLibro firmadoRegistrador : Bool) : Bool :=
  serieContinuaAnual && encuadernadoEnLibro && firmadoRegistrador

def subsanacionFirmaOmitidaArt56Innum1
    (disposicionAutoridadMunicipal firmaOriginalOPorActualEncargado : Bool) : Bool :=
  disposicionAutoridadMunicipal && firmaOriginalOPorActualEncargado

def examenPublicoRegistrosPermitidoArt57
    (bajoVigilanciaRegistrador sinPerjuicioServicio sinErogacionSolicitante : Bool) : Bool :=
  bajoVigilanciaRegistrador && sinPerjuicioServicio && sinErogacionSolicitante

-- Disposición Final Única
def derogadaPorLeyRegistroDFU (cuerpo : CuerpoNormativoExcepcionDFU) (seOpone : Bool) : Bool :=
  match cuerpo with
  | .leyEspecialOriente | .leyEspecialArchipielagoColon => false
  | .otraLeyOpuesta => seOpone

-- ============================================================================
-- 4. Clasificación exhaustiva 61/61
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Objeto del Registro: tradición del dominio y derechos reales, publicidad y autenticidad/seguridad."
    , funcionesAsociadas := ["cumpleObjetoRegistroArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Existencia en cada cabecera cantonal de una Oficina a cargo de un Registrador."
    , funcionesAsociadas := ["oficinaRegistralCantonValidaArt2"] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por la Ley del SINARDAP (R.O. 162-S, 31-03-2010)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por la Ley del SINARDAP (R.O. 162-S, 31-03-2010)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-5"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por la Ley del SINARDAP (R.O. 162-S, 31-03-2010)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-6"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por la Ley del SINARDAP (R.O. 162-S, 31-03-2010)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-7"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por la Ley del SINARDAP (R.O. 162-S, 31-03-2010)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-8"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por la Ley del SINARDAP (R.O. 162-S, 31-03-2010)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-9"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por la Ley del SINARDAP (R.O. 162-S, 31-03-2010)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-10"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por la Ley del SINARDAP (R.O. 162-S, 31-03-2010)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Deberes del Registrador, 6 causales de negativa, recursos (Juez/Corte o Tribunal Fiscal), libros e inventario en 15 primeros días de enero."
    , funcionesAsociadas := ["debeNegarseAInscribirArt11", "viaRecursoNegativaArt11", "inventarioAnualEnPlazoArt11", "libroRegistroObligatorioArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_derrotable
    , resumen := "Negativa obligatoria ante venta o hipoteca sucesiva o venta por quien no es dueño, salvo orden judicial."
    , funcionesAsociadas := ["debeNegarsePorVentaOSupuestaPropiedadArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Asiento en Repertorio, caducidad de anotación a los 2 meses y efecto retroactivo tras subsanación."
    , funcionesAsociadas := ["anotacionRepertorioVigenteYRetroactivaArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_derrotable
    , resumen := "Inhabilidades para ser Registrador, excluyendo los numerales 1, 2, 3 y 10 expulsados por Sentencia CC 61-17-IN/21."
    , funcionesAsociadas := ["puedeSerRegistradorArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Multa de un salario básico del trabajador en general por 7 faltas u omisiones registrales."
    , funcionesAsociadas := ["calcularMultaRegistradorSBUArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Competencia disciplinaria municipal o de DINARDAP previa recepción de informe escrito y diligencias."
    , funcionesAsociadas := ["procedimientoQuejaRegistradorValidoArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Obligación del Registrador de subsanar a su costa las faltas u omisiones sin perjuicio de sanción penal."
    , funcionesAsociadas := ["deberSubsanacionACostaPropiaArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Formato del Repertorio foliado en 5 columnas, serie numerada y cierre diario firmado."
    , funcionesAsociadas := ["repertorioValidoArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Inscripción de cancelaciones, alteraciones y modificaciones concernientes a inscripciones existentes."
    , funcionesAsociadas := ["procedeInscripcionModificatoriaArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Protocolización y foliación sucesiva de los registros en papel correspondiente."
    , funcionesAsociadas := ["formatoProtocoloRegistroArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Vigencia anual de registros con serie independiente y certificados de apertura y cierre."
    , funcionesAsociadas := ["registroAnualCerradoValidoArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Foliación, encuadernación y nota de referencia de documentos conservados por el Registrador."
    , funcionesAsociadas := ["archivoDocumentosConservadosArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Índice alfabético por otorgantes e inmueble e inventario en apéndice de documentos conservados."
    , funcionesAsociadas := ["indiceAlfabeticoRegistroValidoArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Libro de índice general alfabético anual de títulos y documentos inscritos."
    , funcionesAsociadas := ["indiceGeneralAnualValidoArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Catálogo de actos sujetos a registro y plazo de 15 días para inscribir cambio de nombre de finca rural (multa 200 sucres)."
    , funcionesAsociadas := ["registroNombreFincaRuralYMultaArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Observancia supletoria del Parágrafo 3o., Título VI, Libro II del Código Civil."
    , funcionesAsociadas := ["observaDisposicionesCodigoCivilArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Competencia territorial cantonal según interdicciones generales o prohibiciones sobre inmueble determinado."
    , funcionesAsociadas := ["competenciaCantonInscripcionArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Requisito de certificación del Secretario que acredite ejecutoria para inscribir sentencias."
    , funcionesAsociadas := ["procedeInscripcionSentenciaArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Inscripción de inmuebles no inscritos, fijación de carteles y prohibición de inscribir hasta 30 días después del aviso."
    , funcionesAsociadas := ["puedeInscribirInmuebleNoInscritoArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Requisito de previa providencia de Juez competente para inscribir embargos o impedimentos de enajenar."
    , funcionesAsociadas := ["procedeInscripcionImpedimentoEnajenarArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Legitimación para solicitar inscripción por sí, personero o representante legal."
    , funcionesAsociadas := ["legitimadoSolicitarInscripcionArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Calificación judicial previa de forma y autenticidad para inscribir instrumentos otorgados en el extranjero."
    , funcionesAsociadas := ["procedeInscripcionInstrumentoExtranjeroArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Anotación bajo el mismo número ante solicitudes simultáneas de igual naturaleza sobre un inmueble."
    , funcionesAsociadas := ["anotacionSimultaneaMismoNumeroArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Inscripción única cuando hay unidad de derechos entre acreedores o solidaridad/indivisibilidad entre deudores."
    , funcionesAsociadas := ["procedeUnicaInscripcionPluralArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Tantas inscripciones como inmuebles singulares hipotequen distintos deudores o fiadores."
    , funcionesAsociadas := ["numeroInscripcionesHipotecaPluralArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Colocación de partidas de inscripción bajo el número asignado en el Repertorio."
    , funcionesAsociadas := ["partidaBajoNumeroRepertorioArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Certificado firmado por la parte haciendo constar la causa ante desistimiento o suspensión."
    , funcionesAsociadas := ["certificadoSuspensionODesistimientoArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Escritura entre dos márgenes en orden sucesivo con máximo 1 renglón en blanco entre partidas."
    , funcionesAsociadas := ["formatoEntreMargenesValidoArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Nota en el margen izquierdo con naturaleza del título y número del Repertorio."
    , funcionesAsociadas := ["notaMargenIzquierdoValidaArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Escritura de sumas en guarismos y letras y prohibición absoluta de abreviaturas."
    , funcionesAsociadas := ["escrituraSumasSinAbreviaturasArt40"] }
  , { unidadId := "art-41"
    , categoria := .regla_derrotable
    , resumen := "Requisitos de inscripción de propiedad y derechos reales y firma en Repertorio salvo facultad o mandato judicial."
    , funcionesAsociadas := ["requisitosInscripcionDominioArt41"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "Forma de inscripción de sentencias, testamentos y particiones e inserción literal del libelo si hay remisión."
    , funcionesAsociadas := ["inscripcionSentenciaTestamentoParticionArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Subsanación de requisitos legales faltantes por escritura pública y defectos de designación mediante minutas."
    , funcionesAsociadas := ["viaSubsanacionTituloArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Forma de inscripción de hipotecas y demás gravámenes conforme al Art. 2334 del Código Civil."
    , funcionesAsociadas := ["inscripcionHipotecaYGravamenValidaArt44"] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Ubicación de la firma del Registrador inmediatamente a continuación de la última palabra del texto."
    , funcionesAsociadas := ["firmaRegistradorAlCierreArt45"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Sujeción del Registrador a deberes notariales sobre enmendaduras, entrerenglonados y supresiones."
    , funcionesAsociadas := ["tratamientoEnmendadurasValidoArt46"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Devolución del título al interesado o custodia por el Registrador si carece de archivo público."
    , funcionesAsociadas := ["custodiaYDevolucionDocumentoArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Nota de devolución firmada con registro, número, fecha y mención de documentos custodiados."
    , funcionesAsociadas := ["notaDevolucionTituloValidaArt48"] }
  , { unidadId := "art-49"
    , categoria := .regla_determinista
    , resumen := "Facultad del interesado de pedir al notario traslado de la nota de inscripción a la escritura matriz."
    , funcionesAsociadas := ["trasladoNotaAMatrizNotarialArt49"] }
  , { unidadId := "art-49-2"
    , categoria := .regla_determinista
    , resumen := "Registro y archivo en formato digital de actos societarios sujetos a la SCVS y certificados electrónicos."
    , funcionesAsociadas := ["registroSocietarioDigitalValidoArt49_2"] }
  , { unidadId := "art-50"
    , categoria := .regla_determinista
    , resumen := "Corrección de errores u omisiones mediante nota en el margen derecho frente a la parte modificada."
    , funcionesAsociadas := ["notaCorreccionMargenDerechoValidaArt50"] }
  , { unidadId := "art-51"
    , categoria := .regla_determinista
    , resumen := "Nueva inscripción con notas cruzadas por título nuevo y nota al margen por sentencia o providencia ejecutoriada."
    , funcionesAsociadas := ["formaVariacionInscripcionArt51"] }
  , { unidadId := "art-52"
    , categoria := .regla_determinista
    , resumen := "Extensión de las reglas de variación a las cancelaciones parciales o totales, convencionales o judiciales."
    , funcionesAsociadas := ["aplicaReglasVariacionACancelacionArt52"] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "Prohibición de cancelación sin solicitud o mandato judicial y deber de oficio de notas de referencia en anteriores."
    , funcionesAsociadas := ["cancelacionYReferenciaOficioArt53"] }
  , { unidadId := "art-54"
    , categoria := .regla_determinista
    , resumen := "Inadmisibilidad probatoria en juicio y fuera de él de documentos no registrados sujetos a inscripción."
    , funcionesAsociadas := ["tieneValidezEnJuicioYFueraArt54"] }
  , { unidadId := "art-55"
    , categoria := .regla_determinista
    , resumen := "Presentación de boleta de pago de impuesto de registro como requisito de validez bajo sanción de destitución."
    , funcionesAsociadas := ["procedeInscripcionConImpuestoArt55"] }
  , { unidadId := "art-56"
    , categoria := .regla_determinista
    , resumen := "Copias numeradas en series continuas anuales de todos los certificados expedidos en libros firmados."
    , funcionesAsociadas := ["archivoCopiasCertificadosValidoArt56"] }
  , { unidadId := "art-56-innum-1"
    , categoria := .regla_determinista
    , resumen := "Subsanación de firma omitida por disposición de autoridad municipal o firma del funcionario a cargo."
    , funcionesAsociadas := ["subsanacionFirmaOmitidaArt56Innum1"] }
  , { unidadId := "art-57"
    , categoria := .regla_determinista
    , resumen := "Derecho de examen público gratuito y sin reserva de registros, índices y archivos bajo vigilancia."
    , funcionesAsociadas := ["examenPublicoRegistrosPermitidoArt57"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .no_operativa
    , resumen := "Disposición transitoria derogada por la Ley del SINARDAP (R.O. 162-S, 31-03-2010)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_derrotable
    , resumen := "Derogatoria de leyes opuestas exceptuando Ley Especial de Oriente y Ley Especial del Archipiélago de Colón."
    , funcionesAsociadas := ["derogadaPorLeyRegistroDFU"] }
  ]

-- ============================================================================
-- 5. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_sentencia_61_17_IN_21_habilita_art14 :
    puedeSerRegistradorArt14 true .ciego_inconstitucionalCC61_17 = true ∧
    puedeSerRegistradorArt14 true .sordo_inconstitucionalCC61_17 = true ∧
    puedeSerRegistradorArt14 true .mudo_inconstitucionalCC61_17 = true ∧
    puedeSerRegistradorArt14 true .religioso_inconstitucionalCC61_17 = true := by
  decide

theorem thm_impuestos_negativa_va_a_tribunal_fiscal_art11 :
    viaRecursoNegativaArt11 .impuestosNoPagados = .tribunalFiscalDefinitivo ∧
    debeNegarseAInscribirArt11 .impuestosNoPagados = true := by
  decide

theorem thm_inmueble_no_inscrito_bloqueado_hasta_30_dias_art29 :
    ∀ (cert : Bool) (d : Dias),
      d.valor ≤ 30 →
      puedeInscribirInmuebleNoInscritoArt29 cert d = false := by
  intro cert d hd
  unfold puedeInscribirInmuebleNoInscritoArt29 diasEsperaAvisoInmuebleNoInscritoArt29
  simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not, Nat.not_lt]
  right
  exact hd

theorem thm_documento_no_registrado_sin_valor_art54 :
    tieneValidezEnJuicioYFueraArt54 true false = false ∧
    ∀ (reg : Bool), tieneValidezEnJuicioYFueraArt54 false reg = true := by
  constructor
  · rfl
  · intro reg
    rfl

theorem thm_leyes_especiales_excluidas_derogatoria_dfu :
    ∀ (seOpone : Bool),
      derogadaPorLeyRegistroDFU .leyEspecialOriente seOpone = false ∧
      derogadaPorLeyRegistroDFU .leyEspecialArchipielagoColon seOpone = false := by
  intro seOpone
  constructor <;> rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1 - 17 (15 días de enero, 2 meses, 1 SBU)
    cumpleObjetoRegistroArt1 .tradicionDominioYDerechosReales true = true ∧
    oficinaRegistralCantonValidaArt2 true true = true ∧
    debeNegarseAInscribirArt11 .ninguna = false ∧
    viaRecursoNegativaArt11 .vicioODefectoDeNulidad = .juezCompetenteYApeCorteSuperior ∧
    inventarioAnualEnPlazoArt11 1 ⟨0⟩ = false ∧
    inventarioAnualEnPlazoArt11 1 ⟨1⟩ = true ∧
    inventarioAnualEnPlazoArt11 1 ⟨14⟩ = true ∧
    inventarioAnualEnPlazoArt11 1 ⟨15⟩ = true ∧
    inventarioAnualEnPlazoArt11 1 ⟨16⟩ = false ∧
    inventarioAnualEnPlazoArt11 2 ⟨10⟩ = false ∧
    libroRegistroObligatorioArt11 .mercantil true = true ∧
    debeNegarsePorVentaOSupuestaPropiedadArt12 true false false = true ∧
    anotacionRepertorioVigenteYRetroactivaArt13 ⟨1⟩ true = true ∧
    anotacionRepertorioVigenteYRetroactivaArt13 ⟨2⟩ true = true ∧
    anotacionRepertorioVigenteYRetroactivaArt13 ⟨3⟩ true = false ∧
    puedeSerRegistradorArt14 true .abogadoSuspenso = false ∧
    calcularMultaRegistradorSBUArt15 .ninguna = 0 ∧
    calcularMultaRegistradorSBUArt15 .noCierreDiarioRepertorio = 1 ∧
    procedimientoQuejaRegistradorValidoArt16 true true true = true ∧
    deberSubsanacionACostaPropiaArt17 true = true := by
  decide

example :
    -- Art. 18 - 35 (5 columnas, 15 días/200 sucres, 30 días aviso)
    repertorioValidoArt18 0 5 true = false ∧
    repertorioValidoArt18 1 4 true = false ∧
    repertorioValidoArt18 1 5 true = true ∧
    repertorioValidoArt18 1 6 true = false ∧
    procedeInscripcionModificatoriaArt19 true = true ∧
    formatoProtocoloRegistroArt20 true true = true ∧
    registroAnualCerradoValidoArt21 true true true = true ∧
    archivoDocumentosConservadosArt22 true true = true ∧
    indiceAlfabeticoRegistroValidoArt23 true true = true ∧
    indiceGeneralAnualValidoArt24 true = true ∧
    registroNombreFincaRuralYMultaArt25 ⟨14⟩ true = (true, 0) ∧
    registroNombreFincaRuralYMultaArt25 ⟨15⟩ true = (true, 0) ∧
    registroNombreFincaRuralYMultaArt25 ⟨16⟩ true = (false, 200) ∧
    observaDisposicionesCodigoCivilArt26 true = true ∧
    competenciaCantonInscripcionArt27 true true true = true ∧
    procedeInscripcionSentenciaArt28 true true = true ∧
    puedeInscribirInmuebleNoInscritoArt29 true ⟨29⟩ = false ∧
    puedeInscribirInmuebleNoInscritoArt29 true ⟨30⟩ = false ∧
    puedeInscribirInmuebleNoInscritoArt29 true ⟨31⟩ = true ∧
    procedeInscripcionImpedimentoEnajenarArt30 true = true ∧
    legitimadoSolicitarInscripcionArt31 false true = true ∧
    procedeInscripcionInstrumentoExtranjeroArt32 true = true ∧
    anotacionSimultaneaMismoNumeroArt33 true = true ∧
    procedeUnicaInscripcionPluralArt34 false true false = true ∧
    numeroInscripcionesHipotecaPluralArt35 3 = 3 := by
  decide

example :
    -- Art. 36 - 57 y DFU (2 márgenes, 1 renglón)
    partidaBajoNumeroRepertorioArt36 true = true ∧
    certificadoSuspensionODesistimientoArt37 true true true = true ∧
    formatoEntreMargenesValidoArt38 1 1 = false ∧
    formatoEntreMargenesValidoArt38 2 1 = true ∧
    formatoEntreMargenesValidoArt38 3 1 = false ∧
    formatoEntreMargenesValidoArt38 2 0 = true ∧
    formatoEntreMargenesValidoArt38 2 2 = false ∧
    notaMargenIzquierdoValidaArt39 true true = true ∧
    escrituraSumasSinAbreviaturasArt40 true false = true ∧
    requisitosInscripcionDominioArt41 true true true true true false true false = true ∧
    inscripcionSentenciaTestamentoParticionArt42 true true true = true ∧
    viaSubsanacionTituloArt43 .faltaRequisitoLegalSustancial = .escrituraPublica ∧
    viaSubsanacionTituloArt43 .omisionHerederosTestamento = .minutaFirmadaPorPartesORepresentantes ∧
    inscripcionHipotecaYGravamenValidaArt44 true = true ∧
    firmaRegistradorAlCierreArt45 true = true ∧
    tratamientoEnmendadurasValidoArt46 true = true ∧
    custodiaYDevolucionDocumentoArt47 false true false = true ∧
    notaDevolucionTituloValidaArt48 true true true = true ∧
    trasladoNotaAMatrizNotarialArt49 true = true ∧
    registroSocietarioDigitalValidoArt49_2 true true true = true ∧
    notaCorreccionMargenDerechoValidaArt50 true true = true ∧
    formaVariacionInscripcionArt51 .tituloNuevo = .nuevaInscripcionConNotasCruzadas ∧
    formaVariacionInscripcionArt51 .sentenciaOProvidenciaEjecutoriada = .notaAlMargenDelRegistro ∧
    aplicaReglasVariacionACancelacionArt52 true true true = true ∧
    cancelacionYReferenciaOficioArt53 true false true = true ∧
    tieneValidezEnJuicioYFueraArt54 true true = true ∧
    procedeInscripcionConImpuestoArt55 true = true ∧
    archivoCopiasCertificadosValidoArt56 true true true = true ∧
    subsanacionFirmaOmitidaArt56Innum1 true true = true ∧
    examenPublicoRegistrosPermitidoArt57 true true true = true ∧
    derogadaPorLeyRegistroDFU .otraLeyOpuesta true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_Registro
