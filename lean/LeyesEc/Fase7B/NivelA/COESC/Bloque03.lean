import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COESC.Bloque03

Formalización granular integral de las 104 unidades del Bloque03 del
**Código Orgánico de la Economía Social de los Conocimientos, Creatividad e Innovación (COESC)**
(`codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion`):
- Libro III, Título II, Cap. III, Sec. VIII: Licencias obligatorias sobre obras literarias,
  artísticas, musicales y audiovisuales (plazos de 3, 5, 7 y 1 años; compensación equitativa)
  (Arts. 217–220)
- Libro III, Título II, Cap. IV: Derechos conexos de artistas intérpretes o ejecutantes
  (70 años), productores de fonogramas (70 años, agotamiento sin alquiler), organismos de
  radiodifusión (50 años) y meras fotografías (5 años) (Arts. 221–237)
- Libro III, Título II, Cap. V: Sociedades de Gestión Colectiva (constitución con >= 50 socios,
  órganos de gobierno por 4 años con 1 reelección, prohibición hasta 4.º grado de consanguinidad
  y 2.º de afinidad, auditoría en 5 días, regla 30 % / 35 % gastos, >= 50 % distribución,
  5–10 % asistencial, <= 10 % fomento, entidad recaudadora única, recargo del 50 % y
  prescripción de 2 años, intervención y suspensión hasta 6 meses) (Arts. 238–262)
- Libro III, Título III, Cap. I: Reivindicación de prioridad (12/6 meses y documentación en
  16/9 meses) (Arts. 263–265)
- Libro III, Título III, Cap. II: Patentes de invención (exclusiones de materia, período de
  gracia de 1 año, participación mínima de inventores en IES 40 % y en contratos 25 %,
  publicación a 18 meses, excepción Bolar, agotamiento internacional, nulidades en 5/2 años,
  pruebas en 2+2 meses, gracia anualidades 6 meses, licencias obligatorias 3/4 años, 60 días,
  3 años explotación, 6 meses/1 año cotitulares, 4 meses negociación y 30 días remuneración)
  (Arts. 266–320)
- Libro III, Título III, Cap. III (inicio): Modelos de utilidad (objeto, exclusiones y
  conversión) (Arts. 321–323).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COESC.Bloque03

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion"
def codigoPadre : String := "COESC"
def bloqueId : String := "Bloque03"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-217", "art-218", "art-219", "art-220", "art-221", "art-222", "art-223", "art-224"
  , "art-225", "art-226", "art-227", "art-228", "art-229", "art-230", "art-231", "art-232"
  , "art-233", "art-234", "art-235", "art-236", "art-237", "art-238", "art-239", "art-240"
  , "art-241", "art-242", "art-243", "art-244", "art-245", "art-246", "art-247", "art-248"
  , "art-249", "art-250", "art-252", "art-253", "art-254", "art-255", "art-256", "art-257"
  , "art-258", "art-259", "art-260", "art-261", "art-262", "art-263", "art-264", "art-265"
  , "art-266", "art-267", "art-268", "art-269", "art-270", "art-271", "art-272", "art-273"
  , "art-274", "art-275", "art-276", "art-277", "art-278", "art-279", "art-280", "art-281"
  , "art-282", "art-283", "art-284", "art-285", "art-286", "art-287", "art-288", "art-289"
  , "art-290", "art-292", "art-293", "art-294", "art-295", "art-297", "art-298", "art-299"
  , "art-300", "art-301", "art-302", "art-303", "art-304", "art-305", "art-306", "art-307"
  , "art-308", "art-309", "art-310", "art-311", "art-312", "art-313", "art-314", "art-315"
  , "art-316", "art-317", "art-318", "art-319", "art-320", "art-321", "art-322", "art-323"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Art. 217 COESC: categorías de obra literaria o artística para el plazo de falta de disponibilidad. -/
inductive CategoriaObraNoDisponibleArt217 where
  | cientificaOTecnologica
  | contenidoGeneral
  | novelaPoeticaOLibroArte
  deriving DecidableEq, Repr, BEq

/-- Art. 217 COESC: causales taxativas de licencia obligatoria en derecho de autor y conexos. -/
inductive CausalLicenciaObligatoriaAutorArt217 where
  | practicaAnticompetitivaOAbusoDominante
  | obraMusicalSinNuevaAutorizacionDisponible
  | obraNoTraducidaYNoDisponible
  | obraLiterariaOArtisticaNoDisponible (cat : CategoriaObraNoDisponibleArt217)
  | obraAudiovisualNoDisponible
  deriving DecidableEq, Repr, BEq

/-- Art. 223 COESC: facultades morales del artista intérprete o ejecutante. -/
inductive DerechoMoralArtistaArt223 where
  | identificacionComoArtista
  | oposicionADistorsionOMutilacion
  deriving DecidableEq, Repr, BEq

/-- Art. 228 COESC: cinco derechos exclusivos de los productores de fonogramas. -/
inductive DerechoProductorFonogramaArt228 where
  | reproduccionDirectaOIndirecta
  | comunicacionPublica
  | importacionReproduccionesIlicitas
  | distribucionAlPublico
  | puestaADisposicionPublico
  deriving DecidableEq, Repr, BEq

/-- Art. 232 COESC: tres derechos exclusivos de los organismos de radiodifusión. -/
inductive DerechoOrganismoRadiodifusionArt232 where
  | retransmisionEmisiones
  | fijacionYReproduccion
  | comunicacionPublicaConPagoAdmision
  deriving DecidableEq, Repr, BEq

/-- Art. 259 COESC: cuatro sanciones administrativas a sociedades de gestión colectiva. -/
inductive SancionSGCArt259 where
  | amonestacionEscrita
  | multa
  | suspensionAutorizacion (plazo : Meses)
  | revocatoriaAutorizacion
  deriving DecidableEq, Repr, BEq

/-- Art. 260 COESC: tres sanciones aplicables a administradores y miembros de órganos SGC. -/
inductive SancionDirectivoSGCArt260 where
  | amonestacionEscrita
  | multa
  | destitucionCargo
  deriving DecidableEq, Repr, BEq

/-- Art. 263 COESC: tipo de solicitud cuya prioridad se reivindica. -/
inductive TipoSolicitudPrioridadArt263 where
  | patenteInvencion
  | modeloUtilidad
  | disenoIndustrial
  | marca
  deriving DecidableEq, Repr, BEq

/-- Art. 268 COESC: diez supuestos que no se consideran invenciones. -/
inductive ExclusionInvencionArt268 where
  | descubrimientoTeoriaOMetodoMatematico
  | serVivoOMaterialBiologicoNaturalOGenoma
  | nuevaFormaSustanciaSalEsterDerivado
  | polimorfoMetabolitoFormaPuraIsomero
  | usoNuevoDeSustanciaOProcesoConocido
  | recursoGeneticoComoTal
  | obraLiterariaOArtistica
  | planReglaMetodoIntelectualJuegoComercial
  | softwareComoTal
  | formaPresentarInformacion
  deriving DecidableEq, Repr, BEq

/-- Art. 273 COESC: causales de no patentabilidad (exclusiones expresas). -/
inductive CausalNoPatentabilidadArt273 where
  | contrariaOrdenPublicoMoralSaludOAmbiente
  | metodoDiagnosticoTerapeuticoOQuirurgico
  | plantaAnimalOProcesoEsencialmenteBiologico
  | polimorfoMetabolitoNoInvestigadoEnEcuador
  | recursoGeneticoNoInvestigadoEnEcuador
  | clonacionHumana
  | cuerpoHumanoOIdentidadGenetica
  | utilizacionEmbrionesHumanosComercial
  | modificacionGeneticaAnimalConSufrimientoSinBeneficio
  deriving DecidableEq, Repr, BEq

/-- Art. 277 COESC: régimen de titularidad de invenciones bajo contrato laboral o de obra. -/
inductive TitularidadInvencionContratoArt277 where
  | empleadorConRegaliaMinimaInventor
  | empleadoConLicenciaGratuitaEmpleador
  | empleadoExclusivo
  | invalidaPorFaltaParticipacionDirecta
  deriving DecidableEq, Repr, BEq

/-- Art. 280 COESC: siete elementos obligatorios de la descripción de patente. -/
inductive ElementoDescripcionPatenteArt280 where
  | sectorTecnologico
  | tecnologiaAnteriorConocida
  | problemaTecnicoYSolucion
  | resenaDibujos
  | mejorManeraEjecucion
  | indicacionAplicacionIndustrial
  | posesionFechaSolicitud
  deriving DecidableEq, Repr, BEq

/-- Art. 294 COESC: seis excepciones a los derechos exclusivos de patente. -/
inductive ExcepcionPatenteArt294 where
  | ambitoPrivadoNoComercial
  | finesExperimentacion
  | ensenanzaInvestigacionAcademica
  | convenioParisArt5Ter
  | materialBiologicoBaseInicialSinUsoRepetido
  | aprobacionRegulatoriaOVentaPostExpiracion
  deriving DecidableEq, Repr, BEq

/-- Art. 303 COESC: doce causales de nulidad absoluta de una patente. -/
inductive CausalNulidadAbsolutaPatenteArt303 where
  | noConstituyeInvencion
  | invencionNoPatentable
  | incumpleRequisitosPatentabilidad
  | divulgacionInsuficiente
  | reivindicacionesNoSustentadasEnDescripcion
  | ampliacionDivulgacionOProteccion
  | faltaContratoAccesoRecursosGeneticos
  | faltaLicenciaConocimientosTradicionales
  | contravencionArt282
  | contravencionArt286
  | causalNulidadAbsolutaActoAdministrativo
  | otraViolacionSustancialInducente
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes legales exactas y funciones ejecutables puras
-- ============================================================================

-- ---- Licencias obligatorias en Derecho de Autor (Arts. 217–220) ----

def plazoObraCientificaAniosArt217 : Anios := ⟨3⟩
def plazoObraGeneralAniosArt217 : Anios := ⟨5⟩
def plazoObraNovelaArteAniosArt217 : Anios := ⟨7⟩
def plazoAudiovisualAniosArt217 : Anios := ⟨1⟩

def plazoFaltaDisponibilidadObraAniosArt217 : CategoriaObraNoDisponibleArt217 → Anios
  | .cientificaOTecnologica => plazoObraCientificaAniosArt217
  | .contenidoGeneral => plazoObraGeneralAniosArt217
  | .novelaPoeticaOLibroArte => plazoObraNovelaArteAniosArt217

/-- Art. 217 COESC: determina procedencia de licencia obligatoria sobre obra protegida. -/
def procedeLicenciaObligatoriaAutorArt217 (causal : CausalLicenciaObligatoriaAutorArt217)
    (negativaExpresaTitular : Bool) (aniosDesdePublicacionODifusion : Anios)
    (disponibleEnMercadoNacional : Bool) : Bool :=
  match causal with
  | .practicaAnticompetitivaOAbusoDominante => true
  | .obraMusicalSinNuevaAutorizacionDisponible => !negativaExpresaTitular
  | .obraNoTraducidaYNoDisponible => !disponibleEnMercadoNacional
  | .obraLiterariaOArtisticaNoDisponible cat =>
      !disponibleEnMercadoNacional &&
      aniosDesdePublicacionODifusion.valor ≥ (plazoFaltaDisponibilidadObraAniosArt217 cat).valor
  | .obraAudiovisualNoDisponible =>
      !disponibleEnMercadoNacional &&
      aniosDesdePublicacionODifusion.valor ≥ plazoAudiovisualAniosArt217.valor

/-- Art. 218 COESC: validez de licencia obligatoria, transferencia y vigencia ante circunstancias. -/
def licenciaObligatoriaAutorValidaArt218 (territorioNacional noExclusiva respetaMorales
    soloModalidadesLicenciadas seTransfiere transferidaConEmpresaOActivo
    transferenciaEscritaEInscrita circunstanciasDesaparecieron : Bool) : Bool :=
  territorioNacional && noExclusiva && respetaMorales && soloModalidadesLicenciadas &&
  (!seTransfiere || (transferidaConEmpresaOActivo && transferenciaEscritaEInscrita)) &&
  !circunstanciasDesaparecieron

/-- Art. 219 COESC: cumplimiento del pago o consignación por uso efectivo de licencia obligatoria. -/
def pagoLicenciaObligatoriaCumplidoArt219 (pagoFijadoPorAutoridad pagoEfectuadoAlTitular
    titularSeNiegaOImposible consignadoARepresentanteOSGC : Bool) : Bool :=
  pagoFijadoPorAutoridad &&
  (pagoEfectuadoAlTitular || (titularSeNiegaOImposible && consignadoARepresentanteOSGC))

/-- Art. 220 COESC: exención de otras medidas administrativas/judiciales salvo compensación equitativa. -/
def exentoOtrasMedidasPorLicenciaArt220 (solicitoLicenciaObligatoria pagaCompensacionEquitativa
    cumpleRequisitosReglamento : Bool) : Bool :=
  solicitoLicenciaObligatoria && pagaCompensacionEquitativa && cumpleRequisitosReglamento

-- ---- Derechos conexos (Arts. 221–237) ----

/-- Art. 221 COESC: la protección conexa no puede menoscabar la protección del derecho de autor. -/
def proteccionConexoValidaArt221 (menoscabaDerechoAutor favoreceAlAutor : Bool) : Bool :=
  !menoscabaDerechoAutor && favoreceAlAutor

/-- Art. 223 COESC: vigencia y procedencia de derechos morales del artista intérprete o ejecutante. -/
def ejercicioDerechoMoralArtistaValidoArt223 (facultad : DerechoMoralArtistaArt223)
    (omisionPorModoUso causaDanoHonraOReputacion artistaFallecido
    ejerceCausahabiente dentroPlazoPatrimonial : Bool) : Bool :=
  let ejerciendo := !artistaFallecido || (ejerceCausahabiente && dentroPlazoPatrimonial)
  match facultad with
  | .identificacionComoArtista => ejerciendo && !omisionPorModoUso
  | .oposicionADistorsionOMutilacion => ejerciendo && causaDanoHonraOReputacion

/-- Art. 224 COESC: autorización requerida del artista para actos no fijados o fijados (salvo presunción audiovisual). -/
def autorizacionArtistaRequeridaArt224 (interpretacionFijada esComunicacionDeEjecucionRadiodifundida
    consintioFijacionAudiovisual pruebaEnContrario : Bool) : Bool :=
  if !interpretacionFijada then
    !esComunicacionDeEjecucionRadiodifundida
  else
    !consintioFijacionAudiovisual || pruebaEnContrario

/-- Art. 225 COESC: procedencia de remuneración equitativa de gestión colectiva obligatoria. -/
def remuneracionEquitativaArtistaProcedeArt225 (gestionColectivaActiva
    esFonogramaComercialPublicado esFijacionAudiovisual : Bool) : Bool :=
  gestionColectivaActiva && (esFonogramaComercialPublicado || esFijacionAudiovisual)

/-- Art. 226 COESC: representación válida de artistas que participan colectivamente. -/
def representanteEjecucionColectivaValidoArt226 (designadoPorGrupo esDirectorGrupo
    hayDirectorGrupo designadoPorAutoridad : Bool) : Bool :=
  designadoPorGrupo || esDirectorGrupo || (!hayDirectorGrupo && designadoPorAutoridad)

def plazoProteccionArtistaAniosArt227 : Anios := ⟨70⟩

/-- Art. 227 COESC: vigencia de 70 años de protección de artistas intérpretes o ejecutantes. -/
def derechoArtistaVigenteArt227 (aniosDesdeAnioSiguienteInterpretacionOFijacion : Anios) : Bool :=
  aniosDesdeAnioSiguienteInterpretacionOFijacion.valor ≤ plazoProteccionArtistaAniosArt227.valor

/-- Art. 228 COESC: facultad exclusiva del productor de fonogramas para impedir actos no consentidos. -/
def productorFonogramaPuedeImpedirArt228 (_derecho : DerechoProductorFonogramaArt228)
    (tieneConsentimientoProductor : Bool) : Bool :=
  !tieneConsentimientoProductor

/-- Art. 229 COESC: agotamiento internacional de distribución de fonogramas sin afectar arrendamiento. -/
def agotamientoFonogramaAplicaArt229 (introducidoEnComercio esArrendamiento : Bool) : Bool :=
  introducidoEnComercio && !esArrendamiento

/-- Art. 230 COESC: legitimación independiente del licenciatario exclusivo de fonogramas. -/
def licenciatarioFonogramaLegitimadoArt230 (licenciaEspecificaDerechos
    afectaFacultadConcedida pactoEnContrario : Bool) : Bool :=
  licenciaEspecificaDerechos && afectaFacultadConcedida && !pactoEnContrario

def plazoProteccionFonogramaAniosArt231 : Anios := ⟨70⟩

/-- Art. 231 COESC: protección de 70 años desde publicación o desde fijación si no se publicó en 70 años. -/
def derechoFonogramaVigenteArt231 (publicadoDentroDe70Anios
    aniosDesdeAnioSiguientePublicacion aniosDesdeAnioSiguienteFijacion : Anios)
    (fuePublicado : Bool) : Bool :=
  if fuePublicado && publicadoDentroDe70Anios.valor ≤ plazoProteccionFonogramaAniosArt231.valor then
    aniosDesdeAnioSiguientePublicacion.valor ≤ plazoProteccionFonogramaAniosArt231.valor
  else
    aniosDesdeAnioSiguienteFijacion.valor ≤ plazoProteccionFonogramaAniosArt231.valor

/-- Art. 232 COESC: facultad exclusiva del organismo de radiodifusión. -/
def radiodifusionPuedeImpedirArt232 (derecho : DerechoOrganismoRadiodifusionArt232)
    (tieneConsentimiento lugarConPagoAdmision : Bool) : Bool :=
  if tieneConsentimiento then false
  else
    match derecho with
    | .retransmisionEmisiones => true
    | .fijacionYReproduccion => true
    | .comunicacionPublicaConPagoAdmision => lugarConPagoAdmision

/-- Art. 233 COESC: alcance de emisión hacia satélite de radiodifusión y difusión satelital. -/
def esEmisionSatelitalProtegidaArt233 (senalPortadoraASatelite difusionDesdeSatelite : Bool) : Bool :=
  senalPortadoraASatelite || difusionDesdeSatelite

/-- Art. 234 COESC: licitud de actos sobre señales de satélite protegidas por MTP. -/
def actoSobreSenalSatelitalLicitoArt234 (tieneAutorizacionOrganismo decodificaSenalProtegida
    recepcionLucroODifusion traficoAparatoSinOtroUsoLegitimo : Bool) : Bool :=
  tieneAutorizacionOrganismo ||
  (!decodificaSenalProtegida && !recepcionLucroODifusion && !traficoAparatoSinOtroUsoLegitimo)

/-- Art. 235 COESC: protección análoga para transmisión por hilo, cable o fibra óptica. -/
def aplicaProteccionRadiodifusionCableArt235 (porHiloCableOFibraOptica : Bool) : Bool :=
  porHiloCableOFibraOptica

def plazoProteccionRadiodifusionAniosArt236 : Anios := ⟨50⟩

/-- Art. 236 COESC: duración de 50 años para organismos de radiodifusión. -/
def derechoRadiodifusionVigenteArt236 (aniosDesdeAnioSiguienteEmision : Anios) : Bool :=
  aniosDesdeAnioSiguienteEmision.valor ≤ plazoProteccionRadiodifusionAniosArt236.valor

def plazoProteccionMeraFotografiaAniosArt237 : Anios := ⟨5⟩

/-- Art. 237 COESC: protección de 5 años para meras fotografías o fijaciones similares. -/
def meraFotografiaVigenteArt237 (aniosDesdeAnioSiguienteEvento : Anios) : Bool :=
  aniosDesdeAnioSiguienteEvento.valor ≤ plazoProteccionMeraFotografiaAniosArt237.valor

-- ---- Sociedades de Gestión Colectiva (Arts. 238–262) ----

/-- Art. 238 COESC: verificación de naturaleza sin fines de lucro y objeto social de SGC. -/
def esObjetoSociedadGestionColectivaArt238 (sinFinesLucro gestionaAutorOConexos : Bool) : Bool :=
  sinFinesLucro && gestionaAutorOConexos

/-- Art. 239 COESC: legitimación de SGC para acciones de observancia. -/
def sgcLegitimadaParaObservanciaArt239 (autorizada aportoEstatutosYAutorizacion
    acreditoRepresentacionTitular : Bool) : Bool :=
  autorizada && aportoEstatutosYAutorizacion && acreditoRepresentacionTitular

/-- Art. 240 COESC: admisión obligatoria de titulares solicitantes que acrediten calidad. -/
def sgcDebeAdmitirSocioArt240 (esTitularDerechos acreditoCalidadSegunEstatuto : Bool) : Bool :=
  esTitularDerechos && acreditoCalidadSegunEstatuto

/-- Art. 241 COESC: afiliación voluntaria y subsistencia de ejercicio directo del titular. -/
def titularPuedeEjercerDirectamenteArt241 (afiliadoASGC afiliacionVoluntaria : Bool) : Bool :=
  !afiliadoASGC || afiliacionVoluntaria

/-- Art. 242 COESC: habilitación de SGC con estatutos aprobados y autorización de funcionamiento. -/
def sgcHabilitadaParaOperarArt242 (estatutosAprobados funcionamientoAutorizado : Bool) : Bool :=
  estatutosAprobados && funcionamientoAutorizado

def minSociosEcuatorianosSGCArt243 : Nat := 50

/-- Art. 243 COESC: requisitos generales de constitución de una SGC (mínimo 50 socios ecuatorianos). -/
def requisitosConstitucionSGCArt243 (estatutoCumpleCapitulo : Bool)
    (sociosTitularesEcuatorianos : Nat) (recursosSuficientes : Bool) : Bool :=
  estatutoCumpleCapitulo &&
  sociosTitularesEcuatorianos ≥ minSociosEcuatorianosSGCArt243 &&
  recursosSuficientes

/-- Art. 244 COESC: cinco requisitos generales para autorización de funcionamiento de SGC. -/
def requisitosAutorizacionSGCArt244 (debidamenteConstituida recursosSuficientesAdmin
    repertorioSignificativo capacidadGestionExtranjero manualesYProcedimientos : Bool) : Bool :=
  debidamenteConstituida && recursosSuficientesAdmin && repertorioSignificativo &&
  capacidadGestionExtranjero && manualesYProcedimientos

def mesesRecaudacionPreviaSGCArt245 : Meses := ⟨12⟩
def maxDuracionCargoSGCAniosArt245 : Anios := ⟨4⟩
def maxPeriodosCargoSGCArt245 : Nat := 2
def plazoRemisionAuditoriaSGCDiasArt245 : Dias := ⟨5⟩
def maxGradoConsanguinidadSGCArt245 : Nat := 4
def maxGradoAfinidadSGCArt245 : Nat := 2

/-- Art. 245 num. 2.b COESC: elegibilidad de miembros del Consejo Directivo o Comité de Monitoreo. -/
def miembroOrganoSGCElegibleArt245 (socioConResidenciaOApoderado : Bool)
    (mesesRecaudacionMinima : Meses) (sinSancionesProbidad noSimultaneoOtroOrgano : Bool)
    (duracionPeriodo : Anios) (totalPeriodosConsecutivos : Nat) : Bool :=
  socioConResidenciaOApoderado &&
  mesesRecaudacionMinima.valor ≥ mesesRecaudacionPreviaSGCArt245.valor &&
  sinSancionesProbidad &&
  noSimultaneoOtroOrgano &&
  duracionPeriodo.valor ≤ maxDuracionCargoSGCAniosArt245.valor &&
  totalPeriodosConsecutivos ≤ maxPeriodosCargoSGCArt245

/-- Art. 245 num. 3.c-d COESC: validez de contratación con vinculados y entrega oportuna de auditoría. -/
def contratacionYAuditoriaSGCValidaArt245 (diasRemisionAuditoria : Dias)
    (esContratoAdministracionORepresentacion esMiembroConyugeOConviviente : Bool)
    (gradoConsanguinidad gradoAfinidad : Nat) (personaJuridicaVinculada : Bool) : Bool :=
  let auditoriaEnPlazo := diasRemisionAuditoria.valor ≤ plazoRemisionAuditoriaSGCDiasArt245.valor
  let contratoPermitido :=
    esContratoAdministracionORepresentacion ||
    (!esMiembroConyugeOConviviente &&
     (gradoConsanguinidad == 0 || gradoConsanguinidad > maxGradoConsanguinidadSGCArt245) &&
     (gradoAfinidad == 0 || gradoAfinidad > maxGradoAfinidadSGCArt245) &&
     !personaJuridicaVinculada)
  auditoriaEnPlazo && contratoPermitido

def maxGastosAdminOrdinarioBpsArt246 : PuntosBase := ⟨3000⟩
def maxGastosAdminExcepcionalBpsArt246 : PuntosBase := ⟨3500⟩
def maxFomentoCreativoBpsArt246 : PuntosBase := ⟨1000⟩
def minAsistencialBpsArt246 : PuntosBase := ⟨500⟩
def maxAsistencialBpsArt246 : PuntosBase := ⟨1000⟩
def minDistribucionTitularesBpsArt246 : PuntosBase := ⟨5000⟩
def aniosGraciaSGCExistenciaArt246 : Anios := ⟨3⟩

/-- Art. 246 COESC: distribución porcentual obligatoria de recaudaciones de SGC. -/
def distribucionRecaudacionSGCValidaArt246 (gastosAdmin fomento asistencial distribucion : PuntosBase)
    (aniosDesdeCreacion : Anios) (autorizadoExcepcional dictamenComiteMonitoreo
    sociosPersonasJuridicas : Bool) : Bool :=
  let distOk := distribucion.valor ≥ minDistribucionTitularesBpsArt246.valor
  if aniosDesdeCreacion.valor ≤ aniosGraciaSGCExistenciaArt246.valor then
    distOk &&
    gastosAdmin.valor + fomento.valor + asistencial.valor + distribucion.valor == 10000
  else
    let adminTope :=
      if autorizadoExcepcional && dictamenComiteMonitoreo then
        maxGastosAdminExcepcionalBpsArt246.valor
      else
        maxGastosAdminOrdinarioBpsArt246.valor
    let adminOk := gastosAdmin.valor ≤ adminTope
    let fomentoOk := fomento.valor ≤ maxFomentoCreativoBpsArt246.valor
    let asistOk :=
      if sociosPersonasJuridicas then asistencial.valor == 0
      else asistencial.valor ≥ minAsistencialBpsArt246.valor &&
           asistencial.valor ≤ maxAsistencialBpsArt246.valor
    distOk && adminOk && fomentoOk && asistOk &&
    gastosAdmin.valor + fomento.valor + asistencial.valor + distribucion.valor == 10000

/-- Art. 247 COESC: eficacia frente a terceros condicionada al registro ante autoridad. -/
def instrumentoSGCEficazFrenteTercerosArt247 (inscritoAnteAutoridad : Bool) : Bool :=
  inscritoAnteAutoridad

def periodoDeclaracionJuramentadaSGCAniosArt248 : Anios := ⟨2⟩

/-- Art. 248 COESC: periodicidad bienal de declaración juramentada de directivos SGC. -/
def declaracionJuramentadaSGCAlDiaArt248 (presentoAlAsumir : Bool)
    (aniosDesdeUltimaDeclaracion : Anios) : Bool :=
  presentoAlAsumir &&
  aniosDesdeUltimaDeclaracion.valor ≤ periodoDeclaracionJuramentadaSGCAniosArt248.valor

def periodicidadBalanceSGCMesesArt249 : Meses := ⟨12⟩
def periodicidadInformeSociosSGCMesesArt249 : Meses := ⟨6⟩

/-- Art. 249 COESC: publicación anual del balance y remisión semestral de informes a socios. -/
def obligacionesPeriodicasSGCCumplidasArt249 (mesesDesdeUltimoBalance mesesDesdeUltimoInforme : Meses)
    (publicadoEnDiarioNacional : Bool) : Bool :=
  publicadoEnDiarioNacional &&
  mesesDesdeUltimoBalance.valor ≤ periodicidadBalanceSGCMesesArt249.valor &&
  mesesDesdeUltimoInforme.valor ≤ periodicidadInformeSociosSGCMesesArt249.valor

/-- Art. 250 COESC: completitud y disponibilidad pública en línea y domicilio de la base de datos SGC. -/
def baseDatosPublicaSGCCompletaArt250 (singularizacionObras tarifasPorUso usosReportados
    metodosDistribucion docsInternosParaSocios disponibleEnLineaYDomicilio : Bool) : Bool :=
  singularizacionObras && tarifasPorUso && usosReportados &&
  metodosDistribucion && docsInternosParaSocios && disponibleEnLineaYDomicilio

/-- Art. 252 COESC: derecho de cualquier interesado a acogerse por escrito a tarifa gremial. -/
def interesadoPuedeAcogerseTarifaGremialArt252 (existeContratoGremial solicitoPorEscrito : Bool) : Bool :=
  existeContratoGremial && solicitoPorEscrito

def umbralEntidadRecaudadoraUnicaArt253 : Nat := 2

/-- Art. 253 COESC: obligatoriedad de entidad recaudadora única cuando hay dos o más SGC por género. -/
def requiereEntidadRecaudadoraUnicaArt253 (sgcEnMismoGenero : Nat) : Bool :=
  sgcEnMismoGenero ≥ umbralEntidadRecaudadoraUnicaArt253

/-- Art. 254 COESC: suministro individual de información de liquidación en formato autorizado. -/
def suministroInfoRepartoValidoArt254 (infoSuficiente individual formatoAutorizado : Bool) : Bool :=
  infoSuficiente && individual && formatoAutorizado

def plazoLiquidacionSemestralMesesArt255 : Meses := ⟨6⟩
def plazoInformeFechasPagoMesesArt255 : Meses := ⟨3⟩

/-- Art. 255 COESC: pago dentro del semestre siguiente e informe anual de fechas en primer trimestre. -/
def pagoYCalendarioSGCEnPlazoArt255 (mesesDesdePercepcion : Meses)
    (plazoEspecialAutorizado : Bool) (mesInformeFechasPago : Meses) : Bool :=
  (mesesDesdePercepcion.valor ≤ plazoLiquidacionSemestralMesesArt255.valor || plazoEspecialAutorizado) &&
  mesInformeFechasPago.valor ≥ 1 &&
  mesInformeFechasPago.valor ≤ plazoInformeFechasPagoMesesArt255.valor

def recargoExplotacionIlicitaBpsArt256 : PuntosBase := ⟨5000⟩
def prescripcionRecargoSGCAniosArt256 : Anios := ⟨2⟩

/-- Art. 256 COESC: cálculo de tarifa más recargo del 50 % (sin doble truncamiento). -/
def calculoIndemnizacionRecargoArt256 (tarifaCentavos : CentavosUSD) : CentavosUSD :=
  ⟨tarifaCentavos.valor + aplicarPuntosBase tarifaCentavos.valor recargoExplotacionIlicitaBpsArt256⟩

/-- Art. 256 COESC: prescripción de 2 años para exigir indemnización y recargo del 50 %. -/
def accionRecargoSGCEnPlazoArt256 (explotacionSinDerechoORepresentacion : Bool)
    (aniosDesdeActo : Anios) : Bool :=
  explotacionSinDerechoORepresentacion &&
  aniosDesdeActo.valor ≤ prescripcionRecargoSGCAniosArt256.valor

/-- Art. 257 COESC: deber mensual de remisión de catálogos o planillas y emisión de constancia. -/
def cumplePlanillasMensualesDifusionArt257 (comunicacionComercialConSeleccion llevoPlanillaMensual
    remitioASGCYEntidadUnica : Bool) : Bool :=
  !comunicacionComercialConSeleccion || (llevoPlanillaMensual && remitioASGCYEntidadUnica)

/-- Art. 258 COESC: validez de actos y contratos de una SGC bajo intervención administrativa. -/
def actoSGCIntervenidaValidoArt258 (estaIntervenida autorizadoPorAutoridad : Bool) : Bool :=
  !estaIntervenida || autorizadoPorAutoridad

def maxSuspensionSGCMesesArt259 : Meses := ⟨6⟩

/-- Art. 259 COESC: procedencia y límite de 6 meses de suspensión sancionatoria a SGC. -/
def sancionSGCValidaArt259 (noSubsanoEnPlazo : Bool) (sancion : SancionSGCArt259) : Bool :=
  if !noSubsanoEnPlazo then false
  else
    match sancion with
    | .suspensionAutorizacion plazo => plazo.valor ≤ maxSuspensionSGCMesesArt259.valor
    | _ => true

/-- Art. 260 COESC: procedencia de sanciones a administradores, Consejo Directivo y Comité de Monitoreo. -/
def sancionDirectivoSGCProcedenteArt260 (_sancion : SancionDirectivoSGCArt260)
    (responsabilidadEstablecida : Bool) : Bool :=
  responsabilidadEstablecida

def maxSubsanacionSuspensionMesesArt261 : Meses := ⟨6⟩

/-- Art. 261 COESC: conservación jurídica limitada y revocatoria tras 6 meses sin subsanar. -/
def estadoSGCSuspendidaArt261 (mesesEnSuspension : Meses) (subsano cuentaSeparadaAutoridad : Bool) : Bool :=
  if subsano then mesesEnSuspension.valor ≤ maxSubsanacionSuspensionMesesArt261.valor
  else mesesEnSuspension.valor ≤ maxSubsanacionSuspensionMesesArt261.valor && cuentaSeparadaAutoridad

/-- Art. 262 COESC: legitimación para solicitar mediación sobre tarifas de SGC. -/
def legitimadoSolicitarMediacionTarifasArt262 (asociacionFormalmenteConstituida
    representacionAcreditada reclamaIncumplimientoPresupuestos : Bool) : Bool :=
  asociacionFormalmenteConstituida && representacionAcreditada && reclamaIncumplimientoPresupuestos

-- ---- Reivindicación de prioridad (Arts. 263–265) ----

def plazoPrioridadPatenteOModeloMesesArt263 : Meses := ⟨12⟩
def plazoPrioridadDisenoOMarcaMesesArt263 : Meses := ⟨6⟩

def plazoPrioridadMesesArt263 : TipoSolicitudPrioridadArt263 → Meses
  | .patenteInvencion => plazoPrioridadPatenteOModeloMesesArt263
  | .modeloUtilidad => plazoPrioridadPatenteOModeloMesesArt263
  | .disenoIndustrial => plazoPrioridadDisenoOMarcaMesesArt263
  | .marca => plazoPrioridadDisenoOMarcaMesesArt263

/-- Art. 263 COESC: vigencia de plazo improrrogable de prioridad (12 meses / 6 meses). -/
def prioridadEnPlazoArt263 (tipo : TipoSolicitudPrioridadArt263) (mesesDesdePrimera : Meses)
    (primeraSinPrioridadPrevia : Bool) : Bool :=
  primeraSinPrioridadPrevia &&
  mesesDesdePrimera.valor ≤ (plazoPrioridadMesesArt263 tipo).valor

def plazoDocPrioridadPatenteOModeloMesesArt264 : Meses := ⟨16⟩
def plazoDocPrioridadDisenoOMarcaMesesArt264 : Meses := ⟨9⟩

def plazoDocumentacionPrioridadMesesArt264 : TipoSolicitudPrioridadArt263 → Meses
  | .patenteInvencion => plazoDocPrioridadPatenteOModeloMesesArt264
  | .modeloUtilidad => plazoDocPrioridadPatenteOModeloMesesArt264
  | .disenoIndustrial => plazoDocPrioridadDisenoOMarcaMesesArt264
  | .marca => plazoDocPrioridadDisenoOMarcaMesesArt264

/-- Art. 264 COESC: presentación oportuna de declaración, copia certificada y certificado de fecha. -/
def documentacionPrioridadEnPlazoArt264 (tipo : TipoSolicitudPrioridadArt263)
    (mesesDesdePrimera : Meses) (copiaYCertificadoPresentados : Bool) : Bool :=
  copiaYCertificadoPresentados &&
  mesesDesdePrimera.valor ≤ (plazoDocumentacionPrioridadMesesArt264 tipo).valor

/-- Art. 265 COESC: conservación o pérdida de prioridad invocada según Arts. 263 y 264. -/
def conservaPrioridadInvocadaArt265 (cumplePlazoSolicitud cumplePlazoYDocs : Bool) : Bool :=
  cumplePlazoSolicitud && cumplePlazoYDocs

-- ---- Patentes de Invención (Arts. 267–320) ----

/-- Art. 267 COESC: requisitos positivos de patentabilidad y exclusión de conocimientos tradicionales. -/
def cumpleRequisitosGeneralesPatenteArt267 (esProductoOProcedimiento esNueva
    tieneNivelInventivo aplicacionIndustrial esConocimientoTradicional : Bool) : Bool :=
  esProductoOProcedimiento && esNueva && tieneNivelInventivo &&
  aplicacionIndustrial && !esConocimientoTradicional

/-- Art. 268 COESC: verifica si la materia se considera invención (excluye 10 supuestos). -/
def esMateriaConsideradaInvencionArt268 (exclusion : Option ExclusionInvencionArt268) : Bool :=
  exclusion.isNone

/-- Art. 269 COESC: evaluación de novedad frente al estado de la técnica y solicitud anterior en trámite. -/
def invencionEsNuevaArt269 (accesibleAntesDeSolicitudOPrioridad
    enSolicitudAnteriorPublicadaOPlazoArt289Vencido : Bool) : Bool :=
  !accesibleAntesDeSolicitudOPrioridad && !enSolicitudAnteriorPublicadaOPlazoArt289Vencido

def plazoGraciaDivulgacionAniosArt270 : Anios := ⟨1⟩

/-- Art. 270 COESC: período de gracia de 1 año por divulgaciones calificadas. -/
def divulgacionNoAfectaNovedadArt270 (aniosAntesSolicitudOPrioridad : Anios)
    (porInventorOOficinaOTerceroOAutoridadOAbusoOFeria : Bool)
    (consignoDeclaracionYCertificadoSiFeriaOAcademia : Bool) : Bool :=
  aniosAntesSolicitudOPrioridad.valor ≤ plazoGraciaDivulgacionAniosArt270.valor &&
  porInventorOOficinaOTerceroOAutoridadOAbusoOFeria &&
  consignoDeclaracionYCertificadoSiFeriaOAcademia

/-- Art. 272 COESC: definición de susceptibilidad de aplicación industrial (incluye servicios). -/
def tieneAplicacionIndustrialArt272 (producibleOUtilizableEnActividadProductivaOServicios : Bool) : Bool :=
  producibleOUtilizableEnActividadProductivaOServicios

/-- Art. 273 COESC: verificación de no estar incursa en causales de no patentabilidad. -/
def invencionEsPatentableArt273 (causal : Option CausalNoPatentabilidadArt273) : Bool :=
  causal.isNone

/-- Art. 274 COESC: prohibición de segunda patente por nuevo uso de producto o procedimiento ya patentado. -/
def patentePorNuevoUsoPermitidaArt274 (yaPatentadoEnEstadoTecnica soloNuevoUso : Bool) : Bool :=
  !(yaPatentadoEnEstadoTecnica && soloNuevoUso)

/-- Art. 275 COESC: atribución de facultad de adquirir patente (actividad inventiva y prioridad temporal). -/
def legitimoSolicitantePatenteArt275 (aportoActividadInventiva
    esPrimeraSolicitudOPrioridadMasAntigua : Bool) : Bool :=
  aportoActividadInventiva && esPrimeraSolicitudOPrioridadMasAntigua

def minParticipacionInventorIESBpsArt276 : PuntosBase := ⟨4000⟩

/-- Art. 276 COESC: titularidad y mínimo de 40 % para inventores en IES o IPI. -/
def distribucionPatenteIESValidaArt276 (porcentajeInventores : PuntosBase)
    (anuenciaCotitularesParaLicenciaOTR gastosPorCuentaIESoIPI : Bool) : Bool :=
  porcentajeInventores.valor ≥ minParticipacionInventorIESBpsArt276.valor &&
  anuenciaCotitularesParaLicenciaOTR &&
  gastosPorCuentaIESoIPI

def minParticipacionInventorContratoBpsArt277 : PuntosBase := ⟨2500⟩

/-- Art. 277 COESC: régimen de titularidad de invenciones bajo contrato laboral o de obra. -/
def regimenInvencionLaboralArt277 (participoDirectamente contratoExigeActividadInventiva
    usoRecursosOInfoEmpleador : Bool) (porcentajeInventores : PuntosBase) :
    TitularidadInvencionContratoArt277 :=
  if !participoDirectamente then .invalidaPorFaltaParticipacionDirecta
  else if contratoExigeActividadInventiva then
    if porcentajeInventores.valor ≥ minParticipacionInventorContratoBpsArt277.valor then
      .empleadorConRegaliaMinimaInventor
    else
      .invalidaPorFaltaParticipacionDirecta
  else if usoRecursosOInfoEmpleador then .empleadoConLicenciaGratuitaEmpleador
  else .empleadoExclusivo

/-- Art. 278 COESC: derecho del inventor a ser mencionado u oponerse a la mención. -/
def mencionInventorValidaArt278 (mencionadoEnPatente inventorSeOpuso : Bool) : Bool :=
  if inventorSeOpuso then !mencionadoEnPatente else mencionadoEnPatente

/-- Art. 280 COESC: completitud de los siete elementos de la descripción de patente. -/
def descripcionPatenteCompletaArt280 (presentes : List ElementoDescripcionPatenteArt280) : Bool :=
  [ .sectorTecnologico, .tecnologiaAnteriorConocida, .problemaTecnicoYSolucion
  , .resenaDibujos, .mejorManeraEjecucion, .indicacionAplicacionIndustrial
  , .posesionFechaSolicitud ].all (fun e => presentes.contains e)

/-- Art. 281 COESC: validez del depósito de material biológico (fecha solicitud/prioridad y acceso oportuno). -/
def depositoMaterialBiologicoValidoArt281 (institucionAutorizadaOBudapest
    depositadoHastaFechaSolicitudOPrioridad muestrasDisponiblesAlVencerArt289 : Bool) : Bool :=
  institucionAutorizadaOBudapest && depositadoHastaFechaSolicitudOPrioridad &&
  muestrasDisponiblesAlVencerArt289

/-- Art. 282 COESC: requisitos de divulgación de origen y certificado/consentimiento de acceso genético o CT. -/
def cumpleRequisitosAccesoGeneticoPatenteArt282 (utilizaRecursosGeneticosOCT
    informoPaisYFuente adjuntoCertificadoOInfoConsentimiento : Bool) : Bool :=
  !utilizaRecursosGeneticosOCT || (informoPaisYFuente && adjuntoCertificadoOInfoConsentimiento)

/-- Art. 283 COESC: validez de reivindicaciones (sustento en descripción y ensayos químico-farmacéuticos). -/
def reivindicacionPatenteValidaArt283 (claraYConcisa sustentadaEnDescripcion
    esGrupoQuimicoFarmaceutico proveeEnsayosOResultadoEquivalente : Bool) : Bool :=
  claraYConcisa && sustentadaEnDescripcion &&
  (!esGrupoQuimicoFarmaceutico || proveeEnsayosOResultadoEquivalente)

/-- Art. 284 COESC: requisitos del resumen técnico (incluye DCI en farmacéuticos y sin efecto interpretativo). -/
def resumenPatenteValidoArt284 (esProductoFarmaceutico dciConocido indicoDCI
    usadoParaInterpretarAlcance : Bool) : Bool :=
  (!(esProductoFarmaceutico && dciConocido) || indicoDCI) &&
  !usadoParaInterpretarAlcance

/-- Art. 285 COESC: unidad de invención (una invención o único concepto inventivo). -/
def cumpleUnidadInvencionArt285 (unicoConceptoInventivo : Bool) : Bool :=
  unicoConceptoInventivo

/-- Art. 286 COESC: detección de falsedad, omisión, oscuridad o complicación deliberada. -/
def solicitudAfectadaPorVicioDeliberadoArt286 (falsedad uOmisionOscuridadComplicacionDeliberada
    impideExamenONoPermiteReproduccion : Bool) : Bool :=
  (falsedad || uOmisionOscuridadComplicacionDeliberada) && impideExamenONoPermiteReproduccion

/-- Art. 287 COESC: procedencia de modificación, división, fusión o conversión de solicitud de patente. -/
def modificacionSolicitudPatenteValidaArt287 (antesResolucionPrimeraInstancia
    cambiaObjetoOAmpliaDivulgacion : Bool) : Bool :=
  antesResolucionPrimeraInstancia && !cambiaObjetoOAmpliaDivulgacion

def plazoPublicacionPatenteMesesArt289 : Meses := ⟨18⟩

/-- Art. 289 COESC: publicidad del expediente a los 18 meses o antes a pedido tras examen de forma. -/
def expedientePatentePublicableArt289 (mesesDesdeSolicitudOPrioridad : Meses)
    (solicitantePideYConcluyoExamenForma : Bool) : Bool :=
  mesesDesdeSolicitudOPrioridad.valor ≥ plazoPublicacionPatenteMesesArt289.valor ||
  solicitantePideYConcluyoExamenForma

/-- Art. 290 COESC: reserva del expediente antes de publicación salvo consentimiento o invocación de derechos. -/
def terceroPuedeConsultarExpedienteArt290 (yaPublicadoOPlazoVencido
    consentimientoSolicitante solicitantePretendioHacerValerDerechos : Bool) : Bool :=
  yaPublicadoOPlazoVencido || consentimientoSolicitante || solicitantePretendioHacerValerDerechos

/-- Art. 292 COESC: determinación del alcance de protección por el tenor de las reivindicaciones. -/
def alcanceProteccionPatenteArt292 (comprendidoEnReivindicaciones : Bool) : Bool :=
  comprendidoEnReivindicaciones

/-- Art. 293 COESC: actos que el titular de patente puede impedir a terceros sin consentimiento. -/
def titularPatentePuedeImpedirArt293 (esPatenteProducto productoDirectoDeProcedimiento
    tieneConsentimientoTitular : Bool) : Bool :=
  !tieneConsentimientoTitular && (esPatenteProducto || productoDirectoDeProcedimiento)

/-- Art. 294 COESC: procedencia de las seis excepciones a los derechos de patente (incluye Bolar). -/
def actoAmparadoPorExcepcionPatenteArt294 (ex : ExcepcionPatenteArt294)
    (escalaNoComercial requiereUsoRepetidoBiologico finExclusivoAprobacionOVentaPostExpiracion : Bool) : Bool :=
  match ex with
  | .ambitoPrivadoNoComercial => escalaNoComercial
  | .materialBiologicoBaseInicialSinUsoRepetido => !requiereUsoRepetidoBiologico
  | .aprobacionRegulatoriaOVentaPostExpiracion => finExclusivoAprobacionOVentaPostExpiracion
  | _ => true

/-- Art. 295 COESC: agotamiento internacional de patente y regla de material biológico comercializado. -/
def agotamientoPatenteAplicaArt295 (introducidoEnComercioConConsentimiento
    esMaterialBiologicoDerivado necesarioParaUsoPrevisto empleadoParaMultiplicacion : Bool) : Bool :=
  introducidoEnComercioConConsentimiento &&
  (!esMaterialBiologicoDerivado || (necesarioParaUsoPrevisto && !empleadoParaMultiplicacion))

/-- Art. 297 COESC: perfeccionamiento y eficacia de transferencia de patente desde inscripción escrita. -/
def transferenciaPatenteEficazArt297 (constaPorEscrito inscritaAnteAutoridad : Bool) : Bool :=
  constaPorEscrito && inscritaAnteAutoridad

/-- Art. 298 COESC: eficacia de licencia y requisito de autorización expresa para sub-licencia. -/
def licenciaOSublicenciaPatenteValidaArt298 (inscritaAnteAutoridad esSublicencia
    autorizacionExpresaTitular : Bool) : Bool :=
  inscritaAnteAutoridad && (!esSublicencia || autorizacionExpresaTitular)

/-- Art. 299 COESC: prohibición de inscribir contratos contrarios a libre competencia o Régimen Común. -/
def contratoPatenteInscribibleArt299 (ajustaRegimenComun ajustaNormasCompetencia : Bool) : Bool :=
  ajustaRegimenComun && ajustaNormasCompetencia

/-- Art. 300 COESC: validez de notificación conforme a datos inscritos ante omisión de actualización. -/
def notificacionPatenteValidaArt300 (cambioDatosInscrito notificadoADatosEnRegistro : Bool) : Bool :=
  cambioDatosInscrito || notificadoADatosEnRegistro

/-- Art. 301 COESC: modificación post-concesión solo para limitar reivindicaciones o corregir error material. -/
def modificacionPostConcesionPermitidaArt301 (limitaReivindicaciones corrigeErrorMaterial : Bool) : Bool :=
  limitaReivindicaciones || corrigeErrorMaterial

/-- Art. 302 COESC: eficacia de renuncia total o parcial desde recepción de declaración por autoridad. -/
def renunciaPatenteEfectivaArt302 (declaracionRecibidaPorAutoridad : Bool) : Bool :=
  declaracionRecibidaPorAutoridad

/-- Art. 303 COESC: procedencia de nulidad absoluta de patente en cualquier momento. -/
def procedeNulidadAbsolutaPatenteArt303 (causal : Option CausalNulidadAbsolutaPatenteArt303)
    (deOficioOInteresLegitimo : Bool) : Bool :=
  causal.isSome && deOficioOInteresLegitimo

def plazoNulidadRelativaPatenteAniosArt304 : Anios := ⟨5⟩

/-- Art. 304 COESC: procedencia de nulidad relativa dentro de los 5 años desde la concesión. -/
def nulidadRelativaPatenteEnPlazoArt304 (aniosDesdeConcesion : Anios) : Bool :=
  aniosDesdeConcesion.valor ≤ plazoNulidadRelativaPatenteAniosArt304.valor

def prescripcionAnulacionConcesionAniosArt305 : Anios := ⟨5⟩
def prescripcionAnulacionConocimientoAniosArt305 : Anios := ⟨2⟩

/-- Art. 305 COESC: legitimación y doble plazo de prescripción (5 años concesión / 2 años conocimiento). -/
def accionAnulacionTitularLegitimoEnPlazoArt305 (esTitularLegitimo : Bool)
    (aniosDesdeConcesion aniosDesdeConocimientoExplotacion : Anios) : Bool :=
  esTitularLegitimo &&
  aniosDesdeConcesion.valor ≤ prescripcionAnulacionConcesionAniosArt305.valor &&
  aniosDesdeConocimientoExplotacion.valor ≤ prescripcionAnulacionConocimientoAniosArt305.valor

/-- Art. 306 COESC: notificación debida en procedimiento de nulidad de patente. -/
def procedimientoNulidadNotificadoArt306 (partesNotificadas : Bool) : Bool :=
  partesNotificadas

def plazoPruebasNulidadMesesArt307 : Meses := ⟨2⟩
def prorrogaPruebasNulidadMesesArt307 : Meses := ⟨2⟩

/-- Art. 307 COESC: plazo de 2 meses más prórroga de 2 meses para argumentos y pruebas en nulidad. -/
def presentacionPruebasNulidadEnPlazoArt307 (mesesDesdeNotificacion : Meses)
    (solicitoProrrogaAntesVencimiento : Bool) : Bool :=
  let limite :=
    if solicitoProrrogaAntesVencimiento then
      plazoPruebasNulidadMesesArt307.valor + prorrogaPruebasNulidadMesesArt307.valor
    else
      plazoPruebasNulidadMesesArt307.valor
  mesesDesdeNotificacion.valor ≤ limite

def plazoGraciaAnualidadPatenteMesesArt309 : Meses := ⟨6⟩

/-- Art. 309 COESC: vigencia de patente o solicitud con pago oportuno o dentro de 6 meses de gracia con recargo. -/
def patenteVigentePorAnualidadArt309 (pagoAntesVencimiento : Bool)
    (mesesEnGracia : Meses) (pagoRecargo : Bool) : Bool :=
  pagoAntesVencimiento ||
  (mesesEnGracia.valor ≤ plazoGraciaAnualidadPatenteMesesArt309.valor && pagoRecargo)

def plazoLicenciaFaltaUsoConcesionAniosArt310 : Anios := ⟨3⟩
def plazoLicenciaFaltaUsoSolicitudAniosArt310 : Anios := ⟨4⟩
def umbralSuspensionExplotacionAniosArt310 : Anios := ⟨1⟩

/-- Art. 310 COESC: procedencia de licencia obligatoria por falta de explotación o suspensión > 1 año. -/
def licenciaObligatoriaFaltaUsoProcedeArt310 (aniosDesdeConcesion aniosDesdeSolicitud : Anios)
    (noExplotada : Bool) (aniosSuspension : Anios) (justificacionLegalOFuerzaMayor : Bool) : Bool :=
  let plazoCumplido :=
    aniosDesdeConcesion.valor ≥ plazoLicenciaFaltaUsoConcesionAniosArt310.valor &&
    aniosDesdeSolicitud.valor ≥ plazoLicenciaFaltaUsoSolicitudAniosArt310.valor
  let faltaUsoOSuspension :=
    noExplotada || aniosSuspension.valor > umbralSuspensionExplotacionAniosArt310.valor
  plazoCumplido && faltaUsoOSuspension && !justificacionLegalOFuerzaMayor

def plazoTrasladoLicenciaObligatoriaDiasArt311 : Dias := ⟨60⟩

/-- Art. 311 COESC: notificación previa por 60 días y fijación completa del contenido de la licencia. -/
def tramiteLicenciaObligatoriaCumplidoArt311 (notificadoTitular : Bool)
    (diasTranscurridosTraslado : Dias) (resolucionFijaAlcanceYCompensacion : Bool) : Bool :=
  notificadoTitular &&
  diasTranscurridosTraslado.valor ≥ plazoTrasladoLicenciaObligatoriaDiasArt311.valor &&
  resolucionFijaAlcanceYCompensacion

/-- Art. 312 COESC: procedencia de modificación de licencia obligatoria por nuevos hechos. -/
def procedeModificacionLicenciaObligatoriaArt312 (peticionTitularOLicenciatario
    existenNuevosHechos : Bool) : Bool :=
  peticionTitularOLicenciatario && existenNuevosHechos

def plazoExplotacionLicenciatarioAniosArt313 : Anios := ⟨3⟩

/-- Art. 313 COESC: revocatoria de licencia obligatoria si el licenciatario no explota en 3 años sin fuerza mayor. -/
def licenciaObligatoriaRevocablePorInaccionArt313 (aniosEfectivosSinFuerzaMayor : Anios)
    (noExploto solicitaTitular : Bool) : Bool :=
  solicitaTitular && noExploto &&
  aniosEfectivosSinFuerzaMayor.valor > plazoExplotacionLicenciatarioAniosArt313.valor

/-- Art. 314 COESC: uso público no comercial o licencia por interés público, emergencia o seguridad nacional. -/
def usoPublicoEmergenciaAutorizadoArt314 (declaratoriaDecretoOResolucion razonesVigentes
    reconoceRemuneracion : Bool) : Bool :=
  declaratoriaDecretoOResolucion && razonesVigentes && reconoceRemuneracion

/-- Art. 315 COESC: licencia obligatoria por práctica anticompetitiva declarada por autoridad competente. -/
def licenciaPorAnticompetitivaProcedeArt315 (declaradaPorAutoridadCompetencia
    remuneracionConsideraCorreccion : Bool) : Bool :=
  declaradaPorAutoridadCompetencia && remuneracionConsideraCorreccion

/-- Art. 316 COESC: licencia obligatoria por dependencia técnica y económica entre segunda y primera patente. -/
def licenciaPatenteDependienteProcedeArt316 (requierePrimera avanceTecnicoYEconomicoConsiderable
    concedeLicenciaCruzadaRazonable cesionLigadaASegundaPatente : Bool) : Bool :=
  requierePrimera && avanceTecnicoYEconomicoConsiderable &&
  concedeLicenciaCruzadaRazonable && cesionLigadaASegundaPatente

/-- Art. 317 COESC: licencia obligatoria recíproca entre certificado de obtentor vegetal y patente. -/
def licenciaDependenciaVariedadVegetalProcedeArt317 (necesariaParaExplotarVariedad
    concedeLicenciaReciproca transferibleSoloConTitulo : Bool) : Bool :=
  necesariaParaExplotarVariedad && concedeLicenciaReciproca && transferibleSoloConTitulo

def plazoCotitularesConcesionMesesArt318 : Meses := ⟨6⟩
def plazoCotitularesSolicitudAniosArt318 : Anios := ⟨1⟩

/-- Art. 318 COESC: licencia obligatoria por falta de acuerdo entre cotitulares (6 meses / 1 año). -/
def licenciaFaltaAcuerdoCotitularesProcedeArt318 (mesesDesdeConcesion : Meses)
    (aniosDesdeSolicitud : Anios) (justificoIntentoYEsfuerzosRazonables sinAcuerdoCotitulares : Bool) : Bool :=
  (mesesDesdeConcesion.valor ≥ plazoCotitularesConcesionMesesArt318.valor ||
   aniosDesdeSolicitud.valor ≥ plazoCotitularesSolicitudAniosArt318.valor) &&
  justificoIntentoYEsfuerzosRazonables && sinAcuerdoCotitulares

def plazoNegociacionPreviaLicenciaMesesArt319 : Meses := ⟨4⟩
def plazoAcuerdoRemuneracionDiasArt319 : Dias := ⟨30⟩

/-- Art. 319 COESC: siete condiciones generales de licencias obligatorias y uso público no comercial. -/
def condicionesGeneralesLicenciaObligatoriaArt319 (mesesNegociacionPrevia : Meses)
    (diasParaAcuerdoRemuneracion : Dias) (noExclusivaYSinSublicencias
    transferibleSoloConEmpresa mercInternoOExcepcionFarmaceuticaOAnticomp
    esSemiconductor usoPublicoNoComercial remediarPracticaAnticompetitiva : Bool) : Bool :=
  let negociacionOk :=
    usoPublicoNoComercial ||
    mesesNegociacionPrevia.valor ≥ plazoNegociacionPreviaLicenciaMesesArt319.valor
  let remuneracionFijable :=
    diasParaAcuerdoRemuneracion.valor ≥ plazoAcuerdoRemuneracionDiasArt319.valor
  let semiconductorOk :=
    !esSemiconductor || (usoPublicoNoComercial || remediarPracticaAnticompetitiva)
  negociacionOk && remuneracionFijable && noExclusivaYSinSublicencias &&
  transferibleSoloConEmpresa && mercInternoOExcepcionFarmaceuticaOAnticomp && semiconductorOk

/-- Art. 320 COESC: la impugnación de licencia obligatoria no suspende explotación, plazos ni cobro. -/
def impugnacionSuspendeLicenciaObligatoriaArt320 (_impugnada : Bool) : Bool :=
  false

-- ---- Modelos de utilidad (Arts. 321–323) ----

/-- Art. 321 COESC: procedencia de patente de modelo de utilidad por ventaja o efecto técnico nuevo. -/
def objetoAptoModeloUtilidadArt321 (nuevaFormaConfiguracionODisposicion
    aportaMejorFuncionamientoOVentajaTecnica : Bool) : Bool :=
  nuevaFormaConfiguracionODisposicion && aportaMejorFuncionamientoOVentajaTecnica

/-- Art. 322 COESC: exclusión de procedimientos, materias no patentables y objetos puramente estéticos. -/
def excluidoDeModeloUtilidadArt322 (esProcedimiento materiaExcluidaPatente
    caracterPuramenteEstetico : Bool) : Bool :=
  esProcedimiento || materiaExcluidaPatente || caracterPuramenteEstetico

/-- Art. 323 COESC: facultad de convertir solicitud de modelo de utilidad a patente o diseño industrial. -/
def conversionModeloUtilidadPermitidaArt323 (materiaInicialLoPermite : Bool) : Bool :=
  materiaInicialLoPermite

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % (0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-217", categoria := .regla_derrotable, resumen := "Habilita licencias obligatorias en derecho de autor por anticompetencia, negativa musical o falta de disponibilidad (3, 5, 7 y 1 años).", funcionesAsociadas := ["CausalLicenciaObligatoriaAutorArt217", "plazoFaltaDisponibilidadObraAniosArt217", "procedeLicenciaObligatoriaAutorArt217"] }
  , { unidadId := "art-218", categoria := .regla_derrotable, resumen := "Fija carácter territorial, no exclusivo, intransferible salvo activo empresarial, respeto moral y revocación de licencia obligatoria.", funcionesAsociadas := ["licenciaObligatoriaAutorValidaArt218"] }
  , { unidadId := "art-219", categoria := .regla_determinista, resumen := "Reconoce pago por uso efectivo fijado por autoridad y habilita consignación a representante o SGC si el titular se niega.", funcionesAsociadas := ["pagoLicenciaObligatoriaCumplidoArt219"] }
  , { unidadId := "art-220", categoria := .regla_determinista, resumen := "Limita responsabilidad del solicitante de licencia obligatoria al pago de compensación equitativa cumpliendo el reglamento.", funcionesAsociadas := ["exentoOtrasMedidasPorLicenciaArt220"] }
  , { unidadId := "art-221", categoria := .regla_determinista, resumen := "Garantiza que los derechos conexos no menoscaban el derecho de autor y resuelve conflictos a favor del autor.", funcionesAsociadas := ["proteccionConexoValidaArt221"] }
  , { unidadId := "art-222", categoria := .no_operativa, resumen := "Norma de remisión supletoria a las demás disposiciones del Título II.", funcionesAsociadas := [] }
  , { unidadId := "art-223", categoria := .regla_derrotable, resumen := "Consagra derechos morales del artista intérprete o ejecutante y su ejercicio post mortem por causahabientes.", funcionesAsociadas := ["DerechoMoralArtistaArt223", "ejercicioDerechoMoralArtistaValidoArt223"] }
  , { unidadId := "art-224", categoria := .regla_derrotable, resumen := "Fija derechos exclusivos patrimoniales del artista sobre ejecuciones fijadas y no fijadas, y presunción de cesión audiovisual.", funcionesAsociadas := ["autorizacionArtistaRequeridaArt224"] }
  , { unidadId := "art-225", categoria := .regla_determinista, resumen := "Establece remuneración equitativa única e irrenunciable en fonogramas y audiovisuales bajo gestión colectiva obligatoria.", funcionesAsociadas := ["remuneracionEquitativaArtistaProcedeArt225"] }
  , { unidadId := "art-226", categoria := .regla_derrotable, resumen := "Ordena designación de representante en ejecuciones colectivas o supletoriamente por director del grupo o autoridad.", funcionesAsociadas := ["representanteEjecucionColectivaValidoArt226"] }
  , { unidadId := "art-227", categoria := .regla_determinista, resumen := "Fija duración de 70 años para los derechos de artistas intérpretes o ejecutantes.", funcionesAsociadas := ["plazoProteccionArtistaAniosArt227", "derechoArtistaVigenteArt227"] }
  , { unidadId := "art-228", categoria := .regla_determinista, resumen := "Enumera cinco facultades exclusivas de exclusión de los productores de fonogramas.", funcionesAsociadas := ["DerechoProductorFonogramaArt228", "productorFonogramaPuedeImpedirArt228"] }
  , { unidadId := "art-229", categoria := .regla_derrotable, resumen := "Consagra agotamiento internacional de distribución de fonogramas sin afectar exclusividad de arrendamiento.", funcionesAsociadas := ["agotamientoFonogramaAplicaArt229"] }
  , { unidadId := "art-230", categoria := .regla_derrotable, resumen := "Exige especificar derechos en licencias exclusivas de fonogramas y otorga legitimación activa salvo pacto en contrario.", funcionesAsociadas := ["licenciatarioFonogramaLegitimadoArt230"] }
  , { unidadId := "art-231", categoria := .regla_determinista, resumen := "Fija 70 años de protección al productor de fonogramas desde publicación o fijación.", funcionesAsociadas := ["plazoProteccionFonogramaAniosArt231", "derechoFonogramaVigenteArt231"] }
  , { unidadId := "art-232", categoria := .regla_determinista, resumen := "Otorga a organismos de radiodifusión tres derechos exclusivos de retransmisión, fijación/reproducción y comunicación con pago.", funcionesAsociadas := ["DerechoOrganismoRadiodifusionArt232", "radiodifusionPuedeImpedirArt232"] }
  , { unidadId := "art-233", categoria := .definicion, resumen := "Comprende en la emisión radiodifundida las señales portadoras hacia satélite y su difusión.", funcionesAsociadas := ["esEmisionSatelitalProtegidaArt233"] }
  , { unidadId := "art-234", categoria := .regla_determinista, resumen := "Prohíbe decodificación no autorizada de señales satelitales protegidas por MTP y tráfico de decodificadores ilícitos.", funcionesAsociadas := ["actoSobreSenalSatelitalLicitoArt234"] }
  , { unidadId := "art-235", categoria := .regla_determinista, resumen := "Extiende protección análoga a estaciones que transmiten por hilo, cable o fibra óptica.", funcionesAsociadas := ["aplicaProteccionRadiodifusionCableArt235"] }
  , { unidadId := "art-236", categoria := .regla_determinista, resumen := "Fija duración de 50 años para los derechos de organismos de radiodifusión.", funcionesAsociadas := ["plazoProteccionRadiodifusionAniosArt236", "derechoRadiodifusionVigenteArt236"] }
  , { unidadId := "art-237", categoria := .regla_determinista, resumen := "Reconoce derecho exclusivo de 5 años sobre meras fotografías o fijaciones similares.", funcionesAsociadas := ["plazoProteccionMeraFotografiaAniosArt237", "meraFotografiaVigenteArt237"] }
  , { unidadId := "art-238", categoria := .definicion, resumen := "Define a las sociedades de gestión colectiva como personas jurídicas sin fines de lucro de gestión de derechos patrimoniales.", funcionesAsociadas := ["esObjetoSociedadGestionColectivaArt238"] }
  , { unidadId := "art-239", categoria := .regla_derrotable, resumen := "Establece presunción de representación para recaudar y requisitos documentales para acciones de observancia.", funcionesAsociadas := ["sgcLegitimadaParaObservanciaArt239"] }
  , { unidadId := "art-240", categoria := .regla_determinista, resumen := "Impone a las SGC obligación de admitir como socio a cualquier titular solicitante que acredite su calidad.", funcionesAsociadas := ["sgcDebeAdmitirSocioArt240"] }
  , { unidadId := "art-241", categoria := .regla_determinista, resumen := "Consagra afiliación voluntaria y reserva del ejercicio directo de derechos por el titular.", funcionesAsociadas := ["titularPuedeEjercerDirectamenteArt241"] }
  , { unidadId := "art-242", categoria := .regla_determinista, resumen := "Sujección de SGC a aprobación de estatutos, autorización, monitoreo, control e intervención de la autoridad.", funcionesAsociadas := ["sgcHabilitadaParaOperarArt242"] }
  , { unidadId := "art-243", categoria := .regla_determinista, resumen := "Fija requisitos de constitución de SGC incluyendo un mínimo de 50 socios titulares ecuatorianos.", funcionesAsociadas := ["minSociosEcuatorianosSGCArt243", "requisitosConstitucionSGCArt243"] }
  , { unidadId := "art-244", categoria := .regla_mixta, resumen := "Establece cinco requisitos de autorización de funcionamiento para sociedades de gestión colectiva.", funcionesAsociadas := ["requisitosAutorizacionSGCArt244"] }
  , { unidadId := "art-245", categoria := .regla_determinista, resumen := "Regula estatutos SGC: 12 meses recaudación, cargos por 4 años con 1 reelección, auditoría en 5 días y veto hasta 4.º consanguinidad / 2.º afinidad.", funcionesAsociadas := ["miembroOrganoSGCElegibleArt245", "contratacionYAuditoriaSGCValidaArt245"] }
  , { unidadId := "art-246", categoria := .regla_derrotable, resumen := "Fija topes de recaudación SGC: <= 30 % gastos (35 % excepcional), <= 10 % fomento, 5 %–10 % asistencial, >= 50 % distribución y regla 3 años iniciales.", funcionesAsociadas := ["distribucionRecaudacionSGCValidaArt246"] }
  , { unidadId := "art-247", categoria := .regla_determinista, resumen := "Condiciona efectos frente a terceros al registro de directivos, mandatos, repertorios y representaciones extranjeras.", funcionesAsociadas := ["instrumentoSGCEficazFrenteTercerosArt247"] }
  , { unidadId := "art-248", categoria := .regla_determinista, resumen := "Exige declaración juramentada de incompatibilidades y bienes al asumir y cada 2 años a directivos de SGC.", funcionesAsociadas := ["periodoDeclaracionJuramentadaSGCAniosArt248", "declaracionJuramentadaSGCAlDiaArt248"] }
  , { unidadId := "art-249", categoria := .regla_determinista, resumen := "Impone publicación anual de balances en prensa nacional y remisión semestral de informes a socios.", funcionesAsociadas := ["obligacionesPeriodicasSGCCumplidasArt249"] }
  , { unidadId := "art-250", categoria := .regla_determinista, resumen := "Obliga a mantener base de datos pública actualizada en línea y domicilio con repertorios, tarifas, usos y métodos.", funcionesAsociadas := ["baseDatosPublicaSGCCompletaArt250"] }
  , { unidadId := "art-252", categoria := .regla_determinista, resumen := "Habilita contratos tarifarios gremiales a los que cualquier interesado puede acogerse por escrito.", funcionesAsociadas := ["interesadoPuedeAcogerseTarifaGremialArt252"] }
  , { unidadId := "art-253", categoria := .regla_derrotable, resumen := "Ordena constituir entidad recaudadora única cuando coexistan dos o más SGC del mismo género.", funcionesAsociadas := ["requiereEntidadRecaudadoraUnicaArt253"] }
  , { unidadId := "art-254", categoria := .regla_determinista, resumen := "Obliga a entregar información individual suficiente de liquidación en el formato autorizado al repartir.", funcionesAsociadas := ["suministroInfoRepartoValidoArt254"] }
  , { unidadId := "art-255", categoria := .regla_derrotable, resumen := "Fija pago semestral (6 meses) salvo excepción autorizada e informe anual de fechas dentro del primer trimestre (3 meses).", funcionesAsociadas := ["pagoYCalendarioSGCEnPlazoArt255"] }
  , { unidadId := "art-256", categoria := .regla_determinista, resumen := "Impone recargo del 50 % sobre tarifa por explotación contravencional o licencia sin representación, con prescripción de 2 años.", funcionesAsociadas := ["calculoIndemnizacionRecargoArt256", "accionRecargoSGCEnPlazoArt256"] }
  , { unidadId := "art-257", categoria := .regla_determinista, resumen := "Exige planillas mensuales de difusión comercial detalladas remitidas a SGC y entidad recaudadora única.", funcionesAsociadas := ["cumplePlanillasMensualesDifusionArt257"] }
  , { unidadId := "art-258", categoria := .regla_derrotable, resumen := "Regula inspección, sumario e intervención de SGC exigiendo autorización de autoridad para validez de actos y contratos.", funcionesAsociadas := ["actoSGCIntervenidaValidoArt258"] }
  , { unidadId := "art-259", categoria := .regla_mixta, resumen := "Tipifica cuatro sanciones a SGC incluida suspensión hasta por 6 meses, concurrencia de faltas y repetición por dolo o culpa grave.", funcionesAsociadas := ["SancionSGCArt259", "sancionSGCValidaArt259"] }
  , { unidadId := "art-260", categoria := .regla_determinista, resumen := "Establece amonestación, multa y destitución para administradores y miembros de órganos directivos de SGC.", funcionesAsociadas := ["SancionDirectivoSGCArt260", "sancionDirectivoSGCProcedenteArt260"] }
  , { unidadId := "art-261", categoria := .regla_determinista, resumen := "Regula suspensión SGC hasta 6 meses para subsanar, revocatoria por incumplimiento y cuenta separada para recaudación.", funcionesAsociadas := ["estadoSGCSuspendidaArt261"] }
  , { unidadId := "art-262", categoria := .regla_determinista, resumen := "Faculta a asociaciones o gremios acreditados de usuarios a solicitar mediación tarifaria.", funcionesAsociadas := ["legitimadoSolicitarMediacionTarifasArt262"] }
  , { unidadId := "art-263", categoria := .regla_derrotable, resumen := "Fija plazos improrrogables de prioridad: 12 meses para patentes/modelos y 6 meses para diseños/marcas.", funcionesAsociadas := ["TipoSolicitudPrioridadArt263", "plazoPrioridadMesesArt263", "prioridadEnPlazoArt263"] }
  , { unidadId := "art-264", categoria := .regla_determinista, resumen := "Fija plazos improrrogables para presentar declaración y copias certificadas de prioridad: 16 y 9 meses.", funcionesAsociadas := ["plazoDocumentacionPrioridadMesesArt264", "documentacionPrioridadEnPlazoArt264"] }
  , { unidadId := "art-265", categoria := .regla_determinista, resumen := "Sanciona el incumplimiento de plazos o documentos de prioridad con la pérdida de la prioridad invocada.", funcionesAsociadas := ["conservaPrioridadInvocadaArt265"] }
  , { unidadId := "art-266", categoria := .no_operativa, resumen := "Disposición declarativa sobre finalidad del sistema de patentes.", funcionesAsociadas := [] }
  , { unidadId := "art-267", categoria := .regla_determinista, resumen := "Exige novedad, nivel inventivo y aplicación industrial, y excluye los conocimientos tradicionales.", funcionesAsociadas := ["cumpleRequisitosGeneralesPatenteArt267"] }
  , { unidadId := "art-268", categoria := .regla_determinista, resumen := "Enumera diez supuestos que no se consideran invenciones (descubrimientos, genes naturales, software como tal, etc.).", funcionesAsociadas := ["ExclusionInvencionArt268", "esMateriaConsideradaInvencionArt268"] }
  , { unidadId := "art-269", categoria := .regla_determinista, resumen := "Define novedad por ausencia en el estado de la técnica, incluidas solicitudes anteriores en trámite.", funcionesAsociadas := ["invencionEsNuevaArt269"] }
  , { unidadId := "art-270", categoria := .regla_derrotable, resumen := "Fija período de gracia de 1 año para divulgaciones calificadas del inventor, abuso o ferias oficiales.", funcionesAsociadas := ["plazoGraciaDivulgacionAniosArt270", "divulgacionNoAfectaNovedadArt270"] }
  , { unidadId := "art-271", categoria := .estandar_abierto { unidadId := "art-271", conceptoIndeterminado := "No obviedad para persona del oficio normalmente versada y aporte técnico significativo", motivoAbstencion := "Valoración técnica cualitativa dependiente del estado de la técnica en cada especialidad y del criterio de experto medio.", autoridadInterprete := "Autoridad nacional competente en derechos intelectuales (SENADI)" }, resumen := "Estándar técnico abierto de nivel inventivo y aporte técnico significativo.", funcionesAsociadas := [] }
  , { unidadId := "art-272", categoria := .definicion, resumen := "Define susceptibilidad de aplicación industrial en cualquier actividad productiva incluidos servicios.", funcionesAsociadas := ["tieneAplicacionIndustrialArt272"] }
  , { unidadId := "art-273", categoria := .regla_derrotable, resumen := "Enumera invenciones no patentables (clonación, métodos médicos, plantas/animales, material genético no investigado en Ecuador).", funcionesAsociadas := ["CausalNoPatentabilidadArt273", "invencionEsPatentableArt273"] }
  , { unidadId := "art-274", categoria := .regla_determinista, resumen := "Prohíbe otorgar nueva patente a productos o procedimientos ya patentados por simple uso distinto.", funcionesAsociadas := ["patentePorNuevoUsoPermitidaArt274"] }
  , { unidadId := "art-275", categoria := .regla_derrotable, resumen := "Atribuye derecho a patente al inventor, exige aporte inventivo en coinventores y aplica regla del primer solicitante.", funcionesAsociadas := ["legitimoSolicitantePatenteArt275"] }
  , { unidadId := "art-276", categoria := .regla_derrotable, resumen := "Garantiza mínimo 40 % de titularidad y regalías a inventores en IES o IPI, con gastos asumidos por la institución.", funcionesAsociadas := ["minParticipacionInventorIESBpsArt276", "distribucionPatenteIESValidaArt276"] }
  , { unidadId := "art-277", categoria := .regla_derrotable, resumen := "Regula titularidad de invenciones bajo contrato (mínimo 25 % a inventores) y licencia gratuita si usó recursos del empleador.", funcionesAsociadas := ["TitularidadInvencionContratoArt277", "minParticipacionInventorContratoBpsArt277", "regimenInvencionLaboralArt277"] }
  , { unidadId := "art-278", categoria := .regla_determinista, resumen := "Reconoce derecho moral del inventor a ser mencionado en la patente o a oponerse a ello.", funcionesAsociadas := ["mencionInventorValidaArt278"] }
  , { unidadId := "art-279", categoria := .no_operativa, resumen := "Norma de remisión reglamentaria sobre contenido y requisitos de solicitud de patente.", funcionesAsociadas := [] }
  , { unidadId := "art-280", categoria := .regla_determinista, resumen := "Exige suficiencia descriptiva sin experimentación indebida y siete elementos obligatorios en la descripción.", funcionesAsociadas := ["ElementoDescripcionPatenteArt280", "descripcionPatenteCompletaArt280"] }
  , { unidadId := "art-281", categoria := .regla_derrotable, resumen := "Regula depósito de material biológico bajo Tratado de Budapest o institución autorizada hasta fecha de solicitud o prioridad.", funcionesAsociadas := ["depositoMaterialBiologicoValidoArt281"] }
  , { unidadId := "art-282", categoria := .regla_derrotable, resumen := "Exige declarar país, fuente y certificado/consentimiento de acceso a recursos genéticos o conocimientos tradicionales.", funcionesAsociadas := ["cumpleRequisitosAccesoGeneticoPatenteArt282"] }
  , { unidadId := "art-283", categoria := .regla_derrotable, resumen := "Regula claridad y sustento de reivindicaciones, incluyendo ensayos para grupos químico-farmacéuticos.", funcionesAsociadas := ["reivindicacionPatenteValidaArt283"] }
  , { unidadId := "art-284", categoria := .regla_determinista, resumen := "Regula síntesis técnica del resumen, indicación de DCI farmacéutica y exclusión de efecto interpretativo.", funcionesAsociadas := ["resumenPatenteValidoArt284"] }
  , { unidadId := "art-285", categoria := .regla_determinista, resumen := "Exige unidad de invención o único concepto inventivo en la solicitud de patente.", funcionesAsociadas := ["cumpleUnidadInvencionArt285"] }
  , { unidadId := "art-286", categoria := .regla_determinista, resumen := "Sanciona falsedad, omisión, oscuridad o complicación deliberada con rechazo o nulidad absoluta.", funcionesAsociadas := ["solicitudAfectadaPorVicioDeliberadoArt286"] }
  , { unidadId := "art-287", categoria := .regla_derrotable, resumen := "Permite modificar, dividir, fusionar o convertir solicitud antes de primera instancia sin ampliar divulgación.", funcionesAsociadas := ["modificacionSolicitudPatenteValidaArt287"] }
  , { unidadId := "art-288", categoria := .no_operativa, resumen := "Norma de remisión reglamentaria sobre examen, publicación y oposiciones de patentes.", funcionesAsociadas := [] }
  , { unidadId := "art-289", categoria := .regla_derrotable, resumen := "Dispone publicación y acceso público del expediente a los 18 meses desde solicitud/prioridad o antes tras examen de forma.", funcionesAsociadas := ["plazoPublicacionPatenteMesesArt289", "expedientePatentePublicableArt289"] }
  , { unidadId := "art-290", categoria := .regla_derrotable, resumen := "Mantiene reserva del expediente antes de publicación salvo consentimiento o invocación de derechos frente a tercero.", funcionesAsociadas := ["terceroPuedeConsultarExpedienteArt290"] }
  , { unidadId := "art-292", categoria := .regla_determinista, resumen := "Determina el alcance de protección de la patente por el tenor de las reivindicaciones.", funcionesAsociadas := ["alcanceProteccionPatenteArt292"] }
  , { unidadId := "art-293", categoria := .regla_determinista, resumen := "Establece derechos exclusivos de exclusión del titular sobre producto o procedimiento y su producto directo.", funcionesAsociadas := ["titularPatentePuedeImpedirArt293"] }
  , { unidadId := "art-294", categoria := .regla_derrotable, resumen := "Fija seis excepciones al derecho de patente incluyendo investigación académica y excepción regulatoria Bolar.", funcionesAsociadas := ["ExcepcionPatenteArt294", "actoAmparadoPorExcepcionPatenteArt294"] }
  , { unidadId := "art-295", categoria := .regla_derrotable, resumen := "Establece agotamiento internacional de patentes y regla sobre reproducción necesaria de material biológico.", funcionesAsociadas := ["agotamientoPatenteAplicaArt295"] }
  , { unidadId := "art-297", categoria := .regla_determinista, resumen := "Exige forma escrita e inscripción ante autoridad para perfeccionar transferencias de patentes o solicitudes.", funcionesAsociadas := ["transferenciaPatenteEficazArt297"] }
  , { unidadId := "art-298", categoria := .regla_derrotable, resumen := "Exige inscripción de licencias y autorización expresa del titular para sub-licencias de patente.", funcionesAsociadas := ["licenciaOSublicenciaPatenteValidaArt298"] }
  , { unidadId := "art-299", categoria := .regla_determinista, resumen := "Prohíbe inscribir contratos de patentes contrarios al Régimen Común o normas de competencia y competencia desleal.", funcionesAsociadas := ["contratoPatenteInscribibleArt299"] }
  , { unidadId := "art-300", categoria := .regla_determinista, resumen := "Obliga a inscribir cambios de datos del titular o apoderado bajo efecto de validez de notificaciones al registro.", funcionesAsociadas := ["notificacionPatenteValidaArt300"] }
  , { unidadId := "art-301", categoria := .regla_determinista, resumen := "Habilita modificación post-concesión únicamente para limitar reivindicaciones o corregir errores materiales.", funcionesAsociadas := ["modificacionPostConcesionPermitidaArt301"] }
  , { unidadId := "art-302", categoria := .regla_determinista, resumen := "Regula renuncia total o parcial a reivindicaciones con efectos desde su recepción por la autoridad.", funcionesAsociadas := ["renunciaPatenteEfectivaArt302"] }
  , { unidadId := "art-303", categoria := .regla_derrotable, resumen := "Lista doce causales de nulidad absoluta de patentes imprescriptibles y con efecto retroactivo.", funcionesAsociadas := ["CausalNulidadAbsolutaPatenteArt303", "procedeNulidadAbsolutaPatenteArt303"] }
  , { unidadId := "art-304", categoria := .regla_determinista, resumen := "Fija plazo de 5 años desde la concesión para declarar nulidad relativa de patente.", funcionesAsociadas := ["plazoNulidadRelativaPatenteAniosArt304", "nulidadRelativaPatenteEnPlazoArt304"] }
  , { unidadId := "art-305", categoria := .regla_determinista, resumen := "Fija prescripción de 5 años desde concesión o 2 años desde conocimiento de explotación para acción del titular legítimo.", funcionesAsociadas := ["accionAnulacionTitularLegitimoEnPlazoArt305"] }
  , { unidadId := "art-306", categoria := .regla_determinista, resumen := "Dispone notificación a partes en nulidad y facultad de requerir documentos de registro.", funcionesAsociadas := ["procedimientoNulidadNotificadoArt306"] }
  , { unidadId := "art-307", categoria := .regla_derrotable, resumen := "Fija término de 2 meses prorrogable por 2 meses adicionales para argumentos y pruebas en nulidad de patente.", funcionesAsociadas := ["presentacionPruebasNulidadEnPlazoArt307"] }
  , { unidadId := "art-308", categoria := .no_operativa, resumen := "Cláusula de reserva de acciones por daños y perjuicios.", funcionesAsociadas := [] }
  , { unidadId := "art-309", categoria := .regla_derrotable, resumen := "Exige tasas anuales de mantenimiento con plazo de gracia de 6 meses bajo caducidad de pleno derecho.", funcionesAsociadas := ["plazoGraciaAnualidadPatenteMesesArt309", "patenteVigentePorAnualidadArt309"] }
  , { unidadId := "art-310", categoria := .regla_derrotable, resumen := "Habilita licencia obligatoria tras 3 años de concesión o 4 de solicitud por falta de uso o suspensión > 1 año.", funcionesAsociadas := ["licenciaObligatoriaFaltaUsoProcedeArt310"] }
  , { unidadId := "art-311", categoria := .regla_determinista, resumen := "Exige notificación previa de 60 días al titular y fijación expresa de alcance y compensación económica.", funcionesAsociadas := ["plazoTrasladoLicenciaObligatoriaDiasArt311", "tramiteLicenciaObligatoriaCumplidoArt311"] }
  , { unidadId := "art-312", categoria := .regla_determinista, resumen := "Permite modificar condiciones de licencia obligatoria ante nuevos hechos como licencias más favorables.", funcionesAsociadas := ["procedeModificacionLicenciaObligatoriaArt312"] }
  , { unidadId := "art-313", categoria := .regla_derrotable, resumen := "Impone obligación de explotar dentro de 3 años desde concesión de licencia obligatoria bajo pena de revocatoria.", funcionesAsociadas := ["plazoExplotacionLicenciatarioAniosArt313", "licenciaObligatoriaRevocablePorInaccionArt313"] }
  , { unidadId := "art-314", categoria := .regla_determinista, resumen := "Faculta uso público no comercial o licencia obligatoria por interés público, emergencia o seguridad nacional.", funcionesAsociadas := ["usoPublicoEmergenciaAutorizadoArt314"] }
  , { unidadId := "art-315", categoria := .regla_determinista, resumen := "Habilita licencia obligatoria por prácticas anticompetitivas o abuso de posición dominante declarados.", funcionesAsociadas := ["licenciaPorAnticompetitivaProcedeArt315"] }
  , { unidadId := "art-316", categoria := .regla_determinista, resumen := "Regula licencia obligatoria por dependencia de segunda patente con avance técnico-económico y licencia cruzada.", funcionesAsociadas := ["licenciaPatenteDependienteProcedeArt316"] }
  , { unidadId := "art-317", categoria := .regla_determinista, resumen := "Regula licencia obligatoria recíproca para explotación de variedad vegetal protegida dependiente de patente.", funcionesAsociadas := ["licenciaDependenciaVariedadVegetalProcedeArt317"] }
  , { unidadId := "art-318", categoria := .regla_derrotable, resumen := "Regula licencia obligatoria por falta de acuerdo entre cotitulares tras 6 meses de concesión o 1 año de solicitud.", funcionesAsociadas := ["licenciaFaltaAcuerdoCotitularesProcedeArt318"] }
  , { unidadId := "art-319", categoria := .regla_derrotable, resumen := "Fija 7 condiciones de licencias obligatorias: 4 meses negociación, 30 días acuerdo remuneración y límite a semiconductores.", funcionesAsociadas := ["condicionesGeneralesLicenciaObligatoriaArt319"] }
  , { unidadId := "art-320", categoria := .regla_determinista, resumen := "Dispone que la impugnación de licencia obligatoria o uso público no suspende explotación ni plazos.", funcionesAsociadas := ["impugnacionSuspendeLicenciaObligatoriaArt320"] }
  , { unidadId := "art-321", categoria := .regla_determinista, resumen := "Define objeto patentable como modelo de utilidad por nueva forma o disposición con efecto o ventaja técnica.", funcionesAsociadas := ["objetoAptoModeloUtilidadArt321"] }
  , { unidadId := "art-322", categoria := .regla_determinista, resumen := "Excluye procedimientos, materias no patentables y objetos puramente estéticos de los modelos de utilidad.", funcionesAsociadas := ["excluidoDeModeloUtilidadArt322"] }
  , { unidadId := "art-323", categoria := .regla_determinista, resumen := "Permite convertir solicitud de modelo de utilidad en patente de invención o diseño industrial.", funcionesAsociadas := ["conversionModeloUtilidadPermitidaArt323"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_coesc_b3_derecho_conexo_nunca_menoscaba_autor_art221 :
    ∀ (favoreceAutor : Bool),
      proteccionConexoValidaArt221 true favoreceAutor = false := by
  intro favoreceAutor
  cases favoreceAutor <;> rfl

theorem thm_coesc_b3_plazos_proteccion_conexos_art227_art236_art237 :
    (∀ (a : Anios), a.valor > 70 → derechoArtistaVigenteArt227 a = false) ∧
    (∀ (a : Anios), a.valor > 50 → derechoRadiodifusionVigenteArt236 a = false) ∧
    (∀ (a : Anios), a.valor > 5 → meraFotografiaVigenteArt237 a = false) := by
  refine ⟨?_, ?_, ?_⟩
  · intro a ha
    unfold derechoArtistaVigenteArt227 plazoProteccionArtistaAniosArt227
    simp only [decide_eq_false_iff_not]
    omega
  · intro a ha
    unfold derechoRadiodifusionVigenteArt236 plazoProteccionRadiodifusionAniosArt236
    simp only [decide_eq_false_iff_not]
    omega
  · intro a ha
    unfold meraFotografiaVigenteArt237 plazoProteccionMeraFotografiaAniosArt237
    simp only [decide_eq_false_iff_not]
    omega

theorem thm_coesc_b3_sgc_distribucion_minima_50_por_ciento_art246 :
    ∀ (gastos fomento asistencial distribucion : PuntosBase) (anios : Anios)
      (autExcep dictamen pjur : Bool),
      distribucion.valor < 5000 →
      distribucionRecaudacionSGCValidaArt246 gastos fomento asistencial distribucion
        anios autExcep dictamen pjur = false := by
  intro gastos fomento asistencial distribucion anios autExcep dictamen pjur hdist
  unfold distribucionRecaudacionSGCValidaArt246 minDistribucionTitularesBpsArt246
  have hfalse : decide (distribucion.valor ≥ 5000) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  by_cases han : anios.valor ≤ aniosGraciaSGCExistenciaArt246.valor
  · simp [han, hfalse]
  · simp [han, hfalse]

theorem thm_coesc_b3_prioridad_improrrogable_art263 :
    ∀ (t : TipoSolicitudPrioridadArt263) (m : Meses) (sinPrev : Bool),
      m.valor > (plazoPrioridadMesesArt263 t).valor →
      prioridadEnPlazoArt263 t m sinPrev = false := by
  intro t m sinPrev hm
  unfold prioridadEnPlazoArt263
  have hfalse : decide (m.valor ≤ (plazoPrioridadMesesArt263 t).valor) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  cases sinPrev <;> simp [hfalse]

theorem thm_coesc_b3_patentes_no_patentables_siempre_excluidas_art273 :
    ∀ (c : CausalNoPatentabilidadArt273),
      invencionEsPatentableArt273 (some c) = false := by
  intro c
  rfl

theorem thm_coesc_b3_regalia_inventor_ies_minimo_40_por_ciento_art276 :
    ∀ (pct : PuntosBase) (anuencia gastos : Bool),
      pct.valor < 4000 →
      distribucionPatenteIESValidaArt276 pct anuencia gastos = false := by
  intro pct anuencia gastos hpct
  unfold distribucionPatenteIESValidaArt276 minParticipacionInventorIESBpsArt276
  have hfalse : decide (pct.valor ≥ 4000) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hfalse]

theorem thm_coesc_b3_licencia_obligatoria_semiconductores_restringida_art319 :
    ∀ (neg : Meses) (remDias : Dias) (noExcl transfEmp mercInt : Bool),
      condicionesGeneralesLicenciaObligatoriaArt319 neg remDias noExcl transfEmp mercInt
        true false false = false := by
  intro neg remDias noExcl transfEmp mercInt
  unfold condicionesGeneralesLicenciaObligatoriaArt319
  simp

theorem thm_coesc_b3_impugnacion_licencia_obligatoria_no_suspende_art320 :
    ∀ (impugnada : Bool),
      impugnacionSuspendeLicenciaObligatoriaArt320 impugnada = false := by
  intro impugnada
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    -- Art. 217 fronteras 3, 5, 7 y 1 años
    procedeLicenciaObligatoriaAutorArt217 .practicaAnticompetitivaOAbusoDominante true ⟨0⟩ true = true ∧
    procedeLicenciaObligatoriaAutorArt217 .obraMusicalSinNuevaAutorizacionDisponible true ⟨0⟩ true = false ∧
    procedeLicenciaObligatoriaAutorArt217 .obraMusicalSinNuevaAutorizacionDisponible false ⟨0⟩ true = true ∧
    procedeLicenciaObligatoriaAutorArt217 .obraNoTraducidaYNoDisponible false ⟨0⟩ false = true ∧
    procedeLicenciaObligatoriaAutorArt217 (.obraLiterariaOArtisticaNoDisponible .cientificaOTecnologica) false ⟨2⟩ false = false ∧
    procedeLicenciaObligatoriaAutorArt217 (.obraLiterariaOArtisticaNoDisponible .cientificaOTecnologica) false ⟨3⟩ false = true ∧
    procedeLicenciaObligatoriaAutorArt217 (.obraLiterariaOArtisticaNoDisponible .cientificaOTecnologica) false ⟨4⟩ false = true ∧
    procedeLicenciaObligatoriaAutorArt217 (.obraLiterariaOArtisticaNoDisponible .contenidoGeneral) false ⟨4⟩ false = false ∧
    procedeLicenciaObligatoriaAutorArt217 (.obraLiterariaOArtisticaNoDisponible .contenidoGeneral) false ⟨5⟩ false = true ∧
    procedeLicenciaObligatoriaAutorArt217 (.obraLiterariaOArtisticaNoDisponible .contenidoGeneral) false ⟨6⟩ false = true ∧
    procedeLicenciaObligatoriaAutorArt217 (.obraLiterariaOArtisticaNoDisponible .novelaPoeticaOLibroArte) false ⟨6⟩ false = false ∧
    procedeLicenciaObligatoriaAutorArt217 (.obraLiterariaOArtisticaNoDisponible .novelaPoeticaOLibroArte) false ⟨7⟩ false = true ∧
    procedeLicenciaObligatoriaAutorArt217 (.obraLiterariaOArtisticaNoDisponible .novelaPoeticaOLibroArte) false ⟨8⟩ false = true ∧
    procedeLicenciaObligatoriaAutorArt217 .obraAudiovisualNoDisponible false ⟨0⟩ false = false ∧
    procedeLicenciaObligatoriaAutorArt217 .obraAudiovisualNoDisponible false ⟨1⟩ false = true ∧
    procedeLicenciaObligatoriaAutorArt217 .obraAudiovisualNoDisponible false ⟨2⟩ false = true ∧
    licenciaObligatoriaAutorValidaArt218 true true true true true true true false = true ∧
    licenciaObligatoriaAutorValidaArt218 true true true true true false true false = false ∧
    pagoLicenciaObligatoriaCumplidoArt219 true false true true = true ∧
    pagoLicenciaObligatoriaCumplidoArt219 true false false true = false ∧
    exentoOtrasMedidasPorLicenciaArt220 true true true = true ∧
    exentoOtrasMedidasPorLicenciaArt220 true true false = false ∧
    proteccionConexoValidaArt221 false true = true ∧
    proteccionConexoValidaArt221 true true = false ∧
    ejercicioDerechoMoralArtistaValidoArt223 .identificacionComoArtista false false false false false = true ∧
    ejercicioDerechoMoralArtistaValidoArt223 .oposicionADistorsionOMutilacion false true true true true = true ∧
    ejercicioDerechoMoralArtistaValidoArt223 .oposicionADistorsionOMutilacion false true true true false = false ∧
    autorizacionArtistaRequeridaArt224 false true false false = false ∧
    autorizacionArtistaRequeridaArt224 true false true false = false ∧
    autorizacionArtistaRequeridaArt224 true false true true = true ∧
    remuneracionEquitativaArtistaProcedeArt225 true true false = true ∧
    remuneracionEquitativaArtistaProcedeArt225 false true false = false ∧
    representanteEjecucionColectivaValidoArt226 false false false true = true ∧
    representanteEjecucionColectivaValidoArt226 false false true false = false := by
  decide

example :
    -- Arts. 227–237 fronteras 70, 50, 5 años
    derechoArtistaVigenteArt227 ⟨69⟩ = true ∧
    derechoArtistaVigenteArt227 ⟨70⟩ = true ∧
    derechoArtistaVigenteArt227 ⟨71⟩ = false ∧
    productorFonogramaPuedeImpedirArt228 .reproduccionDirectaOIndirecta false = true ∧
    productorFonogramaPuedeImpedirArt228 .distribucionAlPublico true = false ∧
    agotamientoFonogramaAplicaArt229 true false = true ∧
    agotamientoFonogramaAplicaArt229 true true = false ∧
    licenciatarioFonogramaLegitimadoArt230 true true false = true ∧
    licenciatarioFonogramaLegitimadoArt230 true true true = false ∧
    derechoFonogramaVigenteArt231 ⟨69⟩ ⟨69⟩ ⟨70⟩ true = true ∧
    derechoFonogramaVigenteArt231 ⟨70⟩ ⟨70⟩ ⟨70⟩ true = true ∧
    derechoFonogramaVigenteArt231 ⟨70⟩ ⟨71⟩ ⟨70⟩ true = false ∧
    derechoFonogramaVigenteArt231 ⟨71⟩ ⟨10⟩ ⟨70⟩ true = true ∧
    derechoFonogramaVigenteArt231 ⟨71⟩ ⟨10⟩ ⟨71⟩ true = false ∧
    radiodifusionPuedeImpedirArt232 .comunicacionPublicaConPagoAdmision false true = true ∧
    radiodifusionPuedeImpedirArt232 .comunicacionPublicaConPagoAdmision false false = false ∧
    esEmisionSatelitalProtegidaArt233 true false = true ∧
    esEmisionSatelitalProtegidaArt233 false false = false ∧
    actoSobreSenalSatelitalLicitoArt234 false true false false = false ∧
    actoSobreSenalSatelitalLicitoArt234 true true false false = true ∧
    aplicaProteccionRadiodifusionCableArt235 true = true ∧
    aplicaProteccionRadiodifusionCableArt235 false = false ∧
    derechoRadiodifusionVigenteArt236 ⟨49⟩ = true ∧
    derechoRadiodifusionVigenteArt236 ⟨50⟩ = true ∧
    derechoRadiodifusionVigenteArt236 ⟨51⟩ = false ∧
    meraFotografiaVigenteArt237 ⟨4⟩ = true ∧
    meraFotografiaVigenteArt237 ⟨5⟩ = true ∧
    meraFotografiaVigenteArt237 ⟨6⟩ = false := by
  decide

example :
    -- Arts. 238–245 fronteras 50 socios, 12 meses, 4 años, 2 periodos, 5 días, 4 consang, 2 afinidad
    esObjetoSociedadGestionColectivaArt238 true true = true ∧
    esObjetoSociedadGestionColectivaArt238 false true = false ∧
    sgcLegitimadaParaObservanciaArt239 true true true = true ∧
    sgcLegitimadaParaObservanciaArt239 true false true = false ∧
    sgcDebeAdmitirSocioArt240 true true = true ∧
    sgcDebeAdmitirSocioArt240 true false = false ∧
    titularPuedeEjercerDirectamenteArt241 true true = true ∧
    titularPuedeEjercerDirectamenteArt241 true false = false ∧
    sgcHabilitadaParaOperarArt242 true true = true ∧
    sgcHabilitadaParaOperarArt242 false true = false ∧
    requisitosConstitucionSGCArt243 true 49 true = false ∧
    requisitosConstitucionSGCArt243 true 50 true = true ∧
    requisitosConstitucionSGCArt243 true 51 true = true ∧
    requisitosAutorizacionSGCArt244 true true true true true = true ∧
    requisitosAutorizacionSGCArt244 true true false true true = false ∧
    miembroOrganoSGCElegibleArt245 true ⟨11⟩ true true ⟨4⟩ 2 = false ∧
    miembroOrganoSGCElegibleArt245 true ⟨12⟩ true true ⟨4⟩ 2 = true ∧
    miembroOrganoSGCElegibleArt245 true ⟨13⟩ true true ⟨4⟩ 2 = true ∧
    miembroOrganoSGCElegibleArt245 true ⟨12⟩ true true ⟨3⟩ 2 = true ∧
    miembroOrganoSGCElegibleArt245 true ⟨12⟩ true true ⟨5⟩ 2 = false ∧
    miembroOrganoSGCElegibleArt245 true ⟨12⟩ true true ⟨4⟩ 1 = true ∧
    miembroOrganoSGCElegibleArt245 true ⟨12⟩ true true ⟨4⟩ 3 = false ∧
    contratacionYAuditoriaSGCValidaArt245 ⟨4⟩ false false 0 0 false = true ∧
    contratacionYAuditoriaSGCValidaArt245 ⟨5⟩ false false 0 0 false = true ∧
    contratacionYAuditoriaSGCValidaArt245 ⟨6⟩ false false 0 0 false = false ∧
    contratacionYAuditoriaSGCValidaArt245 ⟨5⟩ false false 3 0 false = false ∧
    contratacionYAuditoriaSGCValidaArt245 ⟨5⟩ false false 4 0 false = false ∧
    contratacionYAuditoriaSGCValidaArt245 ⟨5⟩ false false 5 0 false = true ∧
    contratacionYAuditoriaSGCValidaArt245 ⟨5⟩ false false 0 1 false = false ∧
    contratacionYAuditoriaSGCValidaArt245 ⟨5⟩ false false 0 2 false = false ∧
    contratacionYAuditoriaSGCValidaArt245 ⟨5⟩ false false 0 3 false = true := by
  decide

example :
    -- Art. 246 fronteras 3000, 3500, 1000, 500, 5000 bps y 3 años
    distribucionRecaudacionSGCValidaArt246 ⟨3000⟩ ⟨1000⟩ ⟨1000⟩ ⟨5000⟩ ⟨4⟩ false false false = true ∧
    distribucionRecaudacionSGCValidaArt246 ⟨2999⟩ ⟨1000⟩ ⟨1000⟩ ⟨5001⟩ ⟨4⟩ false false false = true ∧
    distribucionRecaudacionSGCValidaArt246 ⟨3001⟩ ⟨999⟩ ⟨1000⟩ ⟨5000⟩ ⟨4⟩ false false false = false ∧
    distribucionRecaudacionSGCValidaArt246 ⟨3499⟩ ⟨501⟩ ⟨1000⟩ ⟨5000⟩ ⟨4⟩ true true false = true ∧
    distribucionRecaudacionSGCValidaArt246 ⟨3500⟩ ⟨500⟩ ⟨1000⟩ ⟨5000⟩ ⟨4⟩ true true false = true ∧
    distribucionRecaudacionSGCValidaArt246 ⟨3501⟩ ⟨499⟩ ⟨1000⟩ ⟨5000⟩ ⟨4⟩ true true false = false ∧
    distribucionRecaudacionSGCValidaArt246 ⟨2999⟩ ⟨1001⟩ ⟨1000⟩ ⟨5000⟩ ⟨4⟩ false false false = false ∧
    distribucionRecaudacionSGCValidaArt246 ⟨3000⟩ ⟨1000⟩ ⟨999⟩ ⟨5001⟩ ⟨4⟩ false false false = true ∧
    distribucionRecaudacionSGCValidaArt246 ⟨3000⟩ ⟨999⟩ ⟨1001⟩ ⟨5000⟩ ⟨4⟩ false false false = false ∧
    distribucionRecaudacionSGCValidaArt246 ⟨3000⟩ ⟨1000⟩ ⟨500⟩ ⟨5500⟩ ⟨4⟩ false false false = true ∧
    distribucionRecaudacionSGCValidaArt246 ⟨3000⟩ ⟨1000⟩ ⟨501⟩ ⟨5499⟩ ⟨4⟩ false false false = true ∧
    distribucionRecaudacionSGCValidaArt246 ⟨3000⟩ ⟨1000⟩ ⟨499⟩ ⟨5501⟩ ⟨4⟩ false false false = false ∧
    distribucionRecaudacionSGCValidaArt246 ⟨5000⟩ ⟨0⟩ ⟨0⟩ ⟨5000⟩ ⟨2⟩ false false false = true ∧
    distribucionRecaudacionSGCValidaArt246 ⟨5000⟩ ⟨0⟩ ⟨0⟩ ⟨5000⟩ ⟨3⟩ false false false = true ∧
    distribucionRecaudacionSGCValidaArt246 ⟨5000⟩ ⟨0⟩ ⟨0⟩ ⟨5000⟩ ⟨4⟩ false false false = false ∧
    distribucionRecaudacionSGCValidaArt246 ⟨3000⟩ ⟨1000⟩ ⟨0⟩ ⟨6000⟩ ⟨4⟩ false false true = true ∧
    -- Arts. 247–262
    instrumentoSGCEficazFrenteTercerosArt247 true = true ∧
    instrumentoSGCEficazFrenteTercerosArt247 false = false ∧
    declaracionJuramentadaSGCAlDiaArt248 true ⟨1⟩ = true ∧
    declaracionJuramentadaSGCAlDiaArt248 true ⟨2⟩ = true ∧
    declaracionJuramentadaSGCAlDiaArt248 true ⟨3⟩ = false ∧
    obligacionesPeriodicasSGCCumplidasArt249 ⟨11⟩ ⟨5⟩ true = true ∧
    obligacionesPeriodicasSGCCumplidasArt249 ⟨12⟩ ⟨6⟩ true = true ∧
    obligacionesPeriodicasSGCCumplidasArt249 ⟨13⟩ ⟨6⟩ true = false ∧
    obligacionesPeriodicasSGCCumplidasArt249 ⟨12⟩ ⟨7⟩ true = false ∧
    baseDatosPublicaSGCCompletaArt250 true true true true true true = true ∧
    baseDatosPublicaSGCCompletaArt250 true true true true false true = false ∧
    interesadoPuedeAcogerseTarifaGremialArt252 true true = true ∧
    interesadoPuedeAcogerseTarifaGremialArt252 true false = false ∧
    requiereEntidadRecaudadoraUnicaArt253 1 = false ∧
    requiereEntidadRecaudadoraUnicaArt253 2 = true ∧
    requiereEntidadRecaudadoraUnicaArt253 3 = true := by
  decide

example :
    -- Arts. 254–270
    suministroInfoRepartoValidoArt254 true true true = true ∧
    suministroInfoRepartoValidoArt254 true false true = false ∧
    pagoYCalendarioSGCEnPlazoArt255 ⟨5⟩ false ⟨2⟩ = true ∧
    pagoYCalendarioSGCEnPlazoArt255 ⟨6⟩ false ⟨3⟩ = true ∧
    pagoYCalendarioSGCEnPlazoArt255 ⟨7⟩ false ⟨3⟩ = false ∧
    pagoYCalendarioSGCEnPlazoArt255 ⟨6⟩ false ⟨0⟩ = false ∧
    pagoYCalendarioSGCEnPlazoArt255 ⟨6⟩ false ⟨1⟩ = true ∧
    pagoYCalendarioSGCEnPlazoArt255 ⟨6⟩ false ⟨4⟩ = false ∧
    calculoIndemnizacionRecargoArt256 ⟨10000⟩ = ⟨15000⟩ ∧
    accionRecargoSGCEnPlazoArt256 true ⟨1⟩ = true ∧
    accionRecargoSGCEnPlazoArt256 true ⟨2⟩ = true ∧
    accionRecargoSGCEnPlazoArt256 true ⟨3⟩ = false ∧
    cumplePlanillasMensualesDifusionArt257 true true true = true ∧
    cumplePlanillasMensualesDifusionArt257 true true false = false ∧
    actoSGCIntervenidaValidoArt258 true true = true ∧
    actoSGCIntervenidaValidoArt258 true false = false ∧
    sancionSGCValidaArt259 true (.suspensionAutorizacion ⟨5⟩) = true ∧
    sancionSGCValidaArt259 true (.suspensionAutorizacion ⟨6⟩) = true ∧
    sancionSGCValidaArt259 true (.suspensionAutorizacion ⟨7⟩) = false ∧
    sancionDirectivoSGCProcedenteArt260 .destitucionCargo true = true ∧
    sancionDirectivoSGCProcedenteArt260 .multa false = false ∧
    estadoSGCSuspendidaArt261 ⟨5⟩ true true = true ∧
    estadoSGCSuspendidaArt261 ⟨6⟩ true true = true ∧
    estadoSGCSuspendidaArt261 ⟨7⟩ true true = false ∧
    legitimadoSolicitarMediacionTarifasArt262 true true true = true ∧
    legitimadoSolicitarMediacionTarifasArt262 true false true = false ∧
    -- Arts. 263–265 fronteras 12, 6, 16, 9 meses
    prioridadEnPlazoArt263 .patenteInvencion ⟨11⟩ true = true ∧
    prioridadEnPlazoArt263 .patenteInvencion ⟨12⟩ true = true ∧
    prioridadEnPlazoArt263 .patenteInvencion ⟨13⟩ true = false ∧
    prioridadEnPlazoArt263 .marca ⟨5⟩ true = true ∧
    prioridadEnPlazoArt263 .marca ⟨6⟩ true = true ∧
    prioridadEnPlazoArt263 .marca ⟨7⟩ true = false ∧
    documentacionPrioridadEnPlazoArt264 .modeloUtilidad ⟨15⟩ true = true ∧
    documentacionPrioridadEnPlazoArt264 .modeloUtilidad ⟨16⟩ true = true ∧
    documentacionPrioridadEnPlazoArt264 .modeloUtilidad ⟨17⟩ true = false ∧
    documentacionPrioridadEnPlazoArt264 .disenoIndustrial ⟨8⟩ true = true ∧
    documentacionPrioridadEnPlazoArt264 .disenoIndustrial ⟨9⟩ true = true ∧
    documentacionPrioridadEnPlazoArt264 .disenoIndustrial ⟨10⟩ true = false ∧
    conservaPrioridadInvocadaArt265 true true = true ∧
    conservaPrioridadInvocadaArt265 true false = false := by
  decide

example :
    -- Arts. 267–300
    cumpleRequisitosGeneralesPatenteArt267 true true true true false = true ∧
    cumpleRequisitosGeneralesPatenteArt267 true true true true true = false ∧
    esMateriaConsideradaInvencionArt268 none = true ∧
    esMateriaConsideradaInvencionArt268 (some .softwareComoTal) = false ∧
    invencionEsNuevaArt269 false false = true ∧
    invencionEsNuevaArt269 true false = false ∧
    divulgacionNoAfectaNovedadArt270 ⟨0⟩ true true = true ∧
    divulgacionNoAfectaNovedadArt270 ⟨1⟩ true true = true ∧
    divulgacionNoAfectaNovedadArt270 ⟨2⟩ true true = false ∧
    tieneAplicacionIndustrialArt272 true = true ∧
    tieneAplicacionIndustrialArt272 false = false ∧
    invencionEsPatentableArt273 none = true ∧
    invencionEsPatentableArt273 (some .clonacionHumana) = false ∧
    patentePorNuevoUsoPermitidaArt274 true true = false ∧
    patentePorNuevoUsoPermitidaArt274 false true = true ∧
    legitimoSolicitantePatenteArt275 true true = true ∧
    legitimoSolicitantePatenteArt275 false true = false ∧
    distribucionPatenteIESValidaArt276 ⟨3999⟩ true true = false ∧
    distribucionPatenteIESValidaArt276 ⟨4000⟩ true true = true ∧
    distribucionPatenteIESValidaArt276 ⟨4001⟩ true true = true ∧
    regimenInvencionLaboralArt277 true true false ⟨2499⟩ = .invalidaPorFaltaParticipacionDirecta ∧
    regimenInvencionLaboralArt277 true true false ⟨2500⟩ = .empleadorConRegaliaMinimaInventor ∧
    regimenInvencionLaboralArt277 true true false ⟨2501⟩ = .empleadorConRegaliaMinimaInventor ∧
    regimenInvencionLaboralArt277 true false true ⟨0⟩ = .empleadoConLicenciaGratuitaEmpleador ∧
    regimenInvencionLaboralArt277 true false false ⟨0⟩ = .empleadoExclusivo ∧
    mencionInventorValidaArt278 true false = true ∧
    mencionInventorValidaArt278 true true = false ∧
    descripcionPatenteCompletaArt280
      [ .sectorTecnologico, .tecnologiaAnteriorConocida, .problemaTecnicoYSolucion
      , .resenaDibujos, .mejorManeraEjecucion, .indicacionAplicacionIndustrial
      , .posesionFechaSolicitud ] = true ∧
    descripcionPatenteCompletaArt280 [.sectorTecnologico] = false ∧
    depositoMaterialBiologicoValidoArt281 true true true = true ∧
    depositoMaterialBiologicoValidoArt281 true false true = false ∧
    cumpleRequisitosAccesoGeneticoPatenteArt282 true true true = true ∧
    cumpleRequisitosAccesoGeneticoPatenteArt282 true true false = false ∧
    reivindicacionPatenteValidaArt283 true true true true = true ∧
    reivindicacionPatenteValidaArt283 true true true false = false ∧
    resumenPatenteValidoArt284 true true true false = true ∧
    resumenPatenteValidoArt284 true true false false = false ∧
    cumpleUnidadInvencionArt285 true = true ∧
    cumpleUnidadInvencionArt285 false = false ∧
    solicitudAfectadaPorVicioDeliberadoArt286 true false true = true ∧
    solicitudAfectadaPorVicioDeliberadoArt286 false false true = false := by
  decide

example :
    -- Arts. 287–323 fronteras 18, 5, 2, 6, 3, 4, 1, 60, 30
    modificacionSolicitudPatenteValidaArt287 true false = true ∧
    modificacionSolicitudPatenteValidaArt287 true true = false ∧
    expedientePatentePublicableArt289 ⟨17⟩ false = false ∧
    expedientePatentePublicableArt289 ⟨18⟩ false = true ∧
    expedientePatentePublicableArt289 ⟨19⟩ false = true ∧
    terceroPuedeConsultarExpedienteArt290 false false true = true ∧
    terceroPuedeConsultarExpedienteArt290 false false false = false ∧
    alcanceProteccionPatenteArt292 true = true ∧
    alcanceProteccionPatenteArt292 false = false ∧
    titularPatentePuedeImpedirArt293 true false false = true ∧
    titularPatentePuedeImpedirArt293 true false true = false ∧
    actoAmparadoPorExcepcionPatenteArt294 .aprobacionRegulatoriaOVentaPostExpiracion false false true = true ∧
    actoAmparadoPorExcepcionPatenteArt294 .aprobacionRegulatoriaOVentaPostExpiracion false false false = false ∧
    agotamientoPatenteAplicaArt295 true true true false = true ∧
    agotamientoPatenteAplicaArt295 true true true true = false ∧
    transferenciaPatenteEficazArt297 true true = true ∧
    transferenciaPatenteEficazArt297 false true = false ∧
    licenciaOSublicenciaPatenteValidaArt298 true true true = true ∧
    licenciaOSublicenciaPatenteValidaArt298 true true false = false ∧
    contratoPatenteInscribibleArt299 true true = true ∧
    contratoPatenteInscribibleArt299 true false = false ∧
    notificacionPatenteValidaArt300 false true = true ∧
    notificacionPatenteValidaArt300 false false = false ∧
    modificacionPostConcesionPermitidaArt301 true false = true ∧
    modificacionPostConcesionPermitidaArt301 false false = false ∧
    renunciaPatenteEfectivaArt302 true = true ∧
    renunciaPatenteEfectivaArt302 false = false ∧
    procedeNulidadAbsolutaPatenteArt303 (some .contravencionArt282) true = true ∧
    procedeNulidadAbsolutaPatenteArt303 none true = false ∧
    nulidadRelativaPatenteEnPlazoArt304 ⟨4⟩ = true ∧
    nulidadRelativaPatenteEnPlazoArt304 ⟨5⟩ = true ∧
    nulidadRelativaPatenteEnPlazoArt304 ⟨6⟩ = false ∧
    accionAnulacionTitularLegitimoEnPlazoArt305 true ⟨4⟩ ⟨1⟩ = true ∧
    accionAnulacionTitularLegitimoEnPlazoArt305 true ⟨5⟩ ⟨2⟩ = true ∧
    accionAnulacionTitularLegitimoEnPlazoArt305 true ⟨6⟩ ⟨2⟩ = false ∧
    accionAnulacionTitularLegitimoEnPlazoArt305 true ⟨5⟩ ⟨3⟩ = false ∧
    procedimientoNulidadNotificadoArt306 true = true ∧
    procedimientoNulidadNotificadoArt306 false = false ∧
    presentacionPruebasNulidadEnPlazoArt307 ⟨1⟩ false = true ∧
    presentacionPruebasNulidadEnPlazoArt307 ⟨2⟩ false = true ∧
    presentacionPruebasNulidadEnPlazoArt307 ⟨3⟩ false = false ∧
    presentacionPruebasNulidadEnPlazoArt307 ⟨3⟩ true = true ∧
    presentacionPruebasNulidadEnPlazoArt307 ⟨4⟩ true = true ∧
    presentacionPruebasNulidadEnPlazoArt307 ⟨5⟩ true = false ∧
    patenteVigentePorAnualidadArt309 false ⟨5⟩ true = true ∧
    patenteVigentePorAnualidadArt309 false ⟨6⟩ true = true ∧
    patenteVigentePorAnualidadArt309 false ⟨7⟩ true = false := by
  decide

example :
    -- Arts. 310–323
    licenciaObligatoriaFaltaUsoProcedeArt310 ⟨2⟩ ⟨4⟩ true ⟨0⟩ false = false ∧
    licenciaObligatoriaFaltaUsoProcedeArt310 ⟨3⟩ ⟨3⟩ true ⟨0⟩ false = false ∧
    licenciaObligatoriaFaltaUsoProcedeArt310 ⟨3⟩ ⟨4⟩ true ⟨0⟩ false = true ∧
    licenciaObligatoriaFaltaUsoProcedeArt310 ⟨4⟩ ⟨5⟩ false ⟨1⟩ false = false ∧
    licenciaObligatoriaFaltaUsoProcedeArt310 ⟨4⟩ ⟨5⟩ false ⟨2⟩ false = true ∧
    tramiteLicenciaObligatoriaCumplidoArt311 true ⟨59⟩ true = false ∧
    tramiteLicenciaObligatoriaCumplidoArt311 true ⟨60⟩ true = true ∧
    tramiteLicenciaObligatoriaCumplidoArt311 true ⟨61⟩ true = true ∧
    procedeModificacionLicenciaObligatoriaArt312 true true = true ∧
    procedeModificacionLicenciaObligatoriaArt312 true false = false ∧
    licenciaObligatoriaRevocablePorInaccionArt313 ⟨2⟩ true true = false ∧
    licenciaObligatoriaRevocablePorInaccionArt313 ⟨3⟩ true true = false ∧
    licenciaObligatoriaRevocablePorInaccionArt313 ⟨4⟩ true true = true ∧
    usoPublicoEmergenciaAutorizadoArt314 true true true = true ∧
    usoPublicoEmergenciaAutorizadoArt314 true false true = false ∧
    licenciaPorAnticompetitivaProcedeArt315 true true = true ∧
    licenciaPorAnticompetitivaProcedeArt315 true false = false ∧
    licenciaPatenteDependienteProcedeArt316 true true true true = true ∧
    licenciaPatenteDependienteProcedeArt316 true true false true = false ∧
    licenciaDependenciaVariedadVegetalProcedeArt317 true true true = true ∧
    licenciaDependenciaVariedadVegetalProcedeArt317 true false true = false ∧
    licenciaFaltaAcuerdoCotitularesProcedeArt318 ⟨5⟩ ⟨0⟩ true true = false ∧
    licenciaFaltaAcuerdoCotitularesProcedeArt318 ⟨6⟩ ⟨0⟩ true true = true ∧
    licenciaFaltaAcuerdoCotitularesProcedeArt318 ⟨7⟩ ⟨0⟩ true true = true ∧
    licenciaFaltaAcuerdoCotitularesProcedeArt318 ⟨0⟩ ⟨1⟩ true true = true ∧
    licenciaFaltaAcuerdoCotitularesProcedeArt318 ⟨0⟩ ⟨2⟩ true true = true ∧
    condicionesGeneralesLicenciaObligatoriaArt319 ⟨3⟩ ⟨30⟩ true true true false false false = false ∧
    condicionesGeneralesLicenciaObligatoriaArt319 ⟨4⟩ ⟨29⟩ true true true false false false = false ∧
    condicionesGeneralesLicenciaObligatoriaArt319 ⟨4⟩ ⟨30⟩ true true true false false false = true ∧
    condicionesGeneralesLicenciaObligatoriaArt319 ⟨5⟩ ⟨31⟩ true true true false false false = true ∧
    impugnacionSuspendeLicenciaObligatoriaArt320 true = false ∧
    objetoAptoModeloUtilidadArt321 true true = true ∧
    objetoAptoModeloUtilidadArt321 true false = false ∧
    excluidoDeModeloUtilidadArt322 true false false = true ∧
    excluidoDeModeloUtilidadArt322 false false false = false ∧
    conversionModeloUtilidadPermitidaArt323 true = true ∧
    conversionModeloUtilidadPermitidaArt323 false = false := by
  decide

end LeyesEc.Fase7B.NivelA.COESC.Bloque03
