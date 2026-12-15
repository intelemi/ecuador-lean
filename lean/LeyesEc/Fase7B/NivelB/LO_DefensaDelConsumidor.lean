import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_DefensaDelConsumidor

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados
externos, sin evaluación nativa externa) de la **Ley Orgánica de Defensa del Consumidor**
(R.O. 116, Suplemento, 10-07-2000; 112/112 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre derechos y obligaciones, publicidad y rotulado, garantías y servicios técnicos,
  servicios públicos domiciliarios, contratos de adhesión y cláusulas nulas, ventas a
  crédito y cobranza, prácticas abusivas, bienes peligrosos, asociaciones de consumidores,
  control de calidad INEN, régimen de infracciones/sanciones, Defensoría del Pueblo,
  procedimiento contravencional y disposiciones transitorias y finales.
-/

namespace LeyesEc.Fase7B.NivelB.LO_DefensaDelConsumidor

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (112/112 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-defensa-del-consumidor"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 112
  , fechaVigenciaDesde := 20000710
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "art-6"
  , "art-6-1"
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
  , "art-50"
  , "art-51"
  , "art-52"
  , "art-53"
  , "art-54"
  , "art-55"
  , "art-56"
  , "art-57"
  , "art-58"
  , "art-59"
  , "art-59-innum-1"
  , "art-59-innum-2"
  , "art-59-innum-3"
  , "art-59-innum-4"
  , "art-59-innum-5"
  , "art-59-innum-6"
  , "art-59-innum-7"
  , "art-59-innum-8"
  , "art-60"
  , "art-61"
  , "art-62"
  , "art-63"
  , "art-64"
  , "art-65"
  , "art-66"
  , "art-67"
  , "art-68"
  , "art-69"
  , "art-70"
  , "art-71"
  , "art-72"
  , "art-73"
  , "art-74"
  , "art-75"
  , "art-76"
  , "art-77"
  , "art-78"
  , "art-79"
  , "art-80"
  , "art-81"
  , "art-82"
  , "art-83"
  , "art-84"
  , "art-85"
  , "art-86"
  , "art-87"
  , "art-88"
  , "art-89"
  , "art-90"
  , "art-91"
  , "art-92"
  , "art-93"
  , "art-94"
  , "art-95"
  , "disposicion-final-primera"
  , "disposicion-final-segunda"
  , "disposicion-final-tercera"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive JerarquiaNormaConfrontada where
  | constitucion
  | leyOrganica
  | leyOrdinaria
  | reglamento
  deriving DecidableEq, Repr, BEq

inductive SentidoInterpretacion where
  | masFavorableConsumidor
  | masFavorableProveedor
  deriving DecidableEq, Repr, BEq

inductive RolAgenteMercado where
  | consumidorFinal
  | usuarioServicio
  | productorFabricante
  | importador
  | distribuidorComerciante
  | prestadorServicioHabitual
  | prestadorServicioPublicoConcesionario
  | anunciante
  | intermediarioSinConsumoFinal
  deriving DecidableEq, Repr, BEq

inductive DerechoFundamentalArt4 where
  | vidaSaludSeguridad
  | libreEleccionCalidad
  | serviciosBasicosOptimos
  | informacionVerazOportuna
  | tratoEquitativoNoDiscriminatorio
  | proteccionPublicidadEnganosaOAbusiva
  | educacionConsumidor
  | reparacionEIndemnizacion
  | asociacionYConsulta
  | tutelaAdministrativaYJudicial
  | accionesAdministrativasJudiciales
  | libroDeReclamos
  deriving DecidableEq, Repr, BEq

inductive CausalPublicidadEnganosaArt7 where
  | ninguna
  | paisOrigenLugarOTecnologia
  | beneficiosPrecioFinanciamiento
  | caracteristicasBasicasGarantias
  | reconocimientosDistincionesFalsas
  | comunicacionTrasRechazoPrevio
  deriving DecidableEq, Repr, BEq

structure RotuladoAlimenticioArt14 where
  nombreProducto : Bool
  marcaComercial : Bool
  identificacionLote : Bool
  razonSocialEmpresa : Bool
  contenidoNeto : Bool
  registroSanitario : Bool
  valorNutricional : Bool
  fechaExpiracion : Bool
  listaIngredientes : Bool
  precioVentaPublico : Bool
  paisOrigen : Bool
  indicacionArtificialIrradiadoOGM : Bool
  deriving DecidableEq, Repr, BEq

structure RotuladoMedicamentoNaturalArt15 where
  nombreGenericoOMarca : Bool
  marcaComercial : Bool
  identificacionLote : Bool
  razonSocialEmpresa : Bool
  contenidoNeto : Bool
  registroSanitario : Bool
  fechaExpiracion : Bool
  listaComponentes : Bool
  precioVentaPublico : Bool
  paisOrigen : Bool
  contraindicaciones : Bool
  procedenciaYOrigenCulturalNatural : Bool
  deriving DecidableEq, Repr, BEq

inductive OpcionVicioOcultoArt20 where
  | rescisionContrato
  | reposicionBien
  | reduccionPrecio
  deriving DecidableEq, Repr, BEq

inductive ActorCadenaArt28 where
  | productorFabricante
  | importador
  | distribuidorComerciante
  | vendedorFinal
  | titularMarca
  | transportista
  deriving DecidableEq, Repr, BEq

inductive TipoClausulaNulaArt43 where
  | eximeOAtenuaResponsabilidad
  | renunciaDerechosLey
  | invierteCargaPrueba
  | arbitrajeOMediacionObligatorioSinConsentimiento
  | variacionUnilateralPrecioOCondicion
  | resolucionOSuspensionUnilateralProveedor
  | espaciosEnBlancoOIlegibles
  | renunciaDerechosProcesales
  | indefensionOContrariaOrdenPublico
  deriving DecidableEq, Repr, BEq

inductive PracticaAbusivaArt55 where
  | ventaAtadaSinRequisitoLegal
  | rehusarAtencionConStock
  | envioNoSolicitado
  | aprovechamientoDolosoVulnerabilidad
  | incumplirNormasTecnicasINEN
  | formulaReajusteDiversa
  | sinPlazoOAUnicoCriterioProveedor
  | redondeoTiemposFinancieros
  | comunicacionComercialFueraRegla
  | cambioInfoOriginalSinConsentimiento
  | cambioCondicionesAntesAceptacion
  | consultaComoAceptacion
  | inducirAfirmativaComoAceptacion
  deriving DecidableEq, Repr, BEq

inductive DiaSemana where
  | lunes | martes | miercoles | jueves | viernes | sabado | domingo
  deriving DecidableEq, Repr, BEq

inductive SectorReguladoArt70 where
  | comun
  | monetarioFinancieroCOMF
  | telecomunicacionesLOT
  deriving DecidableEq, Repr, BEq

inductive TipoSujetoInfraccionArt70 where
  | personaNoObligadaContabilidad
  | personaObligadaContabilidad
  deriving DecidableEq, Repr, BEq

inductive ObjetivoAsociacionArt63 where
  | difundirLey
  | promoverYProtegerDerechos
  | representarConsumidores
  | capacitacionYEducacion
  | organizacionSolidaria
  | promoverInfoPrecioCalidadRotulado
  | denunciarInfracciones
  | concienciaAmbiental
  | colaborarInvestigacion
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt25VidaUtilINEN : FormalisationBoundary :=
  { unidadId := "art-25"
  , conceptoIndeterminado :=
      "Período razonable de tiempo en función a la vida útil de los bienes conforme a normas técnicas INEN"
  , motivoAbstencion :=
      "La duración de la vida útil post-producción varía por categoría técnica de bien según normas técnicas expedidas por el INEN."
  , autoridadInterprete :=
      "Instituto Ecuatoriano de Normalización (INEN) / Juez competente"
  }

def fronteraArt27EquidadHonorarios : FormalisationBoundary :=
  { unidadId := "art-27"
  , conceptoIndeterminado :=
      "Ética profesional y equidad en honorarios respecto al servicio prestado"
  , motivoAbstencion :=
      "La valoración de equidad y ética profesional depende de la complejidad técnica del caso y los parámetros de cada ley profesional."
  , autoridadInterprete :=
      "Colegios profesionales / Juez competente"
  }

def fronteraArt80Graduacion : FormalisationBoundary :=
  { unidadId := "art-80"
  , conceptoIndeterminado :=
      "Gravedad de la infracción, cuantía de lo disputado y condiciones económicas del infractor"
  , motivoAbstencion :=
      "La dosimetría dentro del rango legal de cada multa es discrecional y motivada según gravedad, cuantía y capacidad económica."
  , autoridadInterprete :=
      "Autoridad competente / Juez de Contravenciones"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1 y Art. 3
def prevaleceSobreLeyOrdinariaArt1 (otra : JerarquiaNormaConfrontada) : Bool :=
  match otra with
  | .leyOrdinaria => true
  | .reglamento => true
  | .leyOrganica => false
  | .constitucion => false

def interpretarProConsumidorArt1 (hayDuda : Bool) : SentidoInterpretacion :=
  if hayDuda then .masFavorableConsumidor else .masFavorableConsumidor

def compatibilidadNormaAmbientalArt3 (cumpleNormaAmbiental : Bool) : Bool :=
  cumpleNormaAmbiental

-- Art. 2
def esConsumidorArt2 (r : RolAgenteMercado) : Bool :=
  match r with
  | .consumidorFinal => true
  | .usuarioServicio => true
  | _ => false

def esProveedorArt2 (r : RolAgenteMercado) : Bool :=
  match r with
  | .productorFabricante => true
  | .importador => true
  | .distribuidorComerciante => true
  | .prestadorServicioHabitual => true
  | .prestadorServicioPublicoConcesionario => true
  | .anunciante => true
  | _ => false

def esPublicidadAbusivaArt2
    (incitaViolencia explotaMiedo aprovechaMenores alteraOrdenPaz peligrosaSalud contieneSubliminal : Bool) : Bool :=
  incitaViolencia || explotaMiedo || aprovechaMenores || alteraOrdenPaz || peligrosaSalud || contieneSubliminal

def esPublicidadEnganosaArt2 (contrariaCondicionesReales induceErrorPorOmisionOForma : Bool) : Bool :=
  contrariaCondicionesReales || induceErrorPorOmisionOForma

def esEspeculacionArt2
    (ocultamiento acuerdoRestriccionVenta renuenciaConExistencias alzaSobreIndicesOficiales : Bool) : Bool :=
  ocultamiento || acuerdoRestriccionVenta || renuenciaConExistencias || alzaSobreIndicesOficiales

-- Art. 4 y Art. 5
def esDerechoFundamentalArt4 (d : DerechoFundamentalArt4) : Bool :=
  match d with
  | _ => true

def cumpleLibroReclamosArt4 (mantieneLibroDisponible : Bool) : Bool :=
  mantieneLibroDisponible

def cumpleObligacionesConsumidorArt5
    (consumoRacional cuidaAmbiente evitaRiesgosSalud seInformaUso : Bool) : Bool :=
  consumoRacional && cuidaAmbiente && evitaRiesgosSalud && seInformaUso

-- Art. 6, Art. 6-1, Art. 7, Art. 8
def publicidadProhibidaArt6 (enganosa abusiva : Bool) : Bool :=
  enganosa || abusiva

def llamadaComercialPermiteOposicionArt6_1 (permiteDejarConstanciaOposicion : Bool) : Bool :=
  permiteDejarConstanciaOposicion

def esInfraccionPublicitariaArt7 (c : CausalPublicidadEnganosaArt7) : Bool :=
  match c with
  | .ninguna => false
  | _ => true

def anuncianteCumpleSustentoArt8 (justificaCausa mantieneDatosTecnicosCientificos : Bool) : Bool :=
  justificaCausa && mantieneDatosTecnicosCientificos

-- Art. 9, Art. 10, Art. 11, Art. 12, Art. 13
def exhibicionPrecioValidaArt9
    (exhibePrecioPesoMedida incluyeImpuestosYRecargos precioUnitarioSiAplica : Bool) : Bool :=
  exhibePrecioPesoMedida && incluyeImpuestosYRecargos && precioUnitarioSiAplica

def etiquetaIdiomaMonedaValidaArt10
    (enCastellano monedaCursoLegal unidadesGenerales susceptibleComprobacion : Bool) : Bool :=
  enCastellano && monedaCursoLegal && unidadesGenerales && susceptibleComprobacion

def garantiaDurableValidaArt11
    (esBienDurable otorgaGarantia indicaContenidoCondicionesPlazoLugar identificaOtorgante : Bool) : Bool :=
  if !esBienDurable then true
  else otorgaGarantia && indicaContenidoCondicionesPlazoLugar && identificaOtorgante

def avisoProductoDeficienteOUsadoValidoArt12
    (esDeficienteUsadoOReconstruido avisoVisibleClaroPreciso : Bool) : Bool :=
  !esDeficienteUsadoOReconstruido || avisoVisibleClaroPreciso

def etiquetaTransgenicaValidaArt13 (manipuladoGeneticamente advertenciaResaltadaEtiqueta : Bool) : Bool :=
  !manipuladoGeneticamente || advertenciaResaltadaEtiqueta

-- Art. 14, Art. 15, Art. 16
def rotuladoAlimenticioCompletoArt14 (r : RotuladoAlimenticioArt14) : Bool :=
  r.nombreProducto && r.marcaComercial && r.identificacionLote &&
  r.razonSocialEmpresa && r.contenidoNeto && r.registroSanitario &&
  r.valorNutricional && r.fechaExpiracion && r.listaIngredientes &&
  r.precioVentaPublico && r.paisOrigen && r.indicacionArtificialIrradiadoOGM

def rotuladoMedicamentoONaturalCompletoArt15
    (esProductoNatural : Bool) (r : RotuladoMedicamentoNaturalArt15) : Bool :=
  r.nombreGenericoOMarca && r.marcaComercial && r.identificacionLote &&
  r.razonSocialEmpresa && r.contenidoNeto && r.registroSanitario &&
  r.fechaExpiracion && r.listaComponentes && r.precioVentaPublico &&
  r.paisOrigen && r.contraindicaciones &&
  (!esProductoNatural || r.procedenciaYOrigenCulturalNatural)

def infoSeguridadDurableValidaArt16
    (informaSeguridadUso instruccionesManejo advertencias : Bool) : Bool :=
  informaSeguridadUso && instruccionesManejo && advertencias

-- Art. 18, Art. 19, Art. 20, Art. 21
def entregaOportunaSinVariacionArt18
    (entregaConformeAcordado diferenciaPrecioAjenaAcuerdo : Bool) : Bool :=
  entregaConformeAcordado && !diferenciaPrecioAjenaAcuerdo

def exhibicionValorFinalValidaArt19
    (regulacionConvencional valorFinalVisible monedaCursoLegal esFarmacia exhibeListaMedicamentosBasicos : Bool) : Bool :=
  (regulacionConvencional || (valorFinalVisible && monedaCursoLegal)) &&
  (!esFarmacia || exhibeListaMedicamentosBasicos)

def opcionVicioOcultoValidaArt20 (tieneVicioOculto : Bool) (opt : OpcionVicioOcultoArt20) : Bool :=
  if !tieneVicioOculto then false
  else match opt with
       | .rescisionContrato => true
       | .reposicionBien => true
       | .reduccionPrecio => true

def documentacionTransaccionValidaArt21
    (entregaFactura entregaInmediata comprobanteFirmadoConLugarFechaYSancion esServicio detallaMaterialesYManoObra : Bool) : Bool :=
  entregaFactura &&
  (entregaInmediata || (comprobanteFirmadoConLugarFechaYSancion && (!esServicio || detallaMaterialesYManoObra)))

-- Art. 22, Art. 23, Art. 24, Art. 25, Art. 26, Art. 27
def plazoReclamoGarantiaReparacionArt22 : Dias := ⟨90⟩
def plazoMaximoReposicionArt22 : Dias := ⟨30⟩

def garantiaReparacionEnPlazoArt22 (diasDesdeRecepcion garantiaMayor : Dias) : Bool :=
  let limite := max plazoReclamoGarantiaReparacionArt22.valor garantiaMayor.valor
  decide (diasDesdeRecepcion.valor ≤ limite)

def reposicionReparacionEnPlazoArt22 (diasParaReponer : Dias) : Bool :=
  decide (diasParaReponer.valor ≤ plazoMaximoReposicionArt22.valor)

def indemnizacionMenoscaboReparacionArt23
    (sufrioMenoscaboInapropiado : Bool) (valorDeclaradoNotaIngreso daniosAdicionales : CentavosUSD) : CentavosUSD :=
  if sufrioMenoscaboInapropiado then ⟨valorDeclaradoNotaIngreso.valor + daniosAdicionales.valor⟩ else ⟨0⟩

def usoRepuestosNuevosValidoArt24 (repuestosNuevosYAdecuados convenioExpresoContrario : Bool) : Bool :=
  repuestosNuevosYAdecuados || convenioExpresoContrario

def obligadoSustituirRepuestosArt24 (repuestosNuevosYAdecuados convenioExpresoContrario : Bool) : Bool :=
  !(usoRepuestosNuevosValidoArt24 repuestosNuevosYAdecuados convenioExpresoContrario)

def suministroRepuestosObligatorioArt25 (enProduccionODistribucion dentroVidaUtilINEN : Bool) : Bool :=
  enProduccionODistribucion || dentroVidaUtilINEN

def reposicionModuloUnitarioValidaArt26 (piezaIgual garantizaFuncionalidad : Bool) : Bool :=
  piezaIgual && garantizaFuncionalidad

def servicioProfesionalInformaHonorariosArt27 (informaMontoOParametrosInicio : Bool) : Bool :=
  informaMontoOParametrosInicio

-- Art. 28, Art. 29, Art. 30, Art. 31
def responsabilidadSolidariaCadenaArt28 (actor : ActorCadenaArt28) (influyoEnDanio danioEnServicioTransporte : Bool) : Bool :=
  match actor with
  | .transportista => danioEnServicioTransporte
  | _ => influyoEnDanio

def legitimadoDevolucionValorArt28 (actor : ActorCadenaArt28) : Bool :=
  match actor with
  | .vendedorFinal => true
  | _ => false

def responsabilidadTransportistaArt28 (danioOcasionadoAlBienConMotivoServicio : Bool) : Bool :=
  danioOcasionadoAlBienConMotivoServicio

def procedeRepeticionEstadoArt29 (estadoCondenado violacionPorFuncionarioPublico : Bool) : Bool :=
  estadoCondenado && violacionPorFuncionarioPublico

def procedeResolucionPorMoraArt30 (proveedorEnMora : Bool) : Bool :=
  proveedorEnMora

def plazoPrescripcionCivilArt31 : Meses := ⟨12⟩

def accionCivilPrescritaArt31 (mesesTranscurridos garantiaMayorMeses : Meses) : Bool :=
  let limite := max plazoPrescripcionCivilArt31.valor garantiaMayorMeses.valor
  decide (mesesTranscurridos.valor > limite)

-- Art. 33, Art. 34, Art. 35, Art. 36, Art. 37, Art. 38, Art. 39, Art. 40
def contratoServicioPublicoValidoArt33
    (instrumentoEscrito infoDisponibleOficina informaSeguroAccesorio : Bool)
    (montoSeguroVida minimoCodigoTrabajo : Nat)
    (tieneSeguroVida : Bool) : Bool :=
  instrumentoEscrito && infoDisponibleOficina && informaSeguroAccesorio &&
  (!tieneSeguroVida || decide (montoSeguroVida ≥ minimoCodigoTrabajo))

def tratoReciprocoServicioPublicoValidoArt34 (criterioReintegroIgualRecargoMora : Bool) : Bool :=
  criterioReintegroIgualRecargoMora

def oficinaReclamosPublicosValidaArt35 (tieneOficinaYRegistro subsanaEnPlazoReglamento : Bool) : Bool :=
  tieneOficinaYRegistro && subsanaEnPlazoReglamento

def infoSeguridadInstalacionesPublicasValidaArt36
    (requiereInstalacionEspecifica informaSeguridadInstalacionYArtefactos : Bool) : Bool :=
  !requiereInstalacionEspecifica || informaSeguridadInstalacionYArtefactos

def anticipacionEntregaFacturaPublicaArt37 : Dias := ⟨10⟩

def facturaPublicaEntregadaEnPlazoArt37 (diasAntesVencimiento : Dias) : Bool :=
  decide (diasAntesVencimiento.valor ≥ anticipacionEntregaFacturaPublicaArt37.valor)

def procedeVerificacionMedidorArt37 (dudaLectura instrumentoAutorizado : Bool) : Bool :=
  dudaLectura || !instrumentoAutorizado

def plazoReintegroInterrupcionArt38 : Dias := ⟨30⟩

def reintegroInterrupcionEnPlazoArt38 (diasDesdeReclamo : Dias) : Bool :=
  decide (diasDesdeReclamo.valor ≤ plazoReintegroInterrupcionArt38.valor)

def mesesPromedioPlanillaArt39 : Meses := ⟨6⟩
def plazoObjecionFacturaArt39 : Dias := ⟨10⟩
def plazoAcreditacionEmpresaArt39 : Dias := ⟨30⟩

def objecionFacturaEnPlazoArt39 (diasDesdeVencimientoOEntregaCopias : Dias) : Bool :=
  decide (diasDesdeVencimientoOEntregaCopias.valor ≤ plazoObjecionFacturaArt39.valor)

def acreditacionConsumoEnPlazoArt39 (diasDesdeReclamo : Dias) : Bool :=
  decide (diasDesdeReclamo.valor ≤ plazoAcreditacionEmpresaArt39.valor)

def pagoProvisionalPlanillaArt39 (mesesDisponibles : Meses) (sumaUltimosSeisMeses : CentavosUSD) : CentavosUSD :=
  if mesesDisponibles.valor < mesesPromedioPlanillaArt39.valor then ⟨0⟩
  else ⟨sumaUltimosSeisMeses.valor / mesesPromedioPlanillaArt39.valor⟩

def creditoExcesoPlanillaArt39 (pagoEfectuado consumoReal : CentavosUSD) : CentavosUSD :=
  ⟨pagoEfectuado.valor - consumoReal.valor⟩

def mesesPromedioExcepcionMedidorArt40 : Meses := ⟨6⟩

def planillaServicioPublicoValidaArt40
    (soloConsumoYRecargosLegales medicionDirecta sectorRuralSinMedidor perdidaODanioMedidor
     empresaReparoMedidorPeriodosPrevios trasladaPerdidasTecnicas : Bool)
    (periodosBasePromedio : Meses) : Bool :=
  soloConsumoYRecargosLegales && !trasladaPerdidasTecnicas &&
  (medicionDirecta || sectorRuralSinMedidor ||
   (perdidaODanioMedidor && !empresaReparoMedidorPeriodosPrevios &&
    decide (periodosBasePromedio.valor == mesesPromedioExcepcionMedidorArt40.valor)))

-- Art. 41, Art. 42, Art. 43, Art. 44, Art. 45, Art. 46
def fuenteMinimaContratoAdhesionArt41 : Nat := 10
def terminoRemisionTextoFidedignoArt41 : Dias := ⟨3⟩
def terminoEntregaContratoDistanciaArt41 : Dias := ⟨5⟩
def anticipacionRenovacionAutoArt41 : Dias := ⟨15⟩

def contratoAdhesionFormalmenteValidoArt41
    (tamanoFuentePuntos : Nat)
    (tieneLetraSignificativamenteMenor remisionNoPublicaNoFacilitada
     entregadoCopiaOConstanciaFiel esContratacionDistancia : Bool)
    (diasRemisionTexto diasEntregaDistancia : Dias) : Bool :=
  decide (tamanoFuentePuntos ≥ fuenteMinimaContratoAdhesionArt41) &&
  !tieneLetraSignificativamenteMenor &&
  !remisionNoPublicaNoFacilitada &&
  entregadoCopiaOConstanciaFiel &&
  decide (diasRemisionTexto.valor ≤ terminoRemisionTextoFidedignoArt41.valor) &&
  (!esContratacionDistancia || decide (diasEntregaDistancia.valor ≤ terminoEntregaContratoDistanciaArt41.valor))

def notificacionRenovacionEnPlazoArt41 (tieneRenovacionAuto : Bool) (diasAnticipacion : Dias) : Bool :=
  !tieneRenovacionAuto || decide (diasAnticipacion.valor ≥ anticipacionRenovacionAutoArt41.valor)

def terminacionMismoCanalValidaArt41 (obligaPresencialODistintoCanal : Bool) : Bool :=
  !obligaPresencialODistintoCanal

def contratoAdhesionIdiomaYPrevalenciaArt42
    (enCastellanoOIncorporadoLexico clausulaAgregadaAprobadaEscrito : Bool) : Bool :=
  enCastellanoOIncorporadoLexico && clausulaAgregadaAprobadaEscrito

def clausulaAdhesionNulaArt43 (c : TipoClausulaNulaArt43) (consentimientoExpresoArbitraje incumplimientoConsumidor : Bool) : Bool :=
  match c with
  | .arbitrajeOMediacionObligatorioSinConsentimiento => !consentimientoExpresoArbitraje
  | .resolucionOSuspensionUnilateralProveedor => !incumplimientoConsumidor
  | _ => true

def anticipacionTerminacionUnilateralArt44 : Dias := ⟨15⟩

def terminacionUnilateralAdhesionValidaArt44
    (notificacionEscrita : Bool) (diasAnticipacionFinPeriodo : Dias) (imponeMultaOSancion : Bool) : Bool :=
  notificacionEscrita &&
  decide (diasAnticipacionFinPeriodo.valor ≥ anticipacionTerminacionUnilateralArt44.valor) &&
  !imponeMultaOSancion

def saldoPendienteTerminacionArt44 (serviciosPrestados bienesNecesariosAdeudados : CentavosUSD) : CentavosUSD :=
  ⟨serviciosPrestados.valor + bienesNecesariosAdeudados.valor⟩

def terminoDevolucionCambioArt45 : Dias := ⟨15⟩

def derechoDevolucionEnTerminoArt45
    (diasDesdeRecepcion : Dias) (naturalezaPermite mismoEstado : Bool) : Bool :=
  decide (diasDesdeRecepcion.valor ≤ terminoDevolucionCambioArt45.valor) &&
  naturalezaPermite && mismoEstado

def reembolsoSinNotaCreditoValidoArt45 (entregaNotaCreditoOCompensatorio : Bool) : Bool :=
  !entregaNotaCreditoOCompensatorio

def promocionYOfertaValidaArt46
    (indicaDuracion indicaPrecioAnteriorYNuevoOBeneficio esConcursoSorteo
     informaPremiosPlazoLugar difundeResultados : Bool) : Bool :=
  indicaDuracion && indicaPrecioAnteriorYNuevoOBeneficio &&
  (!esConcursoSorteo || (informaPremiosPlazoLugar && difundeResultados))

-- Art. 47, Art. 48, Art. 49, Art. 50
def infoCreditoCompletaArt47
    (precioContado interesesYTasas numeroMontoPeriodicidadPagos sumaTotalAPagar : Bool) : Bool :=
  precioContado && interesesYTasas && numeroMontoPeriodicidadPagos && sumaTotalAPagar

def calculoInteresSobreSaldoArt47 (cobraInteresSobreInteres calculaSobreSaldoImpago : Bool) : Bool :=
  !cobraInteresSobreInteres && calculaSobreSaldoImpago

def cobranzaExtrajudicialValidaArt47
    (creditoVencidoEnMora enProcesoJudicial gestionPreventivaPrevioVencimiento
     constaEnContrato gestionesDocumentadas soloCuotaMasAntigua sumaADeudaOCostosFinancieros : Bool) : Bool :=
  creditoVencidoEnMora && !enProcesoJudicial && !gestionPreventivaPrevioVencimiento &&
  constaEnContrato && gestionesDocumentadas && soloCuotaMasAntigua && !sumaADeudaOCostosFinancieros

def cobranzaDentroTopeJPRFArt47
    (tarifaCobranzaAnual capitalRemanente : CentavosUSD) (topeJPRF : PuntosBase) : Bool :=
  decide (tarifaCobranzaAnual.valor ≤ aplicarPuntosBase capitalRemanente.valor topeJPRF)

def derechoPrepagoCreditoArt48 (prepagoTotalOCuotaMayorAUna : Bool) : Bool :=
  prepagoTotalOCuotaMayorAUna

def saldoInteresPrepagoArt48
    (saldoPendiente : CentavosUSD) (tasa : PuntosBase) (dias baseDias : Dias) : CentavosUSD :=
  ⟨aplicarPuntosBaseProrrateo saldoPendiente.valor tasa dias.valor baseDias.valor⟩

def maxLlamadasCobranzaDiaArt49 : Nat := 1
def horaInicioCobranzaArt49 : Horas := ⟨7⟩
def horaFinCobranzaArt49 : Horas := ⟨20⟩

def gestionCobranzaPermitidaArt49
    (llamadasEnDiaPorMismoMedio : Nat) (hora : Horas) (esFinDeSemanaOFeriado : Bool)
    (numeroIdentificable dirigeADeudorCodeudorOGarante : Bool) : Bool :=
  decide (llamadasEnDiaPorMismoMedio ≤ maxLlamadasCobranzaDiaArt49) &&
  decide (hora.valor ≥ horaInicioCobranzaArt49.valor) &&
  decide (hora.valor ≤ horaFinCobranzaArt49.valor) &&
  !esFinDeSemanaOFeriado && numeroIdentificable && dirigeADeudorCodeudorOGarante

def esHostigamientoCobranzaArt49
    (llamadasEnDia : Nat) (hora : Horas) (finSemanaOFeriado numeroIdentificable aTerceroNoObligado : Bool) : Bool :=
  !(gestionCobranzaPermitidaArt49 llamadasEnDia hora finSemanaOFeriado numeroIdentificable (!aTerceroNoObligado))

def precioTarjetaIgualContadoArt50
    (precioTarjetaIgualContado descuentoContadoAplicadoATarjeta avisoExpresoOportunoExclusion : Bool) : Bool :=
  precioTarjetaIgualContado && (descuentoContadoAplicadoATarjeta || avisoExpresoOportunoExclusion)

-- Art. 51, Art. 52, Art. 53, Art. 55, Art. 56
def practicaEspeculativaProhibidaArt51 (esEspeculacion alzaIndiscriminadaDesleal : Bool) : Bool :=
  esEspeculacion || alzaIndiscriminadaDesleal

def indiceMensualINECValidoArt52 (elaboradoMensualmentePorINEC criteriosTecnicos : Bool) : Bool :=
  elaboradoMensualmentePorINEC && criteriosTecnicos

def procedeControlEspeculacionArt53 (indiciosEspeculativos deOficioOPeticion : Bool) : Bool :=
  indiciosEspeculativos && deOficioOPeticion

def horaInicioOfertaComercialArt55 : Horas := ⟨8⟩
def horaFinOfertaComercialArt55 : Horas := ⟨20⟩

def practicaAbusivaProhibidaArt55 (p : PracticaAbusivaArt55) : Bool :=
  match p with
  | _ => true

def esDiaLaboralArt55 (d : DiaSemana) : Bool :=
  match d with
  | .sabado => false
  | .domingo => false
  | _ => true

def llamadaOfertaComercialValidaArt55
    (dia : DiaSemana) (hora : Horas) (prevencionFraudeOValidacion pedidoExpresoCliente
     ceseSolicitado numeroIdentificable autorizacionExpresaInicio : Bool) : Bool :=
  !ceseSolicitado && numeroIdentificable && autorizacionExpresaInicio &&
  (prevencionFraudeOValidacion || pedidoExpresoCliente ||
   (esDiaLaboralArt55 dia &&
    decide (hora.valor ≥ horaInicioOfertaComercialArt55.valor) &&
    decide (hora.valor ≤ horaFinOfertaComercialArt55.valor)))

def aplicaCapituloSupletorioArt56 (previstoEnNormaEspecial : Bool) : Bool :=
  !previstoEnNormaEspecial

-- Art. 57, Art. 58, Art. 59, Art. 60
def advertenciaProductoPeligrosoValidaArt57
    (esPeligroso incluyeAdvertenciasInstructivos esAlcoholTabacoONocivo advertenciaClaraYEnPublicidad : Bool) : Bool :=
  (!esPeligroso || incluyeAdvertenciasInstructivos) &&
  (!esAlcoholTabacoONocivo || advertenciaClaraYEnPublicidad)

def obligacionRetiroPeligroSobrevinienteArt58
    (defectoOPeligroImportancia informoConsumidores retiroMercado sustituyoACosto : Bool) : Bool :=
  !defectoOPeligroImportancia || (informoConsumidores && retiroMercado && sustituyoACosto)

def retiroPorToxicidadComprobadaArt59 (toxicidadComprobadaConsumoHumano : Bool) : Bool :=
  toxicidadComprobadaConsumoHumano

def permisoEstatalEximeResponsabilidadArt60 (_patenteAutorizacionOLicencia : Bool) : Bool :=
  false

-- Art. 61, Art. 62, Art. 63
def esAsociacionConsumidoresArt61 (independienteEconomicaComercialReligiosaPolitica objetoDefensaConsumidor : Bool) : Bool :=
  independienteEconomicaComercialReligiosaPolitica && objetoDefensaConsumidor

def minimoMiembrosAsociacionArt62 : Nat := 50

def asociacionConsumidoresValidaArt62
    (personeriaMBS : Bool) (numeroMiembros : Nat)
    (incluyeJuridicasComerciales actividadComercialReligiosaPolitica finLucro
     aceptaAnunciosComerciales explotacionSelectiva : Bool) : Bool :=
  personeriaMBS &&
  decide (numeroMiembros ≥ minimoMiembrosAsociacionArt62) &&
  !incluyeJuridicasComerciales && !actividadComercialReligiosaPolitica &&
  !finLucro && !aceptaAnunciosComerciales && !explotacionSelectiva

def esObjetivoAsociacionArt63 (o : ObjetivoAsociacionArt63) : Bool :=
  match o with
  | _ => true

-- Art. 64, Art. 65, Art. 66, Art. 67, Art. 68
def importacionProductoPeligrosoValidaArt64 (enListaPeligrososINEN tieneAutorizacionMinisterial : Bool) : Bool :=
  !enListaPeligrososINEN || tieneAutorizacionMinisterial

def importacionRegistroSanitarioValidaArt65
    (esImportado homologacionRegistroSanitario acuerdoReconocimientoMutuo : Bool) : Bool :=
  !esImportado || homologacionRegistroSanitario || acuerdoReconocimientoMutuo

def controlCalidadINENValidoArt66 (cumpleNormaINEN excedeEstandarInternacional : Bool) : Bool :=
  cumpleNormaINEN && !excedeEstandarInternacional

def delegacionControlMunicipalValidaArt67 (municipioConCapacidad : Bool) : Bool :=
  municipioConCapacidad

def controlLaboratorioCalificadoValidoArt68 (deptoControlPropio laboratorioCalificado : Bool) : Bool :=
  deptoControlPropio || laboratorioCalificado

-- Art. 70, Art. 71, Art. 72, Art. 73, Art. 74, Art. 75, Art. 76, Art. 77, Art. 78, Art. 79, Art. 80
def multaGeneralMinDolaresArt70 : DolaresUSD := ⟨100⟩
def multaGeneralMaxDolaresArt70 : DolaresUSD := ⟨1000⟩
def multaContableMinSBUArt70 : SBU := ⟨1⟩
def multaContableMaxSBUArt70 : SBU := ⟨10⟩

def sancionGeneralAplicableArt70 (sector : SectorReguladoArt70) (yaSancionadoPorMismosHechos : Bool) : Bool :=
  (match sector with
   | .comun => true
   | .monetarioFinancieroCOMF => false
   | .telecomunicacionesLOT => false) &&
  !yaSancionadoPorMismosHechos

def multaGeneralEnRangoArt70 (sujeto : TipoSujetoInfraccionArt70) (multaDolares : DolaresUSD) : Bool :=
  match sujeto with
  | .personaNoObligadaContabilidad =>
      decide (multaDolares.valor ≥ multaGeneralMinDolaresArt70.valor) &&
      decide (multaDolares.valor ≤ multaGeneralMaxDolaresArt70.valor)
  | .personaObligadaContabilidad => false

def multaContableEnRangoSBUArt70 (multaSBU : SBU) : Bool :=
  decide (multaSBU.cantidad ≥ multaContableMinSBUArt70.cantidad) &&
  decide (multaSBU.cantidad ≤ multaContableMaxSBUArt70.cantidad)

def plazoGarantiaReparacionArt71 : Dias := ⟨30⟩
def multaMinimaIncumplimientoGarantiaArt71 : DolaresUSD := ⟨120⟩

def garantiaArt71EnPlazo (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoGarantiaReparacionArt71.valor)

def multaIncumplimientoGarantiaArt71 (incumplioVencidoPlazo : Bool) (valorBienOServicio : DolaresUSD) : DolaresUSD :=
  if !incumplioVencidoPlazo then ⟨0⟩
  else ⟨max valorBienOServicio.valor multaMinimaIncumplimientoGarantiaArt71.valor⟩

def multaPublicidadMinArt72 : DolaresUSD := ⟨1000⟩
def multaPublicidadMaxArt72 : DolaresUSD := ⟨4000⟩
def porcentajeMinRectificacionArt72 : PuntosBase := ⟨3000⟩

def multaPublicidadEnRangoArt72 (m : DolaresUSD) : Bool :=
  decide (m.valor ≥ multaPublicidadMinArt72.valor) &&
  decide (m.valor ≤ multaPublicidadMaxArt72.valor)

def rectificacionPublicidadSuficienteArt72 (porcentajeDifusion : PuntosBase) : Bool :=
  decide (porcentajeDifusion.valor ≥ porcentajeMinRectificacionArt72.valor)

def procedeClausuraPorMenoscaboArt73 (incurreArt23 incumpleRestitucionEIndemnizacion : Bool) : Bool :=
  incurreArt23 && incumpleRestitucionEIndemnizacion

def multaArt58MinArt74 : DolaresUSD := ⟨1000⟩
def multaArt58MaxArt74 : DolaresUSD := ⟨5000⟩

def multaArt74EnRango (m : DolaresUSD) : Bool :=
  decide (m.valor ≥ multaArt58MinArt74.valor) &&
  decide (m.valor ≤ multaArt58MaxArt74.valor)

def multaServicioDefectuosoMinArt75 : DolaresUSD := ⟨50⟩
def multaServicioDefectuosoMaxArt75 : DolaresUSD := ⟨500⟩

def multaArt75EnRango (m : DolaresUSD) : Bool :=
  decide (m.valor ≥ multaServicioDefectuosoMinArt75.valor) &&
  decide (m.valor ≤ multaServicioDefectuosoMaxArt75.valor)

def tasaTaquillaPrimeraArt76 : PuntosBase := ⟨1000⟩
def tasaTaquillaReincidenciaArt76 : PuntosBase := ⟨2000⟩

def multaSobreventaTaquillaArt76 (recaudacionTaquilla : CentavosUSD) (esReincidencia : Bool) : CentavosUSD :=
  let tasa := if esReincidencia then tasaTaquillaReincidenciaArt76 else tasaTaquillaPrimeraArt76
  ⟨aplicarPuntosBase recaudacionTaquilla.valor tasa⟩

def multaSuspensionServicioMinArt77 : DolaresUSD := ⟨1000⟩
def multaSuspensionServicioMaxArt77 : DolaresUSD := ⟨5000⟩

def multaArt77EnRango (m : DolaresUSD) : Bool :=
  decide (m.valor ≥ multaSuspensionServicioMinArt77.valor) &&
  decide (m.valor ≤ multaSuspensionServicioMaxArt77.valor)

def cobroDuranteInterrupcionValidoArt78 (cobraDuranteInterrupcion descuentaOReembolsaNoDevengado : Bool) : Bool :=
  !cobraDuranteInterrupcion && descuentaOReembolsaNoDevengado

def multaObstruccionMinArt79 : DolaresUSD := ⟨500⟩
def multaObstruccionMaxArt79 : DolaresUSD := ⟨5000⟩

def multaArt79EnRango (m : DolaresUSD) : Bool :=
  decide (m.valor ≥ multaObstruccionMinArt79.valor) &&
  decide (m.valor ≤ multaObstruccionMaxArt79.valor)

def umbralReincidenciaArt80 : Nat := 2

def esReincidenteArt80 (sancionesMismaInfraccionMismoAnio : Nat) : Bool :=
  decide (sancionesMismaInfraccionMismoAnio ≥ umbralReincidenciaArt80)

def multaConReincidenciaArt80 (multaBase : DolaresUSD) (sancionesMismaInfraccionMismoAnio : Nat) : DolaresUSD :=
  if esReincidenteArt80 sancionesMismaInfraccionMismoAnio then ⟨2 * multaBase.valor⟩ else multaBase

-- Art. 81, Art. 85, Art. 86, Art. 87, Art. 88, Art. 91, Art. 93, Art. 95
def procedeTramiteDefensoriaArt81 (reclamoConsumidor resuelvePorMediacion esInfraccionPenal : Bool) : Bool :=
  reclamoConsumidor && (!resuelvePorMediacion || !esInfraccionPenal)

def plazoPeritajeNacionalArt85 : Dias := ⟨15⟩
def plazoPeritajeExteriorArt85 : Dias := ⟨30⟩

def peritajeEnPlazoArt85 (practicaEnExterior : Bool) (dias : Dias) : Bool :=
  let lim := if practicaEnExterior then plazoPeritajeExteriorArt85 else plazoPeritajeNacionalArt85
  decide (dias.valor ≤ lim.valor)

def terminoApelacionContravencionesArt86 : Dias := ⟨3⟩

def apelacionEnTerminoArt86 (diasDesdeNotificacionFallo : Dias) : Bool :=
  decide (diasDesdeNotificacionFallo.valor ≤ terminoApelacionContravencionesArt86.valor)

def condenaIncluyeDaniosYCostasArt87 (sentenciaCondenatoria : Bool) : Bool :=
  sentenciaCondenatoria

def denunciaAccionPopularAdmisibleArt88 (esInfraccionLODC : Bool) : Bool :=
  esInfraccionLODC

def facturacionTelefonicaValidaArt91 (aplicaRedondeo facturaPorMinutosYSegundosReales : Bool) : Bool :=
  !aplicaRedondeo && facturaPorMinutosYSegundosReales

def cobroMoraFacturaValidoArt93 (procedeCobroMora cobraInteresLegalPorTiempoEfectivo : Bool) : Bool :=
  !procedeCobroMora || cobraInteresLegalPorTiempoEfectivo

def aplicaSupletoriamenteCPCArt95 (previstoEnLODC : Bool) : Bool :=
  !previstoEnLODC

-- Disposición Final Segunda y Disposiciones Transitorias Segunda, Tercera, Quinta
def ofertaPublicaObligaArt148CCom
    (plazoValidezVencido modificadaPorOfertaPosterior : Bool) : Bool :=
  !plazoValidezVencido && !modificadaPorOfertaPosterior

def plazoAdecuacionEtiquetasDT2 : Meses := ⟨9⟩

def adecuacionEtiquetasEnPlazoDT2 (mesesDesdePromulgacion : Meses) : Bool :=
  decide (mesesDesdePromulgacion.valor ≤ plazoAdecuacionEtiquetasDT2.valor)

def plazoDifusionPublicaDT3 : Dias := ⟨90⟩

def difusionPublicaEnPlazoDT3 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoDifusionPublicaDT3.valor)

def plazoReglamentoGeneralDT5 : Dias := ⟨90⟩

def reglamentoGeneralEnPlazoDT5 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoReglamentoGeneralDT5.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 112/112
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Orden público, jerarquía orgánica y regla de interpretación más favorable al consumidor."
    , funcionesAsociadas := ["prevaleceSobreLeyOrdinariaArt1", "interpretarProConsumidorArt1"] }
  , { unidadId := "art-2"
    , categoria := .definicion
    , resumen := "Definiciones legales de consumidor, proveedor, anunciante, publicidad abusiva/engañosa y especulación."
    , funcionesAsociadas := ["esConsumidorArt2", "esProveedorArt2", "esPublicidadAbusivaArt2", "esPublicidadEnganosaArt2", "esEspeculacionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Compatibilidad no excluyente con la legislación ambiental y de desarrollo sustentable."
    , funcionesAsociadas := ["compatibilidadNormaAmbientalArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Catálogo de doce derechos fundamentales del consumidor, incluido el libro de reclamos."
    , funcionesAsociadas := ["esDerechoFundamentalArt4", "cumpleLibroReclamosArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Cuatro obligaciones del consumidor en consumo racional, ambiental, seguridad e información."
    , funcionesAsociadas := ["cumpleObligacionesConsumidorArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Prohibición absoluta de publicidad engañosa o abusiva."
    , funcionesAsociadas := ["publicidadProhibidaArt6"] }
  , { unidadId := "art-6-1"
    , categoria := .regla_determinista
    , resumen := "Deber de permitir constancia de oposición en llamadas telefónicas comerciales."
    , funcionesAsociadas := ["llamadaComercialPermiteOposicionArt6_1"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Tipificación de cinco modalidades de infracción publicitaria inductiva a error."
    , funcionesAsociadas := ["esInfraccionPublicitariaArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Carga de justificación del anunciante y custodia de respaldo técnico y científico."
    , funcionesAsociadas := ["anuncianteCumpleSustentoArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Exhibición obligatoria de precio final con impuestos/recargos y precio unitario."
    , funcionesAsociadas := ["exhibicionPrecioValidaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Información en castellano, moneda de curso legal y unidades de medida generales."
    , funcionesAsociadas := ["etiquetaIdiomaMonedaValidaArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Garantía obligatoria en bienes durables e individualización de otorgante y condiciones."
    , funcionesAsociadas := ["garantiaDurableValidaArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Aviso visible, claro y preciso de productos con deficiencia, usados o reconstruidos."
    , funcionesAsociadas := ["avisoProductoDeficienteOUsadoValidoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Advertencia resaltada en etiqueta de productos con manipulación genética."
    , funcionesAsociadas := ["etiquetaTransgenicaValidaArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Doce requisitos obligatorios de rotulado para alimentos de consumo humano."
    , funcionesAsociadas := ["rotuladoAlimenticioCompletoArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Requisitos obligatorios de información para medicamentos y productos naturales procesados."
    , funcionesAsociadas := ["rotuladoMedicamentoONaturalCompletoArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Deber de informar seguridad de uso, instrucciones de manejo y advertencias en durables."
    , funcionesAsociadas := ["infoSeguridadDurableValidaArt16"] }
  , { unidadId := "art-17"
    , categoria := .estandar_abierto
        { unidadId := "art-17"
        , conceptoIndeterminado := "Información veraz, suficiente, clara, completa y oportuna para elección adecuada y razonable"
        , motivoAbstencion := "La suficiencia y razonabilidad informativa dependen del bien o servicio y del contexto concreto de consumo."
        , autoridadInterprete := "Defensoría del Pueblo / Juez competente" }
    , resumen := "Estándar general abierto de suficiencia informativa."
    , funcionesAsociadas := [] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Entrega oportuna conforme a lo acordado sin diferimiento por variación unilateral de costos."
    , funcionesAsociadas := ["entregaOportunaSinVariacionArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_derrotable
    , resumen := "Exhibición visible del valor final en moneda legal y lista oficial en farmacias, salvo regulación convencional."
    , funcionesAsociadas := ["exhibicionValorFinalValidaArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Opción por rescisión, reposición o reducción de precio ante vicios ocultos."
    , funcionesAsociadas := ["opcionVicioOcultoValidaArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Entrega obligatoria de factura y comprobante adicional firmado ante entrega diferida."
    , funcionesAsociadas := ["documentacionTransaccionValidaArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Garantía legal de reparación de 90 días y reposición en máximo 30 días, salvo garantía mayor."
    , funcionesAsociadas := ["plazoReclamoGarantiaReparacionArt22", "plazoMaximoReposicionArt22", "garantiaReparacionEnPlazoArt22", "reposicionReparacionEnPlazoArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Restitución del valor declarado e indemnización por menoscabo del bien en servicio."
    , funcionesAsociadas := ["indemnizacionMenoscaboReparacionArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_derrotable
    , resumen := "Obligación implícita de emplear repuestos nuevos, derrotable por pacto expreso en contrario."
    , funcionesAsociadas := ["usoRepuestosNuevosValidoArt24", "obligadoSustituirRepuestosArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_mixta
    , resumen := "Suministro permanente de repuestos durante producción y vida útil INEN."
    , funcionesAsociadas := ["suministroRepuestosObligatorioArt25", "fronteraArt25VidaUtilINEN"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Unidad del bien vendido como un todo y reposición por parte o módulo equivalente."
    , funcionesAsociadas := ["reposicionModuloUnitarioValidaArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_mixta
    , resumen := "Información inicial de honorarios profesionales y estándar abierto de ética y equidad."
    , funcionesAsociadas := ["servicioProfesionalInformaHonorariosArt27", "fronteraArt27EquidadHonorarios"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad solidaria de la cadena, acción de devolución contra vendedor final y límite del transportista."
    , funcionesAsociadas := ["responsabilidadSolidariaCadenaArt28", "legitimadoDevolucionValorArt28", "responsabilidadTransportistaArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Derecho de repetición del Estado contra el funcionario público responsable."
    , funcionesAsociadas := ["procedeRepeticionEstadoArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Resolución contractual e indemnización por mora del proveedor."
    , funcionesAsociadas := ["procedeResolucionPorMoraArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Prescripción de acciones civiles en 12 meses o plazo mayor de garantía."
    , funcionesAsociadas := ["plazoPrescripcionCivilArt31", "accionCivilPrescritaArt31"] }
  , { unidadId := "art-32"
    , categoria := .estandar_abierto
        { unidadId := "art-32"
        , conceptoIndeterminado := "Servicios públicos domiciliarios eficientes, de calidad, oportunos, continuos, permanentes y a precios justos"
        , motivoAbstencion := "Estándar cualitativo abierto sujeto a regulación sectorial y tarifaria de cada servicio público."
        , autoridadInterprete := "Entes reguladores sectoriales / Juez competente" }
    , resumen := "Estándar abierto de calidad y precios justos en servicios públicos domiciliarios."
    , funcionesAsociadas := [] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Instrumento escrito, publicidad de condiciones, seguros de vida >= Código del Trabajo y responsabilidad directa."
    , funcionesAsociadas := ["contratoServicioPublicoValidoArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Reciprocidad de criterios entre reintegros/devoluciones y recargos por mora."
    , funcionesAsociadas := ["tratoReciprocoServicioPublicoValidoArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Oficina y registro de reclamaciones en empresas de servicios públicos domiciliarios."
    , funcionesAsociadas := ["oficinaReclamosPublicosValidaArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Información sobre seguridad de instalaciones y artefactos en servicios domiciliarios."
    , funcionesAsociadas := ["infoSeguridadInstalacionesPublicasValidaArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Verificación de medidores autorizados y entrega de facturas con mínimo 10 días de anticipación."
    , funcionesAsociadas := ["anticipacionEntregaFacturaPublicaArt37", "facturaPublicaEntregadaEnPlazoArt37", "procedeVerificacionMedidorArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Reintegro dentro de 30 días desde el reclamo por interrupción o alteración imputable."
    , funcionesAsociadas := ["plazoReintegroInterrupcionArt38", "reintegroInterrupcionEnPlazoArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Facturación excesiva: pago promedio 6 meses, objeción en 10 días, acreditación en 30 días y crédito de exceso."
    , funcionesAsociadas := ["mesesPromedioPlanillaArt39", "plazoObjecionFacturaArt39", "plazoAcreditacionEmpresaArt39", "objecionFacturaEnPlazoArt39", "acreditacionConsumoEnPlazoArt39", "pagoProvisionalPlanillaArt39", "creditoExcesoPlanillaArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de planillaje presuntivo y traslado de pérdidas técnicas, con excepciones regladas de 6 períodos."
    , funcionesAsociadas := ["mesesPromedioExcepcionMedidorArt40", "planillaServicioPublicoValidaArt40"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Contrato de adhesión: fuente >= 10 pt, copias, remisión en 3 días, distancia en 5 días y renovación 15 días."
    , funcionesAsociadas := ["fuenteMinimaContratoAdhesionArt41", "terminoRemisionTextoFidedignoArt41", "terminoEntregaContratoDistanciaArt41", "anticipacionRenovacionAutoArt41", "contratoAdhesionFormalmenteValidoArt41", "notificacionRenovacionEnPlazoArt41", "terminacionMismoCanalValidaArt41"] }
  , { unidadId := "art-42"
    , categoria := .regla_derrotable
    , resumen := "Contratos de adhesión en castellano y prevalencia de cláusulas agregadas aprobadas por escrito."
    , funcionesAsociadas := ["contratoAdhesionIdiomaYPrevalenciaArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Nulidad de pleno derecho de nueve clases de cláusulas abusivas en contratos de adhesión."
    , funcionesAsociadas := ["clausulaAdhesionNulaArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Terminación unilateral de adhesión de servicios con aviso de 15 días y sin multas."
    , funcionesAsociadas := ["anticipacionTerminacionUnilateralArt44", "terminacionUnilateralAdhesionValidaArt44", "saldoPendienteTerminacionArt44"] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Derecho de devolución o cambio dentro de 15 días sin entrega de notas de crédito compensatorias."
    , funcionesAsociadas := ["terminoDevolucionCambioArt45", "derechoDevolucionEnTerminoArt45", "reembolsoSinNotaCreditoValidoArt45"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Requisitos de transparencia para promociones, ofertas especiales, concursos y sorteos."
    , funcionesAsociadas := ["promocionYOfertaValidaArt46"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Ventas a crédito: información previa, prohibición de anatocismo y reglas de cobranza extrajudicial."
    , funcionesAsociadas := ["infoCreditoCompletaArt47", "calculoInteresSobreSaldoArt47", "cobranzaExtrajudicialValidaArt47", "cobranzaDentroTopeJPRFArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Derecho irrenunciable al pago anticipado total o prepago parcial con interés solo sobre saldo."
    , funcionesAsociadas := ["derechoPrepagoCreditoArt48", "saldoInteresPrepagoArt48"] }
  , { unidadId := "art-49"
    , categoria := .regla_determinista
    , resumen := "Límites de cobranza: máximo 1 contacto diario por medio, 7h00-20h00, sin fines de semana/feriados ni terceros."
    , funcionesAsociadas := ["maxLlamadasCobranzaDiaArt49", "horaInicioCobranzaArt49", "horaFinCobranzaArt49", "gestionCobranzaPermitidaArt49", "esHostigamientoCobranzaArt49"] }
  , { unidadId := "art-50"
    , categoria := .regla_derrotable
    , resumen := "Paridad de precio y promociones al contado y con tarjeta de crédito, salvo aviso expreso oportuno."
    , funcionesAsociadas := ["precioTarjetaIgualContadoArt50"] }
  , { unidadId := "art-51"
    , categoria := .regla_determinista
    , resumen := "Prohibición de especulación y prácticas desleales de alza indiscriminada de precios."
    , funcionesAsociadas := ["practicaEspeculativaProhibidaArt51"] }
  , { unidadId := "art-52"
    , categoria := .regla_determinista
    , resumen := "Elaboración mensual de índices oficiales de inflación, productor y consumidor por el INEC."
    , funcionesAsociadas := ["indiceMensualINECValidoArt52"] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "Controles de oficio o a petición ante indicios de procesos especulativos."
    , funcionesAsociadas := ["procedeControlEspeculacionArt53"] }
  , { unidadId := "art-54"
    , categoria := .no_operativa
    , resumen := "Artículo sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-55"
    , categoria := .regla_derrotable
    , resumen := "Trece prácticas abusivas prohibidas y regla de llamadas comerciales lunes-viernes 8h00-20h00."
    , funcionesAsociadas := ["horaInicioOfertaComercialArt55", "horaFinOfertaComercialArt55", "practicaAbusivaProhibidaArt55", "esDiaLaboralArt55", "llamadaOfertaComercialValidaArt55"] }
  , { unidadId := "art-56"
    , categoria := .regla_determinista
    , resumen := "Aplicación supletoria del capítulo frente a normas sectoriales especiales."
    , funcionesAsociadas := ["aplicaCapituloSupletorioArt56"] }
  , { unidadId := "art-57"
    , categoria := .regla_determinista
    , resumen := "Advertencias obligatorias para productos peligrosos, alcohol, tabaco y servicios riesgosos."
    , funcionesAsociadas := ["advertenciaProductoPeligrosoValidaArt57"] }
  , { unidadId := "art-58"
    , categoria := .regla_determinista
    , resumen := "Deber de informar, retirar del mercado y sustituir bienes con peligro o defecto sobreviniente."
    , funcionesAsociadas := ["obligacionRetiroPeligroSobrevinienteArt58"] }
  , { unidadId := "art-59"
    , categoria := .regla_determinista
    , resumen := "Retiro inmediato y prohibición de circulación por toxicidad o peligrosidad comprobada."
    , funcionesAsociadas := ["retiroPorToxicidadComprobadaArt59"] }
  , { unidadId := "art-59-innum-1"
    , categoria := .no_operativa
    , resumen := "Artículo innumerado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-59-innum-2"
    , categoria := .no_operativa
    , resumen := "Artículo innumerado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-59-innum-3"
    , categoria := .no_operativa
    , resumen := "Artículo innumerado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-59-innum-4"
    , categoria := .no_operativa
    , resumen := "Artículo innumerado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-59-innum-5"
    , categoria := .no_operativa
    , resumen := "Artículo innumerado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-59-innum-6"
    , categoria := .no_operativa
    , resumen := "Artículo innumerado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-59-innum-7"
    , categoria := .no_operativa
    , resumen := "Artículo innumerado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-59-innum-8"
    , categoria := .no_operativa
    , resumen := "Artículo innumerado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-60"
    , categoria := .regla_determinista
    , resumen := "Las patentes, licencias o permisos estatales jamás eximen de responsabilidad por daños."
    , funcionesAsociadas := ["permisoEstatalEximeResponsabilidadArt60"] }
  , { unidadId := "art-61"
    , categoria := .definicion
    , resumen := "Definición e independencia de las asociaciones de consumidores."
    , funcionesAsociadas := ["esAsociacionConsumidoresArt61"] }
  , { unidadId := "art-62"
    , categoria := .regla_determinista
    , resumen := "Requisitos de constitución de asociaciones de consumidores, mínimo 50 miembros y prohibición lucrativa."
    , funcionesAsociadas := ["minimoMiembrosAsociacionArt62", "asociacionConsumidoresValidaArt62"] }
  , { unidadId := "art-63"
    , categoria := .definicion
    , resumen := "Nueve objetivos legales de las asociaciones de consumidores."
    , funcionesAsociadas := ["esObjetivoAsociacionArt63"] }
  , { unidadId := "art-64"
    , categoria := .regla_determinista
    , resumen := "Listas INEN de control de calidad y productos peligrosos sujetos a autorización ministerial."
    , funcionesAsociadas := ["importacionProductoPeligrosoValidaArt64"] }
  , { unidadId := "art-65"
    , categoria := .regla_derrotable
    , resumen := "Registro sanitario y homologación de importados, derrotable por acuerdos de reconocimiento mutuo."
    , funcionesAsociadas := ["importacionRegistroSanitarioValidaArt65"] }
  , { unidadId := "art-66"
    , categoria := .regla_determinista
    , resumen := "Control de calidad INEN sin exceder estándares internacionales."
    , funcionesAsociadas := ["controlCalidadINENValidoArt66"] }
  , { unidadId := "art-67"
    , categoria := .regla_determinista
    , resumen := "Delegación del control de calidad INEN a municipios con capacidad técnica."
    , funcionesAsociadas := ["delegacionControlMunicipalValidaArt67"] }
  , { unidadId := "art-68"
    , categoria := .regla_determinista
    , resumen := "Departamentos internos de control de calidad o contratación de laboratorios calificados."
    , funcionesAsociadas := ["controlLaboratorioCalificadoValidoArt68"] }
  , { unidadId := "art-69"
    , categoria := .no_operativa
    , resumen := "Mandato programático al INEN de difusión permanente sobre normas de calidad."
    , funcionesAsociadas := [] }
  , { unidadId := "art-70"
    , categoria := .regla_derrotable
    , resumen := "Multa residual de USD 100-1000 o 1-10 SBU para obligados a llevar contabilidad; excluye COMF/LOT y doble sanción."
    , funcionesAsociadas := ["multaGeneralMinDolaresArt70", "multaGeneralMaxDolaresArt70", "multaContableMinSBUArt70", "multaContableMaxSBUArt70", "sancionGeneralAplicableArt70", "multaGeneralEnRangoArt70", "multaContableEnRangoSBUArt70"] }
  , { unidadId := "art-71"
    , categoria := .regla_determinista
    , resumen := "Garantía de reparación/reposición/devolución en 30 días y multa >= USD 120 equivalente al bien."
    , funcionesAsociadas := ["plazoGarantiaReparacionArt71", "multaMinimaIncumplimientoGarantiaArt71", "garantiaArt71EnPlazo", "multaIncumplimientoGarantiaArt71"] }
  , { unidadId := "art-72"
    , categoria := .regla_determinista
    , resumen := "Publicidad engañosa/abusiva: multa USD 1000-4000, suspensión y rectificación >= 30 %."
    , funcionesAsociadas := ["multaPublicidadMinArt72", "multaPublicidadMaxArt72", "porcentajeMinRectificacionArt72", "multaPublicidadEnRangoArt72", "rectificacionPublicidadSuficienteArt72"] }
  , { unidadId := "art-73"
    , categoria := .regla_determinista
    , resumen := "Clausura temporal o definitiva por incumplimiento de restitución/indemnización del Art. 23."
    , funcionesAsociadas := ["procedeClausuraPorMenoscaboArt73"] }
  , { unidadId := "art-74"
    , categoria := .regla_determinista
    , resumen := "Multa de USD 1000 a 5000 por incumplir retiro/sustitución de bien peligroso (Art. 58)."
    , funcionesAsociadas := ["multaArt58MinArt74", "multaArt58MaxArt74", "multaArt74EnRango"] }
  , { unidadId := "art-75"
    , categoria := .regla_determinista
    , resumen := "Restitución e indemnización más multa de USD 50 a 500 por servicios manifiestamente defectuosos."
    , funcionesAsociadas := ["multaServicioDefectuosoMinArt75", "multaServicioDefectuosoMaxArt75", "multaArt75EnRango"] }
  , { unidadId := "art-76"
    , categoria := .regla_determinista
    , resumen := "Sobreventa de taquilla: multa del 10 % (20 % en reincidencia) más restitución."
    , funcionesAsociadas := ["tasaTaquillaPrimeraArt76", "tasaTaquillaReincidenciaArt76", "multaSobreventaTaquillaArt76"] }
  , { unidadId := "art-77"
    , categoria := .regla_determinista
    , resumen := "Suspensión arbitraria de servicio pagado: multa USD 1000-5000 y responsabilidad civil."
    , funcionesAsociadas := ["multaSuspensionServicioMinArt77", "multaSuspensionServicioMaxArt77", "multaArt77EnRango"] }
  , { unidadId := "art-78"
    , categoria := .regla_determinista
    , resumen := "Prohibición de cobro durante interrupción de servicio y deber de descuento o reembolso."
    , funcionesAsociadas := ["cobroDuranteInterrupcionValidoArt78"] }
  , { unidadId := "art-79"
    , categoria := .regla_determinista
    , resumen := "Multa de USD 500 a 5000 por negativa de información, falsedad u obstrucción de inspección."
    , funcionesAsociadas := ["multaObstruccionMinArt79", "multaObstruccionMaxArt79", "multaArt79EnRango"] }
  , { unidadId := "art-80"
    , categoria := .regla_mixta
    , resumen := "Reincidencia (>= 2 sanciones en el año) duplica multa y permite clausura; graduación discrecional."
    , funcionesAsociadas := ["umbralReincidenciaArt80", "esReincidenteArt80", "multaConReincidenciaArt80", "fronteraArt80Graduacion"] }
  , { unidadId := "art-81"
    , categoria := .regla_determinista
    , resumen := "Competencia de la Defensoría del Pueblo, mediación no penal y libre acceso judicial."
    , funcionesAsociadas := ["procedeTramiteDefensoriaArt81"] }
  , { unidadId := "art-82"
    , categoria := .no_operativa
    , resumen := "Artículo sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-83"
    , categoria := .no_operativa
    , resumen := "Artículo sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-84"
    , categoria := .no_operativa
    , resumen := "Artículo sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-85"
    , categoria := .regla_determinista
    , resumen := "Suspensión de audiencia para peritaje o informe técnico: 15 días nacional y hasta 30 días exterior."
    , funcionesAsociadas := ["plazoPeritajeNacionalArt85", "plazoPeritajeExteriorArt85", "peritajeEnPlazoArt85"] }
  , { unidadId := "art-86"
    , categoria := .regla_determinista
    , resumen := "Término de 3 días para apelar sentencia del juez de contravenciones ante el juez penal."
    , funcionesAsociadas := ["terminoApelacionContravencionesArt86", "apelacionEnTerminoArt86"] }
  , { unidadId := "art-87"
    , categoria := .regla_determinista
    , resumen := "Condena implícita de daños, perjuicios, costas y honorarios en sentencia condenatoria."
    , funcionesAsociadas := ["condenaIncluyeDaniosYCostasArt87"] }
  , { unidadId := "art-88"
    , categoria := .regla_determinista
    , resumen := "Acción popular para denunciar infracciones de la Ley."
    , funcionesAsociadas := ["denunciaAccionPopularAdmisibleArt88"] }
  , { unidadId := "art-89"
    , categoria := .no_operativa
    , resumen := "Mandato programático al Ministerio de Educación para incluir educación del consumidor."
    , funcionesAsociadas := [] }
  , { unidadId := "art-90"
    , categoria := .no_operativa
    , resumen := "Mandato programático de difusión pública permanente a la Defensoría del Pueblo."
    , funcionesAsociadas := [] }
  , { unidadId := "art-91"
    , categoria := .regla_determinista
    , resumen := "Prohibición de redondeo tarifario en telefonía fija o móvil; cobro por minuto y segundo real."
    , funcionesAsociadas := ["facturacionTelefonicaValidaArt91"] }
  , { unidadId := "art-92"
    , categoria := .no_operativa
    , resumen := "Mandato programático a organismos seccionales para promover centros de acopio."
    , funcionesAsociadas := [] }
  , { unidadId := "art-93"
    , categoria := .regla_determinista
    , resumen := "Cobro de interés legal únicamente por tiempo efectivo de mora en facturas y planillas."
    , funcionesAsociadas := ["cobroMoraFacturaValidoArt93"] }
  , { unidadId := "art-94"
    , categoria := .no_operativa
    , resumen := "Artículo sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-95"
    , categoria := .regla_determinista
    , resumen := "Supletoriedad del procedimiento civil en lo no previsto por la Ley."
    , funcionesAsociadas := ["aplicaSupletoriamenteCPCArt95"] }
  , { unidadId := "disposicion-final-primera"
    , categoria := .no_operativa
    , resumen := "Derogatoria expresa de la Ley de Defensa del Consumidor de 1990 y su Reglamento de 1991."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-segunda"
    , categoria := .regla_derrotable
    , resumen := "Reforma del Art. 148 del Código de Comercio sobre fuerza vinculante de ofertas públicas."
    , funcionesAsociadas := ["ofertaPublicaObligaArt148CCom"] }
  , { unidadId := "disposicion-final-tercera"
    , categoria := .no_operativa
    , resumen := "Derogatoria de la Disposición Transitoria Décimo Cuarta de la Ley Trole."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .no_operativa
    , resumen := "Disposición transitoria sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 9 meses desde la promulgación para adecuar etiquetas y manuales (Arts. 14-16)."
    , funcionesAsociadas := ["plazoAdecuacionEtiquetasDT2", "adecuacionEtiquetasEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde la vigencia para campaña pública estatal de difusión."
    , funcionesAsociadas := ["plazoDifusionPublicaDT3", "difusionPublicaEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .no_operativa
    , resumen := "Adscripción orgánica futura del INEN al Consejo Nacional de Calidad."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde la vigencia para expedir el Reglamento General."
    , funcionesAsociadas := ["plazoReglamentoGeneralDT5", "reglamentoGeneralEnPlazoDT5"] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales no tautológicos
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_permiso_estatal_nunca_exime_art60 :
    ∀ (b : Bool), permisoEstatalEximeResponsabilidadArt60 b = false := by
  intro b
  rfl

theorem thm_multa_garantia_art71_piso_120 :
    ∀ (v : DolaresUSD),
      (multaIncumplimientoGarantiaArt71 true v).valor ≥ 120 ∧
      (multaIncumplimientoGarantiaArt71 true v).valor ≥ v.valor := by
  intro v
  unfold multaIncumplimientoGarantiaArt71 multaMinimaIncumplimientoGarantiaArt71
  dsimp
  omega

theorem thm_garantia_mayor_amplia_prescripcion_art31 :
    ∀ (m g : Meses),
      12 ≤ g.valor →
      m.valor ≤ g.valor →
      accionCivilPrescritaArt31 m g = false := by
  intro m g hg hmg
  unfold accionCivilPrescritaArt31 plazoPrescripcionCivilArt31
  simp only [decide_eq_false_iff_not, Nat.not_lt]
  omega

theorem thm_garantia_mayor_amplia_reparacion_art22 :
    ∀ (d g : Dias),
      d.valor ≤ 90 ∨ d.valor ≤ g.valor →
      garantiaReparacionEnPlazoArt22 d g = true := by
  intro d g h
  unfold garantiaReparacionEnPlazoArt22 plazoReclamoGarantiaReparacionArt22
  simp only [decide_eq_true_eq]
  omega

theorem thm_reincidencia_art80_duplica_multa :
    ∀ (m : DolaresUSD) (n : Nat),
      n ≥ 2 →
      (multaConReincidenciaArt80 m n).valor = 2 * m.valor := by
  intro m n hn
  unfold multaConReincidenciaArt80 esReincidenteArt80 umbralReincidenciaArt80
  have h : decide (n ≥ 2) = true := decide_eq_true hn
  rw [h]
  rfl

theorem thm_sobreventa_reincidente_duplica_tasa_art76 :
    ∀ (rec : CentavosUSD),
      (multaSobreventaTaquillaArt76 rec true).valor = (rec.valor * 2000) / 10000 ∧
      (multaSobreventaTaquillaArt76 rec false).valor ≤
        (multaSobreventaTaquillaArt76 rec true).valor := by
  intro rec
  unfold multaSobreventaTaquillaArt76 tasaTaquillaReincidenciaArt76 tasaTaquillaPrimeraArt76 aplicarPuntosBase
  dsimp
  constructor
  · rfl
  · exact Nat.div_le_div_right (Nat.mul_le_mul_left rec.valor (by decide))

theorem thm_sectores_comf_lot_excluidos_art70 :
    ∀ (s : SectorReguladoArt70) (dup : Bool),
      s ≠ .comun →
      sancionGeneralAplicableArt70 s dup = false := by
  intro s dup hs
  cases s
  · exact False.elim (hs rfl)
  · rfl
  · rfl

theorem thm_nota_credito_prohibida_devolucion_art45 :
    ∀ (dias : Dias) (nat est : Bool),
      reembolsoSinNotaCreditoValidoArt45 true = false ∧
      (dias.valor > 15 → derechoDevolucionEnTerminoArt45 dias nat est = false) := by
  intro dias nat est
  constructor
  · rfl
  · intro hd
    unfold derechoDevolucionEnTerminoArt45 terminoDevolucionCambioArt45
    have hfalse : decide (dias.valor ≤ 15) = false := by
      simp only [decide_eq_false_iff_not]
      omega
    rw [hfalse]
    rfl

theorem thm_cobranza_fuera_horario_es_hostigamiento_art49 :
    ∀ (llamadas : Nat) (h : Horas) (fs ni ter : Bool),
      (h.valor < 7 ∨ h.valor > 20) →
      esHostigamientoCobranzaArt49 llamadas h fs ni ter = true := by
  intro llamadas h fs ni ter hh
  unfold esHostigamientoCobranzaArt49 gestionCobranzaPermitidaArt49 horaInicioCobranzaArt49 horaFinCobranzaArt49
  rcases hh with hlt | hgt
  · have h1 : decide (h.valor ≥ 7) = false := by
      simp only [decide_eq_false_iff_not]
      omega
    simp [h1]
  · have h2 : decide (h.valor ≤ 20) = false := by
      simp only [decide_eq_false_iff_not]
      omega
    simp [h2]

theorem thm_anomalia_horario_cobranza_vs_comercial_art49_art55 :
    ∀ (llamadas : Nat) (d : DiaSemana) (ce ni au : Bool),
      llamadas ≤ 1 →
      esDiaLaboralArt55 d = true →
      gestionCobranzaPermitidaArt49 llamadas ⟨7⟩ false true true = true ∧
      llamadaOfertaComercialValidaArt55 d ⟨7⟩ false false ce ni au = false := by
  intro llamadas d ce ni au hll hd
  constructor
  · unfold gestionCobranzaPermitidaArt49 maxLlamadasCobranzaDiaArt49 horaInicioCobranzaArt49 horaFinCobranzaArt49
    have h1 : decide (llamadas ≤ 1) = true := decide_eq_true hll
    simp [h1]
  · unfold llamadaOfertaComercialValidaArt55 horaInicioOfertaComercialArt55
    cases ce <;> cases ni <;> cases au <;> simp

theorem thm_anomalia_multa_minima_art75_menor_general_art70 :
    ∀ (m : DolaresUSD),
      m.valor ≥ 50 →
      m.valor < 100 →
      multaArt75EnRango m = true ∧
      multaGeneralEnRangoArt70 .personaNoObligadaContabilidad m = false := by
  intro m hlo hhi
  unfold multaArt75EnRango multaServicioDefectuosoMinArt75 multaServicioDefectuosoMaxArt75
    multaGeneralEnRangoArt70 multaGeneralMinDolaresArt70 multaGeneralMaxDolaresArt70
  have h1 : decide (m.valor ≥ 50) = true := decide_eq_true hlo
  have h2 : decide (m.valor ≤ 500) = true := decide_eq_true (by omega)
  have h3 : decide (m.valor ≥ 100) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [h1, h2, h3]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    -- Art. 1 - Art. 16
    prevaleceSobreLeyOrdinariaArt1 .leyOrdinaria = true ∧
    prevaleceSobreLeyOrdinariaArt1 .constitucion = false ∧
    interpretarProConsumidorArt1 true = .masFavorableConsumidor ∧
    compatibilidadNormaAmbientalArt3 true = true ∧
    esConsumidorArt2 .consumidorFinal = true ∧
    esConsumidorArt2 .intermediarioSinConsumoFinal = false ∧
    esProveedorArt2 .productorFabricante = true ∧
    esPublicidadAbusivaArt2 false false false false false true = true ∧
    esPublicidadEnganosaArt2 false true = true ∧
    esEspeculacionArt2 false false true false = true ∧
    esDerechoFundamentalArt4 .libroDeReclamos = true ∧
    cumpleLibroReclamosArt4 true = true ∧
    cumpleObligacionesConsumidorArt5 true true true true = true ∧
    publicidadProhibidaArt6 true false = true ∧
    llamadaComercialPermiteOposicionArt6_1 true = true ∧
    esInfraccionPublicitariaArt7 .comunicacionTrasRechazoPrevio = true ∧
    esInfraccionPublicitariaArt7 .ninguna = false ∧
    anuncianteCumpleSustentoArt8 true true = true ∧
    exhibicionPrecioValidaArt9 true true true = true ∧
    etiquetaIdiomaMonedaValidaArt10 true true true true = true ∧
    garantiaDurableValidaArt11 true true true true = true ∧
    avisoProductoDeficienteOUsadoValidoArt12 true true = true ∧
    etiquetaTransgenicaValidaArt13 true true = true ∧
    rotuladoAlimenticioCompletoArt14 ⟨true, true, true, true, true, true, true, true, true, true, true, true⟩ = true ∧
    rotuladoMedicamentoONaturalCompletoArt15 true ⟨true, true, true, true, true, true, true, true, true, true, true, true⟩ = true ∧
    infoSeguridadDurableValidaArt16 true true true = true := by
  decide

example :
    -- Art. 18 - Art. 31 (incl. fronteras 89/90/91, 29/30/31, 11/12/13)
    entregaOportunaSinVariacionArt18 true false = true ∧
    exhibicionValorFinalValidaArt19 false true true true true = true ∧
    opcionVicioOcultoValidaArt20 true .rescisionContrato = true ∧
    documentacionTransaccionValidaArt21 true false true true true = true ∧
    garantiaReparacionEnPlazoArt22 ⟨89⟩ ⟨0⟩ = true ∧
    garantiaReparacionEnPlazoArt22 ⟨90⟩ ⟨0⟩ = true ∧
    garantiaReparacionEnPlazoArt22 ⟨91⟩ ⟨0⟩ = false ∧
    reposicionReparacionEnPlazoArt22 ⟨29⟩ = true ∧
    reposicionReparacionEnPlazoArt22 ⟨30⟩ = true ∧
    reposicionReparacionEnPlazoArt22 ⟨31⟩ = false ∧
    indemnizacionMenoscaboReparacionArt23 true ⟨5000⟩ ⟨1000⟩ = ⟨6000⟩ ∧
    usoRepuestosNuevosValidoArt24 false true = true ∧
    obligadoSustituirRepuestosArt24 false false = true ∧
    suministroRepuestosObligatorioArt25 false true = true ∧
    reposicionModuloUnitarioValidaArt26 true true = true ∧
    servicioProfesionalInformaHonorariosArt27 true = true ∧
    responsabilidadSolidariaCadenaArt28 .productorFabricante true false = true ∧
    legitimadoDevolucionValorArt28 .vendedorFinal = true ∧
    legitimadoDevolucionValorArt28 .productorFabricante = false ∧
    responsabilidadTransportistaArt28 true = true ∧
    procedeRepeticionEstadoArt29 true true = true ∧
    procedeResolucionPorMoraArt30 true = true ∧
    accionCivilPrescritaArt31 ⟨11⟩ ⟨0⟩ = false ∧
    accionCivilPrescritaArt31 ⟨12⟩ ⟨0⟩ = false ∧
    accionCivilPrescritaArt31 ⟨13⟩ ⟨0⟩ = true := by
  decide

example :
    -- Art. 33 - Art. 40 (fronteras 9/10/11, 29/30/31, 5/6/7)
    contratoServicioPublicoValidoArt33 true true true 5000 4000 true = true ∧
    tratoReciprocoServicioPublicoValidoArt34 true = true ∧
    oficinaReclamosPublicosValidaArt35 true true = true ∧
    infoSeguridadInstalacionesPublicasValidaArt36 true true = true ∧
    facturaPublicaEntregadaEnPlazoArt37 ⟨9⟩ = false ∧
    facturaPublicaEntregadaEnPlazoArt37 ⟨10⟩ = true ∧
    facturaPublicaEntregadaEnPlazoArt37 ⟨11⟩ = true ∧
    procedeVerificacionMedidorArt37 true true = true ∧
    reintegroInterrupcionEnPlazoArt38 ⟨29⟩ = true ∧
    reintegroInterrupcionEnPlazoArt38 ⟨30⟩ = true ∧
    reintegroInterrupcionEnPlazoArt38 ⟨31⟩ = false ∧
    objecionFacturaEnPlazoArt39 ⟨9⟩ = true ∧
    objecionFacturaEnPlazoArt39 ⟨10⟩ = true ∧
    objecionFacturaEnPlazoArt39 ⟨11⟩ = false ∧
    acreditacionConsumoEnPlazoArt39 ⟨29⟩ = true ∧
    acreditacionConsumoEnPlazoArt39 ⟨30⟩ = true ∧
    acreditacionConsumoEnPlazoArt39 ⟨31⟩ = false ∧
    pagoProvisionalPlanillaArt39 ⟨5⟩ ⟨600⟩ = ⟨0⟩ ∧
    pagoProvisionalPlanillaArt39 ⟨6⟩ ⟨600⟩ = ⟨100⟩ ∧
    pagoProvisionalPlanillaArt39 ⟨7⟩ ⟨600⟩ = ⟨100⟩ ∧
    creditoExcesoPlanillaArt39 ⟨1500⟩ ⟨1200⟩ = ⟨300⟩ ∧
    planillaServicioPublicoValidaArt40 true false false true false false ⟨5⟩ = false ∧
    planillaServicioPublicoValidaArt40 true false false true false false ⟨6⟩ = true ∧
    planillaServicioPublicoValidaArt40 true false false true false false ⟨7⟩ = false := by
  decide

example :
    -- Art. 41 - Art. 50 (fuente 9/10/11, remisión 2/3/4, distancia 4/5/6, renovación 14/15/16,
    -- terminación 14/15/16, devolución 14/15/16, cobranza 0/1/2 y horas 6/7/8..19/20/21)
    contratoAdhesionFormalmenteValidoArt41 9 false false true false ⟨3⟩ ⟨5⟩ = false ∧
    contratoAdhesionFormalmenteValidoArt41 10 false false true false ⟨3⟩ ⟨5⟩ = true ∧
    contratoAdhesionFormalmenteValidoArt41 11 false false true false ⟨3⟩ ⟨5⟩ = true ∧
    contratoAdhesionFormalmenteValidoArt41 10 false false true true ⟨2⟩ ⟨5⟩ = true ∧
    contratoAdhesionFormalmenteValidoArt41 10 false false true true ⟨3⟩ ⟨5⟩ = true ∧
    contratoAdhesionFormalmenteValidoArt41 10 false false true true ⟨4⟩ ⟨5⟩ = false ∧
    contratoAdhesionFormalmenteValidoArt41 10 false false true true ⟨3⟩ ⟨4⟩ = true ∧
    contratoAdhesionFormalmenteValidoArt41 10 false false true true ⟨3⟩ ⟨6⟩ = false ∧
    notificacionRenovacionEnPlazoArt41 true ⟨14⟩ = false ∧
    notificacionRenovacionEnPlazoArt41 true ⟨15⟩ = true ∧
    notificacionRenovacionEnPlazoArt41 true ⟨16⟩ = true ∧
    terminacionMismoCanalValidaArt41 false = true ∧
    contratoAdhesionIdiomaYPrevalenciaArt42 true true = true ∧
    clausulaAdhesionNulaArt43 .eximeOAtenuaResponsabilidad false false = true ∧
    terminacionUnilateralAdhesionValidaArt44 true ⟨14⟩ false = false ∧
    terminacionUnilateralAdhesionValidaArt44 true ⟨15⟩ false = true ∧
    terminacionUnilateralAdhesionValidaArt44 true ⟨16⟩ false = true ∧
    saldoPendienteTerminacionArt44 ⟨1000⟩ ⟨500⟩ = ⟨1500⟩ ∧
    derechoDevolucionEnTerminoArt45 ⟨14⟩ true true = true ∧
    derechoDevolucionEnTerminoArt45 ⟨15⟩ true true = true ∧
    derechoDevolucionEnTerminoArt45 ⟨16⟩ true true = false ∧
    reembolsoSinNotaCreditoValidoArt45 false = true ∧
    promocionYOfertaValidaArt46 true true true true true = true ∧
    infoCreditoCompletaArt47 true true true true = true ∧
    calculoInteresSobreSaldoArt47 false true = true ∧
    cobranzaExtrajudicialValidaArt47 true false false true true true false = true ∧
    cobranzaDentroTopeJPRFArt47 ⟨500⟩ ⟨10000⟩ ⟨500⟩ = true ∧
    derechoPrepagoCreditoArt48 true = true ∧
    saldoInteresPrepagoArt48 ⟨100000⟩ ⟨900⟩ ⟨360⟩ ⟨360⟩ = ⟨9000⟩ ∧
    gestionCobranzaPermitidaArt49 0 ⟨7⟩ false true true = true ∧
    gestionCobranzaPermitidaArt49 1 ⟨7⟩ false true true = true ∧
    gestionCobranzaPermitidaArt49 2 ⟨7⟩ false true true = false ∧
    gestionCobranzaPermitidaArt49 1 ⟨6⟩ false true true = false ∧
    gestionCobranzaPermitidaArt49 1 ⟨8⟩ false true true = true ∧
    gestionCobranzaPermitidaArt49 1 ⟨19⟩ false true true = true ∧
    gestionCobranzaPermitidaArt49 1 ⟨20⟩ false true true = true ∧
    gestionCobranzaPermitidaArt49 1 ⟨21⟩ false true true = false ∧
    esHostigamientoCobranzaArt49 1 ⟨21⟩ false true false = true ∧
    precioTarjetaIgualContadoArt50 true true false = true := by
  decide

example :
    -- Art. 51 - Art. 68 (horarios 7/8/9..19/20/21, mínimo asociación 49/50/51)
    practicaEspeculativaProhibidaArt51 true false = true ∧
    indiceMensualINECValidoArt52 true true = true ∧
    procedeControlEspeculacionArt53 true true = true ∧
    practicaAbusivaProhibidaArt55 .ventaAtadaSinRequisitoLegal = true ∧
    llamadaOfertaComercialValidaArt55 .lunes ⟨7⟩ false false false true true = false ∧
    llamadaOfertaComercialValidaArt55 .lunes ⟨8⟩ false false false true true = true ∧
    llamadaOfertaComercialValidaArt55 .lunes ⟨9⟩ false false false true true = true ∧
    llamadaOfertaComercialValidaArt55 .lunes ⟨19⟩ false false false true true = true ∧
    llamadaOfertaComercialValidaArt55 .lunes ⟨20⟩ false false false true true = true ∧
    llamadaOfertaComercialValidaArt55 .lunes ⟨21⟩ false false false true true = false ∧
    aplicaCapituloSupletorioArt56 false = true ∧
    advertenciaProductoPeligrosoValidaArt57 true true true true = true ∧
    obligacionRetiroPeligroSobrevinienteArt58 true true true true = true ∧
    retiroPorToxicidadComprobadaArt59 true = true ∧
    permisoEstatalEximeResponsabilidadArt60 true = false ∧
    esAsociacionConsumidoresArt61 true true = true ∧
    asociacionConsumidoresValidaArt62 true 49 false false false false false = false ∧
    asociacionConsumidoresValidaArt62 true 50 false false false false false = true ∧
    asociacionConsumidoresValidaArt62 true 51 false false false false false = true ∧
    esObjetivoAsociacionArt63 .denunciarInfracciones = true ∧
    importacionProductoPeligrosoValidaArt64 true true = true ∧
    importacionRegistroSanitarioValidaArt65 true false true = true ∧
    controlCalidadINENValidoArt66 true false = true ∧
    delegacionControlMunicipalValidaArt67 true = true ∧
    controlLaboratorioCalificadoValidoArt68 false true = true := by
  decide

example :
    -- Art. 70 - Art. 80 (todas las escalas de multas, porcentajes y reincidencia)
    sancionGeneralAplicableArt70 .comun false = true ∧
    multaGeneralEnRangoArt70 .personaNoObligadaContabilidad ⟨99⟩ = false ∧
    multaGeneralEnRangoArt70 .personaNoObligadaContabilidad ⟨100⟩ = true ∧
    multaGeneralEnRangoArt70 .personaNoObligadaContabilidad ⟨101⟩ = true ∧
    multaGeneralEnRangoArt70 .personaNoObligadaContabilidad ⟨999⟩ = true ∧
    multaGeneralEnRangoArt70 .personaNoObligadaContabilidad ⟨1000⟩ = true ∧
    multaGeneralEnRangoArt70 .personaNoObligadaContabilidad ⟨1001⟩ = false ∧
    multaContableEnRangoSBUArt70 ⟨0⟩ = false ∧
    multaContableEnRangoSBUArt70 ⟨1⟩ = true ∧
    multaContableEnRangoSBUArt70 ⟨2⟩ = true ∧
    multaContableEnRangoSBUArt70 ⟨9⟩ = true ∧
    multaContableEnRangoSBUArt70 ⟨10⟩ = true ∧
    multaContableEnRangoSBUArt70 ⟨11⟩ = false ∧
    garantiaArt71EnPlazo ⟨29⟩ = true ∧
    garantiaArt71EnPlazo ⟨30⟩ = true ∧
    garantiaArt71EnPlazo ⟨31⟩ = false ∧
    multaIncumplimientoGarantiaArt71 true ⟨119⟩ = ⟨120⟩ ∧
    multaIncumplimientoGarantiaArt71 true ⟨120⟩ = ⟨120⟩ ∧
    multaIncumplimientoGarantiaArt71 true ⟨121⟩ = ⟨121⟩ ∧
    multaPublicidadEnRangoArt72 ⟨999⟩ = false ∧
    multaPublicidadEnRangoArt72 ⟨1000⟩ = true ∧
    multaPublicidadEnRangoArt72 ⟨1001⟩ = true ∧
    multaPublicidadEnRangoArt72 ⟨3999⟩ = true ∧
    multaPublicidadEnRangoArt72 ⟨4000⟩ = true ∧
    multaPublicidadEnRangoArt72 ⟨4001⟩ = false ∧
    rectificacionPublicidadSuficienteArt72 ⟨2999⟩ = false ∧
    rectificacionPublicidadSuficienteArt72 ⟨3000⟩ = true ∧
    rectificacionPublicidadSuficienteArt72 ⟨3001⟩ = true ∧
    procedeClausuraPorMenoscaboArt73 true true = true ∧
    multaArt74EnRango ⟨999⟩ = false ∧
    multaArt74EnRango ⟨1000⟩ = true ∧
    multaArt74EnRango ⟨5000⟩ = true ∧
    multaArt74EnRango ⟨5001⟩ = false ∧
    multaArt75EnRango ⟨49⟩ = false ∧
    multaArt75EnRango ⟨50⟩ = true ∧
    multaArt75EnRango ⟨500⟩ = true ∧
    multaArt75EnRango ⟨501⟩ = false ∧
    multaSobreventaTaquillaArt76 ⟨10000⟩ false = ⟨1000⟩ ∧
    multaSobreventaTaquillaArt76 ⟨10000⟩ true = ⟨2000⟩ ∧
    multaArt77EnRango ⟨999⟩ = false ∧
    multaArt77EnRango ⟨1000⟩ = true ∧
    multaArt77EnRango ⟨5000⟩ = true ∧
    multaArt77EnRango ⟨5001⟩ = false ∧
    cobroDuranteInterrupcionValidoArt78 false true = true ∧
    multaArt79EnRango ⟨499⟩ = false ∧
    multaArt79EnRango ⟨500⟩ = true ∧
    multaArt79EnRango ⟨5000⟩ = true ∧
    multaArt79EnRango ⟨5001⟩ = false ∧
    esReincidenteArt80 1 = false ∧
    esReincidenteArt80 2 = true ∧
    esReincidenteArt80 3 = true ∧
    multaConReincidenciaArt80 ⟨200⟩ 2 = ⟨400⟩ := by
  decide

example :
    -- Art. 81 - Art. 95, DF2, DT2, DT3, DT5
    procedeTramiteDefensoriaArt81 true true false = true ∧
    peritajeEnPlazoArt85 false ⟨14⟩ = true ∧
    peritajeEnPlazoArt85 false ⟨15⟩ = true ∧
    peritajeEnPlazoArt85 false ⟨16⟩ = false ∧
    peritajeEnPlazoArt85 true ⟨29⟩ = true ∧
    peritajeEnPlazoArt85 true ⟨30⟩ = true ∧
    peritajeEnPlazoArt85 true ⟨31⟩ = false ∧
    apelacionEnTerminoArt86 ⟨2⟩ = true ∧
    apelacionEnTerminoArt86 ⟨3⟩ = true ∧
    apelacionEnTerminoArt86 ⟨4⟩ = false ∧
    condenaIncluyeDaniosYCostasArt87 true = true ∧
    denunciaAccionPopularAdmisibleArt88 true = true ∧
    facturacionTelefonicaValidaArt91 false true = true ∧
    cobroMoraFacturaValidoArt93 true true = true ∧
    aplicaSupletoriamenteCPCArt95 false = true ∧
    ofertaPublicaObligaArt148CCom false false = true ∧
    adecuacionEtiquetasEnPlazoDT2 ⟨8⟩ = true ∧
    adecuacionEtiquetasEnPlazoDT2 ⟨9⟩ = true ∧
    adecuacionEtiquetasEnPlazoDT2 ⟨10⟩ = false ∧
    difusionPublicaEnPlazoDT3 ⟨89⟩ = true ∧
    difusionPublicaEnPlazoDT3 ⟨90⟩ = true ∧
    difusionPublicaEnPlazoDT3 ⟨91⟩ = false ∧
    reglamentoGeneralEnPlazoDT5 ⟨89⟩ = true ∧
    reglamentoGeneralEnPlazoDT5 ⟨90⟩ = true ∧
    reglamentoGeneralEnPlazoDT5 ⟨91⟩ = false ∧
    fronteraArt25VidaUtilINEN.unidadId = "art-25" ∧
    fronteraArt27EquidadHonorarios.unidadId = "art-27" ∧
    fronteraArt80Graduacion.unidadId = "art-80" := by
  decide

end LeyesEc.Fase7B.NivelB.LO_DefensaDelConsumidor
