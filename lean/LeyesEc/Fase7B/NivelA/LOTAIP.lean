import LeyesEc.Fase7B.Comun
import LeyesEc.Fase7B.NivelA.LOTAIP.Bloque01

/-!
# LeyesEc.Fase7B.NivelA.LOTAIP

Formalización artesanal profunda de la LOTAIP (2023): autómata de plazo de respuesta 10+5 días (Art. 34), gestión oficiosa DPE en 30 días (Art. 41), límites de reserva prohibiendo ocultar violaciones DDHH (Arts. 17–18) y transparencia activa 0-PII (Art. 19).

- Norma: **Ley Orgánica de Transparencia y Acceso a la Información Pública (LOTAIP)** (`ley-organica-de-transparencia-y-acceso-a-la-informacion-publica`, `65/65` unidades)
- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `artesanal-neon` (formalización artesanal profunda en Lean 4.36.0 puro,
  0 pruebas pendientes, 0 postulados externos, 0 evaluación nativa externa, `0` constantes muertas, mutaciones `x-1/x/x+1`).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7B.NivelA.LOTAIP

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-organica-de-transparencia-y-acceso-a-la-informacion-publica"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .artesanalNeon

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 65
  , fechaVigenciaDesde := 20230207
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-final-unica" ]

/-- Art. 34 LOTAIP: toda solicitud de acceso debe responderse en `10` días, prorrogables por
    `5` días adicionales por causas debidamente justificadas e informadas (máximo `15` días). -/
def plazoRespuestaBaseArt34 : Dias := ⟨10⟩
def prorrogaJustificadaArt34 : Dias := ⟨5⟩

def limiteRespuestaSolicitudArt34 (prorrogaJustificadaInformada : Bool) : Dias :=
  if prorrogaJustificadaInformada then
    ⟨plazoRespuestaBaseArt34.valor + prorrogaJustificadaArt34.valor⟩
  else
    plazoRespuestaBaseArt34

def evaluarRespuestaLOTAIPArt34 (diasTranscurridos : Dias)
    (prorrogaJustificadaInformada suspendido : Bool) : EstadoPlazoProcesal :=
  evaluarPlazoProcesal diasTranscurridos ⟨0⟩ (limiteRespuestaSolicitudArt34 prorrogaJustificadaInformada) suspendido

/-- Art. 41 LOTAIP: petición de gestión oficiosa ante la Defensoría del Pueblo dentro de
    `30` días desde el vencimiento del plazo de contestación. -/
def plazoGestionOficiosaDPEArt41 : Dias := ⟨30⟩

def peticionGestionOficiosaEnPlazoArt41 (diasDesdeVencimiento : Dias) : Bool :=
  decide (diasDesdeVencimiento.valor ≤ plazoGestionOficiosaDPEArt41.valor)

/-- Arts. 17 y 18 LOTAIP: reserva únicamente por resolución motivada y jamás sobre violaciones
    de derechos humanos; expiración o extinción de causas obliga a desclasificación pública. -/
def reservaInformacionValidaArt17_18 (tieneResolucionMotivada esViolacionDDHH causaExtinguida plazoExpirado : Bool) : Bool :=
  tieneResolucionMotivada && !esViolacionDDHH && !causaExtinguida && !plazoExpirado

/-- Art. 19 LOTAIP + LOPDP: la publicación de transparencia activa en portal web debe garantizar
    acceso público gratuito y `0` filtración de datos personales sensibles/PII no autorizados. -/
def publicacionTransparenciaActivaValidaArt19 (enPortalPublico formatoAccesible contienePIISensible : Bool) : Bool :=
  enPortalPublico && formatoAccesible && !contienePIISensible

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Capítulo I GENERALIDADES).", funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Finalidad programática de la Ley.", funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Orden público y aplicación territorial obligatoria nacional.", funcionesAsociadas := ["Bloque01.aplicaLeyTerritorioNacionalArt3"] }
  , { unidadId := "art-4", categoria := .definicion, resumen := "Definición o clasificación conceptual (Capítulo I GENERALIDADES).", funcionesAsociadas := [] }
  , { unidadId := "art-5", categoria := .estandar_abierto { unidadId := "art-5", conceptoIndeterminado := "Interés público/general/superior de ponderación cualitativa", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Defensoría del Pueblo del Ecuador (DPE)" }, resumen := "Estándar abierto en Capítulo I GENERALIDADES.", funcionesAsociadas := [] }
  , { unidadId := "art-6", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Enfoques prioritarios (DDHH, género, intergeneracional e inclusivo).", funcionesAsociadas := ["Bloque01.cumpleEnfoquesPrioritariosArt6"] }
  , { unidadId := "art-7", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Derechos del solicitante, gratuidad o costo máximo de reproducción y prohibición de sanción.", funcionesAsociadas := ["Bloque01.costoReproduccionValidoArt7", "Bloque01.garantiaPeticionarioValidaArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Nómina de organismos, entidades públicas y privados/ONG obligados.", funcionesAsociadas := ["Bloque01.esSujetoObligadoArt8"] }
  , { unidadId := "art-9", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Deberes generales de los sujetos obligados y atención fiscalizadora a Asamblea.", funcionesAsociadas := ["Bloque01.deberSujetoObligadoCumplidoArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Custodia archivística, prohibición de destrucción y traslado documental.", funcionesAsociadas := ["Bloque01.gestionArchivoPublicoValidaArt10", "Bloque01.destinoDocumentalArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Informe anual a la DPE hasta el último día laborable de enero.", funcionesAsociadas := ["Bloque01.mesEntregaInformeAnualArt11", "Bloque01.informeAnualDPEValidoArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Rectoría institucional de la Defensoría del Pueblo.", funcionesAsociadas := ["Bloque01.ejerceRectoriaTransparenciaArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Atribuciones de vigilancia, patrocinio, gestión oficiosa e informes vinculantes CGE de la DPE.", funcionesAsociadas := ["Bloque01.atribucionDPEProcedenteArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Excepcionalidad taxativa para negar acceso a la información.", funcionesAsociadas := ["Bloque01.negativaAccesoPermitidaArt14"] }
  , { unidadId := "art-15", categoria := .regla_mixta, resumen := "[autoformalizado-hydrogen-auditado] Causales taxativas de reserva, prohibición DDHH y ponderación de interés público.", funcionesAsociadas := ["Bloque01.causalReservaValidaArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo de reserva de 10 años ampliable hasta 15 años y prohibición de reserva posterior.", funcionesAsociadas := ["Bloque01.plazoReservaBaseAniosArt16", "Bloque01.plazoReservaAmpliadoMaxAniosArt16", "Bloque01.reservaVigenteArt16"] }
  , { unidadId := "art-17", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo IV > Sección II CLASIFICACIÓN Y DESCLASIFICACIÓN DE LA INFORMACIÓN RESERVADA).", funcionesAsociadas := ["reservaInformacionValidaArt17_18"] }
  , { unidadId := "art-18", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo IV > Sección II CLASIFICACIÓN Y DESCLASIFICACIÓN DE LA INFORMACIÓN RESERVADA).", funcionesAsociadas := ["reservaInformacionValidaArt17_18"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo V TRANSPARENCIA ACTIVA > Sección I OBLIGACIÓN DE PUBLICAR INFORMACIÓN).", funcionesAsociadas := ["publicacionTransparenciaActivaValidaArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Transparencia presupuestaria desglosada del Ministerio de Economía y Finanzas.", funcionesAsociadas := ["Bloque01.publicacionPresupuestariaMEFValidaArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Transparencia en contratos y licencias de recursos naturales no renovables.", funcionesAsociadas := ["Bloque01.publicacionExtractivaValidaArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Publicación de sentencias ejecutoriadas y traducción a idioma indígena.", funcionesAsociadas := ["Bloque01.publicacionSentenciaValidaArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Publicación de resoluciones ejecutoriadas e informes de organismos de control.", funcionesAsociadas := ["Bloque01.publicacionOrganismoControlValidaArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Publicación mensual obligatoria de organismos seccionales (GAD).", funcionesAsociadas := ["Bloque01.periodicidadPublicacionGADMesesArt24", "Bloque01.publicacionSeccionalGADValidaArt24"] }
  , { unidadId := "art-25", categoria := .estandar_abierto { unidadId := "art-25", conceptoIndeterminado := "Indicadores e información relevante de fácil acceso y comprensión", motivoAbstencion := "No fija listado taxativo ni umbral cuantitativo de relevancia o comprensibilidad para el Banco Central.", autoridadInterprete := "Defensoría del Pueblo del Ecuador (DPE) y Banco Central del Ecuador" }, resumen := "[autoformalizado-hydrogen-auditado] Estándar abierto de publicación comprensible del BCE.", funcionesAsociadas := [] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Publicación y actualización semanal (7 días) de la Asamblea Nacional.", funcionesAsociadas := ["Bloque01.periodicidadAsambleaDiasArt26", "Bloque01.publicacionAsambleaValidaArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Publicación de gasto electoral del CNE en 60 días y sentencias del TCE.", funcionesAsociadas := ["Bloque01.plazoPublicacionGastoElectoralCNEDiasArt27", "Bloque01.publicacionElectoralValidaArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Informe electrónico anual de partidos y organizaciones políticas con recursos públicos.", funcionesAsociadas := ["Bloque01.publicacionPartidosPoliticosValidaArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Transparencia activa de empresas públicas y comparativo de 2 ejercicios fiscales.", funcionesAsociadas := ["Bloque01.ejerciciosComparativosEPAniosArt29", "Bloque01.publicacionEmpresaPublicaValidaArt29"] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Publicación del IESS dentro de los primeros 30 días del ejercicio fiscal.", funcionesAsociadas := ["Bloque01.plazoPublicacionIESSDiasArt30", "Bloque01.publicacionIESSValidaArt30"] }
  , { unidadId := "art-31", categoria := .regla_mixta, resumen := "[autoformalizado-hydrogen-auditado] Características de calidad, datos abiertos, ausencia de interés directo y formato.", funcionesAsociadas := ["Bloque01.calidadEntregaValidaArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Requisitos formales de presentación de la solicitud de información.", funcionesAsociadas := ["Bloque01.solicitudCompletaArt32"] }
  , { unidadId := "art-33", categoria := .estandar_abierto { unidadId := "art-33", conceptoIndeterminado := "Estándar cualitativo de proporcionalidad, razonabilidad o buena fe", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Defensoría del Pueblo del Ecuador (DPE)" }, resumen := "Estándar abierto en Capítulo VI TRANSPARENCIA PASIVA.", funcionesAsociadas := [] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo VI TRANSPARENCIA PASIVA).", funcionesAsociadas := ["prorrogaJustificadaArt34", "limiteRespuestaSolicitudArt34", "evaluarRespuestaLOTAIPArt34"] }
  , { unidadId := "art-35", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Inexistencia de deber de producir información, salvo compilación de datos dispersos.", funcionesAsociadas := ["Bloque01.deberEntregaSobrePedidoArt35"] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Habilitación de gestión oficiosa y acción constitucional ante denegación o silencio.", funcionesAsociadas := ["Bloque01.habilitaGarantiasAnteFaltaRespuestaArt36"] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Obligación de versión pública cuando coexisten datos públicos y reservados.", funcionesAsociadas := ["Bloque01.versionPublicaValidaArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Insuficiencia de respuesta limitada a URL; entrega directa más enlace.", funcionesAsociadas := ["Bloque01.respuestaConPortalValidaArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Responsabilidad administrativa, civil o penal por ocultamiento, pérdida o no publicación.", funcionesAsociadas := ["Bloque01.generaResponsabilidadLegalArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo de 10 días para corrección institucional de calidad previo a intervención DPE.", funcionesAsociadas := ["Bloque01.plazoCorreccionCalidadDiasArt40", "Bloque01.habilitaIntervencionDPECorreccionArt40"] }
  , { unidadId := "art-41", categoria := .regla_derrotable, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo VII DEL CONTROL, PROCEDIMIENTO DE QUEJA Y SANCIONES ADMINISTRATIVAS).", funcionesAsociadas := ["plazoGestionOficiosaDPEArt41", "peticionGestionOficiosaEnPlazoArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Régimen sancionatorio administrativo LOSEP por incumplimiento de transparencia.", funcionesAsociadas := ["Bloque01.sancionLOSEPProcedenteArt42"] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Suspensión de RUP e inhabilitación de ONG por incumplimiento de transparencia.", funcionesAsociadas := ["Bloque01.determinarSancionNoLOSEPArt43"] }
  , { unidadId := "art-44", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Reconocimiento general de vigilancia social y veeduría ciudadana.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Prohibición de contradicción reglamentaria procedimental y mejora archivística.", funcionesAsociadas := ["Bloque01.normaSecundariaCompatibleDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo de 90 días para espacios de promoción en medios públicos.", funcionesAsociadas := ["Bloque01.plazoMediosPublicosDiasDG2", "Bloque01.medioPublicoCumplePlazoDG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Mandato programático de asignación presupuestaria en el PGE.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo de 90 días para emitir el Reglamento de la Ley.", funcionesAsociadas := ["Bloque01.plazoReglamentoDiasDT1", "Bloque01.reglamentoEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo de 180 días para adaptación de los sujetos obligados.", funcionesAsociadas := ["Bloque01.plazoAdaptacionSujetosDiasDT2", "Bloque01.adaptacionSujetoEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo de 180 días para adecuación de la Defensoría del Pueblo.", funcionesAsociadas := ["Bloque01.plazoMedidasDPEDiasDT3", "Bloque01.medidasDPEEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo de 180 días para reforma de la Ley del Sistema Nacional de Archivos.", funcionesAsociadas := ["Bloque01.plazoReformaLeyArchivosDiasDT4", "Bloque01.reformaArchivosEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo de 1 año para revisar reservas previas o desclasificación automática.", funcionesAsociadas := ["Bloque01.plazoRevisionReservasAniosDT5", "Bloque01.operaDesclasificacionAutomaticaDT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo de 90 días para crear guías ciudadanas accesibles.", funcionesAsociadas := ["Bloque01.plazoGuiasCiudadanasDiasDT6", "Bloque01.guiasCiudadanasEnPlazoDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo de 90 días para programas de difusión y capacitación a servidores.", funcionesAsociadas := ["Bloque01.plazoCapacitacionServidoresDiasDT7", "Bloque01.capacitacionServidoresEnPlazoDT7"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo de 90 días desde inicio del año lectivo en establecimientos educativos.", funcionesAsociadas := ["Bloque01.plazoPromocionEducativaDiasDT8", "Bloque01.promocionEducativaEnPlazoDT8"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .no_operativa, resumen := "Unidad no operativa (inconstitucional; Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-primera", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones reformatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-segunda", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones reformatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-tercera", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones reformatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-cuarta", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones reformatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-quinta", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones reformatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-sexta", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones reformatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-primera", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones derogatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-segunda", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones derogatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposición final).", funcionesAsociadas := [] }
  ]

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_lotaip_plazo_maximo_15_dias :
    ∀ (p : Bool), (limiteRespuestaSolicitudArt34 p).valor ≤ 15 := by
  intro p; cases p <;> decide

theorem thm_lotaip_ddhh_nunca_reservable :
    ∀ (m e x : Bool), reservaInformacionValidaArt17_18 m true e x = false := by
  intro m e x; cases m <;> cases e <;> cases x <;> rfl

theorem thm_lotaip_transparencia_activa_prohibe_pii :
    ∀ (pub acc : Bool), publicacionTransparenciaActivaValidaArt19 pub acc true = false := by
  intro pub acc; cases pub <;> cases acc <;> rfl

theorem thm_lotaip_sin_resolucion_no_hay_reserva :
    ∀ (ddhh e x : Bool), reservaInformacionValidaArt17_18 false ddhh e x = false := by
  intro ddhh e x; rfl

example :
    limiteRespuestaSolicitudArt34 false = ⟨10⟩ ∧
    limiteRespuestaSolicitudArt34 true = ⟨15⟩ ∧
    evaluarRespuestaLOTAIPArt34 ⟨10⟩ false false = .enTermino ∧
    evaluarRespuestaLOTAIPArt34 ⟨11⟩ false false = .vencidoExtemporaneo ∧
    evaluarRespuestaLOTAIPArt34 ⟨15⟩ true false = .enTermino ∧
    evaluarRespuestaLOTAIPArt34 ⟨16⟩ true false = .vencidoExtemporaneo ∧
    peticionGestionOficiosaEnPlazoArt41 ⟨30⟩ = true ∧
    peticionGestionOficiosaEnPlazoArt41 ⟨31⟩ = false ∧
    reservaInformacionValidaArt17_18 true false false false = true ∧
    publicacionTransparenciaActivaValidaArt19 true true false = true := by
  decide


theorem thm_cero_pendiente_granular :
    clasificacion.all (fun e => match e.categoria with | .pendiente_granular => false | _ => true) = true := by
  decide

theorem thm_bloques_granulares_tier_auditado :
    Bloque01.tierFormalizacion = .autoformalizadoHydrogenAuditado := by
  decide

end LeyesEc.Fase7B.NivelA.LOTAIP
