import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_SistemaNacionalDeArchivos

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley del Sistema Nacional de Archivos**
(R.O. 265, 16-06-1982; 32/32 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 2 distingue Patrimonio Documental de propiedad del Estado (inalienable) y del sector
    privado (enajenable previa autorización de la Inspectoría General); toda salida del país es
    temporal y requiere autorización previa del Comité Ejecutivo de Archivos.
  - Arts. 14, 15 y 19 fijan umbral de `15` años entre archivo activo (`≤ 15` años) y archivo
    intermedio (`> 15` años) y corte histórico del año `1900`.
  - Arts. 7 y 21 exigen experiencia mínima de `2` años en el ramo archivístico para Secretario-Abogado
    y directores de archivos del Sistema; D.T. 4 fija plazo de `60` días para reglamentos.
-/

namespace LeyesEc.Fase7D.NivelB.L4_SistemaNacionalDeArchivos

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (32/32 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-del-sistema-nacional-de-archivos"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 32
  , fechaVigenciaDesde := 19820616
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
  , "art-25-1"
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

inductive TipoDocumentoPatrimonioArt1 where
  | escrito
  | mapaPlanoCroquisDibujo
  | reproduccionFotoCine
  | materialSonoro
  | materialCibernetico
  | otroMaterial
  deriving DecidableEq, Repr, BEq

inductive TitularPatrimonioArt2 where
  | estado
  | sectorPrivadoOParticular
  deriving DecidableEq, Repr, BEq

inductive OrganoSistemaArchivosArt3 where
  | consejoNacionalArchivos
  | comiteEjecutivoArchivos
  | inspectoriaGeneralArchivos
  | archivoPublicoOPrivado
  deriving DecidableEq, Repr, BEq

inductive MiembroConsejoArt4 where
  | subsecretarioCulturaPresidente
  | directorArchivoNacional
  | directorArchivoFuncionLegislativa
  | directorArchivoCorteSuprema
  | jefeArchivoPresidencia
  | jefeArchivoDefensaNacional
  | directorArchivoRelacionesExteriores
  | representanteArchivosHistoricosBCE
  | representanteAsociacionAdministradoresArchivos
  | representanteArchivosMunicipalesAME
  | representanteArchivosPrivados
  deriving DecidableEq, Repr, BEq

inductive TipoConvocatoriaSesionArt5 where
  | ordinaria
  | extraordinariaPresidente
  | extraordinariaPedidoComite
  | extraordinariaMayoriaConsejo
  deriving DecidableEq, Repr, BEq

inductive CategoriaArchivoArt13 where
  | activo
  | intermedio
  | permanente
  deriving DecidableEq, Repr, BEq

inductive EntidadArchivoEspecialArt18 where
  | funcionLegislativa
  | ministerioRelacionesExteriores
  | ministerioDefensaNacional
  | bancoCentral
  | iess
  | oficinaNacionalPersonal
  | registroPropiedadOMercantil
  | registroCivil
  | otraEntidadPublica
  deriving DecidableEq, Repr, BEq

inductive DestinoDocumentalArt19 where
  | archivoNacionalOSeccional
  | dependenciaOrigen
  deriving DecidableEq, Repr, BEq

inductive OrganoEjecutorPresupuestoArt25 where
  | presidenteConsejoNacional
  | directorArchivoRespectivo
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1 y Art. 2
def esPatrimonioDocumentalArt1
    (calificadoPorComite : Bool) (fuenteEstudio : Bool) (_tipo : TipoDocumentoPatrimonioArt1) : Bool :=
  calificadoPorComite && fuenteEstudio

def puedeEnajenarPatrimonioArt2
    (titular : TitularPatrimonioArt2) (autorizacionInspectoria : Bool) : Bool :=
  match titular with
  | .estado => false
  | .sectorPrivadoOParticular => autorizacionInspectoria

def puedeSalirPaisPatrimonioArt2
    (salidaTemporal : Bool) (autorizacionComiteEjecutivo : Bool) : Bool :=
  salidaTemporal && autorizacionComiteEjecutivo

-- Art. 3 y Art. 4
def perteneceSistemaNacionalArt3 (o : OrganoSistemaArchivosArt3) : Bool :=
  match o with
  | .consejoNacionalArchivos => true
  | .comiteEjecutivoArchivos => true
  | .inspectoriaGeneralArchivos => true
  | .archivoPublicoOPrivado => true

def totalIntegrantesConsejoArt4 : Nat := 11

def esPresidenteConsejoArt4 (m : MiembroConsejoArt4) : Bool :=
  match m with
  | .subsecretarioCulturaPresidente => true
  | _ => false

def tieneVotoDirimenteArt4 (m : MiembroConsejoArt4) (empateVotacion : Bool) : Bool :=
  esPresidenteConsejoArt4 m && empateVotacion

def sedeConsejoEnCapitalArt4 (ciudadEsCapital : Bool) (numMiembros : Nat) : Bool :=
  ciudadEsCapital && decide (numMiembros == totalIntegrantesConsejoArt4)

-- Art. 5 y Art. 6
def duracionVocalComiteAniosArt5 : Anios := ⟨1⟩
def periodicidadSesionConsejoMesesArt5 : Meses := ⟨3⟩

def designacionComiteValidaArt5 (vocalesPrincipales vocalesSuplentes : Nat) (aniosPeriodo : Anios) : Bool :=
  decide (vocalesPrincipales == 3) &&
  decide (vocalesSuplentes == 3) &&
  decide (aniosPeriodo.valor == duracionVocalComiteAniosArt5.valor)

def sesionConsejoValidaArt5 (tipo : TipoConvocatoriaSesionArt5) (mesesDesdeAnterior : Meses) : Bool :=
  match tipo with
  | .ordinaria => decide (mesesDesdeAnterior.valor ≥ periodicidadSesionConsejoMesesArt5.valor)
  | .extraordinariaPresidente => true
  | .extraordinariaPedidoComite => true
  | .extraordinariaMayoriaConsejo => true

def actoPresidenteConsejoValidoArt6 (esPresidente : Bool) (legalizaConSecretario : Bool) : Bool :=
  esPresidente && legalizaConSecretario

-- Art. 7 y Art. 8
def experienciaMinSecretarioAniosArt7 : Anios := ⟨2⟩

def elegibleSecretarioAbogadoArt7 (tituloDoctorOAbogado : Bool) (aniosExperienciaArchivo : Anios) : Bool :=
  tituloDoctorOAbogado && decide (aniosExperienciaArchivo.valor ≥ experienciaMinSecretarioAniosArt7.valor)

def puedeConferirCopiaCertificadaArt8 (esSecretarioAbogado autorizacionPresidente : Bool) : Bool :=
  esSecretarioAbogado && autorizacionPresidente

-- Art. 9 y Art. 10
def totalMiembrosComiteEjecutivoArt9 : Nat := 5
def periodicidadSesionComiteMesesArt10 : Meses := ⟨1⟩

def composicionComiteValidaArt9 (presidente inspector vocalesConsejo : Nat) : Bool :=
  decide (presidente == 1) &&
  decide (inspector == 1) &&
  decide (vocalesConsejo == 3) &&
  decide (presidente + inspector + vocalesConsejo == totalMiembrosComiteEjecutivoArt9)

def puedeCalificarOEliminarDocumentoArt10
    (resolucionComite : Bool) (informeMotivadoDirectorIntermedio : Bool) : Bool :=
  resolucionComite && informeMotivadoDirectorIntermedio

def sesionComiteOrdinariaEnPlazoArt10 (mesesTranscurridos : Meses) : Bool :=
  decide (mesesTranscurridos.valor ≥ periodicidadSesionComiteMesesArt10.valor)

-- Art. 11 y Art. 12
def inspectorDesignadoValidoArt11 (designadoPorConsejoNacional : Bool) : Bool :=
  designadoPorConsejoNacional

def adquisicionDocumentalExentaImpuestosArt12 (gestionInspectorGeneral paraPatrimonio : Bool) : Bool :=
  gestionInspectorGeneral && paraPatrimonio

-- Art. 13, Art. 14 y Art. 15
def limiteArchivoActivoAniosArt14 : Anios := ⟨15⟩
def anioCorteHistoricoArt15 : Nat := 1900

def clasificarArchivoPorEdadArt13 (edad : Anios) (calificadoPermanente : Bool) : CategoriaArchivoArt13 :=
  if calificadoPermanente then .permanente
  else if edad.valor ≤ limiteArchivoActivoAniosArt14.valor then .activo
  else .intermedio

def esArchivoActivoArt14 (utilizacionFrecuente : Bool) (edad : Anios) : Bool :=
  utilizacionFrecuente && decide (edad.valor ≤ limiteArchivoActivoAniosArt14.valor)

def procedeArchivoIntermedioArt15
    (sectorPublico : Bool) (excepcionLegal : Bool) (edad : Anios) : Bool :=
  sectorPublico && !excepcionLegal && decide (edad.valor > limiteArchivoActivoAniosArt14.valor)

def pasaArchivoNacionalPost1900Art15 (anioDoc : Nat) (evaluadoEnIntermedio : Bool) : Bool :=
  decide (anioDoc > anioCorteHistoricoArt15) && evaluadoEnIntermedio

-- Art. 16, Art. 17, Art. 18 y Art. 19
def prestamoArchivoIntermedioValidoArt16 (destinatarioEsArchivoOrigen : Bool) : Bool :=
  destinatarioEsArchivoOrigen

def destinoArchivoPermanenteArt17
    (sectorPublico excepcionLegal mantenerEnOrigen : Bool) : DestinoDocumentalArt19 :=
  if sectorPublico && !excepcionLegal && !mantenerEnOrigen then .archivoNacionalOSeccional
  else .dependenciaOrigen

def puedeTransferirArchivoEspecialArt18
    (entidad : EntidadArchivoEspecialArt18)
    (criterioComiteEjecutivo consentimientoCamara autorizacionMinistro : Bool) : Bool :=
  if !criterioComiteEjecutivo then false
  else
    match entidad with
    | .funcionLegislativa => consentimientoCamara
    | .ministerioRelacionesExteriores => autorizacionMinistro
    | .ministerioDefensaNacional => autorizacionMinistro
    | _ => true

def destinoDocumentoAnterior1900Art19
    (sectorPublico : Bool) (entidad : EntidadArchivoEspecialArt18) (anioDoc : Nat) : DestinoDocumentalArt19 :=
  match entidad with
  | .otraEntidadPublica =>
      if sectorPublico && decide (anioDoc < anioCorteHistoricoArt15) then .archivoNacionalOSeccional
      else .dependenciaOrigen
  | _ => .dependenciaOrigen

-- Art. 20, Art. 21, Art. 22 y Art. 23
def archivoNacionalValidoArt20 (enQuito adscritoConsejo autonomiaEconAdmin : Bool) : Bool :=
  enQuito && adscritoConsejo && autonomiaEconAdmin

def experienciaMinDirectorArchivoAniosArt21 : Anios := ⟨2⟩

def elegibleDirectorArchivoArt21
    (egresadoUniversidad cursosArchivo : Bool) (aniosExperiencia : Anios) : Bool :=
  egresadoUniversidad && cursosArchivo &&
  decide (aniosExperiencia.valor ≥ experienciaMinDirectorArchivoAniosArt21.valor)

def obligadoInformarTenenciaArt22 (poseeOCustodiaMaterialPatrimonial : Bool) : Bool :=
  poseeOCustodiaMaterialPatrimonial

def procedeAyudaParticularArt23 (requiereConservacionOFacilitaConsulta : Bool) : Bool :=
  requiereConservacionOFacilitaConsulta

-- Art. 24, Art. 25 y Art. 25.1
def financiamientoPresupuestarioLegalArt24 (constaEnPGE : Bool) : Bool :=
  constaEnPGE

def responsableEjecucionPresupuestariaArt25 (esOrganismoAdminConsejo : Bool) : OrganoEjecutorPresupuestoArt25 :=
  if esOrganismoAdminConsejo then .presidenteConsejoNacional
  else .directorArchivoRespectivo

def administraArchivoJudicialArt25_1
    (perteneceFuncionJudicial esFiscaliaODefensoria coordinaConJudicatura : Bool) : Bool :=
  perteneceFuncionJudicial || (esFiscaliaODefensoria && coordinaConJudicatura)

-- Disposiciones Transitorias y Final
def regimenTransitorioArchivoNacionalDT1 (enEdificioArchivoHistoria inventarioDesglosado : Bool) : Bool :=
  enEdificioArchivoHistoria && inventarioDesglosado

def directorProvisionalArchivoNacionalDT2 (directorDesignado : Bool) : Bool :=
  !directorDesignado

def regulacionPresupuesto1982DT3 (emitidaPorMinFinanzas : Bool) : Bool :=
  emitidaPorMinFinanzas

def plazoReglamentosDiasDT4 : Dias := ⟨60⟩

def reglamentosEnPlazoDT4 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoReglamentosDiasDT4.valor)

def ocupacionPersonalPublicoDT5 (personalSectorPublicoExistente : Bool) : Bool :=
  personalSectorPublicoExistente

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaPublicacion : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacion fechaActual

-- ============================================================================
-- 4. Clasificación exhaustiva 32/32
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Definición del Patrimonio Documental del Estado y enumeración de seis tipos de instrumentos documentales."
    , funcionesAsociadas := ["esPatrimonioDocumentalArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_derrotable
    , resumen := "Inalienabilidad del Patrimonio Documental estatal, enajenación privada autorizada por Inspectoría y salida temporal autorizada por Comité Ejecutivo."
    , funcionesAsociadas := ["puedeEnajenarPatrimonioArt2", "puedeSalirPaisPatrimonioArt2"] }
  , { unidadId := "art-3"
    , categoria := .definicion
    , resumen := "Estructura orgánica del Sistema Nacional de Archivos."
    , funcionesAsociadas := ["perteneceSistemaNacionalArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Naturaleza jurídica, sede en Quito, 11 integrantes y voto dirimente del Presidente del Consejo Nacional de Archivos."
    , funcionesAsociadas := ["esPresidenteConsejoArt4", "tieneVotoDirimenteArt4", "sedeConsejoEnCapitalArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del Consejo Nacional, designación de 3 vocales por 1 año y sesiones ordinarias trimestrales."
    , funcionesAsociadas := ["designacionComiteValidaArt5", "sesionConsejoValidaArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Atribuciones y deberes del Presidente del Consejo Nacional de Archivos."
    , funcionesAsociadas := ["actoPresidenteConsejoValidoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Requisitos del Secretario-Abogado: título profesional jurídico y mínimo 2 años de experiencia archivística."
    , funcionesAsociadas := ["elegibleSecretarioAbogadoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Obligaciones del Secretario-Abogado y expedición de copias certificadas previa autorización presidencial."
    , funcionesAsociadas := ["puedeConferirCopiaCertificadaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Integración del Comité Ejecutivo (Presidente, Inspector General y 3 vocales)."
    , funcionesAsociadas := ["composicionComiteValidaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del Comité Ejecutivo, sesiones ordinarias mensuales e informe motivado previo para eliminación documental."
    , funcionesAsociadas := ["puedeCalificarOEliminarDocumentoArt10", "sesionComiteOrdinariaEnPlazoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Dirección de la Inspectoría General de Archivos por Inspector designado por el Consejo."
    , funcionesAsociadas := ["inspectorDesignadoValidoArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del Inspector General y exención tributaria para adquisición documental."
    , funcionesAsociadas := ["adquisicionDocumentalExentaImpuestosArt12"] }
  , { unidadId := "art-13"
    , categoria := .definicion
    , resumen := "Clasificación tripartita de los archivos en activos, intermedios y permanentes."
    , funcionesAsociadas := ["clasificarArchivoPorEdadArt13"] }
  , { unidadId := "art-14"
    , categoria := .definicion
    , resumen := "Definición de archivos activos: utilización frecuente y hasta 15 años de existencia."
    , funcionesAsociadas := ["esArchivoActivoArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_derrotable
    , resumen := "Archivo intermedio para documentación pública de más de 15 años y remisión post-1900 al Archivo Nacional."
    , funcionesAsociadas := ["procedeArchivoIntermedioArt15", "pasaArchivoNacionalPost1900Art15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Funciones del archivo intermedio y restricción de préstamo exclusivamente a archivos de origen."
    , funcionesAsociadas := ["prestamoArchivoIntermedioValidoArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_derrotable
    , resumen := "Archivos permanentes, conservación en origen o paso al Archivo Nacional salvo excepciones legales."
    , funcionesAsociadas := ["destinoArchivoPermanenteArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_derrotable
    , resumen := "Régimen especial de conservación en dependencias y requisitos adicionales de transferencia para Legislativa, RREE y Defensa."
    , funcionesAsociadas := ["puedeTransferirArchivoEspecialArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_derrotable
    , resumen := "Transferencia al Archivo Nacional de documentos públicos anteriores al año 1900 salvo régimen del Art. 18."
    , funcionesAsociadas := ["destinoDocumentoAnterior1900Art19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Sede en Quito, adscripción y autonomía económica-administrativa del Archivo Nacional."
    , funcionesAsociadas := ["archivoNacionalValidoArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Requisitos para directores de archivos del sistema: egreso universitario, cursos archivísticos y al menos 2 años de experiencia."
    , funcionesAsociadas := ["elegibleDirectorArchivoArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Obligación de entidades públicas, privadas y particulares de informar tenencia patrimonial a Inspectoría."
    , funcionesAsociadas := ["obligadoInformarTenenciaArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Ayuda técnica y económica del Consejo Nacional a tenedores particulares para conservación o consulta."
    , funcionesAsociadas := ["procedeAyudaParticularArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Inclusión obligatoria de partidas para el Sistema Nacional de Archivos en el Presupuesto General del Estado."
    , funcionesAsociadas := ["financiamientoPresupuestarioLegalArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Distribución de competencia para elaboración y ejecución presupuestaria entre Presidente y directores."
    , funcionesAsociadas := ["responsableEjecucionPresupuestariaArt25"] }
  , { unidadId := "art-25-1"
    , categoria := .regla_determinista
    , resumen := "Administración del patrimonio documental de la Función Judicial por el Consejo de la Judicatura y coordinación con Fiscalía y Defensoría."
    , funcionesAsociadas := ["administraArchivoJudicialArt25_1"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Funcionamiento inicial del Archivo Nacional en sede e inventario del Archivo Nacional de Historia."
    , funcionesAsociadas := ["regimenTransitorioArchivoNacionalDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Ejercicio interino de la dirección por el Director del Archivo Nacional de Historia hasta designación."
    , funcionesAsociadas := ["directorProvisionalArchivoNacionalDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Regulaciones presupuestarias de 1982 por el Ministro de Finanzas."
    , funcionesAsociadas := ["regulacionPresupuesto1982DT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 60 días para expedición de reglamentos por el Presidente de la República."
    , funcionesAsociadas := ["reglamentosEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Ocupación exclusiva de personal existente del sector público para los órganos creados."
    , funcionesAsociadas := ["ocupacionPersonalPublicoDT5"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Derogatoria tácita de normas contrarias y vigencia desde publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_patrimonio_estatal_inalienable_art2 :
    ∀ (auth : Bool),
      puedeEnajenarPatrimonioArt2 .estado auth = false := by
  intro auth
  rfl

theorem thm_salida_pais_exige_temporalidad_y_comite_art2 :
    ∀ (temp auth : Bool),
      puedeSalirPaisPatrimonioArt2 temp auth = true →
      temp = true ∧ auth = true := by
  intro temp auth h
  cases temp <;> cases auth <;> simp_all [puedeSalirPaisPatrimonioArt2]

theorem thm_archivo_activo_no_excede_15_anios_art14 :
    ∀ (edad : Anios),
      edad.valor > 15 →
      esArchivoActivoArt14 true edad = false := by
  intro edad h
  unfold esArchivoActivoArt14 limiteArchivoActivoAniosArt14
  simp [Nat.not_le_of_gt h]

theorem thm_archivo_intermedio_requiere_mas_de_15_anios_art15 :
    ∀ (edad : Anios),
      edad.valor ≤ 15 →
      procedeArchivoIntermedioArt15 true false edad = false := by
  intro edad h
  unfold procedeArchivoIntermedioArt15 limiteArchivoActivoAniosArt14
  simp [Nat.not_lt_of_ge h]

theorem thm_funcion_legislativa_exige_consentimiento_art18 :
    ∀ (criterio authMin : Bool),
      puedeTransferirArchivoEspecialArt18 .funcionLegislativa criterio false authMin = false := by
  intro criterio authMin
  cases criterio <;> rfl

theorem thm_secretario_y_director_exigen_dos_anios_art7_art21 :
    ∀ (e : Anios),
      e.valor < 2 →
      elegibleSecretarioAbogadoArt7 true e = false ∧
      elegibleDirectorArchivoArt21 true true e = false := by
  intro e he
  unfold elegibleSecretarioAbogadoArt7 experienciaMinSecretarioAniosArt7
  unfold elegibleDirectorArchivoArt21 experienciaMinDirectorArchivoAniosArt21
  simp [Nat.not_le_of_gt he]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1, 2, 3
    esPatrimonioDocumentalArt1 true true .escrito = true ∧
    puedeEnajenarPatrimonioArt2 .estado true = false ∧
    puedeEnajenarPatrimonioArt2 .sectorPrivadoOParticular true = true ∧
    puedeSalirPaisPatrimonioArt2 true true = true ∧
    perteneceSistemaNacionalArt3 .consejoNacionalArchivos = true ∧
    -- Art. 4 (frontera 10/11/12)
    tieneVotoDirimenteArt4 .subsecretarioCulturaPresidente true = true ∧
    tieneVotoDirimenteArt4 .directorArchivoNacional true = false ∧
    sedeConsejoEnCapitalArt4 true 10 = false ∧
    sedeConsejoEnCapitalArt4 true 11 = true ∧
    sedeConsejoEnCapitalArt4 true 12 = false ∧
    -- Art. 5 (fronteras vocales 2/3/4, periodo 0/1/2, sesiones 2/3/4) y Art. 6
    designacionComiteValidaArt5 2 3 ⟨1⟩ = false ∧
    designacionComiteValidaArt5 3 3 ⟨1⟩ = true ∧
    designacionComiteValidaArt5 4 3 ⟨1⟩ = false ∧
    designacionComiteValidaArt5 3 2 ⟨1⟩ = false ∧
    designacionComiteValidaArt5 3 4 ⟨1⟩ = false ∧
    designacionComiteValidaArt5 3 3 ⟨2⟩ = false ∧
    sesionConsejoValidaArt5 .ordinaria ⟨2⟩ = false ∧
    sesionConsejoValidaArt5 .ordinaria ⟨3⟩ = true ∧
    sesionConsejoValidaArt5 .ordinaria ⟨4⟩ = true ∧
    actoPresidenteConsejoValidoArt6 true true = true ∧
    -- Art. 7 (frontera 1/2/3) y Art. 8
    elegibleSecretarioAbogadoArt7 true ⟨1⟩ = false ∧
    elegibleSecretarioAbogadoArt7 true ⟨2⟩ = true ∧
    elegibleSecretarioAbogadoArt7 true ⟨3⟩ = true ∧
    puedeConferirCopiaCertificadaArt8 true true = true := by
  decide

example :
    -- Art. 9 (fronteras 1/2, 2/3/4, 4/5/6) y Art. 10 (frontera 0/1/2)
    composicionComiteValidaArt9 1 1 3 = true ∧
    composicionComiteValidaArt9 2 1 3 = false ∧
    composicionComiteValidaArt9 1 2 3 = false ∧
    composicionComiteValidaArt9 1 1 2 = false ∧
    composicionComiteValidaArt9 1 1 4 = false ∧
    puedeCalificarOEliminarDocumentoArt10 true true = true ∧
    sesionComiteOrdinariaEnPlazoArt10 ⟨0⟩ = false ∧
    sesionComiteOrdinariaEnPlazoArt10 ⟨1⟩ = true ∧
    sesionComiteOrdinariaEnPlazoArt10 ⟨2⟩ = true ∧
    -- Art. 11 y 12
    inspectorDesignadoValidoArt11 true = true ∧
    adquisicionDocumentalExentaImpuestosArt12 true true = true ∧
    -- Art. 13, 14 (frontera 14/15/16) y Art. 15 (14/15/16 y 1899/1900/1901)
    clasificarArchivoPorEdadArt13 ⟨15⟩ false = .activo ∧
    clasificarArchivoPorEdadArt13 ⟨16⟩ false = .intermedio ∧
    clasificarArchivoPorEdadArt13 ⟨16⟩ true = .permanente ∧
    esArchivoActivoArt14 true ⟨14⟩ = true ∧
    esArchivoActivoArt14 true ⟨15⟩ = true ∧
    esArchivoActivoArt14 true ⟨16⟩ = false ∧
    procedeArchivoIntermedioArt15 true false ⟨14⟩ = false ∧
    procedeArchivoIntermedioArt15 true false ⟨15⟩ = false ∧
    procedeArchivoIntermedioArt15 true false ⟨16⟩ = true ∧
    pasaArchivoNacionalPost1900Art15 1899 true = false ∧
    pasaArchivoNacionalPost1900Art15 1900 true = false ∧
    pasaArchivoNacionalPost1900Art15 1901 true = true := by
  decide

example :
    -- Art. 16, 17, 18 y 19 (1899/1900/1901)
    prestamoArchivoIntermedioValidoArt16 true = true ∧
    destinoArchivoPermanenteArt17 true false false = .archivoNacionalOSeccional ∧
    puedeTransferirArchivoEspecialArt18 .funcionLegislativa true true false = true ∧
    puedeTransferirArchivoEspecialArt18 .ministerioRelacionesExteriores true false true = true ∧
    destinoDocumentoAnterior1900Art19 true .otraEntidadPublica 1899 = .archivoNacionalOSeccional ∧
    destinoDocumentoAnterior1900Art19 true .otraEntidadPublica 1900 = .dependenciaOrigen ∧
    destinoDocumentoAnterior1900Art19 true .otraEntidadPublica 1901 = .dependenciaOrigen ∧
    -- Art. 20, 21 (frontera 1/2/3), 22, 23, 24, 25, 25.1
    archivoNacionalValidoArt20 true true true = true ∧
    elegibleDirectorArchivoArt21 true true ⟨1⟩ = false ∧
    elegibleDirectorArchivoArt21 true true ⟨2⟩ = true ∧
    elegibleDirectorArchivoArt21 true true ⟨3⟩ = true ∧
    obligadoInformarTenenciaArt22 true = true ∧
    procedeAyudaParticularArt23 true = true ∧
    financiamientoPresupuestarioLegalArt24 true = true ∧
    responsableEjecucionPresupuestariaArt25 true = .presidenteConsejoNacional ∧
    administraArchivoJudicialArt25_1 true false false = true ∧
    -- Transitorias y Final (frontera 59/60/61)
    regimenTransitorioArchivoNacionalDT1 true true = true ∧
    directorProvisionalArchivoNacionalDT2 false = true ∧
    regulacionPresupuesto1982DT3 true = true ∧
    reglamentosEnPlazoDT4 ⟨59⟩ = true ∧
    reglamentosEnPlazoDT4 ⟨60⟩ = true ∧
    reglamentosEnPlazoDT4 ⟨61⟩ = false ∧
    ocupacionPersonalPublicoDT5 true = true ∧
    leyVigenteDesdeRO true ⟨1982, 6, 16⟩ ⟨1982, 6, 16⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_SistemaNacionalDeArchivos
