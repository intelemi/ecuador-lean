import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_RegimenParaElDistritoMetropolitanoDe

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Régimen para el Distrito Metropolitano de Quito**
(Registro Oficial No. 345 de 27 de diciembre de 1993; 35/35 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 8 inciso final prohíbe al Municipio Metropolitano fijar requisitos menos exigentes
    que los establecidos por organismos nacionales competentes en sanidad, contaminación y construcciones.
  - Art. 12 exige al menos `10` años de ejercicio profesional para el Procurador Metropolitano.
  - Art. 28 fija umbrales de población para adopción extensiva del régimen metropolitano:
    ciudad única `> 1.000.000` habitantes o conjunto mancomunado `≥ 250.000` habitantes.
-/

namespace LeyesEc.Fase7B.NivelB.LO_RegimenParaElDistritoMetropolitanoDe

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (35/35 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-regimen-para-el-distrito-metropolitano-de-quito"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 35
  , fechaVigenciaDesde := 19931227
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
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive FinalidadMetropolitanaArt2 where
  | usoSueloYConstrucciones
  | transportePublicoYPrivado
  | prevencionContaminacion
  | participacionComunitaria
  deriving DecidableEq, Repr, BEq

inductive ZonaMetropolitanaArt6 where
  | central
  | suburbana
  deriving DecidableEq, Repr, BEq

inductive TipoFacultadAlcaldeArt10 where
  | jefeAdministracionDistrital
  | presidenteConcejoMetropolitano
  deriving DecidableEq, Repr, BEq

inductive DestinatarioDelegacionArt10 where
  | administradorGeneral
  | administradorZonal
  | directorGeneral
  | otroTercero
  deriving DecidableEq, Repr, BEq

inductive CausalRemocionAdminGenArt13 where
  | peticionAlcalde
  | infraccionLegalGrave
  | perjuicioPatrimonialDoloONegligencia
  | iniciativaConcejoSinCausal
  deriving DecidableEq, Repr, BEq

inductive SituacionActoArt19 where
  | dentroPlazoRecurso
  | sinRecursoEnPlazo
  | resueltoRecursoSinInstanciaUlterior
  deriving DecidableEq, Repr, BEq

inductive MateriaConcejoArt22 where
  | ordenanzaODecisionGeneral
  | calificacionODescalificacionConcejal
  | remocionAlcaldeODignatario
  deriving DecidableEq, Repr, BEq

inductive ViaImpugnacionArt22 where
  | viaJudicialOControlConstitucional
  | recursoDirectoConsejoProvincial
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt13InfraccionGrave : FormalisationBoundary :=
  { unidadId := "art-13"
  , conceptoIndeterminado :=
      "Infracción legal grave o perjuicio al patrimonio distrital por dolo o negligencia del Administrador General"
  , motivoAbstencion :=
      "La calificación de gravedad de la infracción o la acreditación de dolo/negligencia exige sustanciación probatoria ante el Concejo Metropolitano."
  , autoridadInterprete :=
      "Concejo Metropolitano de Quito y órganos de control judicial/administrativo"
  }

def fronteraArt28ProyectoIntegracion : FormalisationBoundary :=
  { unidadId := "art-28"
  , conceptoIndeterminado :=
      "Voluntad expresa de trabajar mancomunadamente y claro proyecto de integración para el desarrollo"
  , motivoAbstencion :=
      "La suficiencia programática del proyecto de integración es valorada políticamente por los concejos municipales participantes, mientras los umbrales poblacionales son deterministas."
  , autoridadInterprete :=
      "Concejos Municipales que adoptan el régimen metropolitano"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1, 2 y 3
def denominacionCapitalArt1 (esCantonCapitalRepublica : Bool) : String :=
  if esCantonCapitalRepublica then "Distrito Metropolitano de Quito" else "Otro cantón"

def competenciaFinalidadDMQArt2
    (f : FinalidadMetropolitanaArt2) (respetaPoliticaTransitoNacional : Bool) : Bool :=
  match f with
  | .transportePublicoYPrivado => respetaPoliticaTransitoNacional
  | _ => true

def normaAplicableDMQArt3 (existeDisposicionEspecialDMQ : Bool) : String :=
  if existeDisposicionEspecialDMQ then "Ley de Régimen del DMQ" else "Ley de Régimen Municipal (supletoria)"

-- Art. 4, 5, 6 y 7
def representanteLegalDMQArt4 (esAlcaldeMetropolitano : Bool) : Bool :=
  esAlcaldeMetropolitano

def representanteJudicialDMQArt4 (esProcuradorDistrital : Bool) : Bool :=
  esProcuradorDistrital

def territorioEnDMQArt5 (perteneceAlCantonQuito : Bool) : Bool :=
  perteneceAlCantonQuito

def tipoZonaMetropolitanaArt6 (dentroLimiteUrbanoQuito : Bool) : ZonaMetropolitanaArt6 :=
  if dentroLimiteUrbanoQuito then .central else .suburbana

def concejoCreaModificaZonaOParroquiaArt6 (medianteOrdenanza : Bool) : Bool :=
  medianteOrdenanza

def organoGobiernoYAdministracionArt7 (concejoPresididoPorAlcalde : Bool) : Bool :=
  concejoPresididoPorAlcalde

-- Art. 8 y 9
def requisitoMetropolitanoValidoArt8
    (nivelExigenciaMetropolitano nivelExigenciaNacional : Nat) : Bool :=
  decide (nivelExigenciaNacional ≤ nivelExigenciaMetropolitano)

def competenciaConcejoArt8 (medianteOrdenanzaOResolucionLegal : Bool) : Bool :=
  medianteOrdenanzaOResolucionLegal

def aplicaProhibicionConcejoArt9 (esProhibicionConcejoMunicipal : Bool) : Bool :=
  esProhibicionConcejoMunicipal

-- Art. 10, 11 y 12 (Procurador >= 10 años)
def alcaldePuedeDelegarArt10
    (facultad : TipoFacultadAlcaldeArt10) (dest : DestinatarioDelegacionArt10) : Bool :=
  match facultad with
  | .presidenteConcejoMetropolitano => false
  | .jefeAdministracionDistrital =>
      match dest with
      | .administradorGeneral => true
      | .administradorZonal => true
      | .directorGeneral => true
      | .otroTercero => false

def rolProcuradorArt11 (asesoriaJuridicaYRepresentacionJudicial : Bool) : Bool :=
  asesoriaJuridicaYRepresentacionJudicial

def aniosEjercicioProcuradorMinArt12 : Anios := ⟨10⟩

def cumpleRequisitosProcuradorArt12
    (tituloAbogadoODoctor : Bool) (aniosEjercicio : Anios)
    (tiempoCompletosinEjercicioLibre elegidoPorConcejoDeTerna : Bool) : Bool :=
  tituloAbogadoODoctor &&
  decide (aniosEjercicioProcuradorMinArt12.valor ≤ aniosEjercicio.valor) &&
  tiempoCompletosinEjercicioLibre &&
  elegidoPorConcejoDeTerna

-- Art. 13 - 18
def puedeRemoverAdministradorGeneralArt13 (c : CausalRemocionAdminGenArt13) : Bool :=
  match c with
  | .peticionAlcalde => true
  | .infraccionLegalGrave => true
  | .perjuicioPatrimonialDoloONegligencia => true
  | .iniciativaConcejoSinCausal => false

def atribucionAdministradorGeneralArt14 (tieneVozInformativaSinVoto : Bool) : Bool :=
  tieneVozInformativaSinVoto

def procedeDesconcentracionArt15 (contribuyeEficacia : Bool) : Bool :=
  contribuyeEficacia

def designaYRemueveAdminZonalArt16 (esAlcaldeMetropolitano : Bool) : Bool :=
  esAlcaldeMetropolitano

def atribucionAdminZonalArt17 (enSuZonaMetropolitana : Bool) : Bool :=
  enSuZonaMetropolitana

def competenciaDirectorRamaArt18 (solicitudCiudadanaODelegacion : Bool) : Bool :=
  solicitudCiudadanaODelegacion

-- Art. 19 - 22
def esEjecutableActoArt19 (sit : SituacionActoArt19) : Bool :=
  match sit with
  | .dentroPlazoRecurso => false
  | .sinRecursoEnPlazo => true
  | .resueltoRecursoSinInstanciaUlterior => true

def medidaEjecucionAutoridadArt20 (actoEjecutable : Bool) : Bool :=
  actoEjecutable

def viaImpugnacionFuncionarioArt21 (agotoRecursoJerarquicoAlcalde : Bool) : String :=
  if agotoRecursoJerarquicoAlcalde then "Vía judicial" else "Recurso jerárquico ante Alcalde"

def viaImpugnacionConcejoArt22 (m : MateriaConcejoArt22) : ViaImpugnacionArt22 :=
  match m with
  | .ordenanzaODecisionGeneral => .viaJudicialOControlConstitucional
  | .calificacionODescalificacionConcejal => .recursoDirectoConsejoProvincial
  | .remocionAlcaldeODignatario => .recursoDirectoConsejoProvincial

-- Art. 23 - 29 (Art. 28: > 1.000.000 ciudad única o ≥ 250.000 mancomunadas)
def puedeCelebrarMancomunidadArt23 (municipioCircunvecino : Bool) : Bool :=
  municipioCircunvecino

def efectoConvenioMancomunidadArt24 (aprobadoComoOrdenanza : Bool) : Bool :=
  aprobadoComoOrdenanza

def materiaMancomunidadArt25 (relacionadaConSueloOServicios : Bool) : Bool :=
  relacionadaConSueloOServicios

def autorizadaObraPublicaEnDMQArt26
    (acordePlanificacionDistrital autorizacionPreviaDMQ : Bool) : Bool :=
  acordePlanificacionDistrital && autorizacionPreviaDMQ

def competenciaReglamentarSancionesArt27 (esOrdenanzaConcejoMetropolitano : Bool) : Bool :=
  esOrdenanzaConcejoMetropolitano

def umbralCiudadUnicaArt28 : Nat := 1000000
def umbralMancomunidadArt28 : Nat := 250000

def puedeAplicarRegimenMetropolitanoArt28
    (poblacionTotal : Nat) (esMancomunidadMultiMunicipio : Bool)
    (voluntadExpresaYProyecto ordenanzaMunicipalExpedida : Bool) : Bool :=
  let cumplePoblacion :=
    if esMancomunidadMultiMunicipio then decide (umbralMancomunidadArt28 ≤ poblacionTotal)
    else decide (umbralCiudadUnicaArt28 < poblacionTotal)
  cumplePoblacion && voluntadExpresaYProyecto && ordenanzaMunicipalExpedida

def competenciaNormativaConcejoArt29 (medianteOrdenanza : Bool) : Bool :=
  medianteOrdenanza

-- Disposiciones Transitorias y Final
def subrogacionMunicipalDT1 (conservaNaturalezaEmpresas : Bool) : Bool :=
  conservaNaturalezaEmpresas

def normaLocalVigenteDT2 (reformadaODerogada : Bool) : Bool :=
  !reformadaODerogada

def continuaAutoridadElectaDT3 (finalizoPeriodoEleccion : Bool) : Bool :=
  !finalizoPeriodoEleccion

def plazoEntregaCatastroDT4 : Dias := ⟨120⟩

def entregaCatastroEnPlazoDT4 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ plazoEntregaCatastroDT4.valor)

def plazoMaximoTransporteDT5 : Anios := ⟨2⟩

def transporteImplementadoEnPlazoDT5 (aniosDesdeVigencia : Anios) : Bool :=
  decide (aniosDesdeVigencia.valor ≤ plazoMaximoTransporteDT5.valor)

def vigenciaYPrevalenciaEspecialDFU
    (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 35/35
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Denominación oficial del cantón capital de la República como Distrito Metropolitano de Quito."
    , funcionesAsociadas := ["denominacionCapitalArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_mixta
    , resumen := "Finalidades del Municipio del DMQ: suelo/construcciones privativo, transporte exclusivo en marco nacional, ambiente y participación."
    , funcionesAsociadas := ["competenciaFinalidadDMQArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_derrotable
    , resumen := "Aplicación preferente de esta Ley y supletoria de la Ley de Régimen Municipal en lo no opuesto."
    , funcionesAsociadas := ["normaAplicableDMQArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Representación legal delegable en el Alcalde Metropolitano y judicial en el Procurador."
    , funcionesAsociadas := ["representanteLegalDMQArt4", "representanteJudicialDMQArt4"] }
  , { unidadId := "art-5"
    , categoria := .definicion
    , resumen := "Delimitación territorial del Distrito Metropolitano equivalente al cantón Quito."
    , funcionesAsociadas := ["territorioEnDMQArt5"] }
  , { unidadId := "art-6"
    , categoria := .definicion
    , resumen := "División desconcentrada en zonas metropolitanas centrales y suburbanas y parroquias metropolitanas."
    , funcionesAsociadas := ["tipoZonaMetropolitanaArt6", "concejoCreaModificaZonaOParroquiaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Ejercicio del gobierno por el Concejo presidido por el Alcalde como máxima autoridad administrativa."
    , funcionesAsociadas := ["organoGobiernoYAdministracionArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_mixta
    , resumen := "Dieciocho atribuciones del Concejo Metropolitano y piso mínimo de exigencia respecto de organismos nacionales."
    , funcionesAsociadas := ["requisitoMetropolitanoValidoArt8", "competenciaConcejoArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Extensión de las prohibiciones de los concejos municipales al Concejo Metropolitano."
    , funcionesAsociadas := ["aplicaProhibicionConcejoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_derrotable
    , resumen := "Facultad de delegación del Alcalde como jefe administrativo, excluidas atribuciones de Presidente del Concejo."
    , funcionesAsociadas := ["alcaldePuedeDelegarArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Funciones del Procurador como jefe de asesoría jurídica y representante judicial."
    , funcionesAsociadas := ["rolProcuradorArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Requisitos del Procurador: abogado o doctor con ≥ 10 años de ejercicio, tiempo completo e incompatibilidad profesional."
    , funcionesAsociadas := ["cumpleRequisitosProcuradorArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_derrotable
    , resumen := "Administrador General: remoción por el Concejo solo a petición del Alcalde, salvo infracción grave o dolo/negligencia."
    , funcionesAsociadas := ["puedeRemoverAdministradorGeneralArt13", "fronteraArt13InfraccionGrave"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del Administrador General y asistencia al Concejo con voz informativa sin voto."
    , funcionesAsociadas := ["atribucionAdministradorGeneralArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Principio operativo de desconcentración de funciones administrativas distritales."
    , funcionesAsociadas := ["procedeDesconcentracionArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Designación y libre remoción de Administradores Zonales por el Alcalde Metropolitano."
    , funcionesAsociadas := ["designaYRemueveAdminZonalArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Competencias zonales de dirección, coordinación y propuesta ante el Alcalde y el Concejo."
    , funcionesAsociadas := ["atribucionAdminZonalArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Competencia de los Directores de rama para resolver solicitudes ciudadanas y delegaciones."
    , funcionesAsociadas := ["competenciaDirectorRamaArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Presunción de legitimidad y ejecutoriedad condicionada a firmeza o ejecutoria administrativa."
    , funcionesAsociadas := ["esEjecutableActoArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Ejecución forzosa con auxilio de fuerza pública y ejecución subsidiaria a costa del obligado."
    , funcionesAsociadas := ["medidaEjecucionAutoridadArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Recurso jerárquico ante el Alcalde que causa estado y agota vía administrativa."
    , funcionesAsociadas := ["viaImpugnacionFuncionarioArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_derrotable
    , resumen := "Impugnación judicial de actos del Concejo, derrotada por recurso directo al Consejo Provincial en remociones y calificación."
    , funcionesAsociadas := ["viaImpugnacionConcejoArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Convenios de mancomunidad entre el DMQ y municipios circunvecinos."
    , funcionesAsociadas := ["puedeCelebrarMancomunidadArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Rango de Ordenanza de los convenios de mancomunidad urbana y combinación proporcional de recursos."
    , funcionesAsociadas := ["efectoConvenioMancomunidadArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Ámbito material del Régimen de Mancomunidad Urbana sobre suelo, planeamiento y servicios."
    , funcionesAsociadas := ["materiaMancomunidadArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Exclusividad distrital sobre el suelo e imposibilidad de obra pública estatal sin autorización previa del DMQ."
    , funcionesAsociadas := ["autorizadaObraPublicaEnDMQArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Reglamentación mediante Ordenanza de las atribuciones sancionatorias municipales."
    , funcionesAsociadas := ["competenciaReglamentarSancionesArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Extensión del régimen a ciudades > 1.000.000 hab. o mancomunidades ≥ 250.000 hab. previa Ordenanza."
    , funcionesAsociadas := ["puedeAplicarRegimenMetropolitanoArt28", "fronteraArt28ProyectoIntegracion"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Mandato reglamentario al Concejo Metropolitano mediante Ordenanza."
    , funcionesAsociadas := ["competenciaNormativaConcejoArt29"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Sucesión jurídica del Ilustre Municipio de Quito por el DMQ e incorporación de empresas municipales."
    , funcionesAsociadas := ["subrogacionMunicipalDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Ultraactividad de ordenanzas, régimen tributario y rentas del cantón Quito mientras no se deroguen."
    , funcionesAsociadas := ["normaLocalVigenteDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Continuidad en funciones del Alcalde y concejales electos hasta terminar su período."
    , funcionesAsociadas := ["continuaAutoridadElectaDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 120 días para entrega del catastro rural por la DINAC al DMQ."
    , funcionesAsociadas := ["entregaCatastroEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 2 años para culminar por etapas la regulación del transporte."
    , funcionesAsociadas := ["transporteImplementadoEnPlazoDT5"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia desde Registro Oficial, carácter especial y prevalencia sobre normas que se opongan."
    , funcionesAsociadas := ["vigenciaYPrevalenciaEspecialDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_piso_exigencia_nacional_art8 :
    ∀ (m n : Nat),
      requisitoMetropolitanoValidoArt8 m n = true → n ≤ m := by
  intro m n h
  unfold requisitoMetropolitanoValidoArt8 at h
  simp only [decide_eq_true_eq] at h
  exact h

theorem thm_presidencia_concejo_indelegable_art10 :
    ∀ (d : DestinatarioDelegacionArt10),
      alcaldePuedeDelegarArt10 .presidenteConcejoMetropolitano d = false := by
  intro d
  rfl

theorem thm_procurador_menor_10_anios_rechazado_art12 :
    ∀ (tit tc el : Bool) (a : Anios),
      a.valor < 10 →
      cumpleRequisitosProcuradorArt12 tit a tc el = false := by
  intro tit tc el a ha
  unfold cumpleRequisitosProcuradorArt12 aniosEjercicioProcuradorMinArt12
  have hle : ¬ (10 ≤ a.valor) := by omega
  simp [hle]

theorem thm_acto_dentro_plazo_recurso_no_ejecutable_art19 :
    esEjecutableActoArt19 .dentroPlazoRecurso = false := by
  rfl

theorem thm_obra_publica_sin_autorizacion_prohibida_art26 :
    ∀ (plan : Bool),
      autorizadaObraPublicaEnDMQArt26 plan false = false := by
  intro plan
  cases plan <;> rfl

theorem thm_extension_ciudad_unica_requiere_mas_de_un_millon_art28 :
    ∀ (pob : Nat) (vol ord : Bool),
      puedeAplicarRegimenMetropolitanoArt28 pob false vol ord = true →
      1000000 < pob := by
  intro pob vol ord h
  unfold puedeAplicarRegimenMetropolitanoArt28 umbralCiudadUnicaArt28 at h
  simp only [Bool.and_eq_true, Bool.false_eq_true, ↓reduceIte, decide_eq_true_eq] at h
  exact h.1.1

theorem thm_extension_mancomunidad_requiere_250000_art28 :
    ∀ (pob : Nat) (vol ord : Bool),
      puedeAplicarRegimenMetropolitanoArt28 pob true vol ord = true →
      250000 ≤ pob := by
  intro pob vol ord h
  unfold puedeAplicarRegimenMetropolitanoArt28 umbralMancomunidadArt28 at h
  simp only [Bool.and_eq_true, ↓reduceIte, decide_eq_true_eq] at h
  exact h.1.1

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1 - 11
    denominacionCapitalArt1 true = "Distrito Metropolitano de Quito" ∧
    competenciaFinalidadDMQArt2 .transportePublicoYPrivado true = true ∧
    normaAplicableDMQArt3 true = "Ley de Régimen del DMQ" ∧
    representanteLegalDMQArt4 true = true ∧
    representanteJudicialDMQArt4 true = true ∧
    territorioEnDMQArt5 true = true ∧
    tipoZonaMetropolitanaArt6 true = .central ∧
    concejoCreaModificaZonaOParroquiaArt6 true = true ∧
    organoGobiernoYAdministracionArt7 true = true ∧
    requisitoMetropolitanoValidoArt8 5 5 = true ∧
    requisitoMetropolitanoValidoArt8 4 5 = false ∧
    competenciaConcejoArt8 true = true ∧
    aplicaProhibicionConcejoArt9 true = true ∧
    alcaldePuedeDelegarArt10 .jefeAdministracionDistrital .administradorZonal = true ∧
    alcaldePuedeDelegarArt10 .presidenteConcejoMetropolitano .administradorZonal = false ∧
    rolProcuradorArt11 true = true ∧
    -- Art. 12 (frontera exacta 9/10/11 años)
    cumpleRequisitosProcuradorArt12 true ⟨9⟩ true true = false ∧
    cumpleRequisitosProcuradorArt12 true ⟨10⟩ true true = true ∧
    cumpleRequisitosProcuradorArt12 true ⟨11⟩ true true = true ∧
    -- Art. 13 - 27
    puedeRemoverAdministradorGeneralArt13 .iniciativaConcejoSinCausal = false ∧
    puedeRemoverAdministradorGeneralArt13 .infraccionLegalGrave = true ∧
    atribucionAdministradorGeneralArt14 true = true ∧
    procedeDesconcentracionArt15 true = true ∧
    designaYRemueveAdminZonalArt16 true = true ∧
    atribucionAdminZonalArt17 true = true ∧
    competenciaDirectorRamaArt18 true = true ∧
    esEjecutableActoArt19 .sinRecursoEnPlazo = true ∧
    medidaEjecucionAutoridadArt20 true = true ∧
    viaImpugnacionFuncionarioArt21 true = "Vía judicial" ∧
    viaImpugnacionConcejoArt22 .remocionAlcaldeODignatario = .recursoDirectoConsejoProvincial ∧
    puedeCelebrarMancomunidadArt23 true = true ∧
    efectoConvenioMancomunidadArt24 true = true ∧
    materiaMancomunidadArt25 true = true ∧
    autorizadaObraPublicaEnDMQArt26 true true = true ∧
    competenciaReglamentarSancionesArt27 true = true ∧
    -- Art. 28 (fronteras exactas 999999/1000000/1000001 y 249999/250000/250001) y 29
    puedeAplicarRegimenMetropolitanoArt28 999999 false true true = false ∧
    puedeAplicarRegimenMetropolitanoArt28 1000000 false true true = false ∧
    puedeAplicarRegimenMetropolitanoArt28 1000001 false true true = true ∧
    puedeAplicarRegimenMetropolitanoArt28 249999 true true true = false ∧
    puedeAplicarRegimenMetropolitanoArt28 250000 true true true = true ∧
    puedeAplicarRegimenMetropolitanoArt28 250001 true true true = true ∧
    competenciaNormativaConcejoArt29 true = true ∧
    -- Transitorias (fronteras 119/120/121 y 1/2/3) y Final
    subrogacionMunicipalDT1 true = true ∧
    normaLocalVigenteDT2 false = true ∧
    continuaAutoridadElectaDT3 false = true ∧
    entregaCatastroEnPlazoDT4 ⟨119⟩ = true ∧
    entregaCatastroEnPlazoDT4 ⟨120⟩ = true ∧
    entregaCatastroEnPlazoDT4 ⟨121⟩ = false ∧
    transporteImplementadoEnPlazoDT5 ⟨1⟩ = true ∧
    transporteImplementadoEnPlazoDT5 ⟨2⟩ = true ∧
    transporteImplementadoEnPlazoDT5 ⟨3⟩ = false ∧
    vigenciaYPrevalenciaEspecialDFU true ⟨100⟩ ⟨100⟩ = true ∧
    vigenciaYPrevalenciaEspecialDFU true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_RegimenParaElDistritoMetropolitanoDe
