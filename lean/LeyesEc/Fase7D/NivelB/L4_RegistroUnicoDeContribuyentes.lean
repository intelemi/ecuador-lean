import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_RegistroUnicoDeContribuyentes

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos,
sin evaluación nativa) de la **Ley del Registro Único de Contribuyentes**
(Codificación R.O. No. 398, Suplemento, 12-08-2004; consolidado vigente; 25/25 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 3 establece obligatoriedad de inscripción única, con exención para no residentes cuya
    actividad exclusiva sea inversión en activos financieros, obligación específica para sociedades
    extranjeras propietarias de inmuebles en Ecuador (con prohibición notarial/registral previa),
    carácter facultativo para organismos internacionales/misiones diplomáticas y asignación de oficio
    por el Director General del SRI.
  - Art. 4 fija plazo de `30` días desde constitución o inicio real de actividades y regla de
    asimilación a persona natural para empresas unipersonales con capital en giro `≤ 400` USD.
  - Art. 14 y Art. 15 fijan `30` días para comunicar modificaciones y devolver el certificado al cesar.
  - Art. 16 exige `2` publicaciones por la prensa para otorgar duplicado.
  - Art. 18 se encuentra derogado por la Disposición Derogatoria Vigésima del COIP (R.O. 180-S, 10-02-2014).
  - Art. 19 fija plazo de `3` días antes de clausura física o electrónica del establecimiento no inscrito.
  - Art. 21 fija término de `3` días para remitir la apelación administrativa al Director General del SRI.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_RegistroUnicoDeContribuyentes

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (25/25 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-del-registro-unico-de-contribuyentes"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 25
  , fechaVigenciaDesde := 20040812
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
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TipoSujetoRUCArt3 where
  | personaNaturalOJuridicaActividadGravada
  | noResidenteSoloActivosFinancieros
  | entidadSectorPublicoOFFAAONoLucro
  | sociedadExtranjeraPropietariaInmueble
  | organismoInternacionalOMisionDiplomatica
  deriving DecidableEq, Repr, BEq

inductive RegimenInscripcionArt3 where
  | obligatoria
  | exentaConControlSRI
  | facultativa
  deriving DecidableEq, Repr, BEq

inductive SistemaNumeracionArt5 where
  | cedulaIdentidadOCiudadania
  | numeracionEspecialSRI
  deriving DecidableEq, Repr, BEq

inductive TipoInfraccionRUCArt17 where
  | defraudacion
  | contravencion
  | faltaReglamentaria
  deriving DecidableEq, Repr, BEq

inductive CompetenciaJuzgamientoArt20 where
  | funcionJudicialPenal
  | directorGeneralSRIAdministrativo
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt2ColaboracionNecesaria : FormalisationBoundary :=
  { unidadId := "art-2"
  , conceptoIndeterminado := "Colaboración necesaria dentro del tiempo y condiciones requeridas por el SRI"
  , motivoAbstencion :=
      "La determinación del tiempo y condiciones concretas de colaboración depende de cada requerimiento administrativo del SRI."
  , autoridadInterprete := "Servicio de Rentas Internas"
  }

def fronteraArt21AtenuantesAgravantes : FormalisationBoundary :=
  { unidadId := "art-21"
  , conceptoIndeterminado := "Valoración de circunstancias atenuantes, agravantes o eximentes en sanción administrativa"
  , motivoAbstencion :=
      "La graduación sancionatoria dentro de los límites del Código Tributario exige apreciación fáctica de la conducta del infractor."
  , autoridadInterprete := "Servicio de Rentas Internas / Director General del SRI"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2 y Art. 3
def administraRUCSRIArt2 (esSRI : Bool) (prestaColaboracionRequerida : Bool) : Bool :=
  esSRI && prestaColaboracionRequerida

def regimenInscripcionArt3 (s : TipoSujetoRUCArt3) : RegimenInscripcionArt3 :=
  match s with
  | .personaNaturalOJuridicaActividadGravada => .obligatoria
  | .noResidenteSoloActivosFinancieros => .exentaConControlSRI
  | .entidadSectorPublicoOFFAAONoLucro => .obligatoria
  | .sociedadExtranjeraPropietariaInmueble => .obligatoria
  | .organismoInternacionalOMisionDiplomatica => .facultativa

def puedeCelebrarEscrituraInmuebleArt3
    (sociedadExtranjeraDuena : Bool) (tieneRUC : Bool) : Bool :=
  !sociedadExtranjeraDuena || tieneRUC

def asignaRUCOficioArt3 (obligado : Bool) (inscritoEnPlazo : Bool) : Bool :=
  obligado && !inscritoEnPlazo

-- Art. 4 (plazo 30 días y capital en giro hasta 400 USD)
def plazoInscripcionRUCArt4 : Dias := ⟨30⟩
def topeCapitalUnipersonalUSDArt4 : DolaresUSD := ⟨400⟩

def inscripcionEnPlazoArt4 (diasDesdeInicio : Dias) : Bool :=
  decide (diasDesdeInicio.valor ≤ plazoInscripcionRUCArt4.valor)

def asimiladoPersonaNaturalArt4
    (esEmpresaUnipersonal : Bool) (capitalGiroUSD : DolaresUSD) : Bool :=
  esEmpresaUnipersonal && decide (capitalGiroUSD.valor ≤ topeCapitalUnipersonalUSDArt4.valor)

-- Art. 5, 6, 7, 8, 9
def sistemaNumeracionArt5 (esPersonaNaturalNoUnipersonal : Bool) : SistemaNumeracionArt5 :=
  if esPersonaNaturalNoUnipersonal then .cedulaIdentidadOCiudadania
  else .numeracionEspecialSRI

def obligacionRegistrarEstablecimientosArt6
    (tieneEstablecimientos : Bool) (matrizInscrita establecimientosRegistrados : Bool) : Bool :=
  !tieneEstablecimientos || (matrizInscrita && establecimientosRegistrados)

def otorgaCertificadoInscripcionArt7 (solicitudPresentadaOOficio : Bool) : Bool :=
  solicitudPresentadaOOficio

def certificadoValidoUsoPersonalArt8 (esTransferidoATercero : Bool) : Bool :=
  !esTransferidoATercero

def esResponsableVeracidadArt9 (obligadoOEstadoRepresentacion : Bool) : Bool :=
  obligadoOEstadoRepresentacion

-- Art. 10, 11, 12, 13
def debeConstarRUCEnDocumentoArt10 (esDocumentoEnumeradoRelacionadoTributo : Bool) : Bool :=
  esDocumentoEnumeradoRelacionadoTributo

def debeConstarRUCEnProcesamientoDatosArt11
    (usaProcesamientoAutomatico asuntoTributario constaRUCEnFormularios : Bool) : Bool :=
  !(usaProcesamientoAutomatico && asuntoTributario) || constaRUCEnFormularios

def emisorConsignaIdentificacionArt12
    (constaNumeroRUC constaNombreORazonSocial constaDomicilioFiscal : Bool) : Bool :=
  constaNumeroRUC && constaNombreORazonSocial && constaDomicilioFiscal

def funcionarioDebeExigirRUCArt13 (tramiteEnumerado : Bool) (presentaCertificadoRUC : Bool) : Bool :=
  !tramiteEnumerado || presentaCertificadoRUC

-- Art. 14, 15, 16 (plazo 30 días y 2 publicaciones)
def plazoComunicacionCambiosArt14 : Dias := ⟨30⟩
def plazoDevolucionCeseArt15 : Dias := ⟨30⟩
def publicacionesMinimasDuplicadoArt16 : Nat := 2

def comunicacionCambioEnPlazoArt14 (huboModificacion : Bool) (diasDesdeHecho : Dias) : Bool :=
  !huboModificacion || decide (diasDesdeHecho.valor ≤ plazoComunicacionCambiosArt14.valor)

def devolucionCertificadoEnPlazoArt15 (cesoActividades : Bool) (diasDesdeCese : Dias) : Bool :=
  !cesoActividades || decide (diasDesdeCese.valor ≤ plazoDevolucionCeseArt15.valor)

def procedeDuplicadoCertificadoArt16
    (solicitudPresentada : Bool) (publicacionesPrensa : Nat) : Bool :=
  solicitudPresentada && decide (publicacionesPrensa ≥ publicacionesMinimasDuplicadoArt16)

-- Art. 17, 19, 20, 21, 22, 23, 24, 25
def esInfraccionRUCArt17 (t : TipoInfraccionRUCArt17) : Bool :=
  match t with
  | .defraudacion => true
  | .contravencion => true
  | .faltaReglamentaria => true

def plazoPrevioClausuraArt19 : Dias := ⟨3⟩

def procedeClausuraEstablecimientoArt19
    (establecimientoInscrito : Bool) (diasTranscurridosDesdeRequerimiento : Dias) : Bool :=
  !establecimientoInscrito && decide (diasTranscurridosDesdeRequerimiento.valor > plazoPrevioClausuraArt19.valor)

def procedeReaperturaArt19 (inscripcionEfectuada : Bool) : Bool :=
  inscripcionEfectuada

def competenciaJuzgamientoArt20 (t : TipoInfraccionRUCArt17) : CompetenciaJuzgamientoArt20 :=
  match t with
  | .defraudacion => .funcionJudicialPenal
  | .contravencion => .directorGeneralSRIAdministrativo
  | .faltaReglamentaria => .directorGeneralSRIAdministrativo

def terminoRemisionApelacionArt21 : Dias := ⟨3⟩

def remisionApelacionEnTerminoArt21 (diasDesdeApelacion : Dias) : Bool :=
  decide (diasDesdeApelacion.valor ≤ terminoRemisionApelacionArt21.valor)

def procedeReclamacionCodigoTributarioArt22 (sujetoPresentaReclamo : Bool) : Bool :=
  sujetoPresentaReclamo

def sriAmpliaDocumentosObligatoriosArt23 (resolucionEmitida : Bool) : Bool :=
  resolucionEmitida

def requiereCoordinacionCodificacionArt24
    (cambiaNomenclaturaONumeracion : Bool) (notificadoAlMEF : Bool) : Bool :=
  !cambiaNomenclaturaONumeracion || notificadoAlMEF

def numeroAnteriorSinEfectoArt25 (nuevoNumeroRUCAsignado : Bool) : Bool :=
  nuevoNumeroRUCAsignado

-- ============================================================================
-- 5. Clasificación exhaustiva 25/25
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Definición declarativa del RUC como instrumento de registro e identificación tributaria."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_mixta
    , resumen := "Administración del RUC por el SRI y deber de colaboración pública y privada."
    , funcionesAsociadas := ["administraRUCSRIArt2", "fronteraArt2ColaboracionNecesaria"] }
  , { unidadId := "art-3"
    , categoria := .regla_derrotable
    , resumen := "Obligación de inscripción única, exención de no residentes en activos financieros, regla de inmuebles extranjeros, facultad diplomática y asignación de oficio."
    , funcionesAsociadas := ["regimenInscripcionArt3", "puedeCelebrarEscrituraInmuebleArt3", "asignaRUCOficioArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días para inscripción y asimilación a persona natural para empresas unipersonales con capital en giro ≤ 400 USD."
    , funcionesAsociadas := ["inscripcionEnPlazoArt4", "asimiladoPersonaNaturalArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Sistema de numeración: cédula para personas naturales no unipersonales y numeración SRI para los demás sujetos."
    , funcionesAsociadas := ["sistemaNumeracionArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Obligación de registrar sucursales, agencias y establecimientos permanentes junto con la matriz o al constituirse."
    , funcionesAsociadas := ["obligacionRegistrarEstablecimientosArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Otorgamiento de número y certificado de inscripción ante solicitud o de oficio."
    , funcionesAsociadas := ["otorgaCertificadoInscripcionArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Carácter público, personal e intransferible del certificado de inscripción con NIT."
    , funcionesAsociadas := ["certificadoValidoUsoPersonalArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad por veracidad de datos consignados y régimen de representación del Código Tributario."
    , funcionesAsociadas := ["esResponsableVeracidadArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Catálogo obligatorio de documentos donde debe constar el número de inscripción en el RUC."
    , funcionesAsociadas := ["debeConstarRUCEnDocumentoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Obligación de hacer constar el RUC en formularios de procesamiento automático de datos tributarios."
    , funcionesAsociadas := ["debeConstarRUCEnProcesamientoDatosArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Deber de emisores de documentos del Art. 10 de consignar RUC, razón social y domicilio fiscal."
    , funcionesAsociadas := ["emisorConsignaIdentificacionArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Deber de funcionarios y empleados públicos y privados de exigir el certificado de RUC en los actos listados."
    , funcionesAsociadas := ["funcionarioDebeExigirRUCArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días para comunicar al SRI cambios de razón social, actividad, domicilio, capital, sucursales y demás datos."
    , funcionesAsociadas := ["comunicacionCambioEnPlazoArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Obligación de devolver el certificado de RUC para cancelación dentro de los 30 días posteriores al cese de actividades."
    , funcionesAsociadas := ["devolucionCertificadoEnPlazoArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Otorgamiento de duplicado por pérdida o destrucción previa solicitud y dos publicaciones por la prensa."
    , funcionesAsociadas := ["procedeDuplicadoCertificadoArt16"] }
  , { unidadId := "art-17"
    , categoria := .definicion
    , resumen := "Clasificación de infracciones en defraudación, contravenciones y faltas reglamentarias conforme al Código Tributario."
    , funcionesAsociadas := ["esInfraccionRUCArt17"] }
  , { unidadId := "art-18"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por la Disposición Derogatoria Vigésima del COIP (R.O. 180-S, 10-02-2014)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Contravenciones específicas del RUC y plazo de 3 días previo a clausura física o electrónica del establecimiento."
    , funcionesAsociadas := ["procedeClausuraEstablecimientoArt19", "procedeReaperturaArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Distribución de competencia sancionadora entre Función Judicial (delitos) y Director General del SRI (contravenciones y faltas)."
    , funcionesAsociadas := ["competenciaJuzgamientoArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_mixta
    , resumen := "Resolución administrativa motivada, graduación sancionatoria y término de 3 días para remitir apelación al Director General del SRI."
    , funcionesAsociadas := ["remisionApelacionEnTerminoArt21", "fronteraArt21AtenuantesAgravantes"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Remisión al Código Tributario para reclamaciones suscitadas por la aplicación de esta Ley."
    , funcionesAsociadas := ["procedeReclamacionCodigoTributarioArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Potestad resolutiva del SRI para extender la obligatoriedad del RUC a otros documentos u objetos."
    , funcionesAsociadas := ["sriAmpliaDocumentosObligatoriosArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Deber de conocimiento previo al Ministerio de Economía y Finanzas para coordinar cambios de codificación o nomenclatura."
    , funcionesAsociadas := ["requiereCoordinacionCodificacionArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Pérdida automática de efecto de registros mercantiles previos al asignarse el RUC y vigencia desde publicación en R.O."
    , funcionesAsociadas := ["numeroAnteriorSinEfectoArt25"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_no_residente_solo_activos_no_obligado_art3 :
    regimenInscripcionArt3 .noResidenteSoloActivosFinancieros = .exentaConControlSRI := by
  rfl

theorem thm_sociedad_extranjera_inmueble_sin_ruc_bloqueada_art3 :
    puedeCelebrarEscrituraInmuebleArt3 true false = false := by
  rfl

theorem thm_unipersonal_hasta_400_como_natural_art4 :
    ∀ (cap : DolaresUSD), cap.valor ≤ 400 → asimiladoPersonaNaturalArt4 true cap = true := by
  intro cap h
  unfold asimiladoPersonaNaturalArt4 topeCapitalUnipersonalUSDArt4
  simp [h]

theorem thm_sin_dos_publicaciones_no_duplicado_art16 :
    ∀ (sol : Bool) (pubs : Nat), pubs < 2 → procedeDuplicadoCertificadoArt16 sol pubs = false := by
  intro sol pubs hp
  unfold procedeDuplicadoCertificadoArt16 publicacionesMinimasDuplicadoArt16
  cases sol with
  | false => rfl
  | true => simp [Nat.not_le.mpr hp]

theorem thm_clausura_requiere_mas_de_3_dias_art19 :
    ∀ (d : Dias), d.valor ≤ 3 → procedeClausuraEstablecimientoArt19 false d = false := by
  intro d hd
  unfold procedeClausuraEstablecimientoArt19 plazoPrevioClausuraArt19
  simp [Nat.not_lt.mpr hd]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 2 y 3
    administraRUCSRIArt2 true true = true ∧
    regimenInscripcionArt3 .personaNaturalOJuridicaActividadGravada = .obligatoria ∧
    regimenInscripcionArt3 .organismoInternacionalOMisionDiplomatica = .facultativa ∧
    puedeCelebrarEscrituraInmuebleArt3 true true = true ∧
    asignaRUCOficioArt3 true false = true ∧
    -- Art. 4: fronteras 29/30/31 días y 399/400/401 USD
    inscripcionEnPlazoArt4 ⟨29⟩ = true ∧
    inscripcionEnPlazoArt4 ⟨30⟩ = true ∧
    inscripcionEnPlazoArt4 ⟨31⟩ = false ∧
    asimiladoPersonaNaturalArt4 true ⟨399⟩ = true ∧
    asimiladoPersonaNaturalArt4 true ⟨400⟩ = true ∧
    asimiladoPersonaNaturalArt4 true ⟨401⟩ = false ∧
    -- Art. 5 - 13
    sistemaNumeracionArt5 true = .cedulaIdentidadOCiudadania ∧
    sistemaNumeracionArt5 false = .numeracionEspecialSRI ∧
    obligacionRegistrarEstablecimientosArt6 true true true = true ∧
    otorgaCertificadoInscripcionArt7 true = true ∧
    certificadoValidoUsoPersonalArt8 false = true ∧
    esResponsableVeracidadArt9 true = true ∧
    debeConstarRUCEnDocumentoArt10 true = true ∧
    debeConstarRUCEnProcesamientoDatosArt11 true true true = true ∧
    debeConstarRUCEnProcesamientoDatosArt11 true true false = false ∧
    emisorConsignaIdentificacionArt12 true true true = true ∧
    funcionarioDebeExigirRUCArt13 true true = true ∧
    -- Art. 14 y 15: fronteras 29/30/31 días
    comunicacionCambioEnPlazoArt14 true ⟨29⟩ = true ∧
    comunicacionCambioEnPlazoArt14 true ⟨30⟩ = true ∧
    comunicacionCambioEnPlazoArt14 true ⟨31⟩ = false ∧
    devolucionCertificadoEnPlazoArt15 true ⟨29⟩ = true ∧
    devolucionCertificadoEnPlazoArt15 true ⟨30⟩ = true ∧
    devolucionCertificadoEnPlazoArt15 true ⟨31⟩ = false ∧
    -- Art. 16: fronteras 1/2/3 publicaciones
    procedeDuplicadoCertificadoArt16 true 1 = false ∧
    procedeDuplicadoCertificadoArt16 true 2 = true ∧
    procedeDuplicadoCertificadoArt16 true 3 = true ∧
    -- Art. 17 - 25: fronteras 2/3/4 días
    esInfraccionRUCArt17 .contravencion = true ∧
    procedeClausuraEstablecimientoArt19 false ⟨2⟩ = false ∧
    procedeClausuraEstablecimientoArt19 false ⟨3⟩ = false ∧
    procedeClausuraEstablecimientoArt19 false ⟨4⟩ = true ∧
    procedeReaperturaArt19 true = true ∧
    competenciaJuzgamientoArt20 .defraudacion = .funcionJudicialPenal ∧
    competenciaJuzgamientoArt20 .contravencion = .directorGeneralSRIAdministrativo ∧
    remisionApelacionEnTerminoArt21 ⟨2⟩ = true ∧
    remisionApelacionEnTerminoArt21 ⟨3⟩ = true ∧
    remisionApelacionEnTerminoArt21 ⟨4⟩ = false ∧
    procedeReclamacionCodigoTributarioArt22 true = true ∧
    sriAmpliaDocumentosObligatoriosArt23 true = true ∧
    requiereCoordinacionCodificacionArt24 true true = true ∧
    numeroAnteriorSinEfectoArt25 true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_RegistroUnicoDeContribuyentes
